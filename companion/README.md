# 🌍 Azeroth Translator Compagnon (v2)

Le programme qui traduit **vraiment et complètement** — l'addon seul n'y arrive pas car WoW interdit aux addons d'accéder à Internet. Ce programme tourne sur ton PC, à côté du jeu.

## Sécurité — ce que fait et ne fait pas ce programme

**Fait :**
- lit uniquement le fichier `ChatLog.txt` que WoW écrit déjà sur ton disque ;
- envoie le texte des messages au service de traduction gratuit **MyMemory** (HTTPS) ;
- affiche les traductions dans sa fenêtre et copie tes messages traduits dans le presse-papiers.

**Ne fait pas :**
- aucun mot de passe, aucun accès à ton compte, aucune information de connexion ;
- aucune installation cachée, aucun démarrage automatique, aucun droit administrateur ;
- aucune modification du jeu (aucun risque de sanction : c'est le principe autorisé des outils type RuneLingo).

Le code est entièrement lisible ici : [`azeroth_translator.py`](azeroth_translator.py).

## Installation (une seule fois)

1. Installe **Python** (gratuit) : va sur [python.org/downloads](https://www.python.org/downloads/), télécharge, et **coche bien la case "Add Python to PATH"** à la première étape de l'installation.
2. Active le log du chat dans WoW Forever : en jeu, tape **`/console chatLogging 1`** (à refaire après chaque redémarrage complet du jeu — on l'automatisera plus tard).
3. Copie le dossier `companion` où tu veux sur ton PC (par exemple sur le Bureau).

## Utilisation à chaque session de jeu

1. Lance le jeu, tape `/console chatLogging 1` dans le chat.
2. Double-clique sur **`Lancer Azeroth Translator.bat`**.
3. Dans la fenêtre du programme :
   - vérifie le **dossier du jeu** (par défaut `C:\Program Files (x86)\World of Warcraft`),
   - tape **ton pseudo** pour que tes propres messages ne soient pas traduits,
   - clique **▶ Démarrer la traduction** — la barre d'état doit devenir verte avec le chemin du log.
4. Les messages anglais du jeu apparaissent dans la fenêtre avec leur traduction 🇫🇷.
5. Pour parler : tape ton message en français en bas, clique **🌍 Traduire**, puis **📋 Copier** et colle-le dans le chat du jeu (Ctrl+V). Rien n'est jamais envoyé au jeu sans toi.

## Dépannage

| Problème | Solution |
|---|---|
| « ChatLog.txt introuvable » | Tape `/console chatLogging 1` en jeu, envoie un message dans le chat, puis clique ▶ à nouveau. Vérifie le chemin du dossier du jeu. |
| « traduction indisponible (Quota…) » | Le service gratuit MyMemory est limité par jour ; réessaie plus tard. |
| La fenêtre ne s'ouvre pas | Python n'est pas installé ou « Add to PATH » n'a pas été coché — réinstalle Python. |
