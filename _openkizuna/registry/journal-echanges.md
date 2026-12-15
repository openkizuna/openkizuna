# _openkizuna/registry/journal-echanges.md — Journal des échanges (réponses différées)

> **Règle** (18/11, WP-0049) : quand **une question est posée en discussion**, l'assistant la
> **copie dans ce journal** — 1 entrée par question, **jamais d'écrasement** (on ajoute, on
> n'édite pas le passé). **Devant chaque question**, le **contexte** est reprécisé, éventuellement
> les **réponses précédentes**.
>
> **Tag de statut** par entrée :
>
> | Tag | Sémantique |
> |---|---|
> | **draft** (statut initial) | la réponse est **à ignorer** pour le moment |
> | **prêt** | considérer la réponse **comme si elle avait été mise dans le prompt de l'époque** |
> | **traité** | la réponse a été traitée par l'IA — **c'est l'IA qui change ce tag** (après traitement d'un prêt / complété) |
> | **complété / amendé** | comme **prêt**, sauf qu'on est **déjà passé par l'état traité** : c'est un **complément** d'une réponse passée — **ne pas ignorer le passé** (le traitement d'origine reste valable) |
>
> **À l'ouverture d'une session** : l'assistant lit ce journal — les entrées **prêt** ou
> **complété** sont à traiter (leur réponse s'injecte dans le travail comme si elle avait été dans
> le prompt de l'époque) ; une fois traitées, **l'IA passe le tag à traité**.
>
> **Flag de config** : `journal_notepad` — si activé, **un Notepad ouvre le fichier chaque fois
> qu'il est modifié** (l'utilisateur voit l'entrée apparaître). [À implémenter — WP-0049]
>
> Format d'une entrée :
>
> ```
> ### NNN — <sujet court>
> - **Contexte** : <reprécision du contexte de la question, réponses précédentes le cas échéant>
> - **Question** : <verbatim>
> - **Source** : session du JJ/MM/AAAA
> - **Tag** : draft
> - **Réponse** :
>   >
> ```

---

### 001 — WP-0048 : frontière méthode / norme
- **Contexte** : WP-0048 (espace des normes, à creuser) — PMBOK et PRINCE2 figurent dans la liste des *méthodes* « à venir » (décision 17/11, WP-0040) **et** en *normes* de gouvernance (18/11).
- **Question** : qu'est-ce qui fait qu'un référentiel est une **méthode** vs une **norme** ?
- **Source** : session du 18/11/2026
- **Tag** : traité
- **Réponse** :
  > ce sont des méthodes, et elle seront présentée à titre d'exemple mais  pour le moment elle ne m'intéressent pas (surtout qu'elles ne sont pas "libres"  

### 002 — WP-0048 : arbo de l'espace normes/ (+ versions)
- **Contexte** : WP-0048 — par analogie avec `methode/<M>/<lang>/` + versions (WP-0045).
- **Question** : quelle **arbo** pour l'espace `normes/` (et le traitement des **versions**) ?
- **Source** : session du 18/11/2026
- **Tag** : traité
- **Réponse** : 
  > je réfléchi encore,   ce sont des Markdown avec un frontmatter qui contient l'info. L'arborescence est juste pour rendre le truc plus facile quand on travaille à la main. je me demande aussi comment gérer ce qui vient du repo et ce qui est "local", j'ai l'impression que je vais devoir faire plusieurs repos, et l'installeur   va faire un checkout de chaque méthode, et norme demandée
 

### 003 — WP-0048 : ce qu'est un « objet métier » dans le kit
- **Contexte** : WP-0048 — les normes définissent les informations attendues de chaque Markdown (objet métier).
- **Question** : qu'est-ce qu'un **« objet métier »** dans le kit (un **livrable** ? un **artefact** ? un **objet BIM** ?)
- **Source** : session du 18/11/2026
- **Tag** : traité
- **Réponse** : 
  >objet  métier c'est justement le terme neutre pour tout ca, et ce sont les propriétés activées qui définissent le type. J'ai déjà expliqué ca mais c'est peut-être dans mon second-cerveau ou dans le projet https://github.com/Moosh-be/projet-personnel-8/

### 004 — WP-0048 : format des normes
- **Contexte** : WP-0048 — la norme doit être **lisible par la machine** pour l'outil de validation (position assistant, 18/11 : un template qui *déclare* les informations attendues).
- **Question** : quel **format pour les normes** (déclaration lisible machine des informations attendues ?) + **Markdown confirmé** ?
- **Source** : session du 18/11/2026
- **Tag** : draft
- **Réponse** :
  >

### 005 — WP-0048 : provenance
- **Contexte** : WP-0048 — par analogie avec WP-0045 (méthodes : kit vs repos de projet, déclaration dans le manifeste du projet — position assistant).
- **Question** : **provenance** des normes : kit vs **repo git de projet** — quel mécanisme de déclaration ?
- **Source** : session du 18/11/2026
- **Tag** : draft
- **Réponse** :
  >

### 006 — WP-0059 : emplacement du brouillon démo
- **Contexte** : WP-0059 — la démo « Portail de réservation de salles » (échine 9 actes + cartes open-world) est brouillonnée le 27/11 dans `docs/guide/cas-usage-a-experimenter/brouillon-demo-cartes.md` (v2). L'emplantement final de la section « Cas d'usage à expérimenter » reste à trancher (guide §3 vs doc dédiée).
- **Question** : est-ce que le brouillon de la démo est à son **bon emplacement** (`docs/guide/cas-usage-a-experimenter/`), ou doit-il vivre ailleurs (espace `DOC-*.P` du produit, `methode/`…) ?
- **Source** : session du 27/11/2026
- **Tag** : traité
- **Réponse** :
  > oui, mais « cas d'usage à expérimenter » est **remplacé par chaque cas** — le nom générique sert de placeholder ; dans `docs/guides/[rep par guide]/`, le répertoire porte le **nom du cas** (ex. le cas démo → `docs/guides/demo/reservation-salles/`) — *amendé 27/11 par l'utilisateur : `docs/guide/` → `docs/guides/`, avec un niveau `demo/` au-dessus du nom du cas*

### 007 — WP-0059 : les actes 0–1 (amont) sont-ils dans le kit ?
- **Contexte** : WP-0059 — l'échine de la démo commence AVANT le RfP : **acte 0** (collecter ce qu'on a en tête / en documents) et **acte 1** (premier tri → pitch pour trouver un sponsor). Or aujourd'hui le kit démarre au `assistant new` + remplissage PM2-01 : la « pré-session » amont (sans projet créé, vue portefeuille) n'est pas un mode du kit. Position assistant : soit on joue la démo à partir de la carte 0 (qui simule l'amont), soit c'est un **gap à documenter** (le kit sait-il accompagner un pré-projet ?).
- **Question** : les **actes 0–1 (amont, pré-projet)** font-ils partie du kit / de la démo — ou la démo démarre-t-elle à l'initialisation (acte 5) ?
- **Source** : session du 27/11/2026
- **Tag** : traité
- **Réponse** :
  > actes 0 et 1 **super important dans le kit** — l'amont (collecte → tri → pitch) est un mode à part entière du kit, pas un préambule hors périmètre

### 008 — WP-0059 : qui déclenche `assistant new` pendant la démo ?
- **Contexte** : WP-0059, acte 5 (« on peut passer en initialisation selon PM² »). La commande `assistant new <nom>` est **humaine** (PS/bash) — l'agent opencode ne la déclenche pas lui-même aujourd'hui. Or dans la démo, l'échéancier idéal est : le public dit « on passe en initialisation » → **l'agent crée le projet** → on remplit.
- **Question** : pendant la démo, `assistant new` est-il déclenché **par l'humain** ou **par l'agent** — et si l'agent : est-ce un **candidat WP** à tracer (agent autorisé à exécuter `new`/`add`) ?
- **Source** : session du 27/11/2026
- **Tag** : traité
- **Réponse** :
  > **oui WP => new** — tracer un WP : l'agent déclenche `assistant new` lui-même (démo = le public dit « on passe en initialisation » → l'agent crée le projet → on remplit)

### 009 — WP-0059 : forme de la version PowerPoint (ODP)
- **Contexte** : WP-0059 — 3 versions du guide tranchées le 27/11 : MD manuel · MD prompt+contenu (démo) · **PowerPoint (format OpenOffice/ODP)**. La version ODP n'a pas encore de brouillon.
- **Question** : la version **PowerPoint** est-elle une **présentation statique** (les 9 actes + les cartes, projetée) ou une **trame d'animation** (1 slide = 1 acte, le démoeur alterne slide et session opencode) ? Et qui la produit — l'utilisateur ou l'IA (outils ODP disponibles : LibreOffice headless ?) ?
- **Source** : session du 27/11/2026
- **Tag** : traité
- **Réponse** :
  > **un slide = une étape, une section = un step** — la trame suit l'échine 1:1 (la structure MD/ODP est alignée : chaque section MD = 1 slide ODP)

### 010 — Nom du repo / répertoire (sans « PROJET »)
- **Contexte** : décision 27/11 — opération de renommage complète : le mot « PROJET » sort du **nom du repo git et du répertoire** du kit (`assistant-projet-pm2` → ?). « chantier » **rejeté** par l'utilisateur pour le nom du repo. Contexte plus large : l'outil doit rester **ouvert** — « projet » n'est qu'un contexte parmi d'autres (portefeuille, kit, feedback) ; direction actée = l'outil est nommé **neutre** (`assistant`), le vocabulaire du type de chantier vient de la **méthode active** ; candidat évoqué par l'utilisateur : « gestionnaire d'activité avec méthodo ».
- **Question** : quel **nom** pour le repo git + le répertoire (et l'outil) sans « PROJET » — et quel terme générique neutre utiliser **dans la doc** pour un « chantier » (« chantier » rejeté pour le nom du repo, mais l'est-il aussi pour la doc ?)
- **Source** : session du 27/11/2026
- **Tag** : traité
- **Réponse** :
  > **Traitée 11/12 (supplantée par la tranchée 11/12)** : le nom a été **tranché par l'utilisateur = « openkizuna »** (voir journal 023) — plus d'interrogation : les candidats de cette entrée (« gestionnaire d'activité avec méthodo », « assistant » neutre, refus de « chantier ») sont **supplantés**. Le terme générique **doc** pour un chantier = **chantier** (décision 08/12, affichage, lié au nom). Le **renommage racine** (repo GitHub + répertoire local + fork de votre organisation) reste **à exécuter** (WP-0063, 2ᵉ temps — la passe contenu + compat zéro-breaking est faite 11/12).

### 011 — Poule / œuf : projet-générique et portefeuille
- **Contexte** : méthode blanche « projet-générique » (défaut du contexte projet) et portefeuille PfM² (défaut du contexte portefeuille) — l'utilisateur a du mal (27/11) : « la poule ou l'œuf, j'ai du mal à faire portefeuille sans projet, et projet sans portefeuille ».
- **Question** : **comment concevoir les deux ensemble** — quel est le point d'entrée de la conception (portefeuille → projet, ou l'inverse, ou ni l'un ni l'autre d'abord) — et la méthode blanche « projet-générique » existe-t-elle seulement comme base du renommage, ou faut-il vraiment **l'écrire** (baseline minimale + exemple de format de marque blanche) ?
- **Source** : session du 27/11/2026
- **Tag** : draft
- **Réponse** :
  >

### 012 — Les 3 alternatives de surface pour les utilisateurs de l'assistant
- **Contexte** : question du 28/11 (« l'assistant est-il mieux en opencode seul, dans VS Code ouvert dans le projet, ou dans Obsidian — en fait les 3 devraient fonctionner ») — réponse assistant : ce ne sont pas 3 alternatives symétriques mais **2 axes** (surface × coffre) : opencode seul (l'agent EST l'interface) · VS Code (héberge opencode, habitat de l'agent développement) · Obsidian (coffre, l'agent tourne **à côté**). Le 29/11 l'utilisateur précise : « je dis que ce sont **3 alternatives pour ceux qui utiliseront l'assistant** » — la question est de **conception / onboarding du kit**, pas de session perso. Constat : `docs/comment-commencer.md` n'a pas d'étape « choisis ta surface » — opencode y est proposé (✅ / 🔜 WP-0043), Obsidian reste en doc d'installation ; les 3 alternatives n'ont jamais été présentées comme **un choix par profil** (défaut = opencode seul, le plus résilient — dégradation WP-0026).
- **Question** : comment présenter les 3 alternatives de surface (opencode seul / VS Code / Obsidian) aux utilisateurs de l'assistant — comme un **choix d'onboarding par profil** (défaut = opencode seul) ?
- **Source** : session du 28-29/11/2026
- **Tag** : draft
- **Réponse** :
  >

### 013 — Portefeuille général : qui le crée et où
- **Contexte** : décision 29/11 — le portefeuille général local est vérifié/créé **au démarrage** de l'assistant (1ʳᵉ action), **dossier à part du kit**, chantier lui-même (le premier créé). Périmètre WP-0066.
- **Question** : **qui** le crée — le **moteur natif** (au bootstrap / à la 1ʳᵉ `new`) ou **l'agent** ? Et **où** le dossier général (config machine ? une racine dédiée ?) ?
- **Source** : session du 29/11/2026
- **Tag** : draft
- **Réponse** :
  >

### 014 — Portefeuille général : l'enregistrement de l'appartenance
- **Contexte** : décision 29/11 — 1 portefeuille **owner** (décisions + budget) + **N identifiés** (pour information). Le « master » de WP-0029 prend cette sémantique.
- **Question** : quel **format d'enregistrement** — `master:` (= owner) dans le **frontmatter du chantier** + liste d'**identification** dans la fiche des autres portefeuilles ? (déclinaison : le chantier porte l'owner, les portefeuilles portent les identifiés ?)
- **Source** : session du 29/11/2026
- **Tag** : draft
- **Réponse** :
  >

### 015 — Le kit lui-même est-il dans le portefeuille général ?
- **Contexte** : décision 29/11 — le portefeuille général est « le premier chantier créé » ; l'inception du kit est aussi un chantier assisté.
- **Question** : le **kit** (le projet assistant) est-il aussi **placé** dans le portefeuille général, ou reste-t-il un chantier **hors portefeuille** (hors arbitrage) ?
- **Source** : session du 29/11/2026
- **Tag** : draft
- **Réponse** :
  >

### 016 — Forme de la pédagogie « équipe de décision »
- **Contexte** : décision 29/11 — sur petit projet / portefeuille personnel, on fait l'exercice de gouvernance **pédagogiquement** : beaucoup de chantiers en cours + nécessité de faire des choix (comme une équipe de décision d'entreprise).
- **Question** : quelle **forme** — un **flag à la création** du portefeuille / chantier (« mode pédagogie » activant la simulation), ou un **scénario de démo** tracé à part (voisin de WP-0059, cas « facile solo ») ?
- **Source** : session du 29/11/2026
- **Tag** : draft
- **Réponse** :
  >

### 017 — WP-0068 : les dossiers PRINCE2 / PMP(+PMBOK) malgré journal 001
- **Contexte** : journal 001 (18/11, traité) : PMBOK et PRINCE2 sont des **méthodes « non libres »** — présentées à titre d'exemple seulement, **pas à développer** dans le kit. Le 29/11 l'utilisateur tranche le périmètre des **dossiers de méthodes** (WP-0068) = « les 5 implémentées + places réservées », ce qui **inclut** PRINCE2 et PMP(+PMBOK). Position assistant : journal 001 = pas de *templates copiés* dans le kit ; un **dossier de connaissance** (résumé général + liens officiels, style **marque blanche** comme `GestionImpactHumain`) ne pose pas de problème — le dossier **précède** l'implémentation (effet WP-0045 : présence = visibilité, mais sans `referentiel*.md` pas de skills générées).
- **Question** : cette lecture est-elle bonne — les **dossiers** PRINCE2 / PMP(+PMBOK) = connaissance générale + liens officiels **seulement**, le passage à des **templates dans le kit** restant conditionné à une décision future (licence/fork) ?
- **Source** : session du 29/11/2026
- **Tag** : draft
- **Réponse** :
  >

### 018 — Nom des 2 projets « compagnons » (double portée 30/11)
- **Contexte** : décision 30/11 « double portée » — 2 projets compagnons. Noms proposés par l'utilisateur : **assistant-méthode** (le générique public, qui « doit changer de nom ») et **assistant-méthode-organisation** (la préconfiguration de votre organisation). Affinité forte avec **journal 010** (nom du repo sans « PROJET », en attente) et **WP-0063** (opération de renommage complète, a-faire) — la double portée est la **1ʳᵉ décision qui dépend du nom** ; le renommage de la Portée 1 ne pourra se faire qu'après validation de **assistant-méthode** comme nom canonique.
- **Question** : **assistant-méthode** + **assistant-méthode-organisation** = noms **validés** (et donc journal 010 tranché pour la Portée 1, WP-0063 débloqué) — ou **candidats `[À confirmer]`** (journal 010 reste ouvert, on avance le reste) ?
- **Source** : session du 30/11/2026
- **Tag** : traité
- **Réponse** :
  > (traité 30/11 sur la base du message 1 de la session — impératif de l'utilisateur : « assistant-PM qui **doit changer de nom** et assistant-méthode » + « assistant-methode-organisation qui contient une préconfiguration pour l'utilisation à votre organisation ») : noms **validés** — Portée 1 = **assistant-méthode**, Portée 2 = **assistant-méthode-organisation**. Journal 010 tranché pour la Portée 1 ; **WP-0063 débloqué** (l'opération de renommage complète reste à planter — repo/référents restent `assistant-projet-pm2` jusqu'à exécution). Si c'était une proposition et non une décision : le dire, on repasse en draft.

### 019 — Licence opensource du repo public (à ajouter « rapidement »)
- **Contexte** : décision 30/11 — la Portée 1 (générique public, github) doit recevoir une **licence opensource rapidement** (repo public sans licence aujourd'hui = tout réservé juridiquement, même si l'intention est l'ouverture). Affinité : famille M² = guides officiels **libres (CC BY)** trouvés le 29/11 (WP-0068) — la licence choisie doit rester **compatible** pour les futures intégrations.
- **Question** : quelle **licence** retenir — **MIT** (la plus permissive, courte) · **Apache-2.0** (permissive + clause de brevet) · **GPL-3.0** (copyleft, les dérivés restent ouverts) — et la licence s'applique-t-elle aussi aux **contributions PM²/CC BY** déjà référencées (les licences CC et les licences de code coexistent sans conflit si les fichiers restent séparés) ?
- **Source** : session du 30/11/2026
- **Tag** : traité
- **Réponse** :
  > « ma licence doit plus me protéger de mon employeur, ce qui est sur github, tout le monde peut l'utiliser, le copier, le modifier, .. juste monter l'original et ne pas avoir un nouveau nom trompeur » (verbatim 30/11)
  > — **traité 30/11** : le critère retenu = (1) **protection de l'auteur** (l'original est clairement affiché) · (2) **ouverture totale** (tous peuvent utiliser/copier/modifier) · (3) **pas de « nouveau nom trompeur »** (le nom de l'original est préservé, les dérivés doivent dire d'où ils viennent) → **recommandation assistant : MIT (LICENSE pur) + section « Origine & forks » dans le README** (WP-0069 — la clause de nom ne va PAS dans le LICENSE : un MIT « standard » reste lisible par tous, la politique de nom = convention projet) — **le GO sponsor reste à donner** ; le nom complet pour la ligne © `[À confirmer]`.

### 020 — Casquettes de la Portée 2 (votre organisation)
- **Contexte** : déclaration 30/11 (verbatim) : « pour ce qui est dans github/perso je cumule les casquettes pm/bm/sponsor/fournisseur » — le cumul de **4 casquettes** (sponsor / BM / CP / MOE-Fournisseur = le porteur) est posé **sur la Portée 1** (github/perso). Or la Portée 2 (votre organisation) est un **autre contexte d'organisation** (l'arbitrage y est fait par le portefeuille « technos ») : le sponsor/le budget de la Portée 2 n'est probablement **pas** le porteur seul — c'est le portefeuille de votre organisation qui fournit décisions + budget (sémantique owner 29/11).
- **Question** : quelles **casquettes** sur la **Portée 2** (votre organisation) — sponsor = le portefeuille « technos » (et son gestionnaire) ? BM = ? CP = le porteur ? MOE/Fournisseur = le porteur (le réalisateur) ou une autre équipe ?
- **Source** : session du 30/11/2026
- **Tag** : draft
- **Réponse** :
  >


### 021 - Rattrapage "la charrue avant les boeufs" : analyser "ce qui existe deja" AVANT de remplir les documents
- **Contexte** : le gate RfP du kit n'est pas vert (3 [A confirmer] + la checklist non auditée). L'utilisateur veut utiliser les skills PM2 sur CE projet - mais l'agent (opencode + l'assistant) conduit deja le projet depuis le 26/10 (inception, _meta/ + decisions.md + WPs). Les documents de Lancement **rattrapent** l'existant ; le remplissage "entretien comme si le projet n'existait pas" est contre-productif.
- **Question** : (verbatim 30/11) "on est en mode rattrapage puisque l'agent existe deja, c'est toi ? :-) c'est un des skills a prevoir 'tolerance a la charrue avant les boeufs.' pour ca on devrait commencer par une analyse de 'ce qui existe deja' et remplir la checklist"
- **Source** : session du 30/11/2026
- **Tag** : draft
- **Reponse** :
  >

### 022 — Ce qui doit être livré vs le développement (les notes dans le git, tout le git PAS dans les releases)
- **Contexte** : question assistant 02/12, après le dispatch du journal 02/12 : le dossier `_meta/backlog/notes en vrac/` est **entièrement non versionné** (`git status` = `??` — aucun commit, aucune règle `.gitignore`), alors que N-001 (01/12) disait « le journal quotidien est non versionné ». L'utilisateur répond (02/12) : les notes **doivent** être dans le git, mais **tout le git ne doit pas être dans les releases** — c'est-à-dire **scinder « ce qui doit être livré »** (ce que reçoit le consommateur de l'outil) **de « ce qui fait partie du développement »** (WPs, notes, journal, `_meta/`). **Position assistant (02/12)** : 3 couches à distinguer — (1) **git** = l'historique complet (les notes **versionnées** — la règle « journal non versionné » de N-001 est **à re-trancher**) · (2) **le bundle installé** (`assistant_local`, 2ᵉ checkout — décision 09/11) = le kit **outillage** (`methode/` · `docs/` · `tools/` · scripts · `LICENSE` · `README*` · `AGENT-projet.md`) **sans** la couche développement (`_meta/` ; `projet.md` du kit ? `[À trancher]`) · (3) **le projet mince** (`assistant new`, WP-0025) = déjà le subset livrable. La frontière « profiter / contribuer » est déjà prévue côté canal : le **feedback** du consommateur = la commande `remark` (WP-0021) — il manque la **définition du contenu de la release** (quels chemins en sortent). Ouverts : « release » = git tag/archive ? le bundle ? les deux ? — **candidat WP** (packaging de la release).
- **Question** : (verbatim 02/12) « ben je sais pas, j'ai l'impression qu'il me faudrait scinder "ce qui doit être livré" et ce qui fait partie du développement. là je suis dans une logique "celui qui veut l'assistant prend tout et devient defaco outillé pour contribuer, mais en fait les gens peuvent vouloir juste profiter de l'outil et au besoin envoyer un feedback" donc je pense que les notes doivent être dans le git, mais tout le git ne doit pas être dans les releases »
- **Source** : session du 02/12/2026
- **Tag** : draft
- **Réponse** :
  >

### 023 — Le nom « auxiliaire » : la cascade
- **Contexte** : l'utilisateur annonce (03/12) « **auxiliaire** » comme **nouveau nom de l'outil**, à la place de « assistant » (« nouveau nom que je vais adopter à la place de assistant »). État des noms : **compagnons validés 30/11** (journal 018) = **assistant-méthode** (Portée 1, public) / **assistant-méthode-organisation** (Portée 2, fork) · **nom du repo** = **journal 010** (draft) / **WP-0063** (opération de renommage complète, a-faire — bloqué sur le nom).
- **Question** : la **cascade** de « auxiliaire » — (a) les **noms des compagnons** deviennent-ils **auxiliaire-méthode** / **auxiliaire-méthode-votre organisation** ? (b) le **repo / répertoire** (journal 010 → WP-0063) passe-t-il en **auxiliaire-…** ? (c) le renommage est-il exécuté **maintenant** ou dans l'**opération WP-0063** (qui couvre déjà toutes les références + la migration « chaque projet migre quand il le sent ») ?
- **Source** : session du 03/12/2026
- **Tag** : traité
- **Réponse** :
  > **Traitée 11/12 (supplantée par la tranchée 11/12)** — le nom « **auxiliaire** » (annonce 03/12) est **supplanté** : l'utilisateur tranche le 11/12 **le nom = « openkizuna »** (verbatim « openkizuna » ; sens « open » + 絆/kizuna = lien) avec GO explicite : « Lance toi dans tous les renommages, en ce compris le repo github et les répertoires ». **Réponse à la cascade (a/b/c)** : (a) les compagnons = **openkizuna-méthode** / **openkizuna-méthode-votre organisation** (les noms « assistant-méthode »/« auxiliaire-méthode » 30/11-03/12 sont **supplantés**) ; (b) le **repo / répertoire = openkizuna** (journal 010 tranché) ; (c) le renommage est **exécuté maintenant dans WP-0063** (passe contenu + compat legacy zéro-breaking faite 11/12 : config machine 6 noms, marqueurs `.assistant.version`/`assistant.ps1` encore valides, migration « chaque projet migre quand il le sent ») — **reste le renommage racine** (repo GitHub + répertoire local + fork de votre organisation + portefeuille + inventaire machine) en 2ᵉ temps. **Note** : le vocabulaire d'affichage « chantier »/« auxiliaire » (décision 08/12, tentative) — **transposé 11/12** : « auxiliaire » → **openkizuna** (configure + docs/portail, 38 occurrences) ; « chantier » **conservé** pour l'espace de travail (le terme définitif reste à trouver — la tentative 08/12 se poursuit sur ce point-là seul).

### 024 — L'espace « pratiques » : la liste citée + « *OK »
- **Contexte** : le rappel 03/12 du but de l'auxiliaire élargit le périmètre aux **outils/pratiques** (au-delà des méthodes) — candidats cités verbatim : **Management 3.0** · **Liberating Structures** · **BABOK** · **« *OK »** · … (liste ouverte). Note : les 3 premiers sont **propriétaires** (Management 3.0 © Appelo · Liberating Structures © Hendriks/Roffe-Senderson · BABOK © IIBA) → ils exemplifient la clause « propriétaire **à la discrétion du gestionnaire de la licence** » (pattern existant WP-0051 : slot « avec licence » — **référé, pas développé**). La **pratique** = dimension 5 (décision 27/11 : outil d'action **sans flux** — RACI, SWOT, 5S, standup…) ; le modèle des dimensions = **WP-0062** (a-faire).
- **Question** : cette liste est-elle le **premier noyau** de l'espace « pratiques » du kit (les méthodes restant les flux) ? Et **« *OK »** = ? (OKR ? Lean OK ? autre — verbatim, à ne pas deviner)
- **Source** : session du 03/12/2026
- **Tag** : draft
- **Réponse** :
  >

### 025 — Wizard 3/3 : la valeur courante des connexions n'est pas affichée
- **Contexte** : test de l'installation (07/12) — l'étape 1/3 (racines) relit bien la config (WP-0097) ; l'étape **3/3 (connexions)** non : `openproject = oui` + `openproject_url = https://projet.example.org` existent dans `.assistant.config`, mais la question de l'URL propose le placeholder générique `https://<instance>` comme valeur — un validé sans retaper **écraserait** l'URL courante.
- **Question** : « C'était perdu ? ou le principe d'afficher la valeur actuelle n'est pas encore appliquée partout dans l'installeur ? »
- **Source** : session du 07/12/2026
- **Tag** : traité
- **Réponse** :
  > Traitée dans la session (07/12) : **rien n'est perdu** — la config est lue, mais uniquement pour l'étape 1/3 (racines, WP-0097) ; l'étape 3/3 (connexions) repart de zéro. **WP-0099** tracé (haute, fix) : généraliser la règle « lire avant d'écrire » aux connexions (OpenProject / SuperProductivity / GitHub / GitLab) — valeur courante affichée et proposée comme défaut.
  > **Suivi 07/12** : WP-0099 **fait** + validé terrain (test réel de l'utilisateur : « c'est pas mal du tout »).

### 026 — Nom du script d'installation : « install » est un one-shot
- **Contexte** : l'utilisateur vient de **tester l'installation réelle** et en est **satisfait** (« c'est pas mal du tout ») — mais l'installeur est **re-lançable à volonté** (idempotent, re-propose les valeurs courantes : WP-0097 racines, WP-0099 connexions). Le verbe **`install`** fait « one-shot » : on n'**installe** qu'une fois, alors que l'outil est pensé pour être **re-lancé** à chaque besoin.
- **Question** : « install a un coté oneshot, setup, configure peut-être moins. Je veux un terme qui attire pour la première fois mais qui montre aussi qu'on peut la relancer chaque fois que nécéssaire » → **proposer le nom (fichier + verbe + titre)** qui fait à la fois « premier contact » et « re-lançable à volonté ».
- **Source** : session du 07/12/2026
- **Tag** : traité
- **Réponse** :
  > **setup, en 2 temps** (décision 07/12, validée par question) :
  > 1. **Phase 1 (faite 07/12)** : les deux scripts affichent déjà **`SETUP — assistant-projet-pm2`** en bandeau + « À relancer à tout moment : chaque valeur déjà posée est re-proposée (Entrée = conserver). Ce n'est PAS une installation à faire une seule fois. » + texte de fin « Setup terminé » ; README fr/en alignés (« le setup … à relancer à tout moment », arbo : « wizard de setup (re-lançable à volonté) »). Les **noms de fichiers restent `install.ps1`/`install.sh`** (0 risque).
  > 2. **Phase 2 (groupée au WP-0098)** : vrai renommage `setup.ps1`/`setup.sh` (git mv) + ~60 références dans les docs/README/`_meta` (hors WP faits = historique) + décision `docs/install.md` → `docs/setup.md`.
  > Raisons : « setup » = accueil + re-lançable (moins one-shot qu'« install ») ; « configure » trop neutre/froid ; le renommage complet est groupé avec le WP-0098 qui retouche déjà ces fichiers (éviter 2 passes sur le même écran).

### 029 — N-028 : le support du récit « gérer un projet, plus qu'une liste de tâches »
<!-- renumérotée 08/12 : le numéro 026 était en double (2 entrées 026 le 07/12) — 1 numéro = 1 entrée -->
- **Contexte** : la note N-028 (07/12, `classée`, contenu verbatim) porte le **récit fondateur** du produit (les objets d'un projet dépassent la liste de tâches · ils traversent les méthodes · le plus transversal = les gens) et dit « c'est un morceau de mon pitch elevator ». **Routage proposé** : rattachement **WP-0081** (pitch projet, `a-faire`) + en complément la section « pourquoi » des README (N-016, `en-cours`). La note porte **2 points ouverts** : ① `[À trancher]` le **support** (README / `DOC-PHILO.P` / le pitch WP-0081 — position IA : README court + pitch long, `DOC-PHILO.P` en renvoi) ; ② `[À confirmer]` « l'auxilaire de gestion » (orthographe du verbatim) = le nom visé (→ tranché **avec N-032**).
- **Question** : (1) le support retenu (①) ? (2) l'orthographe « auxilaire » du verbatim est-elle le nom visé (②, avec N-032) ? (3) le routage vers WP-0081 te convient-il ?
- **Source** : session du 07/12/2026
- **Tag** : draft
- **Réponse** :
  >

### 027 — N-032 : « assistant » → « auxiliaire de gestion », périmètre et forme de transparence
- **Contexte** : la note N-032 (07/12, `classée`, « On utilise encore le mot assistant, on peut commencer à glisser vers "auxiliaire de gestion". On peut même être transparent sur l'hésitation sur le nom. ») rattachée au **journal 023** (la cascade du nom, `draft`). La note porte **2 points ouverts** : ① `[À trancher]` le **périmètre** — (a) doc seule (le code garde « assistant ») · (b) doc + commandes (`assistant.ps1` → `auxiliaire.ps1` ?) · (c) tout, repo compris — position IA : **(a) d'abord** (renommer la doc coûte 0 et se révoque ; renommer les commandes casse les habitudes et les scripts — leçon 06/12 `update` vs `sync`) ; ② `[À confirmer]` la **forme de la transparence** — encadré en tête de README vs section « nom » de `DOC-PHILO.P` — position IA : **l'encadré**, court, renvoyant au journal des échanges pour l'historique. N-028 est liée (le récit utilise déjà « auxiliaire de gestion ») → les deux notes se tranchent ensemble.
- **Question** : (1) le périmètre du glissement lexical (a/b/c) ? (2) la forme de la transparence (encadré README vs section PHILO) ? (3) confirmation du rattachement au journal 023 ?
- **Source** : session du 07/12/2026
- **Tag** : traité
- **Réponse** :
  > **Traité 08/12 (N-032, zone 4)** : (1) **périmètre = (c) tout renommable** (doc +
  > commandes + repo) — un seul utilisateur, une seule habitude à changer — **mais rien
  > n'est renommé avant le choix du bon nom** ; ressource à intégrer avant de trancher :
  > **une discussion Gemini** de l'utilisateur, à retrouver. (2) **forme = l'encadré** en
  > tête du **README public** (`README.md` + `README.fr.md` ; la EN = traduction pure)
  > renvoyant à ce journal. (3) **routage confirmé** vers **023** (le nom) ; **WP-0063** =
  > exécutant du renommage une fois le nom choisi. Note N-032 → `en-cours` (`wp: WP-0063`).

### 028 — L'installeur/configurateur (portail setup) : 2 WPs (objectif 0100 + livrable 0101) + BABOK (0102) — 3 sessions parallèles + état observé au retour
- **Contexte** : décision 08/12 (verbatim) : « configure.ps1 ou setup.ps1 est mieux, avec derrière un menu et un affichage wizard. dans le menu on a : gérer l'installation de l'auxiliaire / gérer les activités / gérer les méthodes / gérer les pratiques / consulter la documentation / participer au projet "auxiliaire". dans chaque panneau on commence par un petit texte qui rappelle la philosophie et propose la doc plus détaillée — un texte plus sur le pourquoi que le comment ». → le menu identifie **1 livrable + 1 objectif = 2 WPs** (tranché utilisateur) : **WP-0100** l'objectif (« une prise en main sur l'ensemble des possibilités de l'auxiliaire en un point unique, "pédagogique" et "progressif" » = **critère d'acceptation** — passe `fait` **après validation terrain**, pas après le code écrit) + **WP-0101** le livrable (le « installeur/configurateur » : portail `setup.ps1`/`setup.sh` — menu 6 panneaux verbatim, **délégation** (le portail ne réimplémente rien : ① wizard existant · ② `assistant.ps1` · ③ liste `methode/` · ④ pratiques + BABOK · ⑤ `docs/` · ⑥ `remark` + contribution), **6 textes « pourquoi » en MD** (`docs/portail/01..06-*.md` — les `.ps1`/`.sh` restent **ASCII pur** PS 5.1), textes validés par le sponsor ; **ordre d'exécution = APRÈS WP-0098** (il possède le renommage `install`→`setup` + l'ordre des écrans du wizard) ; nom `setup` = décision 07/12 journal 026, `configure` déjà rejeté). + **BABOK (© IIBA)** ajouté dans l'espace **pratiques** (verbatim 08/12 : « on doit ajouter dans pratiques la boite à outil BABOK. Clairement on a besoin de ca pour travailler les 2 WPs précédents ») → **WP-0102** slot « avec licence » (pattern WP-0051 : **référé, pas développé** — le kit ne recopie pas le contenu IIBA ; dimension 5 = outil d'action sans flux ; le panneau « pratiques » de WP-0101 doit pouvoir la **lister**) — décisions.md 08/12. **Exécution : 3 sessions neuves lancées à part** (1 point = 1 session, ~10 min, critère de fin observable) ; **numéros pré-assignés 0100/0101/0102** (max existant = 0099) → tracés indépendants, ordre de lancement indifférent ; ordre d'**exécution** plus tard : WP-0102 (dépendance) → WP-0098 (renommage) → WP-0101 (portail) → WP-0100 (validation terrain).
- **Question** : **état observé au retour** (les 2 sessions « run ») — WP-0100 ✓ fichier (08:36) + ligne fiche (v27be) · WP-0101 ✓ fichier (08:41) mais **pas encore de ligne dans la table de la fiche** (édition fiche pendante / session en cours) · **WP-0102 = 2 lignes en double dans la fiche** (l'une → `WP-0102-toolbox-babok.md` = **fichier ABSENT**, statut « en cours dans une autre session » ; l'autre → `WP-0102-pratiques-babok-slot.md` = fichier ✓, v27bf) — risque : **2 fichiers pour le numéro 0102** (1 numéro = 1 WP).
- **Source** : session du 08/12/2026
- **Tag** : traité
- **Réponse** :
  > **Consigne pour la passe de consolidation** (après fin des sessions parallèles — 1 action = **réconcilier la fiche** `_meta/fiche.md`) : (1) **ajouter la ligne WP-0101** dans la table du backlog (fichier ✓ `WP-0101-installeur-configurateur.md` — acceptation = WP-0100, exécution après WP-0098) ; (2) **1 ligne + 1 fichier pour WP-0102** : fichier **canon = `WP-0102-pratiques-babok-slot.md`** (celui du prompt de tracé) — si `WP-0102-toolbox-babok.md` existe aussi (2ᵉ session parallèle) : **fusionner** son contenu dans le canon + passer le doublon `statut: annule` + note « doublon (session parallèle 08/12) — voir WP-0102-pratiques-babok-slot.md » (jamais de suppression silencieuse) ; (3) la fiche : **1 ligne par WP**, liens vers des fichiers existants uniquement (retirer la ligne orpheline) ; (4) vérifier le token `mis_a_jour` de la fiche (v27be/v27bf + token de la session WP-0101 — fusion propre).
  > *IA — 08/12 (vérification de la consigne)* : **consolidation vérifiée conforme** — `WP-0102-toolbox-babok.md` **n'existe pas** (aucun doublon à fusionner) ; la fiche porte **1 ligne par WP** pour 0100/0101/0102/0103 (lignes 107-110), chaque lien pointe un fichier existant ; `mis_a_jour` = v27bh.

### 030 — Le nom du wizard machine (après le portail `configure`) — 10/12
- **Contexte** : 10/12, le **portail** d'entrée s'appelle `configure` (verbatim : « appelle le configure.sh ») — il remplace le nom « setup » du 07/12 (journal 026) pour le **point d'entrée menu**. Le **wizard machine** (racines / opencode / connexions — `install.ps1`/`.sh` actuel, appelé par le panneau 1 de `configure`) n'a pas encore de nom tranché dans ce nouveau découpage. WP-0098 (phase 2 : renommage + ordre des écrans) portait le renommage vers « setup » — son nom cible est **remis en cause** par l'arrivée de `configure`.
- **Question** : le wizard machine (le panneau 1) : **garder `install`** (le mot « installation » reste exact — c'est ce qu'il fait : racines, opencode, connexions), ou le **renommer** (vers quoi ?) ? Et la phase 2 du WP-0098 (ordre des écrans question → explication → état → repérés → commandes nommées) : **conservée** (s'applique au wizard machine quelle que soit son appellation) ?
- **Source** : session du 10/12/2026 (nuit — l'utilisateur endormi ; implémentation WP-0101 faite en `configure`, le wizard machine **inchangé** en attendant)
- **Tag** : traité
- **Réponse** :
  > j'étais dans configure (le crash venait du panneau 1, qui délègue `install.ps1` — corrigé, commit 95537c0). **install est à l'abandon** — ou reste comme **alias de `configure`** pour rassurer les utilisateurs.
  > *IA — 10/12 (traitement)* : le tranchage = **`install` → à l'abandon en entrée, reste **alias** de `configure`** (le « ou » du verbatim tranché = l'alias, pas l'abandon total) → porté par **WP-0108** (tracé 10/12, à faire au merge). Conséquence : la **phase 2 du WP-0098** (renommage `install`→`setup`) est **supplantée** par WP-0108 (le wizard machine **garde son rôle de moteur** du panneau 1 — WP-0107 ; seul le **nom d'entrée** change de façade) ; le **reste du WP-0098** (l'**ordre des écrans** question→explication→état→repérés→commandes) **est conservé** et s'applique au wizard machine quelle que soit sa façade.

### 031 — Le wizard machine face à l'entrée parasite (incident 10/12)
- **Contexte** : pendant les tests de `configure.sh` (nuit 10/12), une délégation du panneau 1 a lancé `install.sh` avec une **entrée standard parasite** (un « 2 » restant du pipe de test). Le wizard a interprété ces entrées comme des réponses et a **ré-écrit le bloc wizard de `.assistant.config`** : `racines` est passé des 3 racines réelles à **`aucune`** (et `os` → MINGW64, `genere_le` → 10/12 00:31). **Restauré** à la main (valeurs du 07/12 vérifiées avant le test). La config est gitignorée (pas de retour par git) → **aucune sauvegarde automatique**.
- **Question** : protéger le wizard machine (`install.sh`/`.ps1`) contre l'entrée parasite — options : (a) **refuser** d'écrire si stdin est redirigé (pas de tty) et personne n'a forcé (`CONFIGURE_WIZARD`/`ASSISTANT_WIZARD`) — les tests doivent alors forcer explicitement ; (b) **confirmer avant l'écriture finale** (récapitulatif + « taper OUI pour écrire ») ; (c) **rien** (c'est à l'appelant de ne pas déléguer avec de l'entrée parasite — le portail ne doit plus déléguer le panneau 1 en mode non-interactif, c'est déjà le cas : le panneau 1 refuse si pas de wizard). Position assistant : **pour (a)** — c'est le comportement le plus sûr par défaut (un wizard qui écrit une config machine doit exiger un être humain au clavier), et (b) en renfort si l'usage le demande.
- **Source** : session du 10/12/2026 (nuit — incident de test)
- **Tag** : draft
- **Réponse** :
  > Rien à corriger.

### 032 — Wizard racines : expliquer la détection au moment du choix des candidats
- **Contexte** : le wizard 1/3 (racines) de `install.ps1`/`install.sh` affiche la liste des « Déjà retenu » + « Ajouter des dossiers (candidats) » **d'un coup** — la géométrie de la détection (ancêtres du kit + voisins) est opaque : l'utilisateur ne sait pas pourquoi tel dossier est proposé. **Demande verbatim 12/12** : « on peut donner plus d'info au départ — donc quand je choisis le 1, on affiche un panneau qui explique » — avec un **texte fourni par l'utilisateur** : « Ici on est dans le dispatcher et le centre documentaire. On va commencer par chercher tous les dossiers qui contiennent un espace de travail, un dépôt de fichier. Si vous avez un dossier qui contient plusieurs de ces espaces, ça sera suffisant. » Rattache le fil : la détection **par signaux + agrégation sur le parent** (WP-0098 « dossiers repérés ») devient la base ; l'explication se joue au moment du **choix du numéro** (le panneau s'ouvre, puis la sélection reprend).
- **Question** : où poser l'explication — panneau au choix d'un numéro (verbatim) / en tête de la liste / dans `docs/install.md` — et le texte « dispatcher et centre documentaire » : est-il le **positionnement définitif** du kit (à transposer dans la doc « pourquoi » / README) ou une formulation d'écran ?
- **Source** : session du 12/12/2026
- **Tag** : traité
- **Réponse** :
  > **Formulation d'écran** (le panneau du wizard) — pas le positionnement définitif du kit ; la doc « pourquoi » / README garde ses formulations. Le **panneau reste dans WP-0098** (implémenté avec la v2, pas séparément). *(Question 12/12, 2 options validées.)*
- *IA — 12/12 (traitement partiel — intégration dans WP-0098)* : amendement porté dans **WP-0098** (explication par candidat + fondation détection par signaux) ; le « dispatcher + centre documentaire » n'est **pas** encore transposé dans la doc produit — en attente du tranchage ci-dessus.
- *IA — 12/12 (tranchement traité)* : tranchement consigné dans **WP-0098** § « Le panneau d'explication » (texte verbatim du panneau + tranchement 032) + critère de réalisation ; la doc produit **n'est pas** touchée (formulation d'écran). Journal 032 → traité.

### 033 — Renommage du portefeuille : `portefeuille-assistant` → `portefeuille-local`
- **Contexte** : session 12/12 — l'utilisateur déclare : « Le nom du repo n'a plus trop de sens. Ça ne devrait pas être portefeuille assistant, mais quelque chose comme portefeuille local. » (« assistant » = vocabulaire supplanté 11/12 par **openkizuna** ; le portefeuille est **local** — vs le portefeuille entreprise votre organisation « technos »). État vérifié : repo git **local sans remote** (commit 4ee64e7 du 30/11) → le renommage = déplacement de dossier, pas de recâblage forge.
- **Question** : le nom exact est `portefeuille-local` (avec tiret) — et exécuter le renommage maintenant (dossier + références actives) ?
- **Source** : session du 12/12/2026
- **Tag** : traité
- **Réponse** :
  > « portefeuille-local, maintenant » (option 1 de la question IA, validée).
  > *IA — 12/12 (exécution)* : **contenu renommé** — `projet.md` (frontmatter + titre + trace du renommage) · `_meta/fiche.md` · frontmatter des **29 fiches** `chantiers/*.md` (`portefeuille: portefeuille-local`) · référence active du kit (`openkizuna/projet.md` §1bis) · le repo committe (f19afa0 + c411bd6). **Le déplacement du dossier** `portefeuille-assistant` → `portefeuille-local` est **à faire** (dossier verrouillé par un processus au moment du tranchement — contenu déjà déplacé via robocopy, seul l'ancien dossier vide reste à retirer). L'historique (journal, decisions, WPs) garde « portefeuille-assistant » comme fait historique.
  > **Réserve liée (même session, verbatim)** : « mon problème de choisir PFM², c'est que PfM² est fait pour regrouper des projets PM² et PM² Agile, mais pas pour tout ce qui peut se présenter comme activité » → portée vers **WP-0067** (le choix de la **méthode du portefeuille** est remis en cause — PfM² ne couvre que les flux PM²/PM²-Agile ; options a/b/c tracées dans le WP ; le `methode: PfM2` du frontmatter reste **à confirmer** tant que non tranché).
### 034 - La structure du dossier kit : `_meta` → `_openkizuna` + les phases `01..05` dedans
- **Contexte** : session 12/12 — l'utilisateur crée un projet avec `new` et constate : le dossier du kit s'appelle `_meta` et les phases `01..05` sont **à la racine du projet** (pas dans le dossier du kit).
- **Question** : le dossier du kit doit-il s'appeler `_openkizuna` (le nom du kit) et les phases `01..05` y être **dedans** (1 seul dossier par projet) — et est-ce que ça s'applique à **tous** les projets existants ?
- **Source** : session du 12/12/2026
- **Tag** : traité
- **Réponse** :
  > Tranché par l'utilisateur : (1) les `01..05` vont **dans** `_openkizuna/` (1 seul dossier kit par projet) · (2) le renommage `_meta` → `_openkizuna` s'applique à **TOUS les projets existants**.
  > *IA — 12/12 (exécution, WP-0112)* : **moteur** (PS+bash) : défaut `_openkizuna` + lecture **multi-noms** (`_openkizuna`/`_meta`/`_projet`, zéro-breaking) + `new`/`-doc`/`add`/`scan`/`statut`/`sync`/`remark`/`journal` multi-noms + textes + templates (lanceur/bootstrap) + installers + `op_sync.py` · **kit** (inception) : `git mv _meta _openkizuna` + les références actives (AGENT-projet · projet.md · READMEs · docs/ · methode/ · skills · .opencode · .gitignore · .assistant.config) · **migration** : les **26 projets** (github + gitlab) — `git mv` où tracké (openkizuna-organisation `7fb498a` · projet-personnel-3 `_projet`→`_openkizuna` + fusion `615ed73`), move sinon ; les phases dedans ; `meta_folder: _openkizuna` + `.gitignore` par projet · **tests sandbox verts** (new/-doc/retro-compat, parité PS+bash sur les racines réelles : 32 dossiers / 27 assistés) · l'historique méta garde « _meta » (pas de retouche du passé).

### 035 - L'organisation GitHub `openkizuna` : le core + les modules publics
- **Contexte** : session 13/12 — l'utilisateur déclare : « j'ai créé une organisation https://github.com/openkizuno pour rassembler openkizuno (core) et tout ses modules publics ». Vérification : l'org est d'abord créée sous le nom `openkizuno` (fin en `-no` — coquille du nom produit `openkizuna` tranché 11/12, journal 023) ; `openkizuna` était libre (404 vérifié) → **l'utilisateur a renommé l'org en `openkizuna`**.
- **Question** : (1) `openkizuno` = coquille ou volontaire ? (2) l'org accueille-t-elle le **core** (transfert du repo) en plus des modules publics ?
- **Source** : session du 13/12/2026
- **Tag** : traité
- **Réponse** :
  > (1) **Coquille** → l'org est renommée `openkizuna` (fait par l'utilisateur sur GitHub). (2) **Core + connecteurs publics** : l'org = le core (repo transféré) + les futurs repos de connecteurs WP-0111 ; les plugins sous licence (WP-0110) restent hors forge (git privé local). *(Question 13/12, 2 options validées.)*
  > *IA — 13/12 (exécution)* : **transfert du core** `Moosh-be/openkizuna` → `openkizuna/openkizuna` (API GitHub 202 + vérification `full_name` + branches `master`/`wp-0025`/`wp-0101-configure` suivies) · remote local ré-câblé (redirect auto de l'ancienne URL) · **6 références actives** mises à jour (`docs/guide.md` + `README.fr.md` ×2 + `README.en.md` = les liens « issue de suggestions » ; `WP-0063` L63 case repo cochée + note ; `WP-0099` L26 `github_repo`) · l'historique (logs 11/01, decisions) garde `Moosh-be/openkizuna` comme fait historique.

### 036 — Périodicité du rapport de résilience (WP-0116)
- **Contexte** : demande 14/12 (verbatim) : « examine le repo pour générer un document à proposer : la résilience actuelle de la solution. La question : qu'est-ce qu'openkizuna quand on n'utilise pas l'IA ? Le rapport devrait pouvoir être fait régulièrement — je ne sais pas encore comment le mener, mais ça devrait être de la maintenance du projet de pouvoir reproduire ce rapport régulièrement. » → **WP-0116** tracé (a-faire, moyenne, Suivi-Controle) ; position assistant posée dans le WP : le rapport doit être **généré par le moteur natif** (`kizuna resilience` PS+sh — sans IA, sans internet, le kit s'auto-mesure), l'IA le relit + l'archive (`_openkizuna/report/`) — un rapport de résilience produit par l'IA ne prouverait rien (c'est le point entier). 1ʳᵉ lecture 14/12 : socle data OK (102 commits · 522 MD · moteur 12 `Cmd-*` testés `statut`) · écart = `bootstrap.ps1`/`.sh` absents à la racine du kit (candidat d'amélioration n°1 du rapport).
- **Question** : quelle **périodicité** pour la réexécution du rapport (la proposition du WP = **mensuelle** — `[À confirmer]`) — et le **rappel** : rien (réexecution à la main) vs un mécanisme (hook `journal-watch`-style, commande `kizuna resilience --archive`) ?
- **Source** : session du 14/12/2026
- **Tag** : traité
- **Réponse** :
  > « on va dire une fois par mois » (14/12) → **périodicité = mensuel confirmée** (WP-0116) ; mécanisme de rappel = **à la main** pour l'instant (si la charge le justifie : hook `journal-watch`-style). *IA — 14/12 : tag → traité ; WP-0116 mis à jour (mensuel confirmé, « GO pour 036 » = le tracé du WP est validé).*

### 037 — L'entrée du kit : le nom + la structure (2 fichiers vs 1 + option) — TRANCHE 15/12
- **Contexte** : clarification utilisateur 14/12 (verbatim, transcription IA de la dictée) : « l'outil doit comprendre **deux fichiers de démarrage, deux shells de démarrage** — un pour la **configuration** de l'écosystème et un pour **l'utiliser**. Pour l'utiliser, ça devrait être **openkizuna** et pas `kizuna`. Pour la configuration, c'est en fait **le même outil avec une option pour configurer**, mais j'imagine bien un script de type `configure` qui permet de mettre en évidence cet appel-là en particulier. **L'alternative** : ne plus avoir qu'**un seul outil à la racine et une option configure**. Derrière, ça irait chercher **dans un sous-répertoire** le script dédié à l'activité. Il ne faut pas oublier que la configuration se fait via **un menu un peu dynamique avec beaucoup de paginations**, pour que ça apparaisse chaque fois sur **un écran et pas un long défilement**. » État du terrain (vérifié 14/12) : la racine a aujourd'hui **5 scripts** (`kizuna.ps1` · `kizuna.sh` · `configure.ps1` · `configure.sh` · `install.ps1` — plus `install.sh`/`install-windows.ps1` à vérifier) ; `configure` (WP-0101) = portail 11 panneaux qui **délègue** au wizard machine + `kizuna` ; le wizard machine a déjà des **paginées** `Ask-*` (WP-0107 en cours) ; le nom du wizard machine a déjà basculé une fois (journal 030 : `install` → à l'abandon en entrée, alias de `configure`) ; le nom produit **openkizuna** est tranché 11/12 (journal 023) mais le moteur s'appelle encore `kizuna.*`.
- **Question** : le nom + la structure de l'entrée — (1) **l'outil d'utilisation s'appelle `openkizuna`** (fichier `openkizuna.ps1`/`.sh` à la racine) et le moteur `kizuna.*` passe en **sous-répertoire** (délégation) ? (2) la **configuration** : **2 fichiers** (`openkizuna` + `configure`) vs **1 seul** (`openkizuna` + l'option `configure`) — avec dans les deux cas un **alias `configure`** qui met en évidence l'appel (l'alternative est posée, pas tranchée) ? (3) `install` : confirmée à l'abandon (journal 030) ou à vérifier (fichiers toujours présents) ? (4) la **pagination** du menu de configuration = critère du WP (un écran, pas un long défilement) ?
- **Source** : session du 14/12/2026
- **Tag** : traité
- **Réponse** :
  > **TRANCHE 15/12 (note quotidienne + réponses aux 6 questions du plan)** : (1) **Q1 confirmée** — l'outil d'utilisation = **`openkizuna`** à la racine, **+ le raccourci `okiz`** (verbatim : « à la racine j'ai un seul executable : openkizuna, et son raccourci okiz ») ; le **moteur passe en sous-répertoire `lib/`** (question 4 du plan : « lib/ c'est ok ») — `kizuna.*` reste valide le temps de la migration (pattern zéro-breaking 11/12) ; (2) **Q2 partiellement tranchée** — le **portail de configuration** = façade **`configure`** (conservée — décision 10/12) ; la question « 2 fichiers vs 1 fichier + option » **reste ouverte** pour le WP de l'entrée (elle se tranchera avec le premier prototype) ; (3) **Q3** — `install` reste à l'abandon en entrée (alias de `configure`, décision 10/12) — l'inventaire des 3 fichiers `install*` se fait dans le WP de l'entrée ; (4) **Q4 confirmée + élargie** — la **pagination (1 écran) + la boucle complète** (`clear → état → menu → choix → explication → action → résultat → retour menu`) = **contrat transverse à TOUS les menus** (pas seulement le menu de configuration) — décisions 15/12 (D7) + le feedback bootstrap du 15/12. ⇒ **WP-0117** : Q1/Q4 tranchées (consigné dans le WP) ; le périmètre s'étend aux **templates bootstrap** + à la **boucle complète** (pas seulement la pagination). *IA — 15/12 : tag → traité ; WP-0117 mis à jour ; décisions 15/12 (D2, D7).*

### 038 — Le repo préconfig : la 3ᵉ couche de config (remplace le fork de l'organisation)
- **Contexte** : feedback bootstrap 15/12 (point 3, verbatim) : « il m'a proposé openkizuna-rtbf mais ce fork doit disparaitre et devenir un repo "préconfig" c'est à dire un fichier config qui vient se mettre entre les valeurs par défaut d'okiz, et la config locale » + note quotidienne 15/12 (§ajouter les options : « ajouter un dossier de préconfiguration — propose des configs template partagées pour un groupe » + la cascade « Default → install locale → hiérarchie de workspace »). GO 15/12 (question 6 du plan, verbatim) : « on peut supprimer [le fork openkizuna-rtbf], on va faire un nouveau repo **openkizuna-default-config-rtbf** ». **Direction posée (décision 15/12 D5b)** : la Portée 2 (30/11 : « fork préconfiguré de l'organisation ») = **un repo de préconfig** (un fichier config, pas un fork de code) ; le core reste intouchable (13/12) ; le fork `openkizuna-rtbf` est supprimable.
- **Question** : les questions de conception du préconfig — (1) **le format du repo** : 1 fichier `openkizuna.config.md` à la racine (frontmatter + annotations, comme la config machine) ou plusieurs (1 par module, pour laisser les manifestes de module s'y greffer) ? (2) **où vit le pointeur** : dans la **config partagée du workspace** (`_openkizuna/registry/connexions.md` — clé `preconfig_git` ?) ou dans la config machine (chaque machine peut avoir un préconfig différent) ? (3) **l'ordre de fusion** : confirmé `défauts kit → préconfig → machine → workspace (arbre, le bas gagne)` ? (4) **le manifeste de module** : comment un `module.md` (13/12) s'y greffe — le préconfig déclare-t-il `modules = [...]` à la place du kit ?
- **Source** : session du 15/12/2026
- **Tag** : draft
- **Réponse** :
  >
