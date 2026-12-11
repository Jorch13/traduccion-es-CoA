-- === MISION ID: 401 (LOCALE esES) ===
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
        401,
        'esES',
        'Espera a que Sirra termine.',
        'Espera un momento, luego habla nuevamente con Sirra Von''Indi.',
        'Estoy casi terminando la traducción de esa nota. Si vuelves en un momento o dos, debería estar listo.',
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
        401,
        'esES',
        'Allí estamos. Se ha traducido...$B$B <El aire se vuelve denso, como si una gruesa cortina negra se hubiera desplegado sobre la tierra ...>',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 402 (LOCALE esES) ===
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
        402,
        'esES',
        'Sirra está ocupada',
        'Vuelve a hablar con Sirra más tarde para ver si aún está ocupado.',
        'Lamento decirlo, pero con el estado en que está el pueblo, temo tener otras obligaciones por las que atender. Quizás más tarde, si sobrevivimos, podré terminar esta traducción.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 403 (LOCALE esES) ===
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
        403,
        'esES',
        'Cubilete de Truenube Guardado',
        '',
        '',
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
        403,
        'esES',
        'Este barril de cerveza está custodiado por Jarven Truenube. Mientras esté en el sótano, ningún barril puede ser molesto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 404 (LOCALE esES) ===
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
        404,
        'esES',
        'Una Tarea Repugnante',
        'Trae 7 Garra podrida a Deathguard Dillinger en Brill.',
        'Las Hordas han filtrado hasta los Bosques de Tirisfal y han infestado el área occidental de Brill, cerca del antiguo puente.$B$BVe allí y repela a esos muertos podridos y cadáveres desollados que encuentres. Dispersa sus huesos y trae de vuelta sus garras putrefactas, y los Guardias de la Muerte te recompensarán.',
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
        404,
        'esES',
        'Bien hecho. Lamento no haber estado allí para verte reducir a espolvorejo putrefacto a esos muertos-vivos!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 405 (LOCALE esES) ===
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
        405,
        'esES',
        'El Licántropo Prodigalo',
        'Entrega las órdenes de Sevren a Bethor Hielo Firme en la Subciudad.',
        'Bethor Hielapedra, un mago de alto rango y poderoso en la Subciudad al sur, me ordena que le envíe un agente con pruebas de su valor contra el Cacofonte. Tú,$N, serás ese agente.$B$BPresenta estas órdenes a Bethor. Él entonces te instruirá sobre tu misión. No sé sus detalles, pero tiene que ver con reclutar un Lich errante. Y será peligroso.$B$BAsí que prepárate,$C. No puedes fallar.$B$BPuedes encontrar a Bethor en la Callejuela Mágica de la Subciudad.',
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
        405,
        'esES',
        'Ah, eres el agente enviado por la Magistrada Sevren. Entonces, sí, tu misión conmigo es crucial.$b$bConfío que Sevren ha reclutado a alguien adecuado para mi tarea... pero veremos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 406 (LOCALE esES) ===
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
    (406, 'esES', '<SIN USAR>', '', '', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 407 (LOCALE esES) ===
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
        407,
        'esES',
        'Campos del Llanto',
        'Lleva la Calabaza Cordada al Capturado Zeloso Escarlata que está siendo mantenido en el sótano de la Taberna Fin del Cadalso.',
        'Calabazas inocentes, ¿no? O al menos así parece. Si queremos derrotar las avanzadas de Arthas desde el Norte y la infestación humana desde el Sur, necesitamos empezar a aprovechar plenamente nuestro don del no-muerte.$b$bCon un poco de ingenio, una calabaza sencilla se convierte en un agente para nuestra Señora Oscura. Esta calabaza, teñida con mi última fórmula, resultará ser bastante sabrosa.$b$bOtro Zealota Rojo más ha sido capturado y está siendo mantenido en la bodega de la Taberna Fin del Cadalso. Llévate esta calabaza al tonto.',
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
        407,
        'esES',
        '¡Por la Luz! ¡Finalmente algo de comida! Dulce, dulce calabaza....',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 408 (LOCALE esES) ===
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
        408,
        'esES',
        'La Cripta Familiar',
        'Mate a 8 Antepasados Gemelos y 8 Antepasados Podridos.$B$BMata al Capitán Dargol y lleva su cráneo al Magistrado Sevren en Brill.',
        'La zona de las Molinerías Agamand ha convertido en un punto estratégico para la Horda. Su posición más fuerte es la Cripta Familiar Agamand donde su líder militar local, un esqueleto llamado Capitán Dargol, tiene su cuartel general. Con necromancia, ha revivido a los antepasados de los Agamand y planea usarlos contra nosotros.$B$BEsto no puede pasar, y debes detenerlo. Viaja a la Cripta Familiar Agamand y derrota a los antepasados revividos de los Agamand.$B$BY, tráeme el cráneo del Capitán Dargol.',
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
        408,
        'esES',
        'Tu acción ha dado un golpe significativo contra la Peste. Y tu victoria no pasará desapercibida - ni para los Forsaken, ni para nuestros enemigos.$b$bSigue luchando como hacemos todos,$N, y algún día expulsaremos al Rey Hielo mismo de Azeroth!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 409 (LOCALE esES) ===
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
        409,
        'esES',
        'Demostrando lealtad',
        'Obtén una Candelabro del Convocatorio.$B$BConvoca a Lillith Nefara y mátala.$B$BVuelve a Gunther en su isla.',
        'Dices que no estás sometido al voluntariado del Rey Hielo, y el encantamiento que Bethor puso en mi libro confirma esto. Pero antes de creerte, necesito pruebas de que eres enemigo de la Peste.$B$BHay un antiguo altar manchado de sangre justo al sur de esta isla. Se usa por una agente poderosa de la Peste, Lillith Nefara.$B$BToma una Candelabro del Convocatorio de este cajón aquí. Enciéndela en el altar y Lillith se despertará. Destruye a Lillith, y entonces creeré que eres enemigo del Rey Hielo.',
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
        409,
        'esES',
        'Has derrotado a Lillith Nefara, demostrando que eres un enemigo de la Horda. Increíble.$b$bCreía que era el único No Muerto con voluntad propia, pero has mostrado que hay otros que han roto la dominación del Rey Hielo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 410 (LOCALE esES) ===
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
    (410, 'esES', 'La Sombra Enlatada', '', '', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        410,
        'esES',
        'Colocas la Candelabro del Convite sobre la mesa y lo enciendes...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 411 (LOCALE esES) ===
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
        411,
        'esES',
        'El Licántropo Prodiguo Regresa',
        'Trae la Gema del Infernal a Bethor Hieloferro en la Subciudad.',
        'Da este Gema del Inferno a mi antiguo compatriota Bethor. Me permitirá comunicarnos... y tengo mucho que contarle.',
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
        411,
        'esES',
        'Has conseguido que se uniera a nosotros! Has realizado una gran acción por los Perdidos,$N. La Señora Oscura será informada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 412 (LOCALE esES) ===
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
        412,
        'esES',
        'Operación Reacomodación',
        'Trae a Razzle Sprysprocket a Kharanos 8 Lúpulos Estabilizadores y 8 Herraduras Giro mecánicas.',
        'Tras un análisis adicional de la situación en Gnomeregan, parece que no solo fallamos en erradicar a los troggs, sino que también conseguimos convertir a gran parte del clan gnomo en horribles, sinrazón y malvados gnomos leprosos.$b$bOzzie y yo planeamos revertir el efecto terrible de la lepra con nuestra última invención: El Recombobulador. La máquina está casi lista pero necesitamos algunos Relajadores Estabilizadores y Marchamecanismos. Consigue algunos de los gnomos leprosos que hay delante de Gnomeregan para nosotros.',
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
        412,
        'esES',
        'Estos engranajes Gyromecánicos y los reestabilizadores están en perfecta correspondencia con los esquemas de Ozzie para el Dispositivo Recombobulador. Una vez que añada algún hidrolubricante a los pistones internos de combustión, ajuste la crank-o-ratchet y aumente la viscosidad del gel electrogum, la raza gnoma estará casi como nueva.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 413 (LOCALE esES) ===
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
        413,
        'esES',
        'Brillante Villadorada',
        'Lleva el barril de Cerveza Brillante a Peine Montañés.',
        'Me gustaría que mi hermano Wellart probara mi nueva Cerveza Reluciente. Está estacionado en la torre sur de vigilancia, una de las dos torres en el límite con Loch Modan.$B$BAunque no es un cervecer como el resto de nosotros Barleybrews, le encantan los tragos y sé que le gustará esta.$B$B¿Podrías llevárselo tú mismo este Tunel de Cerveza Reluciente?',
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
        413,
        'esES',
        '<Cosechador Barlecerveza prueba la Cumbre Brillante...>$B$BOh.  ¡Whoa!  Este líquido realmente da un brillo a tus ojos. Me siento como si pudiera ver en la oscuridad!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 414 (LOCALE esES) ===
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
        414,
        'esES',
        'Cerveza para Kadrell',
        'Llévate la Tetera de Cerveza Brillante a Kadrell Montañero en Loch Modan.',
        'He estado bebiendo más de esa Ventormenta Resplandeciente que hizo mi hermano - es grandísima! Quiero que un compañero Montañés la pruebe. Se llama Kadrell, y normalmente patrulla el camino a través de Thelsamar en Loch Modan.$B$BPara llegar a Thelsamar, pasa hacia el sureste por el túnel, luego gira hacia el noreste cuando el sendero se divide en una carretera. Sigue esa carretera recta hasta Thelsamar.$B$BDa al Montañés Kadrell esta barrica de Ventormenta Resplandeciente y ve qué opina!',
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
        414,
        'esES',
        'Ahora, permíteme probar un poco...$b$bBarba de Magni! Este ingrediente te hace girar la cabeza! Y también alivia las piernas__.$b$bMe siento como si pudiera volar!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 415 (LOCALE esES) ===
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
        415,
        'esES',
        'Nuevo brevado de Rejold',
        'Habla con Rejold Cervebraza.',
        'Rejold Cervecerolúpulo en el Pueblo de la Cebada te ha estado buscando.$B$BQuiere hablar contigo sobre una nueva bebida que está elaborando...dijo algo sobre tu ayuda con ella. Podrías irte de nuevo al Pueblo de la Cebada y ver qué tiene que decirte.$B$BPuede que te queden algunas cervezas gratis...',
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
        415,
        'esES',
        '$N! You know that Shimmerweed you brought me? Well I used it in a few recipes I\'ve been working on, and one of them turned out great!$b$bHere, try it out and tell me what you think...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 416 (LOCALE esES) ===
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
        416,
        'esES',
        'Captura de ratones',
        'Trae 12 Orejas de Ratoncillo Subterráneo a Monteadero Kadrell en Thelsamar.',
        'Tenemos un verdadero problema de colonización a oeste. Los kobolds túnelrat han invadido las laderas montañosas, estableciendo guaridas y ensuciando nuestro territorio con su mugre!$B$BQueremos que los eliminen. Cazales, tráeme sus orejas y gana la recompensa.$B$BPuedes encontrar kobolds túnelrat y sus guaridas a oeste de Thelsamar, esparcidos por las laderas montañosas.',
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
        416,
        'esES',
        '¡Echah! Cuando pedí esas orejas no me di cuenta de que olerían tan mal!$b$bAquí tienes tu recompensa,$N. Muy bien hecho.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 417 (LOCALE esES) ===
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
        417,
        'esES',
        'La venganza de un piloto',
        'Mate a Mangeclaw.$B$BTrae su Mano Peluda y el Diario de Hildelve al Piloto Piezabata.',
        'Hildelve escribió en su diario que fue atacado por Mangeclaw, un "oso Gran Patasdehielo". Él lo alejó del animal, pero no sin antes que este le propinara una brutal maldad.$B$BDada el estado de Hildelve, parece que Mangeclaw volvió más tarde y lo mató.$B$BSin embargo, Hildelve escribió en su diario su único y último deseo:$B$B)venganza contra Mangeclaw.',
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
        417,
        'esES',
        'Estas noticas son graves, ya que Hildelve era un buen amigo mío. Y quisiera haber estado contigo cuando encontraste al monstruo, Arrancapelos!$b$bGracias,$N. Tu hazaña será recordada por los pilotos de la Brigada de Asedio de Forjaferro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 418 (LOCALE esES) ===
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
        418,
        'esES',
        'Salsicías Sangrientas de Thelsamar',
        'Trae 3 trozos de Carne de Oso, 3 Intestinos de Jabalí y 3 Icormuertos de Araña a Vidra Hornillita en Thelsamar.',
        'En Thelsamar siempre hay barrigas vacías, niños entrando y saliendo, trabajadores de la excavación que llegan después de un duro día de trabajo. Somos famosos por nuestras sausas con sangre, ¿no las has probado alguna vez?$b$bNo? Pues aquí tienes que ganarte el pan, y no pienses que solo porque seas un$celegante vas a ser una excepción.$b$bNecesito carne de oso, intestinos de jabalí para las cáscaras y ichor de araña como condimento. Si me traes esos ingredientes, la cocción se la dejo a Vidra!',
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
        418,
        'esES',
        '¡Piensa en ello, parece mucho más difícil de lo que parece, pero...$b$bOh, nunca he sabido a nadie que se interesara demasiado por la elaboración de salchichas, pero te daré la receta por si acaso. Aquí tienes, ¡pero asegúrate de comerlas frescas!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 419 (LOCALE esES) ===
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
        419,
        'esES',
        'El Piloto Perdido',
        'Encuentra al piloto Hildelev.',
        'Mi amigo y piloto de tanque de asedio, Mori Hildelve, ha desaparecido en las colinas. Estábamos buscando una rareza mineral necesaria para un explosivo de alta calidad, y durante nuestra búsqueda él condujo su tanque por una loma empinada y lo estropeó!$B$BAún convencido de que esa mina estaba en estas montañas, Hildelve me encargó que guardara nuestros tanques mientras él continuaba a pie, buscando.$B$BHan pasado días, y he oído algunos rugidos bestiales por las noches. Mori es duro como el acero, pero estoy preocupado.$B$BPor favor,$N. Únete a la búsqueda.',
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
        419,
        'esES',
        'Aquí está el cadáver de un enano —molido, congelado y despojado por los escavadores montañosos. En su mano se encuentra un libro que contiene apuntes aproximadamente escritos a lápiz por Mori Hildelve. Y alrededor del cuerpo, aún en excelentes condiciones, hay una Chaleca de Brigada.$b$bEste horroroso escenario debe haber sido donde el piloto del motor de asedio encontró su fin.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 420 (LOCALE esES) ===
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
        420,
        'esES',
        'Observaciones de Senir',
        'Entrega el informe de Grelin a Senir Pelo Blanco en Kharanós.',
        'Los troggos en el túnel son extremadamente hostiles y no han mostrado ninguna hesitación al atacar a viajeros por ese camino. Aunque pareces lo suficientemente fuerte, deberías estar seguro.$b$bDirecciones? Si vas a hablar con Senir, te encontrarás con él en Kharanos.$b$bTransita el túnel y, una vez que salgas del otro lado, únicamente sigue la carretera; te llevará directamente a Kharanos.',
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
        420,
        'esES',
        '¿Qué es esto? Ah, el informe de mi hermano. Hmm...$b$bLe dije que fuera prudente con el uso del nombre del Rey, pero no quiso escuchar. No hay daño hecho, supongo, aunque seguro que molestará a algunos en el Senado. No es que esos no fueran unos cuernos que necesitaban ser molestados! Hah!$b$bNo obstante, supongo que eso significa que también debería enviar mi informe a Forja de Hierro, pero tengo que confesar que estoy un poco retrasado. Maldita sea, el frío.$b$bTe deberé algún trabajo más tarde si te interesa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 421 (LOCALE esES) ===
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
        421,
        'esES',
        'Demostra tu valor',
        'Gryan Brillombrillo en la Sepultura quiere que elimines 5 Lúpulos Furemesi.',
        'Lady Sylvanas ha encargado a Varimathras la conquista de los territorios humanos y enanos del sur.$b$bPero ese tonto, Arugal -- charlatán de Dalaran y ahora bestia maldita de la Torre Colmillo Oscuro -- permitió que su magia imprudente causara estragos en el fuerte estratégico Bosque Pinosilバー$b$bNecesito a alguien versado en las artes del combate para ayudar a limpiar el desastre de Arugal. Demuéstrame tu valía matando 5 Bestias Lomaluna. Esas bestias aborrecidas suelen encontrarse con frecuencia justo fuera de la carretera, al pie del cerro que está debajo.',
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
        421,
        'esES',
        'Te he servido bien,$c. Es evidente para mí que serás un merecedor ayudante mío mientras preparo la forma de liberar el Bosque de Platapino del maldejo de Arugal.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 422 (LOCALE esES) ===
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
        422,
        'esES',
        'La locura de Arugal',
        'Recoge la Curación de Arugal para Dalar Halcenublo en el Sepulcro.',
        '¿Cómo Arugal consiguió aceptación entre los Kirin Tor, eso ya es otro cantar. Su conocimiento de hechizos parecía tan transparente como un juguete de cristal roto.$b$bLo importante ahora es aprender exactamente qué magia usó Arugal para poder utilizarla en su contra y asegurar la Selva Plateadeplateada para la Oscura Señora.$b$bArugal primero se alojó en el granero de trigo justo al norte del puente. Uno de los Deathstalkers informó haber visto algunos libros de hechizos, pero no pudo obtenerlos. Recupera por mí el hechizo etiquetado como Remedio de Arugal de esos libros.',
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
        422,
        'esES',
        'Este es precisamente el hechizo que estaba buscando,$c. Si tu dedicación al causa de La Señora Oscura sigue siendo inquebrantable, encontrarás que tienes un futuro prometedor entre Los Perdidos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 423 (LOCALE esES) ===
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
        423,
        'esES',
        'La locura de Arugal',
        'Trae 6 Cadenas de Gula y 3 Cadenas de Almas Oscuras a Dalar Despierta en la Sepultura.',
        'Después de examinar el trabajo de Arugal, mis peores sospechas se confirmaron. Ese viejo truhán no estaba calificado ni para limpiar los cacharros del baño en Dalaran, menos stillar la representación del Kirin Tor en su momento más crítico. ¡Tontos!$b$bArugal usó objetos encantados para reforzar sus magias débiles. Necesito examinar estos objetos personalmente primero. Viaja y mata Gourmands de Luna Negra y Almas Oscuros de Luna Negra hasta que hayas recogido suficientes cadenas encantadas de ellos para mi investigación. Esos criaturas desagradables han sido vistos hacia el norte y este.',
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
        423,
        'esES',
        'Espero poder recoger suficiente energía de un muestrejo tan limitado. Quizás deberías haber traído más cadenas.$b$bNo obstante, demostraste gran habilidad en recolectar estas,$c.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 424 (LOCALE esES) ===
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
        424,
        'esES',
        'La locura de Arugal',
        'Mate a Grimson el Pálido y entrega su cabeza a Dalar Despiertaenflecos en la Sepultura.',
        'Realmente me llevará más tiempo del que pensé descubrir las oscuros secretos detrás de los encantamientos que Arugal estaba utilizando.$b$bPero durante este tiempo, necesito que cuides de un pequeño problema que nuestros Darkstalkers han descubierto. Parece ser que Arugal permitió que su magia se extendiera a la Mina Profunda Elem en las colinas al sureste.$b$bLa mina resultaría ser una valiosa resource para el avance de Varimathras.$b$bQuiero que cortes la cabeza del jefe contaminado de la mina, Grimson el Pálido. Con su muerte, la mina será nuestra.',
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
        424,
        'esES',
        'Más que excelente. La mina proporcionará recursos superiores para nuestras fuerzas mientras expandimos nuestro dominio por Silverpine y hacia Azeroth.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 425 (LOCALE esES) ===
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
        425,
        'esES',
        'Ivar el Feo',
        'Mate a Ivar el Feo y entrega la Cabeza de Ivar a Rane Yoric en el Huerto de Ivar.',
        'Mi hermano Quinn y yo fuimos encargados de realizar una reconocimiento en el Bosque Pinosilver y debíamos informar al Alto Ejecutor Hadrec. Pero no llegamos muy lejos —al pasar por esta granja, fuimos atacados por la zombi Ivar el Feo.$B$BLogré escapar de Ivar, pero él dejó a Quinn gravemente lastimado. Está curándose con la poción que me diste, pero Ivar podría volver antes de que Quinn se recupere.$B$BMate a Ivar para que Quinn tenga tiempo de curarse. Ivar suele estar en el granero allá, esperando hasta que mi guardia baje.',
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
        425,
        'esES',
        'Ah, gracias. Tengo vuestra gratitud,$N.Y también incluiré vuestro nombre en el informe que presentaré a mis superiores.$b$b',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 426 (LOCALE esES) ===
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
        426,
        'esES',
        'Las Herrerías Invadidas',
        'Reúne 5 Costillas marcadas y 3 Cráneos carbonizados, luego vuelve a Deathguard Dillinger en Brill.',
        'Los Cacos intentan establecer una base en las Molinos de Agamand. Si lo consiguen, entonces podrán lanzar ataques adicionales dentro del Páramos de Poniente.$B$BLas órdenes han sido dadas. Los Cacos en los Molinos deben ser destruidos.$B$BDirígete a los Molinos. Recoge Costillas Rayadas de Rattlecage y Soldados Calavera Rotada, y Calaveras Carbonizadas de Darkeye Bonecasters.$B$BPara llegar a los Molinos, sigue la carretera hacia el oeste. Pasado el puente, toma el siguiente desvío hacia el norte e infórmate de seguir en dirección norte. Cuando veas molinos de viento, comenzará la batalla.',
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
        426,
        'esES',
        'tus esfuerzos en la guerra son sentidos entre nosotros,$N. No te agradeceré por hacer lo necesario, pero los Guardias de Muerte de Tirisfal recordarán tu nombre.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 427 (LOCALE esES) ===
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
        427,
        'esES',
        'En Guerra Con La Cruz Roja',
        'Se busca a Executor Zygand de Brill te pide que elimines 10 Guerreros Escarlatas.',
        'Los documentos proporcionados por el Ejecutor Arren son justo lo que necesitábamos en nuestra batalla contra la aborrecible Cruzada Roja. Ahora sabemos sus ubicaciones exactas en los Prados de Tirisfal.$b$bPero las preocupaciones del Guardián Muerto son mayores. El ejército del Rey Hielo aumenta cada noche. Necesitamos a alguien con "iniciativa" como tú para empujar a la Cruzada Roja al sepulcro.$b$bDemuéstrame que eres capaz de servir a La Señora Oscura viajando hacia el oeste hasta la torre pasando por la Granja Solliden y matando a 10 Caballeros Rojos.',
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
        427,
        'esES',
        'Más que excelente,$c. Tu habilidad en el arte del combate es indiscutible.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 428 (LOCALE esES) ===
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
        428,
        'esES',
        'Perdidos Deathstalkers',
        'Encuentra a los Deathstalkers Quinn y Rane Yorick.',
        'Hace unas dos semanas, nuestros Deathstalker Rane y Quinn Yorick fueron enviados en una misión de reconocimiento por el norte de Pinzón Plata. No hemos tenido noticias suyas.$B$BPodrían haber caído en manos del Cacique, aunque si es así quiero que se confirme. Encuentra a estos Deathstalker.$B$BSu primer objetivo era explorar las granjas del norte de Pinzón Plata. Deberías comenzar tu búsqueda allí.',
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
        428,
        'esES',
        '¡Nos encontraste! Y justo cuando nos hace falta...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 429 (LOCALE esES) ===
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
        429,
        'esES',
        'Corazones Salvajes',
        'Reúne 6 corazones de worg descoloridos y ñóndalos con la apotecaria Renferrel en el Sepulcro.',
        'Mi hermano Quinn se ha visto gravemente lastimado por el ghoul, Ivar el Feo, y no sé si sanará correctamente sin ayuda mágica. Aunque yo no soy una apotecaria, sí sé que nuestras apotecarias pueden preparar pociones de curación a partir de los corazones descoloridos de worgs.$B$BReúne tales corazones e ídiosellos y úsalos para hacer una poción con Apotecaria Renferrel en el Sepulcro al sur. Luego vuelve aquí con la poción.$B$BPuedes encontrar muchos worgs entre aquí y los Jardines de Malden a este oriente.',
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
        429,
        'esES',
        '<Renferrel toma los corazones>$b$bEs preocupante oír que nuestros Deathstalkers han fallado su misión.$b$bOjalá que estos fallos sean raros.$b$bTe daré la poción en un momento, pero aquí tienes su receta - si esos Deathstalkers se encuentran en necesidad de ayuda futura, entonces perhaps tú puedas dársela.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 430 (LOCALE esES) ===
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
        430,
        'esES',
        'Vuelve a Quinn',
        'Trae la poción de Quinn a Quinn Yorick en el Ivar Patch, al norte del Sepulcro.',
        'Aquí está la poción para ayudar en la recuperación de Quinn Yorick.$B$BAhora si me disculpas, tengo trabajo muy importante al que continuar...',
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
        430,
        'esES',
        '<Kynn toma la poción y la bebe>$b$bSí, puedo sentir que funciona. Pronto podré viajar.$b$bHas hecho por mí un gran favor,$N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 431 (LOCALE esES) ===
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
    (431, 'esES', 'Velas de Llamada', '', '', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        431,
        'esES',
        'Coges una de las velas y la introduces en tu mochila.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 432 (LOCALE esES) ===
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
        432,
        'esES',
        '¡Esos Trogloditas Malditos!',
        'Mate 6 Rojocollarones Picapollón para el Jefe de Pila Piedrasobrana en la canteras de Gol\'Bolar.',
        'Esas criaturas trogg iluminadas, convirtiendo mi sitio de trabajo en un desastre! Mira eso, ahí va otro barril de pólvora!$b$bOhhh, me gustaría poder bajar allí y estrangular cada uno de sus cuellos flacos! Quiero matarles a todos!$b$bEsto no puede ser bueno para mi salud, todo este estrés e ira... ¿Qué me han dejado? Nada!$b$bLos mataría yo mismo, pero ya no tengo tanta puntería! Vas al cuarcito y mata a algunos de esos bichos sucios! Les pagaré! Solo lastímalos, mátalos!',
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
        432,
        'esES',
        'Bueno, eso me hace sentir un poco mejor...$b$bPero no estaré feliz hasta que todos estén muertos! Todos ellos!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 433 (LOCALE esES) ===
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
        433,
        'esES',
        'El Funcionario Público',
        'Mate a 10 Desgarrafias Roquientas para el Senador Mehr Piedrasuegra en la cantería de Gol\'Bolar.',
        'Como miembro del Senado y de la Liga de Exploradores, he tomado la iniciativa para atender esta parte de la infestación trógga que ha arrasado nuestros terrenos.$b$bHan hecho un desastre en las canteras de Gol\'Bolar, y sin motivo. Mientras excavábamos profundamente en la tierra, salieron a la superficie, destruyendo nuestro equipo e expulsando a los mineros. No tenemos más remedio que exterminarlos todos, reconstruir y volver al trabajo.$b$bSi me ayudas con los tróggos, te compensaré gustosamente por tu tiempo.',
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
        433,
        'esES',
        'Es un punto de partida. Esperemos poder aprovecharlo y trasladar a algunos Montañeses para asegurar el área. Luego podremos comenzar a restaurar nuestra infraestructura y poner de nuevo en marcha a los mineros.$b$bGracias por tu ayuda,$N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 434 (LOCALE esES) ===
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
        434,
        'esES',
        'El Ataque!',
        'Quedarte en el jardín hasta que lord Gregor Lescovar y Marzon la Hoja Silenciosa hayan tenido su conversación. Después, mata a ambos antes de regresar a Elling Trias en Ventormenta.',
        'Después de ponerte el disfraz de Spybot, él se dirigirá a hablar con Lescovar. Los guardias deberían dejarlo pasar sin problemas.$B$BMientras tú te ocupabas de conseguir los materiales, yo me encargué de informar a Marzon que era hora de que ambos volvieran a reunirse. Incluso dejé algunos datos falsos.$B$BLescovar despedirá a sus guardias y esperará aquí en el jardín a Marzon. Una vez que oigas hablar sobre los Defias, actúa rápido. Necesitas matarlos a ambos antes de que regresen los guardias! Cuando termines, habla con Trias.',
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
        434,
        'esES',
        '¿Así que es así? Bien. Gracias enormemente por tu discreción,$N. Has demostrado ser digno en más de un aspecto. Me aseguraré de mantenerte bajo observación y de tu progreso dentro de la Alianza.$B$BCierra bien tus ojos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 435 (LOCALE esES) ===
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
        435,
        'esES',
        'Llevando a Erland',
        'escortea a Erland entre los lobos, hasta Rane Yoric.',
        'Los lobos fuera no quieren irse, y me miran con odio cada vez que salgo por esa puerta. Deben estar increíblemente hambrientos para pensar que valgo la pena comerme.$B$BTengo que informar a mi compañero de equipo, el Deathstalker Rane Yorick.  Para llegar hasta Rane, necesitaré ayuda contra esos lobos.$B$BPor favor,',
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
        435,
        'esES',
        'Gracias por la ayuda,$N. Había temido que Erland se hubiera visto superado por los peligros de Pinzabrezo. Con tu ayuda, veo que no ha sido así.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 436 (LOCALE esES) ===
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
        436,
        'esES',
        'Excavación de Ferrolazo',
        'Habla con el Explorador Fellhew.',
        'El Prospectador Hierrofleco está dirigiendo una excavación de ruinas antiguas al este del lago. Su progreso ha sido lento últimamente, especialmente considerando todas las suministraciones que le hemos enviado.$B$BHierrofleco es un enano robusto y honesto que valora los resultados, lo cual me preocupa porque sospecho que hay fuerzas trabajando en su contra.$B$BDirígete a la Excavación de Hierrofleco y habla con Magmar Fuelesca. Él gestiona los detalles del sitio y sabrá el motivo del retraso.$B$BPara llegar al sitio de excavación, dirígete por el extremo sur del lago, luego dirígete hacia el este.',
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
        436,
        'esES',
        'Jern wants to know what the slowdown is, eh?$b$bIronband is putting together his latest progress report with details, but I can tell you this:$b$bIt\'s the Troggs!!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 437 (LOCALE esES) ===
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
        437,
        'esES',
        'Campos Muertos',
        'Mate los gnolls que ocultan cadáveres en los Campos Muertos.$B$BCuando aparezca Nightlash, mátala.$B$BTrae la Esencia de Nightlash a Alto Ejecutor Hadrec en el Sepulturio.',
        'Nuestros primeros informes de Silverpine muestran que los escondites del podrido tienen su base en una antigua granja al norte, Los Campos Muertos. Hemos enviado pequeñas incursiones contra ellos, pero cada vez son reforzados por la banshee Noctilanza, quien utiliza su magia para desbaratar nuestras fuerzas.$B$BQueremos que se destruya a Noctilanza.$B$BDirígete a los Campos Muertos y ataque a los escondites del podrido. Si no ves a Noctilanza, mata a los escondites del podrido hasta que aparezca, luego derrotala.$B$BSu esencia se convertirá en polvo. Trae ese polvo como prueba.',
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
        437,
        'esES',
        'Oí hablar de tu exitosa incursión contra las pieles podridas,$N, y esta esencia demuestra la muerte de Noctivela.$b$bLos Cargos han perdido terreno este día. Tu valor para los Olvidados se incrementa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 438 (LOCALE esES) ===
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
        438,
        'esES',
        'La Fierroputa',
        'Dirígete al Muelle Enfermo.$B$BBusca el motivo por el que los Cazadores de Alma están allí.',
        '$N, hemos descubierto un nuevo nido de la Horda: el Embarcadero Podrido. El embarcadero se encuentra al este del Sepulcro, y está custodiado por numerosas criaturas inmunes a la putrefacción y otros entes sin vida.$B$BDebemos averiguar el motivo por el que la Horda ha ocupado esa zona. Ve al Embarcadero Podrido e investiga las razones de su presencia allí.',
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
        438,
        'esES',
        'En este barco hay una pila de cuerpos envueltos. Y mirando hacia el este desde Lordamere Lake, se puede ver un muelle opuesto en Isla Fenris.$B$BEl destino de los cuerpos debe estar en Isla Fenris.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 439 (LOCALE esES) ===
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
        439,
        'esES',
        'Pistas de Cuero Oscuro',
        'Trae el Anillo de Deliah a Alto Ejecutor Hadrec en la Sepultura.',
        'Entre los cadáveres asomaba una mano, desnuda. Era la mano de una mujer, marcada por la peste pero relativamente fresca.$B$BEn la mano había un anillo. Al quitárselo y examinarlo, se podía ver grabado:$B$B"Para Deliah"',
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
        439,
        'esES',
        'Dices que este anillo lo llevaba una mujer recientemente asesinada.$B$BEl único lugar cercano donde podrían encontrar un cuerpo así sería en los fosos comunes de Tirisfal. Los Gnolls Pielpodrida deben estar llevando esos cadáveres a la Isla Fenris!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 440 (LOCALE esES) ===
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
        440,
        'esES',
        'Anillo Grabado',
        'Trae el Anillo de Deliah a la Magistrada Sevren en Brill.',
        'Si quieres encontrar al marido o amado que le dio a Deliah su anillo... entonces habla con el Magistrado Sevren en Brill. Él debería tener registros de las últimas muertes, y, con un poco de suerte, puede descubrir quién es Deliah.$B$BPero no esperes demasiado. Quienquiera que le diera el anillo probablemente ya esté muerto. O si está inmortal, probablemente ya no se preocupe por Deliah.',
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
        440,
        'esES',
        'A Deliah sí vivía en Brill no hace mucho tiempo. Fue enterrada en el foso común, pero si lo que dices es cierto, entonces los Gnolls de Piel Putrefacta deben haber robado su cuerpo y llevárselo al Bosque Plata.$b$bLos Piel Putrefacta, como todos los Cazadores de Almas, deben ser destruidos. Confío en que estás tomando medidas para que eso ocurra.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 441 (LOCALE esES) ===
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
        441,
        'esES',
        'Ralegh y la Subciudad',
        'Trae el Anillo de Deliah a Raleigh.',
        'Deliah tenía un marido, Raleigh, que ahora reside en la Subciudad. Si la Deliah que vivía en Brill fue quien poseyó este anillo, entonces Raleigh lo sabrá.$B$BRaleigh se encuentra en el Cuarto del Comercio de la Subciudad.',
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
        441,
        'esES',
        'Sí, este anillo era de mi esposa. Su destino fue el de todos aquellos que no logran soportar estos tiempos duros. No siento nada por su muerte, ni por la historia que me cuentas sobre su cuerpo desaparecido.$b$bEstos sentimientos hace mucho tiempo se han enfriado en mí. Pero el deseo aún arde en mi corazón muerto,$N.$b$bDeseo de venganza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 442 (LOCALE esES) ===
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
        442,
        'esES',
        'Asalto a la Isla Fenris',
        'Trae la Cabeza de Thule al Alto Ejecutor Hadrec en el Sepulturio.',
        'Ahora es el momento de atacar el lugar de fortaleza del Cazadores de Almas en Pinewood: Isla Fenris.$B$BDebéis volver a la isla y destruir a Thule Pluma Negra. Quiero su cabeza!$B$BEsta misión es tan peligrosa como vital,$N. No podéis fallar.',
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
        442,
        'esES',
        'La muerte de Thule Ravenclaw no fue un evento menor,$N. Renferrel me dice que las energías liberadas cuando destruiste a Thule se sintieron incluso en el Sepulcro.$b$bTu acción resuena entre los Forsaken. Tu valor para nosotros aumenta.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 443 (LOCALE esES) ===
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
        443,
        'esES',
        'Líquido de Piel Putrefacta',
        'Trae 8 botellas de ichor de piel podrida a la apotecaria Renferrel en el Sepulcro.',
        'Antes de lanzar una embestida sobre la Isla Fenris, debemos determinar quién está detrás del podrido manto de las gnomorros. Nuestras apotecarias creen que su origen radica en el extraño líquido que fluye por sus cuerpos.$B$BDirígete a la Isla Fenris, al este del Puente Ruinoso, y recoge el podrido manto de las gnomorros. Llévalo a Apotecaria Renferrel, estacionada fuera del Sepulcro.',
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
        443,
        'esES',
        'Muy bien. Este ichor nos ayudará a comprender la naturaleza del podrido que ocultan, y puede mostrarnos su debilidad...$b$b...si es que tienen una.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 444 (LOCALE esES) ===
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
        444,
        'esES',
        'Orígenes de Cuero Oscuro',
        'Trae el Muestra Icera a Bethor Hieloiso en la Subciudad.',
        'He reducido el ichor que me trajiste y lo he separado en sus componentes básicos. Mis hallazgos no son concluyentes, pero he determinado que se utilizaron magias de hereje y necrománticas en la creación del ichor.$B$BMientras sigo estudiando el ichor, quiero que tomes una muestra para Bethor Hielo Firme en la Subciudad. Bethor no es un farmacéutico, pero su conocimiento de las magias podría ayudar a desentrañar el misterio del podrido que oculta.$B$BVe. Encontrarás a Bethor en la Callejuela Mágica de la Subciudad.',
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
        444,
        'esES',
        'Esta sustancia está teñida con hechizos poderosos, algunos de los cuales no había visto durante mucho, mucho tiempo...$b$bUn momento -- debo invocar un encantamiento de profecía...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 445 (LOCALE esES) ===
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
        445,
        'esES',
        'Entrega a la Selva Pielde plata',
        'Lleva los hallazgos del apotecario Johaan al apotecario Renferrel en la Selva Plata.',
        'El tiempo es un lujo que no se nos concede a aquellos de nosotros que estamos bajo la empleación de Lady Sylvanas. Seguramente ya lo sabes.$b$bComo miembro de la Sociedad Real de Apotecarios, es mi deber compartir mis conocimientos con mis colegas para que nuestros esfuerzos conjuntos puedan algún día proporcionar a La Oscura Señora el Nuevo Enfermedad que tan desesperadamente desea.$b$bLleva estos hallazgos al apotekario Renferrel, quien está estacionado en El Sepulcro en Bosque Plata. Sigue las carreteras hacia el sur desde Brill. Desde la Subciudad dirígete hacia el suroeste.',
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
        445,
        'esES',
        'Ah, how good of Apothecary Johaan to send his research. With so many new developments here in Silverpine, I nearly forgot about the findings coming out of Lordaeron and Tirisfal Glades. Which reminds me, I need to get those samples off to the Necropolis soon.$b$bBut you must excuse my rambling. Extend your stay in Silverpine, $N. We could use an able bodied $c like you around here.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 446 (LOCALE esES) ===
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
        446,
        'esES',
        'Thule Cieloraven',
        'Trae el Parche de Bethor al Apotecario Renferrel en la Sepultura de Pinzón Plata.',
        'Este Ichor fue elaborado por un antiguo colega mío: Thule Pluma Ravena. Era un joven y prometedor hechicero antes de la gran guerra, pero cuando el Rey Hielo subió al poder, traicionó a sus hermanos y se alió con la Peste.$B$BNo sabía que aún viviera ni que lidera las Roturas Cuernas en sus incursiones contra nosotros!$B$BConozco muchos de sus hechizos y puedo ayudarte a preparar una poción para contrarrestarlos. Devuélveme este rollo a la Apotecaria Renferrel. Tiene las invocaciones necesarias para la poción.',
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
        446,
        'esES',
        'Este rollo está teñido de magia poderosa. Nunca he utilizado semejantes fuerzas en una poción... será un mixturo potente, y debería servirte bien si atacas a Thule en su fortaleza en la Isla Fenris.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 447 (LOCALE esES) ===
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
        447,
        'esES',
        'Una Receta Para la Muerte',
        'Recoge 6 Corazones Oscuribar y 6 muestras de Sangre Zumbante y úsalas para que las reciba la Maestra Farmacista Faranell en la Subciudad.',
        'Los números de Arthas son abrumadores. Pero con una Nueva Plaga podríamos extirpar a la vez al Ejército del PLAGIOCIDIO y a la infestación humana para siempre.$b$bMis estudios han demostrado que la sangre de araña combinada con un tóxico extraído del corazón de un oso curtido resulta en una elixir letal. Recoge muestras de las arañas en la Oscuridad Arácnida, al noroccidente, y de los osos que vagan por Bosque Plataespina. Entrega los reactivos a Maestro Apotecario Faranell de la Sociedad Real de Apóteca en el Suburbio.',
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
        447,
        'esES',
        'Cómo bien de Apotecario Renferrel que te envíe a mí,$N. Estas muestras sin duda resultarán útiles para la causa. Inmediatamente comenzaré a estudiar sus propiedades tóxicas y contaminables.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 448 (LOCALE esES) ===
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
        448,
        'esES',
        'Informa a Hadrec',
        'Informa a la Alta Ejecutora Hadrec en el Sepulturio.',
        'Antes de lanzarte a una ofensiva en la Isla Fenris, informa al Alto Ejecutor Hadrec. Él podría tener información adicional o equipamiento que necesitarás.',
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
        448,
        'esES',
        'Si lo que dice Bethor es cierto, entonces Thule Cenicienta es una fuerza con la que debemos hacer frente y cuanto antes mejor.$b$bPara ayudarte en esta tarea, puedes tomar algo de nuestro arsenal aquí...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 449 (LOCALE esES) ===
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
        449,
        'esES',
        'Informe de los Asesinos de Muerte',
        'Entrega el Informe del Acuchillador Muerto al Alto Ejecutor Hadrec en la Sepultura.',
        'Aunque las heridas de Quinn están sanando, quiero entregar nuestro informe al Alto Ejecutor Hadrec lo antes posible. Contiene información crucial para el dominio de los Perdidos del Bosque Plateado.',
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
        449,
        'esES',
        'No había previsto el nivel de presencia del Escuálido que hemos visto en la Selva Pinosilver, ni las dificultades que nuestras Deathstalker han tenido en sus esfuerzos de vigilancia.$b$bTu ayuda a nuestras Deathstalker fue invaluable,$N. Y te felicitarán.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 450 (LOCALE esES) ===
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
        450,
        'esES',
        'Una Receta Para la Muerte',
        'Recoge el diario del Apotecario Berard en el Pueblodehogueras y ñóteselo al Apotecario Renferrel en la Sepultura.',
        'Puedes ser de mayor servicio para la Sociedad Real de Farmacéuticos,$N.$b$bCuando Arugal lanzó su maldita magia sobre el bosque, condenó a uno de nuestros miembros más prometedores, el farmacéutico Berard. Ahora es un sirviente sin sentido de Arugal y para nosotros Berard ya no es útil. Pero sus hallazgos podrían resultar valiosos. Estaba estudiando una antigua plaga que exterminó toda la vida acuática en el Lago Lordamere hace mucho tiempo.$b$bRecoge el Diario de Berard en su estudio en la Taberna del Bosque del Hacha y ñúeselo a farmacéutico Renferrel.',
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
        450,
        'esES',
        'El diario del apotecario Berard! ¡Eres bastante valiente,$N. Ahora veremos qué era lo que Berard hacía antes de volverse loco...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 451 (LOCALE esES) ===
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
        451,
        'esES',
        'Una Receta Para la Muerte',
        'Trae 6 muestras de musgo Acuaguión, 6 muestras de musgo Escurridizo del Lago y un Tumor endurecido al Maestro Apotecario Faranell en la Subciudad.',
        'Según el Diario de Berard, la musgo que crece en el Lago Skulkers y Creepers podría resultar útil para nuestra misión de elaborar una nueva plaga. Esas bestias habitan en las islas del Lago Lordamere al este.$b$bAdemás, menciona un tumor endurecido muy raro que descubrió en un murloc Vile Fin. Parece ser que el tumor es tan raro que Berard solo consiguió obtener uno.$b$bRecolecta muestras del musgo así como también el raro tumor endurecido y úsalas para presentárselas al Maestro Apotecario Faranell en la Subciudad.',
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
        451,
        'esES',
        'Un golpe para la Sociedad de Apotecarios Reales al perder a Berard. Pero gracias a tu trabajo duro y a las investigaciones diligentes del Apotecario Renferrel, los estudios de Berard seguirán siendo útiles en la causa de La Señora Oscura.$b$bEstamos al borde de algo grande aquí,$N. Si no fueras tan hábil en el arte del combate, intentaría reclutarte para formar parte de la Sociedad.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 452 (LOCALE esES) ===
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
        452,
        'esES',
        'Emboscada en Bosque del Halcón Rojo',
        'Ayuda a Deathstalker Faerleia matar al Consejo de Paloardilla.',
        'Llegaste justo a tiempo,$N.$b$bEl Consejo de Hiedra del Fuego volverá en cualquier momento. Arugal tiene otros asuntos que atender en el castillo. Utiliza al Consejo como simples marionetas para mantener bajo control a los sirvientes sin pensamiento de Hiedra del Fuego. Pero creo que, sin la guía del Consejo de Hiedra del Fuego, los hijos de Arugal se volverán contra su amo.$b$bNo puedo hacerlo todo sola. Necesito tu ayuda. Juntos podemos devastar el Consejo por Lady Sylvanas.',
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
        452,
        'esES',
        'Luchaste como un verdadero discípulo de la Oscura Señora,$N. Con el consejo muerto, quizás podamos ganar el control de este pueblo una y para siempre y expulsar a Arugal del Fuerte Diente de Sombras. ¡Te saludo!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 453 (LOCALE esES) ===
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
        453,
        'esES',
        'Encontrando la Silueta Sombría',
        'Encuentra la Figura Sombría. Tus pistas:$B$BNo es nativo de Villadorada.$B$BEs una persona nerviosa y agitada.$B$BSe alejó de Villadorada y se dirigió hacia el oeste.',
        'Buena suerte,$N. Espero que encuentres al chaps y espero que esté vivo.$B$BSi ha abandonado la seguridad de Villadorada, entonces podría ser presa para las bestias del salvaje.',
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
        453,
        'esES',
        '<Temblo suspira...>$B$BSí, soy el autor de ese libro. ¿Por fin me encontraste,eh?$B$BBueno, si lees aquel diario...entonces solo conoces la mitad de la historia!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 454 (LOCALE esES) ===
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
        454,
        'esES',
        'Tras el emboscada',
        'Habla con Miran.',
        'Hacíamos el traslado de las barriles con pólvora ida y vuelta antes... ahora tenemos que dividir la labor. Miran se encargará de las barriles y yo vigilaré las demás.$b$bNo me siento seguro dejando a Miran hacer el resto del envío solo. Cuando esté listo para partir, perhaps you could acompañarlo en su próximo viaje?',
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
        454,
        'esES',
        'Hola,$c.$b$bTe llevarás a cabo hasta el sitio de excavación, ¿verdad? Eso es bueno... Después de Saean y sus compinches, quién sabe qué más podrían tener los Hierros Oscuros entre manos?$b$bDe todos modos, solo quiero hacer algunas comprobaciones finales. Habla conmigo cuando estés listo para ir.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 455 (LOCALE esES) ===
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
        455,
        'esES',
        'El Guantelete de las Algas',
        'Navega por Dun Algaz.$B$BMate 8 Esclavos Dragónvasto y 6 Subordinados Dragónvasto.$B$BDirígete a Valstag Mandarroc en Puerto Menetil.',
        'Los orcos del clan Dragonmaw tienen un refugio en las Tierras Húmedas. Y ahora han expandido hasta Dun Algaz! No podemos permitir que mantengan su presencia aquí o Loch Modan quedará aislado de la Bahía Menethil, nuestro puerto y fortaleza en las Tierras Húmedas.$B$BAbre camino hacia Dun Algaz para llegar a las Tierras Húmedas más allá, e mata algunos orcos por si acaso! Informa a Valstag Mandíbula de Hierro en la Bahía Menethil.$B$BMenethil está tras Dun Algaz, luego al norte por el camino, y luego hacia el oeste en la bifurcación.$B$BContamos contigo,$N. No falles.',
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
        455,
        'esES',
        'Tu informe está lleno de malas noticias!$b$bVeo que los Dragonmaws están realizando un movimiento fuerte hacia las Crestagrana. Normalmente, los Dragonmaws solo se esconden en las colinas. Lo que los hizo surcar hacia las Crestagrana sigue siendo un misterio...$b$bGracias,$N. Y probablemente necesitaremos tu ayuda para enfrentarnos a estos orcos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 456 (LOCALE esES) ===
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
        456,
        'esES',
        'El Equilibrio de la Naturaleza',
        'Mate 4 Jóvenes Nochesabinas y 4 Jóvenes Javalinas Cardo, y devuelve el informe al Conservador Ilthalaine.',
        'Saludos,$N. Soy Conservadora Ilthalaine. Mi propósito en Sombrasabla es asegurarme de que se mantenga el equilibrio natural.$b$bLas lluvias primaverales fueron particularmente intensas este año, causando que algunas bestias del bosque florecieran mientras otras sufrían.$b$bDesafortunadamente, las poblaciones de guepardos sombra y jabalí cardo crecieron demasiado. Sombrasabla solo puede producir tanto alimento para las bestias como es posible. Viaja en busca, joven$c, y disminuye la población de jabalíes y guepardos para que se preserven los armoniosos equilibrios de la naturaleza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (456, 'esES', 'Tu servicio ha sido bueno,$N.', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 457 (LOCALE esES) ===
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
        457,
        'esES',
        'El Equilibrio de la Naturaleza',
        'Ilthalaine el Conservador necesita que mates 5 Leones Nocturnos Desaliñados y 5 Javalíes Cardenales.',
        'Amenizar la población más joven de criaturas aquí en Sombrasabla fue un buen comienzo,$N, pero aún queda trabajo por hacer.$b$bLos recursos del bosque se agotarán demasiado rápido si el problema no es abordado. Matar las bestias salvajes es un mal necesario para el bien de todos los que comparten la tierra. Adelante al bosque y mátale a los zorros nocturnos desaliñados y jabalíes cardos en nombre del equilibrio.',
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
        457,
        'esES',
        'You have proven your dedication to nature well, $N. A young $c like yourself has a promising future.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 458 (LOCALE esES) ===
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
        458,
        'esES',
        'El Protegido del Bosque',
        'Busca la druida conocida como Tarindrella.',
        '¡Gracias a los cielos que estás aquí,$c. Extrañas noticias me han llegado por medio de las susurros de los espíritus del bosque.$b$bLa protectora misteriosa del bosque, Tarindrella, ha regresado a Sombrasabla. La presencia de la dryad no se había sentido en los bosques de Kalimdor durante años. Algo ciertamente está mal si ha viajado de vuelta a este territorio.$b$bBusca a Tarindrella y averigua qué asuntos atiende en nuestro claro. Uno de los Sentinels informó haberla visto al suroeste de Aldrassil.',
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
        458,
        'esES',
        'Veo que me has encontrado, joven$R. Melithar es un druida sabio en quien ha confiado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 459 (LOCALE esES) ===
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
        459,
        'esES',
        'El Protegido del Bosque',
        'Recoge 8 musgo felino y ñóigíralos a Tarindrella.',
        'Algo malvado se está gestando en los bosques de Teldrassil. Mira las colinas donde solían vivir los pacíficos furbolgs. Han abandonado sus hogares y están agrupándose bajo el nombre del tribu Gnarlpine.$b$bSolo la corrupción de la maleza Fel Perversa podría causar tal transformación. Los grells y las grellkin han infestado el área y amenazan a los residentes de Bosque Sombrio.$b$bEnfrenta a estos grells y grellkin,$N, y ve si realmente están atrapados bajo el hechizo de la maleza Fel Perversa.',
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
        459,
        'esES',
        'Tu servicio a los seres de Sombrasabla es digno de recompensa,$N.$b$bSin embargo, confirmaste mis temores. Si los grells se han corrompido por la Hiedra Fétida, solo podemos imaginar lo que ha sucedido con el tribu de furbolgs Gnarlpine que una vez vivía aquí.$b$bSi te encuentras en Dolanaar, capaz$c, busca al druida conocedor, Athridas Bearmantle. Comparte nuestra preocupación por el bienestar del bosque.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 460 (LOCALE esES) ===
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
        460,
        'esES',
        'En piezas',
        'Trae la cabeza de Alaric a su tumba.',
        'No te ves como un rottodo. Bueno. Me había perdido la esperanza...$B$BMe llamo Alaric, y fui una vez el sirviente y guardián corporal de Thule. Él usó su magia para "protegerme" del Enfermedad de la Descomposición, pero en lugar de eso, mi hechizo me dio un no-muerto desde el que no puedo escapar. Y después de crear los gnolls malditos rottodos, Thule me decapitó... y me entregó la cabeza a los gnolls como juguete!$B$BPor favor, llevadme a mi cuerpo. Creo que enterraron mi cuerpo aquí en la Fortaleza Fenris, cerca de las cuadras, en un foso sin marca.',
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
        460,
        'esES',
        'Gracias,$N. Había temido que los Gnoles destruyeron mi cuerpo. Es bueno saber que no lo hicieron.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 461 (LOCALE esES) ===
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
        461,
        'esES',
        'La Escondida Nicho',
        'Lleva a Alaric al nicho oculto.',
        'Conozco un nicho oculto dentro del castillo que alberga un objeto preciado para Thule y sus antiguos colegas. También allí hay algo que podrías encontrar útil. ¡Ve conmigo!$B$BEl nicho está en la torre suroccidental del castillo, detrás de una estantería llena de polvo.$B$BToma mi cuerpo, pero deja mis botas. Nunca me han quedado bien...',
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
        461,
        'esES',
        'Allí estamos, está abierto. Déjame aquí. Pasé los mejores días de mi vida en este castillo, y la idea de descansar entre sus muros me da consuelo.$b$bCierra bien el nicho - no quiero que esos Cueros Putrefactos me encuentren.$b$bOh, y toma esto. Lo has ganado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 462 (LOCALE esES) ===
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
        462,
        'esES',
        '<SIN USAR>',
        'Mate a Maruk Escamasdebruma$B$BInforma a Valstag Mandarroc en el Puerto de Menetihil.',
        'Otros que tú, enviamos dos escogues por las Algañas. Solo uno regresó. Éste es lo que descubrió:$B$BLos Colmillos de Dragón enviaron a uno de sus Tenientes, Maruk Escamasdraco, para organizar un grupo de orcos en las Algañas y cortar el camino terrestre hacia el Puerto Menethil!$B$BTenemos que detener esto ahora. Elimina a Maruk y luego informa al Coronel Hierroscizador Valstag en el Puerto Menethil.$B$BMaruk tiene su cuartel general en una pequeña cueva, al otro lado de un estanque entre los túneles número dos y tres de las Algañas. Menethil está más allá de las Algañas, luego hacia el oeste por la carretera.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 463 (LOCALE esES) ===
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
        463,
        'esES',
        'El Guardian Verde',
        'Encuentra el Guardian Verde.',
        '¿Has oído hablar del Guardián Verde? ¿No es que estés buscándolo, ¿verdad? Bueno, digamos que estás loco si es así, pero quién soy yo para impedirle a un tonto su$ghis:her;muerte?$B$BSi buscas ese monstruo, entonces he oído que está en la marisma, al este de la carretera donde se bifurca hacia Dun Modr. Se esconde allí entre los cocodrilos... y peores criaturas!$B$BY deja tu dinero aquí. No lo necesitarás donde vayas... y no quieres estropear el diente viejo de Greenie con tus monedas cuando te muerda por la mitad, ¿verdad?',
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
        463,
        'esES',
        'Las raíces y las ortigas te hablan bien, pequeño. Aunque tengo muchos nombres, solo respondo a pocos. Pero puedes llamarme Rethiel.$B$BY debes prestar atención...porque estos terrenos lloran heridas infectadas, y te encargaría de curarlas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 464 (LOCALE esES) ===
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
        464,
        'esES',
        'Banderas de Guerra',
        'Trae 8 Banderas de Guerra Dragomu al Capitán Gryan Stoutmantle.',
        'El clan orco Dragonmaw casi fue destruido al final de la Segunda Guerra, después de perder el control de sus dragones rojos. Los dragones no estaban muy contentos con sus antiguos dueños y cazaron ferozmente a los Dragonmaws. Lo que quedaba huyó de Grim Batol hacia las Montañas al este de la Excavación de Whelgar.$B$BAhora han ganado fuerza, y tienen un campamento nordeste de Menethil.$B$BQueremos que ataquen ese campamento. Reúnan y traigan sus banderas de guerra como prueba.',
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
        464,
        'esES',
        'Bien luchado,$N. Los Dragonmaws no representan la misma amenaza que en el pasado cuando tenían dragones, pero siguen siendo oponentes ferozmente valientes.$b$bLos Dragonmaws están liderados por Nek\'rosh, hijo de Nekros, quien fue anteriormente el jefe de los Dragonmaws hace muchos años. Nekros usó magia poderosa para domar a las Dragones Rojas, pero cuando esa magia falló... los dragones no estuvieron contentos.$b$bNekros fue asesinado y su hijo ha jurado venganza contra los dragones que mataron a su padre.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 465 (LOCALE esES) ===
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
        465,
        'esES',
        'Gambito de Nek\'rós\'h',
        'Destruye los catapúltas de la Joroba Dragón.',
        'Mientras luchabas contra los Dragónprofundos, descubrimos más de sus planes.$B$BNek\'rosh ha construido catapultas y planea asediar a Menethil!  Y con la batalla en Dun Algaz, estamos efectivamente bloqueados para refuerzos!$B$BNecesitas eliminar esas catapultas. Están en el campamento de los Dragónprofundos.$B$BAquí, toma este fósforo. Lucha tu camino hasta las catapultas y enciéndalas con el fósforo.$B$BY después de eso, encuentra a Nek\'rosh y mátalo. Necesitamos cortarle la cabeza...a esta bestia Dragónprofunda.',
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
        465,
        'esES',
        'Colocas un poco del fósforo en la catapulta, luego le das una chispa.$B$BLlamada erupta y se extiende rápidamente!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 466 (LOCALE esES) ===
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
        466,
        'esES',
        'Busca Incendicite',
        'Trae 6 cargas de Cobreincendiario a Piloto Piedrasarmada en Dun Morog.',
        'Oí que se ha encontrado una rareza mineral llamada incendicita en los Pantanos, en una cueva al noroeste de la Puerta Algaz. La incendicita es un material volátil y difícil de usar sin arriesgarte a explotar, pero estoy seguro de que si se funde de la manera correcta, podría hacer proyectiles para cañones con un poderío impresionante!$B$BTraéme el mineral incendicita y encontraré a alguien valiente lo suficiente como para experimentar con él.$B$BOh, y para extraer ese mineral de una veina, necesitarás habilidad en minado. Si no la tienes, entonces ... trae un amigo que sí tenga esa habilidad a esa cueva!',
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
        466,
        'esES',
        'Obtuviste el mineral! Muy bien hecho,$N! Lo llevaré a alguien para que trabaje con él inmediatamente. Espero que no se explote!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 467 (LOCALE esES) ===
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
        467,
        'esES',
        'La búsqueda de Stonegear',
        'Habla con el Piloto Stonegear.',
        'Pilot Stonegear ama su maquinaria de asedio, como debe hacerlo todo piloto! Y siempre está ansioso por encontrar nuevas formas de mejorar el cañón de su tanque!$B$BHabía oído rumores sobre una rara mina y busca a alguien que la busque para él. Si tus botas empiezan a picarte, dirígete entonces al Almacén de Hierrengras en Dun Morogh y ve lo que quiere Stonegear.',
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
        467,
        'esES',
        'HOLA$N. Estás aquí por la misión que tengo para ti, ¿verdad? Es bueno verte a un joven$Rcomo tú, cuya sangre late al ritmo de la aventura!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 468 (LOCALE esES) ===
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
        468,
        'esES',
        'Informa a Montañero Rockgar',
        'Habla con el montañero Rockgar.',
        'Montañero Rockgar está buscando voluntarios para una misión por Dun Algaz y hacia los Pantanos.$B$BSi quieres mojar tus botas en ese condado húmedo del norte, entonces habla con Rockgar en Dun Algaz. Dun Algaz se encuentra al norte por la carretera, más allá de la torre de guardia.',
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
        468,
        'esES',
        '¡Hola,$c! ¿Has venido para la misión de reconocimiento, verdad? Muy bien!$b$bEspero que tu equipo esté en buen estado, porque esta misión de "reconocimiento" se ha convertido en algo más desordenado...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 469 (LOCALE esES) ===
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
        469,
        'esES',
        'Entrega diaria',
        'Entrega el Paquete de Pieles de Cocodrilogre a James Halloran, el curtidor, en Puerto Menethil.',
        'Saludos, viajero!$b$bNo supondrías que podrías estar encaminándote hacia Menethil, ¿verdad? Si no es así, te recomendaría que parasen allí; es un buen lugar para comprar mercancías y hasta echar una cerveza y relajarse.$b$bAhora bien, si por casualidad estás encaminándote en esa dirección, no supondrías que te importaría entregar este paquete de pieles de crocolisco a James Halloran, el curtidor, ¿verdad?$b$bLo haría yo mismo, pero mi mujer ha estado bastante de mal humor últimamente y me gustaría postergar enfrentarme con ella lo más posible.',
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
        469,
        'esES',
        'Hm, esto es de Einar, ¿verdad? No ha entregado sus pieles personalmente en casi una semana. Sin duda será por algún problema con la esposa$b$b. Quizás mi propia esposa podría hablar con Sida alguna vez...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 470 (LOCALE esES) ===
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
        470,
        'esES',
        'Excavando en la Mielge',
        'Uno de los viscosos en la Tumba de Barba de Hierro tiene el bolsillo de Sida, Índice: recupéralo y devuélvelo a ella en el Puerto de Menetihyl.',
        'En mi visita semanal a la Tumba de Barba Hierro fui atacado por viscosas oozes horribles! Naturalmente, me puse muy nervioso.$b$bLancé mi mochila contra una, pero no hizo nada! La ooze simplemente se la tragó... Afortunadamente, eso me dio tiempo para zafarme.$b$bLa mala noticia es que realmente necesito recuperar el contenido de mi mochila!$b$bNo sé contra cuál ooze lancé mi mochila; todos parecían iguales! La Tumba de Barba Hierro está al nordeste, cerca de Dun Modr. Muchas gracias!',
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
        470,
        'esES',
        'Oh, gracias,$N! Temía que hubiera quedado perdido para siempre!$B$B<Ella vacía rápidamente el contenido del bolsillo cubierto de muco en el suelo antes de recogerlo.>$B$BMmm, ya no me sirve mucho esto, pero si lo lavas seguro que podrías hacer buen uso de él.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 471 (LOCALE esES) ===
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
        471,
        'esES',
        'Tareas del Aprendiz',
        'Recoge 6 pieles de Crocolisco Gigante y ñóñi las lleva a James Halloran en Puerto Menethil.',
        'Envié a mi aprendiz a las marismas a desollar algunos de nuestros famosos cocodrilos gigantes de los Pantanos Húmedos. Cuando no regresó, fui a buscarlo... Digamos que no fue un espectáculo agradable.$b$bLa partera dice que puede sobrevivir, pero por ahora aún necesito mis pieles!$b$b...Si quieres matar a unos cuantos más de esos brutos, no estaría en contra, después de lo que hicieron. Encontrarás a los cocodrilos al norte costeando, más allá de las chozas de los murlocs.',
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
        471,
        'esES',
        'Hmm... ¿No te interesaría convertirte en mi aprendiz?$b$bJajaja! No, solo bromeaba. Tienes mucho tooo para eso, por una cosa. Además - teniendo en cuenta tu aspecto - parece que tienes otros propósitos en la vida. Sin embargo, estas pieles son de primera calidad y podré ponerlas a buen uso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 472 (LOCALE esES) ===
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
        472,
        'esES',
        'Caída de Dun Modr',
        'Busca Largo Rape en las afueras de Dun Modr.',
        'Dun Modr ha caído en manos de los Enanos Hierro Oscuro!$b$bMis heridas son graves,$c. La mayor parte del regimiento fue matada! Los malhechores Hierro Oscuro nos atacaron antes de que pudieramos reagruparnos tras el emboscada en el Puente Thandol.$b$bNuestro líder, Larga Rapezuela, sonó la corneta para retirada. Al salir de la ciudad fui golpeado por un hacha errante en la espalda. Todo se oscureció.$b$bMe desperté aquí en Menethil pero temo por mis compañeros soldados. Aún brilla mi esperanza. Quizás Larga Rapezuela aún esté vivo! Ve si puedes encontrarlo cerca de Dun Modr,$r!',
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
        472,
        'esES',
        '¿Qué valiente$cenvía noticias desde Menethil? Ah$N, así te llaman.$b$bTraes esperanza a una situación desesperada. Es noticia buena en verdad que el joven Harlo sobrevivió. Mientras huía, recibió un grave herido. Solo tuvimos poco tiempo para enviarle sobre la espalda del único caballo superviviente con el regimiento.$b$bPero ahora enfrentamos una situación peligrosa. Dun Modr ha caído y somos solo una sombra del gran regimiento que alguna vez fuimos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 473 (LOCALE esES) ===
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
        473,
        'esES',
        'Informa al Capitán Gryan Stoutmantle',
        'Habla con el Capitán Gryan Stoutmantle.',
        '$N. El clan orco Dragonmaw está demostrando su fuerza no solo en las algas. El capitán Gryan Stoutfist ha solicitado hablar con aquellos dispuestos a ofrecer ayuda contra estos orcos. Él se encuentra dentro del castillo, en la sala de guerra.',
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
        473,
        'esES',
        '$N. Valstag me informó sobre tu éxito pasado con los Orcos Dragonmaw en Dun Algaz. Eres un$Rde valor.$b$bY tengo una misión para ti.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 474 (LOCALE esES) ===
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
        474,
        'esES',
        'Derrotar a Nek\'rosh',
        'Mate al Jefe Nek\'rosh$B$BTrae la Cabeza de Nek\'rosh al Capitán Gristorcido.',
        'Ahora que las catapúltas han sido destruidas, encuentra y mata a Jefe Nek\'rosh.',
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
        474,
        'esES',
        'Stoutlamente hecho,$N. Has dado un golpe decisivo al clan orco Dragonmaw. Puede que nunca se recupere. Y la destrucción de aquellos catapuzas ha hecho que el Puerto Menethil sea seguro.$B$BEres un$Rde mérito, y el reino de Forjaferro premia a quienes sirven bien al reino.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 475 (LOCALE esES) ===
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
        475,
        'esES',
        'Una brisa perturbadora',
        'Busca a Gaerolas Talvethren en el Pueblo Briseestrellas.$B',
        'Un viento preocupante sopla por el bosque.$b$bGaerolas Talvethren sirve como Gran Vigía para los Druidas de la Garra que hibernan en las Catacumbas Ban\'ethil. Su deber como protector elegido de los Durmientes es garantizar su seguridad para cumplir con su pacto con Ysera.$b$bPero el mensaje de Gaerolas ahora está retrasado y me siento nervioso. Viaja hacia el Poblado Brisaestrella y trae un informe de Gaerolas para que pueda aliviar mis preocupaciones, sabiendo que mi hermanos en la penumbra duermen a salvo.',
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
        475,
        'esES',
        '¡Gracias a los espíritus del bosque por estar aquí! Sabía que Athridas sentiría la amenaza y enviaría ayuda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 476 (LOCALE esES) ===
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
        476,
        'esES',
        'Corrupción de Narcoquina',
        'Vuelve a Athridas Mantigrama en Dolanaar.',
        'La tribu de Gnarlpine ha sido corrompida!$b$bLos once pacíficos furbolg han cambiado y se han vuelto enemigos de los protectores del bosque. Me atacaron cuando salía hacia el Refugio Ban\'ethil, y continuaron saqueando al Poblado Briseestrella. Ursal el Martillón, su jefe, está utilizando las poderosas fuerzas maléficas de la Hiedra Putrefacta para hacerlos locos.$b$bEstoy demasiado herido como para regresar a Athridas y traerle esta noticia grave. La tarea te corresponde a ti, joven$c. Solo podemos esperar que los Gnarlpine desequilibrados no hayan llegado aún al Ban\'ethil!',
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
        476,
        'esES',
        '¡Por las estrellas! Esto es realmente perturbador en verdad!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 477 (LOCALE esES) ===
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
        477,
        'esES',
        'Cruceros Fronterizos',
        'Recoge el contenido de una de las cajas de los duendes azules de Dalahar. Encontrarás aldea Llamariscos al sur.',
        'Como sabrás, la ciudad de Cervecería de Ámbar sigue siendo una fuente de oposición humana, principalmente gracias al apoyo que reciben de los hechiceros de Dalaran.$b$bNo sé qué plan tienen, pero su interés en un pueblo como Cervecería de Ámbar indica que debe tener alguna importancia mayor.$b$bHan estado enviando cajas a raudales desde las Colinas de Hiedra. Muchos de esos suministros terminan en un pequeño campamento al norte del Bosque de Hoguera. Recupera el contenido de una caja y devuélvemelo.',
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
        477,
        'esES',
        '<Sacando el tapón del cajón, encuentras una variedad de objetos cuidadosamente empaquetados. En la parte superior del cajón descubres un paquete de mapas amarillentos con el paso del tiempo que parecen representar la Selva Pinosilver y otras partes del oeste de Lordaeron.$b$bBajo los mapas hay una colgante mágico de aspecto misterioso.>',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 478 (LOCALE esES) ===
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
        478,
        'esES',
        'Mapas y Runas',
        'Trae el extraño collaríndulo al Sacerdote Sombras Allister en la Sepultura.',
        '<Te quitas rápidamente el collar del cajón y cierras el tapón.>',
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
        478,
        'esES',
        'Mapas y este... collar, hmm? Interesante.$b$bEs evidente que los hechiceros de Dalaran tienen algún propósito con Ambermill, pero aún así, su intención me es oculta.$b$bPosiblemente Dalar sepa algo sobre su uso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 479 (LOCALE esES) ===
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
        479,
        'esES',
        'Investigaciones Moldebronce',
        'Recoge 8 Pendientes de Dalahar para el Sacerdote Sombras Allister en la Sepultura.',
        'Dalar está intentando localizar la fuente del encantamiento de los magos. Por ahora, tendremos que retrasar su progreso de cualquier manera...$b$bLos conjuradores, hechiceros y protectores probablemente estén llevando las amuletos. Úsalos y recíbelos.$b$bDirígete por el camino principal hacia el sur y toma la rama oriental hasta Ambermill.',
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
        479,
        'esES',
        'Dalara ha encontrado que el tejido está bastante avanzado, a pesar del contratiempo.$b$bUn mago de gran poder guía la energía mágica. Debe detenerlo rápidamente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 480 (LOCALE esES) ===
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
        480,
        'esES',
        'El Tejedor',
        'Mate al arzamago de Dalahar, luego recupera su bastón para el Sacerdote Sombras Allister en la Cripta.',
        'Un arcanista de gran poder está supervisando la reactivación del nodo de energía ley. Con el progreso que han logrado, nuestra única esperanza para detenerlo es matándolo. Será difícil; sin duda, está protegido por muchos otros arcanistas y guardianes.$b$bDebes irte, y debes eliminarlo lo antes posible. Cuando esté muerto, recupera su varita para mí. Ve ahora.',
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
        480,
        'esES',
        'La magia de los hechiceros se disipa, y las energías ley se apagan en letargo. Tus esfuerzos han sido fructíferos,$N, y hemos infligido un golpe importante a nuestros enemigos, y a los arrogantes hechiceros de Dalaran.$b$bSin embargo, debemos mantener la vigilancia, sabiendo que esa fuente de energía se encuentra tan cerca... Se deben hacer planes para el futuro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 481 (LOCALE esES) ===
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
        481,
        'esES',
        'Análisis de Dalar',
        'Toma el collar inscrito con runas y Último Despierta al Anochecer hasta el Sepulcro.',
        'Da el collar a Dalar Hiloanochos, quizás él pueda iluminarnos sobre los planes de los magos.',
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
        481,
        'esES',
        'Interesante, más maniobras del Kirin Tor parece ser. Este es un artefacto poderoso. Se utilizaba frecuentemente por los poderosos hechiceros del Kirin Tor para canalizar energías mágicas.$b$bQue estén entregando tantos a Ambermill indica que deben estar llevando a cabo algún proyecto de magnitud.$b$bVeré si puedo romper sus escudos y determinar su intención.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 482 (LOCALE esES) ===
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
        482,
        'esES',
        'Intenciones de Dalaran',
        'Habla con el Sacerdote Sombras Allister en la Sepultura.',
        'Claro! ¿Cómo podría haberme olvidado?$b$bAmbermill fue uno de los sitios marcados por el Kirin Tor, ya que alberga un nodo energético ley dormido. Los magos deben estar planeando reactivar este nodo y utilizar sus energías para algún propósito mayor.$b$bNo podemos permitir que esto suceda...$b$bRequerirá una gran cantidad de poder activar las energías leys del área, podemos retrasarlos quitándoles los amuletos a los magos.$b$bTransmite esta información a Allister; él decidirá la acción a tomar.',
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
        482,
        'esES',
        'Malas noticias traes,$N. Si Dalar está correcto—y no tengo ninguna razón para creer lo contrario—we must move quickly.$b$bDebo conferir con él sobre nuestro plan de ataque. Pero por el momento tendremos que retrasar su progreso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 483 (LOCALE esES) ===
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
        483,
        'esES',
        'Los Relíquias del Despertar',
        'Recupera los Relíquias del Despertar y ñóndalas a Athridas Peloespino en Dolanaar.',
        'Los invasores de la Pinilla Gnarra estuvieron saqueando el Refugio Ban\'ethil a oeste.$b$bSi no ayudamos, los druidas que duermen serán atrapados en el Sueño Esmeralda para siempre, sin saber su destino. Los rituales de letargo delicados no pueden romperse sin las Reliquias del Despertar.$b$bViaja al Refugio y recupera la Talismán Garra de Cuervo, Pluma de Pico Negro, Esmeralda del Cielo y Runa de Nidal. Los druidas guardan estos en cofres sagrados. Devuélveme estos objetos y prepararé el ritual de despertar.',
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
        483,
        'esES',
        'Has logrado tu objetivo, joven$c! Muy bien hecho. Y justo a tiempo, por cierto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 484 (LOCALE esES) ===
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
        484,
        'esES',
        'Carnes de Joven Crocolaña',
        'Obtén 4 pieles de Joven Crocolisco para James Halloran en el Puerto Menéthil.',
        'Soy James Halloran, el tanner. Mis pieles de crocolisco curtidas son buscadas por todo el mundo; envíos que parten en barco hacia puertos de todos los continentes.$b$b¿Conociste a Einar? Él es uno de los cazadores que me trae las pieles de crocolisco.$b$bEstoy un poco corto con las pieles más suaves, que se obtienen de los crías de crocolisco.$b$bDado que estoy agotando mis existencias, te pagaré la mejor moneda por una pila de esas pieles. Puedes encontrar a los pequeños crocolisos en las marismas justo al exterior del pueblo.',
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
        484,
        'esES',
        'Buen trabajo que has hecho aquí,$N. La calidad de estas pieles es excelente. Tendré que incorporarlas al proceso de curación lo antes posible. Oh, pero antes de eso, hay otro trabajo que necesito hacer y creo que tú podrías encargarte de él.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 485 (LOCALE esES) ===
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
        485,
        'esES',
        'Encontrar OOX-09/HL!',
        'Dirígete al robot de retorno de Ogletrote en la cabecera del río en los Bosques Interiores, cerca de Rocallan.',
        'Has descubierto algún tipo de dispositivo extraño y ovalado hecho de metal. Al manipular uno de sus mandos, el huevo se anima, abriéndose en alguna especie de contraparate gnomés! Una voz proveniente del robot-huevito retumba a la vida.$B$B"Me llamo Oglethorpe Obnoticus y mi robot guía ha tenido un accidente! Te recompensaré por su recuperación; por favor, lleva este beacon al robot!"$B$B"Ahora he calculado las coordenadas del robot para ti; se estrelló cerca de la roca Skulk en el principio del río!"',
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
        485,
        'esES',
        'Colocas el huevo… el beacon de alarma… dentro del pollo… el robot guiador.$b$bSe oyen zumbidos y chirridos desde dentro del robot mientras intenta erguirse. Una vez que el robot vuelve a la vida, se escucha nuevamente la voz de Oglethorpe, pero ahora proveniente del interior del robot:$b$b"OOX-09/HL está trabajando al menos, pero necesita reparaciones importantes! Es mucho demasiado pesado para que lo lleves… pero creo que tengo una idea. ¿Estás dispuesto a cuidarlo un poco más?"',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 486 (LOCALE esES) ===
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
        486,
        'esES',
        'Ursal el Molidor',
        'Mate a Ursal el Molidor y devuelve a Athridas Pelismilagro en Dolanaar.',
        'Ahora es el momento de salvar a los Druidas del Águila. Si fracasamos ahora,$N, quedarán para siempre dormidos.$b$bPrepararé las Reliquias del Despertar y realizaré el ritual. Para que mi trabajo tenga efecto, debemos matar la bestia maldita responsable de esta situación horrible. Solo así estará completo el ritual.$b$bFue Ursal el Molidor quien se metió con el llamado de nuestros hermanos y es Ursal el Molidor quien debe pagar ahora para que puedan ser liberados. Viaja a la Torre Arrugada en el suroeste e infíleteselo.',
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
        486,
        'esES',
        '$Nhas demostrado ser un merecedor y capaz$c. Un elfo de la noche que siga el camino del honor con tanta firmeza como tú lo haces, ciertamente encontrará gran gloria en este mundo.$b$bQue los espíritus de la selva te protejan dondequiera que tus viajes te lleven.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 487 (LOCALE esES) ===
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
        487,
        'esES',
        'El Camino a Darnassus',
        'Mate a 6 Gnarlpine Emboscadores y devuelve a Sentinela Amara Noctivaga fuera de Dolanaar.',
        'La carretera a Darnassus debe mantenerse segura. Los viajeros que se dirigen desde Dolanaar a Darnassus han estado informando sobre brutales ataques por parte de furbolgos corrompidos del clan Gnarlpine.$b$bNoticias importantes y comercio llegan y parten diariamente hacia y desde Darnassus por este camino. No podemos permitir que un grupo de herejes nos amenace.$b$bArma tus filas en nombre del bosque sagrado,$c. Su guarida se encuentra a alguna parte debajo de esta posición. Elimina a 6 de estos furbolgos emboscadores y vuelve a informarme.',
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
        487,
        'esES',
        'Has servido bien al pueblo bueno de Dolanaar y Darnassus, valiente$c. Como miembro del fuerte Sentinela de Teldrassil, te doy las salutaciones por tus esfuerzos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 488 (LOCALE esES) ===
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
        488,
        'esES',
        'Encargo de Zenn',
        'Trae a Zenn Manchahonda fuera de Ventormenta 3 herraduras de Guevarra Nocturna, 3 plumas de Busarda Cruda y 3 trozos de Algodónarana Silvestre.',
        'Eager for work, I see.  Lucky for you a day never goes by that I don\'t wish I had a fledgling $c to perform my bidding.$b$bYou see, $N, I can make you very happy and provide you with things you never dreamed of having.  But in order for that to happen you must bring me certain items.$b$bMy business in the forest often requires certain. . .reagents.  Fetch for me 3 Nightsaber Fangs, 3 Strigid Owl Feathers and 3 swatches of Webwood Spider Silk.$b$bLet\'s keep this our little secret, $r.',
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
        488,
        'esES',
        'Jajaja! Bien hecho en efecto.$b$b¿Quién habría podido adivinar que yo, Zenn Follinudo, tendría un$Rpara hacer mis voluntades? ¡Seguramente no yo misma! Pero así son las cosas... este mundo amado nuestro está lleno de sorpresas.$b$b¡Bravo por los ingenuos y crédulos!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 489 (LOCALE esES) ===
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
        489,
        'esES',
        'Busca Redención!',
        'Recoge 3 Conos Satisfechos y dámelos a Zenn Manchahierba fuera de Dolanaar.',
        'El Consejo de la Selva tiene noticias que te ayudaste a Zenn Calzahierba. El satyro es enemigo de la selva. Como$r, deberías saber mejor que deshonrar la selva matando criaturas de Naturaleza.$b$bSi quieres seguir siendo amigo de Teldrassil, debes redimirte a los ojos del Consejo.$b$bDa una lección a Calzahierba y podrás ser redimido. Las Conos Venenosas son semillas corrompidas que caen de los árboles. Se llenan de humo verde.$b$bDale algunos a Calzahierba. Pensará que le has traído un bocado inofensivo.',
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
        489,
        'esES',
        'Ah, what a sweet $R! I knew you would come in handy!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 490 (LOCALE esES) ===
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
        490,
        'esES',
        '<SIN USAR>',
        'Shayla Brisa-Nocturna fuera de Ventormenta quiere que le traigas 20 Mandíbulas Arrugadas.',
        'Según estrictas órdenes del Consejo de Darnassus, se ha impuesto una recompensa sobre la Tribu Gnarlpine. Ya no son amigos del bosque. Su corrupción los ha convertido en amenazas sin sentido para nuestro pueblo y las criaturas del claro.$b$bSegún el decreto del Consejo, debes ser recompensado por eliminar a los peludos menaces de Kalidar. Trae sus colmillos como prueba de tus acciones.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 491 (LOCALE esES) ===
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
        491,
        'esES',
        'Vara a Bethor',
        'Lleva la Varita Tejida a Bethor Hieloazul en el Barrio Mágico de la Subciudad.',
        'Thule alguna vez me contó que hace mucho tiempo él y dos colegas crearon un bastón mágico, tejido a partir de los bastones de aprendiz que poseían cada mago. Este bastón era un símbolo de su amistad, aunque Thule llegó a aborrecerlo no podía quitárselo ni permitir que otros se lo llevaran. Así que robó el bastón y lo escondió en la Torre Fenris.$B$BAquí. Ve al congelador Bethor Iceshard, uno de los amigos de Thule de tiempos pasados. Estoy seguro de que él querrá tenerlo.',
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
        491,
        'esES',
        '...¿Qué es esto? Thule tenía nuestra Varvuda Tejida. Pensaba que había sido perdida cuando nuestra amistad se rompió y él se alió con el Rey Hielo!$b$bDebió no haber invocado su poder, porque si lo hubiera habría sentido. Y es bueno que no la usara...$b$bEs un hallazgo maravilloso. Tengo tu gratitud,$N, y serás recompensado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 492 (LOCALE esES) ===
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
        492,
        'esES',
        'Una Nueva Peste',
        'Trae el Bebida Especial de Johaan al Montarín Capturado.',
        'Según los Custodios de la Muerte, otro de esos Dúrmenes Montañeses acaba de ser capturado. Los Custodios de la Muerte suelen usar el cellero de la Taberna Fin del Cadalso como celda provisional hasta que los prisioneros puedan ser "proporcionadamente" atendidos.$b$b¿Por qué no vas a ver cómo disfruta este especial drink que he preparado para el Capturado Montañés? Contiene un sutil indicio de lo que la Señora Oscura tiene planeado para el resto de Azeroth.',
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
        492,
        'esES',
        'Ah, por fin una bebida. Supongo que no será ninguna Rhapsody Malt, pero cualquier cosa servirá para despertar el viejo silbido en este momento.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 493 (LOCALE esES) ===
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
        493,
        'esES',
        'Viaja a los Picos de Hierro',
        'Entrega los hallazgos del apotecario Renferrel al apotecario Lydon en el pueblo de Molinos de Taraen en las Colinas de Hillsbrad.',
        'La Sociedad Real de Farmacéuticos está bajo una presión extrema por parte de la Señora Oscura para desarrollar Una Nueva Peste. Trabajamos con diligencia y hemos logrado gran progreso. Creemos que el éxito se alcanzará mucho más rápido si compartimos información entre nosotros.$b$bPor eso quiero que lleves mis últimos hallazgos al farmacéutico Lydon en la Pequeña Ciudad de Tarren, un pueblo situado en los Pies de las Montañasbrumosas. El viaje será largo.$b$bDirígete sur y sigue las carreteras. Sigue atentamente las señales!',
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
        493,
        'esES',
        'Ah, excelente. Tengo el mayor respeto hacia el apotecario Renferrel. Estoy ansioso por estudiar su trabajo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 494 (LOCALE esES) ===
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
        494,
        'esES',
        'Hora de Actuar',
        'Viaja a Molino Tarren para entregar el mensaje de Deathstalker Lesh a la Alta Ejecutora Darthalia.',
        'Sé callado y presta atención,$c.$b$bMe enviaron a esta posición para hacer un recorrido por el pueblo de Hillsbrad. Mi misión es una reconquista. Es imperativo que envíes un mensaje a la Alta Ejecutriz Darthalia en Villadorada al instante. Únete a sus pensamientos y dile que yo, Deathstalker Lesh, le envío este mensaje:$b$b"El grito del cuervo desde el oeste me llama"."$b$bSigue la carretera hacia el este y presta atención a los signos. Ahora, ¡apúrate! Anda a Villadorada con prisa y urgencia!',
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
        494,
        'esES',
        'El grito del cuervo desde el oeste te invita?$b$bNoticias excelentes! Las Hidalgas están maduras para un ataque. Podemos llevar a cabo nuestro plan de destrucción ahora. Varimathras lo apreciará.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 495 (LOCALE esES) ===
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
        495,
        'esES',
        'La Corona de la Voluntad',
        'Informa a Melisara en la Mólica de Tarren en los Pirineos de Hilsbra.',
        'Mug\'Thol y su banda de ogros fue enviado a Alterac para recuperar la Corona de Voluntad para la Señora Sylvanas. Desafortunadamente, en lugar de devolverla, el tonto decidió probarla... Supongo que los ogros no pueden resistirse a nada brillante y reluciente.$b$bSin embargo, sus acciones torpes han causado un problema. La Corona de Voluntad le permitió resistir la posesión impuesta para servir a la Señora Sylvanas.$b$bLa Oscura Señora quiere hacer un ejemplo; dirígete a Molino Tarren en las Colinas de Hilsbard y informa a Melisara, mi lugarteniente.',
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
        495,
        'esES',
        'Te enviaron por Shalindra, ¿verdad? Perfecto, entonces encontrarás que no gasto mucho tiempo en chismes innecesarios.$B$BMug\'Thol es un irritante, y lo trataremos rápidamente, completamente y sin incidentes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 496 (LOCALE esES) ===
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
        496,
        'esES',
        'Elixir del Sufrimiento',
        'El apothecario Lydon de Molino Tarren quiere 10 Lengua de Oso Gris y algún Icera de Criatura.',
        'Ah, otro día wretched en Tarren Mill. Todo este aire limpio me pone de un humor tan malo,$N.$b$bLo antes posible que podamos atormentar a los humanos aquí, mejor será. He estado realizando estudios intensivos sobre posibles agentes letales para usar en mis preparaciones pero no tengo el tiempo necesario para recogerlos todos.$b$bSi quieres ser de alguna utilidad, adquiere estos artículos para mí: 10 Lengua de Oso Gris y la muy rara e difícil de encontrar, Icór del Crawler. Encontrarás a ambos animales justo al exterior de Tarren Mill.',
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
        496,
        'esES',
        'Estos ejemplares son perfectos. Bueno,$N, has logrado traerme el menor indicio de alegría en otro día tan misero. Tus esfuerzos son apreciados.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 497 (LOCALE esES) ===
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
        497,
        'esES',
        '<SIN USAR>',
        'Dirígete a la Molinería Tarren y averigua el estado del grupo enviado por Thrall.',
        'Como niño, criado como gladiador en la Torre Durnholde, fui amigo de Taretha, hija de mi ama de crías y dueña del infame bastardo Blackmoore.$b$bEl pasado es el pasado,$n, pero informes sobre movimientos humanos en las Colinas de Hillsbrad me recordaron aquel tiempo. Envié un pequeño grupo a la zona para investigar e, si podían, recuperar... algo... que Taretha me había dado.$b$bUna tarea sin duda infructuosa, pero quizás...$b$bYa deberían haber regresado, quiero que vayas a Molino de Tarren para investigar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 498 (LOCALE esES) ===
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
        498,
        'esES',
        'La Rescate',
        'Krusk en Villadorada necesita que liberes a Drull y Tog\'thar de la Torre Durnholde.',
        'Yo y algunos otros guerreros fuimos enviados por el Warchief para recuperar un objeto de Durnholde y investigar a esta supuesta Syndicate.$b$bNos dirigimos a Durnholde con la intención de echar un vistazo, pero nos sorprendieron por sorpresa por parte de una gran cantidad de humanos. Luchamos valientemente, pero sus números eran demasiado para nosotros. Capturaron a algunos de nosotros, pero logré escapar.$b$bDurnholde está justo sureste de aquí, al otro lado del río. Drull y Tog\'thar están siendo retenidos allí, debes ir a rescatarlos.',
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
        498,
        'esES',
        'Entonces los humanos pensaron que iban a convertir nuestros guerreros en esclavos, ¿verdad? Les enseñaremos!$b$bParece ser que han llevado a Gol\'dir, nuestro líder, a otra ubicación. Debemos encontrarlo y rescatarlo. Pero actualmente no tenemos ni la menor idea de dónde está...$b$bCuando tengamos alguna pista, te lo aseguro,$N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 499 (LOCALE esES) ===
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
        499,
        'esES',
        'Elixir del Sufrimiento',
        'Da a Umpi la Elixira del Sufrimiento.',
        'Me llevará solo un momento mezclar estos componentes para crear lo que considero una Elixir de Sufriimiento.$b$b¡Allí vamos!  Ah, nada ilumina un día melancólico en estas inhóspitas colinas como traer un poco de sufrimiento al mundo.$b$bVamos a ver si nuestra pequeña poción ha logrado el efecto deseado.$b$bDémosle a mi asistente Umpi una degustación del destino que la Señora Oscura tiene planeado para humanos y Scourge en general.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (499, 'esES', 'croac!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 500 (LOCALE esES) ===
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
        500,
        'esES',
        'Recompensa de las Montañas Molidas',
        'Reúne 9 huesos sucios de los ogros de Mandrubia en las Montañas de Alterac. Úsalos ante el Teniente Rojopala en Villadorada.',
        'Los orcos de Montañas Rotos han excavado una colina de orcos en las Montañas de Alterac, cerca de la antigua ciudad de Alterac. Y mis escuálidos me informan que también se han apoderado de esos restos.$B$BNo podemos permitir que se sienten cómodos allí; si piensan que están a salvo donde están, su siguiente paso será moverse hacia los foothills inferiores, lo cual los pondrá justo frente a nuestras puertas!$B$BDirígete al norte hasta las Montañas de Alterac y caza orcos. Traeme las Pzas Sucias que llevan y ganarás una buena recompensa.',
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
        500,
        'esES',
        'Muy bien,$N. Debes haber derrotado a un montón de ogros para conseguir todas estas mandíbulas__.$B$BEso debería mantenerlos alejados por un tiempo. Al menos, por ahora.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;