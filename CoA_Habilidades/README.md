### Configura la pass de la DB en una variable de sesion
$env:DB_PASSWORD="tu_password"

### Traduce hasta 100 filas y guarda solo en caché
python traducir_spells_dbc.py

### Traduce todo lo pendiente sin límite y vuelca a spell_dbc
python traducir_spells_dbc.py --max-rows 0 --apply

### Vuelca a spell_dbc únicamente lo revisado sin traducir nada nuevo
python traducir_spells_dbc.py --no-sync --max-rows 0 --apply --only-reviewed

### Muestra las sugerencias para el glosario
```powershell
@'
import json

d = json.load(open("glossary_candidates.json", encoding="utf-8"))
for k, v in sorted(d.items(), key=lambda x: x[1].get("count", 0), reverse=True)[:120]:
    print(f"{v.get('count', 0):4d} | {k}")
'@ | python -
```

### Muestra las sugerencias que faltan por actualizar 
(en *DEFAULT_GLOSSARY*, *STOPWORDS_EN* o *glossary_es.json*)
```
@'
import json
from traducir_spells_dbc import GLOSSARY_CANDIDATES_FILE, STOPWORDS_EN, DEFAULT_GLOSSARY, load_glossary

blocked = {k.lower() for k in DEFAULT_GLOSSARY} | {k.lower() for k in load_glossary()}
stops = {w.lower() for w in STOPWORDS_EN}

d = json.loads(GLOSSARY_CANDIDATES_FILE.read_text(encoding="utf-8"))
restantes = [
    (k, v.get("count", 0))
    for k, v in d.items()
    if k.lower() not in blocked and k.lower() not in stops and k.split()[0].lower() not in stops
]

print(f"Quedan {len(restantes)} sin filtrar")
for k, c in sorted(restantes, key=lambda x: x[1], reverse=True):
    print(f"{c:4d} | {k}")
'@ | python -
```

### Actualizar glosario

```powershell
@'
import json
from pathlib import Path
from traducir_spells_dbc import (
    DEFAULT_GLOSSARY,
    GLOSSARY_CANDIDATES_FILE,
    MIN_CANDIDATE_COUNT,
    STOPWORDS_EN,
    load_glossary,
)

blocked = {k.lower() for k in DEFAULT_GLOSSARY} | {k.lower() for k in load_glossary()}
stops = {w.lower() for w in STOPWORDS_EN}

if GLOSSARY_CANDIDATES_FILE.exists():
    raw = json.loads(GLOSSARY_CANDIDATES_FILE.read_text(encoding="utf-8"))
    cleaned = {}
    for phrase, info in raw.items():
        if not isinstance(info, dict):
            continue
        p_l = phrase.lower()
        first_l = phrase.split()[0].lower() if phrase.split() else ""
        cnt = int(info.get("count", 0))
        if p_l in blocked or p_l in stops or first_l in stops or cnt < MIN_CANDIDATE_COUNT:
            continue
        cleaned[phrase] = info

    GLOSSARY_CANDIDATES_FILE.write_text(
        json.dumps(cleaned, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print(f"Antes: {len(raw)} entradas | Despues: {len(cleaned)} entradas")
'@ | python -
```
