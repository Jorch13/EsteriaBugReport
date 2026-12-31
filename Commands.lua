--[[
    Esteria Bug Report - Slash Commands
    Target: World of Warcraft 3.3.5a (Interface 30300)
]] local Addon = EsteriaBugReport
local L = Addon.L

SLASH_EBR1 = "/bug"
SLASH_EBR2 = "/ebr"
SLASH_EBR3 = "/bugreport"
SlashCmdList["EBR"] = function(msg)
    local raw = Addon.Trim(msg)
    local lower = string.lower(raw)

    if lower == "history" or lower == "historial" then
        if Addon.OpenHistory then
            Addon.OpenHistory()
        end
        return
    end

    if lower == "new" or lower == "nuevo" then
        if Addon.OpenNewReport then
            Addon.OpenNewReport()
        end
        return
    end

    if lower == "minimap" or lower == "minimapa" then
        if Addon.ToggleMinimap then
            Addon.ToggleMinimap()
        end
        return
    end

    if raw ~= "" then
        if Addon.SetDraftTitle then
            Addon.SetDraftTitle(raw)
        end
        return
    end

    if Addon.ToggleUI then
        Addon.ToggleUI()
    end
end

SLASH_EBR_LANG1 = "/buglang"
SlashCmdList["EBR_LANG"] = function(msg)
    local key = string.lower(Addon.Trim(msg))
    local map = {
        es = "esES",
        eses = "esES",
        spanish = "esES",
        en = "enUS",
        enus = "enUS",
        english = "enUS",
        ru = "ruRU",
        ruru = "ruRU",
        russian = "ruRU"
    }
    local target = map[key]
    if not target or not Addon.SetLocaleCode(target) then
        Addon.ShowMessage(L("langUsage"), false)
        return
    end
    if Addon.ApplyLocale then
        pcall(Addon.ApplyLocale)
    end
    Addon.ShowMessage(string.format(L("langChanged"), target), false)
end
