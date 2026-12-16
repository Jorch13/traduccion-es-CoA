import struct
import mysql.connector

DBC_IN = "Spell.dbc"
DBC_OUT = "Spell_es.dbc"

DB_CONFIG = {
    "host": "127.0.0.1",
    "port": 3307,
    "user": "root",
    "password": "1234567890",
    "database": "acore_world",  # Cambia al nombre real de tu base de datos
}

IDX_NAME = 136
IDX_SUBTEXT = 153
IDX_DESC = 170
IDX_AURA = 187
TEXT_INDICES = {IDX_NAME, IDX_SUBTEXT, IDX_DESC, IDX_AURA}


def extract_cstr(blob: bytes, offset: int) -> str:
    if offset <= 0 or offset >= len(blob):
        return ""
    end = blob.find(b"\x00", offset)
    if end == -1:
        end = len(blob)
    return blob[offset:end].decode("utf-8", errors="replace")


def load_mysql_spells(cfg: dict) -> dict[int, tuple[str, str, str, str]]:
    conn = mysql.connector.connect(**cfg)
    try:
        cur = conn.cursor()
        cur.execute(
            """
            SELECT
                `ID`,
                COALESCE(`Name_Lang_enUS`, ''),
                COALESCE(`NameSubtext_Lang_enUS`, ''),
                COALESCE(`Description_Lang_enUS`, ''),
                COALESCE(`AuraDescription_Lang_enUS`, '')
            FROM `spell_dbc`
            """
        )
        spells = {}
        for spell_id, name, subtext, desc, aura in cur.fetchall():
            spells[int(spell_id)] = (
                str(name),
                str(subtext),
                str(desc),
                str(aura),
            )
        return spells
    finally:
        conn.close()


def main():
    print("Cargando traducciones desde MySQL...")
    mysql_spells = load_mysql_spells(DB_CONFIG)
    print(f"Registros cargados de spell_dbc: {len(mysql_spells)}")

    with open(DBC_IN, "rb") as f:
        header = f.read(20)
        magic, record_count, field_count, record_size, old_str_size = struct.unpack(
            "<4sIIII", header
        )
        assert magic == b"WDBC", f"Magic inesperado: {magic}"
        assert field_count == 234 and record_size == 936, (
            f"Layout inesperado: fields={field_count}, rec_size={record_size}"
        )

        records_start = 20
        old_str_start = records_start + record_count * record_size

        f.seek(old_str_start)
        old_str_block = f.read(old_str_size)

        raw_records = []
        for i in range(record_count):
            f.seek(records_start + i * record_size)
            raw_records.append(list(struct.unpack(f"<{field_count}I", f.read(record_size))))

    # Nuevo bloque de cadenas: offset 0 = cadena vacía ("\x00")
    str_chunks = [b"\x00"]
    offset_map: dict[str, int] = {"": 0}
    current_offset = 1

    def intern_string(text: str) -> int:
        nonlocal current_offset
        if text in offset_map:
            return offset_map[text]
        encoded = text.encode("utf-8") + b"\x00"
        off = current_offset
        str_chunks.append(encoded)
        offset_map[text] = off
        current_offset += len(encoded)
        return off

    updated_count = 0
    new_records_bytes = bytearray()

    for fields in raw_records:
        spell_id = fields[0]

        # Textos base desde el DBC original
        orig_texts = {
            IDX_NAME: extract_cstr(old_str_block, fields[IDX_NAME]),
            IDX_SUBTEXT: extract_cstr(old_str_block, fields[IDX_SUBTEXT]),
            IDX_DESC: extract_cstr(old_str_block, fields[IDX_DESC]),
            IDX_AURA: extract_cstr(old_str_block, fields[IDX_AURA]),
        }

        if spell_id in mysql_spells:
            m_name, m_sub, m_desc, m_aura = mysql_spells[spell_id]
            final_texts = {
                IDX_NAME: m_name if m_name != "" else orig_texts[IDX_NAME],
                IDX_SUBTEXT: m_sub if m_sub != "" else orig_texts[IDX_SUBTEXT],
                IDX_DESC: m_desc if m_desc != "" else orig_texts[IDX_DESC],
                IDX_AURA: m_aura if m_aura != "" else orig_texts[IDX_AURA],
            }
            if tuple(final_texts[idx] for idx in (IDX_NAME, IDX_SUBTEXT, IDX_DESC, IDX_AURA)) != tuple(
                orig_texts[idx] for idx in (IDX_NAME, IDX_SUBTEXT, IDX_DESC, IDX_AURA)
            ):
                updated_count += 1
        else:
            final_texts = orig_texts

        for idx, text_val in final_texts.items():
            fields[idx] = intern_string(text_val)

        new_records_bytes.extend(struct.pack(f"<{field_count}I", *fields))

    new_str_block = b"".join(str_chunks)
    new_header = struct.pack(
        "<4sIIII",
        b"WDBC",
        record_count,
        field_count,
        record_size,
        len(new_str_block),
    )

    with open(DBC_OUT, "wb") as out:
        out.write(new_header)
        out.write(new_records_bytes)
        out.write(new_str_block)

    print(f"Generado {DBC_OUT} correctamente.")
    print(f"Filas con diferencias respecto al DBC base: {updated_count}")
    print(f"Nuevo string block size: {len(new_str_block)} bytes")
    print(f"Tamaño total archivo: {len(new_header) + len(new_records_bytes) + len(new_str_block)} bytes")


if __name__ == "__main__":
    main()