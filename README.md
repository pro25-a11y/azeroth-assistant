# Azeroth Assistant

Assistant de jeu pour **WoW Forever** (client 1.60.x, API Mainline/Midnight — `## Interface: 16001`).

## Fonctionnalités (v0.1.0)

### 💰 Vente automatique de la camelote
- Vend automatiquement les objets de **qualité grise** quand tu ouvres un marchand.
- Affiche le nombre d'objets vendus et le montant total gagné.
- Les objets blancs, verts, bleus, violets et légendaires ne sont **jamais** vendus.
- **Liste de protection** : certains objets gris peuvent être conservés (`/aa protect`).
- Suspendre temporairement : maintiens **Maj** en ouvrant le marchand.

### 📜 Acceptation intelligente des quêtes
- Accepte automatiquement les **quêtes normales**.
- **N'accepte jamais** les quêtes répétables, journalières et hebdomadaires.
- **Ignore** les quêtes triviales (bas niveau).
- Ne valide pas automatiquement les quêtes à **plusieurs récompenses** (choix manuel).
- Suspendre temporairement : maintiens **Maj** en parlant au PNJ.

### 🌍 Azeroth Translator (FR ↔ anglais britannique)
- **Mode double** : traductions dans le chat **et/ou** fenêtre dédiée déplaçable (réglable).
- Messages entrants en anglais affichés avec leur traduction française.
- `/tr <message>` traduit ton message français en anglais, **avec relecture et modification obligatoires avant envoi** — aucun message n'est envoyé sans ton accord.
- Dictionnaire embarqué avec vocabulaire WoW (LFG, AFK, BRB, tank, healer, DPS…), protection des liens d'objets.
- La traduction hors-ligne se fait par dictionnaire (v1) ; un module externe complet est prévu en v2.

### 🐺 Travail du cuir
- Ouvre ta fenêtre de métier : l'assistant liste les **composants requis** (sacs + banque), ce que tu possèdes, et **ce qu'il te manque** (ex. `Cuir lourd : 7/12 — il te manque 5`).
- Compte les **recettes réalisables** avec ton inventaire actuel.

### ⚙️ Profils et réglages
- Réglages **par personnage** (chaque perso a son propre profil, sauvegardé automatiquement).
- Panneau de configuration `/aa`.

## Installation
1. Copie le dossier `AzerothAssistant` dans `Interface/AddOns/` du client WoW Forever.
2. Relance le jeu, coche « Azeroth Assistant » dans la liste des addons.
3. Tape `/aa` pour ouvrir les réglages.

## Commandes
| Commande | Effet |
|---|---|
| `/aa` | Ouvrir les réglages |
| `/aa junk` | Vente de camelote on/off |
| `/aa quests` | Quêtes automatiques on/off |
| `/aa trad` | Traducteur on/off |
| `/aa trad window` | Fenêtre de traduction on/off |
| `/aa craft` | Panneau Travail du cuir |
| `/aa protect <lien d'objet ou ID>` | Protéger un objet gris de la vente auto |
| `/aa unprotect <ID ou nom>` | Retirer une protection |
| `/aa protectlist` | Lister les objets protégés |
| `/aa status` | État des modules |
| `/tr <message>` | Traduire un message avant envoi |
| `/aa help` | Aide |

> Astuce : pour protéger un objet gris, tape `/aa protect ` puis **Maj+clic** sur l'objet dans tes sacs pour coller son lien.

## Feuille de route
- v0.2 : dépeçage intelligent (créatures dépeçables et matériaux), traduction via application compagnon.
- v0.3 : GPS avancé, grottes cartographiées, cibles de quête, objets interactifs.
- v0.4 : collections (montures, mascottes, apparences), assistant de progression, alertes.

## Notes techniques
- Interface cible : **16001** (client Forever 1.60.x, API Mainline). À ajuster si Forever change de version d'interface.
- WoW Forever hérite des « secret values » du client moderne : les données de combat restent inaccessibles aux addons (non utilisé ici).
- Testé progressivement sur WoW Forever — signale tout bug avec la commande concernée.
