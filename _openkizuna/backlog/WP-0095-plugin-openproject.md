---
wp_id: WP-0095
titre: "Track « plugin openproject » — les md du backlog = fichiers de travail et d'échange (source de vérité unique), sync sélective (par défaut tous) vers les outils des participants — OpenProject = 1er connecteur"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 06/12/2026 — verbatim utilisateur : « l'idée c'est de pouvoir liéer les md du backlog local avec openproject. il faut savoir que ces fichiers deviennent des fichiers de travail et d'échange. Le but c'est que tous les tickets existent ici en md, et puis selon les usages, certains (par défaut tous) soient synchronisés avec les outils des participants. OpenProject, Jira, Planner, SuperProductivity, Github issues, Gitlab issues, .... Et ici on ne s'occupe que de openproject »"
créé: 2026-12-06
mis_a_jour: "2026-12-06 (v2 — décision architecture 06/12) : **la sélection passe de 2 niveaux à 4 niveaux de préférences** (`WP (frontmatter)` → `machine par projet` → `projet (_meta/ — partageable, propage)` → `machine globale` → défaut kit) + **capacités personnelles en veto** (machine seulement, hors projet/kit — `~/.config/<nom>` XDG + override env, jamais de secret dans `_meta/`, capacité absente = indisponible **signalé**) + « profil solo » = mauvaise unité (l'unité = l'instance + le projet) + la bibliothèque partagée = actif **dev** (WP-0077 parent du track, passe `haute`) + connecteur SP = **WP-0096** — 2026-12-06 — modèle de direction tranché (config niveau outil + frontmatter niveau WP override + pull = intake) + **cascade des états** (3 emplacements config/frontmatter/élément-outil × 3 états non déterminée/concordante/différente — priorité frontmatter > config > défaut · md = source > ticket) + **challenge des verbes** (`push`/`pull`/`push-pull` gardés · `dont-*` redondants en enum → A 4 valeurs `off` (reco v1) vs B masque `[À trancher]`)"
---

# WP-0095 — Track « plugin openproject » : les md = la source, la sync vers les outils des participants

## Objectif

Poser le **track** qui fait des **md du backlog local** (`_meta/backlog/`) à la fois
**fichiers de travail et d'échange** et **source de vérité unique** (« tous les tickets
existent ici en md »), avec une **synchronisation sélective (par défaut tous)** vers les
outils des participants. **OpenProject = le 1ᵉʳ connecteur** ; les autres (Jira, Planner,
SuperProductivity, GitHub/GitLab issues) suivent par le **même pattern**.

## Le cadrage (la vision)

- **md = fichier de travail et d'échange** : la note n'est pas un todo local, c'est la
  **surface de travail partagée**. Le ticket distant (OP / …) = un **miroir de diffusion**
  pour les participants qui travaillent dans leur outil ; le **md reste le canonique**.
- **Tous les tickets existent en md** : le md est le **superset** — rien n'existe que dans
  l'outil distant. (Renforce la règle d'or WP-0074 : la source de vérité = le Markdown local.)
- **Sync sélective, par défaut tous** : par défaut, **tous** les WPs sont synchronisés vers
  l'outil ; selon l'usage, on peut **rester** sur un sous-ensemble (exclure / inclure).
- **Un outil tiers peut être la source d'un NOUVEAU WP** (point 06/12) : la
  direction unique (md → outil) vaut pour les **WPs existants** ; un ticket créé
  **dans l'outil** peut **ensemencer** un WP → un md local créé à partir du ticket.
  C'est le canal **intake**, et il apporte **toutes les problématiques de conflit et
  redondance** (reconnaissance, doublons, numérotation, origine) — à cadrer ici, pas
  à ignorer.

## La logique de cascade des états (le cœur du modèle — à fixer, 06/12)

Trois **emplacements** portent un état pour un (WP × outil) : **la config** (machine,
niveau outil) · **le frontmatter** (niveau WP) · **l'élément dans l'outil** (le ticket,
état live). Une valeur y est **non déterminée** (absente) · **déterminée et
concordante** (présente, égale au niveau en dessous) · **différente** (présente, ≠) —
la cascade croise les états et applique la **priorité**.

**Niveau 1 — le comportement** (sync ou pas, quel sens) : priorité
**frontmatter > config > défaut kit** :

| Config (outil) | Frontmatter (WP) | Résultat |
|---|---|---|
| non déterminée | non déterminée | **défaut kit : ça sync** (sens par défaut `[À confirmer]`) |
| déterminée X | non déterminée | **X** (la config s'applique) |
| déterminée X | déterminée X (concordante) | **X** |
| déterminée X | déterminée Y ≠ X (différente) | **Y** — le frontmatter l'emporte (override, verbatim 06/12) |

**Niveau 2 — la valeur** (le md vs le ticket, quand le sens est autorisé) : priorité
**md = source > ticket = miroir** :

| Md (source) | Ticket (outil) | avec `push` | avec `pull` |
|---|---|---|---|
| A | absent | **créer** le ticket (A) | rien |
| A | A (concordante) | no-op | no-op |
| A | B (différente) | **update** du ticket (A gagne — md = source) | **B importé → proposition** dans le md (jamais d'écrasement silencieux — `[À trancher]` : A gagne toujours / B gagne (l'échange) / proposition humaine) |
| absent | B | rien | **intake** : proposition de création du md (critère Intake) |

> Les **actions de conflit existent déjà côté push** (`rebuild-sync --conflit`
> skip/update/ecrase/cloture/propose, WP-0074) — côté `pull`, le même vocabulaire est à
> **mireiller** (symétrique).

### Le challenge des verbes (06/12)

- **`push` / `pull` : gardés** — familiers (git), courts ; **l'ancrage est posé** :
  `push` = md → outil (source → miroir), `pull` = outil → md (miroir → source).
- **`dont-push` / `dont-pull` : contre, tels quels dans l'enum** — (a) **trou dans
  l'enum** : en valeur autonome, « sans push » se lit deux façons — soit « rien du
  tout » (synonyme de `dont-pull`), soit « le sens contraire seulement » (synonyme de
  `pull`) — redondant dans les deux lectures ; (b) **langue** : « dont » (anglais
  *don't*) dans un vocabulaire du kit qui reste lisible FR.
- **2 fixes cohérents** `[À trancher]` :
  - **A (recommandé v1)** : enum à **4 valeurs** — `push-pull` · `push` · `pull` ·
    `off` — exhaustif et sans ambiguïté (`off` = pas de sync dans aucun sens).
  - **B** : garder `dont-*` comme **masque soustractif** (interdit un sens sur la base
    trouvée) : `dont-push` + `push-pull` = `pull` · `dont-push` + `push` = `off` ·
    `dont-push` + `pull` = `pull` — plus expressif (« **jamais** de push » explicite)
    mais une table de combinaison = plus de complexité pour la v1.

## Critères de réalisation

- [ ] **Mécanisme de sélection + direction** — **4 niveaux de préférences** fixent
      les outils de sync (tranché 06/12, **amendé 06/12 v2** — « profil solo » =
      mauvaise unité : l'unité = **l'instance** + **le projet**) : `WP
      (frontmatter)` → `machine par projet` (le **propriétaire de l'instance** fixe
      ses préférences pour **CE** projet — « permettre au gestionnaire de l'autre
      environnement de fixer ses préférences ») → **`projet`** (dans **`_meta/`** —
      le sous-dossier dédié à l'auxiliaire, **pas la racine du projet** —
      **partageable, propage avec le projet**) → `machine globale` → **défaut kit**
      (config vide = **ça sync**) ; **précédence** : du plus haut au plus bas (un
      niveau déterminé l'emporte sur les suivants — le verbatim 06/12 « la config
      dit si un outil sync ou pas, le frontmatter peut le contredire, si la config
      ne dit rien ça sync » est conservé, **élargi** de 2 niveaux). Les
      **capacités** (URL/porte · token · cookie · joignabilité) sont
      **personnelles, en veto** (intersection) : **machine seulement**
      (`~/.config/<nom>` XDG cross-OS + override env — **hors du projet ET du kit**,
      le kit est lui-même un projet), **jamais dans `_meta/`** ; capacité absente =
      outil **indisponible signalé clairement** (jamais de skip silencieux).
      **Directions** : `push` = md → outil (le sync WP-0074) · `pull` = outil → md
      (**l'intake**) · `push-pull` = les deux ; **l'enum des verbes est challengé**
      (section « Le challenge des verbes ») — `[À trancher : A 4 valeurs vs B
      masque]`. Reste : **nom/syntaxe exacte** de la clé frontmatter (candidat
      `sync:`) + la **direction par défaut** quand la config est vide
      (`push-pull` ? `[À confirmer]`).
- [ ] **Intake (outil → nouveau WP)** `[À trancher : mécanisme]` — **le sens `pull`**
      (critère sélection ci-dessus) appliqué aux **nouveaux tickets** : détection d'un
      ticket **sans md local**
      (ni liaison, ni token `WP-NNNN` du sujet) → **proposition** de création du md
      local (jamais de création silencieuse). Les problématiques à trancher :
      **conflit** (ticket qui ressemble à un WP existant mais sans clé → signalé, pas
      fusionné par la force) · **redondance** (le ticket déjà lié par une autre note —
      1 ticket = 1 md, jamais 2) · **numérotation** (le nouveau md = le **prochain
      WP-NNNN stable**, jamais de réutilisation de numéro) · **origine** (le
      frontmatter du md porte l'origine = outil + id du ticket d'où il vient +
      date d'intake). L'intake **réutilise le signal d'orphelin existant** de
      `op_sync` (WP-0074 : ticket sans md local = « orphelin » signalé, jamais
      supprimé) — l'outil ne crée jamais un md silencieusement, c'est l'**humain**
      (ou l'agent sur GO) qui accepte la proposition.
      **Invariant** : après intake, le md = la source ; le ticket d'origine = le miroir
      de la même note (l'intake est un ensemencement, pas un second flux de vérité).
- [ ] **OpenProject = 1ᵉʳ connecteur** : brancher la sélection sur l'outil existant
      `tools/op_sync/` (WP-0074) — `sync` / `plan` / `audit` **filtrent sur `sync:`**
      (un WP `sync: none` ou sans `op` n'est pas poussé). Zéro changement d'architecture :
      l'outil est déjà isolé, stdlib, **prêt au passage en plugin** (README §5).
- [ ] **Le reste du track est tracé, pas dupliqué** : **WP-0076** (commande `properties` —
      propriétés de ticket → frontmatter) + **WP-0077** (généraliser le pattern à Jira,
      Planner, SuperProductivity, GitHub/GitLab issues — la **carte de correspondance** par
      outil + le **contrat commun** de connecteur).
- [ ] **Plugin** : le passage `tools/op_sync/` → **plugin** (README §5 : copier le dossier +
      le skill `ap-op-sync`, adapter les 3 chemins de config) = la forme finale de ce track.
      **Ici, OpenProject seulement** (les autres connecteurs = WP-0077).

## Notes

- **Ce WP ne duplique pas** : l'outil de sync OpenProject **existe déjà** (WP-0074, v0.3,
  `rebuild-sync` implémenté 04/12). **Ce WP apporte le cadrage + la sélection (par défaut
  tous)** et positionne OpenProject comme 1ᵉʳ connecteur d'un track multi-outils.
- **Direction (tranché 06/12, verbes challengés même session)** : **configurable** —
  fixés par la **config** (niveau outil) et overridables par le **frontmatter**
  (niveau WP) ; **`pull` = l'intake** (outil → md) ; **l'enum des verbes**
  `[À trancher : A 4 valeurs `off` vs B masque `dont-*`]` (challenge : `dont-push` /
  `dont-pull` redondants en enum — section « Le challenge des verbes »). **Dépasse la
  simplification v0** de WP-0074 (« direction unique md → outil, sync retour = WP de
  suivi ») : le **pull** est un sens de sync à part entière. Le **md reste la source de
  vérité** ; la collision « valeur modifiée dans l'outil » = la case `différente` du
  niveau 2 de la cascade `[À trancher]`.
- **Affinités** : WP-0074 (l'outil OP) · WP-0076 (properties) · WP-0077 (généralisation
  multi-outils + contrat de connecteur) · WP-0030 (connecteurs de synchro) · WP-0031
  (portabilité OpenProject) · WP-0046 (outils d'interface) · README `tools/op_sync/` §5.
- **Hors périmètre ici** : les connecteurs Jira / Planner / SP / GitHub / GitLab (WP-0077).
  (Le **sync retour** n'est plus hors périmètre : c'est le sens `pull`, cadré ci-dessus.)
- **Tranché 06/12 v2 (décision architecture, cf. decisions.md)** : la config
  **projet** va dans **`_meta/`** (sous-dossier dédié à l'auxiliaire, **pas la
  racine** du projet) — partageable, propage ; la config **utilisateur** est **hors
  du projet et du kit** (`~/.config/<nom>` XDG cross-OS + override env — **nom figé
  plus tard** : renommage « auxiliaire », journal 023) ; la **bibliothèque**
  partagée = actif **dev** (sac de fonctions **sans main**, nourri par PR, **copie à
  la création** — jamais d'import à l'exécution) → **WP-0077 passe `haute` = parent
  du track** (contrat + config 2 couches + bibliothèque + dispatcher) · le
  **connecteur SP** = **WP-0096** (le 2ᵉ cas réel, déclencheur de l'extraction par
  diff).
- **Verbatim 06/12 (modèle de direction)** : « le frontmatter et la config fixent les
  outils avec sync ; la config dit si un outil sync ou pas les tickets wp, mais le
  frontmatter peut le contredire ; si la config ne dit rien ça sync ; [valeurs] push-pull,
  push, pull, dont-push, dont-pull. »
