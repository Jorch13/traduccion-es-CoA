-- === MISION ID: 1 (LOCALE esES) ===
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
        1,
        'esES',
        'La Caza de Kanrethad',
        'Habla con Kanrethad para restaurar tus talentos, arma y montura.',
        'Vuelve del mundo de la muerte. $BEn una era lejana te encontrabas orgulloso, un héroe entre tus congéneres. Ahora estás caído y roto - un relicario del pasado. Ante mí permanece, mientras despierto la leyenda que fuiste. $BRestauraré las armas y poderes que has perdido, reconstruyéndote de nuevo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 2 (LOCALE esES) ===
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
        2,
        'esES',
        'Garra de Peladospínulas',
        'Trae la Garrapaleta de Sharptalon a Senani Cerroterreno en el Puesto de Clavosplita, Bosque de Cerezo Blanco.',
        'El poderoso hipogrifo Sharptalon ha sido derribado, y la garrada de la bestia caída sirve como testimonio de tu victoria. Senani Pechotrueno en el Puesto Ramonchado sin duda estará interesado en ver este trofeo como prueba de tus hazañas.',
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
        2,
        'esES',
        'Más impresionante, $N… el garrán de Sharptalon no debió haber sido fácil de conseguir! La Cacería del Bosque Cinereal va bien contigo:$B$BSharptalon había longevo terrorizado a los trabajadores de las maderas desde los campamentos forestales cerca de su camino mientras intentaban viajar aquí hasta la Posada Ramonchadora. Sin duda, una vez se sepa que fue tú quien puso fin al monstruo, muchos cálidos himnos de tu valentía serán cantados en las fogatas y madereras por todo el Bosque Cinereal!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 5 (LOCALE esES) ===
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
        5,
        'esES',
        'El Rugiente Estómago de Jitters',
        'Habla con el Chef Grual.',
        'Hecho semanas escondiéndome en esta ciudad fantasma, y no he comido más que larvas y hierbas! Necesito algo de comida decente, y estoy dispuesto a intercambiar bien por ella.$B$BTraeme un festín y te pagaré generosamente.$B$BOí que el Chef Grual en la Taberna Ruca Roja en las Sombras de la Oscuridad hace muy buenas Cangrejas Dusky en Panqueque...',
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
        5,
        'esES',
        '¿Necesitas algunas Tortas de Langosta? Bueno, tal vez pueda prepararte algunas...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 6 (LOCALE esES) ===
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
        6,
        'esES',
        'Recompensa por Garrick Padfoot',
        'Mate a Garrick Padfoot y lleva su cabeza a Deputy Willem en la Abadía de Northshire.',
        'Garrick Garra de Lobo - un cuchillero que nos ha acosado a nuestros agricultores y comerciantes durante semanas - se ha visto en una choza cerca de los viñedos, que se encuentran al este del Monasterio y al otro lado del puente. Traeme la cabeza del villano y ganarás su recompensa!$B$BPero ten cuidado, $N. Garrick ha reunido un grupo de delincuentes a su alrededor. No será un hombre fácil de alcanzar.',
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
        6,
        'esES',
        '¡Hah - lo pillaste! ¡Has hecho un gran servicio a Elwynn y has ganado una buena recompensa!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 7 (LOCALE esES) ===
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
        7,
        'esES',
        'Limpieza del Campamento de los Guarrillos',
        'Mate a 8 Ratazanas Kobludo, luego vuelve a Marshal McBride.',
        'Tu primera tarea es una de limpieza, $N. Un clan de kobolds ha infestado los bosques al norte. Ve allí y combate la verminosidad kobold que encuentres. Reduce sus números para que un día podamos expulsarlos de Northshire.',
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
        7,
        'esES',
        'Bien hecho, ciudadano. Esos kobolds son ladrones y cobardes, pero en grandes números representan una amenaza para nosotros. Y los humanos de Stormwind no necesitan otra amenaza.$B$BGracias por derrotarlos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 8 (LOCALE esES) ===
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
        8,
        'esES',
        'Un Trato con un Ladron',
        'Entrega la Carta Descripta al Tabernero Renée en los Bosques de Tirisfal.',
        '¡Hola, amigo! ¿Haces un favor a un joven que ha estado luchando contra más zombis y arañas de lo que le corresponde?$B$BTengo esta carta que necesita ir a Brill... a un dueño de posada llamado Renée algo-o-otro. No importa mucho su apellido.$B$BDe todos modos, es un bonito y acogedor lugar donde viven víctimas de la peste tratando de hacer su camino en el mundo. Y también es un gran lugar para que te descanses si la necesidad lo requiere. Deberías echarle un vistazo... si lo haces, te pagaré bien.',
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
        8,
        'esES',
        'Oh? Una carta? ¡Noticias maravillosas! He estado esperando noticias de mi querida madre en Deathknell. ¡Qué santo es! Me pregunto cómo estará.$B$B¿Qué? ¿Demasiado animado? ¿No me crees,eh?$B$BPues vete entonces... de todos modos, no importa de quién sea la carta. ¡Vete de aquí!$B$BVuelve cuando tengas algo de dinero para gastar... parásito.$B$BY luego, ¿sabes qué? Volverás a descansar después de una larga aventura o algo estúpido como eso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 9 (LOCALE esES) ===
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
        9,
        'esES',
        'Los Campos del Cadáver',
        'El granjero Saldean quiere que mates 20 Vigilantes de la Cosecha.',
        '¡Mira lo que ha pasado con este lugar! Estas tierras eran una vez habitadas por campesinos honrados. Pero esos malditos ladrones los han expulsado a todos. A mí no, claro que no! Parece que algunos Vigilantes de la Cosecha han tomado el control de los campos.$b$bSi estás dispuesto al trabajo, me gustaría que salieras y mataras a veinte de ellos. Vuelve cuando termines por tu recompensa. Si terminas con los que están en mi campo, limpia también los campos vecinos.',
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
        9,
        'esES',
        'Buen trabajo, amigo. Has ganado tu pago bien. Quizás Westfall florecerá de nuevo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 10 (LOCALE esES) ===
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
        10,
        'esES',
        'La Redención de Scrimsman',
        'Descubre el destino del Junior Survejor Scrimshank, y trae o bien a él o su equipo de medición al Survejor Jefe Fizzledowser en Gadgetzan.',
        'Oh, esto es simplemente terrible! Envíe a mi asistente principal, el Junior Surbrigador Scrimshank, hacia el desierto sureste de aquí. Ese es un área que llamamos el Gran Abismo. Bueno, ha desaparecido, y su último informe indicaba que estaba en una zona con esos extraños insectos. ¿Podría ser que ahora se hayan infestado dos regiones principales del desierto?$B$BNecesito que vayas al Gran Abismo y busques a Scrimshank, por favor! O... al menos encuentra su equipo de topografía. Temo que eso sea todo lo que quede del pobre muchacho.',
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
        10,
        'esES',
        'Él era un buen gnomo, Joven Scrimshank. Espero que su muerte no haya sido en vano por lo que pudo registrar con su equipo de topografía.$B$BParece que tenemos una situación bastante complicada con estos insectos. Son demasiado astutos para su propio bien, y la investigación que hemos realizado hasta ahora está empezando a indicar que incluso podrían estar bajo el control de una tercera parte! Si es así, esto augura mal no solo para Gadgetzan, sino para todo el desierto!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 11 (LOCALE esES) ===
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
        11,
        'esES',
        'Recompensa de Jaurera del Río',
        'Trae 8 Pulseras de Guerreros Pintados a Subteniente Rainer en los Almacenes.',
        'Los gnolls, criaturas brutales sin ningún negocio decente en estos territorios, han sido vistos a lo largo de los límites del Bosque de Elwynn. Un gran grupo de ellos, mucho más de lo que podemos manejar solos, se ha infestado en los bosques al sur de la torre de guardia allá. Otra banda ha infestado las áreas alrededor del Lago Morrocañon a este.$B$BEl Ejército de Stormwind condecorará a quienquiera que ayude a matarlos. Traeme sus armbandas pintadas de gnoll como prueba de tu hazaña.',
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
        11,
        'esES',
        '¡Veo que has estado ocupado! Gracias a ti, $N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 12 (LOCALE esES) ===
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
        12,
        'esES',
        'La Milicia del Pueblo',
        'Gryan Fuertecilaza quiere que mates 15 Cazadores Defias y 15 Contrabandistas Defias, y luego vuelves a él en la Colina del Sentinela.',
        'La Milicia del Pueblo tiene un solo objetivo: defender los territorios de Westfall y devolver la paz a nuestro alrededor. Desafortunadamente, el precio de la paz a menudo es sangre. $b$bUno de mis escogues ha traído noticias de una banda de Cazadores Defias causando estragos por aquí. Tengo informes de avistamientos de Cazadores Defias cerca de la Mina Jangolode al Noroeste, así como en la Granja Molsen y la Granja de Calabazas de Furlbrow. Si buscas unirte a nuestras filas, mátalos 15 Cazadores Defias y 15 Contrabandistas Defias, y luego vuelve a mí.',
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
        12,
        'esES',
        'Bien hecho, $N. Mi escudo testificó tus valientes acciones. Estás demostrando ser muy worthy hasta ahora.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 13 (LOCALE esES) ===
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
        13,
        'esES',
        'La Milicia del Pueblo',
        'Gryan Firmebarba quiere que mates 15 Pillagadores Defias y 15 Ladrones Defias y vuelvas a él en la Colina del Sentinela.',
        'Una banda de pillas Defias viles ha sido vista saqueando la Cantera de la Costa Dorada, el Prado de la Luna y la Finca de Alexston. La Milicia del Pueblo no permitirá ese tipo de comportamiento. Envíate inmediatamente, $n, y haz que la Presencia del Luz se haga notar en Westfall.$b$bLa Cantera de la Costa Dorada está cerca de la costa, al oeste de la torre. Como el siguiente paso de tu entrenamiento, quiero que mates 15 de esos aborrecibles Defias Pillagers y 15 Defias Ladrones.',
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
        13,
        'esES',
        'Tu valor para la Milicia del Pueblo ha sido validado por tus actos valerosos hasta ahora.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 14 (LOCALE esES) ===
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
        14,
        'esES',
        'La Milicia del Pueblo',
        'Gryan Firmequiebre quiere que mates 15 Caballeros de Defias, 5 Caminantes del Camino de Defias y 5 Puños de Defias, luego vuelve a él en la Colina del Sentinela.',
        'Algunos Defias nos han evadido. Mi más confiable escudo informa que estos Defias han estado saqueando y pillaje el campo, hasta las tierras sur de Westfall. Creemos que se esconden en las Colinas del Cuchillo, planeando su próximo movimiento. Mata a estos miserable en nombre de la Milicia del Pueblo.',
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
        14,
        'esES',
        'Cuando abandoné las tierras contaminadas de Lordaeron, regresé a un estado de asuntos sombríos en mi patria. Pero aún hay esperanza para Westfall. Basándome en tu valentía en el combate, es evidente que sirves a nuestra causa con honor. Con gran orgullo, te inducto en La Milicia del Pueblo. Que la Luz te acompañe.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 15 (LOCALE esES) ===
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
        15,
        'esES',
        'Investiga la Colina Ecosonora',
        'Matea a 8 Trabajadores kobolds, luego vuelve a informar al Teniente McBride.',
        '$N, mis escogueros me informan que la infestación de kobolds es mayor de lo que pensamos. Un grupo de trabajadores kobolds ha acampado cerca de la Mina Rama Ecosofrumbosa al norte.$B$BDirígete a la mina y elimina a los kobolds. Sabemos que al menos hay 8. Mata a los que encuentres, ve si hay más, y luego informa de nuevo.',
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
        15,
        'esES',
        'No me gusta oír hablar de todos esos kobolds en nuestra mina. No puede salir nada bueno de esto. Toma esto como pago, y cuando estés listo, habla conmigo de nuevo. Me gustaría que volvieras a la mina una vez más...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 16 (LOCALE esES) ===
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
    (16, 'esES', 'Da una bebida a Gerard', '', '', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        16,
        'esES',
        '¡Gracias, $N! Y vuelve si quieres hacer más intercambios.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 17 (LOCALE esES) ===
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
        17,
        'esES',
        'Correría de Reagentes de Uldaman',
        'Trae 12 Cuellos de Fungo Magenta a Ghak Healtouch en Thelsamar.',
        'He oído hablar de una planta recientemente descubierta llamada los sombreros de hongo magenta. Crecen en grupos en el sitio de excavación de Uldaman y se pueden encontrar en los túneles tempranos y en las áreas menos exploradas más adentro. Quiero estudiar su posible uso en la alquimia, y ahí es donde me ayudas.$B$BEncuentra los grupos de sombreros de hongo magenta y tráeme una docena de ellos. Ten en cuenta, los grupos pueden echar spores venenosas si se les jumba.$B$BHaz esto por mí, y te prepararé un batido de uno de mis famosos elixires restorativos!',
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
        17,
        'esES',
        'Bien hecho $N, has demostrado tu valía una vez más! Las cápsulas serán un estudio interesante, ¡veras tú!$B$BY ahora, como prometí, disfruta de un sabor de uno de mis brebajes más potentes de mi propia reserva...$B$BSi eres un hábil alquimista, entonces quizás podamos tener algún otro asunto en el que ocuparnos. Sin embargo, gracias por tu ayuda!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 18 (LOCALE esES) ===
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
        18,
        'esES',
        'Hermandad de Ladrones',
        'Trae 8 Red Burlap Bandanas a Deputy Willem fuera del Monasterio del Norte.',
        'Recientemente, un nuevo grupo de ladrones ha estado rondando por el Barrio del Norte. Se llaman la Hermandad Defias, y han sido vistos al otro lado del río hacia el este.$B$BNo sé a qué se dedican, pero estoy seguro de que no es nada bueno! Traeme las pañuelos que usan y te recompensaré con un arma.',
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
        18,
        'esES',
        'Veo que traes algunos pañuelos. El Ejército de Ventormenta aprecia tu ayuda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 19 (LOCALE esES) ===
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
        19,
        'esES',
        'Tharil''zun',
        'Trae la cabeza de Tharil''zun a Marshal Marris en los Rojos Lagos.',
        'Los Carrasquillares y Renegados están llevando a cabo emboscadas entre aquí y la Torre de Piedra. El líder de los Carrasquillares es un orco llamado Tharil''zun—queremos a este orco. Traeme la cabeza de Tharil''zun!',
        0
    ) ON DUPLICATE KEY
UPDATE `Title` =
VALUES
    (`Title`),
    `Objectives` =
VALUES
    (`Objectives`),
    `Details` =
VALUES
    (`Details`),
    `VerifiedBuild` =
VALUES
    (`VerifiedBuild`);

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        19,
        'esES',
        'Tharil''zun era un orco vicioso y astuto. Bien hecho - estoy seguro de que no se rindió fácilmente. Aquí tienes tu recompensa, $N.',
        0
    ) ON DUPLICATE KEY
UPDATE `RewardText` =
VALUES
    (`RewardText`),
    `VerifiedBuild` =
VALUES
    (`VerifiedBuild`);

-- === MISION ID: 20 (LOCALE esES) ===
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
        20,
        'esES',
        'Peligro de Roca Negra',
        'Trae 10 Hachas Usadas en Batalla a Marshal Marris en Lakeshire.',
        'Los orcos de Blackrock han viajado desde las Estepas Ardientes y han reclamado la Torre de Piedra al norte. Desde allí, saquean las áreas al norte de Lakeshire y mantienen a sus ciudadanos en el pueblo, encerrados como ganado.$B$BAyúdame a liberar Lakeshire de esta amenaza. Mata a estos orcos de Blackrock y tráeme diez de sus Hachas Usadas en el Combate como prueba.$B$BY aunque los Blackrock nos amenazan desde el norte, hemos recibido informes de más orcos en el bolsillo sureste de Redridge. Si encuentras alguno allí, también deben ser cazados.',
        0
    ) ON DUPLICATE KEY
UPDATE `Title` =
VALUES
    (`Title`),
    `Objectives` =
VALUES
    (`Objectives`),
    `Details` =
VALUES
    (`Details`),
    `VerifiedBuild` =
VALUES
    (`VerifiedBuild`);

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        20,
        'esES',
        'Eso significa que hay mucho menos orcos con los que preocuparse, gracias.',
        0
    ) ON DUPLICATE KEY
UPDATE `RewardText` =
VALUES
    (`RewardText`),
    `VerifiedBuild` =
VALUES
    (`VerifiedBuild`);

-- === MISION ID: 21 (LOCALE esES) ===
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
        21,
        'esES',
        'Batalla en la Cumbre Ecosonora',
        'Matea a 8 Sarnios Trabajadores, luego vuelve a Almirante McBride en la Abadía del Norte.',
        'tus investigaciones anteriores demuestran que la Mina Ronda Ecos necesita ser purgada. Vuelve a la mina y ayúdame a deshacerme de los kobolds.$B$BNo pierdas tiempo, $N. Cuanto más tiempo pasen los kobolds en la mina sin ser molestados, más firme raíz se asientan en el Norteiglesia.',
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
        21,
        'esES',
        'Una vez más, has ganado mi respeto y la gratitud del Ejército de Stormwind. Aún pueden haber kobolds en la mina, pero yo marshalaré a otros contra ellos. Tareas adicionales te esperan.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 22 (LOCALE esES) ===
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
        22,
        'esES',
        'Pastel de hígado de Goretusk',
        'Salma Saldean necesita 8 hígados de Goretusk para hacer un Pastel de Hígado de Goretusk.',
        'Las cebollas están peladas. El ajo está picado. El romero está machacado. La corteza ha sido horneada. La hierba de diente de león está picada. La salsa está hirviendo. Ahora solo necesito 8 hígados de Concha Escamosa para mi famoso pastel de carne!',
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
        22,
        'esES',
        'Estas son perfectas, $N! Muchas gracias. Saldean el Granjero y yo vamos a celebrar esta noche. Y aquí tienes un pequeño regalo por tu trabajo tan duro. ¿Crees que iba a dejarte que te fueras hambriento, $c?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 23 (LOCALE esES) ===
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
        23,
        'esES',
        'Zarpazo de Zarpagrigues',
        'Trae la Zarpazo de Ursangous a Senani Granpetardo en el Puesto de Clavijatrama, Bosque de Cerezo Blanco.',
        'La pata del poderoso urso Ursangous es tu trofeo para esta parte de la Caza de Ashenvale. En la pata hay un pequeño emblema cuarterno; el significado del emblema sigue siendo un misterio.$B$BLa pata debe ser llevada a Senani Relentorayo en el Puesto de Astilladero para probar que has vencido al poderoso criatura y completado esta parte de la caza.',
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
        23,
        'esES',
        'Ah, la pata de Ursangous! Tu habilidad es impresionante, $c; se le atribuyen numerosos kills. El creciente en su pata sin duda es un signo de que fue entrenado por los elfos noches que acechan en Ashenvale. Ursangous... era uno de los osos más poderosos que encontrarías aquí mismo. Haber vencido a tal criatura es un testimonio de tu voluntad y resolución.$b$b¡Tu linaje estaría orgulloso!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 24 (LOCALE esES) ===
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
        24,
        'esES',
        'Cabeza de Sombrascura',
        'Trae la cabeza de Shadumbra a Senani Pechotrueno en el Puesto de Astilladero, Bosque de Ceniza.',
        'El Shadumbra una vez veloz ahora yace quieto mientras reclamas la victoria sobre él. La cabeza del nightsaber derribado es un trofeo apropiado para este combate de la Cacería de Ashenvale. Senani Corazóntrueno en el Puesto Splintertree querrá ver tal trofeo para otorgarte crédito por esta parte de la Cacería de Ashenvale.',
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
        24,
        'esES',
        'Una victoria para $N en la Cacería de Ashenvale! Muy bien hecho - la cabeza de Shadumbra es un trofeo apropiado para reclamar por tal lucha impresionante, sin duda.$b$bLa salvajera de Shadumbra era bien conocida en todo el posto aquí. Cualquier viaje hacia el oeste, especialmente a pie intentando llegar a la Zoram Strand, estaba lleno de peligros debido a este tigre. Gracias a ti, este peligro ha disminuido.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 25 (LOCALE esES) ===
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
        25,
        'esES',
        'Estancamiento de la Cumbre de Piedra',
        'Encomiende 12 Elementales de Agua Enfeétados en el Lago Mystral, al este de la Ruta Talondeep y al suroeste de la Posada Splintertree.$B$BExplora el gazebo del Lago Mystral que domina el puesto de la Alianza cercano.$B$BRegresa a Mastok Wrilehiss en la Posada Splintertree, Ashenvale.',
        'Si quieres ser útil, ¿por qué no haces algo por la situación cerca del Camino de Talondeep?$B$BLas transportaciones entre Ashenvale y Stonetalon están paralizadas debido a que el lago ha vuelto a la vida y ataca cualquier cosa que se acerque... lo que significa que afecta a cualquiera que esté en el camino. Sería aún más útil no solo poner fin a los elementales de agua allí, sino que también alguien explore el kiosco de Mystral Lake - el que tiene una vista panorámica del asentamiento de la Alianza allí.$B$B¿Te apuntas a ser útil?',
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
        25,
        'esES',
        'Sí, oí que alguien arrasó el lago como un huracán de polvo en los Pantanos. Y por lo que parece, podríamos establecer un posible área de observación allí para vigilar a nuestros amigos de la Alianza. Bueno, si podemos mantenerlo en secreto...$B$BParece que al final resultaste ser bastante útil; las transportaciones entre aquí y los Acantilados de Piedra deberían tener un camino más fácil. Toma esto - lo has ganado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 26 (LOCALE esES) ===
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
        26,
        'esES',
        'Una lección que aprender',
        'Habla con Dendrite Starblaze en el pueblo de Nighthaven, Moonglade.',
        '$N, he hechicero, me ha estado siguiendo tu progreso con gran alegría. Sin duda estás desarrollándote en un valioso protector de la naturaleza.$BHa llegado el momento para que aprendas más sobre uno de los diversos aspectos animales que Cenarius nos ha bendecido con la capacidad de cambiar a - uno que te otorga el dominio y la maestría del agua. Para esto, debes viajar hasta el pueblo de Nighthaven en Moonglade y hablar con Dendrite Starblaze del Círculo Cenarion. Él te guiará más allá.$B$B',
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
        26,
        'esES',
        'Salutations, joven $c; ha llegado el momento de que conozcas nuestra forma acuática. Es una forma que te permitirá moverte libremente e indefinidamente por el agua. Encontrarás que este aspecto es un instrumento útil y una bendición... pero es uno que debe ser ganado antes de ser maestrado.$B$BTendrás que enfrentar dos pruebas para superarlas. La primera probará tu habilidad para trabajar bajo agua bajo presión. La segunda probará tu voluntad para entender los aspectos de la propia forma.$B$BEstá listo, ya que el momento del examen ha llegado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 27 (LOCALE esES) ===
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
        27,
        'esES',
        'Una lección que aprender',
        'Habla con Dendrite Starblaze en el pueblo de Nighthaven, Moonglade.',
        '$N, he hechicero, me ha estado siguiendo tu progreso con gran alegría. Sin duda estás desarrollándote en un valioso protector de la naturaleza.$BHa llegado el momento para que aprendas más sobre uno de los diversos aspectos animales que Cenarius nos ha bendecido con la capacidad de cambiar a - uno que te otorga el dominio y la maestría del agua. Para esto, debes viajar hasta el pueblo de Nighthaven en Moonglade y hablar con Dendrite Starblaze del Círculo Cenarion. Él te guiará más allá.$B$B',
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
        27,
        'esES',
        'Salutations, joven $c; ha llegado el momento de que conozcas nuestra forma acuática. Es una forma que te permitirá moverte libremente e indefinidamente por el agua. Encontrarás que este aspecto es un instrumento útil y una bendición... pero es uno que debe ser ganado antes de ser maestrado.$B$BTendrás que enfrentar dos pruebas para superarlas. La primera probará tu habilidad para trabajar bajo agua bajo presión. La segunda probará tu voluntad para entender los aspectos de la propia forma.$B$BEstá listo, ya que el momento del examen ha llegado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 28 (LOCALE esES) ===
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
        28,
        'esES',
        'Prueba del Lago',
        'Encuentra un Relicario del Templo en el Lago Eluneara y ñúmelo al Templo de Remulos en el noroeste de la Selva Lunar. Una vez allí, usa el Relicario del Templo.$B$BDebes hablar con Tajarri después en el templo para completar la prueba.',
        'Para tu primera prueba, busca las profundidades del Lago Eluneara para localizar un Relicario de la Sagra. Se descompone rápidamente, así que procede con él al Templo de Remulos sin demora alguna. Usa el relicario en el templo y luego habla con Tajarri allí; ella es una de las guardianas más confiadas del Bosque de la Luna.$B$BSolo tienes un tiempo limitado para completar la tarea, y podrías estar compitiendo contra otros druidas que buscan relicarios también. La agilidad mental y física serán cruciales para tu éxito.$B$BBuena suerte, $N.',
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
        28,
        'esES',
        'Bien ahora. Parece que otro druida ha completado con éxito la Prueba del Lago! ¡Buen trabajo, mi joven amigo! - ¡bien hecho!$B$BComo les he dicho antes, mi nombre es Tajarri. Es mi deber y privilegio servir como guardián de Moonglade, específicamente de este santuario. El Conservador Remulos guía el Círculo Cenarion en la preservación de la naturaleza y el equilibrio, y su santuario sirve como un tributo permanente a esto. Al usar el adorno aquí, se hace una reverencia al importancia de este lugar dentro del Círculo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 29 (LOCALE esES) ===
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
        29,
        'esES',
        'Prueba del Lago',
        'Encuentra un Relicario del Templo en el Lago Eluneara y ñúmelo al Templo de Remulos en el noroeste de la Selva Lunar. Una vez allí, usa el Relicario del Templo.$B$BDebes hablar con Tajarri después en el templo para completar la prueba.',
        'Para tu primera prueba, busca las profundidades del Lago Eluneara para localizar un Relicario de la Sagra. Se descompone rápidamente, así que procede con él al Templo de Remulos sin demora alguna. Usa el relicario en el templo y luego habla con Tajarri allí; ella es una de las guardianas más confiadas del Bosque de la Luna.$B$BSolo tienes un tiempo limitado para completar la tarea, y podrías estar compitiendo contra otros druidas que buscan relicarios también. La agilidad mental y física serán cruciales para tu éxito.$B$BBuena suerte, $N.',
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
        29,
        'esES',
        'Bien ahora. Parece que otro druida ha completado con éxito la Prueba del Lago! ¡Buen trabajo, jovencito mío! - ¡bien hecho!$B$BComo he dicho antes, mi nombre es Tajarri. Es mi deber y privilegio servir como guardián de Moonglade, y específicamente de este santuario. El Conservador Remulos guía el Círculo Cenarion en la preservación de la naturaleza y el equilibrio, y su santuario sirve como un tributo permanente a ello. Al usar el baúl aquí, se rinde homenaje a la importancia de este lugar dentro del Círculo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 30 (LOCALE esES) ===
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
        30,
        'esES',
        'Prueba del Loro Marítimo',
        'Encuentra la Pendencia de Agilidad Acuática y la Pendencia de Resistencia Acuática. Habla con los residentes del Bosque de Luna para obtener pistas sobre dónde podrían encontrarse estos objetos.$B$BForma la Pendencia del León Marítimo a partir de las dos mitades de pendencia. Necesitas estar en proximidad con el Shrine of Remulos para hacer esto.$B$BTrae la pendencia unida a Dendrite Starblaze en el pueblo de Nighthaven, Bosque de Luna.',
        'Para la segunda prueba, necesitarás las dos mitades que forman el Pendiente del Lobo Marítimo. Una mitad extrae poder de la agilidad del aspecto del lobo marítimo, deslizándose por el agua; la otra, de la increíble resistencia del aspecto del lobo marítimo. Los druidas se nutren igualmente de ambos rasgos para encarnar su forma acuática.$B$B Habla con los locales de Moonglade para averiguar dónde podrían estar las partes, y trae ambas aquí para unirlas. Una vez formado, lleva el pendiente a Dendrite Starblaze.',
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
        30,
        'esES',
        'Has completado la Prueba del Loro Marítimo, $N - felicidades.$B$BCada tarea en obtener el collar demuestra que tanto agilidad como resistencia son necesarias para actuar en armonía con lo que deseas hacer bajo el agua. Ni la una puede existir sin la otra, y ambas no pueden realizarse sin tu voluntad de abrazar el aspecto del lorito marítimo.$B$BRecuerda bien estas lecciones, y cuenta con ellas una vez hayas adquirido tu forma acuática.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 31 (LOCALE esES) ===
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
        31,
        'esES',
        'Forma Acuática',
        'Regresa a la Tormentosa Cumbre y muestra al Tótem de las Runas Turak el Pendón del Lobo Marítimo.',
        'Has completado los requisitos necesarios que a todos los druidas jóvenes se les enseñan antes de poder adoptar una forma acuática. Vuelve ahora al entrenador Turak Runetotem en la Colina Trueno. Muestrale tu amuleto y demuéstrale que estás listo para aprender lo que él tiene que enseñarte. Él completará tu formación, permitiéndote unirte con el agua.$B$BAdiós, joven druida. Hablaré contigo de nuevo.',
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
        31,
        'esES',
        'Muy impresionante, $N. Tus antepasados estarían orgullosos de tu progreso! Estás listo para aprender tu forma acuática, y es un placer enseñártela.$B$BAdemás, en reconocimiento a tu logro durante las dos pruebas, te doy este objeto. Espero que lo encuentres una adición bienvenida a tu equipo como protector de la naturaleza y guardián del equilibrio.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 32 (LOCALE esES) ===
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
        32,
        'esES',
        'Subida de los Silithidos',
        'Entrega el informe a Zilzibin Tambo de Bongos en Orgrimmar.',
        'Aquí tienes tu informe. Te ruego que lo lleves a alguien con conocimientos en este tipo de cosas$B$B. Conozco a un troll erudito llamado Zilzibin Tambofuria. Ha dedicado mucho tiempo estudiando formas de vida únicas en la ecología de Azeroth; además, es historiador! Si quieres que alguien te ayude a descifrar exactamente qué amenaza es y cómo detenerla, déjale este informe. Necesitaremos toda la ayuda posible.$B$BZil vive en una casa en el segundo nivel del Drag de Orgrimmar.',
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
        32,
        'esES',
        'Este informe... He enfrentado a estos monstruos antes. Fizzledowser fue prudente al enviarme esto, y tú, a mí$b$b. Estas criaturas consumirán rápidamente el desierto de Tanaris; son nada menos que uno de los mayores peligros con los que nos enfrentaremos. Familiarízate con este nombre, $N: silithid. Las insectos mencionados aquí son silithids y son las herramientas de una de las mayores amenazas que tanto la Horda como la Alianza enfrentan.$b$b Si solo hubiéramos sido lo suficientemente inteligentes para darse cuenta antes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 33 (LOCALE esES) ===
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
        33,
        'esES',
        'Lobos al otro lado de la frontera',
        'Trae 8 pedazos de carne de lobo resistente a Eagan Peltskinner fuera del Monasterio del Norte.',
        'Odio a esos lobos desagradables! Pero me gusta mucho comersteles las costillas de lobo... Traeme carne de lobo fuerte y te haré un intercambio por algo que te será útil.$B$BLa carne de lobo fuerte se recoge cazando los lobos y los lobeznos que vagan por el campo del Condado Septentrional.',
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
        33,
        'esES',
        'Fue una tarea sombría, amigo, pero mantuviste tu parte del trato. Tengo algunas cosas aquí que podrías querer - ¡elige lo que te plazca!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 34 (LOCALE esES) ===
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
        34,
        'esES',
        'Un Invitado Desagradable',
        'Martie Jinrosa de Lagos deseas que mates a Bellygrub. Traele su diente como prueba.',
        'Nuevamente, mi jardín fue pisoteado y saqueado. Y sé quién lo está haciendo. Es ese maldito jabalí, el mismo al que el Teniente Maris ha empezado a llamar Panzahuesa.$b$bNo podré plantar las narcisos hasta la próxima temporada. Destruído! Todo destruido por ese uno amenazante jabalí. Acabemos con esa plaga! Si me muestras su diente, estaré encantado de recompensarte. Parece que pasa el tiempo buscando alimento en los campos sureste de Lakeshire, pero de vez en cuando se desvía hasta aquí y entra en mi jardín.',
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
        34,
        'esES',
        'Finalmente la amenaza ha sido erradicada! Gracias, $N, has hecho un gran servicio por mí. El jardín florecerá en esta temporada!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 35 (LOCALE esES) ===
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
        35,
        'esES',
        'Más Cuestiones',
        'El Maresal Dughan quiere que hables con el Guardia Tomás.',
        'Si te preocupan los rumores sobre murlocs, entonces haz esto -- dirígete al puente oriental de Elwynn y habla con el Guardia Tomás. Él ha estado estacionado en el puente durante la última semana e informará del estado de la zona.$B$BTraeme su informe.',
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
        35,
        'esES',
        'Sí, los murlocos se han asentado en y alrededor de los arroyos del este de Elwynn. No sabemos por qué están aquí, pero son agresivos e, al menos, semienteléctuales.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 36 (LOCALE esES) ===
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
        36,
        'esES',
        'Sopapilla de Westfall',
        'Verna Furlbrow quiere que le entregues su receta para Sopapilas de Occidente a Salma Saldean.',
        'Nunca pensé que el día llegaría en que abandonaría la granja. Pero los campos están invadidos por ladrones y ahora es demasiado peligroso para nosotros quedarnos aquí. Tan pronto como el Granjero Furlbrow arregle la carretilla, nos pondremos en marcha. $b Quizás puedas hacerme un favor? Déjame anotar mi receta de guisado del Oeste. Por favor, ñúmelo a Salma Saldean allá por la granja que está más allá. La granja de los Saldean está justo al otro lado de la bifurcación en la carretera.',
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
        36,
        'esES',
        'Era siempre tan dulce aquella Verna. La echaremos de menos en Occidente, pero entre tú y yo, es una ciudadana al fondo del corazón y Stormwind le irá perfectamente. Pero basta con chismes ahora mismo que podemos hacer Sopa de Occidente!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 37 (LOCALE esES) ===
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
        37,
        'esES',
        'Encuentra los Guardias Perdidos',
        'El Guardia Thomas quiere que viajes hacia el norte por el río y busques a los dos guardias perdidos, Rolf y Malakai.',
        'Hace unos días envié a dos Guardias, Rolf y Malakai, a investigar junto al río, y aún no han regresado. Para completar mi informe, debo saber qué les ocurrió a esos hombres.$B$BViaja hacia el norte junto al río y encuentra a los guardias... o sus restos.',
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
        37,
        'esES',
        'Aunque se ha arrancado mucho del cadáver, alrededor yace una medalla con las palabras: "Piezamano Malakai Piedra" grabadas en ella.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 38 (LOCALE esES) ===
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
        38,
        'esES',
        'Sopapilla de Westfall',
        'Salma Saldean quiere 3 Carnes de Cóndor Suave, 3 Fauces de Escudospinoso, 3 Ojos de Murolok y 3 Berenjenas.',
        'Ayúdame a obtener: $b $b 3 Carne de Águila Cadavérica $b 3 Bigotes de Colmillo Duro $b 3 Ojos de Murloc $b 3 Okra',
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
        38,
        'esES',
        '¡Esa Okra beberá esta sopa perfectamente! Ahora solo necesitamos añadir Carne de Águila Cadenciosa, unas cuantas Ojos de Murloc y narices de Goretusk. ¡Y listo! Por tu ayuda, $N, quiero que lleves la primera taza del Caldo de Westfall de hoy!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 39 (LOCALE esES) ===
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
        39,
        'esES',
        'Entrega el Informe de Thomas',
        'Dirígete al Teniente Dughan en el Oroshire.',
        'Dile al Teniente Dughan de Malakai y a Rolf que han muerto, y informale de que los Murlocs en el este de Elwynn no pueden contenerse con nuestra presencia actual de tropas.$B$B Sé que no tenemos muchos soldados para dedicar, pero espero que Dughan pueda encontrar a alguien.',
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
        39,
        'esES',
        'Mmm, esta noticia es preocupante. Ya nuestras defensas están estiradas al máximo, y perder a Rolf y Malakai entre esos murlocs nos ha puesto en una situación aún peor.$B$BSi las cosas no mejoran, habrá combates en Goldshire para el final de la semana!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 40 (LOCALE esES) ===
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
        40,
        'esES',
        'Un peligro pecoso',
        'Remy "Dos Veces" te pide que hablmes con el Teniente General Dughan en Oroshire.',
        '$N, hay un nuevo peligro en el Bosque de Elwynn! Los murlocos están nadando por los arroyos del este de Elwynn, asustando a los peces y atacando a gentes pacíficas!$B$BLe advertí al Mariscal Dughan, pero él está más preocupado por las gnolls y los bandidos. No está convencido de que los murlocos sean una amenaza.$B$BPor favor, $N, habla con Dughan e intenta persuadirlo para que envíe más tropas al este',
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
        40,
        'esES',
        'Sí, hablé con Remy. Le respeto como comerciante, aunque todos los informes de Murlocs al este han sido escasos en su mayoría.$B$BTu preocupación ha sido notada, pero a menos que reciba un informe militar sobre una amenaza de murloc, no podemos permitirnos enviar más tropas hacia el este.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 45 (LOCALE esES) ===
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
        45,
        'esES',
        'Descubre el Destino de Rolf',
        'Busca el asentamiento de los murlocs en busca de Rolf o señales de su muerte.',
        'Después de buscar más en el área, encuentras huellas teñidas de telaraña que llevan hacia el este junto a la orilla del Lago Cairn Piedra. A lo lejos, al este, apenas puedes ver un asentamiento de Murlocs.$B$BQuizás el destino de Rolf terminó allí...',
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
        45,
        'esES',
        'Encuentras alrededor del cuello del cadáver una medalla de metal grabada con las palabras "Footman Rolf Hartford".',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 46 (LOCALE esES) ===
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
        46,
        'esES',
        'Recompensa por murlocos',
        'Trae 8 Peces de Murloc Arrancados a la Guardia Thomas frente al puente este de Elwynn.',
        'Las Fuerzas de Ventormenta han colgado una recompensa por los escondrijos y recolectores de murglos en Elwynn. Destroza a estos criaturas y tráeme sus aletas de murglo arrancadas, y las Fuerzas de Ventormenta te recompensarán bien.$B$BLos murglos han construido un asentamiento en el Lago Cairn Rojo al norte de aquí, y otro más al sur donde se bifurca el arroyo.',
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
        46,
        'esES',
        '¿Tienes las aletas? Genial! El Maresal Dughan está ansioso por la situación de los Murlocs en el este de Elwynn, y me gustaría decirle que se está poniendo bajo control.$b$b tus acciones han ayudado a hacer realidad eso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 47 (LOCALE esES) ===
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
        47,
        'esES',
        'Intercambio de Arena Dorada',
        'Trae 10 Polvo de Oro a Remy "Dos Veces" en Goldshire. El Polvo de Oro se recoge de los Coboldos en el Bosque de Elwynn.',
        'Los Cobreros de estas partes a veces llevan Arena Dorada consigo. Realmente necesitaría ese material - tráeme una carga y te daré el mejor precio en todo el pueblo... ¡el mejor precio en todo el pueblo!$B$BPuedes encontrar cobreros en la Mina Fargodeep al sur, y por las zonas de la Mina Jasperlode hacia el sureste.',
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
        47,
        'esES',
        'Gracias por el polvo, $N. Aquí tienes tu dinero, y... aquí tienes un token de mis asociados. Podría ser útil... útil.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 48 (LOCALE esES) ===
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
        48,
        'esES',
        'Delicioso Ámbar',
        'Trae el agua del Manantial Sagrado a Grimbooze Truenoazufre.',
        'En el sur donde las vírgenes se enredan y arrastran$bdescansa un pozo oculto donde corre agua profunda$bpura como la Santa Hija de la Luz$bTrae ahora some Holy Spring Water.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (48, 'esES', '¡Ayayay! Hu hu!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 49 (LOCALE esES) ===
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
        49,
        'esES',
        'Delicioso Ámbar',
        'Grimbooze Truenegraza quiere un Saco de Mijo, un Saco de Centeno y un Saco de Maíz.',
        'El ambar es el tono de mi más larga pasión$bComo los últimos destellos del atardecer en el cielo encima$bRecoge para mí así nacerá mi amor$bUn saco de cada uno: centeno, trigo y maíz.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (49, 'esES', '¡Ayayay! Hu hu!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 50 (LOCALE esES) ===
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
        50,
        'esES',
        'Delicioso Ámbar',
        'Grimbooze Truenegra quiere Truesilver.',
        'Mezclaré y mezclaremos hasta tener un brebaje$bEste será nuestro propio tesoro privado$bSe debe fabricar una stilla de metal fuerte$bTraeme algún True Platino para poder terminar esta canción.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (50, 'esES', '¡Ayayay! Hu hu!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 51 (LOCALE esES) ===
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
        51,
        'esES',
        'Delicioso Ámbar',
        'Trae una rama de sauce a Grimbooze Truenollón.',
        'No aún filtrado pero recién destilado$bComo tierra sin sembrar esperando allí labrada.$bAhora forjaré nuestro montón de carbónEntrega un ramo de aceráceo, ese es tu próximo objetivo.$b',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (51, 'esES', '¡Ayayay! Hu hu!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 52 (LOCALE esES) ===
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
        52,
        'esES',
        'Protégue la Frontera',
        'Matear a 8 Escurridizos y a 5 Jovenes Oso Silvestre, y luego regresa a Guardia Tomás en el puente este de Elwynn.',
        '¡Salve, $N. Los animales salvajes están volviéndose cada vez más agresivos a medida que nos alejamos de Goldshire, y el Campamento de Corte Oriental Valese sufre casi ataques constantes de lobos y osos!$B$BPodríamos usar tu ayuda por aquí.',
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
        52,
        'esES',
        'Gracias mucho por la ayuda, $N. Algo en el bosque debe estar haciendo que estos animales sean tan valientes.$B$BSea lo que sea, espero que se quede allí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 53 (LOCALE esES) ===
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
        53,
        'esES',
        'Delicioso Ámbar',
        'Trae un montón de Árbol Carbonizado a Grimbooze Trufaoscuro.',
        'Un líquido melifluo claro como las lágrimas de un bebé$bAdquiere un hermoso tono anaranjado profundo con el tiempo$bPero antes de proceder a ponernos la lixiva completa$bSe debe construir una barril de roble carbonizado.',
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
        53,
        'esES',
        'En barril envejecido, filtrado por carbón$BPasando por tus labios y directamente a tu alma.$BAsí que ahora bebamos, un brindis para ti$BY para mí mientras estemos aquí, Grimbooze Truenodebeber!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 54 (LOCALE esES) ===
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
        54,
        'esES',
        'Dirígete a Goldshire',
        'Entrega los Documentos del Teniente General McBride al Teniente General Dughan en Oroshira.',
        '$N, eres un $c con interés probado en la seguridad de Northshire. Ahora te encarga proteger el bosque circundante de Elwynn.$B$BSi aceptas esta misión, he preparado documentos que debes entregar al Teniente Dughan en Goldshire. Goldshire se encuentra a lo largo del camino sur, pasando las puertas fronterizas.',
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
        54,
        'esES',
        'Bien, aquí dice que has sido galardonado con el estatus de Subdelegado Provisional con los Caballeros del Mar de Engranja. ¡Felicidades!$b$bY buena suerte - mantener a Elwynn segura no es un paseo en el parque... teniendo la mayor parte del ejército ocupada haciendo quién sabe qué para quién sabe cuál noble!$b$bEs difícil seguir los hilos de la política en estos días oscuros...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 55 (LOCALE esES) ===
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
        55,
        'esES',
        'El Maleficio de Morbent',
        'Usa Morbents Bane en Morbent Fel, mata a Morbent Fel, luego devuelve Morbents Bane a Sven en su campamento.',
        'Morbent Fel se esconde en su guarida, la casa que sobresale sobre el cerro al este que domina el cementerio de Cabeza de Cuervo. Su tiempo en este lugar está llegando a su fin...$B$BUsa Morbents Bane contra él. Renderá ineficaz sus magias protectoras.$B$B mátalo. Mátalo, y librándonos de su maldad. Sé el instrumento de mi venganza y héroe del Bosque de la Niebla!',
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
        55,
        'esES',
        'Morbent Fel ha sido derrotado. Los jinetes oscuros siguen libres, pero un pequeño pedazo de lo que había esperado más allá del esperar se ha cumplido.$b$bHas hecho lo imposible, y tus hazañas vivirán para siempre en las leyendas de Bosque de la Mala Hora.$b$bVe, $N. Y quizás, un día, el destino pueda traerte de vuelta a mí...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 56 (LOCALE esES) ===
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
        56,
        'esES',
        'La Vigilia Nocturna',
        'La Comandante Althea Cadenegra de Oscurasiglo quiere que mates a 8 Guerreros Esqueléticos y 6 Hechiceros Esqueléticos.',
        'Como Comandante de La Vigilancia Nocturna, es mi jurada obligación proteger a los ciudadanos de Darkshire. Stormwind ha retirado sus guardias encargados de sus puestos aquí, dejándonos a nosotros mismos.$b$bSi te sientes merecedor de la tarea, necesitamos tu ayuda! Ayuda a La Vigilancia Nocturna al aventurarte hacia los Jardines Tranquilos, justo al sur de Darkshire, y derribando 8 Guerreiros Esqueléticos y 6 Mago Esquelético. El peligro inmortal debe ser detenido!',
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
        56,
        'esES',
        'Genial, $N. Por tu servicio al pueblo de Oscurasen tú recibirás una recompensa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 57 (LOCALE esES) ===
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
        57,
        'esES',
        'La Vigilia Nocturna',
        'La Comandante Althea Cadenclava de Oscurasiglos quiere que mates a 15 Hidras esqueléticas y 15 Horrorosos esqueléticos.',
        '$N, me están llegando informes de una infestación de entidades no vivientes en el bosque! Si estás dispuesto a la tarea, viaja al cementerio de Colina de Cuervos y mata 15 de esos abominables Fiambres Esqueléticos y 15 Horribles Esqueléticas. También hay informes de esqueletos justo al sur de Tenebrosa, en y alrededor del Cementerio Jardines Tranquilos. Los no vivientes deben ser expulsados de Duskwood!',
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
        57,
        'esES',
        'Los habitantes de Darkshire te agradecen, $N. Has demostrado ser un gran aliado de La Vigilia Nocturna.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 58 (LOCALE esES) ===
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
        58,
        'esES',
        'La Vigilia Nocturna',
        'La Comandante Althea Cadenclava de la Oscura Quilla quiere que mates a 20 propagadores del plagio en el mausoleo oriental de Collar de Cuervos.',
        'La situación en la Colina de Rávena sigue siendo grave. La seguridad de Darkshire está entre tus manos, $N. No tengo suficientes Vigilantes para mantener el pueblo seguro. Necesitamos que vayas otra vez a la Colina de Rávena y liberes el mausoleo oriental de 20 Propagadores del Enfermedad!',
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
        58,
        'esES',
        'En representación del pueblo de Darkshire y como Líder de la Noche Vigilante, te agradezco, $N, tu valentía y dedicación. Que la Luz ilumine tus caminos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 59 (LOCALE esES) ===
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
        59,
        'esES',
        'Armadura de Paños y Cuero',
        'Da a Sara Timberlain el marcador de Armadura de Stormwind.',
        'Por tu astucia y valor, tengo un marcador aquí que sirve para una pieza de armadura. Quiero que lo lleves a Sara Timberlain en el Campamento Silvomontes Oriental. Da el marcador a ella y te hará la armadura. Y después de recibirla, $N, úsala en la defensa de Elwynn.$B$BEl campamento silvomontes oriental está más allá del puesto de Thomas Guarda al este.',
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
        59,
        'esES',
        'Ah, gracias por el marcador. Por favor, elige la armadura que prefieras.$b$bQue te acompañe la suerte, valiente $c. Y espero que esta armadura te sirva bien.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 60 (LOCALE esES) ===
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
        60,
        'esES',
        'Candelas de kobolds',
        'Trae 8 Velas Grandes a William Mortero en Oroshire.',
        '¡Hola, $ggood sir:my lady;! ¿Me dedicas un momento?$BMi hermano y yo administramos una farmacia en Stormwind, y estoy aquí para recoger velas grandes de cera. ¿Podrías ayudarme?$BPuedes conseguir velas grandes de los kobolds, y oigo rumores de que estos criaturas están infestando las minas de Elwynn ... la Minas Fargodeep al sur y la Minas Jasperlode al este. Te sugiero buscar velas en uno de esos lugares.$B',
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
        60,
        'esES',
        '¿Estabas ocupado cazando koboldillos, ¿verdad? Gracias por las velas, $N, y aquí tienes tu recompensa...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 61 (LOCALE esES) ===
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
        61,
        'esES',
        'Envío a Ventormenta',
        'Trae la carga de William a Morgan Mortiz en el Distrito Comercial de Ventormenta.',
        'Mi hermano Morgan está esperando en Ventormenta por mi envío de velas. No tengo tiempo para hacer el viaje yo mismo, pero si te gustaría llevarle la carga, él te pagará bien.$B$BYa he empaquetado las velas y puedes encontrar a Morgan en nuestra tienda, La Apotecaria Peste, en el Distrito del Comercio de Ventormenta.',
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
        61,
        'esES',
        'Aquí tienes tu recompensa... y mientras estás por aquí, echa un vistazo alrededor! Seguro que tenemos una poción o otro objeto que te resultará útil.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 62 (LOCALE esES) ===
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
        62,
        'esES',
        'La Mina Profundaenredo',
        'Explora la Mina de Fargodeep, luego vuelve a Alfil Dughan en el Oroshirvale.',
        'La mina de Northshire no es la única con problemas! Se han informado que también el Fargodeep Mine en Elwynn se ha convertido en un refugio para Kobolds.$B$BExplora la mina y confirma estos informes, luego vuelve a mí. La mina está casi al sur de Goldshire, entre los hogares de Stonefield y Maclure.',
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
        62,
        'esES',
        'Esta es mala noticia. ¿Qué pasará a continuación, dragones?! Habrá que aumentar las patrullas cerca de esa mina. Gracias por tus esfuerzos, $N. Y un momento más... quizás te tenga otra tarea.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 63 (LOCALE esES) ===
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
        63,
        'esES',
        'Llamada de Agua',
        'Derrota la Manifestación Corrompida del Agua y coloca los Guantes de la Manifestación Corrompida junto con las Ultimas Gotas de Agua Pura en el Braserío de la Fuente Eterna en la Selva Silberpine.',
        'A lo largo de la costa de Silverspine, al oeste del Sepulcro, encontrarás un santuario que ha sido contaminado por la plaga. Allí ya no hablan con nuestro pueblo y será tu tarea derrotar su manifestación e purificar el pozo.$B$BLleva las braceras del elemento y los restantes gotis de la poción de Brine al brasero. El ritual debería ser suficiente para llamar a un espíritu puro con el que puedas comunicarte.$B$BTraeme pruebas de que has terminado la tarea, y te recompensaré con tu totem.',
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
        63,
        'esES',
        'Colocas los guantes encima del brasero y luego viertes las últimas gotas de la poción de la Brina en la llama. Las gotas crujen al impactar con el fuego y comienzas a intonar las sencillas palabras que Islen te enseñó....',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 64 (LOCALE esES) ===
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
        64,
        'esES',
        'El Legado Olvidado',
        'El granjero Furlbrow quiere que recuperes su reloj de bolsillo del armario en su granja rural, situada hacia el oeste en el campo de calabazas.',
        'Fue horroroso! Verna me despertó cuando escuchó un alboroto en los campos. Los campos estaban llenos de malhechores. Salimos a toda prisa y olvidé llevarme mi reloj de bolsillo. Mi padre le dio ese reloj a Verna el día del matrimonio, y me siento tan enfermo sabiendo que esos ladrones lo tienen. Dejaré el reloj en la armario de la granja. Busca el campo de calabazas hacia el oeste —no puedes perdértelo—. Si me traes de vuelta ese reloj, estaría muy agradecido!',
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
        64,
        'esES',
        '¡Mi vigilancia! Muchas gracias, caballero bondadoso!Somos simples campesinos y hemos perdido nuestra tierra, pero por favor acepta este premio como un signo de nuestro agradecimiento.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 65 (LOCALE esES) ===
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
        65,
        'esES',
        'La Hermandad Defias',
        'Gryan Stoutmantlo quiere que hablaste con Wiley en Lagosheri.',
        'La banda de desgraciados responsables por echar a los buenos habitantes del Oeste Ferrocarril se llaman Hermanería Defias. Necesito que te infiltrés en esta pandilla de malhechores. Debemos saber quién encabeza el cartel y dónde están escondidos. En Lakeshire, en la taberna, hay un asesino llamado Wiley al que le debo una favor.$b$bDirígete a Lakeshire en las Montañas Rojizas, al este de Elwynn, y averigua lo que puedas.',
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
        65,
        'esES',
        'Así que te envió Stoutmantle, ¿verdad? Bueno, le debo uno.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 66 (LOCALE esES) ===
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
        66,
        'esES',
        'La Leyenda de Stalvan',
        'Busca al Almacar Daltry en la Alcaldía de Barrio Oscuro.',
        'La noche pasada un horrible disturbio recorrió mis venas. Sentí que mi nieta, Alyssa, corría gran peligro. Consulté las cartas y la Muerte me miraba desde la mesa.$b$bTras un largo viaje a través de un trance oscuro, pude descubrir una pista para esta terrorífica misteriosa. Un nombre llegó a mí: el nombre de Stalvan.$b$bBusca al Alguacil en la Alcaldía y ve si puedes averiguar más sobre este personaje. Tememos por todos nosotros.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (66, 'esES', 'Así que Madame Eva te envió....', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 67 (LOCALE esES) ===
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
        67,
        'esES',
        'La Leyenda de Stalvan',
        'Viaja hasta la Escuela de Bromolunas y trae cualquier información actualizada sobre Stalvan a la Secretaria Daltry.',
        'Stalvan, eh? Dejadme comprobar el registro de la aldea.$b$bStalvan... Stalvan... Vamos a ver. Ah, aquí lo tenemos! Tengo un registro de un señor Stalvan Capuchamante. La última dirección registrada es la Escuela del Bosque Lunar. ¡Vaya!, qué antiguo!$b$b¿Me harías un favor, amigo? Si vas a pasar por el Bosque Lunar, avísame si consigues alguna actualización sobre este individuo. Me gusta mantener los registros al día.',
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
        67,
        'esES',
        'El viejo cofre chirría al abrirse....',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 68 (LOCALE esES) ===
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
        68,
        'esES',
        'La Leyenda de Stalvan',
        'Entrega la Carta Arrugada y Sin Destinar al Tesoriero Daltry.',
        'Encuentras una Carta Sin Destinar Polvorienta en el viejo cofre de pies.',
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
        68,
        'esES',
        'Interesante. Al parecer el tipo pasó algún tiempo en Cienluna después de todo. Es raro que la carta nunca llegara a su destino. Aún así, actualizaré el registro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 69 (LOCALE esES) ===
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
        69,
        'esES',
        'La Leyenda de Stalvan',
        'Ve al Posada del Orgullo León para ver si alguien allí ha oído hablar del nombre Stalvan.',
        'Oh mi! Parece ser que me lo perdí la primera vez. En el registro, justo debajo de la primera dirección para Stalvan, hay otra lista, solo parcialmente borrada. Parece que él estaba dirigido al Posada del León Dorado en Goldshire. Podrías comprobar allí, $N.',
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
        69,
        'esES',
        'Stalvan? Seguro que suena familiar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 70 (LOCALE esES) ===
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
        70,
        'esES',
        'La Leyenda de Stalvan',
        'Recupera la carta no entregada de Stalvan del baúl y únete a los canales en el Distrito de Temporada de Tormentas.',
        'El nombre de Stalvan me suena familiar. Ahora lo recuerdo.$b$bHace muchos años, en una noche tormentosa, un mensajero llegó buscando refugio para la noche. Cerca del mediodía, el hombre corrió por las escaleras gritando, su rostro pálido de miedo. Aún vestido con sus camisones, desapareció en la lluvia.$b$bEn su prisa olvidó sus cartas en el cajón del alféizar de las escaleras. Nunca volvió por ellas. Uno quedó de ese Stalvan, destinado para el Distrito Canales en Stormwind. Únete a ti mismo a él.',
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
        70,
        'esES',
        'Te atreves a traer esto por aquí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 71 (LOCALE esES) ===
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
        71,
        'esES',
        'Informa a Thomas',
        'Entrega los medallones de Rolf y Malakai a la Guardia Tomás en el puente este de Elwynn.',
        'Ahora que tienes ambos medallones, ñúñalos a Guardia Tomás en el puente para que pueda saber el destino de sus guardias asesinados.',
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
        71,
        'esES',
        'Has confirmado mis temores, $N. Los murloc son un peligro al que no podemos ignorar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 72 (LOCALE esES) ===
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
        72,
        'esES',
        'La Leyenda de Stalvan',
        'Busca a través de los pertrechos apilados en busca de una pista.',
        'Mi padre era el encargado del manor mucho antes que yo. Tuvo que limpiar la sangre después de aquel massacre. Pero eso ni siquiera importa ahora.$b$bLos últimos fondos de la confianza Flintridge se han agotado. Ahora, los últimos bienes familiares van a subasta. Se lo debemos a las aves del impuesto. Supongo que si realmente te apetece saber más, puedes echar un vistazo entre este desecho. ¿Quién sabe qué podrías encontrar?',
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
        72,
        'esES',
        'Lentas y silenciosas, apartas el tapón del cajón...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 73 (LOCALE esES) ===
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
    (73, 'esES', 'Sin recompensa', '', '', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 74 (LOCALE esES) ===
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
        74,
        'esES',
        'La Leyenda de Stalvan',
        'La hoja del diario arrancada que descubriste proporciona tu siguiente indicación.',
        'Dentro del cajón encuentras varios objetos: antigüedades podridas, un retrato familiar, algunas trofeos de caza y algunos viejos libros. Al fondo, bajo una vasija cerámica, descubres Una Hoja de Un Diario Arrancada.',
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
        74,
        'esES',
        'Casi no puedo distinguir esas letras, pero ese estilo de escritura me recuerda algo que vi antes de que mi vista empeorara.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 75 (LOCALE esES) ===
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
        75,
        'esES',
        'La Leyenda de Stalvan',
        'El Teniente Hagard quiere que busques el baúl en el piso de arriba para encontrar la Página del Diario Enmarañada.',
        'Había un montón de pergaminos en el cajón del armario cuando mudéme aquí. Los miré una vez al llegar, pero abandoné la búsqueda cuando se empañaron mis gafas. $b$bHazme un favor a este viejo y casi ciego: ve al cajón del armario de arriba para ver si hay algo que te ayude en tu búsqueda por descubrir más sobre el personaje Stalvan. Estoy bastante seguro de que hay una página de diario desvaída que podría interesarte. Únete a mí y te ayudaré de cualquier manera posible.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (75, 'esES', '¡Lo encontraste!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 76 (LOCALE esES) ===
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
        76,
        'esES',
        'La Mina de Jaspilodo',
        'Explora la Mina de Jaspilodo, luego vuelve a informar al Teniente Dughan en el Oroshire.',
        'Gracias a ti sabemos que la Mina Fargodeep está infestada de cobreros. Ahora necesitamos un escudo para investigar la mina más distante, el Yerbascura.$B$BExplora el Yerbascura y confirma cualquier presencia de cobreros. Para llegar a la mina, viaja hacia el este por el camino hasta que llegues al Torre de Azora. Desde la torre, dirígete hacia el norte y encontrarás la mina en los pies de las montañas.',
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
        76,
        'esES',
        'Kobolds en la Mina de Jaspilodo, me decís? Maldición! La situación empeora por minutos.$B$BGracias por el informe, $N. Pero esperaba que las noticias fueran buenas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 77 (LOCALE esES) ===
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
        77,
        'esES',
        'Una Situación Pegajosa',
        'Recupera 10 botellas de Mermelada Onda Selvajina de las cajas situadas alrededor de la antigua base horde en Rocallanada.',
        'Poseo los materiales de empaque originales que Dran Droffers busca. Me ayudarás en el empaquetado del ripple para el padre áspero de Malton... a cambio de dos botellas adicionales de dicho ripple. Están localizadas en cajas encontradas en la base abandonada hordeña cerca de Roca Escurra$B$BSerá una tarea ardua, ya que rumores afirman que se encontrarán venenosas esporas y babosas adheridas a los ruinosos restos; dicen que están lideradas por algún tipo de jefe babosa. Sin embargo, recoge el ripple y vuelve aquí para su empaque.',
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
        77,
        'esES',
        'Efectivamente bien ejecutado, $N. Me complace que tuvieras suficiente visión de futuro como para no lastimar la delicadeza del remolino. Nada peor que un bouquet de remolinos josteados sin necesidad.$b$bHará falta un momento para que el encantamiento actúe sobre este preciado cargamento. De hecho, no hay magia involucrada; simplemente tengo algunos empaques vacíos de Miel de Hinterlands Remolino. Nuestra astucia convertirá estas botellas en una riqueza alcohólica para la historia.$b$bAdelante - por gran bebida!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 78 (LOCALE esES) ===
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
        78,
        'esES',
        'La Leyenda de Stalvan',
        'Entrega la Hoja del Diario Enfumada al Tabernero Smitts en Oscureta de Bosque Crepuscular.',
        'Sé que alguien podría ayudarte. Cuando dirigía la Guardia de Stormwind, solíamos tomarnos unas copas en el Tabernáculo Rojo Escarlata en Darkshire. El dueño del lugar, Smitts, era un experto en la historia local. Muestrale esta página y ve qué tiene que decir sobre ello.',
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
        78,
        'esES',
        '¡Por la Luz! Por supuesto que reconozco esa caligrafía.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 79 (LOCALE esES) ===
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
        79,
        'esES',
        'La Leyenda de Stalvan',
        'Entrega la hoja empapada en barro al Comandante Ebonlocke.',
        'Siguiendo la leyenda de ese personaje Stalvan durante años. Cuando esos nobles visitantes fueron asesinados hace unos pocos años, fui con Haggard a investigar. Encontré estas hojas empapadas en barro, pero nunca pudimos relacionar el caligrama con aquel loco del bosque. Tu rastro de evidencias demuestra su culpabilidad. Llévate esto al Comandante Ebonlocke inmediatamente y ñúlela a ella sobre lo que has descubierto!',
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
        79,
        'esES',
        '¡Vaya! Has demostrado ser un excelente investigador, $c.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 80 (LOCALE esES) ===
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
        80,
        'esES',
        'La Leyenda de Stalvan',
        'Muestra al Clerk Daltry la Hoja del Diario Sangriento.',
        'He hechizado mi atención en ese bribón, Stalvan, durante mucho tiempo. Pero si esta página fue escrita por la misma mano, demuestra su culpabilidad más allá de toda sombra de duda.$b$bDurante todos sus días manteniendo el Libro de Registros del Pueblo, el Clérigo Daltry se ha convertido en un experto para identificar escrituras. Muestra esta página y ve si la caligrafía coincide con la firma registrada.',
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
        80,
        'esES',
        '¡Sí, por supuesto! El texto en esta página coincide efectivamente con las firmas del registro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 81 (LOCALE esES) ===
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
        81,
        'esES',
        'Entrega de Ondas',
        'Entrega el barril a Dran Droffers en Orgrimmar.',
        'He hecho el paso adicional de asegurar no solo la onda embotellada de Dran en el barril, sino también las botellas extra de onda que está hurtando. Aunque no tengo muy buena opinión de Dran, nada es peor que una onda sacudida. Estoy agradecido.$B$BAhora, entrega ese barril a Dran Droffers en su emporio de salvamento en Orgrimmar. Por favor, dile a Malton que le extiendo mis más cálidos saludos; que si alguna vez tiene sed de un buen beber y mejores compañeros para beber, nos honraría con su visita.',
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
        81,
        'esES',
        'Bien, veamos qué hay en este barril!Sí, sí, parece que todo está aquí. Aquí tienes tu comisión por el paquete, buen trabajo con eso. Ganaré cinco veces esa comisión cuando la venda a la taberna! Jajaja!Estas botellas adicionales de Miel de las Fronteras están destinadas para una ocasión especial. Creo que beberé alguna con champán. La llamaré... champipple.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 82 (LOCALE esES) ===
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
        82,
        'esES',
        'Investigación del Nido Venenoso',
        'Trae cinco partes de insecto de la Caverna Venenosa a la Alquimista Pestlezugg en Gadgetsazan.',
        'Bien ahora, estos informes sobre los insectos... lo que sabemos es que están desecando las pozas de agua que antes estaban donde está el Refugio Venenoso. Lo que NO sabemos, bueno, todo lo demás.$B$BPrimero averiguemos quién es nuestro enemigo! Quiero que entres al Refugio Venenoso y obtengas algunas partes de esos criaturas. Obtén cinco del Centipaar y ñúmbralos a Alquimista Pestlezugg para que los examine. Con él trabajando en el caso, descubriremos qué son!',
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
        82,
        'esES',
        'Buen trabajo - ahora comenzaré mi análisis de estos. Puedo decírtelo desde el principio... estas criaturas no son nada parecido a ningún insecto que haya visto antes. Es casi como si estas bestias estuvieran controladas por una fuerza externa o algo así.$b$bNecesitas hablar con Fizzledowser lo más rápido posible; aparentemente hay un emergencia en la que necesita tu ayuda y es urgente! No estoy seguro, pero creo que tiene que ver con más de estas bestias en el desierto de Tanaris!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 83 (LOCALE esES) ===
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
        83,
        'esES',
        'Bienes de Algodón Rojo',
        'Trae 6 pañuelos rojos de lienzo',
        'La banda de Defias en Northshire lleva mascarillas de palma, pero los Defias en Elwynn usan lienzo que puedo usar para hacer productos finos.$B$BTraeme pañuelos rojos de lienzo y te haré algo especial con ellos.$B$BLos miembros de la banda de Defias tienen campamentos esparcidos por todo Elwynn.',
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
        83,
        'esES',
        'Ah, estas son buenas pañuelos, un poco rudos…$b$b¡Aquí tienes!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 84 (LOCALE esES) ===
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
        84,
        'esES',
        'Volver a Billy',
        'Trae el Pastel de Tripa porcina a Billy Maclure en los Viñedos Maclure.',
        'Aquí tienes. Y cuando le des este pastel a ese Billy, dile que espero que se lo trague whole!',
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
        84,
        'esES',
        'Mmm, delicioso! Este pastel es el mejor! Creo que mi memoria está empezando a regresar...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 85 (LOCALE esES) ===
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
        85,
        'esES',
        'Perdida del Collar',
        'Habla con Billy Maclure.',
        'Perdí mi collar y creo que ese bribón Billy Maclure se lo llevó! Normalmente anda zumbando como una ratona por los viñedos Maclure a este este de aquí. $B$BDevuélveme mi collar, y calentará el corazón de una vieja viuda.',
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
        85,
        'esES',
        '¿Perdiste un qué? Pues no me robaron ninguna collana, porque yo no soy ladrón!Posiblemente podría saber quién lo hizo, pero...<sonrisa>...tengo demasiada hambre para recordarlo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 86 (LOCALE esES) ===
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
        86,
        'esES',
        'Busca el pastel para Billy',
        'Trae 4 trozos de carne de jabalí a tía Bernice Stonefield en la Granja Stonefield.',
        'Quizás si obtuviera un pastel, podría contarte quién tiene ese collar. Y sabes, creo que la vieja señora Bernice de esa otra granja hace pasteles de panceta de cerdo deliciosos... $B$BQuizás si le das a ella algunos trozos de carne de jabalí de los que rondan por nuestras granjas, y le dices para qué es, te hará un pastel.',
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
        86,
        'esES',
        'Aunque esta carne de jabalí es dura, si la cocinas bien suave, ¡seguro que hace un pastel delicioso!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 87 (LOCALE esES) ===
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
        87,
        'esES',
        'Diente de Oro',
        'Trae el Collar de Bernice a "Tía" Bernice Piedroza en la Granja Stonefield.',
        'Estaba jugando cerca de la Mina Fargodeep y creo que vi... digo, me encontré el collar de la anciana. No te preguntéis cómo llegó allí… no fue yo.$B$BBueno, en fin, vi a un kobold grande con dientes de oro coger el collar y entrar en la mina. Ve a encontrar a ese kobold y lo vas a encontrar, te lo juro!',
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
        87,
        'esES',
        '¡Oh, lo encontraste! Gracias, gracias querida:$B$BAquí, toma esto. Era del que era mi esposo y siempre decía que era un objeto afortunado. ¡Si solo no lo hubiera olvidado en su última campaña asalto militar! *suspiro*',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 88 (LOCALE esES) ===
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
        88,
        'esES',
        '¡La Princesa Debe Morir!',
        'Mate a la princesa, agarra su collar y luego devuélvelo a Ma Stonefield en la Granja Stonefield.',
        'Los Brackwells tienen un cerdo ganador del premio, Princesa. La sementera es GRANDE, y se hizo así robando mis verduras aquí mismo!Así que antes de que venga a nuestros campos...Princesa debe morir! Traeme su collar como prueba del hecho y te daré algo por tu tiempo!Normalmente Princesa está en el Jardín de Calabazas Brackwell, al este y más allá de la granja MacLure. Únete a ella antes de que se haga tarde y vuelva aquí!',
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
        88,
        'esES',
        '¡Gracias al cielo! Ese cerdo estaba creciendo tanto que nos habría comido toda la cosecha! Gracias, $N.$b$b Ahora, ¿te conviene alguno de estos?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 89 (LOCALE esES) ===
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
        89,
        'esES',
        'La Puente Perpetua',
        'Trae 5 Lanzas de Hierro y 5 Tuercas de Hierro a Jefe Forjador Oslow en Lakeshire.',
        'Durante la última invasión de orcos, tuvimos que fundir nuestra hierro para hacer balas, espadas y armaduras. Enviamos un mensaje a Stormwind pidiendo una nueva remesa de materiales, pero una banda de gnolls de Redridge secuestró el caravana y se largaron hacia las colinas detrás de Lakeshire.$b$bAhora estamos cortos de suministros para reconstruir este puente. Si puedes traerme 5 picaresas de hierro y 5 clavos de hierro, $N, te aseguro que recibirás tu recompensa. $b$b¡Ahora vamos a trabajar!',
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
        89,
        'esES',
        'Gran trabajo, $N. Estos suministros ayudarán enormemente al esfuerzo del puente. Lo tendremos listo en poco tiempo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 90 (LOCALE esES) ===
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
        90,
        'esES',
        'Asados de Lobos Experimentados',
        'Reúne 10 filetos de lobo delgado y hierbas de hierbabuena de Stormwind y vuelve a la chef Grual en Barrio Oscuro.',
        'Los Chascones de Lobo Cazado son un plato favorito en casa! Claro que sí, te puedo hacer algunos. Pero primero necesitaré los suministros. Traeme 10 Flancos Lobos Delgados junto con algunas Hierbas de Condimento de Stormwind. Hay tantos lobos aquí en el bosque, estoy segura de que encontrarás los flancos sin problema. Para las hierbas, busca a Felicia Gump en su tienda de flores del distrito acuático de Stormwind.',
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
        90,
        'esES',
        'Trabajo muy bien hecho, $N! Disfruta de la delicatesa conocida como Chasqueador de Lobos Asado!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 91 (LOCALE esES) ===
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
        91,
        'esES',
        'La Ley de Solomon',
        'Trae 10 Pendientes de Cuero Sombral a la Señalada Conacher en el Ayuntamiento del Barrio Humedo.',
        'Un enemigo de Stormwind se ha establecido en los pies orientales del Monte Rojizo. Este malvado villano utiliza el Arcano para sembrar terror y miseria entre nuestra ciudad y nuestro pueblo. Bajo el nombre de Morganth, conduce su negocio maligno.$b$bMorganth ahora controla la Clán de las Garras Sombrías para cumplir sus órdenes. Según la Ley del Lago de Lakeshire, ayudar a un criminal del Reino es castigable con la muerte.$b$bEstos villos gnolls deben ser eliminados!$b$bEntregueme 10 Pendientes de las Garras Sombrías, y usted será recompensado.',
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
        91,
        'esES',
        'El Consejo de Lagosheri reconoce tu compromiso con la justicia, $N. Al hacer cumplir las leyes del Reino has ayudado a mantener la justicia en el territorio.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 92 (LOCALE esES) ===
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
        92,
        'esES',
        'Gazpacho de Goblins de las Altas Rojizas',
        'La Sargento Breanna de Lakeshire quiere cinco pedazos de Carne de Cóndor Fuerte, cinco Narices de Gorilatras Grande y cinco raciones de Espinazo de Araña Crispo.',
        'Nada me gustaría más que prepararte un poco de Goulash de Redridge. Pero hay un pequeño problema. Durante la reciente sublevación de los orcos, alimenté toda una brigada de tropas de Stormwind. Ahora mi armario está vacío. Pero si puedes proporcionarme los ingredientes, estaría encantado de complacerte.$b$bSolo tráeme cinco pedazos de Carne de Condor Fuerte, cinco Narices de Gran Goretusk y cinco raciones de Espinacas de Araña Crispatas.',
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
        92,
        'esES',
        'Buen trabajo, $N. ¡Qué buenos ejemplares también! Y aquí tienes tu deliciosa especialidad conocida como Guisado Rojizal.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 93 (LOCALE esES) ===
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
        93,
        'esES',
        'Gambas de Langosta Oscuro',
        'Recoge 6 patas de araña viscosas y úsalas para llevar a la chef Grual en las Tinieblas.',
        'Te voy a contar un pequeño secreto —las Galletas de Cangrejos Sombríos están hechas realmente con las patas de arañas! Sé que es un poco desagradable, pero las galletas tienen un sabor ligero y ácido, y son excelentes bocadillos. Traeme Patas de Araña Gozosas y te haré unas cuantas.$B$BHe oído que las Arañas Tejedoras Venenosas son una buena fuente —nidos al norte, entre los cerros y el río.',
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
        93,
        'esES',
        'Sí, sí, unas ricas patas tienes ahí! Solo déjame sazonarlas con mis especias secretas (¡no mires!) y hacerlas saltar un rato en sartén...$B$BY aunque las Cangrejos Difuminos Fritos son mi especialidad y no daré la receta, aquí tienes una que es casi tan buena.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 94 (LOCALE esES) ===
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
        94,
        'esES',
        'Una Vigilante Mirada',
        'Lleva el Glosario de Azora a la Estatua del León cerca de la Torre de Ilgalar en Rojo Cañado.',
        'Mi rival, Morganth, es un mago cruel de gran poder que vive en la Torre de Ilgalar en Redridge. He desarrollado una forma de espía sobre él, el Ojo de Azora, y ahora puedo verlo desde lejos.$B$B Pero para estudiar sus pensamientos... necesito ayuda adicional.$B$B Si estás dispuesto, entonces lleva mi Glosa de Azora a la Torre de Ilgalar. Plantala en la Estatua del León cerca de la Torre.$B$B Cuando esto se haga, el poder de Azora otorgará visiones sobre los planes futuros de Morganth.',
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
        94,
        'esES',
        'Colocas el Glosario de Azora en la piedra. Se adhiere por sí mismo… y escuchas su voz desencarnada de Teocrito: $B$BTe agradezco, joven $N. Ahora puedes hablar conmigo mediante este Glosario, e incluso podrías tener tareas futuras para ti… después de que haya escrutado los pensamientos de mi rival.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 95 (LOCALE esES) ===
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
        95,
        'esES',
        'La venganza de Sven',
        'Ve a la Granja de Sven y encuentra lo que estaba enterrado detrás del viejo tronco.',
        'Trabajaba en una de las granjas al sureste...hasta que los Caballos Oscuros del Paso de Viento Negro descendieron sobre mi granja y mataron a toda mi familia mientras yo estaba lejos!$B$BCuando regresé, vi una figura sombría escondiéndose cerca de mi granero, enterrando algo. Él huyó antes de que pudiera atraparlo, y no pude quedarme mucho tiempo porque estaba en las calles del Paso Oscuro. Así que nunca descubrí lo que había ocultado.$B$BSi puedes encontrar lo que enterró esa figura sombría, estaré agradecido. El lugar donde lo escondió está detrás de la vieja raíz cerca de mi granero.',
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
        95,
        'esES',
        'Una montaña de tierra hay aquí, apilada con prisa como si alguien necesitara esconder algo... sin mucho tiempo que perder.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 96 (LOCALE esES) ===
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
        96,
        'esES',
        'Llamada de Agua',
        'Trae el Pedazo de Agua a Islen Waterseer en las Estepas del Mar en la Escalera de Tidus.',
        'Recoge la fragmento. Recoge la fragmento y da vida.$B$BDa vida y entiende. Entiende que el agua es vida... la corrupción detiene la vida.$B$BTe proteges y das vida con el poder del agua.',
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
        96,
        'esES',
        'Este es el prueba que pedí. Has hecho un buen trabajo, $N.$B$BEstoy encantado de ser el primero en felicitarte y darte esto... tu tótem de agua.$B$BÚsalo bien, y suerte.$B$BTu próximo examen no será por algún tiempo, así que aprende tus lecciones bien. El agua pura no solo dará vida a los heridos, sino que puede tener muchos otros efectos. Te sugiero que busques a un entrenador de shamán cuando tengas el tiempo. Podrían tener otras hechizos para ti aprender.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 97 (LOCALE esES) ===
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
        97,
        'esES',
        'La Leyenda de Stalvan',
        'Informa a Comandante Ebonlocke sobre los eventos.',
        'Informa al Comandante Ebonlocke inmediatamente que la caligrafía coincidió, $N! Sus sospechas eran correctas!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (97, 'esES', '¡Lo sabía! Buen trabajo, $N.', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 98 (LOCALE esES) ===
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
        98,
        'esES',
        'La Leyenda de Stalvan',
        'Mate a Stalvan Velocifumo y muestra a la Madama Eva su anillo familiar.',
        'Stalvan Capuchifogoso llevó una vida de depravación. Inocentes víctimas sucumbieron a su mano. Sin duda alguna, es culpable de innumerables crímenes. Ahora el loco amenaza a Darkshire. Sólo la Luz sabe qué actos abominables está planeando. Viaja hasta su choza justo al norte del pueblo, $C, y ejecuta a Stalvan una vez por todas.$b$bCuando termines, dirígete a Madame Eva y muestrale el anillo familiar. Después de todo, fue su premonición la que llevó a esta terrible descubrimiento. Pero Darkshire es más seguro gracias a ella.',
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
        98,
        'esES',
        'Sé, $N: Stalvan está muerto. Sentí una ola de esperanza recorrer el bosque contaminado. Por fin, Duskwood está libre de su sed de sangre. Mi alegría se ve entorpecida por pensamientos sobre aquellos que cayeron presa del horrible bestia. Sin embargo, eres un valiente y astuto $c.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 99 (LOCALE esES) ===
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
        99,
        'esES',
        'La locura de Arugal',
        'Trae 6 Cadenas de Madera del Hogar a Dalar Despiertaenieblas en el Sepultatorio.',
        'A medida que entiendo mejor la magia de Arugal, mi desprecio por el pobre tonto crece también. Estoy a punto de completar mis investigaciones sobre lo que llama su remedio.$b$bMi conocimiento será completo cuando descubra qué encantamiento está causando el comportamiento extraño en el Pueblo del Fuego. De día, los campesinos parecen ser Humanos. Pero a medida que cae la noche, los habitantes de la ciudad se transforman en Lobisones de Rabia Lunar.$b$bNecesito extraer energía de las férulas encantadas que Arugal les puso. Traéme seis férulas encantadas del Pueblo del Fuego, $N.',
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
        99,
        'esES',
        'Tu persistencia es merecedora de alabanza. Con el conocimiento que ayudaste a recopilar, Arugal caerá y su magia temeraria será anulada. ¡Brindis por ti, $N!.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 100 (LOCALE esES) ===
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
        100,
        'esES',
        'Llamada de Agua',
        'Habla con la Manifestación Menor del Agua en el Corriente de Norte Mar en la Selva Plateadora.',
        'La luz explota al terminar la invocación. Los sonidos de las gotas de agua golpeando el fuego han cesado y tus sentidos se abrumen mientras los espíritus corrompidos a tu alrededor son destruidos.',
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
        100,
        'esES',
        'Gracias a ti. Gracias a los chamánes.$B$BLa corrupción disminuye, pero la vida sigue menguando. Ahora es tarea de los chamanes proteger la vida.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;