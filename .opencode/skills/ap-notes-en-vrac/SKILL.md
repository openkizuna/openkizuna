---
name: "ap-notes-en-vrac — Backlog de notes : dispatch, classement, routage"
description: "Traite le backlog « notes en vrac » (_openkizuna/backlog/notes en vrac/) : dispatcher le journal quotidien en notes individuelles, classer (registres categorie/statut/tag), faire évoluer le cycle de vie et router note → WP. À utiliser quand l'utilisateur demande de traiter / dispatcher / trier les « notes en vrac », une note du jour, ou une note individuelle du dossier."
---

# ap-notes-en-vrac — le backlog de notes en vrac

> **Skill comportemental du kit** (pas un skill de document de méthode — hors générateur
> `tools/gen_skills.py`, comme `ap-convergence-perso`).
> **Source de vérité** : `_openkizuna/backlog/notes en vrac/README.md` (les 3 types, le flux,
> les règles) + les registres du dossier — `categorie.md` · `statut.md` · `tag.md`.
> Le skill **réfère** aux registres, il ne les duplique pas : un changement de registre
> se fait dans le registre.

## Le but (verbatim 01/12)

**Facile à vider la tête** + **isoler les fils de pensée.** L'unité de base est
**la note** (un fil de pensée), pas le jour.

## Les 3 types de notes (règle du README du dossier)

| # | Type | C'est quoi | Nom de fichier |
|---|---|---|---|
| 1° | **Journal quotidien** (intake) | facile à créer : 1 par jour, plusieurs points séparés par `----` — **chaque `----` = un prompt différent** ; le contenu **doit être dispatché** | `AAAA-MM-JJ.md` |
| 2° | **Note individuelle** | « propre », **1 note = 1 prompt** (1 fil) — le résultat du dispatch ; frontmatter `note · categorie · statut · tags · wp · source · date · mis_a_jour` | `AAAA-MM-JJ--N-NNN--statut--slug.md` |
| 3° | **Note à l'arrache** (vrac) | aurait pu aller dans le journal, faite à l'arrache — même vie (dispatchée en 2°), origine plus crue `[À confirmer : le support]` | — |

## Protocole de traitement (quand l'utilisateur dit « traite les notes »)

### 0. Périmètre de la passe (règle 02/12, N-019)

Avant de dispatcher, l'IA détermine **ce qu'elle lit** :

1. **Bas de note** : vérifier **dans le bas** des journaux si l'humain a ajouté des
   points **après** une passe — le dispatch est **incrémental** (zéro écrasement :
   ce qui a été ajouté entre deux passes est capté, jamais ignoré).
2. **Les 3 notes les plus récentes** : à chaque passe, re-vérifier les 3 journaux
   `AAAA-MM-JJ.md` les plus récents.
3. **Toutes les notes, 1× par 15 jours** : re-vérification **périodique** complète.
   La date de la dernière re-vérification complète est tracée dans le frontmatter du
   README du dossier (`rev_15j:`) — si > 15 jours, la passe couvre **tous** les
   journaux. `[À confirmer]` : passage en **automation** (job récurrent) à trancher —
   en attendant, l'IA compare la date au moment de la passe.

### 0b. Verrou de traitement `.lock` (règle 02/12 — multi-thread)

Les notes peuvent être traitées **en parallèle dans d'autres threads/sessions**. Si une
note est **traitée par l'IA**, un **fichier compagnon `<nom de la note>.md.lock`**
(voisin de la note, **gitignoré**) est **créé au début du traitement** et **retiré en fin
de traitement** (le cas échéant). Contenu : l'**identification de la session opencode**
(sessionID) + **horodatage de début** + motif court (ex. « dispatch »).

- **1 seul lock par note** : un second traitement qui démarre **écrase le contenu** du
  lock — c'est le **signal d'un doublon** (le signaler à l'utilisateur, ne pas traiter).
- **Avant de traiter** : un `*.lock` présent = la note est **en cours de traitement par
  une autre session** → **ne pas traiter** (ou demander confirmation après signalement).
- **Lock orphelin** (session d'origine inconnue / inactive) : **signaler**, l'utilisateur
  tranche (retirer ou laisser) — l'IA ne supprime pas un lock qui n'est pas le sien.

### 1. Dispatch (journal → notes individuelles)

Pour chaque journal `AAAA-MM-JJ.md` du dossier qui contient des points **non encore
dispatchés** (contenu entre `----`, pas encore couvert par la table de liens) :

1. **Découper** sur `----` (1 marqueur = 1 prompt) ; **ne jamais écraser** le journal.
2. Pour chaque point : créer `AAAA-MM-JJ--N-NNN--statut--slug.md` dans le **même dossier**
   (doubles tirets — le statut au dispatch = `nouvelle`) ;
   - `N-NNN` = numéro de note **global** (chercher le **max des `N-NNN`** existants dans
     le dossier — jamais réutilisé ; le segment `NN` local-au-jour n'est **plus** dans le
     nom, règle 08/12 / N-035 — la séquence du jour reste dans `source:`) ;
   - `statut` dans le nom = **translittéré** (sans accents — `nouvelle` / `classee` /
     `en-cours` / `traitee` / `ecart`, N-027 P3) ;
   - `slug` = titre court minuscules-traits ;
   - **frontmatter** : `note: N-NNN`, `categorie:` (voir 2), `statut: nouvelle`,
     `tags: []`, `wp: ""`, `source: notes en vrac AAAA-MM-JJ (point N)`, `date:`
     (jour d'origine), `mis_a_jour:` (aujourd'hui).
   - **corps** : `## Contenu` = le texte du point **verbatim** (zone « Contenu », jamais
     réécrite) + `## Notes IA (JJ/MM)` = l'analyse (section séparée — voir marquage
     des origines).
3. **Lien retour** : dans le journal, la table `| # | Point | Note |` — 1 ligne par
   note créée (`[N-NNN](./fichier.md)`). Après dispatch, le journal ne porte que la
   **règle + les liens** (traçabilité) — le contenu verbatim vit dans les notes.
4. **Zéro écrasement** : un point déjà dispatché (une ligne existe) n'est pas re-traité.

### 2. Classement (`nouvelle` → `classée`)

Pour chaque note `statut: nouvelle` (ou sans analyse) :

1. **Lire `categorie.md` d'abord** : `categorie:` = **une** valeur du registre.
   L'IA **peut proposer** une nouvelle catégorie = **1 ligne ajoutée au registre,
   marquée `[À confirmer]`** — jamais l'inventer à l'usage.
2. **Analyser** et écrire dans la note, section `## Notes IA (JJ/MM)` :
   - lecture du point (1–3 phrases) ;
   - constats sur l'existant (WPs / notes / décisions concernés) ;
   - **routage proposé** : → nouveau WP à tracer (brouillon) · rattachement à un WP
     existant · `ecart` (hors périmètre, motif) · règle (rattachée, pas un WP) ;
   - les données non validées = **`[À confirmer]`** (jamais inventer).
3. **Frontmatter** : `statut: classée` + `categorie:` confirmé + `wp:` (le WP
   existant proposé) + `mis_a_jour`.

### 3. Décision (humain) — `classée` → `en-cours` / `traitée` / `ecart`

Le cycle est **`nouvelle → classée → (en-cours →) traitée`** (ou `ecart`)
(`statut.md`). **Qui change le tag** :

- l'IA : `nouvelle → classée` (analyse) ;
- **l'humain tranche** : `classée → en-cours` (un WP est tracé / rattaché) ;
- l'IA : `en-cours → traitée` **quand le WP lié est fait** ;
  `classée → traitée` direct si rattachée à un WP déjà fait ;
  `classée → ecart` sur décision (motif).

Quand le WP lié passe `fait` : la note passe `traitée` **+ tag `archive`**
(`tag.md` — condition de lecture : ne se relit que si on parle du passé).

### 4. Lecture des notes (réduction de contexte)

Ordre de lecture de l'IA : `statut` (cycle) → `tags` (conditions de lecture) → le
reste. **Le corps n'est lu que si tout passe.**
- **`tag archive`** : ignorer sauf discussion du passé.
- **`tag log`** : **ne se lit que sur demande exprimée** — une note de log (traçabilité,
  historique d'actions) n'est **pas prise dans le contexte par défaut** (N-018, validé 02/12).
- **pas de tag** : toujours lisible.
- 1 note = 1 catégorie, 1 fil : une note à 2 fils = **2 notes**.

## Nommage & frontmatter (règles du README du dossier)

- **Note individuelle** : `AAAA-MM-JJ--N-NNN--statut--slug.md` (doubles tirets, 4 segments —
  jour d'origine · **clé `N-NNN`** globale stable (le `NN` local-au-jour est sorti du nom,
  N-035) · **statut courant translittéré**, l'IA renomme à chaque transition (N-027) · slug
  minuscules-traits, parité du schéma `WP-NNNN-slug-court.md` du backlog). Les **liens**
  `[N-NNN](…)` des journaux pointent le nom de fichier courant : **l'IA les répare à chaque
  renommage** (N-NNN = la clé stable, N-027 P1).
- **Frontmatter note** : `note · categorie · statut · tags · wp · source · date ·
  mis_a_jour` — il doit suffire à trier **sans lire le corps**.
- **Frontmatter registre** : « comme toujours » (`type: registre-ia` + `projet:` +
  `mis_a_jour:`) ; 1 registre = 1 tableau de valeurs + explications.

## Automation vs IA (règle N-002)

Ce qui est **déterministe** (découpe des points, création du fichier, frontmatter,
lien retour, compteurs, `NN`/`N-NNN`) = **commande native** (`kizuna.win.ps1`/`.sh` —
le skill documente le protocole, le moteur fait le mécanique). Ce qui demande du
**jugement** (catégorisation, analyse, pertinence du routage WP, proposition de
catégorie) = **l'IA**. Si le moteur n'a pas encore la commande : l'IA fait le
mécanique **à la main**, en respectant le protocole (c'est le cas aujourd'hui).

## Dialoguer sur une note — 4 zones (règle 02/12, N-020, concrétise N-013)

Une note individuelle a **4 zones** :

| Zone | Qui écrit | Règle |
|---|---|---|
| **Titre** | humain (à la création) + IA (ajustement proposé) | 1 fil de pensée |
| **Frontmatter** | les deux | le frontmatter **tranche** : ce qu'il dit fait foi pour le tri |
| **Corps** | les deux | `## Contenu` = verbatim de l'humain, **jamais réécrit** ; les sections IA (`## Notes IA (JJ/MM)`, `## Traitement (IA — JJ/MM)`) |
| **Commentaires** | **humain = bas / append** · **IA = au-dessus / améliore** | le **dialogue** sur la note : l'humain **ajoute des blocs en bas** (append, jamais réécrit) ; l'IA **répond en améliorant au-dessus** (amendements, analyses, réponses aux blocs — jamais en écrasant un bloc humain) |

**Marquage des origines** : **deux marqueurs** (règle 08/12, N-038) —
- **Le marqueur premier = le fence** : le contenu **écrit par le LLM** dans une note est
  entouré d'un **bloc code** dont l'étiquette indique **l'origine**, pas un langage :
  ```` ```llm ```` … ```` ``` ```` (étiquette enrichie possible : ```llm:modèle``` /
  ```llm:modèle#level```). Le **reste** de la note (sans fence) = **l'humain**.
- **Le marqueur secondaire = la position + la section** (en compat) : l'origine **humaine**
  verbatim = `## Contenu` + la zone commentaires (bas) ; l'origine **IA** = les sections
  datées `## Notes IA (JJ/MM)` / `## Traitement (IA — JJ/MM)` (au-dessus). `## Commentaires`
  = la 4ᵉ zone, **terminale** (tout ce qui se passe après vit ici).
- **Séparateur de points** dans le **journal quotidien** (N-038) : **3 traits minimum**
  (`---` et plus : `----`, `------` …) — on ne compte pas les traits, **3 = le minimum**.

**Délimiteur de la zone 4** (règle 07/12, N-028) : un bloc = **1 décision**, séparé par
**`-----`** ; l'humain **append** en bas, l'IA répond **au-dessus** (jamais d'écrasement
d'un bloc humain). **Pré-remplissage IA** : à chaque note **classée**, l'IA crée
`## Commentaires` avec un **premier bloc pré-rempli** listant les **points ouverts du
corps** (chaque `[À trancher]` / `[À confirmer]` / `[À vérifier]` + le **routage
proposé**) — **1 bloc par point** : en-tête `**P# — [réf] — question courte**` + la
position IA éventuelle, séparés par **`-----`**, + un dernier bloc
`**Annotation / autre**`. Les **décisions humaines** s'appendent ensuite (1 bloc = 1
décision, en-tête `**Tranchage humain — JJ/MM — P#**` qui cite la **réf du point**
pré-rempli) — la **réf `P#`** est le lien bloc-decision ↔ point-du-corps. **Réponse
humaine dans un point pré-rempli `P#` : la ligne démarre par `==>`** (même ligne ou
ligne suivante) — c'est le **marqueur d'origine** dans la zone 4 (le dossier n'étant
pas versionné, l'origine se lit sur les conventions : sections **datées** pour l'IA,
`==>` pour l'humain) ; **l'IA n'utilise jamais `==>`** (elle répond au-dessus, dans un
bloc daté). À la passe de traitement, l'IA lit les réponses `==>` et **répond
au-dessus** (amendement daté par P#).

## Limites

- **Jamais d'écrasement** : journal = append + liens ; notes = frontmatter + sections,
  le verbatim « Contenu » est intouchable.
- **Jamais de suppression** : une note traitée reste (tag `archive`) ; une note écartée
  reste (traçabilité).
- **Jamais inventer** : catégorie / tag / statut / WP = registre ou `[À confirmer]`.
- **1 transition = 1 mise à jour du frontmatter** (`statut` + `mis_a_jour`) **+ du nom
  de fichier** (le segment `statut` du nom, translittéré) — le corps n'est pas réécrit.
