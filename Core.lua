--[[
    Esteria Bug Report
    Version: 2.0.0
    Target: World of Warcraft 3.3.5a (Interface 30300)

    This addon intentionally relies on the native WotLK 3.3.5 interface API.
]]

-- Keep the original SavedVariables name so reports created by v1 are retained.
if type(EsteriaBugDB) ~= "table" then
    EsteriaBugDB = {}
end
if type(EsteriaBugDB.drafts) ~= "table" then
    EsteriaBugDB.drafts = {}
end
EsteriaBugDB.version = 2

local DB = EsteriaBugDB
local MAX_DRAFTS = 25
local UI_WIDTH = 800
local UI_HEIGHT = 680

local COLORS = {
    background = { 0.035, 0.045, 0.075, 0.98 },
    panel = { 0.065, 0.080, 0.125, 0.97 },
    panelAlt = { 0.085, 0.105, 0.160, 0.95 },
    border = { 0.34, 0.29, 0.20, 1 },
    gold = { 0.88, 0.69, 0.32, 1 },
    text = { 0.88, 0.90, 0.95, 1 },
    muted = { 0.55, 0.61, 0.72, 1 },
    green = { 0.35, 0.82, 0.56, 1 },
    red = { 1, 0.32, 0.30, 1 },
}

local CATEGORIES = {
    { value = "gameplay", label = "Jugabilidad" },
    { value = "interface", label = "Interfaz" },
    { value = "quest", label = "Misiones" },
    { value = "item", label = "Objetos" },
    { value = "class-race", label = "Clases y razas" },
    { value = "combat", label = "Combate" },
    { value = "performance", label = "Rendimiento" },
    { value = "other", label = "Otros" },
}

local FREQUENCIES = {
    { value = "always", label = "Siempre" },
    { value = "intermittent", label = "A veces" },
    { value = "once", label = "Solo una vez" },
    { value = "unknown", label = "No lo sé" },
}

local categoryValue = "gameplay"
local frequencyValue = "always"
local generatedReport = ""
local currentEnvironment = nil
local activeTab = "report"

-- Forward declarations keep addon state local and let tabs reference later UI.
local frame
local reportPanel, previewPanel, historyPanel
local categoryDropdown, frequencyDropdown
local titleBox, happenedBox, expectedBox, stepsBox, launcherBox, graphicsBox
local previewBox, previewCounter
local reportGenerate, reportSave, reportClear
local previewBack, previewSelect, previewSave
local historyNew, historyClear
local RefreshHistory, UpdateCounter, UpdatePreview

local function Trim(value)
    value = tostring(value or "")
    value = string.gsub(value, "\r\n", "\n")
    value = string.gsub(value, "\r", "\n")
    value = string.gsub(value, "^%s+", "")
    value = string.gsub(value, "%s+$", "")
    return value
end

local function IsNonEmpty(value)
    return Trim(value) ~= ""
end

local function Utf8Length(value)
    local count = 0
    local i
    for i = 1, string.len(value or "") do
        local byte = string.byte(value, i)
        if byte < 128 or byte >= 192 then
            count = count + 1
        end
    end
    return count
end

local function SafeValue(value, fallback)
    value = Trim(value)
    if value == "" then
        return fallback or "No indicado"
    end
    return value
end

local function ShowMessage(message, isError)
    local color = isError and COLORS.red or COLORS.green
    if UIErrorsFrame and UIErrorsFrame.AddMessage then
        UIErrorsFrame:AddMessage(message, color[1], color[2], color[3], 1)
    elseif DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cffd9ad55Esteria Bug Report:|r " .. message)
    end
end

local function CreateBackdrop(parent, background, border)
    parent:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true,
        tileSize = 16,
        edgeSize = 12,
        insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    parent:SetBackdropColor(background[1], background[2], background[3], background[4])
    local edge = border or COLORS.border
    parent:SetBackdropBorderColor(edge[1], edge[2], edge[3], edge[4])
end

local function CreateLabel(parent, text, x, y, font, color)
    local label = parent:CreateFontString(nil, "OVERLAY", font or "GameFontNormalSmall")
    label:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
    label:SetText(text)
    local c = color or COLORS.gold
    label:SetTextColor(c[1], c[2], c[3], c[4])
    return label
end

local function CreateButton(parent, text, width, height, onClick)
    local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    button:SetSize(width, height)
    button:SetText(text)
    button:SetScript("OnClick", onClick)
    return button
end

local function CreateTextInput(parent, width, height, maxLetters)
    local box = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
    box:SetSize(width, height or 24)
    box:SetAutoFocus(false)
    box:SetMaxLetters(maxLetters or 256)
    box:SetFontObject(ChatFontNormal)
    box:SetTextInsets(5, 5, 2, 2)
    box:SetScript("OnEscapePressed", function(self)
        self:ClearFocus()
    end)
    return box
end

local function CreateTextArea(parent, width, height, maxLetters)
    local shell = CreateFrame("Frame", nil, parent)
    shell:SetSize(width, height)
    CreateBackdrop(shell, COLORS.panelAlt, { 0.22, 0.27, 0.36, 1 })

    local scroll = CreateFrame("ScrollFrame", nil, shell)
    scroll:SetPoint("TOPLEFT", shell, "TOPLEFT", 6, -6)
    scroll:SetPoint("BOTTOMRIGHT", shell, "BOTTOMRIGHT", -6, 6)
    scroll:EnableMouseWheel(true)

    local edit = CreateFrame("EditBox", nil, scroll)
    edit:SetMultiLine(true)
    edit:SetAutoFocus(false)
    edit:SetMaxLetters(maxLetters or 4000)
    edit:SetFontObject(ChatFontNormal)
    edit:SetTextColor(COLORS.text[1], COLORS.text[2], COLORS.text[3], 1)
    edit:SetTextInsets(4, 4, 4, 4)
    edit:SetWidth(width - 24)
    edit:SetHeight(height - 12)
    edit:SetScript("OnEscapePressed", function(self)
        self:ClearFocus()
    end)
    edit:SetScript("OnTextChanged", function(self)
        local textHeight = self:GetStringHeight() or 0
        local neededHeight = math.max(height - 12, textHeight + 18)
        self:SetHeight(neededHeight)
        scroll:UpdateScrollChildRect()
    end)

    scroll:SetScrollChild(edit)
    scroll:SetScript("OnMouseWheel", function(self, delta)
        local nextValue = self:GetVerticalScroll() - (delta * 32)
        local maxValue = self:GetVerticalScrollRange()
        if nextValue < 0 then nextValue = 0 end
        if nextValue > maxValue then nextValue = maxValue end
        self:SetVerticalScroll(nextValue)
    end)

    shell.editBox = edit
    shell.scrollFrame = scroll
    return shell
end

local function FindLabel(items, value)
    local i
    for i = 1, #items do
        if items[i].value == value then
            return items[i].label
        end
    end
    return items[1].label
end

local function CreateDropdown(parent, name, items, width, x, y, initialValue, onChanged)
    local dropdown = CreateFrame("Frame", name, parent, "UIDropDownMenuTemplate")
    dropdown:SetPoint("TOPLEFT", parent, "TOPLEFT", x - 16, y)
    UIDropDownMenu_SetWidth(dropdown, width)

    local selected = initialValue
    UIDropDownMenu_Initialize(dropdown, function(self, level)
        local i
        for i = 1, #items do
            local item = items[i]
            local info = UIDropDownMenu_CreateInfo()
            info.text = item.label
            info.value = item.value
            info.checked = (selected == item.value)
            info.func = function()
                selected = item.value
                UIDropDownMenu_SetSelectedValue(dropdown, selected)
                UIDropDownMenu_SetText(dropdown, item.label)
                if onChanged then
                    onChanged(selected)
                end
            end
            UIDropDownMenu_AddButton(info, level)
        end
    end)

    UIDropDownMenu_SetSelectedValue(dropdown, selected)
    UIDropDownMenu_SetText(dropdown, FindLabel(items, selected))

    dropdown.SetValue = function(self, value)
        selected = value
        UIDropDownMenu_SetSelectedValue(self, value)
        UIDropDownMenu_SetText(self, FindLabel(items, value))
    end
    dropdown.GetValue = function()
        return selected
    end
    return dropdown
end

local function CapturePlayerData()
    local data = {
        character = UnitName("player") or "Unknown",
        level = UnitLevel("player") or 0,
        race = "Unknown",
        class = "Unknown",
        realm = GetRealmName and GetRealmName() or "Unknown",
        zone = GetRealZoneText and GetRealZoneText() or "Unknown",
        subzone = GetSubZoneText and GetSubZoneText() or "",
        coordinates = "N/D",
        mapID = 0,
        client = "Unknown",
        resolution = "No disponible",
        latencyHome = nil,
        latencyWorld = nil,
        fps = nil,
    }

    local race = UnitRace("player")
    local class = UnitClass("player")
    data.race = race or "Unknown"
    data.class = class or "Unknown"

    if data.subzone ~= "" and data.subzone ~= data.zone then
        data.zone = data.zone .. " - " .. data.subzone
    end

    -- GetPlayerMapPosition reads the currently selected map in WotLK.
    -- Select the player's zone temporarily, then restore the previous map.
    local previousMap = 0
    if GetCurrentMapAreaID then
        previousMap = GetCurrentMapAreaID() or 0
    end
    if SetMapToCurrentZone then
        SetMapToCurrentZone()
    end
    if GetPlayerMapPosition then
        local x, y = GetPlayerMapPosition("player")
        if x and y and (x > 0 or y > 0) then
            data.coordinates = string.format("%.1f, %.1f", x * 100, y * 100)
        end
    end
    if previousMap and previousMap > 0 and SetMapByID then
        SetMapByID(previousMap)
    end
    if GetCurrentMapAreaID then
        data.mapID = GetCurrentMapAreaID() or 0
    end

    if GetBuildInfo then
        local version, build = GetBuildInfo()
        if version and build then
            data.client = tostring(version) .. " (build " .. tostring(build) .. ")"
        elseif version then
            data.client = tostring(version)
        end
    end

    if GetCVar then
        local resolution = GetCVar("gxResolution")
        if resolution and resolution ~= "" then
            data.resolution = resolution
        end
    end

    if GetNetStats then
        local bandwidthIn, bandwidthOut, latencyHome, latencyWorld = GetNetStats()
        data.latencyHome = latencyHome
        data.latencyWorld = latencyWorld
    end
    if GetFramerate then
        data.fps = GetFramerate()
    end

    return data
end

local function GetFormData()
    return {
        category = categoryValue,
        frequency = frequencyValue,
        title = Trim(titleBox:GetText()),
        happened = Trim(happenedBox.editBox:GetText()),
        expected = Trim(expectedBox.editBox:GetText()),
        steps = Trim(stepsBox.editBox:GetText()),
        launcher = Trim(launcherBox:GetText()),
        graphics = Trim(graphicsBox:GetText()),
    }
end

local function ApplyFormData(data)
    data = type(data) == "table" and data or {}
    categoryValue = data.category or "gameplay"
    frequencyValue = data.frequency or "always"
    categoryDropdown:SetValue(categoryValue)
    frequencyDropdown:SetValue(frequencyValue)
    titleBox:SetText(data.title or "")
    happenedBox.editBox:SetText(data.happened or "")
    expectedBox.editBox:SetText(data.expected or "")
    stepsBox.editBox:SetText(data.steps or "")
    launcherBox:SetText(data.launcher or "")
    graphicsBox:SetText(data.graphics or "")
end

local function BuildReport(form, environment)
    form = form or GetFormData()
    environment = environment or CapturePlayerData()

    local category = FindLabel(CATEGORIES, form.category)
    local frequency = FindLabel(FREQUENCIES, form.frequency)
    local zone = SafeValue(environment.zone, "Desconocida")
    local character = SafeValue(environment.character, "Desconocido")
    local realm = SafeValue(environment.realm, "Desconocido")
    local coords = SafeValue(environment.coordinates, "N/D")
    local level = tostring(environment.level or "?")
    local raceClass = SafeValue(environment.race, "Desconocida") .. " / " .. SafeValue(environment.class, "Desconocida")

    local lines = {
        string.format("## [%s] %s", category, SafeValue(form.title, "Reporte sin título")),
        "",
        "### Descripción",
        "**Qué ha ocurrido:**",
        SafeValue(form.happened, "No indicado"),
        "",
        "**Qué debería haber ocurrido:**",
        SafeValue(form.expected, "No indicado"),
        "",
        "**Pasos para reproducirlo:**",
        SafeValue(form.steps, "No indicados"),
        "",
        "**Frecuencia:** " .. frequency,
        "",
        "### Entorno",
        "- **Personaje:** " .. character .. " (nivel " .. level .. ")",
        "- **Raza / clase:** " .. raceClass,
        "- **Reino:** " .. realm,
        "- **Zona:** " .. zone .. " (" .. coords .. ")",
        "- **Cliente:** " .. SafeValue(environment.client, "Desconocido"),
        "- **Resolución:** " .. SafeValue(environment.resolution, "No disponible"),
    }

    if environment.latencyHome or environment.latencyWorld then
        lines[#lines + 1] = "- **Latencia:** hogar " .. tostring(environment.latencyHome or "?") .. " ms / mundo " .. tostring(environment.latencyWorld or "?") .. " ms"
    end
    if environment.fps then
        lines[#lines + 1] = "- **FPS:** " .. tostring(math.floor(environment.fps + 0.5))
    end
    if IsNonEmpty(form.launcher) then
        lines[#lines + 1] = "- **Versión del launcher:** " .. form.launcher
    end
    if IsNonEmpty(form.graphics) then
        lines[#lines + 1] = "- **Ajustes gráficos adicionales:** " .. form.graphics
    end

    return table.concat(lines, "\n")
end

-- Main window ---------------------------------------------------------------

frame = CreateFrame("Frame", "EsteriaBugReportUI", UIParent)
frame:SetSize(UI_WIDTH, UI_HEIGHT)
frame:SetPoint("CENTER")
frame:SetFrameStrata("DIALOG")
frame:SetClampedToScreen(true)
frame:EnableMouse(true)
frame:SetMovable(true)
CreateBackdrop(frame, COLORS.background, COLORS.border)
frame:Hide()

local header = CreateFrame("Frame", nil, frame)
header:SetPoint("TOPLEFT", frame, "TOPLEFT", 7, -7)
header:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -7, -7)
header:SetHeight(66)
header:EnableMouse(true)
header:SetScript("OnMouseDown", function(self, button)
    if button == "LeftButton" then
        frame:StartMoving()
    end
end)
header:SetScript("OnMouseUp", function()
    frame:StopMovingOrSizing()
end)

local headerBackground = header:CreateTexture(nil, "BACKGROUND")
headerBackground:SetAllPoints(header)
headerBackground:SetTexture("Interface\\ChatFrame\\ChatFrameBackground")
headerBackground:SetVertexColor(0.055, 0.075, 0.125, 1)

local accent = header:CreateTexture(nil, "ARTWORK")
accent:SetPoint("BOTTOMLEFT", header, "BOTTOMLEFT", 0, 0)
accent:SetPoint("BOTTOMRIGHT", header, "BOTTOMRIGHT", 0, 0)
accent:SetHeight(2)
accent:SetTexture("Interface\\Buttons\\WHITE8X8")
accent:SetVertexColor(COLORS.gold[1], COLORS.gold[2], COLORS.gold[3], 1)

local title = header:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", header, "TOPLEFT", 17, -13)
title:SetText("ESTERIA  |  CENTRO DE REPORTES")
title:SetTextColor(COLORS.gold[1], COLORS.gold[2], COLORS.gold[3])

local subtitle = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -5)
subtitle:SetText("Ayúdanos a mejorar el reino. Describe el problema y adjunta el contexto automáticamente.")
subtitle:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

local closeButton = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
closeButton:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -3, -3)
closeButton:SetScript("OnClick", function()
    frame:Hide()
end)

-- Tabs ----------------------------------------------------------------------

local tabBar = CreateFrame("Frame", nil, frame)
tabBar:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -80)
tabBar:SetSize(400, 30)

local tabButtons = {}
local function SetVisible(widget, visible)
    if visible then
        widget:Show()
    else
        widget:Hide()
    end
end

local function SetActiveTab(tab)
    activeTab = tab
    SetVisible(reportPanel, tab == "report")
    SetVisible(previewPanel, tab == "preview")
    SetVisible(historyPanel, tab == "history")

    local keys = { "report", "preview", "history" }
    local i
    for i = 1, #keys do
        local key = keys[i]
        local button = tabButtons[key]
        if button then
            if key == tab then
                button:SetText("|cffffd36b" .. button.label .. "|r")
            else
                button:SetText("|cffb7c2d4" .. button.label .. "|r")
            end
        end
    end
end

local function CreateTab(key, label, x, width)
    local button = CreateButton(tabBar, label, width, 26, function()
        SetActiveTab(key)
        if key == "history" then
            RefreshHistory()
        end
    end)
    button:SetPoint("TOPLEFT", tabBar, "TOPLEFT", x, 0)
    button.label = label
    tabButtons[key] = button
end

CreateTab("report", "1. Nuevo reporte", 0, 132)
CreateTab("preview", "2. Vista previa", 140, 132)
CreateTab("history", "3. Borradores", 280, 132)

-- Content panels ------------------------------------------------------------

local function CreateContentPanel()
    local panel = CreateFrame("Frame", nil, frame)
    panel:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -116)
    panel:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -16, 54)
    CreateBackdrop(panel, COLORS.panel, { 0.18, 0.23, 0.33, 1 })
    return panel
end

reportPanel = CreateContentPanel()
previewPanel = CreateContentPanel()
historyPanel = CreateContentPanel()

-- Report form ---------------------------------------------------------------

CreateLabel(reportPanel, "CATEGORÍA", 15, -10)
CreateLabel(reportPanel, "FRECUENCIA", 276, -10)

categoryDropdown = CreateDropdown(reportPanel, "EsteriaBugCategoryDropDown", CATEGORIES, 220, 0, -23, categoryValue, function(value)
    categoryValue = value
end)
frequencyDropdown = CreateDropdown(reportPanel, "EsteriaBugFrequencyDropDown", FREQUENCIES, 220, 262, -23, frequencyValue, function(value)
    frequencyValue = value
end)

CreateLabel(reportPanel, "TÍTULO DEL PROBLEMA", 15, -62)
titleBox = CreateTextInput(reportPanel, 742, 25, 180)
titleBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -78)

CreateLabel(reportPanel, "QUÉ HA OCURRIDO", 15, -119)
CreateLabel(reportPanel, "QUÉ DEBERÍA HABER OCURRIDO", 390, -119)
happenedBox = CreateTextArea(reportPanel, 360, 108, 3500)
happenedBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -136)
expectedBox = CreateTextArea(reportPanel, 360, 108, 3500)
expectedBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 390, -136)

CreateLabel(reportPanel, "PASOS PARA REPRODUCIRLO", 15, -256)
stepsBox = CreateTextArea(reportPanel, 735, 89, 3500)
stepsBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -273)
stepsBox.editBox:SetText("1. ")

CreateLabel(reportPanel, "VERSIÓN DEL LAUNCHER (OPCIONAL)", 15, -379)
CreateLabel(reportPanel, "AJUSTES GRÁFICOS (OPCIONAL)", 390, -379)
launcherBox = CreateTextInput(reportPanel, 360, 25, 100)
launcherBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -395)
launcherBox:SetText("")
graphicsBox = CreateTextInput(reportPanel, 360, 25, 150)
graphicsBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 390, -395)
graphicsBox:SetText("")

CreateLabel(reportPanel, "CONTEXTO QUE SE AÑADIRÁ AUTOMÁTICAMENTE", 15, -435)
local environmentHint = reportPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
environmentHint:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -454)
environmentHint:SetWidth(730)
environmentHint:SetJustifyH("LEFT")
environmentHint:SetText("Personaje, raza, clase, reino, zona, coordenadas, versión del cliente, resolución, latencia y FPS.")
environmentHint:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

-- Preview -------------------------------------------------------------------

CreateLabel(previewPanel, "VISTA PREVIA DEL REPORTE  ·  FORMATO MARKDOWN", 15, -11)
previewBox = CreateTextArea(previewPanel, 744, 405, 10000)
previewBox:SetPoint("TOPLEFT", previewPanel, "TOPLEFT", 12, -30)
previewBox.editBox:SetText("Genera un reporte desde la pestaña «Nuevo reporte» para ver aquí el texto que podrás pegar en Discord.")
previewBox.editBox:SetScript("OnTextChanged", function(self)
    local textHeight = self:GetStringHeight() or 0
    self:SetHeight(math.max(393, textHeight + 18))
    previewBox.scrollFrame:UpdateScrollChildRect()
end)

previewCounter = previewPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
previewCounter:SetPoint("BOTTOMLEFT", previewPanel, "BOTTOMLEFT", 15, 15)
previewCounter:SetText("0 / 2000 caracteres")
previewCounter:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

-- Draft history -------------------------------------------------------------

local historyInfo = historyPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
historyInfo:SetPoint("TOPLEFT", historyPanel, "TOPLEFT", 15, -12)
historyInfo:SetText("Tus reportes guardados se almacenan localmente en SavedVariables.")
historyInfo:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

local historyScroll = CreateFrame("ScrollFrame", "EsteriaBugHistoryScroll", historyPanel, "UIPanelScrollFrameTemplate")
historyScroll:SetPoint("TOPLEFT", historyPanel, "TOPLEFT", 10, -34)
historyScroll:SetPoint("BOTTOMRIGHT", historyPanel, "BOTTOMRIGHT", -30, 10)
local historyContent = CreateFrame("Frame", nil, historyScroll)
historyContent:SetSize(720, 1)
historyScroll:SetScrollChild(historyContent)
local historyRows = {}

local function GetDraftTitle(draft)
    if draft and draft.title and draft.title ~= "" then
        return draft.title
    end
    if draft and draft.form and draft.form.title and draft.form.title ~= "" then
        return draft.form.title
    end
    if draft and draft.text then
        local firstLine = string.match(draft.text, "([^\n]+)")
        if firstLine then
            return firstLine
        end
    end
    return "Borrador sin título"
end

RefreshHistory = function()
    local total = #DB.drafts
    historyInfo:SetText("" .. total .. " borrador(es) guardado(s)  ·  Máximo " .. MAX_DRAFTS)
    historyContent:SetHeight(math.max(total * 43, 1))

    local i
    for i = 1, math.max(total, #historyRows) do
        local row = historyRows[i]
        if not row then
            row = CreateFrame("Frame", nil, historyContent)
            row:SetSize(700, 39)
            CreateBackdrop(row, COLORS.panelAlt, { 0.18, 0.23, 0.33, 1 })

            row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            row.label:SetPoint("LEFT", row, "LEFT", 10, 0)
            row.label:SetWidth(450)
            row.label:SetJustifyH("LEFT")

            row.loadButton = CreateButton(row, "Cargar", 76, 24, function()
                local index = row.draftIndex
                local draft = DB.drafts[index]
                if draft then
                    if type(draft.form) == "table" then
                        ApplyFormData(draft.form)
                        currentEnvironment = draft.environment or CapturePlayerData()
                        generatedReport = draft.text or ""
                        if generatedReport ~= "" then
                            UpdatePreview()
                            SetActiveTab("preview")
                        else
                            SetActiveTab("report")
                        end
                    else
                        generatedReport = draft.text or ""
                        previewBox.editBox:SetText(generatedReport)
                        UpdateCounter()
                        SetActiveTab("preview")
                    end
                    ShowMessage("Borrador cargado.", false)
                end
            end)
            row.loadButton:SetPoint("RIGHT", row, "RIGHT", -88, 0)

            row.deleteButton = CreateButton(row, "Borrar", 72, 24, function()
                local index = row.draftIndex
                if DB.drafts[index] then
                    table.remove(DB.drafts, index)
                    RefreshHistory()
                    ShowMessage("Borrador eliminado.", false)
                end
            end)
            row.deleteButton:SetPoint("RIGHT", row, "RIGHT", -8, 0)

            historyRows[i] = row
        end

        if i <= total then
            local draft = DB.drafts[i]
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", historyContent, "TOPLEFT", 0, -((i - 1) * 43))
            row.draftIndex = i
            row.label:SetText(GetDraftTitle(draft) .. "  |cff8794aa·  " .. tostring(draft.time or "Fecha desconocida") .. "|r")
            row:Show()
        else
            row:Hide()
        end
    end

    historyScroll:UpdateScrollChildRect()
end

-- Report actions ------------------------------------------------------------

UpdateCounter = function()
    local count = Utf8Length(generatedReport)
    local message = count .. " / 2000 caracteres"
    if count > 2000 then
        previewCounter:SetText("|cffff5555" .. message .. "  ·  Supera el límite habitual de Discord|r")
    else
        previewCounter:SetText("|cff8dd9a7" .. message .. "|r")
    end
end

UpdatePreview = function()
    previewBox.editBox:SetText(generatedReport or "")
    previewBox.scrollFrame:SetVerticalScroll(0)
    UpdateCounter()
end

local function GeneratePreview()
    local form = GetFormData()
    if not IsNonEmpty(form.title) then
        ShowMessage("Escribe un título antes de generar el reporte.", true)
        titleBox:SetFocus()
        return false
    end
    if not IsNonEmpty(form.happened) then
        ShowMessage("Describe qué ha ocurrido antes de generar el reporte.", true)
        happenedBox.editBox:SetFocus()
        return false
    end

    currentEnvironment = CapturePlayerData()
    generatedReport = BuildReport(form, currentEnvironment)
    UpdatePreview()
    SetActiveTab("preview")
    ShowMessage("Vista previa generada.", false)
    return true
end

local function SaveDraft()
    local form = GetFormData()
    local environment = CapturePlayerData()
    local report = ""

    if IsNonEmpty(form.title) or IsNonEmpty(form.happened) then
        report = BuildReport(form, environment)
    elseif generatedReport ~= "" then
        report = generatedReport
    end

    local entry = {
        id = tostring(time()) .. "-" .. tostring(#DB.drafts + 1),
        title = SafeValue(form.title, "Borrador sin título"),
        time = date("%Y-%m-%d %H:%M:%S"),
        text = report,
        form = form,
        environment = environment,
    }

    table.insert(DB.drafts, 1, entry)
    while #DB.drafts > MAX_DRAFTS do
        table.remove(DB.drafts)
    end

    currentEnvironment = environment
    generatedReport = report
    RefreshHistory()
    if report ~= "" then
        UpdatePreview()
    end
    ShowMessage("Borrador guardado.", false)
end

local function ClearForm()
    categoryValue = "gameplay"
    frequencyValue = "always"
    categoryDropdown:SetValue(categoryValue)
    frequencyDropdown:SetValue(frequencyValue)
    titleBox:SetText("")
    happenedBox.editBox:SetText("")
    expectedBox.editBox:SetText("")
    stepsBox.editBox:SetText("1. ")
    launcherBox:SetText("")
    graphicsBox:SetText("")
    generatedReport = ""
    currentEnvironment = nil
    UpdatePreview()
    SetActiveTab("report")
    titleBox:SetFocus()
end

-- Footer buttons ------------------------------------------------------------

reportGenerate = CreateButton(frame, "Generar vista previa", 150, 26, GeneratePreview)
reportGenerate:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -330, 16)
reportSave = CreateButton(frame, "Guardar borrador", 130, 26, SaveDraft)
reportSave:SetPoint("RIGHT", reportGenerate, "LEFT", -8, 0)
reportClear = CreateButton(frame, "Limpiar", 90, 26, ClearForm)
reportClear:SetPoint("RIGHT", reportSave, "LEFT", -8, 0)

previewBack = CreateButton(frame, "Volver al formulario", 150, 26, function()
    SetActiveTab("report")
end)
previewBack:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -330, 16)
previewSelect = CreateButton(frame, "Seleccionar texto", 130, 26, function()
    previewBox.editBox:SetFocus()
    previewBox.editBox:HighlightText()
    ShowMessage("Texto seleccionado. Pulsa Ctrl+C y pégalo en Discord.", false)
end)
previewSelect:SetPoint("RIGHT", previewBack, "LEFT", -8, 0)
previewSave = CreateButton(frame, "Guardar borrador", 130, 26, SaveDraft)
previewSave:SetPoint("RIGHT", previewSelect, "LEFT", -8, 0)

historyNew = CreateButton(frame, "Nuevo reporte", 130, 26, function()
    SetActiveTab("report")
end)
historyNew:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -160, 16)
historyClear = CreateButton(frame, "Borrar historial", 130, 26, function()
    DB.drafts = {}
    RefreshHistory()
    ShowMessage("Historial eliminado.", false)
end)
historyClear:SetPoint("RIGHT", historyNew, "LEFT", -8, 0)

local footerHint = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
footerHint:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 20, 23)
footerHint:SetText("/bug  ·  /bugreport")
footerHint:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

local function UpdateFooter()
    SetVisible(reportGenerate, activeTab == "report")
    SetVisible(reportSave, activeTab == "report")
    SetVisible(reportClear, activeTab == "report")
    SetVisible(previewBack, activeTab == "preview")
    SetVisible(previewSelect, activeTab == "preview")
    SetVisible(previewSave, activeTab == "preview")
    SetVisible(historyNew, activeTab == "history")
    SetVisible(historyClear, activeTab == "history")
end

-- Wrap SetActiveTab so the footer tracks the visible page.
local originalSetActiveTab = SetActiveTab
SetActiveTab = function(tab)
    originalSetActiveTab(tab)
    UpdateFooter()
end

-- Initial state -------------------------------------------------------------

UpdatePreview()
RefreshHistory()
SetActiveTab("report")

if type(UISpecialFrames) == "table" then
    local found = false
    local i
    for i = 1, #UISpecialFrames do
        if UISpecialFrames[i] == "EsteriaBugReportUI" then
            found = true
            break
        end
    end
    if not found then
        table.insert(UISpecialFrames, "EsteriaBugReportUI")
    end
end

SLASH_ESTERIABUG1 = "/bug"
SLASH_ESTERIABUG2 = "/bugreport"
SlashCmdList["ESTERIABUG"] = function(message)
    message = string.lower(Trim(message))
    if message == "history" or message == "historial" then
        if not frame:IsShown() then frame:Show() end
        SetActiveTab("history")
        RefreshHistory()
        return
    end
    if message == "new" or message == "nuevo" then
        if not frame:IsShown() then frame:Show() end
        ClearForm()
        return
    end

    if frame:IsShown() then
        frame:Hide()
    else
        frame:Show()
        SetActiveTab("report")
    end
end
