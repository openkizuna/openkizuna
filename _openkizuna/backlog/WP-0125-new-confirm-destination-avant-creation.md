---
wp_id: WP-0125
titre: "kizuna new — la destination exacte affichée + confirmation AVANT de créer (UX : pas de nidification surprise)"
type: amelioration
statut: fait
priorite: moyenne
phase: Execution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 21/12 (cas réel : un projet de test externe — nom masqué, repo publique) : kizuna new <nom> ./<nom> a créé <racine>\<nom>\<nom> — le 2ᵉ argument est la RACINE (le parent) mais le wizard n'affichait jamais le chemin résultant avant de créer. Verbatim porteur : « j'ai [X] dans [X], j'ai un niveau en trop, pourtant j'avais l'impression de bien répondre aux questions » → « il peut demander confirmation avant de faire, en affichant le rép qu'il va créer »."
créé: 2026-12-21
mis_a_jour: "2026-12-21 — fait (Win + Unix miroirs + doc install + testé sur le projet de test)"
---

# WP-0125 — `new` : destination exacte affichée + confirmation avant création

## Objectif

Avant que `kizuna new` ne crée **quoi que ce soit** (dossier projet, kit, fiche), le
wizard affiche le **chemin exact qui va être créé** (`<racine>/<nom>`) et demande une
**confirmation** (délai d'annulation zéro, par défaut « oui »). Le cas porteur : la
lecture naturelle de `kizuna new <nom> ./<nom>` est « créer le projet <nom> **dans** ./<nom> »
(tout comme `mkdir`), alors que le contract est « projet `<nom>` **sous la racine** `./<nom>` »
— la question du wizard dit « parent » mais le résultat n'était nulle part affiché.

## Critères de réalisation

- [x] **Win** (`kizuna.win.ps1`) : après la résolution de la racine + du nom (et le
      traitement de l'existant), avant le branching `-doc` / kit : affichage
      `Le projet '<nom>' sera cree ici : <target>` + `Ask-Choix "Creer a cette adresse ?"`
      (oui / annuler, défaut oui) → `Confirm-Creation` (fonction réutilisable, pattern
      bootstrap « annonce + confirmation » de la décision 04/11).
- [x] **Unix** (`kizuna.sh`) : miroir exact (`confirm_creation`) — mêmes messages, même
      ordre, mêmes effets (le `.sh` garde les accents, le `.ps1` reste ASCII pur).
- [x] **Mode non interactif** (stdin redirigé / `ASSISTANT_NO_WIZARD`) : **pas de
      question** — affichage de la destination seul, création sans blocage (déterminisme
      conservé : le mode machine ne doit jamais s'arrêter sur une entrée fermée).
- [x] **EOF à la question = annuler** (jamais créer sous une entrée fermée).
- [x] **Le cas testé** : `new <nom> <parent inexistant>` → la destination
      `<parent>\<nom>` est affichée ; « annuler » → rien n'est créé ; « oui » → le projet
      est créé à l'endroit annoncé.
- [x] **doc** : `docs/install.md` (ligne `new`) — la confirmation est documentée.

## Notes

- **Périmètre** : la création du **projet** (les 2 branches de `Cmd-New`). La création
  **parente** sur demande (`Ask-Dossier` « le creer ») reste sur demande — l'utilisateur
  y répond déjà explicitement ; c'est le **projet** (le niveau surprise) qui est confirmé.
  Élargir le périmètre à la création parente = un autre WP si le besoin se confirme.
- **`kizuna add`** : hors périmètre — ses chemins créent déjà sous question explicite
  (« créer ce dossier et l'équiper ») ou sur dossier existant.
- **Casquette** : cp (exécution) — sponsor = le porteur (GO 21/12 : « il peut demander
  confirmation avant de faire, en affichant le rep qu'il va créer »).
