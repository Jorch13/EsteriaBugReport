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
        titleLabel = "TÍTULO DEL PROBLEMA",
        happenedLabel = "QUÉ HA OCURRIDO",
        expectedLabel = "QUÉ DEBERÍA HABER OCURRIDO",
        stepsLabel = "PASOS PARA REPRODUCIRLO",
        launcherLabel = "VERSIÓN DEL LAUNCHER (OPCIONAL)",
        graphicsLabel = "AJUSTES GRÁFICOS (OPCIONAL)",
        contextLabel = "CONTEXTO QUE SE AÑADIRÁ AUTOMÁTICAMENTE",
        contextHint = "Personaje, raza, clase, reino, zona, coordenadas, versión del cliente, resolución, latencia y FPS.",
        previewTitle = "VISTA PREVIA DEL REPORTE  ·  FORMATO MARKDOWN",
        previewPlaceholder = "Genera un reporte desde la pestaña «Nuevo reporte» para ver aquí el texto que podrás pegar en Discord.",
        counterFormat = "%d / 2000 caracteres",
        counterOverLimit = "  ·  Supera el límite habitual de Discord",
        historyInfo = "%d borrador(es) guardado(s)  ·  Máximo %d",
        draftUntitled = "Borrador sin título",
        unknownDate = "Fecha desconocida",
        loadBtn = "Cargar",
        deleteBtn = "Borrar",
        draftLoaded = "Borrador cargado.",
        draftDeleted = "Borrador eliminado.",
        draftSaved = "Borrador guardado.",
        historyCleared = "Historial eliminado.",
        needTitle = "Escribe un título antes de generar el reporte.",
        needHappened = "Describe qué ha ocurrido antes de generar el reporte.",
        previewGenerated = "Vista previa generada.",
        textSelected = "Texto seleccionado. Pulsa Ctrl+C y pégalo en Discord.",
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
        envClient = "Cliente:",
        envResolution = "Resolución:",
        envLatency = "Latencia:",
        envLatencyHome = "hogar",
        envLatencyWorld = "mundo",
        envFps = "FPS:",
        envLauncher = "Versión del launcher:",
        envGraphics = "Ajustes gráficos adicionales:",
        langUsage = "Uso: /buglang es | en | ru",
        langChanged = "Idioma: %s",
        categories = {{
            value = "gameplay",
            label = "Jugabilidad"
        }, {
            value = "interface",
            label = "Interfaz"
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
        titleLabel = "ISSUE TITLE",
        happenedLabel = "WHAT HAPPENED",
        expectedLabel = "WHAT SHOULD HAVE HAPPENED",
        stepsLabel = "STEPS TO REPRODUCE",
        launcherLabel = "LAUNCHER VERSION (OPTIONAL)",
        graphicsLabel = "GRAPHICS SETTINGS (OPTIONAL)",
        contextLabel = "CONTEXT ATTACHED AUTOMATICALLY",
        contextHint = "Character, race, class, realm, zone, coordinates, client version, resolution, latency, and FPS.",
        previewTitle = "REPORT PREVIEW  ·  MARKDOWN FORMAT",
        previewPlaceholder = "Generate a report from the «New Report» tab to see the text ready to paste into Discord.",
        counterFormat = "%d / 2000 characters",
        counterOverLimit = "  ·  Exceeds typical Discord limit",
        historyInfo = "%d draft(s) saved  ·  Max %d",
        draftUntitled = "Untitled draft",
        unknownDate = "Unknown date",
        loadBtn = "Load",
        deleteBtn = "Delete",
        draftLoaded = "Draft loaded.",
        draftDeleted = "Draft deleted.",
        draftSaved = "Draft saved.",
        historyCleared = "History cleared.",
        needTitle = "Enter a title before generating the report.",
        needHappened = "Describe what happened before generating the report.",
        previewGenerated = "Preview generated.",
        textSelected = "Text selected. Press Ctrl+C and paste it into Discord.",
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
        envClient = "Client:",
        envResolution = "Resolution:",
        envLatency = "Latency:",
        envLatencyHome = "home",
        envLatencyWorld = "world",
        envFps = "FPS:",
        envLauncher = "Launcher version:",
        envGraphics = "Additional graphics settings:",
        langUsage = "Usage: /buglang es | en | ru",
        langChanged = "Language: %s",
        categories = {{
            value = "gameplay",
            label = "Gameplay"
        }, {
            value = "interface",
            label = "Interface"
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
        titleLabel = "ЗАГОЛОВОК ПРОБЛЕМЫ",
        happenedLabel = "ЧТО ПРОИЗОШЛО",
        expectedLabel = "ЧТО ДОЛЖНО БЫЛО ПРОИЗОЙТИ",
        stepsLabel = "ШАГИ ДЛЯ ВОСПРОИЗВЕДЕНИЯ",
        launcherLabel = "ВЕРСИЯ ЛАУНЧЕРА (НЕОБЯЗАТЕЛЬНО)",
        graphicsLabel = "ГРАФИКА (НЕОБЯЗАТЕЛЬНО)",
        contextLabel = "КОНТЕКСТ, ДОБАВЛЯЕМЫЙ АВТОМАТИЧЕСКИ",
        contextHint = "Персонаж, раса, класс, мир, зона, координаты, версия клиента, разрешение, задержка и FPS.",
        previewTitle = "ПРЕДПРОСМОТР ОТЧЁТА  ·  ФОРМАТ MARKDOWN",
        previewPlaceholder = "Создайте отчёт во вкладке «Новый отчёт», чтобы увидеть текст для вставки в Discord.",
        counterFormat = "%d / 2000 символов",
        counterOverLimit = "  ·  Превышен обычный лимит Discord",
        historyInfo = "Сохранено черновиков: %d  ·  Максимум %d",
        draftUntitled = "Черновик без названия",
        unknownDate = "Дата неизвестна",
        loadBtn = "Загрузить",
        deleteBtn = "Удалить",
        draftLoaded = "Черновик загружен.",
        draftDeleted = "Черновик удалён.",
        draftSaved = "Черновик сохранён.",
        historyCleared = "История очищена.",
        needTitle = "Введите заголовок перед созданием отчёта.",
        needHappened = "Опишите, что произошло, перед созданием отчёта.",
        previewGenerated = "Предпросмотр создан.",
        textSelected = "Текст выделен. Нажмите Ctrl+C и вставьте в Discord.",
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
        envClient = "Клиент:",
        envResolution = "Разрешение:",
        envLatency = "Задержка:",
        envLatencyHome = "дом",
        envLatencyWorld = "мир",
        envFps = "FPS:",
        envLauncher = "Версия лаунчера:",
        envGraphics = "Доп. настройки графики:",
        langUsage = "Использование: /buglang es | en | ru",
        langChanged = "Язык: %s",
        categories = {{
            value = "gameplay",
            label = "Игровой процесс"
        }, {
            value = "interface",
            label = "Интерфейс"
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
        }}
    }
}
