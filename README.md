# Azeroth Assistant

> v0.2.0 — nouvelle **🧭 Boussole de quêtes** (flèche automatique vers ta quête, `/aa next`), remplace Questie (affichage) et TomTom. Programme compagnon de traduction complète dans le dossier `companion`.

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
- Dictionnaire embarqué enrichi (phrases complètes, questions, nombres, vocabulaire de groupe et WoW : LFG, AFK, BRB, tank, healer, DPS…), protection des liens d'objets.
- **Limite connue** : un addon WoW ne peut pas accéder à Internet ; la traduction 100 % complète nécessitera la v2 (programme compagnon sur PC, comme RuneLingo).

### 🧭 Boussole de quêtes (nouveau — remplace TomTom)
- La flèche du minimap pointe automatiquement vers la quête que tu viens d'accepter.
- Quand tu termines une quête, la flèche passe à la suivante toute seule.
- `/aa next` pour pointer vers la quête suivante de ton journal.
- **Sur la carte** : le client moderne affiche nativement les quêtes disponibles de ta zone (icône de filtre 👁️ en haut de la carte) — l'assistant n'accepte automatiquement que celles adaptées à ton niveau (jamais les triviales ni répétables).
- **Griffons, zeppelins, points de tp** : mêmes filtres natifs de la carte (cases « chemins aériens » / « transports »).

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
| `/aa protect <lien d'objet ou ID>` | Protéger un objet gris de la vente auto |
| `/aa unprotect <ID ou nom>` | Retirer une protection |
| `/aa protectlist` | Lister les objets protégés |
| `/aa next` | Flèche vers la quête suivante (boussole) |
| `/aa status` | État des modules |
| `/tr <message>` | Traduire un message avant envoi |
| `/aa help` | Aide |

> Astuce : pour protéger un objet gris, tape `/aa protect ` puis **Maj+clic** sur l'objet dans tes sacs pour coller son lien.

## Feuille de route
- v0.3 : traduction encore plus fluide via l'application compagnon, dépeçage intelligent (créatures dépeçables et matériaux), GPS avancé et grottes cartographiées.
- v0.3 : GPS avancé, grottes cartographiées, cibles de quête, objets interactifs.
- v0.4 : collections (montures, mascottes, apparences), assistant de progression, alertes.

## 🌍 Traduction complète : le programme compagnon (v2)

Pour des traductions **100 % complètes** (l'addon seul est limité, WoW interdisant l'accès à Internet aux addons), utilise le programme compagnon : voir **[companion/README.md](companion/README.md)**.
- Traduction anglaise → française de tout le chat dans une fenêtre dédiée.
- Tes messages français → anglais, copiés dans le presse-papiers (tu valides toujours ce qui est envoyé).
- Aucun mot de passe, aucune modification du jeu, code entièrement visible dans ce dépôt.

## Notes techniques
- Interface cible : **16001** (client Forever 1.60.x, API Mainline). À ajuster si Forever change de version d'interface.
- WoW Forever hérite des « secret values » du client moderne : les données de combat restent inaccessibles aux addons (non utilisé ici).
- Testé progressivement sur WoW Forever — signale tout bug avec la commande concernée.
