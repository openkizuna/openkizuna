---
name: "PM2-03.I — Charte du projet"
description: "Remplir / relire le PM2-03.I Charte du projet (01 Lancement, gate RfP) : questions d'entretien, discipline [À confirmer] + source, mise à jour frontmatter et phase. À utiliser quand on travaille ce document dans un projet assisté."
---

# PM2-03.I — Charte du projet (skill de remplissage)

> **1 skill = 1 document de méthode** (WP-0050). Le **template** (structure, champs) = source de
> vérité : `methode/PM2/fr/01 Lancement/PM2-03.I-charte-du-projet.md` (bundle). Ce skill = le **protocole de remplissage** de ce
> document ; le protocole commun (modes A/B/C, annonce de session, journal des échanges) :
> `AGENT-projet.md` §3 (bundle).

## Position

- **Phase** : 01 Lancement · **Gate** : RfP
- **Dans le cycle** : PM2-01 · PM2-02 · PM2-03
- **Dans le projet** : `_openkizuna/01 Lancement/PM2-03.I-*.md` (1 projet = 1 folder ; les templates vivent dans le bundle).
  Absent du projet → le **créer depuis le template du bundle** (copie) ; présent → on
  **complète** (jamais d'écrasement).

## Questions de l'entretien (du template §2 — au fil de l'eau, quand les données viennent)

- Quel est l'objectif en une phrase ? → §1
- Qu'est-ce qui est explicitement HORS périmètre ? → §1 (fork de votre organisation privé)
- Qui est le Sponsor / BM / CP / Fournisseur ? → §3 (non identifiées, projet solo)
- Quels sont les 3 jalons qui comptent ? → §4 (RfP / RfE / RfC, dates à confirmer)
- Quel est LE risque qui pourrait tout tuer ? → §5 `[À confirmer]`
- L'ordre de grandeur du budget ? → §6 `[À confirmer]`
- Le go est-il donné, par qui, quand ? → §7 (GO, le porteur, 2026-11-09)

## Protocole de remplissage

1. **Mode B** : une question à la fois, quand la donnée vient (pas un interrogatoire en bloc).
2. **Ne jamais inventer** : donnée absente → on la demande ; donnée déduite → `[À confirmer]` + sa `source`.
3. **À chaque remplissage** : frontmatter de l'artefact (`statut` · `date_maj` · `source`) +
   sa section « Statut de remplissage ».
4. **La phase** : tableau §3 de `projet.md` (artefacts faits / dus) — mis à jour par l'assistant.
5. **Mode C** : une donnée qui tombe dans un échange → la proposer dans ce document
   (inscription avec sa `source` : « échange du JJ/MM »).

## Gate

- Cet artefact alimente la checklist **RfP** (PM2-27) : `checklists/gate-RfP.md` (bundle).
- Règle du gate : tant que la checklist n'est pas verte, **aucun artefact de la phase suivante**.
