---
wp_id: WP-0034
titre: "Contrainte protectrice cumul de rôles : l'assistant oblige la clarification de casquette"
statut: en-cours
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-203"
source: "session du 09/11 — plaidoyer utilisateur (verbatim) : « si je cumule ces différents rôles, je suis "obligé" de clarifier à chaque fois avec quelle casquette je parle. (ou de confirmer ce qui a été déduit.) ce "je" rends la chose ambigue. c'est pas "je me sens obligé" mais "je veux que le gestionnaire qui cumule soit obligé de le faire. Et c'est une contrainte "protectrice". Je suis convaincu qu'il faut arriver au plus vite à séparer les personnes physique qui assume ces responsabilités, même si la charge est faible. Eviter d'être juge et partie. le cumul de rôle est un probleme de charge mentale, pas de charge de travail. »"
créé: 2026-11-09
mis_a_jour: "2026-11-27 (vision utilisateur 27/11 : **2 types de rôles** — (1) rôle **template** (par méthode) = par défaut + **responsabilité générale** R-A-C-I(-…) envers les livrables → **1 `roles.md` par méthode** ; (2) rôle **effectif** (par chantier) = le défaut **adapté** via une **délégation** — source : l'outil **« délégation poker »** de l'utilisateur — formalisé dans **WP-0062** ; décision consignée decisions.md 27/11 · 2026-11-24 (décision utilisateur : **périmètre = CE projet seul (méta), PAS le produit** — la règle ne va pas dans AGENT-projet.md ; extension : + **justification** réclamée à chaque décision, l'assistant **propose** casquette + justification sur base de la mémoire ; fréquence tranchée = aux **décisions** ; décision consignée decisions.md 24/11) (miroir CSV 02/12)"
op_id_doublon: [PROJET-21, PROJET-22, PROJET-62, PROJET-131]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-203
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487909"
---

# WP-0034 — Contrainte protectrice : casquette obligatoire en cas de cumul de rôles

## Contexte
Plaidoyer utilisateur (09/11 — son cas perso, qu'il veut que l'assistant
**accompagne**) : quand une même personne cumule les rôles (sponsor / BM / CP),
le « je » est **ambigu**. La règle n'est pas un confort personnel
(« je me sens obligé ») : c'est une **contrainte protectrice** du projet —
**le gestionnaire qui cumule est obligé de clarifier sa casquette** (ou de
confirmer la casquette déduite par l'assistant), pour éviter d'être
**juge et partie**. Direction associée : **séparer au plus vite les personnes
physiques** qui assument ces responsabilités, même si la charge est faible.
Rappel du plaidoyer : le cumul de rôles est un problème de **charge mentale**,
pas de charge de travail.

La décision est consignée (`decisions.md` 09/11) ; ce WP = la mise en œuvre
de la contrainte. **Périmètre tranché le 24/11** : **CE projet seul (méta) —
PAS le produit** : la règle ne va pas dans `AGENT-projet.md` (protocole
produit hérité par tous les projets), elle vit dans la couche méta
(`decisions.md` + `fiche.md` + ce WP).

**Extension du 24/11** : à chaque décision, l'assistant réclame la
**casquette** + la **justification** — et **propose** les deux sur base de la
mémoire, l'humain tranche/corrige.

## Périmètre
- [x] Règle consignée couche méta : `decisions.md` (24/11) + section « Règles
      du méta-projet » dans `fiche.md` — jamais dans `AGENT-projet.md`.
- [ ] Traçabilité : la casquette (déclarée ou déduite + justification) est
      notée dans la `source` de l'artefact concerné.
- [ ] `fiche.md` §2 : les 4 rôles piliers remplis avec les **noms** des
      personnes (pas seulement « assume pour l'instant ») → la séparation
      physique devient visible dans la doc.
- [x] Cas du solo assumé : la contrainte s'applique **aux décisions**
      (go/no-go, gates, rôles, décisions structurantes), pas à chaque phrase.

## Ouvert (à trancher avec l'utilisateur)
- ~~**Fréquence**~~ → **tranché 24/11** : aux **décisions**.
- **Format de marquage** : `[À confirmer: casquette]` ?
- Le `_meta/registry/roles.md` (mentionné PM2-03 §3) : créer maintenant avec
  la contrainte, ou attendre les rôles confirmés ?

## Lien WP-0062 (27/11)
La contrainte de ce WP **s'applique sur la casquette effectivement portée** —
le rôle effectif (décision 27/11 : délégation qualifiée par l'outil
« délégation poker »). Le vocabulaire des casquettes et les responsabilités
générales (R-A-C-I par livrable) sont conçus dans **WP-0062** (1 `roles.md`
par méthode).
