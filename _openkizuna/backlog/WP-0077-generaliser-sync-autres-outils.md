---
wp_id: WP-0077
titre: "Le track multi-outils de sync — contrat de connecteur + config 2 couches (préférences/capacités) + bibliothèque de dev (sac de fonctions sans main, PR, copie à la création) + dispatcher kizuna sync <outil>"
type: amelioration
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-244"
source: "session du 02/12/2026 — verbatim utilisateur : « autre note à garder en mémoire, on le fera après quand ce qui est ci-dessus est stabilisé ; c'est décrire ce fonctionnement pour les autres outils de sync (car là je bosse sur OP, mais il faudrait le permettre pour jira, planner, … et superproductivity) » — amendé 06/12 : devient le PARENT du track (décision architecture 06/12)"
créé: 2026-12-02
mis_a_jour: "2026-12-11 — **amendé (brique 2, WP-0111)** : l'**ordre d'exécution** du 3° change — **1° contrat** → **2° migration d'`op_sync` dans son propre repo** (WP-0111 — le pattern prouvé : 1 outil = 1 repo **sur la forge** ; le bundle ne garde **zéro connecteur** : contrat + dispatcher + slots seulement) → **3° sp_sync (WP-0096)** — **naît directement dans son propre repo** (plus de `tools/sp_sync/` dans le bundle) → **4° bibliothèque par diff** des 2 implémentations → **5° dispatcher + panneau « plugins »** ; le **pattern d'isolation** passe de « 1 dossier à copier » (WP-0074) à « **1 repo à cloner** » (11/12) ; la **recette votre organisation** d'`op_sync` sort du repo public (N-023 — elle part côté GitLab) — 2026-12-06 — **passe `haute` + périmètre élargi (décision 06/12, casquette cp déduite)** : le WP devient le **parent du track multi-outils** — l'ordre d'exécution 06/12 : **1° le contrat de connecteur** (la normalisation de l'usage — la priorité : « le plus important c'est l'utilisateur et l'intégrité ») · **la config 2 couches** (préférences partageables 4 niveaux / capacités personnelles veto hors projet/kit — `~/.config/<nom>` XDG + override env) · **WP-0096 (SP)** = le 2ᵉ cas réel · **2° la bibliothèque de dev** (sac de fonctions **sans main**, nourri par PR, **consommé à la création** — jamais d'import à l'extraction ; extraction **par diff après SP**, pas par conception) · **3° le dispatcher** `kizuna sync <outil>` (automatisation sans IA) ; le titre change → le sujet du ticket OP sera rafraîchi à la prochaine sync"
op_id_doublon: [PROJET-172]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-244
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487950"
---

# WP-0077 — Le track multi-outils de sync (contrat + config 2 couches + bibliothèque + dispatcher)

## Objectif

Le **parent du track multi-outils de sync** (WP-0095 = le cadrage « les md = la
source de vérité, la sync vers les outils des participants » ; WP-0074 = le 1ᵉʳ
connecteur OP ; WP-0096 = le 2ᵉ, SP) : avant d'ajouter la **spécificité** d'un
outil, poser ce que **tous les connecteurs partagent** —

1. **le contrat de connecteur** (la normalisation de l'usage — **la priorité**,
   décision 06/12 : « le plus important c'est l'utilisateur et l'intégrité ») ;
2. **la config 2 couches** (préférences / capacités) ;
3. **la bibliothèque de dev** (la fédération — pour qui *construit* un connecteur) ;
4. **le dispatcher** (l'automatisation sans IA).

L'ordre 06/12 (verbatim) : « 1° normaliser les fonctionnement, 2° fédérer les
fonctions communes, 3° normaliser la configuration, 4° ne pas perdre de vue qu'on
veut viser l'automatisation sans ia — et seulement derrière cela ajouter les
spécificités selon les outils de ticketing. »

## Les tranchés de la décision 06/12

- **Priorité = l'usage et l'intégrité** (normalisation de l'usage d'abord).
- **Bibliothèque « partagée » = une proposition, une bibliothèque disponible pour
  faire évoluer les outils de sync — pas un outil central qui a des plugins par
  outil tiers** (amendement 06/12 : **pour les développeurs** d'outils de sync,
  **pas pour l'utilisateur** de l'auxiliaire).
- **La config est dédoublée** : le code est dans l'install centrale de l'auxiliaire,
  les tickets dans chaque projet → **les préférences de projet** vont dans le
  **sous-dossier du projet dédié à l'auxiliaire** (`_meta/` — pas la racine du
  projet) ; **la config propre à l'utilisateur** est **hors du projet ET hors du
  répertoire de l'auxiliaire** (l'auxiliaire est lui-même un projet — le tien).
- **L'unité = l'instance + le projet** : chaque instance a son **propriétaire** qui
  fixe ses préférences **pour l'ensemble de ses projets + pour chaque projet** ; un
  projet **partagé** propage ses **préférences de projet**, sans empêcher le
  **gestionnaire de l'autre environnement** de fixer **les siennes** — « profil
  solo » = **mauvaise unité** (correction 06/12).

## Critères de réalisation

- [ ] **1° Le contrat de connecteur** (normalisation de l'usage — **la priorité**) —
      1 doc **source unique** (candidat `docs/` — emplacement à trancher à la
      réalisation) : les **5 commandes** + sémantique (`verify`/`status`/`plan`/
      `audit` lecture seule · `sync` écrit) ; le **rituel** (`verify` d'abord ·
      `plan` + **GO** avant `sync` · annonce de chaque écriture · orphelin **signalé,
      jamais supprimé** · **jamais de skip silencieux**) ; les **garanties
      d'intégrité** (md = source de vérité unique · écriture bornée = miroir
      `<outil>_*` + `mis_a_jour` · **idempotence par le token `WP-NNNN`** · jamais de
      suppression côté distant) ; le **schéma de config 2 couches** (ci-dessous) ; la
      **checklist de conformité par connecteur** (chaque outil déclare la même
      forme — c'est ce qui tue la dérive, pas la bibliothèque).
- [ ] **La config 2 couches** (2 natures qu'on ne mélange pas) :
      - **préférences** (ce qu'on veut) — partageables, **fusionnées par priorité**,
        4 niveaux : `WP (frontmatter)` → `machine par projet` (le propriétaire de
        l'instance, pour CE projet) → **`projet`** (`_meta/` — partageable, **propage
        avec le projet**) → `machine globale` → **défaut kit = ça sync** ;
      - **capacités** (ce qu'on peut) — **personnelles, en veto** (intersection) :
        URL/porte · token · cookie · joignabilité — **machine seulement**
        (`~/.config/<nom>` XDG cross-OS + **override par env** — **jamais dans le
        projet/le kit**) ; **le nom est figé plus tard** (renommage « auxiliaire » —
        journal 023) ;
      - **intégrité** : **aucun secret dans `_meta/`** · capacité absente = outil
        **indisponible signalé clairement** (pas de skip silencieux) · la **cible**
        (quelle instance / quel projet distant) = **identité projet** (frontmatter
        `projet.md` — déjà lu par `op_sync`) + config projet, **pas doublée**.
- [ ] **3° Le dispatcher — l'automatisation sans IA** : **`kizuna sync <outil>`**
      (commande native, parité PS+sh, déterministe — règle N-002 : déterministe =
      commande native, jugement = IA) ; la skill IA = confort par-dessus
      (verify → plan → GO), **jamais la seule voie**.
- [ ] **2° (exécutée après WP-0096) La bibliothèque de dev** — **pour les
      développeurs d'outils de sync, pas pour l'utilisateur** : un **sac de
      fonctions SANS main** (pas de CLI, pas de flux — le **flux reste 100 % dans
      l'outil**, l'inversion « pas d'outil central » est conservée) ; **nourri par
      PR** (promotion après usage : une fonction développée **visiblement** dans un
      outil, prouvée en terrain, monte vers le central — d'un connecteur externe en
      mode « plugin », c'est la **PR du plugin vers le projet central**) ;
      **consommé à la création** (l'outil s'en **copies** au moment de sa naissance,
      puis est 100 % autonome — **jamais d'import à l'exécution** : « plugin = 1
      dossier à copier » + stdlib-only restent) ; **contenu** : la **moitié
      mécanique stable** (chargement de la config 2 couches, frontmatter, listing
      des WPs, token `WP-NNNN`, miroir, montée racine, signalements) — la **moitié
      API divergente** = **recette par connecteur** (pattern `connexions.md`),
      **jamais dans la bibliothèque** (l'incident OP 3×72 = 3 fixes de *réalité*,
      pas de design) ; **extraction par diff des 2 implémentations réelles**
      (`op_sync` + `sp_sync`) **après WP-0096** — pas par conception (N=1,5 :
      le core conçu en l'abstrait = l'erreur la plus chère) ; emplacement :
      `tools/sync_lib/` `[À trancher]`.
- [ ] **La carte de correspondance par outil** (Jira : epic/issue · Planner :
      tâche/plan · SuperProductivity : tâche/projet · GitHub/GitLab : issue) : id,
      sujet, description, statut, dates, url — 1 section par outil **dans la doc du
      contrat** (critère 1°).
- [ ] **Chaque implémentation suit le même contrat** (1 dossier autonome, stdlib,
      règles d'or identiques) — pré-requis du passage en **plugin** (README §5).

## Notes

- **Pour/contre de la modularité pesé 06/12** (poids du produit VS poids de la
  gestion) : **contre** le **noyau de code partagé dès aujourd'hui** (3 options
  pesées : A = 1 outil 1 dossier autonome (statu quo) · B = core partagé +
  adaptateurs · **C retenu** = contrat + config unifiée + squelette + dispatcher —
  C = B différé avec déclencheur écrit) ; **le déclencheur** : **après WP-0096 (SP),
  par diff des 2 implémentations réelles** ; le **3ᵉ connecteur** ou une **dérive
  réelle** entre `op_sync` et `sp_sync` = **accélération** de l'extraction.
- **L'ordre d'exécution** (≠ l'ordre des priorités conceptuelles) : contrat (1°) →
  config 2 couches → **WP-0096 (SP)** → bibliothèque (2°, par diff) → dispatcher
  (3°, peut précéder la bibliothèque — 1 commande qui appelle l'outil existant).
  **AMENDÉ 11/12 (brique 2, WP-0111)** : l'ordre passe à — contrat (1°) →
  **migration op_sync** (2°, le pattern « 1 outil = 1 repo sur la forge » prouvé) →
  **sp_sync** (3°, dans son propre repo) → bibliothèque (par diff) → dispatcher +
  panneau « plugins ». Le **bundle ne garde zéro connecteur** (aucune exception) —
  la **recette votre organisation** d'`op_sync` sort du repo public (N-023, elle part côté GitLab).
- **Le sync retour n'est plus « hors périmètre »** : c'est le sens **`pull`**
  (WP-0095, l'intake) — cadré là, appliqué par chaque connecteur.
- **Affinités** : WP-0095 (le track md = source + modèle de direction push/pull +
  cascade des états + intake — **1ᵉʳ connecteur OP**) · WP-0096 (connecteur SP —
  le **2ᵉ cas réel**, déclencheur de l'extraction) · WP-0074 (l'outil OP — la
  référence du contrat) · WP-0076 (properties — la même mécanique par outil) ·
  WP-0030 (connecteurs de synchro) · WP-0031 (portabilité OpenProject) · WP-0046
  (outils d'interface) · README `tools/op_sync/` §5 (passage en plugin).
