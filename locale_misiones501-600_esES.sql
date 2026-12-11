-- === MISION ID: 501 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        501,
        'esES',
        'Elixir de Dolor',
        'Trae 10 frascos de la sangre de León Montés a la farmacéutica Lydon en Molino Tarren.',
        'Oh,$N. . .las flores están en flor en las Hidalgas y el aire es tan fresco y refrescante. No puedo evitar sumergirme en la miseria de todo ello. Miro por mi ventana sucia y anhelo el día en que nuestra Nueva Peste traiga a este mundo la muerte que merece.$b$bAunque me encantaría sentarme y lamentarme todo el día, mi deber hacia la Oscura Señora me llama. Ayúdame, ¿me lo harías? Mi investigación me lleva a creer que puedo hacer una cerveza funesta maravillosa con la sangre de un León Montés. Trae algo mío y tendremos un poco de diversión.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (501, 'esES', 'Excelente recolección,$N.', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 502 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        502,
        'esES',
        'Elixir de Dolor',
        'Da el Elixir del Dolor a Stanley.',
        'Ah, nada como el olor del fresco rocío en los pies de las colinas!$b$bAhora mezclaremos un poco de esto y un poquito de aquello y veremos cómo empieza la verdadera diversión! Lo que he creado con esta sangre lo llamo Elixir de Dolor. Si mis cálculos son correctos, esta preparación podría ser el comienzo de algo muy hermoso para Lady Sylvanas. Pero lo que necesitamos es un test.$b$bLlévate este brebaje al granero del norte en los Campos de Hilversud, hacia el suroeste. Vamos a ver cómo le gusta a la pequeña perro Stanley, el "regalo" de Farmer Ray.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (502, 'esES', 'Echás', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 503 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        503,
        'esES',
        'Gol\'dir',
        'Liberar a Gol''dir luego regresa a Krusk en Molinos de Tarren.',
        'Según puedo deducir de los documentos que obtuvisteis, Gol'''dir está siendo mantenido en una gran base del Sindicato al norte, más probablemente en las Montañas de Alterac. Ha sido cautivo durante demasiado tiempo y debe ser liberado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        503,
        'esES',
        'Gracias,$N. Llevé la expedición desde Durotar bajo los ordres del Warchief, pero como puedes ver, nuestros planes resultaron algo desviados. Me han mantenido cautivo aquí en esta ciudad, obligándome a trabajar, arrastrando cargas, cavando...$b$bSin embargo, lo que he sufrido es irrelevante. Hay información importante que debes entregar a quien ahora lidera nuestro grupo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 504 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        504,
        'esES',
        'Grustreras Guerreiros',
        'Mate a 10 Guerreros Fiercrest, luego vuelve a Marshal Rojorillo en Bahía Sur.',
        'Ahora que has tenido un taste de los ogros Crestagrana, quiero que les sangrienten realmente...$B$BEntra en las Ruinas de Alterac y busca a los Guerreiros Warmongers Crestagrana. Quiero que derribes un buen número de ellos - eso es la única manera de que esos brutos aprendan a mantenerse alejados del territorio Aliado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        504,
        'esES',
        'Muy bien. Aquí tienes tu recompensa.$B$BY cuando estabas cazando a esos Guerreadores Calentornados, ¿cómo te pareció la ciudad de Alterac? Me temo que está bastante maltratada.$B$BGracias al esfuerzo que has realizado, ayudará a mantenerlos alejados del Surestado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 505 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        505,
        'esES',
        'Asesinos del Sindicato',
        'Mate a 12 Borceguis del Sindicato y a 8 Ladrones del Sindicato, luego vuelve a Magistrado Henry Maleb en Bahía Sur.',
        'Soy el nuevo magistrado de Southshore, recientemente asignado tras la asesinato del anterior magistrado. Los asesinos nunca fueron encontrados, pero a través de nuestras investigaciones estamos casi seguros de que los contrató el Sindeco - un grupo de ladrones liderados por nobles villanos del ahora caído reino de Alterac.$B$BEl Sindeco tiene campamentos en Sofera\'s Naze y Corahn\'s Dagger, al norte y oeste del molino ocupado por la Horda. Mata a los miembros del Sindeco que encuentres en estos campamentos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        505,
        'esES',
        'Gracias,$N. Aunque quizás aún estén escondidos por ahí, esperamos que algunos de los ladrones y maleantes que mataste fueran responsables del asesinato del último magistrado. Pero incluso si no lo fueron, el Sindicato es una mancha en este territorio y un escarnio para la raza humana.$B$BSus muertes son bienvenidas para Southshore.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 506 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        506,
        'esES',
        'Herencia de Negrilumbre',
        'Devuélvele la información recopilada por Gol\'dir a Krusk en Molino Tarren.',
        'Hace un día o dos, fui visitado por el líder de este Sindicato. Su nombre era Aliden Perenolde y se consideraba el señor de esta tierra. Me confió sus planes para someter a los orcos que lo enfrentaban como esclavos, justo como había planeado su padre y su mentor, el despreciado Blackmoore.$b$bLo más importante fue que me trajo a su amante, una muchacha delgada llamada Elysa. Alrededor de su cuello llevaba el collar que el Jefe Guerrero desea.$b$bAhora ve, yo mismo encontraré mi camino; después de resolver mis asuntos aquí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        506,
        'esES',
        'El atrevimiento de esos humanos dominantes! Les enseñaremos que los orcos nunca se someterán a su voluntad!$b$bEsta será ahora nuestra misión, además de recuperar el objeto personal que el Jefe de Guerra desea. Parece ser que al lograr uno también lograremos el otro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 507 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        507,
        'esES',
        'Señor Aliden Perenolde',
        'Mate al Señor Aliden Perenolde y pregunta a su señora, Elysa, sobre el collar de Taretha.',
        'Es claro que Perenolde debe ser eliminado; su fealdad debe ser quitada del mundo. Su manor se encuentra a cierta distancia hacia el norte de aquí, junto a las orillas del Lago Lordamere. Cumple tu deber,$n, luego recupera la collana que el Jefe de Guerra desea y vuelve aquí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        507,
        'esES',
        'No, por favor no me hagáis daño! Nunca quise causarle ningún mal a vuestra gente, él me tiene contra mi voluntad! Por favour... perdonadme!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 508 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        508,
        'esES',
        'Regalo de Taretha',
        'Devuélvele el collar de Taretha a Krusk en Molino Tarren en los Pies de Hilvers.',
        'La medalla? Por supuesto que puedes tenerla... Úmbrala! No quiero recordarlo... solo, por favor, por favor, déjame en paz...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        508,
        'esES',
        'Es extraño que el Warchief gaste tanto por algo tan pequeño. No me declaro capaz de entenderle, pero le seguiré en lo que mande. Hiciste bien,$N, sin duda el Warchief estará contento al oír tu éxito.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 509 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        509,
        'esES',
        'Elixir de Agonía',
        'Trae 6 flores de Narcisos del Barro a la Apotecaria Lydon en Molino Tarren.',
        'Otro día, otro ungüento que hacer. Si fuera yo, dejaría que esas humanos patéticos y los Cosechadores se mataran entre ellos. Parecen estar decididos a matarse solitos.$b$bAlas, nuestra Señora Oscura quiere ayudar para acelerar el proceso un poco, así que ¿por qué no pasar estos días funestos difundiendo un poquito de muerte y enfermedad por la tierra?$b$bAquí está el plan,$N: tú ve a Nethander Stead, al sur del Molino de Tarren y al este del río y de Surshore. Recoge para mí 6 Borreguitas de Barro desde los campos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        509,
        'esES',
        'Ah, el horroroso olor de las Narcisos del Barro. Al menos esos aborrecidos Gnolls sirven para algo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 510 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        510,
        'esES',
        'Proyectos ominosos',
        'Entrega los Planes Amenazantes al Juez Maleb en Costa Sur.',
        'Entre estos documentos se encuentra una lista de suministros solicitados. Estos incluyen elementos cotidianos (alimentos, armas, ropa) así como equipo más exótico (máscaras, aceite, veneno).$B$BPero lo que resulta más notable es la urgencia del pedido - estos suministros eran necesarios de inmediato para llevar a cabo lo que se describe en el documento como una "misión importante contra Southshore".',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        510,
        'esES',
        '<Maleb lee los documentos.>$B$BEstos son muy preocupantes,$N. A partir de la información en estos documentos y de las acciones del Sindicato en el pasado, debemos suponer que ese grupo de ladrones ha declarado guerra a Southshore.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 511 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        511,
        'esES',
        'Carta Cifrada',
        'Entrega la Carta Cifrada al Lorehistorio Dibs en Bahía Sur.',
        'Una de las letras en esta mesa está cifrada e ininteligible.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        511,
        'esES',
        '¿Qué es esto? Espera un momento... permíteme echarle un vistazo más detallado.$B$B...$B$BHm, nunca antes había visto este tipo de cifrado, pero debo admitir que mi conocimiento en ese área no está por completo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 512 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        512,
        'esES',
        'Muertes nobles',
        'Trae 7 Anillos Sello de Alterac a Magistrado Maleb en Bahía Sur.',
        'Temo que la dirección detrás del Sindicato esté dispuesta al destrucción de Southshore. Debemos atacar con fuerza a estos líderes antes de que sus planes se hagan realidad.$B$BEntra en los ruinosos restos de Strahnbrad, en las Montañas Alterac, al norte. Creemos que el Sindicato está utilizando esa zona como cuartel general.$B$BSabemos que este grupo de asesinos es dirigido por nobles antiguos de Alterac. Pueden estar ocultándose como agentes normales del Sindicato, pero sabrás que has matado a un noble si lleva un anillo sellado.$B$BTrae esos anillos sellados.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        512,
        'esES',
        'Quitando la nobleza al Sindicato lo reducirá a no poder actuar de manera decidida, y se verá disminuido a nada más que un grupo de delincuentes.$B$BSirviste bien a tu Alianza,$N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 513 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        513,
        'esES',
        'Elixir de Agonía',
        'Toma el Compuesto de Nariguespina para el Maestro Farmacéutico Faranell en la Subciudad.',
        'Justo cuando pensaba que otro día iba a pasar sin ningún gozo, me trajiste esas maravillosas flores de Narceja del Lodo.$b$bPrimero los mezclaré para obtener un compuesto fino. Luego necesitaremos al Maestro Apotecario Faranell en la Subciudad para aplicar su coloidal de putrefacción y entonces estaremos listos para alguna buena diversión, cierto!$b$bAquí, toma este compuesto de Narceja del Lodo y Ídolo a Faranell en la Subciudad lo antes posible.$N',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        513,
        'esES',
        'Apotico Lydon te envió, ¿eh? Ah, por eso no lo dijiste!$b$bA pesar de su aspecto melancólico, el Apotico Lydon es uno de nuestros miembros más dedicados y habilidosos.$b$bEl buen muchacho nos manda Compuesto Narvalote! Ahora sé a qué se dedica nuestro amigo en las Hidroabadanzas. Y me gusta la forma en que piensa. La Señora Oscura estaría muy impresionada con el progreso que está haciendo hacia la nueva plaga.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 514 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        514,
        'esES',
        'Carta a Ventormenta',
        'Entrega la Carta Cuidadosamente Encriptada al Minero Picormuerto en Forja de Hierro.',
        'Tengo un colega en Ferrolfierro que podría ayudar a descifrar esta carta. Ve a la Biblioteca en el Salón de los Exploradores en Ferrolfierro y habla con el Minero Picormuerto. Únetele y muestrale la carta, ya que le dije que te enviaba. Si hay alguien al norte del Pico Espartocastaño que pueda leer esto, ese es él.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        514,
        'esES',
        'Ah, criptografía! Una especialidad mía. Permíteme echar un vistazo aquí...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 515 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        515,
        'esES',
        'Elixir de Agonía',
        'Trae la Mezcla del Narigueso de Barro, una Poción de Sangre de Trotamontana Fuerte, 5 Escamas Espinales de Espinacolmillo y 5 Ojos Retorcidos de Pecera a la Apotecaria Lydon en Molino Tarren.',
        '¿Un compuesto de mudsnout? ¡Absolutamente brillante! ¿Por qué no se me ocurrió a mí?$b$bDejadme contribuir con mi coloides de putrefacción a esta mezcla diabólica.$b$bPara activar los agentes contaminantes en este compuesto de mudsnout, Lydon va a necesitar una poción de sangre de trolls fuertes, así como algunas escamas de espinilla daga y ojos de aleta arrancados del sur de las costas de Hilskra. Sabrá qué hacer una vez que le hayáis recogido todos los reactivos. ¡Y qué ansioso estoy por saber cómo va su experimento!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        515,
        'esES',
        'La emoción de este experimento me tiene mareado! Has sido un gran ayuda,$N. Juntos vamos a propagar muerte y enfermedad por esta tierra!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 516 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        516,
        'esES',
        'Peril de Beren',
        'Localiza el Peligro de Beren, luego mata 6 Esbirros Ravenclaw y 6 Guardianes Ravenclaw, y vuelve a Sacerdote Sombras Allister en la Sepultura.',
        'He recibido informes de que un grupo de no vivos se está refugiando para prepararse para atacarnos. Con esta información, podemos dar la vuelta a las cosas y atacarles primero, poniendo fin a su pequeño plan en el nacimiento.$b$bDesafortunadamente, mis informaciones son escasas al mejor de los casos. Se dice que se están escondiendo en un lugar conocido como Peril de Beren. La ubicación exacta no se conoce, pero parece ser una cueva en las colinas, cerca de un grupo de magos de Dalaran.$b$bConfío en tu resourcefulness. Encuentra a esos no vivos y mátalos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        516,
        'esES',
        'Si nuestros escuadrones y agentes continúan obtener información valiosa como esta, tendremos el Cazavampiros de la Reina Hielo eliminado de nuestras tierras en poco tiempo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 517 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        517,
        'esES',
        'Elixir de Agonía',
        'Trae un barril de Cerveza Pujante a la farmacéutica Lydon en Molino Tarren.',
        'Este nuevo elixir por fin está listo para ser probado. Pero ¿permitir que una plaga perfectamente buena y altamente contagiosa se desperdicie en un simple rana u perro? Vamos a tener algo de verdadera diversión en nombre de la Señora Sylvanas.$b$bBaja hasta Dun Garok. Sabes, los cuarteles donde esos pequeños duendes sucios zumban por allí. Roba una barril de su Cerveza Shindigger. Una vez que tenga esa barril, tú y yo tendremos un fiestón digno de mencionar,$N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        517,
        'esES',
        'Finalmente! Ahora estamos listos para actuar!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 518 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        518,
        'esES',
        'La Corona de la Voluntad',
        'Mate a 10 Golpecrestagrana para Melisara en Molino Tarren.',
        'Mug\'Thol y sus ogros de Mandrajada han invadido los ruinosos restos de Alterac. Será difícil infligirle ningún castigo serio sin reducir el número de ogros.$b$bDespués de debilitarlos, proseguiremos.$b$bEntendido? Bueno. Ahora ve.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        518,
        'esES',
        'La nieve florece roja con la sangre de los ogros, pero no podemos cesar nuestros esfuerzos hasta que el espíritu y las fuerzas de las Montañas Crestagrana hayan sido aplastados y reducidos a la tierra y la nieve.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 519 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        519,
        'esES',
        'La Corona de la Voluntad',
        'Mate a Targ, Muckrake y Glommus y lleva sus cabezas a Melisara en Molinos de Taraen.',
        'Targ, Muckrake, y Glommus son los lugartenientes de Mug\'Thol. Son leales a él, aunque quién puede decir qué lo lleva a un ogro a la lealtad.$b$bTraéme sus cabezas,$n, y entonces solo quedará quitarle a Mug\'Thol su propia cabeza, junto con su corona.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        519,
        'esES',
        '...y pensé que los orcos ya olían lo suficientemente mal al principio.$b$bCuando me traigas la cabeza de Mug\'Thol, los tendrá montados en piquetes por encima de Alterac. Un monumento apropiado para aquellos que se oponen a las voluntades de la Oscura Señora.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 520 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        520,
        'esES',
        'La Corona de la Voluntad',
        'Mate a Mug\'Thol y devuelve su cabeza con la Corona de Voluntad a Melisara en Molino Tarren.',
        'Con los lugartenientes de Mug\'Thol muertos, solo queda matar a Mug\'Thol y recuperar la Corona de la Voluntad. No tengo ninguna duda de que no estará dispuesto a entregársela. Dado el... desplazamiento... de sus compañeros, es más probable que te espere también.$b$bEncuentra a Mug\'Thol y entrega su cabeza y la Corona a mí. La resistencia de Crestagrana',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        520,
        'esES',
        'Has cumplido tu deber bien,$N. La cabeza de Mug\'Thol coronará el pico más alto de los ruinosos Altearac, y las guardias del Muerte arrojarán los restos de las Crestagrana al suelo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 521 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        521,
        'esES',
        'La Corona de la Voluntad',
        'Entrega la Corona de la Voluntad a Sharlindra en la Subciudad.',
        'Todo lo que queda es entregar la Corona de Voluntad a Sharlindra en la Subciudad. Ella verá que se le entrega a Lady Sylvanas. Te advierto contra pensar en usarla para tus propios fines,$n, el destino de Mug\'Thol debería ser suficiente ilustración.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        521,
        'esES',
        'Así que ésta es la reliquia con la que el ogro evadió el voluntariado de la Señora Oscura...$b$bExtraño que algo tan sencillo pudiera ejercer tal gran poder. Y caer en manos tan torpes como las suyas. Buen trabajo,$N, entregaré la corona a la Señora Sylvanas y aseguraré que ella sepa de tu logro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 522 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        522,
        'esES',
        'Contrato asesino',
        'Entrega el Contrato del Asesino al Magistrado Maleb en Bahía Sur.',
        'Este es un contrato para el asesinato del Magistrado Henry Maleb. Fue sellado y timbrado con cera roja, utilizando un anillo sello distintivo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        522,
        'esES',
        '<Maleb examina el contrato.>$B$BEso explica el último ataque a Bahía Sur. La Sindectrac',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 523 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        523,
        'esES',
        'Caída del Conde',
        'Trae la cabeza del Conde Vardus a la Magistrada Maleb en Bahía Sur.',
        'El contrato que recuperaste fue firmado por el Conde Vardus, un noble del antiguo reino de Alterac, y se le conoce por un corazón frío y prácticas brutales. No me sorprende que alguien como el Conde esté detrás de esto.$B$BEncuentra a este hombre. Encuéntralo y únete para juzgarlo. Debe estar entre los guaridas del Sindicato - quizás en las ruinas de Strahnbrad, o tal vez dentro del valle al norte de ellas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        523,
        'esES',
        'Gracias,$N. Mi cabeza se siente un poco más tranquila sabiendo que el villano perdió el suyo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 524 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        524,
        'esES',
        'Elixir de Agonía',
        'Pon el Amphora Contaminada sobre la alfombra para los campesinos capturados.',
        'Al lado, los Guardias de la Muerte están manteniendo a unos pocos campesinos cautivos. El Alto Ejecutor Darthalia sospechaba que uno de los estrategas militares de Ventormenta se escondía entre ellos. Parece ser que el chapado militar fue encontrado muerto en las Tierras Plagadas anoche. Darthalia, siempre preocupada por mí, decidió dejar a los prisioneros bajo mi disposición.$b$bCreo que es hora de que esos campesinos tengan una fiesta. Parece un gran festín!$b$bColoca esta barril contaminada en el tapete en su habitación. Cerveza plagada para todos!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        524,
        'esES',
        'Dejaste el contaminado deg en la alfombra polvorienta.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 525 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        525,
        'esES',
        'Misterios adicionales',
        'Entrega la Carta Desencriptada al Magistrado Maleb en Costa Sur.',
        'Desencripté la carta, pero no sé qué pensar de ella. La encontraste entre ladrones en los pies del Altoaltera? Muy extraño...$B$BTomarías esto al magistrado de Southshore. Aunque esta carta es cifrada, ese es el pueblo más cercano a Altera; si hay algún peligro acechando, entonces él debería saberlo._',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        525,
        'esES',
        '<Maleb lee la carta.>$B$BEsta ha sido traducida desde una carta que encontraste en un campamento de los Sindicatos? Esto no fue escrito por un ladrón, ni siquiera por un noble de Alterac.$B$BParece que los Sindicatos tienen vínculos con otra potencia, y me estremezco al pensar qué podría ser.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 526 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        526,
        'esES',
        'Fierroforja',
        'Reúne 5 lingotes forjadeluz, luego vuelve a Glorin Peloferro en los Pantanos.',
        'Podrías haber encontrado un lingote de Iluminación en ese baúl, pero eso no es suficiente para hacer nada decente!$B$BDeberías volver allí y buscar más. Quizás los murlocs alrededor de esa nave destrozada tienen lingotes de Iluminación.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        526,
        'esES',
        'Ah, los encontrasteis! Ahora dejémos que este lúpulo hieraño se convierta en algo útil, ¿eh?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 527 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        527,
        'esES',
        'Batalla de las Colinas Bravas',
        'Mate a 6 trabajadores de la granja de Hillsbrad, 6 campesinos de Hillsbrad, el campesino Ray y el campesino Getz y informa de vuelta a Darthalia en Villadorada.',
        'Quedate en posición de firmes mientras me diriges la palabra,$c.$b$bEstoy bajo directo comando de Varimathras. Debemos suprimir la infestación humana hasta que nuestros apotecarios puedan desarrollar el nuevo plagio.$b$bNuestras informaciones nos llevan a creer que el poblado de Hillsbrad es vulnerable a un ataque. Tu primer encargo consiste en interrumpir su suministro alimenticio y infraestructura.$b$bViaja hacia el oeste. Asalta las granjas más septentrionales de los Campos de Hillsbrad. Asegúrate también de ejecutar a los propietarios, el Granjero Ray y el Granjero Getz.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        527,
        'esES',
        'Acompáñame,$c. Veo que has regresado del campo de batalla. Mis fuentes me informan que te diste bien en la frontera de las Hidalgas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 528 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        528,
        'esES',
        'Batalla de las Colinas Bravas',
        'Mate a 15 campesinos del Valle de las Colinas y informa de vuelta a Darthalia en Molino Tarren.',
        'La noticia del ataque a las granjas del norte ha dejado a los lugareños alarmados. ¡Majestuoso,$b$b! Nuestros Deathstalkers informan que campesinos están huyendo hacia los campos en el sur de Las Hidalgas. Los tontos creen que pueden esconderse entre los huertos y escapar a su destino.$b$bDemuéstrales lo contrario,$N. Regresa a las Hidalgas y busca a esos campesinos temblorosos. Destruyeles en nombre de nuestra Señora Oscura.$b$bDespedidos!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        528,
        'esES',
        'La presa de la muerte se aprieta sobre el condado de Collinasmuertas. La batalla va bien.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 529 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        529,
        'esES',
        'Batalla de las Colinas Bravas',
        'Mate al herrero Blacksmith Verringtan y a 4 aprendices de herreros de la Montaña de Collado Negro.$b$bRecoge una carga de hierro y informa de vuelta a Darthalia en Villadorada.',
        'Los humanos de Hilskra han estado ofreciendo una resistencia imprevista. El problema parece ser que los lugareños están siendo armados por el herrero local. Necesitamos cortar todas las líneas de suministro.$b$bTu misión será ejecutar al herrero Verringtan. Asesina también a sus aprendices. Mientras estés allí, recoge una carga de hierro desde su almacén. Los suministros nos serán útiles cuando terminemos con la conquista de Hilskra y comencemos a arrasar el Litoral del Sur.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        529,
        'esES',
        'Misión cumplida,$c. Y lo hiciste con bastante habilidad, por cierto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 530 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        530,
        'esES',
        'La venganza de un marido',
        'Mate a Valdred Moray.$B$BTrae sus manos a Raleigh Andrean en la Suburbia.',
        'Valdred, una vez mi buen amigo, fue asesino de mi esposa. Aunque no puedo llorar, anhelo venganza. Si matas a Valdred y traes sus manos malditas, entonces te recompensaré.$B$BÚltimamente oí que se encontraba en la Muralla Grismano en el sur de Pinzontal Plata, intentando huir hacia el reino de Gilneas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        530,
        'esES',
        'Ah, bueno. Estas manos mataron a mi esposa, Deliah. La venganza por su muerte fue lo único que me importaba, y tú fuiste el instrumento de esa venganza.$b$bAquí, toma el anillo que devolviste antes. Deliah ha estado muerta para mí durante tanto tiempo, ese anillo es un juguete al que ya no deseo conservar. En su lugar, guardaré estas manos como recuerdo de la traición de mi amigo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 531 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        531,
        'esES',
        'Ryvin\'s Venganza',
        'Trae la cabeza de Ol\' Sooty a Vyrin Velozbruma en el Refugio Remontador.',
        '¡Luz! ¡No traigas cosas como esa al Refugio...! Es insalubre, inaceptable, i... i... insalubre!$b$bSolo ño que la saques de aquí, ¿vale? A nadie le interesa ver tu miserable trofeo, realmente!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        531,
        'esES',
        'Gracias por ayudarme con mi pequeño plan,$N. He estado deseando hacer algo al muchacho altanero y presuntuoso durante meses, y diría que hicimos un trabajo bastante bueno. Aquí, toma esto, lo has merecido.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 532 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        532,
        'esES',
        'Batalla de las Colinas Bravas',
        'Mate al Magistrado Burnside y 4 consejeros de los Collados Rojos. Destruye la Proclamación de los Collados Rojos. Roba el Registro Municipal de los Collados Rojos. Informa a Darthalia en Villadenubia después.',
        'La ciudad de Hinterllan está en desorden y creemos que pronto caerá. Sin embargo, debemos persistir en nuestra crueldad hasta que la basura humana sea borrada para siempre de los pies de las montañas.$b$bA pesar de sus pérdidas abrumadoras, los humanos se reúnen alrededor de su liderazgo y continúan luchando. Debemos eliminar a su líder, Magistrado Burnside, así como al consejo municipal. Destruye también su prestigiosa documento político, la Proclamación Hinterllan. Y mientras estés por allí, roba el registro de la ciudad.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        532,
        'esES',
        'Noticias de tus glorias en Hinterllan se extendieron rápidamente. Has hecho bien,$c.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 533 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        533,
        'esES',
        'Infiltración',
        'Obtén información sobre los movimientos de Gol\'dir para Krusk en Molino Tarren.',
        'Por fin empezamos a oír habla y rumor, encontrar pruebas de las movidas de Gol\'dir. Los humanos lo han estado trasladando por ahí, pero estamos acotando nuestro rastreo y centrándonos en el gran campamento del Sindicato justo al norte de aquí.$b$bVe allá,$n, e infórmate de todo lo que puedas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        533,
        'esES',
        'Finalmente, sabemos dónde está retenido Gol\'dir. El campamento en cuestión no está demasiado lejos de aquí, y esperamos que no estén tan bien preparados como la primera vez que nos capturaron.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 534 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (534, 'esES', '<SIN USAR>', '', '', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 535 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        535,
        'esES',
        'Valik',
        'Trae una taza de stout del Surestribujo a Valik en el campamento de la Sindecoordinada.',
        'Urgh... Herido y a punto de morir y enfrentado con el enemigo.$b$bNo hay duda de que me matarás de todos modos, pero si traes algo de stout de Southshore--vuestro tipo bebe, ¿no?--te contaré lo que quieres saber.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        535,
        'esES',
        'Dada mi próxima muerte, creo que puedo decir con seguridad que esto es el sabor más dulce que he probado... Aquí, toma esto, no me hará ningún bien cuando esté muerto.$B$BBueno, házmelo ya!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 536 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        536,
        'esES',
        'Por la costa',
        'Mate a 10 Conquistadores Amanasteris y a 10 Oracle Amanasteris para el Teniente Farren Orinelle en Suramar.',
        'Trasladado del servicio de guardia de Ventormenta a Southshore, un pueblo que debería haber sido abandonado según lo veo... El olor al puerto día y noche.$b$b¡No digamos ya de viejo Redpath! Me quiere que me ocupe de los murlocs. ¡Jajá!$b$bCasi no consigo levantarme para ir a algunos de los reductos de esos peces desbocados por las playas occidentales. Si vas en mi lugar y te ocupas de ellos, se lo agradecería.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        536,
        'esES',
        'Espero que esto sea suficiente para convencer a Redpath de que he—¡ah!—estado cumpliendo sus órdenes y librando Southshore del terrible y horrible peligro que suponen los aborígenes temidos de las aguas! Porque no podría haber mayor malvadidad que el desastre causado por peces demasiado grandes!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 537 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        537,
        'esES',
        'Consejo Oscuro',
        'Mate a 4 hechiceros sombra de Argus.$B$BTrae la cabeza de Nagaz a Magistrado Maleb en Southshore.',
        'La carta que me trajiste fue escrita por un ser que se llama Nagaz, miembro de la Argus Wake. No sé qué es esto último, pero si están aliados con el Sin\'dorei, deben ser una amenaza.$B$BQuiero que busques a Nagaz y a los Mages Sombras de la Argus mencionados en esa carta. Quiero que los encuentres y los mates.$B$BBusca en las Alturas, donde el Sin\'dorei es más fuerte. Está al norte de Strahnbrad.$B$BCon suerte, encontrarás a estos enviados de la Argus Wake allí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        537,
        'esES',
        'Bien hecho,$N. El Despertar de Argos no suena como un grupo al que nos gustaría ver operando la Sindicatura.$B$BY aunque puedas haber eliminado a su líder aquí, Nagaz era solo el sirviente de otro. El Despertar de Argos podría extenderse profundamente por el continente de Azeroth.$B$BO incluso el mundo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 538 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        538,
        'esES',
        'Sureste costero',
        'Habla con el Lectorato Dibbs en Suramar.',
        '$N. Si no te importa un viaje largo entonces tengo una tarea para ti, ayudar de nuevo a Ventormenta a llenar su biblioteca.$B$BEl antiguo reino de Alterac cayó después de la gran guerra y tenía una gran colección de libros. Es una tragedia que la ciudad esté en ruinas, pero aún más trágico es todo el conocimiento perdido! Debemos recuperar lo que podamos.$B$BSouthshore es el pueblo más cercano a los Ruinosos de Alterac. Ve allí y habla con el Loretamás Dibbs. Él te dirigirá hacia los ruinas, y a qué libros podrían encontrarse allí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        538,
        'esES',
        'Sí, recuerdo a Milton. Un librovormista, sin duda. ¡Que Dios lo bendiga!$B$BY tiene razón. Los Ruinosos de Alterac aún guardan conocimientos en peligro de perderse!$B$BLos ogros ahora habitan en Alterac, y no se preocupan mucho por el aprendizaje superior.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 539 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        539,
        'esES',
        'Batalla de las Colinas Bravas',
        'Mate al Jefe de las Vías Bonds y a 10 Mineros de los Collados Cielagallones, y informa de nuevo a Darthalia en Villadorada.',
        'El Registro de Ventormenta indica que la Mina Azuleta está bajo control de la Alianza. Además, la mina es una fuente primaria de hierro para los arsenales de la Alianza.$b$bAunque hemos dado un golpe decisivo a la ciudad de Ventormenta, la Alianza aún apoya y protege fervientemente la Mina Azuleta.$b$bLa mina se encuentra al sur de Ventormenta. Ve allí y mata al jefe de la mina, un humano llamado Bonds. También mata a sus mineros. Eso debería enviar un mensaje claro a la Alianza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        539,
        'esES',
        'La Siniestra Señora estará satisfecha cuando se enteré de que tiene una nueva mina desde la cual armará a sus soldados.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 540 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        540,
        'esES',
        'Conservando el Conocimiento',
        'Trae 5 Libros Recuperados y el Libro de Cuero Usado que contiene La Mano de Gri\'lek a la Loreadora Dibs en Bahía Sur.',
        'Esas bestias de los ogros ahora residen en los ruinosos restos de Alterac, y me estremezco al pensar en lo que estarán haciendo con esos libros preciados aún allí. Debes recuperar todo lo que puedas!$B$BEntra en los Ruinosos Restos de Alterac e investiga por tomos saqueados por los ogros. Trae consigo todo lo que encuentres y déjame verlo, pero busca especialmente un libro en particular: La Mano de Gri\'lek. Contiene leyendas antiguas de los trolls que debo aprender, y los Ruinosos Restos de Alterac fueron el último lugar conocido donde se encontraba una copia intacta de este libro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        540,
        'esES',
        'Oh, los obtuvisteis! Excelente! Debo comenzar con el estudio del Brazo de Gri\'lek inmediatamente!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 541 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        541,
        'esES',
        'Batalla de las Colinas Bravas',
        'Viaja hasta Dun Garok y mata 8 montañeses, 4 arqueros, 2 sacerdotes y el Capitán Hierrosierra y informa de vuelta a Darthalia en Villadorada.',
        'Enanos ayudando a los humanos? Malditos esos pequeños y sucios seres.$b$bPrueba la fuerza de esa tan llamada Alianza. Veremos qué ansiosos están esos pequeños golpeadores de tobillos para ayudar a los humanos una vez sientan nuestra ira. Sabemos exactamente dónde está su fortaleza en este territorio.$b$bHan establecido un cuartel general al sureste de las Tierras Altas, junto a la Muralla Thoradin, llamado Dun Garok. La misión final de esta batalla es asediar Dun Garok,$c. El capitán Hierrocolina, su líder, debe morir.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        541,
        'esES',
        'Your actions on the battlefield are worthy of the highest praise.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 542 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        542,
        'esES',
        'Vuelve a Milton',
        'Trae los Volumenes de Alterac a Milton Pila en Ventormenta.',
        'Necesito pasar algún tiempo estudiando el libro del Brazo de Gri\'lek que me trajo, aunque estoy seguro de que Milton está ansioso por recibir las otras copias recuperadas en la colección de Ventormenta.$B$BAquí tienes los libros que juntaste en los Ruinosos Restos de Alterac, empaquetados y catalogados. Úsalos para devolverlos a Milton Pila en Ventormenta y estoy seguro de que le agradecerá tu trabajo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        542,
        'esES',
        '¡Misericordia de los cielos! Mira estos! No puedo creer que hayan sobrevivido al caos de Alterac. Y todos esos ogros también!$B$BGracias,$N. Gracias mucho por ello! Has ayudado a preservar el conocimiento humano y has añadido majestuosidad a la Biblioteca Real de Ventormenta.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 543 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        543,
        'esES',
        'La Diadema Perenolde',
        'Trae la Diadema de Perenolde a Remington Ridgewell en Ventormenta.',
        'La Diadema Perenolde es un antiguo tesoro de los "nobles" Perenolde - la familia gobernante de Alterac antes de que ese reino cayera en ruinas. Se dice que fue elaborada por maestros joyeros en Ferrolarre, y adornada con las mejores esmeraldas.$B$BCuando Alterac fue destruida, la diadema desapareció, pero hay rumores de que un Mago Ogro, Grel\'borg el Avaro, encontró la diadema y ahora vagabundea por los Ruinosos Restos de Alterac buscando más tesoros.$B$BQueremos que ustedes la adquieran para nosotros.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        543,
        'esES',
        'Ah, esto es maravilloso. Por supuesto que habrá que limpiarlo, pero realmente te has superado,$N. Enviaré a alguien para que prepare la diadema y la coloque en nuestra colección con toda prisa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 544 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        544,
        'esES',
        'Escape de Prisión',
        'Encuentra a los traidores y recupera sus artefactos, luego vuelve a Magus Sombrasinca en Molino Tarren.',
        'Llegué a Muelartren para realizar investigaciones, pero ahora debo resolver una crisis. Verás, cuatro Forsaken huyeron de la Subciudad hace unos meses. Se alejaron de sus compañeros, pero lo peor... ¡robaron a la Oscura Dama!$B$BEstos ladrones irrumpieron en un almacén seguro y se llevaron cuatro artefactos, elementos que nuestros apotecarios necesitaban para ciertas investigaciones. Sylvanas quiere que estos artefactos sean devueltos.$B$BLos ladrones huyeron de la Subciudad a Dalaran, y esos magos los cuarentenaron en el Campamento de Internamiento del Lago Lordamere.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        544,
        'esES',
        'Has realizado un gran servicio para los Perdidos,$N. Estos artefactos habían sido extrañados mucho.$b$bY es bueno oír que Kegan y otros traicioneros han encontrado justicia.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 545 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        545,
        'esES',
        'Patrullas de Dalaran',
        'Mate a 6 Sumoners de Dalah y a 12 Esclavos Elementales, luego vuelve a Magus Vacilumbra en Molino Tarren.',
        'Los hechiceros de Dalaran construyeron una vasta y mágica cúpula alrededor del corazón de su ciudad. Algunos creen que fue para protegerse de la violencia de estos tiempos, mientras que otros afirman que simplemente querían soledad, para estudiar e intrigar.$B$BNo me importa cuál fuera el motivo. Lo que sí me importa es que los confines ruinosos de su ciudad pueden ocultar tesoros mágicos valiosos.$B$BPero la zona está patrullada por los hechiceros y sus esclavos elementales.$B$BAsí que mátalos, y vuelve cuando sus números hayan sido suficientemente reducidos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        545,
        'esES',
        'Muy bien. Esas ruinas deberían estar ahora lo suficientemente seguras para explorarlas, si se es precavido.$B$BGracias,$N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 546 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        546,
        'esES',
        'Recuerdos de la Muerte',
        'Deathguard Samsa de Molino Tarren quiere 30 Calaveras de Humano de las Hidalgías.',
        'Oigo que te enlistaste con Darthalia para declarar la guerra a los humanos de Hilskra. . .$b$b%Mientras tú estás allí disfrutando todo el tiempo —esquilmando a los humanos, saqueando el pueblo, terrorizando a personas inocentes— yo estoy atrapado aquí en la Torre del Trueno, custodiando.$b$b%Quizás me tendrás compasión como antiguo Guardián de la Muerte? Verás, recojo calaveras humanas. Y tú vas a estar luchando contra los humanos durante mucho tiempo. A lo largo de tu larga batalla, tráeme 30 calaveras y haré que valga la pena para ti.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        546,
        'esES',
        'Valiosos cráneos! ¡Tan hermosos! Te debo como prometí,$N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 547 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        547,
        'esES',
        'Espada de Humbert',
        'Recupera la espada del Guardián Muerto Humbert en Dun Garok y devuélvela a él en Molinos de Tarren.',
        'El Alto Ejecutor Darthalia me envió para vigilar Dun Garok desde lejos. Me había establecido en un campamento justo fuera de la vista. Pero cuando llegó la mañana y tuve que hervir agua, salí a recoger madera para hacer fuego.$b$bAl regresar al campamento, descubrí que mi equipo había desaparecido.$b$bAparentemente algunos espias enanos de Dun Garok habían pasado por allí y se lo habían llevado. Necesito mi espada! Si puedes recuperármela estaré muy agradecido. Hay tantos enanos ahí... será bastante difícil encontrar al sucio ladrón que la robó.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        547,
        'esES',
        'Lo encontraste!$b$bAh, me siento tan completo con mi preciosa espada en la mano. Muchas gracias a ti!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 548 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        548,
        'esES',
        'Collar de Piedra Sanguínea',
        '',
        'Este iniciará la cadena de quests del Amuleto de la Pedra Roja...<NYI>',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 549 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        549,
        'esES',
        'Se busca: Personal del sindicato',
        'Mate a 10 Asesinos del Sindicato y a 10 Vigilantes del Sindicato. Regresa a Altoexecutora Darthalia en Molino de Tarren para tu recompensa.',
        'Por la autoridad de Lady Sylvanas, todos los miembros de la organización conocida como el Sindicato son Se busca muertos. Aquellos que sean llevados a custodia o tomados prisioneros serán ejecutados sin dilación alguna. Actualmente se sabe que están amasando en los ruinosos confines de Durnholde, al sureste de Molino Tarren.$b$bSe ofrece una recompensa generosa a todos aquellos que presenten pruebas de sus acciones ante el Alto Ejecutor Darthalia.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        549,
        'esES',
        'Excelente,$c. A esta tasa, el molestia del Sindicato será expulsado de la tierra en poco tiempo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 550 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        550,
        'esES',
        'Batalla de las Colinas Bravas',
        'Entrega la Comendación Sellada de Darthalia a Bragor Mano de Sangre en la Suburbana.',
        'Porque luchaste con tanto valor y perseverancia en la Batalla de Hilskar, he redactado esta recomendación, alabando tus hazañas en combate para que el alto mando las reconozca.$b$bDirígete a Bragor Sanguefist en la Suburbana. Ve con orgullo,$c.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        550,
        'esES',
        'Así que tú eres el infame$cque propinó un golpe tan decisivo contra las fuerzas de la Alianza en los Páramos de Poniente? Se hablaba rápidamente de tus gloriosas hazañas en la Suburbia. Si continúas mostrando tal liderazgo y experticia en batalla,$b$btendrás un futuro brillante entre las filas de la Señora Oscura.$b$bMientras nuestro principal peligro es el ejército del Hacedor de Cadaveres que desciende desde el norte, el problema humano sigue obstaculizando nuestros planes de batalla. Sin embargo, has demostrado que los humanos pueden y caerán.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 551 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        551,
        'esES',
        'El Pergamino Enchamfetamado',
        'Dirígete al Libramento Dibbs con el Pergamino Enchamfetamado en las Riberas del Sur de los Montes de Hilsbra.',
        'Este pergamino está encantado con un hechizo, volviéndolo ilegible. Pero una palabra en lo alto del papel puede leerse:$B$B$BNagaz$B$B',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        551,
        'esES',
        'Más notas encriptadas?$B$BMe gustaría tener el talento para desencriptar todos esos extraños trozos de escritura que caen desde Alterac. Pero temo no poseer el conocimiento necesario.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 552 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        552,
        'esES',
        'Revancha de Helcular',
        'Recupera la Varita de Helcular del Yeti y devuélvemela a Novicio Thaivand en Molino Tarren.',
        'Maestro Helcular estaba a punto de completar su transformación en un Lich cuando una turba humana descubrió su guarida mágica en las colinas y le mató brutalmente.$b$bTan poco respeto hacia el gran mago es inaceptable. Como su aprendiz, veré asegurado que las lluvias de venganza caigan sobre la ciudad de Southshore.$b$bNecesitaremos primero la Varca de Helcular. Los Yetis se apoderaron de su guarida ritual. Sin duda alguna, uno de los animales tiene la varca.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (552, 'esES', 'Lo encontraste! ¡Espléndido,$N!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 553 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        553,
        'esES',
        'Revancha de Helcular',
        'Carga la Varita de Helcular con el poder de la Flor del Ázal, Flor del Veraz y la Flor del Uzel.$b$bEmpuja la varita cargada en el ataúd de Helcular en Bahía Sur.',
        'Aquí, toma el Cetro de Helcular. Lo necesitarás.$b$bHelcular forjó 3 hogueras ceremoniales como parte de su más poderosa hechicería. El Fuego de Azel y el Fuego de Veraz se encuentran en las Cuevas del Pie Montañoso. El Fuego de Uzel está en una cueva situada sobre estas, más al norte en los montes.$b$bEl Cetro de Helcular debe cargarse con cada uno de los tres fuegos. Una vez que el ritual esté completo, introduce el cetro en la tumba de Helcular en Southshore, la fuertemente vigilada ciudad humana del sur. ¡La venganza será nuestra!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        553,
        'esES',
        'Un gran estruendo proviene del suelo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 554 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        554,
        'esES',
        'Desifrado de Ventormenta',
        'Dirígete al Cartucho Encantado con el Geólogo Stormpike en Forja de Hierro.',
        'El Prospecto Picormuerto es un maestro en la decodificación y el descifrado. Si le traes el pergamino que encontraste, entonces con suerte podrá darte alguna explicación sobre él. Picormuerto actualmente está estudiando en las instalaciones principales de los Prospectos en Forja de Hierro.$B$BY cuando lo veas, dile que hablé contigo - he estado enviándole bastante trabajo estos días.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        554,
        'esES',
        'Una decisión sabia. No creo que exista otro erudito con las habilidades para traducir este rollo. Y si sus contenidos resultan interesantes, no te preocupes. Te enviaré una invitación.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 555 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        555,
        'esES',
        'Souvenir de tortuga calmante',
        'Trae 10 trozos de Carne de Tortuga al Chef Jessen en Bahía Sur.',
        'Si hay una cosa que aprenderás sobre Southshore es que tenemos algunas de la mejor cocina al norte de Ventormenta!$b$bPor ejemplo, mi receta secreta para Bisque de Tortuga. He conocido gente que viaja desde incluso Villadorada solo por disfrutar un cuenco. Hablando del tema, no he podido hacerlo últimamente. Antes solía ir hasta Dalaran a Lake Lordamere a cazar Colmillosnap, pero ahora es demasiado peligroso. Si me traes algunos Carne de Tortuga desde los Colmillosnap al norte, te haré un buen plato!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        555,
        'esES',
        'Todos estarán tan contentos: el Bisque de Tortuga Aliviante del Chef Jessen vuelve a servirse!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 556 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        556,
        'esES',
        'Pedazos de Piedra',
        'Trae 10 Tokenes de Piedra Usadas a Custodio Bel\'varil en Molino Tarren.',
        'Un talento notorio de los hechiceros de Dalaran es su familiaridad con los elementales: criaturas poderosas provenientes de otras dimensiones. Los hechiceros utilizan tokens mágicos como medio para controlar a estos elementales. El Magus Voidglare le gustaría algunos de estos tokens para estudiar.$B$BEntra en las tierras de los hechiceros de Dalaran, al oeste de Las Hidalgas, y recoge los tokens.$B$BPodrías encontrar los tokens en cualquier ciudadano de Dalaran, pero sugiero cazarlos en el campo de internamiento. Es más seguro que Dalaran mismo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        556,
        'esES',
        'Estos servirán perfectamente. Aunque su magia parece haberse debilitado, sería mejor que los primeros experimentos del Magnífico fueran con especímenes inactivos como estos.$b$bGracias,$N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 557 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        557,
        'esES',
        'Braceros de Enlazado',
        'Trae 4 Cremalleras de Enlazamiento de Tierra a Conservadora Bel\'varil en Molino Tarren.',
        'El Mago estará ocupado estudiando esos tokens de piedra que has recogido, pero sé que eventualmente querrá ejemplos de su contraparte: los braceros de atadura. Estos se colocan en las muñecas de los elementales reales y los atan al servicio del hechicero.$B$BCaza elementales en los ruinosos restos de Dalaran e íntegra sus Braceros de Atadura a la Tierra, y el Mago estará satisfecho.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        557,
        'esES',
        'Los encontrasteis. Confío que los elementales de los cuales os habéis quitado estos braceros fueran amables?$b$bHm... la muerte no solo ha paralizado mi corazón, sino que también me ha robado el sentido del humor, parece ser.$b$bBien gracias,$N. Servís al Magus y por ende a la Oscura Señora muy bien.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 558 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        558,
        'esES',
        'Autógrafo de Jaina',
        'Viaja a Theramor para ver si puedes obtener el autógrafo de la lady Jaina Orgullosa para tu tutor.',
        'Se dice que la Señora Jaina Proudmoore en Theramore es una de las héroes más grandes que ha tenido la Alianza. Cuando crezca, quiero ser un héroe de la Alianza también!$B$B¿Conoces a Jaina,$N? ¿Podrías hacerme un favor, por favor? ¿Podrías conseguirle una autógrafa para mí? No sé cómo pedírselo y probablemente esté demasiado ocupada con alguien como yo... pero tú! ¡Eres un aventurero igual que ella! Estoy seguro de que te la daría fácil!$B$BPor favor?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        558,
        'esES',
        '¡WOW! ¡Me has traído el autógrafo de Lady Jaina! Gracias muchísimas! Y wow... escribió una nota personal aquí - para mí! Sabía que estaría totalmente guay, y quizás algún día le agradeceré yo mismo... cuando sea un héroe del Alianza!$B$BEres el mejor,$N. Gracias por ser tan amable conmigo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 559 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        559,
        'esES',
        'Demostración de Farren',
        'Recoge 10 Cabezas de Murgliz del murgliz que hay en la Zona Oeste para el Teniente Farren Orinelle en Bahía Sur.',
        '¿Te lo crees,$n? Redpath no estaba satisfecho con todos los murlocs que matamos—oh, ahora, no seas modesto, tú tuviste algo que ver en ello. Ahora quiere que le traiga pruebas de los muertos, cortando cabezas de murloc frías y viscosas para presentarle a su aprobación.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        559,
        'esES',
        'Oh por el Amor de la Luz… están esparciendo líquido en el suelo.$b$bNo puedo soportar tocar esas cosas, créeme. Los pescados son bien buenos, pero cuando crecen piernas y empiezan a caminar por ahí... No he comido un pescado en semanas, ¡y en Southshore eso significa que no comes mucho!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 560 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        560,
        'esES',
        'Demostración de Farren',
        'Entrega el saco de cabezas de murlocs al Teniente Rojocampo en Bahía Sur.',
        'Sabes,$n, realmente preferiría no llevar estas cabezas... Ya que ya tienes un agarre sobre ellas, ¿me harías el favor de entregarlas a Redpath?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        560,
        'esES',
        '¿Eres el muchacho de Farren?$b$bSi ayudaste a Farren a conseguir estas cabezas, entonces gracias. Surcosteal necesita trabajadores duros y esfuerzo para mantener su protección.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 561 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        561,
        'esES',
        'Demostración de Farren',
        'Habla con Teniente Farren Orinelle en Bahía Sur.',
        'Por favor, avísale al Teniente Orinelle que le gustaría que enfocara sus esfuerzos en los nagas que atormentan la Costa Este. Cuando tenga resultados, ÚNETE A MÍ EN PERSONA para informarme de ellos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        561,
        'esES',
        'Los nagas, ¿eh? Redpath debe haber recibido la misma información que yo... Jaja! No obtendrá una promoción gracias a mi esfuerzo. Permíteme explicarlo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 562 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        562,
        'esES',
        'Ventormenta ¡Ho!',
        'Mate a 10 Guardacostas Espinaespada y a 10 Sirenas Espinaespada para el Teniente Farren Orinelle en Suramar.',
        'Mi antiguo mentor en la guardia de Ventormenta envió un mensaje a mi que el Alto Comando Aliado se preocupa por la amenaza que representan las naga. Según lo que él ha oído, hay buenas posibilidades de promoción--o al menos reasignación--para cualquiera que demuestre ser valioso en este asunto.$b$bSolo hay un pequeño problema... no puedo manejar a las naga,$n. Oh claro, podría disolver una pelea borrachera en el tabernario o sacar de allí a un mendigo belicoso, pero las naga son demasiado para mí. Tienes que ayudarme,$n!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        562,
        'esES',
        'Con las nagas derrotadas en Suramar, estaré entre los primeros para ser reasignado. Podré volver a Ventormenta... alejarme de este puerto abandonado por la Luz.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 563 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        563,
        'esES',
        'Asignación de nuevo rol',
        'Entrega el informe de Farren al Teniente Coronel Samuelson en la Torre de Ventormenta.',
        'No debería ser un problema que mi informe sea leído. El nuevo capitán de la guardia, el mayor Samuelson, fue mi mentor mientras estaba estacionado en Ventormenta. Debería darle más que suficiente motivo para que me trasladen de vuelta a la ciudad. Aunque necesitaré que lleves mi informe hasta él... no querría que viejo Redpath se enterara.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        563,
        'esES',
        '¿Qué es esto? Ah... así que mi discípulo atento se ha aplicado al problema de las nagas en Bahía Sur. Gracias por traerme esto, ciertamente lo tomaré en cuenta cuando revise los asignamientos de personal el próximo mes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 564 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        564,
        'esES',
        'Amenaza costosa',
        'Darren Malvuelo de Southshore quiere que mates 8 Leones Montañeses y 10 Leones Montañeses Torpes.',
        'No hay nada que me moleste más que perder estos hermosos caballos. Y créeme, entre esos molestos criaturas undead, la banda del Syndicato y todos esos malhechores sin remedio que vagan por aquí, hemos perdido bastante.$b$bPero juro en el nombre de mi viejo abuelo que no hay mayor amenaza para nuestros caballos que los Leones Monteses en Alterac. Siempre bajando de las colinas y complicándome la vida!$b$b¿Te consideras un héroe? Pues entonces haz algo al respecto!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        564,
        'esES',
        '¡No es gran cosa! ¡Deberías haber encontrado un héroe de guerra regular desde el principio para cuidar de esos bestias. Te habrías hecho orgulloso a tu padre,$N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 565 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        565,
        'esES',
        'Capa de Pelo de Yetí de Bartolo',
        'Trae a Bartolo Ginsetti de Southshore un hilo de lana, una capa de montañés, hilo fino y 10 bultos de pelaje de yeti.',
        'Yo, el gran Bartolo, te haré la famosa prenda de piel de Yeti, capa del Pacto, para ti!$b$bRecorre el planeta y consigue una mejor capa, ¡te desafío! Oh, espera, ¿qué es eso, pequeño$r?  "Bartolo, no hay capa más fina!" Sí, sí! Eso lo he oído antes.$b$bNecesito un Bolillo de Lana, una Capa del Hombre de la Colina hecha por un hábil artesano en cuero, Hilo Fin y, por supuesto, Piel de Yeti. Trae estos elementos a mí y serás un cliente feliz!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        565,
        'esES',
        'Ahora es el momento para que el gran Bartolo ejerza su magia! No necesito varita de ningún hechicero, ni$c\'s astilla mágica. Porque yo, el gran Bartolo, trabajo la magia con una simple aguja y hilo!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 566 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        566,
        'esES',
        'Se busca: Barón Vardus',
        'Mate al Conde Vardus y entrega su cabeza a la Alta Ejecutora Darthalia en Molino Tarren.',
        'Por orden del Alto Ejecutor Darthalia, el humano conocido como Barón Vardus es Se busca por crímenes contra los Forsaken. Vardus se conoce como un miembro de alto rango de la organización conocida como el Sindicato.$b$bFue últimomente localizado en las Alturas en las Montañas Alterac, al norte de Molino Tarren.$b$bSe busca su muerte. Trae pruebas de su fin a Alto Ejecutor Darthalia para reclamar el premio.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        566,
        'esES',
        'Trabajo productivo realizas,$N. Con el barón Vardus muerto, el número de líderes del Sindicato disminuye. Su resistencia e irritación serán breves.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 567 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        567,
        'esES',
        'Peligroso!',
        'La Alta Ejecutora Darthalia de Molino Tarren ofrece una recompensa por el clerk Horrace Whitesteed, al ciudadano Wilkes, al minero Hackett y a la granjera Kalaba.',
        'Peligroso!$b$bLos siguientes humanos de Hilskar se han declarado peligrosos y están marcados para una recompensa por el Alto Ejecutor Darthalia:$b$bCajero Horrace Blancoestaca. Se busca por asesinar a Guardia de la Muerte Toma.$b$bCiudadano Wilkes. Se busca por asesinar a Apotecario Eli.$b$bMinero Hackett. Se busca por el ataque sorpresa contra suministros del Subciudad__.$b$bCampesino Kalaba. Se busca por el asalto de suministros desde la Subciudad__.$b$bTodos estos enemigos están escondidos y será difícil encontrarlos. Una recompensa se otorgará al informar su muerte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        567,
        'esES',
        'Eres bastante la recompensa,$c. Muy bien hecho.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 568 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        568,
        'esES',
        'La Defensa de Grom\'gol',
        'El Comandante Aggro\'gosh del campamento base Grom\'gol quiere que elimines 15 Raptores Colaazada.',
        'Throm\'ka,$c!$b$bTu llegada a Grom\'gol es muy oportuna. Como comandante del campamento base del Jefe de Guerra aquí en la selva, estoy honradamente obligado a garantizar la seguridad de todos los miembros de la Horda. Nuestra misión para proporcionar una cadena segura de suministro hacia Stonard está siendo obstaculizada por algunos de los habitantes locales.$b$bTe encargo que reduzcas significativamente la población de rapaces fuera de Grom\'gol. Una vez que hayas logrado progresos notables, vuelve a informarme para una nueva asignación.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        568,
        'esES',
        'Tu deber ha sido cumplido con honra,$c.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 569 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        569,
        'esES',
        'La Defensa de Grom\'gol',
        'El Comandante Aggro\'gosh del campamento base Grom\'gol quiere que mates 10 brutos ogro y 5 médicos bruja ogro.',
        'Cuando llegamos por primera vez a esta selva no teníamos intención de declarar guerra a las tribus locales. Nuestra misión para suministrar Stonard es de la mayor prioridad. Pero han surgido complicaciones. Un grupo local de ogros ha ocupado los Ruinosos de Mizjah, al sureste de Grom\'gol. A pesar de advertirles, continúan emboscarnos nuestras caravanas de suministros.$b$bTe pongo encargado de resolver esta situación con esos ogros incooperativos.$b$bViaja a los Ruinosos y trata de expulsarlos del área. Al menos enviará un claro mensaje.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        569,
        'esES',
        'Bien hecho. Has servido al Gran Mando con honra.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 570 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        570,
        'esES',
        'Encantamiento de Mok\'thardin',
        'El Guardián de la Oscuridad Mok\'thardin en el campo-base de Grom\'gol quiere 8 Cazashumbas y un Mandíbula Pura de Tigre.',
        'La potencia de la magia del bosque debe ser reconocida y luego dominada por la Horda. Mis rituales han sido exitosos hasta ahora. Puedo conjurar encantamientos muy poderosos. Para ti, valiente$c, haré un objeto especial en verdad.$b$bTrae a mí algunas garras de Pantera Sombrasalvo junto con una mandíbula de Tigre. No cualquier mandíbula servirá. Debe estar en perfecto estado.$b$bLos animales se esconden por todo el bosque, pero encontrarás algunos cerca, justo al otro lado del río desde las Ruinas de Mizjah hacia el sureste.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        570,
        'esES',
        'Tu conocimiento del bosque es fuerte,$N. Estos ejemplares serán perfectos. Agradeceré a los espíritus por sacrificar tales bestias excelentes para la causa de la Horda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 571 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        571,
        'esES',
        'Encantamiento de Mok\'thardin',
        'Trae un Perdiguero Viejo a la Gran Sabia Mok\'thardin en Grom\'gol.',
        'Lo que necesito de ti ahora será muy difícil de obtener.$b$bPara mantener todos estos plumes, garras y el colmillo puro en su lugar, requiero un hilo mágico. Solo una sinew de gorila anciano funcionará.$b$bSolo podrás encontrar uno en un Gorila de la Selva del Vaho Antiguo. Se sabe que pastan hacia el este de Bahía Botín.$b$bLa sinew debe ser perfecta. Podría llevar varios asesinatos tuyo para encontrar exactamente lo que necesito, pero será bien merecido la caza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        571,
        'esES',
        'Una fibra muscular muy ideal,$N. Tus esfuerzos rendirá frutos pronto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 572 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        572,
        'esES',
        'Encantamiento de Mok\'thardin',
        'Trae 10 plumas de Buscador Selvaje a la Profeta Lejos Mok\'thardin en el campamento-base Grom\'gol.',
        'Los objetos que recogiste de las bestias felinas del Valle solo son la primera exigencia para un objeto mágico poderoso. Estos pequeños trofeos de la selva combinados con mi ritual shamanista te proporcionarán una herramienta muy útil para ayudar a la Horda y al Jefe de Guerra.$b$bPero ahora debes recoger por mí algunas Plumas del Buscador de Selva. Las plumas se encuentran tradicionalmente en las muñequeras de los bestias. Encontrarás un clan de raptores directamente al sur de Grom\'gol, no muy lejos del gran aréna.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        572,
        'esES',
        'Más que excelente. Los prepararé inmediatamente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 573 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        573,
        'esES',
        'Encantamiento de Mok\'thardin',
        'El Guardián Visionario Mok\'thardin de Grom\'gol necesita agua del Manantial Sagrado. También te pide que elimines a 10 Exploradoras Nagas.',
        'Se necesita solo un reagente final para completar el encantamiento.$b$bAl sur, hacia la costa occidental, sobre las rocas escarpadas, se encuentra una Fuente Sagrada. Esta fuente es objeto de gran conflicto entre los eruditos religiosos y místicos. Cada raza en Azeroth afirma que las aguas de esta fuente fueron santificadas para su pueblo.$b$bMi última petición: tráeme Agua de Fuente Sagrada. Ten cuidado. Una expedición de exploradoras nagas se ha acercado a la fuente. Tendrán que ser enfrentadas también.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        573,
        'esES',
        'Con este Agua Sagrada del Manantial el collar ceremonial está listo para ser encantado.$B$BPorta esto con orgullo,$N, en nombre del Jefe de Guerra y en defensa de la poderosa Horda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 574 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        574,
        'esES',
        'Fuerzas Especiales',
        'Mate a 10 Komandos Kurzen y 6 Comprimidores de Cabezas Kurzen.$B$BInforma al Teniente Doren en el Cuartel General de los Rebeldes.',
        'Ahora que muchas de sus tropas regulares están reducidas, debes enfrentarte a sus fuerzas altamente entrenadas. Cuando no están en el salvaje matando a nuestros soldados rebeldes, se encuentran profundamente al fondo del Complicado Kurzen, en una cueva que llaman Almacén.$B$BConozco personalmente muchas de las tropas de Kurzen, y sé que son habilidosas, leales y crueles. Este no es un tarea fácil la que te pongo$N.$B$BUna vez que los derribes, informa al Teniente Doren, mi oficial superior. Él querrá tu informe personalmente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        574,
        'esES',
        '$N. Sargento Yohwa confiaba en tus habilidades, y yo también confío en ella. La derrota que has conseguido contra las fuerzas de Kurzen casi es demasiado para esperar. Había temido que los rebeldes estábamos solos, y solos nunca podríamos enfrentarnos al genio del Coronel.$b$bQuizás aún quede alguna esperanza para nuestra supervivencia.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 575 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        575,
        'esES',
        'Oferta y Demanda',
        'Trae 2 pieles grandes de crocolafluvial a Drizzlik en Bahía Botines.',
        '"El mejor artesano de cuero del Mar del Sur y los viejos y nuevos mundos." Eso me llaman a mí. ¡Yo! Drizzlik! El mejor ar... Ahum. Bueno.$b$bMis productos en cuero son conocidos por todo el mundo como los más exquisitos, una elección para connoisseurs![1]$b$bAcabo de recibir un pedido del Director Riddlevox de la Unión de Artesanos para una docena de sus botas favoritas de línea Excelsior. De hecho, nuestras mejores ventas.[2]$b$bPara empezar con la forma básica, necesitaré pieles de crocolisco desde los lagartos del río en el norte de Stranglethorn.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        575,
        'esES',
        'Estas pieles deberían servir. La calidad no es muy importante dada que formarán la capa interna de las botas, pero aún así es importante que sean cómodas.$b$bSi son un poco demasiado rígidas, usaré',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 576 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        576,
        'esES',
        'Fíjate bien',
        'Dizzy Unojerme en el Puerto del Botín quiere que recupere su ojo del Barcosangre Pirata.',
        '¡Ahí va! ¿Quién es ese?$b$bArgh, sin mi ojo especial encantado soy inútil. Ya fue mal suficiente perder mis ojos en batalla por primera vez! Pero por algún capricho del destino llegamos a Menethil y un mago viajero me encantó un ojo de cristal especial que me permitió ver nuevamente.$b$bLa noche pasada, terminé siendo sorprendido por algunos Barcosangre en mi salida. Me quitaron el ojo, lo hicieron! Parece ser que esos tipos han encontrado su camino hasta Bahía Botín.$b$bAyuda a este viejo perro del mar devolviendo mi ojo?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        576,
        'esES',
        'Temblan mis troncos y tronco mi temblores! ¡Eso es hermoso ojo tuyo! Vamos a ver si aún encaja.$b$b$Noh! ¡Vaya, puedo verlo claramente!!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 577 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        577,
        'esES',
        'Algunos Componentes Faltantes',
        'Trae 5 pieles de Crocolisk Chupaflecos a Drizzlik en Bahía Botines.',
        'Bueno, he trabajado el esbozo básico de las botas y van saliendo bien, pero los cueros que trajiste no serán suficientes para las capas internas.$b$b"¿Qué vamos a hacer, Drizzlik?" Sin duda esa será tu pregunta, y bueno, ¿no te resulta afortunado que estés hablando con Drizzlik? Porque él va a contarte lo que vamos a hacer!$b$bLas capas internas nunca realmente se verán, así que simplemente nos serviremos de algunos cueros más gruesos y baratos de los lagartos alrededor del Lago Nazferiti para completar las botas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        577,
        'esES',
        'Mis botas... son como salchichas,$N. ¡Miren lo bien que lucen! Y el sabor es genial también. Les digo que están rellenas con los ingredientes y carnes más finos, y cuando las comes, te encantan.$b$bEs mejor —y más divertido— si simplemente me tienes por palabra y no preguntas demasiado detenidamente lo que realmente hay dentro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 578 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        578,
        'esES',
        'La Piedra de las Mareas',
        'Encuentra la isla fantasmagórica para el Conde Revilgaz en Bahía Botines.',
        'Si efectivamente hay un hechicero gnomo y elementales de agua acechando la isla, podría significar que la Piedra de las Mareas puede ser mía!$b$bQuiero que localices esta isla encantada... averigües qué está pasando. Oh, y si te interesa saber más sobre la Piedra de las Mareas, lleva este guión a la Biblioteca de Ventormenta, allí deberían poder darte una copia del libro en el que primero descubrí la leyenda.$b$b¿Podría ser que Gazban realmente haya descubierto la Piedra...?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        578,
        'esES',
        '¡Así que las historias eran ciertas! Increíble!$B$BSin embargo, necesitaremos encontrar una manera de vencer el maleficio de la Piedra de las Mareas si queremos recuperarla. El maleficio es asunto mágico, necesitará uno de esos brujos para ayudarnos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 579 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        579,
        'esES',
        'Biblioteca de Ventormenta',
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
        579,
        'esES',
        '¿Alguna de estas títulos te interesa,$N?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 580 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        580,
        'esES',
        'Grog Perdido de Whiskey Slim',
        'Whiskey Slim en Villadorada quiere que le traigas las botellas del Vino del Ocaso que perdió.',
        'Estábamos arreglando el mástil principal con algo de fuerza en los Acantilados del Mirador, justo al otro lado de las Hinterlands. Pensaba que el mar nos iba a engullir por completo.$b$b¡El viejo Flaco sabe todo sobre coraje líquido!  El capitán tenía una caja de Vino Port Pupellyverbos que habíamos saqueado a un pirata en camino a Ventormenta.$b$bAsí que cuando ese temporal llegó desde las Hinterlands, me lancé al grog. Una gran ola nos alcanzó y arrojó los botellas por la borda. Si no te ayudas a recuperarlas, el capitán va a darme un buen castigo!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        580,
        'esES',
        'Temblan mis maderos! ¡Os encontrasteis la bebida del Capitán!$b$bTe debo una gran cantidad, amigo.$b$bParece que se avecina un temporal. Tal vez me mantendré calentito con uno de estos recipientes mientras esperamos a que pase....',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 581 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        581,
        'esES',
        'Se busca a Yenniku',
        'Trae 9 Mandíbulas de Sangreescama a Nimboya en el Cuartel General Grom\'gol.',
        'A una condena, hay. Una condena para el hijo más joven de mi jefe, Yenniku. Como es costumbre entre nuestro pueblo, le entregamos a los Trolls Gurubashi de Zul\'Gurub, pero después que mi tribu, la Tribu Espinita Oscura, partió junto al Orco Thrall, pobre Yenniku nos fue perdido. Fui enviado desde Orgrimmar distante, de vuelta a Stranglethorn, para buscar el hijo de mi jefe.$B$BY creo que la Tribu Escamasanguíneas tiene a él.$B$BSi me ayudarás, entonces busca a los Escamasanguíneas. Puedes encontrarlos hacia el norte. Reúne sus colmillos y vuelve a mí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        581,
        'esES',
        'Estos son buenos colmillos,$N. Demuéstras que tienes la fuerza para cazar a los Sanguestros.$b$bY eso es bueno, porque aún no has terminado de cazalos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 582 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        582,
        'esES',
        'Caza-cabezas',
        'Trae 20 Cabezas Secas a Nimboya en el Cuartel General de Grom\'gol.',
        'Debemos averiguar si Yenniku está muerta.$B$BMat a los Cabecilleros Sangreescama y roba sus Cabezas Enfermeras. Debes recoger muchas, muchas cabezas, e inspeccionaré las para asegurarme de que la cabeza de Yenniku no esté entre ellas.$B$BY si Yenniku fue asesinada por los Cabecilleros Sangreescama, entonces caiga una maldición de 600 años sobre el espíritu del jefe, Gan\'zulah!$B$BVe,$N. Puedes encontrar a muchos Cabecilleros en las ruinas de Zuuldaia y Zul\'Kunda, junto a la costa al norte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        582,
        'esES',
        'Gracias,$N. Inspeccionaré estas cabezas para asegurarme de que pobre Yenniku no fue objeto del hacha del cazacabezas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 583 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        583,
        'esES',
        'Bienvenido a la Selva',
        'Speak with Hemet Nesingwary Jr.',
        '¡Bienvenido a Stranglethorn!$b$bPosiblemente no te des cuenta de esto, pero ese enano allí es el hijo del único Hemet Nesingwary, un renombrado héroe de guerra de la Alianza y maestro cazador de grandes presas. Como su padre, no suele ser muy acogedor con extraños en su campamento, pero pareces haber visto bastante acción en tu vida,$c.$b$bVe a hablar con él. Es un trozo del viejo bloque, así que perhaps puede darte algunos consejos sobre la caza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        583,
        'esES',
        'Muy agradable conocerte,$N. No había visto un$cpor estos parajes hace tiempo.$b$bMe he instalado con esta expedición con una finalidad: cazar un gran y esquivo monstruo. Dado que eres un héroe de cierto renombre, estoy dispuesto a permitirte participar en la cacería, pero primero debes demostrar tu valía.$b$bTe enseñaré los modos del asesinato de rapaces. Ajeck te entrenará para la caza de tigres. Y el Señor Erlgadin es un maestro en la rastreo de panteras.$b$bPrueba tu habilidad y entonces podrás formar parte de la gran cacería.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 584 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        584,
        'esES',
        'Clan Sangueescama Jefes',
        'Trae la cabeza de Gan\'zulah y la cabeza de Nezzliok al caldero burbujeante en el Campamento Básico Grom\'gol.',
        'Yenniku no estaba entre las cabezas, y agradezco al Gran Serpiente por ello. Pero seguimos sin encontrarlo.$B$BDebemos conocer la verdad, y temo que solo el jefe de los Sanguestocara y su brujo lo sepan. Son enemigos del Clan Oscuro y no hablarán libremente, así que debemos forzarles a confesar con sus propias cabezas!$B$BTraedme las cabezas de Gan\'zulah y Nezzliok el Terrífico y colocalas dentro de esta caldero.$B$BEstán profundamente en Zul\'Kunda. Traed sus cabezas...entonces les hará hablar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        584,
        'esES',
        'Colocas las cabezas de Gan\'zulah y Nezzliok dentro de la calderilla...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 585 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        585,
        'esES',
        'Hablando con Nezzliok',
        'Trae un trofeo de la Batalia Mah\', un trofeo de la Ziata Jai y un trofeo de la Zul Mamwe al Calderón Burbujeante en el Cuartel General de Grom\'gol.',
        '<La cabeza de Nezzliok habla>.$B$BEs cierto. Sé donde fue llevado el niño de los Darkspears. Hiciste lo imposible y me has encasillado, pero no diré nada sin una compensación!$B$BLos Sangreescamas luchan contra los Cráneosrotos. Para ganar mi favor, roba 3 cráneos de trofeo a los Cráneosrotos y ñúelalos aquí con nosotros, para que mi espíritu tenga esclavos en el Nether. Uno de esos cráneos debe ser del pila de trofeos en Balia\'mah, otro de Ziata\'jai, y el último de Zul\'Mamwe.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        585,
        'esES',
        'Sí. Estos me servirán bien. Cuando mi espíritu esté liberado, entraré en el Nether con tres excelentes sirvientes!$b$bEres un orgullo para tu$Rclan, y has complacido mis deseos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 586 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        586,
        'esES',
        'Hablando con Gan\'zulah',
        'Mate a 8 cazadores de Cráneos Rotantes, 6 cazarrebaños de Cráneos Rotantes y 4 berserkeres de Cráneos Rotantes.$B$BTrae la armadura rota de Ana\'thek al caldero burbujeante en el campamento base Grom\'gol.',
        '<La cabeza de Gan\'zulah habla>.$B$BMaldita sea a usted! Y maldiga a sus antepasados!!$B$BSolo la sangre y el vengar mi ira pueden aliviarlo, así que si eso es lo que deseas... haz esto:$B$BLanza tu vida hacia el corazón de los Crackskull a este oriente. Mata al más fiero entre ellos, y si sobrevives... entonces rompe tu espalda contra su jefe, Ana\'thek la Cruel. Hah! Si puedes traerme su armadura rota, lo harás)$B$BQue te arranque los miembros y te deje pudrirte y ser devorado por las bestias cadavéricas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        586,
        'esES',
        'No quiero creerlo, pero no puedo negar lo que has hecho. Y mi rabia disminuye ahora que Ana\'thek ha sido derrotado.$b$bTu fuerza te llevará a lograr grandes hazañas,$N. Pero un día...veré tu rostro en el Nether y nuevamente medirás fuerzas conmigo.$b$bTe estaré esperando.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 587 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        587,
        'esES',
        'Con todo el asunto resuelto',
        'Deeg en Puerto Tesoro quiere que le traigas 15 partes de Narfum.',
        'Ah, la vida marítima. No voy a decir que sea una buena vida, pero es mi vida.$b$bCuando llego al puerto me gusta encontrar un buen botellín de grog y algún buenas calas. Costumbres feas, pero ¿qué pirata sería sin sus vicios, no?$b$bAsí que puedes imaginar cuánto me dolió descubrir que el herbolarista en la ciudad se ha vendido todo lo que tenía. Dice que su cargamento fue secuestrado por esos malditos Piratas Sangripes.$b$bApuesto a que un valiente$ccomo tú podría convencerlos de compartir los bienes, ¿eh?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        587,
        'esES',
        'Buena actuación,$N! Y justo antes de que tenga que marcharme también! No puedo agradecerte lo suficiente, viejo amigo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 588 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        588,
        'esES',
        'El Destino de Yenniku',
        'Habla con Kin\'weelay.',
        '<Nezzliok habla>.$B$BHabéis calmado a mí y a mi jefe, así que os contaré lo que buscabais...$B$BJoven Yenniku ha sido abandonado por su clan.$B$BFue secuestrado por la brujo Zanzil el Expósito.  Ahora Zanzil controla a Joven Yenniku, cuerpo y alma, y solo una magia de gran poder podría liberarlo.$B$BUna magia que no poseéis,$c.$B$BQuizás vuestros aliados Espartiles os puedan ofrecer alguna esperanza para la salvación de Joven Yenniku.  Pero eso, dudo mucho.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        588,
        'esES',
        'Zanzil el Expósito??$b$bSi Yenniku está en manos de ese:animated_troll:, una vil y poderosa brujo-trogloideo, entonces temo que solo quede un débil resquicio de esperanza. Débil. Y tan pequeño como la más pequeña insecto.$b$bPero aún así, es esperanza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 589 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        589,
        'esES',
        'Los Cristales Cantantes',
        'Trae 3 Fragmentos Azules Palpitantes a Kin\'weelay en el Cuartel General de Grom\'gol.',
        'Legendarias son las historias que cuentan sobre un diamante oculto en el corazón de Stranglethorn. Lo llamamos la Visión Mental y posee poderes extraordinarios. Si consigues esta Visión, quizás podamos usarla para traer de vuelta a los Yenniku perdidos del oscurantismo.$B$BConsultaré con las esencias del bosque para encontrar la Visión Mental. Mientras yo lo hago, tú entrambas en la Minas Venecristal, sureste de aquí, y recojas Fragmentos Azules Palpitantes de las Basiliscas Mandíbula Hierro. Los fragmentos son raros, pero necesitaremos su magia para someter a la Visión Mental a nuestro voluntad.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        589,
        'esES',
        'Has hecho bien,$N. Estos fragmentos están bien formados. Ya puedo oírlos cantar para mí.$b$bY mientras estabas lejos, hablé con los espíritus de la selva. Sé dónde descansa el Ojo de la Mente...$b$b...y quién lo guarda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 590 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        590,
        'esES',
        'Un Trato con un Ladron',
        'Derrota a Calvin Montague en el Canto de la Muerte.',
        '¿Qué?$B$B¡Qué?!$B$BQuieres dinero? No te debo nada.$B$BCarta? ¿Qué carta? Oh, quieres pelear entonces? De acuerdo, muchacho… vamos a ver quién es más fuerte. No te debo dinero...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        590,
        'esES',
        'Increíble! Qué habilidad!$B$BCreí que serías presa fácil,$N. Me pillaste bien, lo cierto es.$B$BAquí tienes la moneda prometida... no tanto como dije que sería, pero eso ya estaba en mi primera mentira contigo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 591 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        591,
        'esES',
        'La Mirada del Alma',
        'Dirígete al Ojo de la Mente a Kin\'weelay en el Cuartel General Grom\'gol.',
        'El Ojo de la Mente está en manos de un mago ogro, al este de aquí y muy profundo dentro del montón de los ogros Mosh\'Ogg. Su nombre es Mai\'Zoth. Lo conocí cuando los Espartiles Oscuros habitaban el Bosque Arrugado - es cruel, y su magia es poderosa.$B$BY si tiene el Ojo de la Mente, entonces su magia será aún más fuerte.$B$BDebes enfrentarte a Mai\'Zoth y arrebatarle el Ojo de la Mente. Es una tarea peligrosa, pero es nuestra única esperanza para salvar a Yenniku.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        591,
        'esES',
        'Obtuviste el ojo! Tu fuerza es leyenda,$N!$b$bY al obtener el Ojo, debes haber derrotado a Mai\'Zoth y enviado a éste al Infernal. Ese era por qué los espíritus no lo mencionaban antes.$b$bEs bueno que esté alejado del mundo de carne y hueso, pero ahora que está en el reino de los espíritus... temo que comience un nuevo reinado.$b$bPero eso es una preocupación para otro tiempo. Ahora, debo realizar un ritual para doblegar al Ojo de la Mente a nuestras necesidades...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 592 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        592,
        'esES',
        'Guardando a Yenniku',
        'Trae la Esencia Llenada a Nimboya.',
        'He hechizado el Ojo de la Mente en una Joya del Alma. Su propósito es doble: debes usarla para estunar a Yenniku, y una vez estunado, colocársela en la cabeza para encerrar su alma.$B$BLuego, llevá la joya a Nimboya.$B$BYenniku reside junto con Zanzil el Outcast en las Ruinas de Aboraz, cerca del Litoral Cristalino en el lejano Cabo de Arrancatinta.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        592,
        'esES',
        '¡Lo has logrado! Has liberado a Yenniku del voluntario de Zanzil, y completaste la misión que creí tan desesperada.$b$bNuestra tribu recordará tu nombre en canciones,$N, y grabaremos tu historia en piedra para que viva por siempre.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 593 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        593,
        'esES',
        'Llenando el Círculo Alma',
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
        593,
        'esES',
        'Colocas la Gema del Alma en su frente. Él temblona mientras su alma es arrastrada dentro, dejando su cuerpo, un simple esqueleto mental, atrás.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 594 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        594,
        'esES',
        'Leyenda en una Botella',
        'Encuentra al autor del mensaje en un botellón.',
        'La nota está escrita con una buena caligrafía:$B$BA cualquier que pueda ayudarme-$B$BPor favor, mi necesidad de ayuda es urgente. Un gran Skymane me tiene cautivo en una isla del Mar del Sur.$B$BLas estrellas por la noche son extrañas para mí y ocultas entre los árboles del bosque, pero en los días más claros veo la Costa Salvaje al noroeste, y parecen grandes barcos de vela a las afueras suroeste.$B$BTe ruego, mi futuro salvador, por favor ayúdame.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (594, 'esES', '¿Has venido a liberarme?', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 595 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        595,
        'esES',
        'Los Barcos del Sangrevela',
        'Primera Meca Crazz_0_ te quiere que verifiques el bahío al norte de Bahía del Botín.',
        'Seguro que pareces ansioso por trabajar, compañero. No estoy seguro de por qué un$r$camante del suelo ofrece ayuda a los Caciques Negros, pero no voy a rechazarte.$b$bNuestra nave acaba de atracar en Bahía Botin y se dice que nuestros rivales—esos malditos, sucios Barcos Sangre—han sido vistos por toda la costa sur de Arrastrapinos.$b$bTodos los muchachos están demasiado ocupados bebiendo y buscando damas! Lo que necesito es un escudo.$b$bRevisa el coveño justo al norte de Bahía Botin en la Costa Feroz y ve qué encuentras.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        595,
        'esES',
        'En el barco, descubres un mapa con algunas líneas de texto apuradas y algunos coinistros.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 596 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        596,
        'esES',
        'Collares de hueso sangriento',
        'Trae 25 Collares de Esqueleto Sangriento a Kin\'weelay en el Cuartel General de Grom\'gol.',
        'Fui enviado a Grom\'gol para ayudar a Nimboya en su misión, pero... también tengo razones para estar aquí.$B$BLa tribu Sanguestaca es enemiga de nuestra tribu. Recoger trofeos de nuestros enemigos nos da poder sobre ellos. Puedes ayudar a nuestra tribu cazando a nuestros enemigos.$B$BResiden al norte. Abate los trolls Sanguestaca y toma sus collares de hueso ensangrentados. Recoge muchos, y tu recompensa será grande.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        596,
        'esES',
        'Ah, muy bien. Los hirviendo y sangrando, y las almas de sus dueños se debilitarán mientras los transformo en pasta con sus collaritas!$b$bAquí,$N. Esto compensará mi deuda contigo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 597 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        597,
        'esES',
        'Los Barcos del Sangrevela',
        'Informa tus hallazgos al Primer Mastro Crazz en Bahía Botín.',
        'La carta muestra Booty Bay con una "X" roja dibujada exactamente en el lugar en el que estás parado.$b$bEl texto manuscrito dice:$b$b"Tenéis que asegurar un campamento en esta ubicación y manteneros callados. Esperad la señal del puesto de comando sur antes de atacar. Si alguien se acerca a vosotros, mátadle."',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        597,
        'esES',
        'Claro, recuerdo a$c. Vuelto del reconocimiento...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 598 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        598,
        'esES',
        'Collar de Esqueleto Dividido',
        'Trae 25 Collares de Esqueleto Dividido a Kin\'weelay en el Campamento Básico Grom\'gol.',
        'Ahora que has recogido trophies de los Cazaseñas, tengo otra tarea para ti. La tribu de ogros Skullsplitter viven al sureste, y durante años hemos estado en guerra con ellos. Aunque los Tonooscuro ya no habitan Stranglethorn, estamos unidos a nuestro conflicto con los Skullsplitters.$B$BAsí que, mátalos. Recoge sus Collares de Esqueleto Dividido y vuelve a mí. Ayudándonos en nuestra guerra, ganarás la amistad de los Tonooscuro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        598,
        'esES',
        'Tu fuerza es grande haber conseguido estas collares,$N. Los Rompocabezas cayeron ante ti como jóvenes sauceles aplastados por una Basilisco al suelo!$b$bTus hazañas son un beneficio para nosotros.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 599 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        599,
        'esES',
        'Los Barcos del Sangrevela',
        'Informa al Comandante Seacorno sobre el ataque planeado de las Velas Rojas.',
        'Temblor en mis maderos! Así que los Piratas del Vela Roja están planeando algún tipo de ataque a Bahía Botín? ¿Por qué, el atrevimiento de esos malhechores. Bahía Botín siempre será gobernada por los Saqueadores de Aguas Negras!$b$bEsto es más grande de lo que pensé. Informa inmediatamente al Almirante Seacorno lo que hayas aprendido! El viejo perro del mar anda por la ciudad en algún lugar....',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        599,
        'esES',
        'Piratas Remolinos Rojos atacando Bahía Botín? Podrían arrojarse por los Acantilados de la Mirada del Viento y no cambiaría nada. Aún así, al traerme esta información me has hecho un gran servicio a mi flota de filibusteros. Los Raiders del Río Negro te agradecen.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 600 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        600,
        'esES',
        'Compañía Minera Venturera',
        'Trae 10 Cristales Azules Cantantes a Crank Fizzlebub en Bahía Botines.',
        'La Compañía de Negocios tiene una serie de operaciones en Stranglethorn que nos mantiene a trabajadores goblins como yo lejos del honesto oro. Por favor, necesito que me ayudes!$B$BLa Compañía de Negocios está minando cerca de la Mina Vidriovino al norte. No pueden entrar en la mina debido a todas las basilisco, pero aún así consiguen extraer Esmeraldas Cantoras de los cerros circundantes.$B$BRoba sus esmeraldas y demuéstrales que no tienen el dominio del bosque.$B$BY... um... tráeme esas esmeraldas como prueba!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        600,
        'esES',
        '¡Genial! ¡Maravilloso! Puedo conseguir un buen precio con estos!!$b$bClaro que sí, esa Compañía de Venture seguro que eligió el bosque equivocado para minar, ¿no? Todo estaríamos mejor si se mudaran de aquí.$b$bGracias,$N. Has hecho un buen trabajo hoy.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;