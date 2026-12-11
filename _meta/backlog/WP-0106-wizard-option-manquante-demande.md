---
wp_id: WP-0106
titre: "Wizard par défaut : une option requise manquante = une question, jamais un refus (ne râle pas, demande)"
statut: en-cours
priorite: haute
type: amelioration
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 09/12/2026 (verbatim) — « je veux que d'office les commandes passent en mode wizard si une option manque, ne rale pas, demande »"
créé: 2026-12-09
mis_a_jour: "2026-12-09 (tracé + implémenté + testé — moteur PS + bash ; critères tous cochés ; reste la validation terrain en TTY réel avant passage en fait)"
---

# WP-0106 — Wizard par défaut : une option requise manquante = une question

## Objectif

Quand une commande native (`new`, `add`, `commence`, `statut`, `remark`) manque une option
**requise**, le moteur ne doit **pas** répondre par un message d'usage ou un refus — il **pose
la question** (wizard), en proposant ce qu'il connaît déjà (racines, projets, dossiers
candidats) et en proposant de **créer** le dossier manquant au lieu d'échouer.

Même chose pour une **commande inconnue** : proposer la liste des actes au lieu de râler + menu.

## Décisions de périmètre (09/12)

| Question | Décision |
|---|---|
| Quelles options sont demandées ? | **Les options REQUISES seulement.** Les options à défaut évident ne se demandent pas : `-doc`, `--force-harness`, `-statut`/`-stop`. |
| Et si personne ne peut répondre (agent, pipe, CI, script) ? | **Aucune question** : on garde le message d'usage (mode déterministe, non bloquant). Détection : stdin non-TTY (`[Console]::IsInputRedirected` / `[ -t 0 ]`). |
| Comment forcer un mode ? | `ASSISTANT_NO_WIZARD=1` = jamais de question · `ASSISTANT_WIZARD=oui` = toujours (tests, démo). |
| Un dossier/racine n'existe pas ? | On ne refuse pas : `1. le créer  2. autre chemin  3. annuler`. |
| La cible existe déjà ? | On ne refuse pas : `1. autre nom  2. add (ajouter l'assistant)  3. annuler`. |
| Un projet est introuvable (`commence` / `statut`) ? | `1. le créer  2. choisir un projet existant  3. annuler`. |
| `remark` sans texte ? | On demande la remarque (lignes jusqu'à une ligne vide). |
| Parité des moteurs | **PS + bash**, mêmes messages, même logique (règle de parité du kit). |

## Critères de réalisation

- [x] Helpers wizard dans `assistant.ps1` (`Test-Wizard`, `Ask-Texte`, `Ask-Obligatoire`, `Ask-Choix`, `Ask-Dossier`, `Ask-Projet`, `Get-Projets`)
- [x] `new` : nom → racine (choix parmi les racines + « autre chemin ») → cible existante (autre nom / add / annuler)
- [x] `add` : dossier (candidats des racines sans assistant + chemin + « créer un projet neuf »)
- [x] `commence` : projet (liste) · introuvable → créer / choisir / annuler · opencode absent → proposer
- [x] `statut` : hors projet → liste puis « voir le détail d'un projet ? »
- [x] `remark` : texte demandé (multiligne) + reste des arguments joints (bug : seul `$args[1]` était lu)
- [x] commande inconnue → questions nommées au lieu de « Commande inconnue » + menu
- [x] `assistant.sh` : parité complète
- [x] menu + en-tête des 2 moteurs : mentionnent le wizard et les 2 variables d'environnement
- [x] `docs/install.md` + `README.fr.md` + `README.en.md` : mention de la règle (1 bloc, tableau des commandes / bloc de démarrage)

## Notes

- Famille : WP-0097 / WP-0098 (wizard racines) — même principe de vocabulaire, mais ici **transversal** :
  la règle s'applique à **toutes** les commandes, pas seulement au wizard de setup.
- Conséquence pour l'agent (WP-0060) : quand l'agent exécute une commande, stdin est redirigé → pas de
  question, le message d'usage reste → l'agent doit poser la question **en langage naturel**. Pas de blocage.
- Proposé en session 08/12 après la question « où est “créer un projet” ? » (constat : `new` n'apparaît
  nulle part dans une session agent) — le wizard est la moitié « utilisateur », la slash-commande
  `/ap-nouveau-projet` l'autre moitié (à tracer séparément).
