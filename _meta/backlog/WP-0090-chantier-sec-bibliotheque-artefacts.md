---
wp_id: WP-0090
titre: "Chantier sécurité — SECWP-07 : Bibliothèque des artefacts (modèles MD/YAML de registres, matrices, plans — le cœur fonctionnel n°2)"
type: livrable
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 04/12/2026 — texte « 10 WP (SECWP-*) » reçu d'un LLM externe. SECWP-07 = WP-0090. Le texte désigne WP-07 (+ WP-06) comme LE cœur fonctionnel de l'assistant."
créé: 2026-12-04
mis_a_jour: "2026-12-04"
---

# WP-0090 — Chantier sécurité — SECWP-07 : Bibliothèque des artefacts

> **P1 (moyenne)** — **cœur fonctionnel** de l'assistant (avec SECWP-06 / WP-0089). Format privilégié : **Markdown/YAML**.

## Objectif
Constituer une **bibliothèque de modèles indépendants des applications**.

## Travaux
- [ ] Définir les **types d'artefacts**
- [ ] Créer des **modèles Markdown/YAML**
- [ ] Identifier les **champs obligatoires**
- [ ] Définir les **relations entre artefacts**
- [ ] Prévoir les **versions et statuts**
- [ ] Documenter les **règles de validation**

## Artefacts prioritaires
| Artefact | Usage |
|---|---|
| Registre des risques | Identifier et suivre les risques |
| Registre des décisions | Conserver les arbitrages |
| Registre des exigences | Formaliser les attentes |
| Matrice de conformité | Suivre les contrôles |
| Plan d'action | Organiser les remédiations |
| Dossier d'acceptation | Documenter la réception et les réserves |
| Registre des preuves | Justifier les évaluations |
| Rapport d'évaluation | Présenter les résultats |

> Chaque artefact devrait pouvoir être **utilisé avec plusieurs méthodes**.

## Critère d'acceptation
Les documents générés restent **lisibles et modifiables sans OpenCode ni application propriétaire**.

## Affinités
- **WP-0089** (pratiques — le 1ᵉʳ cœur fonctionnel)
- **WP-0083** (EBIOS) · **WP-0084** (CyFun) · **WP-0088** (OWASP) — sources des modèles (modèles EBIOS, questionnaires CyFun, exigences ASVS)
- **PM2-13** (plan de gestion des risques — le registre des risques du kit) · **PM2-21** (demande de modification / registre des décisions)
- **WP-0050** (1 skill par document — générer les skills sur ces artefacts)

## Notes
- **Provenance du texte** : `00 INBOX/Conversation avec LLM externes/2026-12-04-chantier-sec-10wp-SECWP.md` (coffre de l'utilisateur).
- **Renumérotation** : voir **WP-0086** (table SECWP ↔ WP).
