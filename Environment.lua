--[[
    Esteria Bug Report - Environment Capture
    Target: World of Warcraft 3.3.5a (Interface 30300)
]] local Addon = EsteriaBugReport
local L = Addon.L

local cachedEnvironment = nil
local cachedAt = 0

local function ExtractNpcIdFromGuid(guid)
    if type(guid) ~= "string" or string.len(guid) < 12 then
        return nil
    end
    -- WotLK 3.3.5a GUID format: 0xF130xxxxxxYYYYYY (chars 7-12 = 24-bit entry ID)
    local unitType = tonumber(string.sub(guid, 5, 5), 16)
    if unitType == 3 or unitType == 5 then
        local npcId = tonumber(string.sub(guid, 7, 12), 16)
        if npcId and npcId > 0 then
            return npcId
        end
    end
    return nil
end

local function CaptureTargetData()
    if not UnitExists or not UnitExists("target") then
        return nil
    end
    local name = UnitName and UnitName("target") or L("unknown")
    local level = UnitLevel and UnitLevel("target") or 0
    local isPlayer = UnitIsPlayer and UnitIsPlayer("target") or false
    local guid = UnitGUID and UnitGUID("target") or nil
    local npcId = (not isPlayer) and ExtractNpcIdFromGuid(guid) or nil

    return {
        name = name,
        level = level,
        isPlayer = isPlayer,
        npcId = npcId
    }
end

local function CaptureActiveAddons()
    if not GetNumAddOns or not GetAddOnInfo then
        return 0, {}
    end

    local total = GetNumAddOns()
    local activeNames = {}
    local activeCount = 0
    local i

    for i = 1, total do
        local name, _, _, enabled = GetAddOnInfo(i)
        local loaded = IsAddOnLoaded and IsAddOnLoaded(i)
        if loaded or (enabled and enabled ~= 0) then
            activeCount = activeCount + 1
            if name and #activeNames < 6 then
                table.insert(activeNames, name)
            end
        end
    end

    return activeCount, activeNames
end

function Addon.CapturePlayerData(forceRefresh)
    local now = time and time() or 0
    if not forceRefresh and cachedEnvironment and (now - cachedAt) < Addon.Constants.ENV_CACHE_TTL then
        return cachedEnvironment
    end

    local classLocalized, classToken = nil, nil
    if UnitClass then
        classLocalized, classToken = UnitClass("player")
    end

    local data = {
        character = (UnitName and UnitName("player")) or L("unknown"),
        level = (UnitLevel and UnitLevel("player")) or 0,
        race = (UnitRace and UnitRace("player")) or L("unknownFem"),
        class = classLocalized or L("unknownFem"),
        classToken = classToken,
        realm = (GetRealmName and GetRealmName()) or L("unknown"),
        zone = (GetRealZoneText and GetRealZoneText()) or L("unknownFem"),
        subzone = (GetSubZoneText and GetSubZoneText()) or "",
        coordinates = "N/A",
        mapID = 0,
        target = CaptureTargetData(),
        client = L("unknown"),
        resolution = L("notAvailable"),
        windowMode = nil,
        farclip = nil,
        latencyHome = nil,
        latencyWorld = nil,
        fps = nil,
        addonsCount = 0,
        addonsSample = {}
    }

    if data.subzone ~= "" and data.subzone ~= data.zone then
        data.zone = data.zone .. " - " .. data.subzone
    end

    -- Read coordinates safely without hijacking an open WorldMapFrame
    local x, y
    if GetPlayerMapPosition then
        x, y = GetPlayerMapPosition("player")
    end

    if (not x or not y or (x == 0 and y == 0)) and not (WorldMapFrame and WorldMapFrame:IsShown()) then
        local previousMap = (GetCurrentMapAreaID and GetCurrentMapAreaID()) or 0
        local previousLevel = (GetCurrentMapDungeonLevel and GetCurrentMapDungeonLevel()) or 0

        if SetMapToCurrentZone then
            SetMapToCurrentZone()
        end
        if GetPlayerMapPosition then
            x, y = GetPlayerMapPosition("player")
        end
        if GetCurrentMapAreaID then
            data.mapID = GetCurrentMapAreaID() or 0
        end

        if previousMap > 0 and SetMapByID then
            SetMapByID(previousMap)
            if previousLevel > 0 and SetDungeonMapLevel then
                SetDungeonMapLevel(previousLevel)
            end
        end
    elseif GetCurrentMapAreaID then
        data.mapID = GetCurrentMapAreaID() or 0
    end

    if x and y and (x > 0 or y > 0) then
        data.coordinates = string.format("%.1f, %.1f", x * 100, y * 100)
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
        local gxWindow = GetCVar("gxWindow")
        if gxWindow == "1" then
            data.windowMode = "windowed"
        elseif gxWindow == "0" then
            data.windowMode = "fullscreen"
        end
        local farclip = GetCVar("farclip")
        if farclip and farclip ~= "" then
            data.farclip = farclip
        end
    end

    if GetNetStats then
        local _, _, latencyHome, latencyWorld = GetNetStats()
        data.latencyHome = latencyHome
        data.latencyWorld = latencyWorld
    end

    if GetFramerate then
        data.fps = GetFramerate()
    end

    data.addonsCount, data.addonsSample = CaptureActiveAddons()

    cachedEnvironment = data
    cachedAt = now
    return data
end
