---
methode: "Doc"
doc: "dossier"
lang: "fr"
statut: en cours
date_maj: "2026-11-29"
source: "session du 29/11/2026 — dossier de méthode (WP-0068) : synthèse du kit + recherche web"
---

# Dossier de méthode — Doc (doc du produit par audience)

> **Ce que c'est** : « Doc » est une méthode **maison** du kit : la **doc du PRODUIT est un
> livrable**, qui vit avec le produit et est séparée **par audience** — 1 public = 1 document
> (utilisateur, admin, intégrateur, décideur, développeur, formateur…). C'est à distinguer de
> la **doc du projet** (PV, plans de phase, suivi — artefacts du projet, couverts par PM² et
> autres méthodes). La pièce maîtresse est **DOC-DOCHS (doc des docs) = la home** : le
> catalogue du jeu de docs du produit, point d'entrée du lecteur et boussole de l'auteur.
> **Statut dans le kit** : implémentée — 11 templates `DOC-*.P` (`01 Livrables/`) + 11 skills
> `ap-doc-*` (générées par `tools/gen_skills.py`, WP-0050) ; le kit **s'applique à lui-même** :
> ses `docs/` (README, guide, prise-en-main, comment-commencer, espace-perso, du-résilient…)
> sont précisément un jeu de livrables par audience (WP-0056 = produire ces docs AVEC les
> skills, a-faire). Référentiel : [referentiel-doc.md](referentiel-doc.md) (décisions 22/11).

## 1. Guides officiels (FR/EN/autres)

« Doc » n'a **pas de guide officiel** (méthode maison, pas de comité normatif). La section
liste les **références du domaine de la documentation technique/produit** qui inspirent le
contenu du référentiel et des templates — le contenu du kit reste CC BY-SA 4.0 (licence
contenu du repo, [README.fr.md §Licence](../../../README.fr.md)).

| Ressource | Langue | Type | Lien | Licence | Note |
|---|---|---|---|---|---|
| **Diátaxis** (Daniele Procida) | EN | Framework de structuration de la doc | <https://diataxis.fr> | CC BY-SA 4.0 | 4 modes : **tutoriels / how-to / référence / explication** — la distinction « study vs work » du lecteur. Inspiration directe du principe « 1 doc = 1 besoin du lecteur » (ici : 1 doc = 1 audience) |
| **Write the Docs — Software documentation guide** | EN | Guide communautaire (best practices) | <https://www.writethedocs.org/guide/> | [À confirmer] | Sagesse collective de la communauté WTD ; page phare : *Docs as code* ; livre compagnon : *Docs Like Code* (Anne Gentle) |
| **Google developer documentation style guide** | EN | Guide de style rédaction technique | <https://developers.google.com/style/> | CC BY 4.0 (contenu) | Recommande aussi : « **ne pas écrire son propre style guide** » — adopter un existant (Google/Microsoft) + feuille d'usage pour le vocabulaire métier |
| **Microsoft Writing Style Guide** | EN | Guide de style rédaction technique | <https://learn.microsoft.com/en-us/style-guide/> · dépôt <https://github.com/MicrosoftDocs/microsoft-style-guide> (archivé) | CC BY 4.0 (dépôt GitHub) | Remplace le *Microsoft Manual of Style* ; principes : voix/ton, bias-free, global ; référence technique citée par le guide Google |
| **IBM developer style guide** | EN | Guide de style rédaction technique | <https://www.ibm.com/style> | [À confirmer] | Mentionné comme 3ᵉ grand guide libre (avec Google/Microsoft) — à sourcer proprement |
| **Google styleguide (repo, inclut un Markdown Style Guide)** | EN | Conventions de fichiers/notation | <https://github.com/google/styleguide> | CC BY 3.0 (contenu) | Utile pour la **forme** des Markdown du jeu de docs (frontmatter, titres, tables) |
| **docToolchain** (Write the Docs) | EN | Toolchain open « docs as code » de référence | <https://github.com/writethedocs/docToolchain> | [À confirmer] | Démonstration complète du workflow docs-as-code (issue tracker, Git, review, tests) |

## 2. Récap des rôles

La particularité de la méthode Doc : les « rôles » sont des **audiences-lecteurs**, pas des
rôles de gouvernance. Deux camps :

**Les lecteurs (audiences — champ `audience:` du frontmatter de chaque template)** :

| Audience (du kit) | Qui | Doc(s) qui lui sont dédiées |
|---|---|---|
| Développeur / mainteneur du produit | équipe technique interne | DOC-TECHN.P |
| Utilisateur (usage courant) | public principal | DOC-EMPLO.P · DOC-PRISE.P |
| Nouveau utilisateur (premiers jours) | arrivant | DOC-PRISE.P |
| Utilisateur avancé / spécialiste | expert | DOC-SPECI.P |
| Administrateur / équipe d'exploitation | ops | DOC-INSTA.P |
| Intégrateur / auteur d'outil connexe | 3ᵉ qui branche le produit | DOC-INTEG.P |
| Futur utilisateur (prérequis) + formateur | avant achat / déploiement | DOC-COMPS.P |
| Décideur / utilisateur en cours de choix | acheteur, comité | DOC-COMPA.P |
| Tous les publics | contributeurs, utilisateurs, décideurs | DOC-PHILO.P |
| **Un rôle R du produit** (paramétrable : `bm`, `cp`, `sponsor`…) | porteur du rôle | DOC-ROLES.P (1 copie par rôle) |
| Auteurs de la doc + toute personne qui cherche une doc | équipe doc, lecteur perdu | DOC-DOCHS.P (la home) |

**Les rédacteurs (production)** :
- le **porteur du produit** (qui connaît le « pourquoi » et le « quoi » — valide le contenu) ;
- **l'IA en assistant** (modes A/B/C du kit : entretien, écoute passive, `[À confirmer]` +
  source) — la redondance entre docs est acceptée **parce que l'IA assiste l'auteur** : elle
  coûte peu, et chaque doc reste **autonome** pour son lecteur.
- Décision 29/11 (kit) : l'agent *assistant* gère le chantier ; la **réalisation du livrable**
  (ici, la doc elle-même) est faite par **un agent distinct ou par l'humain** — les 11 skills
  `ap-doc-*` servent les deux cas.

**Lien décision 27/11 (les rôles = 2 types)** : le **vocabulaire des casquettes de
gouvernance** d'un chantier est fourni par **1 `roles.md` par méthode** (`methode/<M>/<lang>/`)
— **rôle template** (défaut de la méthode, RACI des livrables) vs **rôle effectif** (par
chantier, via délégation). Pour Doc, `roles.md` porterait les casquettes *d'auteurs* (qui
écrit / qui valide — §4.4 du DOC-DOCHS) `[À confirmer — `roles.md` Doc n'existe pas encore ;
WP-0034 : « reste : nom roles.md + marquage »]`.

> ⚠️ **Nuance clé — DOC-ROLES.P ≠ `roles.md` de méthode** :
> - **DOC-ROLES.P** = un **document du PRODUIT** destiné à un rôle R *du produit* (ex. la doc
>   du « bm » pour l'utiliser) — livrable, audience-lecteur, vit dans le **git du produit** ;
> - **`roles.md` de méthode** = le **vocabulaire des casquettes de GOUVERNANCE** du chantier
>   (sponsor/BM/CP/MOE — qui décide quoi *sur* le projet) — outillage, vit dans le **bundle**.
> Même mot « rôle », deux mondes : l'un **sert** un rôle, l'autre **nomme** des rôles. La
> collision de nom est assumée et documentée ici ; le préfixe `DOC-` (livrable produit) vs
> le nom de fichier bas (outillage méthode) est le filet.

## 3. Guide de mise en place

Appliquer la méthode Doc à un produit :

1. **Censier les audiences** : qui lit quoi — utilisateur courant, nouveau, avancé, admin,
   intégrateur, décideur, formateur, rôle R… (chaque audience = 1 champ `audience:`).
2. **Créer d'abord la DOC-DOCHS (la home)** : le catalogue (type × audience × statut ×
   fichier), la règle de séparation (« une info va au public qui la lit **en premier** »), la
   politique de redondance (ce qui peut se répéter — pointeurs courts, résumés — vs les
   sources de vérité uniques), la rédaction/maintenance (qui écrit / valide, déclencheurs de
   mise à jour), le point d'entrée lecteur (« je suis X, je veux Y → je lis Z »).
3. **1 doc par audience**, dans l'ordre où le produit en a besoin — **pas d'ordre imposé**
   (décision 22/11 : codes abrégés 5 lettres **sans numéro**, « il n'y a pas d'ordre pour la
   doc »).
4. **DOC-ROLES** : **une copie par rôle** du produit (`DOC-ROLES.P-doc-pour-<role>.md`,
   frontmatter `role:`) — pas de démultiplication de templates dans le bundle.
5. **Où ça vit** (décision 22/11) : dans le **git du PRODUIT** (le repo du produit) —
   **≠ git du projet** (quand on développe le produit). Le projet **référence** les docs et
   les suit comme **livrables** (ex. PM2-08 acceptation, `[À confirmer]`), sans les héberger.
6. **Redondance acceptée côté auteur, autonomie côté lecteur** : une info peut se répéter
   entre docs (sous forme courte) ; chaque doc doit se suffire à elle-même pour son public.
7. **Maintenance** : la home (DOC-DOCHS) couvre **100 %** des docs existantes **et** prévues ;
   le point d'entrée du produit (README) **renvoie vers elle** (case du statut de DOC-DOCHS).
8. **Le kit s'applique à lui-même** : `docs/` + `README.fr.md` du repo = le jeu de docs du
   produit « assistant » (README = prise en main, `guide.md` = mode d'emploi,
   `comment-commencer.md` = parcours machine neuve, `espace-perso.md` = doc pour un rôle R
   « contributeur »…) — WP-0056 formalisera ce jeu AVEC les skills.

## 4. Artefacts & templates

### 4.1 Catalogue (en amont)

La référence du domaine (Diátaxis) ne propose **pas de catalogue comparable** : elle donne
une **typologie des modes** (tutoriel/how-to/référence/explication) mais aucun inventaire de
documents. Le **catalogue maison est donc la référence** — 11 types `DOC-<ABR5>.P`, tous
**Transverse** (sans gate direct), 11 templates dans `01 Livrables/` :

| Code | Doc | Audience (frontmatter) | Un trait de ce que le template porte |
|---|---|---|---|
| DOC-DOCHS.P | **Doc des docs — la home** (catalogue du jeu de docs) | auteurs + chercheur de doc | le méta : catalogue, séparation, redondance, parcours lecteur |
| DOC-TECHN.P | Doc technique | développeurs / mainteneurs | architecture, mécanismes internes, points d'extension, dépannage |
| DOC-EMPLO.P | Mode d'emploi | utilisateurs (usage courant) | les tâches récurrentes, références par tâche, pièges, limites |
| DOC-INSTA.P | Installation & maintenance | admins / exploitation | prérequis → installation → exploitation → fin de vie |
| DOC-ROLES.P | Doc pour un rôle R (générique, paramétrée) | un rôle R du produit | mission, périmètre, parcours, interactions, FAQ du rôle (1 copie/rôle) |
| DOC-PRISE.P | Prise en main | nouveaux utilisateurs | zéro → premier résultat, 3 quick wins, support |
| DOC-SPECI.P | Spécialisations | utilisateurs avancés | usages avancés par domaine, personnalisation, cas limites |
| DOC-COMPS.P | Compétences utiles à l'utilisation | futurs utilisateurs + formateurs | grille compétences (utiles ≠ bloquantes), ce que le produit compense, auto-test |
| DOC-PHILO.P | Philosophie & valeurs | tous les publics | le pourquoi, valeurs/principes, **anti-objectifs** explicites |
| DOC-INTEG.P | Intégration | intégrateurs / auteurs d'outils connexes | API/hooks/formats exposés, flux in/out, test d'intégration minimal |
| DOC-COMPA.P | Comparaison avec la concurrence | décideurs / en cours de choix | comparatif **sur des faits** (source + date), limites honnêtement dites |

### 4.2 Statut dans le kit

| Code | ✅ Template | ✅ Skill (`ap-doc-*`) |
|---|---|---|
| DOC-DOCHS.P | [`01 Livrables/DOC-DOCHS.P-doc-des-docs.md`](01%20Livrables/DOC-DOCHS.P-doc-des-docs.md) | [`ap-doc-doc-des-docs`](../../../.opencode/skills/ap-doc-doc-des-docs/SKILL.md) |
| DOC-TECHN.P | [`01 Livrables/DOC-TECHN.P-technique.md`](01%20Livrables/DOC-TECHN.P-technique.md) | [`ap-doc-technique`](../../../.opencode/skills/ap-doc-technique/SKILL.md) |
| DOC-EMPLO.P | [`01 Livrables/DOC-EMPLO.P-mode-demploi.md`](01%20Livrables/DOC-EMPLO.P-mode-demploi.md) | [`ap-doc-mode-demploi`](../../../.opencode/skills/ap-doc-mode-demploi/SKILL.md) |
| DOC-INSTA.P | [`01 Livrables/DOC-INSTA.P-installation-maintenance.md`](01%20Livrables/DOC-INSTA.P-installation-maintenance.md) | [`ap-doc-installation-maintenance`](../../../.opencode/skills/ap-doc-installation-maintenance/SKILL.md) |
| DOC-ROLES.P | [`01 Livrables/DOC-ROLES.P-role.md`](01%20Livrables/DOC-ROLES.P-role.md) | [`ap-doc-role`](../../../.opencode/skills/ap-doc-role/SKILL.md) |
| DOC-PRISE.P | [`01 Livrables/DOC-PRISE.P-prise-en-main.md`](01%20Livrables/DOC-PRISE.P-prise-en-main.md) | [`ap-doc-prise-en-main`](../../../.opencode/skills/ap-doc-prise-en-main/SKILL.md) |
| DOC-SPECI.P | [`01 Livrables/DOC-SPECI.P-specialisations.md`](01%20Livrables/DOC-SPECI.P-specialisations.md) | [`ap-doc-specialisations`](../../../.opencode/skills/ap-doc-specialisations/SKILL.md) |
| DOC-COMPS.P | [`01 Livrables/DOC-COMPS.P-competences-utilites.md`](01%20Livrables/DOC-COMPS.P-competences-utilites.md) | [`ap-doc-competences-utilites`](../../../.opencode/skills/ap-doc-competences-utilites/SKILL.md) |
| DOC-PHILO.P | [`01 Livrables/DOC-PHILO.P-philosophie-valeurs.md`](01%20Livrables/DOC-PHILO.P-philosophie-valeurs.md) | [`ap-doc-philosophie-valeurs`](../../../.opencode/skills/ap-doc-philosophie-valeurs/SKILL.md) |
| DOC-INTEG.P | [`01 Livrables/DOC-INTEG.P-integration.md`](01%20Livrables/DOC-INTEG.P-integration.md) | [`ap-doc-integration`](../../../.opencode/skills/ap-doc-integration/SKILL.md) |
| DOC-COMPA.P | [`01 Livrables/DOC-COMPA.P-comparaison-concurrence.md`](01%20Livrables/DOC-COMPA.P-comparaison-concurrence.md) | [`ap-doc-comparaison-concurrence`](../../../.opencode/skills/ap-doc-comparaison-concurrence/SKILL.md) |

Générateur : `tools/gen_skills.py` (WP-0050) — les skills sont **pointées** depuis les
projets, jamais copiées. Source unique du catalogue :
[referentiel-doc.md](referentiel-doc.md) §2.

### 4.3 Écarts (ce que la référence du domaine voit que le catalogue n'a pas)

- **L'axe Diátaxis manque** : le kit sépare par **audience** (qui lit) ; Diátaxis sépare par
  **état du lecteur** (qui étudie vs qui travaille — tutoriel ≠ how-to, même public). Une
  même audience (ex. l'utilisateur courant) a potentiellement besoin des 4 modes ;
  DOC-EMPLO.P (how-to) et DOC-PRISE.P (tutoriel) en couvrent deux — **la référence/explication
  pour l'utilisateur** (le « pourquoi » de la mécanique, au-delà de DOC-PHILO) n'a pas de slot
  dédié `[À confirmer]`.
- **Changelog / notes de version** : aucun template (la doc vit versionnée avec le produit,
  mais l'objet « ce qui a changé dans cette version » est absent) `[À confirmer]`.
- **Référence API générée** (OpenAPI/Swagger/TypeDoc) : DOC-INTEG.P décrit les contrats, mais
  l'artefact **généré** depuis le code n'est pas couvert `[À confirmer]`.
- **Multilingue** : templates FR (langue de contribution du kit) ; aucune convention i18n du
  jeu de docs `[À confirmer]`.
- **Fréquence/actualité** : aucun champ `révisé_à` systématique au-delà de `date_maj` — la
  DOC-COMPA.P impose source+date **par fait**, le reste non `[À confirmer]`.

## 5. Skills « humaines » nécessaires

Ce qu'il faut savoir faire **avant** que l'IA ne remplace rien (source : [WTD guide](https://www.writethedocs.org/guide/) + pratique des guides de style) :

- **Technical writing** — structurer une doc par besoin du lecteur, voix/ton, exemples vérifiables (le cœur du métier, WTD).
- **Architecture de l'information** — censir les audiences, décider « où va une info » (le §2 du DOC-DOCHS), éviter les silos et les orphelins.
- **Édition / relecture** — cohérence terminologique, style guide adopté (Google/Microsoft), zéro donnée non validée (le `[À confirmer]` du kit est l'équivalent doc du tag draft).
- **Vulgarisation par audience** — le même fait, 4 niveaux (décideur / admin / utilisateur / dev) — c'est précisément ce que la redondance acceptée permet.
- **Recherche utilisateur / support** — les retours utilisateurs déclenchent les mises à jour (DOC-DOCHS §4.4) ; les FAQ de rôles (DOC-ROLES §6) naissent des questions récurrentes.
- **DocOps** — automatiser le build/deploy, mesurer la fraîcheur (section 7) `[À confirmer — terme « DocOps » non sourcé ici]`.

## 6. Outils opensource dédiés

> La section la plus riche du domaine. Le kit lui-même **n'utilise aucun** : il publie la doc
> en Markdown (dans le git du produit) — les outils ci-dessous sont des **candidats de
> rendu/diffusion** hors périmètre actuel. Fait web : licences vérifiées le 29/11/2026.

| Outil | Usage | Licence | Lien | Note |
|---|---|---|---|---|
| **Docusaurus** | Site de docs versionné, i18n, MDX/React | MIT (contenu doc CC BY 4.0) | <https://docusaurus.io> · <https://github.com/facebook/docusaurus> | Le standard « product docs » (Meta) ; versioning + traduction intégrés ; demande la stack Node/React |
| **MkDocs** | Site de docs Markdown, 1 config YAML | BSD-2 (2014, Tom Christie) | <https://www.mkdocs.org> | ⚠️ Fait 2026 : le repo **1.x est fermé** aux contributions extérieures (oct. 2026) ; **2.0 en pré-release** (rewrite, incompatible Material) — à surveiller avant adoption |
| **Material for MkDocs** | Thème MkDocs (recherche hors-ligne, responsive) | MIT | <https://squidfunk.github.io/mkdocs-material/> | ⚠️ **End of life annoncé le 05/05/2027** — successeur : **Zensical** (open source, MIT, compatible MkDocs 1.x) — le choix à peser si on part sur cette pile |
| **Antora** | Site de docs **multi-repos**, versions par branches git | MPL-2.0 | <https://antora.org> · <https://gitlab.com/antora/antora> | AsciiDoc (pas Markdown) ; orchestration par playbook ; fort pour produits à plusieurs composants/versions — **idéal si les docs du produit se dispersent en repos** (cas de l'Antora) |
| **Sphinx** | Docs techniques structurées (reST/MyST), cross-références, autodoc | BSD-2-Clause | <https://www.sphinx-doc.org> | L'outil historique Python (2008) ; Intersphinx entre projets ; thème Furo/PyData ; base de beaucoup de « Read the Docs » |
| **Starlight** | Site de docs sur Astro (search Pagefind, i18n, peu de JS) | MIT | <https://starlight.astro.build> | Né en 2023 ; léger, statique, frontmatter validé par schéma TypeScript |
| **Hugo** | SSG Go ultra-rapide (docs, mais aussi blogs) | Apache-2.0 | <https://gohugo.io> | Kubernetes/Cloudflare/Sentry ; courbe Go-templates ; pas fait « docs-only » |
| **Doxygen** | Référence API **générée depuis les commentaires du code** | GPL-2.0 | <https://www.doxygen.nl> | Complément DOC-TECHN/DOC-INTEG pour du code (C/C++/Java/Python…) ; pas une doc produit |
| **Obsidian + Local REST API** | « Le coffre » Markdown du kit ; plugin API REST **+ serveur MCP** sur le vault | Obsidian propriétaire (gratuit perso) ; plugin MIT | <https://obsidian.md> · <https://github.com/coddingtonbear/obsidian-local-rest-api> | Le kit prend **Obsidian comme coffre par défaut** (guide §2.1) — le plugin (maintenant « Local REST API with MCP ») donne un accès machine au vault ; le kit le cite en **idée** non implémentée ([guide.md §5.2](../../../docs/guide.md)) |
| **Vale** | Linter style/grammaire (style guides Microsoft/Google intégrables) | MIT `[À confirmer]` | <https://errata-ai.com/vale/> | « Le style guide devient exécutable » — vérifie la doc comme on teste du code |
| **docToolchain** | Toolchain de démonstration docs-as-code | [À confirmer] | <https://github.com/writethedocs/docToolchain> | Reference workflow WTD : issues, Git, review, CI |
| **Read the Docs** (plateforme) | Hébergement/build auto des docs depuis Git (Sphinx, MkDocs, Docusaurus, VitePress) | Open source (licence du code `[À confirmer]`) | <https://about.readthedocs.com> · <https://docs.readthedocs.com> | Gratuit pour l'open source ; **notable 2026 : intégration IA/agents** (`llms.txt`, négociation Markdown pour agents, agent skills) — la doc devient « agent-ready » |

## 7. Pratiques, métiers, compétences

**Pratiques** :
- **Docs as code** — écrire la doc avec les outils du code : issue tracker, Git, plain text
  (Markdown), code review, tests automatisés ([WTD guide](https://www.writethedocs.org/guide/docs-as-code/)) ; bénéfices : intégration équipe dev, doc bloquante sur les merges. Le kit l'applique à 100 % (1 fichier Markdown = 1 objet métier, git du produit, review par `[À confirmer]`).
- **1 audience = 1 doc** (le cœur du kit) + **les 4 besoins du lecteur** (Diátaxis : étude vs travail) — les deux axes sont **orthogonaux** ; le kit privilégie l'audience, Diátaxis l'état du lecteur (voir §4.3).
- **Doc des docs / home** — un catalogue de catalogue (DOC-DOCHS) : le pattern « index » est
  la pratique standard (le README d'un repo en est la forme minimale ; DOC-DOCHS en est la
  forme **méthodique** : règle de séparation + politique de redondance + maintenance).
- **Redondance acceptée côté auteur, autonomie côté lecteur** — décision 22/11 du kit ;
  dans le domaine, c'est la « **responsive content** » / réutilisation sous contrôle (chaque
  répétition doit avoir sa source de vérité unique — §3 du DOC-DOCHS).
- **Versionnement avec le produit** — les docs vivent dans le **git du produit** (décision
  22/11) : 1 commit = 1 produit+doc cohérent ; Antora/RTD font du branch = version de doc.
- **Style guide adopté, pas inventé** — le guide Google le dit explicitement : adopter
  Google/Microsoft + une feuille d'usage pour le vocabulaire propre au produit.
- **Docs agent-ready** (tendance 2026) — servir la doc sous forme Markdown/`llms.txt` aux
  agents IA (Read the Docs) ; le kit y est **natif** (tout est Markdown lisible par un agent
  — le « marteau » interchangeable).

**Métiers / compétences** :
- **Technical writer / documenter** — le métier central (WTD : « documentarian »).
- **Documentation lead / DocOps** — la politique du jeu de docs, la qualité, l'outillage (le
  rôle qui ferait vivre un DOC-DOCHS dans une équipe).
- **Developer advocate / devrel** — quand l'audience = les développeurs tiers (DOC-INTEG,
  DOC-COMPA côté écosystème).
- **Éditeur / relecteur** — la dernière passe de cohérence (transversaux à toutes les
  audiences).
- Compétences : voir §5.

## 8. Sources d'informations et sites de référence

| Source | Lien | Valeur |
|---|---|---|
| **Diátaxis** | <https://diataxis.fr> | Le framework de structuration ; « tutorials vs how-to » = la page la plus citée du domaine ; communauté : canal `#diataxis` du Slack WTD |
| **Write the Docs** | <https://www.writethedocs.org> | LA communauté (conferences mondiaux, Slack 27 000+ membres, newsletter, **hiring guide**, salary survey) ; le [guide](https://www.writethedocs.org/guide/) = la référence best-practices |
| **Read the Docs** | <https://about.readthedocs.com> · <https://docs.readthedocs.com> | La plateforme d'hébergement de référence (Sphinx/MkDocs/Docusaurus) ; depuis 2010 ; doc plateforme elle-même exemplaire |
| **Google developer documentation style guide** | <https://developers.google.com/style/> | Le style « clear and consistent » (CC BY 4.0) ; [resources tech writing](https://developers.google.com/tech-writing/resources) = bibliographie |
| **Microsoft Writing Style Guide** | <https://learn.microsoft.com/en-us/style-guide/> · dépôt <https://github.com/MicrosoftDocs/microsoft-style-guide> (CC BY 4.0, archivé) | L'autre grande référence voix/ton + glossaires techniques |
| **IBM style guide** | <https://www.ibm.com/style> `[À confirmer]` | 3ᵉ guide libre majeur à citer |
| **Antora docs** | <https://docs.antora.org> | Exemple de docs multi-composants versionnées ; la méthode playbook |
| **docToolchain** | <https://github.com/writethedocs/docToolchain> | Le workflow docs-as-code de bout en bout en open source |
| **InfoQ** | <https://www.infoq.com>`[À confirmer]` | Articles réguliers sur les pratiques de documentation produit/plateforme |

## 9. Skills & MCP « utiles »

### 9.1 Skills du kit (existantes) — les 11 `ap-doc-*`

Générées par `tools/gen_skills.py` (WP-0050) — 1 skill = 1 document, protocol de remplissage
(modes A/B/C, `[À confirmer]` + source, frontmatter à chaque remplissage) :

`ap-doc-doc-des-docs` · `ap-doc-technique` · `ap-doc-mode-demploi` ·
`ap-doc-installation-maintenance` · `ap-doc-role` · `ap-doc-prise-en-main` ·
`ap-doc-specialisations` · `ap-doc-competences-utilites` · `ap-doc-philosophie-valeurs` ·
`ap-doc-integration` · `ap-doc-comparaison-concurrence` — chacune dans
[`../../../.opencode/skills/`](../../../.opencode/skills/).

### 9.2 Candidates

- **Skill « plan de doc »** — pour un produit neuf : censé les audiences → **propose le jeu
  de docs** (quels DOC-*.P, dans quel ordre) + pré-remplit la DOC-DOCHS `[À confirmer]`.
- **Skill « audit de doc »** — vérifie DOC-DOCHS = 100 % des docs existantes + les liens
  README → home + les `[À confirmer]` ouverts par doc `[À confirmer]`.
- **Skill « release notes / changelog »** — si le slot manque (§4.3) `[À confirmer]`.
- **Skill « style check »** — fait tourner Vale avec le style guide adopté sur le jeu de docs `[À confirmer]`.
- **Skill « conversion audience »** — reprend une doc pour en dériver la version d'une autre
  audience (le « même fait, 4 niveaux » du §5) `[À confirmer]`.

### 9.3 MCP « utiles »

- **Obsidian Local REST API** — le plugin est **devenu « Local REST API with MCP »** : un
  serveur MCP sur le vault (lecture/écriture des notes). **État dans le kit : idée**
  ([guide.md §3.3/§5.2](../../../docs/guide.md) « API Obsidian Local REST ») — pertinent
  surtout si le jeu de docs d'un produit vit dans un vault Obsidian.
- **Déploiement de docs (GitHub Pages / Read the Docs / Antora build)** — CI qui rend le
  jeu de docs en site ; **état dans le kit : idée** (le kit ne génère aucun site — il publie
  du Markdown ; la diffusion est du produit, pas du kit).
- **Forge (GitHub/GitLab)** — le MCP de la forge (règle forge WP-0038) pour suivre les docs
  **comme livrables** (issues/PR sur les docs du produit) ; github MCP déjà global.

## 10. Liens, redondances, contradictions avec les autres méthodes

- **Doc ≠ PM2 — la doc du PRODUIT vs la doc du PROJET** : les `DOC-*.P` sont des **livrables
  du produit** (vivent dans le **git du produit**, décision 22/11) ; les `PM2-*.I/P/E/C` sont
  des **artefacts du projet** (vivent dans la **data du projet**). Le projet **suit** les docs
  comme livrables : le **PM2-08 (plan d'acceptation des livrables)** est le point d'accrochage
  naturel `[À confirmer]`. La redondance est **volontaire** : le projet peut documenter le
  produit (PM2-02 cas d'usage « pourquoi ») sans écrire la doc produit (DOC-PHILO « pourquoi
  le produit existe »).
- **DOC-ROLES.P vs `roles.md` de méthode** — la nuance la plus piégeuse du kit : DOC-ROLES =
  **doc livrable** pour un rôle R **du produit** (audience-lecteur) ; `roles.md` =
  **vocabulaire des casquettes de gouvernance** du chantier (décision 27/11, 1 par méthode).
  Détail §2. `roles.md` **Doc** : à créer `[À confirmer — WP-0034]`.
- **DOC-DOCHS (home du jeu de docs) vs `README.fr.md` (home du repo)** : deux « homes »,
  deux niveaux — le README est la porte d'entrée du **produit** ; DOC-DOCHS le catalogue du
  **jeu de docs**. La case du template DOC-DOCHS l'exige déjà : « Le point d'entrée du produit
  (README) renvoie vers cette doc » — le README actuel ne le fait **pas encore** (à brancher
  dans WP-0056) `[À confirmer]`.
- **DOC-COMPS (compétences utiles à l'UTILISATION) vs GIH-04 (Plan d'adoption et de
  formation)** : deux approches du « savoir-faire » — DOC-COMPS = **prérequis du produit**
  (grille compétences, auto-test, ce que le produit compense) ; GIH-04 = **plan de
  changement** (qui est formé, comment, quand — projet de déploiement). Complémentaires,
  domaines distincts (produit vs chantier de mise en œuvre).
- **DOC-COMPA (concurrence)** : un cas d'usage réel dans le kit — **WP-0057** (comparaison
  kit vs agents d'initiation des stagiaires) choisit **DOC-COMPA.P via la skill** comme
  format de livrable (test WP-0056). Audience : décideurs ; discipline : faits sourcés + datés.
- **DOC-PHILO vs PM2-02 (cas d'usage / business case)** : le « pourquoi » du produit
  (valeurs, principes, anti-objectifs) vs le « pourquoi » du projet (valeur attendue,
  périmètre) — redondance **acceptée** par le kit (chacun autonome pour son lecteur) ; la
  source de vérité du « pourquoi du produit » devrait rester DOC-PHILO `[À confirmer]`.
- **Doc vs ITIL4 / PfM2 / autres** : pas de lien direct identifié pour l'instant `[À
  confirmer]` ; Doc est **transverse** par construction (n'importe quel produit, n'importe
  quelle méthode de chantier).
- **Scrum (place réservée, WP-0045 : « Scrum = gestion de produit »)** : un produit mené en
  Scrum aura une doc produit `DOC-*.P` — l'interface probable : la **démo/sprint review**
  alimente la DOC-EMPLO/DOC-PRISE `[À confirmer]`.
