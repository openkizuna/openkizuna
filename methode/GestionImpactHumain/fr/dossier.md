---
methode: "GestionImpactHumain"
doc: "dossier"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — dossier de méthode (WP-0068) : synthèse du kit + recherche web"
---

# Dossier de méthode — GestionImpactHumain (GIH)

> **Ce que c'est** : la **gestion du côté humain** d'un changement — qui est touché, comment
> on l'accompagne, comment l'adoption se fait, ce qui la consolide dans la durée. **Transverse** :
> applicable dans **n'importe quelle phase, quelle que soit la méthode du projet** (PM², Scrum, …) ;
> un projet « technique » n'est jamais qu'une part du changement : l'autre part, humaine, se joue
> en parallèle et décide de l'adoption finale.
> **Statut dans le kit** : **implémentée** — référentiel + 7 templates `GIH-01…07.P` +
> 7 skills générées `ap-gestionimpacthumain-*` ; **marque blanche** (CC BY-SA 4.0) : aucun modèle
> propriétaire n'est rediffusé, les références du domaine sont seulement *citées* (section 1 et 8) ;
> la contrepartie propriétaire vit dans le slot [`../../prosci/README.md`](../../prosci/README.md) (local, gitignored).

## 1. Guides officiels (FR/EN/autres)

**Règle de la méthode** : GIH est **marque blanche** — il n'existe **pas de guide officiel**
« GestionImpactHumain » ; le kit ne redistribue aucun texte officiel. Cette section liste les
**références du domaine** (gestion du changement / conduite du changement) qui *inspirent* le
contenu en connaissance générale — **cité, jamais copié**.

| Ressource | Langue | Type | Lien | Licence | Note |
|---|---|---|---|---|---|
| Change Management Body of Knowledge (CMBoK), *The Effective Change Manager* (2ᵉ éd.) | EN | Référentiel professionnel | <https://change-management-institute.com/cmbok> | © Change Management Institute (éd. payante — échantillon public) | La « Bible » de la profession ; 1ᵉʳ éd. 2014, 2ᵉ éd. « The Effective Change Manager » (2022) [À confirmer : année exacte de la 2ᵉ éd.] ; échantillon PDF public : <https://change-management-institute.com/sites/default/files/uploaded-content/field_f_content_file/cmbok_sample.pdf> |
| APMG Change Management™ (fondation / praticien) | EN + FR | Certification + syllabus | <https://apmg-international.com/fr/product/gestion-du-changement> | © APMG (examens payants) | Basé sur le CMBoK ; **version en français** (FR = langue de la certification) |
| Prosci Methodology (PCT, ADKAR, 3-Phase Process) | EN | Méthode propriétaire | <https://prosci.com/methodology-overview> | © Prosci — **non redistribuable** | Le référentiel de marché dominant ; **relève de la piste licence** ([`../../prosci/`](../../prosci/)) — cité ici en source seulement |
| Kotter, *Leading Change* (article HBR 1995 + livre 1996) | EN | Modèle / livre | <https://hbr.org/1995/03/leading-change-why-transformation-efforts-fail-2> | © HBS | Les 8 étapes de la création du changement ; point d'entrée historique du domaine |
| HBR — *How to Deal with Resistance to Change* (1969) + *Ten Reasons People Resist Change* (2012) | EN | Articles | <https://hbr.org/1969/01/how-to-deal-with-resistance-to-change> · <https://hbr.org/2012/09/ten-reasons-people-resist-chang.> | © HBR | La résistance comme information, pas comme défaut — la ligne éditoriale de GIH-05 |
| Kotter Institute — the 8 Steps for Leading Change | EN | Méthode (site de référence) | <https://kotterinc.com/methodology/8-steps> | © Kotter Institute | Site officiel du modèle 8 étapes |
| Guides francophones (conduite du changement) : blog-gestion-de-projet.com · Cegos · GhTraining | FR | Guides web (connaissance générale) | <https://blog-gestion-de-projet.com/pourquoi-conduire-le-changement/> · <https://www.cegos.fr/ressources/mag/projet/fiche-metier-change-manager> · <https://www.ghtraining.com/blog/outils-de-la-qualite/etapes-et-outils-de-la-conduite-du-changement/> | © des éditeurs | Pas de référentiel FR officiel comparable au CMBoK ; le terme FR usuel = **« conduite du changement »** (vs « change management » EN) [À confirmer : à lister plus de sources FR validées ?] |

> **Rappel** : aucun texte officiel n'est redistribué dans le kit — la règle du référentiel
> (réf. [`referentiel-gestion-impact-humain.md`](referentiel-gestion-impact-humain.md) §2) :
> si un document veut *citer* un modèle propriétaire → il relève de la **piste licence**
> ([`../../prosci/`](../../prosci/)), pas de ce référentiel.

## 2. Récap des rôles

Rôles usuels du domaine (sources : Prosci <https://prosci.com/blog/change-agent> ·
Oxford Corp <https://www.oxfordcorp.com/insights/blog/the-importance-of-change-agents-sponsors-and-champions-in-organizational-change-management/> ·
APMG « gestionnaire du changement » <https://apmg-international.com/fr/job-role/gestionnaire-du-changement> ·
JISC « change team » <https://jisc.ac.uk/guides/change-management/change-team>) :

| Rôle du domaine | Définition (connaissance générale) | Statut dans le kit |
|---|---|---|
| **Change manager / gestionnaire du changement** | Planifie, livre et suit l'accompagnement humain du changement (analyse, communication, formation, réseau) | Rôle *de la méthode* (pas des 4 rôles piliers PM²) — le kit ne le formalise pas encore dans un `roles.md` (décision 27/11) |
| **Sponsor du changement** | Leader qui **autorise** le changement, alloue les ressources, modélise visiblement ; légitimité hiérarchique | **GIH-06** §1 (registre sponsors : légitimité, rôle attendu, engagement, moments clés) |
| **Champions / ambassadeurs / agent du changement (agent of change)** | Personnes d'influence *dans* les équipes qui portent le message au quotidien ; le « réseau du changement » | **GIH-06** §2-4 (registre, couverture, animation, reconnaissance) |
| **Parties prenantes impactées** | Populations touchées par le changement (poste, compétences, charge) | **GIH-02** (registre + segments + stratégies) |
| **Managers de ligne** | Relais d'adoption dans leurs équipes (« manager = premier coach d'adoption » — [À confirmer : formulation source]) | Mentionné dans GIH-04 (parcours par profil) — pas de rôle dédié |

- **Lien décision 27/11** (`_openkizuna/registry/decisions.md`) : le **vocabulaire des casquettes est
  fourni par la méthode active** — pour un projet sous GIH, les casquettes ci-dessus (sponsor du
  changement, change manager, champion) sont celles du domaine ; les rôles *templates* de la
  méthode vivront dans le futur `roles.md` du kit par méthode (WP-0034/0062).
- **Attention terminologique** : « sponsor » existe déjà en PM² (sponsor du **projet**) et en GIH
  (sponsor du **changement**) — ce sont des **porteurs potentiels différents** : la redondance est
  volontaire, l'articulation est décrite en section 10.

## 3. Guide de mise en place

Comment une équipe / organisation met en place la gestion de l'impact humain avec le kit :

1. **Quand l'activer** : **dès que le changement touche des pratiques** (processus, outillage,
   organisation, rôles) — donc potentiellement **dès la phase Lancement** (le « quoi » est fixé)
   et en continu (Transverse). **Pas** à la toute fin (« on formera au moment du go-live » =
   piège n°1 du domaine).
2. **Comment démarrer** :
   - Copier le template **GIH-01** (plan parent) dans le projet (`01 Impact humain/` du projet —
     convention du référentiel, à confirmer) et le remplir en **mode B** (questions de l'assistant) ;
   - GIH-01 **référence les 6 enfants** (GIH-02 → 07) : on ne crée les enfants **qu'au besoin**
     (anti-surcharge, même principe que les plans de gestion PM²) ;
   - La **skill** `ap-gestionimpacthumain-01-*` porte le protocole de remplissage.
3. **Articulation avec la méthode du projet** :
   - le projet garde **sa** méthode (PM², Scrum, …) pour le flux ; GIH **s'ajoute en transversal** ;
   - les artefacts GIH **n'ont pas de gate** (pas de PM2-27 associé) : leur discipline = les
     checklists internes des templates (« Statut de remplissage ») ;
   - **PM²** : GIH-03 ↔ PM2-16 (communication) · GIH-02 ↔ PM2-05 (parties prenantes) ·
     GIH-04 ↔ PM2-09 (transition) — voir section 10 ;
   - **PfM²** : le changement de portefeuille (nouveaux chantiers, arbitrages) est aussi un
     changement humain — GIH s'y applique de la même façon [À confirmer : cas d'usage portefeuille
     à valider en mode B].
4. **Coûts** :
   - **Outillage** : zéro licence (kit Markdown + IA optionnelle) ;
   - **Humain** : le vrai coût = le **temps** (analyse, communication, formation, animation du
     réseau) — règle de prudence du domaine : la conduite du changement se budgete **en % du
     projet** (40–100 % selon le type de changement) [À confirmer : chiffre — règle de prudence
     courante, pas une donnée mesurée ici] ;
   - **Compétence** : un change manager dédié n'est pas requis en v1 — le kit **compense** l'absence
     de spécialiste par la méthode + les questions des templates (le kit est un « exosquelette »
     pour qui n'est pas du métier).
5. **Pièges classiques** (domaine, connaissance générale) :
   - sous-estimer l'impact humain (« c'est juste un outil ») ;
   - communiquer **une fois** à l'annonce, puis plus rien (le calendrier GIH-03 avant/pendant/après
     existe pour ça) ;
   - confondre **migration opérationnelle** (PM2-09) et **accompagnement humain** (GIH-04) ;
   - **consolidation absente** : le changement « repart » sans verrouillage (GIH-07 existe pour ça) ;
   - changer **la technique sans changer le social** — résistance classique du domaine
     (HBR 1969 : « what employees resist is usually not technical change but social change »).

## 4. Artefacts & templates

### 4.1 Catalogue (en amont)

Il n'existe **pas de catalogue officiel comparable** du domaine (le CMBoK décrit des domaines de
connaissance, pas un catalogue de templates numérotés) → **le catalogue maison est la référence**
(`referentiel-gestion-impact-humain.md` §3). Architecture : 1 **plan parent** (GIH-01) + 6
**documents enfants**, tous **Transverse / sans gate** :

| Code | Nom | Rôle dans l'architecture |
|---|---|---|
| GIH-01.P | Plan de gestion du changement | **Plan parent** : référence les 6 enfants |
| GIH-02.P | Analyse des parties prenantes du changement | **Qui** est touché (registre, segments, stratégies) |
| GIH-03.P | Plan de communication du changement | **Dire** (messages, audiences, calendrier avant/pendant/après, voie ascendante) |
| GIH-04.P | Plan d'adoption et de formation | **Rendre capable** (écart, parcours, support post-formation) |
| GIH-05.P | Gestion des résistances | **Écouter** (détection, registre, réponses par type, prévention) |
| GIH-06.P | Sponsors et champions (réseau du changement) | **Soutenir** (sponsors, champions, animation du réseau) |
| GIH-07.P | Bénéfices post-changement et consolidation | **Durer** (mesure, verrouillage, capitalisation) |

### 4.2 Statut dans le kit

| Code | ✅ Template `chemin` | Skill `ap-gestionimpacthumain-*` |
|---|---|---|
| GIH-01.P | ✅ [`01 Impact humain/GIH-01.P-plan-de-gestion-du-changement.md`](01%20Impact%20humain/GIH-01.P-plan-de-gestion-du-changement.md) | ✅ [`ap-gestionimpacthumain-01-plan-de-gestion-du-changement`](../../../.opencode/skills/ap-gestionimpacthumain-01-plan-de-gestion-du-changement/SKILL.md) |
| GIH-02.P | ✅ [`01 Impact humain/GIH-02.P-analyse-des-parties-prenantes-du-changement.md`](01%20Impact%20humain/GIH-02.P-analyse-des-parties-prenantes-du-changement.md) | ✅ [`ap-gestionimpacthumain-02-analyse-des-parties-prenantes-du-changement`](../../../.opencode/skills/ap-gestionimpacthumain-02-analyse-des-parties-prenantes-du-changement/SKILL.md) |
| GIH-03.P | ✅ [`01 Impact humain/GIH-03.P-plan-de-communication-du-changement.md`](01%20Impact%20humain/GIH-03.P-plan-de-communication-du-changement.md) | ✅ [`ap-gestionimpacthumain-03-plan-de-communication-du-changement`](../../../.opencode/skills/ap-gestionimpacthumain-03-plan-de-communication-du-changement/SKILL.md) |
| GIH-04.P | ✅ [`01 Impact humain/GIH-04.P-plan-dadoption-et-de-formation.md`](01%20Impact%20humain/GIH-04.P-plan-dadoption-et-de-formation.md) | ✅ [`ap-gestionimpacthumain-04-plan-dadoption-et-de-formation`](../../../.opencode/skills/ap-gestionimpacthumain-04-plan-dadoption-et-de-formation/SKILL.md) |
| GIH-05.P | ✅ [`01 Impact humain/GIH-05.P-gestion-des-resistances.md`](01%20Impact%20humain/GIH-05.P-gestion-des-resistances.md) | ✅ [`ap-gestionimpacthumain-05-gestion-des-resistances`](../../../.opencode/skills/ap-gestionimpacthumain-05-gestion-des-resistances/SKILL.md) |
| GIH-06.P | ✅ [`01 Impact humain/GIH-06.P-sponsors-et-champions.md`](01%20Impact%20humain/GIH-06.P-sponsors-et-champions.md) | ✅ [`ap-gestionimpacthumain-06-sponsors-et-champions`](../../../.opencode/skills/ap-gestionimpacthumain-06-sponsors-et-champions/SKILL.md) |
| GIH-07.P | ✅ [`01 Impact humain/GIH-07.P-benefices-post-changement-et-consolidation.md`](01%20Impact%20humain/GIH-07.P-benefices-post-changement-et-consolidation.md) | ✅ [`ap-gestionimpacthumain-07-benefices-post-changement-et-consolidation`](../../../.opencode/skills/ap-gestionimpacthumain-07-benefices-post-changement-et-consolidation/SKILL.md) |

Skills **générées** par `tools/gen_skills.py` (WP-0050) — jamais éditées à la main.

### 4.3 Écarts

Ce que le kit **n'a pas encore** (à valider en mode B) :
- **Matrice RACI du changement** (qui décide / qui exécute / qui est consulté côté humain)
  `[À confirmer]` ;
- **Indicateurs d'adoption chiffrés** (taux d'usage, NPS, courbe d'adoption — le « S-curve » du
  domaine) `[À confirmer]` ;
- **Matrice d'influence / pouvoir–intérêt** des parties prenantes (pratique courante du domaine,
  en partie dans GIH-02 §2-3 mais pas en template dédié) `[À confirmer]` ;
- **Plan d'adoption managérial** (formation des *managers* comme relais) — aujourd'hui couvert
  dans GIH-04 §3 « parcours par profil » `[À confirmer : faut-il un template dédié ?]`.

## 5. Skills « humaines » nécessaires

Par rôle (connaissance générale — sources : fiches métier FR ci-dessous + domaine) :

- **Change manager / gestionnaire du changement** :
  - **analyse et diagnostic** : analyser l'impact humain d'un changement, cartographier les
    parties prenantes et leurs positions (source : <https://strategiechangement.fr/change-manager/>
    « analyser et diagnostiquer ; communiquer et faire preuve de pédagogie ; animer ») ;
  - **communication et pédagogie** : messages par cible, moments clés, éléments de langage
    (source : <https://elitek.fr/post/role-change-manager-transformation-reussie>) ;
  - **animation de réseau** : recruter, outiller et faire vivre des champions ;
  - **écoute active / gestion du conflit** : traiter la résistance comme information (GIH-05) ;
  - **facilitation** : ateliers d'impact, co-construction des solutions ;
  - **coaching** : aider les managers de ligne à accompagner leurs équipes.
- **Sponsor du changement** :
  - **leadership et légitimité** : porter la vision, modéliser visiblement (comportement d'abord) ;
  - **décision sous contrainte** : arbitrer les résistances majeures, réallouer les ressources ;
  - **communication ascendante/descendante** : tenir le cap auprès de sa propre direction.
- **Champions / ambassadeurs** :
  - **influence informelle** : « qui parle à qui » (cartographie GIH-06 §3) ;
  - **retransmission de terrain** : ramonter les signaux (questions, résistances) vers le plan
    de communication (voie ascendante GIH-03 §4) ;
  - **pair à pair** : démontrer, binomer, rassurer au quotidien.
- **Managers de ligne** :
  - **accueil et maintien** : être le premier point de contact d'adoption de leurs équipes
    `[À confirmer : à détailler]`.
- **Formateur** (interne ou externe) :
  - **ingénierie de formation** : parcours par profil (GIH-04 §3) ;
  - **pédagogie de l'adoption** : former à la *pratique*, pas à l'outil (connaissance générale).

## 6. Outils opensource dédiés

**Constat honnête** : la recherche web confirme la **pauvreté de la niche** — il n'existe
**pas d'outils opensource « dédiés » à la gestion du changement humain** (le marché est dominé par
des plateformes commerciales — Kotwin, Rolebase, Monday/Asana, Freshworks — voir sources web).
Le kit se positionne justement là : **les templates Markdown du kit SONT l'outil**, complétés
par des outils génériques opensource :

| Outil | Usage | Licence | Lien | Note |
|---|---|---|---|---|
| **Le kit lui-même** (templates GIH + skills IA) | Plan de changement, registres, suivi | CC BY-SA 4.0 (contenu) | (ce repo) | L'outil dédié du kit ; aucune licence tierce |
| **Kumu** | Cartographie de réseaux (qui influence qui) | freemium (pas opensource) | <https://www.kumu.io/> | Cité dans le web comme outil de mapping de réseaux — utile pour GIH-06 §3 |
| **LimeSurvey** | Sondages, questionnaires d'adoption, baromètres | GPL v2/v3 (sources divergentes : FAQ « GPL v3 », publiccode.yml « LGPL-2.0-or-later ») | <https://github.com/LimeSurvey/LimeSurvey> | Enquêtes de satisfaction / adoption (GIH-03 §5, GIH-07 §2) — licence à trancher `[À confirmer]` |
| **Moodle** | Parcours de formation (GIH-04) | GPL v3 | <https://moodle.org/> | LMS open source standard ; lisible dans le web (Wikipedia + site officiel) |
| **Logseq** | Gestion des connaissances / FAQ / binômage | AGPL-3.0 | <https://logseq.com/> | Outillage léger « support à l'adoption » (GIH-04 §4) ; note : Anytype = licence *source-available* (non FOSS) → non retenu ; Obsidian = propriétaire (gratuit en perso) |

## 7. Pratiques, métiers, compétences

**Pratiques du domaine** (connaissance générale — sources dans section 8 ; aucune n'est « copiée »
dans le kit, seulement référencée en connaissance générale) :
- **ADKAR** (Prosci, ©) — l'adoption comme **schéma individuel → organisationnel** : Awareness →
  Desire → Knowledge → Ability → Reinforcement ; le changement organisationnel commence quand
  les **individus** changent. Dans le kit : la logique « individu d'abord » traverse GIH-04
  (compétences visées) et GIH-07 (consolidation) — **sans nommer le modèle** (règle marque blanche).
- **8 étapes de Kotter** (© HBS) — créer l'urgence, coaliser, vision, communiquer, autoriser,
  quick wins, consolider, ancrer ; les **quick wins** (GIH-01 §3) et la **consolidation** (GIH-07)
  en sont les héritiers *en connaissance générale*.
- **Lewin — force field analysis** (domaine public) — forces motrices vs forces restrictives ;
  utile pour GIH-02 (analyse) et GIH-05 (résistances). Source : <https://www.6sigma.us/six-sigma-infokus/lewin-force-field-analysis-in-change-management/> (article sixsigma.us, 2024 — URL vérifiée 29/11).
- **Gestion des résistances** — détecter → qualifier → répondre par type (informer / négocier /
  sécuriser / agir) = l'architecture même de GIH-05 (connaissance générale issue de HBR).
- **Réseau de champions** — sponsors + champions + ambassadeurs comme levier d'influence
  (GIH-06) ; pratique documentée par Prosci (« change agent network »).
- **Communication avant/pendant/après** + **voie ascendante** — pratique courante (GIH-03).
- **Mesure des bénéfices + verrouillage** (GIH-07) — pratique du « benefits realization »
  (cf. CBAP / CMBoK).

**Métiers** (FR) :
- **Change manager / chef de projet en conduite du changement** (fiches métier :
  <https://www.cegos.fr/ressources/mag/projet/fiche-metier-change-manager> ·
  <https://www.igensia-school-of-business.fr/metiers/management-entrepreneuriat/chef-de-projet-en-conduite-du-changement>) ;
- **Consultant / expert en conduite du changement** ;
- **Formateur / expert pédagogique** (volet adoption) ;
- **Coach / facilitateur** (accompagnement individuel et collectif) ;
- **Organisateurs de changement** (fonction RH / transformation) `[À confirmer : à détailler]`.

**Compétences clés** (recoupement des sources FR) :
- analyser et diagnostiquer l'impact humain ;
- communiquer avec pédagogie (messages par cible) ;
- animer des ateliers / co-construire ;
- écouter activement, gérer le conflit ;
- influencer sans autorité hiérarchique (champions) ;
- mesurer l'adoption (indicateurs, sondages).

## 8. Sources d'informations et sites de référence

| Source | URL | Valeur pour le kit |
|---|---|---|
| **Prosci** | <https://prosci.com/methodology-overview> | Le référentiel de marché dominant (PCT + ADKAR + 3-Phase) ; **source de comparaison** pour la cohérence des 7 templates — **jamais copié** (slot [`../../prosci/`](../../prosci/)) |
| **Change Management Institute (CMBoK)** | <https://change-management-institute.com/cmbok> | Le référentiel **indépendant** de la profession (2ᵉ éd. *The Effective Change Manager*) ; check des « domaines de connaissance » manqués par le kit |
| **APMG International** | <https://apmg-international.com/fr/product/gestion-du-changement> | Certification basée sur le CMBoK ; **version FR** (syllabus FR = vocabulaire FR du domaine) ; « gestionnaire du changement » = fiche rôle FR |
| **ACMP** | <https://acmpglobal.org/page/ccmp> | Certification CCMP™ (lancée 2014, 1 000+ diplômés) — référence professionnelle US |
| **Kotter / HBS** | <https://kotterinc.com/methodology/8-steps> · <https://hbr.org/1995/03/leading-change-why-transformation-efforts-fail-2> | L'origine du modèle 8 étapes ; la ligne éditoriale « transformation » |
| **Harvard Business Review (résistance)** | <https://hbr.org/1969/01/how-to-deal-with-resistance-to-change> · <https://hbr.org/2012/09/ten-reasons-people-resist-chang.> · <https://hbr.org/2009/04/how-to-counter-resistance-to-c.html> | La résistance comme information — la ligne de GIH-05 |
| **IIBA (CBAP)** | <https://iiba.org/certification/iiba-certifications/cbap> | Certification *business analysis* qui inclut le **benefits management** — lien avec GIH-07 |
| **Guides FR (conduite du changement)** | <https://blog-gestion-de-projet.com/pourquoi-conduire-le-changement/> · <https://www.cegos.fr/ressources/mag/projet/fiche-metier-change-manager> · <https://strategiechangement.fr/change-manager/> | Vocabulaire FR + fiches métier ; pas de référentiel FR officiel comparable au CMBoK |
| **Lewin (force field)** | <https://www.6sigma.us/six-sigma-infokus/lewin-force-field-analysis-in-change-management/> | Domaine public — la seule « pratique » du domaine librement réutilisable dans le kit (source : article sixsigma.us, 2024) |

> **Note licence** : toutes ces sources sont **citées** (nom + lien) ; **aucun texte n'est
> copié** dans le kit (règle marque blanche). Seul le contenu du kit est sous CC BY-SA 4.0.

## 9. Skills & MCP « utiles »

### 9.1 Skills du kit (existantes)

Les 7 skills générées (1 par document, WP-0050 — `tools/gen_skills.py`) :

- `ap-gestionimpacthumain-01-plan-de-gestion-du-changement`
- `ap-gestionimpacthumain-02-analyse-des-parties-prenantes-du-changement`
- `ap-gestionimpacthumain-03-plan-de-communication-du-changement`
- `ap-gestionimpacthumain-04-plan-dadoption-et-de-formation`
- `ap-gestionimpacthumain-05-gestion-des-resistances`
- `ap-gestionimpacthumain-06-sponsors-et-champions`
- `ap-gestionimpacthumain-07-benefices-post-changement-et-consolidation`

Chaque skill = le protocole de remplissage de son template (modes A/B/C, discipline
`[À confirmer]` + source, frontmatter, journal des échanges) — protocole commun :
`AGENT-projet.md` §3.

### 9.2 Candidates

- **1 skill « déclencheur » GIH** : décider **QUAND** activer GIH dans un projet — ex.
  « le plan de travail PM2-06 est rempli et contient des chantiers touchant des pratiques /
  outillage / rôles → proposer de créer GIH-01 » `[À confirmer : critères de déclenchement à
  trancher en mode B]`.
- **1 skill « audit de convergence GIH ↔ PM² »** : vérifier la cohérence GIH-02 ↔ PM2-05 et
  GIH-03 ↔ PM2-16 (qui porte quoi ?) `[À confirmer]`.
- **1 skill « baromètre d'adoption »** : questionner les indicateurs GIH-07 à intervalle régulier
  (rituel de suivi) `[À confirmer]`.

### 9.3 MCP « utiles »

État dans le kit : **idée** (pas de serveur MCP actif pour GIH). Côtés à considérer :
- **MCP de communication** (Teams / Slack) — diffuser les messages GIH-03, créer le canal
  « questions » (voie ascendante GIH-03 §4) `[À confirmer]` ;
- **MCP de sondage** (ou LimeSurvey via API) — baromètres d'adoption (GIH-03 §5, GIH-07 §2)
  `[À confirmer]` ;
- **MCP de LMS** (Moodle) — synchroniser les parcours de formation (GIH-04 §3) `[À confirmer]` ;
- **MCP de calendrier** (Google/Outlook) — programmer les rituels du réseau (GIH-06 §4)
  `[À confirmer]`.

## 10. Liens, redondances, contradictions avec les autres méthodes

**Position transverse** : GIH n'est **pas une méthode de flux** (pas de phases, pas de gates) —
c'est une **couche** qui s'ajoute à n'importe quelle méthode. Le vocabulaire est **audité**
(décision 27/11 : « en collision, le kit cède, la méthode garde son nom ») : les termes GIH
(champion, sponsor du changement, adhérence) n'entrent pas dans le vocabulaire neutre du kit.

| Méthode du kit | Articulation / redondance | Statut |
|---|---|---|
| **PM2** | **Redondance partielle** : PM2-16 (communication) ↔ GIH-03 · PM2-05 (parties prenantes) ↔ GIH-02 · **PM2-09 (transition = migration opérationnelle) ≠ GIH-04 (adoption = humain)** — la frontière est explicite dans le référentiel §1. **Ouvert : qui porte quoi ?** — proposition : PM2-16 = la communication *du projet* (calendrier, audiences projet) ; GIH-03 = la communication *du changement* (messages d'adoption, voie ascendante) — les deux coexistent, GIH-03 **référence** PM2-16 quand il existe `[À confirmer : trancher]` |
| **PfM2** | Le **changement de portefeuille** (nouveau chantier, arbitrage de budget, restructuration) est aussi un changement humain → GIH s'applique au chantier portefeuille comme à un projet `[À confirmer : cas d'usage à valider en mode B]` |
| **Doc** | **Complémentarité** : DOC-COMPS.P (compétences utiles à l'utilisation) = le *livrable doc* qui **réutilise** le registre GIH-04 §1 (compétences visées) et §3 (parcours) — DOC = livrable produit, GIH-04 = plan projet : même matière, deux audiances `[À confirmer : trancher qui alimente qui]` |
| **prosci** | **Contrepartie propriétaire** : [`../../prosci/`](../../prosci/) = le slot licence (contenu local-only, jamais poussé) ; GIH = le même domaine **en marque blanche** ; les deux coexistent **volontairement** (règle du référentiel §2) — pas de contradiction : GIH cite, prosci *utilise* |
| **ITIL4** | ITIL4 (méthode portefeuille, marque blanche) : le changement de **pratiques ITIL** est un changement humain → GIH s'applique ; pas de template de recouvrement identifié `[À confirmer]` |
| **Scrum / SAFe / PRINCE2 / PMP / PMFLEX / Lean / Lean6Sigma / PgM2** | Places réservées dans le kit (WP-0068) — pas de dossier encore ; l'articulation GIH ↔ chacune = « couche transversale » (à compléter quand les dossiers existeront) |

**Aucune contradiction identifi�