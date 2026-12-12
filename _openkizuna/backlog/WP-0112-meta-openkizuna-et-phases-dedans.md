---
wp_id: WP-0112
titre: "Le dossier du kit = _openkizuna + les phases 01..05 dedans (plus à la racine du projet)"
type: livrable
statut: fait
priorite: haute
phase: Exécution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 12/12/2026 — verbatim utilisateur (sur un projet créé avec new) : « _meta n'est pas _openkizuna comme demandé et surtout les dossiers de phase ne sont pas dans ce répertoire _meta ou openkizuna » ; tranché question : (1) 01..05 DANS _openkizuna/ (1 seul dossier kit par projet) · (2) le renommage _meta→_openkizuna s'applique à TOUS les projets existants"
créé: 2026-12-12
mis_a_jour: "2026-12-12 (FAIT : moteur PS+bash multi-noms + kit `git mv` + migration 26 projets (commits `7fb498a` openkizuna-organisation · `615ed73` projet-personnel-3) + traces méta (decisions 12/12 · journal 034 · fiche v27bt) + tests sandbox verts parité PS/bash + `op_sync` sur projet migré (105 WPs lus via `_openkizuna/`) + test_rebuild_sync variante `_openkizuna` — commit kit `f59ffef`)"
---

# WP-0112 — Le dossier du kit = `_openkizuna` + les phases dedans

## Le tranchement (12/12, validé par question)

1. **`_meta` → `_openkizuna`** : le dossier qui porte la couche kit (fiche, backlog, journal,
   connexions) porte le nom du kit. « assistant » et « _meta » sont du vocabulaire générique
   — le kit s'appelle openkizuna, son dossier s'appelle `_openkizuna`.
2. **Les phases `01..05` vont DANS `_openkizuna/`** : un projet PM² mince = `projet.md`
   (la data du projet) + son contenu (code, README, …) + **UN seul dossier openkizuna**
   (`_openkizuna/` = la couche état **et** les artefacts de phase). La racine du projet
   n'est plus polluee par `01 Lancement/` … `05 Cloture/`.
   - Affine la décision **29/11** (« ca doit être dans _meta » — dite pour le portefeuille,
     ici généralisée) et **remplace** la position 17/11 WP-0040 (« les `01..05` des projets
     minces restent à leur racine : c'est leur data »).
   - Impact sur **WP-0054** (phases = pointeurs de flux, a-faire) : sa base d'étude
     (`01..05` à la racine) est **supplantée** — le pointeur de flux s'écrira dans
     `_openkizuna/<position>/` ; les Q1-Q4 déjà tranchées restent valables pour la v2.

## Périmètre

### A — Le moteur (kizuna.ps1 / kizuna.sh, parité)
- [x] **Défaut** `Get-MetaFolder` / `get_meta_folder` : `_openkizuna` (le fallback, quand la
      config n'a pas `meta_folder`).
- [x] **Lecture multi-nom** (compat zéro-breaking, pattern 11/12) : la détection « assisté »
      accepte `_openkizuna/` OU `_meta/` (les projets non migrés restent visibles,
      `scan`/`add`/`statut`/`commence`/`Test-ProjectDir`).
- [x] **`Deploy-Kit` / `deploy_kit`** : les phases `01..05` créées **dans** le dossier kit
      (`<meta>/01 Lancement/` …) ; le dossier kit lui-même reste créé à la racine.
- [x] **`-doc`** (projet sans code) : mêmes phases dans le dossier kit.
- [x] **`statut`** : la table d'avancement `[À confirmer]` lit les artefacts dans
      `<meta>/0*` (PS + bash) en plus de la racine (rétro-compat).
- [x] **Textes** : « la doc (projet.md, 01..05, _meta) » → « (projet.md + _openkizuna/) »
      (new/add, ~6 occurrences par langue).
- [x] **Templates** : `lanceur-openkizuna.ps1/.sh` + `bootstrap-openkizuna.ps1/.sh`
      (le nom par défaut `_meta` avant lecture de `meta_folder:` → `_openkizuna`) ·
      `gitignore-projet.md` (`_meta/registry/connexions.local.md` → `_openkizuna/…`).
- [x] **`install.ps1`/`install.sh`** : le wizard écrit `meta_folder = _openkizuna` (nouvelle
      config machine).
- [x] **`op_sync.py`** + `tools/op_sync/README.md` : `_meta` → `_openkizuna` (détection de la
      racine, fiche, backlog, section OpenProject de connexions) + lecture rétro `_meta`.

### B — Le kit lui-même (inception)
- [x] `git mv _meta _openkizuna` (historique conservé).
- [x] **Aucun `01..05` à déplacer** (le kit les tient déjà dans `methode/PM2/fr/` — WP-0040).
- [x] `.gitignore` : `_meta/…` → `_openkizuna/…` (notes en vrac + connexions.md).
- [x] **`AGENT-projet.md`** : routage « Les artefacts de la phase → `<openkizuna>/01 Lancement/` »
      + couche méta §6 (tous les chemins) + la règle d'or « 1 dossier kit par projet ».
- [x] **Docs actives** : `projet.md` (kit) · `README.fr.md` / `README.en.md` (arbo + la couche
      inception) · `versions/README.md` · `tools/templates/README` éventuel · les
      `methode/*/fr/dossier.md` (les liens relatifs `../../../_meta/…` → `../../../_openkizuna/…`).
- [x] **Skills** (`.opencode/skills/ap-*/SKILL.md`) : les chemins « Dans le projet :
      `01 Lancement/PM2-03…` » → `_openkizuna/01 Lancement/…`.
- [x] **`referentiel-templates-PM2.md`** : l'emplacement `01 Lancement/PM2-01…` →
      `_openkizuna/01 Lancement/PM2-01…`.
- [x] **Le `projet.md` des projets minces** (template `tools/templates` / racine kit) :
      vérifier qu'il ne cite pas `01..05` à la racine.
- [x] **`_meta/README.md`** (→ `_openkizuna/README.md`) : la phrase d'avertissement
      « les dossiers 01..05 à la racine sont des templates » (obsolète pour les projets).

### C — La migration des projets existants (22 github + 3 gitlab)
- [x] `git mv _meta _openkizuna` dans **chaque** repo git (projet-personnel-14, projet-personnel-13,
      projet-personnel-9, projet-personnel-2, projet-personnel-5, projet-personnel-10,
      projet-personnel-16, graphify, projet-personnel-11, projet-personnel-4, projet-personnel-17, projet-personnel-18,
      projet-personnel-7, openproject, projet-personnel-12, portefeuille-local, votre organisation,
      projet-personnel-3, projet-personnel-1, sp-obsidian, projet-personnel-6,
      projet-personnel-8 · gitlab : assistant-projet-pm2-organisation (résidu),
      openkizuna-organisation, openkizuna-organisation-IA, « unofficial project data dictionnaries »).
- [x] `git mv 01\ Lancement … 05\ Cloture` → **`_openkizuna/`** (les 5 dossiers, avec leur
      contenu — projet-personnel-13 et projet-personnel-5 ont ~22 artefacts chacun).
- [x] `connexions.md` : `meta_folder: _openkizuna` · `.gitignore` des projets :
      `_meta/registry/connexions.local.md` → `_openkizuna/…`.
- [x] Commit par repo : `renommage 12/12 (WP-0112) : _meta -> _openkizuna + phases 01..05 dedans`.

### D — Les traces méta
- [x] `decisions.md` : ligne 12/12 (la structure du projet mince : 1 dossier kit).
- [x] `journal-echanges.md` : l'entrée (le verbatim + le tranchement).
- [x] `fiche.md` : la ligne WP-0112 + le token `mis_a_jour`.

## Règles (zéro écrasement)
- Un dossier pré-existant est **signalé et ignoré** (jamais écrasé) — pattern `Deploy-Kit`.
- Les projets qui n'ont pas encore été `git mv`és restent **fonctionnels** (lecture multi-nom).
- L'historique (logs, journal, WPs, decisions) **garde** « _meta » comme fait historique
  (pas de retouche du passé — la ligne de décision porte la trace du renommage).

## Tests
- [x] `new` (sandbox) : le projet créé a `projet.md` + `_openkizuna/` (backlog/… + `01..05`
      dedans) · rien d'autre à la racine (hormis lanceur/bootstrap/.gitignore).
- [x] `scan` + `statut` + `add` sur un projet migré **et** un projet non migré (rétro `_meta`).
- [x] Parité PS + bash (`bash -n` + test sandbox).
- [x] `op_sync` sur un projet migré (12/12 : `status --root openkizuna-organisation` — détection `_openkizuna/` + 105 WPs lus du nouveau chemin ; l'API OP = cookie SSO vide, hors test).

## Notes
- **Le dossier du kit = son marqueur** : un projet « assisté » = `projet.md` OU
  `<kit>/fiche.md` — le kit est identifiable **par son propre nom** (`_openkizuna/`),
  indépendamment de la config `meta_folder` (la config reste pour les préférences machine).
- **Le fork `openkizuna-organisation`** : le flux est unidirectionnel (github → fork) — la migration
  du fork se fait **après** le merge upstream (ou par un `kizuna add` idempotent, zéro écrasement).
- **WP-0054** (a-faire) : sa section « base d'étude » est supplantée — le voir quand on le reprend.
