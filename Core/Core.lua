local ADDON, AA = ...
AA = AA or {}
_G.AzerothAssistant = AA
AA.version = "0.3.0"

AA.defaults = {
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

local function PrintStatus()
    local s = AA.S()
    local function onoff(v) return v and "|cff00ff00ON|r" or "|cffff0000OFF|r" end
    AA.Print("🌍 Traducteur : " .. onoff(s.translator.enabled)
        .. " | Chat : " .. onoff(s.translator.showInChat)
        .. " | Fenêtre : " .. onoff(s.translator.showWindow))
end

local function PrintHelp()
    AA.Print("Commandes disponibles :")
    print("  |cffffff00/aa|r — ouvrir les réglages")
    print("  |cffffff00/aa trad|r — traducteur on/off")
    print("  |cffffff00/aa trad window|r — fenêtre de traduction dédiée on/off")
    print("  |cffffff00/tr <message en français>|r — traduire avant envoi (relecture obligatoire)")
    print("  |cffffff00/aa status|r, |cffffff00/aa help|r")
    print("  Traduction complète : programme compagnon (dossier companion, voir README).")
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
        if AA.OpenConfig then
            AA.OpenConfig()
        end
    elseif cmd == "trad" or cmd == "translator" then
        if rest and rest:lower():match("window") or rest and rest:lower():match("fenetre") then
            local s = AA.S()
            s.translator.showWindow = not s.translator.showWindow
            if s.translator.showWindow and AA.ShowTranslatorWindow then
                AA.ShowTranslatorWindow(true)
            end
            AA.Print("🌍 Fenêtre de traduction : " .. (s.translator.showWindow and "ouverte" or "fermée"))
        else
            local s = AA.S()
            s.translator.enabled = not s.translator.enabled
            AA.Print("🌍 Traducteur : " .. (s.translator.enabled and "|cff00ff00activé|r" or "|cffff0000désactivé|r"))
        end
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
    if AA.OpenTranslationReview then
        AA.OpenTranslationReview(msg)
    end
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
