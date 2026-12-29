# Esteria Bug Report 2.1.0

Addon de reportes de errores para EsteriaWoW y clientes compatibles con World of Warcraft 3.3.5a.

## Instalación

1. Copia la carpeta `EsteriaBugReport` dentro de `Interface/AddOns/`.
2. Comprueba que los archivos `EsteriaBugReport.toc`, `Locales.lua` y `Core.lua` están directamente dentro de esa carpeta.
3. Reinicia el cliente o ejecuta `/reload`.
4. Abre la ventana con `/ebr` o `/bugreport`.

## Uso

- **Nuevo reporte:** selecciona categoría, frecuencia y, si quieres, idioma; completa título, descripción, resultado esperado y pasos.
- **Generar vista previa:** valida los campos principales y genera el Markdown en el idioma activo.
- **Seleccionar texto:** selecciona el reporte para copiarlo con `Ctrl+C` y pegarlo en Discord.
- **Guardar borrador:** guarda el formulario, el contexto capturado y el texto generado en las variables guardadas del cliente.
- **Borradores:** permite recuperar o eliminar los reportes guardados.
- `/bug history` (o `/bug historial`) abre directamente el historial.
- `/bug new` (o `/bug nuevo`) inicia un reporte vacío.
- `/buglang es | en | ru` cambia el idioma de la interfaz y del reporte al instante.

## Idiomas

- Incluye **Español (`esES`)**, **Inglés (`enUS`)** y **Ruso (`ruRU`)**.
- Detecta automáticamente el idioma del cliente mediante `GetLocale()` la primera vez y guarda tu elección en `EsteriaBugDB.locale`.
- Para que los textos en ruso se muestren sin caracteres faltantes en clientes no cirílicos, usa una fuente compatible con cirílico.

## Datos automáticos

El addon añade personaje, nivel, raza, clase, reino, zona, coordenadas disponibles, versión/build del cliente, resolución, latencia y FPS. La versión del launcher y cualquier detalle gráfico adicional siguen siendo campos manuales porque el cliente WoW 3.3.5a no ofrece una API estándar para leer esos datos desde un launcher externo.

## Compatibilidad y límites

- TOC `30300` (cliente WotLK 3.3.5a).
- No requiere librerías externas ni cambios en AzerothCore.
- Conserva `EsteriaBugDB` y la estructura antigua de `drafts`, por lo que los reportes de la versión anterior siguen apareciendo en el historial.
- El addon no puede escribir directamente en el portapapeles mediante la API estándar de WoW 3.3.5a: el botón **Seleccionar texto** lo deja resaltado para que el usuario pulse `Ctrl+C`.

## Archivos

- `EsteriaBugReport.toc`: manifiesto del addon y orden de carga (`Locales.lua` antes que `Core.lua`).
- `Locales.lua`: diccionarios de idiomas (`esES`, `enUS`, `ruRU`) y etiquetas de categorías/frecuencias.
- `Core.lua`: interfaz, captura de contexto, generación de Markdown, selector de idioma y persistencia de borradores.
