# _meta/registry/journal-echanges.md — Journal des échanges (réponses différées)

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
- **Tag** : draft
- **Réponse** :
  >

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
- **Tag** : draft
- **Réponse** :
  >

### 024 — L'espace « pratiques » : la liste citée + « *OK »
- **Contexte** : le rappel 03/12 du but de l'auxiliaire élargit le périmètre aux **outils/pratiques** (au-delà des méthodes) — candidats cités verbatim : **Management 3.0** · **Liberating Structures** · **BABOK** · **« *OK »** · … (liste ouverte). Note : les 3 premiers sont **propriétaires** (Management 3.0 © Appelo · Liberating Structures © Hendriks/Roffe-Senderson · BABOK © IIBA) → ils exemplifient la clause « propriétaire **à la discrétion du gestionnaire de la licence** » (pattern existant WP-0051 : slot « avec licence » — **référé, pas développé**). La **pratique** = dimension 5 (décision 27/11 : outil d'action **sans flux** — RACI, SWOT, 5S, standup…) ; le modèle des dimensions = **WP-0062** (a-faire).
- **Question** : cette liste est-elle le **premier noyau** de l'espace « pratiques » du kit (les méthodes restant les flux) ? Et **« *OK »** = ? (OKR ? Lean OK ? autre — verbatim, à ne pas deviner)
- **Source** : session du 03/12/2026
- **Tag** : draft
- **Réponse** :
  >