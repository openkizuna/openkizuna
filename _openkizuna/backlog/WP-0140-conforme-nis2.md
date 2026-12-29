---
wp_id: WP-0140
titre: "Module de conformité `conforme-nis2` — NIS2 (UE) 2022/2555 : gestion des risques + obligations organisationnelles"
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

# WP-0140 — `conforme-nis2` : le NIS2 (UE) 2022/2555

## Objectif

Fournir le contenu de conformité NIS2 (cybersécurité des opérateurs et
entités importantes, gestion des risques, obligations organisationnelles
et de gouvernance) en module.

## Critères de réalisation

- [ ] **Le repo** `conforme-nis2` : `module.md` (`type: conformite`,
      `categorie: reglementaire`, `ref: "NIS2 (UE) 2022/2555"`,
      `date_maj`) + doc + skills.
- [ ] **Le questionnaire de périmètre** : l'activité relève-t-elle d'un
      secteur couvert (infra critique) · la taille (seuil) · le rôle
      (opérateur / entité importante) → **verdict d'applicabilité**.
- [ ] **Les obligations NIS2 → checklist** : gestion des risques (mesures
      proportionnées), gouvernance (formation, responsabilisation),
      notification d'incident, chaîne de valeur → mappées à ce que le kit
      peut porter.
- [ ] **Les skills** `ap-conforme-nis2-*` (le questionnaire, la
      documentation des mesures).
- [ ] **La doc** : la référence UE, la traduction des seuils/secteurs en
      vocabulaire lisible.

## Notes

- **Portée** : s'applique aux activités de l'utilisateur dans les
  secteurs couverts — pas au kit lui-même (le kit n'est pas une entité
  NIS2 ; le CRA WP-0138 couvre déjà le kit en tant que produit).
- **Dépendance** : WP-0137 (le type `conformite`).
