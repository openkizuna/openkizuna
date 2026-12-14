---
wp_id: WP-0096
titre: "Connecteur SuperProductivity — tools/sp_sync (d'après le contrat de WP-0077) : le 2ᵉ cas réel, déclencheur de l'extraction de la bibliothèque par diff"
type: livrable
statut: deplace
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 06/12/2026 — verbatim utilisateur : « track plugin superproductivity — l'idée c'est de pouvoir lier les md du backlog local avec SuperProductivity ; ces fichiers deviennent des fichiers de travail et d'échange ; tous les tickets existent ici en md, et selon les usages certains (par défaut tous) sont synchronisés avec les outils des participants : OpenProject, Jira, Planner, SuperProductivity, Github issues, Gitlab issues, … ; ici on ne s'occupe que de SuperProductivity » — cadré après la décision architecture 06/12 (WP-0077 parent du track)"
créé: 2026-12-06
mis_a_jour: "2026-12-14 — **DÉPLACÉ dans le repo `openkizuna/plugin-superproductivity`** (1ʳᵉ décision 14/12 : « déplacer tous les tickets dans le projet dans le repo dédié ») — le track y est **découpé en WP-0001/0002/0003** (contrat SP · sp_sync v0.1 + sandbox · passage live) ; ce fichier reste **tel quel = fait historique** (pas de retouche du passé). — 2026-12-11 — **amendé (brique 2, WP-0111, GO 11/12)** : **`sp_sync` naît directement dans son propre repo sur la forge** — plus de `tools/sp_sync/` dans le bundle (le bundle ne garde zéro connecteur : contrat + dispatcher + slots seulement) ; l'exécution suit la **migration d'`op_sync`** (WP-0111) qui établit le pattern ; **2026-12-06 — tracé (après la décision architecture 06/12 ; le 0095 a été pris en parallèle par la session OpenProject — même incident que 0076→0080)"
---

# WP-0096 — Connecteur SuperProductivity (le 2ᵉ cas réel)

> **⚠️ DÉPLACÉ le 14/12** — le track vit dans le repo **`openkizuna/plugin-superproductivity`** (découpe **WP-0001/0002/0003** : contrat SP · `sp_sync` v0.1 + sandbox · passage live). Ce fichier est **conservé tel quel** comme fait historique — plus de mise à jour ici.

## Objectif

Brancher les **WPs** du chantier (`_meta/backlog/`, 1 fichier = 1 WP) sur
**SuperProductivity** (1 WP = 1 tâche, tag `pm2`, `sp_id` en frontmatter) —
**d'après le contrat de connecteur** (WP-0077 : les 5 commandes, le rituel, les
garanties d'intégrité, la config 2 couches). **Amendé 11/12 (WP-0111)** : l'outil
naît **directement dans son propre repo sur la forge** (1 outil = 1 plugin = 1 repo —
plus de `tools/sp_sync/` dans le bundle ; stdlib uniquement inchangé). **Rôle du
track** : le **2ᵉ cas réel** — après lui, la bibliothèque de dev est **extraite par
diff** (`op_sync` + `sp_sync`), pas par conception.

## Critères de réalisation

- [ ] **D'abord** : le **contrat de connecteur** (WP-0077) est **posé** (doc source
      unique) — `tools/sp_sync/` ne part **pas** d'une copie aveugle d'`op_sync`
      (la réalité SP diffère) mais du **contrat** ; le code commun est recopié du
      squelette (pattern `gen_skills.py`).
- [ ] **Outil isolé** `tools/sp_sync/sp_sync.py` — Python 3 **stdlib uniquement** ;
      ne référence rien en dehors de lui (sauf lecture des fichiers de config du
      chantier) → le passage en **plugin** = copier le dossier (promesse WP-0074).
- [ ] **Les 5 commandes du contrat** (mêmes noms, même sémantique qu'`op_sync`) :
      `verify` · `status` · `plan` · `audit` (lecture seule) + `sync` (écrit) —
      rituel : `verify` d'abord, `plan` + **GO** avant `sync`, annonce de chaque
      écriture, orphelin signalé **jamais supprimé**, jamais de skip silencieux.
- [ ] **Spécificités SuperProductivity** (cadrées dans la recette `connexions.md`,
      jamais dans le contrat) : (1) **API locale** `127.0.0.1:3876` — **port
      variable selon session** (lire `main.log` de l'app) ; (2) **pas de création de
      projet/tag par API** (`POST /projects` et `POST /tags` inexistants) → le
      **projet SP se crée dans l'UI** (action humaine, signalée jamais devinée) puis
      `sp_project` rempli (fiche/`connexions.md`) + `PATCH /tasks/:id`
      (`projectId`) pour déplacer les tâches ; (3) **pas de cookie SSO/BIG-IP**
      (API locale — la complexité APM d'`op_sync` n'existe pas) ; (4) les **30 tâches
      déjà dans l'Inbox** (ids dans `plan-semaine-2026-11-25.md`) = la matière de
      la 1ʳᵉ passe live.
- [ ] **Le miroir `sp_*`** (même forme que le miroir `op_*` de WP-0074, préfixe
      `sp_`) : `sp_id` (dernière tâche active) · `sp_id_doublon` · `sp_id_closed` ·
      `sp_statut` · `sp_cree` · `sp_modifie` · `sp_url` ; reconnaissance = `sp_id`
      puis le **token `WP-NNNN`** du sujet (le sujet complet n'est pas une clé).
- [ ] **La config 2 couches** (WP-0077) : préférences (direction `sync:`, sélection
      — défaut = ça sync) dans les 4 niveaux ; **capacités** (port SP,
      joignabilité) **machine seulement** (`~/.config/<nom>`, hors projet/kit) —
      capacité absente (app fermée / port inconnu) = **indisponible signalé
      clairement**, jamais de skip silencieux ; **aucun secret dans `_meta/`**.
- [ ] **Règles d'or** : **jamais de suppression** côté SP (vérifier l'exposition
      API à la réalisation `[À confirmer]`) · écriture bornée (miroir `sp_*` +
      `mis_a_jour`) · **idempotence** (token `WP-NNNN`) · **md = source de
      vérité** (description = le corps de la note, frontmatter exclu).
- [ ] **Sandbox** : mock API SP (serveur local) — séquence complète verte (verify →
      status → plan → sync --dry-run → sync → idempotence → orphelin).
- [ ] **Passage live** (API locale `127.0.0.1:3876`) : 1 passe `sync` réelle sur le
      projet SP dédié (créé dans l'UI) + `sp_project` rempli dans
      `_meta/fiche.md` + `connexions.md`.
- [ ] **Skill opencode** `ap-sp-sync` (`.opencode/skills/`) — confort par-dessus la
      commande native (règle N-002 : le déterministe = `kizuna sync sp`, la
      skill n'est pas la seule voie).
- [ ] **Après ce WP** (déclencheur) : **extraction de la bibliothèque de dev par
      diff** des 2 implémentations réelles (critère de WP-0077).

## Notes

- **Le sujet du ticket SP** (à la création) = `WP-NNNN — <titre>` — stable, lisible,
  porte le **token `WP-NNNN`** = la clé de reconnaissance (comme OP).
- **Affinités** : WP-0077 (parent du track : contrat + config 2 couches +
  bibliothèque + dispatcher) · WP-0095 (cadrage md = source + push/pull + intake —
  1ᵉʳ connecteur OP) · WP-0074 (l'outil OP — la référence du pattern) ·
  `_meta/registry/connexions.md` (recette SP : API locale 127.0.0.1:3876, port
  variable, `POST /projects`/`/tags` inexistants, 30 tâches Inbox).
- **Hors périmètre ici** : les autres connecteurs (Jira/Planner/GitHub/GitLab —
  WP-0077) · le dispatcher `kizuna sync <outil>` (WP-0077).
