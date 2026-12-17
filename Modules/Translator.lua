local ADDON, AA = ...
AA = AA or _G.AzerothAssistant

local backdrop = BackdropTemplateMixin and "BackdropTemplate" or nil

local function ApplyBackdrop(frame)
    if BackdropTemplateMixin then
        Mixin(frame, BackdropTemplateMixin)
    end
    frame:SetBackdrop({
        bgFile = "Interface/Tooltips/UI-Tooltip-Background",
        edgeFile = "Interface/Tooltips/UI-Tooltip-Border",
        tile = true, tileSize = 16, edgeSize = 12,
        insets = { left = 2, right = 2, top = 2, bottom = 2 },
    })
    frame:SetBackdropColor(0, 0, 0, 0.85)
end

local win, scroll
local review

function AA.ShowTranslatorWindow(show)
    if not win then
        win = CreateFrame("Frame", "AzerothTranslatorWindow", UIParent, backdrop)
        ApplyBackdrop(win)
        win:SetSize(430, 280)
        win:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -24, -180)
        win:SetMovable(true)
        win:EnableMouse(true)
        win:RegisterForDrag("LeftButton")
        win:SetScript("OnDragStart", win.StartMoving)
        win:SetScript("OnDragStop", win.StopMovingOrSizing)
        win:SetClampedToScreen(true)

        local title = CreateFrame("Frame", nil, win)
        title:SetHeight(24)
        title:SetPoint("TOPLEFT", win, "TOPLEFT", 6, -4)
        title:SetPoint("TOPRIGHT", win, "TOPRIGHT", -30, -4)
        title:EnableMouse(true)
        title:RegisterForDrag("LeftButton")
        title:SetScript("OnDragStart", function() win:StartMoving() end)
        title:SetScript("OnDragStop", function() win:StopMovingOrSizing() end)
        local titleText = title:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        titleText:SetAllPoints()
        titleText:SetText("🌍 Azeroth Translator")
        titleText:SetJustifyH("CENTER")

        local close = CreateFrame("Button", nil, win, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", win, "TOPRIGHT", -2, -2)
        close:SetScript("OnClick", function()
            AA.S().translator.showWindow = false
            win:Hide()
        end)

        scroll = CreateFrame("ScrollingMessageFrame", nil, win)
        scroll:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 2, 0)
        scroll:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", -10, 10)
        scroll:SetFontObject(ChatFontNormal)
        scroll:SetJustifyH("LEFT")
        scroll:SetMaxLines(300)
        scroll:SetFading(false)
        scroll:EnableMouseWheel(true)
        scroll:SetScript("OnMouseWheel", function(self, delta)
            if delta > 0 then self:ScrollUp() else self:ScrollDown() end
        end)

        local help = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        help:SetPoint("BOTTOMLEFT", win, "BOTTOMLEFT", 10, 2)
        help:SetText("/tr <message> pour traduire avant d'envoyer")
    end
    if show then
        win:Show()
    else
        win:Hide()
    end
end

function AA.TranslatorWindowAdd(name, original, translation)
    if not win or not win:IsShown() then return end
    scroll:AddMessage("|cffabd473" .. name .. " :|r " .. original)
    scroll:AddMessage("|cff66aaff🇫🇷 |r" .. translation, 1, 1, 1)
end

local function OpenReview()
    if review then
        review:Show()
        return
    end
    review = CreateFrame("Frame", "AzerothReviewFrame", UIParent, backdrop)
    ApplyBackdrop(review)
    review:SetSize(460, 200)
    review:SetPoint("CENTER", UIParent, "CENTER", 0, 60)
    review:SetMovable(true)
    review:EnableMouse(true)
    review:RegisterForDrag("LeftButton")
    review:SetScript("OnDragStart", review.StartMoving)
    review:SetScript("OnDragStop", review.StopMovingOrSizing)
    review:SetFrameStrata("DIALOG")

    local title = review:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    title:SetPoint("TOP", review, "TOP", 0, -12)
    title:SetText("🌍 Traduction avant envoi — aucun message envoyé sans ton accord")

    local origLabel = review:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    origLabel:SetPoint("TOPLEFT", review, "TOPLEFT", 16, -36)
    origLabel:SetText("🇫🇷 Ton message :")

    local origText = review:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    origText:SetPoint("TOPLEFT", origLabel, "BOTTOMLEFT", 0, -4)
    origText:SetPoint("RIGHT", review, "RIGHT", -16, 0)
    origText:SetJustifyH("LEFT")
    origText:SetWordWrap(true)
    origText:SetHeight(30)
    review.original = origText

    local trLabel = review:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    trLabel:SetPoint("TOPLEFT", origText, "BOTTOMLEFT", 0, -6)
    trLabel:SetText("🇬🇧 Traduction proposée (anglais britannique) — modifie-la si besoin :")

    local box = CreateFrame("EditBox", "AzerothReviewEditBox", review, "InputBoxTemplate")
    box:SetSize(410, 24)
    box:SetPoint("TOPLEFT", trLabel, "BOTTOMLEFT", 0, -6)
    box:SetAutoFocus(false)
    box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    review.box = box

    local channels = {
        { label = "Dire",      channel = "SAY" },
        { label = "Crier",     channel = "YELL" },
        { label = "Groupe",    channel = "PARTY" },
        { label = "Raid",      channel = "RAID" },
        { label = "Guilde",    channel = "GUILD" },
    }
    local buttons = {}
    for index, c in ipairs(channels) do
        local b = CreateFrame("Button", "AzerothSend" .. c.channel, review, "GameMenuButtonTemplate")
        b:SetSize(80, 22)
        b:SetText(c.label)
        b:SetPoint("BOTTOMLEFT", review, "BOTTOMLEFT", 16 + (index - 1) * 86, 36)
        b:SetScript("OnClick", function()
            local text = box:GetText()
            if text ~= "" then
                SendChatMessage(text, c.channel)
            end
            box:SetText("")
            review:Hide()
        end)
        buttons[index] = b
    end

    local cancel = CreateFrame("Button", "AzerothReviewCancel", review, "GameMenuButtonTemplate")
    cancel:SetSize(80, 22)
    cancel:SetText("Annuler")
    cancel:SetPoint("BOTTOMRIGHT", review, "BOTTOMRIGHT", -16, 10)
    cancel:SetScript("OnClick", function()
        box:SetText("")
        review:Hide()
    end)

    review:Hide()
end

function AA.OpenTranslationReview(originalFrench)
    if not (AA.Dict and AA.Dict.Translate) then
        AA.Print("⚠ Dictionnaire de traduction indisponible — vérifie l'installation de l'addon.")
        return
    end
    OpenReview()
    local en = AA.Dict:Translate(originalFrench, false)
    review.original:SetText(originalFrench)
    review.box:SetText(en)
    review:Show()
    review.box:SetFocus()
end

local CHAT_EVENTS = {
    "CHAT_MSG_SAY", "CHAT_MSG_YELL", "CHAT_MSG_WHISPER",
    "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER",
    "CHAT_MSG_RAID", "CHAT_MSG_RAID_LEADER", "CHAT_MSG_RAID_WARNING",
    "CHAT_MSG_GUILD", "CHAT_MSG_OFFICER", "CHAT_MSG_CHANNEL",
}

local function ChatFilter(_, event, msg, author, ...)
    if not (AA.Dict and AA.Dict.Translate) then return false end
    if not AA.db or not AA.S().translator.enabled then return false end
    if type(msg) ~= "string" or msg == "" then return false end

    local fr, ratio = AA.Dict:Translate(msg, true)
    if not fr or fr == msg or ratio < 0.5 then return false end

    local s = AA.S().translator
    if s.showWindow then
        local name = author and (author:match("([^%-]+)") or author) or "?"
        AA.TranslatorWindowAdd(name, msg, fr)
    end
    if s.showInChat then
        msg = msg .. "\n|cff66aaff🇫🇷 |r" .. fr
    end
    return false, msg, author, ...
end

local filterReady = false
local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGIN" and not filterReady then
        filterReady = true
        if ChatFrame_AddMessageEventFilter then
            for _, ev in ipairs(CHAT_EVENTS) do
                ChatFrame_AddMessageEventFilter(ev, ChatFilter)
            end
        end
        if AA.S().translator.showWindow then
            AA.ShowTranslatorWindow(true)
        end
    end
end)
