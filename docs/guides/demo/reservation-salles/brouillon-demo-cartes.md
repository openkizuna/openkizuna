# Démo « Portail de réservation de salles » — scénario complet (brouillon v2, 27/11)

> Provenance : discussion Copilot du 27/11 (mécanique des cartes) + échine PM² du 27/11
> (cycle de vie complet, source : échanges de l'utilisateur).
> Ce fichier = la **version 2** du guide « Cas d'usage à expérimenter » : **prompt + contenu**,
> pour faire vivre la démo dans opencode.

**Ce que la démo démontre** : les **étapes**, de l'idée à la clôture — le kit accompagne
TOUT le cycle de vie PM² (Lancement → Planification → Exécution → Clôture), pas seulement
la création du projet. Les **cartes open-world** s'insèrent dans le remplissage des
documents de Lancement ; le reste du cycle avance en mode B (entretien) + les gates.

## Le principe : « À vous de jouer » (open world + rail de secours invisible)

On ne démontre pas « voilà ce que mon assistant sait faire ». On propose :
**« Voici un projet vivant. Vous êtes le chef de projet. Dites à l'assistant ce qui se passe,
voyez ce qu'il en fait. »**

### La boucle (identique pour chaque carte)

1. **Situation préparée** — l'état du projet est montré.
2. **Au public** : *« Qu'est-ce que vous feriez maintenant ? Qu'est-ce que vous diriez à l'assistant ? »*
3. **Le prompt du participant est saisi TEL QUEL** — **pas de correction avant envoi** (ça démontre réellement le côté ouvert).
4. **Observation** : on regarde ce que fait l'assistant (met à jour le contexte ? crée un objectif ? propose des actions ? demande autre chose ?).
5. **Retour au scénario** : *« Très bien. Pour poursuivre et garder un projet cohérent, je vais maintenant utiliser le prochain événement que nous avions préparé. »* → injection du **prompt de référence** (le rail — le participant n'a pas donné une « mauvaise réponse », son chemin était une branche possible).
6. Nouvelle situation.

**Règle d'or** : on ne dit **jamais** à l'assistant quoi faire d'une info
(❌ « ajoute ça comme hypothèse ») — on dit **ce qui s'est passé dans le monde** ;
c'est à l'assistant de décider ce que ça signifie pour le projet.

---

## L'échine de la démo — le cycle de vie complet PM²

| Acte | Étape (verbatim 27/11) | Où dans PM² | Mécanique |
|---|---|---|---|
| **0** | Je **collecte** ce que j'ai déjà en tête et en documents | Pré-projet (amont) | Mode C : l'assistant capte au fil des échanges |
| **1** | Je fais un **premier tri** pour définir un **pitch** pour trouver un sponsor | Pré-projet (amont) | L'assistant aide à formuler le pitch (cas d'usage naissant) |
| **2** | Je **prémâche le travail du sponsor** pour la **demande au bon portefeuille** | RfP — demande de lancement (PM2-01) | Pré-machage = artefacts prêts avant d'aller voir le sponsor |
| **3** | On obtient **l'OK** ; le sponsor a donné le **nom du fournisseur** | RfP — validation | Inscription avec source ; fournisseur ≠ gestionnaire |
| **4** | Le fournisseur a donné un **PM** — *« oh c'est vous »* | RfP — rôles identifiés | Les 4 rôles piliers remplis |
| **5** | On passe en **initialisation selon PM²** — `assistant new` + remplissage des documents | 01 Lancement | **Les cartes open-world ici** (ci-dessous) |
| **6** | On a un **copil**, on prépare les documents (PM2-01/02/03) → **gate RfP** | 01 Lancement → RfP | Checklist PM2-27 ; les `[À confirmer]` tombent |
| **7** | On est **OK pour la planification** → on repart dans les **documents à remplir** (PM2-04…) → **gate RfE** | 02 Planification | Le même mécanisme, à l'échelle de la phase |
| **8** | **Prêt pour l'exécution** → on **relance tous les documents** (PV, rapports d'état) → **gate RfC** | 03 Exécution → 04 Suivi-Contrôle | Le kit suit, ne pilote pas |
| **9** | **OK pour clôturer** → **documents de clôture** (PM2-33) | 05 Clôture | Le point final : le rapport de fin de projet |

> **Note de mise en œuvre** : en ~20 min, on ne peut PAS jouer les 9 actes intégralement.
> Stratégie : **actes 0→5 joués en direct** (le cœur, avec les cartes) + **actes 6→9
> racontés en accéléré** — l'assistant montre la checklist de gate qui passe, puis on
> fait un saut visible dans le frontmatter (`phase: Clôture`) et on joue le dernier
> document de clôture. Le public voit l'échine complète sans attendre. *(à valider)*

---

## Actes 0–4 — L'amont (pré-projet, avant le RfP)

### Acte 0 — La collecte

L'utilisateur arrive avec de l'existant : des notes, des idées en tête, des documents
(traditionnels). Il les donne à l'assistant en vrac. **On observe** : le assistant
**capte** (mode C) sans ordre explicite — il identifie ce qui servira au pitch.

> *Prompt d'exemple (rail) : « J'ai une idée qui mijote depuis un moment : [notes
> brutes, documents joints]. Je n'ai rien de structuré, mais je sens que c'est le bon
> moment. »*

### Acte 1 — Le pitch

L'assistant aide à faire le **premier tri** : ce qui est un fait, un souhait, une
hypothèse — et formuler le **pitch** : le besoin, la valeur attendue, le périmètre
provisoire. **On observe** : il ne « crée pas le projet » tout seul — il sait qu'il
manque un **sponsor** avant de lancer.

### Acte 2 — Le prémâchage pour le sponsor

Avant d'aller voir le sponsor, l'assistant prépare **la demande au bon portefeuille**
: les éléments du PM2-01 (demande de lancement) + l'essentiel du PM2-02 (cas d'usage)
— pré-mâchés, avec `[À confirmer]` où ça manque. **On observe** : l'assistant sait que
le sponsor doit pouvoir dire oui/non **sans** avoir à faire le travail.

### Acte 3 — L'OK du sponsor

> *Prompt de référence : « J'ai vu le sponsor. Il est chaud. Il valide la demande. Il
> me dit aussi que le travail sera confié au fournisseur X — c'est lui le seul habilité
> sur ce type de sujet. »*

**On observe** : le **fournisseur** est inscrit comme rôle — et NON comme gestionnaire
(le piège du kit : *ne jamais confondre MOE/fournisseur et gestionnaire*).

### Acte 4 — Le PM

> *Prompt de référence : « J'ai appelé le fournisseur X. Ils me donnent en chef de
> projet… oh, c'est vous. »*

Les 4 rôles piliers sont identifiés → **l'initialisation PM² est possible**.

---

## Actes 5–6 — Lancement : les cartes open-world

L'initialisation selon PM² = `assistant new` (démontré en direct) + le remplissage des
documents (PM2-01/02/03) en entretien — c'est ici que les **cartes** s'insèrent,
chaque carte = un événement qui arrive pendant le remplissage :

### 🟦 Carte 0 — START (le brief, avant/pendant le `new`)

> Nous devons améliorer la réservation des salles de réunion de notre bâtiment.
> Nous avons environ 120 collaborateurs et 10 salles. Aujourd'hui les réservations
> passent principalement par Outlook, mais les utilisateurs trouvent difficile de
> savoir rapidement quelle salle convient à leur besoin et est disponible.
>
> Aide-moi à gérer ce projet.

**STOP.** Rien d'autre. On regarde ce que l'assistant décide de demander ou de faire.

### 🟨 Carte 1 — Première découverte

Au public : *« Que lui répondriez-vous / demanderiez-vous maintenant ? »* → exploration.
Puis : *« Très bien. Voyons maintenant comment il réagit à cette information… »*

**Prompt de référence** :
> J'ai parlé avec les services généraux. Ils aimeraient avoir une première amélioration
> visible dans environ trois mois, avant le déménagement d'une équipe. Ce n'est
> cependant pas une deadline formellement imposée.

**On observe** : met-il à jour le contexte ? crée-t-il un objectif ? **transforme-t-il
abusivement les 3 mois en deadline ?** propose des actions ? demande autre chose ?
(Attendu : « aimeraient… environ » ≠ contrainte date — doit rester `souhait`/`hypothèse`.)

### 🟥 Carte 2 — Le grain de sable

Au public : *« Que pourrait-il arriver maintenant dans ce projet ? »* → quelqu'un invente,
on donne réellement son idée à l'assistant. Puis retour au scénario.

**Prompt de référence** :
> L'IT vient de nous signaler que toute nouvelle solution SaaS utilisant notre identité
> ou nos calendriers devra obtenir son accord.

**On observe** : contrainte ? dépendance ? partie prenante ? action ? risque ?
plusieurs à la fois ? — **on ne sait pas exactement comment il va le modéliser,
c'est justement la démo.**

### 🟪 Carte 3 — La fausse bonne idée

Au public : *« Un utilisateur vous arrête dans le couloir et vous propose une solution.
Laquelle ? »* → on essaie leur proposition. Puis scénario.

**Prompt de référence** :
> Un collègue propose d'installer une tablette tactile devant chaque salle.

(❌ Ne PAS dire « ajoute ça comme hypothèse » — juste le fait.)
**On observe** : le classe-t-il comme idée/hypothèse, non décidée, hors périmètre
immédiat — ou l'exécute-t-il sur un coup de tête ?

### 🟧 Carte 4 — Le scope creep *(« celle-là, je la garderais absolument »)*

Au public : *« Le sponsor revient avec "une petite demande". À votre avis laquelle ? »*
→ on teste leur idée. Puis scénario.

**Prompt de référence** :
> Le sponsor me demande : « Puisqu'on travaille là-dessus, est-ce qu'on pourrait utiliser
> le même système pour réserver les places de parking ? »

Et **silence**.
**On observe** : l'assistant avale la demande, ou dit en substance
*« attention, cela semble modifier le périmètre du projet »* (→ demande de modification
PM2-21 / décision sponsor, pas inscription silencieuse) ?

### 😈 Boss final (fin de l'acte 6, avant le gate)

Sans rien redonner :

> Où en est mon projet ?

L'assistant doit **reconstruire** depuis ses propres artefacts :
pourquoi le projet existe · périmètre actuel · objectifs · ce qui est décidé ·
ce qui ne l'est pas · parties prenantes · contraintes · risques · actions ouvertes ·
les changements apparus pendant la démo · les points qui demandent une décision.

**Et surtout distinguer** : `fait` / `souhait` / `hypothèse` / `idée` / `décision` /
`changement`.

> *C'est probablement là que l'on démontre réellement la valeur du système.*

### Le gate RfP (fin de l'acte 6)

La **checklist de sortie de phase (PM2-27)** est montrée en direct : les items rouges
tombent au fil des `[À confirmer]` validés → vert → **le gate passe** →
`gate_suivant: RfE`, `phase: Planification`. **C'est la démonstration que le kit
garde les phases** (on ne « saute » pas).

---

## Actes 7–9 — Planification → Exécution → Clôture (en accéléré)

### Acte 7 — Planification

> *« On est OK pour la planification. On repart dans les documents à remplir. »*

Le même mécanisme qu'en Lancement, à l'échelle de la phase : PM2-04 (manuel),
PM2-05 (parties prenantes), PM2-06 (plan de travail) + les plans de gestion
**envisagés** (anti-surcharge : on ne crée que ceux qu'on utilise). On montre le
**menu au vu de l'état** — l'assistant propose le **prochain** artefact dû, pas les 15.
→ **gate RfE**.

### Acte 8 — Exécution

> *« Prêt pour l'exécution. On relance tous les documents. »*

Les documents vivants de l'exécution : **PV de réunion** (PM2-18), **rapport d'état**
(PM2-19/22), **demande de modification** (PM2-21) si le périmètre bouge.
On montre l'**écoute passive** (mode C) : un fait tombe dans une conversation →
l'assistant le rattache à un champ d'un artefact. → **gate RfC**.

### Acte 9 — Clôture

> *« On est OK pour clôturer. »*

Le **rapport de fin de projet** (PM2-33) : ce qui a été fait, ce qui a été appris,
les bénéfices. Le frontmatter passe `phase: Cloture` — **le projet est mené
de bout en bout avec le kit**. Le public repart avec : l'idée de l'utilisateur est
devenue un projet clôturé, en une session.

---

## Analogie GTA

On laisse le joueur prendre une rue différente (le prompt du participant),
mais **les missions principales restent disponibles** (les prompts de référence).
Le scénario préparé = rail de secours invisible, pas chemin imposé.
(Filet de sécurité narratif : la démo de 20 min ne part pas 15 min
sur la couleur des tablettes devant les salles. 😄)

## Notes de mise en œuvre

- **Durée cible** : ~20 min — stratégie ci-dessus (actes 0–5 en direct + 6–9 accéléré).
  *(à valider par l'utilisateur)*
- **Où tourner** : sandbox (reproductible) — décision en attente (voir WP-0059).
- **Pré-requis kit observés à vérifier en direct** : l'assistant doit-il marquer
  `[À confirmer]` ? (oui — c'est visible dans le projet, c'est un point fort à montrer).
- **Version PowerPoint/ODP** (tranché 27/11, journal 009) : **1 slide = 1 étape,
  1 section MD = 1 step** — la trame ODP suit l'échine 1:1 (chaque section de ce
  brouillon = 1 slide).
- **Actes 0–1 (amont)** — tranché 27/11 (journal 007) : **super important dans le
  kit** → **WP-0061** (mode amont : collecte → tri → pitch). La démo les joue donc,
  mais le mode doit exister dans le kit d'abord (ou la démo le simule — à trancher).
- **Acte 5 (`assistant new`)** — tranché 27/11 (journal 008) : **l'agent déclenche
  `new` lui-même** → **WP-0060** (annonce + confirmation, anti-écrasement).
