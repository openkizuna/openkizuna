---
methode: "ITIL4"
doc: "dossier"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — dossier de méthode (WP-0068) : synthèse du kit + recherche web (sources PeopleCert/Axelos + PM²-PfM op.europa.eu) ; matière du WP-0067 (mode B)"
---

# Dossier de méthode — ITIL4 (pratiques IT, dont IT portfolio management)

> **Ce que c'est** : ITIL4 fournit les **pratiques** (des **outils d'action**, pas un
> flux — dimension 5, décision 27/11) qui servent la **gouvernance du portefeuille** —
> notamment ***IT portfolio management*** — en complément de
> [PfM²](../../PfM2/fr/dossier.md) (**le flux**). PfM² = le flux ; ITIL4 = les pratiques
> d'action, reliées par un lien **doux** `recommandé_par` (pas une dépendance).
> **Marque blanche** (cohérent avec GIH — décision 20/11) : description en connaissances
> générales, **aucun** texte exact du livre, **aucun** nom de modèle propriétaire.
> **Statut dans le kit** : squelette créé le 29/11
> ([WP-0067](../../../_openkizuna/backlog/WP-0067-methodes-portefeuille-pfm2-itil4.md)) —
> **à compléter en mode B** ; pas encore de templates de pratiques → **pas de skills
> générées**.

## 1. Guides officiels (FR/EN/autres)

| Ressource | Langue | Type | Lien | Licence | Note |
|---|---|---|---|---|---|
| **ITIL® 4 Foundation** (Axelos/PeopleCert, 2019) | EN | livre | [PeopleCert](https://www.peoplecert.org/browse-certifications/it-governance-and-service-management/ITIL-1/itil-4-foundation-2565) | © PeopleCert (payant ; exam ~250 £) | la fondation : SVS, 4 dimensions, 7 principes, chaîne de valeur, 34 pratiques (aperçu) |
| **ITIL 4 Practice Guides** (34 guides pratiques) | EN | guides | [PeopleCert Plus](https://peoplecert.org/Membership/peoplecert-library) (abonn.) | © PeopleCert (accès en abonnement ; les 15 des modules ITIL PM disponibles avec la formation) | **1 guide par pratique**, dont *Portfolio management* (2023-24) — c'est la source de l'objectif officiel de la pratique |
| **ITIL Story — ITIL 4 Foundation** (étude de cas Axle Car Hire) | EN | white paper | [Axelos resource hub](https://dev2.axelos.com/resource-hub/white-paper/the-itil-story-itil-4-foundation-itil-4-edition) | gratuit (inscription) | la pédagogie officielle des concepts |
| **White papers Axelos/PeopleCert** (dont *Managing for Value*) | EN | white papers | [axelos.com/resource-hub](https://www.axelos.com/resource-hub) | gratuits (inscription) | le *white paper ITIL 4 Managing for Value* cité en 29/11 — [À confirmer : URL directe du hub] |
| **Site officiel ITIL** | EN | site | [itil.com](https://www.itil.com) | — | pratique en une page, actualité (ITIL (Version 5)), community |
| **Formations ATC / eLearning officiel** | EN | formation | [peoplecert.org](https://www.peoplecert.org) | payant | ATC accrédités ; eLearning officiel (ex. *ITIL 4 Practice Manager* — 2025) |
| **ITIL (Version 5)** | EN | évolution | [itil.com — new ITIL explained](https://www.itil.com/Itil-News-and-Announcements/itil-version-5-explained) | © PeopleCert | **annoncée par PeopleCert** : AI-native, produits+services, schéma de certification simplifié ; **ITIL 4 sunset prévu au 31/12/2027** ; les 34 pratiques restent « largement les mêmes » mais **réorganisées en 2 groupes** (produit & service / générales) [À confirmer — suivre l'évolution] |
| **PM² Portfolio Management Guide v1.5** (Commission européenne) | EN | guide officiel (hors ITIL) | [op.europa.eu](https://op.europa.eu/en/publication-detail/-/publication/e6b94ceb-d4c2-11ec-a95f-01aa75ed71a1/language-en) | Libre (CC BY 4.0) | **la méthode de portefeuille de même famille que PfM² (kit)** — le flux que les pratiques ITIL4 *servent* ; le portefeuille ITIL4 = la pratique *Portfolio management* (IT), le PM²-PfM = la méthode de portefeuille **générale** — les deux convergent (cf. [dossier PfM2](../../PfM2/fr/dossier.md) §10) |

> **Version retenue par le kit : ITIL 4 (2019)** — convention versions WP-0045 :
> l'arbo `methode/ITIL4/` + un champ version ; ITIL (Version 5) = à évaluer à sa
> stabilisation.

## 2. Récap des rôles

**Rôles du Service Value System (SVS)** — [À confirmer — source officielle, revue en
mode B] (la section « Organizations, service providers, service consumers, and other
stakeholders » du livre Foundation) :

| Rôle | Sens | Lien avec le kit |
|---|---|---|
| **Service provider** | l'organisation qui fournit le service (peut être interne) | le portefeuille comme « provider » de gouvernance ? [À confirmer] |
| **Service consumer** | celui à qui le service est livré ; **co-créateur** de valeur | le sponsor / l'utilisateur d'un chantier |
| **Customer / user / supplier** | acheteur / bénéficiaire / fournisseur de ressources | [À confirmer — mapping exact dans le kit] |
| **Other stakeholders** | investisseurs, gouvernement, partenaires, communauté | les identifiés du portefeuille |

**Rôles de gouvernance des pratiques candidates** (du portefeuille) :

| Pratique | Rôle(s) de la pratique |
|---|---|
| *Portfolio management* | **portfolio manager** (définit, analyse, approuve, suit, arrête le mix d'investissements) [À confirmer — détail du guide officiel] |
| *Strategy management* | strategy manager / direction |
| *Service financial management* | finance manager, business analyst financier (budget, coûts, investissement) |
| *Demand management* | demand manager / product owner |
| *Continual improvement* | continual improvement manager |

> Alimentera le futur `roles.md` (ITIL4) — rôle template par méthode (décision 27/11).

## 3. Guide de mise en place

**Adopter les pratiques — pas le tout-à-la-fois** (guidance générale de l'ITIL4,
connaissances générales — source : pratique guides / [itil.com](https://www.itil.com)) :

1. **Le SVS comme carte** : repérer où la gouvernance du portefeuille s'insère
   (opportunité/demande → décision → amélioration).
2. **3-5 pratiques d'abord** : commencer par *Portfolio management* (cœur du kit) +
   celles du squelette (stratégie / budget / demande / amélioration continue) — **pas
   les 34**.
3. **Les value streams** : décrire les flux de valeur du portefeuille (de la demande
   d'un chantier à sa valeur livrée) — les pratiques sont mobilisées **à la demande**,
   pas selon un processus figé.
4. **Principes directeurs** (les 7) : *focus on value*, *start where you are* (repartir
   de l'existant — le portefeuille existant du kit), *progress iteratively with
   feedback*, *collaborate and promote visibility*, *think and work holistically*,
   *keep it simple and practical*, *optimize and automate* — source : livre Foundation /
   [itil.com](https://www.itil.com).
5. **Amélioration continue** : itérer la vue portefeuille à chaque revue.

**Dans le kit** : chaque pratique retenue = **1 template** (format `DOC-*.P` / `GIH-*.P`)
créé avec le référentiel (WP-0067) ; le kit **ne copie aucun texte officiel**.

## 4. Artefacts & templates

### 4.1 Catalogue (les pratiques comme « artefacts » du référentiel)

**Pratiques candidates du contexte portefeuille** (liste ouverte — [À confirmer] en
mode B ; les objectifs sont cités d'après les ITIL 4 Practice Guides) :

| Pratique | Description (connaissances générales) | Lien PfM² |
|---|---|---|
| ***IT portfolio management*** (cœur) | « s'assurer que l'organisation a le **bon mix** de programmes, projets, produits et services pour exécuter sa stratégie **dans ses contraintes de financement et de ressources** » — définir, analyser, approuver, suivre et **retirer** les investissements ; arbitrages de valeur, suivi de la valeur ; **ne traite que l'investissement** (les services appartiennent au *service portfolio*) | `recommandé_par: PfM2/<phase>` [À confirmer] |
| *Strategy management* | formuler les buts et choisir les moyens / allocations | la stratégie du portefeuille |
| *Service financial management* | assurer l'usage efficace des ressources et des investissements (budget, coûts, business case) | les arbitrages de budget |
| *Business analysis* | analyser le besoin, recommander des solutions qui créent de la valeur | la demande des chantiers |
| *Demand management* | [À confirmer — détailler en mode B : la demande des chantiers] | — |
| *Continual improvement* | aligner pratiques et services sur les besoins changeants (améliorations continues) | l'amélioration de la vue portefeuille |
| *Measurement and reporting* | réduire l'incertitude par la collecte et l'évaluation de données — soutenir la décision | les indicateurs du portefeuille |

> Chaque pratique **retenue** = 1 template `methode/ITIL4/fr/<pratique>.md` (format
> `DOC-*.P`/`GIH-*.P`) — à créer avec le référentiel (WP-0067) + 1 skill générée.

### 4.2 Statut dans le kit

- **0 template aujourd'hui** — le squelette (`referentiel-portefeuille-ITIL4.md`)
  attend le mode B : *IT portfolio management* à détailler, pratiques candidates à
  trancher, 1 template par pratique retenue, version + convention versions (WP-0045).
- **Marque blanche** : aucun texte exact du livre ITIL, aucun nom de modèle propriétaire
  — les descriptions ci-dessus sont en connaissances générales.
- **Lien PfM² ↔ ITIL4** (§3 du référentiel) : PfM² `recommandé_par` les pratiques
  mobilisées (lien **doux**) ; le vocabulaire des pratiques **alimente** les artefacts
  PfM² — en collision, la méthode garde son nom (le kit cède, décision 27/11).

### 4.3 Écarts = WPs de templates à créer

Les écarts = les **pratiques retenues par le mode B** du
[WP-0067](../../../_openkizuna/backlog/WP-0067-methodes-portefeuille-pfm2-itil4.md) :
détailler *IT portfolio management* · trancher les candidates (stratégie / budget /
demande / amélioration continue) · créer 1 template par pratique retenue · versionner
(ITIL 4 2019 + convention WP-0045). Questions listées en fin de ce dossier (§ « Matière
du WP-0067 »).

## 5. Skills « humaines » nécessaires

- **Portfolio manager** : le bon mix d'investissements, priorisation, arbitrage,
  arrêt/retrait (kill criteria).
- **Strategy manager** : aligner le portefeuille sur la stratégie.
- **Finance / business analyst** : business case, budget, coûts, valeur (ROI, NPV).
- **Demand manager / product owner** : qualifier et prioriser la demande.
- **Continual improvement manager** : itérer la vue portefeuille.
- **Facilitation** : animer les revues de portefeuille.

## 6. Outils opensource dédiés

| Outil | Usage | Licence | Lien | Note |
|---|---|---|---|---|
| **OpenProject** | chantiers + **vue portfolio** | GPL-3.0 | [github.com/opf/openproject](https://github.com/opf/openproject) | **déjà ciblé** par le kit (`op_id`) |
| **SuperProductivity** | tâches / time tracking | MIT | [github.com/super-productivity/super-productivity](https://github.com/super-productivity/super-productivity) | **déjà connecté** (`sp_project`) |
| **Leantime** | strategy boards (goals, SWOT, canvas) | AGPL-3.0 (open core) | [github.com/Leantime/leantime](https://github.com/Leantime/leantime) | *Program Management* = plugin payant |
| **Plane** | issues / cycles | AGPL-3.0 | [github.com/makeplane/plane](https://github.com/makeplane/plane) | complémentaire |
| **ProjectLibre** | Gantt / EVM (desktop) | CPAL 1.0 | [projectlibre.com](https://projectlibre.com) | « Portfolio View » seulement dans le Cloud (propriétaire) |
| **ServiceNow / Jira (Align)** | plateformes ITSM de référence (prop.) | — | — | **non open source** — citées car alignées ITIL (itil.com « ITIL-aligned Tools ») |

> Le kit reste **outillage-agnostique** : les outils ne font pas la gouvernance (arbitrage,
> kill criteria) — le Markdown + l'assistant font le flux.

## 7. Pratiques, métiers, compétences

**Les 34 pratiques d'ITIL 4** classées (source : ITIL 4 Practice Guides via
[itsm.tools](https://itsm.tools/34-itil-4-management-practices) — récap des objectifs
officiels ; [À confirmer — liste complète en mode B]) :

- **Générales (14)** : architecture management · continual improvement · information
  security management · knowledge management · measurement and reporting ·
  organizational change management · **portfolio management** · project management ·
  relationship management · risk management · service financial management · **strategy
  management** · supplier management · workforce and talent management.
- **De service (17)** : availability management · business analysis · capacity and
  performance management · change enablement · incident management · IT asset management
  · monitoring and event management · problem management · release management · service
  catalog management · service configuration management · service continuity management ·
  service design · service desk · service level management · service request management ·
  service validation and testing.
- **Techniques (3)** : deployment management · infrastructure and platform management ·
  software development and management.

**Métiers** : portfolio manager, IT service manager, product owner, PMO, finance
manager, continual improvement manager.
**Compétences** : alignement stratégique, arbitrage d'investissement, business case,
pilotage par la valeur, amélioration continue.

## 8. Sources d'informations et sites de référence

| Source | Lien | Valeur |
|---|---|---|
| **itil.com** (site officiel) | [itil.com](https://www.itil.com) | pratique en une page, ITIL (Version 5), community, white papers gratuits |
| **PeopleCert** (éditeur/certifications) | [peoplecert.org](https://www.peoplecert.org) | Foundation, MP/SL/PM, Practice Guides (PeopleCert Plus) |
| **Axelos resource hub** | [axelos.com/resource-hub](https://www.axelos.com/resource-hub) | white papers gratuits (*The ITIL Story*, *Managing for Value*, ITIL 4 & AI…) |
| **ITSM.tools** (récap 34 pratiques) | [itsm.tools/34-itil-4-management-practices](https://itsm.tools/34-itil-4-management-practices) | les objectifs officiels en synthèse (source secondaire — à recouper) |
| **SysAid blog** (book portfolio) | [sysaid.com](https://www.sysaid.com/blog/itil/what-you-need-to-know-about-the-itil-4-book-portfolio) | panorama du livre + accès aux pratiques en ligne |
| **Le kit** | [décisions](../../../_openkizuna/registry/decisions.md) · [squelette ITIL4](referentiel-portefeuille-ITIL4.md) · [WP-0067](../../../_openkizuna/backlog/WP-0067-methodes-portefeuille-pfm2-itil4.md) | **source de vérité** du kit (marque blanche) |

## 9. Skills & MCP « utiles »

### 9.1 Skills du kit (existantes)

**Aucune** — 0 template ITIL4 → 0 skill générée. Le générateur `tools/gen_skills.py`
(WP-0050) produira automatiquement les skills `ap-itil4-<pratique>` quand les templates
de pratiques existeront (WP-0067).

### 9.2 Candidates

[À confirmer — tranchées au fil du mode B] :

- 1 skill **par pratique retenue** (*portfolio management*, *strategy management*,
  *service financial management*, *business analysis*, *continual improvement*, *measurement
  and reporting* — selon le tranché du WP-0067) ;
- 1 skill **« portfolio management »** (cœur) : le bon mix, arbitrage, suivi de la valeur,
  arrêt/retrait.

### 9.3 MCP « utiles »

| MCP | Usage | État dans le kit |
|---|---|---|
| **OpenProject** | les chantiers + `op_id` du portefeuille | **déjà ciblé** (WP-0031) |
| Calendrier (ICS) | inviter / planifier les revues de portefeuille | [À confirmer — pas encore] |
| Obsidian REST | le vault (seconde cerveau) — **frontière espace perso** (jamais de scan) | [À confirmer] |
| git / forge | provenance des chantiers (règle forge WP-0037/0038) | github global connecté · gitlab.example.org bé (WP-0038) |

## 10. Liens, redondances, contradictions avec les autres méthodes

- **ITIL4 ↔ PfM² — flux vs pratiques** (décision 27/11) : PfM² prescrit le flux du
  portefeuille ; ITIL4 fournit les pratiques d'action qui le servent. La pratique
  ***IT portfolio management* soutient** PfM² **sans le remplacer** (PfM² reste le flux
  par défaut du contexte portefeuille). Lien **doux** `recommandé_par: PfM2/<phase>` —
  pas de dépendance ; en collision de vocabulaire, la méthode garde son nom (le kit
  cède).
- **ITIL4 ↔ PM²-PfM (officiel CE)** : les deux **convergent sur le portefeuille** —
  ITIL4 = la **pratique** *Portfolio management* (portefeuille **IT** : mix de
  programmes/projets/produits/**services** IT), PM²-PfM = la **méthode de portefeuille
  générale** (tous portefeuilles, [dossier PfM2](../../PfM2/fr/dossier.md) §1) ;
  la pratique ITIL4 **sert** le flux PfM² (marque locale alignée sur PM²-PfM) — nuance :
  « service portfolio » (ITIL4) ≠ « portefeuille » (PfM²) : le 1ᵉʳ couvre aussi les
  services livrés, le 2ᵉ couvre l'investissement.
- **ITIL4 ↔ PM2** : la pratique *Project management* d'ITIL4 est une pratique IT ; la
  **méthode de projet** (PM²) reste celle des chantiers — IT portfolio management
  regarde l'**investissement**, pas la réalisation. Correction 29/11 : les phases
  Lancement→Clôture sont des phases de **projet**, pas du portefeuille.
- **ITIL4 ↔ GIH** (GestionImpactHumain) : les deux sont **marque blanche** — ITIL4 =
  l'**IT** (services/produits numériques), GIH = **tout changement** (impact humain).
  Pas de chevauchement de périmètre ; ITIL4 apporte les pratiques IT, GIH apporte la
  dimension humaine du changement.
- **Vocabulaire** (audit 27/11) : « **portefeuille** » = acceptable (adopté par PfM²) ·
  « **initiative** » = **rejetée** (terme SAFe) · « **service** » = terme ITIL4 à
  réserver au contexte IT (le kit parle de « chantier »).
- **Version** : le kit retient **ITIL 4 (2019)** ; **ITIL (Version 5)** annoncée par
  PeopleCert (sunset ITIL 4 prévu 31/12/2027, 34 pratiques réorganisées en 2 groupes) —
  [À confirmer] : à évaluer à sa stabilisation (convention versions WP-0045).

## Matière du WP-0067 (questions de mode B pour le gestionnaire)

1. **Pratique cœur** : *IT portfolio management* est-elle bien la pratique à détailler
   1ʳᵉ ? Quels sont les points de la pratique que le kit doit couvrir (mix, arbitrage,
   arrêt, suivi de valeur) ?
2. **Pratiques candidates** : lesquelles trancher — *Strategy management* · *Service
   financial management* · *Business analysis* · *Demand management* · *Continual
   improvement* · *Measurement and reporting* ? (la liste est ouverte)
3. **Templates** : 1 template par pratique retenue (format `DOC-*.P`/`GIH-*.P`) — quels
   artefacts concrets par pratique ?
4. **Version** : confirmer ITIL 4 (2019) + la convention versions (WP-0045) ; prévoir
   l'évolution vers ITIL (Version 5) ?
5. **Lien PfM²** : quelles pratiques PfM² « recommande-t-il » (`recommandé_par`), et à
   quelle phase du flux ?
