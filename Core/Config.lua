local ADDON, AA = ...
AA = AA or _G.AzerothAssistant

local backdrop = BackdropTemplateMixin and "BackdropTemplate" or nil
local panel
local checkIndex = 0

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

local function AddCheck(y, label, tooltip, getPath)
    checkIndex = checkIndex + 1
    local name = "AACheck" .. checkIndex
    local cb = CreateFrame("CheckButton", name, panel, "UICheckButtonTemplate")
    cb:SetPoint("TOPLEFT", panel, "TOPLEFT", 16, y)
    cb:SetHitRectInsets(0, -160, 0, 0)
    local textObj = _G[name .. "Text"]
    if textObj then
        textObj:SetText(label)
        textObj:ClearAllPoints()
        textObj:SetPoint("LEFT", cb, "RIGHT", 0, 0)
    end
    if tooltip then
        cb:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(tooltip, 1, 1, 1, 1, true)
            GameTooltip:Show()
        end)
        cb:SetScript("OnLeave", function() GameTooltip:Hide() end)
    end
    cb:SetScript("OnClick", function(self)
        local s = AA.S()
        local container, key = getPath(s)
        container[key] = self:GetChecked()
    end)
    table.insert(panel.checks, { cb = cb, getPath = getPath })
    return cb
end

local function RefreshChecks()
    local s = AA.S()
    for _, entry in ipairs(panel.checks) do
        local container, key = entry.getPath(s)
        entry.cb:SetChecked(container[key] and true or false)
    end
end

function AA.OpenConfig()
    if not panel then
        panel = CreateFrame("Frame", "AzerothAssistantConfig", UIParent, backdrop)
        ApplyBackdrop(panel)
        panel:SetSize(460, 220)
        panel:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        panel:SetMovable(true)
        panel:EnableMouse(true)
        panel:RegisterForDrag("LeftButton")
        panel:SetScript("OnDragStart", panel.StartMoving)
        panel:SetScript("OnDragStop", panel.StopMovingOrSizing)
        panel:SetClampedToScreen(true)
        panel:SetFrameStrata("DIALOG")
        panel.checks = {}

        local title = CreateFrame("Frame", nil, panel)
        title:SetHeight(26)
        title:SetPoint("TOPLEFT", panel, "TOPLEFT", 6, -4)
        title:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -30, -4)
        title:EnableMouse(true)
        title:RegisterForDrag("LeftButton")
        title:SetScript("OnDragStart", function() panel:StartMoving() end)
        title:SetScript("OnDragStop", function() panel:StopMovingOrSizing() end)
        local titleText = title:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        titleText:SetAllPoints()
        titleText:SetText("🌍 Azeroth Translator — Réglages (profil : " .. AA.GetProfileName() .. ")")
        titleText:SetJustifyH("CENTER")

        local close = CreateFrame("Button", nil, panel, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -2, -2)
        close:SetScript("OnClick", function() panel:Hide() end)

        local section = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        section:SetPoint("TOPLEFT", panel, "TOPLEFT", 24, -42)
        section:SetText("🌍 Traducteur FR ↔ EN (anglais britannique)")

        AddCheck(-66, "Afficher les traductions dans le chat", "Les messages anglais reçus sont suivis de leur traduction française (dictionnaire embarqué, fiable).", function(s) return s.translator, "showInChat" end)
        AddCheck(-98, "Afficher la fenêtre dédiée", "Ouvre une fenêtre déplaçable avec les messages traduits.", function(s) return s.translator, "showWindow" end)
        AddCheck(-130, "Traducteur activé", "Active ou désactive tout le module de traduction.", function(s) return s.translator, "enabled" end)

        local hint = panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        hint:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 16, 12)
        hint:SetWidth(420)
        hint:SetJustifyH("LEFT")
        hint:SetWordWrap(true)
        hint:SetText("/tr <message> pour traduire avant envoi — traduction complète : lance le programme compagnon (dossier companion).")

        panel:SetScript("OnShow", RefreshChecks)
    end

    if panel:IsShown() then
        panel:Hide()
    else
        panel:Show()
        RefreshChecks()
    end
end
