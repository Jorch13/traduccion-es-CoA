import os
import re
from typing import Any

import pymysql

# =============================================================================
# CONFIGURACIÓN
# =============================================================================

DB_CONFIG: dict[str, Any] = {
    "host": os.getenv("DB_HOST", "127.0.0.1"),
    "port": int(os.getenv("DB_PORT", "3307")),
    "user": os.getenv("DB_USER", "acore"),
    "password": os.getenv("DB_PASS", "1234567890"),
    "database": os.getenv("DB_NAME", "acore_world"),
    "charset": "utf8mb4",
}

OUT_LUA: str = os.getenv("COA_GUIDE_OUT", "Data.lua")
DEFAULT_ICON: str = "Interface\\Icons\\INV_Misc_QuestionMark"

# Excluye competencias tipo Wands / Fist Weapons / Hit Rating (Alpha)
EXCLUDE_FLAGS: set[int] = {8706}

try:
    from libs.traduccion_es import (
        CLASS_ICONS,
        CLASS_NAMES_ES,
        SPELL_ICONS,
        SPELL_NAMES_ES,
    )
except ImportError:
    CLASS_ICONS = {}
    CLASS_NAMES_ES = {}
    SPELL_ICONS = {}
    SPELL_NAMES_ES = {}

def resolve_spell_icon(spell_id: int) -> str:
    """Devuelve el icono configurado para el hechizo o el icono por defecto."""
    return SPELL_ICONS.get(spell_id, DEFAULT_ICON)


def format_spell_lua_line(
    spell_id: int,
    entry_id: int,
    level: int,
    flags: int,
    name: str,
    desc: str,
) -> str:
    """Formatea una línea de tabla Lua para una habilidad."""
    entry_type = "Pasiva" if flags == 32768 else "Habilidad"
    icon_path = resolve_spell_icon(spell_id)
    return (
        f'            {{ id = {spell_id}, entryId = {entry_id}, level = {level}, '
        f'type = "{escape_lua_string(entry_type)}", '
        f'name = "{escape_lua_string(name)}", '
        f'icon = "{escape_lua_string(icon_path)}", '
        f'desc = "{escape_lua_string(desc)}" }},'
    )
# =============================================================================
# UTILIDADES DE TEXTO Y LUA
# =============================================================================

def clean_text(text: str | None) -> str:
    """Limpia saltos de línea y etiquetas crudas manteniendo marcadores legibles."""
    if not text:
        return ""
    cleaned = text.replace("\r\n", " ").replace("\n", " ").replace("\r", " ")
    cleaned = re.sub(r"@s:\d+:\d+@", "", cleaned)
    cleaned = re.sub(r"\s{2,}", " ", cleaned)
    return cleaned.strip()


def escape_lua_string(text: str | None) -> str:
    """Escapa caracteres especiales para producir cadenas literales válidas en Lua."""
    if not text:
        return ""
    escaped = text.replace("\\", "\\\\").replace('"', '\\"')
    escaped = escaped.replace("\r\n", " ").replace("\n", " ").replace("\r", " ")
    return escaped.strip()


# =============================================================================
# CARGA DESDE BASE DE DATOS
# =============================================================================

def load_classes(conn) -> dict[int, dict[str, Any]]:
    """Carga las clases personalizadas desde ascension_custom_class."""
    classes: dict[int, dict[str, Any]] = {}
    with conn.cursor() as cur:
        cur.execute(
            """
            SELECT `class`, `name`, `client_name`
            FROM `ascension_custom_class`
            ORDER BY `class`
            """
        )
        for class_id, name, client_name in cur.fetchall():
            cid = int(class_id)
            clean_name = (name or "").strip()
            clean_client = (client_name or "").strip()
            label = clean_client or clean_name or f"Clase {cid}"
            if clean_name and clean_client and clean_name.lower() != clean_client.lower():
                label = f"{clean_client} ({clean_name})"

            classes[cid] = {
                "name": resolve_class_name(cid, name, client_name),
                "icon": CLASS_ICONS.get(cid, DEFAULT_ICON),
                "spells": [],
                "talents": [],
            }
    return classes


def load_text_sources(
    conn,
) -> tuple[dict[int, dict[str, str]], dict[int, dict[str, str]], dict[int, dict[str, str]]]:
    """Carga descripciones y nombres desde caché local, tabla cliente y spell_dbc."""
    desc_cache: dict[int, dict[str, str]] = {}
    with conn.cursor() as cur:
        cur.execute(
            """
            SELECT `ID`, `desc_es`, `tooltip_es`
            FROM `coa_spell_desc_locale_cache`
            """
        )
        for spell_id, desc_es, tooltip_es in cur.fetchall():
            desc_cache[int(spell_id)] = {
                "desc": clean_text(desc_es),
                "tooltip": clean_text(tooltip_es),
            }

    client_desc: dict[int, dict[str, str]] = {}
    with conn.cursor() as cur:
        cur.execute(
            """
            SELECT `ID`, `Description`, `ToolTip`
            FROM `coa_client_spell_description`
            """
        )
        for row_id, desc, tooltip in cur.fetchall():
            client_desc[int(row_id)] = {
                "desc": clean_text(desc),
                "tooltip": clean_text(tooltip),
            }

    dbc_info: dict[int, dict[str, str]] = {}
    with conn.cursor() as cur:
        cur.execute(
            """
            SELECT
                `ID`,
                COALESCE(NULLIF(`Name_Lang_esES`, ''), `Name_Lang_enUS`, '') AS name_txt,
                COALESCE(NULLIF(`Description_Lang_esES`, ''), `Description_Lang_enUS`, '') AS desc_txt,
                COALESCE(NULLIF(`AuraDescription_Lang_esES`, ''), `AuraDescription_Lang_enUS`, '') AS aura_txt
            FROM `spell_dbc`
            """
        )
        for spell_id, name_txt, desc_txt, aura_txt in cur.fetchall():
            dbc_info[int(spell_id)] = {
                "name": clean_text(name_txt),
                "desc": clean_text(desc_txt),
                "aura": clean_text(aura_txt),
            }

    return desc_cache, client_desc, dbc_info


def load_class_spells(conn) -> list[dict[str, Any]]:
    """Carga las habilidades asociadas a cada clase filtrando flags excluidos."""
    rows: list[dict[str, Any]] = []
    with conn.cursor() as cur:
        cur.execute(
            """
            SELECT `class`, `entry_id`, `spell_id`, `required_level`, `flags`, `name`
            FROM `ascension_custom_class_spell`
            ORDER BY `class`, `required_level`, `spell_id`
            """
        )
        for class_id, entry_id, spell_id, req_level, flags, name in cur.fetchall():
            flag_val = int(flags or 0)
            if flag_val in EXCLUDE_FLAGS:
                continue
            rows.append(
                {
                    "class_id": int(class_id),
                    "entry_id": int(entry_id or 0),
                    "spell_id": int(spell_id or 0),
                    "level": int(req_level or 1),
                    "flags": flag_val,
                    "name": clean_text(name),
                }
            )
    return rows


# =============================================================================
# RESOLUCIÓN DE CAMPOS Y GENERACIÓN LUA
# =============================================================================

def resolve_class_name(class_id: int, raw_name: str | None, client_name: str | None) -> str:
    """Devuelve el nombre de la clase priorizando CLASS_NAMES_ES."""
    translated = CLASS_NAMES_ES.get(class_id)
    if translated and translated.strip():
        return clean_text(translated)

    clean_n = (raw_name or "").strip()
    clean_c = (client_name or "").strip()
    label = clean_c or clean_n or f"Clase {class_id}"
    if clean_n and clean_c and clean_n.lower() != clean_c.lower():
        label = f"{clean_c} ({clean_n})"
    return clean_text(label)

def resolve_spell_name(spell_id: int, raw_name_en: str, dbc_name: str) -> str:
    # """Obtiene el nombre de la habilidad priorizando SPELL_NAMES_ES."""
    manual = SPELL_NAMES_ES.get(spell_id) or (SPELL_NAMES_ES.get(raw_name_en) if raw_name_en else None)
    if manual:
        return clean_text(manual)
    return dbc_name or raw_name_en or f"Hechizo {spell_id}"


def resolve_spell_description(
    spell_id: int,
    entry_id: int,
    desc_cache: dict[int, dict[str, str]],
    client_desc: dict[int, dict[str, str]],
    dbc_entry: dict[str, str],
) -> tuple[str, bool]:
    """Resuelve la descripción según orden de prioridad y devuelve (texto, encontrada)."""
    dc = desc_cache.get(spell_id)
    if dc and (dc["desc"] or dc["tooltip"]):
        text = dc["desc"] or dc["tooltip"]
        if dc["desc"] and dc["tooltip"] and dc["tooltip"].lower() not in dc["desc"].lower():
            text = f"{dc['desc']} | Tooltip: {dc['tooltip']}"
        return text, True

    dbc_desc = dbc_entry.get("desc", "")
    dbc_aura = dbc_entry.get("aura", "")
    if dbc_desc or dbc_aura:
        text = dbc_desc or dbc_aura
        if dbc_desc and dbc_aura and dbc_aura.lower() not in dbc_desc.lower():
            text = f"{dbc_desc} | Aura: {dbc_aura}"
        return text, True

    cd = client_desc.get(entry_id)
    if cd and (cd["desc"] or cd["tooltip"]):
        return cd["desc"] or cd["tooltip"], True

    return "Descripción pendiente de traducir o cargar en la base de datos.", False


def format_spell_lua_line(
    spell_id: int,
    entry_id: int,
    level: int,
    flags: int,
    name: str,
    desc: str,
) -> str:
    """Formatea una línea de tabla Lua para una habilidad."""
    entry_type = "Pasiva" if flags == 32768 else "Habilidad"
    return (
        f'            {{ id = {spell_id}, entryId = {entry_id}, level = {level}, '
        f'type = "{escape_lua_string(entry_type)}", '
        f'name = "{escape_lua_string(name)}", '
        f'desc = "{escape_lua_string(desc)}" }},'
    )


def build_lua(
    classes: dict[int, dict[str, Any]],
    class_spells: list[dict[str, Any]],
    desc_cache: dict[int, dict[str, str]],
    client_desc: dict[int, dict[str, str]],
    dbc_info: dict[int, dict[str, str]],
) -> tuple[str, int, int]:
    """Construye el contenido completo de Data.lua y devuelve estadísticas."""
    total_spells = 0
    with_desc = 0

    for row in class_spells:
        cid = row["class_id"]
        sid = row["spell_id"]
        eid = row["entry_id"]

        if cid not in classes:
            classes[cid] = {
                "name": resolve_class_name(cid, None, None),
                "icon": CLASS_ICONS.get(cid, DEFAULT_ICON),
                "spells": [],
                "talents": [],
            }

        dbc_entry = dbc_info.get(sid, {})
        name = resolve_spell_name(sid, row["name"], dbc_entry.get("name", ""))
        desc, has_desc = resolve_spell_description(sid, eid, desc_cache, client_desc, dbc_entry)

        classes[cid]["spells"].append(
            format_spell_lua_line(
                spell_id=sid,
                entry_id=eid,
                level=row["level"],
                flags=row["flags"],
                name=name,
                desc=desc,
            )
        )
        total_spells += 1
        if has_desc:
            with_desc += 1

    lines = ["CoAGuide_Data = {"]
    for cid in sorted(classes.keys()):
        c = classes[cid]
        lines.append(f"    [{cid}] = {{")
        lines.append(f'        name = "{escape_lua_string(c["name"])}",')
        lines.append(f'        icon = "{escape_lua_string(c["icon"])}",')
        lines.append("        spells = {")
        lines.extend(c["spells"])
        lines.append("        },")
        lines.append("        talents = {")
        lines.extend(c["talents"])
        lines.append("        }")
        lines.append("    },")
    lines.append("}")

    return "\n".join(lines) + "\n", total_spells, with_desc


# =============================================================================
# EJECUCIÓN PRINCIPAL
# =============================================================================

def main() -> None:
    conn = pymysql.connect(**DB_CONFIG)
    try:
        classes = load_classes(conn)
        desc_cache, client_desc, dbc_info = load_text_sources(conn)
        class_spells = load_class_spells(conn)
    finally:
        conn.close()

    lua_content, total_spells, with_desc = build_lua(
        classes=classes,
        class_spells=class_spells,
        desc_cache=desc_cache,
        client_desc=client_desc,
        dbc_info=dbc_info,
    )

    with open(OUT_LUA, "w", encoding="utf-8") as f:
        f.write(lua_content)

    print(f"Generado {OUT_LUA}:")
    print(f"  - Clases cargadas: {len(classes)}")
    print(f"  - Habilidades exportadas: {total_spells}")
    print(f"  - Con descripción encontrada: {with_desc} | Pendientes: {total_spells - with_desc}")


if __name__ == "__main__":
    main()


