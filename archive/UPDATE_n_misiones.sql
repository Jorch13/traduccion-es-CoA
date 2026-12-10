-- === MISION ID: 4641 (Tu versión limpiada para que no se pisen letras) ===
UPDATE `quest_template` SET 
`LogTitle` = 'Eres basura en el mundo', 
`LogDescription` = 'Tienes que ir a hablar con el cabrón de Gornek.$B$BRecuerda que Kaltunk marcó tu mapa con un signo de interrogación amarillo donde está Gornek.', 
`QuestDescription` = 'Por fin tienes la edad suficiente, $N... la edad suficiente para apostar en nombre de la Horda y del Jefe de Guerra, Thrall.$B$BNo podemos permitirnos debilidad alguna en el casino, así que debes demostrar tu valía.$B$BHabla con Gornek; se encuentra justo al norte, dentro del cubil. Él te guiará en tus primeros pasos para convertirte en un verdadero gambler de la Horda.' 
WHERE `ID` = 4641;

UPDATE `quest_offer_reward` SET 
`RewardText` = 'Otro pringado más que me manda Kaltunk, ¿eh?$B$BMenuda generación de cristal tenemos en la Horda, ¡pero aquí en el Valle de los Retos te vamos a espabilar a base de hostias!$B$BA ver de qué pasta estás hecho...' 
WHERE `ID` = 4641;

-- === MISION ID: 788 (Cutting Teeth) ===
UPDATE `quest_template` SET 
`LogTitle` = 'Afilando los colmillos', 
`LogDescription` = 'Cárga te a 8 jabalíes moteados y vuelve con el pesado de Gornek a El Cubil.', 
`QuestDescription` = 'Lo primero es endurecer un poco esa espalda de novato. Podría mandarte a Los Baldíos a cazar kodos, pero siendo honestos, nos sirves más vivo para seguir palmando pasta que muerto en una cuneta.$B$BLos jabalíes moteados que hay al norte de aquí deberían estar a tu altura... más o menos.' 
WHERE `ID` = 788;

UPDATE `quest_offer_reward` SET 
`RewardText` = 'Mmm, ni tan mal, $N. Pero no te flipes... en este negocio te vas a cruzar con bichos bastante más chungos que unos cerdos con sarna.$B$BAun así, has dado la talla. Tu próxima prueba va a ser contra algo bastante más cabrón, así que pilla esto para que no te partan la cara a la primera.' 
WHERE `ID` = 788;

-- === MISION ID: 789 (Sting of the Scorpid) ===
UPDATE `quest_template` SET 
`LogTitle` = 'El picotazo del escórpido', 
`LogDescription` = 'Llévale 10 colas de escórpido trabajador a Gornek a El Cubil.', 
`QuestDescription` = 'Ya va siendo hora de que te enfrentes a algo que devuelva los golpes, $N. Por todo el valle hay escórpidos trabajadores dando por saco.$B$BMátalos y tráeme 10 de sus colas. El veneno nos viene de lujo para preparar unos chupitos fuertes en la taberna... digo, para entrenar nuestras defensas. ¡Venga, tira!' 
WHERE `ID` = 789;

UPDATE `quest_offer_reward` SET 
`RewardText` = '¡Jaja! Veo que no te han picado demasiado, $N. Buen trabajo. Con estas colas tenemos para animar la fiesta de esta noche.$B$BYa empiezas a parecer un miembro decente de la Horda y no simple carne de cañón.' 
WHERE `ID` = 789;

-- === MISION ID: 790 (Sarkoth) ===
UPDATE `quest_template` SET 
`LogTitle` = 'Sarkoth, el bicho cabrón', 
`LogDescription` = 'Mata a Sarkoth y llévale su pinza a Hana''zua.', 
`QuestDescription` = '¡Eh, tú! Escucha un momento, $N. Hay un escórpido gigante llamado Sarkoth al oeste de aquí, subiendo por las rocas. El muy cabrón casi me arranca una pierna hace un rato.$B$BSube allí, dale una buena paliza y tráeme su pinza como trofeo para que se entere de quién manda en este valle.' 
WHERE `ID` = 790;

UPDATE `quest_offer_reward` SET 
`RewardText` = '¡Por los ancestros, lo has reventado! Esa pinza es enorme, $N. Ahora podré volver a pasear por ahí sin miedo a que me muerdan el culo. Toma, te has ganado una recompensa.' 
WHERE `ID` = 790;

-- === MISION ID: 791 (Carry Your Weight) ===
UPDATE `quest_template` SET 
`LogTitle` = 'Carga con tu mierda', 
`LogDescription` = 'Consigue 8 trozos de tela de arpillera y llévaselos a Galgar.', 
`QuestDescription` = '¿Crees que los suministros de la Horda se transportan solos, novato? Necesitamos sacos resistentes para guardar el botín y la mercancía.$B$BLos peones vagos y los bichos de la zona suelen llevar trozos de tela de arpillera encima. Quítaselos y tráeme 8, que no tengo todo el día.' 
WHERE `ID` = 791;

UPDATE `quest_offer_reward` SET 
`RewardText` = 'A ver esa tela... sí, servirá para coser unos cuantos sacos decentes. No eres tan inútil como parecías al llegar, $N.' 
WHERE `ID` = 791;

-- === MISION ID: 792 (Vile Familiars) ===
UPDATE `quest_template` SET 
`LogTitle` = 'Familiares asquerosos', 
`LogDescription` = 'Mata a 12 familiares viles y regresa junto a Zureetha Fargaze.', 
`QuestDescription` = 'La corrupción del Filo Ardiente se extiende como una plaga por el norte, en el Aquelarre del Filo Ardiente. Sus brujos invocan a unas criaturas demoníacas llamadas familiares viles que no paran de incordiar.$B$BVe a la cueva del norte y limpia la zona cargándote a 12 de esos engendros antes de que nos monten un circo aquí mismo.' 
WHERE `ID` = 792;

UPDATE `quest_offer_reward` SET 
`RewardText` = 'Bien hecho, $N. Esos diablillos son una molestia constante, pero ya hemos dado el primer paso para cortarles el rollo a los brujos del Filo Ardiente.' 
WHERE `ID` = 792;