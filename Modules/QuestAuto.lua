local ADDON, AA = ...
AA = AA or _G.AzerothAssistant

local f = CreateFrame("Frame")

local function Enabled()
    return AA.db and AA.S().quests.enabled
end

local function IsRepeatable(q)
    return (q.isRepeatable or q.isDaily or q.isWeekly or q.isMonthly) or false
end

local function OnGossipShow()
    if not Enabled() or IsShiftKeyDown() then return end
    local getQuests = C_GossipInfo and C_GossipInfo.GetAvailableQuests
    if not getQuests then return end

    local quests = getQuests()
    if type(quests) ~= "table" then return end

    local s = AA.S().quests
    for i, q in ipairs(quests) do
        if type(q) == "table" and q.title then
            local trivial = q.isTrivial and s.skipTrivial or false
            local repeatable = IsRepeatable(q) and s.skipRepeatable or false
            if not trivial and not repeatable then
                if C_GossipInfo.SelectAvailableQuest then
                    C_GossipInfo.SelectAvailableQuest(q.questID or i)
                end
                return
            end
        end
    end
end

local function OnQuestDetail()
    if not Enabled() or IsShiftKeyDown() then return end
    local s = AA.S().quests
    local questID = (GetQuestID and GetQuestID()) or 0

    if s.skipRepeatable then
        local repeatable = false
        if QuestIsRepeatable then repeatable = QuestIsRepeatable() end
        if not repeatable and questID and C_QuestLog and C_QuestLog.IsRepeatableQuest then
            repeatable = C_QuestLog.IsRepeatableQuest(questID) or false
        end
        if repeatable then return end
    end

    if s.skipTrivial then
        local trivial = false
        if questID and C_QuestLog and C_QuestLog.IsQuestTrivial then
            trivial = C_QuestLog.IsQuestTrivial(questID) or false
        elseif questID and IsQuestTrivial then
            trivial = IsQuestTrivial(questID) or false
        end
        if trivial then return end
    end

    if s.skipMultiReward and GetNumQuestChoices and (GetNumQuestChoices() or 0) > 1 then
        AA.Print("📜 Quête à plusieurs récompenses : choix laissé manuel.")
        return
    end

    if AcceptQuest then
        local title = (GetTitleText and GetTitleText()) or "?"
        AA.Print("📜 Quête acceptée automatiquement : " .. title)
        AcceptQuest()
    end
end

f:RegisterEvent("GOSSIP_SHOW")
f:RegisterEvent("QUEST_DETAIL")
f:SetScript("OnEvent", function(_, event)
    if event == "GOSSIP_SHOW" then
        OnGossipShow()
    elseif event == "QUEST_DETAIL" then
        OnQuestDetail()
    end
end)
