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

local function AddSection(y, text)
    local label = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetPoint("TOPLEFT", panel, "TOPLEFT", 24, y)
    label:SetText(text)
    return label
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
    local protect = AA.db.protect or {}
    local names = {}
    local count = 0
    for _, name in pairs(protect) do
        count = count + 1
        if #names < 8 then names[#names + 1] = tostring(name) end
    end
    panel.protectText:SetText(count == 0
        and "🛡️ Aucun objet protégé — /aa protect <lien d'objet>"
        or ("🛡️ Objets protégés (%d) : %s%s"):format(count, table.concat(names, ", "), count > 8 and "…" or ""))
end

function AA.OpenConfig()
    if not panel then
        panel = CreateFrame("Frame", "AzerothAssistantConfig", UIParent, backdrop)
        ApplyBackdrop(panel)
        panel:SetSize(460, 420)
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
        titleText:SetText("⚙️ Azeroth Assistant — Réglages (profil : " .. AA.GetProfileName() .. ")")
        titleText:SetJustifyH("CENTER")

        local close = CreateFrame("Button", nil, panel, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -2, -2)
        close:SetScript("OnClick", function() panel:Hide() end)

        AddSection(-42, "💰 Vente automatique")
        AddCheck(-66, "Vendre les objets gris (camelote)", "Vend automatiquement les objets de qualité grise quand tu ouvres un marchand. Les autres qualités ne sont jamais vendues.", function(s) return s.junk, "enabled" end)
        AddCheck(-98, "Annoncer le total gagné", "Affiche le montant total gagné après la vente.", function(s) return s.junk, "announce" end)

        AddSection(-132, "📜 Acceptation des quêtes")
        AddCheck(-156, "Accepter automatiquement les quêtes normales", "Accepte les quêtes adaptées à ton niveau. Maintiens Maj pour suspendre temporairement.", function(s) return s.quests, "enabled" end)
        AddCheck(-188, "Ignorer les quêtes triviales (bas niveau)", "Les quêtes triviales ne sont jamais acceptées automatiquement (tu peux les prendre à la main).", function(s) return s.quests, "skipTrivial" end)
        AddCheck(-220, "Ignorer les quêtes répétables", "Les quêtes répétables, journalières et hebdomadaires ne sont jamais acceptées automatiquement.", function(s) return s.quests, "skipRepeatable" end)
        AddCheck(-252, "Quêtes à plusieurs récompenses : choix manuel", "Ne valide pas automatiquement les quêtes qui proposent plusieurs récompenses.", function(s) return s.quests, "skipMultiReward" end)

        AddSection(-286, "🌍 Traducteur FR ↔ EN (anglais britannique)")
        AddCheck(-310, "Afficher les traductions dans le chat", "Les messages anglais reçus sont suivis de leur traduction française.", function(s) return s.translator, "showInChat" end)
        AddCheck(-342, "Afficher la fenêtre dédiée", "Ouvre une fenêtre déplaçable avec les messages traduits.", function(s) return s.translator, "showWindow" end)
        AddCheck(-374, "Traducteur activé", "Active ou désactive tout le module de traduction.", function(s) return s.translator, "enabled" end)

        local leatherCheck = AddCheck(-406, "🐺 Travail du cuir — suivi des composants", "Affiche les composants manquants et les recettes réalisables (/aa craft).", function(s) return s.leather, "enabled" end)
        leatherCheck:ClearAllPoints()
        leatherCheck:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 16, 34)

        panel.protectText = panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        panel.protectText:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 16, 14)
        panel.protectText:SetWidth(420)
        panel.protectText:SetJustifyH("LEFT")
        panel.protectText:SetWordWrap(true)

        panel:SetScript("OnShow", RefreshChecks)
    end

    if panel:IsShown() then
        panel:Hide()
    else
        panel:Show()
        RefreshChecks()
    end
end
