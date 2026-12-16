SELECT
    `status`,
    COUNT(*) AS `total`
FROM `coa_spell_dbc_locale_cache`
GROUP BY `status`
ORDER BY `total` DESC;