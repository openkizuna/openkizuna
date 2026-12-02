---
wp_id: WP-0074
titre: "Synchronisation des WPs avec OpenProject — outil isolé tools/op_sync (script stdlib + mode d'emploi + skill ap-op-sync), prêt au passage en plugin"
type: livrable
statut: en-cours
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 01/12/2026 — verbatim utilisateur : « dans outil, crée moi un outil pour synchroniser les WP avec Openproject. Un mode d'emploi expliquera comment faire la connexion manuellement. Mais si on utilise opencode, un skill facilitera au maximume la chose. Ceci est un outil de l'assitant, mais bien isolé pour en faire un plugin si ca prend de l'ampleur. »"
créé: 2026-12-01
mis_a_jour: "2026-12-02 — **matin : reprise AUTOMATIQUE du burst** (le cookie du fichier peut être mort : l'outil détecte la session refusée (réponse HTML, drapeau `dead_session`), demande un cookie FRAIS au terminal et RELANCE la même commande — idempotente, max 3 passes) + test de bout en bout du scénario (mort → prompt → reprise → 2 créés, exit 0, fichier de secrets intact) + **5e corruption SynologyDrive** (ligne 668 tronquée, recollée). **avant (matin) : cookie via prompt terminal** : cookie vide dans le fichier de secrets → demandé au terminal (TTY) ; jamais écrit dans le fichier ; `--cookie` garde la priorité. **nuit : cause du 422 trouvée** sans cookie — payload 25/11 (op-create.mjs) = endpoint SCOPED /projects/1234/work_packages + description **objet** {format: plain, raw} + **type_id** (int, « Tâche » id 1) ; op_sync envoyait string brute + endpoint global = 422 (fix appliqué, op_error_detail lit _embedded.details, recette dans connexions.md, sandbox aligné). Reste : 1 passe sync réelle (critère : « N créés » > 0) + sync retour (OP→local) + config TLS + question administrateur de votre organisation (session APM)"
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

## Notes

- **Affinités** : WP-0030 (connecteurs de synchronisation portefeuille) · WP-0031
  (portabilité OpenProject) · WP-0046 (outils d'interface) · WP-0010 (op token /
  env) · recette API déjà posée dans `_meta/registry/connexions.md` (Bearer +
  cookie SSO BIG-IP, création sans wrapper `work_package`).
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
- **OpenProject = add-on enterprise (17.9) prévu** : cet outil REST fonctionne sur
  les versions standard (API v3) ; le MCP restera l'alternative quand il sera
  disponible (déjà ciblé, README/guide).
