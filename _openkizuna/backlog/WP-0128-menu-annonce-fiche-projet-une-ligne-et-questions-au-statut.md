---
wp_id: WP-0128
titre: "La posture de l'auxiliaire — les surfaces strictes (statut = juste l'état, pas de proposition) + le menu = une question + les skills (dont le nouveau skill de conseil : choisir la méthode / l'activité en l'état)"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 22/12/2026 (réflexion générale OpenKizuna, née du test du menu dans un projet de test externe — sans nom dans ce repo, instruction porteur 22/12) — verbatim : « Quand je suis dans un projet je suis là pour le projet. Ca pourrait être rappelé ici : Annonce de session : devant le nom rappeller les éléments de la fiche projet en une ligne : Nom - phase - Méthode - Répertoire. pas besoin de la ligne vide dans le tableau. » + « Mode ABC ca ne parle pas aux gens. Il [doit] poser la question sur ce que l'utilisateur veut faire et lui proposer selon le statut » (5 intentions verbatim ci-dessous) + « il y a tellement de possibilités pour l'auxiliaire. Qu'il ne devrait pas y avoir amené trop. Strict. Un simple statut. doit laisser l'utilisateur faire sa demande. Le menu lui va venir plus de skills. Donc on va devoir mettre en place, pour tout OpenKizuna, un skill de soutien, de conseil pour choisir la bonne méthode ou la bonne activité à faire en l'état. Mais toujours en laissant comprendre à l'utilisateur que l'on fait d'abord ce que lui a en tête. »"
créé: 2026-12-22
mis_a_jour: "2026-12-22 (tracé sur verbatim — feedback du test terrain de WP-0039/N-047 ; **v2 22/12** : la réflexion est plus large que le menu — les 3 surfaces strictes + le skill de conseil ; **traces du projet de test purgées 22/12** : repo public = aucune référence au projet de test)"
---

# WP-0128 — La posture de l'auxiliaire : surfaces strictes, demandes d'abord, le menu par les skills

## Objectif

L'auxiliaire a **trop de possibilités** : il ne doit pas en amener trop au-devant de
l'utilisateur. Trois surfaces, **strictes**, chacune avec un seul rôle :

1. **`statut` = juste l'état** — **strict, aucune proposition** : l'utilisateur fait sa
   demande, l'auxiliaire répond à SA demande. Fin de l'interprétation « actions à
   envisager » dans la surface `statut` (voir §3, le tri des surfaces).
2. **Le menu = une question + les skills** : « ce que tu veux faire ? » — et le menu
   **grandit avec les skills** (1 skill = 1 activité soutenue ; « le menu lui va venir
   plus de skills »).
3. **Le skill de conseil** (nouveau) : **soutien / conseil pour choisir la bonne méthode
   ou la bonne activité à faire en l'état** — pour tout OpenKizuna, pas seulement un
   projet.

Et une **règle de voix** qui traverse les trois : **toujours laisser comprendre à
l'utilisateur que l'on fait d'abord ce qu'il a en tête** (sa demande précède toute
proposition ; le conseil se pose en question, jamais en recommandation imposée —
posture miroir existante, `AGENT-projet.md` §4, qui devient une règle d'affichage).

## 1. L'annonce de session — 1 ligne de la fiche

L'annonce rappelle la fiche projet **en une ligne, devant le nom** (verbatim 22/12) :

```
<nom> — Lancement — PM2 — C:\...\<nom>   (gate : RfP)
```

- Les 4 éléments demandés : **Nom · phase · Méthode · Répertoire** (le champ `methode:`
  du frontmatter est lu et affiché — il ne l'est pas aujourd'hui).
- **Pas de ligne vide** dans le tableau d'état (le détail — artefacts dus, rôles, WPs,
  git — reste **compact**, après la ligne d'annonce).
- Source unique : le frontmatter de `projet.md` (`projet`, `phase`, `methode`,
  `gate_suivant`) — rien de re-établi à la main.
- `[À confirmer : le gate reste-t-il dans la ligne d'annonce ou dans le détail ?]`

## 2. Le menu — la question, puis les skills

« Mode ABC ça ne parle pas aux gens » : les **modes A/B/C disparaissent de
l'affichage** (la mécanique interne du protocole reste — seul le langage change).

- **D'abord, la question** : *ce que tu veux faire ?* — **ensuite, les propositions
  selon le statut** (le gate reste la règle : rien de la phase suivante tant que le
  gate n'est pas vert).
- **Le menu = les skills** : chaque entrée du menu pointe vers **une skill** (une
  activité soutenue) ; la liste **grandit avec les skills** — le menu ne réimplimente
  rien, il **route** (règle du portail, 08/12).
- Les 5 intentions **verbatim** du 22/12 (le mapping skill par skill = le fil de
  réalisation de ce WP) :

| # | Intention (verbatim) | Skill visé [mapping à trancher] |
|---|---|---|
| 1 | Compléter les documents recommandés de l'activité | la skill du prochain artefact dû (les `ap-pm2-XX` existent — 22 skills PM²) |
| 2 | Ajouter des éléments de travail (déclarer des objectifs, tâches, …) | le module tâches (WP-0096/SP) + le backlog kit |
| 3 | Configurer les préférences de l'auxiliaire | `configure` (existant — à transformer en skill si la règle menu=skills s'applique) |
| 4 | Faire un audit | **n'existe pas** — à tracer (candidat skill + WP dédié) |
| 5 | Préparer une session avec des participants | **WP-0080** (préparation réunion — a-faire) |

## 3. Le skill de conseil — « la bonne méthode / la bonne activité en l'état »

Le **nouveau skill** demandé verbatim (22/12) : un **soutien de conseil** pour
**choisir la bonne méthode ou la bonne activité à faire en l'état** — applicable à
**tout OpenKizuna** (pas seulement « dans un projet ») :

- **En l'état** = l'entrée du conseil : la situation (phase, gate, statut de l'activité,
  ce qui est dû) lue de façon déterministe (le statut strict du §4) — le skill
  **conseille**, il ne **décide pas**.
- **Le champ du conseil** : la **méthode** (PM², Scrum, PfM², … — la `synthèse` existe
  déjà : `docs/synthese-methodes.md` + les dossiers de méthodes WP-0068, 13/13) et
  l'**activité** (ce qu'il est raisonnable de faire maintenant, selon le statut).
- **La règle de voix du skill** (la plus importante) : **faire d'abord ce que
  l'utilisateur a en tête** — le skill s'ouvre par la question (ce que tu veux faire),
  le conseil est une **alternative posée en question**, jamais une recommandation
  imposée ; si l'utilisateur a déjà une idée, on la sert (le conseil ne la devance pas).
- `[À trancher : nom + périmètre exact du skill (méthode seulement / méthode + activité /
  aussi le niveau d'outillage) + lien avec la synthèse des méthodes (source unique)]`.

## 4. Le statut — strict (le tri des surfaces)

« Un simple statut doit laisser l'utilisateur faire sa demande » :

- **`statut`** : **l'état seul** — la fiche en 1 ligne (§1) + l'avancement (artefacts
  dus/fait, gate, rôles, WPs, git) + `[À confirmer]` — **zéro « actions à envisager »**,
  zéro raisonnement interprétatif.
- **Le tri des surfaces** (à trancher, c'est le cœur du « strict ») :

| Surface | Rôle | État 22/12 |
|---|---|---|
| `statut` | l'état, strict, **sans proposition** | à assainir (supprimer les actions proposées de la surface `statut`) |
| `menu` | la question + les skills + le conseil (le gate filtre) | v1 existant (WP-0039) — à réorganiser en menu=skills |
| le conseil | « la bonne méthode / la bonne activité en l'état » | **nouveau skill** (§3) |

  `[À confirmer : le `menu` natif actuel (les « actions à envisager ») passe-t-il tel
  quel sur la surface du conseil, ou est-il remplacé par le menu=skills + le skill ?]`

## Les critères de réalisation

- [ ] **L'annonce** : 1 ligne `Nom — phase — Méthode — Répertoire` (+ gate) dans le
      rendu agent (`openkizuna-projet.md` / `AGENT-projet.md` §3.3) ; le frontmatter
      `methode:` lu et affiché ; **pas de ligne vide** dans le tableau d'état.
- [ ] **`statut` strict** : `kizuna statut` (PS+sh, parité) = l'état seul — les
      « actions à envisager » **retirées** de cette surface (elles vivent sur la
      surface du menu / du conseil).
- [ ] **Le menu** : la **question** (« ce que tu veux faire ? ») + les **skills** en
      entrées — les 5 intentions verbatim couvertes ; plus de « mode B / mode C » dans
      l'affichage ; le gate continue de filtrer.
- [ ] **Le skill de conseil** : créé (nom + périmètre tranchés) — choisit la bonne
      méthode / activité **en l'état**, ouvert par la question, d'abord ce que
      l'utilisateur a en tête ; source = la synthèse des méthodes (pas de 2ᵉ synthèse).
- [ ] **La règle de voix** : « on fait d'abord ce que l'utilisateur a en tête » écrite
      comme règle d'affichage (`AGENT-projet.md` §4 — la voix + le protocole de session).
- [ ] **L'intention « audit »** : tracée (skill + WP dédié) — le menu l'affiche avec
      son état (« à venir »).
- [ ] **Recette** : `kizuna statut` (strict) + `kizuna menu` (question + skills) +
      le skill de conseil, dans un projet (sandbox ou projet de test) et hors projet ;
      parité PS/bash.
- [ ] **Docs** : `README.fr.md`/`README.en.md` + `docs/install.md` — les surfaces à
      jour (aucun nom de projet réel dans les exemples).

## Notes

- **Feedback du test terrain 22/12** (WP-0039 « validation terrain » — un projet de test
  externe, **sans nom dans ce repo**) : le contenu du menu était **correct** (le
  raisonnement PM², le gate, le prochain artefact) — c'est la **présentation** qui
  parlait au build, pas à l'utilisateur ; la décision qui en est sortie = ce WP
  (strict + skills + conseil).
- **Décision liée (22/12)** : la **lecture des préférences machine est exclue** du
  scope (la question est posée à l'utilisateur, le contenu des préférences reste une
  mécanique du build) — `registry/decisions.md`.
- **Affinités** : **N-047** (le harness déployé dans un projet, incompréhensible pour
  l'utilisateur — même fil : la séparation des niveaux portefeuille/projet dans
  l'affichage) · **WP-0039** (le menu v1 — la surface « actions à envisager » d'où ce
  WP naît) · **WP-0121** (menus okiz v2 : boucle + pédagogie + pagination — le
  menu=skills s'y greffe ; à trancher si WP-0039 est absorbé, l'audit WP-0122
  tranchera) · **WP-0080** (l'intention 5) · **WP-0126** (menu contextuel projet vs
  portefeuille) · **WP-0068** (les dossiers de méthodes = la matière du conseil).
- **Règle du gate respectée** : le conseil ne propose que les artefacts de la
  **phase courante** (inchangé depuis v1).
