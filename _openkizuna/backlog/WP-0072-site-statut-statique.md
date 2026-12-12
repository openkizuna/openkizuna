---
wp_id: WP-0072
titre: "Site web STATIQUE du statut du projet — généré depuis le Markdown, consultable sans exécution (registres, documents, décisions, questions, risques, GIH, périmètre, acceptations)"
type: livrable
statut: a-faire
priorite: basse
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 30/11/2026 — verbatim utilisateur : « ajout d'une idée au backlog : générer un site web avec un statut du projet. un truc statique qui ne demande pas d'éxécution. Qui permet de consulter la liste de chaque registre, chaque document de travail, les données à remonter au copil + décisions à prendre, les questions posées, qui doit y répondre, les risques à prendre en charge, l'analyse d'impact humain, les changements de périmètre, les livraisons en attente d'acceptation, ... » + verbatim 30/11 : « je donne bcp d'exemples de gestion de projets mais pou d'autres méthodes ca sera autre chose (défini dans la méthode, configuré dans l'instance) »"
créé: 2026-11-30
mis_a_jour: 2026-11-30 (tracé + **amendement 30/11** : la liste de sections = **exemples PM²** — le catalogue est **défini dans la méthode** (son référentiel) et **configuré dans l'instance** (sections activées) + **amendement 2 30/11** : **bonus** (priorité basse) — GO conditionnel = exécution autonome d'une nuit par opencode **sur une branche git** ; interactivité optionnelle = **DataTables v3** (sans jQuery, MIT) ; pas encore tranché (scope / moteur / destination))
---

# WP-0072 — Le site statique du statut du projet

## Objectif

Une **génération** (commande native, déterministe, zéro IA) qui transforme le Markdown du
projet en un **site statique** consultable **sans exécution** : on ouvre le HTML généré
(`file://`) — pas de serveur, pas de build au moment de la lecture. La **source de vérité
reste le Markdown** ; le site est une **vue** (comme `projet.md` est la fiche, le site est
la galerie).

## Ce que le site fait consulter (la liste de l'utilisateur — ouverte, `...`)

> ⚠️ **La liste ci-dessous = des EXEMPLES PM²** (la méthode active du kit aujourd'hui).
> Pour **d'autres méthodes** (PfM², Scrum, …) ce sera **autre chose** — **défini dans la
> méthode** (son référentiel énumère le catalogue de sections du site de statut + leurs
> sources) et **configuré dans l'instance** (les sections activées) — verbatim 30/11 :
> « je donne bcp d'exemples de gestion de projets mais pour d'autres méthodes ca sera
> autre chose (défini dans la méthode, configuré dans l'instance) ». Cohérent 27/11 :
> c'est la **méthode active qui fournit la structure** (pas le kit).

| Section du site | Alimenté par (source de vérité) — **exemple PM²** |
|---|---|
| **Le statut global** | frontmatter de `projet.md` (phase, gate, rôles) + `_meta/fiche.md` |
| **Les registres** (liste de chaque registre) | `_meta/registry/` — `decisions.md` · `journal-echanges.md` · `connexions.md` · `abreviations.md` · `plan-semaine-*.md` · … |
| **Les documents de travail** | les artefacts PM² par phase (`01 Lancement/`…`05 Cloture/`, frontmatter `statut`/`date_maj`/`source`) |
| **Données à remonter au copil + décisions à prendre** | les `[À confirmer]` des artefacts + le verdict du gate en attente + la file de `decisions.md` (les non-consignées) |
| **Les questions posées, qui doit y répondre** | `journal-echanges.md` (1 entrée = question + tag `draft`/`prêt`/`traité` + le **rôle** visé) |
| **Les risques à prendre en charge** | PM2-13 (registre risque + réponses) — et le risque principal de la charte (PM2-03 §5) |
| **L'analyse d'impact humain** | `methode/GestionImpactHumain/` — les 7 docs GIH-01..07 du projet |
| **Les changements de périmètre** | PM2-12 (plan changements) + PM2-21 (demandes de modification) |
| **Les livraisons en attente d'acceptation** | PM2-08 (plan d'acceptation) + les livrables de phase non acceptés |

> La liste est **ouverte** (le `...` de l'utilisateur) : une section = 1 source Markdown
> détectée — **découverte dynamique** (comme WP-0045 pour les méthodes : ce qui est présent
> dans l'arbo existe), jamais codée en dur.

## Critères de réalisation

- [ ] **Commande native** `assistant site` (PS + bash, parité) : lit le Markdown du projet →
      génère l'HTML — **déterministe** (même input = même output, testable)
- [ ] **Statique = sans exécution au moment de la lecture** : HTML autonome (pas de serveur,
      pas de JS requis pour le fondamental) ; ouvrir dans le navigateur suffit
- [ ] **Source unique** : le site ne contient **aucune donnée** qui ne soit pas dans le
      Markdown (zéro saisie directe dans le site — c'est une **vue**, jamais un éditeur)
- [ ] **Catalogue des sections fourni par la méthode** : le référentiel de la méthode active
      (PM² aujourd'hui) énumère les sections du site de statut + leurs sources — la liste
      ci-dessus = **exemples PM² seulement**, **jamais codée en dur** dans le générateur ;
      autre méthode (PfM², Scrum…) → autre catalogue (règle 27/11 : la méthode fournit la
      structure/vocabulaire)
- [ ] **Configuration instance** : la config machine **active/désactive** les sections du
      catalogue de la méthode (« défini dans la méthode, configuré dans l'instance » —
      verbatim 30/11)
- [ ] **Découverte dynamique** des sources dans chaque section (registre = tout fichier de
      `_meta/registry/`, doc = tout artefact de phase) — une nouvelle source = un nouvel
      item, zéro code
- [ ] **Les `[À confirmer]`** sont rendus visibles (le site met en lumière la dette de
      validation — le « qui doit y répondre » = le rôle de l'entrée de journal)
- [ ] **Destination** [À trancher] : (a) dossier `site/` gitignoré (regénéré à la demande)
      · (b) `site/` **commitée** dans le repo (GitHub Pages = le « pas d'exécution » poussé
      à fond) · (c) les deux
- [ ] **Zéro dépendance lourde** — le signal 29/11 vaut : *MkDocs Material EOL 05/2027*
      (fiche v27ac) → privilégier un générateur **intégré au kit** (PS+bash, ou 1 binaire)
      plutôt qu'un framework de SSG [À confirmer]
- [ ] **Interactivité = option légère, pas un framework** : les tables du site peuvent être
      enrichies par **DataTables v3** (réf de l'utilisateur : « ce que je faisais il y a 10 ans
      avec DataTables de jQuery ») — état vérifié 30/11 : **3.1.6** (v3.0.0 = 24/07/2026),
      **sans jQuery** (dependency-free, TypeScript), **core MIT** (le « Plus » payant =
      Editor/CardView — hors périmètre) ; 1 `datatables.min.js` CDN ou embarqué dans le
      dossier généré = tri/recherche/pagination **dans le navigateur** sans serveur —
      le site **reste consultable sans JS** (les tables HTML brutes = le fondamental,
      DataTables = l'enrichissement optionnel) [À confirmer]
- [ ] Parité PS + bash, fichiers en LF, tests sandbox

## Notes

- **Rattachement** : le site = **l'état de l'art du gate** rendu consultable (complète
  `menu` WP-0039 — la surface IA/natife) ; c'est le **reporting visuel** du §3 de
  `projet.md` (l'audit rempli sur preuve du 30/11 est le **premier cas d'usage** : ce que
  l'audit a dû reconstruire à la main, le site l'affiche).
- **Famille** : WP-0039 (`menu` = l'état au terminal) · WP-0047 (scan v2 — la détection des
  sources) · WP-0045 (découverte par présence) · WP-0071 (`.code-workspace` = l'autre vue
  du portefeuille) · signal MkDocs (fiche v27ac).
- **Étendue** : un site **par chantier** (comme 1 fiche, 1 `.code-workspace`) ; le
  portefeuille a sa vue à lui (le `projet.md` §3.4 + les 29 fiches = un futur « dashboard
  portefeuille » — hors périmètre ici).
- **Idée, pas décision** : le scope exact (liste des sections), le moteur et la destination
  sont **à trancher** avant en-cours — 1 WP = 1 tâche faisable, la granularité dira
  probablement « 1 section = 1 sous-WP ».
- **Positionnement + mode d'exécution (verbatim 30/11)** : « le 72 c'est vraiment du
  bonus, mais si opencode sait la prendre en charge **une nuit dans une branche git**,
  c'est parti » → **priorité basse (bonus)** ; le **GO = conditionnel** : une
  **exécution autonome d'une nuit** par opencode (agent développement) **sur une branche
  git dédiée** — pas en master, validation le lendemain (cohérent décision 29/11 :
  l'assistant gère, opencode réalise). Le WP sert de **spécification** de cette nuit
  (le catalogue PM² + la contrainte statique + DataTables v3 option = tout ce qu'il faut
  pour démarrer sans décision humaine pendant la nuit).
