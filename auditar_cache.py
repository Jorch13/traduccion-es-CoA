import argparse
import collections
import json
import re
from datetime import datetime
from pathlib import Path

DEFAULT_CACHE = Path("./data/cache_traduccion_es.json")
DEFAULT_REPORT = Path("./reports/reporte_auditoria.md")

BAD_CALQUES_RE = re.compile(
    r"\b("
    r"spire|dire|moltencore|core vientre ardiente|nube de man[aá]|"
    r"trepiede|pululador|gnomereng[aá]n|gnomer[eé]geno|maraud[oó]n|"
    r"cuchillablack|cascospinoso|vylentongue|celebrael"
    r")\b",
    re.IGNORECASE,
)

UNTRANSLATED_TERMS_RE = re.compile(
    r"\b("
    r"blackrock|deadmines|gnomeregan|maraudon|onyxia|molten core|dire maul|"
    r"open\s*world|warder|pyromancer|shadow hunter|quartermaster|war master|"
    r"warchief|tinkerer|harbinger|overlord|captain|lord|lady|king|princess|"
    r"the beast|the harvester|the incinerator|the destroyer|the cursed"
    r")\b",
    re.IGNORECASE,
)

GLUED_WORDS_RE = re.compile(r"\b[A-Z][a-z]{4,}(?:the|of|and)[A-Z][a-z]+\b")
DOUBLE_SPACE_RE = re.compile(r"  +")
CJK_RE = re.compile(r"[\u4e00-\u9fff\u3400-\u4dbf]")
ADJACENT_WORD_RE = re.compile(r"\b([A-Za-zÀ-ÿ0-9']+)\s+\1\b", re.IGNORECASE)
ZONE_PREFIX_RE = re.compile(
    r"^(Manastorm\s+(?:Black\s*Rock\s*Spire|Blackrock\s*Spire|Blackrockspire|"
    r"Black\s*Rock\s*Depths|Blackrock\s*Depths|Deadmines|Dire\s*Maul|Diremaul|"
    r"Gnomeregan|Maraudon|Molten\s*Core|Moltencore|Onyxia(?:'s)?\s*Lair|Open\s*World|Openworld))",
    re.IGNORECASE,
)

PROPER_NOUN_EXACT = {
    "aeris landing", "agama gor", "agol watha", "ala taclar", "ameth aran",
    "an daroth", "an owyn", "an telas", "aq 20", "aq 40", "atalzul pve",
    "azerothdev bb", "bael modan", "bashal aran", "caer darrow", "drak agal",
    "drak mabwa", "drak sotra", "druk thar", "dubra jin", "dun algaz",
    "dun argol", "dun garok", "dun mandarr", "dun modr", "dun niffelem",
    "ethel rethor", "feralas 1764", "feralas pve", "gnomeregan", "heb drakkar",
    "heb valok", "hiri watha", "jintha alor", "k 3", "kaldros pve",
    "malaka jin", "mazra alor", "morlos aran", "murder eow", "naxxramas 535",
    "nethander stead", "newnerub 910", "olsens farthing", "onyxia",
    "quel thalas", "scott test", "seradane 887", "setis pve", "shadra alor",
    "shaol watha", "sty la", "tanaris 1767", "test ffa", "tethris aran",
    "thor modan", "tor watha", "ulduar 1758", "valkyrion 1758", "veil lashh",
    "veil lithic", "veil rhaze", "veil ruuan", "veil shalas", "veil shienor",
    "veil skith", "veil vekh", "westfall 1769", "wonka wonka", "zeb halak",
    "zeb nowa", "zeb sora", "zeb tela", "zeb watha", "zeth gor", "zim abwa",
    "zim rhuk", "zim torga", "zin nzothi", "zol heb", "zul aman", "zul drak",
    "zul farrak", "zul gurub", "zun watha",
}


def is_protected_proper_noun(text: str) -> bool:
    t = " ".join(text.strip().lower().split())
    if t in PROPER_NOUN_EXACT:
        return True
    if re.match(r"^(?:instance|aq|k)\s+\d+$", t):
        return True
    if re.match(r"^[a-zà-öø-ÿ'\-]+(?:\s+[a-zà-öø-ÿ'\-]+)*\s+\d{3,4}$", t):
        return True
    if re.match(r"^(?:veil|zeb|zim|zul|zun|zol|zin)\s+[a-zà-öø-ÿ'\-]+$", t):
        return True
    if re.search(r"\b(?:pve|ffa|bb)\b", t):
        return True
    return False


def unescape_slashes(text: str) -> str:
    return text.replace(r"\'", "'").replace(r'\"', '"')


def normalize_key(text: str) -> str:
    cleaned = unescape_slashes(text)
    cleaned = re.sub(r"[^a-z0-9'áéíóúüñ]+", " ", cleaned.casefold()).strip()
    return re.sub(r"\s+", " ", cleaned)


def has_repeated_phrase(text: str) -> bool:
    tokens = normalize_key(text).split()
    if len(tokens) < 4:
        return False
    for size in range(2, min(6, len(tokens) // 2) + 1):
        for i in range(len(tokens) - size * 2 + 1):
            if tokens[i : i + size] == tokens[i + size : i + size * 2]:
                return True
    return False


def load_cache(path: Path) -> dict[str, str]:
    if not path.exists():
        raise FileNotFoundError(f"No existe el archivo de caché: {path}")
    data = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(data, dict):
        raise ValueError("La caché debe ser un objeto JSON clave: valor.")
    return {str(k): str(v) for k, v in data.items()}


def save_cache(path: Path, cache: dict[str, str]) -> Path:
    backup = path.with_name(f"{path.stem}.audit_bak{path.suffix}")
    backup.write_text(
        json.dumps(load_cache(path), ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    path.write_text(
        json.dumps(cache, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    return backup


def find_doubles(
    cache: dict[str, str], include_aligned_short: bool = False
) -> tuple[dict[str, list[list[str]]], list[list[str]]]:
    doubles: dict[str, list[list[str]]] = collections.defaultdict(list)
    diff_translations: list[list[str]] = []

    by_norm_key: dict[str, list[str]] = collections.defaultdict(list)
    by_norm_trad: dict[str, list[str]] = collections.defaultdict(list)
    by_zone: dict[str, dict[str, list[str]]] = collections.defaultdict(
        lambda: collections.defaultdict(list)
    )

    zonas_es = [
        "cumbre de roca negra",
        "las minas de la muerte",
        "la masacre",
        "gnomeregan",
        "maraudon",
        "núcleo de magma",
        "mundo abierto",
    ]

    for orig, trad in cache.items():
        nk = normalize_key(orig)
        if nk:
            by_norm_key[nk].append(orig)

        nt = normalize_key(trad)
        if nt and len(nt) >= 4:
            by_norm_trad[nt].append(orig)

        zm = ZONE_PREFIX_RE.match(unescape_slashes(orig).strip())
        if zm:
            zone_norm = normalize_key(zm.group(1)).replace("moltencore", "molten core")
            trad_norm = normalize_key(trad)
            detectada = next((z for z in zonas_es if z in trad_norm), trad_norm)
            by_zone[zone_norm][normalize_key(detectada)].append(orig)

    for nk, keys in by_norm_key.items():
        if len(keys) <= 1:
            continue
        distinct_trads = {normalize_key(cache[k]) for k in keys}
        if len(distinct_trads) > 1:
            diff_translations.append(keys)
            doubles["clave_duplicada_normalizada"].append(keys)
        elif include_aligned_short or len(nk.split()) > 6:
            doubles["clave_duplicada_normalizada"].append(keys)

    for nt, keys in by_norm_trad.items():
        if len(keys) > 1:
            if include_aligned_short or any(len(normalize_key(k).split()) > 6 for k in keys):
                doubles["traduccion_duplicada"].append(keys)

    for zone_norm, trad_map in by_zone.items():
        if len(trad_map) > 1:
            flat_keys = [k for ks in trad_map.values() for k in ks]
            doubles["zona_con_multiples_traducciones"].append(flat_keys)

    return doubles, diff_translations


def audit_entries(
    cache: dict[str, str],
    min_words: int | None = None,
    max_words: int | None = None,
    skip_reasons: set[str] | None = None,
    include_aligned_short: bool = False,
) -> tuple[dict[str, list[str]], dict[str, list[list[str]]], list[list[str]]]:
    skip = skip_reasons or set()

    def in_word_range(key: str) -> bool:
        wc = len(unescape_slashes(key).split())
        if min_words is not None and wc < min_words:
            return False
        if max_words is not None and wc > max_words:
            return False
        return True

    filtered_cache = {k: v for k, v in cache.items() if in_word_range(k)}

    findings: dict[str, list[str]] = {}
    doubles, diff_translations = find_doubles(
        filtered_cache, include_aligned_short=include_aligned_short
    )

    double_key_reasons: dict[str, set[str]] = collections.defaultdict(set)
    for reason, groups in doubles.items():
        for grp in groups:
            for k in grp:
                double_key_reasons[k].add(reason)
    for grp in diff_translations:
        for k in grp:
            double_key_reasons[k].add("duplicado_con_traduccion_distinta")

    for orig, trad in filtered_cache.items():
        orig_u = unescape_slashes(orig).strip()
        trad_u = unescape_slashes(trad).strip()
        protected = is_protected_proper_noun(orig_u)
        reasons: list[str] = []

        if not trad_u:
            reasons.append("vacia")
        if CJK_RE.search(trad_u):
            reasons.append("caracteres_cjk")
        if (
            trad_u.casefold() == orig_u.casefold()
            and len(orig_u.split()) >= 2
            and not protected
        ):
            reasons.append("identica_al_original")
        if BAD_CALQUES_RE.search(trad_u):
            reasons.append("calco_o_traduccion_rara")
        if UNTRANSLATED_TERMS_RE.search(trad_u) and not protected:
            reasons.append("termino_ingles_sin_traducir")
        if GLUED_WORDS_RE.search(orig_u) or GLUED_WORDS_RE.search(trad_u):
            reasons.append("palabras_pegadas")
        if DOUBLE_SPACE_RE.search(trad_u):
            reasons.append("doble_espacio")
        if (
            (ADJACENT_WORD_RE.search(trad_u) or ADJACENT_WORD_RE.search(orig_u))
            and not protected
        ):
            reasons.append("palabra_repetida_seguida")
        if has_repeated_phrase(trad_u):
            reasons.append("frase_repetida_en_cadena")
        if orig in double_key_reasons:
            reasons.extend(sorted(double_key_reasons[orig]))

        reasons = [r for r in reasons if r not in skip]
        if reasons:
            findings[orig] = reasons

    return findings, doubles, diff_translations


def build_markdown_report(
    cache_path: Path,
    total_audited: int,
    cache: dict[str, str],
    findings: dict[str, list[str]],
    doubles: dict[str, list[list[str]]],
    diff_translations: list[list[str]],
    cleaned_count: int = 0,
    backup_path: Path | None = None,
) -> str:
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    reason_counts: collections.Counter[str] = collections.Counter()
    for reasons in findings.values():
        for r in reasons:
            reason_counts[r] += 1

    lines: list[str] = [
        "# Reporte de Auditoría de Caché — Teleports / NPCs",
        "",
        f"- **Fecha:** {now}",
        f"- **Archivo de caché:** `{cache_path}`",
        f"- **Total de entradas auditadas:** {total_audited}",
        f"- **Entradas marcadas:** {len(findings)}",
        f"- **Entradas limpiadas en esta ejecución:** {cleaned_count}",
    ]
    if backup_path is not None:
        lines.append(f"- **Copia de seguridad:** `{backup_path}`")

    lines.extend([
        "",
        "## Resumen por motivo",
        "",
        "| Motivo | Cantidad |",
        "| --- | ---: |",
    ])
    if reason_counts:
        for reason, total in reason_counts.most_common():
            lines.append(f"| `{reason}` | {total} |")
    else:
        lines.append("| *Sin hallazgos* | 0 |")

    lines.extend([
        "",
        "## Duplicados con traducción distinta (revisión prioritaria)",
        "",
    ])
    if diff_translations:
        for idx, grp in enumerate(diff_translations, start=1):
            lines.append(f"**Grupo {idx}:**")
            for k in grp:
                lines.append(f"- `{k}` -> *{cache.get(k, '')}*")
            lines.append("")
    else:
        lines.append("No se detectaron claves duplicadas con traducciones distintas.")
        lines.append("")

    lines.extend([
        "## Hallazgos de cosas dobles",
        "",
    ])
    if doubles:
        for dtype, groups in doubles.items():
            lines.append(f"### `{dtype}` ({len(groups)} grupos)")
            lines.append("")
            for idx, grp in enumerate(groups, start=1):
                lines.append(f"**Grupo {idx}:**")
                for k in grp:
                    tr_val = cache.get(k, "")
                    lines.append(f"- `{k}` -> *{tr_val}*")
                lines.append("")
    else:
        lines.append("No se detectaron duplicados ni repeticiones dobles.")
        lines.append("")

    lines.extend([
        "## Detalle de entradas marcadas",
        "",
    ])
    if findings:
        for orig, reasons in findings.items():
            motivos_fmt = ", ".join(f"`{r}`" for r in reasons)
            lines.append(f"- **{orig}** ({motivos_fmt})")
            lines.append(f"  - Traducción actual: `{cache.get(orig, '')}`")
    else:
        lines.append("No hay entradas marcadas con los filtros actuales.")

    lines.append("")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Audita entradas, cosas dobles y genera un reporte detallado de la caché."
    )
    parser.add_argument("--cache", type=Path, default=DEFAULT_CACHE, help="Ruta a la caché JSON")
    parser.add_argument("--report", type=Path, default=DEFAULT_REPORT, help="Ruta del reporte Markdown")
    parser.add_argument("--min-words", type=int, default=None, help="Limita la auditoría a claves con >= N palabras")
    parser.add_argument("--max-words", type=int, default=None, help="Limita la auditoría a claves con <= N palabras")
    parser.add_argument("--reason", nargs="*", help="Filtra solo por ciertos motivos")
    parser.add_argument("--skip-reason", nargs="*", default=[], help="Omite ciertos motivos del reporte")
    parser.add_argument(
        "--include-aligned-short",
        action="store_true",
        help="Incluye duplicados cortos (<=6 palabras) cuya traducción ya coincide",
    )
    parser.add_argument(
        "--clean",
        action="store_true",
        help="Elimina de la caché las entradas marcadas (crea copia de seguridad)",
    )
    args = parser.parse_args()

    cache = load_cache(args.cache)
    findings, doubles, diff_translations = audit_entries(
        cache,
        min_words=args.min_words,
        max_words=args.max_words,
        skip_reasons=set(args.skip_reason),
        include_aligned_short=args.include_aligned_short,
    )

    if args.reason:
        allowed = set(args.reason)
        findings = {
            k: [r for r in v if r in allowed]
            for k, v in findings.items()
            if any(r in allowed for r in v)
        }

    total_audited = len(
        [
            k
            for k in cache
            if (args.min_words is None or len(unescape_slashes(k).split()) >= args.min_words)
            and (args.max_words is None or len(unescape_slashes(k).split()) <= args.max_words)
        ]
    )

    cleaned_count = 0
    backup_path: Path | None = None
    if args.clean and findings:
        cleaned_count = len(findings)
        for orig in findings:
            del cache[orig]
        backup_path = save_cache(args.cache, cache)

    report_md = build_markdown_report(
        cache_path=args.cache,
        total_audited=total_audited,
        cache=cache,
        findings=findings,
        doubles=doubles,
        diff_translations=diff_translations,
        cleaned_count=cleaned_count,
        backup_path=backup_path,
    )
    args.report.parent.mkdir(parents=True, exist_ok=True)
    args.report.write_text(report_md, encoding="utf-8")

    print(
        f"Auditadas: {total_audited} | Marcadas: {len(findings)} | "
        f"Duplicados con trad. distinta: {len(diff_translations)} | Limpiadas: {cleaned_count}"
    )
    print(f"Reporte guardado en: {args.report}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())