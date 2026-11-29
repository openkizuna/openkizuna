---
methode: "Lean"
doc: "dossier"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — dossier de méthode (WP-0068) : synthèse du kit + recherche web ; Lean = lean manufacturing / lean management (origines Toyota Production System) — PAS « Lean » au sens agile (→ dossier SAFe)"
---

# Dossier de méthode — Lean (lean management)

> **Ce que c'est** : le **Lean** (lean manufacturing / lean management) est une **philosophie de
> management** + un **ensemble de pratiques** pour éliminer les **muda** (les pertes / le
> gaspillage — le prompt dit « gachi », terme non standard : le terme Lean courant est **muda**,
> le 7ᵉ des gaspillages étant le **muda du gaspillage des talents humains**) et maximiser la
> **valeur** pour le client. Origines : le **Toyota Production System (TPS)** (Kiichiro Toyoda,
> Taiichi Ohno, années 1930–1970) ; le terme « lean » est **coiné par l'équipe MIT** (Womack &
> Jones, programme IMVP) et popularisé par *The Machine That Changed the World* (1990).
> **Nuance** : « Lean » ≠ « **Lean-Agile** » — SAFe 4+ est « Lean-Agile » par construction,
> c'est une **fusion** de Lean + Agile (voir section 10) ; le « Lean » agile au sens strict
> (Lean Software Development, Poppendieck 2003, 12 principes) est traité au dossier **SAFe**
> (et en connaissance générale ici — pas dupliqué).
> **Statut dans le kit** : place réservée (WP-0040 — « LEAN » dans la liste des places
> réservées) ; **nuance** : le Lean est cité dans le kit comme **pratique** (décision 27/11,
> dimension 5 — « 5S » dans la liste des exemples de pratiques) — ce dossier le traite comme
> **méthode** (philosophie + pratiques) ; la frontière pratique / méthode est **floue** pour
> le Lean (la frontière est documentée dans la section 10).

## 1. Guides officiels (FR/EN/autres)

**Règle du kit** : il n'existe **pas de « guide officiel »** du Lean comme il y en a pour PM²
(APMP) ou PRINCE2 (AXELOS) — le Lean est une **philosophie** + un **corpus de pratiques**, pas
une méthode **standardisée** par un organisme. Le kit applique la règle **marque blanche**
(WP-0068) : les références ci-dessous sont **citées** (nom + lien), **jamais copiées** ;
seul le contenu du kit est sous CC BY-SA 4.0.

| Ressource | Langue | Type | Lien | Licence | Note |
|---|---|---|---|---|---|
| *The Machine That Changed the World* — Womack, Jones & Roos (1990, Macmillan) | EN | Livre fondateur | <https://lean.org/store/book/the-machine-that-changed-the-world> | © Macmillan | 1ʳᵉ popularisation du TPS ; équipe MIT (IMVP) — c'est ce livre qui a **coiné le terme « lean »** (source : <https://www.lean.org/explore-lean/a-brief-history-of-lean/>) |
| *Lean Thinking: Banish Waste and Create Wealth* — Womack & Jones (1996, Simon & Schuster) | EN | Livre de référence | <https://lean.org/store/book/lean-thinking-2nd-edition> | © Simon & Schuster | Distille le Lean en **5 principes** (spécifier la valeur, identifier le flux de valeur, faire flow, introduire le tirage, viser la perfection) — la numérotation « 12 principes » ne vient **pas** de Womack & Jones (voir note ci-dessous) |
| *The Toyota Way: 14 Management Principles* — Jeffrey Liker (2004, McGraw-Hill) | EN | Livre de référence | <https://en.wikipedia.org/wiki/The_Toyota_Way> · <https://www.leaneast.com/toyota-way> | © McGraw-Hill | Le livre de référence le plus cité sur le **Toyota Way** — **Liker** (pas Womack) ; les 2 piliers : respect pour les gens + amélioration continue ; les 14 principes |
| *The Lean Enterprise: How Corporations Can Innovate Like Startups* — Womack (2014, Wiley) | EN | Livre | <https://wiley.com/en-us/The+Lean+Enterprise%3A+How+Corporations+Can+Innovate+Like+Startups-p-9781118854006> | © Wiley | L'innovation à la manière des startups (DevOps, high-value innovation) — **sous-titre vérifié** : « How Corporations Can Innovate Like Startups » (l'option « Global Competition » du brief n'a pas été trouvée — c'est le sous-titre du livre de **2014**) |
| *Lean: From Practice to Frontiers* — Liker (2004, McGraw-Hill) | EN | Ouvrage | `[À confirmer : vérifié seulement en connaissance générale — à citer avec la couverture de l'éditeur]` | © McGraw-Hill | Liker, même auteur que *The Toyota Way* ; **attention à ne pas confondre** avec *The Toyota Way* (2004) |
| Les **5 principes** du Lean (Womack & Jones, *Lean Thinking* 1996) | EN | Principes (cités) | <https://www.lean.org/explore-lean/a-brief-history-of-lean/> | © LEI (site, accès libre) | La synthèse la plus stable : (1) spécifier la valeur, (2) identifier le flux de valeur, (3) faire flow en continu, (4) introduire le tirage (pull), (5) viser la perfection (source : lean.org « A Brief History of Lean ») |
| Le **Lean Transformation Framework** (LTF) — 5 questions | EN | Cadre officiel LEI | <https://www.lean.org/explore-lean/the-lean-transformation-framework/> | © LEI (site, accès libre) | Le cadre de transformation **actuel** du LEI : 5 questions fractales (but, travail, capacités, système de management, pensée de base) — à distinguer du « Hoshin Kanri » (section 3) |
| *Lean Lexicon* (6ᵉ éd.) — Lean Enterprise Institute | EN | Lexique officiel | <https://www.lean.org/store/book/lean-lexicon-6th-edition> | © LEI | Le lexique de référence du vocabulaire Lean (gemba, value stream, …) ; pages « Lexicon Terms » libres sur lean.org : <https://www.lean.org/explore-lean/lexicon-terms/> |
| Les outils Lean (5S, Kanban, VSM, Kaizen, Poka-Yoke, Gemba Walk) | EN | Pratiques (citées) | <https://www.lean.org/explore-lean/operations/> | © des éditeurs | Le LEI structure ses contenus par **domaines** : Operations · Lean Product & Process Development · Administration & Support · Problem-Solving · Coaching · Executive Leadership · Line Management |

> **Note « 12 principes »** : le brief initial citait « les 12 principes de Lean (Womack &
> Jones) » — **la recherche web ne confirme pas cette numération** chez Womack & Jones. Ce qui
> existe : (1) les **5 principes** de *Lean Thinking* (1996) — la numérotation la plus stable ;
> (2) les **14 principes** de *The Toyota Way* (Liker, 2004) ; (3) les **12 principes du Lean
> Development** de **Poppendieck & Poppendieck** (2003, *Lean Software Development*) et de
> **Robert Charette** — ceux-ci relèvent du **Lean-Agile** (→ dossier SAFe). Le dossier Lean
> retient la numérotation **5 + 14** ; la « 12 » du brief est **à confirmer** (elle ne provient
> probablement pas de Womack & Jones). `[À confirmer : la source exacte des « 12 principes »
> du brief]`

## 2. Récap des rôles

Le Lean **ne définit pas de rôles formels** — c'est une **philosophie de management**, pas un
cadre de gouvernance avec une matrice de rôles. Les rôles ci-dessous sont les **rôles usuels**
du domaine (connaissance générale — sources : LEI, lean.org, leanblog.org) :

| Rôle du domaine | Responsabilité (connaissance générale) | Livrables associés |
|---|---|---|
| **Lean Leader** (le dirigeant qui porte la transformation) | Porter la vision du Lean, allouer les ressources, modéliser les comportements (gemba walk, A3) — « les leaders qui font le Lean » | Le « True North » (le but, le Hoshin Kanri), les revues de management |
| **Lean Facilitator / Continuous Improvement Manager (CIM)** | Animer l'amélioration continue : former, coacher, organiser les événements Kaizen, suivre les indicateurs | Les plans Kaizen, les rapports d'événements, les tableaux de suivi |
| **Lean Champion** (le porteur local de la transformation) | Porteur du Lean **dans** une équipe / un atelier / un service ; influence informelle, démonstration au quotidien | Les résultats d'amélioration locaux, les « best practices » de terrain |
| **Gémba** (le lieu réel) | Le **lieu** où le travail se fait — pas un rôle mais un **concept** : le gemba walk = aller **sur le terrain** observer le flux réel | La check-list de gemba walk, les notes d'observation |

> **Attention** : « Gémba » n'est **pas un rôle** mais un **lieu** — le « gemba walk » est la
> **pratique** d'aller y observer (section 5). Le vocabulaire des casquettes du Lean est **plus
> flou** que celui de PM²/PRINCE2 car le Lean est une **philosophie**, pas une méthode — le
> vocabulaire des casquettes est **fourni par la méthode active** (décision 27/11) ; pour un
> chantier sous Lean, il faut **déclarer** ses casquettes (le kit ne les fournit pas
> nativement) `[À confirmer : le vocabulaire exact à retenir pour le `roles.md` Lean du kit]`.

## 3. Guide de mise en place

Comment une équipe / organisation met en place le Lean avec le kit :

1. **Quand l'activer** : le Lean s'active **en continu** (l'amélioration continue est le cœur
   de la philosophie) — potentiellement **dès la phase Lancement** d'un projet et **tout au
   long** de sa vie. **Pas** un « avant / après » comme PM² : le Lean est un **état**, pas une
   séquence. `[À confirmer : le point d'entrée exact dans un projet assisté]`
2. **Les pratiques fondatrices** (les « briques ») :
   - **Hoshin Kanri** (le déploiement stratégique) : aligner la vision (True North) sur les
     objectifs annuels et les actions du terrain ;
   - **Value Stream Mapping (VSM)** : cartographier le flux de valeur (état actuel + état
     futur) — le diagnostic de base ;
   - **Gemba Walk** : aller **sur le terrain** observer le flux réel (pas de décision sans
     observation) ;
   - **5S** (Seiri, Seiton, Seiso, Seiketsu, Shitsuke) : le rangement, l'organisation ;
   - **Kaizen** : l'amélioration continue par **petits pas** (événements Kaizen, cercles de
     qualité) ;
   - **Kanban** : le tirage (pull) — la visualisation du flux de travail ;
   - **A3 Thinking** : la feuille A3 — le problème, l'analyse, la solution, le plan d'action
     (1 page) ;
   - **Poka-Yoke** : la prévention d'erreur (le « fool-proofing »).
3. **Le Lean Transformation Framework (LTF)** — le cadre **actuel** du LEI (5 questions
   fractales, source : <https://www.lean.org/explore-lean/the-lean-transformation-framework/>):
   1. Quel est le **but** (value-driven purpose) ?
   2. Quel est le **travail** à faire ?
   3. Quelles **capacités** sont requises ?
   4. Quel **système de management** (organisation + comportements leaders) est requis ?
   5. Quelle **pensée de base** (mindsets, assomptions) est requise ?
   → Les 5 questions s'appliquent **à tous les niveaux** (CEO → opérateur) : c'est le
   « fractal » du Lean.
4. **Coûts** : le Lean n'a **pas de coût de licence** (c'est une philosophie libre) ; les
   **formations** existent (Lean Six Sigma Green/Black Belt — voir le dossier **Lean6Sigma** en
   parallèle, **pas dupliqué ici**) ; le LEI propose des cours (Lean Management Program,
   Lean Product & Process Development, …) — **payants** (`[À confirmer : les tarifs]`).
5. **Pièges classiques** (connaissance générale) :
   - adopter les **outils** sans la **philosophie** (« 5S = ranger les bureaux ») ;
   - faire du **Lean** par **décret** (top-down) sans le gemba ;
   - confondre **Lean** et **Lean-Agile** (SAFe) — voir section 10 ;
   - **ne pas consolider** (l'amélioration « repart » sans système de management — c'est la
     question 4 du LTF).

## 4. Artefacts & templates

### 4.1 Catalogue (en amont)

Les **artefacts** usuels du Lean (connaissance générale — pas de catalogue officiel numéroté,
à la différence de PM²) :

| Artifact | Pratique associée | Description (connaissance générale) |
|---|---|---|
| **VSM** (Value Stream Map) | VSM | La cartographie du flux de valeur (état actuel + état futur) — l'artefact **le plus iconique** du Lean |
| **5S** (le plan de rangement) | 5S | Le plan d'organisation du poste de travail (les 5 S) |
| **Kanban** (le tableau de tirage) | Kanban | Le tableau visuel du flux (colonnes : À faire / En cours / Fait) + les cartes de tirage |
| **Kaizen** (le plan d'amélioration) | Kaizen | Le plan d'amélioration (problème, causes, actions, suivi) — souvent 1 page A3 |
| **A3** (la feuille A3) | A3 Thinking | Le problème, l'analyse, la solution, le plan d'action — **1 page** (le standard de résolution de problème du Lean) |
| **Hoshin Kanri** (le plan de déploiement stratégique) | Hoshin Kanri | L'alignement vision → objectifs → actions (le « deployment » stratégique) |
| **Gemba Walk** (la check-list de terrain) | Gemba Walk | La check-list d'observation du flux réel sur le terrain |
| **Poka-Yoke** (le plan de prévention d'erreur) | Poka-Yoke | Le plan de prévention d'erreur (détection + prévention) |

### 4.2 Statut dans le kit

| Artifact | Template dans `methode/Lean/fr/` | Skill `ap-lean-*` |
|---|---|---|
| VSM / 5S / Kanban / Kaizen / A3 / Hoshin / Gemba / Poka-Yoke | **0 template** (place réservée) | **0 skill** |

- **Place réservée** : le dossier `methode/Lean/fr/` est créé **par ce fichier** ; il n'y a
  **pas encore de templates** ni de référentiel.
- **Nuance** : le Lean est cité dans le kit comme **pratique** (décision 27/11 — « 5S » dans
  la liste des exemples de pratiques) — ce dossier le traite comme **méthode** ; la frontière
  pratique / méthode est **floue** pour le Lean (documentée en section 10).
- `[À confirmer]` : des templates « VSM » / « 5S » / « Kanban » entreraient-ils dans un futur
  `methode/Lean/fr/` ? (le kit applique la règle **marque blanche** : pas de texte officiel
  copié — les templates seraient **maison**, inspirés par les pratiques) `[À confirmer :
  trancher en mode B]`.

### 4.3 Écarts = WPs de templates à créer

À définir en mode B — `[À confirmer]` :
- **1 template « A3 »** (le problème, l'analyse, la solution, le plan d'action) — l'artefact
  le plus **réutilisable** dans un projet assisté `[À confirmer]` ;
- **1 template « Kaizen »** (le plan d'amélioration) — idem `[À confirmer]` ;
- **1 template « VSM »** (la cartographie du flux de valeur) — plus complexe (diagramme)
  `[À confirmer]` ;
- **1 template « Hoshin Kanri »** (le déploiement stratégique) — plus rare dans un projet
  `[À confirmer]`.

## 5. Skills « humaines » nécessaires

Les **skills clés** du Lean (connaissance générale — sources : LEI, lean.org, leanblog.org) :

- **Gemba Walk** (aller sur le terrain, observer le flux réel) : **la** skill du Lean — sans
  gemba, pas de Lean ;
- **Kaizen** (l'amélioration continue — le « petit pas ») : la discipline de l'amélioration
  par petites itérations ;
- **5S** (le rangement, l'organisation) : l'organisation du poste de travail ;
- **VSM** (la cartographie du flux de valeur) : le diagnostic du flux ;
- **Kanban** (le tirage, la visualisation) : la gestion du flux par tirage ;
- **Poka-Yoke** (la prévention d'erreur) : le « fool-proofing » ;
- **Hoshin Kanri** (le déploiement stratégique) : l'alignement vision → objectifs → actions ;
- **A3 Thinking** (la résolution de problème structurée) : le problème, l'analyse, la
  solution, le plan d'action — 1 page.

> **Note** : le **coaching** est une compétence **clé** du Lean (le LEI a un domaine entier
> « Coaching ») — le Lean se **transmet** par le coaching (le leader qui coach l'équipe sur le
> gemba), pas par la formation seule.

## 6. Outils opensource dédiés

**Constat honnête** : le Lean n'a **pas d'outil dédié** opensource (la philosophie est libre,
les outils sont **génériques**). Le kit se positionne là : **les templates Markdown du kit
SONT l'outil**, complétés par des outils génériques :

| Outil | Usage | Licence | Lien | Note |
|---|---|---|---|---|
| **Le kit lui-même** (templates Lean + skills IA) | A3, Kaizen, Hoshin, … | CC BY-SA 4.0 (contenu) | (ce repo) | L'outil dédié du kit ; aucune licence tierce |
| **draw.io** (diagrams.net) | VSM (cartographie du flux) | **Apache 2.0** | <https://github.com/jgraph/drawio> · <https://app.diagrams.net> | L'outil opensource de diagramme — le VSM s'y dessine naturellement (source : <https://drawio.com/docs/about>) |
| **Miro** | VSM, kanban visuel | © (SaaS, pas opensource) | <https://miro.com> | Le SaaS le plus utilisé pour le VSM ; **pas opensource** |
| **Visio** | VSM | © (SaaS, pas opensource) | <https://www.microsoft.com/en-us/microsoft-365/visio> | Le SaaS historique du VSM ; **pas opensource** |
| **Lucidchart** | VSM | © (SaaS, pas opensource) | <https://www.lucidchart.com> | Le SaaS de diagramme ; **pas opensource** |
| **Tableaux physiques / kanban papier** | 5S, kanban | — | — | Le Lean est **physique** par nature : les tableaux kanban en carton, les étiquettes 5S, … |

`[À confirmer : si des outils opensource dédiés Lean existent (recherche non exhaustive)]`

## 7. Pratiques, métiers, compétences

**Pratiques du domaine** (connaissance générale — aucune n'est « copiée » dans le kit,
seulement référencée) :
- **5S** (Seiri = trier, Seiton = ranger, Seiso = nettoyer, Seiketsu = standardiser,
  Shitsuke = discipline) ;
- **Kanban** (le tirage, la visualisation) ;
- **VSM** (Value Stream Mapping — la cartographie du flux de valeur) ;
- **Kaizen** (l'amélioration continue — le « petit pas ») ;
- **Poka-Yoke** (la prévention d'erreur) ;
- **Gemba Walk** (aller sur le terrain) ;
- **Hoshin Kanri** (le déploiement stratégique) ;
- **A3 Thinking** (la résolution de problème structurée — 1 page) ;
- **Standardized Work** (le travail standard) ;
- **Andon** (la signalisation d'anomalie — le « pull cord »).

**Métiers** (FR/EN) :
- **Lean Leader** (le dirigeant qui porte la transformation) ;
- **Continuous Improvement Manager (CIM)** / **Lean Facilitator** ;
- **Lean Champion** (le porteur local) ;
- **Consultant Lean** / **coach Lean** (le domaine a un fort tissu de consultants).

**Compétences clés** (recoupement des sources) :
- **observer** le flux réel (gemba) ;
- **coacher** une équipe à l'amélioration continue ;
- **cartographier** un flux de valeur (VSM) ;
- **déployer** une vision stratégique (Hoshin Kanri) ;
- **structurer** un problème en 1 page (A3 Thinking) ;
- **prévenir** l'erreur (Poka-Yoke) ;
- **standardiser** le travail (Standardized Work).

**Liens** : le Lean est **complémentaire** à **Lean6Sigma** (voir le dossier en parallèle —
le Lean = la philosophie, le Six Sigma = la méthode de réduction de la variabilité) et à
**SAFe** (voir le dossier SAFe — SAFe 4+ est « Lean-Agile » par construction, c'est une
**fusion** de Lean + Agile).

## 8. Sources d'informations et sites de référence

| Source | URL | Valeur pour le kit |
|---|---|---|
| **Lean Enterprise Institute (LEI)** — lean.org | <https://www.lean.org/> | L'institution **fondatrice** du Lean (Womack, 1997) ; « Explore Lean » (What is Lean? · The Lean Transformation Framework · A Brief History of Lean · Lexicon Terms) — **le site de référence** |
| **The Lean Post** (blog LEI) | <https://www.lean.org/the-lean-post/> | Les articles de référence (Hoshin Kanri, Lean Transformation, …) |
| **leanblog.org** (Jim Womack + équipe) | <https://leanblog.org/> | Le blog **historique** de Womack (interviews, articles) — ex. « Jim Womack on The Machine That Changed the World, Revisited » (2007) |
| **The Toyota Way** (Wikipedia) | <https://en.wikipedia.org/wiki/The_Toyota_Way> | Le résumé du livre de Liker (2004) + les 14 principes |
| **Leanblog / lean.org — Hoshin Kanri** | <https://lean.org/the-lean-post/articles/aligning-goals-and-actions-insights-into-hoshin-kanri/> | L'article de référence sur le Hoshin Kanri (Howell, Womack, Murphy, Reich) |
| **SAFe — Lean-Agile Mindset** | <https://framework.scaledagile.com/lean-agile-mindset-safe-core-values-safe-principles> | La définition de « Lean-Agile » par SAFe (Lean Thinking + Agile Manifesto) — le lien vers le dossier SAFe |
| **draw.io (diagrams.net)** | <https://github.com/jgraph/drawio> | L'outil opensource pour le VSM (Apache 2.0) |
| **Lean Global Network** | <https://www.lean.org/about-lei/lean-global-network/> | Le réseau mondial des Lean Institutes (charter 2007) — les variantes locales |
| **Wikipedia — Lean Thinking** | <https://en.wikipedia.org/wiki/Lean_thinking> | Le résumé de l'historique + les principes |

> **Note licence** : toutes ces sources sont **citées** (nom + lien) ; **aucun texte n'est
> copié** dans le kit (règle marque blanche, WP-0068). Seul le contenu du kit est sous
> CC BY-SA 4.0.

## 9. Skills & MCP « utiles »

### 9.1 Skills du kit (existantes) — aucune

Aucune skill `ap-lean-*` n'existe encore (place réservée).

### 9.2 Candidates

- **1 skill « A3 »** (la feuille A3 — le problème, l'analyse, la solution, le plan d'action) —
  l'artefact le plus réutilisable `[À confirmer]` ;
- **1 skill « VSM »** (Value Stream Mapping — l'artefact le plus iconique) `[À confirmer]` ;
- **1 skill « 5S »** (le plan de rangement) `[À confirmer]` ;
- **1 skill « Kaizen »** (le plan d'amélioration) `[À confirmer]` ;
- **1 skill « Gemba Walk »** (la check-list de terrain) `[À confirmer]`.

### 9.3 MCP « utiles »

État dans le kit : **idée** (pas de serveur MCP actif pour Lean). Côtés à considérer :
- **MCP de calendrier** (ICS) — programmer les événements Kaizen, les gemba walks `[À confirmer]` ;
- **MCP OpenProject** — les WPs d'amélioration continue (1 Kaizen = 1 WP) `[À confirmer]` ;
- **MCP Obsidian REST** — le VSM comme diagramme dans le vault `[À confirmer]`.

## 10. Liens, redondances, contradictions avec les autres méthodes

**Position transversale** : le Lean est **transverse** — il s'applique à **tout** (projet,
processus, organisation, service, administration) ; il n'est **pas** une méthode de flux
(pas de phases, pas de gates) — c'est une **philosophie de management** + un **corpus de
pratiques**. Le vocabulaire est **audité** (décision 27/11 : « en collision, le kit cède, la
méthode garde son nom ») : les termes Lean (gemba, kaizen, 5S, …) n'entrent **pas** dans le
vocabulaire neutre du kit.

| Méthode du kit | Articulation / redondance | Statut |
|---|---|---|
| **SAFe** | **La nuance la plus importante** : SAFe 4+ est « **Lean-Agile** » par **construction** — c'est une **fusion** de Lean + Agile. Le « **Lean-Agile Mindset** » de SAFe = la combinaison de **Lean Thinking** + **Agile Manifesto** (source : <https://framework.scaledagile.com/lean-agile-mindset-safe-core-values-safe-principles>). Les **pratiques Lean** (Kaizen, 5S, VSM, Kanban, A3) sont **intégrées** dans SAFe (le « Lean Thinking » est l'un des **10 principes Lean-Agile** de SAFe). **Redondance** : les outils Lean (5S, Kanban, VSM) sont **utilisés** dans SAFe — le dossier SAFe doit les **référer** ici (pas dupliquer). **Frontière** : le Lean = la **philosophie** (manufacturing, services, administration) ; SAFe = le **cadre** (software / systèmes, scaling) — les deux coexistent, SAFe **réfère** au Lean pour la philosophie |
| **Lean6Sigma** | **Le lien le plus direct** : le Lean est la **philosophie**, le Lean6Sigma est la **méthode** (Lean + Six Sigma) — voir le dossier Lean6Sigma en parallèle ; **pas dupliqué** ici (les certifications Green/Black Belt → dossier Lean6Sigma) |
| **PM2 / PRINCE2 / PMP** | **Complémentarité transversale** : le Lean s'applique à **tout** (projet, processus, organisation) ; les **contradictions** : le Lean est **continu** (l'amélioration continue — pas de « fin ») vs PM²/PRINCE2 sont **par phases** (les gates) — le Lean n'a **pas** de gates, il a des **revues** (le Hoshin Kanri, le Kaizen, le gemba walk) ; `[À confirmer : l'articulation exacte dans un projet assisté PM²]` |
| **PfM2 / ITIL4 / GestionImpactHumain / Doc** | **Complémentarité** : le Lean s'applique au **portefeuille** (PfM² — l'amélioration continue des chantiers), aux **processus IT** (ITIL4 — le Lean est l'un des principes ITIL4), à la **conduite du changement** (GIH — le Lean est une transformation de management → GIH s'applique) ; **Doc** : le Lean est **transverse** aux documents (pas de document Lean spécifique) `[À confirmer : les cas d'usage exacts]` |
| **Scrum / PMFLEX / PgM2** | Places réservées dans le kit (WP-0068) — pas de dossiers encore ; l'articulation Lean ↔ chacune = « couche transversale » (à compléter quand les dossiers existeront) |

**La frontière pratique / méthode (floue pour le Lean)** : le kit définit (décision 27/11,
dimension 5) : « **pratique** = un outil invocable à la demande, **pas une méthode** (une
méthode prescrit un flux, une pratique est un outil d'action sans flux) ». Le Lean est **à la
fois** : (1) une **pratique** (5S, Kanban, VSM, Kaizen — des outils invocables) ; (2) une
**méthode** (la philosophie + le LTF — un flux de transformation). La frontière est **floue**
parce que le Lean est une **philosophie** qui **contient** des pratiques — c'est l'inverse de
PM² (une méthode qui **utilise** des pratiques). **Proposition** : le dossier Lean traite le
Lean comme **méthode** (la philosophie) ; les **pratiques** (5S, Kanban, …) restent invocables
comme **pratiques** (dimension 5) — le lien méthode est **doux** (`recommandé_par: Lean`).
`[À confirmer : trancher en mode B]`.

**Aucune contradiction identifiée à ce stade** ; les points `[À confirmer]` ci-dessus sont les
seuls à trancher en mode B.
