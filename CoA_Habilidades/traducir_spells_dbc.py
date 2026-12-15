import hashlib
import json
import logging
import os
import re
import time
import urllib.error
import urllib.request
from logging.handlers import RotatingFileHandler
from typing import Any, Dict, List, Optional, Set, Tuple
import pymysql
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent

DB_CONFIG = {
    "host": "127.0.0.1",
    "port": 3307,
    "user": "acore",
    "password": "1234567890",
    "database": "acore_world",
    "charset": "utf8mb4",
}

OLLAMA_CHAT_URL = "http://127.0.0.1:11434/api/chat"
OLLAMA_MODEL = "qwen2.5:7b"
OLLAMA_KEEP_ALIVE = "30m"
OLLAMA_TEMPERATURE = 0.15
OLLAMA_TIMEOUT_SECONDS = 120

BATCH_SIZE = 20
MAX_RETRIES = 3
LOG_FILE = "./logs/coa_spell_dbc_translator.log"

# --- GLOSARIO AUTO ---
GLOSSARY_FILE = "./glossary_es.json"
GLOSSARY_CANDIDATES_FILE = "./glossary_candidates.json"
LEGACY_CACHE_FILE = BASE_DIR / "../data/cache_traduccion_es.json"  # Opcional: si existe, ayuda como referencia
AUTO_COLLECT_CANDIDATES = True
MIN_CANDIDATE_COUNT = 2

DEFAULT_GLOSSARY: Dict[str, str] = {
    "Summon": "Invoca",
    "Summons and dismisses": "Invoca y retira",
    "Mount": "Montura",
    "rideable": "que se puede montar",
    "Ground speed": "Velocidad terrestre",
    "flying speed": "velocidad de vuelo",
    "Ram": "Carnero",
    "Stallion": "Semental",
    "Mare": "Yegua",
    "Steed": "Corcel",
    "Felsteed": "Corcel vil",
    "Nether Drake": "Draco abisal",
    "Dire Wolf": "Lobo temible",
    "Timber Wolf": "Lobo de los bosques",
    "Cooldown": "Tiempo de reutilización",
    "Cast time": "Tiempo de lanzamiento",
    "Critical strike": "Golpe crítico",
    "Attack power": "Poder de ataque",
    "Spell power": "Poder con hechizos",
    "Threat": "Amenaza",
    "Stun": "Aturdimiento",
    "Root": "Enraizar",
    "Snare": "Frenar",
    "Silence": "Silenciar",
    "Bleed": "Sangrado",
    "Poison": "Veneno",
    "Disease": "Enfermedad",
    "Curse": "Maldición",
    "Shadow": "Sombras",
    "Arcane": "Arcano",
    "Frost": "Escarcha",
    "Fire": "Fuego",
    "Nature": "Naturaleza",
    "Holy": "Sagrado",
    "Rank": "Rango",
    "Armor": "Armadura",
    "Inflicts": "Inflige",
    "Bomb": "Bomba",
    "Grenade": "Granada",
    "Flee": "Huir",
    "Unreliable": "Poco fiable",
    "mana": "maná",
}

BASE_SYSTEM_PROMPT = """Eres un traductor especializado en World of Warcraft (español de España, esES).
Traduce del inglés al español natural y preciso, usando la terminología oficial de World of Warcraft en España.

REGLAS ESTRICTAS:
1. Conserva EXACTAMENTE TODOS los marcadores [[TOK_0]], [[TOK_1]], etc. que aparezcan en el texto original, sin omitir ninguno aunque el texto sea corto o repetitivo. No los traduzcas, modifiques ni borres.
2. Si el texto es un nombre corto de habilidad, objeto o rango, sé conciso y natural en español de España.
3. Conserva todos los saltos de línea (\\n) y los puntos finales exactos.
4. Recibirás un objeto JSON {clave: texto_en} y debes responder EXCLUSIVAMENTE con un objeto JSON válido {clave: texto_es} con las mismas claves."""

STOPWORDS_EN = {
    "The", "This", "That", "These", "Those", "Your", "You", "And", "Or",
    "For", "With", "From", "Into", "Upon", "When", "While", "Where", "Each",
    "Every", "All", "Any", "Some", "More", "Less", "Increases", "Reduces",
    "Deals", "Causes", "Grants", "Restores", "Summons", "Allows", "Target",
    "Caster", "Rank", "Melee", "Ranged", "Physical", "Instant", "Passive",
    "Heals", "Healing", "Absorbs", "Lasts", "Inflicts", "Increase",
    "Increased", "Instantly", "Unreliable", "Flee",
}

TOKEN_REGEX = re.compile(
    r"\$\?[a-zA-Z0-9_|]+\[\|[cC][0-9a-fA-F]{8}\]\[\|[cC][0-9a-fA-F]{8}\]"
    r"|\$\?[a-zA-Z0-9_|]+\["
    r"|\]\["
    r"|\]"
    r"|\$\{[^}]+\}"
    r"|\$/\d+;\d*[a-zA-Z]+\d*"
    r"|\$\d+[a-zA-Z]+\d*"
    r"|\$[a-zA-Z]+\d*"
    r"|@[a-zA-Z0-9_:]+@"
    r"|@ext:|:ext@"
    r"|\|[cC][0-9a-fA-F]{8}|\|[rR]"
)



def setup_logger() -> logging.Logger:
    logger = logging.getLogger("coa_spell_dbc_translator")
    logger.setLevel(logging.INFO)
    if logger.handlers:
        return logger

    formatter = logging.Formatter(
        "%(asctime)s | %(levelname)s | %(message)s",
        datefmt="%Y-%m-%d %H:%M:%S",
    )

    console_handler = logging.StreamHandler()
    console_handler.setFormatter(formatter)
    logger.addHandler(console_handler)

    if os.path.dirname(LOG_FILE):
        os.makedirs(os.path.dirname(LOG_FILE), exist_ok=True)

    file_handler = RotatingFileHandler(
        LOG_FILE, maxBytes=5 * 1024 * 1024, backupCount=3, encoding="utf-8"
    )
    file_handler.setFormatter(formatter)
    logger.addHandler(file_handler)
    return logger


logger = setup_logger()


def load_glossary() -> Dict[str, str]:
    """Carga el glosario desde JSON y lo crea con DEFAULT_GLOSSARY si no existe."""
    if not os.path.exists(GLOSSARY_FILE):
        save_glossary(DEFAULT_GLOSSARY)
        return dict(DEFAULT_GLOSSARY)

    try:
        with open(GLOSSARY_FILE, "r", encoding="utf-8") as f:
            data = json.load(f)
        if isinstance(data, dict) and isinstance(data.get("terms"), dict):
            return {
                str(k).strip(): str(v).strip()
                for k, v in data["terms"].items()
                if str(k).strip() and str(v).strip()
            }
        if isinstance(data, dict):
            return {
                str(k).strip(): str(v).strip()
                for k, v in data.items()
                if str(k).strip() and str(v).strip()
            }
    except Exception as exc:
        logger.warning("glossary_load_error | err=%s | usando DEFAULT_GLOSSARY", exc)

    return dict(DEFAULT_GLOSSARY)


def save_glossary(terms: Dict[str, str]) -> None:
    """Guarda el glosario ordenado alfabéticamente."""
    folder = os.path.dirname(GLOSSARY_FILE)
    if folder:
        os.makedirs(folder, exist_ok=True)
    ordered = dict(sorted(terms.items(), key=lambda kv: kv[0].lower()))
    with open(GLOSSARY_FILE, "w", encoding="utf-8") as f:
        json.dump({"terms": ordered}, f, ensure_ascii=False, indent=2)


def add_glossary_term(term_en: str, term_es: str) -> None:
    """Añade o actualiza un término en el glosario en disco."""
    glossary = load_glossary()
    glossary[term_en.strip()] = term_es.strip()
    save_glossary(glossary)


def get_relevant_glossary(texts_en: List[str], glossary: Dict[str, str]) -> Dict[str, str]:
    """Devuelve solo los términos del glosario que aparecen en el lote actual."""
    combined = "\n".join(texts_en)
    matched: Dict[str, str] = {}
    for src_term, dst_term in glossary.items():
        pattern = r"\b" + re.escape(src_term) + r"\b"
        if re.search(pattern, combined, flags=re.IGNORECASE):
            matched[src_term] = dst_term
    return matched


def build_system_prompt(texts_en: List[str], glossary: Dict[str, str]) -> str:
    relevant = get_relevant_glossary(texts_en, glossary)
    if not relevant:
        return BASE_SYSTEM_PROMPT

    lines = [f"- {en} -> {es}" for en, es in relevant.items()]
    glossary_block = "GLOSARIO OBLIGATORIO PARA ESTE LOTE (esES):\n" + "\n".join(lines)
    return f"{BASE_SYSTEM_PROMPT}\n\n{glossary_block}"


def collect_glossary_candidates(
    batch_input: List[Dict[str, str]],
    translated_map: Dict[str, str],
    glossary: Dict[str, str],
) -> None:
    """Detecta expresiones capitalizadas en inglés no cubiertas por el glosario para revisión."""
    if not AUTO_COLLECT_CANDIDATES:
        return

    glossary_lower = {k.lower() for k in glossary}
    found: Dict[str, Dict[str, Any]] = {}

    for item in batch_input:
        key = item["key"]
        en_txt = item["en"]
        es_txt = translated_map.get(key, "")

        # Busca secuencias de 1 a 3 palabras capitalizadas (ej. "Stormwind", "Dire Wolf", "Frost Nova")
        for m in re.finditer(r"\b([A-Z][a-z]{2,}(?:\s+[A-Z][a-z]{2,}){0,2})\b", en_txt):
            phrase = m.group(1).strip()
            first_word = phrase.split()[0]
            if first_word in STOPWORDS_EN or phrase.lower() in glossary_lower:
                continue
            if phrase not in found:
                found[phrase] = {
                    "count": 0,
                    "sample_en": en_txt[:160],
                    "sample_es": es_txt[:160],
                }
            found[phrase]["count"] += 1

    if not found:
        return

    existing: Dict[str, Any] = {}
    if os.path.exists(GLOSSARY_CANDIDATES_FILE):
        try:
            with open(GLOSSARY_CANDIDATES_FILE, "r", encoding="utf-8") as f:
                loaded = json.load(f)
                if isinstance(loaded, dict):
                    existing = loaded
        except Exception:
            existing = {}

    for phrase, info in found.items():
        total_count = int(existing.get(phrase, {}).get("count", 0)) + info["count"]
        if total_count < MIN_CANDIDATE_COUNT and phrase not in existing:
            continue
        if phrase in existing:
            existing[phrase]["count"] = total_count
            if info["sample_es"]:
                existing[phrase]["sample_es"] = info["sample_es"]
        else:
            info["count"] = total_count
            existing[phrase] = info

    folder = os.path.dirname(GLOSSARY_CANDIDATES_FILE)
    if folder:
        os.makedirs(folder, exist_ok=True)
    with open(GLOSSARY_CANDIDATES_FILE, "w", encoding="utf-8") as f:
        json.dump(existing, f, ensure_ascii=False, indent=2)


def is_translatable(text: Optional[str]) -> bool:
    if text is None:
        return False
    stripped = text.strip()
    if not stripped or stripped == "0" or stripped == "UPDATE YOUR CLIENT!":
        return False
    return bool(re.search(r"[A-Za-z]", stripped))


def compute_dbc_hash(
    name_en: Optional[str],
    subtext_en: Optional[str],
    desc_en: Optional[str],
    aura_en: Optional[str],
) -> str:
    payload = "\x00".join(
        [name_en or "", subtext_en or "", desc_en or "", aura_en or ""]
    )
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


def extract_and_protect(text: str) -> Tuple[str, Dict[str, str]]:
    normalized = text.replace("\r\n", "\n")
    token_map: Dict[str, str] = {}

    def _replace(match: re.Match) -> str:
        placeholder = f"[[TOK_{len(token_map)}]]"
        token_map[placeholder] = match.group(0)
        return placeholder

    return TOKEN_REGEX.sub(_replace, normalized), token_map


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
    if isinstance(parsed, dict):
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

    if isinstance(parsed, list):
        out: Dict[str, str] = {}
        for entry in parsed:
            if isinstance(entry, dict) and "key" in entry and "es" in entry:
                out[str(entry["key"])] = str(entry["es"])
        if out:
            return out

    raise ValueError(f"Formato JSON inesperado en respuesta: {type(parsed).__name__}")


def call_ollama_with_retry(
    batch: List[Dict[str, str]],
    glossary: Optional[Dict[str, str]] = None,
    max_retries: int = MAX_RETRIES,
) -> Dict[str, str]:
    if not batch:
        return {}

    active_glossary = glossary if glossary is not None else load_glossary()
    system_prompt = build_system_prompt([item["en"] for item in batch], active_glossary)

    input_map = {item["key"]: item["en"] for item in batch}
    payload = {
        "model": OLLAMA_MODEL,
        "stream": False,
        "format": "json",
        "keep_alive": OLLAMA_KEEP_ALIVE,
        "options": {"temperature": OLLAMA_TEMPERATURE},
        "messages": [
            {"role": "system", "content": system_prompt},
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

            content = (
                body.get("message", {}).get("content")
                if isinstance(body, dict)
                else None
            )
            if not content:
                raise RuntimeError("Respuesta sin message.content")

            translated_map = _parse_json_map_response(content)
            collect_glossary_candidates(batch, translated_map, active_glossary)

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


def translate_paragraph_fallback(
    raw_text: str, glossary: Optional[Dict[str, str]] = None
) -> Tuple[Optional[str], List[str]]:
    paragraphs = raw_text.replace("\r\n", "\n").split("\n\n")
    out_parts: List[str] = []
    for idx, para in enumerate(paragraphs):
        if not para.strip():
            out_parts.append(para)
            continue
        prot, tmap = extract_and_protect(para)
        key = f"p_{idx}"
        res = call_ollama_with_retry(
            [{"key": key, "en": prot}], glossary=glossary, max_retries=2
        )
        restored, errs = validate_and_restore(res.get(key), tmap)
        if errs or restored is None:
            return None, errs
        out_parts.append(restored)
    return "\n\n".join(out_parts), []


def sync_dbc_cache(conn) -> int:
    synced = 0
    with conn.cursor() as cur:
        cur.execute(
            """
            SELECT
                `ID`,
                `Name_Lang_enUS`, `Name_Lang_esES`,
                `NameSubtext_Lang_enUS`, `NameSubtext_Lang_esES`,
                `Description_Lang_enUS`, `Description_Lang_esES`,
                `AuraDescription_Lang_enUS`, `AuraDescription_Lang_esES`
            FROM `spell_dbc`
            """
        )
        rows = cur.fetchall()

        for (
            spell_id,
            name_en,
            name_es,
            sub_en,
            sub_es,
            desc_en,
            desc_es,
            aura_en,
            aura_es,
        ) in rows:
            need_name = is_translatable(name_en) and (
                not name_es
                or name_es.strip() == "UPDATE YOUR CLIENT!"
                or name_es.strip() == name_en.strip()
            )
            need_sub = is_translatable(sub_en) and (
                not sub_es
                or sub_es.strip() == "UPDATE YOUR CLIENT!"
                or sub_es.strip() == sub_en.strip()
            )
            need_desc = is_translatable(desc_en) and (
                not desc_es
                or desc_es.strip() == "UPDATE YOUR CLIENT!"
                or desc_es.strip() == desc_en.strip()
                or len(desc_es.strip()) < 15
            )
            need_aura = is_translatable(aura_en) and (
                not aura_es
                or aura_es.strip() == "UPDATE YOUR CLIENT!"
                or aura_es.strip() == aura_en.strip()
            )

            if not (need_name or need_sub or need_desc or need_aura):
                continue

            src_hash = compute_dbc_hash(
                name_en if need_name else "",
                sub_en if need_sub else "",
                desc_en if need_desc else "",
                aura_en if need_aura else "",
            )

            cur.execute(
                "SELECT `src_hash` FROM `coa_spell_dbc_locale_cache` WHERE `ID` = %s",
                (spell_id,),
            )
            existing = cur.fetchone()

            if existing is None:
                cur.execute(
                    """
                    INSERT INTO `coa_spell_dbc_locale_cache`
                        (`ID`, `src_name_en`, `src_subtext_en`, `src_desc_en`, `src_aura_en`, `src_hash`, `status`)
                    VALUES (%s, %s, %s, %s, %s, %s, 'pending')
                    """,
                    (
                        spell_id,
                        name_en if need_name else None,
                        sub_en if need_sub else None,
                        desc_en if need_desc else None,
                        aura_en if need_aura else None,
                        src_hash,
                    ),
                )
                synced += 1
            elif existing[0] != src_hash:
                cur.execute(
                    """
                    UPDATE `coa_spell_dbc_locale_cache`
                    SET `src_name_en` = %s,
                        `src_subtext_en` = %s,
                        `src_desc_en` = %s,
                        `src_aura_en` = %s,
                        `src_hash` = %s,
                        `status` = 'pending'
                    WHERE `ID` = %s
                    """,
                    (
                        name_en if need_name else None,
                        sub_en if need_sub else None,
                        desc_en if need_desc else None,
                        aura_en if need_aura else None,
                        src_hash,
                        spell_id,
                    ),
                )
                synced += 1

    conn.commit()
    logger.info("sync_dbc_cache_done | synced=%d", synced)
    return synced


def _process_field(
    raw_en: Optional[str],
    field_key: Optional[str],
    key_to_es: Dict[str, str],
    field_map: Dict[str, str],
    glossary: Dict[str, str],
    allow_para_fallback: bool = False,
) -> Tuple[Optional[str], List[str]]:
    if not raw_en or field_key is None:
        return None, []
    final_val, errs = validate_and_restore(key_to_es.get(field_key), field_map)
    if errs and allow_para_fallback and "\n" in raw_en.replace("\r\n", "\n"):
        fb_val, fb_errs = translate_paragraph_fallback(raw_en, glossary=glossary)
        if not fb_errs and fb_val is not None:
            return fb_val, []
    return final_val, errs


def translate_dbc_pending(conn, max_rows: Optional[int] = None) -> None:
    glossary = load_glossary()
    processed = 0

    while True:
        if max_rows is not None and processed >= max_rows:
            break
        limit = BATCH_SIZE if max_rows is None else min(BATCH_SIZE, max_rows - processed)

        with conn.cursor() as cur:
            cur.execute(
                """
                SELECT `ID`, `src_name_en`, `src_subtext_en`, `src_desc_en`, `src_aura_en`
                FROM `coa_spell_dbc_locale_cache`
                WHERE `status` = 'pending'
                ORDER BY `ID` ASC
                LIMIT %s
                """,
                (limit,),
            )
            rows = cur.fetchall()

        if not rows:
            break

        prepared: Dict[int, Dict[str, Any]] = {}
        unique_payload: Dict[str, str] = {}

        for spell_id, n_en, s_en, d_en, a_en in rows:
            fields_info: Dict[str, Any] = {}
            for col_tag, raw_txt in (
                ("name", n_en),
                ("sub", s_en),
                ("desc", d_en),
                ("aura", a_en),
            ):
                if raw_txt:
                    prot, tmap = extract_and_protect(raw_txt)
                    fkey = f"{spell_id}:{col_tag}"
                    if prot not in unique_payload.values():
                        unique_payload[fkey] = prot
                    fields_info[col_tag] = {
                        "key": fkey,
                        "prot": prot,
                        "map": tmap,
                        "raw": raw_txt,
                    }
                else:
                    fields_info[col_tag] = None
            prepared[spell_id] = fields_info

        prot_to_key = {v: k for k, v in unique_payload.items()}
        batch_input = [{"key": k, "en": v} for k, v in unique_payload.items()]

        try:
            raw_res = call_ollama_with_retry(batch_input, glossary=glossary)
        except RuntimeError as exc:
            logger.error("dbc_batch_failed | ids=%s | err=%s", list(prepared.keys()), exc)
            with conn.cursor() as cur:
                for spell_id in prepared:
                    cur.execute(
                        "UPDATE `coa_spell_dbc_locale_cache` SET `status` = 'error' WHERE `ID` = %s",
                        (spell_id,),
                    )
            conn.commit()
            processed += len(rows)
            continue

        key_to_es = dict(raw_res)
        for spell_id, finfo in prepared.items():
            for col_tag in ("name", "sub", "desc", "aura"):
                slot = finfo[col_tag]
                if slot and slot["key"] not in key_to_es:
                    mkey = prot_to_key.get(slot["prot"])
                    if mkey and mkey in raw_res:
                        key_to_es[slot["key"]] = raw_res[mkey]

        with conn.cursor() as cur:
            for spell_id, n_en, s_en, d_en, a_en in rows:
                finfo = prepared[spell_id]
                all_errs: List[str] = []

                n_slot = finfo["name"]
                final_name, n_errs = _process_field(
                    n_en, n_slot["key"] if n_slot else None, key_to_es, n_slot["map"] if n_slot else {}, glossary, False
                )
                all_errs.extend(n_errs)

                s_slot = finfo["sub"]
                final_sub, s_errs = _process_field(
                    s_en, s_slot["key"] if s_slot else None, key_to_es, s_slot["map"] if s_slot else {}, glossary, False
                )
                all_errs.extend(s_errs)

                d_slot = finfo["desc"]
                final_desc, d_errs = _process_field(
                    d_en, d_slot["key"] if d_slot else None, key_to_es, d_slot["map"] if d_slot else {}, glossary, True
                )
                all_errs.extend(d_errs)

                a_slot = finfo["aura"]
                final_aura, a_errs = _process_field(
                    a_en, a_slot["key"] if a_slot else None, key_to_es, a_slot["map"] if a_slot else {}, glossary, True
                )
                all_errs.extend(a_errs)

                if all_errs:
                    logger.warning(
                        "dbc_validation_error | spell_id=%d | reasons=%s",
                        spell_id,
                        "; ".join(all_errs),
                    )
                    cur.execute(
                        "UPDATE `coa_spell_dbc_locale_cache` SET `status` = 'error' WHERE `ID` = %s",
                        (spell_id,),
                    )
                else:
                    if d_en and "\r\n" in d_en and final_desc:
                        final_desc = final_desc.replace("\n", "\r\n")
                    if a_en and "\r\n" in a_en and final_aura:
                        final_aura = final_aura.replace("\n", "\r\n")

                    cur.execute(
                        """
                        UPDATE `coa_spell_dbc_locale_cache`
                        SET `name_es` = %s,
                            `subtext_es` = %s,
                            `desc_es` = %s,
                            `aura_es` = %s,
                            `status` = 'translated'
                        WHERE `ID` = %s
                        """,
                        (final_name, final_sub, final_desc, final_aura, spell_id),
                    )

        conn.commit()
        processed += len(rows)
        logger.info("dbc_batch_committed | processed_so_far=%d", processed)


# def apply_dbc_to_live(conn) -> int:
#     applied = 0
#     with conn.cursor() as cur:
#         cur.execute(
#             """
#             SELECT `ID`, `name_es`, `subtext_es`, `desc_es`, `aura_es`
#             FROM `coa_spell_dbc_locale_cache`
#             WHERE `status` IN ('translated', 'reviewed')
#             """
#         )
#         rows = cur.fetchall()
#         for spell_id, name_es, sub_es, desc_es, aura_es in rows:
#             cur.execute(
#                 """
#                 UPDATE `spell_dbc`
#                 SET
#                     `Name_Lang_esES` = COALESCE(%s, `Name_Lang_esES`),
#                     `NameSubtext_Lang_esES` = COALESCE(%s, `NameSubtext_Lang_esES`),
#                     `Description_Lang_esES` = COALESCE(%s, `Description_Lang_esES`),
#                     `AuraDescription_Lang_esES` = COALESCE(%s, `AuraDescription_Lang_esES`)
#                 WHERE `ID` = %s
#                 """,
#                 (name_es, sub_es, desc_es, aura_es, spell_id),
#             )
#             applied += 1

#     conn.commit()
#     logger.info("apply_dbc_to_live_done | applied=%d", applied)
#     return applied


if __name__ == "__main__":
    conn = pymysql.connect(**DB_CONFIG)
    try:
        sync_dbc_cache(conn)
        translate_dbc_pending(conn, max_rows=50)
        # apply_dbc_to_live(conn)
    finally:
        conn.close()