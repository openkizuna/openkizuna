---
wp_id: WP-0144
titre: "Module de conformité `conforme-soci` — SOCI (à confirmer : SOC 2 Type II ?) : sécurité opérationnelle (AICPA)"
type: livrable
statut: bloque
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 29/12/2026 — décision « go » sur la liste en attente ; design vague 1 tracé 29/12"
créé: 2026-12-30
mis_a_jour: "2026-12-30 — tracé en `bloque` : l'acronyme « SOCI » n'est pas un référentiel connu tel quel ; la question « SOCI = SOC 2 (AICPA, Trust Services Criteria) ? » a été posée à Moosh le 29/12 et attend une réponse — le contenu du module se rédige seulement après cette confirmation"
---

# WP-0144 — `conforme-soci` : à confirmer (SOC 2 ?)

## Objectif

Fournir le contenu de conformité **SOCI** — **l'acronyme n'est pas un
référentiel reconnu tel quel** ; la piste la plus probable est **SOC 2**
(AICPA — *Trust Services Criteria* : Sécurité, Disponibilité,
Traitement confidentiel, Intégrité, Confidentialité). Ce WP reste en
`bloque` tant que Moosh ne confirme pas la référence exacte.

## Critères de réalisation (après confirmation)

- [ ] **La référence confirmée** : le champ `ref` du `module.md` porte
      la référence exacte (ex. « SOC 2 Type II (AICPA, TSC) ») — c'est la
      1ʳᵉ chose à lever pour débloquer ce WP.
- [ ] **Le repo** `conforme-soci` (ou le nom corrigé) : `module.md`
      (`type: conformite`, `categorie: certification`, `ref`,
      `date_maj`) + doc + skills.
- [ ] **Le questionnaire de périmètre** : les critères TSC visés · le
      type de rapport (I / II) · le périmètre du service · le
      pré-audit → **verdict**.
- [ ] **Les critères → checklist** : les Trust Services Criteria
      applicables au périmètre, la documentation des contrôles, le
      rapport de l'auditeur.
- [ ] **Les skills** `ap-conforme-soci-*` (le questionnaire, la
      documentation des contrôles, le pré-audit).
- [ ] **La doc** : la référence, la distinction SOC 2 Type I (point
      temporel) vs Type II (période) — et la relation avec l'ISO 27001
      (WP-0142 : le SOC 2 se rattrape sur les contrôles ISO).

## Notes

- **Débloquant unique** : la réponse à la question « SOCI = SOC 2 ? »
  (posée 29/12). Si la réponse est « oui, c'est SOC 2 » → renommer le
  repo/slug en `conforme-soc2` si nécessaire, débloquer, rédiger.
- **Dépendance** : WP-0137 (le type `conformite`).
