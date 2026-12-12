---
wp_id: WP-0105
titre: "Mode d'emploi : produire un WBS (cadre PM²) avec l'auxiliaire"
statut: a-faire
priorite: moyenne
type: livrable
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "note N-037 (journal 2026-12-08, point 1) — GO tranchage 08/12 (« 037 trace le WP »)"
créé: 2026-12-08
mis_a_jour: 2026-12-10
---

# WP-0105 — Mode d'emploi : produire un WBS (cadre PM²) avec l'auxiliaire

## Objectif

Une **page mode d'emploi** qui répond « comment faire un WBS avec l'auxiliaire ? (cadre PM²) »
— où le poser, la procédure, un exemple court. Le WBS n'est **pas un outil à part** : dans PM²
c'est le **§1 « Découpage (WBS / livrables) » du PM2-06 Plan de travail** — la page le dit
explicite et le rend utilisable.

## Ce que la page contient (base validée 08/12 — N-037)

1. **Où** : le PM2-06 Plan de travail (artefact `02 Planification/`), §1 Découpage — le gate
   RfE attend « découpe (WBS) + jalons + séquences » (`checklists/gate-RfE.md`) ; le rôle CP
   porte « **WBS** (grosse découpe) + **RBS** » (`checklists/role-cp.md`).
2. **La procédure** : ① être en **Planification** (RfP vert) · ② ouvrir/créer le PM2-06 ·
   ③ découper en **livrables → lots → tâches**, chaque tâche avec un **critère de fin
   observable** · ④ l'IA **propose** la découpe, **l'humain tranche** (la découpe est une
   décision) · ⑤ le plan de travail (jalons + séquences) se construit sur cette découpe.
3. **Un exemple court** (ex. du kit : des WPs groupés en lots).
4. **Les références** : le template PM2-06 §1 · la checklist gate-RfE · la checklist role-cp ·
   le skill `ap-pm2-06` (qui remplit l'artefact du projet).

## Critères de réalisation

- [ ] La page écrite dans `docs/` — **emplacement à trancher à l'exécution** : page dédiée
  (position IA : `docs/produire-un-wbs.md`) vs section du guide — croisée depuis
  `docs/guide.md` + `docs/comment-commencer.md`.
- [ ] Conventions de doc : **FR = source, EN = traduction pure** (ne jamais toucher la EN à la
  main — règle N-029 P3) ; vocabulaire **chantier/auxiliaire** en **tentatif** (N-039 — le
  terme définitif vient de journal 023 / WP-0063).
- [ ] **Aucun mécanisme inventé** : la page réfère au PM2-06 + au skill `ap-pm2-06` (l'IA
  remplit l'artefact, il n'y a pas d'outil WBS à part).

## Notes

- Note porteuse : **N-037** (`_meta/backlog/notes en vrac/2026-12-08--N-037--en-cours--wbs-avec-auxiliaire.md`) —
  elle passera `en-cours → traitée` (+ tag `archive`) quand ce WP est fait.
- **`[À confirmer]`** : WBS seul ou la **paire WBS + RBS** (citée par `role-cp.md`) — défaut
  à l'exécution = WBS au cœur, RBS en un encart.
- Affinités : **WP-0041** (guide) · **WP-0042** (comment commencer) · **WP-0079** (skill des
  valeurs du projet).
