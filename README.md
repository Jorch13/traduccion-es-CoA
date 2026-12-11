# Traducción al español de CoA

Herramientas para traducir al español de España (`esES`) textos de misiones de **World of Warcraft**. El proyecto usa un modelo local de [Ollama](https://ollama.com/), conserva variables y etiquetas del juego y prepara SQL para las tablas de localización.

La traducción y validación se ejecutan localmente. **Los scripts no se conectan ni modifican la base de datos del juego.** Revisa los textos y el SQL antes de aplicarlos, y prueba siempre en un entorno de desarrollo.

## Funcionalidades

- Traducción de títulos, objetivos, detalles y textos de recompensa.
- Caché local reutilizable para evitar traducir de nuevo textos ya procesados.
- Conservación y validación de variables de WoW, etiquetas HTML y comandos de formato.
- Comprobación de cobertura, campos faltantes o duplicados y consistencia terminológica mediante un glosario.
- Herramientas para auditar traducciones y recuperar traducciones revisadas desde SQL.
- Script para listar, agrupar y filtrar los errores/avisos (y que además te deja extraer directamente las misiones afectadas o ver qué códigos de error quedan) para automatizar la escritura de bloques al revisar o atacar fallos.

## Requisitos

- Python 3.10 o posterior.
- [Ollama](https://ollama.com/download) y el modelo `qwen2.5:7b` para traducir.
- El paquete Python `requests` (el resto de dependencias de Python son de la biblioteca estándar).

## Instalación

Clona el repositorio y prepara el entorno:

```bash
git clone https://github.com/Jorch13/traduccion-es-CoA.git
cd traduccion-es-CoA
python -m venv .venv
```

Activa el entorno virtual y luego instala la dependencia:

```bash
# Linux o macOS
source .venv/bin/activate

# Windows PowerShell: .venv\Scripts\Activate.ps1
python -m pip install requests
```

Instala Ollama si aún no está disponible y descarga el modelo:

```bash
ollama pull qwen2.5:7b
```

El traductor usa `http://localhost:11434`. Si el servicio no está iniciado, intenta ejecutar `ollama serve` automáticamente.

## Uso

### Traducir un rango de misiones

Desde la raíz del repositorio:
```bash
python traducir_json.py
```

Para indicar el fichero a traducir y los ficheros de salida en **traducir_json.py**
```python
INPUT_JSON = Path("./data/701-800.json")
OUTPUT_SQL = Path("locale_misiones701-800_esES.sql")
PARTIAL_SQL = Path("locale_misiones701-800_esES_parcial.sql")
CACHE_FILE = Path("./data/cache_traduccion_es.json")
```

La entrada debe contener una lista `rows`; cada fila puede incluir un bloque SQL en `bloque_locale_sql`. El script procesa sentencias de `quest_template_locale` y `quest_offer_reward_locale`. Para traducir otro rango, cambia las constantes `INPUT_JSON`, `OUTPUT_SQL` y `PARTIAL_SQL` al inicio de [`traducir_json.py`](traducir_json.py). El archivo parcial se elimina al terminar correctamente; la caché se conserva entre ejecuciones.

### Validar las traducciones

El validador compara los JSON de data/ con los archivos SQL de output/. Copia allí el SQL recién generado si quieres incluirlo en esa comprobación:

```bash
cp locale_misiones701-800_esES.sql output/
python validar_traduccion.py --report output/reporte_cobertura-local.json
```
El comando muestra la cobertura y las incidencias. Devuelve un código distinto de cero cuando encuentra errores; los avisos terminológicos deben revisarse, aunque no fallen por sí solos. El informe JSON es opcional. Para indicar otras ubicaciones, usa --sources, --outputs o --glossary; por ejemplo:

```bash
python validar_traduccion.py --sources data --outputs output --glossary data/glosario_esES.json
```
Para resumir o filtrar los resultados guardados en el reporte sin abrir el JSON a mano, usa revisar_hallazgos.py:

```bash
python -X utf8 revisar_hallazgos.py --report output/reporte_cobertura-local.json --resumen
python -X utf8 revisar_hallazgos.py --report output/reporte_cobertura-local.json --severidad error --codigo untranslated --limite 0
```

Listar todos los hallazgos de un código concreto (por ejemplo, untranslated o placeholder) o de un archivo SQL:
```bash
python -X utf8 revisar_hallazgos.py --severidad error --codigo untranslated --limite 0
python -X utf8 revisar_hallazgos.py --severidad error --codigo placeholder --limite 0
python -X utf8 revisar_hallazgos.py --severidad error --archivo output/ --limite 0
```

- Opciones principales de revisar_hallazgos.py:
| Opción | Uso |
| --- | --- |
| --reporte | Ruta al archivo JSON del reporte (por defecto output/reporte_cobertura.json). |
| --severidad | Filtra por error o warning. |
| --codigo | filtra por código de hallazgo (missing, untranslated, placeholder o terminology). |
| --archivo | filtra por subcadena en la ruta del archivo afectado. |
| --limite | número máximo de resultados a mostrar (0 muestra todos; por defecto 50). |
| --ids | muestra únicamente los IDs de misión únicos si el reporte los incluye. |
| --resumen | muestra solo el resumen general sin el desglose de hallazgos. |

### Auditar y mantener la caché

Audita la caché y el SQL de rango configurado en [`auditar_traduccion.py`](auditar_traduccion.py):

```bash
python auditar_traduccion.py
```

La opción `--limpiar` elimina de la caché las entradas que la auditoría considera sospechosas y guarda una copia de seguridad antes de modificarlas:

```bash
python auditar_traduccion.py --limpiar
```

[`poblar_cache_desde_sql.py`](poblar_cache_desde_sql.py) incorpora a la caché traducciones de una lista de SQL revisados definida en el propio script. Antes de ejecutarlo, comprueba que esa lista corresponde a los archivos que quieres importar; el script también crea una copia de seguridad.

### Ejecutar las pruebas

```bash
python -m unittest discover -s tests -v
```

## Estructura del proyecto

| Ruta | Contenido |
| --- | --- |
| [`data/`](data/) | JSON de origen, caché de traducciones, glosario y registros de revisión. |
| [`output/`](output/) | SQL de salida y reportes de cobertura existentes. |
| [`sql/`](sql/) | Consultas y plantillas SQL de apoyo. |
| [`tests/`](tests/) | Pruebas unitarias del validador. |
| [`archive/`](archive/) | SQL antiguo conservado como referencia; no lo ejecutes sin revisar su contenido. |
| [`traducir_json.py`](traducir_json.py) | Traduce bloques SQL usando Ollama. |
| [`validar_traduccion.py`](validar_traduccion.py) | Valida cobertura e integridad de las traducciones. |
| [`auditar_traduccion.py`](auditar_traduccion.py) | Busca problemas sospechosos en la caché y en un SQL. |
| [`poblar_cache_desde_sql.py`](poblar_cache_desde_sql.py) | Importa traducciones revisadas desde SQL a la caché. |
| [`revisar_hallazgos.py`](revisar_hallazgos.py) | Extraer directamente las misiones afectadas o ver qué códigos de error quedan. |

## Ayuda y contribuciones

Para reportar un problema o proponer una mejora, abre un [issue](https://github.com/Jorch13/traduccion-es-CoA/issues). El mantenedor del proyecto es [Jorch13](https://github.com/Jorch13).

Las contribuciones son bienvenidas mediante pull requests. Explica el cambio, ejecuta las pruebas y, si afecta a las traducciones, valida también la cobertura y la conservación de variables y etiquetas de WoW. No hay una guía de contribución separada en el repositorio; mantén los cambios acotados y revisa el SQL generado antes de proponerlo.

## Antes de aplicar el SQL

Los archivos SQL son resultados para tablas de localización y **no se aplican automáticamente**. Comprueba que coincidan con el esquema y la versión de tu base de datos, revisa lingüísticamente los textos y conserva una copia de seguridad. Prueba primero en una base de datos de desarrollo, nunca directamente en producción.
