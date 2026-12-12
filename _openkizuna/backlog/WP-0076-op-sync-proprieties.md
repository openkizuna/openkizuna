---
wp_id: WP-0076
titre: "op_sync — commande properties : sync des propriétés de ticket → frontmatter (config locale par type)"
type: amelioration
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-243"
source: "session du 02/12/2026 — verbatim utilisateur : « ajouter dans la note les propriétés du ticket ; pour le moment on met les propriétés mandatory ; j'imagine par la suite une option de l'outil (au même niveau que sync) pour synchroniser les propriétés, avec une config locale qui connaît par type de ticket OP les propriétés à placer dans le frontmatter des notes »"
créé: 2026-12-02
mis_a_jour: "2026-12-02 (miroir CSV 02/12)"
op_id_doublon: [PROJET-171]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-243
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487949"
---

# WP-0076 — op_sync `properties` (propriétés de ticket → frontmatter)

## Objectif

Une **commande `properties`** de l'outil `tools/op_sync/` (au même niveau que
`sync`) qui synchronise les **propriétés du ticket OP** dans le frontmatter des
notes, selon une **config locale** : par **type de ticket OP**, la liste des
propriétés à reprendre et leurs clés frontmatter (préfixe `op_`).

## Critères de réalisation

- [ ] **Étape 1 (départ du v0.2, à faire EN PREMIER)** : l'outil **lit l'instance**
      (`/projects/<id>/custom_fields` + le type de ticket) et **affiche** les champs
      marqués **requis** (« mandatory ») — il ne devine pas ; la 1ʳᵉ passe sur
      `projet.example.org` montre honnêtement ce qui existe, **avant** toute écriture.
- [ ] **Config locale** (`.openkizuna.config` ou fichier dédié, gitignoré) :
      mapping **type de ticket OP → propriétés → clés du frontmatter**
      (ex. `Tâche → {priorite: op_priorite, date_limite: op_date_limite}`).
- [ ] **Commande `op_sync properties [--dry-run]`** : écrit les champs `op_*` dans
      le frontmatter (écriture chirurgicale — même contrat que `sync`).
- [ ] Rattachement au v0.2 : les champs écrits rejoignent le miroir (`op_id` /
      `op_id_doublon` / `op_id_closed` / `op_type` / `op_statut` / `op_cree` /
      `op_modifie` / `op_url`) — 1 seul contrat d'écriture frontmatter.
- [ ] README : section `properties` + exemple de config locale.
- [ ] Tests sandbox : 1 type avec 2 champs requis → `properties --dry-run` → écriture.

## Notes

- **Ordre posé par l'utilisateur** : d'abord **stabiliser** le lot v0.2
  (miroir + actions de conflit + contenu de note), **puis** ce WP.
- **Affinités** : WP-0074 (l'outil) · README `tools/op_sync/` §3.2 (le miroir).
- **Hors périmètre ici** : la reprise OP→local des valeurs (statut/priorité modifiés
  dans l'interface OP) — elle vient avec le sync retour (restant de WP-0074).
