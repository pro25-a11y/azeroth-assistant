local ADDON, AA = ...
AA = AA or _G.AzerothAssistant

local f = CreateFrame("Frame")
local panel, header, moreLabel
local rows = {}
local MAX_ROWS = 18

local function EnsurePanel()
    if panel then return end

    local backdrop = BackdropTemplateMixin and "BackdropTemplate" or nil
    panel = CreateFrame("Frame", "AzerothQuestGuide", WorldMapFrame, backdrop)
    if BackdropTemplateMixin then
        Mixin(panel, BackdropTemplateMixin)
    end
    panel:SetBackdrop({
        bgFile = "Interface/Tooltips/UI-Tooltip-Background",
        edgeFile = "Interface/Tooltips/UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 2, right = 2, top = 2, bottom = 2 },
    })
    panel:SetBackdropColor(0, 0, 0, 0.85)
    panel:SetSize(280, 430)
    panel:SetPoint("TOPLEFT", WorldMapFrame, "TOPRIGHT", 10, -30)
    panel:SetClampedToScreen(true)

    local title = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    title:SetPoint("TOPLEFT", panel, "TOPLEFT", 12, -10)
    title:SetText("📜 Guide de quêtes")

    local hint = panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    hint:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -12, -10)
    hint:SetText("/aa next")

    moreLabel = panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    moreLabel:SetPoint("TOPLEFT", panel, "TOPLEFT", 12, -34)
    moreLabel:SetJustifyH("LEFT")

    panel:SetScript("OnShow", function()
        AA.RefreshQuestGuide()
    end)
end

local function GetRow(i)
    if rows[i] then return rows[i] end
    local b = CreateFrame("Button", "AzerothQuestGuideRow" .. i, panel)
    b:SetSize(256, 18)
    b:SetNormalFontObject(GameFontHighlightSmall)
    b:SetText("")
    local text = b:GetFontString()
    if text then
        text:ClearAllPoints()
        text:SetPoint("LEFT", b, "LEFT", 2, 0)
        text:SetJustifyH("LEFT")
        text:SetWidth(250)
        text:SetWordWrap(false)
    end
    b:SetScript("OnClick", function()
        if b.questID and C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then
            C_SuperTrack.SetSuperTrackedQuestID(b.questID)
            AA.RefreshQuestGuide()
        end
    end)
    b:SetScript("OnEnter", function(self)
        if not self.questID then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(self.questTitle or "?", 1, 1, 1)
        if self.objectives and #self.objectives > 0 then
            for _, line in ipairs(self.objectives) do
                GameTooltip:AddLine(line, 0.85, 0.85, 0.85, true)
            end
        else
            GameTooltip:AddLine("Aucun objectif affichable — la quête est peut-être terminée, va la rendre.", 0.7, 0.7, 0.7, true)
        end
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Clic : pointer la flèche 🧭 vers cette quête", 0.6, 0.8, 1, true)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    rows[i] = b
    return b
end

function AA.RefreshQuestGuide()
    if not panel or not panel:IsVisible() then return end

    local list = {}
    if C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo then
        local num = C_QuestLog.GetNumQuestLogEntries() or 0
        for i = 1, num do
            local info = C_QuestLog.GetInfo(i)
            if info and not info.isHeader and info.questID and info.questID > 0 then
                local complete = false
                if C_QuestLog.IsComplete then
                    complete = C_QuestLog.IsComplete(info.questID) or false
                end
                list[#list + 1] = {
                    questID = info.questID,
                    title = info.title or "?",
                    complete = complete,
                }
            end
        end
    end

    local tracked = nil
    if C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID then
        tracked = C_SuperTrack.GetSuperTrackedQuestID()
    end

    for _, row in ipairs(rows) do
        row:Hide()
        row.questID = nil
    end

    if #list == 0 then
        GetRow(1):SetText("Aucune quête active — vas voir un PNJ !")
        GetRow(1):Show()
        moreLabel:SetText("")
        return
    end

    local shown = math.min(#list, MAX_ROWS)
    for i = 1, shown do
        local q = list[i]
        local row = GetRow(i)
        row.questID = q.questID
        row.questTitle = q.title

        row.objectives = {}
        if C_QuestLog.GetQuestObjectives then
            local ok, objectives = pcall(C_QuestLog.GetQuestObjectives, q.questID)
            if ok and type(objectives) == "table" then
                for _, o in ipairs(objectives) do
                    if o then
                        local need = o.numRequired or 0
                        local done = o.numFulfilled or 0
                        if o.finished then
                            row.objectives[#row.objectives + 1] = "✔ " .. (o.text or "Objectif terminé")
                        elseif need > 1 then
                            row.objectives[#row.objectives + 1] = ("• %s (%d/%d)"):format(o.text or "?", done, need)
                        else
                            row.objectives[#row.objectives + 1] = "• " .. (o.text or "?")
                        end
                    end
                end
            end
        end

        local arrow = (q.questID == tracked) and "🧭 " or ""
        local check = q.complete and " ✔" or ""
        row:SetText(arrow .. q.title .. check)
        row:SetPoint("TOPLEFT", panel, "TOPLEFT", 12, -40 - (i - 1) * 21)
        row:Show()
    end

    if #list > shown then
        moreLabel:SetText(("… et %d autres quêtes dans le journal"):format(#list - shown))
    else
        moreLabel:SetText("")
    end
end

function AA.ToggleQuestGuide()
    EnsurePanel()
    if panel:IsShown() then
        panel:Hide()
    else
        panel:Show()
        AA.RefreshQuestGuide()
    end
end

f:RegisterEvent("QUEST_LOG_UPDATE")
f:RegisterEvent("QUEST_ACCEPTED")
f:RegisterEvent("QUEST_TURNED_IN")
f:SetScript("OnEvent", function()
    if AA.db then
        AA.RefreshQuestGuide()
    end
end)
