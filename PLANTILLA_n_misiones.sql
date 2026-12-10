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
WHERE qt.ID IN (4641, 788, 789, 790, 791, 792, 794, 804, 805, 823, 818, 817, 815, 825, 830, 831, 837);