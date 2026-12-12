---
doc: "synthese-methodes"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — synthèse transversale des 13 dossiers de méthodes (WP-0068, passe 7)"
---

# Synthèse transversale des 13 dossiers de méthodes

> **Ce que c'est** : la **carte** du paysage des méthodes du kit — collisions de
> vocabulaire, redondances d'artefacts, articulations inter-méthodes, signaux/dates,
> décisions en attente. **Zéro écrasement** : elle **cite** les 13 dossiers
> (`methode/<M>/fr/dossier.md`) sans les réécrire ; les dossiers restent la source de
> vérité par méthode, ce document est la vue **depuis** les 13.
> **Discipline** : matière = les 13 dossiers + `decisions.md` (aucune re-recherche web) ;
> tout fait externe absent de la matière est marqué `[À confirmer]`, jamais inventé.
> **Émis** : passe 7 du [WP-0068](../_openkizuna/backlog/WP-0068-dossiers-methodes.md) —
> emplacement `docs/` **[À confirmer : décision G7]** (`docs/` vs `methode/`).

**Comment lire la carte** — 3 axes orthogonaux (décision 27/11, dimensions de l'interaction) :
1. **Le flux** (méthode qui prescrit des phases/gates) : PM2 · PRINCE2 · SAFe · Scrum ·
   PMFLEX — **attaché au contexte**, pas au « projet » (le défaut du contexte projet = PM2).
2. **Le niveau** (M² multi-niveaux, WP-0028) : **pf** (PfM²) → **pgm** (PgM2) → **prj** (PM2)
   → **prd** (Scrum/Doc) → **srv** (ITIL4) → **vs** (value streams — SAFe/ITIL4).
3. **La couche** (transverse, lien doux `recommandé_par`, pas de flux) : GIH (l'humain) ·
   Doc (le produit) · Lean (la philosophie + pratiques invocables).
Plus la **dimension pratique** : RACI, WBS, gates, DMAIC… = des **outils d'action** invocables,
pas des méthodes — une méthode **utilise** des pratiques (PM²), une philosophie **contient**
des pratiques (Lean — l'inverse, frontière floue documentée dossier Lean §10).

## A. La matrice — 13 méthodes en un coup d'œil

| Méthode | Famille / niveau | Statut dans le kit | Guide officiel & licence | Concurrente / servante |
|---|---|---|---|---|
| **PM2** | Méthode projet généraliste (phases + gates) | **Implémentée** — 22 templates + 22 skills `ap-pm2-*` + 4 checklists · référence v3.0.1 (v3.1 courante officiellement) | PM² PM Guide v3.1 (2025, 7 langues) + Artefacts v3.1 (CC BY 4.0 vérifié) — Commission européenne, libre | **Concurrent direct** : PRINCE2 (la plus forte redondance du kit) · **servant** : OpenProject (implémente PM² + PMflex + MCP officiel) · **certification** : 2 écosystèmes coexistants — PM² GROUP (NL, « by the European Commission », Foundation/Practitioner) vs PM² Alliance (historique OpenPM²) — relation `[À confirmer]` |
| **PfM2** | Méthode portefeuille — « le flux » (marque locale) | Squelette (WP-0067, mode B — 0 template) | PM²-PfM Guide v1.5 (2022, op.europa.eu, libre) — 5 processus | **Concurrent direct** : guide PMflex-Portfoliomanagement (BVA DE) · **servantes** : ITIL4 (pratiques), ISO 21504:2022, PMI PfM |
| **PgM2** | Méthode programmes — « le flux » (marque locale) | Place réservée, bloquée mode B (0 référentiel) | PM²-PgM Guide v1.0 (2021, op.europa.eu, licence ouverte) · 2025 Edition « coming soon » | **Concurrent** : guide PMflex-Programmmanagement · ISO 21503:2022, PMI Program Mgmt, PRINCE2 PgM (ex-MSP) |
| **ITIL4** | Pratiques IT (dimension 5 — pas un flux) | Squelette (WP-0067, marque blanche, mode B) | ITIL 4 (2019) — © PeopleCert, payant · version retenue par le kit | **Servante** de PfM² (lien doux `recommandé_par`) · ITIL (Version 5) annoncée — sunset ITIL 4 prévu 31/12/2027 `[À confirmer]` |
| **GestionImpactHumain** | Transverse — l'humain du changement | **Implémentée** — 7 templates `GIH-01…07.P` + 7 skills · marque blanche | Pas de guide officiel « GIH » · références citées : CMBoK 2ᵉ éd. · APMG (certif FR) · Prosci (slot licence) | **Servante** de toute méthode · contrepartie propriétaire = slot `methode/prosci/` (gitignoré) |
| **Doc** | Doc du PRODUIT par audience (1 public = 1 doc) | **Implémentée** — 11 templates `DOC-*.P` + 11 skills · le kit l'applique à lui-même | Pas de guide officiel · Diátaxis (CC BY-SA 4.0) + guides de style Google/Microsoft/IBM | **Servante** de tout produit (PM2, Scrum, …) · DOC ≠ artefact de projet |
| **Scrum** | Méthode de flux **produit** (itérations) | Place réservée (WP-0045/0040) | Scrum Guide 2020 (CC BY-SA 4.0) + traduction FR officielle (termes EN imposés) | **Contenue par** SAFe (Team) · **pont officiel** PM²-Agile v3.0.1 (EN/ES/FR) |
| **SAFe** | Scale agile/Lean (ART, 5 niveaux, 4 configurations) | Place réservée | framework.scaledagile.com — © Scaled Agile · accès complet = membership SAFe Studio (depuis 04/12/2024) · dernière version numérotée : 6.0 | **Contient** Scrum (config Team) · **Lean par construction** · **concurrent** de PfM² au niveau portfolio (LPM) |
| **PRINCE2** | Méthode projet prescriptive (7ᵉ éd. 2023) | Place réservée — marque blanche, 0 template | PRINCE2 7 (04/09/2023) — © PeopleCert, non libre · FR confirmée (examens 14 langues) | **Concurrent direct** de PM2 (thèmes → « pratiques » + dimension people en 7ᵉ) |
| **PMP (+ PMBOK)** | Certification + corpus de connaissances (non prescriptif) | Place réservée — marque blanche, 0 template | PMBOK 8ᵉ éd. (11/2025) — © PMI, non libre · 7ᵉ éd. FR confirmée | **Complémentaire** de PM2 (connaissances vs méthode) · portfolio/programme → standards PMI séparés |
| **PMFLEX** | Système intégral DE (BVA) basé sur PM² 3.0.1 + S-O-S + tailoring | Place réservée — marque déposée, rév. 02/2026, DE | 4 Leitfäden (PM · PgM · PfM · Agil) — BVA, PDF gratuits · licence des guides `[À confirmer]` (base PM² CC BY 4.0 citée) | **Compatible** PM2 (le socle) · **concurrent direct** PfM² (PfM) et PgM2 (PgM) · Agil = adaptation DE du pont PM²-Agile |
| **Lean** | Philosophie + pratiques (pas de flux) | Place réservée | Pas de guide officiel · *The Machine That Changed the World* (1990) · LTF (LEI) | **Servante** de SAFe (Lean-Agile) et Lean6Sigma · le terme « lean » est coiné par l'équipe MIT |
| **Lean6Sigma** | Méthode d'amélioration DMAIC/DMADV + ceintures | Place réservée | Pas de guide officiel (marché de certifications ASQ/IASSC coexistants — pas d'organisme unique) | **Contient** Lean (philosophie) · SPC absent de PM2 (écart le plus concret) · **outils** : JASP (AGPL `[À confirmer]`) + **LibRE Sigma** (2026, MIT) · frontière norme : ISO 13053-1 `[À confirmer — non vérifiée en session]` |

## B. La famille M² — le pattern « flux maison aligné, non recopié »

> **Le pattern** : chaque méthode **maison** du kit de la famille M² est **alignée** sur
> un **guide officiel libre** de la Commission européenne (op.europa.eu) **sans le recopier** —
> le kit définit **son** flux (templates Markdown, protocole assistant, modes A/B/C) et utilise
> les templates officiels comme **référence d'adaptation**. Le nom de la méthode du kit est
> dérivé du sigle officiel. Les 3 dossiers (PM2 §10 · PfM2 §10 · PgM2 §10) documentent le même
> pattern chacun de leur côté — cette section le dit **une fois**.

| Kit | Guide officiel (op.europa.eu) | Coordonnées vérifiées |
|---|---|---|
| **PM2** | **PM² Project Management Guide v3.1** (2025) + Artefacts v3.1 | EN/DE/FR/ES/IT/PL/PT · 32 artefacts · **PM2-20 (EVM) retiré** vs v3.0.1 · CC BY 4.0 (vérifié sur les artefacts) |
| **PgM2** | **PM² Programme Management Guide v1.0** | 2021 · ISBN 978-92-76-29635-5 · DOI 10.2799/193169 · EN · « 2025 Edition » = « coming soon » · licence ouverte (« même famille CC BY 4.0 » `[À confirmer : licence exacte]`) |
| **PfM2** | **PM² Portfolio Management Guide v1.5** | 2022 · ISBN 978-92-76-45613-1 · DOI 10.2799/311760 · EN · **5 processus** : Framework Definition · Composition · Realisation · Monitoring & Controlling · Stakeholder Engagement & Communication |

- **PM²-Agile Guide v3.0.1 (EN/ES/FR)** = le **pont officiel PM²↔agile** de la famille —
  la ressource **FR** du pont pour le kit (Scrum pur = Scrum Guide ; le pont = PM²-Agile).
  **PMflex-Agil** (BVA) est l'**adaptation nationale allemande** de ce même pont, créée
  « sur la base du PM²-Agile Guide 3.0.1, licencié CC BY 4.0 » (dossier PMFLEX §1/§10).
- **Convergence d'architecture** (dossier PgM2 §10) : PM²-PgM partage avec PM2 les 4 phases +
  M&C, les gates RfP/RfE/RfC + Programme End, la RAM des rôles, et la **Benefits Realisation
  Matrix** (sans équivalent PM2).
- **Dérives à surveiller** : nommage « PgM² » vs « PgM2 » · la source « programmes » (18/11)
  vs « projets » (WP-0045) (dossier PgM2 §10) · la relation entre les **2 écosystèmes de
  certification** PM² (PM² GROUP — accréditation « by the European Commission » — vs PM²
  Alliance — programme historique OpenPM²) reste `[À confirmer]`.
- **Licences (garde)** : contenu du kit = **CC BY-SA 4.0** · publications de la Commission
  européenne = **libres, CC BY 4.0** — compatible avec le pattern « citer, adapter, ne pas
  recopier ».

## C. Collisions de vocabulaire — règle 27/11 : « le kit cède, la méthode garde son nom »

> Le kit ne possède **plus** le vocabulaire du type de chantier : c'est la **méthode active**
> qui le fournit (décision 27/11 — `decisions.md`). En collision, **la méthode gagne**.

| Terme | Méthode de référence | Statut dans le kit | Note |
|---|---|---|---|
| **sprint** · **épique** · **feature** | Scrum (SAFe dit « iteration ») | **Proscrits** du vocabulaire neutre du kit — **réservés** Scrum/SAFe | La traduction FR officielle du Scrum Guide **impose** ces termes EN (non traduits) |
| **initiative** | SAFe | **Rejetée** (27/11) | « initiative appartient au vocabulaire de SAFe » (verbatim décision) |
| **epic** · **capability** · **PI** · **iteration** | SAFe | **Réservés** SAFe | Un chantier SAFe tournera sous `flux: Flux-SAFE` (WP-0054) — le vocabulaire des artefacts suit SAFe, pas le kit |
| **value stream** | SAFe **et** ITIL4 | **Double référence** — SAFe (livraison, structure ARTs) · ITIL4/SVS (service) | Même idée, deux vocabulaires proches — comparaison détaillée `[À confirmer]` (dossier SAFe §10) |
| **portfolio / portefeuille** | Terme courant de gestion | **Accepté** — adopté par PfM² | SAFe dit « portfolio » · PM²-PfM dit « portfolio management » — même niveau |
| **programme** | Famille M² / ISO 21503 | Terme neutre (niveau intermédiaire pf→pgm→prj) | **Correction 29/11** : ISO 21503 = programme · ISO 21504 = **portefeuille** (l'inverse dans le brouillon 29/11 — corrigé dossier PgM2 §1 ; propagation **vérifiée** : PfM2 déjà cohérent, Scrum ne cite pas la norme) |
| **sponsor** | **3 acceptions** | **Porteurs potentiellement différents** — à clarifier par casquette | PM² : *Project Owner* (sponsor du **projet**) · GIH : **sponsor du changement** · kit 29/11 : **owner du portefeuille** (décisions + budget) — redondance volontaire documentée (dossier GIH §10) |
| **rôle / casquette** | La méthode active | 2 types (décision 27/11) : **rôle template** (par méthode, 1 `roles.md`) + **rôle effectif** (délégation, par chantier) | Le vocabulaire des casquettes est **fourni par la méthode** · le RACI reste une **pratique** (dimension 5), pas absorbé |
| **lean** | 3 sens | **Très triple** — à réserver par contexte | Lean **manufacturing/management** (dossier Lean) · **Lean-Agile** (SAFe 4+) · **Lean Software Development** (12 principes Poppendieck) — le kit ne possède aucun des trois |
| **service** | ITIL4 | Réservé au contexte **IT** | Le kit parle de « **chantier** » ailleurs · nuance : « service portfolio » (ITIL4) ≠ « portefeuille » (PfM²) |
| **gate** (RfP/RfE/RfC) | PM² | **Transposition du kit** — pas du vocabulaire officiel | Le kit a **transposé** la *Phase-Exit Review* (PM2-27) en gates bloquants RfP/RfE/RfC (les checklists kit le disent) · PRINCE2 a des *stage boundaries* sans équivalent de nom · PMBOK n'a **pas** de gate bloquant |
| **sprint review** · **increment** | Scrum | **Réservés** Scrum (termes EN) | Nuance d'usage (Scrum §10) : le **gate PM²** valide la **conduite** (état des artefacts) ; la **Sprint Review** valide le **produit** (l'Increment) — les deux coexistent dans un chantier hybride `[À confirmer : G12]` |
| **value** (valeur) | Lean + PMBOK + SAFe | **Multi-référence** | Lean = « maximiser la valeur pour le client » (TPS) · PMBOK 7ᵉ/8ᵉ = principe « Value » + système de création de valeur · SAFe = Value Streams / Lean Budgets — même mot, 3 cadres |
| **muda** | Lean | **Réservé** Lean | Le prompt initial citait « gachi » = **terme non standard** (dossier Lean) — le terme courant est **muda** (7ᵉ gaspillage = talents humains) |
| **chantier** | Kit (terme **interne**) | Accepté **interne** — **rejeté** pour le nom du repo (27/11) | Candidat « gestionnaire d'activité avec méthodo » — le nom du repo reste à trancher (journal 010) |

**Vocables neutres du kit à préserver** : `chantier` (usage interne) · `flux` · `owner` ·
`contexte` · `casquette` · `portefeuille`.

## D. Redondances d'artefacts — où les méthodes se marchent dessus

| Artefact | Correspondances | Statut / tension |
|---|---|---|
| **Charte** | PM2-03 ↔ PRINCE2 Project Brief ↔ PMBOK Project Charter ↔ LSS Project Charter ↔ (PMflex) | 5 chartes possibles pour un même chantier — **une source de vérité** à désigner (dossier Lean6Sigma §10 : probablement PM2-03 enrichi) `[À confirmer]` |
| **Business case / cas d'usage** | PM2-02 ↔ PRINCE2 Business Case ↔ PM²-PgM Program Business Case | **Tension la plus structurante** : PRINCE2 = *business case continues* (re-justifié à **chaque** limite d'étape) · PM2-02 = rédigé au **Lancement** — ce que vérifient exactement les checklists RfE/RfC `[À confirmer]` (dossier PRINCE2 §10). Risque d'artefact « jumeau » projet/programme (PgM2 §10) |
| **Plan (maître)** | PM2-04 ↔ PRINCE2 PID ↔ PMBOK Project Management Plan ↔ PM²-PgM Program Plan | Redondance tolérée par design (chaque niveau porte son plan) |
| **Risques · incidents · décisions · changements** | PM2-23/24/25/26.MC.Log (officiel) | **Manquants du kit** (4/11 codes — §D.5) · PRINCE2/PMBOK ont les registres équivalents (Risk Register ↔ PM2-13, Change Request ↔ PM2-21) |
| **Parties prenantes** | PM2-05 ↔ GIH-02 ↔ PRINCE2 ↔ PMBOK ↔ PM2-32 (checklist) | Le **même** vocabulaire dans 5 dossiers — GIH-02 = analyse du **changement**, PM2-05 = matrice du **projet** |
| **Communication** | PM2-16 ↔ GIH-03 | **À trancher** : proposition (dossier GIH §10) — PM2-16 = communication **du projet** (calendrier, audiences projet) · GIH-03 = communication **du changement** (messages d'adoption, voie ascendante) · les deux coexistent, GIH-03 **référence** PM2-16 `[À confirmer]` |
| **Compétences** | DOC-COMPS.P ↔ GIH-04 | DOC-COMPS = **prérequis du produit** (grille, auto-test) · GIH-04 = **plan de changement** (qui est formé, comment, quand) — complémentaires, domaines distincts · qui alimente qui `[À confirmer]` (dossiers GIH/Doc §10) |
| **Transition / adoption** | PM2-09 ↔ GIH-04 | **Nuance piégeuse** : PM2-09 = migration **opérationnelle** · GIH-04 = adoption **humaine** — frontière explicite référentiel GIH §1 |
| **Acceptation** | PM2-08 ↔ PM2-29 (checklist officielle) ↔ DOC | PM2-08 (plan d'acceptation des livrables) = point d'accrochage naturel pour les **docs produit** `[À confirmer]` (dossier Doc §10) |
| **« Pourquoi »** | PM2-02 ↔ DOC-PHILO | Redondance **acceptée** (chacun autonome pour son lecteur) · source de vérité du « pourquoi du produit » = DOC-PHILO `[À confirmer]` |
| **Divergences entre dossiers** | PM2 vs PfM2/ITIL4/Scrum (licences d'outils) | ⚠ **À consolider** : SuperProductivity **GPL-3.0** (PM2) vs **MIT** (PfM2/ITIL4/Scrum) · OpenProject **GPL-3.0** (PM2/ITIL4) vs **AGPL-3.0** (PRINCE2/PMFLEX) · ProjectLibre **CPAL 1.0** (PfM2/ITIL4) vs « GPL v2/v3 `[À confirmer]` » (PgM2) vs **LGPL-3.0** (PMFLEX) — les §6 des dossiers ont vérifié des sources différentes le 29/11 (cf. §F) |

### D.5 Les 11 codes PM² manquants (dossier PM2 §4.3)

Le kit (v3.0.1) n'a pas encore : **PM2-17** (Meeting Agenda) · **PM2-20** (Status Report EVM —
**retiré officiellement en v3.1** → à créer seulement si on reste sur v3.0.1) · **PM2-23/24/25/26**
(les 4 logs M&C) · **PM2-28/29/30/31/32** (les 5 checklists de revue). Chaque log manquant = 1
skill candidate (`ap-pm2-23…26`) + 3 checklists de rôle manquantes (`role-sponsor/bm/moe`) —
**WPs à tracer ?** (décision **G5**).

## E. Articulations inter-méthodes — le graphe

> Les 13 §10 se lisent par paires ; ici les **axes** qui structurent les 13.

- **M² multi-niveaux** (WP-0028) : la chaîne **pf → pgm → prj → prd → srv → vs** — PfM²
  **arbitre entre** programmes (décisions + budget, 1 owner) · PgM² **pilote au sein** du
  programme (bénéfice commun) · PM2 gère le projet · Scrum le produit. Le « portfolio component »
  (ISO 21504) fait le pont. Pièges : phases de **projet** ≠ phases de **portefeuille**
  (correction 29/11) · frontière programme/portfolio (dossier PgM2 §3).
- **SAFe contient Scrum** : config Team = « SAFe Scrum » (même PO/SM, cadence synchronisée à
  l'ART) · compteur imbriqué `Itération-3-Sprint-2` (WP-0054) · SAFe Portfolio (LPM, Lean
  Budgets, Epics) ↔ chantier portefeuille PfM² (Strategic Themes ↔ arbitrages) · SAFe dit
  « iteration » — « sprint » reste réservé Scrum. Tension PM (SAFe) ≠ PO (Scrum) `[À confirmer]`.
- **PMFLEX = PM² + S-O-S + tailoring** (3 étapes, classes S/M/L) → **compatible, PAS concurrent**
  du socle PM2 ; **concurrent direct** de PfM² (guide PfM) et de PgM2 (guide PgM) ; sa décision
  **(a)/(b)/(c)** est **bloquante pour PfM²** — recommandation du dossier : **(c) référence +
  2 extractions** (tailoring = pratique · guide PfM = matière WP-0067).
- **Couches transverses** (pas de flux, lien doux) : **GIH** (l'humain — tout contexte) · **Doc**
  (le produit — toute méthode) · **Lean** (philosophie + pratiques invocables). Le lien
  méthode→pratique reste **doux** (`recommandé_par`) — jamais une dépendance (décision 27/11,
  dimension 5).
- **Lean → Lean6Sigma → SAFe** : Lean = la **philosophie** (dossier Lean) · Lean6Sigma = la
  **méthode** (DMAIC) qui l'embarque · SAFe = « **Lean-Agile** » (fusion Lean + Agile depuis
  SAFe 4) qui hérite de la **philosophie**, pas de la statistique Six Sigma. 1 source de vérité
  par pratique, 1 pointeur de l'autre côté (dossier Lean6Sigma §10).
- **Écart le plus concret** : le **SPC** (control plan, « tenir le gain ») n'existe **pas** dans
  PM2 — écart documenté dossier Lean6Sigma §10 ; un chantier Six Sigma peut tourner **sous PM2**
  avec des artefacts LSS en contenu, ou **sous Lean6Sigma** comme méthode du contexte `[À confirmer]`.
- **Value streams** : SAFe (Business/Development Value Streams — structure l'**organisation**,
  fonde les ARTs) ↔ ITIL4 (SVS du Service Value System — structure le **service**) — même idée,
  vocabulaire proche, comparaison détaillée `[À confirmer]`.
- **PM²-Agile = le pivot du pont agile** : 2 niveaux de pont coexistent (dossier PMFLEX §10) —
  (1) le **pont officiel UE** = PM²-Agile Guide v3.0.1 (EN/ES/FR, CC BY 4.0, Agile Project Core
  Team) = référence **primaire** · (2) le **pont national DE** = PMflex-Agil (v1.1, 01/2026) =
  **adaptation** explicite du premier — pour le dossier Scrum, le PM²-Agile officiel est la
  référence primaire, le PMflex-Agil la secondaire.
- **PRINCE2 ↔ PMP/PM²** : PRINCE2 = **méthode** (prescriptive, stages + stage gates) · PMBOK =
  **corpus de connaissances** (descriptif, non prescriptif — « do not prescribe a particular
  approach », FAQ PMI) — les deux **se combinent** (certifications mutuelles) · les deux
  « non libres » → places réservées + marque blanche, **0 template** (bifurcation commune
  (a)/(b) — décision **G2**).
- **Scrum ↔ Doc** : la **doc du produit** (`DOC-*.P`) n'est **pas** un artefact Scrum ;
  l'**Increment** = du produit potentiellement livrable dont la doc peut être une partie (si le
  PO l'inscrit au backlog) — l'interface probable : la **sprint review** alimente DOC-EMPLO/
  DOC-PRISE `[À confirmer]` (dossier Doc §10).
- **OpenProject = l'outil convergent** : implémente **PM²** (module natif « PM² and PMflex ») +
  documente **SAFe** (hiérarchie Portfolio/ART/Team, PI object, types Epic/Feature/…) +
  **PRINCE2** (blog mapping des 7 processus) — le **seul** opensource qui documente
  explicitement le support de 2 des 3 méthodes concurrentes ; MCP officiel ciblé **17.9**.

## E.5 Les 5 tensions / divergences les plus structurantes

1. **Business case : re-justifié à chaque gate (PRINCE2) vs rédigé au Lancement (PM2-02)** —
   tension la plus structurante : en PRINCE2 le *business case continues* est un **principe**
   (re-justifié à chaque limite d'étape) ; en PM2 la re-justification systématique à chaque
   gate **n'est pas un principe** — ce que vérifient exactement les checklists RfE/RfC du kit
   `[À confirmer : G11]` (dossier PRINCE2 §10). Le risque d'artefact « jumeau » projet/programme
   (2 business cases) s'ajoute côté PgM2.
2. **3 « sponsors », 3 porteurs différents** — PM² *Project Owner* (sponsor du **projet**) ·
   GIH **sponsor du changement** · décision 29/11 **owner du portefeuille** (décisions + budget).
   Le même mot désigne potentiellement **3 personnes différentes** selon la casquette — la
   contrainte protectrice (décision 09/11, WP-0034) s'applique : clarifier la casquette.
3. **PMFLEX concurrent direct de PfM² et PgM2, sur le socle PM² du kit** — le guide
   PMflex-Portfoliomanagement (et -Programmmanagement) fait **le même travail** que les
   méthodes maison du kit, **basé sur le même amont** (PM²-PfM v1.5) ; la décision
   **(a)/(b)/(c)** est **bloquante pour PfM²** : si (b) fusion, le flux hérite de PM²-PfM et
   les contraintes 27-29/11 (1 owner, appartenance unique, zéro écrasement, frontière espace
   perso) restent seules spécificités du kit (dossier PMFLEX §10) — **G1**.
4. **SAFe et PfM² au niveau portfolio, avec des sémantiques qui se heurtent** — Strategic
   Themes ↔ arbitrages PfM² · Lean Budgets ↔ owner = décisions + budget · **Epic SAFe**
   (dépasse un PI, justifié par un Strategic Theme) = candidat naturel de « chantier » côté
   PfM² `[À confirmer : correspondance Epic ↔ chantier]` — mais le vocabulaire est **réservé**
   SAFe (règle 27/11) : un chantier SAFe suit SAFe, pas le kit (dossier SAFe §10).
5. **PMBOK 8ᵉ « se rapproche » de PM² sans gates bloquants** — la 8ᵉ éd. (11/2025) réintroduit
   les 40 processus + 5 focus areas ≈ les 5 groupes de processus de la 6ᵉ → la structure se
   rapproche des phases PM2, **mais reste sans notion de « gate qui bloque »** (le principe
   central du kit : *le gate bloque*). C'est la frontière méthodologique la plus fine à garder
   en tête : PMBOK = corpus de connaissances (non prescriptif) vs PM2 = méthode prescriptive.

## F. Signaux & dates à surveiller

- **PMBOK 8ᵉ éd. (11/2025)** — 6 principes + 7 domaines de performance + 5 focus areas +
  **40 processus** ; la structure 8ᵉ **se rapproche** des phases PM2 (reste sans « gate qui
  bloque ») · liste verbatim des 6 principes + décompte exact des 40 processus `[À confirmer]`.
- **ITIL (Version 5)** annoncée par PeopleCert (AI-native, 34 pratiques réorganisées en 2
  groupes) — **sunset ITIL 4 prévu 31/12/2027 `[À confirmer]`** — à évaluer à sa stabilisation
  (convention versions WP-0045).
- **SAFe** : modèle de licence changé **04/12/2024** (accès complet = membership SAFe Studio) ·
  **pas de « SAFe 7.0 » officiel** — Core SAFe (+ branche AI-Native SAFe 2026) · SAFe 5.x en fin
  de vie (site retiré 30/06/2025).
- **Doc** : MkDocs **1.x fermé** aux contributions (oct. 2026), 2.0 en pré-release ·
  **Material for MkDocs EOL 05/05/2027** → successeur **Zensical** (MIT) · Read the Docs :
  intégration IA/agents 2026 (`llms.txt`).
- **Scrum** : **Focalboard non maintenu** (constat 2026 — à n'adopter qu'avec décision explicite)
  · OpenSprint (agileware) repo 404 — à re-tracer.
- **PRINCE2 7ᵉ éd. (04/09/2023)** : 7 « thèmes » renommés **7 « pratiques »** + dimension
  **people** · FR confirmée (examens 14 langues) · exams 5ᵉ/6ᵉ retirés (dernier 31/12/2024).
- **PM²** : le kit est sur **v3.0.1** ; la **v3.1 (2025-12-09)** retire **officiellement** le
  PM2-20 EVM (32 artefacts) — 11 codes manquants vs kit (§D.5).
- **Outils convergents** : **OpenProject** est l'outil qui implémente **PM² + PMflex** (module
  natif) **et** documente **SAFe** et **PRINCE2** — MCP officiel ciblé **17.9**
  (`docs/guide.md` §5). ⚠ **Divergences entre dossiers à consolider** : cf. la ligne
  « Divergences entre dossiers » du §D — licences d'outils citées différemment selon le dossier
  (OpenProject GPL-3.0 vs AGPL-3.0 · ProjectLibre CPAL 1.0 vs GPL v2/v3 vs LGPL-3.0 ·
  SuperProductivity GPL-3.0 vs MIT).
- **Niche vide = positionnement du kit** : ni outil OSS dédié portefeuille/programme/changement
  humain/Lean (constat honnête des dossiers PfM2 · PgM2 · GIH · Lean) — **les templates Markdown
  du kit SONT l'outil**.

## G. Décisions en attente (consolidées — 1 ligne chacune)

| # | Décision | Dossier source |
|---|---|---|
| **G1** ✅ **tranché 30/11 = (c)** | **PMFLEX (a)/(b)/(c)** → **(c) référence + 2 extractions** : (1) le **tailoring = une pratique** (dimension 5 : classification S/M/L des chantiers, 8 critères — skills candidates « Tailoring » + « S-O-S-Projektkompass » → enrichit PM2-27) · (2) le **guide PMflex Portfoliomanagement = matière d'entretien du WP-0067** (alimente le squelette PfM² sans l'écraser ; l'alignement amont se ferait sur le **PM²-PfM officiel v1.5**, pas sur l'adaptation DE). (a) fusion = duplication PM2 + dilution des contraintes 27-29/11 — écarté ; la voie (b) fusion 2 temps reste **fallback documenté** | PMFLEX §4.3/§10 · decisions 30/11 |
| **G2** | **Journal 017 (draft)** — templates PRINCE2/PMBOK : **(a)** licence (rédaction dérivée sous licence des détenteurs) vs **(b)** marque blanche inspirée (connaissance générale + liens) | PMP §4.3/§10 · PRINCE2 §4.3 · journal 017 |
| **G3** | **Note prosci locale** — GO pour créer la note dans le slot gitignoré `methode/prosci/` (jamais poussée) — en dernier, seulement si GO | GestionImpactHumain §10 · WP-0068 |
| **G4** | **5 questions mode B PfM²/ITIL4** — phases/gates · catalogue (dès le départ) · rôles (owner + arbitrage) · indicateurs · pratiques `recommandé_par` — **fin des dossiers PfM2/ITIL4** | PfM2 fin · ITIL4 fin (WP-0067) |
| **G5** | **11 codes PM² manquants** → **WPs à tracer ?** (17 agenda · 20 EVM si on reste v3.0.1 · 23-26 logs + skills · 28-32 checklists · checklists de rôle sponsor/bm/moe) | PM2 §4.3/§9 |
| **G6** | **PgM2** — nom exact (« PgM² » vs « PgM2 ») + définition + squelette `referentiel-programme-PgM2.md` (**mode B**) | PgM2 §1/§10 |
| **G7** | **Emplacement de cette synthèse** — `docs/` (actuel) vs `methode/` — **à confirmer** | WP-0068 passe 7 |
| **G8** | **« Portefolio de l'assistant »** (3ᵉ élément du WP-0067) — méthode maison dédiée (marque locale 27/11) ou simple bénéficiaire de PfM² + ITIL4 ? | PfM2 §10 · decisions.md 29/11 |
| **G9** | **PM2-16 ↔ GIH-03** — trancher la communication projet vs changement (proposition : coexistence + référence GIH-03 → PM2-16) | GIH §10 |
| **G10** | **DOC-COMPS.P ↔ GIH-04** — trancher qui alimente qui (registre GIH-04 §1/§3 → DOC-COMPS, ou l'inverse) | GIH §10 · Doc §10 |
| **G11** | **Business case au gate** — ce que vérifient exactement les checklists RfE/RfC (re-justification PRINCE2-like ou non) | PRINCE2 §10 |
| **G12** | **Hybride PM² + Scrum** — cas à trancher en mode B (gate PM² valide la conduite, Sprint Review valide l'Increment ; pont = PM²-Agile) + niveau de détail du flux Scrum | Scrum §10 |
| **G13** | **Méthode du contexte d'un « projet Six Sigma »** — PM2 + artefacts LSS en contenu, ou Lean6Sigma comme méthode du contexte ? + source de vérité de la charte (PM2-03 enrichi ?) | Lean6Sigma §10 |

## H. Liens

- **Les 13 dossiers** : [PM2](../methode/PM2/fr/dossier.md) · [PfM2](../methode/PfM2/fr/dossier.md) ·
  [PgM2](../methode/PgM2/fr/dossier.md) · [ITIL4](../methode/ITIL4/fr/dossier.md) ·
  [GestionImpactHumain](../methode/GestionImpactHumain/fr/dossier.md) · [Doc](../methode/Doc/fr/dossier.md) ·
  [Scrum](../methode/Scrum/fr/dossier.md) · [SAFe](../methode/SAFe/fr/dossier.md) ·
  [PRINCE2](../methode/PRINCE2/fr/dossier.md) · [PMP](../methode/PMP/fr/dossier.md) ·
  [PMFLEX](../methode/PMFLEX/fr/dossier.md) · [Lean](../methode/Lean/fr/dossier.md) ·
  [Lean6Sigma](../methode/Lean6Sigma/fr/dossier.md)
- **WP-0068** : [WP-0068-dossiers-methodes.md](../_openkizuna/backlog/WP-0068-dossiers-methodes.md)
- **Décisions structurantes** : [decisions.md](../_openkizuna/registry/decisions.md)
- **Connexions & outillage** : [guide.md §5](guide.md) (OpenProject MCP v17.9) · [guide.md §6](guide.md) (méthodes)
- **WP liés** : [WP-0067](../_openkizuna/backlog/WP-0067-methodes-portefeuille-pfm2-itil4.md) (mode B portefeuille — 5 questions G4) ·
  [WP-0028](../_openkizuna/backlog/WP-0028-scope-portefeuille-multi-niveaux.md) (scope multi-niveaux pf/pgm/prj/prd/srv/vs) ·
  [WP-0054](../_openkizuna/backlog/WP-0054-phases-pointeurs-de-flux.md) (compteurs imbriqués `Itération-3-Sprint-2`)
