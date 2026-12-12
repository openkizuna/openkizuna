---
methode: "PM2"
doc: "dossier"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — dossier de méthode (WP-0068) : recherche web + synthèse du kit"
---

# Dossier de méthode — PM2 (Project Management 2)

> **Ce que c'est** : PM² (« Project Management 2 ») est une méthode de gestion de projet **généraliste**, développée par la **Commission européenne** (Centre of Excellence in PM²) et diffusée librement sous l'appellation **OpenPM²** — modèle de gouvernance (logique client/fournisseur), cycle de vie en 4 phases séquentielles (Lancement → Planification → Exécution → Clôture) avec **Suivi & Contrôle** transversal, ~34 processus et un catalogue de templates d'artefacts. Elle vise les **moyens à grands projets** (IT à l'origine, tout domaine aujourd'hui) ; le nom PM² couvre aussi les méthodes sœurs **PM²-PgM** (programmes), **PM²-PfM** (portefeuilles) et **PM²-Agile**.
> Source : <https://fr.wikipedia.org/wiki/PM%C2%B2> · <https://pm2group.eu/> (consultés le 29/11/2026).
> **Statut dans le kit** : **implémentée** — 22 templates Markdown (v3.0.1) dans `01 Lancement/`…`05 Cloture/` + 4 checklists (`checklists/`) + 22 skills `ap-pm2-*` + [`referentiel-templates-PM2.md`](referentiel-templates-PM2.md). Méthode de **référence** du kit (défaut du contexte projet).

## 1. Guides officiels (FR/EN/autres)

> Porteur : **Commission européenne** (DG Digital Services / « Methodologies Office »), site officiel **pm2.europa.eu** ; publications via l'**Office des publications de l'UE** (op.europa.eu). Licence des documents v3.1 vérifiée : **CC BY 4.0** (page 2 du PDF « PM² Project Management Artefacts v3.1 » : « Document licensed under CC BY 4.0 license ») ; logo PM² = propriété de l'UE, non réutilisable séparément.
> Source : <https://pm2.europa.eu/pm2-resources_en> (consulté le 29/11/2026).

| Ressource | Langue | Type | Lien | Licence | Note |
|---|---|---|---|---|---|
| **PM² Project Management Guide v3.1** (2025) | EN, DE, FR, ES, IT, PL, PT | Livre (PDF) | [op.europa.eu](https://op.europa.eu/en/publication-detail/-/publication/97cc2f12-c648-11ee-95d9-01aa75ed71a1/language-en) | Libre (téléchargement gratuit ; CC BY 4.0 — `[À confirmer]` pour le guide lui-même) | **Version courante** — succède à la v3.0.1 du kit |
| **PM² Project Management Guide v3.0.1** (FR) | FR | Livre (PDF) | [pm2alliance.eu (NO0921037FRN)](https://pm2alliance.eu/wp-content/uploads/2023/10/Methodologie-de-gestion-de-projet-pm%C2%B2-NO0921037FRN_c.pdf) | Libre | **Version de référence du kit** (`referentiel-templates-PM2.md` cite v3.0.1). Date exacte d'édition : `[À confirmer]` |
| PM² Project Management Guide v3.0 (2018) | EN (autres langues via office) | Livre (ISBN 978-92-79-91829-2, DOI 10.2799/755246) | [publications.europa.eu](https://publications.europa.eu/en/publication-detail/-/publication/ac3e118a-cb6e-11e8-9424-01aa75ed71a1/language-en) | Libre (Office des publications UE) | 147 p., édit. en chef Kummer |
| PM² Guide « open edition » (2016) | EN | Livre (ISBN 978-92-79-63872-5) | [publications.europa.eu](https://publications.europa.eu/en/publication-detail/-/publication/0e3b4e84-b6cc-11e6-9e3c-01aa75ed71a1) | Libre | 1ʳᵉ version « open » (OpenPM²) |
| **PM² Artefacts v3.0.1** (2022-08-10) | EN (page dit aussi FR/IT/ES) | ZIP Word/Excel (33 templates) | [pm2.europa.eu/pm2-artefacts](https://pm2.europa.eu/pm2-artefacts_en) | Libre | **Source des codes PM2-XX du kit** (noms de fichiers officiels, §4.1) |
| **PM² Artefacts v3.1** (2025-12-09) | EN | PDF 10,5 Mo + ZIP | [pm2.europa.eu/pm2-artefacts](https://pm2.europa.eu/pm2-artefacts_en) | CC BY 4.0 (vérifié) | 32 artefacts : **PM2-20 (Status Report EVM) retiré** (change note v3.0.1→v3.1 joint au même lien) |
| PM²-Agile Guide v3.0.1 | EN, ES, FR | Livre (PDF) | [op.europa.eu](https://op.europa.eu/en/publication-detail/-/publication/ed85debf-decc-11eb-895a-01aa75ed71a1/language-en) | Libre | Le pont agile officiel de PM² |
| PM² Programme Management Guide v1.0 | EN | Livre (PDF) | [op.europa.eu](https://op.europa.eu/en/publication-detail/-/publication/66d131c9-8b8c-11eb-b85c-01aa75ed71a1/language-en) | Libre | Sert le futur dossier **PgM2** |
| PM² Portfolio Management Guide v1.5 | EN | Livre (PDF) | [op.europa.eu](https://op.europa.eu/en/publication-detail/-/publication/e6b94ceb-d4c2-11ec-a95f-01aa75ed71a1/language-en) | Libre | Sert le futur dossier **PfM2** |
| PM² Overviews 2025 (PM / PgM / PfM) | EN | Webguide + PDF | [pm2.europa.eu/pm2-resources](https://pm2.europa.eu/pm2-resources_en) | Libre | PM-PM Overview « coming soon » ; PgM & PfM disponibles |
| PM² Highlights (flyers 2025) | EN | PDF | [pm2.europa.eu](https://pm2.europa.eu/document/download/c5093dea-044c-4334-9e49-3b6d56c2afd5_en?filename=PM%C2%B2-PM_Highlights_edition2025.v.1.0.pdf) | Libre | Fiche d'architecture rapide |
| PM² Canvases (Project Initiation / End, Programme Initiation) | EN | PDF + PPTX modifiable | [pm2.europa.eu](https://pm2.europa.eu/document/download/0222bab7-f14a-442b-b1ed-78f10f925ec5_en?filename=PM%C2%B2-Project-Canvas.Edition2025.v1.0.1.pdf) | Libre | Canva de lancement/clôture |
| PM² Mindsets and Virtues — Ethics in action (2025-11) | EN | PDF | [pm2.europa.eu](https://pm2.europa.eu/document/download/d46484a3-ea3d-4703-982c-d90d82f7d8be_en?filename=PM%C2%B2-Mindsets-and-Virtues-Highlights.v1.0.pdf) | Libre | La dimension « mindset » (éthique) de la méthode |
| PM² Tools & Techniques | EN | Webguide | [pm2.europa.eu](https://pm2.europa.eu/pm2-tools-and-techniques-web-guide_en) | Libre | |
| PM² Quick Start Guide | EN | Page web | [europa.eu/pm2](https://europa.eu/pm2/quick-start-guide_en) | Libre | Les étapes de démarrage (gouvernance → logs) |
| PM² Study Case | EN | PDF | [pm2.europa.eu](https://pm2.europa.eu/document/download/e9612edc-308d-4eee-a038-e9c7c465a299_en?filename=Study%20Case%20-%20Digital.pdf) | Libre | Exemple fil rouge |
| PM² Essentials Training Slides | EN | PPT | [pm2.europa.eu](https://pm2.europa.eu/document/download/b770438a-aa9a-475d-8496-0371ca7884f3_en?filename=PM%C2%B2-Essentials-Training-Slides.pptx) | Libre | Support de formation officiel |
| EU Academy — cours e-learning « PM² Essentials » (+ « PM²-Agile Essentials ») | EN | E-learning | [academy.europa.eu](https://academy.europa.eu/courses/pm-c1-pm-essentials-project-management-methodology) | **Gratuit** | Onboarding officiel |
| OpenProject — « PM² Project Management Guide » (adaptation en ligne, lean) | EN/DE/ES/PT/FR | Doc web | [openproject.org/docs/project-management-guide](https://openproject.org/docs/project-management-guide/1-introduction/) | Libre (doc OSS) | Adaptation pédagogique de PM² par l'équipe OpenProject |
| pm2.guide (templates par artefact) | EN | Site web | [pm2.guide](https://pm2.guide/change-log) | `[À confirmer]` | Répertoire de templates ; provenance non officielle vérifiée |

**Historique** (source : Wikipédia FR, consultée le 29/11/2026) : débuts 2007 (projets IT) · conférence Commission + PMI 2008 · 1ʳᵉ édition du Guide 2012 · 2ᵉ édition 2013 · open edition 2016 · 1ʳᵉ conférence publique **Open PM²** 2018 + Guide v3.0 en 2018.

## 2. Récap des rôles

> **Décision kit 27/11** : le **vocabulaire des casquettes est Fourni par la méthode** — ce tableau **alimente un futur `roles.md` par méthode** (`methode/PM2/fr/roles.md`, WP-0034/WP-0062). Le kit distingue ses **4 rôles piliers** (sponsor · Business Manager · Chef de projet/Gestionnaire · MOE/Fournisseur) du reste du référentiel officiel.
> Source des responsabilités officielles : OpenProject *PM² Guide* ch. 4 [openproject.org](https://openproject.org/docs/project-management-guide/4-project-organisation-and-roles/) · slides « PM² Essentials — Open » (EC) · Wikipédia FR (consultés le 29/11/2026).

### 2.1 Les 4 rôles piliers du kit ↔ rôles officiels

| Rôle (kit) | Officiel | Abrév. | Responsabilité / engagement (officiel) | Livrables associés (indicatif, matrice RASCI du guide) | Statut dans le kit |
|---|---|---|---|---|---|
| **Sponsor** | Project Owner | **PO** | Représente le côté business, **préside le PSC**, responsable (accountable) de la réussite, accepte les objectifs business, détient les risques business, monitoring haut niveau, **go/no-go** | Approbation PM2-03 Charte ; décisions PSC (→ Decision Log) | Pilier — frontmatter `sponsor:` · checklist `checklists/gate-RfP.md` |
| **Business Manager** | Business Manager | **BM** | Délégué du PO, **responsable business au quotidien**, coordonne les activités business, pilote le groupe d'implémentation métier (BIG) | PM2-10 Business Implementation Plan ; objectifs business ; acceptance des bénéfices | Pilier — frontmatter `bm:` |
| **Chef de projet / Gestionnaire** | Project Manager | **PM** | Planifie, coordonne et contrôle les travaux, reporting, tenue des logs, facilitation du PSC | PM2-04/06, PM2-19/22, PM2-21, logs 23-26, PM2-27 | Pilier — frontmatter `cp:` · checklist `checklists/role-cp.md` (seule checklist de rôle du kit) |
| **MOE / Fournisseur** | Solution Provider | **SP** | Côté solution/fournisseur, produit la solution, exécution technique, externalisations | Livrables solution ; PM2-07 Outsourcing Plan ; participation PM2-08/09 | Pilier — frontmatter `moe:` (renommé « fournisseur → MOE » le 24/11, WP-0058) |

### 2.2 Les autres rôles du référentiel officiel

| Rôle | Abrév. | Responsabilité / engagement | Livrables associés | Statut dans le kit |
|---|---|---|---|---|
| Appropriate Governance Body | **AGB** | Organe de gouvernance au-dessus du projet (décisions au niveau de l'organisation) | — | Absent du kit |
| Project Steering Committee | **PSC** | Comité de pilotage, **présidé par le PO** (membres typiques : PO, BM, SP, PM) ; organe de décision et de résolution des problèmes majeurs | Décisions (→ PM2-25 Decision Log) | Transposé : « go/no-go décidé par le Sponsor » (`gate-RfP.md`) |
| Business Implementation Group | **BIG** | Équipe métier sous l'autorité du BM — implémentation business / adoption | PM2-10, Business Implementation Checklist (PM2-31) | Absent du kit (rapproché : GIH-04 adoption/formation) |
| Project Core Team | **PCT** | Équipe noyau sous l'autorité du PM — exécution | Travaux (PM2-06) | Absent du kit |
| Project Support Team | **PST** | Équipe de support de projet | — | Absent du kit |
| User Representatives | **UR** | Représentants des utilisateurs finaux (ex. dans le Project Handbook) | — | Absent du kit |
| Quality Assurance Manager | **QAM** | Assurance qualité ; identifie les non-conformités | PM2-15, PM2-28 Quality Review Checklist | **Recommandé** dans `gate-RfP.md` |
| (kit) « SPO » | — | Rôle « méthodologue » **recommandé** dans `gate-RfP.md` | — | **Spécifique au kit** — aucun rôle « SPO » identifié dans le référentiel officiel `[À confirmer]` |

## 3. Guide de mise en place

> Comment une équipe/organisation adopte PM². Sources : [pm2group.eu](https://pm2group.eu/) · [pm2.europa.eu/pm2-resources_en](https://pm2.europa.eu/pm2-resources_en) · [europa.eu/pm2 (quick start)](https://europa.eu/pm2/quick-start-guide_en) · article PM² Alliance/PMPeople sur les artefacts (12/01/2023).

- **Prérequis** : aucun coût de licence — la méthode et les templates sont **gratuits** (CC BY 4.0). La condition de réussite = **la gouvernance** : désigner les 4 rôles (PO/BM/PM/SP) et former le PSC. La méthode cible les **projets moyens à grands**, tous domaines confondus (pm2group.eu).
- **Étapes officielles de démarrage (quick start)** : 1) définir la gouvernance du projet (PSC) et produire le Business Case ; 2) (étapes intermédiaires `[À confirmer]` — page non lue en entier) ; 3) **mettre en place les 4 logs** (Risk, Issue, Decision, Change) dès le début — source : quick start guide (EC).
- **Formation** : e-learning **gratuit** EU Academy « PM² Essentials » (autodidacte) ; formation en salle chez des **formateurs accrédités** (schéma d'accréditation du PM² GROUP, conforme aux lignes directrices de la Commission) ; programme « Train the Trainer » (PM² Alliance). Matériel de formation officiel : [slides PM² Essentials (PPT)](https://pm2.europa.eu/document/download/b770438a-aa9a-475d-8496-0371ca7884f3_en?filename=PM%C2%B2-Essentials-Training-Slides.pptx).
- **Certification** : 2 organismes coexistent —
  - **PM² GROUP** (pm2group.eu, NL, non-profit) : **2 niveaux** (Foundation & Practitioner) + accréditation des formateurs + « Certification Council » indépendant — examens basés sur les standards du **Centre of Excellence in PM²** de la Commission. `[À confirmer]` : format/durée des examens.
  - **PM² Alliance** (pm2alliance.eu, communauté internationale non-profit) : paliers **Basic → Essentials → Advanced** (+ Agile PM², EUPM², SPM², Trainer niveau 3, PfM² Portfolio) — programme historique d'OpenPM². `[À confirmer]` : relation exacte des 2 programmes aujourd'hui (le PM² GROUP se présente comme l'initiative officielle « by the European Commission »).
- **Coûts d'adoption** : méthode/templates = 0 € ; coûts = formation payante (montants `[À confirmer]`), certification (frais `[À confirmer]`), outillage optionnel (OpenProject communautaire = gratuit).
- **Tailoring (adaptation)** : la méthode est **flexible et modulaire**, à adapter à la taille du projet (webinaire QRP International). Les variantes officielles de tailoring : **EUPM²** (contexte UE) et **SPM²** (soutenable) — pm2alliance.eu.
- **Pièges** :
  - **« Template zombies »** — produire des documents par conformisme plutôt que pour la valeur (cité dans l'article PMPeople/PM² Alliance : *« we should only produce those documents that help to achieve our project management goals »*) ;
  - sur-gouverner un petit projet (d'où l'anti-surcharge du kit : chaque plan de gestion = `envisagé / utilisé / ignoré` — `projet.md` §4) ;
  - confondre les rôles (kit : **MOE ≠ gestionnaire**, rule dans `gate-RfP.md`) ;
  - sauter les logs au démarrage → dérive non tracée (risques/incidents/décisions).

## 4. Artefacts & templates

### 4.1 Catalogue officiel (en amont)

> **Version de référence : v3.0.1** (33 templates — source : ZIP officiel [« PM² Artefacts v3.0.1 2022 »](https://pm2.europa.eu/document/download/8cb614a3-3e03-4479-8b07-1ab4f0886dc8_en?filename=PM%C2%B2%20Artefacts%20v3.0.1%202022.zip), noms de fichiers officiels extraits le 29/11/2026 ; corroboré par l'[article PM² Alliance](https://pm2alliance.eu/our-news/pm%C2%B2-artefacts-with-pmpeople) : « A total of 33 document templates »).
> Nommage officiel : `PM2-<nn>.<phase>.<type>` — I = Initiating, P = Planning, E = Executing, MC = Monitor & Control (Log/CHL = checklist), C = Closing.
> **Évolution v3.1 (2025-12-09)** : 32 artefacts — **PM2-20 (Project Status Report EVM) supprimé** (source : « PM2-Project Artefacts Change Note v3.0.1 to v3.1 » + sommaire du PDF v3.1, 246 p., lu le 29/11/2026).

| Code | Artefact (officiel / FR) | Phase | Gate |
|---|---|---|---|
| PM2-01.I | Project Initiation Request / Demande de lancement | Initiating | → Phase-Exit (RfP) |
| PM2-02.I | Business Case / Cas d'usage | Initiating | → RfP |
| PM2-03.I | Project Charter / Charte du projet | Initiating | → RfP |
| PM2-04.P | Project Handbook / Manuel du projet | Planning | → RfE |
| PM2-05.P | Project Stakeholder Matrix / Matrice des parties prenantes | Planning | → RfE |
| PM2-06.P | Project Work Plan / Plan de travail | Planning | → RfE |
| PM2-07.P | Outsourcing Plan / Plan d'externalisation | Planning | → RfE |
| PM2-08.P | Deliverables Acceptance Plan / Plan d'acceptation des livrables | Planning | → RfE |
| PM2-09.P | Transition Plan / Plan de transition | Planning | → RfE |
| PM2-10.P | Business Implementation Plan / Plan de mise en œuvre (métier) | Planning | → RfE |
| PM2-11.P | Requirements Management Plan / Plan de gestion des exigences | Planning + M&C | — |
| PM2-12.P | Project Change Management Plan / Plan de gestion des changements | Planning + M&C | — |
| PM2-13.P | Risk Management Plan / Plan de gestion des risques | Planning + M&C | — |
| PM2-14.P | Issue Management Plan / Plan de gestion des problèmes | Planning + M&C | — |
| PM2-15.P | Quality Management Plan / Plan de gestion de la qualité | Planning + M&C | — |
| PM2-16.P | Communications Management Plan / Plan de gestion de la communication | Planning + M&C | — |
| PM2-17.E | Meeting Agenda / Ordre du jour de réunion | Executing | — |
| PM2-18.E | Minutes of Meeting / Procès-verbal de réunion | Executing | — |
| PM2-19.E | Project Status Report / Rapport d'état (1 page, PSC) | Executing | — |
| PM2-20.E | Project Status Report **EVM** / Rapport d'état EVM | Executing | — *(retiré en v3.1)* |
| PM2-21.E | Change Request Form / Demande de modification | Executing + M&C | — |
| PM2-22.E | Project Progress Report / Rapport d'avancement (vs baselines) | Executing + M&C | — |
| PM2-23.MC.Log | Risk Log / Journal des risques | M&C | — |
| PM2-24.MC.Log | Issue Log / Journal des incidents | M&C | — |
| PM2-25.MC.Log | Decision Log / Journal des décisions | M&C | — |
| PM2-26.MC.Log | Change Log / Journal des changements | M&C | — |
| PM2-27.MC.CHL | Phase-Exit Review Checklist / Liste de contrôle de sortie de phase | M&C | RfP/RfE/RfC |
| PM2-28.MC.CHL | Quality Review Checklist / Checklist de revue qualité | M&C | — |
| PM2-29.MC.CHL | Deliverables Acceptance Checklist / Checklist d'acceptation des livrables | M&C | — |
| PM2-30.MC.CHL | Transition Checklist / Checklist de transition | M&C | — |
| PM2-31.MC.CHL | Business Implementation Checklist / Checklist d'implémentation métier | M&C | — |
| PM2-32.MC.CHL | Stakeholders Checklist / Checklist des parties prenantes | M&C | — |
| PM2-33.C | Project End Report / Rapport de fin de projet | Closing | → RfC |

### 4.2 Statut dans le kit

> 22 des 33 artefacts officiels sont implémentés. Chaque template = 1 fichier MD + 1 skill `ap-pm2-*` (générées par `tools/gen_skills.py`).

| Code | Dans le kit ? | Skill `ap-pm2-*` associée |
|---|---|---|
| PM2-01.I | ✅ [`01 Lancement/PM2-01.I-demande-de-lancement-de-projet.md`](01%20Lancement/PM2-01.I-demande-de-lancement-de-projet.md) | `ap-pm2-01-demande-de-lancement-de-projet` |
| PM2-02.I | ✅ [`01 Lancement/PM2-02.I-cas-dusage-business-case.md`](01%20Lancement/PM2-02.I-cas-dusage-business-case.md) | `ap-pm2-02-cas-dusage-business-case` |
| PM2-03.I | ✅ [`01 Lancement/PM2-03.I-charte-du-projet.md`](01%20Lancement/PM2-03.I-charte-du-projet.md) | `ap-pm2-03-charte-du-projet` |
| PM2-04.P | ✅ [`02 Planification/PM2-04.P-manuel-du-projet.md`](02%20Planification/PM2-04.P-manuel-du-projet.md) | `ap-pm2-04-manuel-du-projet` |
| PM2-05.P | ✅ [`02 Planification/PM2-05.P-matrice-des-parties-prenantes.md`](02%20Planification/PM2-05.P-matrice-des-parties-prenantes.md) | `ap-pm2-05-matrice-des-parties-prenantes` |
| PM2-06.P | ✅ [`02 Planification/PM2-06.P-plan-de-travail.md`](02%20Planification/PM2-06.P-plan-de-travail.md) | `ap-pm2-06-plan-de-travail` |
| PM2-07.P | ✅ [`02 Planification/PM2-07.P-plan-dexternalisation.md`](02%20Planification/PM2-07.P-plan-dexternalisation.md) | `ap-pm2-07-plan-dexternalisation` |
| PM2-08.P | ✅ [`02 Planification/PM2-08.P-plan-dacceptation-des-livrables.md`](02%20Planification/PM2-08.P-plan-dacceptation-des-livrables.md) | `ap-pm2-08-plan-dacceptation-des-livrables` |
| PM2-09.P | ✅ [`02 Planification/PM2-09.P-plan-de-transition.md`](02%20Planification/PM2-09.P-plan-de-transition.md) | `ap-pm2-09-plan-de-transition` |
| PM2-10.P | ✅ [`02 Planification/PM2-10.P-plan-de-mise-en-œuvre-de-lactivité.md`](02%20Planification/PM2-10.P-plan-de-mise-en-œuvre-de-lactivité.md) | `ap-pm2-10-plan-de-mise-en-œuvre-de-lactivité` |
| PM2-11.P | ✅ [`02 Planification/PM2-11.P-plan-de-gestion-des-exigences.md`](02%20Planification/PM2-11.P-plan-de-gestion-des-exigences.md) | `ap-pm2-11-plan-de-gestion-des-exigences` |
| PM2-12.P | ✅ [`02 Planification/PM2-12.P-plan-de-gestion-des-changements.md`](02%20Planification/PM2-12.P-plan-de-gestion-des-changements.md) | `ap-pm2-12-plan-de-gestion-des-changements` |
| PM2-13.P | ✅ [`02 Planification/PM2-13.P-plan-de-gestion-des-risques.md`](02%20Planification/PM2-13.P-plan-de-gestion-des-risques.md) | `ap-pm2-13-plan-de-gestion-des-risques` |
| PM2-14.P | ✅ [`02 Planification/PM2-14.P-plan-de-gestion-des-problèmes.md`](02%20Planification/PM2-14.P-plan-de-gestion-des-problèmes.md) | `ap-pm2-14-plan-de-gestion-des-problèmes` |
| PM2-15.P | ✅ [`02 Planification/PM2-15.P-plan-de-gestion-de-la-qualité.md`](02%20Planification/PM2-15.P-plan-de-gestion-de-la-qualité.md) | `ap-pm2-15-plan-de-gestion-de-la-qualité` |
| PM2-16.P | ✅ [`02 Planification/PM2-16.P-plan-de-gestion-de-la-communication.md`](02%20Planification/PM2-16.P-plan-de-gestion-de-la-communication.md) | `ap-pm2-16-plan-de-gestion-de-la-communication` |
| PM2-18.E | ✅ [`03 Exécution/PM2-18.E-procès-verbal-de-réunion.md`](03%20Exécution/PM2-18.E-procès-verbal-de-réunion.md) | `ap-pm2-18-procès-verbal-de-réunion` |
| PM2-19.E | ✅ [`04 Suivi-Controle/PM2-19.E-rapport-détat-de-projet.md`](04%20Suivi-Controle/PM2-19.E-rapport-détat-de-projet.md) | `ap-pm2-19-rapport-détat-de-projet` |
| PM2-21.E | ✅ [`04 Suivi-Controle/PM2-21.E-demande-de-modification.md`](04%20Suivi-Controle/PM2-21.E-demande-de-modification.md) | `ap-pm2-21-demande-de-modification` |
| PM2-22.E | ✅ [`04 Suivi-Controle/PM2-22.E-rapport-détat-de-projet-scorecard.md`](04%20Suivi-Controle/PM2-22.E-rapport-détat-de-projet-scorecard.md) | `ap-pm2-22-rapport-détat-de-projet-scorecard` |
| PM2-27.MC | ✅ [`04 Suivi-Controle/PM2-27.MC-liste-de-contrôle-de-sortie-de-phase.md`](04%20Suivi-Controle/PM2-27.MC-liste-de-contrôle-de-sortie-de-phase.md) | `ap-pm2-27-liste-de-contrôle-de-sortie-de-phase` |
| PM2-33.C | ✅ [`05 Cloture/PM2-33.C-rapport-de-fin-de-projet.md`](05%20Cloture/PM2-33.C-rapport-de-fin-de-projet.md) | `ap-pm2-33-rapport-de-fin-de-projet` |

Checklists du kit : [`checklists/gate-RfP.md`](checklists/gate-RfP.md) · [`checklists/gate-RfE.md`](checklists/gate-RfE.md) · [`checklists/gate-RfC.md`](checklists/gate-RfC.md) (transpositions du PM2-27 officiel) · [`checklists/role-cp.md`](checklists/role-cp.md) (seule checklist de rôle).

### 4.3 Écarts = WPs de templates à créer

**11 artefacts officiels absents du kit** (code → artefact) :

- **PM2-17.E** — Meeting Agenda (ordre du jour)
- **PM2-20.E** — Project Status Report EVM *(retiré officiellement en v3.1 → à créer seulement si on garde la v3.0.1 de référence)*
- **PM2-23.MC.Log** — Risk Log (journal des risques)
- **PM2-24.MC.Log** — Issue Log (journal des incidents)
- **PM2-25.MC.Log** — Decision Log (journal des décisions) — le kit a déjà un `_openkizuna/registry/decisions.md` (registre de décisions du méta-projet) : un template MD générique comblerait l'écart
- **PM2-26.MC.Log** — Change Log (journal des changements)
- **PM2-28.MC.CHL** — Quality Review Checklist
- **PM2-29.MC.CHL** — Deliverables Acceptance Checklist
- **PM2-30.MC.CHL** — Transition Checklist
- **PM2-31.MC.CHL** — Business Implementation Checklist
- **PM2-32.MC.CHL** — Stakeholders Checklist

À tracer en WPs dans `_openkizuna/backlog/` (proposition, `[À confirmer]` par l'utilisateur) — priorité suggérée : les **4 logs (23-26)** (cœur du M&C officiel, quick start EC) puis les **5 checklists (28-32)** (complément direct des gates du kit).

## 5. Skills « humaines » nécessaires

> Compétences attendues des porteurs de rôles. Sources : slides « PM² Essentials — Open » (EC) · OpenProject *PM² Guide* ch. 4 · étude comparative Pantouvakis 2017 (PM² se réfère aux éléments du référentiel de compétences **IPMA ICB** — synergie reconnue, source : Wikipédia FR, réf. IEEE).

- **Sponsor / PO** : posture sponsor (go/no-go), prise de décision de gouvernance, pilotage haut niveau, détention des risques business, communication avec l'AGB, connaissance du business du projet.
- **Business Manager / BM** : coordination du business au quotidien, definition des objectifs business, pilotage de l'adoption (BIG), communication interne/externe, suivi des bénéfices.
- **Chef de projet / PM** : planification (WBS, plan de travail, coûts/délais), coordination & facilitation, gestion des risques/incidents/changes, reporting (status/progress), gestion des parties prenantes, tenue des logs, assurance qualité (avec le QAM).
- **MOE / Fournisseur / SP** : expertise technique de la solution, proposition de solutions (Business Case), gestion des externalisations/contrats, transition vers l'exploitation.
- **QAM (recommandé)** : assurance qualité, revues qualité, non-conformités.
- **Transverses** : RASCI (lecture/attribution des responsabilités — la matrice officielle du guide), work breakdown, gestion des parties prenantes, communication, leadership, « mindsets » PM² (éthique, virtudes — publication 2025). `[À confirmer]` : correspondance détaillée ICB↔PM² par rôle (l'étude 2017 la signale sans table jointe).

## 6. Outils opensource dédiés

| Outil | Usage PM2 | Licence | Lien | Note |
|---|---|---|---|---|
| **OpenProject** | GED/planification/réunions ; **implémente le standard PM²** (module natif « PM² and PMflex ») + guide PM² embarqué + **MCP Server officiel** | GPL-3.0 | [openproject.org/pm2](https://openproject.org/pm2/) | **Connecté au kit** (`op_id: "1234"` dans `_openkizuna/fiche.md`) ; cible MCP v17.9 (`docs/guide.md` §5) |
| **SuperProductivity** | Gestion des tâches/WP de l'équipe (1 WP = 1 tâche) | GPL-3.0 | [superproductivity.app](https://superproductivity.app/) | **Connecté au kit** via `sp_project:` (export `backlog/` à prévoir) |
| PMPeople | PMIS « projet économie » orienté PM² (documents + collaboration) | **Non libre** (freemium) | [pmpeople.org](https://pmpeople.org/) | Mentionné par PM² Alliance ; pas opensource — à ne pas confondre |
| pm2.guide | Templates d'artefacts en ligne (logs, plans) | `[À confirmer]` | [pm2.guide](https://pm2.guide/change-log) | Provenance non officielle |
| Templates officiels (Word/Excel) | Les 33 artefacts officiels | Libre (CC BY 4.0 en v3.1) | [pm2.europa.eu/pm2-artefacts](https://pm2.europa.eu/pm2-artefacts_en) | Formats propriétaires — le kit les transpose en Markdown |

> Pas d'outils opensource « dédiés PM² » majeurs trouvés au-delà d'OpenProject (recherche du 29/11/2026). Le kit lui-même est un outil Markdown + agent (`CC BY-SA 4.0` pour le contenu).

## 7. Pratiques, métiers, compétences

- **Pratiques associées** : gates de sortie de phase (**RfP/RfE/RfC** au kit = *Phase-Exit Review* officiel, pilotés par la PM2-27) · matrice **RASCI** (Responsible, Accountable, Supports, Consulted, Informed — la matrice de responsabilité officielle du guide) · **WBS** (Work Breakdown Structure) · 4 **logs** M&C (risques, incidents, décisions, changements) · **lessons learned** / rapport de fin · **Earned Value Management** (optionnel, PM2-20 v3.0.1) · gestion des parties prenantes (matrice + checklist) · revue qualité · configuration management (dans le Quality Management Plan) · business implementation & transition (réalisation des bénéfices) · *phase-exit reviews* avec recueil de leçons.
- **Métiers / contextes d'application** : née pour les projets **informatiques** de la Commission (2007), aujourd'hui **tout domaine** ; utilisée par les **institutions et agences européennes** et de plus en plus par les **administrations nationales** et le **secteur privé** (pm2group.eu) ; exemple cité : **adoption par le Ministère de la Défense français** (newsroom PM² GROUP, 2023). Le kit l'applique au projet votre organisation (médiatorue publique — contexte francophone).
- **Compétences transverses** : gouvernance projet (comités, escalade), pilotage par les risques, communication stakholder, conduite du changement (rapproché : GIH), qualité, coûts/délais, leadership & éthique (PM² Mindsets & Virtues).

## 8. Sources d'informations et sites de référence

| Ressource | Ce que ça vaut |
|---|---|
| [**pm2.europa.eu**](https://pm2.europa.eu/) — site officiel (EC, DG Digital Services) | **Le** portail officiel : guides, artefacts, overviews, leaflets, canvases, formations, FAQ, contact `EC-Methodologies@ec.europa.eu` |
| [Office des publications de l'UE — PM²](https://op.europa.eu/en/publication-detail/-/publication/97cc2f12-c648-11ee-95d9-01aa75ed71a1/language-en) | Les guides officiels (toutes langues) |
| [**pm2group.eu**](https://pm2group.eu/) — PM² GROUP (NL, non-profit) | Certification (Foundation/Practitioner), accréditation formateurs, newsroom, « Certification Council » |
| [**pm2alliance.eu**](https://pm2alliance.eu/) — PM² Alliance (communauté OpenPM²) | Historique, traductions du guide, tailoring (EUPM²/SPM²), conférences, certifications historiques |
| [europa.eu/pm2](https://europa.eu/pm2/quick-start-guide_en) | Quick start guide officiel |
| [Interoperable Europe — PM² Community Platform](https://interoperable-europe.ec.europa.eu/collection/pm2-methodologies) | Plateforme communautaire (collections, discussions) |
| [EU Academy — PM² Essentials](https://academy.europa.eu/courses/pm-c1-pm-essentials-project-management-methodology) | E-learning officiel gratuit |
| [OpenProject — PM² Guide](https://openproject.org/docs/project-management-guide/1-introduction/) | Adaptation en ligne pédagogique (rôles, phases, artefacts) — la meilleure lecture web « lean » |
| [Wikipédia FR « PM² »](https://fr.wikipedia.org/wiki/PM%C2%B2) · [EN](https://en.wikipedia.org/wiki/PM%C2%B2) | Historique, synthèse, comparaisons (ISO 21500, IPMA) |
| [project-management.pm (récap du guide)](https://www.project-management.pm/project-management-methodology-guide-pm2/) · [pm2alliance.eu — « The PM² Artefacts »](https://pm2alliance.eu/the-pm2-artefacts/) | Portails secondaires de téléchargement (à traiter avec distance) |
| Étude Pantouvakis 2017 (IEEE) « How can IPMA contribute to new PM2 EU commission standard? » | Analyse indépendante PM²↔IPMA ICB (via Wikipédia FR) |

## 9. Skills & MCP « utiles »

### 9.1 Skills du kit (existantes)

**22 skills `ap-pm2-*`** — 1 skill = 1 document de méthode ; protocole de remplissage en **modes A/B/C** (direct / entretien / écoute passive — `AGENT-projet.md` §3), discipline `[À confirmer]` + source, frontmatter à jour à chaque remplissage. Générées par `tools/gen_skills.py` (source unique : `referentiel-templates-PM2.md` + templates).

| Phase | Skills |
|---|---|
| Lancement | `ap-pm2-01` demande de lancement · `ap-pm2-02` cas d'usage · `ap-pm2-03` charte |
| Planification | `ap-pm2-04` manuel · `ap-pm2-05` parties prenantes · `ap-pm2-06` travail · `ap-pm2-07` externalisation · `ap-pm2-08` acceptation · `ap-pm2-09` transition · `ap-pm2-10` mise en œuvre · `ap-pm2-11` exigences · `ap-pm2-12` changements · `ap-pm2-13` risques · `ap-pm2-14` problèmes · `ap-pm2-15` qualité · `ap-pm2-16` communication |
| Exécution | `ap-pm2-18` PV de réunion |
| Suivi-Contrôle | `ap-pm2-19` état projet · `ap-pm2-21` demande de modification · `ap-pm2-22` scorecard · `ap-pm2-27` sortie de phase |
| Clôture | `ap-pm2-33` rapport de fin |

### 9.2 Candidates `[À confirmer]` (à tracer en WPs)

- **1 skill par log manquant** (si templates créés) : `ap-pm2-23` risques · `ap-pm2-24` incidents · `ap-pm2-25` décisions · `ap-pm2-26` changements.
- **Checklists de rôle manquantes** : le kit n'a que `checklists/role-cp.md` → `role-sponsor` · `role-bm` · `role-moe` (rapproché : les 4 rôles piliers de `projet.md` §2).
- **Skill « gate » orchestrateur** : 1 skill qui vérifie la checklist de sortie (PM2-27) et propose le passage de phase — actuellement c'est le protocole `AGENT-projet.md` §3.3 qui le fait, pas une skill dédiée.
- `ap-pm2-17` (agenda) / `ap-pm2-20` (EVM) si les templates sont créés.

### 9.3 MCP « utiles »

| Serveur MCP | Usage PM2 | État dans le kit |
|---|---|---|
| **OpenProject MCP** (serveur officiel documenté) | Lecture/écriture directe : WP = packages de travail, artefacts = docs à importer, phases/gates | **Ciblé (v17.9) — non implémenté** (`docs/guide.md` §5.2 « plus tard ») ; `op_id` déjà dans le frontmatter |
| **GitHub** (forge) | Git du kit + issues (suggestions) | **Implémenté globalement** (`WP-0038`) |
| **GitLab** (forge) | Fork de votre organisation privé | **Absent** — binaire + token à fournir (`WP-0038`) |
| **Calendrier ICS** | Jalons / dates de gates en invitations | Idée (`docs/guide.md` §5.2) |
| **Obsidian Local REST API** | Requêtes directes sur le vault (projets Obsidian) | Idée (`docs/guide.md` §5.2) |
| Notion · Jira · Azure DevOps | Export/import d'artefacts & WPs vers outils d'équipe | Idées (`docs/guide.md` §5.2) |

## 10. Liens, redondances, contradictions avec les autres méthodes

> Méthodes du kit : **PfM2** (portefeuille), **PgM2** (programmes, méthode M² maison), **ITIL4** (pratiques/ITIL, marque blanche), **GestionImpactHumain** (transverse), **Doc** (doc produit) + places réservées : Scrum, SAFe, PRINCE2, PMP, Lean, Lean6Sigma, PMFLEX. Base : audit de vocabulaire 27/11 (`_openkizuna/registry/decisions.md`) + `docs/guide.md` §6 + web ci-dessus.

- **PfM2 ↔ PM2 (projet ↔ portefeuille)** : PM² a **officiellement** une sœur portefeuille (**PM²-PfM Guide v1.5**, EN) — le dossier PfM2 du kit (`methode/PfM2/fr/`, squelette 29/11) doit s'aligner dessus ; **correction 29/11** : les phases 01..05 de PM² sont des **phases de projet**, PAS du portefeuille (le portefeuille a sa propre structure). Articulation attendue : un projet PM² **appartient** à un chantier PfM2 (appartenance = 1 owner + N identifiés, `WP-0066`).
- **PgM2 ↔ PM2** : sœur officielle **PM²-PgM v1.0** (programmes) — le programme regroupe des projets PM² ; rôles PgO/PgBM/PgSC (nommage visible dans l'Overview 2025 PgM).
- **GestionImpactHumain ↔ PM2** : chevauchement sur le **Business Implementation** (PM2-10 + BIG + Business Implementation Checklist PM2-31) — GIH-01..07 est le complément **marque blanche** (pas de modèle propriétaire nommé, ex. Prosci) du côté humain ; partage du **vocabulaire parties prenantes** (PM2-05 Stakeholder Matrix ↔ GIH-02 analyse des parties prenantes du changement). Direction : GIH transverse, invocable dans n'importe quelle phase PM² (WP-0051).
- **Doc ↔ PM2** : distinction fondamentale kit — **artefact de projet** (PM2-XX, data de gestion) ≠ **doc de produit** (DOC-*.P, livrable par audience, WP-0055) ; le **PM2-08** (acceptation des livrables) est le point de contrôle qui peut couvrir les docs produit. Redondance tolérée par design (redondance acceptée, l'IA assiste l'auteur).
- **PRINCE2** : convergence gates (« Phase-Exit Review » PM² ≈ revue de stage PRINCE2) et organe de pilotage (PSC ≈ Project Board) ; **nuance** : PM² impose un cycle **en cascade** à 4 phases (comme PRINCE2), là où PMBOK/ISO 21500 organisent en **groupes de processus** (Wikipédia FR). Les noms de gates du kit **RfP/RfE/RfC** sont une **transposition du kit**, pas du vocabulaire officiel (les checklists kit le disent : « transposition du PM2-27 »).
- **PMP/PMBOK** : PM² a une terminologie proche d'**ISO 21500** mais des processus/livrables propres (Wikipédia FR) ; pas de mapping officiel PM²↔PMBOK → à documenter au moment du dossier PMP `[À confirmer]`.
- **Scrum** : PM² a **officiellement** son adaptation agile (**PM²-Agile Guide v3.0.1**, EN/FR/ES) — le dossier Scrum du kit devra renvoyer vers PM²-Agile pour le cas « projet agile dans une organisation PM² ».
- **PMFLEX** : méthode de gestion de projet **agile** (souvent citée avec PM² par OpenProject, qui implémente les deux standards) — détails `[À confirmer]` (WP-0068 passe 5 : « à identifier d'abord sur le web »).
- **ITIL4** : le **Transition Plan** PM2-09 (projet → exploitation) articule avec les pratiques ITIL de transition (change enablement) — squelette ITIL4 du kit en marque blanche (WP-0067).
- **Lean / Lean6Sigma** : pas d'articulation trouvée côté PM² officiel ; Lean6Sigma touche la qualité (PM2-15) au niveau pratique. `[À confirmer]`
- **Collision vocabulaire (kit)** : « Sponsor » (kit) = **Project Owner** (officiel) ; « MOE/Fournisseur » (kit, renommé 24/11) = **Solution Provider** (officiel) ; le kit parle en **FR** (Demande de lancement) vs officiel **EN** (Project Initiation Request) — les codes PM2-XX sont **identiques** des deux côtés (garant de non-ambiguïté). Le rôle « SPO » du kit (méthodologue) n'a pas d'équivalent officiel identifié `[À confirmer]`.
