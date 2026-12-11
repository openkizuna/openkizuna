---
wp_id: WP-0110
titre: "Plugins : le contenu sous licence en plugin local (git privé sans forge) — 1ʳᵉ brique d'architecture modulaire du kit"
statut: a-faire
priorite: haute
type: livrable
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 11/12/2026 (decision 11/12 — verbatim ci-dessous ; déclencheur : l'espace `methode/PMBOK8/fr/` créé 10/12 par extraction directe du PDF © PMI)"
créé: 2026-12-11
mis_a_jour: "2026-12-11 (tracé — 1ʳᵉ brique plugins : git privé sans forge `repoSansForge` + slot public + notice)"
---

# WP-0110 — Plugins : le contenu sous licence en plugin local (git privé sans forge)

## Objectif

Faire du **« plugin » la brique d'architecture modulaire du kit** pour le contenu **sous licence** (PMBOK/PMI, BABOK/IIBA, Prosci, …) : un **repo git local, sans forge** (`SynologyDrive/code/repoSansForge/`), que le **gestionnaire de la licence** alimente et que l'auxiliaire **consomme** — le kit public ne porte que le **slot** (dossier + notice) : **référé, jamais recopié, jamais poussé**.

## Cadrage (décision 11/12)

- **Verbatim 11/12** : « on construit en mode plugin, et sur un git privé. **Git c'est du décentralisé. Pas besoin de mettre sur une forge. simplement posé dans `SynologyDrive/code/repoSansForge`** » — le **git privé** = le repo local lui-même (aucun remote : pas de forge, pas de push) ; le flux **décentralisé** : chaque machine qui détient la licence a sa propre copie du repo, **jamais synchronisée entre machines** sans volonté explicite (l'usage reste à la discrétion du gestionnaire de la licence — décision 03/12).
- **Déclencheur** : l'espace `methode/PMBOK8/fr/` (créé **10/12** — `source:` « Extraction directe du fichier PDF de la 8ᵉ édition du PMBOK Guide (2025) ») est en **contradiction** avec (a) la bifurcation **bloquée sur la licence** du dossier PMP (29/11, WP-0068 — « aucun texte exact du PMBOK (© PMI) n'est recopié ») et (b) la décision 03/12 (« les payants restent **référencés, pas développés** ») → il devient le **1ʳᵉ plugin réel** : son contenu quitte le kit public, il y reste un **slot** + la notice.
- **Généralisation** (pattern WP-0051 Prosci, étendu) : **1 contenu sous licence = 1 plugin** ; les slots publics existants (`methode/prosci/`, `WP-0102` BABOK) passent sur le même mécanisme au lieu d'un gitignore ad hoc.

## Périmètre (1ʳᵉ brique — à trancher à l'intérieur du WP)

### A — Le repo plugin (le privé)
- [ ] `SynologyDrive/code/repoSansForge/` : **`git init`** + structure **1 plugin = 1 dossier** (`pmbok/` · `babok/` · `prosci/` …) ; **aucun remote** (pas de forge) ; README du repo (ce que c'est : contenu sous licence, usage du gestionnaire, jamais de forge)
- [ ] **Migration PMBOK** : `git mv` du contenu `methode/PMBOK8/fr/` existant vers `repoSansForge/pmbok/` + **correction de la `source:`** des frontmatter (honnête : « contenu local du gestionnaire de la licence, non redistribuable » — plus « extraction directe » présentée comme source du kit)
- [ ] **Slot public** `methode/PMBOK8/` (ou `methode/PMBOK/`) : **README notice** (pattern `methode/prosci/` : ce que c'est · **© PMI** · ce que le kit ne fait PAS · comment brancher son plugin) + `.gitignore` local-only — le contenu **ne repousse plus** dans le repo public (vérification `git add -n`)

### B — La consommation (le kit → le plugin)
- [ ] **Détecter** : l'auxiliaire repère le repo plugin (config machine — clé `[À trancher : nom]`, ex. `plugins_repo:` — pattern `espace_perso` : **personne/machine, hors kit**) ; absent = les plugins **indisponibles signalés clairement** (jamais de skip silencieux — règle 06/12)
- [ ] **Lecture par le kit** : les méthodes/contenus du plugin apparaissent dans la découverte (WP-0045) + le **panneau « plugins » du portail `configure`** (panneau 3, décision 10/12) **liste les plugins détectés** (1ʳᵉ brique : **listage + texte « pourquoi »** ; chargement des artefacts/skills du plugin = amélioration de suite, non bloquante)
- [ ] **Ne JAMAIS écrire** côté plugin : le kit lit, le **gestionnaire de la licence écrit** (la frontière est le repo)

### C — Le disclaimer (la notice publique)
- [ ] **Avertissement** dans la doc du kit (`docs/` + README) : le kit est **neutre** — le contenu sous licence qui s'y branche est **construit à partir d'éléments soumis à licence** ; **la responsabilité d'usage revient au gestionnaire de la licence** (le disclaimer **accompagne** le mécanisme — il ne le remplace pas : la légalité, c'est le **contenu non poussé + la licence détenu**, pas le texte d'avertissement)

## Critères de réalisation

- [ ] A : le repo existe, `git log` propre, `git remote` vide (zéro forge)
- [ ] A : le kit public ne contient **plus aucun contenu PMBOK extrait** (grep « extraction directe » = 0 dans `methode/` ; slot = README + .gitignore seulement)
- [ ] B : les plugins détectés listés par `configure` (panneau plugins) — PS + bash (parité)
- [ ] C : la notice publique posée
- [ ] **Zéro régression** : la découverte des méthodes du kit (13 livrées) inchangée (hash) — les plugins sont **additifs**

## Notes

- **Famille** : décision 11/12 (ce WP) · décision 03/12 (« propriétaire à la discrétion du gestionnaire de la licence ») · WP-0051 (Prosci — le pattern d'origine : slot + contenu local, ici **généralisé en repo** au lieu d'un gitignore par dossier) · **WP-0102** (BABOK = 2ᵉ plugin, son emplacement doc suit ce mécanisme) · décision 10/12 (le **panneau « plugins »** de `configure` — l'interface qui consomme) · WP-0074 (la promesse « **plugin = 1 dossier à copier** » — ce WP l'étend : 1 plugin = 1 dossier **du repo**).
- **À trancher** (à l'intérieur du WP) : le nom de la clé de config (`plugins_repo:`) · le nom du slot public PMBOK (`PMBOK8` vs `PMBOK`) · le format d'un plugin (dossier nu vs mini-manifeste `plugin.md`) · la version/diff du repo plugin entre machines (hors périmètre 1ʳᵉ brique — **jamais de sync** sans volonté explicite).
- **Non-périmètre** : le développement de contenu (le plugin, c'est le gestionnaire qui l'alimente) · la sync multi-machines · le portage (fork — le flux unidirectionnel 17/11 reste : jamais de remontée du privé vers le public).
- **Interdits** : pousser le contenu extrait sur le GitHub public · créer un remote/forge · modifier les WPs 0100/0101.
- **Contexte (session 11/12)** : constat de la contradiction PMBOK8 (10/12) + discussion 3 pistes (repo séparé · plugin architecture modulaire · disclaimer) → **GO** : les 3, **le plugin étant la brique**, le git privé posé dans `repoSansForge` (sans forge).
