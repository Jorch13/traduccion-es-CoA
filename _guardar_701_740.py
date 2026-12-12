import pathlib
out = pathlib.Path('output/locale_misiones701-800_esES.sql')
out.parent.mkdir(parents=True, exist_ok=True)
sql = """INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Objectives`, `Details`, `VerifiedBuild`) VALUES"""
out.write_text(sql.strip() + "\n", encoding='utf-8')
print("Escrito:", out, "líneas:", len(sql.strip().splitlines()))
