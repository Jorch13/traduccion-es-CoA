SELECT CONCAT(
  '-- === MISION ID: ', qt.ID, ' ===\n',
  'UPDATE `quest_template`\n',
  'SET `LogTitle` = ', QUOTE(COALESCE(qt.LogTitle, '')), ',\n',
  '    `LogDescription` = ', QUOTE(COALESCE(qt.LogDescription, '')), ',\n',
  '    `QuestDescription` = ', QUOTE(COALESCE(qt.QuestDescription, '')), '\n',
  'WHERE `ID` = ', qt.ID, ';\n\n',
  'UPDATE `quest_offer_reward`\n',
  'SET `RewardText` = ', QUOTE(COALESCE(qor.RewardText, '')), '\n',
  'WHERE `ID` = ', qt.ID, ';\n'
) AS plantilla_sql
FROM quest_template qt
LEFT JOIN quest_offer_reward qor ON qt.ID = qor.ID
WHERE qt.ID = 788;