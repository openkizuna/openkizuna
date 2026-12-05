---
wp_id: WP-0089
titre: "Chantier sécurité — SECWP-06 : Catalogue des pratiques transversales (pratiques réutilisables entre OWASP / EBIOS / CyFun — le cœur fonctionnel n°1)"
type: livrable
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 04/12/2026 — texte « 10 WP (SECWP-*) » reçu d'un LLM externe. SECWP-06 = WP-0089. Le texte désigne WP-06 (+ WP-07) comme LE cœur fonctionnel de l'assistant."
créé: 2026-12-04
mis_a_jour: "2026-12-04"
---

# WP-0089 — Chantier sécurité — SECWP-06 : Catalogue des pratiques transversales

> **P1 (moyenne)** — le texte d'origine le qualifie de **« particulièrement important pour ton architecture »** et en fait le **cœur fonctionnel** (avec SECWP-07 / WP-0090).

## Objectif
**Mutualiser les pratiques entre référentiels** : une même pratique réutilisable, quelle que soit la méthode d'origine (OWASP / EBIOS / CyFun).

## Pratiques communes (matrice texte, à valider précisément)
| Pratique commune | OWASP | EBIOS | CyFun |
|---|---|---|---|
| Identifier les risques | ✓ | ✓ | ✓ |
| Définir les exigences | ✓ | ✓ | ✓ |
| Analyser les menaces | ✓ | ✓ | Partiellement |
| Évaluer la maturité | ✓ | — | ✓ |
| Définir les contrôles | ✓ | ✓ | ✓ |
| Vérifier les résultats | ✓ | ✓ | ✓ |
| Traiter les écarts | ✓ | ✓ | ✓ |
| Préparer une acceptation | ✓ | ✓ | ✓ |

> « Les correspondances devront être validées précisément lors du travail documentaire. »

## Artefacts
- [ ] Catalogue des pratiques
- [ ] Matrice pratiques/référentiels
- [ ] Fiches de mise en œuvre
- [ ] Questions de facilitation
- [ ] Critères de choix d'une pratique

## Critère d'acceptation
L'assistant peut **recommander une pratique adaptée à un besoin**, **sans imposer automatiquement un référentiel complet**.

## Affinités
- **WP-0083** (EBIOS) · **WP-0084** (CyFun) · **WP-0088** (OWASP) — les 3 référentiels alimentent ce catalogue
- **WP-0087** (modélisation — les objets « pratique » + « compétence »)
- **WP-0062** (modèle d'dimensions — la « pratique » existe déjà dans le vocabulaire du kit)
- **WP-0090** (artefacts — le 2ᵉ cœur fonctionnel)

## Notes
- **Provenance du texte** : `00 INBOX/Conversation avec LLM externes/2026-12-04-chantier-sec-10wp-SECWP.md` (coffre de l'utilisateur).
- **Renumérotation** : voir **WP-0086** (table SECWP ↔ WP).
