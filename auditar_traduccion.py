import argparse
import json
import re
from pathlib import Path

CACHE_FILE = Path("./data/cache_traduccion_es.json")
SQL_FILE = Path("locale_misiones701-800_esES.sql")

CHINO_RE = re.compile(r"[\u4e00-\u9fff\u3400-\u4dbf]")
TOK_ROTO_RE = re.compile(r"(\[\[|\bTOK_\d+\b|\(TOK_\d+\))", re.IGNORECASE)
VAR_WOW_RE = re.compile(r"\$[BbNnCcRr]")


def auditar_cache(data: dict[str, str]) -> list[tuple[str, str, list[str]]]:
    hallazgos: list[tuple[str, str, list[str]]] = []
    for orig, trad in data.items():
        motivos: list[str] = []
        if CHINO_RE.search(trad):
            motivos.append("caracteres chinos")
        if TOK_ROTO_RE.search(trad):
            motivos.append("placeholder/corchete roto")
        if len(VAR_WOW_RE.findall(orig)) != len(VAR_WOW_RE.findall(trad)):
            motivos.append("cambio en variables WoW ($B/$N/$c)")
        if orig.strip() == trad.strip() and len(orig.split()) >= 3:
            motivos.append("sin traducir (igual al original)")
        if len(trad) > len(orig) * 2.0 + 50:
            motivos.append("texto inflado/repetido")
        if trad.rstrip().endswith(("para que", "y luego", "con el", "de la", "en el")):
            motivos.append("posible corte al final")
        if motivos:         
            hallazgos.append((orig, trad, motivos))
    return hallazgos


def auditar_sql(sql_path: Path) -> list[tuple[int, str, list[str]]]:
    if not sql_path.exists():
        return []
    hallazgos: list[tuple[int, str, list[str]]] = []
    mision_actual = 0
    mision_re = re.compile(r"-- === MISION ID:\s*(\d+)")

    for num_linea, linea in enumerate(
        sql_path.read_text(encoding="utf-8").splitlines(), start=1
    ):
        m = mision_re.search(linea)
        if m:
            mision_actual = int(m.group(1))
        if not linea.startswith("INSERT INTO"):
            continue
        motivos: list[str] = []
        if CHINO_RE.search(linea):
            motivos.append("caracteres chinos")
        if TOK_ROTO_RE.search(linea):
            motivos.append("placeholder/corchete roto")
        if "<SIN_RECOMPENZA>" in linea or "<SIN_RECOMPENSA>" in linea:
            motivos.append("marcador <SIN_RECOMPENZA>")
        if motivos:
            hallazgos.append((mision_actual, f"Línea {num_linea}", motivos))
    return hallazgos


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Audita y limpia entradas sospechosas de cache_traduccion_es.json"
    )
    parser.add_argument(
        "--limpiar",
        action="store_true",
        help="Elimina de cache_traduccion_es.json las entradas con problemas detectados",
    )
    args = parser.parse_args()

    if CACHE_FILE.exists():
        cache_data: dict[str, str] = json.loads(CACHE_FILE.read_text(encoding="utf-8"))
        problemas_cache = auditar_cache(cache_data)
        print(f"=== CACHÉ ({len(cache_data)} entradas) -> {len(problemas_cache)} sospechosas ===")
        for orig, trad, motivos in problemas_cache:
            print(f"\n• Motivos: {', '.join(motivos)}")
            print(f"  ORIG: {orig[:110]}{'...' if len(orig) > 110 else ''}")
            print(f"  TRAD: {trad[:110]}{'...' if len(trad) > 110 else ''}")

        if args.limpiar and problemas_cache:
            backup = CACHE_FILE.with_suffix(".bak.json")
            backup.write_text(
                json.dumps(cache_data, ensure_ascii=False, indent=2), encoding="utf-8"
            )
            for orig, _, _ in problemas_cache:
                cache_data.pop(orig, None)
            CACHE_FILE.write_text(
                json.dumps(cache_data, ensure_ascii=False, indent=2), encoding="utf-8"
            )
            print(
                f"\nLimpiadas {len(problemas_cache)} entradas de {CACHE_FILE.name} "
                f"(copia en {backup.name}). Quedan {len(cache_data)}."
            )
    else:
        print(f"No existe {CACHE_FILE}")

    problemas_sql = auditar_sql(SQL_FILE)
    print(f"\n=== SQL ({SQL_FILE.name}) -> {len(problemas_sql)} líneas con problemas ===")
    for mid, ubicacion, motivos in problemas_sql:
        print(f"• Misión {mid} ({ubicacion}): {', '.join(motivos)}")


if __name__ == "__main__":
    main()