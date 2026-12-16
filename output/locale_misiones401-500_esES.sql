-- Misiones 401-500 (traduccion esES)
INSERT INTO
    `quest_template_locale` (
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
        'Esperar a que Sirra termine',
        'Espera un momento y vuelve a hablar con Sirra Von''Indi.',
        'Ya casi he terminado de traducir esa nota. Si vuelves en unos instantes, debería haber acabado.',
        0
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
        'Ahí lo tienes. Ya está traducido...$B$B<The air grows heavy, as if a thick, black curtain is drawn over the land...>',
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
        402,
        'esES',
        'Sirra está ocupado',
        'Vuelve a comprobar más tarde si Sirra sigue ocupado.',
        'Lo siento, pero con el pueblo en este estado me temo que tengo otros asuntos que atender. Quizá más tarde, si sobrevivimos, pueda terminar esta traducción.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (`ID`, `locale`, `Title`, `VerifiedBuild`)
VALUES
    (
        403,
        'esES',
        'Barril de Cerveza de Trueno custodiado',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        403,
        'esES',
        'Este barril de cerveza está custodiado por Jarven Barbabronce. Mientras esté en el sótano, no se puede tocar ningún barril.',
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
        404,
        'esES',
        'Una tarea pútrida',
        'Lleva 7 garras pútridas al Guardia de la Muerte Dillinger en Ría de Plata.',
        'La Plaga se ha infiltrado en los Claros de Tirisfal y ha plagado la zona al oeste de Ría de Plata, cerca del viejo puente.$B$BVe allí y aplasta a los muertos podridos y cadáveres profanados que encuentres. Esparce sus huesos y trae sus garras pútridas, y los Guardias de la Muerte te recompensarán.',
        0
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
        'Bien hecho. ¡Lamento no haber estado allí para verte convertir a esos no-muertos en pulpa podrida!',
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
        405,
        'esES',
        'El exánime pródigo',
        'Entrega las órdenes de Sevren a Bethor Escarchagélida en Entrañas.',
        'Bethor Escarchagélida, un mago poderoso y de alto rango en Entrañas, al sur, me ordena enviarle un agente de valía probada contra la Plaga. Tú, $N, serás ese agente.$B$BEntrégale estas órdenes a Bethor. Él te dará las instrucciones de tu misión. No conozco los detalles, pero trata de reclutar a un exánime descarriado. Y será peligroso.$B$BAsí que prepárate, $C. No puedes fallar.$B$BPodrás encontrar a Bethor en el Barrio de la Magia de Entrañas.',
        0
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
        'Ah, tú eres el agente enviado por el magistrado Sevren. Entonces sí, tu asunto conmigo es crucial.$b$bConfío en que Sevren haya reunido a alguien adecuado para mi tarea... pero ya lo veremos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (`ID`, `locale`, `Title`, `VerifiedBuild`)
VALUES
    (406, 'esES', '<UNUSED>', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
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
        407,
        'esES',
        'Campos de dolor',
        'Lleva la calabaza adulterada al fanático escarlata capturado que está retenido en el sótano de la taberna Fin de la Horca.',
        'Calabazas inofensivas, ¿eh? O al menos eso parece. Si queremos frenar los avances de Arthas desde el norte y la plaga humana desde el sur, tenemos que empezar a aprovechar todo el potencial de nuestro don de la no-muerte.$b$bCon un poco de ingenio, una simple calabaza se convierte en un agente para nuestra Dama Oscura. Esta calabaza, aderezada con mi última fórmula, resultará todo un manjar.$b$bHan capturado a otro fanático escarlata y lo mantienen en el sótano de la taberna Fin de la Horca. Llévale esta calabaza al necio.',
        0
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
        '¡Por la Luz! ¡Por fin algo de comida! Dulce, dulce calabaza. . . .',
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
        408,
        'esES',
        'La cripta familiar',
        'Mata a 8 ancestros pla?ideros y a 8 ancestros podridos.$B$BMata al capitán Dargol y lleva su calavera al magistrado Sevren en Ría de Plata.',
        'La zona de los Molinos de Agamand se ha convertido en una cabeza de puente para la Plaga. Su bastión más fuerte es la Cripta Familiar de los Agamand, donde se ha establecido su líder militar local, un esqueleto llamado capitán Dargol. Con nigromancia ha alzado a los ancestros de los Agamand y planea usarlos contra nosotros.$B$BNo podemos permitirlo, y tú debes detenerlo. Viaja a la Cripta Familiar de los Agamand y derrota a los ancestros alzados.$B$BY tráeme la calavera del capitán Dargol.',
        0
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
        'Tus acciones han asestado un golpe certero a la Plaga. Y tu victoria no pasará desapercibida, ni para los Renegados ni para nuestros enemigos.$b$bSigue luchando como todos nosotros, $N, ¡y un día expulsaremos al propio Rey Exánime de Azeroth!',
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
        409,
        'esES',
        'Demostrando lealtad',
        'Consigue una vela de invocación.$B$BInvoca a Lillith Nefara y mátala.$B$BVuelve junto a Gunther en su isla.',
        'Dices que no estás atado a la voluntad del Rey Exánime, y el encantamiento que Bethor puso sobre mi libro lo corrobora. Pero antes de creerte necesito pruebas de que eres enemigo de la Plaga.$B$BHay un viejo y sangriento altar justo frente a la costa sur de esta isla. Lo usa una poderosa agente de la Plaga, Lillith Nefara.$B$BCoge una vela de invocación de este cajón de aquí. Enciéndela en el altar y Lillith despertará. Destruye a Lillith y creeré que eres enemigo del Rey Exánime.',
        0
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
        'Has derrotado a Lillith Nefara, demostrando que eres enemigo de la Plaga. Increíble.$b$bCreía que era el único no-muerto con libre albedrío, pero me has demostrado que hay otros que han roto la dominación del Rey Exánime.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (`ID`, `locale`, `Title`, `VerifiedBuild`)
VALUES
    (410, 'esES', 'La sombra latente', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        410,
        'esES',
        'Colocas la vela de invocación sobre la mesa y la enciendes...',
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
        411,
        'esES',
        'El regreso del exánime pródigo',
        'Lleva la gema abisal a Bethor Escarchagélida en Entrañas.',
        'Lleva esta gema abisal a mi viejo camarada Bethor. Nos permitirá comunicarnos... y tengo mucho que contarle.',
        0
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
        '¡Lo convenciste para que se uniera a nosotros! Has hecho una gran hazaña por los Renegados, $N. Se informará a la Dama Oscura.',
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
        412,
        'esES',
        'Operación recombobulación',
        'Lleva a Razzle Chisparrueda en Kharanos 8 engranajes de reestabilización y 8 engranajes giromecánicos.',
        'Tras analizar más a fondo la situación de Gnomeregan, parece que no solo no logramos erradicar a los troggs, sino que además convertimos a gran parte de la raza gnoma en horribles y descerebrados gnomos leprosos malvados.$b$bOzzie y yo planeamos revertir el horrible efecto de la lepra con nuestro último invento: el Recombobulador. La máquina está casi lista, pero necesitamos con urgencia algunos engranajes de reestabilización y engranajes giromecánicos. Consíguenos algunos de los gnomos leprosos frente a Gnomeregan.',
        0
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
        'Estos engranajes giromecánicos y engranajes de reestabilización concuerdan a la perfección con los planos de Ozzie para el dispositivo de recombobulación. En cuanto añada algo de hidrolubricante a los pistones de combustión internos, ajuste la manivela con trinquete y aumente la viscosidad del gel electrogoma, la raza gnoma quedará como nueva.',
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
        413,
        'esES',
        'Negra Brillante',
        'Lleva el barril de Negra Brillante al montaraz Cebadiz.',
        'Me gustaría que mi hermano Wellart probara mi nueva Negra Brillante. Es un montaraz destinado en la torre de vigilancia sur, una de las dos torres en la frontera con Loch Modan.$B$BPuede que no sea cervecero como el resto de nosotros los Cebadiz, pero le encanta beber y sé que esta le gustará.$B$B¿Puedes llevarle este barril de Negra Brillante de mi parte?',
        0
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
        '<Mountaineer Barleybrew tastes the Shimmer Stout...>$B$BOh. ¡Vaya! Esto sí que te da brillo en los ojos. ¡Siento que puedo ver en la oscuridad!',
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
        414,
        'esES',
        'Negra para Kadrell',
        'Lleva el tonel de Negra Brillante al montaraz Kadrell en Loch Modan.',
        'He estado bebiendo más de esa Negra Brillante que hizo mi hermano; ¡es buenísima! Quiero que otro montaraz la pruebe. Se llama Kadrell y suele patrullar el camino que cruza Thelsamar en Loch Modan.$B$BPara llegar a Thelsamar, ve al sureste por el túnel y luego gira al noreste cuando el sendero se bifurque en un camino. Sigue ese camino recto hasta Thelsamar.$B$B¡Dale este tonel de Negra Brillante al montaraz Kadrell y mira qué le parece!',
        0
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
        'A ver, déjame probar...$b$b¡Por la barba de Magni! ¡Esto te hace dar vueltas la cabeza! Y también aligera las extremidades.$b$b¡Siento que puedo volar!',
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
        415,
        'esES',
        'La nueva cerveza de Rejold',
        'Habla con Rejold Cebadiz.',
        'Rejold Cebadiz en la Aldea Brewnall ha estado preguntando por ti.$B$BQuiere hablar contigo sobre una nueva bebida que ha estado elaborando... dijo algo sobre que tú le ayudaste con ella. Deberías volver a la Aldea Brewnall y ver qué tiene que decir.$B$BPodría haber algo de alcohol gratis para ti...',
        0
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
        '¡$N! ¿Sabes esa hierba de brillo que me trajiste? Bueno, la usé en un par de recetas en las que estaba trabajando, ¡y una de ellas salió estupenda!$b$bToma, pruébala y dime qué te parece...',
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
        416,
        'esES',
        'Caza de ratas',
        'Lleva 12 orejas de rata de túnel al montaraz Kadrell en Thelsamar.',
        'Tenemos un verdadero problema de plaga al oeste. Unos kóbolds rata de túnel se han metido en las estribaciones, levantando madrigueras y ensuciando nuestra tierra con su inmundicia.$B$BQueremos eliminarlos. Cázalos, tráeme sus orejas y cobra su recompensa.$B$BPuedes encontrar kóbolds rata de túnel y sus madrigueras al oeste de Thelsamar, esparcidos por la ladera.',
        0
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
        '¡Puaj! ¡Cuando pedí esas orejas no me di cuenta de que olerían tan mal!$b$bAquí tienes tu recompensa, $N. Bien hecho.',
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
        417,
        'esES',
        'La venganza de un piloto',
        'Mata a Zarparroñosa.$B$BLleva su garra ro?osa y el diario de Hildelve al piloto Martillopie.',
        'Hildelve escribió en su diario que fue atacado por Zarparroñosa, un «oso garra de hielo enorme». Ahuyentó a la bestia, pero no sin antes sufrir una salvaje embestida.$B$BA juzgar por el estado del cuerpo de Hildelve, Zarparroñosa debió de volver más tarde y matarlo.$B$BSin embargo, Hildelve escribió en su diario su único y último deseo:$B$BVenganza contra Zarparroñosa.',
        0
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
        'Son noticias sombrías, pues Hildelve era un buen amigo. ¡Y ojalá hubiera podido estar allí contigo cuando encontraste a la bestia, Zarparroñosa!$b$bGracias, $N. Los pilotos de la Brigada de Asedio de Forjaz recordarán tu hazaña.',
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
        418,
        'esES',
        'Morcillas de Thelsamar',
        'Lleva 3 trozos de carne de oso, 3 tripas de jabalí y 3 icor de araña a Vidra Fog?n en Thelsamar.',
        'Aquí en Thelsamar nunca faltan estómagos vacíos, niños entrando y saliendo, trabajadores de la excavación llegando tras una dura jornada. Somos famosos por nuestras morcillas; supongo que nunca las habrás probado, ¿verdad?$b$b¿No? Bueno, por aquí hay que ganarse la comida, y no creas que por ser un $c elegante vas a ser la excepción.$b$bNecesitaré carne de oso, tripas de jabalí para la tripa e icor de araña como especia. ¡Consígueme algo de eso y deja que Vidra cocine!',
        0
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
        'Créeme, parece mucho más difícil de lo que es, pero...$b$bOh, nunca he visto a nadie interesarse tanto por hacer morcillas, pero te daré la receta por si acaso. ¡Toma, y cómetelas frescas!',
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
        419,
        'esES',
        'El piloto perdido',
        'Encuentra al piloto Hildelve.',
        'Mi amigo y compañero piloto de máquinas de asedio, Mori Hildelve, está perdido en las colinas. Buscábamos una mena rara necesaria para una pólvora explosiva de alta calidad, y durante la búsqueda condujo su máquina por una colina empinada y la reventó.$B$BAun convencido de que esa mena estaba en estas montañas, Hildelve me encargó vigilar nuestras máquinas mientras él seguía a pie, buscando.$B$BHacen días de esto, y he oído gruñidos bestiales en las colinas por la noche. Mori es duro como una roca, pero me preocupa.$B$BPor favor, $N. Encuéntralo.',
        0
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
        'Aquí está el cadáver de un enano, destrozado, helado y devorado hasta los huesos por carroñeros de la montaña. Apretado en su mano hay un libro que contiene las notas garabateadas a toda prisa de Mori Hildelve. Y sobre su torso, aún en estado superior, hay un Jubón de brigadier.$b$bEste macabro escenario debe de ser donde el piloto de la máquina de asedio encontró su fin.',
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
        420,
        'esES',
        'Las observaciones de Senir',
        'Entrega el informe de Grelin a Senir Barbablanca en Kharanos.',
        'Los troggs del túnel son extremadamente hostiles y no han dudado en atacar a los viajeros que lo atraviesan. Pareces lo bastante duro, sin embargo, así que probablemente estés a salvo.$b$b¿Indicaciones? Si vas a hablar con Senir, lo encontrarás en Kharanos.$b$BÁbrete paso por el túnel y, cuando salgas por el otro lado, sigue simplemente el camino; te llevará directo a Kharanos.',
        0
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
        '¿Qué es esto? Ah, el informe de mi hermano. Hmm...$b$bLe dije que usara con moderación el nombre del Rey, pero no me hizo caso. Supongo que no hay daño, aunque seguro que alborota algún que otro gallinero en el Senado. ¡Tampoco es que no hiciera falta alborotarlo! ¡Ja!$b$bDe todos modos, supongo que eso significa que debo enviar también mi informe a Forjaz, pero debo admitir que voy un poco retrasado. Frío de narices.$b$bDebería tener algo de trabajo para ti más tarde, si te interesa.',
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
        421,
        'esES',
        'Demuestra tu valía',
        'Dalar Tejealba en el Sepulcro quiere que mates a 5 cuerosblancos Furia Lunar.',
        'Lady Sylvanas ha encargado a Varimathras la conquista de las tierras humanas y enanas del sur.$b$bPero ese necio, Arugal —charlatán de Dalaran y ahora bestia maldita del Castillo de Colmillo Oscuro—, dejó que su magia imprudente causara estragos en el bastión estratégico del Bosque de Argénteos.$b$bNecesito a alguien hábil en el arte del combate para ayudar a limpiar el desastre de Arugal. Demuéstrame tu valía matando a 5 cuerosblancos Furia Lunar. A menudo se ven estas miserables bestias justo al salir del camino, colina abajo.',
        0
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
        'Me has servido bien, $c. Es evidente que serás un digno ayudante mientras me preparo para librar al Bosque de Argénteos de la maldición de Arugal.',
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
        422,
        'esES',
        'La locura de Arugal',
        'Recupera el Remedio de Arugal para Dalar Tejealba en el Sepulcro.',
        'Cómo logró Arugal ser aceptado en el Kirin Tor escapa a mi comprensión. Sus conocimientos de hechicería parecían tan transparentes como un adorno de vidrio soplado.$b$bLo importante ahora es averiguar exactamente qué magia usó Arugal para poder volverla en su contra y asegurar el Bosque de Argénteos para la Dama Oscura.$b$bArugal se alojó primero en la granja de trigo justo al norte del puente. Uno de los Acechadores de la Muerte informó de haber visto algunos libros de hechizos, pero no pudo asegurarlos. Recupérame el hechizo titulado Remedio de Arugal de esos libros.',
        0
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
        'Este es precisamente el hechizo que estaba buscando, $c. Si tu devoción a la causa de la Dama Oscura sigue siendo infalible, descubrirás que tienes un gran futuro entre los Renegados.',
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
        423,
        'esES',
        'La locura de Arugal',
        'Lleva 6 grilletes de glotón y 3 grilletes de alma oscura a Dalar Tejealba en el Sepulcro.',
        'Tras examinar la obra de Arugal, mis peores sospechas se confirmaron. El viejo chapucero no estaba cualificado ni para limpiar orinales en Dalaran, mucho menos para representar al Kirin Tor en su hora más aciaga. ¡Necios!$b$bArugal usó objetos encantados para reforzar su débil magia. Necesito examinar estos objetos de primera mano. Viaja y mata glotones Furia Lunar y almas oscuras Furia Lunar hasta que hayas reunido suficientes grilletes encantados para mi investigación. Se han visto estas inmundas criaturas al norte y al este.',
        0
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
        'Espero poder obtener suficiente energía de una muestra tan limitada. Quizá debería haberte pedido más grilletes.$b$bAun así, demostraste gran habilidad al reunirlos, $c.',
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
        424,
        'esES',
        'La locura de Arugal',
        'Mata a Grimson el Pálido y lleva su cabeza a Dalar Tejealba en el Sepulcro.',
        'De hecho, me llevará más tiempo del que pensaba descubrir los oscuros secretos tras los encantamientos que usaba Arugal.$b$bPero mientras tanto necesito que te ocupes de un pequeño problema que han descubierto nuestros Acechadores Oscuros. Parece que Arugal dejó que su magia se extendiera a la Mina Elem Profunda en las colinas al sureste.$b$bLa mina resultaría un recurso excelente para el avance de Varimathras.$b$bQuiero que decapitéis al capataz corrompido de la mina, Grimson el Pálido. Con su muerte, la mina será nuestra.',
        0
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
        'Excelente. La mina proporcionará recursos soberbios a nuestras fuerzas a medida que nos extendamos por Argénteos y por Azeroth.',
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
        425,
        'esES',
        'Ivar el Vil',
        'Mata a Ivar el Vil y lleva la cabeza de Ivar a Rane Yorick en el Cultivo de Ivar.',
        'Mi hermano Quinn y yo recibimos el encargo de explorar el Bosque de Argénteos e informar al alto ejecutor Hadrec. Pero no llegamos muy lejos: al cruzar esta granja nos atacó el necrófago Ivar el Vil.$B$BEscapamos de Ivar, pero hirió de gravedad a Quinn. Se está curando con la poción que le diste, pero Ivar puede volver antes de que Quinn se recupere.$B$BMata a Ivar para que Quinn tenga tiempo de curarse. Ivar suele estar en el granero de allí, esperando a que baje la guardia.',
        0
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
        'Ah, gracias. Tienes mi gratitud, $N.$b$bE incluiré tu nombre en el informe que presente a mis superiores.',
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
        426,
        'esES',
        'Los Molinos invadidos',
        'Reúne 5 costillas con muescas y 3 calaveras ennegrecidas, y luego vuelve con el Guardia de la Muerte Dillinger en Ría de Plata.',
        'La Plaga intenta formar una base en los Molinos de Agamand. Si lo logran, podrán lanzar más ataques dentro de Tirisfal.$B$BSe han dado las órdenes. Hay que destruir a la Plaga en los Molinos.$B$BVe a los Molinos. Recoge costillas con muescas de los soldados Castracáscara y Calavera Rajada, y calaveras ennegrecidas de los Lanzahuesos Ojo Oscuro.$B$BPara llegar a los Molinos, sigue el camino hacia el oeste. Tras cruzar el puente, toma la siguiente bifurcación al norte y sigue avanzando hacia el norte. Cuando veas los molinos de viento, comenzará la batalla.',
        0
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
        'Tus esfuerzos en la guerra se notan entre nosotros, $N. No te agradeceré que hagas lo necesario, pero los Guardias de la Muerte de Tirisfal recordarán tu nombre.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- mision 427
INSERT INTO
    `quest_template_locale` (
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
        'En guerra contra La Cruzada Escarlata',
        'El ejecutor Zygand de Ría de Plata quiere que mates a 10 guerreros Escarlata.',
        'Los documentos que proporcionó el ejecutor Arren son justo la ventaja que necesitábamos en nuestra batalla contra la miserable La Cruzada Escarlata. Ahora conocemos sus ubicaciones exactas por todos los Claros de Tirisfal.$b$bPero el Guardia de la Muerte tiene preocupaciones mayores. El ejército del Rey Exánime crece en número cada noche. Necesitamos a alguien con «iniciativa» como tú para empujar a La Cruzada Escarlata a la tumba.$b$bDemuéstrame que eres capaz de servir a la Dama Oscura viajando al oeste hasta la torre más allá de la hacienda Solliden y mata a 10 guerreros Escarlata.',
        0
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
        'Excelente, $c. Tu habilidad en el arte del combate es innegable.',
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
        428,
        'esES',
        'Acechadores de la Muerte perdidos',
        'Encuentra a los Acechadores de la Muerte Quinn y Rane Yorick.',
        'Hace un par de semanas enviamos a dos de nuestros Acechadores de la Muerte, Rane y Quinn Yorick, en una misión de reconocimiento por el norte de Argénteos. No hemos vuelto a saber de ellos.$B$BPueden haber sido víctimas de la Plaga, aunque si es así quiero que se confirme. Encuentra a estos Acechadores de la Muerte.$B$BSu primer objetivo era explorar las granjas del norte de Argénteos. Deberías empezar tu búsqueda por ahí.',
        0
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
        '¡Nos has encontrado! Y no un momento demasiado pronto...',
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
        429,
        'esES',
        'Corazones salvajes',
        'Reúne 6 corazones de huargo descoloridos y llévaselos al boticario Renferrel en el Sepulcro.',
        'Mi hermano Quinn resultó gravemente herido por el necrófago, Ivar el Vil, y no sé si sanará bien sin ayuda mágica. Aunque no soy boticario, sé que nuestros boticarios pueden preparar pociones curativas con los corazones descoloridos de los huargos.$B$BReúne esos corazones y llévaselos al boticario Renferrel en el Sepulcro, al sur. Luego vuelve aquí con la poción.$B$BPodrás encontrar muchos huargos entre aquí y el Huerto de Malden, al este.',
        0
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
        '<Renferrel takes the hearts>$b$bEs inquietante oír que nuestros Acechadores de la Muerte hayan fracasado en su misión.$b$bEsperemos que estos fracasos sean poco frecuentes.$b$bTe daré la poción en un momento, pero aquí tienes su receta: si esos Acechadores de la Muerte necesitan ayuda en el futuro, quizá puedas dársela tú mismo.',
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
        430,
        'esES',
        'Regresar con Quinn',
        'Lleva la poción de Quinn a Quinn Yorick en el Cultivo de Ivar, al norte del Sepulcro.',
        'Aquí tienes la poción para ayudar en la recuperación de Quinn Yorick.$B$BAhora, si me disculpas, tengo un trabajo muy importante con el que continuar...',
        0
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
        '<Quinn takes the potion and drinks it>$b$bSí, ya siento que hace efecto. Pronto podré viajar.$b$bMe has hecho un gran favor, $N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (`ID`, `locale`, `Title`, `VerifiedBuild`)
VALUES
    (431, 'esES', 'Velas de invocación', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        431,
        'esES',
        'Agarras una de las velas y la guardas en tu mochila.',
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
        432,
        'esES',
        '¡Esos malditos troggs!',
        'Mata a 6 machacacráneos Faucerroca para el capataz Cebopétreo en la cantera de Gol''Bolar.',
        '¡Esos troggs malditos de la Luz, convirtiendo mi zona de trabajo en un desastre! ¡Mira eso, ahí va otro barril de pólvora!$b$b¡Ohhh, ojalá pudiera bajar ahí y retorcerles el pescuezo a cada uno de esos bichos esmirriados! ¡Quiero matarlos a todos!$b$bEsto no puede ser bueno para mi salud, tanto estrés y tanta rabia... ¿Qué me han dejado? ¡Nada!$b$b¡Los mataría yo mismo, pero ya no tengo buena puntería! ¡Ve a la cantera y mata a algunos de esos sucios bichos! ¡Te pagaré! ¡Solo hiérelos, mátalos!',
        0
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
        'Bueno, eso me hace sentir un poco mejor...$b$b¡Pero no estaré contento hasta que estén todos muertos! ¡Todos!',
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
        433,
        'esES',
        'El servidor público',
        'Mata a 10 rompehuesos Faucerroca para el senador Mehr Huecopétreo en la cantera de Gol''Bolar.',
        'Como miembro del Senado y de la Liga de Expedicionarios, he asumido la responsabilidad de encargarme de esta parte de la plaga de troggs que asola nuestras tierras.$b$bSin duda han hecho un desastre en la cantera de Gol''Bolar, y sin motivo alguno. Mientras cavábamos hondo en la tierra, surgieron en tromba, destruyendo nuestro equipo y expulsando a los mineros. No nos queda otra que exterminarlos a todos, reconstruir y volver al trabajo.$b$bSi me ayudas con los troggs, te recompensaré gustosamente por tu tiempo.',
        0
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
        'Es un comienzo. Con suerte podremos aprovecharlo y trasladar a algunos montaraces para asegurar la zona. Luego podremos empezar a restaurar nuestra infraestructura y devolver a los mineros al trabajo.$b$bGracias por tu ayuda, $N.',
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
        434,
        'esES',
        '¡El ataque!',
        'Permanece en el jardín hasta que lord Gregor Lescovar y Marzon la Hoja Silenciosa terminen su conversación. Después, mátalos a ambos antes de volver con Elling Trias en Ventormenta.',
        'Después de que me ponga el disfraz de Spybot, irá a hablar con Lescovar. Los guardias deberían dejarlo pasar sin problemas.$B$BMientras me reunías los materiales, me ocupé de avisar a Marzon de que era hora de que él y Lescovar volvieran a verse. Hasta solté algo de información falsa.$B$BLescovar despedirá a sus guardias y esperará a Marzon aquí fuera, en el jardín. Cuando oigas hablar de los Defias, ataca. ¡Tienes que matarlos a ambos antes de que vuelvan los guardias! Cuando acabes, habla con Trias.',
        0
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
        '¿Ya está hecho? Bien. Te agradezco enormemente tu discreción, $N. Has demostrado tu valía en más de un aspecto. Estaré pendiente de ti y de tus progresos dentro de la Alianza.$B$BAsegúrate de mantenerte limpio de sospechas.',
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
        435,
        'esES',
        'Escoltar a Erland',
        'Escolta a Erland a través de los lobos hasta Rane Yorick.',
        'Los lobos de fuera no se van y me miran con maldad cada vez que pongo un pie en esa puerta. Deben de tener un hambre increíble para creer que valgo la pena comerme.$B$BTengo que informar a mi compañero, el Acechador de la Muerte Rane Yorick. Y para llegar hasta Rane, necesitaré ayuda contra esos lobos.$B$B¡Por favor, escóltame! Y hay muchos lobos ahí fuera, así que tendremos más posibilidades si tienes amigos que puedan ayudar...',
        0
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
        'Gracias por la ayuda, $N. Temía que Erland hubiera sucumbido a los peligros de Argénteos. Con tu ayuda, veo que no ha sido así.',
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
        436,
        'esES',
        'La excavación de Ferrohérreo',
        'Habla con el explorador Fellhew.',
        'El prospeccionador Ferrohérreo encabeza una excavación de ruinas antiguas al este del lago. Sus avances han sido lentos últimamente, sobre todo teniendo en cuenta todos los suministros que le hemos enviado.$B$BFerrohérreo es un enano robusto y honrado que valora los resultados, lo que me preocupa de que haya fuerzas actuando en su contra.$B$BVe a la Excavación de Ferrohérreo y habla con Magmar Fellhew. Él gestiona los detalles del emplazamiento y sabrá por qué hay un frenazo.$B$BPara llegar al lugar de la excavación, rodea el extremo sur del lago y luego ve hacia el este.',
        0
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
        '¿Jern quiere saber a qué se debe el frenazo, eh?$b$bFerrohérreo está redactando su último informe de progreso con los detalles, pero yo puedo decirte esto:$b$b¡Son los troggs!',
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
        437,
        'esES',
        'Los Campos Muertos',
        'Mata a gnolls Piel Putrefacta en los Campos Muertos.$B$BCuando aparezca Azote Nocturno, mátala.$B$BLleva la esencia de Azote Nocturno al alto ejecutor Hadrec en el Sepulcro.',
        'Nuestros primeros informes de exploración de Argénteos muestran que los Piel Putrefacta tienen una base en una vieja granja al norte, los Campos Muertos. Hemos enviado pequeños asaltos contra ellos, pero cada vez reciben el refuerzo de la alma en pena Azote Nocturno, que usa su magia para dispersar a nuestras fuerzas.$B$BQueremos que Azote Nocturno sea destruida.$B$BVe a los Campos Muertos y asalta a los Piel Putrefacta. Si no ves a Azote Nocturno, mata a los Piel Putrefacta hasta que aparezca y luego derrótala.$B$BSu esencia se convertirá en polvo. Tráeme ese polvo como prueba.',
        0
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
        'Me he enterado de tu exitosa incursi?n contra los Piel Putrefacta, $N, y esta esencia es prueba de la muerte de Azote Nocturno.$b$bLa Plaga ha perdido terreno hoy. Tu valor para los Renegados crece.',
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
        438,
        'esES',
        'El embarcadero decrépito',
        'Ve al embarcadero decrépito.$B$BBusca el motivo por el que está allí la Plaga.',
        '$N, hemos descubierto un nuevo nido de la Plaga: el embarcadero decrépito. El embarcadero queda al este del Sepulcro y está fuertemente patrullado por Piel Putrefacta y otros no-muertos.$B$BTiene que haber un motivo para que la Plaga ocupe la zona. Ve al embarcadero decrépito y averigua por qué está allí la Plaga.',
        0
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
        'Amontonada dentro de esta barca hay una pila de cadáveres envueltos. Y mirando al este a través del lago Lordamere, se divisa un muelle opuesto en la isla de Fenris.$B$BEl destino de los cadáveres debe de estar en la isla de Fenris.',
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
        439,
        'esES',
        'Pistas de los Piel Putrefacta',
        'Lleva el anillo de Deliah al alto ejecutor Hadrec en el Sepulcro.',
        'Entre los cadáveres sobresale una mano, sin envolver. Es la mano de una mujer, marcada por la peste pero relativamente fresca.$B$BEn la mano hay un anillo. Al quitar el anillo e inspeccionarlo se descubre un grabado:$B$B«Para Deliah»',
        0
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
        '¿Dices que este anillo lo llevaba una mujer asesinada recientemente?$B$BLa única fuente cercana de un cadáver así serían las fosas comunes de Tirisfal. ¡Los gnolls Piel Putrefacta deben de estar llevando esos cadáveres a la isla de Fenris!',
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
        440,
        'esES',
        'El anillo grabado',
        'Lleva el anillo de Deliah al magistrado Sevren en Ría de Plata.',
        'Si quieres encontrar al esposo o ser querido que le dio a Deliah su anillo... entonces habla con el magistrado Sevren en Ría de Plata. Debería tener registros de muertes recientes y, con suerte, podrá descubrir quién es Deliah.$B$BProbablemente no tendría muchas esperanzas. Quien le dio el anillo seguramente está muerto. O si es no-muerto, probablemente ya no le importe Deliah.',
        0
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
        'Una tal Deliah vivió en Ría de Plata no hace mucho. Fue enterrada en la fosa común, pero si lo que dices es cierto, entonces los gnolls Piel Putrefacta deben de haber robado su cuerpo y llevado a Argénteos.$b$bLos Piel Putrefacta, como toda la Plaga, deben ser destruidos. Confío en que estés tomando medidas para que ocurra.',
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
        441,
        'esES',
        'Raleigh y Entrañas',
        'Lleva el anillo de Deliah a Raleigh.',
        'Deliah tenía un esposo, Raleigh, que ahora vive en Entrañas. Si la Deliah que vivía en Ría de Plata es quien poseía este anillo, Raleigh lo sabrá.$B$BRaleigh está en el Barrio del Comercio de Entrañas.',
        0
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
        'Sí, este anillo era de mi esposa. Su destino fue el de todos los que no logran soportar estos tiempos duros. No siento nada por su muerte, ni por la historia que cuentas sobre el rapto de su cadáver.$b$bEsos sentimientos hace mucho que se enfriaron dentro de mí. Pero el deseo sigue ardiendo en mi corazón muerto, $N.$b$bDeseo de venganza.',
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
        442,
        'esES',
        'Asalto a la isla de Fenris',
        'Lleva la cabeza de Thule al alto ejecutor Hadrec en el Sepulcro.',
        'Ahora es el momento de asaltar el bastión de la Plaga en Argénteos: la isla de Fenris.$B$BDebes volver a la isla y destruir a Thule Cuervogarra. ¡Quiero su cabeza!$B$BEsta misión es tan peligrosa como vital, $N. No puedes fallar.',
        0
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
        'La muerte de Thule Cuervogarra no fue un acontecimiento menor, $N. Renferrel me dice que las energías liberadas cuando destruiste a Thule se sintieron incluso hasta el Sepulcro.$b$bTus acciones resuenan en las filas de los Renegados. Tu valor para nosotros crece.',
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
        443,
        'esES',
        'Icor de Piel Putrefacta',
        'Lleva 8 botellas de icor de Piel Putrefacta al boticario Renferrel en el Sepulcro.',
        'Antes de lanzar un asalto sobre la isla de Fenris, debemos determinar quién está detrás de los gnolls Piel Putrefacta. Nuestros boticarios creen que su origen reside en el extraño fluido que corre por sus cuerpos.$B$BVe a la isla de Fenris, al este del embarcadero decrépito, y recoge icor de Piel Putrefacta de los gnolls que encuentres allí. Llévaselo al boticario Renferrel, apostado fuera del Sepulcro.',
        0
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
        'Muy bien. Este icor nos ayudará a comprender la naturaleza de los Piel Putrefacta y podría mostrarnos su punto débil...$b$b...si es que tienen alguno.',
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
        444,
        'esES',
        'Orígenes de los Piel Putrefacta',
        'Lleva la muestra de icor a Bethor Escarchagélida en Entrañas.',
        'He reducido el icor que me trajiste y lo he separado en sus componentes básicos. Mis hallazgos no son concluyentes, pero he determinado que se usaron magias de brujo y nigrománticas en la creación del icor.$B$BMientras sigo estudiando el icor, quiero que lleves una muestra a Bethor Escarchagélida en Entrañas. Bethor no es boticario, pero su conocimiento de la magia puede ayudar a desentrañar el misterio de los Piel Putrefacta.$B$BVe. Encontrarás a Bethor en el Barrio de la Magia de Entrañas.',
        0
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
        'Esta sustancia está impregnada de hechizos poderosos, algunos de los cuales no veía desde hace mucho, mucho tiempo...$b$bUn momento... debo invocar un conjuro de adivinación...',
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
        445,
        'esES',
        'Entrega en el Bosque de Argénteos',
        'Lleva los hallazgos del boticario Johaan al boticario Renferrel en el Bosque de Argénteos.',
        'El tiempo es un lujo que no se nos permite a quienes estamos al servicio de lady Sylvanas. Seguro que ya lo sabes a estas alturas.$b$bComo miembro de la Real Sociedad de Boticarios, es mi deber compartir mis conocimientos con mis colegas para que nuestros esfuerzos conjuntos puedan algún día proporcionar a la Dama Oscura la Nueva Plaga que tanto desea.$b$BLleva estos hallazgos al boticario Renferrel, que está apostado en el Sepulcro, en el Bosque de Argénteos. Sigue los caminos hacia el sur desde Ría de Plata. Desde Entrañas ve hacia el suroeste.',
        0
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
        'Ah, qué amable por parte del boticario Johaan al enviar su investigación. Con tantos acontecimientos nuevos aquí en Argénteos, casi olvidé los hallazgos procedentes de Lordaeron y los Claros de Tirisfal. Lo cual me recuerda que debo enviar pronto esas muestras a la Necrópolis.$b$bPero disculpa mi divagación. Prolonga tu estancia en Argénteos, $N. Nos vendría bien un $c capaz como tú por aquí.',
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
        446,
        'esES',
        'Thule Cuervogarra',
        'Lleva el pergamino de Bethor al boticario Renferrel en el Sepulcro de Argénteos.',
        'Este icor fue creado por un antiguo colega mío: Thule Cuervogarra. Era un joven y prometedor mago antes de la gran guerra, pero cuando el Rey Exánime ascendió al poder, traicionó a los suyos y se alió con la Plaga.$B$B¡No me imaginaba que seguía vivo ni que lideraba a los Piel Putrefacta en sus incursiones contra nosotros!$B$BConozco muchos de sus hechizos y puedo ayudar a preparar una poción para contrarrestarlos. Lleva este pergamino de vuelta al boticario Renferrel. Contiene los encantamientos necesarios para la poción.',
        0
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
        'Este pergamino está impregnado de magia poderosa. Nunca he usado tales fuerzas en una poción... será una mezcla potente y te servirá bien si atacas a Thule en su bastión de la isla de Fenris.',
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
        447,
        'esES',
        'Una receta para la muerte',
        'Reúne 6 corazones de oso pardo y 6 muestras de sangre escurridiza y entrégaselas al boticario maestro Faranell en Entrañas.',
        'El número de Arthas es abrumador. Pero con una Nueva Plaga podríamos erradicar tanto al ejército de la Plaga como a la plaga humana de una vez por todas.$b$BMis estudios han demostrado que la sangre de araña combinada con una toxina derivada del corazón de un oso pardo da como resultado un elixir mortal. Recoge muestras de las arañas en la Oscuridad Escurridiza, al noroeste, y de los osos que deambulan por todo el Bosque de Argénteos. Entrega los reactivos al boticario maestro Faranell de la Real Sociedad de Boticarios en Entrañas.',
        0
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
        'Qué bien que el boticario Renferrel te haya enviado conmigo, $N. Estas muestras resultarán útiles para la causa. Empezaré a estudiar sus propiedades tóxicas y contaminantes de inmediato.',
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
        448,
        'esES',
        'Informar a Hadrec',
        'Preséntate ante el alto ejecutor Hadrec en el Sepulcro.',
        'Antes de lanzar un asalto sobre la isla de Fenris, preséntate ante el alto ejecutor Hadrec. Puede que tenga información adicional o equipo que necesitarás.',
        0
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
        'Si lo que dice Bethor es cierto, entonces Thule Cuervogarra es una amenaza de la que hay que ocuparse, y pronto.$b$bPara ayudarte en esta tarea, puedes tomar algo de nuestro arsenal aquí...',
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
        449,
        'esES',
        'El informe de los Acechadores de la Muerte',
        'Lleva el informe de los Acechadores de la Muerte al alto ejecutor Hadrec en el Sepulcro.',
        'Aunque las heridas de Quinn están sanando, quiero hacer llegar nuestro informe al alto ejecutor Hadrec lo antes posible. Contiene información vital para la ocupación de Argénteos por parte de los Renegados.',
        0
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
        'No había calculado el nivel de presencia de la Plaga que hemos visto en el Bosque de Argénteos, ni los problemas que han tenido nuestros Acechadores de la Muerte en sus labores de exploración.$b$bTu ayuda a nuestros Acechadores de la Muerte fue inestimable, $N. Y serás condecorado.',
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
        450,
        'esES',
        'Una receta para la muerte',
        'Recupera el diario del boticario Berard de la Aldea Piroleña y llévaselo al boticario Renferrel en el Sepulcro.',
        'Puedes ser de mayor utilidad para la Real Sociedad de Boticarios, $N.$b$bCuando Arugal lanzó su miserable magia sobre el bosque, maldijo a uno de nuestros miembros más prometedores, el boticario Berard. Ahora es un sirviente descerebrado de Arugal, así que Berard no nos sirve. Pero sus hallazgos podrían resultar valiosos. Estudiaba una antigua plaga que acabó con toda la vida acuática del lago Lordamere hace eras.$b$BRecupera el diario de Berard de su estudio en la posada de la Aldea Piroleña y llévaselo al boticario Renferrel.',
        0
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
        '¡El diario del boticario Berard! Vaya, eres bastante valiente, $N. Ahora veamos qué tramaba Berard antes de perder la razón. . .',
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
        451,
        'esES',
        'Una receta para la muerte',
        'Lleva 6 muestras de musgo de reptador del lago, 6 muestras de musgo de merodeador del lago y un tumor endurecido al boticario maestro Faranell en Entrañas.',
        'Según el diario de Berard, el musgo de los merodeadores y reptadores del lago podría resultar útil en nuestra búsqueda para preparar una nueva plaga. Esas bestias habitan en las islas del lago Lordamere, al este.$b$BTambién menciona un tumor endurecido muy raro que descubrió en un múrloc Aleta Vil. Al parecer, el tumor es tan raro que Berard solo pudo conseguir uno.$b$BRecoge muestras del musgo, así como el raro tumor endurecido, y llévaselas al boticario maestro Faranell en Entrañas.',
        0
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
        'Menudo golpe para la Real Sociedad de Boticarios perder a Berard. Pero gracias a tu arduo trabajo y a la diligente investigación del boticario Renferrel, los estudios de Berard seguirán siendo útiles para la causa de la Dama Oscura.$b$bEstamos a punto de lograr algo grandioso aquí, $N. Si no fueras tan diestro en las artes del combate, intentaría reclutarte para la Sociedad.',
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
        452,
        'esES',
        'Emboscada en Piroleña',
        'Ayuda a la Acechadora de la Muerte Faerleia a matar al Consejo de Piroleña.',
        '¡Has llegado justo a tiempo, $N!$b$bEl Consejo de Piroleña regresará en cualquier momento. Arugal tiene otros asuntos que atender en el castillo. Usa al Consejo como meros títeres para mantener bajo control a los esbirros descerebrados de Piroleña. Pero creo que sin la guía del Consejo de Piroleña, los hijos de Arugal se volverán contra su amo.$b$BNo puedo enfrentarme a todos yo sola. Necesito que me ayudes. Juntos podemos aniquilar al Consejo por lady Sylvanas.',
        0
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
        'Has luchado como un verdadero discípulo de la Dama Oscura, $N. Con el Consejo muerto, quizá podamos hacernos con el control de este pueblo de una vez por todas y expulsar a Arugal del Castillo de Colmillo Oscuro. ¡Te saludo!',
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
        453,
        'esES',
        'En busca de la figura sombría',
        'Encuentra a la figura sombría. Tus pistas:$B$BNo es nativo de Villa Oscura.$B$BEs una persona nerviosa e inquieta.$B$BDejó Villa Oscura y marchó hacia el oeste.',
        'Buena suerte, $N. Espero que encuentres al tipo y espero que lo encuentres vivo.$B$BSi ha dejado la seguridad de Villa Oscura, podría ser presa de las bestias de la naturaleza.',
        0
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
        '<Jitters sighs...>$B$BSí, yo soy el autor de ese libro. Por fin me encontraste, ¿eh?$B$BBueno, si leíste ese diario... ¡entonces solo sabes la mitad!',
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
        454,
        'esES',
        'Después de la emboscada',
        'Habla con Miran.',
        'Llevábamos los barriles de pólvora de un lado a otro en viajes antes de todo... este asunto. Ahora tenemos que repartirnos el trabajo: Miran se lleva los barriles y yo vigilo los demás.$b$bNo me siento seguro dejando que Miran acarree el resto del cargamento él solo. Cuando esté listo para partir, ¿quizá podrías escoltarlo en su próximo viaje?',
        0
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
        'Hola, $c.$b$b¿Me escoltarás hasta el lugar de la excavación? Me alegra oírlo... Después de Saean y sus compinches, ¿quién sabe qué otros ases bajo la manga tendrán los Hierro Negro?$b$bEn fin, deja que haga unas últimas comprobaciones. Vuelve a hablar conmigo cuando estés listo para partir.',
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
        455,
        'esES',
        'El paso de Algaz',
        'Atraviesa Dun Algaz.$B$BMata a 8 exploradores Faucedraco y a 6 braceros Faucedraco.$B$BInforma a Valstag Mandibulaférrea en el Puerto de Menethil.',
        'Los orcos del clan Faucedraco tienen un refugio en los Humedales. ¡Y ahora se han expandido hacia Dun Algaz! No podemos dejar que mantengan su base aquí o Loch Modan quedará cortado del Puerto de Menethil, nuestro puerto y bastión en los Humedales.$B$BÁbrete paso por Dun Algaz hacia los Humedales y mata a unos cuantos orcos ya que estás! Informa a Valstag Mandibulaférrea en el Puerto de Menethil.$B$BMenethil está atravesando Dun Algaz, luego al norte por el camino y después al oeste en la bifurcación.$B$BContamos contigo, $N. No falles.',
        0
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
        '¡Tu informe está lleno de malas noticias!$b$bVeo que los Faucedraco están avanzando con fuerza hacia Algaz. Normalmente los Faucedraco solo se esconden en las colinas. Qué los ha hecho irrumpir en Algaz sigue siendo un misterio...$b$bGracias, $N. Y probablemente querremos tu ayuda para lidiar con estos orcos.',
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
        456,
        'esES',
        'El equilibrio de la naturaleza',
        'Mata a 4 sable de la noche jóvenes y a 4 jabalíes cardo jóvenes y vuelve con el conservador Ilthalaine.',
        'Saludos, $N. Soy el conservador Ilthalaine. Mi propósito en Sombravalle es asegurarme de que se mantenga el equilibrio de la naturaleza.$b$bLas lluvias de primavera han sido especialmente intensas este año, haciendo que algunas bestias del bosque prosperen mientras otras sufren.$b$bPor desgracia, las poblaciones de sables de la noche y jabalíes cardo han crecido demasiado. Sombravalle solo puede producir cierta cantidad de alimento para las bestias. Adéntrate, joven $c, y reduce las poblaciones de jabalíes y sables para preservar la armonía de la naturaleza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        456,
        'esES',
        'Has cumplido bien con tu deber, $N.',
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
        457,
        'esES',
        'El equilibrio de la naturaleza',
        'El conservador Ilthalaine necesita que mates a 5 sables de la noche sarnosos y a 5 jabalíes cardo.',
        'Reducir la población más joven de criaturas aquí en Sombravalle fue un buen comienzo, $N, pero aún queda trabajo por hacer.$b$bLos recursos del bosque se agotarán demasiado rápido si no se ataja el problema. Matar a las bestias de la naturaleza es un mal necesario por el bien de todos los que comparten esta tierra. Aventúrate en el bosque y abate sables de la noche sarnosos y jabalíes cardo en nombre del equilibrio.',
        0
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
        'Has demostrado sobradamente tu devoción a la naturaleza, $N. Un joven $c como tú tiene un futuro prometedor.',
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
        458,
        'esES',
        'El protector de la arboleda',
        'Busca a la dráfade conocida como Tarindrella.',
        'Gracias a Dios que estás aquí, $c. Han llegado noticias extrañas hasta mí a través de los susurros de los espíritus del bosque.$b$bLa misteriosa protectora de la arboleda, Tarindrella, ha regresado a Sombravalle. La presencia de la dráfade no se sentía en los bosques de Kalimdor desde hacía años. Algo anda mal si ha vuelto a viajar hasta estas tierras.$b$BBusca a Tarindrella y averigua qué asuntos atiende en nuestra arboleda. Una de las Centinelas informó de haberla visto al suroeste de Aldrassil.',
        0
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
        'Veo que me has encontrado, joven $R. Melithar es un druida sabio por haberte enviado.',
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
        459,
        'esES',
        'El protector de la arboleda',
        'Reúne 8 musgos viles y llévaselos a Tarindrella.',
        'Algo maligno se está gestando en los bosques de Teldrassil. Mira a lo largo de las colinas donde solían habitar los pacíficos fúrbolgs. Han abandonado sus hogares y se están reuniendo bajo el nombre de la tribu Pinarraíz.$b$BSolo la corrupción del perverso musgo vil pudo causar semejante transformación. Los grells y grellkin han plagado la zona y amenazan a los residentes de Sombravalle.$b$BEnfréntate a estos grells y grellkin, $N, y comprueba si realmente están atrapados bajo el encantamiento del perverso musgo vil.',
        0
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
        'Tu servicio a las criaturas de Sombravalle es digno de recompensa, $N.$b$bSin embargo, has confirmado mis temores. Si los grells se han visto corrompidos por el musgo vil, uno solo puede imaginar qué ha sido de la tribu Pinarraíz de fúrbolgs que antes vivía aquí.$b$BSi alguna vez te encuentras en Dolanaar, hábil $c, busca al sabio druida Athridas Mantoso. Comparte nuestra preocupación por el bienestar del bosque.',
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
        460,
        'esES',
        'Descansando en piezas',
        'Lleva la cabeza de Alaric a su tumba.',
        'No pareces un Piel Putrefacta. Bien. Había perdido la esperanza...$B$BMi nombre es Alaric, y una vez fui el sirviente principal y guardaespaldas de Thule. Usó su magia para «protegerme» de la Plaga de la no-muerte, pero en su lugar su hechizo me dio una no-muerte de la que no puedo escapar. Y tras crear a los malditos gnolls Piel Putrefacta, Thule me decapitó... ¡y les dio mi cabeza a los gnolls como juguete!$B$BPor favor, llévame hasta mi cuerpo. Creo que los gnolls lo enterraron aquí en el Basti?n de Fenris, cerca del establo, en una tumba sin marca.',
        0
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
        'Gracias, $N. Temía que los gnolls hubieran destruido mi cuerpo. Es bueno saber que no lo hicieron.',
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
        461,
        'esES',
        'El nicho oculto',
        'Lleva a Alaric hasta la hornacina oculta.',
        'Conozco un nicho oculto dentro del bastión que guarda un objeto querido para Thule y sus antiguos colegas. También guarda algo que podría resultarte útil. ¡Llévame allí!$B$BLa hornacina está en la torre suroeste del bastión, detrás de un estante polvoriento.$B$BLlévate mi cuerpo, pero deja mis botas. Nunca me quedaron bien de todos modos...',
        0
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
        'Ahí lo tienes, está abierto. Déjame aquí. Pasé los mejores días de mi vida en este bastión, y la idea de descansar entre sus muros me reconforta.$b$bAsegúrate de cerrar bien la hornacina; no quiero que me encuentren esos Piel Putrefacta.$b$bAh, y toma esto. Te lo has ganado.',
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
        462,
        'esES',
        '<UNUSED>',
        'Mata a Maruk Escamavermis$B$BInforma a Valstag Mandibulaférrea en el Puerto de Menethil.',
        'Aparte de ti, enviamos a dos exploradores a través de Algaz. Solo uno regresó. Esto es lo que descubrió:$B$B¡Los Faucedraco enviaron a uno de sus tenientes, Maruk Escamavermis, para organizar a un grupo de orcos en Algaz y cortar la ruta terrestre hacia el Puerto de Menethil!$B$BTenemos que detener esto, ya mismo. Acaba con Maruk y luego informa a Valstag Mandibulaférrea en el Puerto de Menethil.$B$BMaruk tiene su base en una pequeña cueva, al otro lado de un estanque entre el segundo y el tercer túnel de Algaz. Menethil está cruzando Algaz y luego al oeste por el camino.',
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
        463,
        'esES',
        'El Guardaverde',
        'Encuentra al Guardaverde.',
        '¿Has oído hablar del Guardaverde? ¿No lo estarás buscando, verdad? Bueno, yo digo que estás loco si lo haces, pero ¿quién soy yo para impedir que un necio encuentre $ghis:her; muerte?$B$BSi buscas a esa bestia, he oído que está en la marisma, al este del camino donde se bifurca hacia Dun Modr. Acecha allí entre los crocoliscos... ¡y cosas peores!$B$BY deja aquí tu dinero. No lo necesitarás adonde vas... y no querrás que el viejo Verde se melle un colmillo con tu oro cuando te parta por la mitad, ¿verdad?',
        0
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
        'Las raíces y los helechos hablan bien de ti, pequeño. Aunque tengo muchos nombres, solo respondo a unos pocos. Pero puedes llamarme Rethiel.$B$BY debes escuchar... pues estas tierras lloran por heridas infectadas, y te encargo que las sanes.',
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
        464,
        'esES',
        'Estandartes de guerra',
        'Lleva 8 estandartes de guerra Faucedraco al capitán Recio puño.',
        'El clan orco Faucedraco quedó prácticamente destruido al final de la Segunda Guerra, tras perder el control de sus mascotas dragones rojos. Los dragones no estaban muy contentos con sus antiguos amos y cazaron ferozmente a los Faucedraco. Los pocos que quedaron huyeron de Grim Batol hacia las montañas al este de la Excavación de Whelgar.$B$BAhora han cobrado fuerza y tienen un campamento al noreste de Menethil.$B$BQueremos que ataques ese campamento. Reúne y tráeme sus estandartes de guerra como prueba.',
        0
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
        'Bien luchado, $N. Los Faucedraco no son la misma amenaza que cuando tenían dragones, pero siguen siendo oponentes feroces.$b$bLos Faucedraco están liderados por Nek''rosh, hijo de Nekros, quien fue el antiguo jefe de los Faucedraco hace años. Nekros usó magia poderosa para domesticar a los dragones rojos, pero cuando esa magia le falló... los dragones no quedaron contentos.$b$bNekros murió, y su hijo ha jurado venganza contra los dragones que mataron a su padre.',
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
        465,
        'esES',
        'La estratagema de Nek''rosh',
        'Destruye las catapultas Faucedraco.',
        'Mientras luchabas contra los Faucedraco, descubrimos más planes suyos.$B$B¡Nek''rosh ha construido catapultas y pretende asediar Menethil! ¡Y con los combates en Dun Algaz, estamos prácticamente bloqueados para recibir refuerzos!$B$BTienes que acabar con esas catapultas. Están en el campamento Faucedraco.$B$BToma, coge esta yesca. Ábrete paso hasta las catapultas y préndeles fuego con la yesca.$B$BY después de hacer eso, busca y mata a Nek''rosh. Tenemos que derribar a esta bestia Faucedraco... por el cuello.',
        0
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
        'Colocas un poco de yesca en la catapulta y luego haces saltar una chispa sobre ella.$B$B¡Las llamas estallan y se extienden rápidamente!',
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
        466,
        'esES',
        'En busca de pirita incendiaria',
        'Lleva 6 cargas de mena de pirita incendiaria al piloto Engranepétreo en Dun Morogh.',
        'Oí decir que se encontró una mena rara, la pirita incendiaria, en los Humedales, en una cueva al noroeste de la Puerta de Algaz. La pirita incendiaria es un material volátil y difícil de usar sin volarte por los aires, pero estoy seguro de que si se funde de la forma adecuada podría fabricar proyectiles de cañón con una potencia tremenda.$B$BConsígueme mena de pirita incendiaria y buscaré a alguien lo bastante valiente como para experimentar con ella.$B$BAh, y para extraer esa mena de una veta necesitarás habilidad en minería. Si no la tienes, entonces... ¡trae a un amigo que la tenga a esa cueva!',
        0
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
        '¡Conseguiste la mena! ¡Bien hecho, $N! Pondré a alguien a trabajar con esto de inmediato. ¡Esperemos que no se vuele por los aires!',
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
        467,
        'esES',
        'La búsqueda de Engranepétreo',
        'Habla con el piloto Engranepétreo.',
        '¡Al piloto Engranepétreo le encanta su máquina de asedio, como a todo buen piloto! ¡Y siempre está ansioso por encontrar nuevas formas de mejorar la potencia de fuego de su tanque!$B$BHa oído rumores de una mena rara y busca a alguien que la rastree por él. Si te pican las botas, busca a Engranepétreo en el Depósito de Parrilla de Acero en Dun Morogh y mira qué quiere.',
        0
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
        'Hola, $N. ¿Vienes por el encargo que tengo, eh? ¡Es bueno ver a un joven $R como tú cuya sangre arde ante la perspectiva de la aventura!',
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
        468,
        'esES',
        'Informar al montaraz Rocagar',
        'Habla con el montaraz Rocagar.',
        'El montaraz Rocagar busca voluntarios para una misión a través de Dun Algaz y hacia los Humedales.$B$BSi quieres mojarte las botas en esa empapada comarca del norte, habla con Rocagar en Dun Algaz. Dun Algaz está al norte subiendo por el camino, más allá de la torre de vigilancia.',
        0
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
        '¡Hola, $c! ¿Vienes para la misión de reconocimiento, verdad? ¡Muy bien!$b$bEspero que tu equipo esté en buen estado, porque esta misión de «reconocimiento» se ha convertido en algo más complicado...',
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
        469,
        'esES',
        'Entrega diaria',
        'Entrega el fardo de pieles de crocolisco a James Halloran, el curtidor, en el Puerto de Menethil.',
        '¡Saludos, viajero!$b$bNo supongo que vayas en dirección a Menethil, ¿verdad? Si no vas, te sugiero que pases por allí; es un buen lugar para comprar mercancías e incluso tomarse una pinta y relajarse.$b$bAhora bien, si da la casualidad de que vas en esa dirección, ¿no te importaría llevar este fardo de pieles de crocolisco a James Halloran, el curtidor?$b$bLo llevaría yo mismo, pero mi mujer lleva unos días de un humor de perros, y me gustaría aplazar el enfrentarme a ella todo lo posible.',
        0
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
        'Hmm, esto es de Einar, ¿verdad? Lleva casi una semana sin traerme sus pieles en persona. ¡Sin duda son desavenencias con su mujer!$b$bQuizá haga que mi mujer vaya a hablar con Sida en algún momento...',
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
        470,
        'esES',
        'Rebuscando entre la mocoplasma',
        'Una de las mocoplasmas en la Tumba de Barbaférrea tiene la bolsa de Sida; recupérala y devuélvesela en el Puerto de Menethil.',
        '¡En mi visita semanal a la Tumba de Barbaférrea me atacaron unas mocoplasmas horribles y chorreantes! Naturalmente, me entró el pánico.$b$bLe lancé mi bolsa a una, ¡pero no sirvió de nada! La mocoplasma se la tragó de golpe... Por suerte, me dio tiempo suficiente para escapar.$b$bLa mala noticia es que necesito de verdad recuperar lo que llevaba en mi bolsa.$b$bNo sé a qué mocoplasma le lancé la bolsa; ¡todas parecían iguales! La Tumba de Barbaférrea está al noreste de aquí, cerca de Dun Modr. ¡Muchas gracias!',
        0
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
        '¡Oh, gracias, $N! ¡Temía que se hubiera perdido para siempre!$B$B<She quickly empties the contents of the ooze-covered bag onto the ground, before scooping them up.>$B$BHm, ya no le saco mucho partido a esto, pero lávalo y estoy segura de que tú podrás aprovecharlo.',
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
        471,
        'esES',
        'Deberes de aprendiz',
        'Reúne 6 pieles de crocolisco gigante y llévaselas a James Halloran en el Puerto de Menethil.',
        'Envié a mi aprendiz a las marismas para desollar a algunos de nuestros famosos crocoliscos gigantes de los Humedales. Cuando no regresó, salí a buscarlo... Digamos que no fue un espectáculo agradable.$b$bLa comadrona dice que puede que salga adelante, ¡pero mientras tanto sigo necesitando mis pieles!$b$b...Si te apetece matar a unas cuantas de esas bestias más, no me opondré, después de lo que hicieron. Encontrarás los crocoliscos subiendo por la costa al norte, más allá de las chabolas de múrlocs.',
        0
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
        'Hmm... ¿No supongo que te interesaría convertirte en mi aprendiz, verdad?$b$b¡Ja! No, es broma. Eres demasiado mayor, para empezar. Además, por tu aspecto, parece que tienes otras ambiciones en la vida. Aun así, son unas pieles estupendas las que has conseguido y sabré darles buen uso.',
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
        472,
        'esES',
        'La caída de Dun Modr',
        'Busca a Trenzalarga cerca del pueblo de Dun Modr.',
        '¡Dun Modr ha caído ante los enanos Hierro Negro!$b$bMis heridas son graves, $c. ¡La mayoría del regimiento murió! Los matones Hierro Negro nos atacaron antes de que pudiéramos reagruparnos tras la emboscada del Puente Thandol.$b$bNuestro líder, Trenzalarga, hizo sonar el cuerno de retirada. Al salir del pueblo me alcanzó un hacha perdida por la espalda. Todo se volvió negro.$b$bDesperté aquí en Menethil, pero temo por mis compañeros soldados. La esperanza sigue ardiendo en mí. ¡Quizá Trenzalarga siga vivo! Mira a ver si puedes encontrarlo cerca de Dun Modr, $r!',
        0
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
        '¿Qué valiente $c envía noticias desde Menethil? Ah, $N, te llaman.$b$bTraes esperanza a una situación desesperada. Es una buena noticia que el joven Harlo sobreviviera. Al huir recibió una herida grave. Apenas tuvimos tiempo de enviarlo a lomos de la única montura que quedaba en el regimiento.$b$bPero ahora nos enfrentamos a una situación peligrosa. Dun Modr ha caído y no somos más que una sombra del gran regimiento que fuimos.',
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
        473,
        'esES',
        'Informar al capitán Recio puño',
        'Habla con el capitán Recio puño.',
        '$N. El clan orco Faucedraco está demostrando su fuerza en algo más que Algaz. El capitán Recio puño ha pedido hablar con quienes estén dispuestos a ofrecer ayuda contra estos orcos. Está dentro del bastión, en la sala de guerra.',
        0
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
        '$N. Valstag me puso al día de tus éxitos anteriores con los orcos Faucedraco en Dun Algaz. Eres un $R de valía.$b$bY tengo un encargo para ti.',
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
        474,
        'esES',
        'Derrotar a Nek''rosh',
        'Mata al jefe Nek''rosh$B$BLleva la cabeza de Nek''rosh al capitán Recio puño.',
        'Ahora que las catapultas han ardido, busca y mata al jefe Nek''rosh.',
        0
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
        'Bien hecho con firmeza, $N. Has asestado un golpe certero al clan orco Faucedraco. Quizá nunca se recuperen. Y la destrucción de esas catapultas ha dejado a salvo el Puerto de Menethil.$B$BEres un $R de mérito, y el reino de Forjaz recompensa a quienes le sirven bien.',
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
        475,
        'esES',
        'Una brisa inquietante',
        'Busca a Gaerolas Talvethren en la Aldea Brisestelar.$B',
        'Una brisa inquietante sopla por el bosque.$b$bGaerolas Talvethren sirve como Gran Guardián de los druidas de la Garfa que hibernan en la Guarida de los Tumularios Ban''ethil. Su deber como protector elegido de los Durmientes es garantizar su seguridad para que su pacto con Ysera siga cumplido.$b$bPero las noticias de Gaerolas se retrasan y me pongo nervioso. Viaja hacia el este hasta la Aldea Brisestelar y trae un informe de Gaerolas para que pueda calmar mis inquietudes, sabiendo que mis hermanos soñadores duermen a salvo.',
        0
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
        '¡Gracias a los espíritus del bosque por estar aquí! Sabía que Athridas sentiría problemas y enviaría ayuda.',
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
        476,
        'esES',
        'Corrupción Pinarraíz',
        'Vuelve con Athridas Mantoso en Dolanaar.',
        '¡La tribu Pinarraíz ha sido corrompida!$b$bLos fúrbolgs, antes pacíficos, se han vuelto contra los protectores del bosque. Me emboscaron cuando partía hacia la Guarida de los Tumularios Ban''ethil y procedieron a saquear la Aldea Brisestelar. Ursal el Magullador, su jefe, está usando los malvados poderes del musgo vil para volverlos locos.$b$bEstoy demasiado herido para volver junto a Athridas y llevarle esta grave noticia. La tarea recae en ti, joven $c. ¡Solo podemos esperar que los Pinarraíz enloquecidos no hayan llegado aún a Ban''ethil!',
        0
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
        '¡Por las estrellas! ¡Esto es realmente inquietante!',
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
        477,
        'esES',
        'Cruces fronterizos',
        'Recupera el contenido de uno de los cajones de los magos de Dalaran. Encontrarás la Aldea Piroleña al sur.',
        'Como sabrás, el pueblo de Ámbaróleo sigue siendo un foco de oposición humana, principalmente por el apoyo que reciben de los magos de Dalaran.$b$bNo sé cuál es su plan, pero que muestren interés en una aldea apartada como Ámbaróleo indica que debe de tener cierta importancia mayor.$b$bHan estado enviando cajones en carreta desde Trabalomas. Muchos de esos suministros acaban en un pequeño campamento al norte de la Aldea Piroleña. Recupera el contenido de un cajón y devuélvemelo.',
        0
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
        '<Prying open the lid of the crate, you find an assortment of carefully-packed objects. On the top of the crate lies a bundle of maps, yellowing with age, that appear to depict Bosque de Argénteos and other parts of western Lordaeron.$b$bUnderneath the maps is a mysterious-looking magical pendant.>',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (`ID`, `locale`, `Details`, `VerifiedBuild`)
VALUES
    (
        478,
        'esES',
        '<You quickly remove the pendant from the crate and replace the lid.>',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        478,
        'esES',
        '?Mapas y este... colgante, eh? Interesante.$b$bEs evidente que los magos de Dalaran est?n interesados en ?mbar?leo por alg?n motivo, pero aun as? su objetivo sigue oculto para m?.$b$bQuiz? Dalar sepa algo sobre su uso.',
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
        479,
        'esES',
        'Investigaciones en Ámbaróleo',
        'Consigue 8 colgantes de Dalaran para el sacerdote de las sombras Allister en el Sepulcro.',
        'Dalar intenta localizar el origen de los conjuros de los magos. Por ahora, tendremos que frenar su avance como podamos...$b$bLos conjuradores, magos y protectores llevan sin duda los colgantes. Quítaselos y recupéralos.$b$BToma el camino principal hacia el sur y el desvío oriental hacia Ámbaróleo.',
        0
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
        'Dalar ha descubierto que el tejido mágico está bastante avanzado, a pesar del contratiempo.$b$bUn mago de gran poder está guiando la energía mágica. Hay que detenerlo rápidamente.',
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
        480,
        'esES',
        'El tejedor',
        'Mata al archimago de Dalaran y luego recupera su báculo para el sacerdote de las sombras Allister en el Sepulcro.',
        'Un archimago de gran poder supervisa la reactivación del nodo de energía de líneas Ley. Con el avance que han logrado, nuestra única esperanza de detenerlos es matarlo. Será difícil; sin duda está protegido por muchos otros magos y guardianes.$b$bDebes ir y acabar con él rápidamente. Cuando esté muerto, recupérame su báculo. Ve ahora.',
        0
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
        'La magia de los magos se disipa y las energías Ley se apagan hasta quedar latentes. Tus esfuerzos han dado fruto, $N, y hemos asestado un golpe importante a nuestros enemigos y a los arrogantes magos de Dalaran.$b$bSin embargo, debemos estar vigilantes, sabiendo que esa fuente de energía está tan cerca... Hay que hacer planes para el futuro.',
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
        481,
        'esES',
        'El análisis de Dalar',
        'Lleva el colgante inscrito con runas a Dalar Tejealba en el Sepulcro.',
        'Llévale el colgante a Dalar Tejealba; quizá pueda arrojar algo de luz sobre los planes de los magos.',
        0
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
        'Interesante, más maquinaciones del Kirin Tor, al parecer. Este es un artefacto poderoso. Lo usaban con frecuencia magos poderosos del Kirin Tor para canalizar energías mágicas.$b$bQue estén enviando tantos a Ámbaróleo indica que deben de estar llevando a cabo un proyecto de cierta magnitud.$b$bVeré si puedo atravesar sus escudos y averiguar sus intenciones.',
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
        482,
        'esES',
        'Las intenciones de Dalaran',
        'Habla con el sacerdote de las sombras Allister en el Sepulcro.',
        '¡Claro! ¿Cómo pude olvidarlo?$b$bÁmbaróleo era uno de los lugares marcados por el Kirin Tor, señalado porque alberga un nodo latente de energía Ley. Los magos deben de estar planeando reactivar el nodo y usar sus energías para un propósito mayor.$b$bNo podemos permitir que ocurra...$b$bHáce falta una gran cantidad de energía para activar las energías Ley de la zona; podemos frenarlos quitándoles los colgantes a los magos.$b$bTransmite esta información a Allister; él decidirá un plan de acción.',
        0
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
        'Malas noticias traes, $N. Si Dalar tiene razón —y no tengo motivo para creer que no la tenga—, debemos actuar rápidamente.$b$bDebo consultarlo con él para nuestro plan de ataque. Pero mientras tanto tendremos que retrasar su avance.',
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
        483,
        'esES',
        'Las reliquias del despertar',
        'Recupera las reliquias del despertar y llévaselas a Athridas Mantoso en Dolanaar.',
        'Se ha visto a invasores Pinarraíz arrasando la Guarida de los Tumularios Ban''ethil, al oeste.$b$bLos druidas durmientes quedarán atrapados en el Sueño Esmeralda por toda la eternidad, inconscientes de su destino, a menos que ayudemos. El delicado ritual de hibernación no puede romperse sin las reliquias del despertar.$b$bViaja a la Guarida y recupera el talismán garra de cuervo, la pluma de plumaje negro, el zafiro del cielo y la runa de anidamiento. Los druidas los guardan en cofres sagrados. Tráemelos y prepararé el ritual del despertar.',
        0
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
        '¡Lo has conseguido, joven $c! Bien hecho. Y justo a tiempo, cabría añadir.',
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
        484,
        'esES',
        'Pieles de crocolisco joven',
        'Consigue 4 pieles de crocolisco joven para James Halloran en el Puerto de Menethil.',
        'Soy James Halloran, el curtidor. Mis pieles de crocolisco curtidas se buscan por todas partes, y los envíos salen en barco a puertos de todo el mundo.$b$b¿Has conocido a Einar? Es uno de los cazadores que me trae pieles de crocolisco.$b$bAndo un poco escaso de las pieles más suaves que salen de las crías de crocolisco.$b$bComo me estoy quedando sin ellas, te pagaré a precio de oro por un buen lote de pieles. Encontrarás a las crías de crocolisco en las marismas justo a las afueras del pueblo.',
        0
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
        'Buen trabajo el que has hecho aquí, $N. La calidad de estas pieles es soberbia. Tendré que meterlas en el proceso de curtido cuanto antes. Ah, pero antes de eso, hay otro trabajo que necesito hacer y creo que tú podrías encargarte.',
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
        485,
        'esES',
        '¡Encuentra a OOX-09/HL!',
        'Lleva la baliza de socorro al robot localizador de Oglethorpe en la cabecera del río en las Tierras del Interior, cerca de Roca Furtiva.',
        'Has descubierto una especie de extraño dispositivo con forma de huevo hecho de metal. Al tocar uno de sus mandos, el huevo cobra vida y se abre revelando una suerte de artilugio robótico gnomo. Una voz chisporrotea desde el interior del huevo robótico:$B$B«¡Me llamo Oglethorpe Obnoticus y mi robot localizador se ha estrellado! Te recompensaré por recuperarlo; por favor, lleva esta baliza al robot!»$B$B«Ya he calculado las coordenadas del robot para ti; se estrelló en la cabecera del río, cerca de Roca Furtiva».',
        0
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
        'Colocas el huevo... la baliza de socorro... dentro del robot localizador... pollo.$b$bSe oyen zumbidos y chirridos desde el interior del robot mientras intenta ponerse en pie. Tras cobrar vida el robot, la voz de Oglethorpe se escucha de nuevo, pero ahora desde dentro del robot:$b$b«OOX-09/HL funciona al menos, ¡pero necesita reparaciones mayores! Pesa demasiado para que lo cargues... pero creo que se me ocurre una idea. ¿Te animas a vigilarlo un poco más?»',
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
        486,
        'esES',
        'Ursal el Magullador',
        'Mata a Ursal el Magullador y vuelve con Athridas Mantoso en Dolanaar.',
        'Ahora ha llegado el momento de salvar a los druidas de la Garfa. Si fallamos ahora, $N, quedarán perdidos en el sueño para siempre.$b$bPrepararé las reliquias del despertar y realizaré el ritual. Para que mi trabajo surta efecto, debe morir la bestia maldita responsable de esta horrible situación. Solo entonces se completará el ritual.$b$bFue Ursal el Magullador quien interfirió en la llamada de nuestros hermanos y es Ursal el Magullador quien debe pagar ahora para que puedan ser liberados. Viaja a la Fortaleza Pinarraíz, al suroeste, y mátalo.',
        0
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
        '$N, has demostrado ser un $c de lo más digno y capaz. Un elfo de la noche que sigue el sendero del honor con tanta firmeza como tú tiene asegurada una gran gloria en este mundo.$b$bQue los espíritus del bosque te protejan dondequiera que te lleven tus viajes.',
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
        487,
        'esES',
        'El camino a Darnassus',
        'Mata a 6 emboscadores Pinarraíz y vuelve con la centinela Amara Caminoche a las afueras de Dolanaar.',
        'El camino a Darnassus debe mantenerse seguro. Los viajeros que van de Dolanaar a Darnassus han estado informando de ataques despiadados de fúrbolgs corrompidos de la tribu Pinarraíz.$b$bNoticias importantes y comercio viajan de ida y vuelta a Darnassus por este camino a diario. No podemos permitir que una banda descontrolada de herejes aterrorice a la gente.$b$bToma las armas en nombre del bosque sagrado, $c. Su guarida está en algún lugar debajo de este mirador. Mata a 6 de estos emboscadores Pinarraíz e infórmame.',
        0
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
        'Has servido bien a las buenas gentes de Dolanaar y Darnassus, valiente $c. Como miembro de la fuerza de Centinelas de Teldrassil, saludo tus esfuerzos.',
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
        488,
        'esES',
        'El encargo de Zenn',
        'Lleva a Zenn Pezuñavil a las afueras de Dolanaar 3 colmillos de sable de la noche, 3 plumas de búho estrígido y 3 retales de seda de araña de madera telaraña.',
        'Ansioso por trabajar, ya veo. Menos mal que no pasa un día sin que desee tener un $c novato que cumpla mis encargos.$b$bVerás, $N, puedo hacerte muy feliz y proporcionarte cosas que nunca soñaste tener. Pero para que eso ocurra debes traerme ciertos objetos.$b$bMis asuntos en el bosque a menudo requieren ciertos... reactivos. Tráeme 3 colmillos de sable de la noche, 3 plumas de búho estrígido y 3 retales de seda de araña de madera telaraña.$b$bMantengamos esto en nuestro pequeño secreto, $r.',
        0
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
        '¡Ja, ja! Pues bien hecho, sin duda.$b$b¿Quién iba a imaginar que yo, Zenn Pezuñavil, tendría a un $R cumpliendo mis órdenes? Desde luego que no yo. Pero así son las cosas... este querido mundo nuestro está lleno de sorpresas.$b$b¡Tres vítores por los ingenuos y crédulos!',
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
        489,
        'esES',
        '¡Busca la redención!',
        'Reúne 3 piñas viles y entrégaselas a Zenn Pezuñavil a las afueras de Dolanaar.',
        'El Consejo del Bosque tiene noticias de que ayudaste a Zenn Pezuñavil. El sátiro es un enemigo del bosque. Como $r, deberías saber que no se profana el bosque matando a las criaturas de la Naturaleza.$b$bDebes redimirte ante los ojos del Consejo si deseas seguir siendo amigo de Teldrassil.$b$bDale una lección a Pezuñavil y quedarás redimido. Las piñas viles son semillas corrompidas que caen de los árboles. Desprenden humo verde.$b$bDale algunas a Pezuñavil. Creerá que le has traído un tentempié inofensivo.',
        0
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
        '¡Ah, qué $R tan dulce! ¡Sabía que me resultarías útil!',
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
        490,
        'esES',
        '<UNUSED>',
        'Shayla Brisanocturna, a las afueras de Darnassus, quiere que le traigas 20 colmillos Pinarraíz.',
        'Por órdenes estrictas del Consejo de Darnassus, estoy ofreciendo una recompensa por la tribu Pinarraíz. Ya no son amigos del bosque. Su corrupción los ha dejado convertidos en amenazas descerebradas para nuestra gente y las criaturas del claro.$b$bSegún lo decretado por el Consejo, serás recompensado por eliminar las amenazas fúrbolg de Kalidar. Tráeme sus colmillos como prueba de tus hazañas.',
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
        491,
        'esES',
        'Varita para Bethor',
        'Lleva la varita tejida a Bethor Escarchagélida en el Barrio de la Magia de Entrañas.',
        'Thule me contó una vez que, hace mucho tiempo, él y dos colegas crearon una varita mágica, tejida a partir de las varitas de aprendiz que poseía cada mago. Esta varita era un símbolo de su amistad, y aunque Thule llegó a despreciarla, no podía desprenderse de ella ni permitir que los demás la tuvieran. Así que robó la varita y la escondió en el Bastión de Fenris.$B$BToma. Lleva la varita a Bethor Escarchagélida, uno de los amigos de Thule de hace años. Estoy seguro de que la querrá.',
        0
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
        '... ¿qué es esto? ¿Thule tenía nuestra varita tejida? ¡Creía que se había perdido cuando nuestra amistad se rompió y él se puso del lado del Rey Exánime!$b$bNo debe de haber invocado su poder, pues si lo hubiera hecho lo habría sentido. Y es bueno que no la usara...$b$bEste es un hallazgo maravilloso. Tienes mi gratitud, $N, y serás recompensado.',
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
        492,
        'esES',
        'Una nueva plaga',
        'Lleva la bebida especial de Johaan al montaraz capturado.',
        'Según la Guardia de la Muerte, acaban de capturar a otro de esos necios montaraces enanos. A la Guardia de la Muerte le gusta usar el sótano de la taberna Fin de la Horca como celda hasta que se ocupan «debidamente» de los prisioneros.$b$b¿Por qué no vas a ver cómo disfruta el montaraz capturado de esta bebida especial que preparé para él? Contiene un sutil indicio de lo que la Dama Oscura tiene planeado para el resto de Azeroth.',
        0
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
        'Ah, una bebida al fin. Seguro que no es una Malta Rapsodia, pero aceptaré cualquier cosa para refrescar la garganta a estas alturas.',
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
        493,
        'esES',
        'Viaje a las Laderas de Trabalomas',
        'Entrega los hallazgos del boticario Renferrel al boticario Lydon en el pueblo de Molino Tarren, en las Laderas de Trabalomas.',
        'La Real Sociedad de Boticarios está bajo una presión extrema por parte de la Dama Oscura para desarrollar una Nueva Plaga. Estamos trabajando con diligencia y hemos avanzado mucho. Creemos que el éxito se alcanzará mucho más rápido si compartimos información dentro de la Sociedad.$b$bPor ese motivo quiero que entregues mis últimos hallazgos al boticario Lydon en Molino Tarren, un pequeño pueblo enclavado en las Laderas de Trabalomas. El viaje será largo.$b$BDiríge al sur y mantente en los caminos. ¡Sigue bien las señales!',
        0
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
        'Ah, excelente. El boticario Renferrel tiene mi máximo respeto. Estoy impaciente por estudiar su trabajo.',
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
        494,
        'esES',
        'Hora de atacar',
        'Viaja a Molino Tarren para entregar el mensaje del Acechador de la Muerte Lesh a la alta ejecutora Darthalia.',
        'Guarda silencio y presta atención, $c.$b$bMe enviaron a este puesto para inspeccionar el pueblo de Trabalomas. Mi misión es de reconocimiento. Es imperativo que envíes noticia a la alta ejecutora Darthalia en Molino Tarren de inmediato. Hazle saber que yo, el Acechador de la Muerte Lesh, envío el siguiente mensaje:$b$b«El graznido del cuervo desde el oeste llama».$b$BSigue el camino hacia el este y presta mucha atención a las señales. ¡Ahora, date prisa! ¡Parte hacia Molino Tarren, y con urgencia, añadiría!',
        0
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
        '«¿El graznido del cuervo desde el oeste llama»?$b$b¡Magn?ficas noticias! Trabalomas está a punto para el ataque. Ya podemos llevar a cabo nuestro plan de destrucción. Varimathras quedará complacido.',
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
        495,
        'esES',
        'La corona de la voluntad',
        'Preséntate ante Melisara en Molino Tarren, en las Laderas de Trabalomas.',
        'Mug''Thol y su partida de guerra de ogros fueron enviados a Alterac para recuperar la Corona de la Voluntad para lady Sylvanas. Por desgracia, en lugar de devolverla, el idiota decidió probársela... Supongo que los ogros no pueden resistirse a nada brillante y llamativo.$b$bSin embargo, sus torpes acciones se han convertido en un problema. La Corona de la Voluntad le permitió resistir la posesión que se le había impuesto para servir a lady Sylvanas.$b$bLa Dama Oscura quiere que se d? ejemplo: viaja a Molino Tarren en Trabalomas y preséntate ante Melisara, mi lugarteniente.',
        0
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
        '¿Te envió Shalindra? Muy bien entonces; verás que no pierdo mucho tiempo con charlas ociosas.$B$BMug''Thol es un incordio, y nos ocuparemos de él de forma rápida, minuciosa y sin incidentes.',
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
        496,
        'esES',
        'Elixir de sufrimiento',
        'El boticario Lydon de Molino Tarren quiere 10 lenguas de oso gris y algo de icor de reptador.',
        'Ah, otro día miserable en Molino Tarren. Todo este aire limpio me pone de un humor de perros, $N.$b$bCuanto antes podamos plagiar a los humanos de aquí, mejor. He estado realizando estudios intensos sobre posibles agentes letales para usar en mis brebajes, pero no tengo tiempo de recolectarlos todos.$b$bSi quieres ser de utilidad, consígueme los siguientes objetos: 10 lenguas de oso gris y el muy raro y difícil de encontrar icor de reptador. Encontrarás tanto osos como reptadores justo a las afueras de Molino Tarren.',
        0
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
        'Estos especímenes son perfectos. Bueno, $N, has logrado traerme el más mínimo atisbo de alegría en otro día lamentable. Tu esfuerzo se agradece.',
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
        497,
        'esES',
        '<UNUSED>',
        'Ve a Molino Tarren y averigua el estado del grupo enviado por Thrall.',
        'De niño, criado como gladiador en el Basti?n de Durnholde, me hice amigo de Taretha, la hija de mi nodriza y amante del maldito bastardo de Blackmoore.$b$bEl pasado es el pasado, $n, pero los informes de movimientos humanos en Trabalomas me recordaron aquella época. Envié un pequeño grupo a la zona para investigar y recuperar un... objeto... que me dio Taretha, si podían.$b$bUna tarea inútil, sin duda, pero quizá...$b$bDeberían haber regresado ya; quiero que vayas a Molino Tarren a investigar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (`ID`, `locale`, `Details`, `VerifiedBuild`)
VALUES
    (
        498,
        'esES',
        'El Jefe de Guerra nos envi? a m? y a otros guerreros a recuperar un objeto de Durnholde y a investigar a este llamado Sindicato.$b$bFuimos a Durnholde para echar un vistazo, pero nos pill? por sorpresa un gran n?mero de humanos. Luchamos con valent?a, pero su superioridad num?rica bast? para derrotarnos. Se llevaron a algunos de nosotros cautivos, pero yo pude escapar.$b$bDurnholde est? justo al sureste de aqu?, al otro lado del r?o. Tienen retenidos a Drull y a Tog''thar all?; tienes que ir a rescatarlos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        498,
        'esES',
        '¿Así que los humanos pensaron en convertir a nuestros guerreros en esclavos, ¿eh? ¡Ya les demostraremos!$b$bParece que se han llevado a Gol''dir, nuestro líder, a otro lugar. Tenemos que encontrarlo y rescatarlo. Pero de momento no tenemos ni idea de dónde está...$b$bCuando tengamos una pista, te avisaré sin falta, $N.',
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
        499,
        'esES',
        'Elixir de sufrimiento',
        'Dale a Umpi el elixir de sufrimiento.',
        'Solo me llevará un momento mezclar estos componentes en lo que he dado en llamar un elixir de sufrimiento.$b$b¡Ahí lo tienes! Ah, nada ilumina un día sombrío en estas miserables estribaciones como llevar un poco de sufrimiento al mundo.$b$bVeamos si nuestra poción ha logrado el efecto deseado.$b$bDale a mi ayudante Umpi una muestra de lo que la Dama Oscura tiene planeado tanto para humanos como para la Plaga por igual.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (499, 'esES', '¡Croac!', 0) AS new_vals ON DUPLICATE KEY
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
        500,
        'esES',
        'Recompensa de Machacamiedo',
        'Reúne 9 huesos de nudillos sucios de los ogros Machacamiedo en las Montañas de Alterac. Llévaselos al mariscal Redpath en Costasur.',
        'Los ogros Machacamiedo han excavado un túmulo de ogros allí arriba en las Montañas de Alterac, cerca de la ciudad en ruinas de Alterac. Y mis exploradores me dicen que también se han hecho con esas ruinas.$B$BNo podemos dejar que se pongan cómodos allí arriba; si creen que están a salvo donde están, su siguiente paso será bajar a las estribaciones, lo que los pondrá justo en nuestra puerta.$B$BVe al norte, a las Montañas de Alterac, y caza ogros. Tráeme los huesos de nudillos sucios que llevan y ganarás una buena recompensa.',
        0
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
        'Muy bien, $N. Debes de haberte abierto paso a tajos entre un buen montón de ogros para conseguir todos estos huesos de nudillos.$B$BEso debería mantenerlos lejos de nosotros. Al menos, durante un tiempo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- Campos faltantes de Quest 478 y Quest 498 en esES
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `VerifiedBuild`
    )
VALUES
    (
        478,
        'esES',
        'Mapas y runas',
        'Lleva el extra?o colgante al sacerdote de las sombras Allister en el Sepulcro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `VerifiedBuild`
    )
VALUES
    (
        498,
        'esES',
        'El rescate',
        'Krusk en Trabalomas necesita que liberes a Drull y a Tog''thar de la Fortaleza de Durnholde.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;