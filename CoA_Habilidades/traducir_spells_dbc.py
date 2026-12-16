import argparse
import hashlib
import json
import logging
import os
import re
import time
import urllib.error
import urllib.request
from logging.handlers import RotatingFileHandler
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

import pymysql

BASE_DIR = Path(__file__).resolve().parent


def _path_from_env(env_name: str, default_relative_path: str) -> Path:
    """Resuelve rutas relativas respecto al propio script, no al CWD del shell."""
    configured = Path(os.getenv(env_name, default_relative_path)).expanduser()
    return configured if configured.is_absolute() else BASE_DIR / configured


def get_db_config() -> Dict[str, Any]:
    password = os.getenv("DB_PASSWORD")
    if not password:
        raise RuntimeError(
            "La variable de entorno DB_PASSWORD no está definida. "
            "Configúrala antes de ejecutar el script (p. ej. export DB_PASSWORD='...')."
        )
    return {
        "host": os.getenv("DB_HOST", "127.0.0.1"),
        "port": int(os.getenv("DB_PORT", "3307")),
        "user": os.getenv("DB_USER", "acore"),
        "password": password,
        "database": os.getenv("DB_NAME", "acore_world"),
        "charset": "utf8mb4",
    }


LOG_FILE = _path_from_env("SPELL_LOG_FILE", "logs/coa_spell_dbc_translator.log")
GLOSSARY_FILE = _path_from_env("SPELL_GLOSSARY_FILE", "glossary_es.json")
GLOSSARY_CANDIDATES_FILE = _path_from_env(
    "SPELL_GLOSSARY_CANDIDATES_FILE", "glossary_candidates.json"
)
LEGACY_CACHE_FILE = BASE_DIR / "../data/cache_traduccion_es.json"

OLLAMA_CHAT_URL = os.getenv("OLLAMA_CHAT_URL", "http://127.0.0.1:11434/api/chat")
OLLAMA_MODEL = os.getenv("OLLAMA_MODEL", "qwen2.5:7b")
OLLAMA_KEEP_ALIVE = os.getenv("OLLAMA_KEEP_ALIVE", "30m")
OLLAMA_TEMPERATURE = float(os.getenv("OLLAMA_TEMPERATURE", "0.15"))
OLLAMA_TIMEOUT_SECONDS = int(os.getenv("OLLAMA_TIMEOUT_SECONDS", "120"))

BATCH_SIZE = int(os.getenv("SPELL_BATCH_SIZE", "20"))
MAX_RETRIES = int(os.getenv("SPELL_MAX_RETRIES", "3"))
DEFAULT_MAX_ROWS = int(os.getenv("SPELL_MAX_ROWS", "100"))
MIN_CANDIDATE_COUNT = int(os.getenv("SPELL_MIN_CANDIDATE_COUNT", "2"))
AUTO_COLLECT_CANDIDATES = os.getenv("SPELL_AUTO_COLLECT_CANDIDATES", "1") == "1"

# Desactivada por defecto (0) para evitar reintentar descripciones válidas cortas (ej. "Inmune").
MIN_ES_DESCRIPTION_LENGTH = int(os.getenv("SPELL_MIN_ES_DESC_LENGTH", "0"))

DEFAULT_GLOSSARY: Dict[str, str] = {
    "Fragment": "Fragmento",
    "Ruin": "Ruina",
    "Loa": "Loa",
    "Breath": "Aliento",
    "Blight": "Añublo", 
    "Speed": "Velocidad",
    "Fury": "Furia",
    "Hubris": "Soberbia", 
    "Wrath": "Cólera",
    "Nightmare": "Pesadilla",
    "Legion": "Legión",
    "Triumph": "Triunfo",
    "Oblivion": "Olvido",
    "Companion": "Compañero",
    "Doubt": "Duda",
    "Corruption": "Corrupción",
    "Prophet": "Profeta",
    "Forsaken": "Renegado",
    "Furious": "Furioso",
    "Summon": "Invoca",
    "Summons and dismisses": "Invoca y retira",
    "Mount": "Montura",
    "rideable": "que se puede montar",
    "Ground speed": "Velocidad terrestre",
    "flying speed": "velocidad de vuelo",
    "Ram": "Carnero",
    "Stallion": "Semental",
    "Mare": "Yegua",
    "Steed": "Corcel",
    "Felsteed": "Corcel vil",
    "Nether Drake": "Draco abisal",
    "Dire Wolf": "Lobo temible",
    "Timber Wolf": "Lobo de los bosques",
    "Cooldown": "Tiempo de reutilización",
    "Cast time": "Tiempo de lanzamiento",
    "Critical strike": "Golpe crítico",
    "Attack power": "Poder de ataque",
    "Spell power": "Poder con hechizos",
    "Threat": "Amenaza",
    "Stun": "Aturdimiento",
    "Root": "Enraizar",
    "Snare": "Frenar",
    "Silence": "Silenciar",
    "Bleed": "Sangrado",
    "Poison": "Veneno",
    "Disease": "Enfermedad",
    "Curse": "Maldición",
    "Shadow": "Sombras",
    "Arcane": "Arcano",
    "Frost": "Escarcha",
    "Fire": "Fuego",
    "Nature": "Naturaleza",
    "Holy": "Sagrado",
    "Rank": "Rango",
    "Armor": "Armadura",
    "Inflicts": "Inflige",
    "Bomb": "Bomba",
    "Grenade": "Granada",
    "Flee": "Huir",
    "Unreliable": "Poco fiable",
    "mana": "maná",
    "Void": "Vacío",
    "Chaos": "Caos",
    "Loyalty": "Lealtad",
    "Humility": "Humildad",
    "Courage": "Valor",
    "Purity": "Pureza",
    "Charger": "Destrero",
    "War": "Guerra",
    "Desire": "Deseo",
    "Vengeance": "Venganza",
    "Valiance": "Valentía",
    "Guidance": "Guía",
    "Flame": "Llama",
    "Racial": "Racial",
    "Harbinger": "Presagista"
}

BASE_SYSTEM_PROMPT = """Eres un traductor especializado en World of Warcraft (español de España, esES).
Traduce del inglés al español natural y preciso, usando la terminología oficial de World of Warcraft en España.

REGLAS ESTRICTAS:
1. Conserva EXACTAMENTE TODOS los marcadores [[TOK_0]], [[TOK_1]], etc. que aparezcan en el texto original, cada uno exactamente una vez, sin omitirlos, duplicarlos, traducirlos ni modificarlos.
2. Si el texto es un nombre corto de habilidad, objeto o rango, sé conciso y natural en español de España.
3. Conserva todos los saltos de línea (\n) y los puntos finales exactos.
4. Recibirás un objeto JSON {clave: texto_en} y debes responder EXCLUSIVAMENTE con un objeto JSON válido {clave: texto_es} con las mismas claves."""

STOPWORDS_EN = {
    # Artículos, demostrativos, pronombres y conectores
    "The", "This", "That", "These", "Those", "Your", "You", "And", "Or",
    "For", "With", "From", "Into", "Upon", "When", "While", "Where",
    "Each", "Every", "All", "Any", "Some", "More", "Less", "Not", "Extra",
    "Only", "Half",
    # Verbos y participios frecuentes
    "Increases", "Reduces", "Deals", "Causes", "Grants", "Restores",
    "Summons", "Allows", "Heals", "Healing", "Absorbs", "Lasts",
    "Inflicts", "Increase", "Increased", "Instantly", "Regenerate",
    "Drink", "Strike", "Zap", "Howl", "Dealing", "Throw", "Killing",
    "Stacks", "Ends", "Focus", "Meditating", "Taking", "Burns",
    "Absorbing", "Hurls", "Teleports", "Opens", "Returns", "Let",
    "Pressing", "Requires", "Link", "Pin", "Agree", "Soar",
    # Términos de mecánica / combate / estructura genérica
    "Target", "Caster", "Rank", "Melee", "Ranged", "Physical", "Instant",
    "Passive", "Unreliable", "Flee", "Incapacitated", "Must", "Great",
    "Level", "Tier", "Isle", "Flask", "Attack", "Sends", "Standard",
    "Spell", "Light", "Movement", "Hover", "Flight", "Chance", "Blessing",
    "Power", "Damage", "Massively", "Arenas", "Might", "Critical",
    "Fighter", "Assault", "Resilience", "Magic", "Usable", "Hunger",
    "Band", "Energy", "Snow", "Home", "Brother", "Twin", "Herald",
    "Depths", "Character", "Creation", "Child", "Ray", "Four Winds",
    "Armored War", "Visage", "City", "Jumpjets", "Talont", "Stargrazer",
    "Salatrancer", "Compass Rose", "Wanderer", "Sarge", "Tale", "Val",
    "Wen", "River", "Edge", "Buzz", "Ohn", "Quawks", "Jigglesworth",
    "Savage Green Battle", "Savage Blue Battle", "Model Test", "Shellack",
    "Sky Surfer", "Little Red Riding", "Purple Shado", "Polly Roger",
    "Kickin", "Pearlescent Goblin Wave", "Shredder", "Fish Mount",
    "Kah", "Legend", "Wick", "Savage Ebony Battle", "Keg Leg", "Trader",
    "Venture", "Mean Green Flying", "Gob", "Trotter", "Junkmaestro",
    "Magnetomech", "Eyes", "Siren", "Song", "Soweezi", "Jani",
    "Trashpile", "Savage Alabaster Battle", "Blazing Royal Fire",
    "Spotted Black Riding", "Resplendent", "Prototype", "Wastes",
    "Skimmer", "Swiftwing", "Lavender", "Blue Barry", "Lana",
    "Unbound Star", "Prophetic Board", "Deep Board", "Royal Board",
    "Smokey Board", "Sthaarbs", "Last Lunch", "Belo", "High Shaman",
    "Scorching Valor", "Kalu", "Bilebound", "Ghastly",
    "Calamitous Carrion", "Convalescent Carrion", "Aln",
    "Giganto Manis", "Geargrinder", "Vyranoth", "Quilt", "Rouncey",
    "Landro", "Croaker", "Brawlin", "Bruno", "Savage Crimson Battle",
    "Lab", "Palanquin", "Hypo", "Fluffy Comfy Flying",
    "Gruffy Comfy Flying", "Comfy Bel", "Flying Quilt",
    "Comfy Silvermoon Flying", "Touched Hawkstrider", "Mount Blue",
    "Mount White", "Golden Ashened Cataclysm", "Touched Snapdragon",
    "Blackwater", "Bilgewater", "Tok", "Voidmancer", "Starcarver", "Hat",
    "Chip Shreddertank", "Profit", "High", "Yield Shreddertank",
    "Preyhunter", "Son", "Klutz", "Leftovers", "Long", "Spring", "Bot",
    "Tiny", "Sister", "Alarm", "Splint", "Crackers", "Test Pet", "Liz",
    "Nalaada", "Unit", "Sun Festival", "Backed Skyfang",
    "Purple Cat Mount", "Brown Cat Mount", "White Blue Cat",
    "Veteran Adventurer", "Loyal Companion", "Dumptruck", "Ethereal Soul",
    "Guild Page", "Guild Herald", "Mouse",
    # Fragmentos genéricos de nombres de monturas / candidatos poco útiles solos
    "Mythic", "Yum", "Nether", "Rocket", "Chopper", "Rider", "Drake",
    "Tank", "Trike", "Mammoth", "Wind", "Proto", "Hog", "Mecha",
    "Experiment", "Spawn", "Head", "Bone", "Clutch", "Pan", "Runestag",
    "Bred Tauralus", "Vicious War Gorm", "Highland Drake", "Test Mount",
    "Winding Slitherdrake", "Renewed Proto", "Windborne Velocidrake",
    "Cliffside Wylderdrake", "Slitherdrake", "Grotto Netherwing Drake",
    "Flourishing Whimsydrake", "Vicious Skyflayer", "Chilling Charger",
    "Unstable Rocket", "Bloodflank Charger", "Ironclad Frostclaw",
    "Mechacycle Model", "Junkheap Drifter", "Mechagon Peacekeeper",
    "Scrapforged Mechaspider", "Rustbolt Resistor", "Deepcoral Snapdragon",
    "Snapdragon Kelpstalker", "Silent Glider", "Silver Tidestallion",
    "Crimson Tidestallion", "Inkscale Deepseeker", "Uncorrupted Voidwing",
    "Alabaster Stormtalon", "Alabaster Thunderwing",
    "Swift Spectral Fathom", "Swift Spectral Magnetocraft",
    "Swift Spectral Armored", "Swift Spectral Pterrordax",
    "Honeyback Hivemother", "Black Serpent", "Mechagon Mechanostrider",
    "Frostwolf Snarler", "Caravan Hyena", "Jungle Hopper", "Dunetrekker",
    "Ensorcelled Everwyrm", "Stormpike Battle Ram",
    "Hopecrusher Gargon", "Battle Gargon Vrednic", "Dreamlight Runestag",
    "Enchanted Dreamlight Runestag", "Mawsworn Soulhunter",
    "Darkwarren Hardshell", "Swift Gloomhoof", "Chittering Animite",
    "Horrid Dredwing", "Ivory Cloud Serpent", "Gargantuan Grrloc",
    "Rajani Warserpent", "Mail Muncher", "Waste Marauder",
    "Wastewander Skyterror", "Malevolent Drone", "Shadowbarb Drone",
    "Wicked Swarmer", "Wriggling Parasite", "Elusive Quickhoof",
    "Awakened Mindborer", "Stalwart Hound", "Springfur Alpaca",
    "Sunwarmed Furline", "Silky Shimmermoth", "Steamscale Incinerator",
    "Colossal Slaughterclaw", "Vicious War Spider", "Shadeleaf Runestag",
    "Winterborn Runestag", "Enchanted Shadeleaf Runestag",
    "Enchanted Wakener", "Enchanted Winterborn Runestag",
    "Shimmermist Runner", "Duskflutter Ardenmoth", "Spinemaw Gladechewer",
    "Sinful Gladiator", "Plaguerot Tauralus", "Bonehoof Tauralus",
    "Chosen Tauralus", "Armored Plaguerot Tauralus",
    "Armored Bonehoof Tauralus", "Armored Chosen Tauralus",
    "Blisterback Bloodtusk", "Gorespine", "Bonecleaver", "Skullboar",
    "Lurid Bloodtusk", "Silvertip Dredwing", "Rampart Screecher",
    "Endmire Flyer", "Inquisition Gargon", "Sinfall Gargon",
    "Crypt Gargon", "Battle Gargon", "Gravestone Battle Gargon",
    "Battle Gargon Silessa", "Loyal Gorger", "Pale Acidmaw",
    "Wild Glimmerfur Prowler", "Wildseed Cradle", "Silverwind Larion",
    "Restoration Deathwalker", "Marrowfang", "Callow Flayedwing",
    "Gruesome Flayedwing", "Bonesewn Fleshroc", "Hulking Deathroc",
    "Predatory Plagueroc", "Dauntless Duskrunner", "Sinrunner Blanchy",
    "Arboreal Gulper", "Mawsworn Charger", "Sintouched Deathwalker",
    "Umbral Scythehorn", "Court Sinrunner", "Warstitched Darkhound",
    "Highwind Darkmane", "Gilded Prowler", "Ascended Skymane",
    "Amber Ardenmoth", "Vibrant Flutterwing", "Desertwing Hunter",
    "Pale Regal Cervid", "Vespoid Flutterer", "Deepstar Aurelid",
    "Hardened Aquilon", "Bound Warhound", "Bulbous Necroray",
    "Infested Necroray", "Pestilent Necroray", "Bound Shadehound",
    "Corridor Creeper", "Voracious Gorger", "Viridian Phase",
    "Slime Serpent", "Tazavesh Gearglider", "Soaring Razorwing",
    "Vicious War Croaker", "Tamed Mauler", "Beryl Shardhide",
    "Sapphire Skyblazer", "Wandering Ancient", "Vicious Warstalker",
    "Noble Bruffalon", "Amber Skitterfly", "Magmashell",
    "Liquid Hot Magma", "Bestowed Thunderspine Packleader",
    "Wild Hunt Legsplitter", "Undying Darkhound", "Skyskin Hornstrider",
    "Unchained Gladiator", "Ardenweald Wilderling",
    "Autumnal Wilderling", "Winter Wilderling", "Summer Wilderling",
    "Obsidian Gravewing", "Sinfall Gravewing", "Pale Gravewing",
    "Elysian Aquilon", "Forsworn Aquilon", "Maldraxxian Corpsefly",
    "Regal Corpsefly", "Stonehide Packbeast", "Thunderspine Tramper",
    "Raging Magmammoth", "Renewed Magmammoth", "Bestowed Ottuk Vanguard",
    "Brown War Ottuk", "Otterworldly Ottuk Carrier", "Yellow War Ottuk",
    "Brown Scouting Ottuk", "Ivory Trader", "Yellow Scouting Ottuk",
    "Crimson Gladiator", "Stormhorn", "Guardian Vorquin",
    "Swift Armored Vorquin", "Armored Vorquin Leystrider",
    "Majestic Armored Vorquin", "Bestowed Ohuna Spotter",
    "Duskwing Ohuna", "Zenet Hatchling", "Temperamental Skyclaw",
    "Frostbrood Proto", "Hailstorm Armoredon", "Crimson Vorquin",
    "Sapphire Vorquin", "Bronze Vorquin", "Obsidian Vorquin",
    "Vicious Sabertooth", "Wondrous Wavewhisker", "Gleaming Moonbeast",
    "Furred Bakar", "Inferno Armoredon", "Igneous Shalewing",
    "Cobalt Shalewing", "Calescent Shalewing", "Shadowflame Shalewing",
    "Cataloged Shalewing", "Boulder Hauler", "Sandy Shalewing",
    "Morsel Sniffer", "Obsidian Gladiator", "Vicious War Snail",
    "Felcrystal Scorpion", "Scarlet Pterrordax", "Harbor Gryphon",
    "White War Wolf", "Ravenous Black Gryphon", "Toed Albatross",
    "Felstorm Dragon", "Sulfur Hound", "Perfected Juggernaut",
    "Scourgebound Vanquisher", "Royal Swarmer", "Ancestral Clefthoof",
    "Algarian Stormrider", "Auspicious Arborwyrm", "Ginormous Grrloc",
    "Azure Worldchiller", "Ghastly Rider", "Verdant Armoredon",
    "Blossoming Dreamstag", "Suntouched Dreamstag",
    "Rekindled Dreamstag", "Lunar Dreamstag", "Runebound Firelord",
    "Shadow Dusk Dreamsaber", "Winter Night Dreamsaber",
    "Evening Sun Dreamsaber", "Morning Flourish Dreamsaber",
    "Vicious Moonbeast", "Draconic Gladiator", "Furred Spiky Bakar",
    "Verdant Gladiator", "Springtide Dreamtalon", "Ochre Dreamtalon",
    "Snowfluff Dreamtalon", "Crimson Glimmerfur", "Mammyth",
    "Imagiwing", "Heartseeker Mana Ray", "Jeweled Copper Scarab",
    "Incognitro", "Indecipherable Felcycle", "Golden Regal Scarab",
    "Jeweled Sapphire Scarab", "Jeweled Jade Scarab",
    "Hateforged Blazecycle", "Voidfire Deathcycle", "Gilnean Prowler",
    "Soaring Sky Fox", "Twilight Sky Prowler", "Noble Flying Carpet",
    "Majestic Azure Peafowl", "Brilliant Sunburst Peafowl",
    "Battlefield Swarmer", "Sanctum Gloomcharger",
    "Soulbound Gloomcharger", "Fallen Charger", "Nilganihmaht",
    "Salaranga", "Amber Shardhide", "Crimson Shardhide", "Darkmaul",
    "Fierce Razorwing", "Garnet Razorwing", "Dusklight Razorwing",
    "Maelie", "Rampaging Mauler", "Bound Blizzard",
    "Soultwisted Deathwalker", "Heartlight Vombata",
    "Curious Crystalsniffer", "Darkened Vombata", "Adorned Vombata",
    "Deathrunner", "Sundered Zerethsteed", "Anointed Protostag",
    "Soaring Spelltome", "Forged Spiteflyer", "Bronzewing Vespoid",
    "Mawdapted Raptora", "Raptora Swooper", "Bronze Helicid",
    "Unsuccessful Prototype Fleetpod", "Scarlet Helicid",
    "Genesis Crawler", "Tarachnid Creeper", "Ineffable Skitterer",
    "Wastewarped Deathwalker", "Divine Kiss", "Iskaara Trader",
    "Goldplate Bufonid", "Shimmering Aurelid", "Depthstalker",
    "Cryptic Aurelid", "Carcinized Zerethsteed", "Liberated Slyvern",
    "Tangled Dreamweaver", "Colossal Soulshredder Mawrat",
    "Colossal Umbrahide Mawrat", "Colossal Ebonclaw Mawrat",
    "Lightforged Ruinstrider", "Patient Bufonid", "Prototype Leaper",
    "Russet Bufonid", "Cosmic Gladiator", "Magenta Cloud Serpent",
    "Crusty Crawler", "Stalker Waveray", "Heartbond Lupine",
    "Gorged Greatwyrm", "Armored Siege Kodo",
    "Colossal Plaguespew Mawrat", "Colossal Wraithbound Mawrat",
    "Armored Golden Pterrordax", "Zereth Overseer", "Bright Foreseer",
    "Cerulean Marsh Hopper", "Grimhowl", "Eternal Gladiator",
    "Elusive Emerald Hawkstrider", "Tuskarr Shoreglider",
    "Subterranean Magmammoth", "Dragon Isles Drake",
    "Swift Spectral Drake", "Loyal Magmammoth", "Stormtouched Bruffalon",
    "Tamed Skitterfly", "Azure Skitterfly", "Verdant Skitterfly",
    "Bestowed Sandskimmer", "Ancient Salamanther",
    "Coralscale Salamanther", "Stormhide Salamanther", "Seething Slug",
    "Gooey Snailemental", "Scrappy Worldsnail",
    "Bestowed Trawling Mammoth", "Mossy Mammoth",
    "Plainswalker Bearer", "Clayscale Hornstrider", "Infinite Armoredon",
    "Vicious Dreamtalon", "Golden Discus", "Mogu Hazeblazer",
    "Daystorm Windsteed", "Forest Windsteed", "Dashing Windsteed",
    "Feathered Windsurfer", "Guardian Quilen", "Marble Quilen",
    "Gilded Riding Crane", "Pale Riding Crane", "Rose Riding Crane",
    "Silver Riding Crane", "Luxurious Riding Crane",
    "Tropical Riding Crane", "Snowy Riding Goat",
    "Bloody Skyscreamer", "Night Pterrorwing", "Jade Pterrordax",
    "Cobalt Juggernaut", "Fel Iron Juggernaut", "Riverwalker Mushan",
    "Palehide Mushan Beast", "Zovaal", "Remembered Golden Gryphon",
    "Remembered Wind Rider", "Amber Pterrordax", "Stonevault Mechsuit",
    "Charming Courier", "August Phoenix", "Astral Emperor",
    "Kezan Waveshredder", "Smoldering Cinderbee",
    "Crowd Pummeler", "Machine Defense Unit", "Elder Glowmite",
    "Cyan Glowmite", "Soaring Meaderbee", "Raging Cinderbee",
    "Undercrawler", "Heritage Undercrawler", "Royal Court Undercrawler",
    "Alunira", "Aquamarine Swarmite", "Nesting Swarmite",
    "Shadowed Swarmite", "Swarmite Skyhunter", "Ferocious Jawcrawler",
    "Blue Old God", "Underlight Shorestalker",
    "Underlight Corrupted Behemoth", "Shackled Shadow", "Beledar",
    "Vermillion Imperial Lynx", "Dauntless Imperial Lynx", "Warsaber",
    "Blackrock Warsaber", "Nightsaber Horde Mount",
    "Sentinel War Wolf", "Alliance Wolf Mount", "Kaldorei War Wolf",
    "Mole Rufus", "Crimson Mudnose", "Shale Ramolith",
    "Slatestone Ramolith", "Forged Gladiator", "Sureki Skyrazor",
    "Retrained Skyrazor", "Siesbarg", "Ascendant Skyrazor",
    "Frayfeather Hippogryph", "Amani Hunting Bear", "Ivory Goliathus",
    "Earthen Ordinant", "Ramolith", "Startouched Furline",
    "Grizzly Hills Packmaster", "Golden Crocolisk", "Radiant Crocolisk",
    "Midnight Crocolisk", "Weathered Crocolisk", "Diamond Mechsuit",
    "Reshkigaal", "Golden Ashes", "Gigantic Grrloc",
    "Coldflame Tempest", "Harmonious Salutations Bear",
    "Gilded Brutosaur", "Crimson Armored Growler",
    "Blackwater Bonecrusher", "Darkfuse Chompactor",
    "Violet Armored Growler", "Flarendo", "Thunderdrum Misfire",
    "Steamwheedle Supplier", "Innovation Investigator",
    "Ochre Delivery Rocket", "Blackwater Shredder Deluxe",
    "Darkfuse Demolisher", "Personalized Goblin", "Asset Advocator",
    "Salvaged Goblin Gazillionaire", "Flying Machine",
    "Margin Manipulator", "Darkfuse Spy", "Bilgewater Bombardier",
    "Prized Gladiator", "Vicious Electro Eel", "Violet Goblin Shredder",
    "Voyaging Wilderling", "Forged Gryphon", "Forged Hippogryph",
    "Forged Dreadwing", "Forged Wind Rider", "Timbered Sky Snake",
    "Enchanted Spellweave Carpet", "Timely Buzzbee", "Thrayir",
    "Hooktalon", "Astral Gladiator", "Lunar Launcher", "Love Witch",
    "Silvermoon Sweeper", "Twilight Witch", "Sky Witch",
    "Vintage Waveshredder", "Bronze Goblin Waveshredder",
    "Meeksi Rufflefur", "Meeksi Softpaw", "Meeksi Rollingpaw",
    "Meeksi Teatuft", "Meeksi Brewthief", "Prismatic Snapdragon",
    "Nightfall Skyreaver", "Fleshripper", "Sinestra", "Maned Quilen",
    "Warped Cloud Serpent", "Warped Riding Tiger",
    "Crimson Shreddertank", "Midnight Darkmoon Charger",
    "Lively Darkmoon Charger", "Violet Darkmoon Charger",
    "Snowy Darkmoon Charger", "Shimmermist Free Runner",
    "Pearlescent Butterfly", "Ruby Butterfly", "Spring Butterfly",
    "Midnight Butterfly", "Emerald Snail", "Scarred Gryphon",
    "Forged Stallion", "Scarred Pack Mother", "Scarred Windrider",
    "Shadow Worm", "Aspects", "Crystal Panther",
    "Enterprising Shreddertank", "Chrono Corsair",
    "Radiant Imperial Lynx", "Spring Harvesthog",
    "Summer Harvesthog", "Winter Harvesthog", "Autumn Harvesthog",
    "Coldflame Cormaera", "Felborn Cormaera", "Molten Cormaera",
    "Lavaborn Cormaera", "Tyrannotort", "Scarred Lynx",
    "Bloodhunter Fel Bat", "Ashplague Fel Bat", "Wretched Fel Bat",
    "Ruby Void Creeper", "Acidic Void Creeper", "Curious Slateback",
    "Crimson Cascade", "Voidwing Dragonhawk", "Lightwing Dragonhawk",
    "Vicious Void Creeper", "Grandiose Grrloc",
    "Snowy Highmountain Eagle", "Grotesque Charger",
    "Wailing Banshee", "Sickening Charger", "Shaohao", "Sage Serpent",
    "Moonlit Nightsaber", "Ivory Savagemane", "Slag Basilisk",
    "Swift Spectral Dragonhawk", "Voidlight Surger",
    "Unarmored Deathtusk Felboar", "Pearlescent Krolusk",
    "Translocated Gorger", "Inarius", "Royal Voidwing",
    "Forged Mechsuit", "Dusk Grimlynx", "Forged Overseer",
    "Fierce Grimlynx", "Rootstalker Grimlynx", "Ivory Grimlynx",
    "Ridged Elekk", "Seared Elekk", "Razed Elekk", "Forged Elekk",
    "Ghoulish Charger", "Burning Charger", "Hallowed Charger",
    "Adorned Northeron Gryphon", "Aerie Gryphon",
    "Plumed Highland Gryphon", "Emberwing Sky Guide",
    "Ornery Breezestrider", "Scarlet Void Flyer", "Astral Aurochs",
    "Azure Void Flyer", "Brewfest Bomber", "Whaletested Crest",
    "Floestrider Crest", "Cragstepper Crest", "Lost Slateback",
    "Leystone Basilisk", "Felslate Basilisk", "Aquamarine Basilisk",
    "Illidari Dreadstalker", "Illidari Blightstalker",
    "Highland Elderhorn", "Treetop Highmountain Eagle",
    "Arcberry Manasaber", "Scarred Mana Ray", "Bloodtooth Mana Ray",
    "Albino Mana Ray", "Luminous Mana Ray", "Twilight Courser",
    "Golden Sunrunner", "Turquoise Courser", "Gloomdark Nightmare",
    "Longhorned Sable Talbuk", "Garnet Ruinstrider",
    "Longhorned Bleakhoof Talbuk", "Longhorned Argussian Talbuk",
    "Longhorned Beryl Talbuk", "Amani Sunfeather", "Amani Windcaller",
    "Highlands Gobbler", "Quirky Turkey", "Aubergine Warturkey",
    "Prized Turkey", "Frostfall Groveglider", "Cindertuft Groveglider",
    "Gloombough Groveglider", "Blossombranch Groveglider",
    "Chestnut Courser", "Brimstone Courser", "Brilliant Petalwing",
    "Vibrant Petalwing", "Cerulean Sporeglider", "Ruddy Sporeglider",
    "Legion Remix Mount", "Mechanical Prototype Panther",
    "Steel Prototype Panther", "Starspark Netherdrake",
    "Felscorned Vilebrood Vanquisher", "Felscorned Shrieker",
    "Felscorned Wolfhawk", "Felscorned Disc", "Felscorned Grandmaster",
    "Felscorned Highlord", "High Priest", "Felscorned Seeker",
    "Shadowblade", "Felscorned Omen", "Felscorned Tempest",
    "Felscorned Netherlord", "Felscorned War Wyrm", "Cobalt Phase",
    "Thunderhoof Celestial", "Stormgilded Celestial",
    "Untainted Grove Crawler", "Augmented Stormray",
    "Fiery Dragonhawk", "Peridot Dragonhawk", "Umbral Dragonhawk",
    "Crimson Dragonhawk", "Cobalt Dragonhawk", "Amani Sharptalon",
    "Crimson Silvermoon Hawkstrider", "Cerulean Hawkstrider",
    "Duskbrute Harrower", "Contained Stormarion Defender",
    "Blessed Amani Burrower", "Witherbark Pango", "Amani Blessed Bear",
    "Ancestral War Bear", "Witherbark Warbear Mother", "Amani Hex Bear",
    "Relinquished Scarlet Charger", "Hexed Vilefeather Eagle",
    "Ravenous Shredclaw", "Insatiable Shredclaw", "Prowling Shredclaw",
    "Frenzied Shredclaw", "Vicious Snaplizard", "Bronze Wilderling",
    "Bronze Aquilon", "Bronze Corpsefly", "Bronze Gravewing",
    "Galactic Gladiator", "Skypaw Glimmerfur", "Crimson Lupine",
    "Spectral Hawkstrider", "Hot Motocross Bunmover",
    "Giant Eagle Sunwalker", "Painted Sun Roc", "Firework Rocket",
    "Ballistic Bronco", "Snowpaw Glimmerfur Prowler",
    "Lucent Hawkstrider", "Emerald Hawkstrider", "Venomous Gladiator",
    "Cloudborn Razorwing", "Sanguine Harrower", "Voidbound Stormray",
    "Grown Stormray", "Tenebrous Harrower", "Arboreal Pseudoshell",
    "Cabbage Pseudoshell", "Accented Pseudoshell", "Scarlet Lady",
    "Fantastical Goblin Waveshredder", "Arcane Golem",
    "Arcane Defender", "Elven Arcane Guardian", "Arcanovoid Construct",
    "Ghastropod", "Vicious Snapvine", "Ferocious Snapvine",
    "Blooded Snapvine", "Savage Snapvine", "Vivacious Chloroceros",
    "Vivid Chloroceros", "Fel Spirehawk", "Unbound Manawyrm",
    "Stoneforged Sentinel", "Gilnean Iron Charger",
    "Gilnean Copper Charger", "Pyrewood Rebel", "Gilneas Loyalist",
    "Blossomback Arboon", "Amberback Arboon", "Zothwing Darkseeker",
    "Zothwing Deepseeker", "Warped Riding Wolf", "Luminous Sporeglider",
    "Warped Owl", "Corrupted Hex Eagle", "Corrupted Lynx",
    "Spring Panda", "Green Rocket Mount", "Pink Rocket Mount",
    "Sunflare Driftmoth", "Tuskarr Hermit Crab", "Hearthkeeper",
    "Wandering Caravan", "Netherforged Nullframe", "Badlands Buzzard",
    "Swift Spectral Eagle", "Vicious Lightbloom Boar",
    "Autumnal Witchwick", "Cerulean Deathwalker", "Amethyst Mechsuit",
    "Green Shreddertank", "Speculative Shreddertank",
    "Mossy Witchwick", "Moonlit Witchwick", "Scarlet Witchwick",
    "Blushing Witchwick", "Carmine Witchwick", "Dwelling Isle Serpent",
    "Caustic Venomfang", "Crimson Venomfang", "Auriferous Venomfang",
    "Apophic Soul Crusher", "Primeval Skyfriend", "Hexflame Reaver",
    "Tortured Gorger", "Foe Reaper", "Protectron", "Stitches",
    "Netherspawn", "Corrupted Blood", "Living Heartsbane Cauldron",
    "Painted Roc", "Corroded Soul Crusher", "Shadow Spirehawk",
    "Topaz Skyfang", "Emerald Skyfang", "Indigo Coiled Horror",
    "Ruby Writhe", "Venomous Coiler", "Corrupted Swarmer",
    "Umbral Ashes", "Whoofle Bramblewing", "Crested Ember Leafmimic",
    "Crested Aqua Leafmimic", "Crested Verdant Leafmimic",
    "Crested Violet Leafmimic", "Giant Grrloc", "Cerulean Prideclaw",
    "Wintry Witchwick", "Sporebearer Fungal Strider",
    "Ashen Dreadglider", "Blessed Wayfarer", "Undercity Cockroach",
    "Snowy Owl", "Land Shark", "Searing Scorchling",
    "Kirin Tor Familiar", "Spring Rabbit", "Plump Turkey",
    "Argent Squire", "Argent Gruntling", "Blue Mini Jouster",
    "Gold Mini Jouster", "Personal World Destroyer",
    "Fossilized Hatchling", "Dark Phoenix Hatchling", "Armadillo Pup",
    "Tiny Flamefly", "Singing Sunflower", "Deathy", "Ragnaros",
    "Panther Cub", "Lichling", "Winterspring Cub",
    "Pterrordax Hatchling", "Voodoo Figurine", "Guardian Cub",
    "Cenarion Hatchling", "Hyjal Bear Cub", "Creepy Crate",
    "Purple Puffer", "Murkablo", "Darkmoon Tonk", "Sea Pony",
    "Lunar Lantern", "Festival Lantern", "Green Balloon",
    "Yellow Balloon", "Black Lamb", "Bucktooth Flapper", "Porcupette",
    "Sun Darter Hatchling", "Eternal Strider", "Otter Pup",
    "Prairie Dog", "Shore Crab", "Tiny Harvester",
    "Mountain Cottontail", "Redridge Rat", "Fledgling Buzzard",
    "Dusk Spiderling", "Black Rat", "Rat Snake", "Widow Spiderling",
    "Strand Crab", "Swamp Moth",
    # Títulos y roles que aparecen como parte de nombres propios
    "Crusader", "Exarch", "Champion", "Brawler", "Gladiator", "Battlelord",
    "Highlord", "Huntmaster", "Deathlord", "Beastlord", "Warlord", "Riddler",
    "Archmage", "Farseer", "Priestess", "Conqueror", "Slayer", "Hand",
    "Grandmaster", "Plunderlord", "Sweeper", "Preyseeker", "Trickster",
    "Allseer", "Wakener", "Serenade", "Trustee", "Vandal", "Cartel Master",
    # Nombres propios y fragmentos de nombres
    "Vashj", "Kor", "Mimiron", "Alysrazor", "Horridon", "Galakras",
    "Galleon", "Grumpus", "Eche", "Shu", "Zen", "Ban", "Dazar",
    "Qinsho", "Tyrael", "Xiwyllag", "Yu'lei", "Ji-Kun", "Kua", "Mag",
    "Lil", "Torcali", "Mollie", "Fabious", "Zoth", "Squeakers",
    "Lucky Yun", "Sundancer", "Ren", "Xinlao", "Hrestimorak", "Bahmethra",
    "Lizi", "Otto", "Telix", "Tarecgosa", "Big Slick", "Pattie",
    "Eve", "Anu", "Taivan", "Delugen",
    # Fragmentos de nombres/comidas sueltos
    "Quel", "Thalas", "Chops", "Stew", "Soup", "Steak", "Wontons", "Roast",
}

TOKEN_REGEX = re.compile(
    r"\$\?[a-zA-Z0-9_|]+\[\|[cC][0-9a-fA-F]{8}\]\[\|[cC][0-9a-fA-F]{8}\]"
    r"|\$\?[a-zA-Z0-9_|]+\["
    r"|\]\["
    r"|\]"
    r"|\$\{[^}]+\}"
    r"|\$/\d+;\d*[a-zA-Z]+\d*"
    r"|\$\d+[a-zA-Z]+\d*"
    r"|\$[a-zA-Z]+\d*"
    r"|@[a-zA-Z0-9_:]+@"
    r"|@ext:|:ext@"
    r"|\|H[^|]*\|h|\|h"
    r"|\|T[^|]*\|t|\|A[^|]*\|a|\|K[^|]*\|k"
    r"|\|n"
    r"|\|[cC][0-9a-fA-F]{8}|\|[rR]"
)


def setup_logger() -> logging.Logger:
    logger = logging.getLogger("coa_spell_dbc_translator")
    logger.setLevel(logging.INFO)
    if logger.handlers:
        return logger

    formatter = logging.Formatter(
        "%(asctime)s | %(levelname)s | %(message)s",
        datefmt="%Y-%m-%d %H:%M:%S",
    )

    console_handler = logging.StreamHandler()
    console_handler.setFormatter(formatter)
    logger.addHandler(console_handler)

    LOG_FILE.parent.mkdir(parents=True, exist_ok=True)
    file_handler = RotatingFileHandler(
        LOG_FILE, maxBytes=5 * 1024 * 1024, backupCount=3, encoding="utf-8"
    )
    file_handler.setFormatter(formatter)
    logger.addHandler(file_handler)
    return logger


logger = setup_logger()


def load_glossary() -> Dict[str, str]:
    """Carga el glosario desde JSON y lo crea con DEFAULT_GLOSSARY si no existe."""
    if not GLOSSARY_FILE.exists():
        save_glossary(DEFAULT_GLOSSARY)
        return dict(DEFAULT_GLOSSARY)

    try:
        with GLOSSARY_FILE.open("r", encoding="utf-8") as f:
            data = json.load(f)
        if isinstance(data, dict) and isinstance(data.get("terms"), dict):
            return {
                str(k).strip(): str(v).strip()
                for k, v in data["terms"].items()
                if str(k).strip() and str(v).strip()
            }
        if isinstance(data, dict):
            return {
                str(k).strip(): str(v).strip()
                for k, v in data.items()
                if str(k).strip() and str(v).strip()
            }
    except Exception as exc:
        logger.warning("glossary_load_error | err=%s | usando DEFAULT_GLOSSARY", exc)

    return dict(DEFAULT_GLOSSARY)


def save_glossary(terms: Dict[str, str]) -> None:
    """Guarda el glosario ordenado alfabéticamente."""
    GLOSSARY_FILE.parent.mkdir(parents=True, exist_ok=True)
    ordered = dict(sorted(terms.items(), key=lambda kv: kv[0].lower()))
    with GLOSSARY_FILE.open("w", encoding="utf-8") as f:
        json.dump({"terms": ordered}, f, ensure_ascii=False, indent=2)


def add_glossary_term(term_en: str, term_es: str) -> None:
    """Añade o actualiza un término en el glosario en disco."""
    glossary = load_glossary()
    glossary[term_en.strip()] = term_es.strip()
    save_glossary(glossary)


def get_relevant_glossary(texts_en: List[str], glossary: Dict[str, str]) -> Dict[str, str]:
    """Devuelve solo los términos del glosario que aparecen en el lote actual."""
    combined = "\n".join(texts_en)
    matched: Dict[str, str] = {}
    for src_term, dst_term in glossary.items():
        pattern = r"\b" + re.escape(src_term) + r"\b"
        if re.search(pattern, combined, flags=re.IGNORECASE):
            matched[src_term] = dst_term
    return matched


def build_system_prompt(texts_en: List[str], glossary: Dict[str, str]) -> str:
    relevant = get_relevant_glossary(texts_en, glossary)
    if not relevant:
        return BASE_SYSTEM_PROMPT

    lines = [f"- {en} -> {es}" for en, es in relevant.items()]
    glossary_block = "GLOSARIO OBLIGATORIO PARA ESTE LOTE (esES):\n" + "\n".join(lines)
    return f"{BASE_SYSTEM_PROMPT}\n\n{glossary_block}"


def collect_glossary_candidates(
    batch_input: List[Dict[str, str]],
    translated_map: Dict[str, str],
    glossary: Dict[str, str],
) -> None:
    """Detecta expresiones capitalizadas en inglés y acumula sus frecuencias entre ejecuciones."""
    if not AUTO_COLLECT_CANDIDATES:
        return

    glossary_lower = {k.lower() for k in glossary}
    found: Dict[str, Dict[str, Any]] = {}

    for item in batch_input:
        key = item["key"]
        en_txt = item["en"]
        es_txt = translated_map.get(key, "")

        for m in re.finditer(r"\b([A-Z][a-z]{2,}(?:\s+[A-Z][a-z]{2,}){0,2})\b", en_txt):
            phrase = m.group(1).strip()
            first_word = phrase.split()[0]
            if first_word in STOPWORDS_EN or phrase.lower() in glossary_lower:
                continue
            if phrase not in found:
                found[phrase] = {
                    "count": 0,
                    "sample_en": en_txt[:160],
                    "sample_es": es_txt[:160],
                }
            found[phrase]["count"] += 1

    if not found:
        return

    existing: Dict[str, Any] = {}
    if GLOSSARY_CANDIDATES_FILE.exists():
        try:
            with GLOSSARY_CANDIDATES_FILE.open("r", encoding="utf-8") as f:
                loaded = json.load(f)
                if isinstance(loaded, dict):
                    existing = loaded
        except Exception:
            existing = {}

    for phrase, info in found.items():
        prev_entry = existing.get(phrase)
        prev_count = int(prev_entry.get("count", 0)) if isinstance(prev_entry, dict) else 0
        total_count = prev_count + info["count"]

        if isinstance(prev_entry, dict):
            prev_entry["count"] = total_count
            if info["sample_es"]:
                prev_entry["sample_es"] = info["sample_es"]
            if not prev_entry.get("sample_en") and info["sample_en"]:
                prev_entry["sample_en"] = info["sample_en"]
        else:
            existing[phrase] = {
                "count": total_count,
                "sample_en": info["sample_en"],
                "sample_es": info["sample_es"],
            }

    GLOSSARY_CANDIDATES_FILE.parent.mkdir(parents=True, exist_ok=True)
    with GLOSSARY_CANDIDATES_FILE.open("w", encoding="utf-8") as f:
        json.dump(existing, f, ensure_ascii=False, indent=2)


def is_translatable(text: Optional[str]) -> bool:
    if text is None:
        return False
    stripped = text.strip()
    if not stripped or stripped == "0" or stripped == "UPDATE YOUR CLIENT!":
        return False
    return bool(re.search(r"[A-Za-z]", stripped))


def compute_dbc_hash(
    name_en: Optional[str],
    subtext_en: Optional[str],
    desc_en: Optional[str],
    aura_en: Optional[str],
) -> str:
    payload = "\x00".join(
        [name_en or "", subtext_en or "", desc_en or "", aura_en or ""]
    )
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


def extract_and_protect(text: str) -> Tuple[str, Dict[str, str]]:
    normalized = text.replace("\r\n", "\n")
    token_map: Dict[str, str] = {}

    def _replace(match: re.Match) -> str:
        placeholder = f"[[TOK_{len(token_map)}]]"
        token_map[placeholder] = match.group(0)
        return placeholder

    return TOKEN_REGEX.sub(_replace, normalized), token_map


def validate_and_restore(
    translated_text: Optional[str], token_map: Dict[str, str]
) -> Tuple[Optional[str], List[str]]:
    if not isinstance(translated_text, str) or not translated_text.strip():
        return None, ["Traducción vacía o no válida"]

    errors: List[str] = []
    missing: List[str] = []
    duplicated: List[str] = []

    for placeholder, original in token_map.items():
        occurrences = translated_text.count(placeholder)
        if occurrences == 0:
            missing.append(f"{placeholder} ({original})")
        elif occurrences > 1:
            duplicated.append(f"{placeholder} x{occurrences} ({original})")

    if missing:
        errors.append(f"Marcadores ausentes: {', '.join(missing)}")
    if duplicated:
        errors.append(f"Marcadores duplicados: {', '.join(duplicated)}")

    extra_tokens = [
        tok for tok in re.findall(r"\[\[TOK_\d+\]\]", translated_text) if tok not in token_map
    ]
    if extra_tokens:
        errors.append(f"Marcadores desconocidos: {', '.join(sorted(set(extra_tokens)))}")

    if errors:
        return None, errors

    restored = translated_text
    for placeholder, original in token_map.items():
        restored = restored.replace(placeholder, original)
    return restored, []


def _parse_json_map_response(raw_content: str) -> Dict[str, str]:
    cleaned = raw_content.strip()
    if cleaned.startswith("```"):
        cleaned = re.sub(
            r"^```(?:json)?\s*|\s*```$", "", cleaned, flags=re.IGNORECASE | re.DOTALL
        )

    parsed: Any = json.loads(cleaned)
    if isinstance(parsed, dict):
        for wrapper in ("translations", "items", "results", "data"):
            if (
                len(parsed) == 1
                and wrapper in parsed
                and isinstance(parsed[wrapper], (dict, list))
            ):
                parsed = parsed[wrapper]
                break

    if isinstance(parsed, dict):
        return {str(k): str(v) for k, v in parsed.items() if v is not None}

    if isinstance(parsed, list):
        out: Dict[str, str] = {}
        for entry in parsed:
            if isinstance(entry, dict) and "key" in entry and "es" in entry:
                out[str(entry["key"])] = str(entry["es"])
        if out:
            return out

    raise ValueError(f"Formato JSON inesperado en respuesta: {type(parsed).__name__}")


def call_ollama_with_retry(
    batch: List[Dict[str, str]],
    glossary: Optional[Dict[str, str]] = None,
    max_retries: int = MAX_RETRIES,
) -> Dict[str, str]:
    if not batch:
        return {}

    active_glossary = glossary if glossary is not None else load_glossary()
    system_prompt = build_system_prompt([item["en"] for item in batch], active_glossary)

    input_map = {item["key"]: item["en"] for item in batch}
    payload = {
        "model": OLLAMA_MODEL,
        "stream": False,
        "format": "json",
        "keep_alive": OLLAMA_KEEP_ALIVE,
        "options": {"temperature": OLLAMA_TEMPERATURE},
        "messages": [
            {"role": "system", "content": system_prompt},
            {"role": "user", "content": json.dumps(input_map, ensure_ascii=False)},
        ],
    }

    last_exc: Optional[Exception] = None
    for attempt in range(1, max_retries + 1):
        start_ts = time.perf_counter()
        try:
            req = urllib.request.Request(
                OLLAMA_CHAT_URL,
                data=json.dumps(payload, ensure_ascii=False).encode("utf-8"),
                headers={"Content-Type": "application/json"},
                method="POST",
            )
            with urllib.request.urlopen(req, timeout=OLLAMA_TIMEOUT_SECONDS) as resp:
                body = json.loads(resp.read().decode("utf-8"))

            content = (
                body.get("message", {}).get("content")
                if isinstance(body, dict)
                else None
            )
            if not content:
                raise RuntimeError("Respuesta sin message.content")

            translated_map = _parse_json_map_response(content)
            collect_glossary_candidates(batch, translated_map, active_glossary)

            elapsed_ms = int((time.perf_counter() - start_ts) * 1000)
            logger.info(
                "ollama_ok | items=%d | returned=%d | attempt=%d/%d | latency_ms=%d",
                len(input_map),
                len(translated_map),
                attempt,
                max_retries,
                elapsed_ms,
            )
            return translated_map
        except (
            urllib.error.URLError,
            TimeoutError,
            json.JSONDecodeError,
            ValueError,
            RuntimeError,
        ) as exc:
            last_exc = exc
            elapsed_ms = int((time.perf_counter() - start_ts) * 1000)
            logger.warning(
                "ollama_retry | items=%d | attempt=%d/%d | latency_ms=%d | error=%s",
                len(input_map),
                attempt,
                max_retries,
                elapsed_ms,
                exc,
            )
            if attempt < max_retries:
                time.sleep(2 ** (attempt - 1))

    raise RuntimeError(f"Fallo tras {max_retries} intentos: {last_exc}")


def translate_paragraph_fallback(
    raw_text: str, glossary: Optional[Dict[str, str]] = None
) -> Tuple[Optional[str], List[str]]:
    paragraphs = raw_text.replace("\r\n", "\n").split("\n\n")
    out_parts: List[str] = []
    for idx, para in enumerate(paragraphs):
        if not para.strip():
            out_parts.append(para)
            continue
        prot, tmap = extract_and_protect(para)
        key = f"p_{idx}"
        res = call_ollama_with_retry(
            [{"key": key, "en": prot}], glossary=glossary, max_retries=2
        )
        restored, errs = validate_and_restore(res.get(key), tmap)
        if errs or restored is None:
            return None, errs
        out_parts.append(restored)
    return "\n\n".join(out_parts), []


def sync_dbc_cache(conn) -> int:
    synced = 0
    with conn.cursor() as cur:
        cur.execute(
            """
            SELECT
                `ID`,
                `Name_Lang_enUS`, `Name_Lang_esES`,
                `NameSubtext_Lang_enUS`, `NameSubtext_Lang_esES`,
                `Description_Lang_enUS`, `Description_Lang_esES`,
                `AuraDescription_Lang_enUS`, `AuraDescription_Lang_esES`
            FROM `spell_dbc`
            """
        )
        rows = cur.fetchall()

        for (
            spell_id,
            name_en,
            name_es,
            sub_en,
            sub_es,
            desc_en,
            desc_es,
            aura_en,
            aura_es,
        ) in rows:
            need_name = is_translatable(name_en) and (
                not name_es
                or name_es.strip() == "UPDATE YOUR CLIENT!"
                or name_es.strip() == name_en.strip()
            )
            need_sub = is_translatable(sub_en) and (
                not sub_es
                or sub_es.strip() == "UPDATE YOUR CLIENT!"
                or sub_es.strip() == sub_en.strip()
            )
            short_desc_flag = (
                MIN_ES_DESCRIPTION_LENGTH > 0
                and desc_es is not None
                and len(desc_es.strip()) < MIN_ES_DESCRIPTION_LENGTH
            )
            need_desc = is_translatable(desc_en) and (
                not desc_es
                or desc_es.strip() == "UPDATE YOUR CLIENT!"
                or desc_es.strip() == desc_en.strip()
                or short_desc_flag
            )
            need_aura = is_translatable(aura_en) and (
                not aura_es
                or aura_es.strip() == "UPDATE YOUR CLIENT!"
                or aura_es.strip() == aura_en.strip()
            )

            if not (need_name or need_sub or need_desc or need_aura):
                continue

            src_hash = compute_dbc_hash(
                name_en if need_name else "",
                sub_en if need_sub else "",
                desc_en if need_desc else "",
                aura_en if need_aura else "",
            )

            cur.execute(
                "SELECT `src_hash` FROM `coa_spell_dbc_locale_cache` WHERE `ID` = %s",
                (spell_id,),
            )
            existing = cur.fetchone()

            if existing is None:
                cur.execute(
                    """
                    INSERT INTO `coa_spell_dbc_locale_cache`
                        (`ID`, `src_name_en`, `src_subtext_en`, `src_desc_en`, `src_aura_en`, `src_hash`, `status`)
                    VALUES (%s, %s, %s, %s, %s, %s, 'pending')
                    """,
                    (
                        spell_id,
                        name_en if need_name else None,
                        sub_en if need_sub else None,
                        desc_en if need_desc else None,
                        aura_en if need_aura else None,
                        src_hash,
                    ),
                )
                synced += 1
            elif existing[0] != src_hash:
                cur.execute(
                    """
                    UPDATE `coa_spell_dbc_locale_cache`
                    SET `src_name_en` = %s,
                        `src_subtext_en` = %s,
                        `src_desc_en` = %s,
                        `src_aura_en` = %s,
                        `src_hash` = %s,
                        `status` = 'pending'
                    WHERE `ID` = %s
                    """,
                    (
                        name_en if need_name else None,
                        sub_en if need_sub else None,
                        desc_en if need_desc else None,
                        aura_en if need_aura else None,
                        src_hash,
                        spell_id,
                    ),
                )
                synced += 1

    conn.commit()
    logger.info("sync_dbc_cache_done | synced=%d", synced)
    return synced


def _process_field(
    raw_en: Optional[str],
    field_key: Optional[str],
    key_to_es: Dict[str, str],
    field_map: Dict[str, str],
    glossary: Dict[str, str],
    allow_para_fallback: bool = False,
) -> Tuple[Optional[str], List[str]]:
    if not raw_en or field_key is None:
        return None, []
    final_val, errs = validate_and_restore(key_to_es.get(field_key), field_map)
    if errs and allow_para_fallback and "\n" in raw_en.replace("\r\n", "\n"):
        fb_val, fb_errs = translate_paragraph_fallback(raw_en, glossary=glossary)
        if not fb_errs and fb_val is not None:
            return fb_val, []
    return final_val, errs


def translate_dbc_pending(
    conn, max_rows: Optional[int] = DEFAULT_MAX_ROWS, batch_size: int = BATCH_SIZE
) -> int:
    glossary = load_glossary()
    processed = 0

    while True:
        if max_rows is not None and processed >= max_rows:
            break
        limit = batch_size if max_rows is None else min(batch_size, max_rows - processed)

        with conn.cursor() as cur:
            cur.execute(
                """
                SELECT `ID`, `src_name_en`, `src_subtext_en`, `src_desc_en`, `src_aura_en`
                FROM `coa_spell_dbc_locale_cache`
                WHERE `status` = 'pending'
                ORDER BY `ID` ASC
                LIMIT %s
                """,
                (limit,),
            )
            rows = cur.fetchall()

        if not rows:
            break

        prepared: Dict[int, Dict[str, Any]] = {}
        unique_payload: Dict[str, str] = {}

        for spell_id, n_en, s_en, d_en, a_en in rows:
            fields_info: Dict[str, Any] = {}
            for col_tag, raw_txt in (
                ("name", n_en),
                ("sub", s_en),
                ("desc", d_en),
                ("aura", a_en),
            ):
                if raw_txt:
                    prot, tmap = extract_and_protect(raw_txt)
                    fkey = f"{spell_id}:{col_tag}"
                    if prot not in unique_payload.values():
                        unique_payload[fkey] = prot
                    fields_info[col_tag] = {
                        "key": fkey,
                        "prot": prot,
                        "map": tmap,
                        "raw": raw_txt,
                    }
                else:
                    fields_info[col_tag] = None
            prepared[spell_id] = fields_info

        prot_to_key = {v: k for k, v in unique_payload.items()}
        batch_input = [{"key": k, "en": v} for k, v in unique_payload.items()]

        try:
            raw_res = call_ollama_with_retry(batch_input, glossary=glossary)
        except RuntimeError as exc:
            logger.error("dbc_batch_failed | ids=%s | err=%s", list(prepared.keys()), exc)
            with conn.cursor() as cur:
                for spell_id in prepared:
                    cur.execute(
                        "UPDATE `coa_spell_dbc_locale_cache` SET `status` = 'error' WHERE `ID` = %s",
                        (spell_id,),
                    )
            conn.commit()
            processed += len(rows)
            continue

        key_to_es = dict(raw_res)
        for spell_id, finfo in prepared.items():
            for col_tag in ("name", "sub", "desc", "aura"):
                slot = finfo[col_tag]
                if slot and slot["key"] not in key_to_es:
                    mkey = prot_to_key.get(slot["prot"])
                    if mkey and mkey in raw_res:
                        key_to_es[slot["key"]] = raw_res[mkey]

        with conn.cursor() as cur:
            for spell_id, n_en, s_en, d_en, a_en in rows:
                finfo = prepared[spell_id]
                all_errs: List[str] = []

                n_slot = finfo["name"]
                final_name, n_errs = _process_field(
                    n_en, n_slot["key"] if n_slot else None, key_to_es, n_slot["map"] if n_slot else {}, glossary, False
                )
                all_errs.extend(n_errs)

                s_slot = finfo["sub"]
                final_sub, s_errs = _process_field(
                    s_en, s_slot["key"] if s_slot else None, key_to_es, s_slot["map"] if s_slot else {}, glossary, False
                )
                all_errs.extend(s_errs)

                d_slot = finfo["desc"]
                final_desc, d_errs = _process_field(
                    d_en, d_slot["key"] if d_slot else None, key_to_es, d_slot["map"] if d_slot else {}, glossary, True
                )
                all_errs.extend(d_errs)

                a_slot = finfo["aura"]
                final_aura, a_errs = _process_field(
                    a_en, a_slot["key"] if a_slot else None, key_to_es, a_slot["map"] if a_slot else {}, glossary, True
                )
                all_errs.extend(a_errs)

                if all_errs:
                    logger.warning(
                        "dbc_validation_error | spell_id=%d | reasons=%s",
                        spell_id,
                        "; ".join(all_errs),
                    )
                    cur.execute(
                        "UPDATE `coa_spell_dbc_locale_cache` SET `status` = 'error' WHERE `ID` = %s",
                        (spell_id,),
                    )
                else:
                    if d_en and "\r\n" in d_en and final_desc:
                        final_desc = final_desc.replace("\n", "\r\n")
                    if a_en and "\r\n" in a_en and final_aura:
                        final_aura = final_aura.replace("\n", "\r\n")

                    cur.execute(
                        """
                        UPDATE `coa_spell_dbc_locale_cache`
                        SET `name_es` = %s,
                            `subtext_es` = %s,
                            `desc_es` = %s,
                            `aura_es` = %s,
                            `status` = 'translated'
                        WHERE `ID` = %s
                        """,
                        (final_name, final_sub, final_desc, final_aura, spell_id),
                    )

        conn.commit()
        processed += len(rows)
        logger.info("dbc_batch_committed | processed_so_far=%d", processed)

    return processed


def apply_dbc_to_live(conn, only_reviewed: bool = False) -> int:
    statuses = ("reviewed",) if only_reviewed else ("translated", "reviewed")
    placeholders = ", ".join(["%s"] * len(statuses))
    applied = 0

    with conn.cursor() as cur:
        cur.execute(
            f"""
            SELECT `ID`, `name_es`, `subtext_es`, `desc_es`, `aura_es`
            FROM `coa_spell_dbc_locale_cache`
            WHERE `status` IN ({placeholders})
            """,
            statuses,
        )
        rows = cur.fetchall()
        for spell_id, name_es, sub_es, desc_es, aura_es in rows:
            cur.execute(
                """
                UPDATE `spell_dbc`
                SET
                    `Name_Lang_esES` = COALESCE(%s, `Name_Lang_esES`),
                    `NameSubtext_Lang_esES` = COALESCE(%s, `NameSubtext_Lang_esES`),
                    `Description_Lang_esES` = COALESCE(%s, `Description_Lang_esES`),
                    `AuraDescription_Lang_esES` = COALESCE(%s, `AuraDescription_Lang_esES`)
                WHERE `ID` = %s
                """,
                (name_es, sub_es, desc_es, aura_es, spell_id),
            )
            applied += 1

    conn.commit()
    logger.info(
        "apply_dbc_to_live_done | only_reviewed=%s | applied=%d",
        only_reviewed,
        applied,
    )
    return applied


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Sincroniza y traduce spell_dbc (esES) para Conquest of Azeroth."
    )
    parser.add_argument(
        "--max-rows",
        type=int,
        default=DEFAULT_MAX_ROWS,
        help="Máximo de filas pendientes a traducir (0 = sin límite, defecto: 100).",
    )
    parser.add_argument(
        "--batch-size",
        type=int,
        default=BATCH_SIZE,
        help=f"Tamaño de lote por petición a Ollama (defecto: {BATCH_SIZE}).",
    )
    parser.add_argument(
        "--no-sync",
        action="store_true",
        help="Omite sync_dbc_cache y procesa directamente lo pendiente en caché.",
    )
    parser.add_argument(
        "--apply",
        action="store_true",
        help="Vuelca las traducciones de la caché a la tabla spell_dbc.",
    )
    parser.add_argument(
        "--only-reviewed",
        action="store_true",
        help="Con --apply, vuelca únicamente filas con status='reviewed'.",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    if args.only_reviewed and not args.apply:
        raise SystemExit("Error: --only-reviewed requiere especificar también --apply.")

    max_rows = None if args.max_rows <= 0 else args.max_rows
    db_config = get_db_config()

    conn = pymysql.connect(**db_config)
    try:
        if not args.no_sync:
            sync_dbc_cache(conn)
        translate_dbc_pending(conn, max_rows=max_rows, batch_size=args.batch_size)
        if args.apply:
            apply_dbc_to_live(conn, only_reviewed=args.only_reviewed)
    finally:
        conn.close()


if __name__ == "__main__":
    main()
