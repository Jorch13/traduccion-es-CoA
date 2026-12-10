SELECT qt.ID, qt.LogTitle, qt.LogDescription, qt.QuestDescription, qt.AreaDescription, qor.RewardText
FROM quest_template qt
LEFT JOIN quest_offer_reward qor ON qt.ID = qor.ID
WHERE qt.ID = 788;
