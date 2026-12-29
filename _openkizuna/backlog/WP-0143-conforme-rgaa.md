---
wp_id: WP-0143
titre: "Module de conformité `conforme-rgaa` — RGAA (France) : accessibilité numérique (référentiel général)"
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

# WP-0143 — `conforme-rgaa` : le RGAA (France)

## Objectif

Fournir le contenu de conformité RGAA (Référentiel Général
d'Amélioration de l'Accessibilité — accessibilité numérique des services
web publics et privés, articulé aux WCAG) en module.

## Critères de réalisation

- [ ] **Le repo** `conforme-rgaa` : `module.md` (`type: conformite`,
      `categorie: reglementaire`, `ref: "RGAA (France)"`, `date_maj`) +
      doc + skills.
- [ ] **Le questionnaire de périmètre** : le service est-il couvert
      (public / privé avec obligation) · le type de support (web,
      mobile, intranet) · l'état d'accessibilité actuel → **verdict
      d'applicabilité** + l'horizon de mise en conformité.
- [ ] **Le référentiel RGAA → checklist** : les critères WCAG 2.1 AA
      (perceptible, utilisable, compréhensible, robuste) adaptés au
      périmètre — avec le diagnostic d'accessibilité (état : conforme /
      non-conforme / non-applicable).
- [ ] **Les skills** `ap-conforme-rgaa-*` (le questionnaire, le
      diagnostic, le plan d'accessibilité / schéma de mise en
      accessibilité).
- [ ] **La doc** : la référence RGAA, la relation RGAA ↔ WCAG, la
      déclaration d'accessibilité.

## Notes

- **Portée** : l'accessibilité s'applique au contenu produit — pour le
  kit, c'est une exigence sur la **doc** livrée (pas sur le code du kit,
  qui n'est pas un service web) ; pour les activités de
  l'utilisateur, c'est le périmètre web.
- **Dépendance** : WP-0137 (le type `conformite`).
