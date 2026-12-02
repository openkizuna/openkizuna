---
wp_id: WP-0077
titre: "Décrire le fonctionnement de sync (miroir, actions de conflit, bidirectionnel) pour les autres outillages — Jira, Planner, SuperProductivity"
type: amelioration
statut: a-faire
priorite: basse
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-244"
source: "session du 02/12/2026 — verbatim utilisateur : « autre note à garder en mémoire, on le fera après quand ce qui est ci-dessus est stabilisé ; c'est décrire ce fonctionnement pour les autres outils de sync (car là je bosse sur OP, mais il faudrait le permettre pour jira, planner, … et superproductivity) »"
créé: 2026-12-02
mis_a_jour: "2026-12-02 (miroir CSV 02/12)"
op_id_doublon: [PROJET-172]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-244
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487950"
---

# WP-0077 — Généraliser le fonctionnement de sync aux autres outillages

## Objectif

Extraire le **modèle de sync** posé pour OpenProject (WP-0074 / v0.2) en un
**pattern réutilisable** et le **décrire** pour les autres outillages de
planification : **Jira**, **Planner** (MS), **SuperProductivity** — à faire
**après** stabilisation du lot OpenProject (miroir + actions de conflit +
contenu de note).

## Critères de réalisation

- [ ] **Synthèse du modèle OP** (le pattern à généraliser) :
      - **miroir** : le frontmatter de la note porte les ids/tickets du côté
        distant (clé stable = le sujet `WP-NNNN — <titre>`), classification
        canonique/doublon/clôturé, 1 fichier = tous les ids, rien n'est supprimé ;
      - **actions de conflit** : skip / update (intelligent) / écrase / clôture +
        recréation référençant l'ancien / propose (1 question au démarrage) ;
      - **bidirectionnel contenu** : la note locale = la source de vérité, la
        description du ticket = le corps de la note, rafraîchie à chaque sync ;
      - **idempotence + jamais de suppression** côté distant (orphelin signalé).
- [ ] **Cible de la description** : 1 doc (ex. `methode/generique/` ou
      `docs/`) qui décompose le pattern + la **carte de correspondance** par
      outil (Jira : epic/issue · Planner : tâche/plan · SuperProductivity :
      tâche/projet) : id, sujet, description, statut, dates, url.
- [ ] **Outillage** : chaque implémentation suit le même contrat que
      `tools/op_sync/` (1 dossier autonome, stdlib, règles d'or identiques) —
      pré-requis du passage en **plugin** (voir README §5).

## Notes

- **Ordre posé par l'utilisateur** : strictement **après** stabilisation du v0.2 OP.
- **Affinités** : WP-0074 (l'outil OP) · README `tools/op_sync/` §5 (passage en
  plugin) · le passage en plugin = la forme finale de cette généralisation
  (1 outil = 1 plugin, même contrat).
