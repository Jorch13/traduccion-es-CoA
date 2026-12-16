import hashlib
import json
import logging
import os
import re
import time
import urllib.error
import urllib.request
from logging.handlers import RotatingFileHandler
from typing import Any, Dict, List, Optional, Tuple
import pymysql

# --- Configuración ---
DB_CONFIG = {
    "host": "127.0.0.1",
    "port": 3307,
    "user": "acore",
    "password": "1234567890",
    "database": "acore_world",
    "charset": "utf8mb4",
}

OLLAMA_CHAT_URL = "http://127.0.0.1:11434/api/chat"
OLLAMA_MODEL = "qwen2.5:7b"  # Cambia por el modelo local cargado en Ollama
OLLAMA_KEEP_ALIVE = "30m"
OLLAMA_TEMPERATURE = 0.15
OLLAMA_TIMEOUT_SECONDS = 120

BATCH_SIZE = 4
MAX_RETRIES = 3
LOG_FILE = "./logs/coa_spell_translator.log"

SYSTEM_PROMPT = """Eres un traductor especializado en World of Warcraft (español de España, esES).
Traduce del inglés al español natural y preciso, usando la terminología oficial de World of Warcraft en España.

GLOSARIO OBLIGATORIO (esES):
- Summon / Summons and dismisses -> Invoca / Invoca y retira
- Mount / rideable -> Montura / que se puede montar (o de monta)
- Ground speed / flying speed -> Velocidad terrestre / velocidad de vuelo
- Ram -> Carnero | Stallion -> Semental | Mare -> Yegua | Steed / Felsteed -> Corcel / Corcel vil
- Nether Drake -> Draco abisal | Dire Wolf -> Lobo temible | Timber Wolf -> Lobo de los bosques
- Cooldown -> Tiempo de reutilización | Cast time -> Tiempo de lanzamiento
- Critical strike -> Golpe crítico | Attack power -> Poder de ataque | Spell power -> Poder con hechizos
- Threat -> Amenaza | Stun -> Aturdimiento | Root -> Enraizar | Snare -> Frenar | Silence -> Silenciar
- Bleed -> Sangrado | Poison -> Veneno | Disease -> Enfermedad | Curse -> Maldición
- Shadow -> Sombras | Arcane -> Arcano | Frost -> Escarcha | Fire -> Fuego | Nature -> Naturaleza | Holy -> Sagrado

REGLAS ESTRICTAS:
1. Conserva EXACTAMENTE TODOS los marcadores [[TOK_0]], [[TOK_1]], [[TOK_2]], etc. que aparezcan en el texto original. Cuenta y verifica que cada marcador de entrada aparezca idéntico en la salida, sin omitir ninguno al final ni dentro de frases.
2. Revisa la concordancia de género y número en español (ej. "un carnero", "esta montura").
3. Conserva todos los saltos de línea (\\n) y los puntos finales exactos.
4. Recibirás un objeto JSON {clave: texto_en} y debes responder EXCLUSIVAMENTE con un objeto JSON válido {clave: texto_es} con las mismas claves."""

TOKEN_REGEX = re.compile(
    r"\$\?[a-zA-Z0-9_|]+\[\|[cC][0-9a-fA-F]{8}\]\[\|[cC][0-9a-fA-F]{8}\]"  # Condicional puro de color
    r"|\$\?[a-zA-Z0-9_|]+\["          # Cabecera condicional normal
    r"|\]\["                          # Separador if/else
    r"|\]"                            # Cierre condicional
    r"|\$\{[^}]+\}"                   # Fórmulas: ${$m1+0+$AP*0.4}
    r"|\$/\d+;\d*[a-zA-Z]+\d*"        # Divisiones: $/10;s3
    r"|\$\d+[a-zA-Z]+\d*"             # Referencias: $500493s1
    r"|\$[a-zA-Z]+\d*"                # Variables simples: $s1, $d
    r"|@[a-zA-Z0-9_:]+@"              # Etiquetas Ascension: @s:706613:0@
    r"|@ext:|:ext@"                   # Bloques extendidos
    r"|\|[cC][0-9a-fA-F]{8}|\|[rR]"   # Colores sueltos
)

def setup_logger() -> logging.Logger:
    logger = logging.getLogger("coa_spell_translator")
    logger.setLevel(logging.INFO)
    if logger.handlers:
        return logger

    if os.path.dirname(LOG_FILE):
        os.makedirs(os.path.dirname(LOG_FILE), exist_ok=True)

    file_handler = RotatingFileHandler(
        LOG_FILE, maxBytes=5 * 1024 * 1024, backupCount=3, encoding="utf-8"
    )

    formatter = logging.Formatter(
        "%(asctime)s | %(levelname)s | %(message)s",
        datefmt="%Y-%m-%d %H:%M:%S",
    )

    console_handler = logging.StreamHandler()
    console_handler.setFormatter(formatter)
    logger.addHandler(console_handler)

    file_handler = RotatingFileHandler(
        LOG_FILE, maxBytes=5 * 1024 * 1024, backupCount=3, encoding="utf-8"
    )
    file_handler.setFormatter(formatter)
    logger.addHandler(file_handler)

    return logger


logger = setup_logger()


def compute_hash(desc: str, tooltip: Optional[str]) -> str:
    payload = f"{desc}\x00{tooltip or ''}"
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


def extract_and_protect(text: str) -> Tuple[str, Dict[str, str]]:
    normalized = text.replace("\r\n", "\n")
    token_map: Dict[str, str] = {}

    def _replace(match: re.Match) -> str:
        placeholder = f"[[TOK_{len(token_map)}]]"
        token_map[placeholder] = match.group(0)
        return placeholder

    protected_text = TOKEN_REGEX.sub(_replace, normalized)
    return protected_text, token_map


def validate_and_restore(
    translated_text: Optional[str], token_map: Dict[str, str]
) -> Tuple[Optional[str], List[str]]:
    if not isinstance(translated_text, str) or not translated_text.strip():
        return None, ["Traducción vacía o no válida"]

    missing = [
        f"{placeholder} ({original})"
        for placeholder, original in token_map.items()
        if placeholder not in translated_text
    ]
    if missing:
        return None, [f"Marcadores ausentes: {', '.join(missing)}"]

    restored = translated_text
    for placeholder, original in token_map.items():
        restored = restored.replace(placeholder, original)

    return restored, []


def _parse_json_map_response(raw_content: str) -> Dict[str, str]:
    cleaned = raw_content.strip()
    if cleaned.startswith("```"):
        cleaned = re.sub(
            r"^```(?:json)?\s*|\s*```$", "", cleaned, flags=re.IGNORECASE | re.DOTALL
        )

    parsed: Any = json.loads(cleaned)

    # Caso ideal: dict {key: es_text}
    if isinstance(parsed, dict):
        # Por si el modelo metió todo bajo una única clave contenedora
        for wrapper in ("translations", "items", "results", "data"):
            if (
                len(parsed) == 1
                and wrapper in parsed
                and isinstance(parsed[wrapper], (dict, list))
            ):
                parsed = parsed[wrapper]
                break

    if isinstance(parsed, dict):
        return {str(k): str(v) for k, v in parsed.items() if v is not None}

    # Fallback por si devolvió lista de {"key": ..., "es": ...}
    if isinstance(parsed, list):
        out: Dict[str, str] = {}
        for entry in parsed:
            if isinstance(entry, dict) and "key" in entry and "es" in entry:
                out[str(entry["key"])] = str(entry["es"])
        if out:
            return out

    raise ValueError(f"Formato JSON inesperado en respuesta: {type(parsed).__name__}")

def call_ollama_with_retry(
    batch: List[Dict[str, str]], max_retries: int = MAX_RETRIES
) -> Dict[str, str]:
    if not batch:
        return {}

    input_map = {item["key"]: item["en"] for item in batch}

    payload = {
        "model": OLLAMA_MODEL,
        "stream": False,
        "format": "json",
        "keep_alive": OLLAMA_KEEP_ALIVE,
        "options": {"temperature": OLLAMA_TEMPERATURE},
        "messages": [
            {"role": "system", "content": SYSTEM_PROMPT},
            {"role": "user", "content": json.dumps(input_map, ensure_ascii=False)},
        ],
    }

    last_exc: Optional[Exception] = None
    for attempt in range(1, max_retries + 1):
        start_ts = time.perf_counter()
        try:
            req = urllib.request.Request(
                OLLAMA_CHAT_URL,
                data=json.dumps(payload, ensure_ascii=False).encode("utf-8"),
                headers={"Content-Type": "application/json"},
                method="POST",
            )
            with urllib.request.urlopen(req, timeout=OLLAMA_TIMEOUT_SECONDS) as resp:
                body = json.loads(resp.read().decode("utf-8"))

            content = body.get("message", {}).get("content") if isinstance(body, dict) else None
            if not content:
                raise RuntimeError("Respuesta sin message.content")

            translated_map = _parse_json_map_response(content)
            elapsed_ms = int((time.perf_counter() - start_ts) * 1000)
            logger.info(
                "ollama_ok | items=%d | returned=%d | attempt=%d/%d | latency_ms=%d",
                len(input_map),
                len(translated_map),
                attempt,
                max_retries,
                elapsed_ms,
            )
            return translated_map

        except (
            urllib.error.URLError,
            TimeoutError,
            json.JSONDecodeError,
            ValueError,
            RuntimeError,
        ) as exc:
            last_exc = exc
            elapsed_ms = int((time.perf_counter() - start_ts) * 1000)
            logger.warning(
                "ollama_retry | items=%d | attempt=%d/%d | latency_ms=%d | error=%s",
                len(input_map),
                attempt,
                max_retries,
                elapsed_ms,
                exc,
            )
            if attempt < max_retries:
                time.sleep(2 ** (attempt - 1))

    raise RuntimeError(f"Fallo tras {max_retries} intentos: {last_exc}")

def sync_cache(conn) -> int:
    synced = 0
    with conn.cursor() as cur:
        cur.execute("SELECT ID, Description, ToolTip FROM coa_client_spell_description")
        rows = cur.fetchall()

        for spell_id, desc, tooltip in rows:
            src_hash = compute_hash(desc, tooltip)
            cur.execute(
                "SELECT src_hash FROM coa_spell_desc_locale_cache WHERE ID = %s",
                (spell_id,),
            )
            existing = cur.fetchone()

            if existing is None:
                cur.execute(
                    """
                    INSERT INTO coa_spell_desc_locale_cache
                        (ID, src_desc_en, src_tooltip_en, src_hash, status)
                    VALUES (%s, %s, %s, %s, 'pending')
                    """,
                    (spell_id, desc, tooltip, src_hash),
                )
                synced += 1
            elif existing[0] != src_hash:
                cur.execute(
                    """
                    UPDATE coa_spell_desc_locale_cache
                    SET src_desc_en = %s,
                        src_tooltip_en = %s,
                        src_hash = %s,
                        status = 'pending'
                    WHERE ID = %s
                    """,
                    (desc, tooltip, src_hash, spell_id),
                )
                synced += 1

    conn.commit()
    logger.info("sync_cache_done | synced=%d", synced)
    return synced


def translate_pending_batches(conn, max_rows: Optional[int] = None) -> None:
    processed_rows = 0

    while True:
        if max_rows is not None and processed_rows >= max_rows:
            break

        current_limit = (
            BATCH_SIZE if max_rows is None else min(BATCH_SIZE, max_rows - processed_rows)
        )

        with conn.cursor() as cur:
            cur.execute(
                """
                SELECT ID, src_desc_en, src_tooltip_en
                FROM coa_spell_desc_locale_cache
                WHERE status = 'pending'
                ORDER BY ID ASC
                LIMIT %s
                """,
                (current_limit,),
            )
            pending_rows = cur.fetchall()

        if not pending_rows:
            break

        prepared: Dict[int, Dict[str, Any]] = {}
        unique_payload_map: Dict[str, str] = {}

        for spell_id, src_desc, src_tt in pending_rows:
            desc_prot = ""
            desc_map: Dict[str, str] = {}
            desc_key: Optional[str] = f"{spell_id}:desc" if src_desc else None
            if src_desc:
                desc_prot, desc_map = extract_and_protect(src_desc)
                if desc_prot not in unique_payload_map.values():
                    unique_payload_map[desc_key] = desc_prot

            tt_prot: Optional[str] = None
            tt_map: Dict[str, str] = {}
            tt_key = f"{spell_id}:tt"
            if src_tt is not None and src_tt != "":
                tt_prot, tt_map = extract_and_protect(src_tt)
                if tt_prot not in unique_payload_map.values():
                    unique_payload_map[tt_key] = tt_prot

            prepared[spell_id] = {
                "desc_key": desc_key,
                "desc_prot": desc_prot,
                "desc_map": desc_map,
                "tt_key": tt_key if tt_prot is not None else None,
                "tt_prot": tt_prot,
                "tt_map": tt_map,
            }
            

        # Mapa inverso de texto protegido -> primera key asignada en este lote
        prot_to_key: Dict[str, str] = {v: k for k, v in unique_payload_map.items()}
        batch_input = [{"key": k, "en": v} for k, v in unique_payload_map.items()]

        try:
            raw_translations = call_ollama_with_retry(batch_input)
        except RuntimeError as exc:
            logger.error("batch_failed | ids=%s | err=%s", list(prepared.keys()), exc)
            with conn.cursor() as cur:
                for spell_id in prepared:
                    cur.execute(
                        "UPDATE coa_spell_desc_locale_cache SET status = 'error' WHERE ID = %s",
                        (spell_id,),
                    )
            conn.commit()
            processed_rows += len(pending_rows)
            continue

        # Permite resolver también traducciones vía strings idénticos protegidos
        key_to_protected_es: Dict[str, str] = dict(raw_translations)
        for spell_id, info in prepared.items():
            dk = info["desc_key"]
            if dk not in key_to_protected_es:
                match_key = prot_to_key.get(info["desc_prot"])
                if match_key and match_key in raw_translations:
                    key_to_protected_es[dk] = raw_translations[match_key]

            tk = info["tt_key"]
            if tk and tk not in key_to_protected_es and info["tt_prot"] is not None:
                match_key = prot_to_key.get(info["tt_prot"])
                if match_key and match_key in raw_translations:
                    key_to_protected_es[tk] = raw_translations[match_key]

        with conn.cursor() as cur:
            for spell_id, src_desc, src_tt in pending_rows:
                info = prepared[spell_id]

                if info["desc_key"] is not None:
                    raw_desc_es = key_to_protected_es.get(info["desc_key"])
                    final_desc, desc_errs = validate_and_restore(raw_desc_es, info["desc_map"])
                else:
                    final_desc, desc_errs = "", []

                final_tt: Optional[str] = None
                tt_errs: List[str] = []
                if info["tt_key"] is not None:
                    raw_tt_es = key_to_protected_es.get(info["tt_key"])
                    final_tt, tt_errs = validate_and_restore(raw_tt_es, info["tt_map"])

                if desc_errs or tt_errs or final_desc is None:
                    all_errs = desc_errs + tt_errs
                    logger.warning(
                        "validation_error | spell_id=%d | reasons=%s",
                        spell_id,
                        "; ".join(all_errs),
                    )
                    cur.execute(
                        """
                        UPDATE coa_spell_desc_locale_cache
                        SET status = 'error'
                        WHERE ID = %s
                        """,
                        (spell_id,),
                    )
                else:
                    if "\r\n" in src_desc:
                        final_desc = final_desc.replace("\n", "\r\n")
                    if src_tt and "\r\n" in src_tt and final_tt:
                        final_tt = final_tt.replace("\n", "\r\n")

                    cur.execute(
                        """
                        UPDATE coa_spell_desc_locale_cache
                        SET desc_es = %s,
                            tooltip_es = %s,
                            status = 'translated'
                        WHERE ID = %s
                        """,
                        (final_desc, final_tt, spell_id),
                    )
        conn.commit()
        processed_rows += len(pending_rows)
        logger.info("batch_committed | processed_so_far=%d", processed_rows)


def apply_to_live(conn, only_reviewed: bool = False) -> int:
    allowed_statuses = ("reviewed",) if only_reviewed else ("translated", "reviewed")
    placeholders = ", ".join(["%s"] * len(allowed_statuses))
    applied = 0

    with conn.cursor() as cur:
        cur.execute(
            f"""
            SELECT ID, desc_es, tooltip_es
            FROM coa_spell_desc_locale_cache
            WHERE status IN ({placeholders})
              AND desc_es IS NOT NULL
            """,
            allowed_statuses,
        )
        rows = cur.fetchall()
        for spell_id, desc_es, tooltip_es in rows:
            cur.execute(
                """
                UPDATE coa_client_spell_description
                SET Description = %s, ToolTip = %s
                WHERE ID = %s
                """,
                (desc_es, tooltip_es, spell_id),
            )
            applied += 1

    conn.commit()
    logger.info("apply_to_live_done | applied=%d", applied)
    return applied

def translate_single_text_fallback(raw_text: str) -> Tuple[Optional[str], List[str]]:
    """Divide textos largos por párrafos (\n\n) para reducir tokens por llamada."""
    normalized = raw_text.replace("\r\n", "\n")
    paragraphs = normalized.split("\n\n")
    translated_paragraphs: List[str] = []

    for idx, para in enumerate(paragraphs):
        if not para.strip():
            translated_paragraphs.append(para)
            continue

        prot_para, para_map = extract_and_protect(para)
        key = f"p_{idx}"
        res_map = call_ollama_with_retry([{"key": key, "en": prot_para}], max_retries=2)
        restored, errs = validate_and_restore(res_map.get(key), para_map)
        if errs or restored is None:
            return None, errs
        translated_paragraphs.append(restored)

    return "\n\n".join(translated_paragraphs), []


if __name__ == "__main__":
    conn = pymysql.connect(**DB_CONFIG)
    try:
        sync_cache(conn)
        # Empieza probando con max_rows=20 para revisar calidad antes de lanzar todo
        translate_pending_batches(conn, max_rows=None)
        # Cuando revises la muestra, quita max_rows (max_rows=None) y descomenta apply_to_live:
        # apply_to_live(conn, only_reviewed=False)
    finally:
        conn.close()