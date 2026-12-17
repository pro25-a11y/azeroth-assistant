local ADDON, AA = ...
AA = AA or _G.AzerothAssistant

local D = {}
AA.Dict = D

D.enfrPhrases = {
    ["can you help me"] = "tu peux m'aider",
    ["i need help"] = "j'ai besoin d'aide",
    ["help me"] = "aide-moi",
    ["help me please"] = "aide-moi s'il te plaît",
    ["wait for me"] = "attends-moi",
    ["wait a moment"] = "attends un instant",
    ["wait a second"] = "attends une seconde",
    ["follow me"] = "suis-moi",
    ["come with me"] = "viens avec moi",
    ["let's go"] = "on y va",
    ["lets go"] = "on y va",
    ["be right back"] = "je reviens tout de suite",
    ["looking for group"] = "recherche de groupe",
    ["looking for more"] = "recherche de joueurs",
    ["i am coming"] = "j'arrive",
    ["i'm coming"] = "j'arrive",
    ["i am ready"] = "je suis prêt",
    ["i'm ready"] = "je suis prêt",
    ["are you ready"] = "es-tu prêt",
    ["i don't know"] = "je ne sais pas",
    ["i do not know"] = "je ne sais pas",
    ["i don't understand"] = "je ne comprends pas",
    ["i don't speak english"] = "je ne parle pas anglais",
    ["do you speak french"] = "parles-tu français",
    ["where are you"] = "où es-tu",
    ["where is it"] = "où est-il",
    ["how are you"] = "comment vas-tu",
    ["thank you very much"] = "merci beaucoup",
    ["thank you"] = "merci",
    ["see you later"] = "à plus tard",
    ["see you soon"] = "à bientôt",
    ["good luck"] = "bonne chance",
    ["well done"] = "bien joué",
    ["good job"] = "bien joué",
    ["nice to meet you"] = "enchanté",
    ["my bad"] = "c'est ma faute",
    ["excuse me"] = "excuse-moi",
    ["one moment"] = "un instant",
    ["one second"] = "une seconde",
    ["right now"] = "tout de suite",
    ["of course"] = "bien sûr",
    ["no problem"] = "pas de problème",
    ["i need to repair my gear"] = "je dois réparer mon équipement",
    ["i need to repair"] = "je dois réparer",
    ["i have to go"] = "je dois y aller",
    ["got to go"] = "je dois y aller",
    ["gotta go"] = "je dois y aller",
    ["i'm coming back"] = "je reviens",
    ["i am back"] = "je suis revenu",
    ["i'm back"] = "je suis revenu",
    ["come here"] = "viens ici",
    ["stay here"] = "reste ici",
    ["on my way"] = "j'arrive",
    ["in a minute"] = "dans une minute",
    ["can you wait"] = "peux-tu attendre",
    ["do you have"] = "as-tu",
    ["i don't have"] = "je n'ai pas",
    ["i need"] = "j'ai besoin",
    ["i want"] = "je veux",
    ["do you want"] = "veux-tu",
    ["let me know"] = "dis-moi",
    ["summon me"] = "invoque-moi",
    ["res me"] = "ressuscite-moi",
    ["run away"] = "fuis",
    ["watch out"] = "attention",
    ["be careful"] = "fait attention",
    ["hold on"] = "tiens bon",
    ["no worries"] = "pas de souci",
    ["you're welcome"] = "de rien",
    ["see you in a bit"] = "à tout à l'heure",
    ["back in a minute"] = "retour dans une minute",
    ["i'm"] = "je suis",
    ["i am"] = "je suis",
    ["you are"] = "tu es",
    ["you're"] = "tu es",
    ["it's"] = "c'est",
    ["it is"] = "c'est",
    ["that's"] = "c'est",
    ["there is"] = "il y a",
    ["there are"] = "il y a",
    ["we are"] = "nous sommes",
    ["they are"] = "ils sont",
    ["what is this"] = "qu'est-ce que c'est",
    ["what's your name"] = "comment t'appelles-tu",
    ["what class are you"] = "quelle est ta classe",
    ["what level are you"] = "quel niveau as-tu",
    ["do you understand"] = "comprends-tu",
    ["do you need"] = "as-tu besoin",
    ["i am a tank"] = "je suis tank",
    ["i am a healer"] = "je suis soigneur",
    ["i am dps"] = "je suis dps",
    ["are you the tank"] = "es-tu le tank",
    ["need a healer"] = "besoin d'un soigneur",
    ["need a tank"] = "besoin d'un tank",
    ["need more dps"] = "il manque des dps",
    ["the group is full"] = "le groupe est complet",
    ["group is full"] = "le groupe est complet",
    ["invite me"] = "invite-moi",
    ["i will invite you"] = "je vais t'inviter",
    ["who is the leader"] = "qui est le chef",
    ["i am dead"] = "je suis mort",
    ["i am lost"] = "je suis perdu",
    ["i'm lost"] = "je suis perdu",
    ["i am new"] = "je suis nouveau",
    ["i'm new"] = "je suis nouveau",
    ["i am a beginner"] = "je suis débutant",
    ["my english is bad"] = "mon anglais est mauvais",
    ["speak slowly"] = "parle lentement",
    ["how do i get there"] = "comment j'y vais",
    ["can you show me"] = "peux-tu me montrer",
    ["at the entrance"] = "à l'entrée",
    ["in the cave"] = "dans la grotte",
    ["on the left"] = "à gauche",
    ["on the right"] = "à droite",
    ["after you"] = "après toi",
    ["take your time"] = "prends ton temps",
    ["no rush"] = "pas de pression",
    ["well played"] = "bien joué",
    ["good game"] = "bon jeu",
    ["nice one"] = "bien joué",
}

D.enfrWords = {
    hello = "bonjour", hi = "salut", hey = "salut", bye = "au revoir", goodbye = "au revoir",
    thanks = "merci", thx = "merci", ty = "merci", please = "s'il te plaît", pls = "s'il te plaît",
    plz = "s'il te plaît", sorry = "désolé", yes = "oui", yeah = "oui", no = "non",
    ok = "d'accord", okay = "d'accord", wait = "attends", ready = "prêt", go = "vas-y",
    come = "viens", help = "aide", heal = "soigne", run = "cours", stop = "arrête",
    now = "maintenant", later = "plus tard", soon = "bientôt", group = "groupe",
    party = "groupe", invite = "invite", loot = "butin", quest = "quête", quests = "quêtes",
    gear = "équipement", armor = "armure", weapon = "arme", repair = "répare",
    repairs = "réparations", mount = "monture", guild = "guilde", dungeon = "donjon",
    level = "niveau", drink = "bois", eat = "mange", gold = "or", silver = "argent",
    copper = "cuivre", bag = "sac", bags = "sacs", item = "objet", items = "objets",
    vendor = "marchand", merchant = "marchand", sell = "vends", buy = "achète",
    price = "prix", cheap = "pas cher", expensive = "cher", friend = "ami",
    friends = "amis", mate = "pote", guys = "les gars", night = "nuit",
    today = "aujourd'hui", tomorrow = "demain", minutes = "minutes", minute = "minute",
    seconds = "secondes", hour = "heure", always = "toujours", maybe = "peut-être",
    sure = "sûr", good = "bon", great = "génial", nice = "sympa", bad = "mauvais",
    wrong = "faux", easy = "facile", hard = "difficile", fast = "vite", quick = "rapide",
    slow = "lent", big = "gros", small = "petit", new = "nouveau", old = "vieux",
    first = "premier", last = "dernier", here = "ici", there = "là-bas", near = "près",
    far = "loin", back = "retour", again = "encore", also = "aussi", just = "juste",
    only = "seulement", because = "parce que", but = "mais", ["and"] = "et", with = "avec",
    without = "sans", ["for"] = "pour", from = "de", my = "mon", your = "ton", me = "moi",
    you = "tu", we = "nous", i = "je", am = "suis", is = "est", are = "es",
    need = "besoin", want = "veux", have = "ai", can = "peux", lfg = "recherche de groupe",
    afk = "absent", brb = "je reviens", bbiab = "je reviens dans un instant",
    gtg = "je dois y aller", g2g = "je dois y aller", np = "pas de problème",
    wtb = "j'achète", wts = "je vends", wtt = "j'échange", btw = "au fait",
    imo = "à mon avis", omw = "j'arrive", asap = "dès que possible",
    grats = "félicitations", gratz = "félicitations", gz = "félicitations",
    lol = "mdr", omg = "oh mon dieu", brt = "je reviens dans une minute",
    idk = "je ne sais pas", nvm = "tant pis", atm = "actuellement",
    what = "quoi", when = "quand", why = "pourquoi", who = "qui", how = "comment",
    water = "eau", food = "nourriture", mana = "mana", health = "vie",
    potion = "potion", bandage = "bandage", summon = "invoque", portal = "portail",
    ghost = "fantôme", corpse = "cadavre", resurrect = "ressuscite",
    dead = "mort", alive = "vivant", lost = "perdu", found = "trouvé",
    find = "trouve", look = "regarde", see = "vois", watch = "regarde",
    know = "sais", think = "pense", say = "dis", tell = "dis", talk = "parle",
    speak = "parle", listen = "écoute", hear = "entends", understand = "comprend",
    remember = "retiens", forget = "oublie", ["try"] = "essaie", give = "donne",
    take = "prends", bring = "apporte", put = "mets", open = "ouvre",
    close = "ferme", start = "commence", begin = "commence", finish = "finit",
    done = "fini", use = "utilise", ["change"] = "change", keep = "garde",
    stay = "reste", move = "bouge", jump = "saute", attack = "attaque",
    fight = "combat", kill = "tue", hide = "cache-toi", follow = "suis",
    protect = "protège", damage = "dégâts", hurt = "blessé", tired = "fatigué",
    poor = "pauvre", yesterday = "hier", week = "semaine", month = "mois",
    year = "an", morning = "matin", evening = "soir", never = "jamais",
    sometimes = "parfois", often = "souvent", one = "un", two = "deux",
    three = "trois", four = "quatre", five = "cinq", six = "six",
    seven = "sept", eight = "huit", nine = "neuf", ten = "dix",
    twenty = "vingt", hundred = "cent", thousand = "mille",
    people = "gens", player = "joueur", players = "joueurs",
    everyone = "tout le monde", somebody = "quelqu'un", nobody = "personne",
    leader = "chef", ["don't"] = "ne pas", ["dont"] = "ne pas",
    ["can't"] = "ne peux pas", ["cant"] = "ne peux pas",
    ["cannot"] = "ne peux pas", ["won't"] = "ne veux pas",
    ["doesn't"] = "ne fait pas", ["isn't"] = "n'est pas",
    ["aren't"] = "n'es pas", ["didn't"] = "n'ai pas",
    ["wasn't"] = "n'étais pas", going = "vais", does = "fait", doing = "fais",
    ["this"] = "ce", ["that"] = "ça", ["these"] = "ces", ["those"] = "ces",
    ["the"] = "le", ["a"] = "un", ["an"] = "un", ["of"] = "de", ["it"] = "ça",
    ["its"] = "son", ["will"] = "va", ["would"] = "voudrais",
    ["should"] = "devrais", ["could"] = "pourrais", ["was"] = "était",
    ["were"] = "étais", ["been"] = "été", ["be"] = "être", ["them"] = "les",
    ["they"] = "ils", ["their"] = "leur", ["about"] = "sur", ["then"] = "alors",
    ["than"] = "que", ["so"] = "donc", ["more"] = "plus", ["less"] = "moins",
    ["get"] = "obtiens", ["got"] = "eu", ["make"] = "fais", ["way"] = "chemin",
    ["road"] = "route", ["something"] = "quelque chose", ["everything"] = "tout",
    ["nothing"] = "rien", ["someone"] = "quelqu'un", ["where"] = "où",
    ["which"] = "lequel", ["very"] = "très", ["really"] = "vraiment",
    ["still"] = "encore", ["already"] = "déjà", ["there"] = "là-bas",
}

D.frenPhrases = {
    ["attends-moi"] = "wait for me",
    ["attends un instant"] = "wait a moment",
    ["attends une seconde"] = "wait a second",
    ["je dois réparer mon équipement"] = "I need to repair my gear",
    ["je dois réparer"] = "I need to repair",
    ["je reviens tout de suite"] = "be right back",
    ["je reviens dans un instant"] = "I'll be back in a minute",
    ["je reviens"] = "I'll be right back",
    ["je dois y aller"] = "I have to go",
    ["je dois partir"] = "I have to leave",
    ["on y va"] = "let's go",
    ["c'est parti"] = "let's go",
    ["suis-moi"] = "follow me",
    ["viens avec moi"] = "come with me",
    ["j'ai besoin d'aide"] = "I need help",
    ["aide-moi"] = "help me",
    ["aide-moi s'il te plaît"] = "help me please",
    ["tu peux m'aider"] = "can you help me",
    ["peux-tu m'aider"] = "can you help me",
    ["je suis prêt"] = "I'm ready",
    ["es-tu prêt"] = "are you ready",
    ["je ne sais pas"] = "I don't know",
    ["je ne comprends pas"] = "I don't understand",
    ["je ne parle pas anglais"] = "I don't speak English",
    ["parles-tu français"] = "do you speak French",
    ["où es-tu"] = "where are you",
    ["où est-il"] = "where is it",
    ["où est"] = "where is",
    ["comment vas-tu"] = "how are you",
    ["merci beaucoup"] = "thank you very much",
    ["à plus tard"] = "see you later",
    ["à bientôt"] = "see you soon",
    ["à tout à l'heure"] = "see you in a bit",
    ["bonne chance"] = "good luck",
    ["bien joué"] = "well done",
    ["bon travail"] = "good job",
    ["pas de problème"] = "no problem",
    ["pas de souci"] = "no worries",
    ["de rien"] = "you're welcome",
    ["un instant"] = "one moment",
    ["une seconde"] = "one second",
    ["tout de suite"] = "right away",
    ["dans une minute"] = "in a minute",
    ["j'arrive"] = "I'm on my way",
    ["viens ici"] = "come here",
    ["reste ici"] = "stay here",
    ["as-tu"] = "do you have",
    ["je n'ai pas"] = "I don't have",
    ["j'ai besoin"] = "I need",
    ["je veux"] = "I want",
    ["veux-tu"] = "do you want",
    ["recherche de groupe"] = "LFG",
    ["j'achète"] = "WTB",
    ["je vends"] = "WTS",
    ["j'échange"] = "WTT",
    ["invoque-moi"] = "summon me",
    ["ressuscite-moi"] = "resurrect me",
    ["fais attention"] = "be careful",
    ["faites attention"] = "be careful",
    ["tiens bon"] = "hold on",
    ["au fait"] = "by the way",
    ["à mon avis"] = "in my opinion",
    ["dès que possible"] = "as soon as possible",
    ["tant pis"] = "never mind",
    ["c'est ma faute"] = "my bad",
    ["bien sûr"] = "of course",
    ["dis-moi"] = "let me know",
    ["je suis revenu"] = "I'm back",
    ["je suis"] = "I am",
    ["tu es"] = "you are",
    ["vous êtes"] = "you are",
    ["il y a"] = "there is",
    ["il n'y a pas"] = "there isn't",
    ["je vais"] = "I'm going",
    ["tu vas"] = "you're going",
    ["nous allons"] = "we're going",
    ["c'est"] = "it's",
    ["qu'est-ce que c'est"] = "what is this",
    ["comment t'appelles-tu"] = "what's your name",
    ["comment tu t'appelles"] = "what's your name",
    ["quelle est ta classe"] = "what class are you",
    ["quel niveau as-tu"] = "what level are you",
    ["comprends-tu"] = "do you understand",
    ["as-tu besoin"] = "do you need",
    ["je suis tank"] = "I'm the tank",
    ["je suis soigneur"] = "I'm the healer",
    ["je suis dps"] = "I'm DPS",
    ["besoin d'un soigneur"] = "need a healer",
    ["besoin d'un tank"] = "need a tank",
    ["le groupe est complet"] = "the group is full",
    ["groupe complet"] = "group is full",
    ["invite-moi"] = "invite me",
    ["je t'invite"] = "I'll invite you",
    ["qui est le chef"] = "who is the leader",
    ["je suis mort"] = "I'm dead",
    ["je suis perdu"] = "I'm lost",
    ["je suis nouveau"] = "I'm new here",
    ["je suis débutant"] = "I'm a beginner",
    ["mon anglais est mauvais"] = "my English is bad",
    ["parle lentement"] = "speak slowly",
    ["parles lentement"] = "speak slowly",
    ["comment j'y vais"] = "how do I get there",
    ["peux-tu me montrer"] = "can you show me",
    ["peux-tu me donner"] = "can you give me",
    ["à l'entrée"] = "at the entrance",
    ["dans la grotte"] = "in the cave",
    ["à gauche"] = "on the left",
    ["à droite"] = "on the right",
    ["après toi"] = "after you",
    ["prends ton temps"] = "take your time",
    ["pas de pression"] = "no rush",
    ["bien joué"] = "well done",
    ["bon jeu"] = "good game",
}

D.frenWords = {
    bonjour = "hello", salut = "hi", coucou = "hi", ["au revoir"] = "goodbye",
    merci = "thanks", stp = "please", ["désolé"] = "sorry", oui = "yes", non = "no",
    ["d'accord"] = "alright", attends = "wait", attendez = "wait", ["prêt"] = "ready",
    ["prête"] = "ready", ["vas-y"] = "go", viens = "come", aide = "help",
    soigne = "heal", soigneur = "healer", tank = "tank", dps = "dps", cours = "run",
    fuis = "run", ["arrête"] = "stop", maintenant = "now", groupe = "group",
    invite = "invite", boss = "boss", butin = "loot", ["quête"] = "quest", ["quêtes"] = "quests",
    ["équipement"] = "gear", armure = "armour", arme = "weapon", ["répare"] = "repair",
    monture = "mount", guilde = "guild", donjon = "dungeon", instance = "instance",
    niveau = "level", bois = "drink", mange = "eat", ["or"] = "gold", argent = "silver",
    cuivre = "copper", sac = "bag", sacs = "bags", objet = "item", objets = "items",
    marchand = "vendor", vends = "sell", vend = "sell", ["achète"] = "buy", prix = "price",
    cher = "expensive", ami = "friend", amie = "friend", pote = "mate",
    copain = "mate", gars = "guys", nuit = "night", ["aujourd'hui"] = "today",
    demain = "tomorrow", minute = "minute", minutes = "minutes", toujours = "always",
    ["peut-être"] = "maybe", bien = "well", ["génial"] = "great", sympa = "nice",
    mauvais = "bad", facile = "easy", difficile = "hard", vite = "fast",
    rapide = "quick", lent = "slow", nouveau = "new", vieux = "old",
    premier = "first", dernier = "last", ici = "here", ["là"] = "there", ["près"] = "near",
    loin = "far", retour = "back", gauche = "left", droite = "right",
    nord = "north", sud = "south", est = "east", ouest = "west", et = "and",
    avec = "with", sans = "without", pour = "for", mon = "my", ton = "your",
    moi = "me", je = "I", tu = "you", nous = "we", suis = "am", es = "are",
    est = "is", ai = "have", as = "have", besoin = "need", veux = "want",
    absent = "AFK", ["félicitations"] = "grats", pardon = "sorry",
    ["excuse-moi"] = "excuse me", ["enchanté"] = "nice to meet you", super = "great",
    attention = "careful", fuis = "run",
    quoi = "what", quand = "when", pourquoi = "why", qui = "who",
    comment = "how", eau = "water", nourriture = "food", mana = "mana",
    vie = "health", potion = "potion", bandage = "bandage",
    invoque = "summon", portail = "portal", ["fantôme"] = "ghost",
    cadavre = "corpse", ressuscite = "resurrect", mort = "dead",
    vivant = "alive", perdu = "lost", ["trouvé"] = "found", trouve = "find",
    regarde = "look", vois = "see", sais = "know", pense = "think",
    dis = "say", parle = "speak", ["écoute"] = "listen",
    entends = "hear", comprend = "understand", retiens = "remember",
    oublie = "forget", essaie = "try", donne = "give", prends = "take",
    apporte = "bring", mets = "put", ouvre = "open", ferme = "close",
    commence = "start", finit = "finish", fini = "done",
    utilise = "use", garde = "keep", reste = "stay", bouge = "move",
    saute = "jump", attaque = "attack", combat = "fight", tue = "kill",
    ["cache-toi"] = "hide", suis = "follow", ["protège"] = "protect",
    ["dégâts"] = "damage", ["blessé"] = "hurt", ["fatigué"] = "tired",
    ["pauvre"] = "poor", hier = "yesterday", semaine = "week",
    mois = "month", an = "year", matin = "morning", soir = "evening",
    jamais = "never", parfois = "sometimes", souvent = "often",
    un = "one", deux = "two", trois = "three", quatre = "four",
    cinq = "five", six = "six", sept = "seven", huit = "eight",
    neuf = "nine", dix = "ten", vingt = "twenty", cent = "hundred",
    mille = "thousand", gens = "people", joueur = "player",
    joueurs = "players", ["tout le monde"] = "everyone",
    ["quelqu'un"] = "somebody", personne = "nobody", chef = "leader",
    donc = "so", alors = "then", ["très"] = "very", beaucoup = "a lot",
    tout = "all", ["même"] = "same", autre = "other", chose = "thing",
    pas = "not", ne = "not",
    ce = "this", cette = "this", ["ça"] = "that", ces = "these",
    le = "the", la = "the", les = "the", de = "of", il = "he",
    elle = "she", ils = "they", ["était"] = "was", que = "that",
    qui = "who", plus = "more", moins = "less", sera = "will be",
    son = "his", sa = "his", ses = "his", notre = "our", votre = "your",
}

local function SplitWords(text)
    local words = {}
    for token in text:gmatch("%S+") do
        words[#words + 1] = token
    end
    return words
end

local function CapitalizeLike(original, replacement)
    if original:sub(1, 1):match("%u") and replacement:sub(1, 1):match("%a") then
        return replacement:sub(1, 1):upper() .. replacement:sub(2)
    end
    return replacement
end

function D:Translate(text, toFrench)
    if not text or text == "" then return text, 0 end

    local links = {}
    text = text:gsub("|c%x+|H.-|h%[.- %]|h|r", function(l)
        links[#links + 1] = l
        return " \1" .. #links .. "\1 "
    end)
    text = text:gsub("|H.-|h%[.-%]|h", function(l)
        links[#links + 1] = l
        return " \1" .. #links .. "\1 "
    end)

    local phrases = toFrench and self.enfrPhrases or self.frenPhrases
    local words = toFrench and self.enfrWords or self.frenWords

    local tokens = SplitWords(text)
    local out = {}
    local replaced, total = 0, 0
    local i = 1

    local function clean(token)
        local pre, core, post = token:match("^(%p*)(.-)(%p*)$")
        return pre, core, post
    end

    while i <= #tokens do
        local matched = false
        for n = 3, 1, -1 do
            if i + n - 1 <= #tokens then
                local cores = {}
                local firstCore = nil
                local ok = true
                for k = 0, n - 1 do
                    local _, core = clean(tokens[i + k])
                    if core == "" then ok = false break end
                    if k == 0 then firstCore = core end
                    cores[#cores + 1] = core:lower()
                end
                if ok then
                    local phrase = table.concat(cores, " ")
                    local tr = phrases[phrase] or (n == 1 and words[phrase]) or nil
                    if tr then
                        local pre = tokens[i]:match("^(%p*)")
                        local lastToken = tokens[i + n - 1]
                        local post = lastToken:match("(%p*)$")
                        out[#out + 1] = pre .. CapitalizeLike(firstCore, tr) .. post
                        replaced = replaced + n
                        total = total + n
                        i = i + n
                        matched = true
                        break
                    end
                end
            end
        end
        if not matched then
            local pre, core, post = clean(tokens[i])
            if core ~= "" then
                total = total + 1
                local tr = words[core:lower()]
                if tr then
                    out[#out + 1] = pre .. CapitalizeLike(core, tr) .. post
                    replaced = replaced + 1
                else
                    out[#out + 1] = tokens[i]
                end
            else
                out[#out + 1] = tokens[i]
            end
            i = i + 1
        end
    end

    local result = table.concat(out, " ")
    result = result:gsub("%s*\1(%d+)\1%s*", function(idx)
        return " " .. links[tonumber(idx)] .. " "
    end)
    result = result:gsub("^%s+", ""):gsub("%s+$", "")
    result = result:gsub("%s+([%p])", "%1"):gsub("%s+", " ")

    local ratio = total > 0 and (replaced / total) or 0
    return result, ratio
end
