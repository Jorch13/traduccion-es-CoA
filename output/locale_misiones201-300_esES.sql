-- === MISION ID: 201 (LOCALE esES) ===
-- === MISION ID: 201 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        201,
        'esES',
        'Investigar el campamento',
        'Encuentra el campamento de los cazadores e informa de su ubicación a Krazek en Bahía Botín.',
        'Me han llegado informes de un grupo de cazadores que ha montado su campamento río arriba del campamento minero de la Compañía Comercial junto al Lago Nazferiti. Normalmente me daría igual, pero, por increíble que parezca, oí que Hemet Nesingwary hijo era uno de los cazadores que estaban allí. Tiene buenos contactos, si me entiendes, y nunca está de más andar con cuidado.$b$b¿Por qué no vas a echar un ojo al campamento, $n, y ves qué traman?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        201,
        'esES',
        'Mmm, así que mi información era correcta, como de costumbre. Interesante. Bueno, no supongo que supongan ningún tipo de amenaza ni interfieran en nuestra operación, pero tal vez necesiten alguno de nuestros excelentes productos manufacturados. Mmm...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 202 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        202,
        'esES',
        'Coronel Kurzen',
        'Mata a 6 élites de Kurzen, a 4 subjefes de Kurzen y llévale la cabeza de Kurzen al teniente Doren en el Campamento Rebelde.',
        'Has demostrado tu valía una y otra vez, y tu ingenio parece rivalizar incluso con el del propio Kurzen. Puede que seas la salvación de nuestro grupo de rebeldes... ¡si consigues enfrentarte a Kurzen y vencerlo!$B$BÉl dirige a sus hombres desde lo más profundo del Alijo. Debes entrar en esa cueva, abrirte paso entre sus defensores y enfrentarte a Kurzen y a sus cabecillas.$B$BAdiós, $N. Mi esperanza y el destino de mis hombres van contigo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        202,
        'esES',
        'No me atrevía a creer los informes, pero nos traes pruebas de que... Kurzen y sus cabecillas han sido derrotados. ¡Nos has salvado!$B$BEstas selvas están llenas de amenazas de todo tipo, pero ninguna tenía la cruel inteligencia de Kurzen. Todos podremos respirar más tranquilos ahora que ya no está.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 203 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        203,
        'esES',
        'La segunda rebelión',
        'Mata a 15 luchadores de la selva de Kurzen.$B$BVuelve junto al sargento Yohwa en el Campamento Rebelde.',
        'Estamos librando una batalla perdida contra el coronel Kurzen. No solo es un brillante táctico, ¡sino que nos supera en número al menos 10 a 1! Para sobrevivir, tenemos que usar sus propias tácticas encubiertas contra él.$B$BAdéntrate en su campamento del este y mata a sus hombres. A muchos de ellos. Y sal antes de que puedan llegar refuerzos a cerrarte el paso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        203,
        'esES',
        'Bien hecho. La baja de esos luchadores de la selva aliviará algo de la presión sobre nuestro campamento.$b$bPero ahora que has probado las fuerzas a las que nos enfrentamos, ¿todavía quieres unir tu suerte a la nuestra?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 204 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        204,
        'esES',
        'Mala medicina',
        'Llévale 7 remedios de la selva y 1 extracto de helecho venenoso al sargento Yohwa en el Campamento Rebelde.',
        'Para tener alguna posibilidad contra Kurzen, necesitamos neutralizar su apoyo curativo. Ha reunido a un buen número de curanderos que sanan a sus tropas con remedios de la selva y envenenan a nuestros combatientes con extractos de helecho venenoso.$B$BNecesitamos esos remedios y extractos para nosotros. Registra el Recinto de Kurzen: sus curanderos y luchadores de la selva tendrán los remedios, y los extractos probablemente estén guardados en algunas de las cajas de suministros del campamento.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        204,
        'esES',
        'Bien hecho, $N. Estos remedios mantendrán con vida y en forma para el combate a más de los nuestros. Y los extractos nos ayudarán a crear nuestros propios remedios.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 205 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        205,
        'esES',
        'Brujería trol',
        'Llévale 4 fetiches Machacacráneos al hermano Nimetz en el Campamento Rebelde.',
        'Mientras estudio esas leyendas que conseguiste, reúne para mí objetos de la malvada magia trol. Adéntrate en el territorio de los troles Machacacráneos, una segunda tribu muy al sur, y consigue fetiches Machacacráneos de sus brujos y místicos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        205,
        'esES',
        'Gracias. Estudiaré estos fetiches y veré si guardan el secreto de la caída de Kurzen en la maldad.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 206 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        206,
        'esES',
        'Mai''Zoth',
        'Llévale el Ojo de la Mente al hermano Nimetz en el Campamento Rebelde.',
        'Kurzen puede estar muerto, pero... ¡aquello que lo empujó a la maldad sigue vivo! A través de mis estudios he descubierto esto: un mago ogro —Mai''Zoth— mora en un Túmulo de Ogros en las montañas orientales de Tuercespina. Se rumorea que emplea magia de control mental, y estoy seguro de que él corrompió a Kurzen.$B$BSi se deja vivir a Mai''Zoth, su maldad podría influir en otros e incluso hacer que surja otro Kurzen.$B$BMátalo y tráeme su Ojo de la Mente, el artefacto que usa para corromper a los demás.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        206,
        'esES',
        '¡Ajá! ¡Lo has hecho! Eres una gran fuerza del bien, $N, ¡y que tu fuerza nunca flaquee!$B$BEstudiaré este Ojo de la Mente para determinar si puede usarse para el bien. Si no es así... entonces deberá ser destruido.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 207 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        207,
        'esES',
        'El misterio de Kurzen',
        'Encuentra las 4 tablillas y tráeles sus leyendas de vuelta al hermano Nimetz.',
        'El coronel Kurzen fue en otro tiempo un hombre grande y noble: ¡debo descubrir qué provocó su caída en la depravación! Puede que esté bajo el influjo de la magia trol. Para confirmarlo, debo estudiar algunas de sus leyendas.$B$BHay 4 tablillas ocultas en las ruinas troles de Tuercespina. ¡Tengo que saber qué hay escrito en ellas! Transcribe sus marcas y tráeme las transcripciones.$B$BLa primera tablilla está en las Ruinas de Bal''lal, la segunda en el Arrecife Vil, y la tercera y la cuarta están en las Ruinas de Zul''Kunda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        207,
        'esES',
        'Gracias, $N. Estudiaré estas leyendas para ver si existe algún vínculo entre los troles y el mal que ha poseído al coronel Kurzen.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 208 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        208,
        'esES',
        'Cazador de caza mayor',
        'Hemet Nesingwary hijo quiere que le traigas la cabeza del Rey Bangalash, el gran tigre blanco.',
        '$N, eres un cazador digno de nuestra compañía. Desde los campos de batalla de Lordaeron hasta lo más profundo de la selva, pocas veces he visto tanta destreza con las armas como la que has demostrado.$b$bHas matado al feroz Sin''Dall, al escurridizo Bag''thera y al traicionero Tethis. Pero el verdadero trofeo es la cabeza del Rey Bangalash. Ese tigre blanco es el motivo por el que estoy aquí. Llevo ya bastante tiempo tras su pista. Mata al Rey Bangalash y quedará demostrado que tu pericia cazando no tiene igual.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        208,
        'esES',
        '¡De maravilla! ¡Así se hace! Enhorabuena, $N, por lograr lo que otros no pudieron.$b$bEs un honor contarte como compañero en nuestra gran partida de caza. ¡Nadie dudará jamás de tu pericia cazando y rastreando!$b$b¡A tu salud, digo yo! ¡Salud!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 209 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        209,
        'esES',
        'Colmillos Rajacráneos',
        'Consigue 18 colmillos Rajacráneos y llévaselos a Kebok.',
        'Es caro y difícil matar suficientes tigres para abastecer la exportación de colmillos de tigre a las islas de los Mares del Sur. Por suerte, hemos desarrollado una técnica que nos permite coger objetos corrientes con forma de cuerno y convertirlos en falsificaciones indetectables.$b$bLo más parecido que hemos encontrado, sorprendentemente, son los colmillos de los troles Rajacráneos.$b$bEh, antes de que digas nada, lo que el comprador no sepa no le hará daño, ¿me entiendes? ¡Tráeme un buen montón para que podamos ponernos con el envío mensual!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        209,
        'esES',
        '¡Ah, buen trabajo, buen trabajo! Ugh, aunque podrías haberlos limpiado mejor antes de... Bueno, da igual, da igual. Gracias, $N; nuestra operación sin duda verá aumentada su producción y productividad gracias a tu ayuda. Bien, bien, ahora a otros asuntos...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 210 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        210,
        'esES',
        'La cocina de Krazek',
        'Llévale la olla de Krazek al goblin Krazek.',
        'Yo me encargo de casi toda la cocina en el campamento. Y solía ser mucho trabajo, hasta que le compré una olla mecánica a un mercader goblin en Bahía Botín. ¡La olla es una maravilla! Me ahorró incontables horas... ¡hasta que se rompió!$B$B¿Puedes devolverle la olla al goblin para que la arregle? Se llama Krazek.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        210,
        'esES',
        'Oh, ya veo, ¡es una olla de Krazek! Un aparato ingenioso, aunque de vez en cuando rompe un muelle o se le sale un engranaje. A ver qué le pasa a esta...$b$b¡Ajá! Tiene el cargador de vapor oxidado, una junta agrietada y al fobulador le faltan dientes. ¡Me sorprende que la olla pueda hervir ni un nabo en este estado!$b$b¿Que si puedo arreglarla? ¡Claro que puedo arreglarla!$b$bPero tiene un precio. Oh, sí, siempre hay un precio...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 211 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        211,
        'esES',
        '¡Ay, Andorhal!',
        'Llévale el fragmento de filacteria de Araj al comandante Ashlam Puñovalor en el Campamento del Viento Helado, Tierras de la Peste del Oeste.',
        '¡Por fin ha llegado el momento de atacar Andorhal y expulsar al exánime que la controla!$B$BEn las ruinas de la ciudad es donde el exánime —Araj el Invocador— ejerce su dominio. Está custodiado por numerosos miembros de la Plaga que rodean los restos del centro de la ciudad, y su séquito personal de guardianes vinculados directamente a él es formidable. Necesitarás muchos aliados para tener siquiera una oportunidad de enfrentarte a él con éxito.$B$B¡Destruye a Araj, $N, y tráeme un fragmento de su filacteria como prueba!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        211,
        'esES',
        '¡Lo has logrado! Araj... el exánime ha sido por fin derrotado!$B$BHas prestado un gran servicio a la Alianza en este día, $N. Tu valentía y perseverancia son testimonio de lo que significa ser un verdadero héroe. Por favor, acepta esto como muestra para que todos sepan que le has dado a la Alianza una victoria para los anales.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 212 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        212,
        'esES',
        'Un plato que se sirve frío',
        'Mata a un basilisco Ojo Frío, consigue un anca de basilisco enfriada y llévasela a Angus Stern en La Reclusa Azul.',
        'Uno de mis platos más famosos es el basilisco enfriado en vinagreta de lima. Pero el problema es... ¡que la carne es imposible de mantener fresca y tengo que servir el plato esta noche para el cumpleaños de un noble!$B$BAsí que, si puedes traerme rápido un anca de basilisco enfriada de un basilisco Ojo Frío recién matado, ¡te deberé un festín digno de un rey!$B$BSe sabe que los basiliscos Ojo Frío merodean por las dunas de la playa en el noroeste de Tuercespina, así que tienes un buen trecho por delante. ¡Y date prisa!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        212,
        'esES',
        '¡Ah, esto servirá de maravilla! ¡Muchísimas gracias!$b$bAhora, si me disculpas, tengo que trocear el anca, marinarla y adornarla para el banquete.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 213 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        213,
        'esES',
        'Compra hostil',
        'Consigue 8 cristales pulidos y llévaselos a Kebok en Bahía Botín.',
        '¡Esta vez se ha pasado! Bastante malo es que Gelriz esté apartando a los magnates nombrados por los príncipes mercantes, ¡y ahora intenta meterse en el terreno del pirata más notorio!$b$bRevilgaz no lo va a consentir y me ha dicho que resuelva el problema a mi manera.$b$b¿Mi manera? Robando. Los geólogos de la Compañía Comercial cerca del Lago Nazferiti están muy interesados en esos extraños cristales azules que han estado encontrando en las minas. Tráeme muestras de la piedra de sus geólogos; no me importa lo que tengas que hacer para conseguirlas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        213,
        'esES',
        'Fascinante. Que los cristales hayan sido pulidos mediante este proceso solo puede indicar que planean usarlos como algún tipo de combustible o catalizador. No sé mucho más que eso. Habrá que enviar muestras al químico jefe Risafuente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 214 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        214,
        'esES',
        'Pañuelos de seda rojos',
        'La exploradora Riell, en la torre de la Colina del Centinela, quiere que le traigas 10 pañuelos de seda rojos.',
        'No es ningún secreto que la seña de identidad de la banda Defias son sus pañuelos rojos. Pero hemos descubierto que el material con el que están hechos indica el rango de quien los lleva.$b$bDicho esto, quiero que elimines a tantos miembros de alto rango de los Defias como puedas. Sin duda encontrarás a los de mayor rango en la guarida secreta de VanCleef. Cuando acabes, tráeme 10 pañuelos de seda rojos como prueba de su muerte y te recompensaré. Buena suerte, $N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        214,
        'esES',
        '¡Bien hecho, $N! En nombre de la Milicia del Pueblo te saludo por tu esfuerzo. Pronto devolveremos esta tierra al pueblo con la ayuda de almas valientes como tú.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 215 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        215,
        'esES',
        'Secretos de la selva',
        'Habla con el teniente Doren en el Campamento Rebelde.',
        'Gracias por salvarme, $N. Sé cómo se ve esto, pero... déjame que te lo explique.$B$BEl teniente Doren me encargó volver a alistarme con los hombres de Kurzen para espiarlos y llevar información vital a los rebeldes. Aquí viste lo que creí que sería mi oportunidad para infiltrarme en el Recinto de Kurzen. Me equivoqué y, una vez más, gracias por salvarme.$B$Bera una misión de alto secreto, así que no debes decírselo a nadie. Pero si hablas con Doren, él te lo explicará.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        215,
        'esES',
        'Sí, lo que te contó Thorsen es cierto. Debes ser discreto con esto. En otro tiempo, los rebeldes éramos leales a muerte al coronel Kurzen. Pero la corrupción de Kurzen tornó nuestra pasión en rabia. Si se supiera que el soldado Thorsen ha tenido tratos recientes con los hombres de Kurzen, una noche amanecería con el cuello rebanado.$b$bQue yo sepa, solo el sargento Yohwa, Thorsen y yo conocíamos la misión de Thorsen. Pero tiene que haber alguien más. Un traidor.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 216 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        216,
        'esES',
        'Entre la espada y un Pielespina',
        'Acaba con 8 vengadores Pielespina y 8 chamanes Pielespina; la mayoría están al este de la Playa de Zoram, en el Poblado Pielespina. Al terminar, vuelve junto a Karang Amakkar en el Avanzada Zoram''gar, Vallefresno.',
        '¡Los fúrbolgs Pielespina amenazan nuestra expansión! El Poblado Pielespina, al este de aquí, bloquea el camino entre este puesto y el Puesto del Hachazo. Es una ruta que permitiría rodear el pueblo de Astranaar; sin ella, le dejamos a la Alianza una vía de expansión adicional.$B$B$N, ¡no podemos permitir... una brecha en nuestra expansión!$B$BVe al Poblado Pielespina y diezma a los fúrbolgs. Recibirás una compensación por este encargo, pero, lo que es más importante, ¡estarás cumpliendo con tu deber para con la Horda!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        216,
        'esES',
        '¡Bien hecho, $c, bien hecho! Seguiré enviando fuerzas para diezmar a los fúrbolgs, pero al menos puedo contar con otra ruta libre de enredos con la Alianza. ¡La conquista de Vallefresno por parte de la Horda está ahora en pleno apogeo!$b$bTe has ganado tu paga hoy, héroe. ¡Te saludo!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 217 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        217,
        'esES',
        'En defensa de las tierras del Rey',
        'Mata al líder trogg, Grawmug, y a sus dos guardias, Dentellada y Camorrista, y luego vuelve a informar al capitán Rugelfuss en la torre de guardia del sur.',
        '$N, nuestros exploradores han identificado al cabecilla de esta reciente incursión trogg. Parece que estas bestias de Loch Modan siguen las órdenes de un jefe llamado Grawmug. Sin embargo, Grawmug está fuertemente escoltado. Dos de sus guardias más de élite, Dentellada y Camorrista, nunca se separan de su lado.$b$bSi te sientes digno, $N, quiero que encabeces la misión para eliminar a Grawmug y a sus dos matones. Con la cúpula trogg muerta, quizá tengamos una oportunidad de empujar de vuelta bajo tierra a estas bestias.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        217,
        'esES',
        '¡Excelente, $N! Has traído esperanza a Loch Modan. Con Grawmug muerto, tenemos más posibilidades de ver a los troggs expulsados de estas tierras.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 218 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        218,
        'esES',
        'El diario robado',
        'Grelin Barbablanca quiere que mates a Grik''nir el Frío y recuperes su diario.',
        '¡Mi diario! Se lo llevaron a la cueva. El que lo tenía... era un bruto enorme con unas marcas raras en la piel y en la cara. No pude verlo mucho mejor que eso.$b$bSe te ha dado bien lo de los troles; ¿quizá podrías ir a recuperarlo por mí?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        218,
        'esES',
        '¡Maravilloso, $N! Muchas gracias por recuperar mi cuaderno. Bueno, parece que la situación con los troles aquí, en el Valle de Coldridge, está controlada y no hay mucho de qué preocuparse.$b$bCuando termine de dar los últimos retoques a mi informe, necesitaré que alguien se lo lleve como mensajero a mi hermano Senir.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 219 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        219,
        'esES',
        'Desaparecido en combate',
        'Protege al cabo Keeshan durante el viaje de regreso a Crestagrana.',
        '¡Por fin, amigos de la Alianza!$b$bAyuda... por favor...$b$bLo último que recuerdo es que esos asquerosos orcos superaron a nuestro regimiento. Mataron a la mayoría. Recibí un golpe fuerte en la cabeza y todo se volvió negro. Ahora me tienen cautivo en esta cueva. Ayúdame, estoy malherido.$b$bNecesitaré ayuda para volver al pueblo... por favor... eres mi última esperanza...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        219,
        'esES',
        'Has servido bien al Reino, $c. Gracias por ayudar al cabo Keeshan a escapar de esos temibles orcos Roca Negra. Serás recompensado por tus valientes acciones en este día.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 220 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        220,
        'esES',
        'Llamamiento del agua',
        'Llévale el vial de agua más pura a Islen Clariaqua en la Escalinata de Tidus, en Los Baldíos.',
        'Islen tendrá un encargo más para ti antes de recompensarte con tu próximo tótem. El vial de agua que te he dado es necesario para lo que sea ese encargo.$B$BVe ahora y búscala. Volveremos a vernos algún día.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        220,
        'esES',
        'Ah, un vial de agua creada y bendecida por Salmuera, ¡y recogida por ti mismo, nada menos!$B$BEl líquido de este vial será clave para crear una sapta para ti, pero también se usará en otro encargo.$B$BLa sapta que te cree deberías usarla para ver a los espíritus del agua en el santuario del Bosque de Argénteos, al sur de Entrañas. Las gotas restantes... bueno, ya te hablaré de las gotas restantes si sientes que estás listo.$B$B¿Estás preparado para un viaje más, $N?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 221 (LOCALE esES) ===
-- === MISION ID: 221 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        221,
        'esES',
        'Huargen en el bosque',
        'Mata a 12 corredores oscuros Noctámbulos para Calor en Villa Oscura.',
        '¿Quizá hayas notado algunos huargen más grandes merodeando con los Tejesombras en el bosque? Por lo que sabemos, estos corredores oscuros constituyen el grueso de su número.$b$bEn mis rondas también he visto que han invadido el Huerto Podrido, al suroeste del pueblo. Estos huargen son algo más duros que los últimos a los que te enfrentaste.$b$bMantente alerta.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        221,
        'esES',
        'Bien hecho contra los corredores oscuros, $N. Pero parece que su número es inagotable. Cada vez que avanzamos, surgen más para engrosar sus filas.$b$b¿Qué poder maligno los atrae hasta aquí? ¿Por qué han venido a alterar nuestro atribulado reino...?$b$bConfío en el maestro Carevin. Sin duda llegará al fondo del asunto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 222 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        222,
        'esES',
        'Huargen en el bosque',
        'Mata a 8 huargen Colmillo Vil y a 8 huargen Mancillados para Calor en Villa Oscura.',
        'Tus logros anteriores me han convencido de que estás listo para enfrentarte a los huargen más peligrosos que infestan el bosque.$b$bDe entre los que se han asentado aquí, los Colmillo Vil y los Mancillados han resultado ser los más mortíferos. Se han instalado cerca de algunas cuevas y en la mina del sur.$b$bIncluso desde lejos se ve la luz de sus hogueras...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        222,
        'esES',
        '$N, para serte sincero, no creía que llegarías tan lejos, pero está claro que eres un $c con el que hay que contar. De hecho, si quieres sumarte formalmente a la lucha del maestro Carevin, me encantará escribirte una carta de recomendación.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 223 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        223,
        'esES',
        'Huargen en el bosque',
        'Llévale la nota de Calor a Jonathan Carevin.',
        'Toma, $n. Llévale este mensaje al maestro Carevin.$b$b<Saca deprisa un trozo de pergamino ajado y te lo tiende.>$b$bUnos cuantos más como tú y superaremos en número a la Guardia Nocturna. Quizá entonces podamos culminar la labor que hoy llevamos adelante tan pocos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        223,
        'esES',
        'Disculpa mi frío recibimiento, $N, pero como sin duda notarás, soy un hombre muy ocupado. Veo que has impresionado a Calor —y te aseguro que no es poca cosa— y que te ha dado su recomendación.$b$bAndan sueltos sujetos muy indeseables por aquí, $N, y podemos aprovechar la ayuda de todos los que han demostrado su valía. Luchamos contra demonios, no-muertos y quienes les prestan auxilio. Mantente alerta, ten cuidado y no confíes en nadie que no apoye abiertamente nuestra causa.$b$bGloria bajo la Luz.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 224 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        224,
        'esES',
        'En defensa de las tierras del Rey',
        'El montañés Pedernalado, en la torre de guardia del sur, quiere que mates a 10 aporracráneos Rajapiedra y a 10 videntes Rajapiedra.',
        '¡Tenemos que proteger el Loch, $N! Con tantos soldados del Rey combatiendo con valentía en frentes lejanos, aquí mismo nos vemos desbordados. ¡Los troggs están excavando por cada grieta posible! La plaga de troggs es la mayor amenaza para Forjaz. Hay que acabar con estos mutantes asquerosos.$b$bNecesitamos que salgas a plantar cara a esta amenaza, valiente aventurero. Acaba con 10 aporracráneos Rajapiedra y 10 videntes Rajapiedra y vuelve con tu informe.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        224,
        'esES',
        '¡Bien hecho, $N! Has demostrado un valor admirable en el campo de batalla. Nuestra guerra contra los troggs se ganará gracias a esfuerzos como el tuyo. Has servido al rey Magni con excelencia.$b$bSi te sientes a gusto en este tipo de encargos, te sugiero que hables con el montañés Faucesgrava. El capitán lo tiene en una patrulla complicada donde sin duda le vendrá bien ayuda. Habla con Faucesgrava dentro de la torre.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 225 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        225,
        'esES',
        'La tumba desgastada',
        'Habla con Sirra Von''Indi en Villa Oscura.',
        'La lápida desgastada reza simplemente:$b$bMORGAN LADIMORE$b$b<Al examinarla con más detalle, adviertes que la tierra sobre la tumba ha sido removida hace poco y que buena parte de ella parece desplazada...>',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        225,
        'esES',
        '¿Morgan Ladimore?$b$bAh, sí, claro. Su historia fue larga y triste. Lo conocí bien antes de que partiera a la guerra, pero aquel fue el último día que lo vi. Un hombre noble y bueno, aunque tuvo un final aciago.$b$bToma, debería tener aquí algo que cuente mejor esa historia que mis propios recuerdos...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 226 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        226,
        'esES',
        'Lobos a los talones',
        'Mata a 12 lobos hambrientos de las estepas y a 8 lobos rabiosos de las estepas, y luego vuelve junto a Lars, en el Campamento de Sven, al oeste del Bosque del Ocaso.',
        'Sven y yo tenemos días peligrosos por delante, con el nigromante al este y todo lo demás. Y aquí, solos como estamos, tenemos que cazar nuestra propia comida. Parece que cada vez que vuelvo al campamento con algún trozo de carne en la mochila, salen lobos hambrientos o rabiosos del bosque buscando un bocado. ¡Por no hablar de lo peligroso que es vivir aquí!$B$B¡Pero si nos quitas de encima unos cuantos lobos, nos lo pondrás más fácil! Suelen rondar al norte y al este de aquí, cerca del río.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        226,
        'esES',
        'Oh, bien. Has mermado bastante esa manada y, sin esos lobos mordiéndonos los talones, podemos concentrarnos en hacer frente a Morbent Fel.$B$BToma, coge unos cuantos de estos fardos de bengalas. Los fabrican en el pueblo y nos han donado bastantes para ayudar a Sven con su causa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 227 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        227,
        'esES',
        'Morgan Ladimore',
        'Habla con la comandante Althea Cepelludo en Villa Oscura.',
        'Rebuscas entre las estanterías y encuentras un libro encuadernado en cuero. Si quieres saber más, podrías preguntarle a Althea; ella se ha ocupado del... problema... con él últimamente.$b$b',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        227,
        'esES',
        '¿Morgan Ladimore? Jamás había oído hablar de...$b$b¡Oh, te refieres a Mor''Ladim! Supongo que no conoces la historia.$b$bBueno, te lo resumiré. Un cadáver inmortal llamado Mor''Ladim lleva rondando por el Bosque del Ocaso. Por lo que hemos averiguado, parece ser el cuerpo inmortal de Morgan Ladimore, a quien por lo visto conoces. Nos ha traído todo tipo de problemas, atacando a los vigías de patrulla y matando gente.$b$b<Te observa de arriba abajo.>$b$bPareces bastante capaz; quizá tú puedas poner fin a esto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 228 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        228,
        'esES',
        'Mor''Ladim',
        'Mata a Mor''Ladim y luego llévale su cráneo a la comandante Althea Cepelludo en Villa Oscura.',
        'Por lo que me cuentan mis exploradores, Mor''Ladim vaga por todo el Bosque del Ocaso siguiendo un recorrido extraño y sinuoso por el cementerio. Lo enterramos más allá de la casa de la colina; ya sabes cuál es.$b$bNo hay nada que pueda hacer para ayudarte, pero te deseo suerte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        228,
        'esES',
        '¿Lo mataste? ¡Eso sí que es un gran logro, $N! En nombre de la gente de Villa Oscura y de la Guardia Nocturna, te doy las gracias.$B$BAh... sin embargo, hay un asunto pequeño pero importante...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 229 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        229,
        'esES',
        'La hija que sobrevivió',
        'Habla con la vigía Sarah Ladimore en Villa Oscura.',
        'Debería habértelo dicho antes...$b$b¿Cómo lo explico...?$b$bPuede que Morgan creyera que toda su familia había muerto, pero en realidad su hija Sarah Ladimore ahora es vigía. Siempre le han atormentado las... circunstancias... de la muerte de su padre. Quizá podrías ir a darle la noticia.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        229,
        'esES',
        '¿Sí? Mi padre...$B$B<Baja la mirada.>$B$BOjalá... hubiera podido hacer algo por él... Si tan solo hubiera hablado con él antes de que...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 230 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        230,
        'esES',
        'El campamento de Sven',
        'Llévale el libro desde la Granja de Sven a Sven.',
        'Rebuscando entre el montón de escombros, encuentras un pequeño libro manchado de tierra.$B$BEl libro no tiene título, pero... contiene información que a Sven le gustaría conocer.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        230,
        'esES',
        '<Sven lee las páginas del libro y luego lo cierra de golpe.>$B$B¡Esa figura sombría que vi fue testigo de la muerte de mi familia! Quiero hacerle unas preguntas a ese hombre... ¡si tan solo supiera quién era!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 231 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        231,
        'esES',
        'El amor de una hija',
        'Lleva el anillo de Sarah Ladimore a la tumba de Morgan Ladimore.',
        'Toma, llévale esto y ponlo sobre su tumba. Tal vez... de algún modo, sepa que estoy bien y que ninguno de nosotros le culpa por lo que ocurrió.$b$b<Se le saltan las lágrimas mientras se desliza un anillo de su mano derecha y te lo pone en la mano.>$b$bY... gracias, $n.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        231,
        'esES',
        '<Una voz fantasmal flota en el viento...>$B$B¿Eres tú...? ¿Sarah? ¿Podría ser que aún vivas? El peso se aparta de mis hombros...$B$B$N. Toma mi espada, Archeus. Mientras mi alma descansa, ya no la necesito. Fue forjada para hacer el bien y, aunque he demostrado ser indigno de empuñarla, quizá tú continúes la Luz a través de ella.$B$BLys, amor mío...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 232 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        232,
        'esES',
        'Un encargo para la boticaria Zinge',
        'Llévale la orden de compra a Alessandro Luca en Entrañas.',
        'La Real Sociedad de Boticarios necesita tu ayuda. Escucha con atención y ambos podríamos salir ganando con mi plan.$B$BEl boticario Keever, de la sala de al lado, puede... estar... un poco loco..., pero su investigación podría dar frutos si la lleva a cabo una investigadora perspicaz. Por suerte, ese investigador soy yo mismo. Quiero que lleves esta orden de compra a Alessandro Luca, el dueño de Objetos Varios Luna Azul; él te dará un equipo de pruebas. Cuando lo tengas, vuelve a verme y te explicaré tu cometido en detalle.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        232,
        'esES',
        'Ah, Zinge necesita un equipo, ¿eh? Qué pena que Zinge no decida honrarme con su dulce presencia.$B$BMuy bien, déjame conseguirte uno.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 233 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        233,
        'esES',
        'Entrega de correo en el Valle de Coldridge',
        'Llévale el montón de cartas a Talin Vistafina en el Valle de Coldridge.',
        'Hm, no supongo que querrás hacerme un favor, $gchico:chica;? Hoy llegó por el paso un montón de cartas, pero no tengo tiempo para hacerlas llegar.$b$bTodas van dirigidas a Talin Vistafina. Puedes encontrarlo hacia el oeste siguiendo el camino; ha montado su campamento junto al lago helado.$b$b¿Qué me dices?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        233,
        'esES',
        'Gracias, llevaba bastante tiempo esperando estas cartas...$b$bPor desgracia, no todas son para mí. Esta va dirigida a Grelin Barbablanca. No está muy lejos si quieres entregársela.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 234 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        234,
        'esES',
        'Entrega de correo en el Valle de Coldridge',
        'Llévale la carta a Grelin Barbablanca en el Valle de Coldridge.',
        'Si mal no recuerdo, el campamento de Grelin está carretera abajo hacia el sureste. Sin duda estará deseando recibir su correo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        234,
        'esES',
        'Ah, excelente. Hacía tiempo que no recibía noticias de Forjaz.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 235 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        235,
        'esES',
        'La cacería de Vallefresno',
        'Habla con Senani Corazón de Trueno en el Puesto del Hachazo, Vallefresno.',
        '¡Atención, jóvenes aventureros! ¡Las tierras salvajes de Vallefresno os aguardan!$B$BLa Horda ha establecido una sólida presencia en los territorios al norte de Los Baldíos. ¡Nuestros dos puestos de avanzada —el Puesto del Hachazo y la Avanzada de la Playa de Zoram— luchan por dar gloria a la Horda! Quienes quieran demostrar su valía deberían buscar allí orientación. En especial, Senani Corazón de Trueno, en el Puesto del Hachazo, justo al norte de Los Baldíos, busca aventureros dispuestos a participar en una gran cacería en Vallefresno.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        235,
        'esES',
        'Bienvenido a la nueva frontera, $N. Vallefresno es una tierra de oportunidades, un lugar donde un joven $c como tú puede encontrar incontables ocasiones para demostrar su temple. Echa un vistazo por aquí y asegúrate de viajar también a la Playa de Zoram, donde la Horda tiene otro puesto de avanzada.$B$BTu presencia me dice que has venido a saber más sobre la cacería. Escucha con atención y te contaré encantado lo que necesitas saber.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 236 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        236,
        'esES',
        'Alimentando a los demoledores',
        'El maestro de asedio Manofirme, en la Fortaleza de Conquista del Invierno, quiere que recuperes 10 brasas eternas de jugadores de la Horda en el Caldero de Llamas.',
        '¡$n! Ya era hora de que aparecieras. Aunque la batalla haya terminado, aún tenemos que prepararnos para la próxima. Viaja al Caldero de Llamas, al sureste de Conquista del Invierno, y recoge varias brasas eternas.$B$BLas brasas se mezclan con carbón para alimentar a los demoledores y las máquinas de asedio.$B$BOh, y si ves a alguien de la Horda en el Caldero, no dudes en acabar con él y quitarle sus brasas. No podemos dejar que tengan ventaja en la próxima batalla.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        236,
        'esES',
        '¡Excelente! Esto ayudará a alimentar las llamas de la guerra durante días.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 237 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        237,
        'esES',
        'En defensa de las tierras del Rey',
        'El montañés Faucesgrava, en la torre de guardia del sur, quiere que mates a 10 aporracráneos Rajapiedra y a 10 videntes Rajapiedra y vuelvas a informarle.',
        'El montañés Pedernalado no tuvo más que buenas palabras sobre ti, $r. Por eso voy a encomendarte una misión de suma importancia. Tenemos que mantener la presión sobre las fuerzas invasoras de los troggs hasta que nuestros hermanos enanos regresen del frente de la Alianza.$b$bAdéntrate en las colinas del sur y mata a 10 aporracráneos Rajapiedra y a 10 videntes Rajapiedra. Tus ataques nos darán algo de tiempo. Informa cuando completes la misión.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        237,
        'esES',
        'Has cumplido bien tu misión, $r. El mismísimo Rey estaría orgulloso.$b$bSin embargo, los refuerzos que nos prometieron nunca llegaron. Al parecer, el frente de la Alianza es un mar carmesí por la sangre de nuestros hermanos caídos. La noticia de las bajas deja un sabor amargo en la boca. Pero no podemos permitir que sus muertes hayan sido en vano. Tenemos que reagruparnos en estos tiempos sombríos y devolver la gloria a la Alianza.$b$bHabla con el montañés Golpemuro para que te reasignen. Ahora te necesitan más que nunca.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 238 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        238,
        'esES',
        'Un encargo para la boticaria Zinge',
        'Llévale el equipo de toma de muestras de campo a la boticaria Zinge en Entrañas.',
        'El equipo está listo, $n. Sin duda la boticaria Zinge lo querrá cuanto antes. Llévaselo sin demora y dile que cargaré su coste a la cuenta de la Sociedad. Además, transmítele mis más cordiales saludos.$B$BBueno, no te quedes ahí parado. Así es la vida de un simple mensajero, ¿verdad?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        238,
        'esES',
        'Bueno, me alegra trabajar con alguien que no me hace perder el tiempo.$b$bEn cuanto haga unos ajustes a este equipo, estarás listo para salir al campo. Lo usarás para reunir unos datos vitales para el encargo que nos ocupa.$b$bSolo me llevará un momento terminar las modificaciones. Mientras esperas, ve pensando qué quieres llevarte al desierto.$b$bSí, he dicho el desierto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 239 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        239,
        'esES',
        '¡Se busca ayuda para la Guarnición de Poniente!',
        'Ve a la Guarnición de Poniente y habla con el ayudante Rainer.',
        'La Guarnición de nuestra frontera occidental informa de un aumento de la actividad de gnolls y ladrones. Piden que enviemos más soldados de Ventormenta... ¡pero no tenemos ni uno de sobra!$B$BSi puedes echar una mano, nos vendría muy bien. Ve a hablar con el ayudante Rainer a la Guarnición de Poniente y mira qué necesita que se haga.$B$BLa Guarnición está carretera abajo hacia el oeste. Tras cruzar el puente sobre el pequeño arroyo, quedará a la derecha.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        239,
        'esES',
        '¿Te ha enviado el alguacil Dughan, eh? Bueno, no eres del ejército, pero si te manda Dughan, me vale.$b$bNuestra situación es, por decirlo suavemente, bastante tensa. Espero que nos eches una mano.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 240 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        240,
        'esES',
        'Vuelve con Temblorín',
        'Vuelve con Temblorín con las empanadas de cangrejo pardo.',
        '¡Y aquí están: las empanadas de "cangrejo" a lo Grual!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        240,
        'esES',
        '¡Ajá! Gracias, $N. ¡Me han venido de maravilla!$B$BY toma, por favor, déjame pagarte por ellas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 241 (LOCALE esES) ===
-- === MISION ID: 241 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        241,
        'esES',
        '¡Hola, señor Wilson!',
        'Entrega el paquete del señor Wilson a Wilson en el Lago Nazferiti.',
        'Llévale este paquete a Wilson, junto al Lago Nazferiti.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 242 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        242,
        'esES',
        'El clan Faucedraco',
        'Mata a 8 saqueadores Faucedraco, a 3 guardianes restituidores Faucedraco y a 1 maestro de batalla Faucedraco.',
        'Throm-ka, $c. No hay tiempo que perder. Los orcos del clan Faucedraco se han atrincherado en el valle al sur de aquí.$b$bHan rechazado la autoridad del Jefe de Guerra, dejándonos sin otra opción. Acabaremos con ellos para limpiar el nombre de la Horda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 243 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        243,
        'esES',
        'Al campo',
        'Habla con el ingeniero jefe Silbapantoque en Gadgetzan para conseguir una fuente de energía para el equipo de pruebas.',
        'Te dirigirás al desierto de Tanaris, donde pondrás a prueba la consistencia del tejido de los basiliscos, los escórpidos y las hienas nativas. Obtén muestras de tejido y úsalas con el equipo de pruebas; cuenta con que una parte de las muestras falle. Necesito ocho muestras válidas de cada tipo de criatura.$B$BAdemás, los goblins de Gadgetzan tienen una fuente de energía que debe usarse con este tipo de equipo modificado. Habla con el ingeniero jefe Silbapantoque y consigue una para el equipo.$B$BVuelve a verme solo cuando lo hayas logrado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        243,
        'esES',
        '¡Ah, nuestras fuentes de energía modelo 4711-FTZ! Normalmente las usamos para alimentar los pozos de agua, pero GRACIAS A LOS NÓMADAS VILENOS, tenemos un buen excedente de fuentes de energía ahora mismo.$b$bClaro, puedo conseguirte una fuente de energía para tu experimento científico que, por lo visto, es mejor ocultar. Pero no va a ser gratis, $R. Nada es gratis en Gadgetzan.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 244 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        244,
        'esES',
        'Atrapando gnolls',
        'Informa al ayudante Feldon en el puente sur de Villadorada, en las Montañas Crestagrana.',
        'Saludos, $c. Me han asignado patrullar este tramo del camino. Aunque la ruta es segura por ahora, he avistado campamentos de gnolls al norte y al este de aquí.$B$B¡En Villadorada deben saber de esta concentración de gnolls! Informa al ayudante Feldon en Villadorada sobre los gnolls. Hazlo y seguro que Feldon te pagará como espía.$B$BFeldon suele vigilar la zona al sur del puente, de camino a Villadorada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        244,
        'esES',
        '¿Hay gnolls de las Montañas Crestagrana acercándose a Elwynn? Podrían estar preparándose para avanzar hacia nuestro hogar. ¡Pronto los vecinos de Villadorada no serán los únicos humanos bajo asedio!$b$bAquí tienes tu paga, aunque traes malas noticias. Y llegan en mal momento, ya que andamos escasos de recursos para hacerles frente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 245 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        245,
        'esES',
        'Enemigos de ocho patas',
        'Mata a 15 tejedores venenosos y luego informa a la vigía Dodds en el Bosque del Ocaso.',
        'Saludos, $c. ¿Quizá hayas visto esas arañas que se han apoderado de los confines occidentales? Esos bichos de ocho patas son demasiado para nosotros, y el comandante no tiene suficientes hombres para destinar tan lejos de Villa Oscura.$b$bNo me gusta pedírtelo, pero pareces alguien capaz de plantarles cara. No puedo prometerte nada de gran valor, pero te recompensaré si nos ayudas a erradicar a esas sabandijas.$b$bAh, y un consejo: procura evitar su veneno si puedes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        245,
        'esES',
        '¡Ah! Has vuelto. Y no tienes mala pinta, al menos a simple vista. Por supuesto, $N, la Guardia Nocturna agradece tu trabajo y te prometí una recompensa, así que aquí la tienes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 246 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        246,
        'esES',
        'Evaluando el peligro',
        'Mata a 10 chuchos Crestagrana y a 6 furtivos Crestagrana, y luego vuelve a informar al ayudante Feldon en Villadorada.',
        'No nos sobran hombres, pero hay que hacer algo con esos gnolls de los que me avisaste.$B$BExplora el sur de las Montañas Crestagrana en busca de gnolls. Mátalos si puedes y luego dame una estimación de cuántos son y qué amenaza suponen. Deberías encontrar a esos gnolls acampados por todo el camino sur de las Montañas Crestagrana.$B$BHaz esto por el ejército de Ventormenta, $N, y recibirás una recompensa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        246,
        'esES',
        '<El ayudante Feldon escucha tu informe...>$b$bHay un contingente considerable de gnolls acampados por allí y, según me cuentas, son rivales duros. Seguro que no te resultó fácil reunir esta información.$b$bToma, $N. Te agradecemos tu ayuda.$b$bY si aún no has hablado con ellos, acércate al mariscal Marris y al magistrado Salomón en Villadorada. Nuestra situación es cada vez más desesperada; seguro que ambos necesitarán tu ayuda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 247 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (247, 'esES', 'La caza completa', '', '', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        247,
        'esES',
        '$N, has abatido a las tres bestias que componen la Cacería de Albaráiz. Has traído pruebas suficientes de su muerte; no cabe duda de tu fuerza y tenacidad. La sangre de cazador corre por tus venas y mereces ser honrado.$B$BAcepta este joyero como muestra de reconocimiento por tus hazañas en Albaráiz para la Horda hoy. ¡Que tus antepasados velen por ti!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 248 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        248,
        'esES',
        'Mirando más allá',
        'Sube a la torre en pie junto a Roca Dura en las Montañas Crestagrana.$B$BEncuentra un recipiente adecuado donde colocar el Glosario de Azora.',
        'He estado vigilando la Torre de Ilgalar y detecto que Morganth está en conflicto con los orcos en Roca Dura. No sé el motivo de su disputa, pero podrías ayudarme a resolver este misterio.$B$BCoge otro Glosario de Azora y luego ve a lo alto de la torre en pie junto a Roca Dura.$B$BEncuentra un objeto adecuado en el que dejar el Glosario. Un cofre o una vasija —algún sitio donde no llame la atención— servirá para mi propósito.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        248,
        'esES',
        'Es un recipiente idóneo para el Glosario de Azora, permitiendo que Teócrito sondee las mentes en el interior del Bastión Piedra Roja.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 249 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        249,
        'esES',
        'Morganth',
        'Derrota a Morganth.$B$BLlévale su pendón de sombras a Teócrito en la Torre de Azora, en el Bosque de Elwynn.',
        'Tras muchas observaciones, he descubierto los planes de Morganth.$B$BEstá buscando la Guadaña de Elune... ¡y puede que ya la haya encontrado! Si es así, las Montañas Crestagrana y el reino de Ventormenta no tardarán en sentir su oscura fuerza.$B$BNo estoy en condiciones de enfrentarme a Morganth yo mismo, pero me temo que hay que ocuparse de él ya. Así que debes entrar en la Torre de Ilgalar y plantar cara a Morganth.$B$BDerrótalo y tráeme su pendón de sombras. Hazlo y el reino te estará en deuda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        249,
        'esES',
        'Has hecho bien, $N. Al derrotar al brujo Morganth, Ventormenta se ha librado de un grave peligro.$B$BAcepta humildemente esta recompensa. Si fueran tiempos de paz, te desearía descanso.$B$BEn su lugar, te deseo suerte en tus pruebas y victoria en las batallas que están por venir.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 250 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        250,
        'esES',
        'Una amenaza oscura se cierne',
        'Investiga la zona cercana al ascensor este de la Presa y llévale una pista al ingeniero jefe Largotope que revele qué traman los Hierro Negro.',
        'Por la Luz, alguien se preocupa por la seguridad de la Presa. Primero la voladura del Puente de Thandol y luego el saqueo de Dun Modr. No me cabe duda de que la Presa será el próximo objetivo de los Hierro Negro. Buena parte de la dotación de seguridad aquí ha sido reasignada al frente de la Alianza, incluido mi mejor inspector.$b$bPor eso necesito tu ayuda, $N. Vi a unos zapadores Hierro Negro merodeando por las rampas del este de la Presa. Investiga esa zona y tráeme algún indicio.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        250,
        'esES',
        'El barril sospechosamente parecido contiene un polvo extraño y de olor penetrante.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 251 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        251,
        'esES',
        'La nota de Abercrombie',
        'Llévale la carta a Eagan a Sirra Von''Indi.',
        'Entrégale la nota que me diste a Sirra Von''Indi. Conoce bien las lenguas y artes antiguas; si alguien por aquí puede traducir este mensaje, es ella.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        251,
        'esES',
        '<Sirra comienza a traducir la nota...>',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 252 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        252,
        'esES',
        'Traducción para Eagan',
        'Llévale la carta traducida a Eagan Pelosoma.',
        '¡Madre mía! Si lo que dice esta nota es cierto, Abercrombie ha cometido algo... indescriptible.$B$BMejor llévale cuanto antes la nota traducida a Eagan.$B$BY avísame rápido, que me temo que un destino funesto ya se cierne sobre nuestro pueblo...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        252,
        'esES',
        '<Eagan lee la carta... y palidece. Luego te mira...>$b$bAunque ayudar a Abercrombie naciera de la bondad, tus actos han condenado a nuestro pueblo.$b$b<Eagan pierde el hilo de sus pensamientos...>',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 253 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        253,
        'esES',
        'La esposa del Embalsamador',
        'Encuentra la tumba de Eliza. Sácale el corazón del Embalsamador y luego vuelve a hablar con Eagan Pelosoma.',
        'El Embalsamador es un nombre que aparece en uno de nuestros cuentos para asustar a los niños. Era un boticario bondadoso al que la muerte de su esposa, Eliza, empujó a la locura. Para devolverla a la vida, empleó magia oscura para meter su propio corazón en el pecho de su difunta esposa.$B$BCon ello reanimó a Eliza... pero la condenó a una sed de carne humana que lo obligó a enterrarla.$B$BSu corazón es su poder. Encuentra la tumba de su esposa, recupera su corazón y tráemelo mientras siga latiendo. Hazlo y su poder quedará quebrado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        253,
        'esES',
        '¡Lo has conseguido! La magia de su corazón servirá como prueba contra la maldad del Embalsamador y como un sólido baluarte para Villa Oscura.$B$BHas hecho algo grande por nuestro pueblo, $N. Tu nombre quedará grabado en nuestros anales para siempre.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 254 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (254, 'esES', 'Escarbando en la tierra', '', '', 0) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        254,
        'esES',
        'Remueves la tierra apelmazada sobre la tumba... y das con los restos de un ataúd.$B$BDesde el interior del ataúd notas el arañar frenético de unas uñas y el crujir de dientes podridos...$B$B¿Abrirás el ataúd y tomarás el corazón del Embalsamador?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 255 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        255,
        'esES',
        'Mercenarios',
        'El magistrado Narizón, de Thelsamar, te ha contratado para matar a 4 ogros Mo''grosh, a 4 brutos Mo''grosh y a 4 ejecutores Mo''grosh.',
        '¡Dos meses solo para saber si Forjaz podrá mandarnos un puñado de soldados para defendernos, y otros dos meses más hasta que lleguen! Bastante malo es que el pueblo quede desprotegido, pero la excavación y la presa —¡la presa!— también están expuestas a los ataques.$b$bSupongo que no me queda otra. Tendré que contratar mercenarios.$b$b¿Qué me dices? Pareces alguien apañado, $c. Un grupo de ogros ha montado un campamento al nordeste del lago. ¿Quizá seas tú quien acabe con esta amenaza para nuestro pueblo?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        255,
        'esES',
        '¡Ah, qué gran noticia! Tanto yo como la gente de Thelsamar agradecemos mucho tu esfuerzo. Mejor aún, si podemos quitarnos de encima el problema de los ogros, podremos centrarnos en mantener a raya al resto de amenazas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 256 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        256,
        'esES',
        'Se busca: Chok''sul',
        'Mata a Chok''sul y llévale su cabeza al magistrado Narizón de Thelsamar.',
        'Por orden del magistrado de Thelsamar:$b$bChok''sul, el ogro que al parecer dirige y coordina los ataques contra el pueblo de Thelsamar, la Presa de Piedra de Hierro y la excavación, se busca vivo o muerto por cualquier medio necesario.$b$bSe entregará una recompensa monetaria al presentar pruebas de la muerte de Chok''sul ante el magistrado.$b$bChok''sul fue visto por última vez en el campamento de ogros del nordeste de Loch Modan.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        256,
        'esES',
        '¡Puaj! ¿Qué es esa porquería? ¿Y para qué la traes...?$b$b¡Maldita sea...! ¿De verdad? Pues que me parta un rayo, ¿es esa la cabeza de ese maldito ogro? ¡Pues sí que es un buen trofeo! Aquí tienes tu recompensa y las gracias mías y de todo Thelsamar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 257 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        257,
        'esES',
        'Orgullo de cazador',
        'Mata a 6 buitres de las montañas y entrégaselo a Daryl el Joven en el Refugio de los Algáceres en 15 minutos.',
        '¿Crees que puedes medirte con Daryl el Valiente, eh? ¡No lo creas ni un segundo! Claro que no hay problema en que lo intentes. Aquí tienes una prueba que seguramente superará tus habilidades, así que no te sientas mal si no das la talla.$b$bUn grupo de buitres ha anidado aquí, en Loch Modan. ¿Por qué no intentas abatir a unas cuantas de esas aves? Oye, si superas mi reto en quince minutos, te daré mi arco o mi pistola.$b$b<Te mira con suficiencia.>$b$bParece que no tienes mucho que perder de todos modos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        257,
        'esES',
        '¿Qué? ¿Lo lograste?$B$BTe lo digo en serio, no te lo tengas muy creído. Cualquier crío lampiño con un arco podría haber matado a esos... bichos tan pequeños. Y espero que no te guste demasiado matar buitres, ¿eh? No queremos que se extingan.$NBueno, ejem... Que nunca se diga que Daryl el Valiente no cumple su palabra.$B$B',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 258 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        258,
        'esES',
        'Un reto para cazadores',
        'Mata a 5 jabalíes ancianos de las montañas y entrégaselo a Daryl el Joven en el Refugio de los Algáceres en 12 minutos.',
        '¿$n, era así? Se nota que rebosas orgullo por haber superado la primera prueba, ¿eh? Como ya te dije antes, no es ninguna gran hazaña.$b$bDeberías probar suerte cazando jabalíes. Créeme, esto no es cazar jabalíes en el Valle de Coldridge, así que más te vale andar con ojo. Esta vez solo te daré doce minutos.$b$bNo te sientas mal si fallas. ¡Te daría hasta la camisa si lo consigues!$b$b¿Te he contado alguna vez cómo me hice esta famosa cicatriz? ¿No? Fue hace dos años...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        258,
        'esES',
        'Pareces algo magullado por el paseo. Sin duda los cerdos te dieron algún quebradero de cabeza, ¿verdad? No te preocupes, seré discreto con tu apuro; me imagino lo duro que debe ser sin las habladurías de las lenguas largas.$B$B¡Oh! ¡¿Conseguiste matar a los cerdos?! Yo... bueno, si tú lo dices... quiero decir, ¡no me sorprende en absoluto! Cualquier chiquillo podría haber... ¿apuesta?$B$B¿Qué apuesta?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 259 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        259,
        'esES',
        'Buscando a Kelt Thomasin',
        'Habla con Kelt Thomasin.',
        '¡Hola, $n! He oído hablar mucho de tus hazañas y tengo que decir que es un honor conocerte. No supongo que hayas oído la historia del viejo Kelt, ¿verdad? Bueno, pues el viejo Kelt —Kelt Thomasin, para ser exactos— fue en su día considerado uno de los mejores cazadores de todo el reino. No había mucho que no hubiera hecho, pero un día se obsesionó con una vieja historia... más bien una leyenda. Según dicen, en el lago vive un threshadon gigantesco. Patrañas, si me preguntas a mí. Si te interesa, podrías hablar con Kelt.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 260 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        260,
        'esES',
        'Dientes y garras de threshadon',
        'Consigue 5 dientes de threshadon y 5 garras de threshadon, y luego entrégaselos a Kelt Thomasin.',
        'Ahora sí que te convencerás de que soy, como dicen —y no lo niegues, sé lo que dicen—, un pobre viejo de sesera revuelta, obsesionado con una leyenda imposible. Es una antigua leyenda enana sobre un monstruo descomunal que habita en las profundidades del Loch. Dediqué buena parte de mi vida a intentar darle caza y creo que estuve cerca, pero al final me temo que los años me han pasado factura. Si quieres probar a cazar al monstruo del Loch, tráeme algunos dientes y garras de threshadon.$b$b<Sonríe con misterio.>',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 261 (LOCALE esES) ===
-- === MISION ID: 261 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        261,
        'esES',
        'Por el Camino Escarlata',
        'Acaba con 30 devastadores no-muertos y luego vuelve junto al hermano Anton en Cumbrerrocosa.',
        'Seré franco. Estamos en guerra contra la Plaga. Es un mal que corrompe a nuestra gente e infecta nuestra tierra. Hay que detenerlo antes de que nos desborde y arrastre nuestro mundo a la oscuridad. Quienes formamos parte de la Cruzada Escarlata hemos jurado combatir a la Plaga en cuerpo y alma.$B$BSi estás de nuestro lado, reúne tu valor y demuestra tu lealtad: acaba con los devastadores no-muertos de Desolace, al sur, en el Valle de los Huesos.$B$BHazlo y la Cruzada te acogerá.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        261,
        'esES',
        'Has demostrado tu determinación y la Cruzada Escarlata te lo reconoce.$B$BSi no te asusta el sacrificio justo, quizá tu destino esté entre nosotros...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 262 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        262,
        'esES',
        'La figura sombría',
        'Lleva el libro que encontraste en la granja de Sven y muéstraselo a los vecinos de Villa Oscura.',
        '¡Tengo que saber quién era ese ser escurridizo entre las sombras que vi la noche en que asesinaron a mi familia!$B$BPor favor, $N, ya has demostrado tu astucia. Encuentra a esa figura sombría. ¡Necesito descubrir qué secretos guarda!$B$BNo tengo más pistas de las que ya conoces, pero toma: llévate el libro que hallaste en mi granja. Tal vez alguno de los vecinos reconozca el libro o sepa de quién era.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        262,
        'esES',
        'Hmm... Alguien ha tocado este libro hace poco, alguien movido por la venganza. Pero las huellas que dejó en él, al menos las de su dueño original, son tenues.$b$bAun así, diría que el dueño original de este libro no es de Villa Oscura.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 263 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        263,
        'esES',
        'En defensa de las tierras del Rey',
        'El montañés Golpemuro, en la torre de guardia del sur, quiere que mates a 10 brujos Rajapiedra y a 10 brujos Machacacráneos.',
        'Los montañeses me dicen que eres bastante valiente y capaz, $N. Nos hace falta un $r como tú por aquí. El problema con los troggs no mejora. Los reservistas han sido llamados al frente y aquí fuera estamos solos. Pero ahora que tenemos a un $c experimentado entre nosotros, veamos de qué eres capaz.$b$bSal ahí fuera y mata a 10 brujos Rajapiedra y a 10 brujos Machacacráneos. A ver si haces honor a tu fama, $N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        263,
        'esES',
        'Supe desde el momento en que te vi, $N, que harías que Forjaz se sintiera orgullosa. Has servido al rey Magni con excelencia. Ahora que has demostrado ser un aliado tan leal para el Reino, quizá deberías hablar con el capitán para ver si te encomienda una misión de mayor peso.$B$BTe saludo, $N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 264 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        264,
        'esES',
        'Hasta que la muerte nos separe',
        'Deja el collar de Clarice en la tumba de Yuriv en el Claro de Argénteos.',
        '¡Maldita descarada! Me abandona por su maldita cruzada. Porque "la Luz es lo más importante frente a la amenaza de los no-muertos".$B$B¿Y qué pasa con sus hijos? ¿Y qué pasa contigo misma? Noche tras noche aguardé impaciente su regreso... siempre en segundo lugar tras su estúpido deber.$B$B¡Pues mira lo que te trae la "justicia", $N! Ya está muerto y yo llevo encima justo lo que intentaba impedir.$B$BCoge esta baratija y échala en su tumba, en el Sepulcro. ¡No quiero saber nada más de ella... ni de él!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        264,
        'esES',
        'Depositas el modesto collar en la tumba, y la piedra del colgante parece perder algo de su brillo.$b$bAl incorporarte para irte, miras de nuevo el collar; reposa en silencio sobre las manos talladas en el relieve superior del féretro. Un viento seco y gélido cruza el Sepulcro y corta tus pensamientos. Por un instante, todo a tu alrededor queda en calma.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 265 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        265,
        'esES',
        'Prosigue la búsqueda sombría',
        'Pregunta a otros vecinos si tienen alguna pista sobre la figura sombría.',
        'Toma de nuevo tu libro, $N, y te deseo suerte en tu búsqueda. Si preguntas a otras personas del pueblo, quizá puedan darte más pistas.$B$BY aquí tienes otro detalle: aunque el autor del libro no sea de Villa Oscura, el libro en sí se compró aquí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        265,
        'esES',
        'Ah, sí. Vendí este libro hace un mes a un sujeto de lo más sospechoso. No me dio su nombre, pero era un tipo nervioso y tenso, siempre mirando por encima del hombro.$B$BEspero que te sirva de ayuda...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 266 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        266,
        'esES',
        'Pregunta en la taberna',
        'Busca en la posada pistas sobre la figura sombría.',
        'Toma tu libro y mucha suerte con tus averiguaciones.$B$BPodrías preguntar en la posada a ver si alguien recuerda a su dueño.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        266,
        'esES',
        '¡Ah, sí! Me acuerdo de este libro. Su dueño alquiló una habitación unos días y se pasaba las noches en la taberna escribiendo.$B$BSe marchó del pueblo a toda prisa, murmurando que lo perseguía... algo. La última vez que lo vi iba hacia el oeste, saliendo del pueblo, buscando un nuevo escondite.$B$BEl primer sitio al oeste donde se metería sería el Cerro del Cuervo...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 267 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        267,
        'esES',
        'La amenaza trogg',
        'Llévale 8 dientes de trogg de piedra al capitán Rugelfuss en la torre de guardia del sur.',
        '$C, quizá no seas consciente de la amenaza que suponen los troggs para las tierras de los enanos. Con la guarnición de Forjaz llamada al frente de la Alianza, nos hemos quedado con una fracción de las tropas necesarias para mantener seguras estas tierras. Mi regimiento tiene órdenes de vigilar esta puerta y no podemos abandonar nuestro puesto por miedo a una invasión.$b$bPero necesitamos que presiones un poco a esos malditos troggs escondidos en las colinas. Si aceptas el reto, lánzate contra ellos y tráeme 8 dientes de trogg de piedra como prueba.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        267,
        'esES',
        'Estoy bastante impresionado, $N. Le has hecho un gran favor al pueblo enano defendiendo nuestros territorios. ¡El rey Magni Barbabronce estaría orgulloso!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 268 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        268,
        'esES',
        'Vuelve con Sven',
        'Vuelve junto a Sven con el diario completo de Temblorín.',
        'El libro que encontraste estaba solo a medias. Tuve que dejarlo en la granja de Sven cuando huí de allí...$B$BToma. Llévale a Sven mi diario completo. Cuenta con más detalle lo que pasó en su granja.$B$BAunque este diario ha sido mi única compañía estas últimas semanas, si entregártelo me ahorra tener que encarar a Sven y su furia, ¡lo hago encantado!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        268,
        'esES',
        '¡Este diario me aclara muchas cosas y me pone sobre la pista de los montaraces oscuros! He visto a esos montaraces por el Bosque del Ocaso y he visto cómo hablaban con el brujo Morbent Fel en la Taberna Abandonada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 269 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        269,
        'esES',
        'En busca de sabiduría',
        'Entrégale el diario completo de Temblorín al obispo Farthing en Ventormenta.',
        'Ve a la ciudad de Ventormenta y habla con el obispo Farthing en la Catedral de la Luz. Dale el diario de Temblorín y dile que tienes la firme intención de enfrentarte a Morbent Fel.$B$BAunque Ventormenta haya dado la espalda a Villa Oscura, Farthing es un hombre bondadoso y muy sabio. Podría ayudarte en tu empeño por salvarnos.$B$BTu misión es peligrosa, pero date prisa, $N. A cada hora que pasa, las sombras del Bosque del Ocaso se vuelven más densas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        269,
        'esES',
        'Tras leer el diario y escuchar tu propósito...$B$BUna maldad abominable ha logrado asentarse en el ya castigado Bosque del Ocaso. Doy gracias a la Luz por tener a un héroe como tú para hacerle frente.$B$BPrimero, sin embargo, debes prepararte para el reto que te espera... pues el nigromante Morbent Fel es terriblemente poderoso y ha tejido encantamientos oscuros a su alrededor para protegerse de los ataques físicos. Si quieres derrotarlo, necesitarás un arma inmune a esas defensas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 270 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        270,
        'esES',
        'La Flota Condenada',
        'Ve a Puerto de Menethil, en los Humedales, y habla con Glorin Cejadeacero.',
        'Hace años, la Tercera Flota de Kul Tiras naufragó frente a las costas de los Humedales, una vasta marisma al norte del reino enano de Forjaz. A bordo de uno de los navíos iba un cargamento de hierro de forja ligera.$B$BEse metal es valioso para nosotros, ya que las armas forjadas con él golpean con la verdad sagrada. Si vas a enfrentarte a Morbent Fel, necesitarás un arma así.$B$BVe a Puerto de Menethil y habla con mi compañero enano Glorin Cejadeacero. Si ese metal perdido puede hallarse, él sabrá dónde buscar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        270,
        'esES',
        'El hierro de forja ligera es un metal precioso, pero parece que tu misión es de suma gravedad. Has venido de lejos, $ghermano:hermana;. ¡Con suerte, quizá encuentres lo que buscas!$B$BY si consigues el hierro, sé quién puede fundirlo en un arma contra ese nigromante del Bosque del Ocaso del que hablas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 271 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        271,
        'esES',
        'La venganza de Ryvin',
        'Mata a Hollinoso y muéstrale el resultado a Daryl el Joven en el Refugio de los Algáceres.',
        'No supongo que te apetezca un poco de venganza en nombre de alguien tan valiente, ¿eh? Daryl tiene cierta maña, me cuesta admitirlo.$b$bHace un año, una gran osa era el objetivo del Refugio de los Algáceres, pero ninguno de los cazadores tuvo suerte con ella. Así que Daryl decidió probar suerte a solas. Lo único que sacó de aquello fue esa fea marca en el ojo.$b$bCaza a la osa y estoy seguro de que hasta Daryl se quedará sin palabras por una vez.$b$bA la osa, Hollinoso, puedes encontrarla cerca de su guarida en las colinas sobre Thelsamar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        271,
        'esES',
        'Eh... ¿qué es esto? Un hocico de oso, por lo que parece.$B$B<Se pasa un dedo por la cicatriz sin darse cuenta.>$B$BBueno, es una presa bastante curiosa la que has cobrado. No será aquel oso de entonces...$B$B<Se le apaga la voz y empieza a temblar visiblemente.>$B$B¡Oh, quítamelo, quítamelo! ¡Saca esa cosa espantosa de aquí!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 272 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        272,
        'esES',
        'La prueba del león marino',
        'Encuentra el colgante de agilidad acuática y el colgante de resistencia acuática. Habla con los habitantes de Claro de la Luna para obtener pistas sobre dónde podrían hallarse.$B$BCombina ambos en el colgante del león marino; debes estar cerca del Templo de Remulos para hacerlo.$B$BLlévale el colgante unido a Dendrite Llamaestelar en el poblado de Amparo de la Noche, Claro de la Luna.',
        'Para la segunda prueba, necesitarás las dos mitades que forman el colgante del león marino. Una mitad extrae poder de la agilidad del aspecto del león marino, deslizándose bajo el agua; la otra, de la enorme resistencia del aspecto del león marino. Los druidas se valen de ambos rasgos por igual para adoptar su forma acuática.$B$BHabla con los lugareños de Claro de la Luna para averiguar dónde podrían estar las piezas y tráelas ambas aquí para unirlas. Una vez formado, llévale el colgante a Dendrite Llamaestelar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        272,
        'esES',
        'Has completado la prueba del león marino, $N; enhorabuena.$B$BCada paso para conseguir el colgante demuestra que hacen falta tanto agilidad como resistencia para actuar en armonía con lo que buscas bajo el agua. Ni la una puede existir sin la otra, y ninguna se logra sin tu voluntad de abrazar el aspecto del león marino.$B$BGrábate bien estas enseñanzas y sírvete de ellas una vez obtengas tu forma acuática.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 273 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        273,
        'esES',
        'Reabastecimiento de la excavación',
        'Habla con Huldar.',
        'No es demasiado tarde; puedes ir a buscar a Huldar. No pueden haber llegado muy lejos: por muy fuertes que sean, Miran y Saean no avanzan rápido cargados con esos barriles.$b$bVan por la ruta habitual hacia la excavación, saliendo al sur del pueblo y bordeando el Loch.$b$bNo deberías tener problema para dar con ellos, a menos que ya hayan llegado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        273,
        'esES',
        'Mmm... hará falta algo más que una emboscada de los Hierro Negro para frenar las entregas.$b$bPero Saean... jamás habría sospechado que simpatizaba con ellos. Llevamos casi un año trabajando con él... quizá pasé por alto las señales.$b$bBueno, ya lo pensaré más adelante.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 274 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        274,
        'esES',
        'Una amenaza oscura se cierne',
        'Ashlan Piedrafilosa quiere que vuelvas junto a la ingeniera jefa Hinderweir, en Loch Modan, para informarle de tu nuevo hallazgo.',
        'Esto no es pólvora corriente. Mira esos diminutos cristales plateados. ¡Y ese olor tan característico! Está clarísimo: es seforio. El seforio en seco es bastante inocuo, pero si se moja, podría volar por los aires la Presa de Piedra de Hierro.$b$bLa reacción química puede neutralizarse mezclando cuatro componentes: veneno de acechador, cristal Mo''grosh machacado, lágrima de crocolisco y este extraño coloide. ¡Ahora ve a avisar a Hinderweir antes de que sea tarde!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        274,
        'esES',
        '¿Un coloide neutralizante? ¿Para el seforio? ¡Santo cielo!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 275 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        275,
        'esES',
        'Erupciones en la tierra',
        'Mata a 8 reptafangos y luego vuelve junto a Rethiel Guardaverde en los Humedales.',
        'No sé por qué, pero una corrupción se está extendiendo por los Humedales. Han surgido los reptafangos. Son pústulas enfermizas y febriles sobre la tierra, y para que remita la fiebre hay que abatirlos y dejar que retornen a la marisma.$B$BLos reptafangos avanzan con torpeza entre los juncales de los Humedales.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        275,
        'esES',
        'Esta zona ha encontrado alivio gracias a tus esfuerzos y, como recompensa, te concederé un favor.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 276 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        276,
        'esES',
        'Zarpas errantes',
        'Mata a 15 gnolls Zarpa Musgosa y a 10 perros Zarpa Musgosa, y luego entrégaselo a Rethiel Guardaverde en los Humedales.',
        'Los gnolls Zarpa Musgosa han vivido en los Humedales en paz durante muchos años, pero ahora están proliferando. Sus pisadas aplastan las hierbas y flores de la marisma y sus toscas hachas talan demasiada madera para alimentar sus hogueras.$B$BYa no viven en armonía con la tierra. Para que los Humedales sobrevivan, hay que reducir su número.$B$BMata a 15 gnolls Zarpa Musgosa y a 10 perros Zarpa Musgosa. Cázalos al sur, cerca de la puerta enana de Algaz. Cuando lo hayas hecho, vuelve a verme.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        276,
        'esES',
        'Al reducir el número de gnolls, has contribuido a la salud de la marisma. Aunque mi confianza en tu pueblo se haya visto puesta a prueba en el pasado, $R, podría verse restaurada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 277 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        277,
        'esES',
        'Tabú de fuego',
        'Llévale a Rethiel Guardaverde 9 pedernales en bruto.',
        'Los Zarpa Musgosa están talando los árboles de los Humedales y usando la madera para calentarse con fuego. ¡Ya no soporto más este dolor!$B$BQuítales a los Zarpa Musgosa sus pedernales en bruto, las herramientas que emplean para hacer fuego. Los tienen todos los Zarpa Musgosa, salvo los gnolls Zarpa Musgosa más pequeños y los mestizos Zarpa Musgosa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        277,
        'esES',
        '... gracias. Haré pedazos estos pedernales y los arrojaré al mar para que nunca más vuelvan a usarse para quemar madera viva.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 278 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        278,
        'esES',
        'Una amenaza oscura se cierne',
        'La ingeniera jefa Hinderweir quiere que consigas veneno de acechador, un cristal Mo''grosh y una lágrima de crocolisco.',
        'Ponte a reunir de inmediato los materiales para neutralizarlo, $N. El veneno de acechador puede obtenerse de las arañas autóctonas de Loch Modan. Las lágrimas de crocolisco también están aquí, en el Loch. Pero un cristal Mo''grosh será muy difícil de conseguir. Los ogros del nordeste los extraen, pero los cristales son un bien muy escaso.$b$b¡Tenemos que estar listos para neutralizar un ataque de los Hierro Negro! Vuelve a verme cuando hayas reunido los componentes y prepararé la mezcla.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (278, 'esES', '¡Justo a tiempo, $N!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 279 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        279,
        'esES',
        'Garras de las profundidades',
        'Mata a 12 múrlocs Agallazul.$B$BMata a Engullidor y hazte con su cabeza.$B$BLlévale la cabeza de Engullidor a Karl Boran en Puerto de Menethil.',
        'Los múrlocs están surgiendo de las aguas profundas y levantando poblados en la costa. Acosan a nuestros pescadores y mercaderes y hay que detenerlos.$B$BUno de esos múrlocs, Engullidor, se oculta entre otros múrlocs Agallazul y hostigaba a los comerciantes por el camino, retirándose siempre a la seguridad de sus cubiles cercanos. Nuestros mercaderes corren peligro y pagaremos por protegerlos.$B$BEngullidor ronda por la desembocadura del río, al norte de aquí. Busca a Engullidor, mata a los de su calaña y tráeme su cabeza.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        279,
        'esES',
        '¡Buen trabajo, $N! Acepta esto como pago por cumplir tu contrato con la Compañía Mercantil Marítima.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 280 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        280,
        'esES',
        'Una amenaza oscura se cierne',
        'La ingeniera jefa Hinderweir quiere que nades hasta la base de la presa, localices el barril de explosivos y viertas en él la mezcla neutralizante para evitar una explosión.',
        'Hace unas horas vi a unos insurrectos Hierro Negro nadando hacia la presa con un barril enorme. ¡No había nadie de Crestagrana para frenarlos y no lo hicieron! Me temo que han colocado el seforio en la base de la presa y podría estallar en cualquier momento. Ahora combinaré todos estos ingredientes en la mezcla neutralizante. Vamos allá.$b$b¡Ahora necesito que viertas este preparado en el barril antes de que sea demasiado tarde! ¡Rápido!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        280,
        'esES',
        'El barril burbujea ligeramente al aplicar la mezcla neutralizante.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 281 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        281,
        'esES',
        'Recuperando bienes',
        'Revisa las cajas y barriles de los campamentos costeros de los múrlocs.',
        'No hace mucho, un barco mercante, la Princesa Ciega, fue asaltado por los múrlocs. Aunque el barco escapó intacto, gran parte de su carga fue arrastrada al agua por esas criaturas, incluida una estatuilla muy valiosa de Terenas Menethil. Queremos recuperar esa estatuilla.$B$BRegistra las chozas costeras de los múrlocs en busca de cajas, barriles y otros restos del cargamento perdido. Encuentra la estatuilla de Menethil y devuélvemela.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        281,
        'esES',
        'Este cofre está cubierto de zarpazos y marcas de humedad. Al forzarlo aparece paja húmeda y podrida, como si antes se hubiera guardado algo valioso en su interior. Rebuscas entre la paja...$B$B...y hallas un par de botellas rojizas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 282 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        282,
        'esES',
        'Observaciones de Senir',
        'Habla con el montañés Thalos.',
        'Pensaba mandar a mi aprendiz a ver a mi hermano Senir con mi informe, pero me quedaría más tranquilo si lo llevara alguien más... de fiar. Por supuesto, si no te importa.$b$bHmm... tendrás que cruzar el túnel para llegar a Kharanos.$b$bHabla con el montañés Thalos antes de atravesar el túnel. Ahora está plagado de troggs.$b$bSigue el camino hasta Yunquemar y luego tira hacia el este hasta el túnel; Thalos anda por allí cerca.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        282,
        'esES',
        'Mmm, bueno, si Barbablanca te envía a Dun Morogh por un asunto importante, no puedo impedirte el paso, ¿verdad?$b$bAl menos déjame darte un par de consejos y señas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 283 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        283,
        'esES',
        'Una amenaza oscura se cierne',
        'La mezcla neutralizante parece haber surtido efecto. Vuelve junto a la ingeniera jefa Hinderweir para darle la buena noticia.',
        'El barril burbujea ligeramente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        283,
        'esES',
        '¡Muchísimas gracias, $N! Has salvado la Presa de Piedra de Hierro. Sin tu ayuda, los saboteadores Hierro Negro habrían logrado su terrible propósito contra esta gran obra. Has hecho que el Reino y la Alianza se sientan orgullosos, valiente $c.$b$bLa presa vuelve a estar a salvo... por el momento, al menos...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 284 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        284,
        'esES',
        'Prosigue la búsqueda',
        'Busca la estatuilla de Menethil.',
        'Revisas a fondo este grupo de chozas de múrlocs y no das con ningún rastro de la estatuilla de Menethil.$B$BTal vez alguna de las dos chozas cercanas, al norte y al nordeste, guarde alguna pista.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        284,
        'esES',
        'Este barril está prácticamente intacto. Al forzarlo...$B$B...te golpea un intenso olor a queso. Aunque algo húmedo, ¡sigue teniendo muy buena pinta!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 285 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        285,
        'esES',
        'Busca en más chozas',
        'Sigue buscando la estatuilla de Menethil en las chozas de los múrlocs.',
        'Este grupo de chozas múrloc, tras un registro minucioso, no arroja nada.$B$B...pero estás seguro de que el siguiente hallazgo será el bueno.$B$B¡Alguna de las chozas del norte tiene que tener la estatuilla de Menethil!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        285,
        'esES',
        'Este barril está medio hundido entre el barro y la hierba...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 286 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        286,
        'esES',
        'Devuelve la estatuilla',
        'Llévale la estatuilla de Menethil a Karl Boran en Puerto de Menethil, en los Humedales.',
        'Tras sacar el barril del fango y abrirlo, aparece una figurilla plateada envuelta en paja fina. Representa a un joven paladín con el martillo en alto.$B$B¡Tiene que ser la estatuilla de Menethil! Ahora debes devolvérsela a Karl Boran en Puerto de Menethil.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        286,
        'esES',
        'El capitán de la Princesa Ciega respirará aliviado al saber que hemos recuperado este valioso cargamento. Te has ganado bien esta recompensa por tus servicios.$B$BDa gusto ver a gente tan fiable en tiempos como estos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 287 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        287,
        'esES',
        'Fuerte Helocuerno',
        'Explora el Fuerte Crestagélida y mata a 5 cabecillas Crestagélida para Senir Barbaparda en Kharanos.',
        'Voy retrasado con mi informe y podrías echarme una mano, $n. Acabo de averiguar dónde se meten los trolls, pero vi tantos que me dio yuyu entrar.$b$bEsto es lo que necesito... Entra en la cueva, echa un vistazo, mata a unos cuantos trolls y vuelve aquí.$b$bToma el camino al norte desde Kharanos; al llegar al puente, sigue el río helado hacia el oeste hasta el Lago Helado. En la orilla oeste está el poblado de Brewnall. El fuerte queda al suroeste del poblado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        287,
        'esES',
        '¡Ah, $N! No dudaba de que darías con el sitio sin problemas; mis indicaciones son de primera, ya sabes...$b$bDéjame terminar primero mi informe.$b$b<Saca unos papeles y se pone a garabatear en ellos deprisa.>$b$b¡Listo! Bueno, jaja, esto sí que tiene gracia... No me importaría pedirte un último favor, $N, ¿verdad?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 288 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        288,
        'esES',
        'La Tercera Flota',
        'Cómprale una jarra de cerveza a Primoprima Fitzsimmons.',
        'Serví como primer teniente en la Señora de las Olas, uno de los buques insignia de la Tercera Flota de Kul Tiras. La Flota Condenada. Condenada porque, en su última travesía, la atacaron dragones rojos. ¡Dragones controlados por orcos!$B$BNo tuvimos ninguna oportunidad frente a ese fuego... y nuestra flota ardió y se hundió cerca de esta costa. Soy el único superviviente de aquellos barcos...$B$B...¡Oh, cómo me retumba y me duele la cabeza! Necesitaré un trago refrescante si quiero quitarme este resfriado y seguir con mi historia.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        288,
        'esES',
        '¡Eso sí que sienta bien y desata la lengua! ¡Gracias, compañero!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 289 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        289,
        'esES',
        'La tripulación maldita',
        'Mata a 13 marineros malditos, a 5 marinos malditos y al primer mate Snellig. Llévale la caja de pólvora de Snellig a Primoprima Fitzsimmons en Puerto de Menethil.',
        '<Con un buen trago entre pecho y espalda, Fitzsimmons prosigue su relato...>$B$BSoy el único superviviente de la Tercera Flota de Kul Tiras, que naufragó frente a las costas del norte. Pero aunque sea el único miembro de la flota que sigue vivo, ¡no soy el único que anda suelto! Porque en uno de nuestros barcos iba oculto un tesoro enorme y terrible, y su influjo poderoso e inquietante mantiene a mis compañeros atrapados dentro de los cascos podridos de las naves.$B$BCon todo, si logras liberar a algunos de mis hombres, quizá puedas romper su maldición.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        289,
        'esES',
        'Te lo agradezco de corazón, $N. Y también te llega la gratitud de mis compañeros malditos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 290 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        290,
        'esES',
        'Rompiendo la maldición',
        'Consigue la llave de la caja fuerte del Intrépido del capitán Halyndor.$B$BUtiliza la llave para abrir la caja fuerte cerrada del Intrépido.',
        'Para romper el encantamiento y liberar a todos mis compañeros, hay que recuperar y purificar... eso... que llevaba en mi barco. No sé qué era, pero sí que estaba a buen recaudo en la caja fuerte del barco, cuya llave guardaba el capitán Halyndor.$B$BMi antiguo capitán aún se aparece en mis sueños. Sé que ronda por mi barco maldito, el Intrépido. Quítale la llave y úsala para abrir la caja fuerte del Intrépido.$B$BLuego, cuando tengas en tu poder el objeto maldito, llévaselo a Glorin Cejadeacero en el pueblo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        290,
        'esES',
        'La llave está oxidada, pero encaja a la perfección en la cerradura.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 291 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        291,
        'esES',
        'Los informes',
        'Llévale el informe de Senir al senador Barin Rojopiedra en Forjaz.',
        '¡Excelente! Hazle llegar mi informe al senador Barin Rojopiedra. Tiene bastante mal genio, así que no dejes que su mal humor te afecte. Está en Forjaz, en la sala donde el rey Magni celebra audiencia.$b$b¿Que no sabes cómo llegar a Forjaz? Sigue el camino al norte desde Kharanos, cruza el puente y luego ve hacia el este —hay grandes estandartes flanqueando el camino— subiendo por la ladera de la montaña.$b$bPor cierto, ¿podrías evitar mencionar que te eché una mano? No quiero que piensen que no me esfuerzo por aquí, ¿sabes?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        291,
        'esES',
        '<Lee el informe a toda prisa.>$b$b¿¡Autoridad del REY!? ¿Se ha vuelto del todo loco Magni? Y ese maldito Barbaparda... ¡Se está tomando la justicia por su mano, claro que sí! Al Senado no le va a hacer ni pizca de gracia enterarse de esto.$b$b¿Qué, aún sigues aquí? ¡Largo antes de que llame a los guardias!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 292 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        292,
        'esES',
        'El Ojo de Paleth',
        'Llévale el Ojo Maldito de Paleth a Glorin Cejadeacero en Puerto de Menethil, en los Humedales.',
        'Al abrir el cofre aparece una esfera negra que palpita con una luz extraña. Es la gema de la que hablaba Fitzsimmons: un Ojo Maldito de Paleth.$B$BLlévale el Ojo Maldito de Paleth al sacerdote enano Glorin Cejadeacero, en Puerto de Menethil. Pregúntale cómo quitarle la maldición al Ojo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        292,
        'esES',
        '¿Un Ojo de Paleth? ¡Increíble! Hmm... algo no encaja con este. Lo sacaste de uno de esos pecios, ¿verdad? Pues eso lo explica todo. Aunque... no sabía que llevaran un Ojo así en la Tercera Flota...$B$BNo me extraña que Fitzsimmons estuviera tan asustado. Un Ojo de Paleth maldito no es ninguna broma.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 293 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        293,
        'esES',
        'Purificación del Ojo',
        'Llévale el Ojo Maldito de Paleth al arzobispo Benedictus. Benedictus está en la Catedral de la Luz, en la ciudad de Ventormenta.',
        'No puedo quitarle la maldición al Ojo de Paleth. Los Ojos los crearon los sacerdotes humanos, así que tendrás que ir a Ventormenta para buscar a alguien que pueda ayudarte. Habla con el arzobispo Benedictus: él está al frente de la Catedral de la Luz en Ventormenta y sabrá qué hacer.$B$BMucha suerte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        293,
        'esES',
        'Un Ojo de Paleth. Pero este ha presenciado un dolor inmenso... tuvo que ser testigo de una tragedia terrible, terrible.$b$bDeja que lo purifique, porque los Ojos fueron concebidos para brillar con fuerza y sus poderes pueden ser muy peligrosos si están corrompidos como este.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 294 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        294,
        'esES',
        'La venganza de Ormer',
        'Ormer Púas de Hierro, en el Sitio de Excavación de Whelgar, quiere que mates a 10 acechadores Manchados y a 10 silbadores Manchados.',
        'La situación es grave, está a la vista. Cuando dimos con estos huesos, atrajeron a los raptores. Esas bestias asquerosas mataron a mis hermanos y nos capturaron a mí, a Merrin y al pobre prospector que anda por aquí.$b$bAyúdanos a limpiar los Humedales de estos raptores, $N. Los acechadores Manchados y los silbadores Manchados están justo al oeste del acantilado. Acaba con 10 de cada si puedes.$b$bSerá un buen comienzo para la venganza que les tengo preparada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        294,
        'esES',
        'Matar es un trabajo sucio, pero has cumplido bien, $N. Si no tuviera que quedarme aquí con el prospector y Merrin, estaría abajo derramando sangre a tu lado.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 295 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        295,
        'esES',
        'La venganza de Ormer',
        'Ormer Púas de Hierro quiere que mates a 10 garras de navaja Manchadas y a 10 tajaflancos Manchados, y luego vuelvas a verle al Sitio de Excavación de Whelgar.',
        'Ahora toca que esos malditos raptores paguen por su sed de sangre. Justo ahí abajo hay decenas de garras de navaja Manchadas y tajaflancos Manchados. ¡Haz que esas alimañas lo lamenten matando a 10 de cada!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        295,
        'esES',
        '¡Buena limpia le has dado a esos raptores, $N!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 296 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        296,
        'esES',
        'La venganza de Ormer',
        'Ormer Púas de Hierro, en el Sitio de Excavación de Whelgar, quiere que acabes con Dientelargo y le lleves uno de sus garrones como prueba.',
        'Mientras andabas ahí abajo me fijé en que uno de esos monstruos destacaba sobre los demás. Era más grande y amenazador. Me juego lo que sea a que fue el cabecilla que trajo al resto aquí para armar este lío en la excavación.$b$bAhora te pido una última cosa, $N. Asegúrate de que Dientelargo reciba su castigo. Y dada la gravedad de sus crímenes, en este caso el castigo es la muerte. Tráeme una de sus garras como prueba de que ha caído.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        296,
        'esES',
        'Gracias, $N. Lo que has hecho aquí no quedará en el olvido. Muchos enanos inocentes murieron en este lugar simplemente haciendo su trabajo. La venganza que has impartido sobre esas bestias hará que se lo piensen dos veces antes de volver a atacar a los súbditos del rey Magni.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 297 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        297,
        'esES',
        'Recolección de ídolos',
        'Llévale a Magmar Pielroca 8 ídolos de piedra tallados.',
        'Hace poco, justo antes de que los troggs aparecieran por aquí, habíamos hallado un buen número de extraños ídolos tallados. Pero no tuvimos ocasión de estudiarlos, porque poco después nos echaron de las ruinas. Y esos ídolos tienen un efecto rarísimo sobre los troggs: ¡los vuelven locos de remate!$B$BTráeme 8 ídolos; quiero estudiarlos y sacarlos del alcance de los troggs. Encontrarás los ídolos donde los troggs están infestando el yacimiento.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        297,
        'esES',
        '¡Lo has conseguido! ¡Bien hecho, $N!$B$BY aunque te hayan dado algún golpe esos troggs enfurecidos, no tienes mala pinta. Voy a tenerte vigilado... prometes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 298 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        298,
        'esES',
        'Informe de progreso de la excavación',
        'Entrégale el informe de progreso de Ferrobria a Jern Yelmo de Cuerno en Thelsamar.',
        'Necesito que envíes a Thelsamar un informe de progreso y una reiteración de mi petición de más pólvora explosiva. Aquí tienes el informe. Llevárselo a Jern Yelmo de Cuerno: él es nuestro enlace en Thelsamar.$B$BNo es un encargo difícil, pero hay que hacerlo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        298,
        'esES',
        '¡Bah! Ferrobria está teniendo apuros con los troggs. Me pregunto si quiere esa pólvora para abrir paso en sus excavaciones o para volársela encima a esas bestias...$b$bBueno, sea como sea, ¡se ha fundido la pólvora en un abrir y cerrar de ojos!$b$bLo raro es que hace unas semanas mandé un buen cargamento. Me pregunto dónde habrá ido a parar...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 299 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        299,
        'esES',
        'Descubriendo el pasado',
        'El prospector Whelgar quiere que registres el yacimiento en busca de los 4 fragmentos que faltan de la tablilla: Ados, Modr, Golm y Neru.',
        'Antes de la invasión descubrí una gran tablilla llamada Piedra de Goaz. La traducción se corta en 4 puntos. Habla de un "plan divino" y de una "profecía funesta".$b$bMe temo que el tiempo se nos echa encima. Soy demasiado mayor para bajar y plantar cara a esos monstruos, pero tú eres fuerte.$b$bExplora el yacimiento y recupera los 4 fragmentos de tablilla que faltan: Ados, Modr, Golm y Neru. Búscalos entre antigüedades o donde la tierra esté removida. Tráemelos para que podamos empezar a desentrañar el misterio.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        299,
        'esES',
        '¡Ah, la Piedra de Goaz está completa! Buen trabajo, $N. ¡Buen trabajo de verdad! Ahora puedo seguir con la delicada traducción de este texto titánico. Ya empiezo a distinguir palabras nuevas. Hmm... aquí dice: "Dioses Antiguos... Encadenados bajo tierra". Esto es el principio de algo grandioso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;