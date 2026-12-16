#!/usr/bin/env python3
"""Compara los SQL traducidos con los originales y valida su integridad."""
import argparse
import collections
import json
import re
import sys
from dataclasses import asdict, dataclass
from pathlib import Path
ROOT = Path(__file__).resolve().parent
SOURCE_DIR = ROOT / "data"
OUTPUT_DIR = ROOT / "output"
GLOSSARY_FILE = SOURCE_DIR / "glosario_esES.json"
TABLE_FIELDS = {
    "quest_template_locale": ("Title", "Objectives", "Details"),
    "quest_offer_reward_locale": ("RewardText",),
}
STATEMENT_RE = re.compile(
    r"INSERT\s+INTO\s+`?(?P<table>[A-Za-z0-9_]+)`?\s*"
    r"\((?P<columns>.*?)\)\s*VALUES\s*\((?P<values>.*?)"
    r"\)\s*(?:AS\s+new_vals\s+)?ON\s+DUPLICATE\s+KEY",
    re.IGNORECASE | re.DOTALL,
)
COLUMN_RE = re.compile(r"`?([A-Za-z0-9_]+)`?")
SQL_STRING_RE = re.compile(r"'(?:''|\\.|[^'\\])*'")
PLACEHOLDER_RE = re.compile(
    r"\$[BbNnCcRr]|"
    r"\$[Gg][^:;]+:[^;]+;|"
    r"\$[Bb]\$[Bb]|"
    r"%\d*\$?[sdif]|"
    r"\{[A-Za-z_][A-Za-z0-9_]*\}|\{\d+\}",
    re.IGNORECASE,
)
WOW_COMMAND_RE = re.compile(r"\|(?:c[0-9a-fA-F]{8}|r|H[^|]*|h|T[^|]*|t|A[^|]*|a)")
HTML_TAG_RE = re.compile(r"</?[A-Za-z][^<>]*>")
BROKEN_TOKEN_RE = re.compile(r"__TOK|TOK_\d+|\[\[|\]\]", re.IGNORECASE)
@dataclass(frozen=True)
class Entry:
    value: str
    path: str
@dataclass(frozen=True)
class Finding:
    severity: str
    code: str
    message: str
    path: str
    quest_id: int | None = None
    field: str | None = None
def decode_utf8(path: Path) -> str:
    try:
        text = path.read_text(encoding="utf-8")
    except UnicodeDecodeError as exc:
        raise ValueError(f"{path}: no es UTF-8 válido: {exc}") from exc
    if "\ufffd" in text:
        raise ValueError(f"{path}: contiene el carácter de reemplazo U+FFFD")
    return text
def split_sql_values(values: str) -> list[str]:
    result: list[str] = []
    start = 0
    in_string = False
    i = 0
    while i < len(values):
        char = values[i]
        if in_string and char == "\\":
            i += 2
            continue
        if char == "'":
            if in_string and i + 1 < len(values) and values[i + 1] == "'":
                i += 2
                continue
            in_string = not in_string
        elif char == "," and not in_string:
            result.append(values[start:i].strip())
            start = i + 1
        i += 1
    if in_string:
        raise ValueError("literal SQL sin cerrar")
    result.append(values[start:].strip())
    return result
def unquote_sql(value: str) -> str:
    value = value.strip()
    if len(value) < 2 or value[0] != "'" or value[-1] != "'":
        raise ValueError(f"se esperaba un literal SQL entre comillas: {value[:40]!r}")
    inner = value[1:-1]
    return re.sub(
        r"\\(.)",
        lambda match: {"n": "\n", "r": "\r", "t": "\t", "0": "\0"}.get(
            match.group(1), match.group(1)
        ),
        inner.replace("''", "'"),
    )
def parse_sql(text: str, path: Path) -> tuple[dict[tuple[str, int, str], Entry], list[Finding]]:
    entries: dict[tuple[str, int, str], Entry] = {}
    findings: list[Finding] = []
    seen: set[tuple[str, int, str]] = set()
    for match in STATEMENT_RE.finditer(text):
        table = match.group("table")
        if table not in TABLE_FIELDS:
            continue
        columns = COLUMN_RE.findall(match.group("columns"))
        try:
            values = split_sql_values(match.group("values"))
            if len(columns) != len(values):
                raise ValueError("número de columnas y valores distinto")
            row = dict(zip(columns, values))
            quest_id = int(row["ID"])
            locale = unquote_sql(row["locale"])
            if locale != "esES":
                findings.append(Finding("error", "locale", f"se esperaba esES, se encontró {locale}", str(path), quest_id))
                continue
            for field in TABLE_FIELDS[table]:
                if field not in row:
                    continue
                key = (table, quest_id, field)
                if key in seen:
                    findings.append(Finding("error", "duplicate", "clave SQL duplicada", str(path), quest_id, field))
                    continue
                seen.add(key)
                entries[key] = Entry(unquote_sql(row[field]), str(path))
        except (KeyError, ValueError) as exc:
            findings.append(Finding("error", "sql-parse", str(exc), str(path)))
    return entries, findings
def load_sources(source_dir: Path) -> tuple[dict[tuple[str, int, str], Entry], list[Finding]]:
    entries: dict[tuple[str, int, str], Entry] = {}
    findings: list[Finding] = []
    for path in sorted(source_dir.glob("*.json")):
        if path.name.startswith(("cache_",)) or path.name.endswith(".bak.json"):
            continue
        try:
            payload = json.loads(decode_utf8(path))
        except (ValueError, json.JSONDecodeError) as exc:
            findings.append(Finding("error", "source-json", str(exc), str(path)))
            continue
        rows = payload.get("rows", []) if isinstance(payload, dict) else payload
        if not isinstance(rows, list):
            findings.append(Finding("error", "source-json", "se esperaba una lista rows", str(path)))
            continue
        for row in rows:
            block = row.get("bloque_locale_sql") if isinstance(row, dict) else None
            if not isinstance(block, str):
                continue
            parsed, row_findings = parse_sql(block, path)
            findings.extend(row_findings)
            for key, entry in parsed.items():
                if key in entries:
                    findings.append(Finding("error", "duplicate-source", "clave duplicada en los originales", str(path), key[1], key[2]))
                else:
                    entries[key] = entry
    return entries, findings
def token_counts(text: str, pattern: re.Pattern[str]) -> collections.Counter[str]:
    return collections.Counter(token.casefold() for token in pattern.findall(text))
def validate_pair(original: str, translated: str) -> list[tuple[str, str]]:
    errors = []
    if token_counts(original, PLACEHOLDER_RE) != token_counts(translated, PLACEHOLDER_RE):
        errors.append(("placeholder", "los placeholders o variables no coinciden con el original"))
    if token_counts(original, WOW_COMMAND_RE) != token_counts(translated, WOW_COMMAND_RE):
        errors.append(("command", "las etiquetas/comandos de WoW no coinciden con el original"))
    if token_counts(original, HTML_TAG_RE) != token_counts(translated, HTML_TAG_RE):
        errors.append(("html-tag", "las etiquetas HTML no coinciden con el original"))
    if BROKEN_TOKEN_RE.search(translated):
        errors.append(("broken-token", "quedó un marcador de traducción sin restaurar"))
    if any(ord(char) < 32 and char not in "\n\r\t" for char in translated):
        errors.append(("control-character", "contiene caracteres de control"))
    if original.strip() and original.strip() == translated.strip() and len(original.split()) >= 4:
        orig_clean = original.strip()
        html_matches = HTML_TAG_RE.findall(orig_clean)
        solo_etiqueta_completa = bool(html_matches) and "".join(html_matches) == orig_clean
        if not solo_etiqueta_completa:
            errors.append(("untranslated", "el texto coincide con el original"))
    return errors
def load_glossary(path: Path) -> list[dict[str, object]]:
    if not path.exists():
        return []
    data = json.loads(decode_utf8(path))
    if not isinstance(data, list):
        raise ValueError(f"{path}: el glosario debe ser una lista")
    return data
def audit(source_dir: Path, output_dir: Path, glossary_path: Path) -> tuple[list[Finding], dict[str, object]]:
    source, findings = load_sources(source_dir)
    translated: dict[tuple[str, int, str], Entry] = {}
    for path in sorted(output_dir.glob("*.sql")):
        try:
            parsed, parse_findings = parse_sql(decode_utf8(path), path)
        except ValueError as exc:
            findings.append(Finding("error", "output-encoding", str(exc), str(path)))
            continue
        findings.extend(parse_findings)
        for key, entry in parsed.items():
            if key in translated:
                findings.append(Finding("error", "duplicate-output", "clave repetida entre SQL de salida", str(path), key[1], key[2]))
            else:
                translated[key] = entry
    expected = {key: entry for key, entry in source.items() if entry.value.strip()}
    for key, original in expected.items():
        table, quest_id, field = key
        result = translated.get(key)
        if result is None or not result.value.strip():
            findings.append(Finding("error", "missing", "falta la traducción del campo original no vacío", original.path, quest_id, field))
            continue
        for code, message in validate_pair(original.value, result.value):
            findings.append(Finding("error", code, message, result.path, quest_id, field))
    for table, quest_id, field in translated.keys() - source.keys():
        findings.append(Finding("error", "unexpected", "campo traducido sin original correspondiente", translated[(table, quest_id, field)].path, quest_id, field))
    for rule in load_glossary(glossary_path):
        canonical = rule.get("canonical")
        variants = rule.get("avoid", [])
        if not isinstance(canonical, str) or not isinstance(variants, list):
            findings.append(Finding("error", "glossary-format", "cada regla requiere canonical y avoid", str(glossary_path)))
            continue
        for key, entry in translated.items():
            for variant in variants:
                if isinstance(variant, str) and variant and re.search(re.escape(variant), entry.value, re.IGNORECASE):
                    findings.append(Finding(
                        "warning", "terminology",
                        f"usar «{canonical}» en lugar de «{variant}»",
                        entry.path, key[1], key[2],
                    ))
    covered = sum(1 for key in expected if key in translated and translated[key].value.strip())
    coverage = {
        "source_fields": len(expected),
        "translated_fields": covered,
        "coverage_percent": round(covered * 100 / len(expected), 2) if expected else 100.0,
        "missing_fields": sum(1 for finding in findings if finding.code == "missing"),
    }
    return findings, coverage
def main() -> int:
    parser = argparse.ArgumentParser(description="Valida los SQL traducidos contra sus originales.")
    parser.add_argument("--sources", type=Path, default=SOURCE_DIR, help="directorio con los JSON originales")
    parser.add_argument("--outputs", type=Path, default=OUTPUT_DIR, help="directorio con los SQL traducidos")
    parser.add_argument("--glossary", type=Path, default=GLOSSARY_FILE, help="glosario JSON")
    parser.add_argument("--report", type=Path, help="escribe un reporte JSON de cobertura")
    args = parser.parse_args()
    try:
        findings, coverage = audit(args.sources, args.outputs, args.glossary)
    except (OSError, ValueError, json.JSONDecodeError) as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 2
    print(
        "Cobertura: {translated_fields}/{source_fields} campos "
        "({coverage_percent:.2f} %)".format(**coverage)
    )
    for finding in findings:
        location = f"{finding.path}"
        if finding.quest_id is not None:
            location += f": misión {finding.quest_id}"
        if finding.field:
            location += f", {finding.field}"
        print(f"{finding.severity.upper()} [{finding.code}] {location}: {finding.message}")
    errors = sum(finding.severity == "error" for finding in findings)
    warnings = len(findings) - errors
    print(f"Resultado: {errors} errores, {warnings} avisos")
    if args.report:
        args.report.parent.mkdir(parents=True, exist_ok=True)
        args.report.write_text(
            json.dumps(
                {"coverage": coverage, "findings": [asdict(item) for item in findings]},
                ensure_ascii=False,
                indent=2,
            ) + "\n",
            encoding="utf-8",
        )
    return 1 if errors else 0
if __name__ == "__main__":
    raise SystemExit(main())