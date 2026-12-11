import json
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from validar_traduccion import audit, parse_sql, validate_pair


class TranslationValidationTests(unittest.TestCase):
    def test_detects_changed_placeholders_and_tags(self):
        errors = validate_pair(
            "Hello, $N! <b>Welcome</b> |cffff0000now|r",
            "¡Hola! <b>Bienvenido</b> |cffff0000ahora|r",
        )
        self.assertIn("placeholder", {code for code, _ in errors})
        self.assertNotIn("html-tag", {code for code, _ in errors})
        self.assertNotIn("command", {code for code, _ in errors})

    def test_preserves_wow_linebreaks_and_angle_brackets(self):
        errors = validate_pair(
            "Line one.$b$bLine two.$B$B<Inspects the note.>",
            "Línea uno.$b$bLínea dos.$B$B<Inspects the note.>",
        )
        self.assertEqual([], errors)

    def test_parses_escaped_quotes_and_commas(self):
        sql = (
            "INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Objectives`, "
            "`Details`, `VerifiedBuild`) VALUES (7, 'esES', 'Título', 'Habla, $N', "
            "'Dijo \\'hola\\' y ''Gol''dir''', 0) AS new_vals "
            "ON DUPLICATE KEY UPDATE `Title` = new_vals.`Title`;"
        )
        entries, findings = parse_sql(sql, Path("sample.sql"))
        self.assertEqual([], findings)
        self.assertEqual(
            "Dijo 'hola' y 'Gol'dir'",
            entries[("quest_template_locale", 7, "Details")].value,
        )

    def test_parses_partial_columns_and_offer_reward_locale(self):
        sql = "\n".join(
            [
                "INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `VerifiedBuild`) "
                "VALUES (406, 'esES', 'Solo título', 0) AS new_vals "
                "ON DUPLICATE KEY UPDATE `Title` = new_vals.`Title`, "
                "`VerifiedBuild` = new_vals.`VerifiedBuild`;",
                "INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`) "
                "VALUES (406, 'esES', 'Recompensa lista.', 0) AS new_vals "
                "ON DUPLICATE KEY UPDATE `RewardText` = new_vals.`RewardText`, "
                "`VerifiedBuild` = new_vals.`VerifiedBuild`;",
            ]
        )
        entries, findings = parse_sql(sql, Path("partial.sql"))
        self.assertEqual([], findings)
        self.assertEqual("Solo título", entries[("quest_template_locale", 406, "Title")].value)
        self.assertEqual(
            "Recompensa lista.",
            entries[("quest_offer_reward_locale", 406, "RewardText")].value,
        )

    def test_reports_missing_translation_and_coverage(self):
        with TemporaryDirectory() as temp:
            root = Path(temp)
            sources = root / "data"
            outputs = root / "output"
            sources.mkdir()
            outputs.mkdir()
            (sources / "1-100.json").write_text(
                json.dumps(
                    {
                        "rows": [
                            {
                                "bloque_locale_sql": (
                                    "INSERT INTO `quest_template_locale` (`ID`, `locale`, "
                                    "`Title`, `Objectives`, `Details`, `VerifiedBuild`) "
                                    "VALUES (1, 'esES', 'Original title', '', '', 0) "
                                    "AS new_vals ON DUPLICATE KEY UPDATE `Title` = "
                                    "new_vals.`Title`;"
                                )
                            }
                        ]
                    }
                ),
                encoding="utf-8",
            )
            (outputs / "translated.sql").write_text("", encoding="utf-8")
            findings, coverage = audit(sources, outputs, root / "glossary.json")
            self.assertEqual(0, coverage["translated_fields"])
            self.assertIn("missing", {finding.code for finding in findings})

    def test_reports_full_coverage_for_matching_valid_translation(self):
        with TemporaryDirectory() as temp:
            root = Path(temp)
            sources = root / "data"
            outputs = root / "output"
            sources.mkdir()
            outputs.mkdir()
            sql = (
                "INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, "
                "`Objectives`, `Details`, `VerifiedBuild`) VALUES "
                "(1, 'esES', 'Hello $N', '', '', 0) AS new_vals "
                "ON DUPLICATE KEY UPDATE `Title` = new_vals.`Title`;"
            )
            (sources / "1-100.json").write_text(
                json.dumps({"rows": [{"bloque_locale_sql": sql}]}), encoding="utf-8"
            )
            translated = sql.replace("'Hello $N'", "'Hola $N'")
            (outputs / "translated.sql").write_text(translated, encoding="utf-8")
            findings, coverage = audit(sources, outputs, root / "glossary.json")
            self.assertEqual(100.0, coverage["coverage_percent"])
            self.assertEqual([], findings)


if __name__ == "__main__":
    unittest.main()