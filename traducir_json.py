import json
import re
import subprocess
import time
from pathlib import Path
import requests
from collections import Counter

INPUT_JSON = Path("./data/701-800.json")
OUTPUT_SQL = Path("locale_misiones701-800_esES.sql")
PARTIAL_SQL = Path("locale_misiones701-800_esES_parcial.sql")
CACHE_FILE = Path("./data/cache_traduccion_es.json")

OLLAMA_URL = "http://localhost:11434/api/generate"
OLLAMA_TAGS_URL = "http://localhost:11434/api/tags"
OLLAMA_MODEL = "qwen2.5:7b"

# Variables de formato de WoW ($B, $b, $N, $n, $c, $r, $g...;)
TOKEN_RE = re.compile(
    r"(?:\$[Bb]){2,}|\$[Gg][^:;]+:[^;]+;|\$[NnCcRrBb]",
    flags=re.IGNORECASE,
)

# Caracteres chinos / CJK que no deben aparecer en español
CJK_RE = re.compile(r"[\u3400-\u9fff\uf900-\ufaff]")

# Palabras/patrones en inglés que suelen colarse a medias o sin traducir
EN_RESIDUAL_RE = re.compile(
    r"\b(still|in love|Wanted|Master\s*:\s*Mistress|old chap\s*:\s*m'lady|old chap\s*:\s*fair lady)\b",
    flags=re.IGNORECASE,
)

GLOSARIO_WOW = (
    "Glosario de referencia para World of Warcraft (esES):\n"
    "- hops (elaboración/cerveza) -> lúpulo\n"
    "- horseshoes -> herraduras\n"
    "- daffodils -> narcisos\n"
    "- kelp -> algas\n"
    "- comb -> peine\n"
    "- Wanted -> Se busca\n"
    "- Stormwind -> Ventormenta\n"
    "- Goldshire -> Villadorada\n"
    "- Westfall -> Páramos de Poniente\n"
    "- Duskwood -> Bosque del Ocaso\n"
    "- Redridge / Lakeshire -> Montañas Crestagrana / Lakeshire\n"
    "- Mantén nombres propios de NPCs y lugares consistentes (ej. Gryan Stoutmantle, William Pestle, "
    "Marshal Dughan, Magistrate Solomon) salvo los nombres de ciudades/zonas indicados.\n"
    "- NO uses corchetes alrededor de variables ($b, $B, $N, $c, $r, $g...;) ni metas saltos de línea literales.\n"
)

SYSTEM_PROMPT = (
    "Eres un traductor profesional de videojuegos de fantasía (World of Warcraft) del inglés al "
    "español de España (esES). Responde ÚNICAMENTE con la traducción final en español, sin comillas "
    "añadidas, sin notas, sin explicaciones y sin caracteres chinos. Conserva intactos los marcadores "
    "__TOK_0__, __TOK_1__, etc. exactamente donde correspondan."
)

cache: dict[str, str] = (
    json.loads(CACHE_FILE.read_text(encoding="utf-8")) if CACHE_FILE.exists() else {}
)


def asegurar_ollama() -> None:
    try:
        requests.get(OLLAMA_TAGS_URL, timeout=2).raise_for_status()
        return
    except Exception:
        print("Arrancando servidor de Ollama en segundo plano...")
        subprocess.Popen(
            ["ollama", "serve"],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        for _ in range(15):
            time.sleep(1)
            try:
                requests.get(OLLAMA_TAGS_URL, timeout=2).raise_for_status()
                return
            except Exception:
                pass
        raise RuntimeError("No se pudo conectar con Ollama en http://localhost:11434")


def guardar_cache() -> None:
    CACHE_FILE.write_text(
        json.dumps(cache, ensure_ascii=False, indent=2), encoding="utf-8"
    )


def proteger_tokens(texto: str) -> tuple[str, list[str]]:
    tokens: list[str] = []

    def _repl(match: re.Match) -> str:
        idx = len(tokens)
        tokens.append(match.group(0))
        return f"__TOK_{idx}__"

    return TOKEN_RE.sub(_repl, texto), tokens


def restaurar_tokens(texto: str, tokens: list[str]) -> str:
    resultado = texto
    for idx, tok in enumerate(tokens):
        # Cubre __TOK_0__, TOK_0__, __TOK_0, TOK_0, [TOK_0], con espacios o guiones sueltos
        resultado = re.sub(
            rf"\[?\s*_*\s*tok[_\s-]*{idx}\s*_*\s*\]?",
            lambda _m, t=tok: t,
            resultado,
            flags=re.IGNORECASE,
        )
    # Limpia restos de guiones bajos huérfanos pegados a puntuación (longitud fija en look-behind)
    resultado = re.sub(r"(?<![A-Za-z0-9_])_{2,}(?=\s*[,.;:?!])", "", resultado)
    resultado = re.sub(r"(?<=[,.;:?!])(\s*)_{2,}(?![A-Za-z0-9_])", r"\1", resultado)
    # Quita corchetes sueltos pegados justo antes de una variable de WoW (ej. [$b -> $b)
    resultado = re.sub(r"\[(\$[BbNnCcRr]|\$[Gg])", r"\1", resultado)
    # Convierte saltos de línea reales en $b para no romper sentencias SQL
    resultado = re.sub(r"\r?\n+", "$b", resultado)
    return resultado


def limpiar_salida_llm(salida: str, original: str) -> str:
    limpio = salida.strip()
    limpio = re.sub(
        r"^(traducción|translation|español|spanish|respuesta)\s*:\s*",
        "",
        limpio,
        flags=re.IGNORECASE,
    ).strip()
    # Corta si aparece un marcador de rol como "assistant" en su propia línea
    limpio = re.split(r"\r?\n\s*assistant\s*(?:\r?\n|$)", limpio, maxsplit=1, flags=re.IGNORECASE)[0].strip()
    # Corta desde el primer carácter CJK si el modelo empieza a alucinar en chino al final
    m_cjk = CJK_RE.search(limpio)
    if m_cjk and m_cjk.start() > 0:
        limpio = limpio[: m_cjk.start()].rstrip()
    if (
        len(limpio) >= 2
        and limpio[0] == limpio[-1]
        and limpio[0] in {'"', "'"}
        and not (original.startswith(limpio[0]) and original.endswith(limpio[-1]))
    ):
        limpio = limpio[1:-1].strip()
    return limpio


def es_traduccion_valida(original: str, traducido: str, num_tokens: int) -> tuple[bool, str]:
    if not traducido.strip():
        return False, "vacía"
    if CJK_RE.search(traducido):
        return False, "contiene caracteres CJK"
    if re.search(r"(\[\[|\]\]|TOK_\d+|__TOK)", traducido, flags=re.IGNORECASE):
        return False, "quedan marcadores o corchetes"
    if "$B$B$B" in traducido.upper() and "$B$B$B" not in original.upper():
        return False, "saltos $B duplicados"
    if EN_RESIDUAL_RE.search(traducido):
        return False, "quedan términos en inglés sin traducir"
    if len(traducido) > max(120, int(len(original) * 2.2) + 60):
        return False, "longitud excesiva / posible bucle"
    if len(original) > 60 and re.search(
        r"\b(el|la|los|las|un|una|de|del|al|en|con|por|para|y|o|que|su|sus)\s*$",
        traducido.strip(),
        flags=re.IGNORECASE,
    ):
        return False, "posible corte al final"
    if Counter(TOKEN_RE.findall(original)) != Counter(TOKEN_RE.findall(traducido)):
        return False, "marcadores WoW alterados, omitidos o duplicados"
    return True, "ok"


def debe_retraducir_cache(original: str, cacheado: str) -> bool:
    _, tokens = proteger_tokens(original)
    valida, _ = es_traduccion_valida(original, cacheado, len(tokens))
    if not valida:
        return True
    if original.strip() == cacheado.strip() and len(original.split()) >= 3:
        return True
    return False


def invocar_ollama(prompt: str, max_tokens: int, temperatura: float) -> str:
    payload = {
        "model": OLLAMA_MODEL,
        "system": SYSTEM_PROMPT,
        "prompt": prompt,
        "stream": True,
        "keep_alive": "15m",
        "options": {
            "temperature": temperatura,
            "num_ctx": 2048,
            "num_predict": max_tokens,
            "repeat_penalty": 1.15,
        },
    }
    trozos: list[str] = []
    with requests.post(OLLAMA_URL, json=payload, stream=True, timeout=90) as resp:
        resp.raise_for_status()
        for linea in resp.iter_lines(decode_unicode=True):
            if not linea:
                continue
            dato = json.loads(linea)
            if dato.get("response"):
                trozos.append(dato["response"])
            if dato.get("done"):
                break
    return "".join(trozos)


def traducir_texto(texto: str) -> str:
    if not texto or not texto.strip():
        return texto
    if texto in cache and not debe_retraducir_cache(texto, cache[texto]):
        return cache[texto]

    protegido, tokens = proteger_tokens(texto)
    max_tokens = max(180, int(len(protegido.split()) * 2.8) + 40)

    for intento in range(1, 5):
        temp = 0.1 if intento == 1 else 0.0
        pista_vars = (
            f"\n- Debes conservar exactamente {len(tokens)} marcadores __TOK_...__ sin omitir ni duplicar ninguno."
            if tokens
            else ""
        )
        extra_aviso = (
            f"\nIMPORTANTE (intento {intento}): Traduce TODO al español natural sin dejar palabras sueltas en inglés.{pista_vars}"
            if intento > 1
            else ""
        )
        prompt = (
            f"{GLOSARIO_WOW}{extra_aviso}\n"
            "Texto a traducir:\n"
            f"{protegido}"
        )

        try:
            raw = invocar_ollama(prompt, max_tokens=max_tokens, temperatura=temp)
            limpio = limpiar_salida_llm(raw, protegido)
            restaurado = restaurar_tokens(limpio, tokens)
            valida, motivo = es_traduccion_valida(texto, restaurado, len(tokens))

            if valida:
                cache[texto] = restaurado
                guardar_cache()
                return restaurado

            print(f"\n[Reintento {intento}/4 por calidad ({motivo})] en: {texto[:55]!r}")
            print(f"  protegido : {protegido!r}")
            print(f"  limpio    : {limpio!r}")
            print(f"  restaurado: {restaurado!r}")
            time.sleep(1.0)

            print(f"\n[Reintento {intento}/3 por calidad ({motivo})] en: {texto[:55]!r}")
            time.sleep(1.0)
        except Exception as exc:
            espera = min(16.0, 2.0 ** intento)
            print(f"\n[Error Ollama {intento}/3] {exc} -> esperando {espera:.0f}s...")
            time.sleep(espera)

    print(f"\n[Aviso] No se pudo validar traducción para: {texto[:65]!r}. Se mantiene original.")
    return texto


def desescapar_sql(literal_sql: str) -> str:
    interno = literal_sql[1:-1]
    return re.sub(r"\\(.)", r"\1", interno)


def escapar_sql(texto: str) -> str:
    return texto.replace("\\", "\\\\").replace("'", "\\'")


def traducir_bloque(bloque: str) -> str:
    def _reemplazar_qt(match: re.Match) -> str:
        prefix, mid, t_q, o_q, d_q, suffix = match.groups()
        t_es = traducir_texto(desescapar_sql(t_q))
        o_es = traducir_texto(desescapar_sql(o_q))
        d_es = traducir_texto(desescapar_sql(d_q))
        return (
            f"{prefix}{mid}"
            f"'{escapar_sql(t_es)}', "
            f"'{escapar_sql(o_es)}', "
            f"'{escapar_sql(d_es)}'{suffix}"
        )

    def _reemplazar_qor(match: re.Match) -> str:
        prefix, mid, r_q, suffix = match.groups()
        r_es = traducir_texto(desescapar_sql(r_q))
        return f"{prefix}{mid}'{escapar_sql(r_es)}'{suffix}"

    qt_re = re.compile(
        r"^([ \t]*INSERT INTO `quest_template_locale` \(`ID`, `locale`, `Title`, `Objectives`, `Details`, `VerifiedBuild`\) VALUES \()"
        r"(\d+,\s*'esES',\s*)"
        r"('(?:\\.|[^'\\])*'),\s*('(?:\\.|[^'\\])*'),\s*('(?:\\.|[^'\\])*')"
        r"(,\s*\d+\s*\).*)$",
        flags=re.MULTILINE,
    )
    qor_re = re.compile(
        r"^([ \t]*INSERT INTO `quest_offer_reward_locale` \(`ID`, `locale`, `RewardText`, `VerifiedBuild`\) VALUES \()"
        r"(\d+,\s*'esES',\s*)"
        r"('(?:\\.|[^'\\])*')"
        r"(,\s*\d+\s*\).*)$",
        flags=re.MULTILINE,
    )

    salida = qt_re.sub(_reemplazar_qt, bloque)
    salida = qor_re.sub(_reemplazar_qor, salida)
    return salida


def main() -> None:
    if not INPUT_JSON.exists():
        raise FileNotFoundError(f"No se encuentra {INPUT_JSON.resolve()}")

    asegurar_ollama()

    data = json.loads(INPUT_JSON.read_text(encoding="utf-8"))
    rows = data.get("rows", [])
    bloques_sql: list[str] = []

    print(f"Modelo local: {OLLAMA_MODEL} | Entradas en caché: {len(cache)}")

    try:
        for i, row in enumerate(rows, start=1):
            bloque = row.get("bloque_locale_sql", "")
            if bloque:
                bloques_sql.append(traducir_bloque(bloque).rstrip() + "\n")
                if i % 10 == 0 or i == len(rows):
                    print(f"Progreso: {i}/{len(rows)} bloques procesados...")
                    PARTIAL_SQL.write_text("\n".join(bloques_sql), encoding="utf-8")
    finally:
        guardar_cache()
        if bloques_sql:
            PARTIAL_SQL.write_text("\n".join(bloques_sql), encoding="utf-8")

    OUTPUT_SQL.write_text("\n".join(bloques_sql), encoding="utf-8")
    if PARTIAL_SQL.exists():
        PARTIAL_SQL.unlink()
    print(f"Listo. Generado {OUTPUT_SQL.resolve()} con {len(bloques_sql)} bloques.")


if __name__ == "__main__":
    main()