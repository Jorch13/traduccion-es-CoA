CLASS_ICONS: dict[int, str] = {
    12: "Interface\\Icons\\Ability_Warrior_SavageBlow",
    13: "Interface\\Icons\\Spell_Shadow_CorpseExplode",
    14: "Interface\\Icons\\Ability_DemonHunter_ChaosStrike",
    15: "Interface\\Icons\\Ability_Hunter_SniperShot",
    16: "Interface\\Icons\\Spell_Nature_Lightning",
    17: "Interface\\Icons\\Spell_Shadow_DeathPact",
    18: "Interface\\Icons\\Ability_Warrior_ShieldGuard",
    19: "Interface\\Icons\\Spell_Holy_FistOfJustice",
    20: "Interface\\Icons\\Spell_Shadow_BloodBoil",
    21: "Interface\\Icons\\Ability_Hunter_AimedShot",
    22: "Interface\\Icons\\Spell_Holy_BorrowedTime",
    23: "Interface\\Icons\\Spell_Shadow_RaiseDead",
    24: "Interface\\Icons\\Spell_Fire_FireBolt02",
    25: "Interface\\Icons\\Spell_Shadow_ShadowWordPain",
    26: "Interface\\Icons\\Spell_Arcane_StarFire",
    27: "Interface\\Icons\\Spell_Holy_SurgeOfLight",
    28: "Interface\\Icons\\INV_Gizmo_02",
    29: "Interface\\Icons\\Spell_Nature_CorrosiveBreath",
    30: "Interface\\Icons\\Ability_Rogue_ShadowDance",
    31: "Interface\\Icons\\Spell_Nature_SpiritArmor",
    32: "Interface\\Icons\\Spell_Arcane_Arcane01",
}


# Traduccion manual nombres de Clases
CLASS_NAMES_ES: dict[int, str] = {
    12: "Bárbaro",
    13: "Médico brujo",
    14: "Cazador de demonios",
    15: "Cazador de brujas",
    16: "Clamatormentas",
    17: "Caballero de Xoroth",
    18: "Guardián",
    19: "Templario",
    20: "Mago de sangre",
    21: "Explorador",
    22: "Cronomante",
    23: "Nigromante",
    24: "Piromante",
    25: "Cultista",
    26: "Llamador de estrellas",
    27: "Clérigo solar",
    28: "Manitas",
    29: "Profeta",
    30: "Segador",
    31: "Caminante salvaje",
    32: "Maestro de la runa",
}

# Traducciones manuales de nombres de habilidades (clave: spell_id int o nombre EN str)
SPELL_NAMES_ES: dict[int | str, str] = {
    # Clase 12 - Bárbaro
    15590: "Armas de puño",
    500915: "Golpe aplastante",
    500919: "Avance arremolinado",
    800193: "Furia salvaje",
    800943: "Salvajismo",
    801576: "Golpe ancestral",
    804136: "Lanzamiento de hacha",
    804280: "Índice de golpe (Alfa)",
    804765: "Un festín macabro",
    804136: "Lanzar arma",  # icon=1000078 | rank="Rank 1"


    15590: "Armas de puño",  # icon=0 | rank=""
    500915: "Golpe aplastante",  # icon=832852 | rank="Rank 1"
    500919: "Avance arremolinado",  # icon=20043 | rank="Rank 1"
    800193: "Ritmo de batalla",  # icon=0 | rank="Passive"
    800943: "Salvajismo",  # icon=0 | rank="Passive"
    801576: "Golpe ancestral",  # icon=1000293 | rank="Rank 1"
    804280: "Índice de golpe (Alfa)",  # icon=0 | rank=""
    804765: "Banquete macabro",  # icon=51 | rank="Rank 1"



    # Clase 13 - Médico brujo
    5009: "Varitas",
    500017: "Rayo de serpiente vudú",
    500957: "Tótem de sanación",
    500960: "Tótem de serpiente",
    801682: "Devoción de Hir'eek",
    801684: "Devoción de Sseratus",
    801693: "Maleficio de muerte",
    801796: "Reclamar alma",

    # Clase 14 - Jurafiel (Cazador de demonios)
    500028: "Embestida de guja",
    800031: "Pacto de fuego demoníaco",
    800205: "Aliento de señor de los fosos",
    800210: "Desgarro vil",
    800212: "Bendición illidari",
    800222: "El demonio interior",
    801901: "Tajo gemelo",
    804334: "Demonio interior",

    # Clase 15 - Cazador de brujas
    500082: "Disparo en espiral",
    500085: "Bóveda",
    800165: "Perdición de brujas",
    800665: "Ballestas duales",
    802002: "Hoja llameante",
    802010: "Cuchillada de sable",
    802281: "Infiltrarse",
    804404: "Asesino experto",
    804657: "Pasiva de repetición",
    804667: "Conversación encantadora",
    805903: "Repetidora",

    # Clase 16 - Clamatormentas
    500038: "Oleada vigorizante",
    500922: "Oleada crepitante",
    500923: "Tempestad",
    804018: "Escudo de viento",
    804020: "Explosión voltaica",
    804763: "Conjurar cerveza de trueno",
    805288: "Descarga",

    # Clase 17 - Caballero de Xoroth (Guardia de carne)
    500904: "Golpe demoníaco",
    801016: "Golpe infernal",
    801042: "Desollar cadáver",
    801059: "Llamas de Xoroth",
    804284: "Juramento de guerra",
    804345: "Sangre de demonio",
    804774: "Portal de corcel nefasto",

    # Clase 18 - Guardián
    3124: "Parar",
    500168: "Alzar escudo",
    800311: "Pulverizar",
    800316: "Represalia",
    800317: "Formación de torre",
    802284: "Embestida",
    803130: "Formación en línea",
    805150: "Barrido amplio",

    # Clase 19 - Templario (Monje)
    500678: "Meditar",
    704572: "Puya",
    704573: "Gancho",
    800518: "Puños de hierro",
    801024: "Doble salto",
    801445: "Patada circular",
    801478: "Rezar",
    802992: "Grabar puños",
    804781: "Diezmo",
    805401: "Pasiva de flanqueo",
    805402: "Pasiva de flanqueo",
    806014: "Pasiva de monje - Auras de arma",

    # Clase 20 - Magosangre (Hijo de Arugal)
    500122: "Maldición del huargo",
    500123: "Mordisco voraz",
    500125: "Explosión de luna de sangre",
    800175: "Correr salvaje",
    800774: "Consumir",
    801563: "Mordisco vampírico",
    802310: "Transfusión",
    804663: "Teletransporte: Castillo de Colmillo Oscuro",
    804867: "Vínculo de Colmillo Oscuro",
    
    # Ranger (class = 21)
    500074: "Disparo rápido",
    804331: "Versatilidad de explorador",
    805278: "Disparo disperso",
    800266: "Enfoque del halcón",
    802036: "Tiro a la cabeza",
    800083: "Golpe salvaje",
    801345: "Eludir",
    804940: "Flanquear",
    804759: "Desarmar trampa",
    804669: "Manos ligeras",
    804682: "Montar campamento",

    # Chronomancer (class = 22)
    800852: "Aprendizaje acelerado",
    804464: "Ráfaga de arena",
    804465: "Desenterrar",
    800856: "Descomposición",
    804513: "Orden y caos",
    800857: "Recuperación acelerada",
    801303: "Invertir herida",
    800669: "Rehacer",
    801294: "Rebobinar",
    804753: "Teletransporte: Cavernas del Tiempo",
    
    # Necromancer (class = 23)
    500970: "Alzar: Esqueleto frágil",
    804360: "Nigromancia",
    804558: "Putrefacer",
    802123: "Orden profana",
    500991: "Marcha fúnebre",
    800199: "Armadura exánime",
    500338: "Carne a gusanos",
    500332: "Alzar: Arquero esquelético",
    805027: "Sacrificar no muerto",
    500985: "Orden vil: Asalto",
    500983: "Orden vil: Proteger",
    804681: "Alzar: Herrero esquelético",
    500982: "Orden vil: Matanza",

    # Pyromancer (class = 24)
    800408: "Sobrecalentar",
    800790: "Rayo abrasador",
    805650: "Ira del piromante (oculta)",
    800791: "Ignición",
    800196: "Bendición del fénix",
    803950: "Piedra de escoria",
    804662: "Fundir cerradura",
    804868: "Lengua dracónica",

    # Cultist (class = 25)
    500720: "Hoja del Imperio",
    801964: "Golpe arcano profano",
    800416: "Descarga de horror",
    805121: "Heraldo de N'Zoth",
    804275: "Saciar",
    800429: "Reconstrucción abisal",
    805120: "Heraldo de Yogg-Saron",
    500110: "Mirada de C'Thun",
    805119: "Heraldo de C'Thun",
    801791: "Ritual de despertar",
    804777: "Ritual profano",
    
    # Starcaller (class = 26)
    800510: "Aspecto de las Estrellas",
    801127: "Hendidura estelar",
    801976: "Senda de la Diosa",
    800496: "Golpe celestial",
    801123: "Aspecto del Cosmos",
    801972: "Flecha lunar",
    800505: "Estrella fugaz",
    801795: "Despertar celestial",

    # Sun Cleric (class = 27)
    800611: "Mazo de expiación",
    800764: "Conquista solar",
    704395: "Armas consagradas",
    804584: "Ocaso",
    800231: "Destello solar",
    500143: "Iluminación",
    500154: "Ráfaga de Horusath",
    801790: "Revivificar",

    # Tinker (class = 28)
    500234: "Disparo de pólvora negra",
    500237: "Recargar",
    801648: "Rifle",
    801647: "Escopeta",
    500232: "Bomba lapa",
    804350: "Especialista en bombas",
    800346: "Disparo continuo",
    801707: "Disparo de reparación",
    802175: "¡DESFIBRILAR!",
    801517: "Herramientas de manitas",
    801711: "Controlar mecánico",
    804154: "Forzar cerradura",
    804690: "Paracaídas mecánico",
    
    # Prophet (class = 29)
    800869: "Descarga de veneno",
    805731: "Veneno de colmillo: Veneno rastrero",
    805900: "Pasiva de veneno: Descarga de veneno",
    800870: "Vigilia de Shadra",
    803183: "Forma de escórpido",
    803198: "Garra de escórpido",
    804342: "Guía del colmillo",
    803177: "Envenenar armas",
    800841: "Forma de acechador",
    800880: "Colmillo venenoso",
    805568: "Engendrar",

    # Reaper (class = 30)
    500357: "Segar",
    804311: "Cosechador de almas",
    805684: "Pasiva del segador",
    801321: "Guadaña estremecedora",
    800198: "Pacto carmesí",
    801568: "Conquista oscura",
    800797: "Inframarcha",
    801624: "Tranco espectral",
    500376: "Asesinato",
    804672: "Ojo espectral",

    # Wildwalker (class = 31)
    500939: "Don del oso",
    800093: "Golpe pétreo",
    800140: "Garra salvaje",
    800135: "Mano de la Madre Tierra",
    500696: "Carga primigenia",
    800136: "Puño de Ragnaros",
    804664: "Polvo feérico",
    804741: "Senda de los Sueños: Seradane",
    804742: "Senda de los Sueños: Arboleda Crepuscular",
    804743: "Senda de los Sueños: Rama del Sueño",
    804744: "Senda de los Sueños: Rama Sombría",

    # Spirit Mage (class = 32)
    800723: "Inscribir runa",
    800732: "Descarga primordial",
    500288: "Sudario rúnico",
    802202: "Estallido elemental",
    
    
    # Runeblade / Hoja rúnica
    355361: "Hoja rúnica",  # icon=1771 | rank=""
    707141: "Hoja rúnica",  # icon=1771 | rank="Rank 1"
    707145: "Hoja rúnica",  # icon=1771 | rank="Rank 4"
    573444: "Hoja rúnica",  # icon=1771 | rank="Rank 8"

    # Runic Tattoos / Tatuajes rúnicos
    803748: "Tatuajes rúnicos: Arcano",  # icon=322834 | rank="Rank 1"
    801094: "Tatuajes rúnicos: Tierra",  # icon=1775 | rank="Rank 1"
    807834: "Tatuajes rúnicos: Escarcha",  # icon=322835 | rank="Rank 1"
    801107: "Tatuajes rúnicos: Agua",  # icon=1776 | rank="Rank 1"

    # Weapon Engraving / Grabado de arma
    653218: "Grabado de arma: Tierra",  # icon=1755 | rank=""
    653022: "Grabado de arma: Fuego",  # icon=1756 | rank=""
    653264: "Grabado de arma: Hielo",  # icon=2628 | rank=""

    # Zenith / Cénit
    712325: "Cénit",  # icon=1872 | rank=""

    # Cryobrand / Marca criogénica
    807822: "Marca criogénica",  # icon=1754 | rank=""

    # Elemental Burst / Ráfaga elemental
    802202: "Ráfaga elemental",  # icon=1835 | rank="Rank 1"
    502829: "Ráfaga elemental",  # icon=1835 | rank="Rank 3"
    413051: "Ráfaga elemental",  # icon=107 | rank=""

    # Etching of the Dextrous / Grabado de los diestros
    561237: "Grabado de los diestros",  # icon=19524 | rank="Rank 1"

    # Etching of the Leylines / Grabado de las líneas ley
    561236: "Grabado de las líneas ley",  # icon=19522 | rank=""

    # Glacial Rune / Runa glacial
    280835: "Runa glacial",  # icon=2749 | rank=""
    280836: "Runa glacial",  # icon=591 | rank="Root"

    # Inscription: Leyline / Inscripción: Línea ley
    561260: "Inscripción: Línea ley",  # icon=19600 | rank="Rank 1"

    # Ley Lock / Bloqueo ley
    800995: "Bloqueo ley",  # icon=949 | rank=""

    # Leyfeed / Alimentación ley
    520269: "Alimentación ley",  # icon=86141 | rank=""

    # Primordial Blast / Explosión primordial
    800732: "Explosión primordial",  # icon=832716 | rank="Rank 1"
    502824: "Explosión primordial",  # icon=832716 | rank="Rank 3"

    # Scrying Orb / Orbe de adivinación
    804674: "Orbe de adivinación",  # icon=2812 | rank="Rank 1"

    # Whisperwind / Susurroviento
    807823: "Susurroviento",  # icon=1819 | rank=""

    # Hurricane / Huracán
    16914: "Huracán",  # icon=9489 | rank="Rank 1"
    27012: "Huracán",  # icon=9489 | rank="Rank 4"
    48467: "Huracán",  # icon=9489 | rank="Rank 5"
    645435: "Huracán",  # icon=1816 | rank=""

    # Ice Rune / Runa de hielo
    524930: "Runa de hielo",  # icon=1240 | rank=""

    # Palm Sigil / Sello de palma
    805380: "Sello de palma: Arcano",  # icon=2688 | rank="Rank 1"
    560233: "Sello de palma: Tierra",  # icon=686868 | rank=""
    534803: "Sello de palma: Fuego",  # icon=1988 | rank="Rank 1"

    # Runeshroud / Manto rúnico
    500288: "Manto rúnico",  # icon=2341 | rank=""

    # Smolder / Brasas
    801087: "Brasas",  # icon=1000022 | rank="Rank 1"
    502623: "Brasas",  # icon=1000022 | rank="Rank 2"

    # Warpdagger / Daga de distorsión
    280130: "Daga de distorsión",  # icon=669 | rank=""
}

SPELL_ICONS: dict[int, str] = {
    # Armas / básicos / pasivas comunes
    3124: "Interface\\Icons\\Ability_Parry",                        # Parry (Guardián)
    5009: "Interface\\Icons\\INV_Wand_01",                          # Wands (Médico brujo, Clamatormentas)
    15590: "Interface\\Icons\\INV_Gauntlets_04",                    # Fist Weapons (Bárbaro, Médico brujo, Templario)
    804280: "Interface\\Icons\\Ability_Marksmanship",               # Hit Rating (Alpha) (Clases 12-17, 19-20)

    # Clase 12 - Bárbaro
    500915: "Interface\\Icons\\Ability_Warrior_WarCry",             # Crushing Slam
    500919: "Interface\\Icons\\Ability_Whirlwind",                  # Whirling Advance
    800193: "Interface\\Icons\\Ability_Racial_BloodRage",           # Savage Rage
    800943: "Interface\\Icons\\Ability_Druid_PrimalTenacity",       # Savagery
    801576: "Interface\\Icons\\Spell_Nature_AncestralGuardian",     # Ancestral Strike
    804136: "Interface\\Icons\\INV_Axe_09",                         # Axe Throwing
    804765: "Interface\\Icons\\INV_Misc_Food_14",                   # A Grisly Meal

    # Clase 13 - Médico brujo
    500017: "Interface\\Icons\\Spell_Nature_GuardianWard",          # Voodoo Serpent Beam
    500957: "Interface\\Icons\\Spell_Holy_LayOnHands",              # Healing Ward
    500960: "Interface\\Icons\\Ability_Hunter_SnakeTrap",           # Serpent Ward
    801682: "Interface\\Icons\\Spell_Shadow_SoulLeech_3",           # Devotion of Hir'eek
    801684: "Interface\\Icons\\Ability_Hunter_AspectOfTheViper",    # Devotion of Sseratus
    801693: "Interface\\Icons\\Spell_Shadow_CurseOfTounges",        # Hex of Death / Maleficio de muerte
    801796: "Interface\\Icons\\Spell_Shadow_SoulLeech_1",           # Reclaim Soul

    # Clase 14 - Jurafiel (Cazador de demonios)
    500028: "Interface\\Icons\\Ability_Gouge",                      # Glaive Rush
    800031: "Interface\\Icons\\Spell_Shadow_FelSpark",              # Demonfire Pact
    800205: "Interface\\Icons\\Spell_Fire_Incinerate",              # Pit Lord's Breath
    800210: "Interface\\Icons\\Spell_Shadow_DeathAndDecay",         # Felrend
    800212: "Interface\\Icons\\Spell_Holy_GreaterBlessingOfKings",  # Illidari Blessing
    800222: "Interface\\Icons\\Spell_Shadow_Metamorphosis",         # The Demon Within
    801901: "Interface\\Icons\\INV_Weapon_ShortBlade_05",           # Twin Slice
    804334: "Interface\\Icons\\Spell_Shadow_ShadeTrueSight",        # Inner Demon

    # Clase 15 - Cazador de brujas
    500082: "Interface\\Icons\\Ability_Hunter_AimedShot",           # Coiling Shot
    500085: "Interface\\Icons\\Ability_Rogue_Sprint",               # Vault
    800165: "Interface\\Icons\\Spell_Holy_SearingLight",            # Witchbane
    800665: "Interface\\Icons\\INV_Weapon_Crossbow_09",             # Dual Crossbows
    802002: "Interface\\Icons\\Spell_Fire_FlameBlade",              # Blazing Blade
    802010: "Interface\\Icons\\INV_Sword_04",                       # Saber Slash
    802281: "Interface\\Icons\\Ability_Stealth",                    # Infiltrate
    804404: "Interface\\Icons\\Ability_Hunter_MasterMarksman",      # Expert Killer
    804657: "Interface\\Icons\\INV_Weapon_Crossbow_01",             # Repeater Passive
    804667: "Interface\\Icons\\Spell_Shadow_Charm",                 # Charming Conversation
    805903: "Interface\\Icons\\INV_Weapon_Crossbow_01",             # Repeater

    # Clase 16 - Clamatormentas
    500038: "Interface\\Icons\\Spell_Nature_StormReach",            # Invigorating Surge
    500922: "Interface\\Icons\\Spell_Nature_Lightning",             # Crackling Surge
    500923: "Interface\\Icons\\Spell_Nature_CallStorm",             # Tempest
    804018: "Interface\\Icons\\Spell_Nature_WindWalkOn",            # Windshield
    804020: "Interface\\Icons\\Spell_Nature_ChainLightning",        # Voltaic Burst
    804763: "Interface\\Icons\\INV_Drink_05",                       # Conjure Thunderale
    805288: "Interface\\Icons\\Spell_Nature_LightningShield",       # Discharge

    # Clase 17 - Caballero de Xoroth (Guardia de carne)
    500904: "Interface\\Icons\\Spell_Shadow_DemonicEmpathy",        # Demonstrike
    801016: "Interface\\Icons\\Spell_Fire_Fireball02",              # Infernal Strike
    801042: "Interface\\Icons\\Spell_Shadow_Haunting",              # Flay Corpse
    801059: "Interface\\Icons\\Spell_Fire_SoulBurn",                # Flames of Xoroth
    804284: "Interface\\Icons\\Ability_Warrior_OffensiveStance",    # Oath of War
    804345: "Interface\\Icons\\Spell_Shadow_BloodBoil",             # Demon's Blood
    804774: "Interface\\Icons\\Spell_Shadow_Portal",                # Dreadsteed Portal

    # Clase 18 - Guardián
    500168: "Interface\\Icons\\Ability_Warrior_ShieldGuard",        # Alzar escudo
    800311: "Interface\\Icons\\INV_Shield_04",                      # Pulverizar
    800316: "Interface\\Icons\\Ability_Warrior_ShieldReflection",   # Reprisal
    800317: "Interface\\Icons\\INV_Shield_04",                      # Tower Formation
    802284: "Interface\\Icons\\Ability_Warrior_ShieldBash",         # Embestida
    803130: "Interface\\Icons\\Ability_Warrior_DefensiveStance",    # Line Formation
    805150: "Interface\\Icons\\Ability_Whirlwind",                  # Broad Sweep

    # Clase 19 - Templario (Monje)
    500678: "Interface\\Icons\\Spell_Nature_Sleep",                 # Meditate
    704572: "Interface\\Icons\\Ability_Kick",                       # Jab
    704573: "Interface\\Icons\\Ability_Rogue_KidneyShot",           # Hook
    800518: "Interface\\Icons\\INV_Gauntlets_04",                   # Iron Fists
    801024: "Interface\\Icons\\Ability_Rogue_Shadowstep",           # Double Jump
    801445: "Interface\\Icons\\Ability_Druid_Swipe",                # Sweeping Kick
    801478: "Interface\\Icons\\Spell_Holy_PrayerOfHealing",         # Pray
    802992: "Interface\\Icons\\INV_Gauntlets_04",                   # Engrave Fists
    804781: "Interface\\Icons\\INV_Misc_Coin_01",                   # Tithe
    805401: "Interface\\Icons\\Ability_BackStab",                   # Flanking Passive
    805402: "Interface\\Icons\\Ability_BackStab",                   # Flanking Passive
    806014: "Interface\\Icons\\Spell_Holy_WeaponMastery",           # Monk Passive - Weapon Auras

    # Clase 20 - Magosangre (Hijo de Arugal)
    500122: "Interface\\Icons\\Ability_Druid_Rake",                 # Curse of the Worgen
    500123: "Interface\\Icons\\Ability_Druid_FerociousBite",        # Ravenous Bite
    500125: "Interface\\Icons\\Spell_Shadow_BloodBoil",             # Bloodmoon Blast
    800175: "Interface\\Icons\\Ability_Druid_Dash",                 # Running Wild
    800774: "Interface\\Icons\\Spell_Shadow_SoulLeech_2",           # Consume
    801563: "Interface\\Icons\\Spell_Shadow_VampiricAura",          # Vampyr Bite
    802310: "Interface\\Icons\\Spell_Shadow_LifeDrain",             # Transfusion
    804663: "Interface\\Icons\\Spell_Arcane_TeleportOrgrimmar",     # Teleport: Shadowfang Keep
    804867: "Interface\\Icons\\Spell_Shadow_UnholyFrenzy",          # Shadowfang Bond

    # Clase 21 - Explorador
    500074: "Interface\\Icons\\Ability_Hunter_Quickshot",             # Quick Shot
    800083: "Interface\\Icons\\Ability_Hunter_WildStrike",           # Wild Strike (fallback: Ability_Druid_PrimalTenacity)
    800266: "Interface\\Icons\\Ability_Hunter_AspectOfTheHawk",     # Falcon's Focus
    801345: "Interface\\Icons\\Ability_Rogue_Feint",                # Elude
    802036: "Interface\\Icons\\Ability_Hunter_AimedShot",           # Skullpiercer Shot
    804331: "Interface\\Icons\\INV_Misc_Map_01",                    # Adventurer
    804669: "Interface\\Icons\\INV_Misc_Bag_08",                    # Sticky Fingers
    804682: "Interface\\Icons\\INV_Misc_CampFire_01",               # Make Camp
    804759: "Interface\\Icons\\Spell_Shadow_MindSteal",             # Disarm Trap
    804940: "Interface\\Icons\\Ability_BackStab",                   # Flank
    805278: "Interface\\Icons\\Ability_Hunter_MultiShot",           # Spread Shot Passive

    # Clase 22 - Cronomante
    800669: "Interface\\Icons\\Spell_Arcane_PortalDalaran",         # Do Over
    800852: "Interface\\Icons\\Spell_Holy_BorrowedTime",            # Accelerated Learning
    800856: "Interface\\Icons\\Spell_Shadow_PlagueCloud",           # Decomposition
    800857: "Interface\\Icons\\Spell_Nature_TimeStop",              # Accelerated Recovery
    801294: "Interface\\Icons\\Spell_Arcane_Blink",                 # Rewind
    801303: "Interface\\Icons\\Spell_Holy_GreaterHeal",             # Reverse Wound
    804464: "Interface\\Icons\\Spell_Nature_Earthquake",            # Sandblast
    804465: "Interface\\Icons\\INV_Misc_Shovel_01",                 # Unearth
    804513: "Interface\\Icons\\Spell_Arcane_Arcane04",              # Order and Chaos
    804753: "Interface\\Icons\\Spell_Arcane_TeleportDalaran",       # Teleport: Caverns of Time

    # Clase 23 - Nigromante
    500332: "Interface\\Icons\\Ability_Creature_Cursed_04",         # Raise: Skeletal Archer
    500338: "Interface\\Icons\\Spell_Shadow_CarrionSwarm",          # Flesh to Worms
    500970: "Interface\\Icons\\Spell_Shadow_RaiseDead",             # Raise: Brittle Skeleton
    500982: "Interface\\Icons\\Ability_Rogue_MurderSpree",          # Foul Bidding: Slaughter
    500983: "Interface\\Icons\\Spell_Shadow_AntiShadow",            # Foul Bidding: Protect
    500985: "Interface\\Icons\\Ability_Warrior_Charge",             # Foul Bidding: Assault
    500991: "Interface\\Icons\\Spell_Shadow_UnholyStrength",        # Grave March
    800199: "Interface\\Icons\\Spell_Shadow_TwilightArmor",         # Lich Armor
    802123: "Interface\\Icons\\Spell_Shadow_DemonicTactics",        # Unholy Command
    804360: "Interface\\Icons\\Spell_Shadow_DeathPact",             # Necromancy
    804558: "Interface\\Icons\\Spell_Shadow_AbominationExplosion",  # Putrefy
    804681: "Interface\\Icons\\INV_Misc_Bone_Humanskull_01",        # Raise: Skeletal Smith
    805027: "Interface\\Icons\\Spell_Shadow_SoulLeech",             # Sacrifice Undead

    # Clase 24 - Piromante
    800196: "Interface\\Icons\\Spell_Fire_PhoenixFlames",           # Phoenix Blessing
    800408: "Interface\\Icons\\Spell_Fire_Incinerate",              # Overheat
    800790: "Interface\\Icons\\Spell_Fire_FireBolt02",              # Scorching Ray
    800791: "Interface\\Icons\\Spell_Fire_Ignite",                  # Ignite
    803950: "Interface\\Icons\\INV_Stone_14",                       # Slagstone
    804662: "Interface\\Icons\\Spell_Fire_FlameShock",              # Melt Lock
    804868: "Interface\\Icons\\INV_Misc_Head_Dragon_01",            # Dragontongue
    805650: "Interface\\Icons\\Spell_Fire_SoulBurn",                # Flamecaster's Wrath Hidden

    # Clase 25 - Cultista
    500110: "Interface\\Icons\\Spell_Shadow_MindGaze",              # Gaze of C'Thun
    500720: "Interface\\Icons\\INV_Sword_39",                       # Blade of the Empire
    800416: "Interface\\Icons\\Spell_Shadow_ShadowBolt",            # Horrorbolt
    800429: "Interface\\Icons\\Spell_Shadow_CurseOfAchimonde",      # Abyssal Reconstruction
    801791: "Interface\\Icons\\Spell_Shadow_RitualOfSacrifice",     # Ritual of Awakening
    801964: "Interface\\Icons\\Spell_Shadow_UnholyFrenzy",          # Eldritch Strike
    804275: "Interface\\Icons\\Spell_Shadow_Teleport",              # Satiate
    804777: "Interface\\Icons\\Spell_Shadow_SummonVoidWalker",      # Eldritch Ritual
    805119: "Interface\\Icons\\Spell_Shadow_CreepingPlague",        # Herald of C'thun
    805120: "Interface\\Icons\\Spell_Shadow_MindTwister",           # Herald of Yogg-Saron
    805121: "Interface\\Icons\\Spell_Shadow_Possession",            # Herald of N'zoth

    # Clase 26 - Llamador de estrellas
    800496: "Interface\\Icons\\Spell_Arcane_StarFire",              # Celestial Strike
    800505: "Interface\\Icons\\Ability_Mage_MissileBarrage",        # Shooting Star
    800510: "Interface\\Icons\\Spell_Nature_StarFall",              # Aspect of the Stars
    801123: "Interface\\Icons\\Spell_Arcane_AstralForm",            # Aspect of the Cosmos
    801127: "Interface\\Icons\\Spell_Arcane_Blast",                 # Starsunder
    801795: "Interface\\Icons\\Spell_Holy_SealOfWisdom",            # Celestial Awakening
    801972: "Interface\\Icons\\Spell_Frost_FrostWard",              # Moon Arrow
    801976: "Interface\\Icons\\Spell_Nature_MoonGlow",              # Way of the Goddess

    # Clase 27 - Clérigo solar
    500143: "Interface\\Icons\\Spell_Holy_SurgeOfLight",            # Illumination
    500154: "Interface\\Icons\\Spell_Holy_SearingLight",            # Horusath Blast
    704395: "Interface\\Icons\\Spell_Holy_RighteousnessAura",       # Consecrated Weapons
    800231: "Interface\\Icons\\Spell_Holy_HolyNova",                # Sunflare
    800611: "Interface\\Icons\\INV_Hammer_04",                      # Gavel of Atonement
    800764: "Interface\\Icons\\Spell_Holy_AvengingWrath",           # Solar Conquest
    801790: "Interface\\Icons\\Spell_Holy_Resurrection",            # Revivify
    804584: "Interface\\Icons\\Spell_Fire_TwilightImmolation",      # Sunset

    # Clase 28 - Manitas
    500232: "Interface\\Icons\\INV_Misc_Bomb_05",                   # Sticky Bomb
    500234: "Interface\\Icons\\INV_Ammo_FirePot_01",                # Blackpowder Shot
    500237: "Interface\\Icons\\INV_Misc_Gear_01",                   # Reload
    800346: "Interface\\Icons\\INV_Musket_03",                      # Gunsling
    801517: "Interface\\Icons\\Trade_Engineering",                  # Tinkering Tools
    801647: "Interface\\Icons\\INV_Weapon_Rifle_01",                # Shotgun
    801648: "Interface\\Icons\\INV_Weapon_Rifle_09",                # Rifle
    801707: "Interface\\Icons\\INV_Misc_Wrench_01",                 # Repair Shot
    801711: "Interface\\Icons\\INV_Gizmo_02",                       # Control Mechanical
    802175: "Interface\\Icons\\Spell_Nature_Lightning",             # DEFIBRILATE!
    804154: "Interface\\Icons\\INV_Misc_Key_03",                    # 'Pick Lock'
    804350: "Interface\\Icons\\INV_Misc_Bomb_04",                   # Bomb Specialist
    804690: "Interface\\Icons\\INV_Misc_Cape_01",                   # Parachute Pack

    # Clase 29 - Profeta
    800841: "Interface\\Icons\\Ability_Druid_CatForm",              # Stalker Form
    800869: "Interface\\Icons\\Spell_Nature_CorrosiveBreath",      # Venom Bolt
    800870: "Interface\\Icons\\Spell_Nature_SpiritArmor",           # Shadra's Vigil
    800880: "Interface\\Icons\\Ability_Hunter_PoisonSting",         # Venom Fang
    803177: "Interface\\Icons\\Ability_Rogue_Envenom",              # Envenom Weapons
    803183: "Interface\\Icons\\Ability_Creature_Poison_02",         # Scorpid Form
    803198: "Interface\\Icons\\INV_Misc_MonsterClaw_03",            # Scorpid Claw
    804342: "Interface\\Icons\\Ability_Druid_PredatoryInstincts",   # Fang's Guidance
    805568: "Interface\\Icons\\Ability_Hunter_BeastCall",           # Spawn
    805731: "Interface\\Icons\\Spell_Nature_Acid_01",               # Fang Venom: Creeping Poison
    805900: "Interface\\Icons\\Spell_Nature_NullifyPoison",         # Venomancer Passive - Venom Bolt

    # Clase 30 - Segador
    500357: "Interface\\Icons\\Ability_Rogue_ShadowDance",          # Reap
    500376: "Interface\\Icons\\Ability_Rogue_Ambush",               # Murder
    800198: "Interface\\Icons\\Spell_Shadow_BloodBoil",             # Crimson Pact
    800797: "Interface\\Icons\\Spell_Shadow_Shadowmeld",            # Underwalk
    801321: "Interface\\Icons\\INV_Weapon_Halberd_11",              # Shudder Scythe
    801568: "Interface\\Icons\\Spell_Shadow_UnholyFrenzy",          # Dark Conquest
    801624: "Interface\\Icons\\Ability_Rogue_Sprint",               # Spectre Stride
    804311: "Interface\\Icons\\Spell_Shadow_SoulLeech_3",           # Soul Harvester
    804672: "Interface\\Icons\\Spell_Shadow_SpectralSight",         # Spectral Eye
    805684: "Interface\\Icons\\Ability_Rogue_Eviscerate",           # Reaper Passive

    # Clase 31 - Caminante salvaje
    500696: "Interface\\Icons\\Ability_Druid_ChallangingRoar",      # Primal Charge
    500939: "Interface\\Icons\\Ability_Druid_Maul",                 # Boon of the Bear
    800093: "Interface\\Icons\\Spell_Nature_EarthShock",            # Stoneslam
    800135: "Interface\\Icons\\Spell_Nature_HealingTouch",          # Hand of the Earthmother
    800136: "Interface\\Icons\\Spell_Fire_Volcano",                 # Fist of Ragnaros (reemplazo seguro: Spell_Fire_Immolation)
    800140: "Interface\\Icons\\Ability_Druid_Rake",                 # Wildclaw
    804664: "Interface\\Icons\\Spell_Nature_FaerieFire",            # Fae Dust
    804741: "Interface\\Icons\\Spell_Arcane_PortalStormwind",       # Dreamway: Seradane
    804742: "Interface\\Icons\\Spell_Arcane_PortalDarnassus",       # Dreamway: The Twilight Grove
    804743: "Interface\\Icons\\Spell_Nature_NaturesWrath",          # Dreamway: Dream Bough
    804744: "Interface\\Icons\\Spell_Shadow_Shadesofdarkness",      # Dreamway: Bough Shadow

    # Clase 32 - Maestro de la runa
    500288: "Interface\\Icons\\Spell_Arcane_ArcaneResilience",      # Runeshroud
    800723: "Interface\\Icons\\Spell_Arcane_Arcane01",              # Inscribe Rune
    800732: "Interface\\Icons\\Spell_Nature_Lightning",             # Primordial Blast
    802202: "Interface\\Icons\\Spell_Fire_Immolation",  # Elemental Burst

}