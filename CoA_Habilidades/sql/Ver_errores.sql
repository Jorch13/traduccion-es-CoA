SELECT
    `ID`,
    `status`,
    `src_name_en`,
    `src_subtext_en`,
    `src_desc_en`,
    `desc_es`,
    `src_aura_en`,
    `aura_es`
FROM `coa_spell_dbc_locale_cache`
WHERE `status` = 'error'
ORDER BY `ID` ASC;