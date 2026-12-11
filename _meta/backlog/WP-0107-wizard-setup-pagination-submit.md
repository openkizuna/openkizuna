---
wp_id: WP-0107
titre: "Wizard setup : pagination par étape (clear + « Entrée = continuer »), config reprise sous son étape, submit avant écriture"
statut: en-cours
priorite: haute
type: amelioration
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 10/12/2026 (verbatim) — « l'installeur devrait utiliser clear et une pagination, un peu comme quand opencode me pose des questions en plusieurs étapes et fini par submit » + « remettre la partie concernée sous le 1/3, la liste des connexions sous le 3/3 » + « 1/3 me propose en 1 un dossier qui est déjà là » + « tout retirer devrait être sous la liste des déjà là »"
créé: 2026-12-10
mis_a_jour: "2026-12-10 (implémenté + testé PS + bash — reste la validation terrain en TTY réel avant passage en fait)"
---

# WP-0107 — Wizard setup : pagination par étape + submit

## Objectif

Le wizard d'installation (`install.ps1` / `install.sh`) est **trop dense** : tout s'empile
sur un écran (récap config + racines + candidats + choix) et on ne voit plus ce qu'on fait.
Le pattern demandé = **celui des questions multi-étapes de l'agent opencode** :

- **`clear` + pagination** : une étape = un écran (≈ 10 lignes max), l'écran précédent
  disparaît ; chaque étape finit par **« Entrée = continuer, A = tout revoir »**.
- **La config reprise sous SON étape** : les racines déjà retenues s'affichent **sous le 1/3**
  (et non en tête), les connexions déjà retenues **sous le 3/3** — chaque étape montre ce qui
  est déjà posé, au moment où on le modifie.
- **Pas de doublon candidat/réténu** : un dossier **déjà retenu ne figure plus parmi les
  candidats** (le 1/3 ne proposait plus « 1) le dossier qui est déjà là »).
- **« tout retirer » sous la liste des déjà là** : la commande d'effacement est placée dans
  le bloc « déjà retenu » (pas noyée dans l'aide de saisie).
- **Un `submit` avant l'écriture** : à la fin, le **récap complet** est affiché, un GO est
  demandé, et **seulement alors** le bloc wizard est écrit. `non` = annulé, rien d'écrit
  (parité avec le principe « zéro écrasement »).

## Décisions (10/12)

| Point | Décision |
|---|---|
| **Pagination** | `clear` **uniquement si sortie = terminal** (`[Console]::IsOutputRedirected` PS / `[ -t 1 ]` bash) ; sinon un **bandeau** est ré-imprimé (les logs restent lisibles, les tests pipés passent). |
| **Bouton de fin d'étape** | `Entrée = continuer` (les défauts déjà posés s'appliquent), `A = tout revoir`. |
| **1/3 racines** | Bloc `Déjà retenu (…)` : chaque ligne `Dn) <chemin> [retirer : Dn]` ; `Dn` retire une racine déjà retenue ; `T` (et `0`) = tout retirer. Les candidats **excluent** les déjà retenus. |
| **3/3 connexions** | Ligne `Déjà retenu : OpenProject (https://…) - …` sous l'en-tête du 3/3 (au lieu de « Connexions déjà retenues » en tête). |
| **Tête (bandeau SETUP)** | Garde seulement `Config : … (+ déjà configurée le …)` ; les listes de racines/connexions **quittent** la tête. |
| **Submit** | `Récap de la config (Entrée = valider, N = annuler sans écrire)` → `Récap de la config qui va être écrite dans : <fichier>` → GO. Le bloc de **persistance est déplacé APRÈS le GO** ; le bloc « Setup terminé » de fin ne garde que `Config` + `Secrets` + le menu natif (pas de 2ᵉ récap). |
| **Parité PS/bash** | Identique : `Page-H`/`page_h`, `Step-Next`/`step_next`, `Set-Submit`/`set_submit`. PS = **ASCII pur** (0 octet non-ASCII vérifié). |
| **Bogue réparé en route** | `Set-Submit` PS : `Entrée` (vide) était traité comme **annuler** (logique inversée) ; corrigé = seul `n`/`non` annule (parité bash). |

## Critères d'acceptation

- [x] Écran ≤ ~10 lignes par étape ; `clear` en TTY, bandeau en pipe/log (les 2 moteurs).
- [x] Config reprise : racines sous le 1/3, connexions sous le 3/3 ; tête = `Config` + date seulement.
- [x] Un déjà-retenu **n'apparaît plus** dans les candidats ; il est listé `Dn)` et retirable.
- [x] `Dn` retire une racine, `T`/`0` = tout retirer (avertissement « la config passera à aucune »).
- [x] Fin d'étape : `Entrée = continuer, A = tout revoir`.
- [x] Submit : récap complet affiché, GO demandé, **écriture seulement après** ; `non` = rien d'écrit.
- [x] Moteur PS : ASCII pur (0 octet non-ASCII) + Parser OK.
- [x] Moteur bash : `bash -n` OK + LF.
- [x] Tests pipés : PS (D1, V, submit ok ; T, annuler) + bash (D2, annuler ; D2, submit ok) — config écrite / non écrite selon le GO.
- [ ] **Validation terrain en TTY réel** (le `clear` ne se teste qu'en terminal) avant passage en `fait`.

## Notes de test (10/12)

- Temp `wiztest2` (bash) + `wiztest3` (PS) : seed `.openkizuna.config` avec 3 racines dont le
  **parent du kit** → le parent **ne figure plus** parmi les candidats (il est `Dn)`). `Dn`
  retire bien ; `T` vide la sélection ; `annuler` au submit laisse la config **intacte** ;
  `submit` réécrit le bloc wizard (racines filtrées). Vraie config du kit non touchée.

## Liens

- `install.ps1` · `install.sh` (les 2 moteurs du wizard) · `docs/install.md` §5 (flux du wizard)
- WP-0097 (reprise des racines à la relance) · WP-0099 (reprise des connexions) — ce WP
  **réorganise l'affichage** de ces reprises sous leurs étapes, sans changer leur sémantique.
