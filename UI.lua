--[[
    Esteria Bug Report - Main Interface
    Target: World of Warcraft 3.3.5a (Interface 30300)
]] local Addon = EsteriaBugReport
local C = Addon.Constants
local COLORS = Addon.COLORS
local W = Addon.Widgets
local L = Addon.L

local categoryValue = C.DEFAULT_CATEGORY
local frequencyValue = C.DEFAULT_FREQUENCY
local templateValue = C.DEFAULT_TEMPLATE
local generatedReport = ""
local currentEnvironment = nil
local activeTab = C.TAB_REPORT
local isDirty = false
local suppressDirty = false

local frame, title, subtitle
local reportPanel, previewPanel, historyPanel
local categoryDropdown, frequencyDropdown, templateDropdown, langDropdown
local categoryLabel, frequencyLabel, templateLabel, langLabel
local titleLabel, happenedLabel, expectedLabel, stepsLabel, launcherLabel, graphicsLabel, contextLabel, previewLabel
local titleBox, happenedBox, expectedBox, stepsBox, launcherBox, graphicsBox
local previewBox, previewCounter, environmentHint, historyInfo, searchLabel, historySearchBox
local reportGenerate, reportSave, reportClear
local previewBack, previewSelect, previewSave
local historyNew, historyClear
local tabButtons = {}
local historyRows = {}

local RefreshHistory, UpdateCounter, UpdatePreview, ApplyLocale, SetActiveTab, ClearForm

local function SetVisible(widget, visible)
    if visible then
        widget:Show()
    else
        widget:Hide()
    end
end

local function UpdateTitleDirtyState()
    if isDirty then
        title:SetText(L("title") .. " *")
    else
        title:SetText(L("title"))
    end
end

local function MarkDirty()
    if suppressDirty then
        return
    end
    if not isDirty then
        isDirty = true
        UpdateTitleDirtyState()
    end
end

local function ClearDirty()
    isDirty = false
    UpdateTitleDirtyState()
end

local function ClearAllFocus()
    titleBox:ClearFocus()
    happenedBox.editBox:ClearFocus()
    expectedBox.editBox:ClearFocus()
    stepsBox.editBox:ClearFocus()
    launcherBox:ClearFocus()
    graphicsBox:ClearFocus()
    previewBox.editBox:ClearFocus()
    historySearchBox:ClearFocus()
end

local function GetFormData()
    return {
        category = categoryValue,
        frequency = frequencyValue,
        title = Addon.Trim(titleBox:GetText()),
        happened = Addon.Trim(happenedBox.editBox:GetText()),
        expected = Addon.Trim(expectedBox.editBox:GetText()),
        steps = Addon.Trim(stepsBox.editBox:GetText()),
        launcher = Addon.Trim(launcherBox:GetText()),
        graphics = Addon.Trim(graphicsBox:GetText())
    }
end

local function ApplyFormData(data)
    data = type(data) == "table" and data or {}
    suppressDirty = true
    categoryValue = data.category or C.DEFAULT_CATEGORY
    frequencyValue = data.frequency or C.DEFAULT_FREQUENCY
    templateValue = C.DEFAULT_TEMPLATE

    categoryDropdown:SetValue(categoryValue)
    frequencyDropdown:SetValue(frequencyValue)
    templateDropdown:SetValue(templateValue)

    titleBox:SetText(data.title or "")
    happenedBox.editBox:SetText(data.happened or "")
    expectedBox.editBox:SetText(data.expected or "")
    stepsBox.editBox:SetText(data.steps or "")
    launcherBox:SetText(data.launcher or "")
    graphicsBox:SetText(data.graphics or "")
    suppressDirty = false
    ClearDirty()
end

local function ApplyTemplate(templateId)
    templateValue = templateId or C.DEFAULT_TEMPLATE
    if templateValue == C.DEFAULT_TEMPLATE then
        return
    end

    local tpl = Addon.FindItemByValue(L("templates"), templateValue)
    if not tpl then
        return
    end

    suppressDirty = true
    if tpl.category then
        categoryValue = tpl.category
        categoryDropdown:SetValue(categoryValue)
    end
    happenedBox.editBox:SetText(tpl.happened or "")
    expectedBox.editBox:SetText(tpl.expected or "")
    stepsBox.editBox:SetText(tpl.steps or "1. ")
    suppressDirty = false
    MarkDirty()
    Addon.ShowMessage(L("templateApplied"), false)
end

-- Main Window ---------------------------------------------------------------

frame = CreateFrame("Frame", "EsteriaBugReportUI", UIParent)
frame:SetSize(C.UI_WIDTH, C.UI_HEIGHT)
frame:SetPoint("CENTER")
frame:SetFrameStrata("DIALOG")
frame:SetClampedToScreen(true)
frame:EnableMouse(true)
frame:SetMovable(true)
W.CreateBackdrop(frame, COLORS.background, COLORS.border)
frame:Hide()

frame:SetScript("OnShow", function()
    if activeTab == C.TAB_REPORT then
        titleBox:SetFocus()
    elseif activeTab == C.TAB_HISTORY then
        RefreshHistory()
    end
end)

local header = CreateFrame("Frame", nil, frame)
header:SetPoint("TOPLEFT", frame, "TOPLEFT", 7, -7)
header:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -7, -7)
header:SetHeight(66)
header:EnableMouse(true)
header:SetScript("OnMouseDown", function(_, button)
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

title = header:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", header, "TOPLEFT", 17, -13)
title:SetText(L("title"))
title:SetTextColor(COLORS.gold[1], COLORS.gold[2], COLORS.gold[3])

subtitle = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -5)
subtitle:SetText(L("subtitle"))
subtitle:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

local closeButton = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
closeButton:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -3, -3)
closeButton:SetScript("OnClick", function()
    frame:Hide()
end)

-- Tabs ----------------------------------------------------------------------

local tabBar = CreateFrame("Frame", nil, frame)
tabBar:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -80)
tabBar:SetSize(440, 30)

local function RefreshTabLabels()
    local keys = {C.TAB_REPORT, C.TAB_PREVIEW, C.TAB_HISTORY}
    local i
    for i = 1, #keys do
        local key = keys[i]
        local button = tabButtons[key]
        if button then
            if key == activeTab then
                button:SetText("|cffffd36b" .. button.label .. "|r")
            else
                button:SetText("|cffb7c2d4" .. button.label .. "|r")
            end
        end
    end
end

local function UpdateFooter()
    SetVisible(reportGenerate, activeTab == C.TAB_REPORT)
    SetVisible(reportSave, activeTab == C.TAB_REPORT)
    SetVisible(reportClear, activeTab == C.TAB_REPORT)
    SetVisible(previewBack, activeTab == C.TAB_PREVIEW)
    SetVisible(previewSelect, activeTab == C.TAB_PREVIEW)
    SetVisible(previewSave, activeTab == C.TAB_PREVIEW)
    SetVisible(historyNew, activeTab == C.TAB_HISTORY)
    SetVisible(historyClear, activeTab == C.TAB_HISTORY)
end

SetActiveTab = function(tab)
    activeTab = tab
    SetVisible(reportPanel, tab == C.TAB_REPORT)
    SetVisible(previewPanel, tab == C.TAB_PREVIEW)
    SetVisible(historyPanel, tab == C.TAB_HISTORY)
    RefreshTabLabels()
    UpdateFooter()
end

local function CreateTab(key, label, x, width)
    local button = W.CreateButton(tabBar, label, width, 26, function()
        SetActiveTab(key)
        if key == C.TAB_HISTORY then
            RefreshHistory()
        end
    end)
    button:SetPoint("TOPLEFT", tabBar, "TOPLEFT", x, 0)
    button.label = label
    tabButtons[key] = button
end

CreateTab(C.TAB_REPORT, L("tabReport"), 0, 134)
CreateTab(C.TAB_PREVIEW, L("tabPreview"), 142, 134)
CreateTab(C.TAB_HISTORY, L("tabHistory"), 284, 134)

-- Content Panels ------------------------------------------------------------

local function CreateContentPanel()
    local panel = CreateFrame("Frame", nil, frame)
    panel:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -116)
    panel:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -16, 54)
    W.CreateBackdrop(panel, COLORS.panel, {0.18, 0.23, 0.33, 1})
    return panel
end

reportPanel = CreateContentPanel()
previewPanel = CreateContentPanel()
historyPanel = CreateContentPanel()

-- Report Form ---------------------------------------------------------------

categoryLabel = W.CreateLabel(reportPanel, L("categoryLabel"), 15, -10)
frequencyLabel = W.CreateLabel(reportPanel, L("frequencyLabel"), 198, -10)
templateLabel = W.CreateLabel(reportPanel, L("templateLabel"), 376, -10)
langLabel = W.CreateLabel(reportPanel, L("langLabel"), 564, -10)

categoryDropdown = W.CreateDropdown(reportPanel, "EsteriaBugCategoryDropDown", function()
    return L("categories")
end, 150, 0, -23, categoryValue, function(value)
    categoryValue = value
    MarkDirty()
end)

frequencyDropdown = W.CreateDropdown(reportPanel, "EsteriaBugFrequencyDropDown", function()
    return L("frequencies")
end, 145, 183, -23, frequencyValue, function(value)
    frequencyValue = value
    MarkDirty()
end)

templateDropdown = W.CreateDropdown(reportPanel, "EsteriaBugTemplateDropDown", function()
    return L("templates")
end, 155, 361, -23, templateValue, ApplyTemplate)

langDropdown = W.CreateDropdown(reportPanel, "EsteriaBugLangDropDown", Addon.Languages, 150, 549, -23,
    Addon.GetLocaleCode(), function(value)
        if Addon.SetLocaleCode(value) then
            ApplyLocale()
        end
    end)

titleLabel = W.CreateLabel(reportPanel, L("titleLabel"), 15, -62)
titleBox = W.CreateTextInput(reportPanel, 735, 25, 180)
titleBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -78)

happenedLabel = W.CreateLabel(reportPanel, L("happenedLabel"), 15, -115)
expectedLabel = W.CreateLabel(reportPanel, L("expectedLabel"), 390, -115)
happenedBox = W.CreateTextArea(reportPanel, 360, 108, 3500)
happenedBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -132)
expectedBox = W.CreateTextArea(reportPanel, 360, 108, 3500)
expectedBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 390, -132)

stepsLabel = W.CreateLabel(reportPanel, L("stepsLabel"), 15, -252)
stepsBox = W.CreateTextArea(reportPanel, 735, 89, 3500)
stepsBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -269)
stepsBox.editBox:SetText("1. ")

launcherLabel = W.CreateLabel(reportPanel, L("launcherLabel"), 15, -370)
graphicsLabel = W.CreateLabel(reportPanel, L("graphicsLabel"), 390, -370)
launcherBox = W.CreateTextInput(reportPanel, 360, 25, 100)
launcherBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -386)
graphicsBox = W.CreateTextInput(reportPanel, 360, 25, 150)
graphicsBox:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 390, -386)

local function HookDirty(editBox, prevHandler)
    editBox:SetScript("OnTextChanged", function(self, isUserInput)
        if prevHandler then
            prevHandler(self, isUserInput)
        end
        if isUserInput then
            MarkDirty()
        end
    end)
end

HookDirty(titleBox)
HookDirty(happenedBox.editBox, happenedBox.editBox:GetScript("OnTextChanged"))
HookDirty(expectedBox.editBox, expectedBox.editBox:GetScript("OnTextChanged"))
HookDirty(stepsBox.editBox, stepsBox.editBox:GetScript("OnTextChanged"))
HookDirty(launcherBox)
HookDirty(graphicsBox)

W.BindTabChain({titleBox, happenedBox.editBox, expectedBox.editBox, stepsBox.editBox, launcherBox, graphicsBox})

contextLabel = W.CreateLabel(reportPanel, L("contextLabel"), 15, -424)
environmentHint = reportPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
environmentHint:SetPoint("TOPLEFT", reportPanel, "TOPLEFT", 15, -442)
environmentHint:SetWidth(730)
environmentHint:SetJustifyH("LEFT")
environmentHint:SetText(L("contextHint"))
environmentHint:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

-- Preview Panel -------------------------------------------------------------

previewLabel = W.CreateLabel(previewPanel, L("previewTitle"), 15, -12)

previewCounter = previewPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
previewCounter:SetPoint("TOPRIGHT", previewPanel, "TOPRIGHT", -16, -12)
previewCounter:SetText(string.format(L("counterFormat"), 0))
previewCounter:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

previewBox = W.CreateTextArea(previewPanel, 744, 462, 10000)
previewBox:SetPoint("TOPLEFT", previewPanel, "TOPLEFT", 12, -32)
previewBox.editBox:SetText(L("previewPlaceholder"))

local previewUpdating = false
previewBox.editBox:SetScript("OnTextChanged", function(self, isUserInput)
    local nextHeight = W.EstimateEditBoxHeight(self, 450)
    if nextHeight ~= self:GetHeight() then
        self:SetHeight(nextHeight)
        previewBox.scrollFrame:UpdateScrollChildRect()
    end
    if not previewUpdating and isUserInput then
        local currentText = self:GetText() or ""
        if currentText ~= L("previewPlaceholder") then
            generatedReport = currentText
            UpdateCounter()
            MarkDirty()
        end
    end
end)

-- Draft History Panel -------------------------------------------------------

historyInfo = historyPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
historyInfo:SetPoint("TOPLEFT", historyPanel, "TOPLEFT", 15, -14)
historyInfo:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

historySearchBox = W.CreateTextInput(historyPanel, 210, 22, 80)
historySearchBox:SetPoint("TOPRIGHT", historyPanel, "TOPRIGHT", -30, -9)
historySearchBox:SetScript("OnTextChanged", function()
    RefreshHistory()
end)

searchLabel = historyPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
searchLabel:SetPoint("RIGHT", historySearchBox, "LEFT", -8, 0)
searchLabel:SetText(L("searchLabel"))
searchLabel:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

local historyScroll = CreateFrame("ScrollFrame", "EsteriaBugHistoryScroll", historyPanel, "UIPanelScrollFrameTemplate")
historyScroll:SetPoint("TOPLEFT", historyPanel, "TOPLEFT", 10, -40)
historyScroll:SetPoint("BOTTOMRIGHT", historyPanel, "BOTTOMRIGHT", -30, 10)
local historyContent = CreateFrame("Frame", nil, historyScroll)
historyContent:SetSize(720, 1)
historyScroll:SetScrollChild(historyContent)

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
    return L("draftUntitled")
end

local function DraftMatchesQuery(draft, query)
    if query == "" then
        return true
    end
    local titleMatch = string.find(string.lower(GetDraftTitle(draft)), query, 1, true)
    local timeMatch = draft.time and string.find(string.lower(tostring(draft.time)), query, 1, true)
    local textMatch = draft.text and string.find(string.lower(draft.text), query, 1, true)
    return titleMatch or timeMatch or textMatch
end

RefreshHistory = function()
    local DB = Addon.GetDB()
    local total = #DB.drafts
    local query = string.lower(Addon.Trim(historySearchBox:GetText()))

    local filtered = {}
    local i
    for i = 1, total do
        local draft = DB.drafts[i]
        if DraftMatchesQuery(draft, query) then
            table.insert(filtered, {
                index = i,
                draft = draft
            })
        end
    end

    historyInfo:SetText(string.format(L("historyInfo"), total, C.MAX_DRAFTS))
    historyContent:SetHeight(math.max(#filtered * 43, 1))

    for i = 1, math.max(#filtered, #historyRows) do
        local row = historyRows[i]
        if not row then
            row = CreateFrame("Frame", nil, historyContent)
            row:SetSize(700, 39)
            W.CreateBackdrop(row, COLORS.panelAlt, {0.18, 0.23, 0.33, 1})

            row.label = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            row.label:SetPoint("LEFT", row, "LEFT", 10, 0)
            row.label:SetWidth(425)
            row.label:SetJustifyH("LEFT")

            row.loadButton = W.CreateButton(row, L("loadBtn"), 72, 24, function()
                local draft = Addon.GetDB().drafts[row.draftIndex]
                if not draft then
                    return
                end
                if type(draft.form) == "table" then
                    ApplyFormData(draft.form)
                    currentEnvironment = draft.environment or Addon.CapturePlayerData(false)
                    generatedReport = draft.text or ""
                    if generatedReport ~= "" then
                        UpdatePreview()
                        SetActiveTab(C.TAB_PREVIEW)
                    else
                        SetActiveTab(C.TAB_REPORT)
                    end
                else
                    generatedReport = draft.text or ""
                    UpdatePreview()
                    SetActiveTab(C.TAB_PREVIEW)
                end
                ClearDirty()
                Addon.ShowMessage(L("draftLoaded"), false)
            end)
            row.loadButton:SetPoint("RIGHT", row, "RIGHT", -160, 0)

            row.dupButton = W.CreateButton(row, L("duplicateBtn"), 72, 24, function()
                local draft = Addon.GetDB().drafts[row.draftIndex]
                if not draft then
                    return
                end
                if type(draft.form) == "table" then
                    ApplyFormData(draft.form)
                else
                    ClearForm()
                    titleBox:SetText(GetDraftTitle(draft))
                end
                currentEnvironment = nil
                generatedReport = ""
                UpdatePreview()
                SetActiveTab(C.TAB_REPORT)
                MarkDirty()
                titleBox:SetFocus()
                Addon.ShowMessage(L("draftDuplicated"), false)
            end, function()
                return L("tooltipDuplicate")
            end)
            row.dupButton:SetPoint("RIGHT", row, "RIGHT", -84, 0)

            row.deleteButton = W.CreateButton(row, L("deleteBtn"), 72, 24, function()
                local drafts = Addon.GetDB().drafts
                if drafts[row.draftIndex] then
                    table.remove(drafts, row.draftIndex)
                    RefreshHistory()
                    Addon.ShowMessage(L("draftDeleted"), false)
                end
            end)
            row.deleteButton:SetPoint("RIGHT", row, "RIGHT", -8, 0)

            historyRows[i] = row
        end

        if i <= #filtered then
            local entry = filtered[i]
            local draft = entry.draft
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", historyContent, "TOPLEFT", 0, -((i - 1) * 43))
            row.draftIndex = entry.index
            row.loadButton:SetText(L("loadBtn"))
            row.dupButton:SetText(L("duplicateBtn"))
            row.deleteButton:SetText(L("deleteBtn"))
            row.label:SetText(GetDraftTitle(draft) .. "  |cff8794aa·  " .. tostring(draft.time or L("unknownDate")) ..
                                  "|r")
            row:Show()
        else
            row:Hide()
        end
    end

    historyScroll:UpdateScrollChildRect()
end

-- Report Actions ------------------------------------------------------------

UpdateCounter = function()
    local count = Addon.Utf8Length(generatedReport)
    local message = string.format(L("counterFormat"), count)
    if count > 2000 then
        previewCounter:SetText("|cffff5555" .. message .. L("counterOverLimit") .. "|r")
    else
        previewCounter:SetText("|cff8dd9a7" .. message .. "|r")
    end
end

UpdatePreview = function()
    previewUpdating = true
    if generatedReport and generatedReport ~= "" then
        previewBox.editBox:SetText(generatedReport)
    else
        previewBox.editBox:SetText(L("previewPlaceholder"))
    end
    previewUpdating = false
    previewBox.scrollFrame:SetVerticalScroll(0)
    UpdateCounter()
end

local function GeneratePreview()
    local form = GetFormData()
    if not Addon.IsNonEmpty(form.title) then
        Addon.ShowMessage(L("needTitle"), true)
        titleBox:SetFocus()
        return false
    end
    if not Addon.IsNonEmpty(form.happened) then
        Addon.ShowMessage(L("needHappened"), true)
        happenedBox.editBox:SetFocus()
        return false
    end

    currentEnvironment = Addon.CapturePlayerData(true)
    generatedReport = Addon.BuildReport(form, currentEnvironment)
    UpdatePreview()
    SetActiveTab(C.TAB_PREVIEW)
    Addon.ShowMessage(L("previewGenerated"), false)
    return true
end

local function SaveDraft()
    local form = GetFormData()
    local hasFormContent = Addon.IsNonEmpty(form.title) or Addon.IsNonEmpty(form.happened) or
                               Addon.IsNonEmpty(form.expected)
    local hasPreviewContent = Addon.IsNonEmpty(generatedReport)

    if not hasFormContent and not hasPreviewContent then
        Addon.ShowMessage(L("draftEmpty"), true)
        return
    end

    local environment = currentEnvironment or Addon.CapturePlayerData(true)
    local report = generatedReport
    if report == "" and (Addon.IsNonEmpty(form.title) or Addon.IsNonEmpty(form.happened)) then
        report = Addon.BuildReport(form, environment)
    end
    report = Addon.TrimDraftText(report)

    local DB = Addon.GetDB()
    local entry = {
        id = Addon.NextDraftId(),
        savedAt = time and time() or 0,
        title = Addon.SafeValue(form.title, L("draftUntitled")),
        time = Addon.GetFormattedTimestamp(),
        text = report,
        form = form,
        environment = environment
    }

    table.insert(DB.drafts, 1, entry)
    while #DB.drafts > C.MAX_DRAFTS do
        table.remove(DB.drafts)
    end

    currentEnvironment = environment
    generatedReport = report
    ClearDirty()
    RefreshHistory()
    if report ~= "" then
        UpdatePreview()
    end
    Addon.ShowMessage(L("draftSaved"), false)
end

ClearForm = function()
    ClearAllFocus()
    suppressDirty = true
    categoryValue = C.DEFAULT_CATEGORY
    frequencyValue = C.DEFAULT_FREQUENCY
    templateValue = C.DEFAULT_TEMPLATE

    categoryDropdown:SetValue(categoryValue)
    frequencyDropdown:SetValue(frequencyValue)
    templateDropdown:SetValue(templateValue)

    titleBox:SetText("")
    happenedBox.editBox:SetText("")
    expectedBox.editBox:SetText("")
    stepsBox.editBox:SetText("1. ")
    launcherBox:SetText("")
    graphicsBox:SetText("")
    suppressDirty = false

    generatedReport = ""
    currentEnvironment = nil
    ClearDirty()
    UpdatePreview()
    SetActiveTab(C.TAB_REPORT)
    titleBox:SetFocus()
end

-- Clear History Confirmation Dialog -----------------------------------------

StaticPopupDialogs["ESTERIABUG_CLEAR_HISTORY"] = {
    text = L("clearHistoryConfirm"),
    button1 = L("confirmYes"),
    button2 = L("confirmNo"),
    OnAccept = function()
        Addon.GetDB().drafts = {}
        RefreshHistory()
        Addon.ShowMessage(L("historyCleared"), false)
    end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3
}

-- Footer Buttons ------------------------------------------------------------

reportGenerate = W.CreateButton(frame, L("generateBtn"), 150, 26, GeneratePreview, function()
    return L("tooltipGenerate")
end)
reportGenerate:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -330, 16)

reportSave = W.CreateButton(frame, L("saveBtn"), 130, 26, SaveDraft, function()
    return L("tooltipSave")
end)
reportSave:SetPoint("RIGHT", reportGenerate, "LEFT", -8, 0)

reportClear = W.CreateButton(frame, L("clearBtn"), 90, 26, ClearForm, function()
    return L("tooltipClear")
end)
reportClear:SetPoint("RIGHT", reportSave, "LEFT", -8, 0)

previewBack = W.CreateButton(frame, L("backBtn"), 150, 26, function()
    SetActiveTab(C.TAB_REPORT)
end)
previewBack:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -330, 16)

previewSelect = W.CreateButton(frame, L("selectBtn"), 130, 26, function()
    previewBox.editBox:SetFocus()
    previewBox.editBox:HighlightText()
    Addon.ShowMessage(L("textSelected"), false)
end, function()
    return L("tooltipSelect")
end)
previewSelect:SetPoint("RIGHT", previewBack, "LEFT", -8, 0)

previewSave = W.CreateButton(frame, L("saveBtn"), 130, 26, SaveDraft, function()
    return L("tooltipSave")
end)
previewSave:SetPoint("RIGHT", previewSelect, "LEFT", -8, 0)

historyNew = W.CreateButton(frame, L("newReportBtn"), 130, 26, function()
    ClearForm()
end)
historyNew:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -160, 16)

historyClear = W.CreateButton(frame, L("clearHistoryBtn"), 130, 26, function()
    if #Addon.GetDB().drafts == 0 then
        return
    end
    StaticPopup_Show("ESTERIABUG_CLEAR_HISTORY")
end)
historyClear:SetPoint("RIGHT", historyNew, "LEFT", -8, 0)

local footerHint = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
footerHint:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 20, 23)
footerHint:SetText("/bug  ·  /bugreport  ·  /buglang")
footerHint:SetTextColor(COLORS.muted[1], COLORS.muted[2], COLORS.muted[3])

-- Localization Sync ---------------------------------------------------------

ApplyLocale = function()
    UpdateTitleDirtyState()
    subtitle:SetText(L("subtitle"))

    tabButtons[C.TAB_REPORT].label = L("tabReport")
    tabButtons[C.TAB_PREVIEW].label = L("tabPreview")
    tabButtons[C.TAB_HISTORY].label = L("tabHistory")
    RefreshTabLabels()

    langLabel:SetText(L("langLabel"))
    categoryLabel:SetText(L("categoryLabel"))
    frequencyLabel:SetText(L("frequencyLabel"))
    templateLabel:SetText(L("templateLabel"))
    titleLabel:SetText(L("titleLabel"))
    happenedLabel:SetText(L("happenedLabel"))
    expectedLabel:SetText(L("expectedLabel"))
    stepsLabel:SetText(L("stepsLabel"))
    launcherLabel:SetText(L("launcherLabel"))
    graphicsLabel:SetText(L("graphicsLabel"))
    contextLabel:SetText(L("contextLabel"))
    environmentHint:SetText(L("contextHint"))
    previewLabel:SetText(L("previewTitle"))
    searchLabel:SetText(L("searchLabel"))

    langDropdown:SetValue(Addon.GetLocaleCode())
    categoryDropdown:RefreshText()
    frequencyDropdown:RefreshText()
    templateDropdown:RefreshText()

    reportGenerate:SetText(L("generateBtn"))
    reportSave:SetText(L("saveBtn"))
    reportClear:SetText(L("clearBtn"))
    previewBack:SetText(L("backBtn"))
    previewSelect:SetText(L("selectBtn"))
    previewSave:SetText(L("saveBtn"))
    historyNew:SetText(L("newReportBtn"))
    historyClear:SetText(L("clearHistoryBtn"))

    local popup = StaticPopupDialogs["ESTERIABUG_CLEAR_HISTORY"]
    if popup then
        popup.text = L("clearHistoryConfirm")
        popup.button1 = L("confirmYes")
        popup.button2 = L("confirmNo")
    end

    BINDING_HEADER_ESTERIABUG = L("bindingHeader")
    BINDING_NAME_ESTERIABUG_TOGGLE = L("bindingToggle")
    BINDING_NAME_ESTERIABUG_NEW = L("bindingNew")

    if generatedReport ~= "" and currentEnvironment then
        generatedReport = Addon.BuildReport(GetFormData(), currentEnvironment)
    end

    UpdatePreview()
    RefreshHistory()
end

-- Public API & Initialization -----------------------------------------------

function Addon.ToggleUI()
    if frame:IsShown() then
        frame:Hide()
    else
        frame:Show()
    end
end

function Addon.OpenNewReport()
    frame:Show()
    ClearForm()
end

function Addon.OpenHistory()
    frame:Show()
    SetActiveTab(C.TAB_HISTORY)
    RefreshHistory()
end

function Addon.SetDraftTitle(text)
    frame:Show()
    SetActiveTab(C.TAB_REPORT)
    titleBox:SetText(Addon.Trim(text))
    MarkDirty()
    titleBox:SetFocus()
end

Addon.SetActiveTab = SetActiveTab
Addon.RefreshHistory = RefreshHistory
Addon.ClearForm = ClearForm
Addon.ApplyLocale = ApplyLocale

ApplyLocale()
SetActiveTab(C.TAB_REPORT)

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
