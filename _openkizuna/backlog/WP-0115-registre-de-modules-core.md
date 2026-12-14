---
wp_id: WP-0115
titre: "Registre de modules (core) — modules = <liste> : résolution, discovery des méthodes, merge des skills (pré-requis fonctionnel du découpe WP-0113)"
type: livrable
statut: en cours
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 13/12/2026 — la « pièce manquante » identifiée dans l'analyse des mécanismes d'extension d'openkizuna (13/12) ; GO « reco partout » — le kit votre organisation (openkizuna-organisation repositionné 13/12 en « kit de configuration ») en est le 1er consommateur"
créé: 2026-12-13
mis_a_jour: 2026-12-14
---

# WP-0115 — Le registre de modules (feature core)

## Objectif

Donner au **core** (moteur `kizuna.ps1`/`kizuna.sh` + `sync`/`bootstrap`) la capacité
de **consommer des modules externes** déclarés dans la config — **1 module =
1 repo (forge ou local) + 1 descripteur `module.md`** (WP-0114). C'est **LA**
feature qui rend l'architecture modules (WP-0113) et le repositionnement du
kit votre organisation (fork → « kit de configuration » qui indique des modules sans modifier
le produit) **fonctionnels**.

## Le mécanisme (design de session 13/12 — à confirmer à l'exécution)

- **La clé de config** : `modules = <liste>` dans la config machine
  (`.openkizuna.config`) — chaque entrée : un **chemin local** (modules locaux,
  ex. les méthodes maison du kit votre organisation) **ou** une **git URL** (+ `@ ref` pour
  pinner — même pattern que `assistant_ref`). Séparées par ` ; ` (convention
  `racines`).
- **La résolution** (dans `sync` / `bootstrap`, déterministe, sans IA) : pour
  chaque entrée, **clone/checkout dans un cache machine** (dossier gitignoré,
  ex. `~/.config/openkizuna/modules/<nom>/`) — annonce + confirmation avant
  chaque action (principe du bootstrap, WP-0025) ; **zéro écrasement** (entrée
  pré-existante → signaler, l'humain tranche).
- **La discovery des méthodes** : le moteur cherche les méthodes dans **core +
  modules actifs** (aujourd'hui `methode/<M>/<lang>/` en dur dans le bundle —
  lignes `kizuna.ps1` ~314/929/1178) ; le frontmatter `methode:` du projet
  (le hook « v2 des méthodes », guide §3.1) choisit entre la méthode du core
  et celles des modules (collision même nom → le module **précède** le core,
  signalé).
- **Le merge des skills** : l'`opencode.json` d'un projet pointe déjà les skills
  du bundle **en liste** (`"skills": ["<bundle>/.opencode/skills"]` — WP-0050,
  pointé jamais copié) ; `sync`/`bootstrap` **ajoutent** les chemins de skills
  des modules actifs (déclarés dans leur `module.md`) — **jamais de copie**.
- **Les plugins (config)** : un module `plugin-*` déclare ses `config_keys`
  (WP-0114) ; le panneau « plugins » de `configure` (WP-0101) **liste** les
  modules plugins installés + l'état de leurs clés de config (capacité absente =
  indisponible **signalé**, jamais de skip silencieux — décision 06/12).
- **Dégradation** : `modules` absente/vide = comportement actuel (core seul) —
  **zéro breaking** ; module introuvable = signalé, les autres continuent.

## Critères de réalisation

- [ ] **Clé `modules`** lue par le moteur (PS + bash, parité — même pattern que
      `racines` / `meta_folder`) + testé avec 0, 1, N entrées.
- [ ] **Résolution git** : clone/checkout du module dans le cache machine +
      `@ ref` (pinner) + mise à jour sur `sync` + annonce/confirmation +
      **zéro écrasement** (sandbox : 1 module local + 1 module git).
- [ ] **Discovery méthodes** : `new` / `statut` / `menu` utilisent les noms de
      phases de la méthode déclarée **même si elle vient d'un module** (sandbox :
      un projet `methode: <M>` où `<M>` est un module externe — les dossiers de
      phase sont créés avec les noms du module).
- [ ] **Merge skills** : l'`opencode.json` généré porte les skills du core **+**
      des modules actifs (JSON valide, sandbox PS + bash).
- [ ] **`module.md` lu + validé** (le contrat WP-0114 : erreurs claires).
- [ ] **Tests sandbox verts PS + bash** (pattern du kit : `bash -n` + exécution
      sur les cas : 0 module · 1 module local · 1 module git · module cassé
      (signalé, pas de crash) · pinner `@ ref`).
- [ ] **Docs** : `docs/guide.md` (nouveaux § modules) + `docs/install.md`
      (installer/désactiver un module) + README (section « Modules »).

## Notes

- **Affinités** : WP-0113 (l'architecture — **ce WP est son pré-requis
  fonctionnel** : sans le loader, la découpe du monolithe casse le kit) ·
  WP-0114 (le contrat `module.md`) · WP-0110 (les plugins locaux sous licence
  sont consommés par le **même** registre — chemin local, pas de forge) ·
  WP-0111 (les connecteurs migrés = modules `plugin-*` — le panneau plugins de
  `configure` les liste) · WP-0040 (l'arbo `methode/<M>/<lang>/` déjà en place —
  le registre **étend la racine de recherche**, pas la forme) · guide §3.1
  (« v2 des méthodes : le frontmatter `methode:` pilote `new`/`statut`/`menu` »
  — ce WP est la moitié « multi-racines » de cette v2).
- **Consommateur déclencheur** : le kit votre organisation (`openkizuna-organisation` repositionné
  13/12 = « utiliser openkizuna à votre organisation sans modifier le produit ») — ses
  méthodes maison (`PM2-votre organisation-Innovation`, `votre organisationIA`) = **modules locaux**
  pointés par chemin dans sa config ; `assistant_git` pointe le core de l'org.
- **Ne PAS** : copier le contenu d'un module dans le core ni dans le projet
  (pointé, jamais copié — WP-0050) · rien de silencieux (module absent = signalé).
