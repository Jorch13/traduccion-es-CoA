import pymysql

conn = pymysql.connect(
    host="127.0.0.1",
    port=3307,
    user="acore",
    password="1234567890",
    database="acore_world",
)
cur = conn.cursor()

ids = (500017, 500122, 500922, 704572, 801682, 801684, 802010, 802992, 805903)
for tbl in ("coa_spell_fix", "coa_spell_dbc_locale_cache"):
    cur.execute(f"SELECT COUNT(*) FROM {tbl} WHERE ID IN {ids}" if tbl == "coa_spell_dbc_locale_cache" else f"SELECT COUNT(*) FROM {tbl} WHERE spell_id IN {ids}")
    print(f"{tbl}: {cur.fetchone()[0]} coincidencias")

conn.close()
