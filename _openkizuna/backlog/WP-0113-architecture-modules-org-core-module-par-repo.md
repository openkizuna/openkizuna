---
wp_id: WP-0113
titre: "Architecture modules — l'org openkizuna = le core + 1 module = 1 repo (méthode / plugin / pratique) + module.md + lazy"
type: livrable
statut: en cours
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 13/12/2026 — verbatim utilisateur : « j'ai créé une organisation … pour mettre en place la partie publique avec le core et un module par méthode, plugin, pratiques, … » + GO « reco partout » (5 points tranchés : core in-place · préfixes method-*/plugin-*/practice-* · lazy · 1 projet OP par module au 1ᵉʳ ticket · découpe par clone depuis snapshot)"
créé: 2026-12-13
mis_a_jour: 2026-12-14
---

# WP-0113 — L'architecture modules : le core + 1 module = 1 repo

## Objectif

Poser la **brique 3 de l'architecture modulaire du kit** (après WP-0110 contenu sous
licence local + WP-0111 connecteurs sur la forge) : l'organisation GitHub `openkizuna`
porte **le core** (repo `openkizuna/openkizuna`, in-place) + **un repo par module**
(méthode, plugin, pratique) — **1 objectif = 1 track = 1 repo + 1 projet OP**
(décision 12/12 v2 appliquée à l'org), découpe du monolithe par **clone depuis le
snapshot** (historique préservé), **lazy** (les modules nés du snapshot maintenant,
les places réservées à la demande).

## Les tranchés (13/12 — GO « reco partout »)

- **Core in-place** : `openkizuna/openkizuna` reste le core (URL stable — l'org
  `openkizuna` créée 13/12, transfert `Moosh-be/openkizuna` → `openkizuna/openkizuna`
  exécuté, décision 13/12 `decisions.md`).
- **Préfixes de nom** : `method-*` / `plugin-*` / `practice-*` (auto-descriptifs).
- **Lazy** : 4 modules découpe maintenant (`method-pm2` · `method-gih` ·
  `method-doc` · `method-pfm2`) + les ~10 places réservées créées **à la demande**
  (liste dans le README de l'org).
- **Projet OP** : 1 par module, **créé au 1ᵉʳ ticket** du module (pas de projets vides).
- **Découpe par clone depuis le snapshot** du monolithe (chaque module né du
  monolithe, traçable ; élagage ensuite).

## Critères de réalisation

- [ ] **Le descripteur `module.md`** : format défini (frontmatter : `nom` · `type:
      method|plugin|practice` · `version` · `core_min` (dépendance core ≥ x) ·
      `config_keys` (clés de config consommées) · `skills` (chemin des skills
      apportées)) + 1 exemple réel par type. Le descripteur est lu par le registre
      (WP-0115) et par l'humain.
- [ ] **La découpe des 4 modules** (pattern répété) : repo créé **depuis le clone du
      snapshot** (HEAD `bccb7be` ou plus récent) → élaguer au contenu du module
      (`method-pm2` = `methode/PM2/fr/` + `checklists/` + referentiel + dossier.md +
      les skills `ap-pm2-*` + sa `LICENSE` ; `method-gih` = `methode/GestionImpactHumain/`
      + skills GIH + **sa propre licence CC BY-SA 4.0** ; `method-doc` = `methode/Doc/`
      + skills `ap-doc-*` ; `method-pfm2` = `methode/PfM2/`) + `module.md` + push.
- [ ] **Le core perd les modules** : les 4 dossiers + leurs skills sortent du repo
      core ; le core conserve `methode/generique/` (objets interméthode — la couche
      du dessous, décision 01/12) + `docs/` (la vue transversale `synthese-methodes.md`
      = l'index vivant) + le moteur + `tools/templates/` + `versions/` +
      `AGENT-projet.md`.
- [ ] **`module-template/`** : un **GitHub template repo** pour créer un module
      (squelette `module.md` + `LICENSE` MIT + README).
- [ ] **Le README de l'org** : la liste des modules (repo · type · version · statut)
      + « comment créer ton module » (template + descripteur).
- [ ] **Le remote local rebranché** : le clone local pointe sur
      `https://github.com/openkizuna/openkizuna.git` (l'ancien `Moosh-be/openkizuna`
      est redirigé, mais le remote doit être propre).
- [ ] **Docs à l'aligner** : README fr/en (section « Modules ») + `docs/guide.md`
      (§6 Méthodes : une méthode = 1 repo module) + `docs/install.md` (comment
      installer des modules) + profil de l'org (typos « auxilaire… méthodos »).
- [ ] **Aucun module n'est supprimé du flux** : après découpe, le kit public
      s'installe et se teste **avec les 4 modules pointés** (sandbox : le bundle
      + `modules = [...]` résolu → `new` / `statut` verts).

## Exécution (14/12)

- **15 repos `method-*` créés + poussés** dans l'org `openkizuna` (depuis le snapshot du monolithe `72eb3c2` ; contenu à la racine + `skills/` + `module.md` + `LICENSE` + `README`) : pm2 · pfm2 · pmflex · pgm2 · pmbok8 (contenu local commité) · scrum · prince2 · pmp · safe · lean · lean6sigma · itil4 · gih (CC BY-SA) · doc · prosci (slot sous licence, notice conservée).
- **Le core est élagué** : les 15 `methode/*` + les 40 skills `ap-pm2-*`/`ap-doc-*`/`ap-gestionimpacthumain-*` sortent ; le core garde `methode/generique/` + le moteur + `tools/` + les 3 skills transverses.
- **Le loader v0 est livré** (`kizuna modules`, PS+bash) : fetch de la cache `modules/<repo>/` (gitignorée) + liaison idempotente **sans écrasement** (`fr/` → `methode/<NOM>/` + `skills/` → `.opencode/skills/`) + auto-liaison silencieuse au démarrage. Testé : 15/15 liés, `statut`/`new` verts (sandbox).
- **Reste** : `module-template/` (GitHub template) · README de l'org · `docs/guide.md` §6 + `docs/install.md` · le critère « 1 projet OP par module au 1ᵉʳ ticket » (aucun ticket module créé pour l'instant) · les futurs `plugin-*`/`practice-*` (à la demande).

## Notes

- **Affinités** : WP-0115 (le **registre de modules** = le moteur qui consomme
  l'architecture — `modules = <liste>` + discovery + merge skills ; **pré-requis
  fonctionnel** de la découpe : sans lui, le core ne trouve plus ses méthodes) ·
  WP-0110 (brique 1 : plugins sous licence **locaux sans forge** — le même descripteur
  `module.md` s'y applique) · WP-0111 (brique 2 : les connecteurs en repos séparés —
  ils deviendront des **modules `plugin-*`** de l'org) · décision 12/12 v2
  (modèle de tracks : 1 objectif = 1 track = 1 repo + 1 projet OP — le track
  master `WP-NNNN` du kit = le track **core** ; chaque module a son track, créé
  avec le 1ᵉʳ ticket) · décision 13/12 (org `openkizuna` = core + modules publics —
  ce WP **élargit** le périmètre « connecteurs » à **méthodes + plugins + pratiques**).
- **Ordre d'exécution recommandé** : WP-0115 d'abord (le loader rend le découpe
  non-breaking — le kit pointe vers les modules dès la découpe), sinon la découpe
  se fait en 1 commit « big bang » avec le loader inclus (accepter le risque).
- **Ce que ce WP n'est PAS** : la migration des kits/projets existants vers la
  consommation par modules (ils continuent de pointer le bundle monolithe tant
  qu'ils ne migrent pas — `assistant_ref` + `versions/` garantissent la
  rétro-compat, décision 04/11).
