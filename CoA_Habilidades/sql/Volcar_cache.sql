UPDATE `spell_dbc` AS `dbc`
INNER JOIN `coa_spell_dbc_locale_cache` AS `cache`
    ON `dbc`.`ID` = `cache`.`ID`
SET
    `dbc`.`Name_Lang_esES` = COALESCE(`cache`.`name_es`, `dbc`.`Name_Lang_esES`),
    `dbc`.`NameSubtext_Lang_esES` = COALESCE(`cache`.`subtext_es`, `dbc`.`NameSubtext_Lang_esES`),
    `dbc`.`Description_Lang_esES` = COALESCE(`cache`.`desc_es`, `dbc`.`Description_Lang_esES`),
    `dbc`.`AuraDescription_Lang_esES` = COALESCE(`cache`.`aura_es`, `dbc`.`AuraDescription_Lang_esES`)
WHERE `cache`.`status` = 'translated';