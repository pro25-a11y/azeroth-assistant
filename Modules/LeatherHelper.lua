local ADDON, AA = ...
AA = AA or _G.AzerothAssistant

local backdrop = BackdropTemplateMixin and "BackdropTemplate" or nil
local panel, body
local lastUpdate = 0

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

local function ScanRecipes()
    if not (C_TradeSkillUI and C_TradeSkillUI.GetAllRecipeIDs and C_TradeSkillUI.GetRecipeInfo) then
        return nil
    end

    local materials = {}
    local craftable, total = 0, 0

    for _, recipeID in ipairs(C_TradeSkillUI.GetAllRecipeIDs() or {}) do
        local info = C_TradeSkillUI.GetRecipeInfo(recipeID)
        if info and info.learned then
            total = total + 1
            local canCraft = true
            local numReagents = (C_TradeSkillUI.GetRecipeNumReagents and C_TradeSkillUI.GetRecipeNumReagents(recipeID)) or 0
            for i = 1, numReagents do
                local _, _, need = C_TradeSkillUI.GetRecipeReagentInfo(recipeID, i)
                local link = C_TradeSkillUI.GetRecipeReagentItemLink and C_TradeSkillUI.GetRecipeReagentItemLink(recipeID, i)
                local itemID = link and tonumber(link:match("item:(%d+)"))
                local name
                if itemID and GetItemInfoInstant then
                    name = select(1, GetItemInfoInstant(itemID))
                end
                name = name or (link and link:match("%[(.-)%]")) or "Composant"
                local owned = GetItemCount(itemID or name, true) or 0
                local key = itemID or name
                local m = materials[key]
                if not m then
                    m = { name = name, need = 0, owned = owned }
                    materials[key] = m
                end
                m.need = m.need + (need or 0)
                if (m.need or 0) > (m.owned or 0) then
                    canCraft = false
                end
            end
            if numReagents == 0 or canCraft then
                craftable = craftable + 1
            end
        end
    end

    return materials, craftable, total
end

local function BuildText(materials, craftable, total)
    local lines = {}
    lines[#lines + 1] = "🐺 Travail du cuir — suivi des composants"
    lines[#lines + 1] = ("✅ Recettes réalisables avec tes sacs : %d / %d"):format(craftable or 0, total or 0)
    lines[#lines + 1] = ""
    lines[#lines + 1] = "🧵 Composants requis (sacs + banque) :"

    local sorted = {}
    for _, m in pairs(materials or {}) do
        sorted[#sorted + 1] = m
    end
    table.sort(sorted, function(a, b)
        local am, bm = a.need - a.owned, b.need - b.owned
        if am ~= bm then return am > bm end
        return a.name < b.name
    end)

    local missing = 0
    for _, m in ipairs(sorted) do
        local lack = m.need - m.owned
        if lack > 0 then
            missing = missing + 1
            lines[#lines + 1] = ("• %s : %d/%d — il te manque %d"):format(m.name, m.owned, m.need, lack)
        else
            lines[#lines + 1] = ("• %s : %d/%d ✔"):format(m.name, m.owned, m.need)
        end
    end

    if missing == 0 then
        lines[#lines + 1] = "Aucun composant manquant 🎉"
    end

    return table.concat(lines, "\n")
end

local function Update(force)
    if not panel or not panel:IsShown() then return end
    if not force and GetTime() - lastUpdate < 2 then return end
    lastUpdate = GetTime()

    if not (AA.db and AA.S().leather.enabled) then
        body:SetText("🐺 Travail du cuir désactivé (/aa craft pour réactiver).")
        return
    end

    local materials, craftable, total = ScanRecipes()
    if materials == nil then
        body:SetText("🐺 Travail du cuir\n\nOuvre ta fenêtre de métier (Travail du cuir) pour lancer l'analyse des recettes et des composants.")
    else
        body:SetText(BuildText(materials, craftable, total))
    end
end

function AA.ToggleLeatherPanel()
    if not panel then
        panel = CreateFrame("Frame", "AzerothLeatherPanel", UIParent, backdrop)
        ApplyBackdrop(panel)
        panel:SetSize(400, 340)
        panel:SetPoint("LEFT", UIParent, "LEFT", 40, 0)
        panel:SetMovable(true)
        panel:EnableMouse(true)
        panel:RegisterForDrag("LeftButton")
        panel:SetScript("OnDragStart", panel.StartMoving)
        panel:SetScript("OnDragStop", panel.StopMovingOrSizing)
        panel:SetClampedToScreen(true)

        local title = CreateFrame("Frame", nil, panel)
        title:SetHeight(24)
        title:SetPoint("TOPLEFT", panel, "TOPLEFT", 6, -4)
        title:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -30, -4)
        title:EnableMouse(true)
        title:RegisterForDrag("LeftButton")
        title:SetScript("OnDragStart", function() panel:StartMoving() end)
        title:SetScript("OnDragStop", function() panel:StopMovingOrSizing() end)
        local titleText = title:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        titleText:SetAllPoints()
        titleText:SetText("🐺 Travail du cuir")
        titleText:SetJustifyH("CENTER")

        local close = CreateFrame("Button", nil, panel, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -2, -2)
        close:SetScript("OnClick", function() panel:Hide() end)

        body = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        body:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 6, -6)
        body:SetWidth(370)
        body:SetJustifyH("LEFT")
        body:SetJustifyV("TOP")
        body:SetWordWrap(true)
        body:SetSpacing(3)
        panel.body = body

        panel:SetScript("OnShow", function() Update(true) end)
        panel:SetScript("OnEvent", function() Update(false) end)
        panel:RegisterEvent("BAG_UPDATE_DELAYED")
        panel:RegisterEvent("TRADE_SKILL_SHOW")
        panel:RegisterEvent("TRADE_SKILL_LIST_UPDATE")
    end

    if panel:IsShown() then
        panel:Hide()
    else
        panel:Show()
        Update(true)
    end
end
