SELECT
    qt.ID,
    qt.LogTitle AS en_Title,
    qtl.Title AS es_Title,
    qt.LogDescription AS en_Objectives,
    qtl.Objectives AS es_Objectives,
    qt.QuestDescription AS en_Details,
    qtl.Details AS es_Details,
    qor.RewardText AS en_RewardText,
    qorl.RewardText AS es_RewardText,
    CASE
        WHEN qtl.ID IS NULL THEN 'FALTA quest_template_locale'
        WHEN qtl.Title = '' OR qtl.Details = '' THEN 'CAMPOS VACIOS'
        ELSE 'OK'
    END AS estado_locale
FROM quest_template qt
LEFT JOIN quest_template_locale qtl
    ON qt.ID = qtl.ID AND qtl.locale = 'esES'
LEFT JOIN quest_offer_reward qor
    ON qt.ID = qor.ID
LEFT JOIN quest_offer_reward_locale qorl
    ON qt.ID = qorl.ID AND qorl.locale = 'esES'
WHERE qt.ID BETWEEN 200 AND 210
ORDER BY qt.ID;