SELECT
    SUM(CASE WHEN `cache`.`status` = 'translated' THEN 1 ELSE 0 END) AS `total_translated_cache`,
    SUM(
        CASE
            WHEN `cache`.`status` = 'translated'
             AND (BINARY `dbc`.`Name_Lang_esES` <=> BINARY COALESCE(`cache`.`name_es`, `dbc`.`Name_Lang_esES`))
             AND (BINARY `dbc`.`NameSubtext_Lang_esES` <=> BINARY COALESCE(`cache`.`subtext_es`, `dbc`.`NameSubtext_Lang_esES`))
             AND (BINARY `dbc`.`Description_Lang_esES` <=> BINARY COALESCE(`cache`.`desc_es`, `dbc`.`Description_Lang_esES`))
             AND (BINARY `dbc`.`AuraDescription_Lang_esES` <=> BINARY COALESCE(`cache`.`aura_es`, `dbc`.`AuraDescription_Lang_esES`))
             AND (
                `dbc`.`Name_Lang_esES` IS NOT NULL
                OR `dbc`.`NameSubtext_Lang_esES` IS NOT NULL
                OR `dbc`.`Description_Lang_esES` IS NOT NULL
                OR `dbc`.`AuraDescription_Lang_esES` IS NOT NULL
             )
            THEN 1 ELSE 0
        END
    ) AS `ya_volcadas`
FROM `coa_spell_dbc_locale_cache` AS `cache`
INNER JOIN `spell_dbc` AS `dbc`
    ON `dbc`.`ID` = `cache`.`ID`;