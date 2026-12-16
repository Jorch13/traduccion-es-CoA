UPDATE `spell_dbc` AS `dbc`
INNER JOIN `coa_spell_dbc_locale_cache` AS `cache`
    ON `dbc`.`ID` = `cache`.`ID`
SET
    `dbc`.`Name_Lang_enUS` = COALESCE(NULLIF(`cache`.`name_es`, ''), `dbc`.`Name_Lang_enUS`),
    `dbc`.`NameSubtext_Lang_enUS` = COALESCE(NULLIF(`cache`.`subtext_es`, ''), `dbc`.`NameSubtext_Lang_enUS`),
    `dbc`.`Description_Lang_enUS` = COALESCE(NULLIF(`cache`.`desc_es`, ''), `dbc`.`Description_Lang_enUS`),
    `dbc`.`AuraDescription_Lang_enUS` = COALESCE(NULLIF(`cache`.`aura_es`, ''), `dbc`.`AuraDescription_Lang_enUS`)
WHERE `cache`.`status` = 'translated';