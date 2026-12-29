---
wp_id: WP-0138
titre: "Module de conformité `conforme-cra` — Cyber Resilience Act (UE) 2024/2847 : le kit est lui-même le produit concerné"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 29/12/2026 — décision « go » sur la liste en attente ; design vague 1 tracé 29/12 ; **priorité de la vague** : le bundle openkizuna est un « produit avec un élément numérique » → le CRA s'applique au kit lui-même"
créé: 2026-12-30
mis_a_jour: "2026-12-30 — tracé"
---

# WP-0138 — `conforme-cra` : le CRA (UE) 2024/2847

## Objectif

Fournir le **contenu de conformité CRA** (obligations sur les produits
avec élément numérique : cybersécurité by design, gestion des
vulnérabilités, publication des correctifs, documentation de sécurité)
en module — et comme **le kit est lui-même le produit concerné**,
l'applicabilité démarre sur le bundle openkizuna, pas sur un client
abstrait.

## Critères de réalisation

- [ ] **Le repo** `conforme-cra` (org `openkizuna`) : `module.md`
      (`type: conformite`, `categorie: reglementaire`,
      `ref: "CRA (UE) 2024/2847"`, `date_maj`) + doc + skills.
- [ ] **Le questionnaire de périmètre** (pièce maîtresse du module) :
      les éléments numériques du produit (le moteur `kizuna`, la sync, le
      bootstrap, les connecteurs) · les utilisateurs visés · le canal de
      vulnérabilités existant · les correctifs publiés · la doc de
      sécurité fournie → **verdict d'applicabilité** (le kit est-il un
      produit au sens CRA ? quel niveau de criticité ?).
- [ ] **Les obligations CRA → checklist adaptée** : chaque obligation
      mappée à ce qu'elle exige concrètement du kit (documentation de
      sécurité, processus de vulnérabilités, cycle de patchs,
      durabilité de sécurité) — avec l'endroit où ça vit déjà ou doit
      être créé.
- [ ] **Les skills** `ap-conforme-cra-*` (ex. l'évaluation du périmètre,
      la doc de sécurité du produit).
- [ ] **L'auto-évaluation** : appliquer le module au bundle openkizuna
      lui-même (la 1ʳᵉ instance réelle — les résultats alimentent la
      doc du kit).

## Notes

- **Pourquoi la haute** : c'est le seul module de la vague 1 qui s'applique
  **au kit lui-même** — les autres (RGPD, NIS2, DORA, ISO 27001, RGAA)
  s'appliquent aux activités de l'utilisateur ; le CRA s'applique dès
  maintenant au produit.
- **Dépendance** : WP-0137 (le type `conformite`) pour la lecture par le
  registre — le contenu du module peut être rédigé avant, l'installation
  après.
- **Bénéfice en aval** : les utilisateurs du kit qui produisent eux-mêmes
  des produits numériques retrouvent le questionnaire + la checklist.
