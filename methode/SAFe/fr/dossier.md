---
methode: "SAFe"
doc: "dossier"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — dossier de méthode (WP-0068) : synthèse du kit + recherche web"
---

# Dossier de méthode — SAFe (Scaled Agile Framework)

> **Ce que c'est** : SAFe® (Scaled Agile Framework, © Scaled Agile, Inc., fondateur Dean Leffingwell) est le framework de mise à l'échelle agile/Lean le plus déployé au monde — un **modèle opérationnel** (operating model) qui orchestre des équipes agiles en **trains (ART — Agile Release Train)** synchronisés par cadence, avec **5 niveaux de la Big Picture** (Team → Program → Large Solution → Portfolio → Enterprise) combinés en **4 configurations** (Essential = Team+Program · Large Solution · Portfolio · Full = tous les niveaux). Le fondement = le **Lean-Agile mindset** (4 valeurs + 10 principes immuables), le budget à flux continu (Lean Budgets / Value Stream Funding), et la planification synchrone (PI Planning). Version courante : Scaled Agile ne met plus en avant de numéro — le framework s'appelle **« Core SAFe »** (+ une branche **« AI-Native SAFe »** lancée mi-2026) ; **SAFe 6.0** est la dernière version numérotée, pages encore publiées ; « SAFe 7.0 » circule dans des sources tierces mais n'est **pas** publié comme tel sur le site du propriétaire [À confirmer].
> **Statut dans le kit** : place réservée dans `methode/` (guide §6.1) ; **déjà utilisé dans la conception** : WP-0054 §2.4 — le compteur d'itération imbriquée `Itération-3-Sprint-2` (1 seul niveau pour Scrum) prend SAFe comme **méthode de référence** du compteur imbriqué ; **vocabulaire** : « initiative » = terme **réservé à SAFe** (audit de collision 27/11 — règle : en collision, le kit cède, la méthode garde son nom) ; « épique / feature » également proscrits du vocabulaire kit (réservés SAFe), « sprint » (réservé Scrum).

## 1. Guides officiels (FR/EN/autres)

| Ressource | Langue | Type | Lien | Licence | Note |
|---|---|---|---|---|---|
| **SAFe Big Picture — Core SAFe** (le framework courant, interactif : 5 disciplines LPM · Team & Technical Agility · Product Development Flow · Large Solution Integration & Delivery · Leadership & Culture) | EN | framework en ligne | [framework.scaledagile.com](https://framework.scaledagile.com/) | © Scaled Agile — **version limitée gratuite** ; accès complet = membership **SAFe Studio** (depuis le 04/12/2024) | La page d'accueil du framework ; les disciplines remplacent la lecture « par configuration » |
| **SAFe 6.0 Configurations** (Full · Essential · Large Solution · Portfolio) | EN | framework en ligne | [framework.scaledagile.com/safe-6-0-configurations](https://framework.scaledagile.com/safe-6-0-configurations) | © (accès Studio pour les articles complets) | Les **4 configurations** de la dernière version numérotée (6.0, mise à jour 03/09/2025) |
| **Big Picture SAFe 6.0** (affiche PDF) | **FR** (EN + 10 autres) | PDF téléchargeable | [SAFe_6.0_Big_Picture-FR.pdf](https://framework.scaledagile.com/wp-content/uploads/2025/09/SAFe_6.0_Big_Picture-FR.pdf) | © — reproduction gratuite **conditionnelle** (pas de concurrence avec SAI, pas de modification) | Le document FR le plus riche publiquement ; glossaire FR embarqué (Épopée, Levier, Train Agile de Livraison…) |
| **Core SAFe Implementation Roadmap** (feuille de route de mise en œuvre) | **FR** (EN + 10 autres : AR · PT-BR · FI · DE · IT · JA · KO · ZH · ES · VI) | PDF téléchargeable | [framework.scaledagile.com/posters](https://framework.scaledagile.com/posters) | © — idem | Les « critical moves » d'adoption ; version FR dispo depuis 09/2024 |
| **SAFe Explained** (eBook « the distilled view of SAFe ») + édition **Government** | EN + 7 versions multilingues (06/2025) [langue FR inclue ? À confirmer] | eBook gratuit | [scaledagile.com/resources/safe-explained-ebook](https://scaledagile.com/resources/safe-explained-ebook/) | gratuit (inscription requise) | Le meilleur point d'entrée gratuit en 2026 |
| **What's New in SAFe** (changelog mensuel/quotriel du Framework Team) | EN | page de référence | [framework.scaledagile.com/whats-new-in-safe](https://framework.scaledagile.com/whats-new-in-safe) | © | **La source de vérité** des évolutions (remplace la page « About SAFe » retirée en 05/2025) |
| **SAFe Glossary** | EN (FR « au fil de la traduction ») | glossaire en ligne | [framework.scaledagile.com/glossary](https://framework.scaledagile.com/glossary) | © (accès complet Studio) | Définitions officielles de tous les éléments de la Big Picture |
| **Lean-Agile Principles** (les 10 principes) + Core Values (4) | EN | article | [framework.scaledagile.com/safe-lean-agile-principles](https://framework.scaledagile.com/safe-lean-agile-principles) | © | Le fondement : Take an economic view · Apply systems thinking · … · Unlock stakeholder potential |
| **SAFe Coaches Handbook** (Darren Wilmshurst & Lindy Quick, 2023) | EN | livre | [Amazon](https://www.amazon.com/SAFe%C2%AE-Coaches-Handbook-techniques-Portfolios/dp/1839210451) | © | La référence « mise en œuvre » (coaching de Teams/ARTs/Portfolios) |
| **The ART of Avoiding a Train Wreck, 2ᵉ éd.** (Em Campbell-Pretty & Adrienne L. Wilson, 2025) | EN | livre | [Amazon](https://amzn.to/4cAEP2G) | © | Lancer/opérer un ART en pratique (réécrite « SAFe au-delà de 6.0, PI Planning en ligne, AI ») |
| **SAFe 5.0 Distilled** (Richard Knaster & Dean Leffingwell, 2020) | EN | livre | [Amazon](https://a.co/d/01v1EkIX) | © | L'ancien livre de référence (version 5.0 — archivée depuis 30/06/2025) |
| **The Release Train Engineer Handbook** (Glenn Smith, Tim Jackson, Gez Smith) | EN | livre | [Amazon](https://a.co/d/fCVOJLV) | © | Le rôle RTE en profondeur (prépa certif + pratique) |
| **State of SAFe Report 2025** | EN | rapport annuel | [scaledagile.com/resources/state-of-safe-report](https://scaledagile.com/resources/state-of-safe-report/) | gratuit | Chiffres d'adoption du framework |
| **Blog officiel** | EN | blog | [framework.scaledagile.com/blog](https://framework.scaledagile.com/blog) | © | L'ancien `leanagileblog.com` n'existe plus comme tel — le blog vit sur framework.scaledagile.com [À confirmer : redirection ou fermeture pure] |
| **FAQ support (FR)** | **FR** | help center | [support.scaledagile.com/fr](https://support.scaledagile.com/fr/articles/9791402-faq-generales-sur-safe-6-0) | © | FAQ générales SAFe 6.0 en français ; FAQ EOL SAFe 5 (cours 27/02/2025, exams 30/06/2025, site 6.0 seul maintenu) |
| **Formations** (instructor-led, 14+ certifications, tiers Foundational/Advanced/Expert) | EN (cours en FR ? [À confirmer]) | certification | [scaledagile.com/certification](https://scaledagile.com/certification/) | © (payant) | Voir §3 — le passage « gratuit → payant » date de 2024 |

> **Note version** : SAFe 5.x est en **fin de vie** (site 5.x retiré le 30/06/2025) ; SAFe 6.0 (mars 2023) est la dernière version numérotée ; depuis 2025 le propriétaire présente le framework par **disciplines** (« Core SAFe ») sans numéro de version visible, plus la branche « AI-Native SAFe » (2026). Tout texte citant « SAFe 7.0 » provient de sources tierces [À confirmer].

## 2. Recap des rôles

Par niveau de la Big Picture (rôles de la Big Picture Core SAFe, vérifiés sur le site du framework le 29/11) :

| Niveau | Rôles | Mission (en une ligne) |
|---|---|---|
| **Enterprise** | Executives & Leaders · LACE (Lean-Agile Center of Excellence) · SPCs & ASPCs (SAFe Program Consultants / Advanced SPC) | Porter la stratégie, installer la culture Lean-Agile, conduire l'implémentation |
| **Portfolio** | **Portfolio Leadership** (l'équipe au plus haut niveau de décision + responsabilité financière) · fonction **LPM** (Lean Portfolio Management) · **Epic Owners** · **Enterprise Architect** · Value Management Office (VMO, 6.0+) | Stratégie portefeuille, Lean Budgets, Portfolio Kanban, gouvernance Lean |
| **Large Solution** | **Solution Management** · **Solution Architect(s)** · **Solution Train Engineer (STE)** · System Team / Suppliers / Shared Services / CoPs | Coordonner plusieurs ARTs + fournisseurs vers une solution de grande envergure (Solution Train) |
| **Program (ART)** | **Release Train Engineer (RTE)** · **System Architect/Engineer** · **Product Management (PM)** · **Product Owner (PO)** par équipe · **Business Owners** | Exécuter le train : flux du backlog ART, PI Planning, NFRs, architectural runway |
| **Team** | **Scrum Master / Team Coach** (terme SAFe courant — remplace « Scrum Master ») · **Product Owner** · membres de l'Agile Team · (Team Lead / Chapter, organisations matricielles [À confirmer : le terme « Chapter » apparaît dans les articles 6.0+]) | Livrer les Stories à cadence synchronisée (SAFe Scrum / SAFe Team Kanban) |

**Liens avec le kit** :
- **Décision 27/11 « Les rôles = 2 types »** : le vocabulaire des **casquettes** est fourni par la **méthode active** → futur `roles.md` SAFe (`methode/SAFe/fr/roles.md`) qui portera le **rôle « template »** SAFe (responsabilité générale R-A-C-I par livrable) ; le **rôle « effectif »** (délégation par chantier) restera côté projet (outil délégation poker = source).
- **Décision 27/11 « audit de collision »** : « **initiative** » = terme **réservé à SAFe** — proscrit du vocabulaire du kit (règle : en collision, le kit cède). À ne pas utiliser dans les templates PM² du kit.
- Les rôles SAFe **recouvrent** les 4 rôles piliers PM² (sponsor ↔ Business Owner/Portfolio Leadership ; BM ↔ Product Management ; CP ↔ RTE ; MOE ↔ Entreprise/Supplier) — la correspondance exacte = à trancher en mode B (§4.3).
- Source : [framework.scaledagile.com (Big Picture Core SAFe)](https://framework.scaledagile.com/) + [SAFe 6.0 Configurations](https://framework.scaledagile.com/safe-6-0-configurations) + [glossaire](https://framework.scaledagile.com/glossary).

## 3. Guide de mise en place

**Le modèle économique d'abord** (ce qui change tout pour une adoption) :
- **Depuis le 04/12/2024** : l'accès **complet** aux articles du framework exige un **membership SAFe Studio** actif ; une **version limitée** reste libre ([FAQ officielle, 17/10/2025](https://support.scaledagile.com/en/articles/10206757-is-framework-access-being-limited-to-studio)). Le framework « 100 % gratuit » des époques SAFe 4/5 n'existe plus sous cette forme.
- **Membres** : 3 tiers — Foundational (~200 $/an, source tierce [À confirmer] — le prix exact est sur studio.scaledagile.com) · Advanced · Expert (SPC/SPCT). Renouvellement annuel de certification (PDF officiel 06/2025) : Foundational **195 $** · Advanced **295 $** · Expert **995 $**.
- **Entreprise** : **SAFe Enterprise Subscription** (accès Studio + cours illimités pour l'organisation) [À confirmer : tarifs et périmètre courant].
- **L'ancien modèle « SPSA »** (SAFe Platform Subscription) n'est plus présenté comme tel — remplacé par le modèle Studio [À confirmer].

**L'adoption** (la **Core SAFe Implementation Roadmap** — PDF FR dispo, [posters](https://framework.scaledagile.com/posters)) : la roadmap officielle décrit les « critical moves » ordonnés : 1) former la **leadership** (Leading SAFe) · 2) monter le **LACE** · 3) former les **RTE** · 4) former les **équipes** (PO/SM/Agilist) · 5) **concevoir les ART** (value streams, topologie des équipes, cadences) · 6) **lancer le 1er ART** (premier PI = point d'entrée terrain) · 7) **coacher** pendant le PI · 8) planifier le train suivant · 9) étendre au portefeuille · 10) mesurer et entretenir (Measure & Grow) — [À confirmer : la liste exacte des moves dans la version courante].

**Les points d'entrée** :
- **Le LPM d'abord** : SAFe se transforme **depuis le portefeuille** (Lean Portfolio Management — stratégie, Lean Budgets, Portfolio Kanban) avant les équipes ; c'est l'inverse de beaucoup d'agilités « bottom-up ».
- **Le PI Planning = le point d'entrée terrain** : l'événement le plus iconique (2 jours, toutes les équipes d'un ART synchronisées, ~chaque 6 semaines) — c'est l'« aha moment » de l'adoption.
- **Les rôles de mise en œuvre** : le **SPC / SPCT** (SAFe Program / Practice Consultant) = le « SAFe Coach » certifié Expert qui conduit l'implémentation ; le **LPM** porte la transformation côté portefeuille ; le **LACE** la porte côté culture.
- **Certifications certifiables** (tiers, [scaledagile.com/certification](https://scaledagile.com/certification/)) : **Foundational** (11) : SAFe Agilist (SA) · SAFe for Teams (SP) · SAFe Product Owner/Product Manager (POPM) · SAFe DevOps · SAFe Scrum Master · SAFe Architect (ARCH)… · **Advanced** (5) : SAFe RTE · SAFe LPM · SAFe Advanced Scrum Master… · **Expert** (3) : SAFe Program Consultant (SPC) · SAFe Practice Consultant (SPCT) · Advanced SPC (ASPC, nouveau). [À confirmer : la liste exacte et les prérequis 2026]
- **Source** : [framework.scaledagile.com](https://framework.scaledagile.com/) · [Implementation Roadmap (FR)](https://framework.scaledagile.com/posters) · [SAFe 5 EOL FAQ](https://support.scaledagile.com/en/articles/9824271-safe-5-end-of-life-faqs) · [SAFe Studio launch](https://scaledagile.com/blog/safe-community-platform-part-of-safe-studio/).

## 4. Artefacts & templates

### 4.1 Catalogue (en amont)

| Niveau | Artifact | Description |
|---|---|---|
| **Team** | **Story** (User Story) · Enabler Story | La plus petite unité de valeur du backlog équipe ; l'Enabler = travail technique non directement visible par le client |
| **Team** | **Team Backlog** · Sprint/Iteration Backlog | Le backlog de l'équipe ; le sprint (≈2 semaines, **synchronisé** sur l'ART) est une **itération** du train |
| **Program (ART)** | **Capability** (Capacité) | L'ensemble des fonctionnalités d'un domaine métier/technique — entre l'Epic et la Feature |
| **Program (ART)** | **Feature** (Fonctionnalité) + Enabler | L'unité de valeur du **backlog ART** ; priorisée par **WSJF** ; consommée par les équipes aux itérations |
| **Program (ART)** | **PI Objectives** (Objectifs du PI) | Les objectifs du train pour le PI (4 itérations + IP Iteration) — le cœur du PI Planning |
| **Program (ART)** | **Program Board / PI Board** (Feuille de programme) | La vue du PI : Features + dépendances inter-équipes + objectifs (le « tableau du train ») |
| **Program (ART)** | ART Backlog · Roadmap (ART) · Vision · NFRs · Architectural Runway | Le flux d'entrée du train, sa feuille de route (3-4 PIs), les NFRs du système, la piste d'architecture |
| **Program (ART)** | **Continuous Delivery Pipeline** (CDP : Continuous Exploration/Integration/Deployment + **Release on Demand**) | Le pipeline de livraison ; la mise en service « à la demande » remplace les releases planifiées |
| **Large Solution** | **Solution Intent** · **Solution Context** · Solution Roadmap · Solution Backlog · Solution Demo | Le dépôt des exigences/conceptions de la solution (vérification/validation/conformité), son contexte opérationnel, sa roadmap, sa démo multi-ARTs |
| **Portfolio** | **Strategic Theme** (Thème stratégique) | La direction stratégique qui justifie l'investissement sur un Epic |
| **Portfolio** | **Lean Budgets / Value Stream Funding** | Le budget à flux continu par value stream (remplace le budget par projet) + guardrails |
| **Portfolio** | **Epic** (Épopée) · Enabler Epic · **Portfolio Backlog** (Portfolio Kanban) | Le gros investissement (dépasse un PI) ; le Portfolio Backlog = le **système Kanban** (WIP limits) qui transforme stratégie → Epics |
| **Portfolio** | Portfolio Vision · Portfolio Strategy · Portfolio Canvas (6.0+) · OKRs / KPIs | La vision et la stratégie du portefeuille ; le canvas des value streams et revenus ; les indicateurs |
| **Enterprise** | Enterprise Strategy · Operating Model · Business Value Streams (chaînes de valeur métier) | La stratégie de l'entreprise et les value streams qui structurent les portefeuilles ; EPM (Enterprise Portfolio Management) si plusieurs portefeuilles |

[À confirmer] : la liste **exacte et courante** des artifacts (la version 6.0 est documentée au-dessus ; la Big Picture « Core SAFe » 2025+ a été simplifiée — ex. « Theme » et « OKRs » ajoutés au niveau train [À confirmer]).

### 4.2 Statut dans le kit

- **Place réservée** : 0 template SAFe dans le kit (le dossier de méthode précède l'implémentation — effet WP-0045 : présence = visibilité, mais sans `referentiel*.md` **pas de skills générées**).
- **Le lien WP-0054 est déjà conçu pour SAFe** : la convention « phases = pointeurs de flux » définit le **compteur d'itération imbriquée** — `Flux-SAFE/Itération-3-Sprint-2` (2 niveaux) vs `Flux-Scrum/Sprint-2` (1 niveau) — avec les champs frontmatter `phase: Itération` + `compteur: 3` + `sous_phase: Sprint` + `compteur_sous: 2` ([WP-0054 §2.4](../../../_openkizuna/backlog/WP-0054-phases-pointeurs-de-flux.md)). SAFe est **la** méthode de référence du compteur imbriqué du kit : le **PI** (= Planning Interval, ≈6 semaines) y est la position itérative de niveau 1, l'**itération/sprint** de niveau 2 — le PI correspondrait au flux SAFe avec `compteur: <n° du PI>`.
- Le « flux SAFe » dans la terminologie kit (décision 27/11 « dimensions » : **méthode = flux**) = la boucle cadencée PI Planning → 4 itérations → IP Iteration → System Demo / Inspect & Adapt, répétée à l'infini — exactement le profil d'un **flux itératif** WP-0054.

### 4.3 Écarts = WPs de templates à créer

À définir en **mode B** (entretien) quand une implémentation SAFe dans le kit sera demandée. Candidates naturelles (par densité d'usage) :
1. **PI Objectives** (le plus porteur — le contrat du train)
2. **Epic** (côté portefeuille — articulation avec PfM², §10)
3. **Capability / Feature** (le backlog ART)
4. **Program Board / PI Board** (la vue du PI — table de dépendances)
5. **PV de PI Planning** (l'événement — analogique du PM2-18)
6. **Lean Budgets / Value Stream Funding** (côté portefeuille)
[À confirmer : le périmètre et l'ordre des templates] — ne rien copier du © Scaled Agile : les templates du kit seront **marque blanche** (vocabulaire SAFe, contenu rédaction kit) comme GIH (guide §6.4).

## 5. Skills « humaines » nécessaires

| Skill | En quoi c'est SAFe | Source |
|---|---|---|
| **Priorisation à l'échelle (WSJF)** | Weighted Shortest Job First (value / urgency · cost of delay ÷ job size) — la méthode de priorisation du backlog ART et du Portfolio Kanban | [framework.scaledagile.com](https://framework.scaledagile.com/safe-lean-agile-principles) (principe « Take an economic view ») + SAFe 6.0 |
| **Facilitation de PI Planning** | Un événement 2 jours pour ~120 personnes (train entier) : objectifs, Features, dépendances, risques, confidence vote — la compétence la plus distinctive de SAFe | The ART of Avoiding a Train Wreck (2025) ; RTE Handbook |
| **Lean thinking** | Les 10 principes Lean-Agile (vue économique, systems thinking, variabilité, produits complexes, décentralisation du leadership, valeur intrinsèque, intégration rapide, développement économique des équipes, variabilité, amélioration continue, standardisation) — « SAFe in name only » = l'échec typique d'une adoption sans mindset | [Lean-Agile Mindset, Core Values, 10 Principles](https://framework.scaledagile.com/lean-agile-mindset-safe-core-values-safe-principles/) |
| **Budget à flux continu** | Concevoir des Lean Budgets par value stream, des guardrails, du ré-allotissement dynamique — la compétence portefeuille la plus nouvelle pour les organisations | [Portfolio SAFe](https://framework.scaledagile.com/safe-6-0-configurations) · [Enterprise](https://framework.scaledagile.com/enterprise) |
| **Coaching d'organisation** | Le RTE (coach du train), le SPC/SPCT (coach de la transformation) — le « servant leadership » comme fonction de rôle, pas comme posture | SAFe Coaches Handbook (2023) |
| **Value Stream Mapping** | Cartographier les value streams (métier + développement) pour structurer ARTs et portefeuilles — l'outil d'organisation central | SAFe 6.0 (Business Agility Value Stream au sommet de la Big Picture 6.0) |
| **Leadership (Leading SAFe)** | Les exécutifs sont les **premiers** formés (critical move n°1 de la roadmap) — l'adoption SAFe est top-down | [Implementation Roadmap](https://framework.scaledagile.com/posters) |

## 6. Outils opensource dédiés

**Honnêteté d'abord** : SAFe est un framework **©** dont l'outillage officiel (templates, assets, PI Planning workshop) vit dans **SAFe Studio** (© payant). Il n'existe **pas d'outil opensource « SAFe-native »** ; la pratique = configurer un outil générique avec la hiérarchie Portfolio → ART → Team.

| Outil | Usage SAFe | Licence | Lien | Note |
|---|---|---|---|---|
| **OpenProject** | **Le plus documenté en open source** : guide SAFe officiel (Portfolio = SAFe Portfolio/Solution Train · Program = ART · Project = équipe · PI = champ custom hiérarchique · types Epic/Feature/Capability/Enabler/Objective…) + roadmap « Agile & SAFe » 2026 (ARTs, PI object dédié, boards PI planning) | GPL-3.0 (Community) / EE commerciale (Cloud/Enterprise) | [openproject.org/docs/use-cases/safe-framework](https://www.openproject.org/docs/use-cases/safe-framework/) · [roadmap](https://www.openproject.org/roadmap/) | Le candidat naturel du kit (déjà listé WP-0046) |
| **Plane** | Agile générique (backlog, sprints, cycles, modules) — **pas de module SAFe dédié** : à configurer à la main (équipes → teams, cycles → sprints) ; hiérarchie Portfolio/ART = à construire | AGPL-3.0 (open source) / self-hosted / cloud | [plane.so](https://plane.so) | Compatible par configuration, pas par conception |
| **Focalboard** (Mattermost) | Board/listes/Kanban génériques — l'usage SAFe = Kanban manuel par niveau ; très léger, peu adapté aux dépendances inter-équipes | MIT | [github.com/mattermost-community/focalboard](https://github.com/mattermost-community/focalboard) | [À confirmer : statut de développement 2026] |
| — | **© Jira + Advanced Roadmaps (Atlassian)** | © | [atlassian.com](https://www.atlassian.com/) | L'outil le plus répandu en terrain SAFe (white paper Atlassian × SAFe) — mentionné pour la comparaison, hors périmètre open source |
| — | **© Azure DevOps (Microsoft)** | © | [azure.microsoft.com/devops](https://azure.microsoft.com/en-us/products/devops) | Idem — portfolios, roadmaps, ARTs |
| — | **© SAFe Studio (Scaled Agile)** | © | [studio.scaledagile.com](https://studio.scaledagile.com/) | L'outillage officiel (cours, assets, templates, workshops) — la référence mais payante et verrouillée |

## 7. Pratiques, métiers, compétences

**Pratiques** (les incontournables, par niveau) :
- **PI Planning** (l'événement signature — cadence synchronisée ≈ 6 semaines, 4 itérations + 1 IP Iteration)
- **Value Stream Mapping / Value Stream Management** (structurer l'organisation autour du flux de valeur)
- **Lean Budgets + Lean Governance** (budgets par value stream, guardrails, ré-allotissement)
- **Kanban + WIP limits** (Portfolio Kanban, ART, équipes — le pull system)
- **Cadence & synchronisation** (itérations alignées, PI, Release on Demand)
- **DevOps / CALMR** (Culture, Automation, Lean flow, Measurement, Reuse) + **Continuous Delivery Pipeline**
- **Built-in Quality** (NFRs, architectural runway, quality gates)
- **Lean UX / Design Thinking / Customer Centricity**
- **Measure & Grow** (KPIs flux : flow time, flow efficiency, NPS… + OKRs)
- **Inspect & Adapt + System Demo** (l'inspection + l'adaptation à la fin de chaque PI)
- **Continuous Learning Culture** (partie fondation de toutes les configurations depuis 6.0)

**Métiers** (les fonctions portées par des personnes certifiées) : **LPM** (Lean Portfolio Manager) · **RTE** (Release Train Engineer) · **SAFe Coach** (SPC / SPCT / ASPC) · System Architect · Product Management (PM) · Solution Train Engineer (STE) · Portfolio Leadership.

**Liens avec le kit** :
- **Décision 27/11 « dimensions »** : une méthode = un **flux**, une pratique = un outil d'action sans flux (lien doux `recommandé_par: <méthode>/<phase>`) → les pratiques SAFe ci-dessus (PI Planning, WIP limits, VSM) sont des **pratiques candidates** du kit, invocables indépendamment de la méthode active.
- **Décision 27/11 « rôles = 2 types »** : SAFe fournit le **vocabulaire des casquettes** pour tout chantier tournant sous méthode SAFe → futur `roles.md` SAFe (enrichit WP-0034/0035).
- **Décision 27/11 « audit de collision »** : « **initiative** » = **réservé SAFe** (le kit cède) ; « épique / feature » = réservés SAFe ; « sprint » = réservé Scrum. Le vocabulaire du kit (niveaux d'abstraction neutres) ne doit pas employer ces termes.

## 8. Sources d'informations et sites de référence

| Site | Valeur |
|---|---|
| [framework.scaledagile.com](https://framework.scaledagile.com/) | **La source n°1** : Big Picture Core SAFe, glossaire, Knowledge Base, posters (FR dispo), books |
| [scaledagile.com](https://scaledagile.com/) | Site marketing + **certifications** + calendrier de formations + State of SAFe Report |
| [support.scaledagile.com/fr](https://support.scaledagile.com/fr) | **FAQ en français** (SAFe 6.0, EOL, accès Studio) |
| [studio.scaledagile.com](https://studio.scaledagile.com/) | SAFe Studio — la plateforme membre (cours, assets, communauté ; accès complet au framework) |
| [copilot.scaledagile.com](https://copilot.scaledagile.com/) | SAFe CoPilot — l'IA de Scaled Agile (QA sur le framework ; « peut produire des informations inexactes ») |
| [framework.scaledagile.com/whats-new-in-safe](https://framework.scaledagile.com/whats-new-in-safe) | **Le changelog** du framework (mensuel) — la source de vérité des évolutions |
| [framework.scaledagile.com/blog](https://framework.scaledagile.com/blog) | Le blog officiel (héritier de leanagileblog.com) |
| **SAFe Summit** (conférence annuelle) | Les annonces majeures (ex. 09/2025 Denver : competencies, ASPC, customizing SAFe, ROI) |
| **SAFe Community** (intégrée à SAFe Studio depuis 03/2023) | La communauté des praticiens ; SAFe Fellow Program |
| **Books** (page officielle) | Les livres de référence listés en §1 — [framework.scaledagile.com/books](https://framework.scaledagile.com/books) |
| Communauté FR : formations FR (instructor-led) + LinkedIn FR de Scaled Agile | [À confirmer : l'étendue de l'offre FR en 2026 — cours en français, coachs FR] |

## 9. Skills & MCP « utiles »

### 9.1 Skills du kit (existantes)

**Aucune** — 0 skill SAFe (les 22 skills `ap-pm2-*`, 7 `ap-gestionimpacthumain-*` et les `ap-doc-*` servent les autres méthodes).

### 9.2 Candidates

Si une implémentation SAFe entre dans le kit (via §4.3), les skills « doc » se génèrent automatiquement (WP-0040/0050) à partir des templates. Candidates **pratiques** (invocables à la demande, lien doux §7) [À confirmer] :
- **`pi-planning`** — la plus iconique : déroulé de l'événement (2 jours), pré-PI, confidence vote, dépendances
- **`pi-objectives`** — rédiger/relire les objectifs du train (critère de fin : mesurables + confidence)
- **`epic`** — coter et arbitrer un Epic (côté portefeuille, WSJF + Lean Budget)
- **`value-stream`** — cartographier une value stream (VSM) — articulation avec ITIL4 SVS (§10)
- **`wsjf`** — le calcul de priorisation (cost of delay ÷ size, pondéré value/urgence)
- **`inspect-adapt`** — l'atelier de fin de PI (démo système + résolution de problèmes structurée)

### 9.3 MCP « utiles »

| MCP / connexion | État dans le kit | Usage SAFe |
|---|---|---|
| **Calendrier (ICS)** | à prévoir [À confirmer] | Les événements PI Planning (2 jours + IP Iteration chaque 6 semaines) = l'agenda du train ; la cadence synchronisée exige un calendrier partagé |
| **OpenProject** | connexion documentée (`op_id` frontmatter, §5 de [projet.md](../../../projet.md)) ; « OpenProject MCP (17.9) — plus tard » | L'outil SAFe le plus complet en open source (§6) — le PI object et les ARTs y sont roadmapés |
| **Obsidian REST / vault** | le kit est Obsidian-based (prise en main) | Les artefacts PI (Objectives, Board) en Markdown dans le projet ; les wikilinks `[[Flux-SAFE/…]]` (WP-0054 §2.2) |
| **SAFe Studio** | hors kit (© payant, pas d'API publique connue) [À confirmer] | Mentionné pour mémoire — pas d'intégration prévue |

## 10. Liens, redondances, contradictions avec les autres méthodes

| Avec | Relation | Détail |
|---|---|---|
| **Scrum** | SAFe **contient** Scrum | La config Team = « SAFe Scrum » (ou SAFe Team Kanban) : même PO/SM, même itération, mais **cadence synchronisée** à l'ART + NFRs/Enablers du train. Le terme « sprint » reste **réservé Scrum** (audit 27/11) — SAFe l'appelle « iteration » dans sa propre terminologie. Tension à noter : le **Product Management (PM)** de SAFe est un rôle distinct du PO (gère le backlog ART/Features) — la répartition des responsabilités PM/PO est l'une des plus fréquentes sources de malentendu [À confirmer : le détail SAFe 7] |
| **PM² / PfM² / PgM²** | Portefeuille SAFe ↔ **PfM²** | Le **Portfolio SAFe** (LPM, Lean Budgets, Portfolio Kanban, Strategic Themes, Epics) est l'équivalent fonctionnel du chantier portefeuille PfM² — **les Strategic Themes ↔ les arbitrages PfM²** (le PfM² porte « l'aggrégat de chantiers + l'arbitrage entre eux » : cf. [referentiel-portefeuille-PfM2.md](../../PfM2/fr/referentiel-portefeuille-PfM2.md) « revue d'arbitrage »). Le **Lean Budget / value stream funding** SAFe ↔ la sémantique **owner = décisions + budget** du kit (décision 29/11). L'**Epic** SAFe (dépasse un PI, justifié par un Strategic Theme) est le candidat naturel de « chantier » côté PfM² [À confirmer : la correspondance exacte Epic ↔ chantier à trancher en mode B]. **PgM²** (programmes) ↔ le **Solution Train** SAFe (coordination multi-ART) — même niveau d'abstraction [À confirmer] |
| **Lean** | SAFe est **Lean par construction** | Les principes Lean (vue économique, flow, pull, waste, systems thinking) sont au cœur de SAFe depuis SAFe 4 (Lean-Agile) : Lean Budgets, Value Streams, WIP limits, Lean Governance — SAFe est le cas « Lean mis à l'échelle » du kit. Redondance assumée : les pratiques Lean du kit (WIP limits, flow metrics) sont partagées |
| **ITIL4** | Value streams ↔ value streams | Les **Business/Development Value Streams** de SAFe (flux de valeur d'un bout à l'autre, de la stratégie au client) ↔ les **Value Streams (SVS)** d'ITIL4 (Service Value System) — **même idée, vocabulaire proche** ; SAFe les utilise pour **structurer l'organisation** (fonder les ARTs), ITIL4 pour **structurer le service** [À confirmer : le détail de la comparaison SVS]. L'articulation ITIL4 (méthode du kit, [referentiel-portefeuille-ITIL4.md](../../ITIL4/fr/referentiel-portefeuille-ITIL4.md)) ↔ SAFe est la plus naturelle des méthodes du kit : ITIL4 = l'exploitation IT, SAFe = la livraison à l'échelle |
| **Prosci (slot licence)** | Changement managé | L'adoption SAFe (Leading SAFe, LACE, culture) s'appuie sur du change management — Prosci ADKAR est la référence du domaine ; le slot `methode/prosci/` (guide §6.4) est le point d'attache si le kit l'active [À confirmer] |
| **PMFLEX** | À comparer | Même famille « flexibilité » — [À confirmer : la relation exacte une fois PMFLEX implantée] |

**Contradictions vocabulaire (audit 27/11, règle « le kit cède »)** :
- « **initiative** » = **réservé SAFe** (rejeté dans le kit)
- « **épique / capability / feature** » = réservés SAFe
- « **sprint** » = réservé Scrum (SAFe dit « iteration »)
- « **portefeuille** » = acceptable (terme courant de gestion, adopté par PfM²) — SAFe dit « portfolio » : les deux désignent le même niveau
- Conséquence pour le kit : un chantier SAFe tournera sous `flux: Flux-SAFE` (WP-0054) avec le compteur PI — le vocabulaire des artefacts du chantier suivra SAFe, pas le kit.

**Sources** : [framework.scaledagile.com](https://framework.scaledagile.com/) · [SAFe 6.0 Configurations](https://framework.scaledagile.com/safe-6-0-configurations) · [Enterprise](https://framework.scaledagile.com/enterprise) · [Large Solution SAFe](https://framework.scaledagile.com/large-solution) · [décisions.md 27/11](../../../_openkizuna/registry/decisions.md) · [WP-0054 §2.4](../../../_openkizuna/backlog/WP-0054-phases-pointeurs-de-flux.md)
