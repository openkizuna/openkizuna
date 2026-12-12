---
wp_id: WP-0074
titre: "Synchronisation des WPs avec OpenProject — outil isolé tools/op_sync (script stdlib + mode d'emploi + skill ap-op-sync), prêt au passage en plugin"
type: livrable
statut: en-cours
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-241"
source: "session du 01/12/2026 — verbatim utilisateur : « dans outil, crée moi un outil pour synchroniser les WP avec Openproject. Un mode d'emploi expliquera comment faire la connexion manuellement. Mais si on utilise opencode, un skill facilitera au maximume la chose. Ceci est un outil de l'assitant, mais bien isolé pour en faire un plugin si ca prend de l'ampleur. »"
créé: 2026-12-01
mis_a_jour: "2026-12-04 — **`rebuild-sync` implémenté** (case v0.3 cochée) : la commande `rebuild-sync [LOT] [--lot N] [--lot-size N]` — 2 gestes par groupe de doublons (rangement du classement dans le frontmatter + action `--conflit` sur le canonique) · ids lisibles du lot complétés avant tout écrit · idempotence renforcée (update no-op si canonique à jour · cloture refuse un canonique déjà clôturé · cloture = relecture du nouveau → il devient le canonique) · messages `audit` + rapport de conflits alignés (plus de « à implémenter ») · sandbox `test_rebuild_sync.py` vert — 2026-12-03 — ciblage du projet (consigne 03/12) : confirmation/choix/liste+recherche, mémoire `openproject_last_project` ; fixes passe interrompue (NameError `lot_size`, `.strip()` sur None, TTY guard) ; sandbox vert 11a-11f ·  **v0.3 : l'espace d'id LISIBLE = clé du miroir (décision 02/12)** : `op_id` = `PROJET-NNN` (le `identifier` du ticket, visible dans l'UI/exports) + **`op_id_num`** (id numérique en trace — rétro-compat des miroirs pré-02/12) ; `op_url` en espace lisible ; reconnaissance = `op_id` puis `op_id_num`, **sans clé** : le **token `WP-NNNN`** du sujet (consigne : chercher sur l'id, pas sur le titre qui peut être modifié — le sujet complet n'est plus une clé) ; `_normalize_wps` complète l'`identifier` en détail pour les tickets qui comptent (liens + groupes de token uniques ; **pas** les doublons — burst APM) ; **split sync / rebuild-sync** : `sync` crée + rafraîchit le contenu des WPs à ticket unique et **signale** les WPs à 2+ tickets (« à réconcilier »), ne les traite plus — le classement + les actions de conflit (`--conflit`) passent à `rebuild-sync` (à implémenter) ; `audit`/`plan` regroupent par **token** (pas par sujet). Sandbox v0.3 vert (mock fidèle : liste SANS identifier, détail AVEC). **Prémâche miroir depuis l'export CSV 02/12** (commit `fa2e6ad`) : les 72 notes en espace lisible + `op_id_num` + `op_id_doublon` (ids lisibles) + `op_statut`/`op_type` corrigés (les « ? » de la lecture aveugle). **INCIDENT 3×72 doublons (syncs de ce matin) + fix** : la lecture du projet 1234 renvoyait une liste **vide en silence** (l’instance l'instance OP répond en shape `_embedded`, l’outil lisait le niveau `work_packages`) → chaque passe ne voyait rien et recréait tout (69 v0.1 + 2×72 v0.2). Fix : `_extract_items` lit les 2 shapes de liste (+ `total`/`next`) + **garde-fou anti-doublons** (lecture 0 ticket alors que des WPs locaux sont déjà liés = **refus de créer**, message de cause) + commande **`audit`** (lecture seule : tous les tickets par sujet, doublons flaggés, canonique proposé, orphelins — le regard avant sync) + **cookie mémorisé dans le fichier de secrets** (décision utilisateur : le prompt ne se pose QUE si le cookie est vide ou mort ; `_save_cookie` remplace la ligne, reste du fichier intact, pas de création de fichier). État commit `be74bd7` : frontmatter des 72 WPs = la sync réelle du matin (`op_id` + miroir `op_*` ; les 69 lignes `mis_a_jour` re-vérifiées = l’état `touch_wa` normal, pas de note écrasée). **Reste** : `rebuild-sync` (commande : classement doublons + actions de conflit) → passe live (audit + sync cookie frais, ~243 tickets) → nettoyage OP des ~216 doublons (geste humain) + sync retour + config TLS + question administrateur de votre organisation (session APM). **v0.2 (après-midi) : miroir frontmatter + description = contenu note + actions de conflit + propose 1 question au démarrage · matin : reprise auto du burst + prompt cookie + cause du 422 (payload 25/11) · 5 corruptions SynologyDrive recollées. (sync OP 2026-12-02) (miroir CSV 02/12) (v0.3 02/12) (périmètre + affichage 02/12) (tri-state + salvage 02/12) (fix périmètre 02/12 : `unknown` = par conception API — liste abrégée v3, `project_id` en détail seulement ; acceptée avec avertissement sur lecture périmétrée par construction + `filters` v3 officiel + pagination offset/pageSize + alerte total>1000)"
op_id_doublon: [PROJET-100, PROJET-169]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-241
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487947"
---

# WP-0074 — Synchronisation des WPs avec OpenProject (outil isolé)

## Objectif

Un **outil de l'assistant** qui synchronise les **WPs** d'un chantier
(`_meta/backlog/`, 1 fichier = 1 WP) avec **OpenProject** (1 WP = 1 work package
« Tâche ») — avec **mode d'emploi** pour la connexion **manuelle** (sans IA) et un
**skill opencode** qui facilite au maximum la chose (face assistée). **Bien isolé**
(`tools/op_sync/`, zéro dépendance hors stdlib) pour **devenir un plugin** si ça
prend de l'ampleur.

## Critères de réalisation

- [x] **Outil isolé** `tools/op_sync/op_sync.py` — Python 3 **stdlib uniquement**
      (urllib/ssl/re) ; ne référence **rien** en dehors de lui (à part la lecture
      des fichiers de config du chantier) → le passage en plugin = copier le dossier
- [x] **4 commandes** : `verify` (token + projet, lecture seule) · `status` (liens +
      orphelins, lecture seule) · `plan` (prévisualisation) · `sync` (écrit) ·
      **+ `audit`** (lecture seule : tous les tickets groupés par **token**,
      doublons flaggés, canonique proposé, orphelins — le diagnostic de
      l'incident 3×72)
- [x] **Mode d'emploi** `tools/op_sync/README.md` — connexion **manuelle** pas à pas
      (créer le token → `.openkizuna-projet.env` → `.openkizuna.config` ou env directes
      → `op_id` dans la fiche) + dépannage + règles d'or
- [x] **Skill opencode** `ap-op-sync` (`.opencode/skills/`) — protocole : `verify`
      d'abord, `plan` + **GO** avant `sync`, l'action humaine (token/cookie) est
      signalée jamais devinée, annonce de chaque écriture
- [x] **Règles d'or** (miroirs entre outil + skill + README) : **jamais de
      suppression** côté OpenProject (orphelin = signalé) · écriture bornée
      (miroir `op_*` + `mis_a_jour` seulement) · **idempotence** (reconnaissance
      par `op_id`/`op_id_num` ou, sans clé, par le **token `WP-NNNN`** du sujet —
      le sujet complet n'est plus une clé, v0.3) · source de vérité = le Markdown
      local
- [x] **Sandbox** : mock API v3 (serveur local) — séquence complète verte
      (verify → status → plan → sync --dry-run → sync → idempotence → orphelin)
- [x] **Passage live** sur l'instance réelle (`projet.example.org`) — `verify` : config
      lue du kit, HTTPS/BIG-IP APM traversés, **cookie SSO expiré détecté** avec
      message actionnable (recoller `OP_SSO_COOKIE`) — la **sync réelle** (écriture
      sur le projet 1234) reste à faire avec un cookie frais + le GO
- [ ] **Sync retour** (OP → local, reprise des statuts faits dans OpenProject) —
      **hors périmètre v0** (direction unique par conception) ; à tracer si demandé
- [ ] **Config certifiats TLS** (actuellement `CERT_NONE` pour les proxies MITM —
      à rendre configurable par instance)
- [x] **v0.2 — le miroir** (02/12, décision utilisateur) : le frontmatter du WP
      porte `op_id` (dernier ticket **actif**) · `op_id_doublon` (non clôturés) ·
      `op_id_closed` · `op_type` · `op_statut` · `op_cree` · `op_modifie` ·
      `op_url` / `op_url_doublon` (1 url par ticket ouvert) ; le canonique = le
      **plus récent actif** ; 1 note = tous les ids, rien n'est supprimé par la sync
- [x] **v0.2 — la description = le contenu de la note** (corps MD, frontmatter
      exclu) — écrite à la création ET rafraîchie à chaque sync quand elle a changé
      (le ticket « pauvre » du 02/12 est corrigé)
- [x] **v0.2 — les actions de conflit** `--conflit skip|update|ecrase|cloture|propose`
      (alias FR `écrase`) : update = mode intelligent (sujet + description, PUT +
      If-Match) · eecrase = remplace en ignorant ce qui est déjà là (sujet +
      description + type) · cloture = passe à « Clôturé » + nouveau ticket qui
      référence `Remplace OP <id> (clôturé le …)` · **propose = 1 seule question au
      démarrage**, réponse appliquée à tous ; `--limit N` pour un test en douceur
- [x] **v0.3 — l'espace d'id LISIBLE = clé du miroir** (décision 02/12) : `op_id`
      = le `identifier` du ticket (`PROJET-NNN`) · `op_id_num` = l'id numérique en
      trace (rétro-compat des miroirs pré-02/12) · `op_url` / `op_id_doublon` /
      `op_id_closed` en ids lisibles ; reconnaissance = `op_id` puis `op_id_num`,
      **sans clé** : le **token `WP-NNNN`** du sujet (le sujet complet n'est plus
      une clé) ; l'`identifier` (absent de la liste sur les instances l'instance OP)
      est **complété en détail** pour les tickets qui comptent (liens + groupes de
      token uniques, **pas** les doublons — burst APM)
- [x] **v0.3 — split sync / rebuild-sync** (décision 02/12) : `sync` crée +
      rafraîchit le contenu des WPs à **ticket unique** et **signale** les WPs à
      2+ tickets (« à réconcilier ») sans les traiter — le classement des doublons
      + les actions de conflit (`--conflit`) passent à **`rebuild-sync`**
- [x] **v0.3 — `rebuild-sync`** : la commande de réconciliation (classer les
      doublons dans le frontmatter + appliquer l'action `--conflit` sur le
      canonique) — le traitant des ~216 doublons de l'incident — **implémentée
      04/12** : `rebuild-sync [LOT] [--lot N] [--lot-size N]` (1ʳᵉ position ≡
      `--lot`) · 2 gestes par groupe : **rangement** (miroir `op_id`/
      `op_id_doublon`/`op_id_closed`/`op_url` — même miroir que `sync`) +
      **action** `--conflit` sur le canonique (skip/update/ecrase/cloture/
      propose — `propose` fonctionne aussi ici) · les ids **lisibles** des
      tickets du lot sont complétés **avant** tout écrit (1 GET par ticket sans
      `identifier`) · **idempotent** : le frontmatter rangé reconnaît, `update`
      passe en no-op (canonique déjà à jour = aucun PUT), `cloture` refuse un
      canonique déjà clôturé (erreur propre) · **cloture** : relecture du
      nouveau ticket → il devient le canonique du miroir (l'ancien →
      `op_id_closed`) · jamais de suppression côté OP (seuls les statuts
      « Clôturé » sont écrits, et seulement avec `--conflit cloture`) ;
      sandbox `test_rebuild_sync.py` vert (7 scénarios : dry-run / skip /
      idempotence / erreurs de lot / update / 2ᵉ update no-op / cloture)
- [x] **v0.3 — ciblage du projet** (consigne 03/12) : un `sync` sans
      `--project` ne crée que dans un projet **confirmé** — s'il y a des WPs à
      créer (détecté **localement**, zéro réseau) : **confirmation** de la cible
      (le dernier utilisé, sinon le frontmatter) ; frontmatter ≠ dernier →
      **choix entre les deux** ; refus → **liste des projets**
      (`GET /api/v3/projects`) avec **recherche en tapant des lettres** (filtre
      progressif). La cible est **mémorisée** (`openproject_last_project` de la
      config machine, mise à jour après chaque sync réussie + à chaque choix) ;
      `--project` (explicite) / `--dry-run` / `--yes` ne posent jamais la
      question ; en pipe/script (pas de TTY) : `ERREUR` claire — jamais de
      création dans un projet non confirmé. Sandbox vert (scénarios 11a-11f :
      confirmation, choix 1/2, liste+filtre, abandon, EOF, pas de frontmatter)
- [ ] **v0.3 — validation terrain** : 1 passe `audit` + `sync` réelle sur
      `projet.example.org` (cookie frais) — critère : `audit` liste les ~243 tickets
      par token, `sync` signale les 72 WPs à réconcilier sans en créer un seul
      (le miroir est déjà en espace lisible via l'export CSV, commit `fa2e6ad`) —
      le nettoyage OP restera un geste humain
- [x] **v0.3 — périmètre + affichage** (02/12, le **2ᵉ bug** de l'incident 3×72,
      démasqué par la 1ʳᵉ passe live : l'`audit` renvoyait **1000 tickets
      d'organisations entières**) : la lecture passe par l'**endpoint scoped**
      `/projects/<id>/work_packages` (1ʳᵉ position) + **vérification de
      périmètre** — **verdict tri-state** (`ok` / `bad` = périmètre ignoré /
      `unknown` = champ `project_id` non exposé) : sur `bad`, **récupération
      côté client** des tickets qui portent bien le `project_id` (2ᵉ passe
      live : le scoped **aussi** était ignoré, 1000 tickets → 4 essais de
      lecture dont 2 avec le paramètre legacy `project_id`, jamais de liste « à
      moitié bonne ») + **sonde `OP_DEBUG=1`** (1 ligne par requête + clés du
      1ᵉʳ ticket — pour voir ce que l'instance expose) · **affichage** :
      bannière de démarrage (commande + projet + état du cookie, **avant tout
      le réseau**) + compteurs par page / par détail + **signal de fin** — plus
      de silence « planté » (pas de progressbar `\r` : console cp1252 + mode
      Mark du burst = 3 sources d'accident)

## Notes

- **Affinités** : WP-0030 (connecteurs de synchronisation portefeuille) · WP-0031
  (portabilité OpenProject) · WP-0046 (outils d'interface) · WP-0010 (op token /
  env) · recette API déjà posée dans `_meta/registry/connexions.md` (Bearer +
  cookie SSO BIG-IP, création sans wrapper `work_package`) · **WP-0076**
  (commande `properties` + config locale par type — le successeur direct du v0.2)
  · **WP-0077** (généraliser le pattern de sync aux autres outillages).
- **Isolation (plugin)** : `tools/op_sync/` = 1 dossier autonome ; les 3 surfaces
  d'écriture sont bornées (frontmatter `op_id`/`mis_a_jour` + 1 ligne dans
  `connexions.md`) ; le découpe futur ne touche que les 3 sources de config
  (`.openkizuna.config` / `.openkizuna-projet.env` / `_meta/`).
- **Décisions v0** : (1) le **statut/priorité/phase ne sont PAS pushés à la
  création** (mapping des ids de statut/priorité **par instance** — l'outil ne
  devine pas) ; la reprise des statuts côté OP n'existe pas (direction unique) ;
  (2) le **sujet** = `WP-NNNN — <titre>` : stable, lisible, porte le **token
  `WP-NNNN`** = la clé de reconnaissance (v0.3 : le sujet complet n'est plus une
  clé — le titre peut être modifié) ;
  (3) l'outil **monte depuis le cwd** pour trouver la racine du chantier
  (`--root` sinon) — depuis le bundle, il sync le kit lui-même ;
  (4) `--type` = **id numérique** seulement (le nom « Tâche » ne suffit pas à l'API
  v3, par instance).
- **OpenProject = add-on enterprise (17.9) prévu** : cet outil REST 