---
methode: "Scrum"
doc: "dossier"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — dossier de méthode (WP-0068) : synthèse du kit + recherche web"
---

# Dossier de méthode — Scrum

> **Ce que c'est** : le **framework agile le plus documenté au monde** — léger et immuable : il
> définit un nombre fixe de **responsabilités** (Product Owner, Scrum Master, Developers),
> d'**événements** (Sprint + 4 événements dans le Sprint) et
> d'**artefacts** (Product Backlog, Sprint Backlog, Increment) avec les **règles** qui les
> lient — et laisse les **pratiques internes** (comment on développe) à l'équipe. Dans le kit,
> Scrum est positionné sur le **produit** (WP-0045 : « Scrum pour la gestion de produit ») —
> il régit la **livraison incrémentale** d'un produit, pas la conduite de phase d'un chantier.
> **Statut dans le kit** : **place réservée** (WP-0045/0040) — pas encore de
> `referentiel*.md` dans `methode/Scrum/fr/` → **pas de templates, pas de skills générées** ;
> ce dossier est la 1ʳᵉ brique du dossier de méthode (WP-0068).

## 1. Guides officiels (FR/EN/autres)

| Ressource | Langue | Type | Lien | Licence | Note |
|---|---|---|---|---|---|
| **The Scrum Guide — November 2020** | EN (officiel) | Le guide officiel = la définition de Scrum | PDF : <https://scrumguides.org/docs/scrumguide/v2020/2020-Scrum-Guide-US.pdf> · Web : <https://scrumguides.org/scrum-guide.html> | **CC BY-SA 4.0** (K. Schwaber & J. Sutherland) | **< 13 pages** ; publiée sur **scrumguides.org** (site « brand neutral », indépendant de tout éditeur) ; note de fin : « Le framework Scrum est **immuable** ; implémenter seulement une partie de Scrum est possible, **le résultat n'est pas Scrum** » ; « Scrum est gratuit » |
| **Le Guide Scrum 2020 (traduction FR)** | FR | Traduction communautaire (**l'officiel reste l'EN**) | <https://scrumguides.org/docs/scrumguide/v2020/2020-Scrum-Guide-French.pdf> | CC BY-SA 4.0 | Traduction gérée par **Kamel Kaouech** (équipe FR) ; **directive Scrum.org inscrite dans la traduction : plusieurs termes NE SE TRADUISENT PAS** : *Scrum, Developers, Product Owner, Scrum Master, Sprint, Sprint Planning, Daily Scrum, Sprint Review, Sprint Retrospective, Increment, Definition of Done* → le vocabulaire Scrum du kit (FR) restera en anglais pour ces termes |
| Scrum Guide **2017** (EN + FR) | EN / FR | Version précédente | <https://scrumguides.org/docs/scrumguide/v2017/2017-Scrum-Guide-French.pdf> (FR) · <https://scrumguides.org/revisions.html> | CC BY-SA 4.0 | La version FR 2017 existe aussi (même équipe de traduction) ; **écart clé 2017→2020** : « 3 rôles » (PO / SM / Development Team) → **1 seul Scrum Team** avec 3 responsabilités ; ajout du **Product Goal** ; « self-organizing » → « **self-managing** » ; Planning en 3 sujets (Why/What/How) ; moins prescriptif |
| Scrum Guide **2010 / 2011 / 2013 / 2016** | EN (+ FR 2013) | Versions historiques | Historique complet : <https://scrumguides.org/revisions.html> · FR 2013 : <https://scrumguides.org/docs/scrumguide/v1/Scrum-Guide-FR.pdf> | CC BY-SA 4.0 | 1ʳᵉ version 2010 (publiée par **Cetera, Inc.** — l'éditeur historique du guide, visible sur les anciens PDFs) ; 2011 : ajout du « Grooming » ; 2013 : **Sprint Goal** + les **valeurs** (commitment, courage, focus, openness, respect) ; 2016 : les valeurs intégrées |
| **Manifeste pour le développement Agile de logiciels** (2001) | EN + **FR officielle** | Manifeste (4 valeurs + 12 principes) | FR : <https://agilemanifesto.org/iso/fr/manifesto.html> · EN : <https://agilemanifesto.org/> | Copie libre **intégrale** (notice du site) | 17 signataires, dont **Schwaber & Sutherland** (créateurs de Scrum) ; la traduction FR officielle est portée par le site (Club Agile Rhône-Alpes, A. Pierrel, B. Orsier, C. Deniaud + relecture) ; Scrum = l'un des héritiers directs du manifeste |
| The Scrum Papers (J. Sutherland, 2021) | EN | Compilation des papiers fondateurs | <http://jeffsutherland.com/scrumpapers.pdf> | © Jeff Sutherland (PDF libre en ligne) | Origines : 1ʳᵉ équipe Scrum (Easel, 1993) · 1ʳᵉ formalisation publique (OOPSLA'95, avec Schwaber) · Scrum Primer v1.2 ; utile pour **l'histoire**, pas pour les règles actuelles |
| **PM²-Agile Guide v3.0.1** (Commission européenne) | **EN + ES + FR** | **Le guide OFFICIEL de pont PM² ↔ agile** — sœur de PM² | FR : <https://op.europa.eu/en/publication-detail/-/publication/ed85debf-decc-11eb-895a-01aa75ed71a1> · site : <https://pm2.europa.eu/pm2-resources_en> | **CC BY 4.0** | La **référence UE** du pont : PM² + cycles itératifs (jours / itérations / releases) + Agile Project Core Team — **il existe en français** ; **c'est la ressource FR du pont PM²↔agile pour le kit** (Scrum pur = Scrum Guide ; le pont = PM²-Agile) — voir §10 |
| Livres de référence (non officiels) | EN | Livres | *Agile Software Development with Scrum* (Schwaber & Beedle, 2001) · *Agile Project Management with Scrum* (Schwaber, 2004) · *Software in 30 Days* (Schwaber & Sutherland, 2012) | © éditeurs | Compléments pédagogiques/entreprise ; **aucun n'est le guide officiel** — le seul texte normatif reste le Scrum Guide |
| « The New Software Development » (Cetera) | — | Livre cité dans la consigne WP-0068 | `[À confirmer]` | — | **Non retrouvé au web** sous ce titre exact (recherches « New Software Development » + Cetera + Schwaber : aucun résultat concordant) ; l'éditeur **Cetera** existe bien (éditeur des premiers Scrum Guides 2010-2011) — le titre exact reste à valider avant citation |

> **Règle de citation** : le Scrum Guide 2020 (CC BY-SA 4.0) est **réutilisable** dans le kit
> (attribution + partage dans les mêmes conditions) — c'est le seul texte officiel libre ;
> les traductions sont communautaires : citer la version EN comme source de vérité.

## 2. Récap des rôles

Les **3 responsabilités officielles** (Scrum Guide 2020 — « accountabilities » ; il n'y a
**qu'un seul Scrum Team**, pas de sous-équipes, pas de hiérarchie interne) :

| Rôle | Responsabilités clés (Scrum Guide 2020) |
|---|---|
| **Product Owner** | **Maximiser la valeur** du résultat ; **responsabilité unique** de la gestion du Product Backlog (contenu, ordre, transparence) ; faire le travail **clair et visible** |
| **Scrum Master** | **Efficacité du Scrum Team** ; **servant-leader** ; coach de l'équipe et de l'organisation dans l'adoption de Scrum ; service au PO (priorisation, adaptative planning) ; service à l'équipe (facilitation, **obstacles** (« impediments ») à retirer) ; service à l'organisation (adoption, pratiques courtes itérations, équipes Scrum of Scrums) |
| **Developers** (peu importe leur métier) | Livrer un **Increment** qui répond au critère de qualité ; créer le **Sprint Backlog** (le plan) ; s'entraider mutuellement ; **self-managing** (choisir qui, comment, quoi) ; cross-fonctionnels (l'ensemble des compétences suffit pour le travail du Sprint) |

Le Scrum Team est **généralement ≤ 10 personnes** (1 PO + 1 SM + les Developers)
(Scrum Guide 2020, § Scrum Team).

**Les « non-rôles » à ne pas confondre** (connaissance générale, corroborée par Scrum.org et le guide) :

- **Team lead / chef d'équipe** : **n'existe pas** dans Scrum — les Developers s'auto-organisent ;
  imposer un team lead = trahir la self-management (piège classique d'adoption).
- **Project manager / gestionnaire de projet** : **hors Scrum Team** — le guide 2020 ne définit
  pas de PM ; dans une organisation, le manager **supporte** l'équipe (c'est le rôle du SM
  d'aider l'extérieur à comprendre « quelles interactions sont utiles et lesquelles ne le sont
  pas ») ; un manager qui dirige l'équipe = antipattern (le SM n'est **pas** le manager des
  Developers).
- **Business analyst / architecte** : des Developers qui exercent leur métier ; pas de rôle
  séparé.

**Lien décision 27/11 (audit de collision)** — `_openkizuna/registry/decisions.md` :

- « **sprint / épique / feature** » = **proscrits** du vocabulaire **neutre** du kit →
  **réservés à Scrum** : « en collision, **le kit cède, la méthode garde son nom** ». Un
  chantier sous Scrum du kit parle donc **Sprint, Product Backlog, epic, feature** sans
  traduction ni substitution.
- Corroboration en plus : la **traduction FR officielle du Scrum Guide** impose de **ne pas
  traduire** Product Owner, Scrum Master, Developers, Sprint, … → la doc Scrum du kit (FR)
  écrit ces termes **en anglais** — la décision du kit et la directive du guide convergent.
- **Lien rôles templates** (décision 27/11 « les rôles = 2 types ») : les 3 responsabilités
  ci-dessus = le **vocabulaire des casquettes** fourni par la méthode → elles alimenteront le
  futur `methode/Scrum/fr/roles.md` (avec le RACI par défaut de chaque rôle sur les
  livrables — dimension 4 « casquette » du modèle dimensions, à concevoir en mode B).

## 3. Guide de mise en place

1. **Le guide ne donne PAS de recette d'adoption** — c'est un framework minimal
   (Scrum.org, blog « Getting a New Scrum Team Started (Part 1/2) » : « The Scrum Guide
   provides no reference or guidance on how to get started with Scrum »). Tout ce qui suit =
   **bonnes pratiques communautaires** (Scrum.org + connaissance générale), pas des règles.
2. **Commencer par UNE équipe** : 1 Scrum Team complet (1 PO + 1 SM + Developers
   cross-fonctionnels) + **1 produit** avec un **Product Goal** atteignable — pas une org
   entière d'un coup (le scale a sa propre boîte à outils : Nexus, SAFe — voir §10).
3. **Un Sprint de longueur fixe** (≤ 1 mois ; 2 semaines = la pratique dominante —
   <https://www.scrum.org/resources/blog/can-sprint-be-just-one-day-long>) ; le Sprint est le
   **conteneur** : tous les autres événements s'y déroulent ; un nouveau Sprint démarre
   **immédiatement** après la fin du précédent.
4. **Les 45 jours pour le 1ᵉʳ Sprint** : chiffre **récurrent** dans le discours d'adoption de
   Jeff Sutherland (1ʳᵉ livraison du 1ᵉʳ Sprint ≈ 45 jours de projet) — `[À confirmer]` : la
   source exacte (paper/talk) **n'a pas été retrouvée** au web lors de cette session ; le
   reprendre avant de le citer dans un template.
5. **Le Scrum Master = accélérateur d'adoption** : c'est le seul rôle dont le métier est
   « faire adopter le framework » — servant-leader de l'équipe + coach de l'organisation
   (Scrum Guide 2020, § Scrum Master : service au PO, à l'équipe, à l'organisation). Une
   équipe Scrum sans SM crédible (ni interne, ni coach externe) = adoption fragile
   (connaissance générale, cohérente avec Scrum.org).
6. **Pièges classiques** (connaissance générale + Scrum Guide 2020) :
   - **« ScrumButt »** : garder les rituels, virer les règles — la note de fin du guide est
     sans ambiguïté : « implementing only parts of Scrum is possible, **the result is not
     Scrum** » ;
   - **big design up front** : faire une phase d'architecture/conception lourde « avant le
     Scrum » — Scrum est un **framework empirique** (transparence, inspection, adaptation) ;
     le travail de conception **fait partie** des Sprints (les Developers le planifient dans
     le Sprint Backlog) ;
   - **Sprint = bar de Gantt** : « sprint fixed but delivery variable » — le guide 2020 a
     supprimé le langage de **commitment de scope** : l'équipe fait un **forecast** (prévision),
     le périmètre est **renégociable** avec le PO **avant** la fin du Sprint Planning ; le
     Sprint est un cadre de **cadence**, pas une ligne de production ;
   - **Product Owner absent** : sans PO unique responsable de la valeur, le backlog n'est pas
     ordonné → l'équipe « optimise » n'importe quoi (responsabilité **unique** = non
     délégable en deux, Scrum Guide 2020) ;
   - **le manager qui garde le contrôle** : SM perçu comme un nouveau chef, ou manager qui
     assigne les tâches aux Developers (le Sprint Backlog est **construit par** les Developers) ;
   - **équipe non cross-fonctionnelle** : dépendances externes au Sprint (QA, infra, UI…) =
     le Daily Scrum devient une réunion de coordination, pas de planification.
7. **Formation & certification** (prix vérifiés 2026, sources officielles) :

   | Famille | Organisme | Modèle | Prix / conditions | Source |
   |---|---|---|---|---|
   | **PSM I / II / III** (Scrum Master) | **Scrum.org** | **Test** (pas de cours requis) · à vie, **pas de renouvellement** | **$200 / $250 / $500** par tentative (I : 80 QCM / 60 min / 85 % ; II : 30 Q / 90 min / 85 % ; III : 24 questions d'essai / 150 min / correction par experts) | <https://www.scrum.org/assessments/professional-scrum-master-i-certification> (II/III : pages sœurs du même site) |
   | **PSPO I / II / III** (Product Owner) | Scrum.org | Test | $200 / $250 / $500 par tentative (mêmes modalités) | <https://www.scrum.org/professional-scrum-certifications> |
   | **CSM** (Certified ScrumMaster) | **Scrum Alliance** | **Cours obligatoire** 16 h (2 jours) avec un Certified Scrum Trainer + examen (50 Q / 1 h, 74 %, 2 tentatives incluses) | Prix **fixé par le formateur** (fourchette constatée Oct 2026 : ~$250 → ~$2 495) ; **renouvellement 2 ans** : 20 SEU + **$100** | <https://www.thescrumalliance.org/> (pages certifications CSM/CSPO) |
   | **SSM** (SAFe Scrum Master) | Scaled Agile | Test proctoré ou cours | ~$495 (examen seul) + renouvellement annuel ~$195 [À confirmer : vérifié via 2 revues tierces 2026, à recouper sur scaledagile.com] | <https://scaledagileframework.com/> |

   Historique des organismes : la **Scrum Alliance** est fondée en **2002** par Schwaber &
   Sutherland ; **Scrum.org** en **2009** par Ken Schwaber après son départ de la Scrum
   Alliance (source : <https://www.cio.com/article/220244/learning-scrum-an-empirical-approach-to-product-development.html>, 2014) — d'où 2 filiations de certifications
   parallèles (PSM ↔ CSM).

## 4. Artefacts & templates

### 4.1 Catalogue (en amont)

**Les 3 artefacts OFFICIELS** (Scrum Guide 2020) — chacun porte un **commitment** (les
3 « commitments » = value / quality / vision dans le langage courant) :

| Artefact officiel | Ce que c'est | Commitment (2020) |
|---|---|---|
| **Product Backlog** | Liste **ordonnée** et émergente des éléments de travail pour le produit ; **propriété unique du PO** ; la source du Sprint Backlog | **Product Goal** — l'objectif du produit vers lequel chaque Sprint avance |
| **Sprint Backlog** | Les éléments du Product Backlog choisis pour le Sprint + **le plan** (comment les livrer) ; **propriété des Developers** | **Sprint Goal** — le « why » du Sprint, objectif atteignable qui donne de la cohérence |
| **Increment** | Somme des « Done » du Product Backlog à la fin du Sprint ; doit répondre au critère de qualité (potentiellement livrable) ; si le Product Goal n'est pas atteint, le PO **re-négocie** le contenu | **Definition of Done (DoD)** — le critère de qualité partagé (pas une citation « Done » : un **engagement**) |

> Distinction à garder : **artefact officiel** (le guide) vs **pratique d'équipe** (le kit
> peut en proposer des templates). Les pratiques classiques **dérivées, non officielles** :

| Pratique d'équipe (non officielle) | Usage typique |
|---|---|
| **Backlog refinement / grooming** (sessions) | Rendre les PBI « Ready » avant le Sprint Planning (termes du guide 2013 : *refined*, *Ready*) |
| **Sprint Planning** (agenda Why/What/How) | L'événement officiel existe ; l'**agenda en 3 sujets** = pratique courante issue du guide 2020 |
| **Definition of Done** (checklist équipe) | L'engagement est officiel ; la **checklist écrite** est une pratique |
| **Retrospective canvas** (Start/Stop/Continue, 4L, …) | Le Sprint Retrospective est officiel ; les **formats** sont des pratiques (réf. : Derby & Larsen, *Agile Retrospectives* — préface par Schwaber) |
| **Burndown / burnup, story points, velocity** | Visuels de **mesure** — le guide 2011 ne les impose pas (exiger seulement que le travail restant soit connu quotidiennement et que la tendance vers la fin du Sprint se maintienne) |

### 4.2 Statut dans le kit

**Place réservée — 0 template aujourd'hui** : pas de `referentiel-*.md` dans
`methode/Scrum/fr/`, donc pas de catalogue de templates et pas de skills générées
(`tools/gen_skills.py` ne sait rien de Scrum). À distinguer d'emblée :

- la **doc du produit** (mode d'emploi, doc technique, prise en main…) est couverte par la
  méthode **Doc** ([`../../Doc/fr/referentiel-doc.md`](../../Doc/fr/referentiel-doc.md),
  templates `DOC-*.P`) — la doc est un **livrable par audience**, **pas** un artefact Scrum
  (l'Increment Scrum = du produit potentiellement livrable, dont la doc peut faire partie —
  voir §10) ;
- la **conduite du chantier** (gates, checklists, reporting) reste couverte par **PM²**
  ([`../../PM2/fr/referentiel-templates-PM2.md`](../../PM2/fr/referentiel-templates-PM2.md))
  tant que le chantier tourne sous PM² — un chantier **sous Scrum** piloterait son itération
  via le flux Scrum (voir §7, lien WP-0054).
- `[À confirmer]` : des templates « **sprint plan** » (Sprint Goal + plan de travail) /
  « **rétrospective** » / « **DoD** » entreraient-ils dans un futur
  `methode/Scrum/fr/referentiel-scrum.md` ? (à trancher en mode B — si oui, 1 skill par
  document, comme les autres méthodes).

### 4.3 Écarts = WPs de templates à créer

À définir en mode B (aucun tracé aujourd'hui — place réservée). Candidates naturelles
(dérivées du §4.1) : **Product Backlog** (registre ordonné PBI + Product Goal) · **Sprint
Backlog / Sprint plan** (Sprint Goal + plan) · **DoD** (checklist équipe) · **Retrospective**
(canvas + actions) · **Sprint Review** (Increment démo + feedback stakeholders). Chacune =
1 template + 1 skill générée, **si** le WP d'activation Scrum est tracé (suite WP-0045).

## 5. Skills « humaines » nécessaires

Par rôle (sources : Scrum Guide 2020 § accountabilities + pages « suggested reading »
Scrum.org <https://www.scrum.org/assessments/professional-scrum-master-i-certification>) :

- **Product Owner** :
  - **priorisation et arbitrage de valeur** (le backlog est **ordonné**, pas « priorisé » à la
    note : ordre = optimisation de la valeur, Scrum Guide 2011→2020) ;
  - **vision et formulation du Product Goal** (le « why » qui guide les Sprints) ;
  - **négociation** (avec l'équipe au Planning, avec les parties prenantes à la Review —
    « faire le travail clair et visible ») ;
  - **estimation / découpage** (rendre les PBI assez petits et transparents pour le
    refinement — pratique « Ready »).
- **Scrum Master** :
  - **facilitation** (planifier/animer les 4 événements, canvas rétro) ;
  - **coaching** (l'équipe d'abord, l'organisation ensuite — le SM est le **coach** du
    framework, pas le chef) ;
  - **retirer les obstacles** (« impediments ») — détecter, qualifier, escalader ;
  - **servant-leadership** (servir sans commander : influence sans autorité hiérarchique) ;
  - **conduite du changement** (accompagner managers et org — lien direct avec la méthode
    **GIH** du kit, qui couvre ce besoin en transversal).
- **Developers (équipe)** :
  - **cross-fonctionnalité** (l'ensemble des compétences de l'équipe suffit au travail du
    Sprint — sinon dépendances externes) ;
  - **self-management** (choisir qui / comment / quoi — pas d'assignation) ;
  - **négociation de la DoD** (le critère de qualité est **construit par l'équipe** et
    partagé, pas décrété) ;
  - **estimation collaborative** (forecast, points de story — pratique d'équipe) ;
  - **qualité embarquée** (tests, revues, pair programming — les pratiques internes restent
    au choix de l'équipe : c'est le principe de **légereté** du framework).

## 6. Outils opensource dédiés

| Outil | Usage | Licence | Lien | Note |
|---|---|---|---|---|
| **OpenProject** | Module **Scrum & Kanban** (boards) + Gantt, work packages, time tracking, wiki | **GPL-3.0** (Community) | <https://www.openproject.org/> · <https://github.com/opf/openproject> | **Le kit est déjà connecté** : artefacts = docs à importer, WPs = packages de travail (`op_id`, guide §5 connexions) ; le **MCP OpenProject est ciblé 17.9** (décision WP / AGENT-projet §3.3) — l'outil de référence pour un chantier Scrum assisté |
| **Taiga** | **Agile-first** : backlog, user stories + points, **sprints** (burn-down, vélocité), epics, Kanban | **MPL-2.0** (backend) + AGPL-3.0 (frontend) | <https://taiga.io/> · <https://github.com/taigaio/taiga> | L'outil le plus « Scrum by the book » de la liste (backlog/sprint/burndown/epics natifs) ; pas de Gantt ni de budget — pas de module de planification classique ; rythme de développement variable (à vérifier l'activité du repo avant adoption) |
| **Leantime** | Objectifs/canvases + kanban + tâches ; pensé pour des équipes **non techniques** | **AGPL-3.0** | <https://www.leantime.io/> · <https://github.com/Leantime/leantime> | Moins « Scrum pur » (pas de sprint mécanique) — utile pour le pilotage par objectifs au-dessus des Sprints |
| **Plane** | Issues + **Cycles (= sprints)** + Modules + Kanban — l'alternative opensource la plus proche de Jira/Linear | **AGPL-3.0** (Community Edition) | <https://plane.so/> · <https://github.com/makeplane/plane> | ~60 000 étoiles GitHub (constat Oct 2026) ; Community Edition sans limite d'utilisateurs ; les fonctionnalités avancées (SSO, …) sont en Commercial Edition (closed) |
| **Focalboard** | Boards simples (Trello-like) | AGPL-3.0 | <https://github.com/mattermost-community/focalboard> | ⚠️ **Non maintenu** — le dépôt indique que le projet n'est plus maintenu (constat recherche web 2026) : à n'adopter qu'avec une décision explicite de maintenance/migration (le repo historique est sous mattermost/focalboard) |
| **OpenSprint** (github.com/agileware/opensprint) | Sprint planning / tracker agile | — | `[À confirmer]` | **Repo introuvable (404)** lors de cette session (29/11/2026) ; le nom « OpenSprint » est pris par **plusieurs autres projets** (workflows IA, harness d'ingénierie — AGPL/MIT, aucun n'est le « agileware » initial) — à **re-tracer** avant de l'intégrer à cette table |
| **SuperProductivity** | Planning individuel, **board kanban**, timeboxing, time tracking ; import Jira/GitHub/GitLab/**OpenProject** | **MIT** | <https://github.com/super-productivity/super-productivity> | **Déjà connecté au kit** (`sp_id` : 1 WP = 1 tâche) ; « Scrum light » = le rythme individuel (daily + timeboxing) aligné sur un Sprint d'équipe — ce n'est **pas** un outil d'équipe Scrum |

## 7. Pratiques, métiers, compétences

**Pratiques associées** (les pratiques = des **outils d'action** dans le modèle dimensions du
kit, décision 27/11 : lien **doux** `recommandé_par`, jamais une dépendance) :

- **Daily standup** — citée **en tant que pratique** dans le kit (décision 27/11, dimension 5 :
  « pratique (RACI, SWOT, 5S, **standup**, pair programming, liberating structures…) ») — le
  **Daily Scrum** est l'événement officiel correspondant (15 min, même heure/même lieu) ;
- **Definition of Done** (checklist de qualité partagée — l'engagement officiel) ;
- **Backlog refinement / grooming** (rendre les PBI « Ready ») ;
- **Story mapping** (vue produit du backlog — pratique courante issue du monde agile, non
  officielle) ;
- **Pair programming** (pratique d'équipe citée par le kit dimension 5 ; technique interne) ;
- **Retrospective** (formats : Start/Stop/Continue, 4L, … — réf. Derby & Larsen) ;
- **Burndown / burnup, story points, velocity** (mesures de flux — pratiques non imposées
  par le guide) ;
- **Kanban** — **combinable** avec Scrum (le guide dit que Scrum « fonctionne bien comme
  conteneur pour d'autres techniques » ; Scrum.org a même une ligne de certification
  **Professional Scrum with Kanban (PSK I)** + guide « Scrum with Kanban » :
  <https://www.scrum.org/resources/scrum-kanban-hybrid>) — la WIP-limite Kanban est le
  complément naturel du Sprint.

**Métiers** (FR/EN usuels) : **Product Owner** (chef de produit orienté valeur) ·
**Scrum Master** (coach de l'équipe + de l'org) · **Développeur / Engineer** (tous métiers du
produit — le terme officiel « Developers » est volontairement large : « researchers,
analysts, scientists, and other specialists do the work » — Scrum Guide 2020).

**Lien WP-0054 (flux itératifs)** : le flux itératif Scrum est **déjà anticipé** par la
convention « phases = pointeurs de flux » — affichage canonique du compteur :
**`Flux-Scrum/Sprint-2`** (1 seul niveau de compteur, vs SAFe `Itération-3-Sprint-2`) —
voir [`../../../_openkizuna/backlog/WP-0054-phases-pointeurs-de-flux.md`](../../../_openkizuna/backlog/WP-0054-phases-pointeurs-de-flux.md) §2.4. Quand Scrum entrera dans `methode/`
avec un référentiel, **le flux Scrum = la position itérative « Sprint » + le compteur** —
c'est l'un des « 2ᵉ flux réel » que le WP attend (PM² = linéaire, Scrum = itératif).

## 8. Sources d'informations et sites de référence

| Source | URL | Valeur pour le kit |
|---|---|---|
| **Scrum Guides** (site officiel brand-neutral) | <https://scrumguides.org/> | **LA** source normative : guide EN + 30+ traductions (dont FR), historique des révisions — tout fait externe « règles » se cite ici |
| **Scrum.org** | <https://www.scrum.org/> | Organisme de certification **PSM/PSPO** (tests) ; bibliothèque de ressources (articles PST, séries « Scrum Guide 2020 Updates »), **Scrum Open** (QCM d'entraînement gratuit), annuaire des Professional Scrum Trainers |
| **Scrum Alliance** | <https://www.thescrumalliance.org/> | Organisme de certification **CSM/CSPO** (cours) ; événements (Global Scrum Gathering) ; SEU (renouvellements) — la 2ᵉ filiation de certifications |
| **Agile Manifesto** | <https://agilemanifesto.org/> | Le manifeste 2001 + 12 principes, **traduction FR officielle** — le socle value du kit (les 4 valeurs) ; Scrum en est l'héritier direct (2 signataires = les créateurs) |
| **Scrum Inc. — Jeff Sutherland** | <http://jeffsutherland.com/> | **The Scrum Papers** (2021, papiers fondateurs), Scrum Primer — l'histoire et les origines (Easel 1993, OOPSLA'95) |
| **Scrum Foundation** | <https://scrumfoundation.com/> | Non-profit de Sutherland ; héberge le Scrum Primer v1.2 (co-écrit avec Pete Deemer) — ressource communautaire |
| **Agile Alliance** | <https://www.agilealliance.org/> | Héritière du sommet Snowbird 2001 ; bibliothèque d'articles — ressource communautaire |
| **Communauté** | Reddit r/Scrum · meetup locaux (Global Scrum Gathering) `[À confirmer : à qualifier plus finement]` | Le niveau communautaire (pratiques d'équipe, formats de rétro, débats de lecture du guide) — utile pour les sections « pratiques » et « pièges » |

## 9. Skills & MCP « utiles »

### 9.1 Skills du kit (existantes) — aucune (place réservée)

Aucune skill `ap-scrum-*` aujourd'hui : pas de `referentiel*.md` Scrum → pas de génération
(`tools/gen_skills.py`). Le dossier de la sœur GIH montre le modèle attendu
(`[../../GestionImpactHumain/fr/dossier.md](../../GestionImpactHumain/fr/dossier.md)` : 1
referentiel → 1 skill par document, régénérées, jamais éditées à la main).

### 9.2 Candidates

- **1 skill par artefact officiel** (au moment de créer le référentiel Scrum) :
  `ap-scrum-product-backlog` · `ap-scrum-sprint-plan` · `ap-scrum-increment-dod` … (nommage
  à aligner sur la convention `ap-<méthode>-<doc>`) `[À confirmer]` ;
- **1 skill « sprint »** : piloter l'itération dans un chantier assisté — dérouler le cycle
  (Planning → Daily → Review → Rétro) sur le flux `Flux-Scrum` (WP-0054), mettre à jour le
  frontmatter du chantier (`phase: Sprint`, `compteur: N`) et le journal des échanges —
  `[À confirmer : périmètre exact à trancher en mode B]` ;
- **1 skill « adoption »** : le guide de mise en place (§3) comme checklist d'adoption
  (1 équipe d'abord, PO nommé, pièges) — `[À confirmer]`.

### 9.3 MCP « utiles »

État dans le kit (conventions AGENT-projet §3.3 + guide §5 connexions) :

- **OpenProject MCP** — **ciblé 17.9** (décision tracée dans le kit) : l'artefact Scrum par
  excellence côté outillage de chantier (module Scrum natif, §6) ;
- **Forge issues (GitHub / GitLab)** — le **Sprint Backlog = issues** : la ticketisation du
  backlog est **déjà** une connexion du kit (GitHub/GitLab Issues « ticketisation du
  backlog » — `docs/comment-commencer.md` §6) ; milestones = Sprints ;
- **MCP calendrier** (Google/Outlook) — programmer les **rituels** du Sprint (Daily à heure
  fixe, Review, Rétro — « tous les événements à la même heure et au même lieu »)
  `[À confirmer : pas de serveur calendrier actif dans le kit aujourd'hui]`.

## 10. Liens, redondances, contradictions avec les autres méthodes

**Position** : Scrum = **méthode de flux produit** (itératif, incrémental) — le kit le
positionne sur le **produit** (WP-0045). Le vocabulaire est **réservé** (décision 27/11 —
audit de collision : « en collision, le kit cède, la méthode garde son nom ») :
« **sprint / épique / feature** » sont **proscrits** du vocabulaire neutre du kit et
**réservés à Scrum/SAFe**.

| Méthode du kit | Articulation / redondance / contradiction |
|---|---|
| **PM2** | **Complémentarité, pas contradiction** : PM² = **phases à gates** (Lancement→Clôture, checklists RfP/RfE/RfC) ; Scrum = **itération** avec **Sprint Review** (délivrance **incrémentale** à chaque fin de Sprint, parties prenantes impliquées en continu). Frontière : le **gate PM²** valide la **conduite** du chantier (l'état des artefacts de gestion) ; la **Sprint Review** valide le **produit** (l'Increment). Un chantier peut tourner sous PM² **avec** un flux Scrum en Exécution (le WP-0054 le permet : `Flux-Scrum/Sprint-2` imbriqué) — `[À confirmer : ce cas hybride à trancher en mode B]`. **Le pont officiel existe** : le **PM²-Agile Guide v3.0.1** (Commission européenne, EN/ES/**FR**, CC BY 4.0 — <https://op.europa.eu/en/publication-detail/-/publication/ed85debf-decc-11eb-895a-01aa75ed71a1>, site <https://pm2.europa.eu/pm2-resources_en>) est la **sœur agile de PM²** : PM² + cycles itératifs (jours / itérations / releases) + **Agile Project Core Team** — PM² et l'agile **cohabitent** (par projets / par équipes), ce que le kit réutiliserait pour un chantier hybride |
| **SAFe** | **SAFe = le scale de Scrum** : une Itération SAFe **contient** des Sprints (`Itération-3-Sprint-2`, compteur imbriqué WP-0054) ; le vocabulaire « épique / feature / initiative » vient de SAFe — le kit les garde **réservés** (décision 27/11) |
| **Doc** | **Complémentarité sans recouvrement** : la **doc du produit** = livrable par audience (`DOC-*.P`, méthode **Doc**) — **pas** un artefact Scrum ; l'**Increment** Scrum = du produit potentiellement livrable, dont la doc peut être **une partie** (si le PO l'inscrit au backlog). Aucune contradiction : Doc = la manière de documenter, Scrum = le rythme de livraison |
| **PMFLEX** | **Deux ponts, même principe** (vérifiés au web) : (1) le pont **officiel UE** = le **PM²-Agile Guide v3.0.1** de la Commission européenne (EN/ES/**FR**, CC BY 4.0 — <https://op.europa.eu/en/publication-detail/-/publication/ed85debf-decc-11eb-895a-01aa75ed71a1>, <https://pm2.europa.eu/pm2-resources_en>) : PM² + cycles itératifs (jours / itérations / releases) + **Agile Project Core Team (A-PCT)** (Team Coordinator, Product Owner, Architecture Owner, Agile Team Members) = **PM² + un sous-ensemble de pratiques agiles**, pas Scrum pur ; (2) le pont **national DE** = le guide PMflex « **Agil** » (Bundesverwaltungsamt, v1.1 janvier 2026, <https://www.bva.bund.de/SharedDocs/Downloads/DE/Behoerden/Beratung/GrossPM/PMflex/01_Leitfaeden/PMflex-Agil-Leitfaden.pdf?__blob=publicationFile&v=4>) — **adaptation allemande** de ce même pont, **explicitement « créé sur la base du PM²-Agile Guide 3.0.1 de la Commission européenne, licencié CC BY 4.0 »**. Les deux font cohabiter PM² et agile **par projets / par équipes** ; la marque « PMflex » est déposée (le pont lui-même reste libre CC BY 4.0 via l'UE) |
| **PfM2 / PgM2** | **Niveaux d'empilement** : le portefeuille (PfM²) et le programme (PgM²) sont **au-dessus** du produit Scrum — le portefeuille/programme **soutient** le produit (décisions + budget, arbitrages) ; le Product Goal Scrum **dépend** des arbitrages du portefeuille ; pas de recouvrement de templates identifié — `[À confirmer]` |
| **GestionImpactHumain (GIH)** | **Transversal** : l'adoption Scrum est un **changement humain** (rôles nouveaux : PO/SM, rituels, culture self-management) → GIH s'applique au chantier qui passe en Scrum (GIH-01 plan, GIH-04 formation des rôles, GIH-05 résistances « on fait déjà comme ça ») — le Scrum Master et le change manager sont **deux casquettes différentes** qui peuvent coexister |
| **ITIL4 / prosci (slot)** | Pas d'articulation directe identifiée ; ITIL4 = le portefeuille ITSM/ESM au-dessus des produits — `[À confirmer]` |

**Aucune contradiction frontale identifiée** ; les 4 points `[À confirmer]` ci-dessus sont à
trancher en mode B (hybride PM²+Scrum, niveau de détail du flux Scrum, empilement
PfM²/PgM², ITIL4).
