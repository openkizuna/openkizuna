---
wp_id: WP-0142
titre: "Module de conformité `conforme-iso27001` — ISO/CEI 27001 : SMIS + annexe A (114 contrôles 2022)"
type: livrable
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 29/12/2026 — décision « go » sur la liste en attente ; design vague 1 tracé 29/12"
créé: 2026-12-30
mis_a_jour: "2026-12-30 — tracé"
---

# WP-0142 — `conforme-iso27001` : l'ISO/CEI 27001

## Objectif

Fournir le contenu de conformité ISO 27001 (SMIS — Système de Management
de la Sécurité de l'Information : périmètre, analyse des risques,
annexe A, revue de direction, amélioration continue) en module — la
**certification** la plus demandée en appui des autres (RGPD, NIS2,
DORA se branchent dessus).

## Critères de réalisation

- [ ] **Le repo** `conforme-iso27001` : `module.md` (`type: conformite`,
      `categorie: certification`, `ref: "ISO/CEI 27001:2022"`,
      `date_maj`) + doc + skills.
- [ ] **Le questionnaire de périmètre** : l'activité vise-t-elle une
      certification · le périmètre du SMIS · les parties intéressées ·
      les exigences contractuelles/legal → **verdict** (certification /
      conformité interne / pas applicable).
- [ ] **L'annexe A (114 contrôles 2022) → checklist** : les 4 thèmes
      (organisationnels, personnes, physiques, technologiques) avec la
      déclaration d'applicabilité (SoA) — les contrôles applicables au
      périmètre + leur justification d'exclusion.
- [ ] **Le SMIS → checklist** : l'analyse des risques (clauses 6.1.2),
      la politique de sécurité, les rôles (délégué SMIS), la revue de
      direction, l'audit interne, l'amélioration continue.
- [ ] **Les skills** `ap-conforme-iso27001-*` (le questionnaire, la SoA,
      l'analyse des risques).
- [ ] **La doc** : la référence ISO, la distinction certification
      (organisme certificateur) vs conformité volontaire.

## Notes

- **Position dans la vague** : `categorie: certification` (les autres
  sont `reglementaire`) — c'est l'infrastructure de sécurité sur
  laquelle les modules `reglementaire` de la vague 1 se rattachent.
- **Dépendance** : WP-0137 (le type `conformite`).
