---
methode: "PgM2"
doc: "dossier"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — dossier de méthode (WP-0068) : synthèse du kit + recherche web ; PgM2 = la méthode M² maison du kit pour la gestion de **programmes** — le nom « PgM² » est très probablement dérivé du guide officiel **PM²-PgM v1.0** (Commission européenne, op.europa.eu, licence ouverte, vérifié 29/11) ; le kit définit un **flux maison (marque locale) aligné sur le modèle officiel, sans le recopier** (pattern de la famille M² : PM2↔PM² · PgM2↔PM²-PgM · PfM2↔PM²-PfM) ; `[À confirmer]` le nom exact + la définition + le degré d'alignement (mode B)"
---

# Dossier de méthode — PgM2 (gestion de programmes — méthode M² maison)

> **Ce que c'est** : PgM2 = la **méthode M² maison** du kit pour la gestion de **programmes** — un
> **programme** = un ensemble de **projets liés**, pilotés ensemble pour un **bénéfice commun**
> (définition officielle de la famille M² — PM²-PgM Guide v1.0 : « collection of projects and
> tasks aimed towards a common goal, which are managed in a coordinated way to obtain benefits and
> control that could not be obtained from managing each project or task individually » — §1 ;
> convergente avec PMI/ISO). **Famille M²** : le kit a **3 méthodes M² maison** — **PM2** (projet)
> · **PgM2** (programme) · **PfM2** (portefeuille) — et **chacune a un modèle officiel** :
> PM² Project Management Guide (3.0.1 → 3.1) · **PM² Programme Management Guide (PM²-PgM, v1.0,
> 2021)** · PM² Portfolio Management Guide (PM²-PfM, v1.5) — tous publiés par la
> **Commission européenne** (op.europa.eu, licences ouvertes —
> <https://pm2.europa.eu/pm2-resources_en>). Le nom « **PgM²** » du kit est **très probablement
> dérivé** du guide officiel **PM²-PgM** (comme « PM2 » s'appuie sur PM² et « PfM2 » sur PM²-PfM).
> **Position** : le niveau **intermédiaire** entre **projet** (PM2) et **portefeuille** (PfM2) —
> le **scope multi-niveaux** (WP-0028) : **pf** (portefeuille) → **pgm** (programme) →
> **prj** (projet) → prd (produit) → srv (service) → vs (value stream). PgM2 est le niveau **pgm**.
> **Statut dans le kit** : place **réservée** — ce dossier est le premier fichier dans
> `methode/PgM2/fr/` ; **pas encore** de `referentiel*.md` → pas de templates, pas de skills
> générées (le générateur `tools/gen_skills.py` ne détecte que les `referentiel*.md` — note
> WP-0068). **`[À confirmer]`** (mode B) : le **nom exact** (PgM², PgM2, PgM — le kit écrit « PgM² »
> dans [`docs/comment-commencer.md`](../../../docs/comment-commencer.md) §5 et les décisions, le
> dossier WP-0068 écrit « PgM2 » ; la dérive depuis **PM²-PgM** est fortement suggérée, à
> confirmer), la **définition** formelle du kit, les **phases**, les **gates**, les **artefacts**,
> les **rôles** (les **modèles officiels PM²-PgM** existent — §1/§2/§4 — mais **le kit définit
> son flux** — marque locale).
> **Ambiguïté source** : le verbatim de l'utilisateur du 18/11 dit à la fois « PgM² pour **les
> programmes** » (`_openkizuna/registry/decisions.md` 18/11) et « PgM² pour **les projets** »
> ([`_openkizuna/backlog/WP-0045-activation-methodes.md`](../../../_openkizuna/backlog/WP-0045-activation-methodes.md)) —
> point ouvert tracé dans [`_openkizuna/backlog/WP-0042-doc-comment-commencer.md`](../../../_openkizuna/backlog/WP-0042-doc-comment-commencer.md) ;
> ce dossier suit l'interprétation **programmes** (cohérente avec la famille PfM²/PM²/PgM² et le
> niveau `pgm` de WP-0028).
> **À documenter** : cette posture (intro + §4.3) — **méthode maison = le kit DÉFINIT un flux
> (marque locale) ALIGNÉ sur le modèle officiel PM²-PgM** (pattern PM2↔PM², sans recopie) +
> **ISO 21503, PMI, MSP** en référence secondaire (style marque blanche, comme GIH — cf.
> [`../../GestionImpactHumain/fr/dossier.md`](../../GestionImpactHumain/fr/dossier.md)).

## 1. Guides officiels (FR/EN/autres)

**Règle de la méthode** : PgM2 est **maison** — il n'existe **pas de guide officiel** « PgM2 »
(marque locale du kit). **Mais il existe un modèle officiel de la famille M²** : le **PM²
Programme Management Guide (PM²-PgM) v1.0** (Commission européenne, 2021, licence ouverte) — la
**référence n°1** de ce dossier, **au-dessus d'ISO/PMI/MSP en pertinence pour le kit** (même
famille que les méthodes du kit) : le kit s'y **aligne sans la recopier** (pattern PM2↔PM² du
kit — cf. §10). Le reste de la section liste les références du domaine qui *inspirent* la
définition future — **citées, jamais copiées** (les dernières — ISO/PMI/MSP — en style marque
blanche, comme GIH).

> **⚠️ Correction de référence (29/11)** : le brouillon du dossier (et plusieurs usages courants)
> citent « **ISO 21504** » comme standard du *programme* — c'est **exactement l'inverse** :
> **ISO 21503 = programme management** (1ʳᵉ éd. 2017, 2ᵉ éd. 2022) et **ISO 21504 = portfolio
> management** (1ʳᵉ éd. 2015, 2ᵉ éd. 2022). La famille ISO/TC 258 : 21500 (projet) · 21502
> (leadership de projet) · **21503 (programme)** · **21504 (portefeuille)** · TR 21506
> (lexique). Source : <https://www.iso.org/standard/82868.html> (21503) ·
> <https://www.iso.org/standard/82867.html> (21504) ·
> <https://committee.iso.org/sites/tc258/home/projects/published/iso-21504.html> (« ISO 21504 is
> part of a wider family… including ISO 21500 on project management and **ISO 21503 on programme
> management** »). **Conséquence pour le kit** : ISO 21504 sert de référence à **PfM2**, ISO 21503
> à **PgM2** — à corriger dans les autres dossiers (PfM2) si besoin.

| Ressource | Langue | Type | Lien | Licence | Note |
|---|---|---|---|---|---|
| **PM² Programme Management Guide (PM²-PgM) v1.0** — Commission européenne (DG DIGIT, Publications Office) | EN | **Guide officiel — même famille M² que les méthodes du kit** | <https://op.europa.eu/en/publication-detail/-/publication/66d131c9-8b8c-11eb-b85c-01aa75ed71a1/language-en> · ressources : <https://pm2.europa.eu/pm2-resources_en> · page méthode : <https://pm2.europa.eu/pm2-methodologies/pm2-programme-management_en> | **Licence ouverte** (publications EU — « Published under an open licence, free for anyone to download, use, and share » ; ISBN 978-92-76-29635-5, DOI 10.2799/193169, publié 2021-03-22 — « même famille CC BY 4.0 que PM² » `[À confirmer : licence exacte]`) | **Référence n°1 du kit** (même famille que PM²/PfM²) : le nom « PgM² » du kit en est très probablement dérivé. Définition : « A 'Programme' is defined as collection of projects and tasks aimed towards a common goal, which are managed in a coordinated way to obtain benefits and control that could not be obtained from managing each project or task individually ». Contenu : processus + **templates d'artefacts** + guidelines + **mindsets**. Le guide **2025 Edition = « Coming soon »** (29/11) ; en attendant : **Overview 2025** (PDF : <https://pm2.europa.eu/document/download/77f595e3-bd34-43af-9fed-8820a0058586_en>) + **Highlights 2025** + **templates d'artefacts v1 (ZIP)** : <https://pm2.europa.eu/pm2-pgm-artefacts_en> + **Programme Initiation Canvas** (PPT/PDF) |
| **ISO 21503:2022** — *Project, programme and portfolio management — Guidance on programme management* | EN (+ titre FR) | Standard international (ISO/TC 258) | <https://www.iso.org/standard/82868.html> | © ISO (édition payante — échantillon iTeh : <https://cdn.standards.iteh.ai/samples/82868/064e517b52a6478c880f0b3cc5266fbe/ISO-21503-2022.pdf>) | **LE** standard international du programme (2ᵉ éd. 2022-02, 17 p. ; remplace ISO 21503:2017). Définition : « programme = group of programme components managed in a coordinated way to realize benefits ». Rôles nommés : programme sponsor · programme manager · programme management team (§5.5). Pratiques : risk/issue, change control, quality, resources, schedule, budget, stakeholder engagement & reporting, **benefit management** (§6) |
| **ISO 21504:2022** — *Guidance on portfolio management* | EN (+ FR) | Standard international | <https://www.iso.org/standard/82867.html> | © ISO | **Référence de PfM2, pas de PgM2** (voir correction ci-dessus) — cité ici car le portefeuille *contient* les programmes (« portfolio component = project, programme, portfolio, or other related work ») |
| **PMI — *The Standard for Program Management*** — 5ᵉ éd. (2024) / 4ᵉ éd. (2017, ANSI/PMI 08-002-2017) | EN | Standard (PMI) | <https://www.pmi.org/standards/program-management> · <https://www.pmi.org/standards/program-management-fifth-edition> | © PMI (payant ; 5ᵉ éd. offerte aux membres PMI depuis 03/2024) | Le standard de marché. **4ᵉ éd. 2017** : principle-based, **5 performance domains** (Program Strategy Alignment · **Program Benefits Management** · Program Stakeholder Engagement · Program Governance · Program Life Cycle Management), cycles de vie definition → delivery → closure, rôles §1.7-1.9 (program manager / sponsor / PMO). **5ᵉ éd. 2024** : « 8 principles » + 1 nouveau performance domain [À confirmer : détail des changements — accès réservé membres] |
| **PRINCE2 Programme Management** (ex-**MSP** — *Managing Successful Programmes*) — 5ᵉ éd. | EN (exam FR) | Méthode + certification (AXELOS / PeopleCert) | <https://www.peoplecert.org/Frameworks-Professionals/MSP-Framework> · <https://www.peoplecert.org/browse-certifications/project-programme-and-portfolio-management/MSP-6> | © AXELOS (guide payant, exams payants) | Renommée « PRINCE2 Programme Management » (ex-MSP) ; modules **MSP Foundation + Practitioner** (5ᵉ éd. 2025 [À confirmer : date exacte de la 5ᵉ éd.]). Vocabulaire : **SRO** (Senior Responsible Owner) · **Programme Board** · Director |
| **PgMP** (*Program Management Professional*) — certification PMI | EN (CN) | Certification | <https://www.pmi.org/certifications/program-management-pgmp> · handbook : <https://www.pmi.org/-/media/pmi/documents/public/pdf/certifications/program-management-professional-handbook-english.pdf> (rév. 11/03/2024) | © PMI | Processus 2024 : panel review + exam (170 QCM, 4 h) ; ECO 03/2024 : Strategic Program Alignment 15 % · **Program Life Cycle Management 44 %** · Benefits Alignment 11 % · Stakeholder Engagement 16 % · Governance 14 % |
| **UK Government — *Government Functional Standard for Project Delivery* (TEAL Book), ch. 13** | EN | Norme publique (gov.uk) | <https://projectdelivery.gov.uk/teal-book/home/part-d-managing-programmes-and-projects/chapter-13-the-governance-and-management-of-programmes-and-projects/> | © Crown — libre (licence Open Government) | **Source libre** de qualité sur la gouvernance de programme : SRO · programme/project board (composition, terms of reference, pas trop grand) · programme/project manager — utile pour PgM2 §2/§5 |
| **APM Body of Knowledge** (*Directing Change*) | EN | Référentiel professionnel (APM) | <https://www.apm.org.uk/media/mqaayi4k/directing-change-sample-chapter.pdf> | © APM (échantillon public) | Définition de la **gouvernance** de programmes + rôle du **governance board** + assurance ; le « line of sight » board/sponsor/manager |
| **ISO 21500:2021 / ISO 21502:2020** | EN | Standards (famille TC 258) | <https://www.iso.org/standard/77964.html> [À confirmer : n° exact 21500:2021] | © ISO | La famille projet (référence de PM2) — cités car 21503:2022 est « aligné » sur ces deux éditions |

> **Rappel** : les référentiels **ISO/PMI/MSP/TEAL/APM** ne sont **pas redistribués** dans le kit
> (style marque blanche — cités, jamais copiés, comme GIH) ; le **PM²-PgM** est un guide
> **libre de la famille M²** — le kit s'y **aligne** (pattern PM2↔PM²) sans recopier ses
> templates tels quels (adaptation Markdown du kit — cf. §4.2/§10). Si un document veut *citer*
> du texte **propriétaire** (ISO/PMI/MSP) → règle de la **piste licence** (cf. le slot
> `methode/prosci/` du kit).

## 2. Récap des rôles

Rôles **PgM2 du kit** : **`[À confirmer]`** (mode B) — les rôles PgM2 sont **définis par la
méthode** (mode B), **pas par le web**. Deux sources de matière d'entretien : (1) les rôles
**officiels PM²-PgM** (guide de la famille — ci-dessous) ; (2) les rôles **usuels du domaine**
(ISO/PMI/MSP/TEAL — cf. tableau en bas de section).

**Rôles officiels du guide PM²-PgM** (source : page méthode pm2.europa.eu, vérifiée 29/11 —
« The PM²-PgM Governance Model defines roles, responsibilities, and decision-making authority » +
**RAM** = Responsibilities Assignment Matrix) :

| Rôle PM²-PgM (officiel) | Domaine d'usage | Correspondance domaine |
|---|---|---|
| **Programme Owner** | Sommet de l'équipe de support (au-dessus du Programme Manager) | ≈ **Program Sponsor** (PMI §1.8) / **SRO** (MSP/TEAL) — `[À confirmer]` l'exactitude du mapping |
| **Programme Steering Committee** | Comité de pilotage (au-dessus de l'équipe de support, sous le « Appropriate Governance Body ») | ≈ **Programme Board** (MSP/TEAL) / **Program Governance Board** (PMI) |
| **Programme Manager** | Pilote le programme | ≈ **Program Manager** (PMI §1.7) |
| **Programme Business Manager** | Membre de l'équipe de support (côté « business ») | ≈ **Business Change Manager** (MSP) / BM `[À confirmer]` |
| **Business Implementation Group** | Membre de l'équipe de support | — `[À confirmer]` |
| **Project Managers** | En bas de la pile de gouvernance (les projets composants) | ≈ les CP de PM2 — chaque projet garde sa méthode |
| **Appropriate Governance Body** | Au-dessus du Steering Committee (le corps de gouvernance de l'organisation) | `[À confirmer]` |

Le tableau ci-dessous recense les rôles **usuels du domaine** (connaissance générale — sources §1)
qui serviront aussi de matière d'entretien :

| Rôle du domaine | Définition (connaissance générale) | Statut dans le kit |
|---|---|---|
| **Program Manager** (gestionnaire de programme) | Autorisé par l'organisation à diriger les équipes du programme ; aligne/intègre/contrôle les composants dans les performance domains ; gère l'incertitude et les risques transverses (source : PMI *Standard for Program Management* §1.7 — <https://www.pmi.org/standards/program-management>) | `[À confirmer]` — **porteur du programme** ; pas encore de `roles.md` PgM2 |
| **Program Sponsor** | Individu ou groupe qui fournit ressources et soutien, responsable d'assurer le succès ; souvent un exécutif (source : PMI §1.8) ; au Royaume-Uni : **SRO** (Senior Responsible Owner) — un seul SRO par programme, ne doit pas être le programme manager (source : TEAL ch. 13.3.3) | `[À confirmer]` — attention terminologique : « sponsor » existe déjà en PM² (sponsor du **projet**) — la redondance projet/programme est à trancher en mode B |
| **Programme Board / Program (Steering) Committee / Governance Board** | Comité de pilotage : gouverne, arbitre, approuve (composition, terms of reference, pas un moyen d'engagement des parties prenantes — TEAL ch. 13.3.4 ; PMI : « program steering committee… may be referred to as a program or portfolio governance board » ; APM : governance board) | `[À confirmer]` — **comité de pilotage du programme** ; 3 noms selon la référence (US/UK/APM) — le **vocabulaire est audité** (décision 27/11 : « en collision, le kit cède, la méthode garde son nom ») |
| **Programme Management Office (PMO / PPMO)** | Structure qui standardise les processus de gouvernance du programme, facilite le partage de ressources/méthodes/outils, supporte formation et reporting (source : PMI §1.9) | `[À confirmer]` — dans le domaine c'est une **structure**, pas un rôle ; à trancher si PgM2 l'artefactualise |
| **Program Team** | L'équipe de programme (membre du programme ou de projets composants — ISO 21503 §5.5.4 « programme management team ») | `[À confirmer]` |

- **Lien décision 27/11** ([`_openkizuna/registry/decisions.md`](../../../_openkizuna/registry/decisions.md) —
  « Les rôles = 2 types ») : le **vocabulaire des casquettes est fourni par la méthode active** —
  ce tableau alimentera un futur `roles.md` **PgM2** (rôles *templates*, RACI des livrables) —
  les rôles *effectifs* par chantier viendront ensuite par délégation.
- **Nuance** : comme pour GIH, ces rôles viennent du **domaine** (mode B les **définira** pour la
  méthode maison) — le web sert seulement de référence.

## 3. Guide de mise en place

**Ce que dit le modèle officiel PM²-PgM** (source : page méthode pm2.europa.eu, vérifiée 29/11) :
le programme est un **supra-projet** — il est **piloté** (Programme Manager, sous un Programme
Steering Committee et un Programme Owner — §2), il porte un **Business Case** + un **Charter**
(phase Initiating), un **Programme Handbook** (phase Planning), un **Benefits Realisation
Matrix** (Monitor & Control), et suit **4 phases — Initiating · Planning · Executing · Closing —
+ Monitor & Control** qui traverse toutes les phases, avec **3 gates de sortie : Ready for
Planning · Ready for Executing · Ready for Closing** (+ **Programme End** en fin de cycle) —
**même architecture que PM2** (Lancement/Planification/Exécution/Clôture + RfP/RfE/RfC) : c'est
le socle d'alignement le plus direct du kit. Le guide apporte aussi les **mindsets** (les
« Infrequently Asked Questions ») — cf. le leaflet « PM² Mindsets & Virtues, Ethics in action ».

**Ce que dit le reste du domaine** (connaissance générale — sources : ISO 21503 §4.2.4/§5-6 ·
PMI *Standard for Program Management*) : le **programme est un supra-projet** — il est **piloté**
(par un Program Manager, sous la gouvernance d'un sponsor/board), il porte un **Program Business
Case** (la justification économique du programme — ISO 21503 §4.2.4 « supporting a business
rationale, which defines the objectives of the programme »), un **Program Benefits Management
Plan** (le plan de gestion des bénéfices — ISO 21503 §6.6 « benefit management » : identification,
analyse, contrôle), un **Program Plan** (le plan de programme — ISO 21503 §6.2.3 « programme
design and planning » ; PMI : cycle definition → delivery → closure). ISO 21503 §4.2.4 liste les
activités d'**établissement** d'un programme : approche commune de gestion des composants,
gouvernance des parties prenantes, communication, réalisation précoce des bénéfices,
optimisation des ressources/coûts/délais/qualité, risques, alignement stratégique.

**Adoption dans le kit** :

1. **La méthode devient visible par présence** (décision 18/11, WP-0045) : créer
   `methode/PgM2/fr/` (ce dossier) suffit à ce que PgM2 soit **détectable** — aucun code, aucune
   liste codée.
2. **Le squelette** (modèle PfM2 du 29/11) : créer un `referentiel-programme-PgM2.md` — **à
   compléter en mode B** (entretien avec le porteur du programme) : phases / gates / artefacts /
   rôles / indicateurs du programme, comme pour PfM²
   ([`../../PfM2/fr/referentiel-portefeuille-PfM2.md`](../../PfM2/fr/referentiel-portefeuille-PfM2.md)).
3. **Le chantier programme** : un chantier « programme » porterait un `projet.md` avec
   `methode: PgM2` + `_openkizuna/` — sa structure (pas les `01..05` de PM²) serait **définie par le
   référentiel PgM2** (règle 29/11 : la structure d'un chantier est définie par **sa** méthode).
4. **`[À confirmer]`** : les **étapes** d'adoption PgM2 (la constitution du programme, le **choix
   des projets** qui entrent dans le programme, la **gouvernance** (qui décide quoi — board,
   droits de décision), le **reporting** (fréquence, vue sponsor)) — tout en mode B.

> **Piège du domaine** (connaissance générale) : confondre **programme** et **portefeuille** —
> des composants liés « seulement par une source de support, une technologie ou des parties
> prenantes communes » sont **souvent mieux gérés comme portefeuille** que comme programme
> (PMI §1.2) — la frontière PgM2 ↔ PfM2 est le sujet de mode B n°1.

## 4. Artefacts & templates

### 4.1 Catalogue (en amont)

**Artefacts officiels du guide PM²-PgM** (source : page méthode pm2.europa.eu, vérifiée 29/11 —
« PM²-PgM Artefacts (v.1.0) — ZIP de templates » : <https://pm2.europa.eu/pm2-pgm-artefacts_en>) :

| Phase PM²-PgM | Artefacts officiels | Correspondance PM2 (kit) |
|---|---|---|
| **Initiating** | Programme **Initiation Request** · **Business Case** · **Charter** | PM2-01.I (demande de lancement) · PM2-02.I (business case) · PM2-03.I (charte) |
| **Planning** | Programme **Handbook** · **Integration and Transition Plan** · **Business Implementation Plan** · **Work Plan** | PM2-04.P (manuel) · PM2-09.P (transition) · PM2-10.P (mise en œuvre) · PM2-06.P (plan de travail) |
| **Executing** | **Progress Reports** | PM2-18.E / PM2-19.E |
| **Closing** | **Programme-End Report** | PM2-33.C (rapport de fin) |
| **Monitor & Control** (traverse les 4 phases) | **Programme Logs** · **Programme Plans** · **Checklists** · **Meetings Artefacts** · **Benefits Realisation Matrix** | PM2-11..16 (plans de gestion) · PM2-27.MC (checklists) · PM2-18.E (PV) — le **Benefits Realisation Matrix** n'a **pas d'équivalent PM2** (la signature du programme) |

**`[À confirmer]`** : le **détail complet** du catalogue officiel (nom exact de chaque template +
contenu — à lire dans le **ZIP des artefacts v1** en mode B) ; les **correspondances** avec les
artefacts PgM2 du kit (mode B).

**Artefacts usuels du domaine** (connaissance générale — les colonnes « Source » renvoient aux
référentiels §1 ; **le kit ne reprend PAS** ces artefacts) :

| Artefact du domaine | Description | Source |
|---|---|---|
| **Program Business Case** | La justification économique du programme (besoin, bénéfices attendus, coûts) ; le sponsor en est l'owner (TEAL 13.3.3) | ISO 21503 §4.2.4 · PMI |
| **Program Benefits Management Plan** | Le plan de gestion des bénéfices : identification, mesure, contrôle de la réalisation des bénéfices dans la durée | ISO 21503 §6.6 · PMI (domain *Program Benefits Management*) |
| **Program Plan** | Le plan de programme : architecture, intégration des composants, planning global, gouvernance | ISO 21503 §6.2-6.4 · PMI |
| **Program Charter** | La charte de programme : autorisation formelle, périmètre, rôles | PMI · MSP (à distinguer de la « programme definition » MSP) |
| **Programme Risk Register** | Le registre des risques **transverses** (risques qui dépassent un seul projet — PMI : « risks spanning multiple components ») | ISO 21503 §6.4.2 · PMI |
| **Programme Communication Plan** | Le plan de communication de programme (stakeholder engagement & reporting) | ISO 21503 §6.4.8 · PMI (domain *Stakeholder Engagement*) |
| **Programme Status Report** | Le reporting de programme (vue sponsor, rollups des projets) | TEAL ch. 13 · leprogrammanager.com (2026) |
| **PMO (Programme Management Office)** | **Structure**, pas un artefact (PMI §1.9) — éventuellement un « charter PMO » `[À confirmer]` | PMI |

**`[À confirmer]`** : les artefacts **PgM2** (mode B) — le kit **définit** ses propres artefacts
PgM2 (numérotés, avec code + phase + gate), **ne copie pas** les artefacts officiels (ISO/PMI/MSP)
— même posture que GIH (marque blanche).

### 4.2 Statut dans le kit

- **Place réservée : 0 template, 0 checklist, 0 skill** — aucun `referentiel*.md` dans
  `methode/PgM2/fr/` → le générateur de skills (`tools/gen_skills.py`) ne produit rien (note
  WP-0068 : « effet présence »).
- **Le modèle officiel est libre et disponible** : les templates **PM²-PgM (ZIP v1)** +
  l'**Overview 2025** (PDF) + les **Highlights** (PDF) sont **téléchargeables** (op.europa.eu /
  pm2.europa.eu, §1) — matière d'adaptation directe pour les templates PgM2 du kit (pattern
  PM2↔PM² : adapter, pas recopier — cf. §10).
- **Correspondances attendues** avec **PM2** (`../../PM2/fr/referentiel-templates-PM2.md`) —
  le programme est un **supra-projet**, chaque correspondance est `[À confirmer]` (mode B) :

  | Artefact du domaine | Contrepartie PM2 (projet) | Statut |
  |---|---|---|
  | Program Business Case | **PM2-02.I** Cas d'usage (business case) | `[À confirmer]` |
  | Program Charter | **PM2-03.I** Charte du projet | `[À confirmer]` |
  | Program Plan | **PM2-04.P** Manuel du projet | `[À confirmer]` |
  | Programme Risk Register | PM2-13.P Plan de gestion des risques | `[À confirmer]` |
  | Programme Communication Plan | PM2-16.P Plan de gestion de la communication | `[À confirmer]` |

- **Correspondance avec PfM2** : le **programme est *sous* le portefeuille PfM2** — un programme
  est un « portfolio component » (ISO 21504 §3) ; le portefeuille PfM² arbitre **entre** les
  programmes/projets, le programme pilote **au sein de** ses projets — `[À confirmer]` la
  frontière exacte (qui porte quoi ? cf. §3 piège + §10).

### 4.3 Écarts = WPs de templates à créer

**= bloqué sur le mode B** : le kit **doit d'abord définir** les artefacts **PgM2** (entretien,
mode B) — ensuite seulement les templates. La séquence attendue (modèle PfM2 du 29/11, WP-0067) :

1. **Squelette** `methode/PgM2/fr/referentiel-programme-PgM2.md` (phases / gates / artefacts /
   rôles / indicateurs — « à compléter en mode B ») — **WP à tracer** (passe 6 de WP-0068) ;
2. **Mode B** : l'entretien remplit le squelette → les artefacts PgM2 sont **nommés** (codes
   `PGM-XX` `[À confirmer : préfixe]`) + les correspondances PM2/PfM2 tranchées ;
3. **Templates** générés (catalogue du référentiel) + skills `ap-*` ;
4. **Checklists** de gates (si des gates existent — à définir).

Jusque-là : **0 artefact PgM2 dans le kit** — c'est une décision de méthode (le kit définit), pas
un trou de documentation.

## 5. Skills « humaines » nécessaires

Par rôle (connaissance générale — sources : ISO 21503 §5-6 · PMI *Standard for Program Management* ·
APM · TEAL) :

- **Program Manager** :
  - **pilotage de programme** — la coordination des projets composants (alignement, intégration,
    contrôle — PMI §1.3 : « effective alignment, integration, and control ») ;
  - **gestion des bénéfices** (benefits management) — définir, maximiser et **livrer** les
    bénéfices dans la durée (PMI domain *Program Benefits Management* · ISO 21503 §6.6) ;
  - **gouvernance** — animer le comité de pilotage, préparer les décisions, tenir les terms of
    reference (TEAL ch. 13.3.4 · APM) ;
  - **communication** — le reporting de programme (vue sponsor, rollups des projets — ISO 21503
    §6.4.8) ;
  - **gestion des risques de programme** — les risques **transverses**, qui dépassent un projet
    (PMI : « proactively assess and respond to risks spanning multiple components ») ;
  - **management de l'incertitude** — adapter la stratégie du programme aux résultats des
    composants (PMI §1.7).
- **Program Sponsor** :
  - **légitimité et décision sous contrainte** — owner du business case, arbitre (TEAL 13.3.3) ;
  - **communication ascendante** — tenir le cap auprès de sa direction (PMI §1.8).
- **Programme Board** :
  - **gouvernance collégiale** — composer le board (mix rôles/expériences, quelques membres
    indépendants, pas trop grand), décider en connaissance de cause (TEAL 13.3.4).
- **PMO (si instancié)** :
  - **standardisation** — processus, méthodes, reporting, base de connaissances du programme
    (PMI §1.9).

## 6. Outils opensource dédiés

**Constat honnête** (recherche web 29/11) : il n'existe **pas d'outil opensource dédié** à la
gestion de **programme** au sens référentiel (gouvernance + bénéfices + rollups) — les capacités
« programme » des outils opensource sont soit **absentes**, soit **derrière des add-ons payants**
(le marché « program management » est dominé par des SaaS — cf.
<https://theprogrammanager.com/blog/program-management-software/> : rollups · dépendances
inter-projets · capacité inter-projets · reporting exécutif). Le kit se positionne là : **les
templates Markdown du kit SONT l'outil** :

| Outil | Usage programme | Licence | Lien | Note |
|---|---|---|---|---|
| **Le kit lui-même** (templates PgM2 à venir + skills IA) | Business case, plan, bénéfices, gouvernance | CC BY-SA 4.0 (contenu) | (ce repo) | L'outil dédié du kit ; **0 aujourd'hui** (place réservée) |
| **OpenProject** (Community) | Gantt multi-projets, hiérarchie projets/sous-projets | GPL-3.0 | <https://www.openproject.org/> | **Le kit est déjà connecté à OpenProject** (WP : artefacts = docs à importer, WPs = packages de travail) — mais **portfolios/programs = add-on Enterprise payant (plan Premium)** dans la version 2026 [À confirmer : versionnement des plans] — la vue « programme » n'est **pas** dans le core opensource |
| **Leantime** | View programme (board + timeline + goals partagés) | AGPL-3.0 (core) — **le plugin Programs/Strategy = payant** | <https://leantime.io/> · docs : <https://docs.leantime.io/using-leantime/programs> | Le core est opensource mais la capacité « program » est un **plugin payant** (Plugin Marketplace) |
| **ProjectLibre** | Gantt / planification (successeur open de OpenOffice Project) | GPL v2/v3 [À confirmer : licence exacte] | <https://www.projectlibre.org/> | Orienté **projet** (pas de niveau programme) — compatible comme outil de planification des composants |

`[À confirmer]` : si d'autres outils opensource dédiés programme existent (recherche 29/11 : rien
de nettement dédié trouvé — les articles de liste citent surtout des SaaS payants).

## 7. Pratiques, métiers, compétences

**Pratiques du domaine** (connaissance générale — sources §1 ; aucune « copiée » dans le kit) :
- **benefits management / benefits realization** — la pratique signature du programme : le
  bénéfice est **mesurable** et **réalisé après** la livraison des projets (ISO 21503 §6.6 ·
  PMI domain 2) ; c'est ce qui **différencie** programme de projet ;
- **stakeholder management / engagement** — gestion des parties prenantes au niveau programme
  (PMI domain 3 · ISO 21503 §6.4.8) ;
- **risk management** — gestion des risques **transverses** (PMI · ISO 21503 §6.4.2) ;
- **communication management** — reporting de programme, vue sponsor (ISO 21503 §6.4.8) ;
- **gouvernance** — décision, droits de décision, assurance (APM *Directing Change* · TEAL ch. 13) ;
- **integration management** — l'intégration des composants (stratégique, exigences, composants,
  fonctionnelle — ISO 21503 §6.3).

**Métiers** : Program Manager (gestionnaire de programme) · Program Sponsor (exécutif) ·
PMO (programme management office) — direction/coordination · Programme Analyst (support du
reporting/bénéfices) `[À confirmer : à détailler selon les fiches métier FR]`.

**Positionnement dans le kit** — PgM2 est **complémentaire** aux deux autres méthodes M² :
- **PM2** (projet) : le programme **contient** les projets — chaque projet garde sa méthode
  (PM²/Scrum…), le programme les **pilote ensemble** pour le bénéfice commun ;
- **PfM2** (portefeuille) : le portefeuille **contient** les programmes (et les projets) —
  l'arbitrage est au niveau portefeuille, le pilotage au niveau programme ;
- **scope multi-niveaux** ([`_openkizuna/backlog/WP-0028-scope-portefeuille-multi-niveaux.md`](../../../_openkizuna/backlog/WP-0028-scope-portefeuille-multi-niveaux.md)) :
  **pf → pgm → prj** → prd → srv → vs — PgM2 = le niveau **pgm** ;
- **GIH** (GestionImpactHumain) : transverse — s'applique aussi au chantier programme
  (cf. `../../GestionImpactHumain/fr/dossier.md` §10, ligne PgM2).

## 8. Sources d'informations et sites de référence

| Source | URL | Valeur pour le kit |
|---|---|---|
| **Commission européenne — PM²-PgM Guide v1.0 + ressources (Overview 2025, Highlights, ZIP d'artefacts, Canvas)** | <https://op.europa.eu/en/publication-detail/-/publication/66d131c9-8b8c-11eb-b85c-01aa75ed71a1/language-en> · <https://pm2.europa.eu/pm2-resources_en> · <https://pm2.europa.eu/pm2-methodologies/pm2-programme-management_en> · artefacts : <https://pm2.europa.eu/pm2-pgm-artefacts_en> | **La référence n°1 du kit** (même famille M², licence ouverte) : le modèle officiel de PgM2 — matière d'adaptation des templates (pattern PM2↔PM²) |
| **ISO — ISO 21503:2022** (programme management) | <https://www.iso.org/standard/82868.html> | **LE** standard international du domaine ; définitions + rôles + pratiques (base du §1/§2/§4.1) |
| **ISO — ISO 21504:2022** (portfolio management) | <https://www.iso.org/standard/82867.html> | Référence **PfM2** ; la notion de « portfolio component » (artefacts §4.2) |
| **PMI** — *The Standard for Program Management* (4ᵉ éd. 2017 / 5ᵉ éd. 2024) | <https://www.pmi.org/standards/program-management> | Le standard de marché (performance domains, cycles de vie, rôles) — **jamais copié** |
| **PMI** — PgMP (certification + handbook + ECO) | <https://www.pmi.org/certifications/program-management-pgmp> | La validation professionnelle du métier ; l'ECO 2024 = la « carte » des compétences du domaine |
| **PMI** — article comparatif des 3 standards (PMI/ISO/MSP) | <https://www.pmi.org/learning/library/comparison-between-three-guides-program-6829> | La comparaison des référentiels (gouvernance : Program Governance Board vs SRO/Board) |
| **PeopleCert / AXELOS** — PRINCE2 Programme Management (ex-MSP) | <https://www.peoplecert.org/Frameworks-Professionals/MSP-Framework> | L'autre grande référence du domaine ; le vocabulaire SRO/Programme Board |
| **UK Government — TEAL Book ch. 13** | <https://projectdelivery.gov.uk/teal-book/home/part-d-managing-programmes-and-projects/chapter-13-the-governance-and-management-of-programmes-and-projects/> | **Source libre** sur la gouvernance de programme (SRO, board, manager) |
| **APM** — *Directing Change* (échantillon) + « what is governance » | <https://www.apm.org.uk/media/mqaayi4k/directing-change-sample-chapter.pdf> · <https://www.apm.org.uk/resources/what-is-project-management/what-is-governance/> | La définition de la gouvernance + le governance board |
| **theprogrammanager.com** — *Best Program Management Software in 2026* | <https://theprogrammanager.com/blog/program-management-software/> | Le diagnostic de la niche outillage (rollups / dépendances / capacité / reporting) — §6 |
| **Leantime / OpenProject** (docs produits) | <https://docs.leantime.io/using-leantime/programs> · <https://www.openproject.org/collaboration-software-features/project-portfolio-management/> | L'état réel des capacités « programme » opensource (payant ou non) — §6 |
| **La communauté** (forums PMI, groupes PgMP) `[À confirmer : liens à lister]` | — | Retours terrain (adoption, pièges) |

> **Note licence** : toutes ces sources sont **citées** (nom + lien) ; **aucun texte n'est copié**
> dans le kit (règle marque blanche). Seul le contenu du kit est sous CC BY-SA 4.0.

## 9. Skills & MCP « utiles »

### 9.1 Skills du kit (existantes)

**Aucune** — place réservée, 0 `referentiel*.md` → 0 skill générée (note WP-0068).

### 9.2 Candidates

**`[À confirmer]`**, et **bloquées sur le mode B** (les artefacts PgM2 doivent d'abord exister —
cf. §4.3) :
- **1 skill « Program Business Case »** (le business case de programme — l'équivalent programme de
  PM2-02) `[À confirmer]` ;
- **1 skill « Program Plan »** (le plan de programme — l'équivalent de PM2-04) `[À confirmer]` ;
- **1 skill « Benefits Management »** (la gestion des bénéfices — la signature du programme :
  identification, mesure, réalisation dans la durée) `[À confirmer]` ;
- **1 skill « déclencheur »** : décider **quand** constituer un programme (vs une simple
  collection de projets) — le critère du domaine : bénéfices **non disponibles** en gérant les
  projets individuellement (PMI §1.2) `[À confirmer : critères en mode B]`.

### 9.3 MCP « utiles »

État dans le kit : **idée** (pas de serveur MCP actif pour PgM2) — état des connexions : voir
`docs/guide.md` §5 (connexions) + [`../../../AGENT-projet.md`](../../../AGENT-projet.md) §3.3.6 :
- **MCP calendrier** (ICS) — programmer les **revues de programme** (rythme board / reporting
  sponsor) `[À confirmer]` ;
- **OpenProject** — déjà connecté dans le kit (artefacts = docs à importer, WPs = packages de
  travail, `op_id`) — les artefacts PgM2 y circuleront comme les PM2 [À confirmer : extension à
  l'import programme] ;
- **Obsidian REST** — la lecture/écriture du dossier/registres côté second-cerveau `[À confirmer]`.

## 10. Liens, redondances, contradictions avec les autres méthodes

| Méthode / référence | Articulation / redondance | Statut |
|---|---|---|
| **PM²-PgM (officiel — Commission européenne)** | **L'articulation la plus importante** : PgM2 (kit) = **marque locale alignée sur le modèle officiel PM²-PgM** — exactement le pattern de la famille M² du kit : **PM2 (kit) ↔ PM² (officiel)** · **PgM2 ↔ PM²-PgM** · **PfM2 ↔ PM²-PfM** ; le kit **définit son flux maison** (templates Markdown, protocole assistant, modes A/B/C) **sans recopier** le guide (les templates officiels servent de **référence d'adaptation** — ZIP v1 téléchargeable, §1/§4.1) ; l'architecture officielle (4 phases + M&C, gates RfP/RfE/RfC/Programme End, RAM des rôles, Benefits Realisation Matrix) est **convergente** avec l'architecture PM2 du kit — la convergence exacte (gates, codes des artefacts, RAM ↔ rôles du kit) est **`[À confirmer]`** en mode B (matière du futur `referentiel-programme-PgM2.md`) |
| **PM2** | Le programme **contient** les projets — chaque projet garde PM² (ou autre) ; correspondances artefacts §4.2 (Program Business Case ↔ PM2-02 · Program Charter ↔ PM2-03 · Program Plan ↔ PM2-04 + risques/communication). **Redondance** : les artefacts PgM2 sont **définis par la méthode** (mode B) — les correspondances exactes avec PM2 sont **`[À confirmer]`** ; risque d'artefact « jumeau » projet/programme (ex. deux business cases) — à trancher : qui porte quoi ? |
| **PfM2** | Le portefeuille **contient** les programmes — le **scope multi-niveaux** (WP-0028) : **pf → pgm → prj** ; frontière : PfM² arbitre **entre** programmes (décisions + budget, owner), PgM2 pilote **au sein** du programme (bénéfice commun) ; la notion « portfolio component » (ISO 21504) fait le pont. **`[À confirmer]`** : la correspondance exacte + le « piège programme vs portefeuille » (§3) |
| **ISO 21503 / PMI / MSP** | **Références secondaires** (le modèle officiel de la famille M² — PM²-PgM — est la référence n°1) : PgM2 est **défini par le kit** (mode B) — ISO 21503, PMI *Standard for Program Management*, MSP/PRINCE2 Programme Management servent de **référence de domaine** (style marque blanche, aucun texte copié) ; **aucune contradiction de flux** (PgM2 n'a pas encore de flux) — **1 contradiction détectée dans le kit** : l'usage d'« ISO 21504 = programme » (brouillon 29/11) est **inexact** (21504 = portefeuille ; 21503 = programme) — corrigé en §1, à propager aux dossiers PfM2/Scrum si besoin |
| **GestionImpactHumain (GIH)** | GIH = couche transverse — applicable au chantier programme (changement humain à l'échelle du programme) ; la ligne PgM2 de GIH §10 sera alimentée par ce dossier |
| **Scrum / SAFe / PRINCE2 / PMP / PMFLEX / Lean / Lean6Sigma / ITIL4** | Places réservées (dossiers WP-0068, passes 3-5) ; articulations à compléter quand les dossiers existeront — notamment **SAFe** (Program/Lean Portfolio Management) et **PRINCE2/MSP** (le plus proche référentiel de PgM2) `[À confirmer]` |

**Synthèse** : PgM2 = **méthode maison (marque locale) alignée sur le modèle officiel PM²-PgM
(Commission européenne, libre)** — **place réservée, bloquée sur le mode B** (le référentiel
officiel est disponible en téléchargement : ZIP d'artefacts v1 + Overview 2025 — matière
d'adaptation) ; le dossier documente cette posture ; les `[À confirmer]` (nom exact + dérive
PM²-PgM, définition, phases, gates, artefacts, rôles, correspondances PM2/PfM2, outils) sont la
**matière d'entretien** du futur `referentiel-programme-PgM2.md` (série WP-0068 passe 6).
