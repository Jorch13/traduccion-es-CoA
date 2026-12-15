import json
import re
from pathlib import Path

# Rutas ajustadas a tu estructura en C:\Games\Traduccion COA
BASE_DIR = Path(__file__).resolve().parent
CACHE_FILE = BASE_DIR / "data" / "cache_traduccion_es.json"
BACKUP_FILE = BASE_DIR / "data" / "cache_traduccion_es.bak.json"
LOG_FILE = BASE_DIR / "data" / "revisar_traduccion.log"

# Archivos SQL ya revisados de las misiones 1 a la 700
SQL_FILES = [
    BASE_DIR / "output" / "locale_misiones1-100_esES.sql",
    BASE_DIR / "output" / "locale_misiones101-200_esES.sql",
    BASE_DIR / "output" / "locale_misiones201-300_esES.sql",
    BASE_DIR / "output" / "locale_misiones301-400_esES.sql",
    BASE_DIR / "output" / "locale_misiones401-500_esES.sql",
    BASE_DIR / "output" / "locale_misiones501-600_esES.sql",
    BASE_DIR / "output" / "locale_misiones601-700_esES.sql",
]

# Patrones de traducciones dudosas o con restos raros que NO queremos meter en la caché
# (y que si aparecen en una entrada existente de la caché permiten reemplazarla si el SQL viene limpio)
PATRONES_SOSPECHOSOS = re.compile(
    r"("
    r"\[endif\]|\*/\$/|\bñúmelo\b|\bòpennelo\b|\bñoño\b|\bghouls?\b|\bmurlocos?\b|"
    r"\b(sandario|ñúmalas|Matear|raptoresco|raptoreso|Bookie Herod|Maestro Cañíster|"
    r"ñóñi|ñúlas|ñállalo|ñierra|huella dactilar|resfriado|Bolseado|"
    r"Breve de|Lagoeshire|Orochico|Orochisgo|Pahari|Fílmica|fílmaco|"
    r"taintos|puentes fue|molinería|Comavértebras|Clase Negra|Campeones Negra de Rocha)\b|"
    r"\bLos delfines los elegí\b"
    r")",
    flags=re.IGNORECASE,
)

SQL_STR_LIT = r"'(?:''|\\.|[^'\\])*'"

QT_PATTERN = re.compile(
    rf"INSERT INTO\s+`?quest_template_locale`?\s*\(\s*`?ID`?\s*,\s*`?locale`?\s*,\s*`?Title`?\s*,\s*`?Objectives`?\s*,\s*`?Details`?\s*,\s*`?VerifiedBuild`?\s*\)\s*VALUES\s*\(\s*(\d+)\s*,\s*'[^']*'\s*,\s*({SQL_STR_LIT})\s*,\s*({SQL_STR_LIT})\s*,\s*({SQL_STR_LIT})\s*,\s*\d+\s*\)",
    flags=re.IGNORECASE | re.DOTALL,
)

QOR_PATTERN = re.compile(
    rf"INSERT INTO\s+`?quest_offer_reward_locale`?\s*\(\s*`?ID`?\s*,\s*`?locale`?\s*,\s*`?RewardText`?\s*,\s*`?VerifiedBuild`?\s*\)\s*VALUES\s*\(\s*(\d+)\s*,\s*'[^']*'\s*,\s*({SQL_STR_LIT})\s*,\s*\d+\s*\)",
    flags=re.IGNORECASE | re.DOTALL,
)


def desescapar_sql_literal(literal: str) -> str:
    """Convierte un literal SQL '...' (con '' o \\') al texto plano real."""
    interno = literal[1:-1]
    interno = interno.replace("''", "'").replace("\\'", "'").replace('\\"', '"')
    interno = interno.replace("\\\\", "\\")
    return interno


def extraer_campos_sql_por_id(sql_text: str) -> dict[tuple[int, str], str]:
    """Extrae (ID, campo) -> valor desde sentencias INSERT de quest_template_locale y quest_offer_reward_locale."""
    datos: dict[tuple[int, str], str] = {}

    for m in QT_PATTERN.finditer(sql_text):
        qid = int(m.group(1))
        datos[(qid, "Title")] = desescapar_sql_literal(m.group(2))
        datos[(qid, "Objectives")] = desescapar_sql_literal(m.group(3))
        datos[(qid, "Details")] = desescapar_sql_literal(m.group(4))

    for m in QOR_PATTERN.finditer(sql_text):
        qid = int(m.group(1))
        datos[(qid, "RewardText")] = desescapar_sql_literal(m.group(2))

    return datos


def cargar_json_originales() -> dict[tuple[int, str], str]:
  """Extrae textos originales en inglés desde bloque_locale_sql de los JSON en ./data/."""
  originales: dict[tuple[int, str], str] = {}
  for json_path in sorted((BASE_DIR / "data").glob("*.json")):
    if "cache" in json_path.name.lower() or json_path.name.endswith(".bak.json"):
      continue
    try:
      payload = json.loads(json_path.read_text(encoding="utf-8"))
    except Exception as exc:
      print(f"Aviso: no se pudo leer {json_path.name}: {exc}")
      continue

    if isinstance(payload, list):
      rows = payload
    elif isinstance(payload, dict):
      rows = payload.get("rows", [])
    else:
      rows = []

    if not isinstance(rows, list):
      continue

    for row in rows:
      if not isinstance(row, dict):
        continue
      bloque = row.get("bloque_locale_sql")
      if isinstance(bloque, str) and bloque.strip():
        originales.update(extraer_campos_sql_por_id(bloque))
  return originales


def main() -> None:
    if not CACHE_FILE.exists():
        raise FileNotFoundError(f"No existe {CACHE_FILE}")

    cache_actual: dict[str, str] = json.loads(CACHE_FILE.read_text(encoding="utf-8"))

    # Copia de seguridad antes de tocar nada
    BACKUP_FILE.write_text(
        json.dumps(cache_actual, ensure_ascii=False, indent=2),
        encoding="utf-8",
    )

    originales = cargar_json_originales()
    traducidos_totales: dict[tuple[int, str], str] = {}

    for sql_path in SQL_FILES:
        if sql_path.exists():
            traducidos_totales.update(
                extraer_campos_sql_por_id(sql_path.read_text(encoding="utf-8"))
            )
        else:
            print(f"Aviso: no existe {sql_path}")

    anadidos = 0
    reparados_en_cache = 0
    omitidos_sospechosos = 0
    sin_original = 0
    avisos_log: list[str] = []

    for clave_id_campo, texto_es in traducidos_totales.items():
        texto_en = originales.get(clave_id_campo)
        if not texto_en:
            sin_original += 1
            continue
        if not texto_es.strip():
            continue

        if PATRONES_SOSPECHOSOS.search(texto_es):
            omitidos_sospechosos += 1
            avisos_log.append(
                f"[SOSPECHOSO OMITIDO] {clave_id_campo} | EN: {texto_en[:90]!r} | ES: {texto_es[:120]!r}"
            )
            continue

        if texto_en not in cache_actual:
            cache_actual[texto_en] = texto_es
            anadidos += 1
        else:
            actual_es = cache_actual[texto_en]
            if not actual_es.strip() or PATRONES_SOSPECHOSOS.search(actual_es):
                cache_actual[texto_en] = texto_es
                reparados_en_cache += 1
            elif actual_es != texto_es:
                avisos_log.append(
                    f"[DIFERENCIA CONSERVADA] {clave_id_campo} | EN: {texto_en[:80]!r}\n"
                    f"    CACHÉ : {actual_es}\n"
                    f"    SQL   : {texto_es}"
                )

    CACHE_FILE.write_text(
        json.dumps(cache_actual, ensure_ascii=False, indent=2),
        encoding="utf-8",
    )

    LOG_FILE.write_text("\n".join(avisos_log) + ("\n" if avisos_log else ""), encoding="utf-8")

    print(f"Respaldo guardado en: {BACKUP_FILE}")
    print(f"Entradas nuevas añadidas: {anadidos}")
    print(f"Entradas rotas/vacías reparadas en caché: {reparados_en_cache}")
    print(f"Entradas omitidas por patrón sospechoso: {omitidos_sospechosos}")
    print(f"Entradas SQL sin original encontrado en JSON: {sin_original}")
    print(f"Diferencias/incidencias anotadas en: {LOG_FILE} ({len(avisos_log)} líneas)")
    print(f"Total en caché: {len(cache_actual)}")


if __name__ == "__main__":
    main()