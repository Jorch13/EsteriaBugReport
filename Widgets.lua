--[[
    Esteria Bug Report - UI Widgets
    Target: World of Warcraft 3.3.5a (Interface 30300)
]] local Addon = EsteriaBugReport
local COLORS = Addon.COLORS

local Widgets = {}
Addon.Widgets = Widgets

function Widgets.EstimateEditBoxHeight(editBox, minHeight)
    local lines = 1
    if editBox.GetNumLines then
        local numLines = editBox:GetNumLines()
        if numLines and numLines > 0 then
            lines = numLines
        end
    else
        local text = editBox:GetText() or ""
        for _ in string.gmatch(text, "\n") do
            lines = lines + 1
        end
    end
    return math.max(minHeight, (lines * 14) + 24)
end

function Widgets.CreateBackdrop(parent, background, border)
    parent:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true,
        tileSize = 16,
        edgeSize = 12,
        insets = {
            left = 3,
            right = 3,
            top = 3,
            bottom = 3
        }
    })
    parent:SetBackdropColor(background[1], background[2], background[3], background[4])
    local edge = border or COLORS.border
    parent:SetBackdropBorderColor(edge[1], edge[2], edge[3], edge[4])
end

function Widgets.CreateLabel(parent, text, x, y, font, color)
    local label = parent:CreateFontString(nil, "OVERLAY", font or "GameFontNormalSmall")
    label:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
    label:SetText(text)
    local c = color or COLORS.gold
    label:SetTextColor(c[1], c[2], c[3], c[4])
    return label
end

function Widgets.SetTooltip(widget, tooltipProvider)
    widget.tooltipProvider = tooltipProvider
    widget:SetScript("OnEnter", function(self)
        local text = type(self.tooltipProvider) == "function" and self.tooltipProvider() or self.tooltipProvider
        if text and text ~= "" then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:SetText(text, 1, 1, 1, 1, true)
            GameTooltip:Show()
        end
    end)
    widget:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)
end

function Widgets.CreateButton(parent, text, width, height, onClick, tooltipProvider)
    local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    button:SetSize(width, height)
    button:SetText(text)
    button:SetScript("OnClick", onClick)
    if tooltipProvider then
        Widgets.SetTooltip(button, tooltipProvider)
    end
    return button
end

function Widgets.CreateTextInput(parent, width, height, maxLetters)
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

function Widgets.CreateTextArea(parent, width, height, maxLetters)
    local shell = CreateFrame("Frame", nil, parent)
    shell:SetSize(width, height)
    Widgets.CreateBackdrop(shell, COLORS.panelAlt, {0.22, 0.27, 0.36, 1})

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
        local nextHeight = Widgets.EstimateEditBoxHeight(self, height - 12)
        if nextHeight ~= self:GetHeight() then
            self:SetHeight(nextHeight)
            scroll:UpdateScrollChildRect()
        end
    end)

    scroll:SetScrollChild(edit)
    scroll:SetScript("OnMouseWheel", function(self, delta)
        local nextValue = self:GetVerticalScroll() - (delta * 32)
        local maxValue = self:GetVerticalScrollRange()
        if nextValue < 0 then
            nextValue = 0
        end
        if nextValue > maxValue then
            nextValue = maxValue
        end
        self:SetVerticalScroll(nextValue)
    end)

    shell.editBox = edit
    shell.scrollFrame = scroll
    return shell
end

function Widgets.CreateDropdown(parent, name, itemsProvider, width, x, y, initialValue, onChanged)
    local dropdown = CreateFrame("Frame", name, parent, "UIDropDownMenuTemplate")
    dropdown:SetPoint("TOPLEFT", parent, "TOPLEFT", x - 16, y)
    UIDropDownMenu_SetWidth(dropdown, width)

    local selected = initialValue
    local function GetItems()
        if type(itemsProvider) == "function" then
            return itemsProvider()
        end
        return itemsProvider
    end

    UIDropDownMenu_Initialize(dropdown, function(self, level)
        local items = GetItems()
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
    UIDropDownMenu_SetText(dropdown, Addon.FindLabel(GetItems(), selected))

    dropdown.SetValue = function(self, value)
        selected = value
        UIDropDownMenu_SetSelectedValue(self, value)
        UIDropDownMenu_SetText(self, Addon.FindLabel(GetItems(), value))
    end
    dropdown.RefreshText = function()
        UIDropDownMenu_SetSelectedValue(dropdown, selected)
        UIDropDownMenu_SetText(dropdown, Addon.FindLabel(GetItems(), selected))
    end
    dropdown.GetValue = function()
        return selected
    end
    return dropdown
end

function Widgets.BindTabChain(editBoxes)
    local count = #editBoxes
    local i
    for i = 1, count do
        local current = editBoxes[i]
        local nextIndex = (i % count) + 1
        local prevIndex = ((i - 2) % count) + 1
        current:SetScript("OnTabPressed", function(self)
            self:ClearFocus()
            if IsShiftKeyDown and IsShiftKeyDown() then
                editBoxes[prevIndex]:SetFocus()
            else
                editBoxes[nextIndex]:SetFocus()
            end
        end)
    end
end
