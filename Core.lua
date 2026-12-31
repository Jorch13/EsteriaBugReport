--[[
    Esteria Bug Report - Core
    Version: 2.2.0
    Target: World of Warcraft 3.3.5a (Interface 30300)
]] if type(EsteriaBugDB) ~= "table" then
    EsteriaBugDB = {}
end
if type(EsteriaBugDB.drafts) ~= "table" then
    EsteriaBugDB.drafts = {}
end
if type(EsteriaBugDB.minimap) ~= "table" then
    EsteriaBugDB.minimap = {
        angle = 220,
        hide = false
    }
end

local DB = EsteriaBugDB

-- Explicit migration from v1 drafts without form/savedAt fields
if type(DB.version) ~= "number" or DB.version < 2 then
    local i
    for i = 1, #DB.drafts do
        local draft = DB.drafts[i]
        if type(draft) == "table" then
            if type(draft.form) ~= "table" then
                draft.form = {
                    title = draft.title or ""
                }
            end
            if not draft.savedAt then
                draft.savedAt = 0
            end
        end
    end
    DB.version = 2
end

EsteriaBugReport = EsteriaBugReport or {}
local Addon = EsteriaBugReport

local LOCALES = Addon.Locales or {}

Addon.Constants = {
    MAX_DRAFTS = 25,
    MAX_DRAFT_TEXT_BYTES = 8192,
    UI_WIDTH = 800,
    UI_HEIGHT = 680,
    ENV_CACHE_TTL = 5,
    DEFAULT_CATEGORY = "gameplay",
    DEFAULT_FREQUENCY = "always",
    DEFAULT_TEMPLATE = "custom",
    TAB_REPORT = "report",
    TAB_PREVIEW = "preview",
    TAB_HISTORY = "history"
}

Addon.COLORS = {
    background = {0.035, 0.045, 0.075, 0.98},
    panel = {0.065, 0.080, 0.125, 0.97},
    panelAlt = {0.085, 0.105, 0.160, 0.95},
    border = {0.34, 0.29, 0.20, 1},
    gold = {0.88, 0.69, 0.32, 1},
    text = {0.88, 0.90, 0.95, 1},
    muted = {0.55, 0.61, 0.72, 1},
    green = {0.35, 0.82, 0.56, 1},
    red = {1, 0.32, 0.30, 1}
}

function Addon.DetectLocale()
    local clientLocale = GetLocale and GetLocale() or "enUS"
    if clientLocale == "esMX" or clientLocale == "esES" then
        return "esES"
    end
    if clientLocale == "enGB" or clientLocale == "enUS" then
        return "enUS"
    end
    if LOCALES[clientLocale] then
        return clientLocale
    end
    return "enUS"
end

local currentLocale = DB.locale
if not LOCALES[currentLocale] then
    currentLocale = Addon.DetectLocale()
    DB.locale = currentLocale
end

function Addon.GetLocaleCode()
    return currentLocale
end

function Addon.SetLocaleCode(locale)
    if LOCALES[locale] then
        currentLocale = locale
        DB.locale = locale
        return true
    end
    return false
end

function Addon.L(key)
    local dict = LOCALES[currentLocale] or LOCALES.enUS or LOCALES.esES or {}
    if dict[key] ~= nil then
        return dict[key]
    end
    if LOCALES.enUS and LOCALES.enUS[key] ~= nil then
        return LOCALES.enUS[key]
    end
    return LOCALES.esES and LOCALES.esES[key] or key
end

function Addon.GetDB()
    return DB
end

function Addon.Trim(value)
    value = tostring(value or "")
    value = string.gsub(value, "\r\n", "\n")
    value = string.gsub(value, "\r", "\n")
    value = string.gsub(value, "^%s+", "")
    value = string.gsub(value, "%s+$", "")
    return value
end

function Addon.IsNonEmpty(value)
    return Addon.Trim(value) ~= ""
end

function Addon.Utf8Length(value)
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

function Addon.SafeValue(value, fallback)
    value = Addon.Trim(value)
    if value == "" then
        return fallback or Addon.L("notIndicated")
    end
    return value
end

function Addon.FindItemByValue(items, value)
    if type(items) ~= "table" then
        return nil
    end
    local i
    for i = 1, #items do
        if items[i].value == value then
            return items[i]
        end
    end
    return nil
end

function Addon.FindLabel(items, value)
    if type(items) ~= "table" then
        return tostring(value or "")
    end
    local item = Addon.FindItemByValue(items, value)
    if item then
        return item.label
    end
    return items[1] and items[1].label or tostring(value or "")
end

function Addon.GetFormattedTimestamp()
    if date then
        return date("%Y-%m-%d %H:%M:%S")
    end
    return Addon.L("unknownDate")
end

function Addon.NextDraftId()
    DB.nextDraftId = (DB.nextDraftId or 0) + 1
    local now = time and time() or 0
    return tostring(now) .. "-" .. tostring(DB.nextDraftId)
end

function Addon.ShowMessage(message, isError)
    local color = isError and Addon.COLORS.red or Addon.COLORS.green
    if UIErrorsFrame and UIErrorsFrame.AddMessage then
        UIErrorsFrame:AddMessage(message, color[1], color[2], color[3], 1)
    elseif DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cffd9ad55Esteria Bug Report:|r " .. message)
    end
end
