🛠️ **COA Translation Progress (`quest_template` / `quest_offer_reward`)**

📊 **Quest Summary**
* **112 quests with content** translated in total (`111` in the **780–900** range + `4641`).
* **122 IDs** covered in total (`780–900` + `4641`), of which **10** are completely empty `<UNUSED>` entries (`796–803`, `839`, `859`) and require no translation.
* Tone adapted into English, with escaped formatting ready to run in HeidiSQL (`F9`).

📁 **Files (10 files · 139,666 bytes)**
* **Queries and templates:** `BUSQUEDA_ TITULO.sql`, `INFO_ mision.sql`, `PLANTILLA_1mision.sql`, `PLANTILLA_n_misiones.sql`, `PLANTILLA_rango_misiones.sql`
* **Control and export:** `Traducidas.sql`, `PRUEBA.csv`
* **Load scripts (`UPDATE`):** `UPDATE_1mision.sql`, `UPDATE_n_misiones.sql`, `UPDATE_n_misiones_2.sql`

🔄 **Post-Execution on Server / Client**
1. Run the corresponding `.sql` file in HeidiSQL (`F9`).
2. Reload the tables in the `worldserver` console: `reload quest_template` and `reload quest_offer_reward`.
3. Delete the client's `Cache` folder to remove cached text.
------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------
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
