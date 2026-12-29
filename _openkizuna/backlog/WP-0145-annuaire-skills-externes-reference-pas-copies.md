---
wp_id: WP-0145
titre: "Annuaire de skills externes — hors projet, géré par git, référencé pas copié (1ᵉʳ slot : `op-standup`) + refresh par le tick"
type: livrable
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 30/12/2026 — décision « go » sur la liste en attente ; issue directe de la note N-042 (08/12, `notes en vrac`) ; le tick de fond = le track WP-0133/0134/0135 (session VPS 25/12)"
créé: 2026-12-30
mis_a_jour: "2026-12-30 — tracé"
---

# WP-0145 — L'annuaire de skills externes (référencé, pas copié)

## Objectif

Fournir au kit le mécanisme de l'**annuaire de skills externes** (demande
N-042, 08/12) : chaque skill externe vit **hors du projet, dans son
propre repo git, référencé pas copié** — pour profiter de son évolution.
Le **refresh automatique** (nouvelles versions) passe par le **tick de
fond** (track WP-0133), pas par un passage manuel.

## Le mécanisme (design de session 30/12 — à confirmer à l'exécution)

- **La clé de config** : `skills = <liste>` dans la config machine
  (`.openkizuna.config`) — chaque entrée : une **git URL** (+ `@ ref`
  pour pinner — même pattern que `modules` et `assistant_ref`).
- **La résolution** (dans `sync`/`bootstrap`, déterministe, sans IA) :
  pour chaque entrée, **clone/checkout dans un cache machine** (dossier
  gitignoré, ex. `~/.config/openkizuna/skills/<nom>/`) — annonce +
  confirmation avant chaque action ; **zéro écrasement** (entrée
  pré-existante → signaler, l'humain tranche). C'est le mécanisme du
  registre de modules (WP-0115) appliqué aux skills.
- **Le rattachement** : l'`opencode.json` du projet pointe **en liste**
  les skills du bundle (WP-0050, jamais copié) ; `sync`/`bootstrap`
  **ajoutent** les chemins du cache des skills externes — **jamais de
  copie**.
- **Le refresh par le tick** : une tâche de file (WP-0133) « annuaire :
  vérifier les mises à jour » — `git fetch` du cache, annonce des
  versions en attente, mise à jour **au prochain tick** (idempotent,
  l'humain peut pinner pour bloquer une skill).

## Critères de réalisation

- [ ] **Le 1ᵉʳ slot** : `op-standup` (repo
      `github.com/solitasroh/rkit`, tag `skills/op-standup`) — rapport de
      stand-up Markdown en agrégeant les tâches OpenProject + l'historique
      git (cas déclencheur N-042 : le kit est déjà branché OpenProject
      `tools/op_sync/` + git).
- [ ] **La config** : `skills = <git URLs>` — dégradation : absent/vide =
      comportement actuel (skills du bundle uniquement) — **zéro
      breaking**.
- [ ] **Le panneau** « Gérer les skills » de `configure` (WP-0101,
      `Panel-Skills`) : liste les skills externes installées (repo, ref
      pinnée, dernière mise à jour) + leur état.
- [ ] **Le tick** : la tâche « refresh annuaire » dans la file (WP-0133)
      — l'annonce des runs affiche les skills à jour (observation
      WP-0135).
- [ ] **La doc** : section « annuaire de skills » dans le README de
      l'org (comment référencer une skill externe, comment pinner).
- [ ] **Tests** : sandbox — une skill externe installée + `sync` +
      l'`opencode.json` pointe le cache ; un `fetch` avec nouvelle
      version → annoncée au tick, pas appliquée sans confirmation.

## Notes

- **Les points ouverts de N-042** (tranchage humain à faire avant ou à
  l'exécution) :
  - **P1 — la forme de la référence** : (a) git submodule · (b) URL git
    checkout à l'install (type WP-0045) · (c) registre `skills.rest`
    (`npx skills add`) · (d) symlink — **position IA : (b)** (cohérent
    avec la découverte des méthodes par checkout — c'est ce que ce WP
    trace).
  - **P2 — le périmètre** : **externes seulement** (les `ap-*` maison
    restent générées du repo — pas de double source) — **position IA :
    externes**.
  - **P4 — la déclaration** : la clé `skills =` dans la **config
      machine** (pas le frontmatter du projet) — cohérent avec
      `modules`.
- **MCP** : l'extension aux serveurs MCP = WP-0146 (même mécanisme,
  l'artefact diffère — la section `mcp` de `opencode.json`).
- **Affinités** : WP-0115 (le registre de modules — le mécanisme) ·
  WP-0114 (`module.md`) · WP-0050/0102 (le pattern slot/référencé) ·
  WP-0045 (la découverte par checkout) · WP-0133/0134/0135 (le tick de
  fond — le refresh) · `tools/gen_skills.py` (les `ap-*` générées — hors
  périmètre, P2).
- **Note source** : N-042 (`notes en vrac/2026-12-08--N-042--classee--skill-externe-op-standup-annuaire.md`) — son `wp:` pointe ce WP.
