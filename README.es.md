# Esteria Bug Report 2.2.0

Addon de reportes de errores para EsteriaWoW y clientes compatibles con World of Warcraft 3.3.5a.

## Instalación

1. Copia la carpeta `EsteriaBugReport` dentro de `Interface/AddOns/`.
2. Comprueba que `EsteriaBugReport.toc`, `Bindings.xml` y todos los archivos `.lua` están directamente dentro de esa carpeta.
3. Reinicia el cliente o ejecuta `/reload`.
4. Abre la ventana con `/bug`, `/ebr`, `/bugreport`, el botón del minimapa o asignando un atajo en **Teclado -> Esteria Bug Report**.

## Uso

- **Nuevo reporte:** selecciona categoría, frecuencia, plantilla y, si quieres, idioma; completa título, descripción, resultado esperado y pasos (puedes moverte entre campos con `Tab` / `Shift+Tab`).
- **Generar vista previa:** valida los campos principales y genera el Markdown en el idioma activo.
- **Seleccionar texto:** selecciona el reporte para copiarlo con `Ctrl+C` y pegarlo en Discord.
- **Guardar borrador:** guarda el formulario, el contexto capturado y el texto generado en las variables guardadas del cliente.
- **Borradores:** permite buscar, cargar, duplicar o eliminar los reportes guardados.
- `/bug <título>` abre el formulario con el título ya rellenado.
- `/bug history` (o `/bug historial`) abre directamente el historial.
- `/bug new` (o `/bug nuevo`) inicia un reporte vacío.
- `/bug minimap` (o `/bug minimapa`) muestra u oculta el botón del minimapa.
- `/buglang es | en | ru` cambia el idioma de la interfaz y del reporte al instante.

## Idiomas

- Incluye **Español (`esES`)**, **Inglés (`enUS`)** y **Ruso (`ruRU`)**.
- Detecta automáticamente el idioma del cliente mediante `GetLocale()` la primera vez (con respaldo a `enUS` en otros idiomas) y guarda tu elección en `EsteriaBugDB.locale`.
- Para que los textos en ruso se muestren sin caracteres faltantes en clientes no cirílicos, usa una fuente compatible con cirílico.

## Datos automáticos

El addon añade personaje, nivel, raza, clase (con token independiente del idioma), reino, zona, coordenadas disponibles, objetivo/NPC seleccionado (incluyendo Entry ID), resumen de addons activos, versión/build del cliente, resolución/modo ventana, `farclip`, latencia y FPS. La versión del launcher y cualquier detalle gráfico adicional siguen siendo campos manuales porque el cliente WoW 3.3.5a no ofrece una API estándar para leer esos datos desde un launcher externo.

## Compatibilidad y límites

- TOC `30300` (cliente WotLK 3.3.5a).
- No requiere librerías externas ni cambios en AzerothCore.
- Conserva `EsteriaBugDB` y migra automáticamente los borradores antiguos de la v1.
- El addon no puede escribir directamente en el portapapeles mediante la API estándar de WoW 3.3.5a: el botón **Seleccionar texto** lo deja resaltado para que el usuario pulse `Ctrl+C`.

## Archivos

- `EsteriaBugReport.toc`: manifiesto del addon y orden de carga de los módulos.
- `Bindings.xml`: atajos de teclado opcionales (cargado automáticamente por el cliente).
- `Locales.lua`: diccionarios (`esES`, `enUS`, `ruRU`), categorías, frecuencias y plantillas.
- `Core.lua`: inicialización de `SavedVariables`, migración v1→v2, localización y utilidades.
- `Environment.lua`: captura de contexto con caché (zona/coordenadas, NPC objetivo, addons activos, cliente/vídeo/red).
- `Report.lua`: generación del reporte en Markdown y límite de tamaño para borradores.
- `Widgets.lua`: componentes UI reutilizables, tooltips, desplegables y navegación con `Tab`.
- `UI.lua`: ventana principal, formulario, vista previa editable, historial con buscador y diálogos de confirmación.
- `Minimap.lua`: botón arrastrable del minimapa.
- `Commands.lua`: comandos slash unificados (`/bug`, `/ebr`, `/bugreport`, `/buglang`).