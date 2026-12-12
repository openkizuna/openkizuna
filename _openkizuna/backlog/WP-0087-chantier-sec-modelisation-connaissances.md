---
wp_id: WP-0087
titre: "Chantier sécurité — SECWP-02 : Modélisation des connaissances (types d'objets métier, propriétés YAML, relations, vocabulaire commun)"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 04/12/2026 — texte « 10 WP (SECWP-*) » reçu d'un LLM externe pour la base de connaissances sécurité (OWASP / EBIOS RM / CyFun). SECWP-02 = WP-0087."
créé: 2026-12-04
mis_a_jour: "2026-12-04"
---

# WP-0087 — Chantier sécurité — SECWP-02 : Modélisation des connaissances

> **P0 (haute)** — fondation, avec SECWP-01 / WP-0086.

## Objectif
Rendre les connaissances **exploitables indépendamment** des référentiels et des outils.

## Travaux
- [ ] Définir les **types d'objets métier**
- [ ] Définir leurs **propriétés YAML**
- [ ] Établir les **relations entre objets**
- [ ] Construire un **vocabulaire commun**
- [ ] Prévoir les **mécanismes de recherche et de navigation**

## Objets à distinguer
Référentiel · Compétence · Pratique · Processus/démarche · Activité · Rôle · Artefact · Outil · Skill IA · Source documentaire.

> **Articulation kit** : le kit a déjà un vocabulaire précis (décision 27/11) — **méthode** (préscrit un flux) · **pratique** (outil d'action sans flux, lien doux `recommandé_par`) · **norme** (les informations attendues). Ce WP doit **s'aligner** sur ce vocabulaire existant, pas en créer un parallèle. Voir **WP-0048** (normes/objets métier) + **WP-0062** (modèle d'dimensions contexte/méthode/casquette/pratique).

## Artefacts
- [ ] `knowledge-model.md`
- [ ] `object-schemas/`
- [ ] `taxonomy.yaml`
- [ ] `relationships.yaml`
- [ ] `naming-conventions.md`

## Critère d'acceptation
Une même **compétence** peut être soutenue par **plusieurs pratiques** issues de **différents référentiels**, **sans duplication** de sa définition.

## Affinités
- **WP-0086** (catalogue des sources — alimente ce modèle)
- **WP-0048** (normes/objets métier — le vocabulaire existant du kit)
- **WP-0062** (modèle d'dimensions contexte/méthode/casquette/pratique)
- **WP-0089 / WP-0090** (pratiques + artefacts — les 2 cœurs fonctionnels qui s'appuient sur ce modèle)

## Notes
- **Provenance du texte** : `00 INBOX/Conversation avec LLM externes/2026-12-04-chantier-sec-10wp-SECWP.md` (coffre de l'utilisateur).
- **Renumérotation** : voir **WP-0086** (table SECWP ↔ WP).
