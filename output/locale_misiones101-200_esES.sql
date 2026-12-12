-- === MISION ID: 101 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        101,
        'esES',
        'El Totem de la Infligición',
        'Trae 10 Mandíbulas de Esqueleto, 10 Dedos de Espectro y 5 Frascos de Veneno de Araña a Madam Eva en Barrio Oscuro.',
        'Conforme el misticismo corrupto se cuela por el bosque, la necesidad de protección propia es indiscutible, $N. Las brisas susurran conmigo y me hablan de un gran peligro que aguarda pacientemente para ti en un futuro próximo.$b$bSi deseas protegerte, noble $c, tráeme 10 colmillos de ghoul, 10 dedos de esqueleto y 5 frascos de veneno de araña. Por ti te encantará un Totem de Inflicción que hará daño a quienes intenten actuar violentamente contra ti.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        101,
        'esES',
        'Muy sabio de tu parte, $N. Este Totem de Inflicción te ayudará a protegerte contra el mal que acecha en todo Azeroth y más allá. Cuando te sientas amenazado, sostén este totem y encuentra consuelo en su aura mágica. Sé valiente, justo $c. Necesitarás toda la valentía que puedas reunir, ya que veo mucho derramamiento de sangre en tu futuro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 102 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        102,
        'esES',
        'Patrullando Occidental',
        'Trae 8 patas de gnol a Capitán Danuvin en la Colina del Sentinela.',
        'Ventormenta nos ha abandonado. Un viento fétido de depravación sisea por las llanuras de los Páramos de poniente. Ese era mi hogar y no daré la espalda a los ciudadanos que eligen quedarse aquí. Los antiguos agricultores, haremos nuestra resistencia.$b$bTu misión, si decides aceptarla, es patrullar las praderas de los Páramos de poniente. Localiza y mata a esos villos Gnolls que parecen estar actuando en complicidad con los ladrones de las minas de la muerte. Traeme ocho zarpas de Gnoll e inspiraré tu valentía.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        102,
        'esES',
        'Bien hecho, $N. Con valientes aventureros como tú luchando a favor de la Milicia del Pueblo, el Páramos de Poniente podría volver a ser el próspero huerto que alguna vez fue. Por favor acepta esto en reconocimiento de tus esfuerzos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 103 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        103,
        'esES',
        'Guardián de la llama',
        'Trae 5 Flacones de Aceite al Capitán Grayson en la Farolera Oeste.',
        'La noche en que fallecimos mi familia y yo como guardián del faro fue horrible. Observé, impotente, cómo Ojo Mortecino dirigía el ataque. Pero lo hecho, hecho está; ahora me preocupa la seguridad de los marineros del Gran Mar cuyas naves se acercan a las peligrosas rocas de la costa. Sin nadie que vigile la llama, la responsabilidad recae sobre mí.$b$bAyúdame a mantener encendida la antorcha trayéndome 5 frascos de aceite de los acechadores de la costa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        103,
        'esES',
        'Alabarte, valiente $c. Las rocas de la Costa Occidental brillarán gracias a tu arduo trabajo. Muchas vidas se salvarán mientras la antorcha permanezca encendida.$B$BMurió en vano en esta misma orilla. Mi destino en el más allá es asegurarme de que nadie siga mi triste camino.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 104 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        104,
        'esES',
        'La amenaza costera',
        'Trae una escama de Ojo Mortecino al capitán Grayson en el Faro del Oeste.',
        'Cuando mi vida terminó en las rocas, no tenía ni idea de qué me esperaba en el más allá. Esa noche el faro estaba oscuro porque Ojo Mortecino asustó a la familia del guardián. Regresaron y reencendieron la llama, pero Ojo Mortecino convenció a los múrlocs más débiles para que asaltaran el faro junto con él una vez más. La segunda vez no tuvieron tanta suerte y ante mis ojos perdieron la vida desesperadamente.$b$bMátalo si lo ves por las costas, tráeme una de sus escamas y te recompensaré.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        104,
        'esES',
        'Así que el feo Ojo Mortecino está muerto. Muy bien hecho, $N. Con tus manos se puso fin a una vida, pero quizá muchas más fueron salvadas. El Gran Mar, peligroso como es, será un poquito más seguro esta noche gracias a tu hazaña.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 105 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        105,
        'esES',
        '¡Ay, Andorhal!',
        'Lleva el fragmento de filacteria de Araj al alto ejecutor Derrington en El Baluarte, Tierras de la Peste del Oeste.',
        '¡Por fin ha llegado el momento de atacar Andorhal y expulsar al exánime que la controla!$B$BEn las ruinas de la ciudad es donde el exánime Araj el Invocador ejerce su dominio. Está protegido por numerosas hordas que rodean los restos del centro de la ciudad, y su guardia personal vinculada directamente a él es formidable. Necesitarás muchos aliados para tener siquiera una oportunidad de enfrentarte a él con éxito.$B$B¡Destruye a Araj, $N, y tráeme un fragmento de su filacteria como prueba!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        105,
        'esES',
        '¡Lo has logrado! ¡Araj... el exánime ha sido derrotado por fin!$B$BHas prestado un servicio inmenso a la Horda en este día, $N. Tu valentía y perseverancia son prueba de lo que significa ser un verdadero héroe. Por favor, acepta esto como muestra para que todos lo vean y sepan que has dado a la Horda una victoria memorable.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 106 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        106,
        'esES',
        'Jóvenes amantes',
        'Entrega la carta de amor de Maybell a Tommy Joe Stonefield.',
        '¡Ay, qué desdicha la mía! Mi corazón pertenece a Tommy Joe Stonefield, pero nuestras familias son enemigas mortales. Por eso no puedo verlo, aunque me duelan los ojos de pensar en su apuesto rostro.$B$BPor favor, entrégale esta carta a Tommy Joe. Suele estar junto al río, al oeste de la Finca Stonefield, que queda al oeste de aquí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        106,
        'esES',
        '¡Ay! No soporto estar separado de ella. ¡Tengo que verla!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 107 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        107,
        'esES',
        'Nota para William',
        'Entrega la nota de la abuela Stonefield a William Pestle.',
        '¡Apuesto a que William Pestle tiene alguna poción para unir a nuestros dos jóvenes enamorados!$B$BToma, llévale esta nota a William. Se aloja en la Posada Orgullo de León, en Villadorada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        107,
        'esES',
        'Se me parte el corazón por esas dos pobres almas, Maybell y Tommy Joe. Recuerdo haber sido joven y haber estado enamorado una vez.$b$b¡Hay que hacer algo para ayudarlos! Déjame pensar...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 108 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        108,
        'esES',
        '<TXT> Recompensa misteriosa',
        '',
        '',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 109 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        109,
        'esES',
        'Preséntate ante Gryan Stoutmantle',
        'Habla con Gryan Stoutmantle. Suele encontrarse en la torre de piedra de la Colina del Centinela, justo al lado del camino, en mitad de los Páramos de Poniente.',
        'Me parece que ya has visto bastante combate en tu vida, $c. Si aún no lo has hecho, deberías presentarte ante Gryan Stoutmantle. Dirige la Milicia del Pueblo, cuyo objetivo es proteger las tierras de los Páramos de Poniente. Seguro que le vendrá bien tu ayuda. Suele encontrarse en el torreón de piedra de la Colina del Centinela, justo al lado del camino, en mitad de los Páramos de Poniente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        109,
        'esES',
        'Ah, ¿conque mi amigo te ha enviado aquí? ¡Qué amable!$B$BBueno, la monarquía de Ventormenta nos ha abandonado. Ahora depende de la Milicia del Pueblo mantener esta tierra libre de corrupción. Si nuestra causa te interesa, puedo poner tus habilidades de combate al servicio de la libertad.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 110 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        110,
        'esES',
        'Análisis de partes de insecto',
        'Consulta en Gadgetzan al alquimista Pestlezugg sobre su análisis de las partes de insecto.',
        'Voy a dedicar un tiempo a revisar el equipo topográfico de Scrimshank... y también a poner en orden sus pertenencias personales. Me da en la nariz que esta no será la última baja que suframos contra estos bichos.$B$BMe gustaría que comprobaras con el alquimista Pestlezugg si ha tenido oportunidad de procesar las partes de insecto que le enviamos. Si están listas, tráemelas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        110,
        'esES',
        'Sí, aquí tienes los resultados. Son... inquietantes, por decir algo.$B$BNuestra sospecha inicial de que una fuerza externa controla a estas criaturas parece ser cierta. De ser así, no solo nos enfrentamos a una fuerza poderosa y desconocida, sino también maligna. Estas criaturas han sido alteradas para convertirlas en auténticas máquinas de destrucción. Nunca había visto nada igual.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 111 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        111,
        'esES',
        'Habla con Gramna',
        'Habla con Gramna Stonefield.',
        'Por favor, $N, habla con mi abuela. Si alguien puede encontrar una manera de unirnos a Maybell y a mí, es ella.$B$BEstá dentro de nuestra casa, al este de aquí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        111,
        'esES',
        'Mientras nuestras familias sigan enfrentadas, Tommy Joe y Maybell no tienen mucho futuro, pero... quizá podamos juntarlos por un rato.$B$BHmm, ¿qué podemos hacer...?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 112 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        112,
        'esES',
        'Recolectando algas marinas',
        'Trae 4 brotes de alga cristalina a William Pestle en Villadorada.',
        'Puedo preparar un licor de invisibilidad para Maybell, así podrá escabullirse de los Viñedos Maclure e ir a ver a Tommy Joe. Pero para hacer el licor necesito algas cristalinas.$B$BAunque normalmente las algas crecen en el océano... a veces los múrlocs las recogen. Mira a ver si los múrlocs cerca del Lago Cristal tienen alguna. El Lago Cristal está justo al este de Villadorada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        112,
        'esES',
        'Lo has conseguido. ¡Muy bien hecho! Ahora, dame un momento mientras preparo la poción...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 113 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        113,
        'esES',
        'Análisis de partes de insecto',
        'Entrega el informe al topógrafo jefe Fizzledowser en Gadgetzan. Asegúrate de que te haga una copia del informe, tal como pidió el alquimista Pestlezugg.',
        'El topógrafo jefe Fizzledowser necesita ver este informe de inmediato. De hecho... todo el que sepa leer debería verlo. Nos enfrentamos a una amenaza grave y seria no solo para Tanaris y Gadgetzan, sino que, si no se frena, podría afectar a todo el sur de Kalimdor. ¡Es más, incluso podría afectar a todo Azeroth; esto no da señales de detenerse!$B$BHaz que Fizzledowser saque una copia del informe para que lo distribuyas libremente entre tu gente. ¡Todos deben conocer esta amenaza!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        113,
        'esES',
        'Gracias por traer el informe, topógrafo auxiliar $N; aquí tienes tu paga por tus diligentes servicios para la Compañía de Aguas de Gadgetzan.$B$BAunque por lo general no me hace gracia divulgar información valiosa sin restricciones a quienes normalmente pagarían buena moneda por ella, conozco a Pestlezugg desde hace años. Si él recomienda hacerlo público, así será. Dame un momento y te preparo una copia.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 114 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        114,
        'esES',
        'La escapada',
        'Lleva el licor de invisibilidad a Maybell Maclure.',
        'Lleva este licor de invisibilidad a la joven Maybell. Debería durarle lo suficiente para ir a ver a Tommy Joe.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        114,
        'esES',
        '¡Oh, Dios mío! Me siento culpable por engañar a mi familia, pero lo que siento por Tommy Joe es demasiado fuerte para ignorarlo.$b$bGracias, $N. Beberé este licor en cuanto tenga ocasión y me escabulliré con mi amado.$b$bY para ti... por favor, toma esto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 115 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        115,
        'esES',
        'Magia sombría',
        'Trae 3 orbes de medianoche al mariscal Marris en Lakeshire.',
        'Los orcos Roca Negra contrataron taumaturgos oscuros para apoyar sus ataques en Crestagrana y trajeron consigo artefactos de poder oscuro: orbes de medianoche. Estos orbes han asestado golpes decisivos contra las defensas de Crestagrana, y es vital que retiremos del conflicto esos objetos corrompidos por los demonios.$B$BBusca y entrégame los orbes de medianoche que lleven los taumaturgos oscuros Roca Negra que mates. Luego me desharé de ellos, ¡pues este mundo sería mejor sin ellos!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        115,
        'esES',
        'Gracias, $N. Los enviaré a destruir de inmediato.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 116 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        116,
        'esES',
        'Tiempos secos',
        'El tabernero Daniel, de Lakeshire, necesita un barril de cerveza Trueno, una barrica de Merlot, una botella de aguardiente y un odre de ron dulce.',
        'Estoy en un buen aprieto aquí, $N. Las botellas están a punto de quedarse vacías. El último envío de licor lleva muchísimo retraso. La invasión orca ha sido un infierno.$b$b¿Quizá puedas echarme una mano?$b$bNecesito que recojas un barril de cerveza Trueno de Grimbooze Trueno en las colinas de los Páramos de Poniente, una barrica de Merlot de Ventormenta, una botella de aguardiente de Villa Oscura y un odre de ron dulce de Villadorada. Tráemelos y me aseguraré de recompensarte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        116,
        'esES',
        '¡Buen trabajo, $N! Conozco bien los caminos que has tenido que recorrer para reunir este buen surtido de licores. ¡Pero mis parroquianos volverán a estar contentos!$b$bMi mujer es una gran costurera. Por favor, acepta esta capa que ha hecho a cambio de tus servicios.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 117 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        117,
        'esES',
        'Cerveza Trueno',
        'Lleva a Grimbooze Trueno 5 unidades de lúpulo para completar su brebaje especial.',
        'Date prisa, amigo mío, muévete con ligereza $bPara que nuestra cerveza oscura sepa $bMás a cerveza y menos a estofado, $bHace falta lúpulo para hacer la bebida.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        117,
        'esES',
        'Lúpulo y cebada, levadura y malta $bLas papilas gustativas sienten un asalto sin falta, $bNo hace falta rogar ni suplicar $b¡Porque la cerveza Trueno llega en un barril!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 118 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        118,
        'esES',
        'El coste de las herraduras',
        'Entrega la nota de Verner al herrero Argus en Villadorada, en el bosque de Elwynn.',
        'He estado gastando tanto hierro equipando a los guardias de Ventormenta que no me queda suficiente para herrar las monturas del establo!$B$BLlévale esta nota al herrero Argus en Villadorada. Le explico mi problema y le pido que me envíe un cargamento de herraduras.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        118,
        'esES',
        'Jajaja, así que el viejo Verner necesita herraduras, ¿eh?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 119 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        119,
        'esES',
        'Vuelve con Verner',
        'Vuelve junto a Verner Osgood en Lakeshire, Crestagrana. Llévale el cofre de herraduras.',
        'De acuerdo, le daré sus cincuenta herraduras...$B$B¡Aquí las tienes, bien embaladas y listas! Dile a Verner que ha sido un placer hacer negocios con él, ¡y asegúrate de que lea la nota que va con la caja!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        119,
        'esES',
        'Gracias, me haces un buen favor.$b$bPero ¿qué demonios es esto? Argus mandó una nota con la caja... ¿Qué? ¿Argus quiere que le PAGUE yo? ¡Bah!$b$bBueno, $N, gracias por tu ayuda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 120 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        120,
        'esES',
        'Mensajero a Ventormenta',
        'El magistrado Solomon te ha dado un informe que debes entregar al general Marcus Jonathan en Ventormenta. El magistrado quiere que vuelvas a hablar con él en cuanto lo entregues.',
        'Son tiempos difíciles, $c. El asentamiento está bajo asedio constante. Sin refuerzos, acabaremos cayendo. El mensaje que te confío es de suma importancia. Lleva este informe al general Marcus Jonathan de Ventormenta de inmediato. En cuanto hagas la entrega, vuelve a verme al instante con cualquier noticia, buena o mala.$b$b¡Date prisa!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        120,
        'esES',
        'Tranquilo, $c.$b$bEl magistrado Solomon es un líder noble. Sus palabras tienen mucho peso para mí. Pediré consejo al rey y le pondré al tanto de la situación. Asegúrale al buen magistrado que cuenta con el respaldo del ejército de Ventormenta. Enviaremos refuerzos en cuanto tengamos respuesta del monarca.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 121 (LOCALE esES) ===
-- === MISION ID: 121 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        121,
        'esES',
        'Mensajero a Ventormenta',
        'Entrega la carta de respuesta del general Marcus Jonathan al magistrado Solomon en Lakeshire.',
        'Mientras espero una respuesta del Rey, quiero que lleves esta carta al magistrado Solomon.$b$bA tus órdenes, $c.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        121,
        'esES',
        'Gracias por tu tiempo, $c. Por tus servicios a Lakeshire y Ventormenta te recompenso con estas monedas.$b$bAhora, si me disculpas, encuentro esta correspondencia algo misteriosa. Algo no anda bien en nuestro reino. Temo que esto sea el comienzo de un conflicto, y no el final.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 122 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        122,
        'esES',
        'Escamas de la fosa inferior',
        'Reúne 6 escamas inferiores de crías de dragón negro y llévaselas a Verner Osgood en las montañas de Crestagrana.',
        'Necesito algunas escamas de la parte inferior del cuerpo de crías de dragón negro para pagarle las herraduras que me envió Argus desde Villadorada. Si consigues traerme 6, podré pagarle a Argus con algo... y quedarme con lo suficiente para hacer algo para ti.$B$BLas crías de dragón negro suelen volar al sur de Lakeshire, pero no paran quietas. Tendrás que estar atento y cazarlas cuando las veas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        122,
        'esES',
        '¡Gracias! Con estas saldaré mi deuda con Argus...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 123 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        123,
        'esES',
        'El Recolector',
        'Ve junto al mariscal Dughan en Villadorada y entrégale El calendario del Recolector.',
        'Esta nota es un calendario con una lista de días y horas en las que alguien —descrito solo como «el Recolector»— recibirá un cargamento de oro procedente de las minas del bosque de Elwynn.$B$BA juzgar por el calendario, parece que el Recolector anda cerca del Huerto de Calabazas de Brackwell, al este de Elwynn.$B$BEso suena importante. Deberías informárselo al teniente Dughan en Villadorada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        123,
        'esES',
        'Mmm... He oído hablar del «Recolector», pero no sé para quién trabaja. Gracias por el horario. Nos ayudará a resolver este misterio.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 124 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        124,
        'esES',
        'Una jauría de gnolls',
        'Mata a 10 brutos Zarpaferoz y a 8 místicos Zarpaferoz, y luego regresa junto a Verner Osgood.',
        '¡Como si no tuviéramos bastante con los orcos atacantes! Ahora tengo brutos y místicos gnolls acechando por la ladera al norte de mi establo, llevándose mis caballos cuando se apartan...$B$BSi puedes librarte de esos gnolls, mis caballos y yo te estaremos muy agradecidos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (124, 'esES', 'Gracias por toda tu ayuda, $N.', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 125 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        125,
        'esES',
        'Herramientas perdidas',
        'El capataz Oslow, de Lakeshire, quiere que recuperes su caja de herramientas del fondo del lago Etéreo.',
        'Necesito de verdad tu ayuda aquí, $N. Con el pueblo bajo asedio, ha sido difícil conseguir suministros. Me estaban trayendo las herramientas en carreta desde Villadorada, pero el puente fue destruido. Cargamos las herramientas en una barcaza, pero los orcos la alcanzaron con una catapulta. ¡Qué suerte la mía! Mi caja de herramientas se hundió justo al fondo del lago.$b$bRecupera mi caja de herramientas, $N, y te haré una oferta que no podrás rechazar.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        125,
        'esES',
        '¡Magnífica recuperación, $N! Jamás pensé que volvería a ver estas herramientas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 126 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        126,
        'esES',
        'Gruñidos en las colinas',
        'Trae la pata de Aullador a Verner Osgood en Lakeshire.',
        '$N, los gnolls siguen ahí fuera. Puedo oír sus aullidos mientras cazan en las colinas que dominan Lakeshire. Y uno de esos aullidos destaca sobre el resto: Aullador, su líder.$B$B¡Acaba con Aullador y haz que su manada huya! Tráeme una de sus patas como prueba.$B$BY ten cuidado; este gnoll es su líder por algo. No es un cualquiera...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        126,
        'esES',
        'De nuevo, gracias por tu ayuda. El ejército de Ventormenta está tan ocupado haciendo frente a los orcos que no tiene suficientes tropas para proteger Crestagrana contra amenazas locales como los gnolls.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 127 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        127,
        'esES',
        'Vendiendo pescado',
        'Trae 10 pintos del sol a la jefa de muelles Baren en Lakeshire.',
        'El lago Etéreo es famoso por sus pintos del sol. Siempre hay demanda... ¡y me estoy quedando sin ellos!$B$BTráeme un lote de diez y te pagaré bien. Si no puedes pescarlos, entonces... ¡quizá puedas quitárselos a los múrlocs!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        127,
        'esES',
        '¡Un placer hacer negocios contigo, compañero!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 128 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        128,
        'esES',
        'Recompensa de Roca Negra',
        'Mata a 15 campeones Roca Negra y habla con el guardia Howe en Lakeshire para recibir tu recompensa.',
        'Hay que aplastar al clan Roca Negra. El enemigo ha invadido nuestras tierras. Estas montañas pertenecen por legítimo derecho al rey de Ventormenta. Nuestros informes indican que los jefes de cada unidad del clan son conocidos como campeones. Los encontrarás en su campamento al norte, justo al oeste del camino hacia Las Estepas Ardientes.$b$bEl magistrado Solomon quiere muertos a esos brutos despreciables. Acaba con 15 campeones Roca Negra y vuelve a verme.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        128,
        'esES',
        'Veo que has luchado con valor contra el clan Roca Negra, $c. Tu servicio a nuestro asentamiento es grande de verdad.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 129 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        129,
        'esES',
        'Una comida gratis',
        'Lleva el almuerzo de Parker al guardia Parker. Patrulla el camino que lleva al Bosque del Ocaso.',
        '¿Me harías un favor? Le he preparado el almuerzo al guardia Parker, pero está de patrulla... Es un guardia de Ventormenta grande y fuerte que sabe valerse por sí mismo, pero ahí fuera es demasiado peligroso para alguien de a pie como yo.$B$BAsí que, si le llevas su almuerzo, ven luego por aquí y te daré una comida gratis. Parker patrulla el tramo del camino que lleva al Bosque del Ocaso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        129,
        'esES',
        '¡Gracias, de verdad necesitaba esa comida! Defender Lakeshire de los orcos y los gnolls es un trabajo agotador.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 130 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        130,
        'esES',
        'Visita al herborista',
        'Habla con la herborista de Crestagrana, Martie Jainrose.',
        'Antes de volver con Darcy, ¿puedes traerle unas flores? Puedes conseguirlas en la herboristería de Lakeshire, en el extremo oeste del pueblo.$B$B¡Pero cuando recojas las flores... no le digas a Martie, la herborista, de dónde son ni quién las ha pedido!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        130,
        'esES',
        '¿Necesitas un ramo de flores? No llevas mucho tiempo por aquí... ¿no habrás encontrado ya un dulce amor en el pueblo?$B$BSé que no debería meterme, pero es bonito ver que el amor está en el aire... sobre todo en tiempos tan peligrosos como estos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 131 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        131,
        'esES',
        'Entregando narcisos',
        'Entrega el ramo de narcisos a Darcy.',
        'Aquí tienes tu ramo. Los narcisos los elegí para ti. ¡Son mis favoritos!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        131,
        'esES',
        '¡Ay, qué bonitos! ¡No puedo esperar a ponerlos en agua!$b$bPero... estas son las flores favoritas de Martie. Parker no te habrá mandado a pedirle este ramo a esa celosa, ¿verdad? ¿No le diste a entender para quién eran?$b$bBueno, no es tu culpa. Gracias, y aquí tienes tu comida.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 132 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        132,
        'esES',
        'La Hermandad Defias',
        'Entrega la nota de Wiley a Gryan Stoutmantle en los Páramos de Poniente.',
        'Lo que voy a decirte podría costarme la vida. La Hermandad Defias está tramando algo grande. Últimamente estaban colaborando con varios gnolls, kóbolds e incluso goblins.$b$bLlévale esta nota a Stoutmantle. Explícale todo lo que sé sobre el asunto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        132,
        'esES',
        '¡Bah! Debería haber dejado que ese canalla se pudriera donde estaba cuando tuve ocasión. Pero esta información es crucial. Buen trabajo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 133 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        133,
        'esES',
        'Una efigie espantosa',
        'Reúne 7 costillares de necrófago y llévaselos a la choza de Abercrombie.',
        '¡Vivo tan lejos de la protección de las ciudades que es un milagro que los necrófagos y los no-muertos no me hayan devorado ya! De hecho, ayer mismo una manada de devoracaras aporreaba las paredes de mi casa.$B$BQuiero hacer una efigie, una especie de «espantapájaros» para los necrófagos. Para ello necesito costillares de necrófago. Puedes conseguirlos de carroñeros, devoracaras, roehuesos, despojos y portadores de peste.$B$BConsígueme los costillares y te pagaré unas monedas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        133,
        'esES',
        'Ah, gracias. ¡Estos me vendrán de maravilla!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 134 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        134,
        'esES',
        'Ladrones ogros',
        'Devuelve la caja de Abercrombie a Abercrombie.',
        '¡Hace unas semanas estaba recogiendo hierbas lejos de casa y me atacó un grupo de ogros! Salí corriendo y me vi obligado a dejar atrás una caja con herramientas y hierbas valiosas.$B$BTras hacerme huir, los ogros marcharon ufano paso hacia la colina de los ogros, al sur del Bosque del Ocaso. Estoy seguro de que mi caja está cerca de esa colina.$B$BPor favor, $N, recupera esa caja para mí, que echo mucho de menos lo que había dentro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        134,
        'esES',
        'Gracias a los No... bueno, ¡gracias a TI, $N! Te has ganado tu recompensa con creces.$B$B¡Ajá! ¡Felices! ¡Felices noches nos esperan!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 135 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        135,
        'esES',
        'La Hermandad Defias',
        'Entrega la nota de Wiley a Mathias Shaw en Ventormenta.',
        'Me pregunto qué quiso decir Wiley al mencionar a los canteros. Quizá fue un simple lapsus. ¿Podría haber alguna relación entre la Hermandad Defias y los canteros? Solo alguien podría saberlo con certeza: Mathias Shaw, jefe de SI:7. Muéstrale la nota de Wiley y pide que aporte algo más a este misterio creciente. Si te cuesta encontrar a Shaw, busca en el Cuartel de la Ciudad Vieja.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        135,
        'esES',
        'Este asunto podría ser más complejo de lo que imagina Stoutmantle.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 136 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        136,
        'esES',
        'El tesoro oculto del capitán Sanders',
        'Busca el baúl de los pies del capitán Sanders y revisa su interior en busca de la siguiente pista.',
        'Si estás leyendo esto, significa que el viejo capitán Sanders ha encontrado su tumba en las profundidades. Así que ahora mi tesoro es tuyo; solo tienes que seguir las pistas.$b$bPrimero tienes que encontrar mi baúl de los pies. Probablemente esté medio enterrado en la arena a estas alturas, cerca de la costa oeste de los Páramos de Poniente, junto al naufragio. Hay muchos barcos hundidos, pero solo un ancla oxidada en la costa. ¡Encuentra ese ancla y hallarás mi baúl! Busca allí la siguiente pista.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        136,
        'esES',
        'El viejo cofre cruje al abrirse despacio. Parece que solo contiene arena y agua. ¡Pero espera! Un cangrejo diminuto salta con una pista del tesoro entre las pinzas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 137 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        137,
        'esES',
        '<NYI> <TXT> Condecoración de Ventormenta',
        'El general Marcus Jonathan, en Ventormenta, aceptará una condecoración del bosque de Elwynn. Entregarle ese documento te recompensará con un escudo o una armadura a elegir.',
        'Si consigues una distinción de uno de nuestros mariscales, tráemela. Te servirá para conseguir unos guantes con el emblema del león.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 138 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        138,
        'esES',
        'El tesoro oculto del capitán Sanders',
        'Encuentra el viejo barril junto a la chimenea en ruinas y busca en él tu siguiente pista.',
        'La pista del tesoro dice: ¡Buen trabajo, grumete! Ahora tienes que poner rumbo al este. Al este entre las rocas, al este hasta el camino. Busca los restos de la vieja chimenea junto al camino. Allí encontrarás un barril viejo con tu próxima pista.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (138, 'esES', '¡Buen trabajo, cazatesoros!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 139 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        139,
        'esES',
        'El tesoro oculto del capitán Sanders',
        'Busca la jarra vacía junto al molino para encontrar la siguiente pista.',
        'Al rebuscar en el barril descubres otro trozo de pergamino. Dice así: Ahora, desde este barril, ve hacia el norte. En línea recta, como vuela el cuervo, sigue caminando hasta ver la jarra vacía junto al único molino de los acantilados costeros. Si miras cerca de esa jarra, quizá encuentres lo que buscas.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        139,
        'esES',
        '¡Estás a punto de llevarte el premio gordo, cazatesoros!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 140 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        140,
        'esES',
        'El tesoro oculto del capitán Sanders',
        'Localiza el cofre del capitán Sanders y ábrelo para recibir tu recompensa.',
        'Por supuesto, en el fondo de la vieja jarra hay otra pista para el tesoro de Sanders. La tinta se ha corrido en algunos tramos y el papel huele a whisky, pero logras leer algunas palabras: ¡Ahora que has encontrado la vieja jarra de whisky, estás casi frente al tesoro! Camina hacia el oeste desde la botella hasta llegar a la orilla. Una vez llegues al agua, ¡no te pares! Nada hacia el oeste hasta dar con la isla de mi caja fuerte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        140,
        'esES',
        'Las bisagras del viejo cofre están oxidadas, pero aún aguantan. Fuerzas la cerradura y te haces con el botín.$B$B¡Felicidades!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 141 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        141,
        'esES',
        'La Hermandad Defias',
        'Entrega el informe de Shaw a Gryan Stoutmantle en los Páramos de Poniente.',
        'El gremio de canteros estaba dirigido por un hombre llamado Edwin VanCleef. VanCleef era el encargado de reconstruir Ventormenta tras el saqueo orco de la Primera Guerra. Parece que VanCleef y sus hombres no quedaron contentos con el trato del rey una vez terminada la reconstrucción. Eso explicaría muchas cosas.$b$bHe escrito un informe más detallado para tu superior en los Páramos de Poniente. ¡Ve a verlo de inmediato!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        141,
        'esES',
        'Edwin VanCleef... Conozco bien ese nombre. Pensar que un hombre tan diligente y capaz acabara convertido en semejante escoria me revuelve las tripas. Necesitaré más pruebas antes de creerlo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 142 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        142,
        'esES',
        'La Hermandad Defias',
        'Busca al mensajero Defias en los Páramos de Poniente y entrégale su mensaje a Stoutmantle.',
        'Tenemos que descubrir dónde se esconde la Hermandad Defias. $N, mis exploradores informan de que han visto a un mensajero Defias por los caminos entre el Páramo Lunar, la Cantera de Costa Dorada y la mina Jangolode. Quiero que lo captures. Si se resiste, mátalo y tráeme lo que lleve encima.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        142,
        'esES',
        'Esta sí que es una prueba sólida de que VanCleef está al mando. Ahora necesitamos saber dónde se oculta el grupo Defias.$b$bHemos tenido algo de suerte mientras estabas fuera. Capturamos a un ladrón que intentaba asaltar la carreta de Saldean. Nos prometió llevarnos hasta la guarida a cambio de su vida. Quiero que escoltes al traidor para que nos muestre el sitio. Vuelve a verme en cuanto descubras su ubicación.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 143 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        143,
        'esES',
        'Mensajero a los Páramos de Poniente',
        'El magistrado Solomon quiere que entregues su petición por escrito a Gryan Stoutmantle en los Páramos de Poniente.',
        'Pasa algo raro con las tropas de Ventormenta. Deberían haber llegado aquí en masa hace tiempo. Sin embargo, el tiempo es un lujo que no podemos permitirnos. No me quedaré de brazos cruzados viendo morir a la gente de Lakeshire sin buscar más ayuda. He oído que se está formando una milicia popular en los Páramos de Poniente.$b$bVe a hablar con su líder, Gryan Stoutmantle. Quizá los hombres de Stoutmantle puedan echarnos una mano aquí hasta que el rey envíe refuerzos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        143,
        'esES',
        'Buen mensajero, has servido bien a tu señor.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 144 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        144,
        'esES',
        'Mensajero a los Páramos de Poniente',
        'Regresa junto al magistrado Solomon con la respuesta de Gryan Stoutmantle.',
        'Me duele leer la nota del magistrado Solomon. Está claro que no sabe la guerra que se libra en los Páramos de Poniente; si lo supiera, no esperaría ayuda de la milicia. Si Ventormenta no nos hubiera abandonado también, no necesitaríamos una milicia.$b$bLleva esta respuesta a tu superior en Crestagrana, $c. Y dile que lamento de corazón la pérdida de buenos hombres.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        144,
        'esES',
        'Vaya, esto no pinta nada bien. No me había dado cuenta de que la situación de Stoutmantle es parecida a la nuestra aquí en Lakeshire. ¿Qué asunto puede ser tan grave como para apartar al ejército de Ventormenta de su propia gente? Bah, mejor no pensarlo en voz alta.$b$bToma, mensajero. Acepta estas monedas por tus servicios al pueblo. Puede que vuelva a requerirte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 145 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        145,
        'esES',
        'Mensajero a Villa Oscura',
        'El magistrado Solomon quiere que le entregues una carta a lord Ebonlocke en Villa Oscura.',
        'Necesito tu ayuda una vez más. Le he escrito a lord Ebonlocke para pedirle que envíe a sus guardias entrenados, la Guardia Nocturna, para ayudar a defender Lakeshire. Es fundamental que este mensaje llegue a sus manos cuanto antes. Ve con muchísimo cuidado. Ebonlocke es el alcalde de Villa Oscura, en el corazón del Bosque del Ocaso. No te salgas de los caminos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        145,
        'esES',
        'Gracias por haber hecho un viaje tan largo hasta aquí. Es información realmente importante.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 146 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        146,
        'esES',
        'Mensajero a Villa Oscura',
        'Regresa junto al magistrado Solomon con la carta de respuesta de lord Ebonlocke.',
        'Si no conociera en persona al magistrado Solomon, diría que ha perdido el juicio. ¿Mandar a la Guardia Nocturna a Lakeshire porque Ventormenta se niega a ayudar? La Guardia Nocturna se creó porque Ventormenta nos abandonó cuando esta maldita corrupción empezó a filtrarse por la región. Si enviara a mi Guardia Nocturna, este pueblo caería en manos de la oscuridad antes de que los guardias llegaran al lindero del bosque.$b$bLleva esta carta de respuesta a tu superior en Lakeshire.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        146,
        'esES',
        '¡Por la Luz! El ejército de Ventormenta se retiró de los Páramos de Poniente. ¿Y la Guardia ya no protege Villa Oscura? Hay traición por todas partes. ¿Cómo puede estar pasando esto?$b$bOh, olvidaba recompensar tu servicio, $c. Toma unas monedas. Ahora discúlpame. Algo anda muy mal en Ventormenta y tengo que averiguarlo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 147 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        147,
        'esES',
        'La caza',
        'Busca y mata al «Recolector», y luego vuelve junto al mariscal Dughan con el anillo del Recolector.',
        '¡Si el «Recolector» está sacando oro de nuestras minas, está robando al reino! Lleva al Recolector ante la justicia y tráeme el anillo que figura en la lista que me diste. Podría decirnos con quién trabaja...$B$BEsa lista indica que el Recolector se esconde en el Huerto de Calabazas de Brackwell. Deberías buscarlo allí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        147,
        'esES',
        'Lo encontraste, ¿eh? Muy bien hecho, $N. ¡Ya no volverá a «recolectar» más en las minas de Elwynn!$B$BY este anillo que has hallado es curioso... Es un anillo de miembro del antiguo gremio de canteros de Ventormenta. ¿Por qué tendría un simple ladrón el anillo de un gremio artesanal, y por qué andan los bandidos Defias recogiendo dinero de nuestras minas?$B$BPreguntas difíciles. Ojalá algún día tengamos respuesta.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 148 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        148,
        'esES',
        'Suministros de Villa Oscura',
        'Habla con Madame Eva.',
        'Oh, ¿qué va a hacer un pobre anciano? Necesito algunos suministros de Villa Oscura, pero el pueblo está muy lejos y soy tan viejo y débil... nunca haría el viaje.$B$B¿Puedes ir a Villa Oscura y traerme algo de hilo de pelo espectral? Puedes conseguirlo de Madame Eva en su casa, en la plaza de Villa Oscura.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        148,
        'esES',
        'Ah, ¿conque necesitas hilo de pelo espectral? Lo siento, no me queda ninguno, pero podría hacerlo para ti... si me traes pelo espectral.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 149 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        149,
        'esES',
        'Hilo de pelo espectral',
        'Lleva el peine espectral a Mary la Ciega.',
        'Hay un espíritu triste y desdichado, Mary la Ciega, que ronda por una vieja granja en las colinas al sur de Villa Oscura.$B$BToma este peine espectral y pídele a Mary la Ciega que se peine con él. Luego tráeme el peine de vuelta y sacaré de él el pelo espectral que necesito para el hilo.$B$BY ten cuidado, porque ahora merodean criaturas oscuras cerca de esa casa...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        149,
        'esES',
        '¿Qué es esto? Un peine. ¡Qué bonito es! Y se desliza por mi pelo como si no fuera este desastre rígido y enmarañado.$B$BOh, qué ganas de tener un espejo...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 150 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        150,
        'esES',
        'Cazadores de múrlocs',
        'Trae 8 aletas de múrloc a la jefa de muelles Baren en Lakeshire.',
        'Los múrlocs son un problema. Cada vez más grupos de estos hombres pez se apostan en las orillas del lago Etéreo y pescan sin parar. ¡Tenemos que ahuyentarlos antes de que se coman todos los peces del lago!$B$B¡Caza múrlocs! Tráeme ocho de sus aletas y quizá tenga algo para ti.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        150,
        'esES',
        'Bien hecho, $N. Espero que no hayas tenido demasiados apuros con esos múrlocs.$B$BEs raro verlos tan lejos del mar. Me pregunto si estarán huyendo de algo...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 151 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        151,
        'esES',
        'Pobre Vieja Blanquita',
        'Verna Furlbrow, en los Páramos de Poniente, quiere que le traigas 8 manojos de avena.',
        '¡Pobre Vieja Blanquita! Después de todo el trabajo que ha hecho por nosotros, está agotada. Le di de comer antes de salir del granero, pero no esperábamos que se rompiera el carro así. Si pudieras traerle unos manojos de avena de los campos, te lo agradecería.$B$BSupongo que encontrarás algo por las granjas de los Páramos de Poniente, si logras esquivar esas máquinas horribles que se han descontrolado. Hay varias granjas al suroeste de aquí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        151,
        'esES',
        '¡Muchas gracias, $N! ¡La Vieja Blanquita se va a poner contentísima!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 152 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        152,
        'esES',
        'Despejar la costa',
        'Mata a 7 cazamareas, 7 guerreros, 7 oráculos y 7 corredores costeros, y regresa junto al capitán Grayson en el Faro del Oeste, Páramos de Poniente.',
        'Seguro que te has fijado en todos los naufragios a lo largo de la costa. El Gran Mar es de lo más peligroso. La costa de los Páramos de Poniente tiene que mantenerse despejada para que, si algún marinero llega a la playa, esté a salvo. Pero los múrlocs son un problema.$b$bAcaba con 7 cazamareas, 7 guerreros, 7 oráculos y 7 corredores costeros y te aseguro una recompensa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        152,
        'esES',
        'Bien hecho, $N. Se te da bien el combate. Gracias a ti, la costa de los Páramos de Poniente es un lugar más seguro.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 153 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        153,
        'esES',
        'Pañuelos de cuero rojo',
        'Trae 15 pañuelos de cuero rojo a la escudera Galiaan en la Colina del Centinela.',
        'La Hermandad Defias cambia de planes sin parar. Llevo mucho tiempo siguiendo sus movimientos. Por cierto, he comprobado que a muchos miembros de la banda se les puede rastrear por los pañuelos de cuero rojo que llevan.$b$bTráeme 15 de estos pañuelos y te aseguro un buen premio.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        153,
        'esES',
        'Buen trabajo, $r. Por favor, acepta uno de estos objetos como pago por todo tu esfuerzo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 154 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        154,
        'esES',
        'Devuelve el peine',
        'Devuelve el peine de pelo espectral a Madame Eva en Villa Oscura.',
        '¡NO!$B$B¡Llévatelo, quítame este peine de delante!$B$B¡Soy un monstruo y nadie volverá a verme hermosa nunca más!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        154,
        'esES',
        'Puedo hacer una bobina de hilo de pelo espectral con esto y aún me sobrarán unas hebras. Toma unas monedas por esas hebras extra.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 155 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        155,
        'esES',
        'La Hermandad Defias',
        'Sirve de escolta al traidor Defias hasta la guarida secreta de la Hermandad Defias. Cuando el traidor Defias te indique dónde se esconden VanCleef y los suyos, vuelve junto a Gryan Stoutmantle con la información.',
        '¿Conque Stoutmantle envía a un $r enclenque como tú a protegerme? Supongo que tendrá que servir. Será mejor que traigas también a unos amigos.$b$bSabes cuál es el trato, ¿no? Tú me cubres las espaldas y yo te llevo a la guarida de los Defias. Pero procura quedarte bien cerca de mí. La banda de los Defias quiere mi cabeza ahora mismo. Si me ven contigo, intentarán matarme.$b$bAvísame cuando tú y los amigos que puedas reunir estéis listos para salir.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        155,
        'esES',
        '¡Excelente, $N! VanCleef es pan comido ahora que sabemos dónde se esconde.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 156 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        156,
        'esES',
        'Recolecta flores de podredumbre',
        'Reúne 8 flores de podredumbre y llévaselas al tabernero Smitts en Villa Oscura.',
        'Si me traes unas cuantas flores podridas, podré prepararte un buen trago de jugo de zombi.$B$BLas flores podridas crecen en sitios bien raros. En concreto, he oído que se encuentran dentro de los cráneos de los horrores esqueléticos y los malditos esqueléticos... ¡y no es que yo me haya acercado lo bastante para comprobarlo!$B$BEl Cementerio de la Cuerva está plagado de esos esqueletos. Puedes ir limpiándolos mientras buscas las flores podridas. El pueblo de Villa Oscura te lo agradecerá.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        156,
        'esES',
        'Bien, has conseguido las flores podridas. Le diré a Althea Ebonlocke, de la Guardia Nocturna, que estabas acabando con esqueletos.$B$BMantener a salvo Villa Oscura es una carga pesada para la Guardia Nocturna, y saber que hay gente que ayuda a frenar el avance de la oscuridad en el Bosque del Ocaso es una noticia muy bien recibida.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 157 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        157,
        'esES',
        'Entrega el hilo',
        'Lleva el hilo de pelo espectral a Abercrombie, a su choza al norte del Cementerio de la Cuerva.',
        'Aquí tienes tu hechizo, $N. Tiene mil usos, desde atar espíritus malignos hasta infundir vida en objetos inanimados.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        157,
        'esES',
        '¡Magnífico! Esto vendrá de perlas...$b$bToma, buen $N, acepta esto como pago por tu noble gesto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 158 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        158,
        'esES',
        'Jugo de zombi',
        'Habla con el tabernero Smitts.',
        'Necesito una botella de un brebaje en concreto: jugo de zombi. El tabernero Smitts, en la Taberna del Ahorcado en Villa Oscura, debería tener algo.$B$BY, por favor, date prisa, $N. ¡Estas noches se enfrían y necesito ese trago para que me vuelva a correr fuego por las venas!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        158,
        'esES',
        '¿Conque buscas algo de jugo de zombi, eh? Hum... eso es cosa fuerte; no es habitual que me lo pidan.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 159 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        159,
        'esES',
        'Entrega del jugo',
        'Lleva el jugo de zombi a Abercrombie, a su choza.',
        'Aquí tienes el jugo de zombi...$B$B...y ten cuidado con él. ¡Es tan fuerte que podría levantar a los muertos!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        159,
        'esES',
        'Mil gracias, $N. Calientas el corazón de un viejo con tu insensatez... quiero decir... ¡con tu amabilidad!$b$bAquí tienes, amigo. Toma esto como muestra de mi gratitud.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 160 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        160,
        'esES',
        'Nota para el alcalde',
        'Lleva la carta de Abercrombie a lord Ebonlocke, el alcalde de Villa Oscura.',
        'Entrégale este mensaje a lord Ebonlocke, el alcalde de Villa Oscura.$B$BÉl y yo somos viejos conocidos... y cuando lea esto y sepa lo que has hecho por mí... ¡estoy seguro de que se pondrá tan contento como yo! ¡Jajajaja!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        160,
        'esES',
        '<Ello looks at the letter...>$B$B¿Qué idioma es este? Parece antiguo... No puedo leerlo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 161 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        161,
        'esES',
        'Una amenaza oscura se cierne',
        'El ingeniero jefe Hinderweir quiere que lleves el extraño polvo a Ashlan Sonrisa de Piedra, el experto en explosivos en Dun Modr, en los Humedales.',
        'Si mis sospechas son ciertas, esto es algún tipo de polvo explosivo. Tiene que analizarlo un experto en explosivos para que sepamos exactamente a qué nos enfrentamos. Ashlan Sonrisa de Piedra fue asignado al regimiento que custodia Dun Modr y el puente Thandol. Necesito que emprendas un viaje grave y peligroso, $N.$b$bVe hasta la Puerta de Dun Algaz, sigue el camino por los Humedales y busca a Sonrisa de Piedra en Dun Modr. Hazme caso: no te salgas de los caminos y no te detengas por nada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        161,
        'esES',
        'Ah, bien prudente que es la vieja Hinderweir al preocuparse.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 162 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        162,
        'esES',
        'El avance de los silítidos',
        'Entrega el informe de análisis de insectos a Gracina Espíritu Férreo en Darnassus.',
        'Te ruego que lleves este informe a alguien con conocimientos prácticos en este tipo de cosas.$B$BConozco a una druida nómada llamada Gracina Espíritu Férreo. Ha dedicado mucho tiempo a estudiar formas de vida únicas de la ecología de Azeroth; ¡además es historiadora! Si quieres que alguien te ayude a determinar qué amenaza es exactamente y, sobre todo, cómo detenerla, déjale el informe. Necesitaremos su ayuda.$B$BLa última vez oí decir que residía en el Templo de la Luna, en Darnassus.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        162,
        'esES',
        'Este informe... los elfos de la noche conocemos bien el horror que aquí se menciona. Fizzledowser hizo bien en enviarnos esto, y a ti, hasta mí.$B$BEsas criaturas devorarán rápidamente el desierto de Tanaris; son nada menos que uno de los mayores peligros a los que nos enfrentaremos. Grábate bien este nombre, $N: silítido. Las criaturas mencionadas aquí son silítidos y son herramientas de una de las mayores amenazas a las que se enfrentan tanto la Horda como la Alianza.$B$BOjalá hubiéramos sido lo bastante listos para verlo antes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 163 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        163,
        'esES',
        'Colina de los Cuervos',
        'Averigua qué está acosando la Colina de los Cuervos.',
        'En Ravenshaw algo anda mal, $n. Carevin juraría que alguien —o algo— ha estado rondando por los edificios de allí. Dos noches seguidas ha visto moverse sombras, y la tercera asegura que vio luz en una de las ventanas.$b$bSi de verdad te importa la seguridad del Bosque del Ocaso, averigua qué monstruo acecha en Ravenshaw.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        163,
        'esES',
        '¡No! Por favor, no me matéis. Solo soy yo... ¡Trémolos! Están por todas partes... No puedo escapar de ellos. ¿Monstruos en la Colina de los Cuervos? N-n-no... no puede ser. Solo trémolos inofensivos.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 164 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        164,
        'esES',
        'Entregas a Sven',
        'Entrega los suministros a Sven.',
        '¿Conoces a Sven? ¡Ahora es un hombre que hace la obra de la Luz! Él y sus seguidores mantienen un refugio en el extremo oeste más sombrío del Bosque del Ocaso.$b$bPor desgracia, como son tan pocos, ni siquiera pueden destinar a un hombre a recoger suministros en el pueblo. ¿Podrías llevarle estos suministros?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        164,
        'esES',
        'Estos suministros nos vendrán de maravilla. El apoyo de la familia Carevin siempre es bien recibido. Toma un pequeño detalle por las molestias.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 165 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        165,
        'esES',
        'El ermitaño',
        'Revisa cómo está el anciano de la choza junto al cementerio de la Colina de los Cuervos.',
        'Había un anciano que solía venir al pueblo a comprar suministros muy a menudo, pero hace ya mucho que no lo veo. Vive en una choza que domina el cementerio de la Colina de los Cuervos, si no me falla la memoria. Quizá deberías ir a ver si le pasa algo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        165,
        'esES',
        'Jajaja, oh, sí... claro, los Carevin.$BNo pasa nada, pero ya me cuesta ir hasta el pueblo. Los caminos son peligrosos y no me quedan muchos años por delante. ¿Quizá puedas hacerle unos recados a un viejo?$B',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 166 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        166,
        'esES',
        'La Hermandad Defias',
        'Mata a Edwin VanCleef y llévale su cabeza a Gryan Stoutmantle.',
        'Solo quedan un par de cabos sueltos por atar. Hay que acabar con Edwin VanCleef. Aunque lamento condenar a muerte a cualquier hombre, por el bien mayor de la gente de los Páramos de Poniente debe morir para siempre. Tráeme la cabeza del canalla cuando hayas cumplido.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        166,
        'esES',
        '$N, tu valentía es conocida por todos. La Milicia del Pueblo te agradece lo que has hecho por los Páramos de Poniente. Con VanCleef muerto, esto marca el principio del fin para la Hermandad Defias. Espero que la paz vuelva pronto a embellecer los campos de esta hermosa tierra.$B$B¡Te doy las gracias, $gLord:Lady;!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 167 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        167,
        'esES',
        '¡Oh, hermano...!',
        'Trae el símbolo de la Liga de Expedicionarios del topógrafo Silvertone a Larkin Silvertone en Ventormenta.',
        'Estábamos en una mina enorme de los Páramos de Poniente, oculta bajo un granero en Villarrobre. Ni idea de de dónde habían salido esos bandidos. Total, que el túnel de la mina se nos vino encima. Yo logré salir, pero... bueno... los demás... no han vuelto a aparecer.$b$bMe da que podrías tener más suerte por allí. Si puedes buscar a mi hermano, te lo agradecería muchísimo. Siempre llevaba encima el sello de la Liga de Expedicionarios. Si no lo encuentras, al menos ese sello me daría algo de consuelo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        167,
        'esES',
        'Mis sospechas eran ciertas. Mi pobre hermano... Buen trabajo al cerrar este misterio tan angustioso, aunque el desenlace no haya sido el mejor.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 168 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        168,
        'esES',
        'Recolectando recuerdos',
        'Reúne 4 placas del sindicato de mineros y devuélveselas a Larkin Silvertone en Ventormenta.',
        'Muchos de mis compañeros perdieron la vida aquel aciago día en que se derrumbó el túnel de la mina. Si tus andanzas te llevan a esa zona de la mina en Villarrobre, fíjate bien por si ves algo que permita identificarlos. Si encuentras alguna de sus placas del sindicato de mineros, tráemela para que pueda darles cierre a las familias de estos amigos caídos en tan terrible accidente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        168,
        'esES',
        'Gracias por recogerlas, $N. Tu esfuerzo ayudará a que descansen en paz quienes cayeron en esta tragedia. Me encargaré personalmente de avisar a sus familias.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 169 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        169,
        'esES',
        'Se busca: Gath\'Ilzogg',
        'Mata a Gath\'Ilzogg y lleva su cabeza al magistrado Solomon en Lakeshire para recibir tu recompensa.',
        '¡Se busca! Gath\'Ilzogg, cabecilla de los ataques de Roca Negra contra la Torre de Ilgalar y de las incursiones contra el asentamiento de Lakeshire.$b$bGath\'Ilzogg es sumamente peligroso. Dicen que se oculta en la torre recién tomada, tramando más fechorías del clan Roca Negra contra la humanidad. Hay que erradicar a toda costa esta plaga orca. Se otorgará una buena recompensa al valiente que le entregue la cabeza de Gath\'Ilzogg al magistrado Solomon.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        169,
        'esES',
        '¡Magnífico trabajo, $N! Gath\'Ilzogg llevó a esos brutos a la batalla y mató a muchos humanos inocentes. Aquí tenemos nuestra venganza. ¡Este es el primer paso para recuperar la fortaleza en nombre del reino de Ventormenta!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 170 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        170,
        'esES',
        'Una nueva amenaza',
        'Balir Martillo Frío quiere que mates a 6 troggs Piel Tosca y a 6 troggs Brutotes Piel Tosca.',
        'Espero que estés aquí para echarnos una mano, $c. Tras el último ataque de los troggs, nos vendría de perlas toda la ayuda posible.$b$bHe oído que esos bichos han salido por todas partes, y parece que el Valle de Frío no es excepción. Los han visto por todas las colinas del sureste y cerca del lago helado.$b$bY por si fuera poco, hace apenas unas noches atacaron y tomaron nuestro campamento del oeste. $b$bAndamos algo escasos de gente por aquí, $g lad : lass;, y necesitamos brazos fuertes para ayudar a echar a los troggs.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        170,
        'esES',
        'Si los problemas que tenemos aquí reflejan lo que pasa en otras zonas de nuestro territorio, ¡por la barba de Magni, tenemos lío para rato! Solo espero que el rey y el Senado estén tomando cartas en el asunto frente al peligro de los troggs.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 171 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        171,
        'esES',
        'El secreto de la torre',
        'Busca los documentos en lo alto de la torre al norte de Ventormenta y entrégaselos a Khelden Bremen.',
        'Has sido muy amable conmigo, $N. Nunca soñé que me fuera a divertir tanto durante la Semana de los Niños. Gracias. No quiero estar triste por lo que me ha pasado ni nada de eso; mis padres siempre me dijeron que me sobrepusiera a cualquier cosa mala que ocurra. ¿Sabes?, cuando sea mayor quiero ser un héroe... justo como tú.$B$BMe da pena decirlo, pero ya es hora de volver a casa. ¡Vamos y le diré a la matrona qué persona tan increíble eres!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        171,
        'esES',
        'Que los cielos te bendigan, $N. Has hecho por Randis más de lo que la mayoría jamás pensaría hacer por él. Gracias; eres una estrella brillante en los cielos de la Alianza.$b$bPor favor, si puedes sacar un rato, vuelve a visitarnos. Sé que a Randis le gustaría, y a mí también.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 172 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        172,
        'esES',
        'La maldición de Sven',
        'Reúne 6 astillas de hueso de necrófago y llévaselas a Sven.',
        '¿Estás dispuesto a ayudarnos aquí en el orfanato? Que te bendigan, amigo; tu ayuda durante la Semana de los Niños será incalculable.$B$BToma este silbato. Solo podrás usarlo durante un breve periodo de tiempo, por lo general no más allá de la propia Semana de los Niños. Cuando lo uses, podrás hablar con el niño o niña que hayas aceptado cuidar. Si lo usas de nuevo, despedirás al pequeño.$B$B¡Sin falta, $N: usa el silbato y conoce a tu pupilo! Estoy seguro de que estará deseando conocerte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        172,
        'esES',
        '¡Zug zug! Me llamo Grunth, y supongo que vas a cuidarme. Eres un aventurero, como lo fueron mi mamá y mi papá. Mi matrona dice que murieron con honor en batalla. Me alegra conocerte.$B$BEspero que hagamos un montón de cosas juntos. Tengo algunas cosas que me gustaría hacer, y la matrona dice que serás como un hermano mayor para mí durante esta semana. Eso me gustaría muchísimo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 173 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        173,
        'esES',
        'El elixir del dolor',
        'Reúne 5 colmillos de araña de zancudo, 5 cuernos de lobo sombrío y 5 garras de oso de las cavernas, y llévaselos a Sven.',
        'La oscuridad parece verse atraída inexorablemente hacia el Bosque del Ocaso. La misión del maestro Carevin es expulsar el mal y la herejía. Gracias a nuestros esfuerzos, la gente de Villa Oscura se mantiene a salvo.$b$b¿Crees que eres digno de unirte a nosotros?$b$bYo también lo pensé en su día. Desilusionado por la complacencia de la Guardia, me uní al maestro Carevin. Si deseas demostrar tu valía, no será con palabras.$b$bPon a prueba tus habilidades contra los huargen tejedores de sombras Velanoche en la Arboleda de Clarobo--¡claro, ja!--y en el Huerto Podrido.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        173,
        'esES',
        'Impresionante, $N. Parece que eres lo bastante capaz como para valerte por ti mismo. Quizá pueda encontrarse un reto más adecuado para alguien de tus habilidades.$b$bAunque resulta curioso... Los huargen parecían surgir de la nada. Pero bueno, con todas las demás criaturas extrañas que han cruzado nuestras fronteras, supongo que es solo una preocupación más.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 174 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        174,
        'esES',
        'El elixir del dolor',
        'Lleva el elixir del dolor a Calvo.',
        'Mi amigo gnómico, Cog, me ha prometido ayudarme a construir un dispositivo que me permita mirar hacia las estrellas. Existe una verdad, más allá de la magia, que puede explicar la extraña transformación del bosque.$b$bTráeme un tubo de bronce fabricado por un ingeniero hábil. Ese es el primer paso, según el plano de Cog.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        174,
        'esES',
        'Esto es perfecto, $N. ¡El primer paso está completado!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 175 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        175,
        'esES',
        'El elixir del dolor',
        'Vuelve junto a Sven y dile lo que ha dicho Calvo.',
        '¿Y bien? ¿Qué ha dicho Calvo? Vuelve a verme y cuéntame su reacción.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        175,
        'esES',
        '¡¿Cómo que qué tonto más grande?! ¡Pues él sí que es un necio terco! ¡Se lo devolveré con creces algún día!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 176 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        176,
        'esES',
        'Se busca: Hogger',
        'Lleva la prueba de la muerte de Hogger al alguacil Dughan en Villadorada.',
        'Se busca: Hogger$B$BUn gnoll enorme, Hogger, anda merodeando por los bosques del suroeste de Elwynn. Ha superado todos los intentos de capturarlo.$B$BEl Ejército de Ventormenta ha puesto una generosa recompensa por el gnoll. Para cobrarla, los cazarrecompensas deben llevar una prueba de la muerte de Hogger al alguacil Dughan en Villadorada.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        176,
        'esES',
        '¡Ja! ¡Bien hecho! Estaba empezando a pensar que nadie acabaría con ese monstruo!$B$BAquí tienes, $N. ¡Y gracias, ese gnoll me estaba dando un dolor de cabeza del tamaño de Cumbre de Roca Negra!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 177 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        177,
        'esES',
        'El capitán de la Guardia Nocturna',
        'Ve a ver al mago Jorah en Ventormenta.',
        'Para saber más sobre este asunto, deberías hablar con el mago Jorah en Ventormenta. Él quizá entienda mejor lo que está ocurriendo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        177,
        'esES',
        '¡Soberbio! Esto funcionará a la perfección. ¡Muchas gracias!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 178 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        178,
        'esES',
        'El capitán de la Guardia Nocturna',
        'Vuelve junto a Althea Ebonlocke en Villa Oscura.',
        '<You hear a disembodied voice...>$B$BNo te alarmes. Soy Teócrito, alto mago de la Torre de Azora en el Bosque de Elwynn. El colgante que sostienes es un método de comunicación entre los gnolls Pelosombrío y su amo, Morganth.$B$BTras meses de investigación, creo que yo también puedo comunicarme a través de estos colgantes. Si puedes oír este mensaje, entonces mi hechizo ha sido un éxito.$B$BTráeme este colgante y te recompensaré por el servicio.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        178,
        'esES',
        'Tienes mi gratitud, $N. Envié ese mensaje a los Colgantes Pelosombrío hace semanas y había creído que era un fracaso. Pero parece que el hechizo sí llegó al menos a algunos colgantes, tras un retraso considerable.$B$BCon el tiempo espero aprender a enviar un ataque a través de los colgantes para inmovilizar a cualquier gnoll Pelosombrío que los lleve.$B$BAntes de que eso sea posible, me temo que se requiere mucha más investigación.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 179 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        179,
        'esES',
        'El capitán de la Guardia Nocturna',
        'Entrega el pergamino a Jorah en Ventormenta.',
        '¿Qué tenemos por aquí? Pareces necesitar algo para mantener las manos calientes, ¿eh?$b$bTe diré qué ayudaría: un par de buenos guantes cálidos. Y, siendo el alma bondadosa que soy, me encantaría proporcionarte un par adecuado. Sin embargo, tengo una condición.$b$bNecesito que vayas a conseguirme algo de carne de lobo. Buen trato, ¿eh? Me traes algo de carne de lobo y yo me aseguraré de que no pierdas ningún dedo por congelación. Bueno, ¿qué me dices?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        179,
        'esES',
        '¡Ah! Maravilloso. La carne de lobo servirá de maravilla. Oh, no te preocupes, $N, no olvidaría mi parte del trato. Toma, uno de estos debería quedarte bien.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 180 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        180,
        'esES',
        'Se busca: el teniente Fangore',
        'Trae la zarpa de Fangore al magistrado Solomon en Lakeshire.',
        '¡Se busca! Teniente Fangore, de la tribu Zarpaferoz, cabecilla de los ataques de los gnolls en los Páramos de Poniente y el Bosque del Ocaso.$b$bFangore es un gnoll astuto y peligroso que se oculta en los bosques. Quien acabe con él y traiga su zarpa al magistrado Solomon en Lakeshire recibirá una recompensa.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        180,
        'esES',
        '¿Conque el malvado teniente Fangore está muerto? Buena falta hacía librarse de esa criatura inmunda. Eres muy valiente, $c. El municipio de Villa del Lago te agradece tu ayuda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 181 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        181,
        'esES',
        'Mira las estrellas',
        'Localiza a Zzarc\'vul en la colina de los ogros al sur del Bosque del Ocaso y llévale su monóculo a Viktori en Villa Oscura.',
        'Solo hace falta una última pieza para completar este aparato. El plano de Cog indica que necesitamos algún tipo de lente. La única lente que conozco lo bastante grande será muy difícil de conseguir.$b$bHay un ogro llamado Zzarc\'vul que vive en la colina al sur del Bosque del Ocaso. Si puedes, tráeme su monóculo y lo usaré como lente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        181,
        'esES',
        '¡Por fin! El aparato para observar las estrellas está terminado. Gracias, $N. Ahora puedo seguir con mis investigaciones...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 182 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        182,
        'esES',
        'La cueva de los troggs',
        'Grelin Peloblanco te encarga que mates a 10 crías de troglodita Manchahielo.',
        'Mi hermano Senir y yo fuimos enviados a distintos puntos de Dun Morogh para investigar la amenaza de los trolls. El Senado anda bastante ocupado con los troggs, así que no necesita más dolores de cabeza.$b$bPor lo que he visto, los trolls no están muy asentados aquí en el Valle de Frío, sobre todo en la cueva del sur. Creo que bastará con una fuerza pequeña. Unos cuantos brazos fuertes deberían sobrar.$b$b¿Te gustaría echar una mano en esto? Tengo autoridad para pagarte por tu ayuda.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        182,
        'esES',
        '¡Argh! ¡Esos trolls malditos de la Luz!$B$B<He takes a few breaths and seems to settle down... a bit.>$B$BUn grupo de ellos vino de noche y me robó el diario. Debería haber sabido que no podía fiarme de ese inútil aprendiz...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 183 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        183,
        'esES',
        'El cazador de jabalíes',
        'Talin Ojoagudo te pide que mates a 8 jabalíes pequeños de las rocas.',
        '¡Nada como una buena jornada cazando jabalíes, eh?$b$bAunque aquí en el Valle de Frío hay tantos que casi pierde la gracia. No hace falta ni que los azuces; ya vienen cargando ellos solos sin ayuda. De hecho, últimamente hay tantos jabalíes por aquí que hasta se ha vuelto peligroso salir a cazar a diario.$b$bEn resumen: si me ayudas a quitarme unos cuantos de encima, te lo agradeceré.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        183,
        'esES',
        '¡Genial! Ahora podré volver a mi... tranquila... cacería. Gracias, $N.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 184 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        184,
        'esES',
        'La escritura de Furlbrow',
        'Lleva la escritura de Furlbrow al granjero Furlbrow.',
        'Esta es la escritura de unas tierras de cultivo en los Páramos de Poniente. Está firmada por Theodore Furlbrow y refrendada por su esposa, Verna. Al dorso del documento hay escritas a toda prisa estas palabras:$B$B«Asaltamos a los Furlbrow y nos hicimos con su escritura. Pensamos que podría venir bien si querías falsificar una para tu propio terreno.$B$BLos Furlbrow no nos darán problemas. La última vez que los vimos salían de los Páramos de Poniente con un carro averiado.»$B$B¿Crees que a los Furlbrow les gustaría recuperar su escritura?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        184,
        'esES',
        '¡Muchas gracias, $N! Decían que estos papeles ya no valían nada para gente honrada, pero si las cosas mejoran, este documento nos permitirá reclamar nuestras tierras.$b$bNo puedo ofrecerte mucho, pero toma esto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 185 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        185,
        'esES',
        'Maestría de tigres',
        'Ajeck Rouack, de la Expedición de Nesingwary, quiere que mates a 10 tigres jóvenes de Tuercespina.',
        'Cuando era niña, mi padre me enseñó el arte de cazar tigres.$b$bLos ejemplares jóvenes son mucho más fáciles de localizar y abatir. Por eso empezaremos por lo sencillo. Suele haber tigres jóvenes cerca del campamento de la expedición.$b$bPon a prueba tu rastreo y ve a cazar unos cuantos de estos animales.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        185,
        'esES',
        'Buen trabajo, $N. Ya estás listo para pasar al siguiente paso.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 186 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        186,
        'esES',
        'Maestría de tigres',
        'Ajeck Rouack, de la Expedición de Nesingwary, quiere que mates a 10 tigres de Tuercespina.',
        'Vas pillando el truco, $c. Ahora pongamos a prueba tu pericia con los felinos adultos. Esta vez mata a 10 tigres de Tuercespina.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        186,
        'esES',
        'Me impresionas, $c. Vas avanzando a buen ritmo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 187 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        187,
        'esES',
        'Maestría de tigres',
        'Ajeck Rouack, de la Expedición de Nesingwary, quiere que mates a 10 tigres ancianos de Tuercespina.',
        'Ahora voy a subir el listón y a poner de verdad a prueba tu habilidad. Demuéstrame que puedes acabar con 10 tigres ancianos de Tuercespina. Si lo logras, estarás listo para tu desafío final antes de que el maestro Nesingwary te proclame maestro cazador de tigres ante su presencia.$b$bLos tigres ancianos de Tuercespina no solo son los más difíciles de encontrar, sino también los más feroces de abatir.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        187,
        'esES',
        'Más impresionante todavía. Creo que ya casi lo tienes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 188 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        188,
        'esES',
        'Maestría de tigres',
        'Ajeck Rouack, de la Expedición de Nesingwary, quiere que mates a Sin\'Dall y vuelvas con su zarpa.',
        'Aquí tienes el desafío final que te propongo. Llevamos semanas rastreando un tigre escurridizo. Llamamos a esa bestia Sin\'Dall. A ver si eres capaz de hacer lo que ningún otro $r ha conseguido antes: darle caza y matarlo. Tráeme su zarpa como prueba de tu hazaña.$b$bDar con su paradero no será nada sencillo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        188,
        'esES',
        '¡Más que impresionante, lo digo yo mismo! ¡Eres un auténtico maestro de la caza, $N!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 189 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        189,
        'esES',
        'Orejas de Sangrapellejo',
        'Consigue 15 orejas de Sangrapellejo y devuélveselas a Kebok en Bahía del Botín.',
        '¡Malditos trolls! ¡Llevan matando a nuestros agentes en la selva! Ya he perdido a bastantes de mis mejores guardias luchando contra ellos. ¡Las bajas no paran de crecer! ¿Cómo se lo voy a explicar al barón Revilgaz?$b$bManos a la obra... piensa, Kebok, que no te pusieron en este puesto para quedarte ahí sentado todo el día... ¡Ya lo tengo! Tú eres $n, ¿verdad? Me echarás una mano, ¿no? Hay buen dinero en juego.$b$bEste es el trato: tráeme las orejas de quince trolls Sangrapellejo y te pagaré como es debido.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        189,
        'esES',
        'Oh, excelente, excelente. Eso ayudará un poco, por el momento...$b$b<He trails off, grumbling about profit margins and costs...>$b$b¿Qué? ¿Sigues aquí? ¿Recompensa? Oh, claro... por supuesto, toma, agarra esto... debería ser más que suficiente.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 190 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        190,
        'esES',
        'Maestría de panteras',
        'Sir S. J. Erlgadin, de la Expedición de Nesingwary, quiere que mates a 10 crías de pantera.',
        'Si quieres salir de caza con este grupo de primer nivel bajo el mando de Hemet hijo, tendrás que demostrar que se te dan bien las panteras. Empezaremos por lo fácil —no te preocupes por eso—. Veamos si logras matar a 10 crías de pantera para empezar.$b$bEncontrarlas es solo la mitad del reto...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (190, 'esES', '¡Muy bien hecho, $N!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 191 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        191,
        'esES',
        'Maestría de panteras',
        'Sir S. J. Erlgadin, de la Expedición de Nesingwary, quiere que mates a 10 panteras.',
        'Ya estás listo para subir de nivel. Si quieres demostrar que mereces codearte con estos cazadores de caza mayor, tendrás que probar que puedes abatir a 10 panteras.$b$bEstos bichos son más duros. No son tan fáciles como las crías que cazabas antes.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (191, 'esES', '¡Ejecución impecable, $N!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 192 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        192,
        'esES',
        'Maestría de panteras',
        'Sir S. J. Erlgadin, de la Expedición de Nesingwary, quiere que mates a 10 panteras sigilosas.',
        'Ahora llega lo complicado. Un verdadero cazador de panteras demuestra su valía dando caza a las panteras sigilosas, las más letales de Sangrapellejo. Demuestra que puedes acabar con 10 de estas bestias.$b$bSi crees que cuesta rastrearlas, espera a intentar abatir una...',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (192, 'esES', '¡Has hecho un gran trabajo, $N!', 0) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 193 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        193,
        'esES',
        'Maestría de panteras',
        'Sir S. J. Erlgadin, de la Expedición de Nesingwary, quiere que le traigas el diente de Bhag\'thera.',
        'Ya casi has demostrado ser un maestro cazador de panteras. Una pantera llamada Bhag\'thera lleva tiempo acechando por la selva. Hasta ahora se le ha escapado a nuestro grupo. Ve a ver si puedes usar tu habilidad para abatir al gran Bhag\'thera.$b$bTráeme el diente de Bhag\'thera y te habrás ganado mi respeto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        193,
        'esES',
        '¡Conque el gran Bhag''thera ha caído! ¡Un brindis por ti, $N! ¡Eres un $c bien poderoso, sí señor!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 194 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        194,
        'esES',
        'Maestría de raptores',
        'Hemet Nesingwary hijo te encarga que mates a 10 raptores de Tuercespina.',
        '¿Crees que tu puntería y tu instinto de caza están a la altura? Pues te voy a poner a prueba ahora mismo. Adéntrate en esa selva y mata a 10 raptores de Tuercespina. Veremos qué clase de cazador de caza mayor eres.$b$bY no, no te voy a decir dónde encontrarlos. Localizar a las presas es la mitad del reto.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        194,
        'esES',
        'Bien hecho, $g old chap : m''lady;!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 195 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        195,
        'esES',
        'Maestría de raptores',
        'Hemet Nesingwary hijo te encarga que mates a 10 raptores Azote de Cola.',
        'Subamos un poco el listón a ver si estás a la altura. Métete en la selva y acaba con 10 raptores Azote de Cola. ¡Compruébalo por ti mismo!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        195,
        'esES',
        '¡Así sí se consiguen un par de buenos trofeos para colgar junto a la chimenea! ¡Buen trabajo cazando, $N!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 196 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        196,
        'esES',
        'Maestría de raptores',
        'Hemet Nesingwary hijo quiere que mates a 10 acechadores de la selva.',
        'A ver cómo te desenvuelves con este siguiente reto. Hay una especie de raptor bastante astuta. Los llamamos acechadores de la selva. Son mucho más difíciles de rastrear y abatir que los demás con los que te has medido. Mata a 10 acechadores de la selva y te contaré qué es lo mejor para seguir cazando.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        196,
        'esES',
        '¡Jo, jo! ¡Tenemos ante nosotros a un auténtico cazador de raptores! Bien hecho, $g old chap : fair lady;!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 197 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        197,
        'esES',
        'Maestría de raptores',
        'Hemet Nesingwary hijo quiere que acabes con Tethis, un raptor escurridizo y peligroso de la Vega de Tuercespina.',
        'Ya que has demostrado ser tan resolutivo en la selva, déjame hablarte de un raptor que ni siquiera yo he logrado abatir. Ajeck llama a este astuto raptor Tethis.$b$bSi quieres demostrar que eres un auténtico maestro, mata a Tethis y tráeme su garra. Sería una hazaña que ningún otro cazador de caza mayor ha conseguido.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        197,
        'esES',
        '$g master : mistress; $N, ¡el cazador de raptores!$b$bSuena bien, ¿eh?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 198 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        198,
        'esES',
        'Suministros para el teniente Thorson',
        'Entrega los suministros especiales del teniente Doren al teniente Thorson.',
        'Hum. Sí, en realidad tengo un encargo para ti. El teniente Doren y los suyos, al norte, necesitan sus suministros habituales de nuestra parte.$b$bNo se los han llevado aún, y con los trolls atacando, me vendrá bien alguien que lo haga. El campamento de Doren está al noroeste del camino, en la entrada a Tuercespina desde el Bosque del Ocaso. Entrégale los suministros al soldado Thorson; si no está en el campamento, estará patrullando al sur de él.$b$bTenlo en cuenta: si fallas, tendrás que compensármelo.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        198,
        'esES',
        'Estas minas nos ayudarán a defendernos de ese animal de Kurzen y de sus hombres. Gracias por traerlas. Si necesitas más trabajo, puedo buscarte algo que hacer. Y no tendrás que preocuparte por esos gnolls, ¿eh?',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 199 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        199,
        'esES',
        'Una amenaza oscura se cierne',
        'Vuelve junto al ingeniero jefe Hinderweir y muéstrale la pista que has descubierto.',
        'Recoges una muestra del extraño polvo de olor fuerte.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        199,
        'esES',
        '¡Esto es un descubrimiento alarmante, como mínimo!',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

-- === MISION ID: 200 (LOCALE esES) ===
INSERT INTO
    `quest_template_locale` (
        `ID`,
        `locale`,
        `Title`,
        `Objectives`,
        `Details`,
        `VerifiedBuild`
    )
VALUES
    (
        200,
        'esES',
        'Los registros de Herod',
        'Encuentra los registros de Herod el Apostador.',
        'Si Kurzen conoce el secreto de Thorson, entonces tenemos un espía entre nosotros. ¡Tenemos que averiguar cómo se filtró el secreto!$B$BEl contacto de Thorson dentro del campamento de Kurzen era Herod el Apostador. Herod es el oficial de logística de Kurzen y lo sabe todo sobre el funcionamiento del Recinto de Kurzen. Si puedes conseguir las notas o los registros de Herod, quizá descubramos cómo descubrieron a Thorson.$B$BCuando aún estábamos con Kurzen, la oficina del Apostador estaba en el piso superior de la única casa de dos plantas del campamento. Seguramente sus registros siguen allí.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `Title` = new_vals.`Title`,
`Objectives` = new_vals.`Objectives`,
`Details` = new_vals.`Details`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;

INSERT INTO
    `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (
        200,
        'esES',
        'Estos son los apuntes y registros de Herod el Apostador.$b$bEntre ellos se encuentran: una lista de suministros dentro del campamento, solicitudes de material del coronel Kurzen y diversas cartas e intercambios de correspondencia.',
        0
    ) AS new_vals ON DUPLICATE KEY
UPDATE `RewardText` = new_vals.`RewardText`,
`VerifiedBuild` = new_vals.`VerifiedBuild`;