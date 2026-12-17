local ADDON, AA = ...
AA = AA or {}
_G.AzerothAssistant = AA
AA.version = "0.2.2"

AA.defaults = {
    junk = { enabled = true, announce = true },
    quests = { enabled = true, skipTrivial = true, skipRepeatable = true, skipMultiReward = true },
    compass = { autoTrack = true },
    translator = { enabled = true, showInChat = true, showWindow = false },
}

local function DeepCopy(t)
    if type(t) ~= "table" then return t end
    local r = {}
    for k, v in pairs(t) do r[k] = DeepCopy(v) end
    return r
end
AA.DeepCopy = DeepCopy

function AA.MergeDefaults(target, defaults)
    for k, v in pairs(defaults) do
        if target[k] == nil then
            target[k] = DeepCopy(v)
        elseif type(v) == "table" and type(target[k]) == "table" then
            AA.MergeDefaults(target[k], v)
        end
    end
    return target
end

function AA.GetProfileName()
    local n = UnitName("player")
    if not n or n == "" then n = "Personnage" end
    return n
end

function AA.GetProfile()
    local name = AA.GetProfileName()
    AA.db.profiles[name] = AA.db.profiles[name] or {}
    return AA.db.profiles[name]
end

function AA.S()
    return AA.MergeDefaults(AA.GetProfile(), AA.defaults)
end

function AA.Print(msg)
    print("|cff66aaff[Azeroth]|r " .. tostring(msg))
end

local function Toggle(group, key, label)
    local s = AA.S()
    s[group][key] = not s[group][key]
    AA.Print(label .. " : " .. (s[group][key] and "|cff00ff00activé|r" or "|cffff0000désactivé|r"))
end

local function PrintStatus()
    local s = AA.S()
    local function onoff(v) return v and "|cff00ff00ON|r" or "|cffff0000OFF|r" end
    AA.Print("💰 Vente de camelote : " .. onoff(s.junk.enabled)
        .. " | 📜 Quêtes auto : " .. onoff(s.quests.enabled)
        .. " | 🧭 Boussole : " .. onoff(s.compass.autoTrack)
        .. " | 🌍 Traducteur : " .. onoff(s.translator.enabled))
end

local function PrintHelp()
    AA.Print("Commandes disponibles :")
    print("  |cffffff00/aa|r — ouvrir les réglages")
    print("  |cffffff00/aa junk|r — vente auto de la camelote (on/off)")
    print("  |cffffff00/aa quests|r — acceptation auto des quêtes (on/off)")
    print("  |cffffff00/aa trad|r — traducteur (on/off) ; |cffffff00/aa trad window|r — fenêtre dédiée")
    print("  |cffffff00/aa next|r — flèche vers la quête suivante (boussole)")
    print("  |cffffff00/aa guide|r — panneau Guide de quêtes (à côté de la carte)")
    print("  |cffffff00/aa protect <lien d'objet ou ID>|r — protéger un objet gris de la vente")
    print("  |cffffff00/aa unprotect <ID ou nom>|r — retirer la protection")
    print("  |cffffff00/aa protectlist|r — liste des objets protégés")
    print("  |cffffff00/tr <message en français>|r — traduire avant envoi (relecture obligatoire)")
    print("  |cffffff00/aa status|r, |cffffff00/aa help|r")
end

local function PrintProtectList()
    local protect = AA.db.protect or {}
    local count = 0
    for id, name in pairs(protect) do
        count = count + 1
        print(("  • [%s] %s"):format(tostring(id), tostring(name)))
    end
    if count == 0 then
        AA.Print("Aucun objet protégé. Ajoute-en avec /aa protect <lien d'objet>.")
    else
        AA.Print(count .. " objet(s) protégé(s) de la vente automatique.")
    end
end

local function AddProtect(text)
    if not text or text == "" then
        AA.Print("Utilisation : /aa protect <lien d'objet ou ID d'objet>")
        return
    end
    local itemID = tonumber(text:match("item:(%d+)") or text)
    if not itemID then
        AA.Print("Objet introuvable : survole l'objet dans tes sacs, tape /aa protect puis colle le lien de l'objet (Maj+clic).")
        return
    end
    local name = "?"
    if GetItemInfoInstant then
        name = select(1, GetItemInfoInstant(itemID)) or "?"
    end
    AA.db.protect[itemID] = name
    AA.Print(("🛡️ Objet protégé : [%s] (ID %d) ne sera jamais vendu automatiquement."):format(name, itemID))
end

local function RemoveProtect(text)
    if not text or text == "" then
        AA.Print("Utilisation : /aa unprotect <ID ou nom d'objet>")
        return
    end
    local id = tonumber(text)
    if id and AA.db.protect[id] then
        local name = AA.db.protect[id]
        AA.db.protect[id] = nil
        AA.Print("🛡️ Protection retirée : [" .. tostring(name) .. "]")
        return
    end
    for key, name in pairs(AA.db.protect) do
        if tostring(name):lower() == text:lower() then
            AA.db.protect[key] = nil
            AA.Print("🛡️ Protection retirée : [" .. tostring(name) .. "]")
            return
        end
    end
    AA.Print("Objet non trouvé dans la liste de protection.")
end

SLASH_AZEROTHASSISTANT1 = "/aa"
SlashCmdList["AZEROTHASSISTANT"] = function(msg)
    local cmd, rest = msg:match("^(%S*)%s*(.-)$")
    cmd = (cmd or ""):lower()
    if not AA.db then
        AA.Print("Add-on encore en chargement, réessaie dans un instant.")
        return
    end
    if cmd == "" or cmd == "config" or cmd == "options" then
        AA.OpenConfig()
    elseif cmd == "junk" then
        Toggle("junk", "enabled", "💰 Vente automatique de la camelote")
    elseif cmd == "quests" then
        Toggle("quests", "enabled", "📜 Acceptation automatique des quêtes")
    elseif cmd == "trad" or cmd == "translator" then
        if rest and rest:lower():match("window") or rest and rest:lower():match("fenetre") then
            local s = AA.S()
            s.translator.showWindow = not s.translator.showWindow
            if s.translator.showWindow then
                AA.ShowTranslatorWindow(true)
            end
            AA.Print("🌍 Fenêtre de traduction : " .. (s.translator.showWindow and "ouverte" or "fermée"))
        else
            Toggle("translator", "enabled", "🌍 Traducteur")
        end
    elseif cmd == "next" or cmd == "suivant" then
        AA.CycleQuest()
    elseif cmd == "guide" then
        AA.ToggleQuestGuide()
    elseif cmd == "protect" then
        AddProtect(rest)
    elseif cmd == "unprotect" then
        RemoveProtect(rest)
    elseif cmd == "protectlist" then
        PrintProtectList()
    elseif cmd == "status" then
        PrintStatus()
    elseif cmd == "help" then
        PrintHelp()
    else
        AA.Print("Commande inconnue : /aa help pour la liste.")
    end
end

SLASH_AZEROTHTRANSLATE1 = "/tr"
SlashCmdList["AZEROTHTRANSLATE"] = function(msg)
    if not AA.db then return end
    if msg == "" then
        AA.Print("Utilisation : /tr <ton message en français> — la traduction anglaise sera proposée avant envoi.")
        return
    end
    AA.OpenTranslationReview(msg)
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(_, event, name)
    if event == "ADDON_LOADED" and name == ADDON then
        AzerothAssistantDB = AzerothAssistantDB or {}
        AzerothAssistantDB.profiles = AzerothAssistantDB.profiles or {}
        AzerothAssistantDB.protect = AzerothAssistantDB.protect or {}
        AA.db = AzerothAssistantDB
        AzerothAssistantCharDB = AzerothAssistantCharDB or {}
        AA.charDB = AzerothAssistantCharDB
        AA.S()
        if not (AA.Dict and AA.Dict.Translate) then
            AA.Print("⚠ Dictionnaire de traduction non chargé — vérifie qu'il n'y a qu'UN SEUL dossier AzerothAssistant dans Interface\\AddOns (pas de doublon, pas d'espace dans le nom).")
        else
            AA.Print("v" .. AA.version .. " chargé — profil « " .. AA.GetProfileName() .. " ». Tape /aa pour les réglages.")
        end
    end
end)
