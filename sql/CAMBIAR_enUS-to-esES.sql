-- 1. Actualizar quest_template (Title -> LogTitle, Objectives -> LogDescription, Details -> QuestDescription)
UPDATE `quest_template` qt
INNER JOIN `quest_template_locale` qtl
    ON qt.`ID` = qtl.`ID`
SET
    qt.`LogTitle` = qtl.`Title`,
    qt.`LogDescription` = qtl.`Objectives`,
    qt.`QuestDescription` = qtl.`Details`
WHERE qtl.`locale` = 'esES'
  AND qt.`ID` BETWEEN 1 AND 10000;

-- 2. Actualizar quest_offer_reward (RewardText)
UPDATE `quest_offer_reward` qor
INNER JOIN `quest_offer_reward_locale` qorl
    ON qor.`ID` = qorl.`ID`
SET
    qor.`RewardText` = qorl.`RewardText`
WHERE qorl.`locale` = 'esES'
  AND qor.`ID` BETWEEN 1 AND 10000;
  
-- 3. Actualizar item_template (Name -> name, Description -> description)
UPDATE `item_template` it
INNER JOIN `item_template_locale` itl
    ON it.`entry` = itl.`ID`
SET
    it.`name`        = COALESCE(NULLIF(itl.`Name`, ''), it.`name`),
    it.`description` = COALESCE(NULLIF(itl.`Description`, ''), it.`description`)
WHERE itl.`locale` = 'esES'
  AND it.`entry` BETWEEN 1 AND 100000;