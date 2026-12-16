INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        601,
        'esES',
        'Hum, no tengo buen ojo para examinar estos brazales y ver si alguno sirve de algo, pero estoy seguro de que al menos uno podrá ayudar. Llévalos a Dalaran y haz que los mire un mago.$B$BAl fin y al cabo, no puedo marcharme de Bahía del Botín solo para charlar con esos pesados magos viejos.$B$BNo es que me preocupe que alguien intente abrirse paso a codazos para ser el nuevo barón. Nadie traiciona a Revilgaz y vive para contarlo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        601,
        'esES',
        'Elementales de agua',
        'Consigue 6 brazales de elemental de agua para el barón Revilgaz en Bahía del Botín.',
        'Sin duda, los elementales de agua fueron invocados por Gazban, el mago goblin del que se rumorea que descubrió la Piedra de las Mareas. Como sabrás, la Piedra de las Mareas maldice a su portador, haciendo que aparezca y desaparezca de la existencia...$b$bQuizá podamos encontrar una forma de contrarrestar la maldición. Podemos pedir a un mago de Dalaran que analice el residuo mágico de uno de los brazales del elemental de agua. Necesito que vuelvas a la isla y recuperes unas cuantas muestras.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        602,
        'esES',
        '¿La Piedra de las Mareas? Muy interesante. Quizá te sorprenda saber que escribí un tomo —hace varios años— sobre las leyendas del Imperio Gurubashi. Sé bastante sobre la Piedra.$B$BAl menos uno de estos brazales parece tener un residuo mágico que puedo analizar.$B$BA ver qué logro descubrir...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        602,
        'esES',
        'Análisis mágico',
        'Lleva los brazales de elemental de agua al archimago Ansirem Tejemalma en el Cráter de Dalaran.',
        'Por lo que he oído, los magos de Dalaran han logrado reconstruir su ciudad mágica y trasladarla a Rasganorte, dejando atrás un cráter enorme. Sin embargo, algunos magos se quedaron aquí y deberían sacar algo de tiempo para echar un vistazo a los brazales. Si algo sé de los magos es que no pueden resistirse a un acertijo mágico.$b$bLleva la bolsa con los brazales de elemental de agua y mira si pueden arrojar algo de luz sobre la maldición de la Piedra. Busca al archimago Ansirem Tejemalma. He tratado con él antes y su conocimiento es inmenso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        603,
        'esES',
        '¿Mi daga? ¿Qué te crees, que soy un bufón?$B$B¿Qué? ¿Solo quieres que repita la historia de cómo pasé de ser la mejor espadachina de daga de Bahía del Botín a ser el hazmerreír de la piratería?$B$BPerdí un duelo a cuchillo contra uno de los Bucaneros Velasangre —¡menuda banda de bastardos!? y se quedó con mi hoja como botín.$B$BNo es que pueda ganarme la vida luchando a cuchillo solo con insultos y una lengua afilada...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        603,
        'esES',
        'La llave de Ansirem',
        'Habla con Catelyn en Bahía del Botín.',
        'El mago que posee la Piedra está amplificando su poder a través de algún punto focal... una especie de altar. Deberías poder interrumpirlo sobrecargándolo.$b$bDa la casualidad de que conozco justo lo que hace falta: una daga antigua, otra reliquia de los troles. Solo hay un... pequeño problema.$b$bVerás, encontré la daga mientras investigaba en Tuercespina, pero se la di a mi hija obstinada, Catelyn, que huyó a Bahía del Botín para hacerse pirata.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        604,
        'esES',
        'Perfecto, $N. Ahora que conocemos su plan, es solo cuestión de tiempo.$b$bY pensar que los necios han echado el ancla justo frente al cabo...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        604,
        'esES',
        'Los Bucaneros Velasangre',
        'El maestre de flota Cuernomar en Bahía del Botín quiere que mates a 10 espadachines Velasangre y le traigas las cartas de los Velasangre y las órdenes de los Velasangre.',
        'Crazz habla maravillas de tu dedicación a los Asaltantes Aguasnegras. Voy a confiarte una misión de extrema importancia para la flota.$b$bInfíltrate en el llamado puesto de mando del sur que los Bucaneros Velasangre han establecido en la Costa Salvaje. Asalta el campamento. Tráeme sus cartas junto con sus órdenes por escrito. Veremos exactamente qué traman esa escoria.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        605,
        'esES',
        '¡Ajá! Estos servirán de maravilla, $N. ¡Sí, bastante bien!$B$BAquí tienes tu parte y... fue un placer hacer negocios contigo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        605,
        'esES',
        'Esquirlas azules cantoras',
        'Lleva 10 esquirlas de cristal cantor a Crank Fizzlebub.',
        'Los cristales cantores son únicos de Tuercespina y muy valiosos para ciertos compradores. Yo puedo darles salida, ¡pero la maldita Compañía Ventura pone difícil que un emprendedor honrado como yo recoja alguno!$B$BMe gustaría contratarte.$B$BLos basiliscos de Tuercespina comen el cristal. Eso les da su piel endurecida y, a veces, se puede extraer cristal de buena calidad de ella.$B$BPuedes conseguirlo de cualquier basilisco, pero los menos agresivos están a lo largo de las costas al sur de Zul''Kunda, al norte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        606,
        'esES',
        '¡Agh! ¿De dónde has sacado esto? No, no me lo digas. ¡No quiero saberlo!$B$B¿Quién te ha enviado? ¿Lobo de Mar?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        606,
        'esES',
        'Asustando a Tembloroso',
        'Lleva 5 asaduras de Vallebruma a «Tembloroso» Phillipe en Bahía del Botín.',
        'Si hay algo que no soporto es la gente que no paga sus deudas de juego. Y hay mucha gente que me debe. ¿Crees que puedes ayudarme a cobrar?$B$BPrimero está «Tembloroso» Phillipe, allá abajo en los muelles. Me debe un buen pico de la partida de la semana pasada y quiero lo que me corresponde. Pero para sacárselo, tendremos que asustarlo.$B$BSal del pueblo y caza gorilas ancianos de Vallebruma. Busca un buen surtido de asaduras y llévaselas a Tembloroso. No le digas que son de un animal; déjale que piense lo peor.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        607,
        'esES',
        '¡Je, je, bien hecho! Y cuando le enseñaste esas asaduras a Tembloroso, ¿cuánto tembló?$B$B¡Ja! Es tan fácil de leer que, cuando juego a las cartas con él, no puedo evitar ganar!$B$BGracias por tu ayuda, $N. Ahora te toca cobrar a ti...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        607,
        'esES',
        'Regreso junto a MacKinley',
        'Lleva el pago de Tembloroso a «Lobo de Mar» MacKinley.',
        'Toma, llévale esta bolsa a Lobo de Mar. ¡Y dile que tenía intención de pagarle! ¡Lo juro!!$B$BSolo bebí un poco de más y perdí el rumbo, y... ya sabes cómo son estas cosas. Él lo entenderá, ¡no hace falta que te pongas violento!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        608,
        'esES',
        '¡Ah, qué gran día para los Asaltantes Aguasnegras! ¡Tres hurras por ti, $N!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        608,
        'esES',
        'Los Bucaneros Velasangre',
        'El maestre de flota Cuernomar en Bahía del Botín quiere que mates al capitán Aguasclaras, al capitán Quilla y al maestre de flota Firallon.',
        '¡Maldita sea la osadía de Firallon! Ni siquiera sabría navegar una barca por el Lago Cristalino como para dirigir toda una flota contra nosotros.$b$bLos Bucaneros Velasangre pagarán por su descuido. Ahora que conocemos su plan de ataque, podemos contraatacar antes de que sepan qué les ha golpeado.$b$bPero ¿para qué enviar a toda la flota a hacer el trabajo de un grupo valiente de aventureros? $n, lleva a algunos de tus camaradas más hábiles al lugar de desembarco de Firallon y asesina a la cúpula de los Velasangre. Su flota se hundirá poco después...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        609,
        'esES',
        '¡Genial! Puedo sacar un buen precio por esto, sobre todo por lo que hay dentro del pie de Maury. ¡Muchas gracias, $N!$b$bEspero que esos tres hayan aprendido la lección: no apuestes algo que no puedas permitirte perder.$b$bY quizá ya sea demasiado tarde para ellos, pero... tendrían que tener cuidado con quién juegan.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        609,
        'esES',
        'Deudas de vudú',
        'Lleva el pie zambo de Maury, el catalejo dorado de Jon-Jon y el anillo enorme de Chucky a «Lobo de Mar» MacKinley en Bahía del Botín.',
        'Mi lista se va acortando, pero todavía hay gente que me debe.$B$BA continuación tenemos a Maury «Pie Zambo» Wilkins, Jon-Jon el Cuervo y Chucky «Diez Pulgares».$B$BLas deudas de estos perros sarnosos llevan meses vencidas y pensé que se habían largado del pueblo para no pagar. Más tarde oí que están malditos y embrujados y ahora vagan por las ruinas de la jungla. Pero no me importa su destino: ¡quiero lo que es mío!$B$BEstán en las Ruinas de Aboraz y en las Ruinas de Jubuwal, al noreste de aquí. Encuéntralos y cobra.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        610,
        'esES',
        '¿Venciste a Duncan? Supongo que no estás tan verde como parecía a primera vista.$b$b¡Supongo que eso también significa que no debería retarte a pelear a corto plazo!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        610,
        'esES',
        '«Chico Guapo» Duncan',
        'Consigue la daga de Catelyn de «Chico Guapo» Duncan.',
        '¿Te envió mi PADRE? Hubiera pensado que ese viejo cascarrabias ya se habría dado por vencido conmigo a estas alturas.$b$bTampoco fue culpa suya que me marchara; simplemente no debería haber esperado que estuviera dispuesta a llevar una vida aburrida, leyendo libros mohosos y codeándome con magos estirados, canosos y acartonados.$b$bSi necesitas mi daga, tendrás que recuperársela a «Chico Guapo» Duncan, uno de los Bucaneros Velasangre. Dale su merecido y seguro que la suelta.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        611,
        'esES',
        '¡Increíble! ¡La Piedra de las Mareas! Ocupará un lugar destacado en mi colección de artefactos antiguos de los troles. ¿Viste cómo parece casi como si una marea quedara atrapada en su superficie? ¡Magínifico!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        611,
        'esES',
        'La maldición de las mareas',
        'Destruye el Altar de las Mareas con la Hoja de Catelyn, mata a Gazban y lleva la Piedra de las Mareas y la Hoja de Catelyn de vuelta al barón Revilgaz.',
        '¿Así que buscas una especie de altar? Bueno, no soy ninguna experta en ruinas de troles como mi padre, pero he oído hablar de una ciudad trol hundida cerca de esa isla que buscas. Quizá deberías probar allí.$b$bRecuperaste mi cuchillo, así que supongo que puedes pedirlo prestado... ¡pero lo quiero de vuelta cuando acabes!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        612,
        'esES',
        '<UNUSED>',
        'Devuelve la hoja de Catelyn.',
        'Es difícil, pero ¿quizá podrías intentar convencer a Catelyn de que se desprenda de su daga? El corazón de un coleccionista, ya sabes cómo es esto.$b$bQuizá si mencionas que es para mí, esté más predispuesta a vendérmela.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        613,
        'esES',
        '¡La encontraste! Un millón de gracias, $N. ¡Me has sido de gran ayuda!$b$bToma, ¡te lo has ganado!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        613,
        'esES',
        'Abriendo el pie de Maury',
        'Lleva la llave de Maury a «Lobo de Mar» MacKinley en Bahía del Botín.',
        '¡Maldiciones! Ese piltrafilla de Maury le puso un candado al pie y no puedo abrirlo. Su botín está dentro del pie, ¡y eso es lo que me debe!$B$BTenemos que encontrar la llave para abrir el candado. Se sabe que Maury apostaba con los ogros Mosh''Ogg, en su túmulo al noreste. Y me dijo, cuando aún estaba vivo, que la última vez que fue al túmulo lo echaron a correr tras ganar demasiado. Quizá los ogros de allí tengan su llave.$B$B Pero si la tienen, puede que tengas que matar a un montón de ellos para dar con el indicado...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        614,
        'esES',
        '¡Lo encontraste! ¡Qué día más feliz! Gracias, $N. Recuperar mi cofre apaga un poco el fuego que llevo dentro.$b$bPero mi venganza no está completa...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        614,
        'esES',
        'El cofre del capitán',
        'Lleva el cofre de Smotts a Hecklebury Smotts en Bahía del Botín.',
        'Solía navegar en barco desde aquí hasta Trinquete, en Kalimdor. Era un capitán de éxito con una reputación intachable.$B$BHasta que...$B$B¡Esos malditos gigantes de mar me arruinaron! Destrozaron mi barco, mataron a mi tripulación y me pusieron en un bote salvavidas rumbo a Bahía del Botín. Y uno de los gigantes, Gorlash, robó mi cofre de capitán. Dijo que lo quería como tabaquera. ¡Menuda desfachatez!$B$BOigo decir que Gorlash merodea por la costa al este de aquí. ¡Encuéntralo y recupera mi cofre! Si lo haces, te habrás ganado la gratitud de un capitán.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        615,
        'esES',
        'Hola, hola, $N. El capitán me dijo que vas a por Negolash, ¿eh?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        615,
        'esES',
        'El alfanje del capitán',
        'Habla con Sprogger.',
        'Después de perder mi primer barco a manos de esos gigantes, compré otro. Lo llamé La Venganza de Smotts, lo llené de provisiones y tripulación y zarpé para encontrar a los villanos. Los encontré, pero... me derrotaron. Destrozaron La Venganza de Smotts, mataron a mi segunda tripulación y me pusieron en otro bote salvavidas.$B$BEsta vez otro de los gigantes, Negolash, robó mi alfanje.$B$B¡Enfréntate a Negolash y tráeme mi alfanje!$B$BHabla con Sprogger. Era mi cocinero en La Venganza de Smotts y sobrevivíó al último ataque. Él puede ayudarte a encontrar al gigante.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        616,
        'esES',
        'Interesante. Hace algún tiempo, creo recordar haber leído un libro que sugería...$b$bAh, por supuesto, era una leyenda de los troles. Si lo que informa Krazek es cierto, quizá pronto pueda añadir la Piedra de las Mareas a mi colección de artefactos y reliquias antiguas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        616,
        'esES',
        'La isla embrujada',
        'Habla con el barón Revilgaz en Bahía del Botín.',
        'El barón Revilgaz me ha pedido que mantenga el oído atento a rumores de cosas extrañas y fuera de lugar en Bahía del Botín y Tuercespina. Normalmente no hago mucho caso a historias de fantasmas, pero oí a unos marineros en la taberna hablar de una isla embrujada frente a la costa. Dicen que hay elementales de agua y un fantasma goblin delirante.$b$bSi vas a hablar con Revilgaz, ¿podrías transmitirle esa historia?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        617,
        'esES',
        '¡Bien hecho, $N! Diez tallos de junco akiris no resultaron ser un reto tan grande después de todo, ¿eh? Sin ofender a los nagas, pero oye, cada cual tiene que ganarse la vida.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        617,
        'esES',
        'Manojos de akiris',
        'Lleva 10 manojos de junco akiris al corsario Bloads en Bahía del Botín.',
        '¿Buscas trabajo, $N? Quizá tenga algo si estás a la altura de un pequeño reto.$B$BTengo un amigo llamado Groy que se forra vendiendo lo que los nagas llaman junco akiris: es una especie de junco oceánico valioso. No estoy muy seguro de para qué sirve, pero paga bien por manojos de esa planta.$B$BTraeme diez tallos de eso y tendremos negocios que hacer. A los nagas se les vio por última vez a lo largo de la playa al norte de aquí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        618,
        'esES',
        '¡Conseguiste mi alfanje de Negolash! ¡No me puedo creer mi suerte, $N! Conocerte ha cambiado mi fortuna a mejor, ¡no hay duda!$B$B¡Gracias! Y si alguna vez consigo un barco nuevo y quieres navegar por los mares, serás mi invitado de honor.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        618,
        'esES',
        'Frente a Negolash',
        'Lleva 10 alitas de ?guila ratonera asadas y 5 botellas de vino de parra de la jungla al bote salvavidas del capit?n Smotts.$B$BMate a Negolash y lleva el alfanje de Smotts al capit?n Smotts en Tuercespina.',
        'Negolash es un gigante hambriento.$B$BCuando los gigantes destruyeron nuestro barco, Negolash fue directo a mi cocina. No tenía hambre de tripulación como los otros gigantes. Negolash quería vino... y mis alitas de águila ratonera asadas. ¡Son mi especialidad y tuve que ir hasta Las Tierras Inhóspitas a por la receta!$B$BSi quieres atraer al gigante, hazte con algo de vino y un buen montón de alitas de águila ratonera. Ponlas en nuestro viejo bote salvavidas, al sureste de aquí a lo largo de la costa. ¡Cuando Negolash huela toda esa comida, vendrá seguro!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        619,
        'esES',
        'Apilas comida y bebida sobre la balsa...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (619, 'esES', 'Atrayendo a Negolash', '', '', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        620,
        'esES',
        'Hola. ¿Tienes algún asunto que tratar conmigo?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        620,
        'esES',
        'La faja bordada con monograma',
        'Devuelve la faja bordada con monograma a su dueño.',
        'Esta fina faja tiene las letras «HS» bordadas a lo largo del dobladillo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        621,
        'esES',
        '¡Ah, muy bien! Aquí tienes tu paga.$B$BY aquí tienes un extra... por tu discreción.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        621,
        'esES',
        'El secreto de Zanzil',
        'Lleva 12 muestras de la mezcla de Zanzil a Crank Fizzlebub en Bahía del Botín.',
        'Zanzil el Desterrado habita con sus seguidores en las Ruinas de Jubuwal y Aboraz, al noreste de Bahía del Botín. Está exiliado de su tribu. ¿Por qué? Bueno...$B$BZanzil tiene métodos para doblegar la mente de otros, y sus líderes le temen. Usa una mezcla de plantas de la jungla en sus seguidores para suprimir su voluntad y fortalecer sus cuerpos.$B$BSu mezcla valdría mucho para quienes desean controlar a los demás.$B$BTráeme muestras de su mezcla y les encontraré un uso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        622,
        'esES',
        '¡Está arreglada! ¡Qué bien, ahora puedo empezar a preparar la cena! Muchas gracias, $N.$B$BEspero que estuvieras bien en Bahía del Botín. Ese lugar puede ponerse bastante áspero y... oí rumores de que los goblins a veces arrastran a marineros borrachos a sus barcos de esclavos y se los llevan a saber dónde... a hacer saber qué...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        622,
        'esES',
        'Regreso junto al cabo Kaleb',
        'Lleva la olla arreglada de Krazek al cabo Kaleb en el Campamento Rebelde.',
        'Mientras no estabas arreglé la olla que me trajiste. ¡Hasta le añadí un silbato de vapor extra y mira! ¡Tiene una picadora nueva en el fondo que cortará huesos de pierna como si nada!$B$B¡Sí, sí, la olla de cocción lenta de Krazek es un éxito seguro para cualquier cocinero! Estoy seguro de que su dueño quedará satisfecho.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        623,
        'esES',
        '¿¿Qué?? Tengo cosas mucho mejores que hacer que hablar con gentuza como tú, $c. Haz que merezca la pena o lárgate de mi vista.$B$B¿Eh? ¿Te envió Bloads, eh? Bueno, ¿qué me traes?$B$B<Privateer Groy looks over the bundle carefully.>$B$BNo está mal, nada mal. Otro manojo dejará bastante contento a mi cliente.$B$BSupongo que tu siguiente pregunta será sobre dinero, ¿eh, $c? ¡Pues claro que sí!$B$BToma estas monedas y un consejo: sal de mis muelles.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        623,
        'esES',
        'Manojos de akiris',
        'Lleva un manojo de juncos akiris al corsario Groy en Theramore.',
        '$N, ya que te tengo aquí, recibí un mensaje de Groy mientras no estabas. Comentó que estaba satisfecho con el último envío que llegó y que tiene un cliente que quiere más de esa mercancía cuanto antes.$B$BNo iré a Theramore en una semana, pero si estás dispuesto a hacer el viaje, no hay motivo para que no le lleves tú el encargo.$B$B¿Te sientes aventurero? Sabes dónde está el Marjal Revolcafango, ¿verdad? Aunque ten cuidado: Theramore puede ser peligrosa si no eres del tipo de gente que conviene.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        624,
        'esES',
        'El pergamino empapado contiene la siguiente pista...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        624,
        'esES',
        'El acertijo de Cortello',
        '¡Resuelve el acertijo!',
        'Hay un puente ornamentado y muy transitado$bAl este del Paso de la Muerte y al sur de Crestagrana$bDebajo aguarda algo para ti$bAlgunos lo llaman pista, otros indicio$bAllí yacerá por infinitos mañanas$bAguardando su momento en el Pantano de las Penas',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (625, 'esES', 'Encuentras un pergamino mohoso.', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        625,
        'esES',
        'El acertijo de Cortello',
        '¡Resuelve el acertijo!',
        'Una tierra lejana en Kalimdor aguarda$bDonde el peligro ha truncado esperanzas y destinos$bAl este de Los Baldíos el clima es duro$bLa penumbra y el peligro marcan el Marjal Revolcafango$bPero allí yace una pista para quienes superen la prueba$bEsperando ser hallada en una cueva al suroeste',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        626,
        'esES',
        'Abres el cofre para descubrir...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        626,
        'esES',
        'El acertijo de Cortello',
        '¡Resuelve el acertijo!',
        '¡A Lordaeron! La gran tierra de agitación$bDonde valientes soldados lidian con la muerte$bÁbrete paso entre el gran tumulto$bAllí hallarás el final de esta mision$bA lo largo de la costa de Los Humedales, en la base de las grandes cataratas$b¡Bajo el agua te llama tu tesoro!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        627,
        'esES',
        '¡Ah, espléndido! Menudo favor me has hecho.$B$BAquí tienes tu pago...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        627,
        'esES',
        'Un favor para Krazek',
        'Lleva 4 cargas de mena de piedra de sangre inferior a Krazek en Bahía del Botín.',
        'Hay una cueva en la montaña en el Cañón de la Garganta Seca, muy al norte en las Tierras Altas de Arathi. En esa cueva hay una mena rara: piedra de sangre. La piedra de sangre de esta cueva no es de la mejor calidad, pero incluso la piedra de sangre de baja calidad es valiosa... para quienes saben cómo usarla.$B$BMe gustaría conseguir algo.$B$BArreglaré tu olla de cocción lenta, pero mientras trabajo en ella... tráeme muestras de piedra de sangre. Si me traes suficientes, hasta te daré una bonificación.$B$B¡Ah, y si no tienes la habilidad para minarla... busca a alguien que la tenga!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        628,
        'esES',
        '¡Genial! Gracias a tu ayuda tendré este pedido listo y enviado al director Riddlevox en el próximo barco a Minahonda. ¡Incluso adelantado al plazo!$b$bPor todo tu esfuerzo, toma: hice un par extra, así que llévate uno. Corre por cuenta de Drizzlik.$b$b¡Y recuerda, no hay bota tan fina como una de la línea Excelsior de Drizzlik!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        628,
        'esES',
        'Excelsior',
        'Lleva una piel de crocolisco anciano a Drizzlik en Bahía del Botín.',
        'Con el interior terminado, solo falta añadir la capa exterior. Para esto solo uso las mejores pieles de crocolisco anciano. Son más duraderas y un mejor lienzo —por así decirlo— para añadir los diseños y detalles que distinguen la línea Excelsior de Drizzlik.$b$bSin embargo, es difícil encontrar esa piel perfecta; la única que encaja con mi plan es la piel de un crocolisco de agua salada anciano. Los ancianos solo salen a defender a los demás crocoliscos de agua salada, así que quizá tengas que matar a unos cuantos para atraer a uno.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        629,
        'esES',
        'Esto es bueno. Cuando regrese a Orgrimmar colocaré este fragmento en un lugar sagrado. Nos recordará la fuerza y el honor de Gri''lek.$b$bGracias, $N. Tus hazañas marcan una amistad creciente con la tribu Lanza Negra.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        629,
        'esES',
        'El Arrecife Vil',
        'Lleva un fragmento de tablilla a Kin''weelay en el Campamento Base Grom''gol.',
        'Hace mucho tiempo, un gran temblor de tierra hundió una antigua ciudad trol bajo las aguas de la Costa Salvaje, al noroeste. Llamamos a ese lugar el Arrecife Vil, pues ahora residen múrlocs en las ruinas de la ciudad, atacando a cualquiera que se acerque.$B$BHay una vieja tablilla entre esas ruinas que cuenta el antiguo relato de Gri''lek, un héroe de las leyendas troles. El relato es sagrado para la tribu Lanza Negra y, aunque la tablilla es demasiado grande para moverla, quiero un fragmento de ella para consagrarlo en nuestro nuevo hogar en Orgrimmar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        630,
        'esES',
        '$N, me has salvado de una gran deshonra. Si estuviera en mi mano, te ofrecería un lugar entre mi tribu. Pero por ahora, todo lo que puedo ofrecerte es este emblema por el valor y la nobleza que has demostrado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        630,
        'esES',
        'Mensaje en una botella',
        'Mata al rey Mukla y regresa junto a la princesa Poobah con la llave para liberarla.',
        '$N, pongo mi fe en ti y en cualquiera que puedas reunir para ayudar a liberarme. El gran Rey Mukla Melaceleste es mi captor. Él domina a las bestias de esta isla y me mantienen aquí contra mi voluntad con la ayuda de esta cadena. Si logras matarlo y encontrar la llave de este grillete, te estaré profundamente agradecida.$B$BA menudo lo oigo por el lado sureste de la isla, pero ten cuidado, por favor: no es algo que deba tomarse a la ligera.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        631,
        'esES',
        'Registras el diminuto cadáver enano. Grabado en el casco puedes leer con claridad: Ebenezer Rustlocke.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        631,
        'esES',
        'El Puente Thandol',
        'Rhag Garmason quiere que localices al Viejo Rustlocke.',
        'Una explosión tremenda retumbó por las colinas. ¡Fue horrible, te lo digo yo!$b$bBuenos soldados murieron defendiendo el Puente Thandol. Barbaf?rrea dice que nos vengaremos de los Hierro Negro cuando todo termine.$b$bEstamos en un buen apuro y no veo refuerzos a la vista. Barbaf?rrea envió al Viejo Rustlocke a explorar el puente oriental para ver si podíamos asegurarlo.$b$bEso fue hace días. No tenemos efectivos para buscarlo con Dun Modr bajo asedio.$b$bQuizá puedas encontrarlo...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        632,
        'esES',
        'Oh, cielos, la noticia es grave...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        632,
        'esES',
        'El Puente Thandol',
        'Informa a Rhag Garmason en Dun Modir, en Los Humedales, y muéstrale el pergamino que encontraste en el cadáver de Rustlocke.',
        'Parece que el pobre Viejo Rustlocke topó con una emboscada de los Hierro Negro. Notas un pergamino junto a su puño cerrado.$b$bInforma de la sombría noticia a Rhag Garmason y muéstrale lo que encontraste.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        633,
        'esES',
        '¡El puente restante está a salvo! Has prestado un gran servicio al rey Magni y al pueblo de Khaz Modan.$B$BAhora solo queda aguantar lo suficiente para que lleguen los refuerzos...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        633,
        'esES',
        'El Puente Thandol',
        'Destruye el alijo de explosivos.',
        '¡Por Dios, no! Pobre Rustlocke. Es una verdadera tragedia, en efecto.$b$bNo debemos dejar que su muerte sea en vano. Este pergamino que descubriste indica que Kam Furia Profunda, el cerebro detrás del ataque original, dispuso esconder un alijo de explosivos justo al otro lado del Puente Thandol, en las Tierras Altas de Arathi.$b$b¡Si esos explosivos llegan al puente, nuestra principal línea de suministro hacia el norte quedará cortada! ¡Hay que destruir el alijo, $n! Vuelve a verme cuando completes tu misión.$b$bEres nuestra única esperanza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        634,
        'esES',
        'Mis condolencias para Barbaf?rrea y sus valientes soldados. La noticia de la tragedia del Puente Thandol y la ca?da de Dun Modr pesa mucho en mi coraz?n.$B$B?Pero Stromgarde ha ca?do! De ah? nuestra presencia aqu? en Sentencia. Nos enfrentamos a reconquistar nuestra propia gran ciudad.$B$BEl honor y el deber exigen que no abandonemos las Tierras Altas hasta que Stromgarde alce de nuevo el poderoso estandarte del Rey. Enviar? un mensaje a Barbaf?rrea dici?ndole que est? por su cuenta...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        634,
        'esES',
        'Súplica a la Alianza',
        'Busca al capitán Nials en Sentencia en las Tierras Altas de Arathi.',
        'Te pido un pequeño favor más, $c. Esperamos las reservas de Forjaz. Sin embargo, Roggo sabe de un campamento de la Alianza al norte, en las Tierras Altas de Arathi, en Sentencia.$b$bViaja hasta allí y busca al capitán Nials. Pregúntale al buen capitán si la Alianza puede destinar algunos soldados para ayudarnos a recuperar Dun Modr y el Puente Thandol.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        635,
        'esES',
        'Este cristal pulsa, como si una fuerza viva estuviera atrapada en su interior.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        635,
        'esES',
        'Cristal en las montañas',
        'Encuentra el cristal de tu visión.',
        'Este fragmento pulsa mientras lo sostienes...$B$BSientes una especie de súplica emanando del fragmento, como si alguien intentara comunicarse, alguien que necesita tu ayuda desesperadamente.$B$BUna visión aparece en tu mente: las montañas del norte de Arathi y un cristal brillante que sobresale de la tierra allí.$B$BTe sientes atraído hacia ese lugar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        636,
        'esES',
        'Leyendas de la Tierra <NYI>',
        'Encuentra los Fragmentos de Myzrael.',
        'Este libro cuenta la historia de una princesa elemental, Myzrael, y de su encarcelamiento en las profundidades bajo las Tierras Altas de Arathi.$B$BTambién habla de un afloramiento secreto de cristales en las tierras altas. Estos cristales, los Fragmentos de Myzrael, son una ventana a la prisión de la princesa.$B$BSi un alma valiente encontrara los Fragmentos de Myzrael, entonces quizá $ghe:she; podría hablar con ella...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        637,
        'esES',
        '¿Dices que viste a mi Sully atrapado bajo las aguas heladas? ¡Di que no es cierto!$B$BDéjame leer lo que escribió...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        637,
        'esES',
        'La carta de Sully Balloo',
        'Entrega la carta de Sully Balloo a Sara Balloo.',
        'El sobre empapado y desgarrado por la guerra se disuelve en tus manos, dejándote unas cuantas páginas de una carta escritas con esmerado cuidado.$b$bLa carta está dirigida a la Sra. Sara Balloo de Forjaz y comienza: «Mi querida Sara...»',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        638,
        'esES',
        '¿Cómo te va, $c? La tarea que nos ha encomendado Vol''jin será difícil, y cualquier ayuda que puedas prestar será apreciada y necesaria.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        638,
        'esES',
        'Matatuerco',
        'Viaja a Sentencia Muerta en las Tierras Altas de Arathi y habla con Zengu.',
        'Con Thoras Matatuerco muerto y Stromgarde en ruinas, Vol''jin ha ordenado que hagamos todo lo posible por arrebatar de manos de los humanos la legendaria espada Trol''kalar, para poder usarla en nuestras próximas batallas contra los troles de Zul''Gurub.$b$bZengu, uno de nuestros cazadores más experimentados, fue enviado a Sentencia Muerta, en el noreste de las Tierras Altas de Arathi, para supervisar su obtención.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        639,
        'esES',
        'Excelente, mon. Es un buen comienzo para reunir los sellos que necesitaremos para sacar Trol''kalar de la tumba de Matatuerco.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        639,
        'esES',
        'Sello de Strom',
        'Consigue el Sello de Strom para Zengu en Sentencia Muerta.',
        'En tiempos antiguos, los troles lucharon contra el Imperio de Arathor y nuestro adversario más capaz fue lord Ignaeus de Strom, apodado Matatuerco. Cabalgaba a la batalla empuñando Trol''kalar —asesina de troles, en su antigua lengua.$b$bPero ahora los hijos de Matatuerco están debilitados y su bastión ha quedado reducido a ruinas.$b$bLa espada está protegida por varios sellos que se dividieron entre los supervivientes de Stromgarde, y debemos recuperarlos.$b$bEl primero se lo llevó el Sindicato; uno de sus hombres en Stromgarde debería tenerlo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        640,
        'esES',
        '¡Ah, necesitas que reconstruya este sello? No debería ser demasiado difícil... todas las piezas parecen estar aquí y la estructura mágica será fácil de recomponer.$b$bQuizá quieras cerrar los ojos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        640,
        'esES',
        'El sello roto',
        'Recupera los 5 fragmentos de sello de los defensores en Stromgarde y llévaselos a Tor''gan en Sentencia Muerta.',
        'La tumba de Thoras Matatuerco está protegida por tres sellos; el primero de ellos lo recuperaste del Sindicato. Los otros dos serán más difíciles de conseguir, ya que están en poder de la milicia de Stromgarde, firmemente atrincherada.$b$bEl sello de Thoradin fue dividido en cinco piezas por el hijo de Thoras, Galen, y repartido entre los defensores de Stromgarde. Recupera las piezas y llévaselas a Tor''gan, el chamán trol; él podrá unirlas para formar el sello completo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        641,
        'esES',
        'Estamos a mitad de camino para poder sacar Trol''kalar de la tumba de Matatuerco. No sabemos exactamente dónde está el tercer sello, ya que sus portadores parecen moverse bastante por Arathi, pero confío en que lograrás encontrarlo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        641,
        'esES',
        'Sello de Thoradin',
        'Lleva el Sello de Thoradin restaurado a Zengu en Sentencia Muerta.',
        'La reconstrucción funcionó a la perfección. Ahora el sello puede usarse para abrir el sello de la tumba de Matatuerco. Devuélvelo a Zengu; sin duda tiene más tareas para que completes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        642,
        'esES',
        '¡Ah! Activaste estos fragmentos. ¡Ya me siento más yo misma!$b$bPero, por desgracia, aún estoy lejos de ser libre...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        642,
        'esES',
        'La princesa atrapada',
        'Reúne 12 motas de Myzrael y llévalas a los Fragmentos Iridiscentes en el Ca??n de la Garganta Seca.',
        'Me llamo Myzrael. Soy una princesa de la tierra y mis captores, los gigantes, me han atrapado en las profundidades bajo las Tierras Altas de Arathi. Estos fragmentos de cristal son la única forma en que puedo hablar con el mundo de la superficie.$B$BPor favor, ayúdame. Aliados de los gigantes, los kóbolds Garganta Seca, tienen un fragmento como este en su Ca??n de la Garganta Seca, al este. Para dar energía al grupo, debes reunir motas de Myzrael de los kóbolds y aplicarlas a él.$B$B¡Te lo ruego, $N, asísteme!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        643,
        'esES',
        'Perder a su líder de caballería supondrá un duro golpe para los defensores de Stromgarde. Mejor aún, significa que solo nos falta un sello para poder tener Trol''kalar para nosotros.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        643,
        'esES',
        'Sello de Arathor',
        'Recupera el Sello de Arathor y devuélvelo a Zengu en Sentencia Muerta.',
        'Aunque apenas puede decirse que controlen Stromgarde, por no hablar de todas las Tierras Altas de Arathi, el príncipe humano pasea los restos de su caballería por el campo. No entiendo por qué lo hace, pero ¿quién entiende cómo piensan los humanos, eh?$b$bSea cual sea su motivo, lo más importante es que ha entregado uno de los sellos al teniente Valorcall, su líder de caballería. Localízalo y tráeme su sello.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        644,
        'esES',
        'Menudo día este, $c. La sangre de Matatuerco ya no atormentará a mi pueblo, y los sellos necesarios para tomar Trol''kalar están en nuestro poder. Pronto, muy pronto, golpearemos contra los odiados troles de Zul''Gurub.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        644,
        'esES',
        'Sello de Matatuerco',
        'Mata al príncipe Galen Matatuerco y lleva el Sello de Matatuerco a Zengu en Sentencia Muerta.',
        'El último de los sellos necesarios para abrir la tumba de Thoras Matatuerco lo posee su hijo en persona. Reside en lo profundo de Stromgarde, en una capilla de los distritos en manos de la milicia. El príncipe Galen está bien protegido y tampoco es mal guerrero, así que esta tarea podría resultar sumamente difícil.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        645,
        'esES',
        'Al hacer coincidir las líneas de la fachada de la tumba de Matatuerco con las líneas brillantes del Sello de Ignaeus, un destello de luz consume el Sello y la legendaria espada Trol''kalar queda liberada de la empuñadura de las manos de piedra.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        645,
        'esES',
        'Trol''kalar',
        'Recupera Trol''kalar de la tumba de Matatuerco en Stromgarde.',
        '¿Qué es esto? Al reunirse los cuatro sellos, se han fusionado para crear uno solo. No cabe duda de que podrá romper las protecciones colocadas sobre la tumba de Matatuerco.$b$bLos restos de Matatuerco están sepultados en el Sanctasanctórum, detrás de la capilla en Stromgarde. Recupera Trol''kalar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        646,
        'esES',
        'Durante generaciones, las fuerzas de Strom y Arathor asolaron a los troles. Ahora su mayor arma está en nuestras manos. Nuestro lento avance en los húmedos bosques de Zul''Gurub se ha acabado.$b$bTu ayuda ha sido grande, $N, y los troles Lanza Negra están en deuda contigo.$b$bMe aseguraré de que la espada sea entregada a Nimboya en Grom''gol.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        646,
        'esES',
        'Trol''kalar',
        'Entrega Trol''kalar a Zengu en Sentencia Muerta.',
        'La luz se desvanece lentamente; la espada Trol''kalar, custodiada dentro de una vaina de piedra, ha sido liberada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        647,
        'esES',
        '¡Ah, nada como el licor de luna de MacKreel el Brumoso para entonarte en un día fresco! Y aquí estaba yo pensando que el muy pillo volvería a retrasarse con sus cuentas. ¡Gracias, amigo! ¡Muchas gracias de verdad!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        647,
        'esES',
        'El licor de luna de MacKreel',
        'Lleva el licor de luna de MacKreel al maestro cervecero Bilger en Costasur.',
        '¡Me tomé bastante de ese viejo licor de luna anoche! Barbaf?rrea me cortaría la cabeza si supiera que me quedé dormido durante mi guardia.$b$bMe duele la azotea que da miedo. Parecía que pasaba por encima toda una brigada de máquinas de asedio con tanto retumbar.$b$b¡Oh, cielos, mira la hora! Le prometí al maestro cervecero Bilger en Costasur que saldaría mi deuda con él enviándole algo de licor de luna.$b$b¡Pero solo quedan 15 minutos antes de que se me pase el plazo! Llévale esta tanda, ¿quieres? ¡Y date prisa!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        648,
        'esES',
        '¡Oh, TÚ ERES el gran salvador de OOX-17/TN! ¡Ni siquiera puedo empezar a expresarte mi agradecimiento por tu ayuda! Mi serie de robots rastreadores necesita más desarrollo, pero tu recuperación me ha ahorrado incontables horas de reconstrucción, además de muchas monedas de oro en costes de reactivación!$b$bPor favor, elige cualquiera de estos objetos que tengo. Espero que le des buen uso. ¡Gracias de nuevo por tu generosa ayuda; mis robots y yo estamos en deuda contigo!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        648,
        'esES',
        '¡Rescata a OOX-17/TN!',
        'Escolta a OOX-17/TN a un lugar seguro y luego informa a Oglethorpe Obnoticus en Bahía del Botín.',
        'La voz del gnomo crepita una vez más desde el robot:$B$B«Necesito mover a OOX-17/TN a un lugar abierto y seguro para que pueda iniciar un largo procedimiento de despegue. Tiene camuflaje integrado, pero necesito tiempo por mi parte para volver a ponerlo operativo. Necesito que escoltes al robot desde su ubicación actual hasta, digamos, cerca de las Cavernas del Tiempo! ¡Ese debería ser un lugar perfecto y con tiempo suficiente para poner las cosas en línea!»$B$B«¡Escóltalo a salvo y luego ven a hablar conmigo en Bahía del Botín! Oglethorpe Obnoticus, fin de la transmisión.»',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        649,
        'esES',
        'Ah, sí, lo del Ripple que quiere papá. Quiere vendérselo a una taberna aquí en Orgrimmar, pero sacaremos más dinero si está en su embalaje original. Conozco a alguien que puede hacerlo, y está en Los Humedales, donde está el Ripple. Pero es, ejem, un alto elfo.$b$bBueno, es un buen alto elfo, ya que no forma parte de la Alianza. Bueno, no es tanto un buen alto elfo como un alto elfo borracho. Le encanta, y quiero decir que LE ENCANTA, el agua de fuego.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        649,
        'esES',
        'Recuperación de Ripple',
        'Habla con Malton Droffers en Orgrimmar.',
        'Tengo un trabajo de recuperación para ti y, si eres un aficionado al buen Ripple como yo, este encargo te encantará. ¡Ripple!$B$BEs una bebida, memo.$B$BUn puesto avanzado abandonado de la Horda tiene un alijo de Ripple de miel de Los Humedales de cuando estaban en activo. ¡Ya no se consigue un Ripple tan bueno como ese! Uno de los socios pasmados de Malton conoce el asunto, así que irás allí y me traerás una caja de Ripple embalado, ¡y dos para mi propia colección! Habla con Malton; él te dará todos los detalles.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        650,
        'esES',
        '¡Ah, así que conoces a Malton? Es un viejo compañero de copas mío. Verás, he descubierto algo que trasciende las fronteras de tratados y alianzas artificiales: el alcohol. Si todos saciáramos nuestra sed con sus dichosas cualidades, todos estaríamos mucho mejor espiritualmente.$b$bPor desgracia, algo me dice que tu visita aquí no es para aprender sobre los valores redentores del alcohol, ¿verdad?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        650,
        'esES',
        'Recuperación de Ripple',
        'Habla con Gilveradin Cazasol; su campamento está situado en Los Humedales.',
        'El elfo con el que tendrás que hablar es Gilveradin Cazasol. ¡Puede nombrar cualquier vino, añada y todo, con solo olerlo! Él puede embalar el Ripple que necesitamos, así que tendrás que hablar con él. Necesitamos seis botellas para embalar, dos para papá y las que quiera él... y créeme, querrá unas cuantas. ¡Cuando hayas embalado el Ripple y conseguido las dos botellas de papá, vuelve aquí!$B$BEl campamento de Gilveradin está cerca de algún refugio de altos elfos en Los Humedales, y esos altos elfos no son buenos. Créeme.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        651,
        'esES',
        '<Myzrael speaks through the stone.>$b$b¡Lo has conseguido! ¡Abriste las Piedras de Atadura! Puedo sentir que los grilletes a mi alrededor se aflojan y la libertad está cada vez más cerca.$b$bEres un noble $c, $N. ¡Mi salvador!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        651,
        'esES',
        'Piedras de atadura',
        'Reúne la Llave Ardiente, la Llave Creciente y la Llave Atronadora de la Piedra de Atadura Occidental, la Piedra de Atadura Oriental y la Piedra de Atadura Exterior.$B$BLlévalas a la Piedra de Atadura Interior.',
        'Cuatro Piedras de Atadura están esparcidas por todo Arathi. Estas piedras me mantienen clavada bajo la tierra.$B$BPara abrirlas debes abrir la más poderosa: la Piedra de Atadura Interior. Y para hacer eso, debes reunir llaves de las otras tres.$B$BEsas piedras están vigiladas por guardianes, pero si eres astuto, o tienes suerte, quizá encuentres formas de desterrarlos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        652,
        'esES',
        'Colocas la vara en la piedra angular. Y se siente un temblor bajo tus pies...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        652,
        'esES',
        'Rompiendo la Piedra Angular',
        'Busca y mata a Fozruk. Lleva la Vara del Orden a la Piedra Angular en las Tierras Altas de Arathi.',
        'Abrir las Piedras de Atadura aflojó gran parte de mi confinamiento, pero una cerradura aún me mantiene encadenada. Es la Piedra Angular que ves entre este círculo de piedras. Y la llave la tiene uno de mis captores, el vigía de piedra Fozruk.$B$BDebes obtener esa llave, que los vigías de piedra llaman la Vara del Orden, de Fozruk y usarla para abrir la Piedra Angular.$B$B$N, has hecho tanto para ayudarme. Solo un poco más... ¡y mi gratitud sacudirá los mismos cimientos de la tierra!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        653,
        'esES',
        'La Dama me habló de tu llegada, $c. Eres bienvenido en mi morada, pues tú, como yo, sirves a una causa superior.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        653,
        'esES',
        'Los aliados de Myzrael',
        'Habla con Gerrig Agarrahueso en la Caverna Solitaria de Forjaz.',
        '<Myzrael speaks.>$B$B¡Libre! ¡SOY LIBRE! Soy libre para reunir fuerzas, oculta de mis captores. Pues si se enfrentaran a mí ahora, sin duda me abrumarían y volverían a encarcelarme.$B$B¡Pero con el tiempo me enfrentaré a los gigantes y lamentarán haberme mantenido cautiva!$B$BEres un noble aliado, $N. Volveré a necesitar tu ayuda a su debido tiempo. Cuando esté lista, necesitaré que me invoques a la superficie.$B$BHabla con Gerrig Agarrahueso. Está en Forjaz, en una tienda de la Caverna Solitaria. Él sabe cómo se me puede invocar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        654,
        'esES',
        'Muy bien entonces, me llevará solo un segundo retirar la fuente de energía. Después de eso, ya puedes hacer con él lo que quieras sin tener que preocuparte por perder los datos del interior.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        654,
        'esES',
        'Muestreo de campo en Tanaris',
        'Consigue muestras sin analizar de 8 basiliscos, 8 hienas y 8 escorpiones. Lleva el kit de pruebas de vuelta al ingeniero jefe Sentipanto en Gadgetzan antes de que se agote la fuente de energía.',
        'Activar la fuente de energía hace que el kit de pruebas de campo empiece a brillar y vibrar. Parece estar funcionando según lo previsto.$B$BLo enviaré de inmediato.$B$BSegiún el ingeniero jefe Sentipanto, ahora tienes algo de tiempo para recoger los datos que necesitas en el desierto de Tanaris.$B$BVuelve junto a él cuando hayas completado la tarea.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        655,
        'esES',
        '¡Ah, hablas de Gor''mul! Sí, por lo que dice, parece que nunca se ha recuperado de la muerte de Puño Negro.$B$BGor''mul era un cautivo aquí cuando Thrall y Orgrim lucharon por liberar el campamento, pero cuando la tierra tembló y nuestros hermanos escaparon, él se quedó atrás. Vagó solo y perdido durante años sin rumbo ni esperanza, hasta que regresamos para asentarnos aquí en Sentencia Muerta.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        655,
        'esES',
        'Sentencia Muerta',
        'Habla con Tor''gan en Sentencia Muerta.',
        'Todavía lo recuerdo con claridad, como si fuera ayer... Tantos años sin esperanza, con madera y acero atándome a este lugar terrible. Entonces, por fin, ¡por fin! Ahí estaba el Jefe de Guerra. Puño Negro con su armadura de medianoche, su martillo de guerra en alto.$b$bFue... demasiado terrible... Que el golpe de un cobarde abatiera a nuestro mayor héroe. Cargó por la espalda en su caballo y luego su lanza lo atravesó... Caí de rodillas. ¿Qué esperanza quedaba? ¿Qué esperanza queda...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        656,
        'esES',
        'Al colocar los grilletes arcanos alrededor de los Fragmentos, se oye un lamento inhumano desde muy abajo. Al grito le sigue un rugido.$b$bLos Fragmentos de Myzrael ya no evocan sentimientos de calidez y seguridad como antes. Ahora pulsan con una amenaza abierta... como si lo que hay debajo albergara mala voluntad hacia la superficie.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        656,
        'esES',
        'Invocando a la princesa',
        'Ve a los Fragmentos de Myzrael, invócala y derrótala.$B$BReúne sus Grilletes Arcanos y átalos a los Fragmentos de Myzrael.',
        'Debes derrotar a Myzrael antes de que crezca en poder. Si no lo haces, una vez que haya reunido suficiente poder desafiará a sus captores. Hay quienes creen que pueden controlarla, pero si pudiera controlarse, ¿por qué la encadenaron los gigantes en primer lugar??$B$B¡Menuda lógica absurda, eh?$B$BPara derrotarla, invócala en los Fragmentos de Myzrael donde hablaste con ella por primera vez. Derrótala y reúne sus Grilletes Arcanos, luego átalos a los Fragmentos de Myzrael.$B$BHaz eso y volverá a quedar atrapada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        657,
        'esES',
        'Si le da paz a Phin, destruiré a cada uno de Los Renegados en persona. Ha hecho tanto por nosotros desde La Plaga. Nunca pensamos que volveríamos a encontrar amigos o familia.$B$BCuando estés preparado, ven a avisarme. Empezaremos enseguida.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        657,
        'esES',
        '¿Indicios de una nueva plaga?',
        'Habla con Kinelory cerca de la Granja Go''Shek en las Tierras Altas de Arathi.',
        '<Quae begins to go through the folder.>$B$BEsto SÍ que es interesante. Parece que el boticario Jorell ha estado trabajando en unos experimentos mortales aquí en Go''Shek. No sé qué tiene eso que ver con Trabalomas, pero a Phin no le gustaría que dejáramos que continuara.$B$BTuvimos un encontronazo con unos orcos mientras no estabas y no estoy en condiciones de ayudar a Kinelory. Si te animas, necesitará algo de protección cuando baje a la granja a robar cualquier investigación que Jorell aún no haya enviado a Trabalomas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        658,
        'esES',
        '¡Excelente!$B$BA ver de qué se trata...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        658,
        'esES',
        '¿Indicios de una nueva plaga?',
        'Encuentra a la mensajera Renegada y llévale su carpeta sellada a Quae cerca de la Granja Go''Shek.',
        '¿Así que Phin te envió a vigilarnos? No me sorprende; se preocupa demasiado.$B$BLlevamos días vigilando la granja y Kin afirma haber visto salir a una mensajera de esa casita al sur hace poco.$B$BHabla mucho, pero siempre puedo confiar en sus sentidos cuando estamos en zonas peligrosas.$B$BNo serás un rastreador hábil, ¿verdad? Creemos que la mensajera podría llevar notas hacia Trabalomas. Si pudiéramos hacernos con esos documentos, podrían arrojar algo de luz sobre lo que ocurre en Trabalomas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        659,
        'esES',
        'Intenta mantenerte lo más callado posible, viajero.$B$BA los orcos no les sienta nada bien que los espíen, y hay más en esta granja de lo que parece.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        659,
        'esES',
        '¿Indicios de una nueva plaga?',
        'Encuentra a Quae y a Kinelory cerca de la Granja Go''Shek en las Tierras Altas de Arathi.',
        'Saludos y bien hallado, $N. Dirijo un grupo de aventureros que investiga sucesos extraños en esta zona.$B$BMi primo en Trabalomas sacrificó hace poco a su perro Stanley porque el animal creció místicamente hasta un tamaño inmenso y atacaba con ferocidad a cualquiera que se acercara.$B$BCreo que los no-muertos están implicados y buscamos indicios que lo demuestren.$B$BDos de mis compañeros, Quae y Kinelory, se dirigieron a la Granja Go''Shek en las Tierras Altas de Arathi y no han dado señales de vida en días. ¿Los buscas por mí? Empiezo a preocuparme.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        660,
        'esES',
        'Nos has hecho un gran servicio, $N. Gracias.$B$BEspero que Kin no te haya dado demasiados quebraderos de cabeza ahí abajo. Es muy amigable, pero puede ser igual de letal cuando eres su enemigo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        660,
        'esES',
        '¿Indicios de una nueva plaga?',
        'Protege a Kinelory hasta que regrese junto a Quae.',
        'Muy bien, $N. Estoy lista si tú lo estás.$B$B¿Vamos?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        661,
        'esES',
        '¿Conque los dos alborotadores están bien después de todo? Ja, ja, me alegra oírlo. Te agradezco que me traigas noticias de su paradero y estado; me complace mucho que sigan vivos: los dos son insustituibles como amigos y compañeros de viaje.$B$B Pero... es más importante que te dé las gracias como es debido por tu ayuda. Toma. Acepta esto junto con el agradecimiento de mi grupo.$B$BCon algo de suerte, descubriremos qué traman Los Renegados y le pondremos fin.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        661,
        'esES',
        '¿Indicios de una nueva plaga?',
        'Encuentra a Phin Odelic en Costasur, en las Laderas de Trabalomas.',
        'He visto a Kinelory en mucho peor estado tras una noche en la taberna que como está ahora. Obviamente hiciste un buen trabajo protegiéndola.$B$BEsos objetos que trajo de la granja deberían permitir al menos que Phin se haga una idea de lo que ocurre aquí en Arathi. Solo para asegurarnos de que no haya represalias tras tu ataque, nos quedaremos aquí un poco más. ¿Te importaría volver a Costasur y hablar con Phin?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        662,
        'esES',
        'Saber que esta información está a salvo tranquilizará un poco al mando en Bahía del Botín. Bien hecho, $N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        662,
        'esES',
        'Rescate en alta mar',
        'El primer oficial Nilzlix quiere que recuperes las cartas náuticas y los cuadernos de bitácora del Capricho de la Doncella y el Espíritu de Trabalomas.',
        'O''Breen condujo los barcos hacia la cala. Estábamos seguros de que ahí se podía encontrar el tesoro. El Presagio atracó a salvo, pero cuando el Capricho de la Doncella y el Espíritu de Trabalomas se acercaron, las mareas empezaron a bajar. ¡La cosa más extraña que he visto jamás!$b$bEsos dos barcos encallaron contra algo... una especie de templo en el arrecife. Se hundieron tan rápido que fue una verdadera tragedia.$b$bTenemos que recuperar sus cuadernos de bitácora y sus cartas náuticas antes de irnos. ¡No podemos dejar esa información atrás para ojos indiscretos!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        663,
        'esES',
        '¡Ahoy, grumete!$b$bFue un desastre horrible. Cuernomar me quitará el barco si se entera de lo que pasó.$b$bUno de los cachivaches del profesor indicó que el tesoro perdido estaba cerca de esta cala. Metí El Presagio a atracar y hice señales al Espíritu de Trabalomas y al Capricho de la Doncella para que hicieran lo mismo.$b$bEntonces el mar retumbó. Las mareas bajaron y los dos barcos chocaron contra el arrecife.$b$bNo es solo un arrecife. Hay algo ahí abajo...$b$bAyuda a mi tripulación y te recompensaré generosamente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        663,
        'esES',
        '¡Tierra a la vista!',
        'Habla con el capitán O''Breen en la Cala de Faldir, en las Tierras Altas de Arathi.',
        'Lolo ve un diminuto $r. ¡Siempre alerta, sí que está Lolo!$b$bBienvenido a la Cala de Faldir. El capitán O''Breen dijo que solo estaríamos aquí unas horas. Justo lo suficiente para reunir el tesoro y volver a Bahía del Botín.$b$bPero Lolo cree que vamos a estar aquí mucho más tiempo que eso. Perdimos los otros dos barcos de nuestra formación. Pobres Espíritu de Trabalomas y Capricho de la Doncella. ¡Ahora descansan en el fondo del mar!$b$bLolo sugiere que hables con el capitán O''Breen si piensas quedarte por aquí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        664,
        'esES',
        '¡Buen trabajo ahí fuera, $N!$b$bEsa escoria se merecía lo que le pasó. Aunque nada me devolverá mi barco ni mi tripulación, la muerte de esos nagas me da algo de consuelo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        664,
        'esES',
        'Penas ahogadas',
        'El capitán Tripacero en la Cala de Faldir quiere que mates a 10 asaltantes Espinadaga y 3 hechiceras Espinadaga.',
        '¡Argh, qué vida más horrible! Debería estar en una tumba acuática ahora mismo, no sentado aquí junto al fuego respirando aire fresco.$b$bLa tripulación intentó con todas sus fuerzas salvar mi hermoso Capricho de la Doncella. Que Dios bendiga a los muchachos, de todo corazón.$b$bO''Breen llegó a la orilla a salvo, pero nosotros no tuvimos tanta suerte. Los mares simplemente se hundieron bajo nosotros, te lo juro.$b$bEn un segundo estamos a flote y al siguiente entra el agua a raudales. ¡Y esas bestias! Mataron a todos los supervivientes. Horrible escoria naga. Perd? el conocimiento y acabé aquí, salvado.$b$bQuiero ver muertas a esas bestias.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        665,
        'esES',
        '¡Las gafas funcionan a la perfección ahora! Bien hecho, $N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        665,
        'esES',
        'Tesoro sumergido',
        'Escolta al profesor Phizzlethorpe hasta la cueva y de vuelta.',
        'Ahora que somos Asaltantes Aguasnegras de pleno derecho, nuestro trabajo es ayudar al Sr. O''Breen a localizar el tesoro élfico perdido.$b$bEs casi imposible encontrar las gemas en el oscuro mar sin ayuda. El doctor ha construido unas gafas que ayudarán. Necesita que las gafas se carguen con la energía procedente de la piedra encantada en la cueva, justo colina arriba.$b$b¡Pero la cueva está maldita! Cuando nos acercamos, sufrimos emboscadas. Defiéndeme y podr? canalizar la energía de la piedra hacia las gafas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        666,
        'esES',
        '¡Soberbio, $N! ¡El capitán estará encantado! ¡Y espera a que la noticia llegue a oídos del maestre de flota Cuernomar!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        666,
        'esES',
        'Tesoro sumergido',
        'El doctor Calibregarras en la Cala de Faldir quiere que recojas 10 gemas élficas y le devuelvas las Gafas de Búsqueda de Gemas cuando termines.',
        'El tesoro lleva tanto tiempo en el fondo marino que las gemas se han calcificado en piedra gruesa. Pero el poder canalizado en estas gafas te permitirá localizarlas fácilmente.$b$b¡Un poco de ingenio gn?mico da mucho de sí!$b$bAsí que toma prestadas las Gafas de Búsqueda de Gemas, $n, y mira si puedes recoger algo del tesoro perdido para el capitán O''Breen.$b$bYo mismo nadaría hasta ahí abajo, pero... ejem... bueno, tengo asuntos científicos importantes que atender aquí arriba, en tierra firme y seca... eh, sí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        667,
        'esES',
        '¡Sobrevivimos al ataque!$b$bNo podríamos haberlo logrado sin ti, $N.$b$bZarparémos en cuanto suba la marea. Si no fueras un héroe tan prometedor, te ofrecería un puesto en mi tripulación. Pero veo que tienes asuntos mayores entre manos.$b$bAunque seas un $r enclenque...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        667,
        'esES',
        'Muerte desde las profundidades',
        'Protege a Temblores O''Breen durante el ataque.',
        'Esto pinta mal. Parece que los Espinadaga se están concentrando para un ataque.$b$bLos nagas son conocidos por su crueldad en combate. Seguirán atacando hasta que esté muerto.$b$bNo valoro mi propia vida por encima de la de los miembros de mi tripulación, pero debes ayudar a defenderme. La tripulación no podrá regresar a Bahía del Botín sin mi conocimiento de los mares.$b$bLos nagas vendrán desde el mar. Necesito que permanezcas aquí arriba conmigo para rechazar el ataque. Maneja el cañón y hazlos retroceder.$b$b¿Estás listo, $n?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        668,
        'esES',
        '¿Conque los pequeños gnomos demostraron su valía después de todo? ¡Sabía que manteníamos cerca a esos mordisqueatobillos por alguna razón!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        668,
        'esES',
        'Tesoro sumergido',
        'Lleva las gemas élficas al capitán O''Breen en la Cala de Faldir, en las Tierras Altas de Arathi.',
        'No hagamos esperar al capitán O''Breen. Querrá ver estas gemas de primera mano. ¡Al fin y al cabo, para eso estamos aquí!$b$bY tras unas semanas tratando con estos piratas, el profesor y yo nos hemos dado cuenta de que lo último que conviene a nuestra salud es que nos pillen aferrados a su tesoro.$b$bToma, $n, llévaselas a O''Breen.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        669,
        'esES',
        '¡Ajá, déjaselo al viejo y buen Temblores O''Breen! ¡Sabía que era el capitán adecuado para la misión!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        669,
        'esES',
        'Tesoro sumergido',
        'Lleva la muestra de gema élfica al maestre de flota Cuernomar en Bahía del Botín, en el Valle de Tuercespina.',
        'El maestre de flota Cuernomar querrá enterarse de nuestro hallazgo de inmediato.$b$bPero como ves, no estamos en muy buena posición para salir de aquí. No solo la marea está demasiado baja, sino que esas malditas criaturas a las que molestamos vigilan de cerca nuestros movimientos.$b$bLe harás un gran servicio a los Asaltantes Aguasnegras si puedes avisar al maestre de flota Cuernomar en Bahía del Botín de que descubrimos el tesoro y estamos trabajando para extraer más. Llévale esta muestra como prueba.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        670,
        'esES',
        'Gracias por realizar un viaje tan largo y peligroso. Tienes la gratitud de los Asaltantes Aguasnegras.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        670,
        'esES',
        'Tesoro sumergido',
        'Entrega la carta de Cuernomar a Temblores O''Breen en la Cala de Faldir, en las Tierras Altas de Arathi.',
        'Vamos, $n, pareces del tipo aventurero. Mi flota está varada en Bahía del Botín hasta que podamos reabastecernos.$b$bSe están cociendo cosas graves aquí y en el extranjero, y necesito hacer llegar correspondencia ultrasecreta a Temblores O''Breen, que está atado frente a la costa de Arathi.$b$b¿Puedo confiar en que entregues este mensaje a salvo y con discreción?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        671,
        'esES',
        'Me llevará algún tiempo averiguar las verdaderas intenciones del Sindicato, pero su evidente relación con la magia oscura y demoníaca me inquieta. Te avisaré cuando sepa más.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        671,
        'esES',
        'Magias profanas',
        'Consigue 10 amuletos de piedra de sangre para Tor''gan en Sentencia Muerta.',
        'He sentido una extrañeza en el aire... una sensación que hierve en mi sangre. Tenía mis sospechas. Partí a buscar el origen de mi inquietud y descubrí al oeste, en la Mansi?n Campofr?o, los rastros residuales de una invocación demoníaca. Al acercarme, la sangre empezó a hervirme y la rabia creció en mi interior.$b$bEn el suelo divisé un amuleto de piedra de sangre, usado para asistir en invocaciones demoníacas. Sin embargo, el que encontré estaba agotado. Necesitaré otro para examinarlo, pero no me atrevo a volver a la mansión. ¿Puedes traerme algunos?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        672,
        'esES',
        'Excelente. Los espíritus de los raptores que entregaron estos ojos prestarán fuerza al portador de este amuleto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        672,
        'esES',
        'Alzando los ánimos',
        'Consigue 10 ojos de raptor de las tierras altas de zancudos de las tierras altas y trituraradores de las tierras altas para Tor''gan en Sentencia Muerta.',
        'Intentamos acomodarlo y animarlo contándole historias de nuestra poderosa ciudad en Orgrimmar, en Kalimdor, pero nada lo conmovía.$b$bRelatos de nuestro joven Jefe de Guerra, Thrall, que porta la armadura y el martillo de Orgrim... pero, quizá... ¡Quizá! Una demostración de nuestra reci?n hallada magia chamánica le daría nueva esperanza. ¡Vale la pena intentarlo!$b$bUn pequeño objeto que podríamos hacer para él, sí... Tráeme algunos ojos de raptor y veré qué puedo hacer.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        673,
        'esES',
        'Mis noches inquietas se convertirán en un sueño tranquilo cuando haya destruido este orbe. Gracias, $N. Es un escalofriante recordatorio del terrible poder que los demonios ejercían sobre los orcos antes de que Grito Infernal los liberara de su maldición.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        673,
        'esES',
        'Magias profanas',
        'Recupera el orbe de piedra de sangre de Marez Cowl y llévaselo a Tor''gan en Sentencia Muerta.',
        'No me cabe duda de que un brujo poderoso reside dentro de las murallas de Stromgarde. De vez en cuando, usando una reliquia mágica arcana, este brujo ha invocado terribles demonios en gran número. Debemos eliminar la fuente de su energía.$b$bEncuentra al brujo y mátalo. Tráeme cualquier objeto mágico que encuentres en su poder y tomaré medidas para destruirlo y evitar que su poder siga corrompiendo esta tierra.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        674,
        'esES',
        '¿Qué es esto? Hueso pulido. ¿De qué me sirve el hueso pulido? ¿Acaso un abalorio devolverá a la Horda su gloria?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        674,
        'esES',
        'Alzando los ánimos',
        'Entrega el amuleto de garra de raptor a Gor''mul en Sentencia Muerta, en las Tierras Altas de Arathi.',
        'Toma, llévale este amuleto a Gor''mul y mira si la fuerza de los raptores puede despertar la llama del guerrero que una vez ardió en sus venas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        675,
        'esES',
        'No funcionó, ya veo. No obstante, siento que mostrarle el poder de los chamanes acabará devolviendo a Gor''mul a su antiguo ser orgulloso. El poder del amuleto no fue lo bastante grande para mostrarle nuestro reci?n hallado poder.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        675,
        'esES',
        'Alzando los ánimos',
        'Habla con Tor''gan en Sentencia Muerta, en las Tierras Altas de Arathi.',
        '<Gor''mul tosses the amulet into the ground.>$b$bTor''gan te envió, ¿verdad? ¡Pah! Por qué siente cierta piedad hacia mí es algo que no entendería. Se me negó la piedad cuando no me permitieron morir con mi Jefe de Guerra en batalla. Un golpe cruel me ha asestado el destino...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        676,
        'esES',
        '¿Conque crees que eres lo bastante fuerte para ayudar a Sentencia Muerta? Que así sea.$b$bSebo o te envió a ese túmulo de ogros con la esperanza de que te mataras o cree que eres lo bastante fuerte para ayudarnos. Sea como sea, ya estás aquí y necesito más soldados en nuestra lucha contra los ataques constantes.$b$bSi piensas quedarte en Sentencia Muerta, descansa un poco y ven a hablar conmigo de nuevo cuando estés listo. Combates no van a faltar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        676,
        'esES',
        'El martillo puede caer',
        'Mata a 8 ogros Machacahuellas y 10 ejecutores Machacahuellas, y luego busca a Tambor Vil en el puesto avanzado de Sentencia Muerta, en las Tierras Altas de Arathi.',
        'Débiles... todos ellos. Tú, $c, ¿qué miras? ¿Te crees algo especial, eh? ¿Por qué no lo demuestras?$B$BEl puesto avanzado de Sentencia Muerta en Arathi está bajo ataque. A menos que les enviemos ayuda pronto, su perdición es inminente.$B$BPero antes de salir corriendo, quizá quieras poner a prueba tus habilidades primero. Al noreste de Stromgarde en Arathi hay un túmulo de ogros habitado por la tribu Machacahuellas. Cuando puedas con los ogros y ejecutores de allí, preséntate ante Tambor Vil en Sentencia Muerta.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        677,
        'esES',
        'Las señales de la guerra están en tus ropas y el sudor gotea de tu frente. Bien, muy bien en verdad.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        677,
        'esES',
        'Llamada a las armas',
        'Mata a 10 lanzahachas Secacorteza, 10 cazacabezas y 8 brujos, y regresa junto a Tambor Vil en el puesto avanzado de Sentencia Muerta.',
        'Los troles Secacorteza y los ogros Machacahuellas de Arathi están colaborando para expulsarnos de esta tierra, pero no encontraremos nuestro fin a manos de ellos ni de nadie. Los mataremos y les demostraremos que nosotros también tenemos un hogar aquí.$B$BLos troles nos dieron la espalda; los ogros nos usarían de comida y ropa de cama si se lo permitiéramos, y eso no va a suceder.$B$BIniciamos nuestro ataque contra los troles Secacorteza al sur de aquí. Mátalos a montones y vuelve solo cuando sus campamentos corran espesos de sangre.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        678,
        'esES',
        'Eres tan fuerte como un kodo y tu ansia de combate enorgullece a tu pueblo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        678,
        'esES',
        'Llamada a las armas',
        'Mata a 10 brutos Machacahuellas y 4 magos Machacahuellas, y regresa junto a Tambor Vil en el puesto avanzado de Sentencia Muerta.',
        'Tu fuerza es evidente, $N. Ahora veamos cómo te enfrentas a un enemigo de verdad.$B$BLos Machacahuellas tienen una guarida al suroeste de aquí, hacia el puente enano, y, si no me equivoco, los aplastadores y magos de allí te supondrán un reto mayor: así nos ha ocurrido a nosotros hasta ahora.$B$BMata a tantos como puedas y ven a mí en cuerpo cuando tengas éxito, o ven a mí en espíritu cuando falles. Alabaré tu tenacidad en combate de cualquier modo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        679,
        'esES',
        'Enorgulleces a tu pueblo, $N. La amenaza se ha reducido enormemente y estoy seguro de que empezaremos a prosperar aquí en las Tierras Altas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        679,
        'esES',
        'Llamada a las armas',
        'Mata a 7 chamanes Machacahuellas y 3 señores Machacahuellas, y regresa junto a Tambor Vil en el puesto avanzado de Sentencia Muerta.',
        'La cabeza de la bestia está lista para ser cortada... con gran fuerza, $N. Has dado sobradas muestras de que puedes ayudarnos con este golpe final contundente. Los líderes de estos ataques han establecido su guarida dentro de las ruinas de Stromgarde, un símbolo patente de la fragilidad humana.$B$BEncuentra y mata a esos señores Machacahuellas y a sus chamanes lacayos que intentan expulsarnos de estas tierras.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        680,
        'esES',
        'Me has hecho un gran servicio, $N. Ten por seguro que la vida de mi esposo y la seguridad de Sentencia Muerta han quedado protegidas por un día más gracias a tus hazañas. Por favor, toma esto como recompensa por tu valentía.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        680,
        'esES',
        'La verdadera amenaza',
        'Mata a Or''Kalar y lleva su cabeza a Korin Vil en el puesto avanzado de Sentencia Muerta.',
        'Sirves bien a mi esposo, $c, pero él no sabe por qué Sentencia Muerta está bajo ataque.$B$BOr''Kalar, el peón de Mug''thol en Stromgarde, siente un odio intenso por mi esposo y no desea sino su muerte por haberlo derrotado hace años.$B$BMis augurios me indican que Or''Kalar ha tendido una trampa a mi esposo, así que le he ocultado señales de la presencia del ogro.$B$BMi esposo saldrá corriendo imprudentemente si se entera del paradero del ogro y te pido ayuda para matar a la criatura.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        681,
        'esES',
        'Muy bien, $N. Con la muerte de esos miembros del Sindicato deberíamos tener más facilidad para recibir suministros desde Costasur.$b$bQuizá nuestra causa aún tenga esperanza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        681,
        'esES',
        'Mansión Campofr?o',
        'Mata a 10 salteadores del Sindicato y 6 mercenarios del Sindicato.$B$BVuelve junto al capitán Nials en Sentencia.',
        'Estamos librando una guerra por Stromgarde y estamos perdiendo. Los ogros, el Sindicato y nosotros nos hemos dividido nuestra antaño gran ciudad, y cada facción lucha contra las demás en un sangriento punto muerto.$B$BPero nuestras fuerzas menguan mientras nuestro enemigo crece.$B$BNecesitamos ayuda del pueblo de Costasur, pero es difícil recibir suministros mientras el Sindicato controla el territorio entre nosotros.$B$BVe a la base del Sindicato en la Mansi?n Campofr?o y mátalos. Entonces, quizá, disminuya la presión sobre nuestros convoyes de suministros y pasen más.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        682,
        'esES',
        'Gracias, $N. Informaremos a las familias de estos soldados caídos de que murieron en combate.$b$bSerá una noticia sombría de sobrellevar, pero es mejor que la incertidumbre de un ser querido desaparecido.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        682,
        'esES',
        'Insignias de Stromgarde',
        'Lleva 7 insignias de Stromgarde al capitán Nials en Sentencia.',
        'El Sindicato en Stromgarde lucha contra nuestro contingente de milicia allí. Para incitar a esa chusma a enfrentarse a nuestras tropas más disciplinadas, los líderes del Sindicato han puesto precio a nuestros soldados, recompensando con oro cada insignia de Stromgarde arrebatada a milicianos caídos.$B$BQueremos recuperar esas insignias: ¡no podemos permitir que esos degolladores se lleven trofeos de nuestros valientes caídos!$B$BAdéntrate en la zona de Stromgarde controlada por el Sindicato y cázalos para recuperar nuestras insignias.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        683,
        'esES',
        'Me llevará solo un momento leer esta carta con detenimiento...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        683,
        'esES',
        'La súplica de Sara Balloo',
        'Lleva la nota de Sara Balloo al rey Magni Barbabronce de Forjaz.',
        '$n, solo tengo una pequeña petición que hacerte.$b$bLleva esta nota que he preparado a nuestro gran monarca de Forjaz, el rey Magni Barbabronce. Es una tarea pequeña para alguien como tú, alguien que ha demostrado gran valor por la causa de la Alianza hasta ahora.$b$bQue yo me presente ante el Rey en mi estado embargado por el dolor no serviría al propósito de mi causa. Seguro que lo entiendes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        684,
        'esES',
        '¿Acabaste con Marez Cowl? Bien hecho, $N. ¡Muy bien hecho, en verdad!$b$bMarez amenazaba a nuestros defensores de Stromgarde y se rumorea que era emisaria entre el Sindicato y algún otro poder más oscuro. Nos alegra ver que ya no ejercerá sus poderes contra nosotros.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        684,
        'esES',
        '¡Se busca! Marez Cowl',
        'Lleva la cabeza de Marez al capitán Nials en Sentencia.',
        'Se ha puesto precio a la cabeza de Marez Cowl, una asesora y agente de alto rango del Sindicato. Se la vio por última vez dentro del territorio de Stromgarde controlado por el Sindicato.$B$BLa recompensa puede cobrarse con el capitán Nials.$B$BSe advierte: Marez es una bruja hábil y astuta, conocida por su trato con demonios. Se aconseja extremar la precaución al cazarla.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        685,
        'esES',
        '¿Cresta Halc?n y Otto? ¡Maravilloso!$b$bAquí tienes tu recompensa, $N. Me complace pagarla.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        685,
        'esES',
        '¡Se busca! Otto y Cresta Halc?n',
        'Lleva la cabeza de Otto y la cabeza de Cresta Halc?n al capitán Nials en Sentencia.',
        'La milicia de Stromgarde ha puesto precio a las cabezas de lord Cresta Halc?n y su guardaespaldas Otto. Cresta Halc?n dirige los esfuerzos del Sindicato en las Tierras Altas de Arathi y su muerte causaría una gran perturbación en dichos esfuerzos.$B$BSu guardaespaldas Otto, aunque no es un objetivo estratégico, es un oponente feroz y ha matado a docenas de nuestros defensores.$B$BSus recompensas pueden cobrarse con el capitán Nials.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        686,
        'esES',
        '¿Conque el mismo rey Magni Barbabronce te envía?$B$B¡Cielos, cielos! ¡Esto debe de ser importante!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        686,
        'esES',
        'Un tributo real',
        'El rey Magni Barbabronce quiere que hables con el gran maestro cantero Marblesten.',
        'No espero que buenos enanos como la Sra. Balloo comprendan por qué las atrocidades de la guerra deben soportarse por el bien mayor de nuestro pueblo. La pérdida de su esposo, y la pérdida de cada enano que lucha en nombre de la Alianza, pesa mucho en mi alma.$b$bAunque no puedo traer de vuelta a su esposo desde el Vacío Abisal, puedo rendirle tributo.$b$bVoy a encargar un monumento conmemorativo a Sully Balloo que construirá el gran maestro cantero Marblesten.$b$bEnvíale aviso ahora, $c. Serás custodio de mi encargo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        687,
        'esES',
        '¡Hola! ¡Hola, hola, hola, hola, hola, HOLA!$B$BPerdón... espera, ¡no lo siento! ¡No seas maleducado!$B$BOh, no... eso eran habladurías de loco.$B$BPero... a veces estar loco es mi único consuelo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        687,
        'esES',
        'Theldurin el Perdido',
        'Encuentra a Theldurin el Perdido.',
        'Theldurin el Perdido fue en otro tiempo miembro de nuestra orden, el Martillo Crepuscular. Pero perdió la cordura y desdeñó nuestras enseñanzas. Y antes de huir de nosotros, ¡robó el pergamino de Myzrael! No pudimos atraparlo, pero los rumores dicen que se esconde en Las Tierras Inhóspitas, balbuceando y enloquecido.$B$BPara traer de vuelta a la Dama con nosotros, debes encontrar el pergamino. Y para hacer eso, debes encontrar a Theldurin.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        688,
        'esES',
        'Bienvenido, $c. La Dama me ha informado de tu llegada, y si vamos a traerla de vuelta a la superficie, tenemos mucho de qué hablar...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        688,
        'esES',
        'Los aliados de Myzrael',
        'Habla con Zaruk en Sentencia Muerta, en las Tierras Altas de Arathi.',
        '<Myzrael speaks.>$B$B¡Libre! ¡SOY LIBRE! Soy libre para reunir fuerzas, oculta de mis captores. Pues si se enfrentaran a mí ahora, sin duda me abrumarían y volverían a encarcelarme.$B$B¡Pero con el tiempo me enfrentaré a los gigantes y lamentarán haberme mantenido cautiva!$B$BEres un noble aliado, $N. Volveré a necesitar tu ayuda a su debido tiempo. Cuando esté lista, necesitaré que me invoques a la superficie.$B$BHabla con Zaruk en Sentencia Muerta. Él sabe cómo se me puede invocar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        689,
        'esES',
        '¡Perfecto! ¡Mejor de lo que había imaginado!$B$BY yo tengo bastante imaginación, ya sabes...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        689,
        'esES',
        'Un tributo real',
        'El gran maestro cantero Marblesten de Forjaz quiere 5 piezas de granito de Alterac.',
        '¿Conque nuestro buen Rey quisiera que se construyera un monumento conmemorativo en honor a un soldado llamado Sully Balloo? ¿Y dices que el pobre muchacho murió durante la tragedia del Puente Thandol?$b$bBah, ¿habrá alguna vez paz en Azeroth?$b$bNo obstante, cualquier encargo del Rey es de suma importancia. Para construir una pieza verdaderamente épica y duradera quiero trabajar con una de las mejores piedras disponibles. Viaja a Colina de Darrow en Trabalomas y reúne para mí algo de granito de Alterac.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        690,
        'esES',
        '¿Conque te envió Malin? Me da igual si Muradin resucitó de entre los muertos y te trajo aquí a lomos de un dragón. ¡Estoy ocupado! Habla con Kryten si necesitas algo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        690,
        'esES',
        'La petición de Malin',
        'Encuentra a Skuerto en Sentencia, en las Tierras Altas de Arathi.',
        'Saludos, $N. Tienes pinta de aventurero y tengo un asunto del que ocuparme.$B$BEl archimago Trelane, mi antiguo maestro, huyó de Stromgarde, en las Tierras Altas de Arathi, no hace mucho, y me ha pedido que lo ayude a recuperar algunos de los objetos que dejó atrás.$B$BLa ciudad cayó bajo asedio e intentó defender la Torre de Arathor, pero en vano. Ya tengo agentes en las Tierras Altas, pero me han pedido que envíe más ayuda. ¿Te interesa?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        691,
        'esES',
        '¡Increíble! Ya veo por qué Malin te pidió que vinieras a unirte a nosotros: ¡muy bien hecho, en verdad!$B$BA este ritmo, Skuerto y yo volveremos a Ventormenta en un abrir y cerrar de ojos.$B$BCreo que mi compañero enano ha vuelto de explorar el Salón Machacahuellas; ve a hablar con él cuando estés listo.$B$BParecía que había tenido un pequeño altercado con los ogros. Sin embargo, no se lo menciones; es muy susceptible a las críticas sobre su habilidad como explorador.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        691,
        'esES',
        'A peso de oro',
        'Encuentra 10 colmillos Secacorteza, 4 bolsas de medicina Secacorteza y un cuchillo de cazador de las sombras para el aprendiz Kryten en Sentencia.',
        'El archimago Malin nos envió a Skuerto y a mí aquí para recoger componentes para él. No sabía cómo iba a reunir los objetos, pero ahora que estás aquí, creo que mi problema está resuelto.$B$BNecesito lo siguiente: colmillos Secacorteza, bolsas de medicina Secacorteza y un cuchillo de cazador de las sombras.$B$B¿Podrías encontrarme eso? Los Secacorteza viven al sureste de Arathi.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        692,
        'esES',
        '¡Ah, los encontraste! ¡Buen trabajo, $N! ¡Puede que sean la única oportunidad que tenemos contra la maldad de Myzrael!$b$bSolo deja que encuentre mi llave de chatarra y vea si puedo volver a unir estos fragmentos...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        692,
        'esES',
        'Los fragmentos perdidos',
        'Lleva el fragmento de pergamino rasgado, el fragmento de pergamino arrugado y el fragmento de pergamino chamuscado a Theldurin el Perdido.',
        '¡?El pergamino de Myzrael... el pergamino de Myzrael?! ¡No quieres eso! Su magia puede arrastrar a Myzrael al mundo de la superficie y, si haces eso, estamos en un buen aprieto!$B$BO... quizá ya sea demasiado tarde. Quizá ya sea libre. Quizá solo esté reuniendo fuerzas antes de desatarse sobre nosotros. ¡Si es así, entonces NECESITARÁS el pergamino!$B$B... lástima que esté destruido. Unos elementales enfurecidos lo robaron, lo rasgaron y ahora se pelean por los fragmentos.$B$BPero si puedes reunir esos fragmentos, quizá podamos arreglarlo...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        693,
        'esES',
        'Brillante, $N. Un objeto menos y tres más por delante, según mi lista. Los otros tres objetos están todos en Stromgarde.$B$BTómate un respiro y recupera fuerzas: la siguiente fase de mi plan requerirá algo más de tiempo y esfuerzo. Vuelve a verme después de haber comido algo caliente y descansado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        693,
        'esES',
        'La varita sobre el puño',
        'Encuentra la Varita de Invocaci?n de Trelane y devuélvela a Skuerto en Sentencia.',
        'Eh, $N. Perdona por haber sido tan seco contigo antes... y no, no es un juego de palabras.$B$BDescubrí dónde acabó el primer objeto de Trelane: lo tiene Kor''gresh en el Salón Machacahuellas. Y por la forma en que lanzaba r?fagas de hielo a los suyos para mantenerlos a raya, debe de estar cerca de averiguar cómo usar todos sus poderes.$B$BEl Salón Machacahuellas está al sur de aquí y luego al este del Puente Thandol. Encuentra al ogro y recupera esa varita.$B$BMientras no estás, pensaré qué vamos a hacer con Stromgarde.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        694,
        'esES',
        'Me asombras, $N. Bien hecho de nuevo.$B$BDame un momento para lanzar el hechizo adecuado para encantar la gema y estarás listo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        694,
        'esES',
        'Las defensas de Trelane',
        'Encuentra una ágata azur y llévasela al aprendiz Kryten en Sentencia.',
        '¿Ya descansaste?$B$BAquí tienes nuestro siguiente paso: hay ogros por todas partes alrededor de la Torre de Arathor en Stromgarde. Vamos a tener que activar las defensas de la torre si quieres tener alguna oportunidad contra ellos y aun así llegar con vida a los objetos. Para hacer eso, vamos a necesitar unas gemas a las que los chamanes Machacahuellas le han cogido gusto. Las tomaron de la torre, pero no van a seguir en su poder por mucho tiempo.$B$BConsigue una de esas gemas y llévasela a Kryten; él conoce el hechizo para encantarlas y que funcionen como llave.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        695,
        'esES',
        'Bien, bien.$b$bSi no hay más retrasos, ¿qué tal si empezamos?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        695,
        'esES',
        'El encantamiento de un aprendiz',
        'Habla con Skuerto en Sentencia, en las Tierras Altas de Arathi.',
        'Aquí tienes, $N. Solo hay que presionar la gema contra uno de los pedestales cercanos a la base de la torre para activar sus defensas. Úsala cuando estés listo para entrar en la torre y encontrar los objetos restantes de Trelane.$B$BMucha suerte. Estaré esperando tu regreso aquí en el campamento. Ah, y habla con Skuerto antes de irte. Él te dará el resto de los detalles que necesitarás.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        696,
        'esES',
        'Malin no podría haber pedido a alguien más digno para venir aquí y ayudarnos, $N. ¡Has hecho un trabajo soberbio!$B$BLe complacerá ver el rotundo éxito que ha sido nuestra misión.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        696,
        'esES',
        'Asalto a la torre',
        'Encuentra la filacteria de Trelane, el orbe de Trelane y el ágata de ascua de Trelane, y devuélvelos a Skuerto en Sentencia.',
        'Esto es lo que buscas: la filacteria de Trelane, el orbe de Trelane y el ágata de ascua de Trelane.$B$BLos tres deberían estar en cofres dentro de la torre y no deberías tener problema para abrirlos tú solo; solo tienes que tener cuidado con los ogros.$B$BLas defensas de la torre no se encargarán de ellos por sí solas; tendrás que tener tus armas listas. Si esos ogros se enteran de que estás ahí y les robas, seguro que te darán una buena tunda.$B$BTen cuidado y mucha suerte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        697,
        'esES',
        '<Archmage Malin opens the letter, and his eyes grow wide.>$B$BPor la Luz, lo has logrado. Qué maravilla. Trelane estará encantado. Estoy seguro de que Kryten y Skuerto están tan emocionados como yo por que estén de camino a Ventormenta.$B$BGracias, $N. Por favor, toma esto para ayudarte en tus viajes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        697,
        'esES',
        'La petición de Malin',
        'Lleva la carta sellada al archimago Malin en el Barrio de los Magos de Ventormenta.',
        'Lleva esta carta de vuelta a Ventormenta y haz saber a Malin que Kryten y yo estaremos en casa pronto. Te recompensará bien por ayudarnos aquí, $N, de eso no tengo duda.$B$BQue tengas buen viaje.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        698,
        'esES',
        '¡Ah! Maravilloso. Carne fresca para el fuego de esta noche. Gracias, $N.$b$bHas ayudado a que las próximas noches sean más llevaderas. El fuego arde brillante y nuestros estómagos estarán llenos.$b$bEs una grata sorpresa que nos traigas un cargamento; Dar no es el orco más atractivo que nadie haya visto, pero al menos su actitud apesta mucho menos que su olor.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        698,
        'esES',
        'Falta de excedentes',
        'Lleva 8 lomos de Dientes de Sierra sin preparar a Tok''Kar en el Pantano de las Penas.',
        'Estoy reuniendo suministros para nuestro puesto avanzado cerca de la playa al este; Tok''kar hace lo que puede, pero entre turnos de guardia y cocinar para sus soldados no le queda mucho tiempo al día.$B$BLes gusta asar carne de Dientes de Sierra cuando pueden, pero no he tenido tiempo de conseguirles otro cargamento. ¿Te importaría echarles una mano?$B$BLos Dientes de Sierra jóvenes no son tan sabrosos como los más viejos, así que mantente alejado de ellos; dales un año o dos para alcanzar su tamaño completo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        699,
        'esES',
        'Me alegra verte sano y salvo, $N.$b$bEstas tenazas servirán de sobra. Cuantas más armas tengamos listas ante los ataques contra nosotros, mejor estaremos.$b$bEmpezaré con tu arma lo antes posible. Solo me llevará un rato. Me he vuelto bastante hábil y rápido en su fabricación.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        699,
        'esES',
        'Falta de excedentes',
        'Lleva 6 tenazas de mordedor Dientes de Sierra a Tok''Kar en el Pantano de las Penas.',
        'Con la amenaza de los múrlocs a lo largo de la costa, estamos apostados aquí para proteger —o avisar si la fuerza es demasiado grande? de cualquier amenaza que se acerque a Petardos. No nos da mucho tiempo para relajarnos y nos vendría bien algo más de ayuda si puedes.$B$BLas tenazas de los mordedores Dientes de Sierra sirven como buenas armas si se preparan bien. Tráeme algunas de sus tenazas y me aseguraré de que te recompensen con una de nuestras armas en agradecimiento por la carne fresca y la buena compañía.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        700,
        'esES',
        'El granito parece un pequeño emblema comparado con la vida de un gran enano. Pero ningún enano durará en este planeta por la eternidad.$B$BSolo esperemos que el monumento se alce como recordatorio para quienes recorran el gran Azeroth del futuro. No olvidemos que es por ellos por quienes valientes soldados como Sully Balloo dieron tan valientemente su vida.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        700,
        'esES',
        'Un tributo real',
        'Informa al rey Magni Barbabronce.',
        '¡Ah, qué piedra tan fina viene de Lordaeron! Qué lástima que la tierra esté tan hecha trizas.$b$b¡Pero el monumento ha quedado bastante bien! Creo que el Rey quedará muy satisfecho con él.$b$bAhora, si tienes a bien, por favor haz saber a Su Majestad que el monumento está completado tal como solicitó.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;