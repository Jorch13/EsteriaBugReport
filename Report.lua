--[[
    Esteria Bug Report - Markdown Report Builder
    Target: World of Warcraft 3.3.5a (Interface 30300)
]] local Addon = EsteriaBugReport
local L = Addon.L

local function BuildTargetText(target)
    if type(target) ~= "table" then
        return nil
    end
    local levelText = (target.level and target.level > 0) and tostring(target.level) or L("envTargetBoss")
    if target.isPlayer then
        return string.format("%s (%s, %s %s)", Addon.SafeValue(target.name, L("unknown")), L("envTargetPlayer"),
            L("envLevel"), levelText)
    elseif target.npcId then
        return string.format("%s (%s %s, NPC #%d)", Addon.SafeValue(target.name, L("unknown")), L("envLevel"),
            levelText, target.npcId)
    else
        return string.format("%s (%s %s)", Addon.SafeValue(target.name, L("unknown")), L("envLevel"), levelText)
    end
end

local function BuildAddonsText(environment)
    local count = environment.addonsCount or 0
    if count <= 0 then
        return nil
    end
    local sample = environment.addonsSample or {}
    if #sample == 0 then
        return tostring(count)
    end
    local text = tostring(count) .. " (" .. table.concat(sample, ", ")
    local remaining = count - #sample
    if remaining > 0 then
        text = text .. ", " .. string.format(L("envAddonsMore"), remaining)
    end
    return text .. ")"
end

function Addon.BuildDescriptionSection(form)
    local frequency = Addon.FindLabel(L("frequencies"), form.frequency)
    return {"### " .. L("sectionDesc"), "**" .. L("fieldHappened") .. "**",
            Addon.SafeValue(form.happened, L("notIndicated")), "", "**" .. L("fieldExpected") .. "**",
            Addon.SafeValue(form.expected, L("notIndicated")), "", "**" .. L("fieldSteps") .. "**",
            Addon.SafeValue(form.steps, L("notIndicatedPlural")), "", "**" .. L("fieldFrequency") .. "** " .. frequency}
end

function Addon.BuildEnvironmentSection(form, environment)
    local zone = Addon.SafeValue(environment.zone, L("unknownFem"))
    local character = Addon.SafeValue(environment.character, L("unknown"))
    local realm = Addon.SafeValue(environment.realm, L("unknown"))
    local coords = Addon.SafeValue(environment.coordinates, "N/A")
    local level = (environment.level and environment.level > 0) and tostring(environment.level) or "?"

    local classText = Addon.SafeValue(environment.class, L("unknownFem"))
    if environment.classToken and environment.classToken ~= "" then
        classText = classText .. " [" .. environment.classToken .. "]"
    end
    local raceClass = Addon.SafeValue(environment.race, L("unknownFem")) .. " / " .. classText

    local resolutionLine = Addon.SafeValue(environment.resolution, L("notAvailable"))
    local extraGraphics = {}
    if environment.windowMode == "windowed" then
        table.insert(extraGraphics, L("envWindowed"))
    elseif environment.windowMode == "fullscreen" then
        table.insert(extraGraphics, L("envFullscreen"))
    end
    if environment.farclip then
        table.insert(extraGraphics, "farclip " .. tostring(environment.farclip))
    end
    if #extraGraphics > 0 then
        resolutionLine = resolutionLine .. " (" .. table.concat(extraGraphics, ", ") .. ")"
    end

    local lines = {"### " .. L("sectionEnv"),
                   "- **" .. L("envCharacter") .. "** " .. character .. " (" .. L("envLevel") .. " " .. level .. ")",
                   "- **" .. L("envRaceClass") .. "** " .. raceClass, "- **" .. L("envRealm") .. "** " .. realm,
                   "- **" .. L("envZone") .. "** " .. zone .. " (" .. coords .. ")"}

    local targetText = BuildTargetText(environment.target)
    if targetText then
        lines[#lines + 1] = "- **" .. L("envTarget") .. "** " .. targetText
    end

    lines[#lines + 1] = "- **" .. L("envClient") .. "** " .. Addon.SafeValue(environment.client, L("unknown"))
    lines[#lines + 1] = "- **" .. L("envResolution") .. "** " .. resolutionLine

    if (environment.latencyHome and environment.latencyHome > 0) or
        (environment.latencyWorld and environment.latencyWorld > 0) then
        lines[#lines + 1] = "- **" .. L("envLatency") .. "** " .. L("envLatencyHome") .. " " ..
                                tostring(environment.latencyHome or "?") .. " ms / " .. L("envLatencyWorld") .. " " ..
                                tostring(environment.latencyWorld or "?") .. " ms"
    end
    if environment.fps and environment.fps > 0 then
        lines[#lines + 1] = "- **" .. L("envFps") .. "** " .. tostring(math.floor(environment.fps + 0.5))
    end

    local addonsText = BuildAddonsText(environment)
    if addonsText then
        lines[#lines + 1] = "- **" .. L("envAddons") .. "** " .. addonsText
    end

    if Addon.IsNonEmpty(form.launcher) then
        lines[#lines + 1] = "- **" .. L("envLauncher") .. "** " .. form.launcher
    end
    if Addon.IsNonEmpty(form.graphics) then
        lines[#lines + 1] = "- **" .. L("envGraphics") .. "** " .. form.graphics
    end

    return lines
end

function Addon.BuildReport(form, environment)
    form = type(form) == "table" and form or {}
    environment = environment or Addon.CapturePlayerData(true)

    local category = Addon.FindLabel(L("categories"), form.category)
    local lines = {string.format("## [%s] %s", category, Addon.SafeValue(form.title, L("reportUntitled"))), ""}

    local desc = Addon.BuildDescriptionSection(form)
    local i
    for i = 1, #desc do
        lines[#lines + 1] = desc[i]
    end

    lines[#lines + 1] = ""

    local env = Addon.BuildEnvironmentSection(form, environment)
    for i = 1, #env do
        lines[#lines + 1] = env[i]
    end

    return table.concat(lines, "\n")
end

function Addon.TrimDraftText(text, maxBytes)
    text = tostring(text or "")
    local limit = maxBytes or Addon.Constants.MAX_DRAFT_TEXT_BYTES
    if string.len(text) > limit then
        return string.sub(text, 1, limit)
    end
    return text
end
