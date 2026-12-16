---
wp_id: WP-0116
titre: "Rapport de résilience périodique : qu'est-ce qu'openkizuna sans l'IA ?"
statut: a-faire
priorite: moyenne
type: livrable
phase: Suivi-Controle
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 14/12/2026 — demande verbatim : « examine le repo pour générer un document à proposer : la résilience actuelle de la solution. La question : qu'est-ce qu'openkizuna quand on n'utilise pas l'IA ? Le rapport devrait pouvoir être fait régulièrement — ça devrait être de la maintenance du projet de pouvoir reproduire ce rapport régulièrement »"
créé: 2026-12-14
mis_a_jour: "2026-12-14"
---

# WP-0116 — Rapport de résilience périodique : qu'est-ce qu'openkizuna sans l'IA ?

## Objectif

Produire un **rapport reproductible** qui mesure, à date, la **résilience actuelle de la
solution** : ce qu'openkizuna reste quand **l'IA est retirée** (échelle **IA → natif →
fichier**, guide §1.3). Le rapport est une **activité de maintenance** du projet : à
rééxecuter régulièrement (mensuel proposé `[À confirmer]`) pour vérifier que le socle
« du résilient rudimentaire au confort » **tient toujours** — la promesse du kit :
*on perd des capacités à chaque cran, jamais les données*.

**Position assistant (14/12) — le rapport doit être NATIF, pas IA** : reproduire
régulièrement un rapport de résilience **avec une IA** ne prouve rien — le rapport doit
être **généré par le moteur natif** (cran 2 de l'échelle : sans IA, sans internet) ;
l'IA se limite à la **relire** (recommander un WP) et **l'archiver** (`_openkizuna/report/`).
C'est le kit qui s'auto-mesure, comme le projet se documente lui-même.

## Périmètre (à construire)

- [ ] **Trame du rapport** — `docs/report-resilience.md` (la trame est versionnée ; le
  rapport généré est un snapshot horodaté dans `_openkizuna/report/` : `report-resilience-AAAA-MM-JJ.md`)
- [ ] **Commande native** `kizuna resilience` (PS + parité `kizuna.sh`) — sortie = la
  trame remplie sur preuve, sans IA (même posture que `statut`/`menu` : lecture
  déterminée, source unique dans le moteur)
- [ ] **Sections du rapport** (1 section = 1 question mesurée sans l'IA) :
  - **Socle data** : la data vit-elle sans IA ni moteur ? (comptage fichiers · `projet.md`
    + `_openkizuna/` par projet scanné · git = dernier commit + dirty)
  - **Cran natif — le moteur** : `kizuna.ps1`/`kizuna.sh` exécutables (test non interactif
    `statut`) · commandes du dispatch couvertes + **parité PS/bash** détectée (les `Cmd-*`
    des deux moteurs) · version du bundle (`.openkizuna.version`)
  - **Cran fichier — le bootstrap** : lanceur + bootstrap présents dans chaque projet
    mince · le chemin d'ascension `bootstrap` (pointer / chercher / installer) intègre
  - **Dépendances** : ce qui EST exigé par le socle (git, PowerShell/bash) vs ce qui est
    optionnel (Node/opencode/Obsidian) — le socle **ne doit exiger aucune marque**
    (posture WP-0103 : nommer la catégorie, pas la marque)
  - **Modules** (WP-0113/0115) : la dégradation annoncée se vérifie-t-elle —
    `modules` absente = comportement actuel
  - **Drift** : la doc (guide §1.3 · manifeste) correspond-elle encore au code (commandes
    du dispatch ≠ doc = dérive)
- [ ] **1ʳᵉ version du rapport** (14/12) — sur la base du repo actuel
- [x] **Maintenance** : périodicité = **mensuel** (14/12, journal 036) + rappel **à la
  main** (un hook `journal-watch`-style si la charge le justifie) + `kizuna resilience`
  qui écrit le snapshot horodaté dans `_openkizuna/report/`

## Notes

- Ancrage existant : **`_openkizuna/report/README.md`** dit déjà « Générable à partir de
  `backlog/` + `fiche.md` » — ce WP **étend** la sémantique du dossier aux reports de
  résilience (1 ligne dans le README).
- Sources de doctrine : décision 08/11 (`decisions.md` — 3 modes en dégradation résiliente)
  · `docs/du-resilient-rudimentaire-au-confort.md` (le manifeste : « le socle est si bas
  qu'aucune panne ne peut être pire que lui ») · guide §1.3 (la table des 3 modes) ·
  WP-0026 (la doc des 3 modes).
- **1ʳᵉ lecture du 14/12** (base de la trame, à figer dans le rapport v1) : socle data OK
  (102 commits · 522 fichiers MD) · moteur OK (12 `Cmd-*` couverts, testé `statut`) ·
  **écart repéré** : `bootstrap.ps1`/`.sh` **absents à la racine du kit** (le kit est un
  projet, le bootstrap est le chemin d'ascension depuis le cran fichier — candidat de la
  1ʳᵉ amélioration du rapport).
- **Ouvert** : le rapport porte-t-il un **verdict** (vert/orange/rouge par section) ou est-il
  neutre (l'état + le delta) ? — `[À trancher]`
