local ADDON, AA = ...
AA = AA or _G.AzerothAssistant

local f = CreateFrame("Frame")
local session = nil

local POOR = (Enum and Enum.ItemQuality and Enum.ItemQuality.Poor) or 0

local function IsProtected(itemID, name)
    local protect = (AA.db and AA.db.protect) or {}
    if itemID and protect[itemID] then return true end
    if name and protect[name] then return true end
    return false
end

local function MoneyString(c)
    if GetMoneyString then return GetMoneyString(c, true) end
    return string.format("%dg %ds", math.floor(c / 10000), math.floor((c % 10000) / 100))
end

local function Finish()
    if not session then return end
    local gained = GetMoney() - session.money
    local sold = session.sold
    session = nil
    if gained > 0 and AA.S().junk.announce then
        AA.Print(("💰 Camelote vendue : %d objet(s) pour %s."):format(sold, MoneyString(gained)))
    end
end

local function OnMerchantShow()
    if not (AA.db and AA.S().junk.enabled) then return end
    if IsShiftKeyDown() then
        AA.Print("💰 Vente de camelote suspendue (Maj enfoncée).")
        return
    end

    session = { money = GetMoney(), sold = 0 }

    local positions = {}
    local firstBag = BACKPACK_CONTAINER or 0
    local lastBag = NUM_BAG_FRAMES or 4
    for bag = firstBag, lastBag do
        local numSlots = 0
        if C_Container and C_Container.GetContainerNumSlots then
            numSlots = C_Container.GetContainerNumSlots(bag) or 0
        elseif GetContainerNumSlots then
            numSlots = GetContainerNumSlots(bag) or 0
        end
        for slot = 1, numSlots do
            local info
            if C_Container and C_Container.GetContainerItemInfo then
                info = C_Container.GetContainerItemInfo(bag, slot)
            elseif GetContainerItemInfo then
                info = GetContainerItemInfo(bag, slot)
            end
            if type(info) == "table"
                and info.quality == POOR
                and not info.isLocked
                and not info.isQuestItem then
                local name = info.itemName
                if not name and info.hyperlink and GetItemInfo then
                    name = select(2, GetItemInfo(info.hyperlink))
                end
                if not IsProtected(info.itemID, name) then
                    positions[#positions + 1] = { bag = bag, slot = slot, count = info.stackCount or 1 }
                end
            end
        end
    end

    if #positions == 0 then
        session = nil
        return
    end

    local useItem = C_Container and C_Container.UseContainerItem
    for i, pos in ipairs(positions) do
        C_Timer.After(i * 0.05, function()
            if not session then return end
            session.sold = session.sold + pos.count
            if useItem then
                useItem(pos.bag, pos.slot)
            else
                UseContainerItem(pos.bag, pos.slot)
            end
        end)
    end
    C_Timer.After(#positions * 0.05 + 0.5, Finish)
end

f:RegisterEvent("MERCHANT_SHOW")
f:SetScript("OnEvent", OnMerchantShow)
