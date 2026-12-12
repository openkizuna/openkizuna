---
wp_id: WP-0064
titre: "Agents primaires par contexte de travail (chantier · portefeuille · feedback)"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-232"
source: "session du 27/11/2026 — décision 27/11 (dimensions : les contextes = agents primaires ; plan/build conservés) + AMENDEMENT 27/11 : le contexte « kit » se dissout — développer le kit = utiliser l'assistant sur le projet du kit"
créé: 2026-11-27
mis_a_jour: "2026-11-27 (miroir CSV 02/12)"
op_id_doublon: [PROJET-91, PROJET-160]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-232
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487938"
---

# WP-0064 — Les agents primaires par contexte de travail

## Objectif

Implémenter les **contextes de travail** comme **agents primaires opencode**
(sélectionnables dans la TUI), en **conservant plan/build** (mode d'exécution —
dimension 1, orthogonale).

## ⚠️ Amendement du 27/11 (l'essentiel)

La demande d'origine n'était pas « 4 contextes parallèles » mais le switch entre
**« j'utilise l'assistant (dans le contexte choisi) »** et **« je développe
l'assistant »**. Or **développer le kit = utiliser l'assistant sur le projet du
kit** (le kit est un chantier assisté : `_meta/fiche.md` + `_meta/backlog/`).
→ Le **contexte « kit » se disstout dans le contexte « chantier »** : il n'y a
pas d'agent `kit`. Les règles inception (§6 `AGENT-projet.md` : tracer un WP,
tenir la fiche) s'appliquent **lorsque le chantier courant EST le kit** —
détectable, pas un mode.

## Les contextes / agents (permissions par contexte)

| Agent | Contexte | Particularité |
|---|---|---|
| (nom à trancher) | **un chantier** (projet, programme, produit… — et le kit lui-même) | l'actuel `openkizuna-projet` ; protocole de la **méthode active** du chantier ; quand le chantier = le kit, le protocole méta (WPs, fiche) s'applique |
| (nom à trancher, ex. `pfm2`) | **le portefeuille** | vue PfM² : tous les chantiers, gates, attributs — **hors** d'un chantier ; le portefeuille **est créé à la mise en service** (décision 27/11 → WP-0029) |
| (à confirmer) | **feedback** | est-ce un agent dédié (**lecture seule** + écriture restreinte à `remarques.md` / `_meta/backlog/`) ou une **action qui traverse les contextes** (la commande `remark` WP-0021 étant l'entrée déterministe) ? — **question de conception (WP-0062)** |

## Implémentation (pattern pointeur — comme les skills WP-0050)

- Les fichiers d'agents = **pointeurs vers le protocole du bundle** (corps =
  pointeur, pas copie) ; le `sync` du projet mince déploie les agents (comme
  `.opencode/agent` aujourd'hui).
- Les permissions par agent dans le frontmatter de chaque agent.
- **À vérifier en conception** : la découverte des agents part du dossier du
  projet vers la racine — un projet mince ne voit pas les agents du bundle →
  les fichiers d'agents doivent être **déployés dans le projet** (comme les
  skills en pointeur).

## Points à trancher

- **Feedback : agent dédié ou action transversale ?** (amendement 27/11)
- Les **noms** des agents (après WP-0063 : l'agent « chantier » perd-il le mot
  « projet » de son nom ?).
- La **détection du kit** : comment l'agent sait-il que le chantier courant EST
  le kit (et donc que le protocole méta s'applique) ?
- **L'agent développement** (décision 29/11 — l'assistant = la gestion, **PAS la
  réalisation**) : la réalisation du livrable = agent/MD distinct (opencode, VS
  Code) ou humain ; l'auteur / les contributeurs basculent dans la même session —
  cas canonique : l'inception → **périmètre, nom, permissions** à concevoir ici.

## Critères de réalisation

- [ ] L'agent « chantier » et l'agent « portefeuille » sélectionnables dans la TUI (bundle **et** chantiers minces)
- [ ] Le développement du kit passe par l'agent « chantier » (preuve : session de dev sur le kit = mêmes règles WPs/fiche)
- [ ] plan/build restent disponibles dans tous les contextes
- [ ] `sync` déploie les agents (update du chantier mince)
- [ ] (si feedback = agent) feedback prouvé : ne modifie aucun fichier hors `remarques.md` / `_meta/`

## Notes

- **Dépend de** : WP-0062 (conception) + WP-0063 (noms).
- **Liens** : WP-0025 (chantier mince, déploiement `.opencode/`) · WP-0050
  (skills en pointeur — le pattern à suivre) · WP-0021 (`remark`) ·
  **décision 29/11** (frontière gestion / réalisation — cas canonique = l'inception).
