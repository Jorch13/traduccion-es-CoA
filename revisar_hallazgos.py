import argparse
import json
from collections import Counter, defaultdict
from pathlib import Path

REPORT_DEFAULT = Path("output/reporte_cobertura.json")


def cargar_reporte(ruta: Path) -> dict:
    if not ruta.exists():
        raise FileNotFoundError(
            f"No existe {ruta}. Ejecuta primero: python -X utf8 validar_traduccion.py --report {ruta}"
        )
    return json.loads(ruta.read_text(encoding="utf-8"))


def extraer_quest_id(hallazgo: dict) -> int | None:
    for clave in ("quest_id", "id", "ID"):
        val = hallazgo.get(clave)
        if isinstance(val, int):
            return val
        if isinstance(val, str) and val.isdigit():
            return int(val)
    return None


def resumen(datos: dict) -> None:
    hallazgos = datos.get("findings", [])
    errores = [f for f in hallazgos if f.get("severity") == "error"]
    avisos = [f for f in hallazgos if f.get("severity") == "warning"]

    print("Cobertura:", datos.get("coverage"))
    print("Errores por código:", dict(Counter(f.get("code") for f in errores)))
    print("Avisos por código:", dict(Counter(f.get("code") for f in avisos)))
    print("Errores por archivo:", dict(Counter(f.get("path") for f in errores)))


def listar(
    datos: dict,
    severidad: str | None = None,
    codigo: str | None = None,
    archivo: str | None = None,
    limite: int | None = 50,
    solo_ids: bool = False,
) -> None:
    hallazgos = datos.get("findings", [])
    filtrados = []
    for f in hallazgos:
        if severidad and f.get("severity") != severidad:
            continue
        if codigo and f.get("code") != codigo:
            continue
        if archivo and archivo.lower() not in str(f.get("path", "")).lower():
            continue
        filtrados.append(f)

    if solo_ids:
        ids = sorted({qid for f in filtrados if (qid := extraer_quest_id(f)) is not None})
        print(f"IDs únicos ({len(ids)}): {ids}")
        return

    print(f"Coincidencias: {len(filtrados)}" + (f" (mostrando hasta {limite})" if limite else ""))
    por_archivo: dict[str, list[dict]] = defaultdict(list)
    for f in filtrados[:limite] if limite else filtrados:
        por_archivo[str(f.get("path", "sin_ruta"))].append(f)

    for ruta, items in por_archivo.items():
        print(f"\n=== {ruta} ({len(items)}) ===")
        for item in items:
            sev = item.get("severity", "?")
            cod = item.get("code", "?")
            qid = extraer_quest_id(item)
            campo = item.get("field") or item.get("column") or ""
            msg = item.get("message") or item.get("detail") or ""
            prefijo = f"[{sev}:{cod}]"
            if qid is not None:
                prefijo += f" Quest {qid}"
            if campo:
                prefijo += f" ({campo})"
            print(f"  {prefijo}: {msg}")


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Resume y filtra errores y avisos desde reporte_cobertura.json"
    )
    parser.add_argument("--reporte", type=Path, default=REPORT_DEFAULT)
    parser.add_argument("--severidad", choices=["error", "warning"], help="Filtra por severidad")
    parser.add_argument("--codigo", help="Filtra por código (ej. missing, untranslated, placeholder, terminology)")
    parser.add_argument("--archivo", help="Filtra por subcadena de ruta de archivo")
    parser.add_argument("--limite", type=int, default=50, help="Máximo de hallazgos a mostrar (0 = todos)")
    parser.add_argument("--ids", action="store_true", help="Muestra solo los IDs de misión únicos si vienen en el reporte")
    parser.add_argument("--resumen", action="store_true", help="Muestra únicamente el resumen global")
    args = parser.parse_args()

    datos = cargar_reporte(args.reporte)
    limite = None if args.limite == 0 else args.limite

    if args.resumen:
        resumen(datos)
    else:
        resumen(datos)
        print("-" * 60)
        listar(
            datos,
            severidad=args.severidad,
            codigo=args.codigo,
            archivo=args.archivo,
            limite=limite,
            solo_ids=args.ids,
        )


if __name__ == "__main__":
    main()