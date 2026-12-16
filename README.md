<div align="center">

# Traducción al español de CoA

**Herramientas y recursos para localizar contenido de World of Warcraft al español de España (`esES`).**

[![Python 3.10+](https://img.shields.io/badge/Python-3.10%2B-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![Ollama](https://img.shields.io/badge/LLM-Ollama-black?logo=ollama&logoColor=white)](https://ollama.com/)
[![Locale](https://img.shields.io/badge/locale-esES-orange)](https://github.com/Jorch13/traduccion-es-CoA)
[![Issues](https://img.shields.io/badge/soporte-GitHub%20Issues-blue?logo=github)](https://github.com/Jorch13/traduccion-es-CoA/issues)

[Características](#-características) · [Instalación](#-instalación) · [Uso](#-uso) · [Contribuir](#-contribuir) · [Licencia](#-licencia)

</div>

> [!IMPORTANT]
> El flujo de traducción de misiones genera archivos SQL locales; **no los aplica automáticamente a una base de datos**. Revisa el contenido y pruébalo en un entorno de desarrollo antes de usarlo. Los scripts opcionales de habilidades sí se conectan a una base de datos: consulta [Integración opcional de habilidades](#integración-opcional-de-habilidades) antes de ejecutarlos.

## 📖 Índice

- [Descripción](#descripción)
- [Características](#-características)
- [Requisitos](#requisitos)
- [Instalación](#-instalación)
- [Uso](#-uso)
  - [Traducir un rango de misiones](#traducir-un-rango-de-misiones)
  - [Validar el SQL traducido](#validar-el-sql-traducido)
  - [Revisar hallazgos](#revisar-hallazgos)
  - [Auditar la caché](#auditar-la-caché)
  - [Integración opcional de habilidades](#integración-opcional-de-habilidades)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Contribuir](#-contribuir)
- [Licencia](#-licencia)
- [Ayuda y contacto](#-ayuda-y-contacto)

## Descripción

Este repositorio reúne datos, glosarios y utilidades para traducir y revisar textos de misiones de **World of Warcraft**. El traductor de misiones usa un modelo local servido por [Ollama](https://ollama.com/), reutiliza una caché para evitar trabajo repetido y prepara sentencias SQL para las tablas de localización.

El proyecto también incluye herramientas de validación, auditoría y revisión de traducciones. La meta es mantener un español de España coherente y preservar variables, etiquetas y formatos especiales del juego.

## ✨ Características

| | Funcionalidad | Beneficio |
|---|---|---|
| 🌍 | Traducción de títulos, objetivos, detalles y recompensas | Genera localizaciones `esES` desde los datos de origen. |
| ⚡ | Caché de traducciones | Reutiliza resultados entre ejecuciones. |
| 🛡️ | Protección de variables y etiquetas | Ayuda a conservar marcadores de WoW, comandos y etiquetas HTML. |
| 📊 | Validación de cobertura e integridad | Detecta campos ausentes, duplicados, texto sin traducir y cambios en marcadores. |
| 📚 | Glosario terminológico | Señala variantes que conviene revisar para mantener la coherencia. |
| 🔎 | Auditoría y filtros de hallazgos | Facilita encontrar problemas concretos en los reportes y la caché. |
| 🧙 | Herramientas opcionales para habilidades | Incluye scripts de traducción con integración a una base de datos MySQL compatible. |

## Requisitos

- Python **3.10 o posterior**.
- [Ollama](https://ollama.com/download) y el modelo `qwen2.5:7b` para traducir.
- Paquete `requests` para el traductor de misiones.
- Para los scripts opcionales de habilidades: paquete `PyMySQL` y una base de datos compatible configurada en el código.

La validación, auditoría y pruebas usan la biblioteca estándar de Python y no necesitan Ollama.

## 🚀 Instalación

1. Clona el repositorio y crea un entorno virtual:

   ```bash
   git clone https://github.com/Jorch13/traduccion-es-CoA.git
   cd traduccion-es-CoA
   python -m venv .venv
   ```

2. Activa el entorno virtual:

   ```bash
   # Linux o macOS
   source .venv/bin/activate

   # Windows PowerShell
   .venv\Scripts\Activate.ps1
   ```

3. Instala la dependencia del traductor de misiones:

   ```bash
   python -m pip install requests
   ```

4. Instala Ollama siguiendo su [guía oficial](https://ollama.com/download) y descarga el modelo:

   ```bash
   ollama pull qwen2.5:7b
   ```

El traductor espera Ollama en `http://localhost:11434`. Si Ollama no está iniciado, el script intenta arrancar `ollama serve`; también puedes iniciarlo manualmente en otra terminal.

> [!NOTE]
> Si solo vas a validar, auditar o ejecutar las pruebas, basta con Python. No necesitas instalar `requests`, Ollama ni el modelo.

## 🧭 Uso

Ejecuta los comandos desde la raíz del repositorio y con el entorno virtual activado cuando uses el traductor.

### Traducir un rango de misiones

El script usa por defecto `data/701-800.json` como entrada y escribe `locale_misiones701-800_esES.sql` y un archivo parcial en la raíz. Para iniciar la traducción:

```bash
python traducir_json.py
```

Para procesar otro rango, cambia las constantes `INPUT_JSON`, `OUTPUT_SQL`, `PARTIAL_SQL` y, si corresponde, `CACHE_FILE` al comienzo de [`traducir_json.py`](traducir_json.py). La entrada JSON debe incluir una lista `rows`; cada fila traducible puede contener un bloque en `bloque_locale_sql`.

El script guarda la caché durante el proceso. Al finalizar correctamente elimina el archivo SQL parcial y conserva el resultado final. Revisa lingüísticamente el SQL generado antes de usarlo.

### Validar el SQL traducido

El validador compara los JSON de `data/` con los archivos SQL de `output/`. Copia primero el resultado que quieras comprobar a ese directorio:

```bash
cp locale_misiones701-800_esES.sql output/
python validar_traduccion.py --report output/reporte_cobertura-local.json
```

También puedes indicar otras rutas:

```bash
python validar_traduccion.py \
  --sources data \
  --outputs output \
  --glossary data/glosario_esES.json \
  --report output/reporte_cobertura-local.json
```

El resumen muestra la cobertura y los hallazgos. El proceso termina con código `1` si encuentra errores, `2` si no puede procesar los datos y `0` si no encuentra errores. Los avisos terminológicos deben revisarse, aunque por sí solos no hacen fallar la validación.

### Revisar hallazgos

Una vez generado un reporte JSON, puedes resumirlo o filtrar sus incidencias:

```bash
# Resumen general
python revisar_hallazgos.py \
  --reporte output/reporte_cobertura-local.json \
  --resumen

# Errores de marcadores, sin límite de resultados
python revisar_hallazgos.py \
  --reporte output/reporte_cobertura-local.json \
  --severidad error \
  --codigo placeholder \
  --limite 0

# Mostrar solo los IDs únicos de misiones con campos sin traducir
python revisar_hallazgos.py \
  --reporte output/reporte_cobertura-local.json \
  --severidad error \
  --codigo untranslated \
  --ids
```

Entre los filtros disponibles están `--severidad` (`error` o `warning`), `--codigo`, `--archivo`, `--limite` y `--ids`. Consulta todas las opciones con:

```bash
python revisar_hallazgos.py --help
```

### Auditar la caché

El auditor revisa entradas sospechosas de la caché y un archivo SQL definido mediante constantes en el script:

```bash
python auditar_traduccion.py
```

Para eliminar de la caché las entradas señaladas, crea primero una copia de seguridad `.bak.json` y luego modifica la caché:

```bash
python auditar_traduccion.py --limpiar
```

Revisa el informe antes de limpiar datos. Para auditar la caché y generar un reporte Markdown, también está disponible `auditar_cache.py`; sus rutas y filtros se consultan con `python auditar_cache.py --help`.

### Integración opcional de habilidades

`CoA_Habilidades/traducir_spells.py` y `CoA_Habilidades/traducir_spells_dbc.py` son herramientas separadas del flujo de misiones. Necesitan `PyMySQL`, Ollama y acceso a una base de datos compatible. Sus parámetros de conexión están definidos actualmente dentro de los scripts.

> [!CAUTION]
> **No ejecutes estos scripts sin revisar y actualizar primero la configuración de la base de datos.** Comprueba el host, puerto, usuario, contraseña, esquema y las operaciones SQL; no publiques credenciales ni las guardes en commits. Haz una copia de seguridad y prueba en una base de datos desechable o de desarrollo. La configuración de conexión no está externalizada mediante variables de entorno.

### Ejecutar las pruebas

Desde la raíz del repositorio:

```bash
python -m unittest discover -s tests -v
```

## 🗂️ Estructura del proyecto

| Ruta | Contenido |
|---|---|
| [`data/`](data/) | JSON de origen, caché de traducciones y glosario `esES`. |
| [`output/`](output/) | SQL de localización y reportes existentes. |
| [`sql/`](sql/) | Consultas y plantillas SQL de apoyo. |
| [`CoA_Habilidades/`](CoA_Habilidades/) | Scripts y glosarios de traducción de habilidades. |
| [`tests/`](tests/) | Pruebas unitarias del validador. |
| [`archive/`](archive/) | SQL antiguo conservado como referencia; no lo ejecutes sin revisarlo. |
| [`traducir_json.py`](traducir_json.py) | Traduce bloques SQL de misiones mediante Ollama. |
| [`validar_traduccion.py`](validar_traduccion.py) | Valida cobertura, formato y coherencia de las traducciones. |
| [`revisar_hallazgos.py`](revisar_hallazgos.py) | Resume y filtra hallazgos de un reporte JSON. |
| [`auditar_traduccion.py`](auditar_traduccion.py) | Audita la caché y un SQL seleccionado en el script. |
| [`poblar_cache_desde_sql.py`](poblar_cache_desde_sql.py) | Importa a la caché traducciones de SQL revisados; verifica las rutas configuradas antes de usarlo. |

## 🤝 Contribuir

¡Las contribuciones son bienvenidas! Para proponer un cambio:

1. Abre un [issue](https://github.com/Jorch13/traduccion-es-CoA/issues) para describir errores o discutir cambios importantes.
2. Crea una rama a partir de `main` y mantén el cambio enfocado.
3. Sigue el estilo existente y evita incluir credenciales, archivos temporales o cambios de traducción no relacionados.
4. Ejecuta las pruebas y las validaciones pertinentes:

   ```bash
   python -m unittest discover -s tests -v
   python validar_traduccion.py
   ```

   La validación puede informar errores si faltan traducciones en el checkout; comprueba que el resultado corresponda a los archivos que modificaste.

5. Si el cambio afecta a traducciones, revisa el español, la terminología y la conservación de variables de WoW, etiquetas y formato.
6. Abre un pull request hacia `main` con el propósito del cambio, un resumen de lo probado y cualquier impacto en los datos o SQL.

No hay una guía de contribución independiente en el repositorio. Si cambia el comportamiento de un comando o formato de datos, actualiza también esta documentación.

## 📄 Licencia

Este repositorio **no incluye actualmente un archivo de licencia**. Por tanto, no hay términos de licencia de código abierto especificados en el proyecto; no asumas que el contenido puede reutilizarse, distribuirse o modificarse libremente. Si deseas reutilizarlo, solicita autorización al mantenedor o consulta al titular de los derechos. Para aclarar los términos de uso, el proyecto debería incorporar un archivo `LICENSE`.

## 💬 Ayuda y contacto

- 🐛 [Informar de un problema o solicitar una mejora](https://github.com/Jorch13/traduccion-es-CoA/issues).
- 👤 [Perfil del mantenedor: Jorch13](https://github.com/Jorch13).
- 📦 [Repositorio en GitHub](https://github.com/Jorch13/traduccion-es-CoA).

<div align="center">

**¿Te resulta útil?** Comparte errores, sugerencias o mejoras mediante un issue o un pull request.

</div>
