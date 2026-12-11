# Traducción al español de CoA

Herramientas para traducir al español de España (`esES`) textos de misiones de World of Warcraft. El traductor usa un modelo local mediante [Ollama](https://ollama.com/), conserva las variables de formato de WoW y genera sentencias SQL para las tablas de localización. No se conecta ni modifica la base de datos del juego.

## Qué incluye

- **`traducir_json.py`**: lee bloques SQL incluidos en un JSON, traduce los textos de `quest_template_locale` y `quest_offer_reward_locale`, valida el resultado y guarda las traducciones en caché.
- **`auditar_traduccion.py`**: detecta posibles problemas en la caché y en el SQL, como variables alteradas, marcadores sin traducir o texto sospechoso.
- **`validar_traduccion.py`**: compara cada campo traducido con los SQL originales, revisa placeholders, comandos/etiquetas, codificación, claves duplicadas o faltantes y calcula cobertura.

- **`tests/`**: pruebas automatizadas del validador.
- **`data/glosario_esES.json`**: términos canónicos y variantes que conviene corregir.
- **`validar_traduccion.py`**: compara cada campo traducido con los SQL originales, revisa placeholders, comandos/etiquetas, codificación, claves duplicadas o faltantes y calcula cobertura.
- **`tests/`**: pruebas automatizadas del validador.
- **`data/glosario_esES.json`**: términos canónicos y variantes que conviene corregir.
- **`data/`**: entradas JSON y archivos de caché de referencia.
- **`output/`**: ejemplos de SQL generado.
- **`sql/`**: consultas y plantillas de apoyo para buscar y preparar información de misiones.
- **`archive/`**: scripts SQL anteriores conservados como referencia.

## Requisitos

- Python 3.9 o posterior.
- [Ollama](https://ollama.com/) instalado y el modelo `qwen2.5:7b` disponible localmente.
- La dependencia Python `requests`.

Instala la dependencia y descarga el modelo:

```bash
python -m pip install requests
ollama pull qwen2.5:7b
```

El script utiliza por defecto `http://localhost:11434` y puede intentar iniciar el servidor de Ollama si no está activo.

## Traducir un archivo

`traducir_json.py` busca `101-200.json` en el directorio desde el que se ejecuta. El archivo de referencia está en `data/`, así que, desde la raíz del repositorio, cópialo antes de ejecutar:

```bash
cp data/101-200.json ./101-200.json
python traducir_json.py
```

La entrada debe ser un JSON con una lista `rows`; cada fila puede contener un bloque SQL en `bloque_locale_sql`. El script procesa los bloques compatibles con las tablas de localización de misiones.

Al finalizar, genera en el directorio actual:

- `locale_misiones101-200_esES.sql`: SQL con las traducciones.
- `cache_traduccion_es.json`: caché reutilizable para evitar traducir de nuevo textos ya procesados.

Mientras trabaja también escribe un archivo SQL parcial. Si una traducción no supera las comprobaciones, se conserva el texto original y se muestra un aviso en consola. Revisa las traducciones y el SQL antes de usarlos.

## Auditar las traducciones

Desde el mismo directorio que contiene la caché y el SQL generado:

```bash
python auditar_traduccion.py
```

Para eliminar de la caché las entradas marcadas como sospechosas, usa:

```bash
python auditar_traduccion.py --limpiar
```

Esta opción crea primero una copia `cache_traduccion_es.bak.json`. La auditoría informa de hallazgos; no sustituye la revisión lingüística y técnica.

Para validar todos los originales y traducciones del repositorio desde su raíz:

```bash
python validar_traduccion.py
```

La validación devuelve un código distinto de cero si hay errores estructurales o de integridad; las inconsistencias del glosario se muestran como avisos. Para guardar el resumen de cobertura y los hallazgos en JSON:

```bash
python validar_traduccion.py --report cobertura.json
```

Ejecuta las pruebas locales antes de entregar cambios:

```bash
python -m unittest discover -s tests -v
```

Al añadir traducciones, actualiza el glosario si se acuerda una forma canónica nueva y revisa los avisos terminológicos.

## Aplicar el SQL

El SQL generado contiene datos para las tablas de localización; no se ejecuta automáticamente. Comprueba que corresponde a la versión y al esquema de tu base de datos, revisa los cambios y prueba primero con una copia de seguridad o un entorno de desarrollo. No ejecutes scripts de `archive/` sin verificar antes su propósito y sus consultas.

## Prueba en el juego/mod

La validación local no instala ni ejecuta World of Warcraft ni el mod. Antes de entregar una versión, aplica el SQL en una base de datos de desarrollo compatible y haz una prueba manual dentro del cliente: comprueba títulos, objetivos, textos de misión y recompensas; revisa variables como `$N` y `$B`, etiquetas/comandos visibles y caracteres acentuados; y prueba varias misiones de cada bloque. Nunca uses una base de datos de producción para esta comprobación.

## Notas

- El modelo se ejecuta localmente a través de Ollama; la traducción requiere que el servicio esté disponible en el equipo.
- El modelo y las reglas de traducción están definidos en `traducir_json.py` (`OLLAMA_MODEL`, glosario y validaciones).
- Los nombres y las rutas de entrada y salida también están definidos en ese script; si trabajas con otro archivo, ajusta `INPUT_JSON` antes de ejecutarlo.
