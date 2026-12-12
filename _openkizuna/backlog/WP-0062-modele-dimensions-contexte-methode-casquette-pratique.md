---
wp_id: WP-0062
titre: "Conception — modèle des dimensions : contexte × méthode × casquette × pratique"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-230"
source: "session du 27/11/2026 — décisions 27/11 (dimensions, 2 types de rôles, vocabulaire neutre, portefeuille à la mise en service, poule/œuf)"
créé: 2026-11-27
mis_a_jour: "2026-11-27 (miroir CSV 02/12)"
op_id_doublon: [PROJET-89, PROJET-158]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-230
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487936"
---

# WP-0062 — Conception : modèle des dimensions (contexte × méthode × casquette × pratique)

## Objectif

Un **document de conception** qui fixe le modèle d'interaction avec l'assistant :
les **4 dimensions orthogonales** (contexte de travail · méthode · casquette ·
pratique) + le **mode d'exécution** (plan/build, natifs opencode, **inchangés**) —
et la conception **commune** de la méthode blanche « projet-générique » et du
portefeuille (poule / œuf, utilisateur 27/11).

## Ce que la conception doit couvrir (décisions 27/11 → à formaliser)

1. **Contextes** : un projet · le portefeuille · le kit · feedback — chaque
   contexte = un agent primaire opencode (WP-0064) + **permissions par contexte**
   (feedback = lecture seule + `remarques.md` ; kit = `_meta/` + `tools/` ; …).
2. **Méthode ↔ contexte** : la méthode est **attachée au contexte, PAS au
   « projet »** (PM² = défaut du contexte projet, PfM² = défaut du portefeuille) ;
   un contexte peut tourner sous une **méthode « marque blanche »**
   (ex. « projet-générique ») ou une **marque locale**
   (ex. « gestion-projet-organisation » dans le fork de votre organisation).
3. **Casquette** (indépendante du contexte) — **2 types de rôles** :
   (a) **rôle template** par méthode : par défaut + **responsabilité générale**
   = engagement **R-A-C-I(-…)** envers les livrables (global/attendu) →
   **1 `roles.md` par méthode** (`methode/<M>/<lang>/` — enrichit WP-0034) ;
   (b) **rôle effectif** par chantier : **adapte le défaut** via une
   **délégation** — l'outil **« délégation poker »** (utilisateur) est LA
   **source** qui qualifie la délégation activée (à documenter : format, lecture).
4. **Pratiques** : RACI, SWOT, 5S, standup, pair programming, liberating
   structures… = un outil invocable à la demande, **pas une méthode** — un
   **registre des pratiques** indépendant (même architecture que les méthodes :
   données dans le repo, découverte par présence — WP-0045) + lien **doux**
   `recommandé_par: <méthode>/<phase>` (pas de dépendance).
5. **Vocabulaire neutre** : audit de collision avec les méthodes (règle : **en
   collision, le kit cède, la méthode garde son nom**) — « initiative » = SAFe ❌
   · « sprint / épique / feature » ❌ · « chantier » = générique **interne**
   (nom du repo = à trancher — journal 010).
6. **Projet-générique + portefeuille ENSEMBLE** (poule / œuf — journal 011) +
   **portefeuille créé à la mise en service** (→ WP-0029).

## Points à trancher

- Le **point d'entrée** de la conception projet-générique / portefeuille (journal 011).
- Le **nom** du repo / répertoire (journal 010) — conditionne tous les noms dans la conception.
- Le **contenu** de la méthode blanche « projet-générique » (baseline minimale ? quels artefacts ?).
- Le **format** du `roles.md` par méthode + le RACI par livrable (responsabilité générale).
- La **lecture** de l'outil « délégation poker » (format de données ? fichier ? externe ?).
- `projet.md` (le manifeste d'un chantier) est-il renommé lui aussi, ou seul le kit ?

## Critères de réalisation

- [ ] 1 doc de conception validée par l'utilisateur (implantement : `docs/` ou `_meta/`)
- [ ] Les 4 dimensions + le mode d'exécution décrites avec 1 scénario d'exemple par dimension
- [ ] Rôles template / effectifs formalisés (1 exemple travaillé en PM²)
- [ ] Vocabulaire neutre audité (tableau de collisions : SAFe, Scrum, PM², PfM²)
- [ ] Projet-générique + portefeuille conçus ensemble (1 croquis de chacun + leur relation)
- [ ] Le portefeuille à la mise en service intégré au périmètre WP-0029

## Notes

- **Précède** : WP-0064 (agents par contexte) · conditionne les noms de WP-0063.
- **Liens** : WP-0034 (casquette + justification) · WP-0028/0029 (portefeuille) ·
  WP-0045 (méthodes par présence) · WP-0054 (méthode = flux) · WP-0048 (normes —
  la pratique n'est PAS une norme : la frontière est à clarifier dans la conception)
  · **décision 29/11** (l'agent assistant = la gestion du chantier, **PAS sa
  réalisation** — input pour le modèle des agents → WP-0064).
