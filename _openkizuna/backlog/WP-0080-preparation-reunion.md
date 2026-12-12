---
wp_id: WP-0080
titre: "Fonction « préparer une réunion » — interview (présents d'office + leurs sujets · sujets chauds + leurs personnes · temps max) → proposition de points (sélection) → note prémeeting + message d'invitation + ODJ + objectif"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-247"
source: "session du 03/12/2026 — verbatim utilisateur : « ajout d'un wp => une fonction dans l'assistant pour préparer une réunion. l'assistant demande quelques infos, puis propose des points à aborder, on sélectionne et il prépare la note prémeeting que chacun doit lire, propose le message d'invitation, et un ordre du jour, un objectif, ... Les quelques infos => qui est d'office présent ? (selectionner des sujets pour ces personnes), quels sujets sont chauds ? (selectionner les personnes pour ces sujets), temps max »"
créé: 2026-12-03
mis_a_jour: "2026-12-04"
op_id_num: "487953"
op_id_doublon: []
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-247
op_type: "? (?)"
op_statut: "?"
op_cree: "2026-12-03"
op_modifie: "2026-12-03"
---

# WP-0080 — Fonction « préparer une réunion »

> **Note de numérotation** (03/12) : le WP a d'abord été tracé **WP-0076** — numéro
> pris en parallèle par un autre thread (`WP-0076-op-sync-proprieties.md`). Renommé
> **WP-0080** (numéro stable, jamais réutilisé — le 0076 est réservé au WP op_sync).

## Objectif

Une fonction de l'assistant qui **prépare une réunion de bout en bout** :
1. **Interviewe** sur les 3 infos (ci-dessous) ;
2. **Propose des points à aborder** → sélection par l'utilisateur ;
3. **Prépare** : la **note prémeeting** (que chacun doit lire avant) · le
   **message d'invitation** · l'**ordre du jour** · l'**objectif** (+ le
   **temps max** calibré sur les points retenus).

## Les 3 questions de l'interview (verbatim 03/12)

| # | Question | Ce que ça sert |
|---|---|---|
| 1 | **Qui est d'office présent ?** → sélectionner des **sujets pour ces personnes** | participants fixes + les sujets qui concernent chacun |
| 2 | **Quels sujets sont chauds ?** → sélectionner les **personnes pour ces sujets** | sujets prioritaires + qui les apporte / qui tranche |
| 3 | **Temps max** | calibrer le nombre de points + l'ODJ (répartition du temps) |

## Le flux (proposition — à trancher)

```
1. Interview (3 questions)
2. Proposition des points à aborder  ← sources : WPs ouverts · [À confirmer] en attente · journal-echanges (prêt/complété) · décisions à trancher · artefacts de phase
3. Sélection (l'utilisateur garde / retire / ajoute)
4. Production :
   - note prémeeting (chacun lit AVANT : contexte de chaque point + ce qu'on attend de qui)
   - message d'invitation (proposé — l'humain l'envoie)
   - ODJ (points + temps + objectif de la réunion)
```

## Variante 03/12 — « pitcher une décision » (réunion pour préparer une décision)

Demande verbatim 03/12 (consignée ici, WP-0080) : quand la réunion sert à
**préparer une décision**, l'assistant produit **5 artefacts** :

| # | Artefact | C'est quoi |
|---|---|---|
| 1 | **L'expression claire de la décision** | 1 phrase — « il est décidé que … » (ce qui sera voté / tranché) |
| 2 | **Le SWOT** | de la décision (les options ? `[À confirmer]` : SWOT par option ou 1 SWOT global) |
| 3 | **Le document à envoyer** AVANT la réunion | le prémeeting de la décision (l'expression + le SWOT + le contexte) |
| 4 | **Le document à présenter** EN réunion | slide **ou whiteboard** — **selon préférence** (question d'interview) |
| 5 | **Le document « communication de la décision »** | la communication **après** : ce qui a été décidé + pourquoi + qui informe qui |

**La trace** (verbatim) : la décision « peut être **amendée en réunion** mais sera
**enregistrée** et mise à disposition de tous » → **lien vers le registre des
décisions** (`_meta/registry/decisions.md` dans le kit ; l'artefact de décision
porte le lien) ; « sera éventuellement **poussé** » (vers OpenProject / le
portefeuille — les connexions du frontmatter).

**Lien WP-0080** : la mécanique d'interview + note prémeeting + invitation + ODJ
s'est réutilise (variante du flux — l'objet de la réunion est **1 décision**, pas
N points).

## À trancher (design)

- **Emplacement de l'artefact** : 1 note de réunion par réunion dans le projet —
  `03 Exécution/reunions/REU-NNNN-<date>-<slug>.md` — et **liaison avec le PV**
  (PM2-18, en aval) : même numéro `REU-NNNN` (la note précède, le PV suit) ?
  `[À trancher]`
- **Source des points proposés** : quel périmètre — WPs du backlog (`_meta/backlog/`)
  · `[À confirmer]` des artefacts · journal des échanges (prêt/complété) ·
  risques/décisions — et comment ça change en **mode usage** (projet mince, pas de
  WPs) vs **kit** ? `[À trancher]`
- **Skill ou commande** : le pattern WP-0075 s'applique — un **skill comportemental**
  `ap-preparation-reunion` qui documente le protocole (interview = IA, proposition =
  IA, rédaction = IA ; le squelette de la note = natif ou IA) `[À trancher]`.
- **Q1 vs Q2** : la liste de sujets de la Q1 (par personne) vient-elle du **même
  pool** que les points proposés (étape 2) ? `[À confirmer]`

## Critères de réalisation

- [ ] Les 3 questions de l'interview (présents d'office + leurs sujets · sujets
      chauds + leurs personnes · temps max)
- [ ] Proposition des points à aborder + sélection utilisateur
- [ ] **Note prémeeting** que chacun doit lire (contexte + attente par point)
- [ ] **Message d'invitation** proposé
- [ ] **ODJ** + **objectif** (+ temps max réparti)
- [ ] Emplacement de l'artefact + liaison PV (PM2-18) tranchés
- [ ] Skill / commande natif — selon le tranchage design

## Notes

- **Affinités** : **PM2-18** (PV de réunion — en aval, `03 Exécution/` : la note
  prémeeting prépare, le PV consigne) · **WP-0075** (le pattern skill
  comportemental `ap-notes-en-vrac` — interview + protocole + zéro invention) ·
  **WP-0061** (mode amont : le **pitch** = un cas d'épreuve de réunion — préparer la
  réunion qui trouve le sponsor) · `journal-echanges.md` (les réponses **prêtes** =
  de la matière de réunion en attente d'être traitée).
