--[[
    Esteria Bug Report - Locales
    Target: World of Warcraft 3.3.5a (Interface 30300)
]] EsteriaBugReport = EsteriaBugReport or {}

EsteriaBugReport.Languages = {{
    value = "esES",
    label = "Español"
}, {
    value = "enUS",
    label = "English"
}, {
    value = "ruRU",
    label = "Русский"
}}

EsteriaBugReport.Locales = {
    esES = {
        title = "ESTERIA  |  CENTRO DE REPORTES",
        subtitle = "Ayúdanos a mejorar el reino. Describe el problema y adjunta el contexto automáticamente.",
        tabReport = "1. Nuevo reporte",
        tabPreview = "2. Vista previa",
        tabHistory = "3. Borradores",
        langLabel = "IDIOMA",
        categoryLabel = "CATEGORÍA",
        frequencyLabel = "FRECUENCIA",
        templateLabel = "PLANTILLA",
        titleLabel = "TÍTULO DEL PROBLEMA",
        happenedLabel = "QUÉ HA OCURRIDO",
        expectedLabel = "QUÉ DEBERÍA HABER OCURRIDO",
        stepsLabel = "PASOS PARA REPRODUCIRLO",
        launcherLabel = "VERSIÓN DEL LAUNCHER (OPCIONAL)",
        graphicsLabel = "AJUSTES GRÁFICOS (OPCIONAL)",
        contextLabel = "CONTEXTO QUE SE AÑADIRÁ AUTOMÁTICAMENTE",
        contextHint = "Personaje, raza, clase, reino, zona, coordenadas, objetivo/NPC, addons activos, cliente, resolución, latencia y FPS.",
        previewTitle = "VISTA PREVIA DEL REPORTE  ·  FORMATO MARKDOWN",
        previewPlaceholder = "Genera un reporte desde la pestaña «Nuevo reporte» para ver aquí el texto que podrás pegar en Discord.",
        counterFormat = "%d / 2000 caracteres",
        counterOverLimit = "  ·  Supera el límite habitual de Discord",
        historyInfo = "%d borrador(es) guardado(s)  ·  Máximo %d",
        searchLabel = "Buscar:",
        draftUntitled = "Borrador sin título",
        unknownDate = "Fecha desconocida",
        loadBtn = "Cargar",
        duplicateBtn = "Duplicar",
        deleteBtn = "Borrar",
        draftLoaded = "Borrador cargado.",
        draftDuplicated = "Borrador duplicado en el formulario.",
        draftDeleted = "Borrador eliminado.",
        draftSaved = "Borrador guardado.",
        draftEmpty = "Escribe un título o una descripción antes de guardar el borrador.",
        historyCleared = "Historial eliminado.",
        clearHistoryConfirm = "¿Seguro que quieres eliminar todos los borradores guardados?",
        confirmYes = "Sí, borrar",
        confirmNo = "Cancelar",
        needTitle = "Escribe un título antes de generar el reporte.",
        needHappened = "Describe qué ha ocurrido antes de generar el reporte.",
        previewGenerated = "Vista previa generada.",
        textSelected = "Texto seleccionado. Pulsa Ctrl+C y pégalo en Discord.",
        templateApplied = "Plantilla aplicada al formulario.",
        generateBtn = "Generar vista previa",
        saveBtn = "Guardar borrador",
        clearBtn = "Limpiar",
        backBtn = "Volver al formulario",
        selectBtn = "Seleccionar texto",
        newReportBtn = "Nuevo reporte",
        clearHistoryBtn = "Borrar historial",
        notIndicated = "No indicado",
        notIndicatedPlural = "No indicados",
        notAvailable = "No disponible",
        unknown = "Desconocido",
        unknownFem = "Desconocida",
        reportUntitled = "Reporte sin título",
        sectionDesc = "Descripción",
        fieldHappened = "Qué ha ocurrido:",
        fieldExpected = "Qué debería haber ocurrido:",
        fieldSteps = "Pasos para reproducirlo:",
        fieldFrequency = "Frecuencia:",
        sectionEnv = "Entorno",
        envCharacter = "Personaje:",
        envLevel = "nivel",
        envRaceClass = "Raza / clase:",
        envRealm = "Reino:",
        envZone = "Zona:",
        envTarget = "Objetivo:",
        envTargetPlayer = "Jugador",
        envTargetBoss = "Jefe",
        envClient = "Cliente:",
        envResolution = "Resolución:",
        envWindowed = "ventana",
        envFullscreen = "pantalla completa",
        envLatency = "Latencia:",
        envLatencyHome = "hogar",
        envLatencyWorld = "mundo",
        envFps = "FPS:",
        envAddons = "Addons activos:",
        envAddonsMore = "+%d más",
        envLauncher = "Versión del launcher:",
        envGraphics = "Ajustes gráficos adicionales:",
        langUsage = "Uso: /buglang es | en | ru",
        langChanged = "Idioma: %s",
        minimapTooltipTitle = "Esteria Bug Report",
        minimapTooltipLeft = "Clic izquierdo: Abrir / cerrar ventana",
        minimapTooltipRight = "Clic derecho: Nuevo reporte vacío",
        minimapTooltipDrag = "Arrastrar: Mover botón",
        minimapShown = "Botón del minimapa activado.",
        minimapHidden = "Botón del minimapa ocultado. Usa /bug minimap para mostrarlo.",
        bindingHeader = "Esteria Bug Report",
        bindingToggle = "Abrir / cerrar ventana de reportes",
        bindingNew = "Nuevo reporte vacío",
        tooltipGenerate = "Valida los campos y genera el reporte Markdown.",
        tooltipSave = "Guarda el formulario y el contexto actual en el historial.",
        tooltipClear = "Limpia todos los campos del formulario.",
        tooltipSelect = "Selecciona todo el reporte para copiarlo con Ctrl+C.",
        tooltipDuplicate = "Carga este borrador como un nuevo formulario sin sobrescribir el original.",
        categories = {{
            value = "gameplay",
            label = "Jugabilidad"
        }, {
            value = "interface",
            label = "Interfaz"
        }, {
            value = "addon",
            label = "Addons"
        }, {
            value = "quest",
            label = "Misiones"
        }, {
            value = "item",
            label = "Objetos"
        }, {
            value = "class-race",
            label = "Clases y razas"
        }, {
            value = "combat",
            label = "Combate"
        }, {
            value = "performance",
            label = "Rendimiento"
        }, {
            value = "other",
            label = "Otros"
        }},
        frequencies = {{
            value = "always",
            label = "Siempre"
        }, {
            value = "intermittent",
            label = "A veces"
        }, {
            value = "once",
            label = "Solo una vez"
        }, {
            value = "unknown",
            label = "No lo sé"
        }},
        templates = {{
            value = "custom",
            label = "En blanco"
        }, {
            value = "quest",
            label = "Misión / NPC",
            category = "quest",
            happened = "La misión o el NPC no responde como debería (indica nombre de la misión/NPC).",
            expected = "Debería permitir aceptar, completar o interactuar normalmente.",
            steps = "1. Ir a la zona/NPC:\n2. Interactuar o usar objeto de misión:\n3. Resultado observado:"
        }, {
            value = "combat",
            label = "Combate / Hechizo",
            category = "combat",
            happened = "El hechizo o mecánica de combate falla (indica ID o nombre exacto).",
            expected = "Debería aplicar el daño, sanación, aura o efecto correspondiente.",
            steps = "1. Talento/equipo relevante:\n2. Lanzar habilidad contra objetivo:\n3. Resultado en registro de combate:"
        }, {
            value = "item",
            label = "Objeto / Botín",
            category = "item",
            happened = "El objeto no se puede usar, equipar o no cae donde corresponde.",
            expected = "Debería funcionar o aparecer en el botín según lo esperado.",
            steps = "1. Origen del objeto (NPC/cofre/vendedor):\n2. Acción realizada:\n3. Mensaje de error recibido:"
        }, {
            value = "ui",
            label = "Interfaz / Error Lua",
            category = "interface",
            happened = "Error visual, ventana bloqueada o fallo de rendimiento/FPS.",
            expected = "La interfaz debería mostrarse y responder con fluidez.",
            steps = "1. Abrir ventana o ejecutar acción:\n2. Mensaje de error Lua (si hay):\n3. ¿Ocurre también sin addons?:"
        }}
    },
    enUS = {
        title = "ESTERIA  |  BUG REPORT CENTER",
        subtitle = "Help us improve the realm. Describe the issue and attach context automatically.",
        tabReport = "1. New Report",
        tabPreview = "2. Preview",
        tabHistory = "3. Drafts",
        langLabel = "LANGUAGE",
        categoryLabel = "CATEGORY",
        frequencyLabel = "FREQUENCY",
        templateLabel = "TEMPLATE",
        titleLabel = "ISSUE TITLE",
        happenedLabel = "WHAT HAPPENED",
        expectedLabel = "WHAT SHOULD HAVE HAPPENED",
        stepsLabel = "STEPS TO REPRODUCE",
        launcherLabel = "LAUNCHER VERSION (OPTIONAL)",
        graphicsLabel = "GRAPHICS SETTINGS (OPTIONAL)",
        contextLabel = "CONTEXT ATTACHED AUTOMATICALLY",
        contextHint = "Character, race, class, realm, zone, coordinates, target/NPC, active addons, client version, resolution, latency, and FPS.",
        previewTitle = "REPORT PREVIEW  ·  MARKDOWN FORMAT",
        previewPlaceholder = "Generate a report from the «New Report» tab to see the text ready to paste into Discord.",
        counterFormat = "%d / 2000 characters",
        counterOverLimit = "  ·  Exceeds typical Discord limit",
        historyInfo = "%d draft(s) saved  ·  Max %d",
        searchLabel = "Search:",
        draftUntitled = "Untitled draft",
        unknownDate = "Unknown date",
        loadBtn = "Load",
        duplicateBtn = "Duplicate",
        deleteBtn = "Delete",
        draftLoaded = "Draft loaded.",
        draftDuplicated = "Draft duplicated into form.",
        draftDeleted = "Draft deleted.",
        draftSaved = "Draft saved.",
        draftEmpty = "Enter a title or description before saving a draft.",
        historyCleared = "History cleared.",
        clearHistoryConfirm = "Are you sure you want to delete all saved drafts?",
        confirmYes = "Yes, delete",
        confirmNo = "Cancel",
        needTitle = "Enter a title before generating the report.",
        needHappened = "Describe what happened before generating the report.",
        previewGenerated = "Preview generated.",
        textSelected = "Text selected. Press Ctrl+C and paste it into Discord.",
        templateApplied = "Template applied to form.",
        generateBtn = "Generate preview",
        saveBtn = "Save draft",
        clearBtn = "Clear",
        backBtn = "Back to form",
        selectBtn = "Select text",
        newReportBtn = "New report",
        clearHistoryBtn = "Clear history",
        notIndicated = "Not specified",
        notIndicatedPlural = "Not specified",
        notAvailable = "Not available",
        unknown = "Unknown",
        unknownFem = "Unknown",
        reportUntitled = "Untitled report",
        sectionDesc = "Description",
        fieldHappened = "What happened:",
        fieldExpected = "What should have happened:",
        fieldSteps = "Steps to reproduce:",
        fieldFrequency = "Frequency:",
        sectionEnv = "Environment",
        envCharacter = "Character:",
        envLevel = "level",
        envRaceClass = "Race / class:",
        envRealm = "Realm:",
        envZone = "Zone:",
        envTarget = "Target:",
        envTargetPlayer = "Player",
        envTargetBoss = "Boss",
        envClient = "Client:",
        envResolution = "Resolution:",
        envWindowed = "windowed",
        envFullscreen = "fullscreen",
        envLatency = "Latency:",
        envLatencyHome = "home",
        envLatencyWorld = "world",
        envFps = "FPS:",
        envAddons = "Active addons:",
        envAddonsMore = "+%d more",
        envLauncher = "Launcher version:",
        envGraphics = "Additional graphics settings:",
        langUsage = "Usage: /buglang es | en | ru",
        langChanged = "Language: %s",
        minimapTooltipTitle = "Esteria Bug Report",
        minimapTooltipLeft = "Left-click: Toggle window",
        minimapTooltipRight = "Right-click: New blank report",
        minimapTooltipDrag = "Drag: Move button",
        minimapShown = "Minimap button shown.",
        minimapHidden = "Minimap button hidden. Use /bug minimap to show it again.",
        bindingHeader = "Esteria Bug Report",
        bindingToggle = "Toggle bug report window",
        bindingNew = "New blank report",
        tooltipGenerate = "Validates fields and builds the Markdown report.",
        tooltipSave = "Saves the form and current environment into history.",
        tooltipClear = "Clears all form fields.",
        tooltipSelect = "Highlights the entire report so you can copy with Ctrl+C.",
        tooltipDuplicate = "Loads this draft into a fresh form without overwriting the original.",
        categories = {{
            value = "gameplay",
            label = "Gameplay"
        }, {
            value = "interface",
            label = "Interface"
        }, {
            value = "addon",
            label = "Addons"
        }, {
            value = "quest",
            label = "Quests"
        }, {
            value = "item",
            label = "Items"
        }, {
            value = "class-race",
            label = "Classes & races"
        }, {
            value = "combat",
            label = "Combat"
        }, {
            value = "performance",
            label = "Performance"
        }, {
            value = "other",
            label = "Other"
        }},
        frequencies = {{
            value = "always",
            label = "Always"
        }, {
            value = "intermittent",
            label = "Sometimes"
        }, {
            value = "once",
            label = "Only once"
        }, {
            value = "unknown",
            label = "Unknown"
        }},
        templates = {{
            value = "custom",
            label = "Blank"
        }, {
            value = "quest",
            label = "Quest / NPC",
            category = "quest",
            happened = "The quest or NPC does not behave as expected (include quest/NPC name).",
            expected = "Should allow accepting, completing, or interacting normally.",
            steps = "1. Go to zone/NPC:\n2. Interact or use quest item:\n3. Observed result:"
        }, {
            value = "combat",
            label = "Combat / Spell",
            category = "combat",
            happened = "Spell or combat mechanic fails (include exact name or ID).",
            expected = "Should deal/apply the expected damage, healing, aura, or proc.",
            steps = "1. Relevant talents/gear:\n2. Cast ability on target:\n3. Combat log result:"
        }, {
            value = "item",
            label = "Item / Loot",
            category = "item",
            happened = "Item cannot be used/equipped or does not drop where expected.",
            expected = "Should work properly or appear in the loot table.",
            steps = "1. Item source (NPC/chest/vendor):\n2. Action performed:\n3. Error message:"
        }, {
            value = "ui",
            label = "UI / Lua Error",
            category = "interface",
            happened = "Visual glitch, stuck frame, Lua error, or FPS drop.",
            expected = "UI should display and respond smoothly.",
            steps = "1. Open frame or trigger action:\n2. Lua error text (if any):\n3. Does it happen with addons disabled?:"
        }}
    },
    ruRU = {
        title = "ESTERIA  |  ЦЕНТР ОТЧЁТОВ ОБ ОШИБКАХ",
        subtitle = "Помогите улучшить сервер. Опишите проблему — контекст добавится автоматически.",
        tabReport = "1. Новый отчёт",
        tabPreview = "2. Предпросмотр",
        tabHistory = "3. Черновики",
        langLabel = "ЯЗЫК",
        categoryLabel = "КАТЕГОРИЯ",
        frequencyLabel = "ЧАСТОТА",
        templateLabel = "ШАБЛОН",
        titleLabel = "ЗАГОЛОВОК ПРОБЛЕМЫ",
        happenedLabel = "ЧТО ПРОИЗОШЛО",
        expectedLabel = "ЧТО ДОЛЖНО БЫЛО ПРОИЗОЙТИ",
        stepsLabel = "ШАГИ ДЛЯ ВОСПРОИЗВЕДЕНИЯ",
        launcherLabel = "ВЕРСИЯ ЛАУНЧЕРА (НЕОБЯЗАТЕЛЬНО)",
        graphicsLabel = "ГРАФИКА (НЕОБЯЗАТЕЛЬНО)",
        contextLabel = "КОНТЕКСТ, ДОБАВЛЯЕМЫЙ АВТОМАТИЧЕСКИ",
        contextHint = "Персонаж, раса, класс, мир, зона, координаты, цель/НИП, активные аддоны, клиент, разрешение, задержка и FPS.",
        previewTitle = "ПРЕДПРОСМОТР ОТЧЁТА  ·  ФОРМАТ MARKDOWN",
        previewPlaceholder = "Создайте отчёт во вкладке «Новый отчёт», чтобы увидеть текст для вставки в Discord.",
        counterFormat = "%d / 2000 символов",
        counterOverLimit = "  ·  Превышен обычный лимит Discord",
        historyInfo = "Сохранено черновиков: %d  ·  Максимум %d",
        searchLabel = "Поиск:",
        draftUntitled = "Черновик без названия",
        unknownDate = "Дата неизвестна",
        loadBtn = "Загрузить",
        duplicateBtn = "Копия",
        deleteBtn = "Удалить",
        draftLoaded = "Черновик загружен.",
        draftDuplicated = "Черновик скопирован в форму.",
        draftDeleted = "Черновик удалён.",
        draftSaved = "Черновик сохранён.",
        draftEmpty = "Введите заголовок или описание перед сохранением черновика.",
        historyCleared = "История очищена.",
        clearHistoryConfirm = "Вы уверены, что хотите удалить все сохранённые черновики?",
        confirmYes = "Да, удалить",
        confirmNo = "Отмена",
        needTitle = "Введите заголовок перед созданием отчёта.",
        needHappened = "Опишите, что произошло, перед созданием отчёта.",
        previewGenerated = "Предпросмотр создан.",
        textSelected = "Текст выделен. Нажмите Ctrl+C и вставьте в Discord.",
        templateApplied = "Шаблон применён к форме.",
        generateBtn = "Предпросмотр",
        saveBtn = "Сохранить",
        clearBtn = "Очистить",
        backBtn = "Назад к форме",
        selectBtn = "Выделить текст",
        newReportBtn = "Новый отчёт",
        clearHistoryBtn = "Очистить историю",
        notIndicated = "Не указано",
        notIndicatedPlural = "Не указаны",
        notAvailable = "Недоступно",
        unknown = "Неизвестно",
        unknownFem = "Неизвестна",
        reportUntitled = "Отчёт без названия",
        sectionDesc = "Описание",
        fieldHappened = "Что произошло:",
        fieldExpected = "Что должно было произойти:",
        fieldSteps = "Шаги для воспроизведения:",
        fieldFrequency = "Частота:",
        sectionEnv = "Окружение",
        envCharacter = "Персонаж:",
        envLevel = "ур.",
        envRaceClass = "Раса / класс:",
        envRealm = "Мир:",
        envZone = "Зона:",
        envTarget = "Цель:",
        envTargetPlayer = "Игрок",
        envTargetBoss = "Босс",
        envClient = "Клиент:",
        envResolution = "Разрешение:",
        envWindowed = "оконный",
        envFullscreen = "полный экран",
        envLatency = "Задержка:",
        envLatencyHome = "дом",
        envLatencyWorld = "мир",
        envFps = "FPS:",
        envAddons = "Активные аддоны:",
        envAddonsMore = "и ещё %d",
        envLauncher = "Версия лаунчера:",
        envGraphics = "Доп. настройки графики:",
        langUsage = "Использование: /buglang es | en | ru",
        langChanged = "Язык: %s",
        minimapTooltipTitle = "Esteria Bug Report",
        minimapTooltipLeft = "ЛКМ: Открыть / закрыть окно",
        minimapTooltipRight = "ПКМ: Новый пустой отчёт",
        minimapTooltipDrag = "Перетащить: Переместить кнопку",
        minimapShown = "Кнопка у миникарты показана.",
        minimapHidden = "Кнопка у миникарты скрыта. Введите /bug minimap, чтобы вернуть её.",
        bindingHeader = "Esteria Bug Report",
        bindingToggle = "Открыть / закрыть окно отчётов",
        bindingNew = "Новый пустой отчёт",
        tooltipGenerate = "Проверяет поля и формирует отчёт в Markdown.",
        tooltipSave = "Сохраняет форму и текущее окружение в историю.",
        tooltipClear = "Очищает все поля формы.",
        tooltipSelect = "Выделяет весь текст для копирования через Ctrl+C.",
        tooltipDuplicate = "Открывает копию черновика в форме без перезаписи оригинала.",
        categories = {{
            value = "gameplay",
            label = "Игровой процесс"
        }, {
            value = "interface",
            label = "Интерфейс"
        }, {
            value = "addon",
            label = "Аддоны"
        }, {
            value = "quest",
            label = "Задания"
        }, {
            value = "item",
            label = "Предметы"
        }, {
            value = "class-race",
            label = "Классы и расы"
        }, {
            value = "combat",
            label = "Бой"
        }, {
            value = "performance",
            label = "Производительность"
        }, {
            value = "other",
            label = "Другое"
        }},
        frequencies = {{
            value = "always",
            label = "Всегда"
        }, {
            value = "intermittent",
            label = "Иногда"
        }, {
            value = "once",
            label = "Только один раз"
        }, {
            value = "unknown",
            label = "Не знаю"
        }},
        templates = {{
            value = "custom",
            label = "Пустой"
        }, {
            value = "quest",
            label = "Задание / НИП",
            category = "quest",
            happened = "Задание или НИП работает некорректно (укажите название задания/НИП).",
            expected = "Задание должно приниматься/сдаваться, а НИП — отвечать корректно.",
            steps = "1. Локация / НИП:\n2. Действие или предмет задания:\n3. Наблюдаемый результат:"
        }, {
            value = "combat",
            label = "Бой / Заклинание",
            category = "combat",
            happened = "Заклинание или боевая механика работает неверно (укажите название/ID).",
            expected = "Должен наноситься/применяться корректный урон, исцеление или эффект.",
            steps = "1. Таланты / экипировка:\n2. Применение способности:\n3. Запись в журнале боя:"
        }, {
            value = "item",
            label = "Предмет / Добыча",
            category = "item",
            happened = "Предмет нельзя использовать/надеть или он отсутствует в добыче.",
            expected = "Предмет должен работать или выпадать корректно.",
            steps = "1. Источник предмета (НИП/сундук/торговец):\n2. Действие:\n3. Сообщение об ошибке:"
        }, {
            value = "ui",
            label = "Интерфейс / Lua",
            category = "interface",
            happened = "Визуальный сбой, зависание окна, ошибка Lua или падение FPS.",
            expected = "Интерфейс должен отображаться и работать плавно.",
            steps = "1. Открытие окна или действие:\n2. Текст ошибки Lua (если есть):\n3. Повторяется ли без аддонов?:"
        }}
    }
}
