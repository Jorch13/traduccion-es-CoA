🛠️ **Avance Traducción COA (`quest_template` / `quest_offer_reward`)**

📊 **Resumen de misiones**
* **112 misiones con contenido** traducidas en total (`111` en el rango **780–900** + la **4641**).
* **122 IDs** contemplados en total (`780–900` + `4641`), de los cuales **10** son `<UNUSED>` totalmente vacías (`796–803`, `839`, `859`) y no requieren traducción.
* Tono adaptado en español con formato escapado listo para ejecutar en HeidiSQL (`F9`).

📁 **Archivos (10 archivos · 139.666 bytes)**
* **Consultas y plantillas:** `BUSQUEDA_ TITULO.sql`, `INFO_ mision.sql`, `PLANTILLA_1mision.sql`, `PLANTILLA_n_misiones.sql`, `PLANTILLA_rango_misiones.sql`
* **Control y exportación:** `Traducidas.sql`, `PRUEBA.csv`
* **Scripts de carga (`UPDATE`):** `UPDATE_1mision.sql`, `UPDATE_n_misiones.sql`, `UPDATE_n_misiones_2.sql`

🔄 **Post-ejecución en servidor / cliente**
1. Ejecutar el `.sql` correspondiente en HeidiSQL (`F9`).
2. Recargar tablas en consola de `worldserver`: `reload quest_template` y `reload quest_offer_reward`.
3. Borrar la carpeta `Cache` del cliente para evitar textos cacheados.
