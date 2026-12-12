---
wp_id: WP-0092
titre: "Chantier sécurité — SECWP-09 : Intégration des outils (Threat Dragon, ZAP, Dependency-Check, tableurs — connecteurs et import/export)"
type: livrable
statut: a-faire
priorite: basse
phase: Execution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 04/12/2026 — texte « 10 WP (SECWP-*) » reçu d'un LLM externe. SECWP-09 = WP-0092."
créé: 2026-12-04
mis_a_jour: "2026-12-04"
---

# WP-0092 — Chantier sécurité — SECWP-09 : Intégration des outils

> **P2 (basse)** — automatisation / outillage avancé.

## Objectif
Faciliter le **passage des connaissances aux activités réelles**.

## Travaux
- [ ] Inventorier les **outils libres** disponibles
- [ ] Identifier les **formats d'import/export**
- [ ] Évaluer les outils de **modélisation et d'analyse**
- [ ] Construire des **adaptateurs** lorsque nécessaire
- [ ] **Préserver les objets métier** comme référence indépendante

## Outils candidats
| Outil | Utilité |
|---|---|
| OWASP Threat Dragon | Modélisation des menaces |
| OWASP Dependency-Check | Analyse des dépendances |
| OWASP ZAP | Tests de sécurité applicative |
| Markdown/YAML | Stockage des objets métier |
| Git | Historique et traçabilité |
| Excel | Échange et analyse tabulaire |

## Artefacts
- [ ] Catalogue des outils
- [ ] Matrice de compatibilité
- [ ] Spécifications des adaptateurs
- [ ] Procédures d'import/export
- [ ] Jeux de tests

## Critère d'acceptation
Les données produites peuvent être **récupérées et réutilisées indépendamment de l'outil**.

## Affinités
- **WP-0088** (OWASP — les 3 outils OWASP candidats)
- **WP-0077** (généraliser la synchro à d'autres outils) · **WP-0076** (op_sync properties — le pattern de connecteur existant)
- **WP-0090** (artefacts — les formats MD/YAML communs)

## Notes
- **Provenance du texte** : `00 INBOX/Conversation avec LLM externes/2026-12-04-chantier-sec-10wp-SECWP.md` (coffre de l'utilisateur).
- **Renumérotation** : voir **WP-0086** (table SECWP ↔ WP).
