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
source: "session du 22/12/2026 (réflexion générale OpenKizuna, née du test du menu dans un projet de test externe — sans nom dans ce repo, instruction porteur 22/12) — verbatim : « Quand je suis dans un projet je suis là pour le projet. Ca pourrait être rappelé ici : Annonce de session : devant le nom rappeller les éléments de la fiche projet en une ligne : Nom - phase - Méthode - Répertoire. pas besoin de la ligne vide dans le tableau. » + « Mode ABC ca ne parle pas aux gens. Il [doit] poser la question sur ce que l'utilisateur veut faire et lui proposer selon le statut » (5 intentions verbatim ci-dessous) + « il y a tellement de possibilités pour l'auxiliaire. Qu'il ne devrait pas y avoir amené trop. Strict. Un simple statut. doit laisser l'utilisateur faire sa demande. Le menu lui va venir plus de skills. Donc on va devoir mettre en place, pour tout OpenKizuna, un skill de soutien, de conseil pour choisir la bonne méthode ou la bonne activité à faire en l'état. Mais toujours en laissant comprendre à l'utilisateur que l'on fait d'abord ce que lui a en tête. » + « Cela a toute mon hésitation, et j'ai envie de dire il faut que le menu y soit très cadrant pour fixer. Le cadre de l'activité est très souple. pour ce qu'on va faire, c'est-à-dire cadrer si on est bien en train de travailler sur le projet cible, et d'ailleurs ça doit être le comportement par défaut, ou si on veut faire quelque chose d'un côté, comme configurer OpenKizuna ou comment faire de l'entretien ou des trucs comme ça. » (tranché 22/12 — le menu = le cadrage par défaut, pas une liste de propositions)"
créé: 2026-12-22
mis_a_jour: "2026-12-22 (tracé sur verbatim — feedback du test terrain de WP-0039/N-047 ; **v2 22/12** : la réflexion est plus large que le menu — les 3 surfaces strictes + le skill de conseil ; **v3 22/12** : tranché — le menu = « très cadrant, pour fixer », le **comportement PAR DÉFAUT = le projet cible** (« on travaille bien sur la cible ? ») + les entrées « à côté » = les skills (configurer OpenKizuna, faire un entretien, …) ; le conseil = une entrée « à côté », le menu n'est PAS remplacé par le conseil ; **v4 22/12** : **versionné `beta-v1`** (le porteur compare les versions pendant la bêta) + la section **Entrées fixes = la mémoire des habitudes** (WP-0129) + le nom d'affichage (openkizuna vs okiz) = [À confirmer], pas d'invention ; **traces du projet de test purgées 22/12** : repo public = aucune référence au projet de test)"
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

## 2. Le menu — « très cadrant, pour fixer » (tranché 22/12)

« Mode ABC ça ne parle pas aux gens » : les **modes A/B/C disparaissent de
l'affichage** (la mécanique interne du protocole reste — seul le langage change).

**Le menu est TRÈS CADRANT, pour fixer** (verbatim 22/12 : « il faut que le menu y
soit très cadrant pour fixer ») : il ne **propose** pas une liste d'actions, il
**pince le cadre** de ce que l'on fait. **Le cadre de l'activité est souple** — le
menu ne fige rien, mais il **pose le cadre** :

- **Le comportement PAR DÉFAUT = le projet cible** : le menu s'ouvre sur **le
  cadrage — « on est bien en train de travailler sur le projet cible ? »** : le
  projet (la ligne d'annonce §1 : Nom — phase — Méthode — Répertoire), la phase
  courante, le gate, et **la prochaine action du projet** (le prochain artefact dû —
  le gate reste la règle : rien de la phase suivante tant que le gate n'est pas
  vert). C'est ce que l'on fait **d'abord** : celui qui ouvre le menu est **posé sur
  la cible**, pas devant une liste.
- **Les entrées « à côté »** (le cadre est souple : on peut en sortir) : ce que
  l'on veut faire **d'un côté** — **configurer OpenKizuna**, **faire un entretien**
  (remplir un document par l'entretien du template), … — ce sont **les skills**
  (1 skill = 1 activité soutenue ; le menu **grandit avec les skills**, il
  **route** et ne réimplimente rien — règle du portail, 08/12).
- **Le conseil** (§3) est **une entrée « à côté »** (quand l'utilisateur hésite),
  **pas** le remplacement du menu : le menu reste la surface du **cadrage**.

Les intentions **verbatim** du 22/12 (le mapping = le fil de réalisation de ce WP) :

| # | Intention (verbatim) | Surface visée [mapping à trancher] |
|---|---|---|
| — | **Le défaut : on est bien en train de travailler sur le projet cible ?** | **le cadrage** (défaut du menu — la ligne d'annonce §1 + la prochaine action du projet) |
| 1 | Compléter les documents recommandés de l'activité | = **le défaut lui-même** (le prochain artefact dû ; les `ap-pm2-XX` — 22 skills PM² — le remplissent) |
| 2 | Ajouter des éléments de travail (déclarer des objectifs, tâches, …) | « à côté » — le module tâches (WP-0096/SP) + le backlog kit |
| 3 | Configurer les préférences de l'auxiliaire | « à côté » — `configure` (existant) |
| — | Faire un entretien (« comment faire de l'entretien ») | « à côté » — l'entretien du template = la mécanique de remplissage (la skill par artefact) |
| 4 | Faire un audit | « à côté » — **n'existe pas** : à tracer (candidat skill + WP dédié) |
| 5 | Préparer une session avec des participants | « à côté » — **WP-0080** (préparation réunion — a-faire) |
| — | Choisir la bonne méthode / la bonne activité en l'état (quand on hésite) | « à côté » — **le skill de conseil** (§3) |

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
| `menu` | **le cadrage** (« très cadrant, pour fixer ») : défaut = le projet cible + les entrées « à côté » = les skills (le gate filtre) | **tranché 22/12 (v3)** — le v1 « actions à envisager » (WP-0039) est **réorganisé** en cadrage (défaut) + skills (« à côté ») |
| le conseil | « la bonne méthode / la bonne activité en l'état » (quand l'utilisateur hésite) | **nouveau skill** (§3) — **une entrée « à côté »** du menu, pas son remplacement |

  `[À trancher à l'implémentation : la forme exacte du défaut (la ligne d'annonce §1 +
  la prochaine action du projet) + l'ordre des entrées « à côté ».]`

## 5. Versionné `beta-v1` (22/12)

Le porteur (22/12) : **« Face à l'implémentation de V3, mais en gardant cette mention
V3, comme ça on va pouvoir en comparer plusieurs tant qu'on est en OpenKizuna, de type
bêta développement. »**

- **Cette implémentation est versionnée `beta-v1`** : le versionnage porte **le rendu
  des surfaces** (l'annonce + `menu` + `statut`), pas le moteur.
- **La mention dans le rendu** : chaque surface affiche sa version (`menu` : le titre
  du cadre porte `(beta-v1)` ; `statut` : la ligne de source porte `(beta-v1)`) —
  **lisible à l'œil** lors de la comparaison des versions.
- **La constante** : 1 variable `VERSION_MENU` (en tête de `kizuna.win.ps1` +
  `kizuna.sh`, en parité) = `beta-v1` — la prochaine variante (autre forme du
  cadrage, autre ordre des entrées) = `beta-v2`, et c'est le porteur qui **compare**
  les rendus (bêta développement : rien n'est figé tant que le porteur n'a pas tranché
  entre les variantes).
- **Le nom d'affichage (22/12)** : le porteur signale la confusion **openkizuna vs
  okiz** — les **2 noms coexistent** dans le kit (le nom produit tranché 11/12 =
  **openkizuna** ; `okiz` = le raccourci d'entrée, D2 15/12 ; la convention des
  modules du 21/12 parle « okiz »). **Le choix du nom dans l'affichage du menu =
  [À confirmer par le porteur]** — `beta-v1` utilise **openkizuna** (le tranché 11/12)
  et le point ouvert est noté, **pas tranché à la place du porteur**.

## Les critères de réalisation

- [ ] **L'annonce** : 1 ligne `Nom — phase — Méthode — Répertoire` (+ gate) dans le
      rendu agent (`openkizuna-projet.md` / `AGENT-projet.md` §3.3) ; le frontmatter
      `methode:` lu et affiché ; **pas de ligne vide** dans le tableau d'état.
- [ ] **`statut` strict** : `kizuna statut` (PS+sh, parité) = l'état seul — les
      « actions à envisager » **retirées** de cette surface (elles vivent sur la
      surface du menu / du conseil).
- [ ] **Le menu = le cadrage** (« très cadrant, pour fixer ») : le **défaut = le
      projet cible** (« on est bien en train de travailler sur la cible ? » — la ligne
      d'annonce §1 + la prochaine action du projet) ; les entrées **« à côté » = les
      skills** (configurer OpenKizuna, faire un entretien, …) — les intentions verbatim
      couvertes ; plus de « mode B / mode C » dans l'affichage ; le gate continue de
      filtrer.
- [ ] **Le skill de conseil** : créé (nom + périmètre tranchés) — choisit la bonne
      méthode / activité **en l'état**, ouvert par la question, d'abord ce que
      l'utilisateur a en tête ; source = la synthèse des méthodes (pas de 2ᵉ synthèse).
- [ ] **La règle de voix** : « on fait d'abord ce que l'utilisateur a en tête » écrite
      comme règle d'affichage (`AGENT-projet.md` §4 — la voix + le protocole de session).
- [ ] **L'intention « audit »** : tracée (skill + WP dédié) — le menu l'affiche avec
      son état (« à venir »).
- [ ] **Versionné `beta-v1`** : la constante `VERSION_MENU` (PS+sh, parité) + la
      mention `(beta-v1)` dans le rendu `menu` + `statut` (§5).
- [ ] **La mémoire (WP-0129)** : la section **« Entrées fixes »** du menu (habitudes
      apprises, niveaux instance + projet — le WP-0129 porte le cycle d'apprentissage,
      ce WP porte la place dans le rendu).
- [ ] **Recette** : `kizuna statut` (strict) + `kizuna menu` (cadrage + entrées fixes +
      skills) + le skill de conseil, dans un projet (sandbox ou projet de test) et hors
      projet ; parité PS/bash.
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
  l'affichage) · **WP-0129** (la mémoire des habitudes — les demandes récurrentes
  deviennent des entrées fixes du menu : la section « Entrées fixes » de ce WP) ·
  **WP-0039** (le menu v1 — la surface « actions à envisager » d'où ce
  WP naît) · **WP-0121** (menus okiz v2 : boucle + pédagogie + pagination — le
  menu=skills s'y greffe ; à trancher si WP-0039 est absorbé, l'audit WP-0122
  tranchera) · **WP-0080** (l'intention 5) · **WP-0126** (menu contextuel projet vs
  portefeuille) · **WP-0068** (les dossiers de méthodes = la matière du conseil).
- **Règle du gate respectée** : le conseil ne propose que les artefacts de la
  **phase courante** (inchangé depuis v1).
