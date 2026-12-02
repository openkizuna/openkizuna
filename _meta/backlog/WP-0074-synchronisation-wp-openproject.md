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
mis_a_jour: "2026-12-02 — **INCIDENT 3×72 doublons (syncs de ce matin) + fix** : la lecture du projet 1234 renvoyait une liste **vide en silence** (l’instance l'instance OP répond en shape `_embedded`, l’outil lisait le niveau `work_packages`) → chaque passe ne voyait rien et recréait tout (69 v0.1 + 2×72 v0.2). Fix : `_extract_items` lit les 2 shapes de liste (+ `total`/`next`) + **garde-fou anti-doublons** (lecture 0 ticket alors que des WPs locaux sont déjà liés = **refus de créer**, message de cause) + commande **`audit`** (lecture seule : tous les tickets par sujet, doublons flaggés, canonique proposé, orphelins — le regard avant sync) + **cookie mémorisé dans le fichier de secrets** (décision utilisateur : le prompt ne se pose QUE si le cookie est vide ou mort ; `_save_cookie` remplace la ligne, reste du fichier intact, pas de création de fichier). État commit `be74bd7` : frontmatter des 72 WPs = la sync réelle du matin (`op_id` + miroir `op_*` ; les 69 lignes `mis_a_jour` re-vérifiées = l’état `touch_wa` normal, pas de note écrasée). **Reste** : `audit` live cookie frais (CONFIRMER le shape de liste + voir les ~246 tickets) → classification des doublons par la prochaine sync → nettoyage OP des ~216 doublons (geste humain) + sync retour + config TLS + question administrateur de votre organisation (session APM). **v0.2 (après-midi) : miroir frontmatter + description = contenu note + actions de conflit + propose 1 question au démarrage · matin : reprise auto du burst + prompt cookie + cause du 422 (payload 25/11) · 5 corruptions SynologyDrive recollées. (sync OP 2026-12-02) (miroir CSV 02/12)"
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
      orphelins, lecture seule) · `plan` (prévisualisation) · `sync` (écrit)
- [x] **Mode d'emploi** `tools/op_sync/README.md` — connexion **manuelle** pas à pas
      (créer le token → `.assistant-projet.env` → `.assistant.config` ou env directes
      → `op_id` dans la fiche) + dépannage + règles d'or
- [x] **Skill opencode** `ap-op-sync` (`.opencode/skills/`) — protocole : `verify`
      d'abord, `plan` + **GO** avant `sync`, l'action humaine (token/cookie) est
      signalée jamais devinée, annonce de chaque écriture
- [x] **Règles d'or** (miroirs entre outil + skill + README) : **jamais de
      suppression** côté OpenProject (orphelin = signalé) · écriture minimale
      (`op_id` + `mis_a_jour` seulement) · **idempotence** (sujet `WP-NNNN — <titre>`
      = clé de reconnaissance) · source de vérité = le Markdown local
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
- [ ] **v0.2 — validation terrain** : 1 passe `sync` réelle sur `projet.example.org`
      (critère : le récap + les miroirs écrits dans les WPs) ; les **doublons
      créés cet après-midi** seront rangés par la 1ʳᵉ passe (classement, sans rien
      supprimer) — le nettoyage OP restera un geste humain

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
  (`.assistant.config` / `.assistant-projet.env` / `_meta/`).
- **Décisions v0** : (1) le **statut/priorité/phase ne sont PAS pushés à la
  création** (mapping des ids de statut/priorité **par instance** — l'outil ne
  devine pas) ; la reprise des statuts côté OP n'existe pas (direction unique) ;
  (2) le **sujet** = `WP-NNNN — <titre>` : stable, lisible, = clé d'idempotence ;
  (3) l'outil **monte depuis le cwd** pour trouver la racine du chantier
  (`--root` sinon) — depuis le bundle, il sync le kit lui-même ;
  (4) `--type` = **id numérique** seulement (le nom « Tâche » ne suffit pas à l'API
  v3, par instance).
- **OpenProject = add-on enterprise (17.9) prévu** : cet outil REST 