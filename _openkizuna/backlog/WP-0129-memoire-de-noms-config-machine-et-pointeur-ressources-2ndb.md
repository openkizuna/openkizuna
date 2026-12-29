---
wp_id: WP-0129
titre: "La mémoire personnelle (config machine, hors repo) : vocabulaire + base de connaissances communs à toutes les activités + familles de projets — la config pose la question « avez-vous une mémoire personnelle, ou voulez-vous la construire ici ? »"
type: livrable
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 22/12/2026 (dictées — réflexion générale OpenKizuna, née d'un projet externe, sans nom dans ce repo) — v1 verbatim : « il pourrait être utile d'avoir au niveau de la configuration OpenKizuna. Donc cet endroit local, unique et centralisé pour mon instance, et qui n'est pas dans le repo d'OpenKizuna. Une mémoire de tous les noms, un peu comme le même principe que le répertoire ressources de mon second cerveau. ou pouvoir dire à ma configuration locale où se trouve le répertoire des ressources de mon second cerveau. » — v2 verbatim : « dans la configuration de OpenKizuna, à un moment on doit dire Avez-vous une mémoire personnelle, ou voulez-vous la construire ici ? Et puis on explique que cette mémoire sert à garder des éléments qui pourraient être communs à toutes les activités. Comme un vocabulaire. ou une base de connaissances partagé pour l'ensemble des projets. Il peut d'ailleurs y avoir des familles de projets. selon que les projets évoqués soient complètement indépendants les uns des autres, par groupe. » — v3 verbatim : « On peut dans cette partie expliquer à l'utilisateur le concept de second cerveau et en gros lui proposer d'avoir un second cerveau d'instance. »"
créé: 2026-12-22
mis_a_jour: "2026-12-22 (v3 : la **pédagogie de la question** — la config explique le concept de second cerveau à l'utilisateur et lui propose un **second cerveau d'instance** (la branche « construire ici » est un second cerveau pour cette instance, pas « un fichier de noms ») ; v2 : le périmètre s'élargit — la mémoire de noms devient la **mémoire personnelle** (vocabulaire + base de connaissances communs à toutes les activités) + la **question posée par la config** (mémoire existante à pointer / mémoire à construire ici) + les **familles de projets** (indépendants / groupés) ; v1 tracé sur verbatim dictée)"
---

# WP-0129 — La mémoire personnelle (config machine) + familles de projets

## Objectif

L'auxiliaire doit **connaître** (vocabulaire, noms, éléments de connaissance) et **savoir
où c'est commun** : la mémoire **personnelle** = les éléments **communs à toutes les
activités** (vocabulaire, base de connaissances partagée pour l'ensemble des projets),
et les **familles de projets** (des projets peuvent être **complètement indépendants**
les uns des autres, ou **groupés** par famille). Deux lieux, une règle : **la couche
machine** (jamais dans le repo partagé).

Déclencheur (22/12) : un nom de sponsor dicté 3 fois de travers (Meeks/Mix/Mex) —
corrigé dans le vocabulaire **Hex** (outil de dictée, machine), mais la mémoire **kit**
(l'auxiliaire qui corrige les artefacts) manquait.

## 1. La question de la config (v2 — cœur du WP)

La configuration (wizard `configure`) **pose la question** au moment venu (verbatim
22/12) :

> **Avez-vous une mémoire personnelle, ou voulez-vous la construire ici ?**

Deux réponses, deux branches :

| Réponse                                                                  | Ce que fait la config                                                          | Clé               |
| ---                                                                      | ---                                                                            | ---               |
| **J'en ai une** (ex. le second cerveau — `05 Ressources/`, `Personnes/`) | elle **pointe** (chemin) — lecture seule, sur demande (pattern `espace_perso`) | `ressources_2ndb` |
| **Je la construis ici**                                                  | elle **crée** le fichier de mémoire machine à côté de la config (gitignoré)    | `memoire`         |

Les deux coexistent (la pointeuse + la construite — le pointeur vers le vault est une
mémoire **existante**, le fichier local en est une **construite** ; le tranchement
d'agrégation est à l'implémentation).

**La pédagogie de la question (v3)** : la config **n'interroge pas, elle explique** —
dans cette partie, **le concept de second cerveau** est posé pour l'utilisateur
(pédagogie « le pourquoi avant le comment » — pattern WP-0100) : un second cerveau =
**l'espace de connaissance personnelle** où les éléments durent (noms, vocabulaire,
savoirs partagés) et qui sert à **toutes les activités**, au lieu de re-déclarer à
chaque projet. Et la proposition qui en découle (verbatim 22/12) : **un second cerveau
d'instance** — la branche « voulez-vous la construire ici ? » **n'est pas « un fichier
de noms »**, c'est **un second cerveau pour cette instance** (la couche machine de
l'auxiliaire) : petit, local, gitignoré, mais le **même concept** que le second cerveau
réel de l'utilisateur — et c'est **la même porte** que le pointeur (branche 1) : soit
l'utilisateur a déjà un second cerveau (il le pointe), soit il s'en construit un
d'instance.

## 2. Ce que porte la mémoire (v2 — au-delà des noms)

« Sert à garder des éléments qui pourraient être communs à **toutes les activités**.
Comme un **vocabulaire**, ou une **base de connaissances partagée** pour l'ensemble des
projets » :

- **Le vocabulaire** : noms canoniques + variants entendus (personnes, produits,
  projets, acronymes — pattern du vocabulaire Hex : terme + `sounds-like` + source).
- **La base de connaissances partagée** : les éléments communs à toutes les activités
  (ex. « Denodo = la source de toutes les données du SI », les rôles récurrents, les
  conventions d'orthographe de la personne) — `[À trancher : le format des entrées
  (noms seulement / entrées de connaissance libres) + la taille cible]`.
- **Règle d'écriture** : un élément **validé par l'utilisateur** → inscription
  (avec sa `source`) — **jamais d'invention** (règle d'or AGENT-projet) ; un élément
  suspect = question, pas inscription.

## 3. Les familles de projets (v2)

« Il peut d'ailleurs y avoir des familles de projets, selon que les projets évoqués
soient **complètement indépendants** les uns des autres, **par groupe** » :

- **Aucun projet n'est lié** = l'état actuel (1 projet = 1 folder, indépendant).
- **Une famille** = un groupe de projets qui **partagent un contexte** (même
  organisation, même domaine, même sponsor) — la mémoire **s'organise en couches** :
  **globale** (toutes les activités) → **famille** (le groupe) → **projet** (le
  dossier kit) ; un élément de la couche famille est visible de tous les projets de la
  famille, pas des autres.
- **L'affiliation** d'un projet à une famille = 1 attribut (frontmatter du projet /
  portefeuille) — `[À trancher : l'attribut vit dans`projet.md`(`famille: <nom>`)
  ou dans le portefeuille (WP-0029 attributs) — les deux existent déjà, à arbitrer]`.

## 4. Le protocole de correction (côté auxiliaire)

1. **Repérer** : un nom/donc d'une dictée/échange ne correspond à aucun élément connu.
2. **Croiser** : (a) la mémoire machine (couche projet → famille → globale) → (b) le
   pointeur vers la mémoire existante (sur demande, lecture seule) → (c) sinon
   **question** (c'est l'éducation : « quelle est l'orthographe exacte ? »).
3. **Proposer** : correction avec `[À confirmer]` + `source` dans l'artefact.
4. **Consolider** : validé → mémoire (à la couche adéquate : globale / famille /
   projet) ; si l'élément vit déjà dans la mémoire pointée, **pointer** (pas recopier).

## Critères de réalisation

- [ ] **La question de la config** : le wizard `configure` **explique le concept de
      second cerveau** (pédagogie v3) et pose « Avez-vous une mémoire personnelle, ou
      voulez-vous la construire ici ? » en proposant **un second cerveau d'instance**
      (panneau « configuration » — WP-0101) ; les 2 branches (pointeur / construction)
      + les 2 clés (`memoire`, `ressources_2ndb`) documentées (`docs/install.md`).
- [ ] **Le format de la mémoire** tranché (noms / base de connaissances ; couches
      globale/famille/projet) + le 1ᵉʳ fichier seed (déclencheur : le vocabulaire déjà
      corrigé dans Hex 22/12).
- [ ] **Les familles de projets** : l'attribut tranché (frontmatter projet vs
      portefeuille) + la couverture au `statut`/`menu` (la famille du projet courant,
      quand connue).
- [ ] **Le protocole** écrit (`AGENT-projet.md` §3.2 — un sous-point « les noms et la
      mémoire ») + la règle « jamais d'invention, toujours question ».
- [ ] **Lecture seule** du pointeur (règle identique à `espace_perso`) — aucune
      nouvelle surface de scan automatique.
- [ ] **Parité PS/bash** + recette : un nom dicté faux → question → validation →
      mémoire → la 2ᵉ fois, la correction est automatique.

## Notes

- **v1 → v3** : v1 = mémoire de **noms** (2 options posées par l'utilisateur, tracées
  complémentaires) ; **v2 22/12** : le périmètre s'élargit à la **mémoire personnelle**
  (vocabulaire + base de connaissances) + la **question posée par la config** + les
  **familles de projets** (2ᵉ verbatim dicté 22/12) ; **v3 22/12** : la **pédagogie** —
  la config explique le concept de second cerveau et propose un **second cerveau
  d'instance** (3ᵉ verbatim dicté 22/12).
- **Affinités** : **WP-0028** (scope multi-niveaux pf/pgm — les familles = un niveau) ·
  **WP-0029** (attributs du portefeuille — l'affiliation famille) · **WP-0035** (fil
  pédagogique des abréviations : registre d'assimilation — même famille de mémoire) ·
  **WP-0049** (journal des échanges : les réponses différées livrent des éléments de
  mémoire) · `espace_perso` / `ap-convergence-perso` (le pattern pointeur lecture
  seule) · **WP-0017** (config machine : le lieu des clés) · **WP-0034** (rôles +
  `roles.md` — la mémoire alimente la disambiguation).
- **Zéro trace entreprise dans le repo** : mémoire + config = machine (gitignorées) ;
  le repo public garde **la mécanique** (les clés + le protocole), jamais le contenu.
