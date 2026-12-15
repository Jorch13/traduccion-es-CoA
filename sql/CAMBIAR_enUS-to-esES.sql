-- 1. Actualizar quest_template (Title -> LogTitle, Objectives -> LogDescription, Details -> QuestDescription)
UPDATE `quest_template` qt
INNER JOIN `quest_template_locale` qtl
    ON qt.`ID` = qtl.`ID`
SET
    qt.`LogTitle` = qtl.`Title`,
    qt.`LogDescription` = qtl.`Objectives`,
    qt.`QuestDescription` = qtl.`Details`
WHERE qtl.`locale` = 'esES'
  AND qt.`ID` BETWEEN 601 AND 700;

-- 2. Actualizar quest_offer_reward (RewardText)
UPDATE `quest_offer_reward` qor
INNER JOIN `quest_offer_reward_locale` qorl
    ON qor.`ID` = qorl.`ID`
SET
    qor.`RewardText` = qorl.`RewardText`
WHERE qorl.`locale` = 'esES'
  AND qor.`ID` BETWEEN 601 AND 700;