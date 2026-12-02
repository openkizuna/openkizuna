---
wp_id: WP-0029
titre: "Portefeuille : attributs (multiples, méthode, positionnement, master) + flag « assisté » par projet"
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-198"
source: "session du 09/11/2026 — verbatim : « C'est dans ce portefeuille qu'on pourra peut-être mémoriser si le projet en question est assisté. Je peux avoir plusieurs portefeuille, je peux choisir une méthode de gestion distincte pour chaque portefeuille. Je peux me situer par rapport à ce portefeuille. Je peux pointer l'endroit de gestion master de ce portefeuille. »"
créé: 2026-11-09
mis_a_jour: "2026-11-29 (décision 29/11 : le **« master »** porte une sémantique tranchée = l'**owner** du chantier — le portefeuille qui fournit **décisions + budget** ; un chantier a **1 seul owner** + peut être **identifié pour information** dans N autres portefeuilles ; création/au démarrage = **WP-0066**) (miroir CSV 02/12)"
op_id_doublon: [PROJET-57, PROJET-126]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-198
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487904"
---

# WP-0029 — Attributs d'un portefeuille + flag « assisté »

## Objectif
Pour chaque portefeuille (il peut y en avoir **plusieurs**), porter un jeu d'attributs :
la **méthode de gestion** (distincte par portefeuille), la **position de
l'utilisateur** par rapport au portefeuille, le **lieu de gestion « master »** — et, au
niveau projet, le **flag « assisté »** (le projet a-t-il un assistant / est-il branché sur
l'écosystème d'assistance).

## Critères de réalisation
- [ ] **Le portefeuille est créé à la mise en service** de l'assistant (décision 27/11) — pas seulement une vue
- [ ] Plusieurs portefeuilles possibles (liste)
- [ ] Par portefeuille : méthode de gestion (distincte), position de l'utilisateur, pointeur « master »
- [ ] Par projet : flag « assisté » mémorisé **dans le portefeuille**
- [ ] Le flag « assisté » est exploitable par le routage (voir Contexte)

## Contexte — convergence avec le routage discuté le 09/11
Ce flag « assisté / non-assisté » est le même que la **déclaration de relation** discutée
en session (coordinateur local d'assistance) : un projet partagé (`.opencode` partagé,
contributeur sans fork) sur lequel l'utilisateur refuse de lier son assistant personnel
→ **opt-out**. La décision ne vit PAS dans le projet (étranger) mais dans l'index local.
Ce WP propose que ce flag trouve sa maison **dans la data du portefeuille**, lisible par
le coordinateur.

## Ouvert (à trancher)
- Le flag « assisté » : binaire (oui/non) ou des degrés (assisté / opt-out / non-détecté) ?
- Position de l'utilisateur : rôle libre ou vocabulaire (owner / contributeur / observateur) ?
- Le pointeur « master » : un chemin local, une URL (OpenProject ?), un outil ? — **partiellement tranché 29/11** : le master = **l'owner** (décisions + budget), unique par chantier (journal 014 : le format d'enregistrement reste ouvert).

## Notes
- Série « portefeuille » (WP-0028 → 0032).
- **27/11** : la conception **ensemble** de la méthode blanche « projet-générique »
  et du portefeuille (poule / œuf — utilisateur) est tracée dans **WP-0062**
  (journal 011) — ce WP est l'implémentation du côté portefeuille.
