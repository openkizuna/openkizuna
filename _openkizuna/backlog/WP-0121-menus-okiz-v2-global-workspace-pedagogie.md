---
wp_id: WP-0121
titre: "Les menus okiz v2 — le menu global (6 entrées) + le menu workspace (7 entrées) : pagination 1 écran + boucle complète + pédagogie par défaut (mode_assistance)"
statut: a-faire
priorite: haute
type: livrable
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 15/12/2026 — note quotidienne 15/12 (§Passer à l'action : le menu global 6 entrées + « je change de répertoire et je relance une session… je le lance et là j'ai un nouveau menu. Je suis vraiment dans l'utilisation du quotidien, l'objectif premier de tout ce projet » + le menu workspace 7 entrées + « mon feeling je dirais le 2nd [dans _openkizuna] pour moins polluer » + « il doit pouvoir différencier le lancement depuis un workspace ou depuis l'emplacement d'okiz ») + décisions 15/12 (D6, D7, D8)"
créé: 2026-12-15
mis_a_jour: "2026-12-15"
---

# WP-0121 — Les menus okiz v2 : global + workspace (le quotidien)

## Objectif

Les 2 menus de **l'utilisation du quotidien** (note 15/12 verbatim : « Je suis vraiment dans
l'utilisation du quotidien, **l'objectif premier de tout ce projet** ») — **boucle complète**
(D7 : `clear → état → menu → choix → explication → action → résultat → retour menu`) +
**pédagogie par défaut** (D6 : le panneau d'explication avant chaque action, désactivable par
`mode_assistance`) + **1 écran à la fois** (D7 pagination).

## Le menu GLOBAL (lancé depuis l'installation d'okiz)

| # | Entrée | Délégation (état 15/12) |
|---|---|---|
| 1 | Démarrer une session « chat » avec le harness pour faire la suite avec de l'IA | `commence` (existant — handoff opencode) |
| 2 | Aller travailler dans un workspace — **liste des workspaces assistés** | la liste des workspaces (dérivée de `scan`/`liste` — WP-0012/0047) |
| 3 | Générer un **rapport de statut de tous les workspaces** | `statut` sur l'ensemble (WP-0073 le lecteur d'état partagé) |
| 4 | **Préparer les discussions du jour** (tous workspaces confondus) | **WP-0080** (a-faire) — à câbler à sa livraison |
| 5 | **Préparer les tâches du jour** | le module tâches (`plugin-superproductivity` — la vision 14/12 : « la base pour mémoriser chacune des tâches sous forme d'un fichier Markdown ») `[À trancher : le point d'entrée exact]` |
| 6 | **Voir l'état des tâches de fond** | les jobs `automation` (opencode) / les watchers (`journal-watch`) — `[À inventurier : ce qui existe]` |

## Le menu WORKSPACE (lancé depuis un workspace)

| # | Entrée | Délégation (état 15/12) |
|---|---|---|
| 1 | Démarrer une session « chat » avec le harness | `commence` (existant) |
| 2 | Générer un rapport de statut **du workspace** | `statut` (existant) |
| 3 | Préparer les discussions du jour | WP-0080 |
| 4 | Préparer les tâches du jour | module tâches |
| 5 | **Lancer une session pour une tâche** | `[À concevoir : 1 tâche = 1 session ciblée — le pont avec le module tâches]` |
| 6 | Voir l'état des tâches de fond | idem global #6 |
| 7 | … (ouvert — la note laisse le menu extensible) | — |

## Les critères de réalisation

- [ ] **La détection de contexte** par le launcher (note 15/12 verbatim : « quand je le lance
      il doit pouvoir différencier le lancement **depuis un workspace** ou **depuis
      l'emplacement d'okiz**… et c'est encore plus tordu dans okiz lui-même qui est les 2 en
      même temps ») : la présence de `_openkizuna/registry/` (= workspace) vs la racine du kit
      (les 2 en même temps = **les 2 menus proposés**, le launcher affiche les 2 blocs).
- [ ] **Le menu workspace vit dans `_openkizuna/`** (note 15/12 : « mon feeling je dirais le
      2nd pour moins polluer » — validé 15/12) ; le raccourci `okiz` est **dans le PATH**
      (l'utilisateur « okiz ajouté dans le path » — verbatim) : lancer `okiz` depuis un
      workspace = le menu workspace ; depuis l'install = le menu global.
- [ ] **La boucle complète D7** dans les 2 menus : après chaque action → re-clear +
      **re-affichage de l'état** + retour menu (le feedback bootstrap 15/12 point 1 s'applique
      au quotidien aussi).
- [ ] **La pédagogie par défaut D6** : le panneau d'explication (contexte + objectif + ce qui
      sera demandé + ce qui va se passer) **avant chaque action** ; `mode_assistance` de la
      config (défaut ON) pour le désactiver.
- [ ] **1 écran à la fois** (pagination) ; les entrées « à venir » sont **visibles avec leur
      état** (« à câbler — WP-0080 ») : le menu est stable, le contenu grandit.
- [ ] **Le vocabulaire** (D1/D8) : « workspace », « openkizuna », « harness : opencode » —
      plus « assistant »/« projet » dans l'affichage.
- [ ] **Parité PS + bash** ; recette : les 2 menus, 1 action avec pédagogie ON + 1 avec
      `mode_assistance: off`, boucle complète respectée.

## Notes

- **Les entrées du quotidien = des délégations** (règle 08/12 : le portail ne réimplémente
  rien) : le menu est le **réorganisateur** des commandes existantes (`commence` · `statut` ·
  `liste`/`scan` · WP-0080 · module tâches) — le menu ne fait pas, il **route + explique**.
- **Dépend** : l'entrée `okiz` (WP-0117) + la config `mode_assistance` (WP-0120) ;
  intersecte : **WP-0039** (`kizuna menu` v1 — le menu « au vu de l'état » est **affiné** par
  ce WP : le menu v1 devient la base de la liste des entrées ; à trancher si WP-0039 est
  supplanté ou absorbé — **l'audit de dépréciation WP-0122 tranchera**) · **WP-0080**
  (préparation réunion = l'entrée « discussions du jour ») · **WP-0100** (la prise en main —
  le quotidien EST le temps 2) · **WP-0118** (même contrat de boucle).
