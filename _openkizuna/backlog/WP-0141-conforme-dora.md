---
wp_id: WP-0141
titre: "Module de conformité `conforme-dora` — DORA (UE) 2022/2554 : opérations ICT du secteur financier"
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

# WP-0141 — `conforme-dora` : le DORA (UE) 2022/2554

## Objectif

Fournir le contenu de conformité DORA (règlementation sur les
opérations ICT dans le secteur financier : gestion des risques ICT,
notification d'incidents, résilience, tierce partie ICT) en module.

## Critères de réalisation

- [ ] **Le repo** `conforme-dora` : `module.md` (`type: conformite`,
      `categorie: reglementaire`, `ref: "DORA (UE) 2022/2554"`,
      `date_maj`) + doc + skills.
- [ ] **Le questionnaire de périmètre** : l'activité est-elle dans le
      secteur financier (entités couvertes par DORA) · le rôle
      (fournisseur de services ICT / entité financière) · la criticité
      des services → **verdict d'applicabilité**.
- [ ] **Les obligations DORA → checklist** : gestion des risques ICT
      (politique, gouvernance, incidents), notification d'incidents ICT
      (seuils de gravité), tests de résilience (TLPT), exigences sur les
      tierces parties ICT (contrats) → mappées à ce que le kit peut
      porter.
- [ ] **Les skills** `ap-conforme-dora-*` (le questionnaire, la
      documentation des risques ICT, les contrats fournisseurs ICT).
- [ ] **La doc** : la référence UE, la distinction DORA vs NIS2 (les
      secteurs financiers sortent de NIS2 au profit de DORA).

## Notes

- **Portée** : sectoriel (finance) — la valeur du module = ne pas
  confondre NIS2 et DORA pour une activité financière, et couvrir les
  fournisseurs ICT (un kit utilisé par un acteur financier doit porter
  les clauses ICT attendues).
- **Dépendance** : WP-0137 (le type `conformite`).
