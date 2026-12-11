---
wp_id: WP-0103
titre: "Doc agnostique outil : nommer la CATÉGORIE, pas la marque (transverse README + docs/)"
statut: a-faire
priorite: moyenne
type: amelioration
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "note N-030 (2026-12-07, point 5 du journal) + tranchage humain 07/12 (« validé : iCloud Drive, pCloud, synologyDrive, ownCloud ; pas besoin de préciser win/mac/nux » ; « oui » pour git en exemple dans les commandes)"
créé: 2026-12-08
mis_a_jour: 2026-12-10
---

# WP-0103 — Doc agnostique outil : nommer la catégorie, pas la marque

## Objectif

Appliquer la règle de vocabulaire de N-030 à **toute la doc** : d'abord la **catégorie**
(« un drive en ligne », « le versionnement »), puis, **éventuellement**, une liste de
marques **à titre d'exemples** — pour que le lecteur qui n'utilise pas la marque citée ne
soit pas exclu.

## Règle (tranchée 07/12 — N-030)

- **Prose des docs** (README fr/en, `docs/`) : **catégorie d'abord**, marques en exemples.
- **Liste de marques validée** : **iCloud Drive · pCloud · Synology Drive · ownCloud**
  (sans préciser win/mac/linux) — le verbatim « synologyDrive » se normalise
  « Synology Drive ».
- **Exception commandes** : dans une **commande** (`git clone …`, etc.) la marque reste —
  c'est une **instruction réelle**, pas un concept.

## Critères de réalisation

- [ ] Recenser les occurrences de marques en **prose** dans `README.md`, `README.en.md`, `README.fr.md`, `docs/` (le comptage n'a pas été fait à la note — N-030 `[À vérifier]`).
- [ ] Réécrire chaque occurrence : catégorie (« un drive en ligne », « le versionnement ») + liste d'exemples entre parenthèses.
- [ ] Vérifier que les **commandes** gardent la marque (ne pas toucher).
- [ ] Cohérence de posture : la doc est déjà agnostique **IA/harness** (décision 30/11), elle devient agnostique **outil**.

## Notes

- Note porteuse : N-030 (`_meta/backlog/notes en vrac/2026-12-07--N-030--en-cours--marques-vs-categories-drive-versioning.md`), qui passera
  `en-cours → traitée` quand ce WP est fait.
- Affinités : **N-004** (projet/activité), **WP-0053** (doc du rudimentaire au confort).
- Même famille de posture que la résilience « reprendre ses données » (N-029).
