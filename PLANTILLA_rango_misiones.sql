SELECT CONCAT(
  '-- === MISION ID: ', qt.ID, ' ===\n',
  'UPDATE `quest_template` SET ',
  '`LogTitle` = ', QUOTE(COALESCE(qt.LogTitle, '')), ', ',
  '`LogDescription` = ', QUOTE(COALESCE(qt.LogDescription, '')), ', ',
  '`QuestDescription` = ', QUOTE(COALESCE(qt.QuestDescription, '')),
  ' WHERE `ID` = ', qt.ID, ';\n',
  IF(qor.ID IS NOT NULL,
    CONCAT('UPDATE `quest_offer_reward` SET `RewardText` = ', QUOTE(COALESCE(qor.RewardText, '')), ' WHERE `ID` = ', qt.ID, ';\n'),
    ''
  )
) AS bloque_sql
FROM quest_template qt
LEFT JOIN quest_offer_reward qor ON qt.ID = qor.ID
WHERE qt.ID BETWEEN 780 AND 900
-- LIMIT 30;
;
