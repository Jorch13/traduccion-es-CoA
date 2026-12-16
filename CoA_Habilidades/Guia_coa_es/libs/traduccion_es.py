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
    14: "Jurafiel (Cazador de demonios)",
    15: "Cazador de brujas",
    16: "Clamatormentas",
    17: "Caballero de Xoroth (Guardia de carne)",
    18: "Guardián",
    19: "Templario (Monje)",
    20: "Magosangre (Hijo de Arugal)",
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
    32: "Mago espiritual",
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
    801693: "Interface\\Icons\\Spell_Shadow_HexOfWeakness",         # Hex of Death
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
    800175: "Interface\\Icons\\Ability_Druid_Dash",                 # Running Wild
    801563: "Interface\\Icons\\Spell_Shadow_VampiricAura",          # Vampyr Bite
    802310: "Interface\\Icons\\Spell_Shadow_LifeDrain",             # Transfusion
    804663: "Interface\\Icons\\Spell_Arcane_TeleportOrgrimmar",     # Teleport: Shadowfang Keep
    804867: "Interface\\Icons\\Spell_Shadow_UnholyFrenzy",          # Shadowfang Bond
}