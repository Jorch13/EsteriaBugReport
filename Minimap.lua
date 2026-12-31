--[[
    Esteria Bug Report - Minimap Button
    Target: World of Warcraft 3.3.5a (Interface 30300)
]] local Addon = EsteriaBugReport
local L = Addon.L

if not Minimap then
    return
end

local button = CreateFrame("Button", "EsteriaBugMinimapButton", Minimap)
button:SetSize(31, 31)
button:SetFrameStrata("MEDIUM")
button:SetFrameLevel(8)
button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
button:RegisterForDrag("LeftButton")

local overlay = button:CreateTexture(nil, "OVERLAY")
overlay:SetSize(53, 53)
overlay:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
overlay:SetPoint("TOPLEFT", button, "TOPLEFT", 0, 0)

local background = button:CreateTexture(nil, "BACKGROUND")
background:SetSize(20, 20)
background:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
background:SetPoint("TOPLEFT", button, "TOPLEFT", 7, -5)

local icon = button:CreateTexture(nil, "ARTWORK")
icon:SetSize(18, 18)
icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
icon:SetPoint("TOPLEFT", button, "TOPLEFT", 7, -6)

local function UpdatePosition()
    local minimapDB = Addon.GetDB().minimap
    local angle = tonumber(minimapDB.angle) or 220
    local rad = math.rad(angle)
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", math.cos(rad) * 80, math.sin(rad) * 80)
end

local function ApplyVisibility()
    if Addon.GetDB().minimap.hide then
        button:Hide()
    else
        button:Show()
    end
end

button:SetScript("OnClick", function(_, mouseButton)
    if mouseButton == "RightButton" then
        if Addon.OpenNewReport then
            Addon.OpenNewReport()
        end
    else
        if Addon.ToggleUI then
            Addon.ToggleUI()
        end
    end
end)

button:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", function()
        local mx, my = GetCursorPosition()
        local scale = Minimap:GetEffectiveScale()
        local cx, cy = Minimap:GetCenter()
        if cx and cy then
            local angle = math.deg(math.atan2((my / scale) - cy, (mx / scale) - cx))
            Addon.GetDB().minimap.angle = angle
            UpdatePosition()
        end
    end)
end)

button:SetScript("OnDragStop", function(self)
    self:SetScript("OnUpdate", nil)
end)

button:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(L("minimapTooltipTitle"), 0.88, 0.69, 0.32)
    GameTooltip:AddLine(L("minimapTooltipLeft"), 1, 1, 1)
    GameTooltip:AddLine(L("minimapTooltipRight"), 1, 1, 1)
    GameTooltip:AddLine(L("minimapTooltipDrag"), 0.65, 0.70, 0.80)
    GameTooltip:Show()
end)

button:SetScript("OnLeave", function()
    GameTooltip:Hide()
end)

function Addon.ToggleMinimap()
    local minimapDB = Addon.GetDB().minimap
    minimapDB.hide = not minimapDB.hide
    ApplyVisibility()
    if minimapDB.hide then
        Addon.ShowMessage(L("minimapHidden"), false)
    else
        Addon.ShowMessage(L("minimapShown"), false)
    end
end

UpdatePosition()
ApplyVisibility()
