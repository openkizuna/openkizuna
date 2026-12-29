---
wp_id: WP-0139
titre: "Module de conformité `conforme-rgpd` — RGPD (UE) 2016/679 : registre des traitements + DPI + sécurité"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 29/12/2026 — décision « go » sur la liste en attente ; design vague 1 tracé 29/12"
créé: 2026-12-30
mis_a_jour: "2026-12-30 — tracé"
---

# WP-0139 — `conforme-rgpd` : le RGPD (UE) 2016/679

## Objectif

Fournir le contenu de conformité RGPD (données personnelles, registre des
traitements, DPI, sécurité, droits) en module — avec le questionnaire de
périmètre qui détermine d'abord si l'activité traite des données
personnelles.

## Critères de réalisation

- [ ] **Le repo** `conforme-rgpd` : `module.md` (`type: conformite`,
      `categorie: reglementaire`, `ref: "RGPD (UE) 2016/679"`,
      `date_maj`) + doc + skills.
- [ ] **Le questionnaire de périmètre** : les données personnelles
      traitées (quelles, pour quoi) · le rôle (responsable / sous-traitant)
      · les destinataires · les transferts hors UE → **verdict
      d'applicabilité** (le RGPD s'applique-t-il à cette activité ?).
- [ ] **Les obligations RGPD → checklist** : registre des traitements,
      base légale, DPI (DPA) quand requis, sécurité (mesures techniques
      et organisationnelles), durée de conservation, exercice des droits,
      notification de violation (72 h) — mappées à ce que le kit peut
      porter (le dossier d'activité, un objet `traitement.md`…).
- [ ] **Les skills** `ap-conforme-rgpd-*` (le questionnaire de
      périmètre, le registre des traitements, la DPA).
- [ ] **La doc** : le vocabulaire DPI/traitements en français + la
      référence UE (pas de marque de marque).

## Notes

- **Relation avec le kit** : le kit lui-même (un second cerveau local)
  traite potentiellement des données personnelles de l'utilisateur →
  l'auto-évaluation du module couvre aussi le bundle (comme le CRA, mais
  le périmètre est plus large).
- **Dépendance** : WP-0137 (le type `conformite`).
