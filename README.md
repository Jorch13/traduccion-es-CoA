# Traducción al español de CoA

Herramientas para traducir al español de España (`esES`) textos de misiones de World of Warcraft. El proyecto utiliza un modelo local mediante [Ollama](https://ollama.com/), conserva las variables y etiquetas propias de WoW y genera sentencias SQL para las tablas de localización.

La traducción se realiza de forma local. **Los scripts no se conectan ni modifican la base de datos del juego.** El SQL generado debe revisarse y aplicarse manualmente en un entorno de desarrollo compatible.

## Estado actual

El flujo principal está operativo y cuenta con datos y herramientas para traducir, validar y auditar las misiones disponibles:

- Pipeline de traducción mediante Ollama.
- Caché local de traducciones reutilizable.
- Validación estructural de los SQL generados.
- Control de cobertura frente a los textos originales.
- Glosario de terminología canonical.
- Pruebas unitarias básicas del validador.

Según el último reporte generado:

- **1.927 campos fuente** detectados.
- **1.927 campos traducidos** presentes en los SQL de salida.
- **Cobertura del 100 %**.
- Existen 6 errores pendientes y 46 avisos terminológicos registrados en el reporte.

La cobertura indica presencia de traducciones, no que todas estén aprobadas lingüísticamente. Los resultados deben revisarse antes de usarse en una base de datos real.

## Qué incluye

### Scripts

- **`traducir_json.py`**: lee los bloques SQL incluidos en un archivo JSON, traduce los textos de `quest_template_locale` y `quest_offer_reward_locale`, valida el resultado y guarda las traducciones en caché.
- **`validar_traduccion.py`**: compara originales y traducciones y comprueba placeholders, variables y comandos de WoW, etiquetas HTML, UTF-8, claves duplicadas o faltantes y cobertura.
- **`auditar_traduccion.py`**: busca problemas sospechosos en la caché y en un SQL concreto. Con `--limpiar` elimina las entradas problemáticas y conserva una copia de seguridad.
- **`poblar_cache_desde_sql.py`**: incorpora traducciones revisadas de SQL existentes a la caché y registra diferencias entre caché y SQL.

### Datos y salida

- **`data/`**: JSON originales, caché de traducciones, copia de seguridad, glosario y registro de revisión.
- **`data/glosario_esES.json`**: términos canónicos y variantes terminológicas que deben evitarse.
- **`output/`**: ejemplos de SQL generado y `reporte_cobertura.json`.
- **`sql/`**: consultas y plantillas para localizar, comparar y preparar datos de misiones.
- **`archive/`**: scripts SQL anteriores conservados únicamente como referencia.
- **`tests/`**: pruebas unitarias del validador.

## Requisitos

- Python 3.9 o posterior.
- Ollama instalado.
- Modelo local `qwen2.5:7b`.
- Dependencia Python `requests`.

Instala la dependencia y descarga el modelo:

```bash
python -m pip install requests
ollama pull qwen2.5:7b
```

Por defecto, el traductor usa `http://localhost:11434` y puede intentar iniciar el servidor de Ollama si no está disponible.

## Traducir misiones

Actualmente, `traducir_json.py` tiene como valores predeterminados:

- Entrada: `201-300.json`.
- Caché: `data/cache_traduccion_es.json`.
- SQL de salida: `locale_misiones201-300_esES.sql`.

Los archivos originales están dentro de `data/`. Antes de ejecutar el script desde la raíz del repositorio:

```bash
cp data/201-300.json ./201-300.json
python traducir_json.py
```

Para trabajar con otro rango, modifica las constantes `INPUT_JSON`, `OUTPUT_SQL`, `PARTIAL_SQL` y `CACHE_FILE` al inicio del script.

La entrada debe ser un JSON con una lista `rows`. Cada fila puede contener un bloque SQL en `bloque_locale_sql`. El script procesa las sentencias compatibles con:

- `quest_template_locale`.
- `quest_offer_reward_locale`.

Durante la ejecución genera:

- `locale_misiones201-300_esES.sql`: SQL completo con las traducciones.
- Un archivo SQL parcial mientras procesa los bloques.
- `data/cache_traduccion_es.json`: caché reutilizable.

Cuando una traducción no supera las comprobaciones, el texto original se conserva y se muestra una advertencia en consola.

## Poblar la caché desde SQL revisado

El script `poblar_cache_desde_sql.py` carga los SQL indicados en `SQL_FILES`, relaciona sus traducciones con los originales y actualiza la caché:

```bash
python poblar_cache_desde_sql.py
```

Antes de modificar la caché crea automáticamente una copia en `data/cache_traduccion_es.bak.json` y escribe las diferencias encontradas en `data/revisar_traduccion.log`.

## Auditar traducciones

Para revisar la caché actual:

```bash
python auditar_traduccion.py
```

Para eliminar entradas sospechosas:

```bash
python auditar_traduccion.py --limpiar
```

La opción `--limpiar` crea una copia con nombre `.bak.json` antes de eliminar entradas problemáticas.

Esta auditoría es una ayuda técnica y no sustituye la revisión lingüística.

## Validar originales y resultados

Desde la raíz del repositorio:

```bash
python validar_traduccion.py
```

El validador devuelve un código distinto de cero si encuentra errores estructurales o de integridad. Los avisos terminológicos no impiden la ejecución, pero deben revisarse.

Para guardar el reporte de cobertura y las incidencias:

```bash
python validar_traduccion.py --report output/reporte_cobertura.json
```

Ejecuta las pruebas unitarias con:

```bash
python -m unittest discover -s tests -v
```

Las pruebas cubren actualmente placeholders, etiquetas, análisis de literales SQL, traducciones ausentes y cobertura completa.

## Incidencias conocidas

El último reporte de validación disponible contiene:

- 5 textos que coinciden con su original y podrían no estar traducidos.
- 1 texto cuyo conjunto de placeholders no coincide con el original.
- 46 avisos terminológicos, principalmente por variantes de nombres de zonas o nombres propios.

Los archivos afectados y los campos implicados están registrados en `output/reporte_cobertura.json`.

Al añadir o corregir traducciones:

1. Actualiza el glosario si se acepta una forma canónica nueva.
2. Ejecuta el validador.
3. Ejecuta las pruebas unitarias.
4. Revisa los avisos lingüísticos y técnicos.

## Aplicar el SQL

El SQL generado contiene datos para las tablas de localización. No se aplica automáticamente.

Antes de usarlo:

- Comprueba que corresponde a la versión y al esquema de tu base de datos.
- Haz una revisión completa de títulos, objetivos, detalles y recompensas.
- Comprueba variables como `$N`, `$B`, `$g` y `$G`, además de etiquetas HTML y comandos visibles de WoW.
- Conserva una copia de seguridad.
- Prueba primero en una copia o entorno de desarrollo.

No ejecutes scripts de `archive/` sin verificar previamente su propósito y sus consultas.

## Prueba manual en el cliente

La validación local no instala ni ejecuta World of Warcraft. Después de aplicar una copia revisada del SQL en una base de desarrollo compatible:

- Comprueba títulos y objetivos de varias misiones.
- Comprueba textos de detalles y recompensas.
- Prueba variables como `$N` y `$B`.
- Revisa etiquetas, saltos de línea y caracteres acentuados.
- Usa solo bases de datos de desarrollo o respaldo; nunca una base de datos de producción para la comprobación inicial.
