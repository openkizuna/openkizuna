---
methode: "Lean6Sigma"
doc: "dossier"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — dossier de méthode (WP-0068) : synthèse du kit + recherche web ; Lean6Sigma = la MÉTHODE (DMAIC + certifications) — PAS la philosophie (→ dossier Lean)"
---

# Dossier de méthode — Lean6Sigma (Lean Six Sigma)

> **Ce que c'est** : « Lean6Sigma » (Lean Six Sigma, LSS) est la **méthode** qui fusionne
> **Lean** (éliminer les pertes / le gaspillage) et **Six Sigma** (réduire la variabilité /
> les défauts, par la statistique) en un seul processus d'amélioration. C'est une
> **méthode structurée** : le cycle **DMAIC** (Define, Measure, Analyze, Improve, Control)
> pour améliorer un processus existant, **DMADV** (Define, Measure, Analyze, Design,
> Verify) pour concevoir un nouveau — avec un **système de certifications par « ceintures »**
> (Yellow Belt, Green Belt, Black Belt, Master Black Belt) délivrées par des organismes
> accréditeurs (ASQ, IASSC, Minitab…). **Nuance clé** : la **philosophie** (d'où vient
> Lean, TPS, élimination des gaspillages) est couverte par le dossier
> [Lean](../../Lean/fr/dossier.md) (produit en parallèle) ; **ce** dossier couvre la
> **méthode** : le DMAIC, les outils statistiques, les rôles, les certifications.
> **Statut dans le kit** : place réservée (WP-0040, arborescence `methode/<M>/<lang>/`) —
> 0 template, 0 skill ; la frontière méthode/philosophie est documentée en section 10
> (et doit être reprise dans le §10 du dossier Lean).

## 1. Guides officiels (FR/EN/autres)

Il n'y a **pas de « guide officiel »** : Lean6Sigma est une **méthode** (et un marché de
certifications), pas un standard. Les références ci-dessous sont celles que les
certifications elles-mêmes citent (body of knowledge) + les guides publics du domaine.
Contenu du kit : CC BY-SA 4.0 ([README.fr.md](../../../README.fr.md)) ; les ouvrages sont
© commerciaux.

| Ressource | Langue | Type | Lien | Licence | Note |
|---|---|---|---|---|---|
| **The Lean Six Sigma Methodology** (divers auteurs) | EN | Ouvrage | [À confirmer — titre/ISBN non vérifiés en session] | © | Référence citée par la consigne ; à sourcer proprement (quel livre exactement) |
| **Lean Six Sigma: The Ultimate Tool to Reduce Costs and Improve Quality** (Mikel Harry & Sharon Schroeder, McGraw-Hill, 2001) | EN | Ouvrage fondateur de la fusion | [À confirmer — éd./ISBN à sourcer] | © | Harry = co-créateur de Six Sigma (Motorola) ; un des premiers livres à porter le nom « Lean Six Sigma » |
| **The Six Sigma Handbook** (Thomas Pyzdek & Paul Keller, McGraw-Hill — 1ʳᵉ éd. 2003, 5ᵉ éd. 2018) | EN | Référence « industry standard » | [Google Books](https://books.google.com/books/about/The_Six_Sigma_Handbook_5E.html?id=JD5lDwAAQBAJ) | © | ⚠️ **Correction de la consigne** : le *Pocket Toolbook* n'est **pas** de Pyzdek (voir ligne suivante) ; c'est le *Six Sigma Handbook* (DMAIC, DMADV, outils) |
| **The Lean Six Sigma Pocket Toolbook** (Michael L. George, John Maxey, David T. Rowlands, Mark Price, McGraw-Hill 2004/2005) | EN | Référence à ~100 outils, groupés par usage | [fiche McGraw-Hill](https://www.mheducation.com/highered/mhp/product/lean-six-sigma-pocket-toolbook-quick-reference-guide-nearly-100-tools-improving-quality-speed.html) · cité dans la [liste de références officielle ASQ (CSSBB)](https://www.asq.org/cert/six-sigma-black-belt/references) | © | Pour chaque outil : comment le créer / l'interpréter / tips ; le format « toolbox » le plus proche d'un futur catalogue de templates du kit |
| **The Certified Six Sigma Black Belt Handbook** (McShane-Vaughn, 4ᵉ éd. 2023, ASQ Quality Press) | EN | Préparation certification ASQ | [liste ASQ CSSBB](https://www.asq.org/cert/six-sigma-black-belt/references) | © | Sur la liste officielle des références du body of knowledge ASQ |
| **The DMAIC Process** (ASQ, guide PDF) | EN | Guide officiel de la société professionnelle | [asq.org](https://asq.org/-/media/public/wqm/ASQ-DMAIC-Process.pdf) | © ASQ | Les 5 phases + les outils clés de chacune (charter, VOC, SPC, FMEA, control plan…) |
| **Six Sigma Tools & Techniques / DMAIC / 7 Basic Quality Tools** (ASQ, pages de référence) | EN | Guides de référence (société professionnelle) | [tools](https://asq.org/quality-resources/sixsigma/tools) · [DMAIC](https://asq.org/quality-resources/dmaic) · [7 tools](https://asq.org/quality-resources/seven-basic-quality-tools) | © ASQ (contenu web) | Les pages canoniques du domaine (DMAIC vs DMADV, les 7 outils d'Ishikawa) |
| **Environmental Professional's Guide to Lean and Six Sigma — Chapter 3** (US EPA, 2017) | EN | Guide public officiel (gouvernement US) | [epa.gov](https://www.epa.gov/sustainability/environmental-professionals-guide-lean-and-six-sigma-chapter-3) | Public domain (US Gov) | Gratuit, officiel et accessible : le toolkit Six Sigma (DOE, FMEA, Ishikawa, Pareto, 5 Whys) expliqué |
| **StatPearls — Quality Improvement Methods (LEAN, PDSA, SIX SIGMA)** (NCBI Bookshelf, 2024) | EN | Revue académique (citable) | [ncbi.nlm.nih.gov](https://www.ncbi.nlm.nih.gov/books/NBK599556) | CC BY (StatPearls) | DMAIC vs DMADV, les outils, « Xerox developed Lean Six Sigma in the early 2000s » |
| **IASSC — Body of Knowledge + accréditation des formations** (ICYB / ICGB / ICBB) | EN | Référentiel de certification | [iassc.org](https://www.iassc.org) | © | Le BOK par ceinture ; IASSC accrédite les organismes de formation (Accredited Training Organization) |

> **Limite honnête** : « Lean6Sigma » n'a **pas d'organisme unique** — ASQ et IASSC
> coexistent (codes d'examen distincts, BOK distincts), et la formation/certification peut
> aussi venir d'un fournisseur, d'une université ou de l'employeur lui-même : « there is no
> centralized and recognized accreditation organization » ([isixsigma.com](https://www.isixsigma.com/certification-articles/lean-six-sigma-green-belt-training-and-certification)).
> **Point frontière avec l'espace des normes** (décision 18/11) : une norme ISO existe sur
> le sujet — **ISO 13053-1 « Quality management — Six Sigma guidelines »** [À confirmer —
> non vérifiée en session] : si confirmée, à placer côté « normes » du kit, pas méthode.

## 2. Récap des rôles

Les rôles Six Sigma sont **deux familles** : les **porteurs du programme** (déploiement) et
les **porteurs de projet/processus** (source : [ASQ — Six Sigma Belts, Levels & Roles](https://asq.org/quality-resources/six-sigma/belts-executives-champions) · [isixsigma.com](https://www.isixsigma.com/roles-responsibilities/six-sigma-roles-and-responsibilities)).

| Rôle | Responsabilité | Certification associée | Livrables associés |
|---|---|---|---|
| **Executive / Sponsor** | Aligne le programme Six Sigma à la stratégie de l'organisation (vision, culture) | — (formation courte de déploiement, pas de ceinture) | Stratégie Six Sigma, plan de déploiement |
| **Champion** (sponsor du projet) | Exécutif de terrain qui **sponsorise un projet** : sécurise les ressources, lève les obstacles, aligne le projet sur la stratégie, « buffer » du Black Belt face à la hiérarchie | — (souvent ancien BB/MBB) | Approbation du **Project Charter**, revue des tollgates |
| **Master Black Belt (MBB)** | **L'expert** : coach/mentore les BB et GB, technologiste Six Sigma, consultant interne, garde le portefeuille de projets sur les rails | MBB (ASQ **CSSMBB** ; IASSC [À confirmer]) | Standards de méthode, coaching, plan de déploiement fonctionnel |
| **Black Belt (BB)** | **Le leader du projet** Six Sigma (100 % du temps) : conduit l'équipe en DMAIC, maîtrise les outils statistiques avancés, forme les GB | BB (ASQ **CSSBB** · IASSC **ICBB**) | Projet DMAIC complet (charter → control plan), résultats chiffrés |
| **Green Belt (GB)** | Membre d'équipe sur projet BB (part-time) **ou leader de projets plus petits** ; outils de base | GB (ASQ **CSSGB** · IASSC **ICGB**) | Petits projets DMAIC, collecte de données |
| **Yellow Belt (YB)** / White Belt | **Membre de l'équipe** : collecte de données, participation, culture | YB (IASSC **ICYB**) | Feuille de contrôle (check sheet), données de base |
| **Process Owner** | **Le porteur du processus** cible du projet : assume la performance du processus **après** le projet (maintient le control plan) | — (fonction opérationnelle) | Control plan maintenu, standard work |
| **Team Member / SME** | Apporte l'expertise métier du processus concerné | — | Apports d'analyse, validation des solutions |
| *(Déclinations)* : Deployment Leader, Finance Certifier (valide les gains chiffrés), Project Coach — selon l'organisation ([managementstudyguide.com](https://www.managementstudyguide.com/six-sigma-project-team-members.htm)) | | | |

**Lien décision 27/11 (les rôles = 2 types)** : le **vocabulaire des casquettes** d'un
chantier est fourni par **1 `roles.md` par méthode** (`methode/<M>/<lang>/`). Pour
Lean6Sigma, `roles.md` porterait les casquettes *Champion / MBB / BB / GB / Process Owner*
en **rôles templates** (défaut de la méthode, RACI des livrables) — `roles.md` **à créer**
[À confirmer — WP-0034 : « reste : nom roles.md + marquage »].

## 3. Guide de mise en place

L'adoption de Lean6Sigma se fait par un **Six Sigma Deployment** — un **programme de
déploiement** de l'organisation, pas un projet unique (sources : [isixsigma.com — Champion's role in deployments](https://www.isixsigma.com/roles-responsibilities/champions-role-successful-six-sigma-deployments/) · [6sigma.com — Who works on a Six Sigma project](https://6sigma.com/works-six-sigma-project)). Les étapes usuelles :

1. **Le sponsoring exécutif** : un **Champion** (cadre de niveau manager/directeur, souvent
   rattaché au CEO/COO) + un Executive qui fixe la stratégie ; « if executives and Champions
   are trained and Black Belts and Green Belts are not, the probability of success decreases
   to virtually nothing » (isixsigma.com).
2. **Le choix des projets** : chaque projet démarre par un **Project Charter** (problem
   statement, goal statement, périmètre, objectif de niveau sigma, équipe, sponsor) — c'est
   **LE** premier artefact (ASQ, § DMAIC phase Define) ; le Champion valide le portefeuille
   et sélectionne les projets.
3. **La montée en compétence (les ceintures)** : pipeline de formation YB → GB → BB → MBB ;
   au démarrage, le MBB est **souvent un consultant externe** (peu de compétences internes)
   [6sigma.com / infrastructure & deployment planning, 2010] ; les BB/MBB sont des postes
   à temps plein rattachés au Champion ; les GB sont en partie temps plein (20-50 %) avec un
   parcours vers BB.
4. **Le DMAIC sur chaque projet** : Define → Measure → Analyze → Improve → Control, avec
   des **tollgates** (revues de phase) — ex. 5 tollgates par projet chez Drexel
   [drexel.edu](https://drexel.edu/goodwin/academics/continuing-professional-education/open-enrollment/six-sigma/black-belt).
5. **La certification** : organismes **ASQ** (American Society for Quality — CSSGB/CSSBB/
   CSSMBB), **IASSC** (International Association for Six Sigma Certification — ICYB/ICGB/
   ICBB), **Minitab** (Minitab Academy + certifications via formations partenaires).
   Coûts et durées **variables selon l'organisme** (pas de standard unique) :

| Ceinture | Formation (cours) | Parcours total jusqu'à la certification | Coût indicatif (examens) |
|---|---|---|---|
| **Yellow Belt** | 8-16 h ([leansixsigmaexperts.com](https://leansixsigmaexperts.com/how-long-does-six-sigma-training-take/)) | 1-2 semaines (pas de projet exigé) | [À confirmer] |
| **Green Belt** | 40-80 h (80 h recommandées — [isixsigma.com](https://www.isixsigma.com/certification-articles/lean-six-sigma-green-belt-training-and-certification)) ; 6-8 jours de cours (Lean Six Sigma Company UK) | **2-6 mois** (cours + projet réel en entreprise, 2-6 mois) — ex. Towson : 50 h sur 6 mois ; Penn State : ~3,5 mois | ASQ CSSGB : ~438 $ non-membre / 338 $ membre ; IASSC : ~350 $ exam-only [chiffres 2025, [learnleansigma.com](https://www.learnleansigma.com/lean-six-sigma-belts/which-lean-six-sigma-belt) — À confirmer] |
| **Black Belt** | souvent > 120-150 h (KPMG : 8 jours / 54 h ; 6sigma.us : 4 semaines ; Drexel : 5 mois avec 7 jours de coaching + exam) | **6-12 mois** (formation + projet complet avec résultats financiers documentés) | ASQ CSSBB : ~538 $ non-membre ; IASSC : ~450 $ [À confirmer] |
| **Master Black Belt** | pas un « cours » standard : exige **≥ 2 ans d'expérience BB** + évaluation formelle ([leansixsigmaexperts.com](https://leansixsigmaexperts.com/how-long-does-six-sigma-training-take/)) | **3-5 ans** depuis le début du parcours | [À confirmer — exigences exactes ASQ CSSMBB] |

> ⚠️ Les durées de la consigne (« GB ~6-12 mois, BB ~12-18 mois, MBB ~18-24 mois ») ne
> **correspondent pas** aux fourchettes sourcées ci-dessus — conservé ici comme fourchette
> haute « parcours en entreprise » [À confirmer].

## 4. Artefacts & templates

### 4.1 Catalogue (en amont)

Les artefacts usuels de Lean6Sigma, **mappés sur les phases du DMAIC** (sources :
[ASQ — DMAIC](https://asq.org/quality-resources/dmaic) ·
[factoryinvestigator.com — Six Sigma tools by DMAIC phase](https://factoryinvestigator.com/six-sigma-tools) ·
[StatPearls/NCBI](https://www.ncbi.nlm.nih.gov/books/NBK599556)) :

| Artifact | Phase DMAIC | Description |
|---|---|---|
| **Project Charter** | Define | Le document charnière : problem/goal statement, scope, objectif sigma, DPMO de base, équipe, sponsor, timeline — le « PM2-03 » du monde Six Sigma |
| **SIPOC** | Define | Suppliers-Inputs-Process-Outputs-Customers : la vue haute du processus (5 M) |
| **VOC / CTQ tree** | Define | Voice of the Customer → Critical-To-Quality : les exigences client traduites en caractéristiques mesurables |
| **Stakeholder analysis** | Define | Qui est impacté, qui doit être dans l'équipe |
| **Process map / VSM** | Define / Measure | Cartographie du processus existant (le VSM — Value Stream Mapping — est l'apport **Lean**) |
| **Data collection plan + Check sheet** | Measure | Plan de collecte + feuilles de contrôle (1 des 7 outils de base) |
| **MSA (Gage R&R)** | Measure | Validation du système de mesure (capable de distinguer le vrai signal) |
| **Capability analysis + DPMO / niveau sigma** | Measure | Baseline : Cp/Cpk, défauts par million d'opportunités (6 sigma ≈ 3,4 DPMO) |
| **Pareto / Ishikawa (cause & effet) / 5 Whys** | Analyze | Les causes racine, priorisées |
| **Hypothesis testing / Regression** | Analyze / Improve | Valider les causes **avec la statistique** (pas par opinion) |
| **FMEA** (Failure Mode and Effects Analysis) | Analyze / Improve | Identifier les modes de défaillance potentiels et leurs effets — préventif |
| **DOE** (Design of Experiments) | Improve | Tester plusieurs facteurs à la fois pour trouver le réglage optimal |
| **Kaizen event / pilot / poka-yoke** | Improve | Implémenter et verrouiller le contre la récurrence (poka-yoke = apport **Lean**) |
| **Control Plan** | Control | Ce qu'on surveille, comment, à quelle fréquence, par qui |
| **Control chart (SPC)** | Control | Le contrôle statistique en continu (X̄-R, I-MR, p, u…) pour tenir le gain |
| **Standard work / 5S** | Control | La stabilisation au quotidien (apport **Lean**) |
| **(DMADV : Define-Measure-Analyze-Design-Verify)** | Hors DMAIC | Le même socle **pour concevoir** un nouveau produit/processus (pas l'améliorer) — [ASQ](https://asq.org/quality-resources/dmaic) |

### 4.2 Statut dans le kit

**Place réservée** (WP-0040, arborescence multi-méthodes) : **0 template** dans
`methode/Lean6Sigma/fr/` (le dossier ne contenait que ce `dossier.md` à l'arrivée).
`[À confirmer]` : des templates « **projet DMAIC** » (charter + les 5 phases avec tollgates),
« **FMEA** », « **Control Plan** » entreraient-ils dans un futur `methode/Lean6Sigma/fr/` —
et sous quelle forme (1 template par phase, ou 1 template « projet Six Sigma » monobloc) ?
**Interface avec PM2** : le **Project Charter ≈ PM2-03 (Charte du projet)** et le plan DMAIC
≈ PM2-06 (Plan de travail) — à trancher si un chantier Lean6Sigma est géré sous PM2
(section 10).

### 4.3 Écarts = WPs de templates à créer

À définir en mode B (entretien avec le sponsor du kit) — `[À confirmer]` :
- Le **Project Charter Six Sigma** (DPMO, objectif sigma, SIPOC, VOC) est-il un template
  **séparé** ou une **variante du PM2-03** ?
- Un template **FMEA** (sévérance / occurrence / détection, RPN) ?
- Un template **Control Plan** (+ SPC) — artefact post-gate, qui n'a pas d'équivalent PM2
  (le PM2-33 rapport de fin de projet ne couvre pas le « tenir le gain ») ?
- Un artefact **portfolio de projets Six Sigma** (le Champion gère un portefeuille — lien
  PfM², décision 27/11 : le portefeuille est créé à la mise en service) ?

## 5. Skills « humaines » nécessaires

Ce qu'il faut savoir faire **avant** que l'IA ne remplisse les artefacts (sources : ASQ,
isixsigma.com, [EPA chapter 3](https://www.epa.gov/sustainability/environmental-professionals-guide-lean-and-six-sigma-chapter-3),
[mgmtstudyguide.com](https://www.managementstudyguide.com/six-sigma-project-team-members.htm)) :

- **Conduite DMAIC** — discipline de la séquence : ne pas sauter à la solution avant d'avoir
  mesuré et prouvé la cause (« the value of the framework is sequence » — factoryinvestigator.com) ; animer les tollgates.
- **Statistique appliquée** — tests d'hypothèses, régression, capacité de processus
  (Cp/Cpk), DPMO/niveau sigma ; la statistique est **le** cœur de la différenciation vs
  Lean pur.
- **Process mapping / VSM** — cartographier le flux de valeur (apport Lean), identifier
  gaspillages ET variabilité.
- **Analyse des causes et des risques** — Pareto, Ishikawa, 5 Whys, FMEA.
- **DOE (Design of Experiments)** — la skill la plus « Black Belt » : expérimenter de
  façon structurée plusieurs facteurs.
- **SPC (Statistical Process Control)** — lire et maintenir les cartes de contrôle.
- **Facilitation d'équipe transversale** — le Black Belt est leader d'équipe sans
  autorité hiérarchique directe (le Champion joue le « buffer »).
- **Quantification financière des gains** — les gains Six Sigma sont **certifiés
  financièrement** (rôle « finance certifier » ; les chiffres sont audités — isixsigma.com)
  : la skill « chiffrer un gain de façon défendable » est spécifique et critique.

## 6. Outils opensource dédiés

Honnêteté du domaine : le **Minitab (©)** est l'outil **standard** de la formation et du
terrain Six Sigma (menus alignés sur les formations GB/BB) ; l'open source couvre la
**grande partie** du besoin statistique, mais sans l'alignement « cours » (facteurs :
rapports capability prêts à l'emploi, assistant de choix de test). Fait web : licences
vérifiées le 29/11/2026 (sources : [canireplaceit.com — 8 free Minitab alternatives](https://canireplaceit.com/en/alternatives/minitab) · [casrai.org](https://casrai.org/guides/free-statistical-software) · [dev.to — free Minitab alternatives for SPC](https://dev.to/sigmadesk_ba573eaae5b0f0a/free-minitab-alternatives-for-spc-and-six-sigma-including-r-and-python-hlh)).

| Outil | Usage | Licence | Lien | Note |
|---|---|---|---|---|
| **Minitab** (©) | La statistical analysis de référence LSS : SPC, capability, Gage R&R, DOE | Propriétaire (essai 30 j) | [minitab.com](https://www.minitab.com) | L'outil qui structure les certifications (Minitab Academy) ; « you're paying for the menu that matches the Green Belt course handout » |
| **R** | SPC (paquet `qcc` : cartes de contrôle, capability, CUSUM/EWMA), MSA (paquet `SixSigma` : Gage R&R, capability, helpers DOE), DOE (`DoE.base`) | GPL-2.0 | [CRAN](https://cran.r-project.org) | L'open source standard ; scriptable, reproductible ; ⚠️ la consigne citait le paquet « `sixsigma` » : le paquet CRAN s'appelle **`SixSigma`** |
| **Python — `scipy` + `statsmodels` (+ `pandas`)** | Distributions, tests d'hypothèses, ANOVA (Gage R&R), régression, séries | BSD-3-Clause | [scipy.org](https://scipy.org) · [statsmodels.org](https://www.statsmodels.org) | Là où les données vivent déjà (pipeline) ; les cartes SPC s'écrivent (paquets `pyspc` / `spc-charts` moins matures que `qcc`) ; ⚠️ `pystan` (cité en consigne) = inférence bayésienne, **pas** spécifique LSS |
| **JASP** | Statistique fréquentiste + bayésienne, **module Quality Control** (cartes de contrôle, Cp/Cpk) | GNU AGPL v3 [À confirmer — certaines sources disent GPL-3] | [jasp-stats.org](https://jasp-stats.org) | « Le Minitab sans code » ; porté par l'University of Amsterdam ; le plus proche d'un Minitab gratuit en GUI |
| **jamovi** | Statistique spreadsheet-first, R sous le capot (chaque clic = code R) | GPL-3.0 | [jamovi.org](https://jamovi.org) | Fork de l'écosystème JASP ; bon pour la pédagogie |
| **LibRE Sigma** | Plateforme open source **dédiée** : Six Sigma, SPC (Nelson rules), DOE Taguchi, fiabilité Weibull — « modern, free alternative to Minitab and JMP » | MIT | [github.com/A-K-T-K/libre-sigma](https://github.com/A-K-T-K/libre-sigma) | Projet **né en 2026** (local-first, Python/NumPy/SciPy) — à surveiller, pas encore établi |
| **GNU Octave / GNU PSPP / Gretl** | Statistique générale (PSPP lit/écrit les fichiers SPSS) | GPL-3.0 | [gnu.org](https://www.gnu.org) | Complémentaires, pas spécifiques LSS (pas de module SPC/DOE dédié) |
| **SPSS** (©) | Statistique, héritier du workflow PSPP | Propriétaire | [.ibm.com](https://www.ibm.com) | Référence historique des sciences sociales ; cité pour exhaustivité |
| *(Outils de conduite du DMAIC)* | Tableaux de bord, Gantt des phases, tollgates | — | — | **Aucun outil dédié** : tout outil de gestion de projet convient — le kit lui-même (PM2), OpenProject, etc. |

## 7. Pratiques, métiers, compétences

**Pratiques** (sources : ASQ, EPA, StatPearls, factoryinvestigator.com) :
- **DMAIC** (Define, Measure, Analyze, Improve, Control) — la pratique mère, amélioration
  d'un processus **existant** ;
- **DMADV** (Define, Measure, Analyze, Design, Verify) — la variante pour **concevoir** un
  nouveau produit/processus ;
- **Les 7 outils de base de la qualité** (Kaoru Ishikawa) : cause & effet (Ishikawa), check
  sheet, carte de contrôle, histogramme, Pareto, nuage de points, stratification/flowchart
  ([ASQ](https://asq.org/quality-resources/seven-basic-quality-tools)) ;
- **FMEA** (Failure Mode and Effects Analysis) — préventif, modes de défaillance ;
- **DOE** (Design of Experiments) — optimisation multi-facteurs ;
- **SPC** (Statistical Process Control) — cartes de contrôle, capability ;
- **Hypothesis Testing / Regression Analysis** — la validation statistique des causes ;
- **Kaizen, poka-yoke, 5S, VSM** — les pratiques **Lean** embarquées dans la fusion
  (apport du dossier [Lean](../../Lean/fr/dossier.md)).

**Métiers / casquettes** : Black Belt, Green Belt, Master Black Belt, Yellow Belt (les
« métiers » = les ceintures), Champion/Sponsor, Deployment Leader, Process Owner,
Quality Manager / Chief Quality Officer (le MBB « progress to Chief Quality Officer
relatively quickly » — 6sigma.com).

**Lien avec le dossier Lean** : Lean6Sigma est **complémentaire** à Lean — **Lean = la
philosophie** (élimination du gaspillage, flux, TPS), **Lean6Sigma = la méthode** (le DMAIC,
les outils statistiques, les certifications). La frontière exacte est documentée en
section 10 et doit être reprise symétriquement dans le dossier Lean.

## 8. Sources d'informations et sites de référence

| Source | Lien | Valeur |
|---|---|---|
| **ASQ** (American Society for Quality) | [asq.org](https://asq.org) | LA société professionnelle de la qualité (US) : pages de référence DMAIC / 7 tools / belts, certifications **CSSGB/CSSBB/CSSMBB**, liste officielle des références du BOK, Quality Press (ouvrages) |
| **IASSC** (International Association for Six Sigma Certification) | [iassc.org](https://www.iassc.org) | L'organisme de certification **Lean Six Sigma** dédié (depuis 2009, Phoenix) : **ICYB/ICGB/ICBB**, BOK publics, accréditation des organismes de formation |
| **Minitab** | [minitab.com](https://www.minitab.com) | L'outil standard + l'académie de formation ; aussi organisme de certification (via formations accréditées) |
| **US EPA — Environmental Professional's Guide to Lean and Six Sigma** | [epa.gov](https://www.epa.gov/sustainability/environmental-professionals-guide-lean-and-six-sigma-chapter-3) | Guide public gratuit et complet (ch. 3 = le toolkit) ; appendice = liste de ressources |
| **StatPearls / NCBI Bookshelf** | [ncbi.nlm.nih.gov/books/NBK599556](https://www.ncbi.nlm.nih.gov/books/NBK599556) | Revue académique citable (LEAN, PDSA, SIX SIGMA) — mise à jour 2024 |
| **isixsigma.com** (Mike Carnell) | [isixsigma.com](https://www.isixsigma.com) | Les rôles et le déploiement en profondeur (Carnell = l'un des pionniers de la formation Six Sigma — interview [MoreSteam](https://moresteam.com/resources/case-studies/interview-with-mike-carnell) sur l'origine du DMAIC) |
| **quality.org (IRCA CQI)** | [quality.org — origins of Lean Six Sigma](https://www.quality.org/knowledge/origins-lean-six-sigma) | L'histoire : Lean (Japon) + Six Sigma (Motorola) → fusion ; le rôle du leadership |
| **sixsigmaonline.org / leansigmacorporation.com** | [sixsigmaonline.org](https://www.sixsigmaonline.org/six-sigma-history) · [leansigmacorporation.com](https://leansigmacorporation.com/history-of-six-sigma/) | Les chronologies (Bill Smith/Motorola 1985-86, Mikel Harry, GE/Jack Welch 1995, Belts, DPMO 3,4) |
| **Six Sigma Study Guide / Learn Lean Sigma** | [sixsigmastudyguide.com](https://sixsigmastudyguide.com/six-sigma-roles-and-responsibilities-study-guide) · [learnleansigma.com](https://www.learnleansigma.com/lean-six-sigma-belts/which-lean-six-sigma-belt) | Guides d'étude + comparatif des ceintures (coûts, durées) — sources secondaires (chiffres à confirmer) |
| **Communautés / formations** : ASQ (conférences, e-learning), IASSC (accreditations), universités (Penn State, Drexel, Towson…) | [asq.org/training](https://asq.org/training) | Les formations « universitaires » publient des programmes publics (durées, heures, examens) — la meilleure source de fourchettes réalistes |

## 9. Skills & MCP « utiles »

### 9.1 Skills du kit (existantes) — aucune

Aucune skill du kit ne touche Lean6Sigma (méthode en place réservée, WP-0040).

### 9.2 Candidates

- **Skill « DMAIC »** — l'artefact le plus iconique : 1 skill qui anime un projet
  Define→Measure→Analyze→Improve→Control (charter pré-remplie, tollgates, les outils
  recommandés par phase — §4.1) `[À confirmer]`.
- **Skill « FMEA »** — l'analyse des modes de défaillance (grille sévération/occurrence/
  détection → RPN) `[À confirmer]`.
- **Skill « Control Plan »** — le plan de contrôle post-improvement (ce qui manquait côté
  PM2 : « tenir le gain ») `[À confirmer]`.
- **Skill « VSM »** — le flux de valeur (carte as-is / to-be) — à ne faire **qu'une seule
  fois** dans le kit, partagé avec la méthode Lean (la pratique est commune aux deux)
  `[À confirmer]`.
- **Skill « métriques sigma »** — DPMO / niveau sigma / Cp-Cpk calculés depuis des données
  (pont naturel vers la section 6, R/Python) `[À confirmer]`.

### 9.3 MCP « utiles »

- **R / Python (paquets statistiques)** — exécuter la statistique (tests, régression,
  capability, cartes SPC) directement en session opencode — **état dans le kit : disponible**
  (exécution de code), aucun MCP dédié requis ; les paquets `qcc` / `SixSigma` / `scipy` /
  `statsmodels` font le travail (§6).
- **Calendrier (ICS)** — les revues de **tollgates** DMAIC et les jalons de certification
  (le parcours GB/BB est un calendrier : cours, examen, projet) `[À confirmer]`.
- **OpenProject** — le projet Six Sigma = 1 projet ; le plan DMAIC = plan de travail ;
  **état dans le kit : prévu** (WP-0046 « outils d'interface : OpenProject… », décision
  18/11) — la connexion existe côté PM2, la réutilisation pour une méthode Lean6Sigma est
  générique.
- **Obsidian REST / MCP** — si les artefacts Lean6Sigma d'un chantier vivent dans un vault ;
  **état dans le kit : idée** (guide.md §5.2) — comme pour toutes les méthodes.

## 10. Liens, redondances, contradictions avec les autres méthodes

**↔ Lean (dossier [produit en parallèle](../../Lean/fr/dossier.md)) — la nuance maîtresse du kit** :

- **Lean6Sigma = Lean (la philosophie) + Six Sigma (la statistique), comme MÉTHODE** :
  « LSS marries Lean and Six Sigma approaches and toolboxes » ([StatPearls](https://www.ncbi.nlm.nih.gov/books/NBK599556)) ; la fusion est datée du début des années 2000 (Xerox souvent cité comme précurseur).
- **La frontière** : **Lean = la philosophie** (d'où vient Lean, TPS/toyota, élimination du
  gaspillage, 5S, kaizen, culture) → dossier **Lean** ; **Lean6Sigma = la méthode** (le
  DMAIC, les outils statistiques, les rôles par ceinture, les certifications) → **ce**
  dossier. La frontière est **doc** dans le dossier Lean (son §10) — ce dossier la pose
  symétriquement ici.
- **Redondance volontaire** : les pratiques Lean **embarquées** dans le DMAIC (VSM,
  kaizen event, poka-yoke, 5S — §4.1/§7) appartiennent **aux deux** : on les cite ici
  (parce que le DMAIC les prescrit), la définition de fond reste au dossier Lean — 1 source
  de vérité par pratique, 1 pointeur de l'autre côté.
- **Complémentarité** : « Six Sigma places greater emphasis on analytics and focuses on
  minimizing process variability… Lean takes a fundamentally sound, practical approach to
  eliminating waste » ([leansigmacorporation.com](https://leansigmacorporation.com/history-of-six-sigma/)) — les deux moteurs du DMAIC : le flux (Lean) + la variabilité (Sigma).

**↔ SAFe** : le terrain commun est **Lean** — SAFe est « Lean-Agile » (Lean thinking,
flux, gaspillage), il hérite de la **philosophie** Lean, pas de la méthode Six Sigma.
**Aucun artefact Lean6Sigma/DMAIC identifié comme natif de SAFe** `[À confirmer]` — les
pratiques DMAIC/FMEA y apparaîtraient comme des **pratiques** invocables (dimension 5 de la
décision 27/11 : « une pratique est un outil d'action sans flux »), avec le lien doux
`recommandé_par: SAFe/<phase>` — et non comme des templates SAFe.

**↔ PM2 / PRINCE2 / PMP** :
- **Complémentarité** : Lean6Sigma est **transverse** — il s'applique à **tout** (projet,
  processus, organisation), et son **objet** est le **processus** (le projet n'est que le
  véhicule de l'amélioration), là où PM2 gère **le projet**. Correspondances naturelles :
  **Project Charter ≈ PM2-03** (Charte du projet) · **plan DMAIC ≈ PM2-06** (Plan de
  travail) · **DPMO/niveau sigma ≈ PM2-22** (scorecard) · **Control Plan/SPC = après le
  PM2-33** (le « tenir le gain » n'existe pas dans PM2 — c'est l'écart le plus concret, §4.3).
- **Contradiction structurelle** : Lean6Sigma est **continu** (l'amélioration continue n'a
  pas de fin de projet — le processus vit, kaizen permanent) vs PM2/PRINCE2 sont **par
  phases et gates** (RfP/RfE/RfC bloquants). Le DMAIC a des **tollgates statistiques**
  (revues de phase données — ex. 5 tollgates, Drexel), pas des gates de **validation
  formelle** de type PM2.
- **Dans le kit** (décision 27/11 : la méthode est **attachée au contexte**, pas au projet) :
  un chantier d'amélioration peut tourner **sous PM2** (le défaut du contexte projet) avec
  des artefacts Lean6Sigma comme contenu, **ou sous Lean6Sigma** comme méthode du contexte
  `[À confirmer — la méthode par défaut d'un « projet Six Sigma » dans le kit]`.

**↔ ITIL4** : ITIL possède la pratique *continual improvement* ; Lean Six Sigma est une
méthode d'amélioration de processus applicable aux processus IT (le DMAIC sur un
processus de service) `[À confirmer — lien non documenté en session]`.

**Rôles** : les **ceintures** (YB/GB/BB/MBB) sont des **niveaux de certification** (savoir-
faire statistique + leadership de projet), **pas des rôles de gouvernance** — le
vocabulaire de gouvernance du kit (sponsor/BM/CP/MOE, frontmatter de
`projet.md`) reste celui de PM2 ; le `roles.md` Lean6Sigma (décision 27/11 : 1 `roles.md`
par méthode) fournirait les casquettes **Champion / MBB / BB / GB / Process Owner** en
rôles templates `[À confirmer — création du roles.md, WP-0034]`.

**Espace des normes** (décision 18/11) : **ISO 13053-1 « Quality management — Six Sigma
guidelines »** existe [À confirmer — non vérifiée en session] : si confirmée, elle fixe la
frontière « Lean6Sigma = méthode (ce dossier) vs ISO 13053 = norme (espace normes) » —
à trancher avec la série dossiers.

**Redondance à surveiller** : **Project Charter Six Sigma vs PM2-03** — deux chartes pour
un même chantier ; le kit devra désigner **une** source de vérité (probablement le PM2-03
enrichi d'un bloc « métriques sigma / SIPOC » si la méthode du contexte est Lean6Sigma)
`[À confirmer]`.
