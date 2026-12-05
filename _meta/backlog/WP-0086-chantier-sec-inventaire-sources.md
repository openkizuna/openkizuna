---
wp_id: WP-0086
titre: "Chantier sécurité — SECWP-01 : Inventaire et qualification des sources (catalogue fiable des références OWASP / EBIOS / CyFun, licences + réutilisation)"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 04/12/2026 — texte « 10 WP (SECWP-*) » reçu d'un LLM externe pour la base de connaissances sécurité (OWASP / EBIOS RM / CyFun). Renumérotation temporaire SECWP- alignée sur les WP projet WP-NNNN. SECWP-01 = WP-0086."
créé: 2026-12-04
mis_a_jour: "2026-12-04"
---

# WP-0086 — Chantier sécurité — SECWP-01 : Inventaire et qualification des sources

> **P0 (haute)** — fondation indispensable du chantier. **Aussi le WP qui porte la table de renumérotation SECWP ↔ WP** (voir bas de fiche).

## Objectif
Constituer un **catalogue fiable des ressources officielles**, en respectant les **auteurs** et les **licences**. C'est le socle de tout le reste : sans qualification des sources, pas de base de connaissances exploitable.

## Travaux
- [ ] Identifier les **sources officielles** et leurs dépôts
- [ ] Recenser les **versions** disponibles
- [ ] Identifier les **licences** de chaque document et outil
- [ ] Distinguer **consultation / réutilisation / modification / redistribution**
- [ ] Identifier les ressources **maintenues** vs **devenues obsolètes**
- [ ] Établir les **correspondances entre référentiels**

## Documents de référence à inventorier
| Référentiel | Ressources |
|---|---|
| **OWASP** | Top 10, ASVS, SAMM, WSTG, Cheat Sheet Series |
| **EBIOS** | Guide EBIOS RM, supports des 5 ateliers, ressources du Club EBIOS |
| **CyFun** | Framework 2025, guides d'implémentation, outils d'auto-évaluation |

**Sources officielles** : OWASP · Club EBIOS · Centre pour la Cybersécurité Belgique (CCB).

## Artefacts à produire
- [ ] `reference-catalog.yaml`
- [ ] `source-inventory.md`
- [ ] `license-register.md`
- [ ] `framework-version-matrix.md`

## Critère d'acceptation
Chaque ressource possède une **fiche** indiquant sa **provenance**, sa **version**, son **statut**, sa **licence** et les **conditions de réutilisation**.

> ⚠️ (texte d'origine) : les URL des portails **CyFun** renvoient à des **ensembles** de ressources, pas à chaque document individuel → ce WP devra **identifier les fichiers exacts**, leurs versions et leurs licences.

## Exigences transverses (ajoutées à TOUS les WP du chantier)
- **A. Provenance** : tout contenu intégré répond à 4 questions — *d'où vient cette connaissance ? qui en est l'auteur ? sous quelle licence ? qu'avons-nous repris/adapté/créé ?*
- **B. Séparation connaissance / exécution** : une méthode ne doit pas devenir prisonnière d'un Skill (exploitable avec ou sans IA, par un humain ou un autre agent).

## Table de renumérotation SECWP (texte) ↔ WP (projet)
| SECWP (texte) | WP projet | État |
|---|---|---|
| SECWP-01 Inventaire & qualification des sources | **WP-0086** (ce WP) | nouveau |
| SECWP-02 Modélisation des connaissances | **WP-0087** | nouveau |
| SECWP-03 Intégration OWASP | **WP-0088** | nouveau |
| SECWP-04 Intégration EBIOS Risk Manager | **WP-0083** | ✓ existe (sync OP PROJET-250) |
| SECWP-05 Intégration CyFun | **WP-0084** | ✓ existe (sync OP PROJET-251) |
| SECWP-06 Catalogue des pratiques transversales | **WP-0089** | nouveau |
| SECWP-07 Bibliothèque des artefacts | **WP-0090** | nouveau |
| SECWP-08 Développement des Skills IA | **WP-0091** | nouveau |
| SECWP-09 Intégration des outils | **WP-0092** | nouveau |
| SECWP-10 Validation, traçabilité & maintenance | **WP-0093** | nouveau |

## Affinités
- **WP-0083** (EBIOS) · **WP-0084** (CyFun) — les 2 référentiels déjà tracés ; OWASP (WP-0088) = le 3ᵉ pilier
- **WP-0087** (modélisation) — consomme le catalogue de ce WP
- **WP-0093** (validation) — la licence/provenance vérifiée ici est re-vérifiée en veille par WP-0093

## Notes
- **Provenance du texte** : `00 INBOX/Conversation avec LLM externes/2026-12-04-chantier-sec-10wp-SECWP.md` (coffre de l'utilisateur — capture verbatim).
- **Priorité** : P0 = fondations indispensables (avec SECWP-02 / WP-0087).
