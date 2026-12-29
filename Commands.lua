SLASH_EBR1 = "/ebr"
SLASH_EBR2 = "/bugreport"
SlashCmdList["EBR"] = function(msg)
    local f = EsteriaBugReportUI
    if not f then
        return
    end
    msg = string.lower((msg or ""):match("^%s*(.-)%s*$") or "")
    if msg == "history" or msg == "historial" then
        f:Show()
        return
    end
    if f:IsShown() then
        f:Hide()
    else
        f:Show()
    end
end