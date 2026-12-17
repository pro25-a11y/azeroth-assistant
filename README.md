# Azeroth Translator (AzerothAssistant)

Addon de **traduction FR ↔ anglais britannique** pour **WoW Forever** (client 1.60.x, API Mainline — `## Interface: 16001`).

> v0.3.0 — l'addon est désormais **dédié à la traduction** : les modules de gameplay (vente de camelote, quêtes, boussole, guide) ont été retirés ; utilise **Questie**, **TomTom** et **Leatrix Maps** pour ces besoins (voir plus bas).

## Fonctionnalités

### 🌍 Traduction du chat (dictionnaire embarqué)
- Les messages anglais reçus (dire, crier, MP, groupe, raid, guilde, canaux) sont suivis de leur traduction française **directement dans le chat**.
- Dictionnaire embarqué : phrases complètes, questions, négations, nombres, vocabulaire WoW (LFG, AFK, BRB, tank, healer, DPS…), protection des liens d'objets.
- N'affiche une traduction que si elle est **fiable** (assez de mots reconnus) — jamais de traductions bancales.

### 🪟 Fenêtre de traduction dédiée
- Fenêtre déplaçable qui centralise les échanges traduits (`/aa trad window`).

### ✍️ Tes messages : relecture obligatoire
- `/tr <message en français>` → traduction anglaise proposée dans une fenêtre, **modifiable**, boutons d'envoi (Dire, Crier, Groupe, Raid, Guilde) — **rien n'est jamais envoyé sans ton accord**.

### 💻 Programme compagnon (traduction complète)
Un addon WoW ne peut pas accéder à Internet : pour traduire **100 % de n'importe quelle phrase**, lance le programme compagnon sur ton PC — voir **[companion/README.md](companion/README.md)** :
- lit le log du chat de WoW et traduit tout via le service gratuit MyMemory ;
- fenêtre dédiée à côté du jeu + traduction de tes messages avec copie presse-papiers ;
- aucun mot de passe, aucune modification du jeu, code entièrement visible dans ce dépôt.

## Installation
1. Copie le dossier `AzerothAssistant` dans `_forever_\Interface\AddOns\` (le fichier `AzerothAssistant.toc` doit être directement dedans — nom sans espace).
2. Redémarre complètement le jeu, coche l'addon à l'écran de sélection.
3. Tape `/aa` pour les réglages.

## Commandes
| Commande | Effet |
|---|---|
| `/aa` | Réglages |
| `/aa trad` | Traducteur on/off |
| `/aa trad window` | Fenêtre de traduction on/off |
| `/tr <message>` | Traduire avant envoi |
| `/aa status` | État du traducteur |
| `/aa help` | Aide |

## Les addons recommandés pour le gameplay (CurseForge, filtre "Forever")
- **Questie** (+ QuestieDB, QuestieTrace) — quêtes visibles dans toute la zone, filtre de niveau ; décocher "Auto accept".
- **TomTom** — flèche à l'écran avec distance vers tes objectifs (activer les waypoints dans les options Questie).
- **Leatrix Maps** — révéler toute la carte, même les zones non explorées.
- **RestedXP Guide** (gratuit) — guidage pas à pas du leveling.

## Notes techniques
- Interface cible : **16001** (client Forever 1.60.x, API Mainline).
- Réglages sauvegardés **par personnage** (profils automatiques).
- WoW Forever hérite des « secret values » du client moderne — non utilisé ici.
