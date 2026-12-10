UPDATE `quest_template`
SET `LogTitle` = 'Afilando los colmillos',
    `LogDescription` = 'Cárga te a 8 jabalíes moteados y vuelve con el pesado de Gornek a El Cubil.',
    `QuestDescription` = 'Lo primero es endurecer un poco esa espalda de novato. Podría mandarte a Los Baldíos a cazar kodos, pero siendo honestos, nos sirves más vivo para seguir palmando pasta que muerto en una cuneta.$B$BLos jabalíes moteados que hay al norte de aquí deberían estar a tu altura... más o menos.'
WHERE `ID` = 788;

UPDATE `quest_offer_reward`
SET `RewardText` = 'Mmm, ni tan mal, $N. Pero no te flipes... en este negocio te vas a cruzar con bichos bastante más chungos que unos cerdos con sarna.$B$BAun así, has dado la talla. Tu próxima prueba va a ser contra algo bastante más cabrón, así que pilla esto para que no te partan la cara a la primera.'
WHERE `ID` = 788;