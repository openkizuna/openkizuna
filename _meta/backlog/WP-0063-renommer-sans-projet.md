---
wp_id: WP-0063
titre: "Opération de renommage complète — retirer « PROJET » du nom du repo / répertoire du kit"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-231"
source: "session du 27/11/2026 — décision 27/11 (opération de renommage complète) — le nom : journal-echanges 010 (draft)"
créé: 2026-11-27
mis_a_jour: "2026-11-27 (miroir CSV 02/12)"
op_id_doublon: [PROJET-90, PROJET-159]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-231
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487937"
---

# WP-0063 — Opération de renommage complète (sans « PROJET »)

## Objectif

Retirer le mot **« PROJET »** du **nom du repo git** et du **répertoire** du kit
(`assistant-projet-pm2` → **à trancher**) — opération **complète** (toutes les
références), sous la **politique de versionnage** (pas de breaking change).

## À trancher

- **Le nom** — journal 010 (draft). Contraintes (décisions 27/11) : sans
  « PROJET », sans « chantier » (rejeté par l'utilisateur) ; l'outil doit rester
  **ouvert** (un projet = un contexte parmi d'autres) — le nom ne doit pas
  spécialiser le kit sur la gestion de projet. Candidat évoqué : « gestionnaire
  d'activité avec méthodo » (l'utilisateur hésite).
  **Candidat fort 03/12 : « auxiliaire »** — nouveau nom de l'outil annoncé par
  l'utilisateur (« à la place de assistant ») ; **cascade `[À confirmer]`**
  (**journal 023**) : noms des compagnons (assistant-méthode → auxiliaire-méthode ?)
  + nom du repo (`auxiliaire-…` ?) ; le renommage reste dans **cette opération**
  (WP-0063).

## L'opération complète (inventaire à finaliser)

- [ ] Repo git (GitHub public **et** fork de votre organisation sur gitlab) + répertoire
- [ ] Références : `AGENT-projet.md` (+ l'AGENTS.md global de la machine),
      `projet.md`, `_meta/registry/connexions.md` (+ `.local`), `opencode.json`
      (racine + copie bundle), `tools/templates/bootstrap-assistant.ps1/sh`,
      docs (README, guide, comment-commencer, install), `.assistant.config` des
      projets existants (`kit_source`)
- [ ] Migration des **projets existants** : « chaque projet migre quand il le
      sent » — **non rétroactive** (antécédent : `meta_folder` WP-0018)
- [ ] Le bundle **conserve** les anciens noms / références (politique versions 04/11)

## Critères de réalisation

- [ ] Nom tranché (journal 010 → traité) + consigné dans `decisions.md`
- [ ] Nouveau nom appliqué au repo de dev + à la copie bundle
- [ ] Les projets existants continuent de fonctionner avec l'ancien nom (zéro breaking)
- [ ] Zéro occurrence de « PROJET » dans le nom du repo / répertoire (le concept de
      « projet » dans les textes **n'est PAS** renommé — seulement les noms du kit)

## Notes

- **Dépend de** : WP-0062 (vocabulaire neutre — le nom doit passer l'audit de collision).
- Le renommage éventuel de `projet.md` (le manifeste d'un chantier) est une
  **décision distincte** — c'est la data d'un chantier, pas le nom du kit
  (ouvert dans WP-0062).
