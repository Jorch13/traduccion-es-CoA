SELECT CONCAT(
  '-- === MISION ID: ', qt.ID, ' (LOCALE esES) ===\n',
  'INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Objectives`, `Details`, `VerifiedBuild`) ',
  'VALUES (', qt.ID, ', ''esES'', ',
  QUOTE(COALESCE(qt.LogTitle, '')), ', ',
  QUOTE(COALESCE(qt.LogDescription, '')), ', ',
  QUOTE(COALESCE(qt.QuestDescription, '')), ', 0) AS new_vals ',
  'ON DUPLICATE KEY UPDATE ',
  '`Title` = new_vals.`Title`, ',
  '`Objectives` = new_vals.`Objectives`, ',
  '`Details` = new_vals.`Details`, ',
  '`VerifiedBuild` = new_vals.`VerifiedBuild`;\n',
  IF(qor.ID IS NOT NULL,
    CONCAT(
      'INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`) ',
      'VALUES (', qt.ID, ', ''esES'', ',
      QUOTE(COALESCE(qor.RewardText, '')), ', 0) AS new_vals ',
      'ON DUPLICATE KEY UPDATE ',
      '`RewardText` = new_vals.`RewardText`, ',
      '`VerifiedBuild` = new_vals.`VerifiedBuild`;\n'
    ),
    ''
  )
) AS bloque_locale_sql
FROM quest_template qt
LEFT JOIN quest_offer_reward qor ON qt.ID = qor.ID
WHERE qt.ID BETWEEN 1401 AND 1500;