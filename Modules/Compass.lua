local ADDON, AA = ...
AA = AA or _G.AzerothAssistant

local f = CreateFrame("Frame")

local function SuperTrackSupported()
    return C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID and true or false
end

local function SetTrack(questID)
    if SuperTrackSupported() then
        C_SuperTrack.SetSuperTrackedQuestID(questID)
    end
end

local function ClearTrack()
    if SuperTrackSupported() and C_SuperTrack.ClearSuperTrackedQuestID then
        C_SuperTrack.ClearSuperTrackedQuestID()
    end
end

local function GetTrackedQuestID()
    if SuperTrackSupported() and C_SuperTrack.GetSuperTrackedQuestID then
        return C_SuperTrack.GetSuperTrackedQuestID()
    end
    return nil
end

local function GetActiveQuests()
    local list = {}
    if not (C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo) then
        return list
    end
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
    return list
end

local function PickAndTrack(preferredQuestID)
    local list = GetActiveQuests()
    if #list == 0 then
        ClearTrack()
        return nil
    end

    local chosen = nil
    if preferredQuestID then
        for _, q in ipairs(list) do
            if q.questID == preferredQuestID then
                chosen = q
                break
            end
        end
    end
    if not chosen then
        for _, q in ipairs(list) do
            if not q.complete then
                chosen = q
                break
            end
        end
    end
    if not chosen then
        chosen = list[1]
    end

    SetTrack(chosen.questID)
    return chosen
end

function AA.TrackQuest(questID)
    if not AA.db then return end
    local s = AA.S()
    if not s.compass or not s.compass.autoTrack then return end
    local chosen = PickAndTrack(questID)
    if chosen and questID and chosen.questID == questID then
        AA.Print("🧭 Flèche de quête : " .. chosen.title)
    end
end

function AA.CycleQuest()
    if not SuperTrackSupported() then
        AA.Print("🧭 Suivi de quête non disponible sur ce client.")
        return
    end
    local list = GetActiveQuests()
    if #list == 0 then
        AA.Print("🧭 Aucune quête active à suivre.")
        return
    end

    local current = GetTrackedQuestID()
    local index = 0
    for i, q in ipairs(list) do
        if q.questID == current then
            index = i
            break
        end
    end
    local nextEntry = list[(index % #list) + 1]
    SetTrack(nextEntry.questID)
    AA.Print("🧭 Flèche de quête : " .. nextEntry.title)
end

f:RegisterEvent("QUEST_ACCEPTED")
f:RegisterEvent("QUEST_TURNED_IN")
f:RegisterEvent("QUEST_REMOVED")
f:SetScript("OnEvent", function(_, event, questID)
    if not AA.db then return end
    if event == "QUEST_ACCEPTED" then
        if type(questID) == "number" and questID > 0 then
            AA.TrackQuest(questID)
        end
    else
        local s = AA.S()
        if not s.compass or not s.compass.autoTrack then return end
        local tracked = GetTrackedQuestID()
        if questID and tracked == questID then
            local chosen = PickAndTrack(nil)
            if chosen then
                AA.Print("🧭 Flèche de quête : " .. chosen.title)
            end
        end
    end
end)
