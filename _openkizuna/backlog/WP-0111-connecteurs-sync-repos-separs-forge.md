---
wp_id: WP-0111
titre: "Connecteurs de sync en repos séparés sur la forge — 1 outil = 1 plugin = 1 repo (brique 2 de l'architecture modulaire) — migration d'op_sync en 1ʳᵉ"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 11/12/2026 — verbatim utilisateur : « il y a l'architecture de modularité de l'assistant qui doit venir. Donc le fait que ces outils d'import, export, synchro de mon assistant vers les autres outils, ne devraient peut-être pas être tous dans le bundle initial de l'assistant, mais chaque fois dans des repos séparés sur la forge. Github ici, puisque c'est bien du libre. Et la fork c'est GitHub → GitLab, la fork avec la config propre à votre organisation » + GO utilisateur (question 11/12) : migrer op_sync — 1 outil = 1 repo"
créé: 2026-12-11
mis_a_jour: 2026-12-11
---

# WP-0111 — Les connecteurs de sync en repos séparés sur la forge (brique 2)

## Objectif

Poser la **brique 2 de l'architecture modulaire du kit** : les **outils
d'import/export/sync** (connecteurs vers les outils des participants) ne vivent **pas
dans le bundle initial** de l'assistant — **chaque connecteur = son propre repo sur la
forge** (1 outil = 1 plugin = 1 repo). La **brique 1** (11/12, WP-0110) = le contenu
sous licence en repo **local sans forge** ; la brique 2 = les connecteurs en repos
**sur la forge** (libre → **GitHub** ; préconfig de votre organisation → **fork GitLab**, flux
unidirectionnel 17/11 : jamais de remontée).

## Les tranchés (11/12)

- **1 outil de sync = 1 repo sur la forge** (GO utilisateur, question 11/12) — le
  bundle ne garde **zéro connecteur** (aucune exception) ; la migration d'**`op_sync`**
  (déjà dans `tools/` du bundle) est le **1ᵉʳ pas** = le pattern à établir.
- **La confirmation du ressenti utilisateur (11/12)** : « le besoin d'avoir une
  **architecture commune** à tous les plugins d'intégration de l'assistant dans un
  autre outil, **et de distinction** » — l'architecture commune = le **contrat de
  connecteur** (WP-0077, la doc source unique) ; la distinction = chaque plugin est
  autonome (son repo, sa **recette API** par outil — jamais dans le bundle central).
- **Nommage des repos** `[À confirmer]` : candidats `sync-<outil>` /
  `auxiliaire-sync-<outil>` — lié à la **cascade du nom** (journal 023 / WP-0063) :
  rien n'est figé avant le nom canonique de l'auxiliaire.

## Critères de réalisation

- [ ] **Migration d'`op_sync`** dans son **propre repo GitHub** (MIT, pattern du kit) :
      `tools/op_sync/` + le **skill** `ap-op-sync` + le mode d'emploi ; zéro
      dépendance vers le bundle (déjà isolé — WP-0074 « prêt au passage en plugin »).
      Le bundle ne garde que le **slot** : la **notice** (comment brancher, ce que le
      plugin attend) + le **contrat de connecteur** qui s'applique.
- [ ] **La recette votre organisation sort du repo public** (bonus N-023, 03/12 : zéro référence
      votre organisation dans le repo public) : le **BIG-IP APM** / `projet.example.org` / PROJET du
      README `op_sync` (aujourd'hui dans le README **public** — violation en cours)
      part **côté GitLab** (la fork) ; le repo public ne porte que le **générique**.
- [ ] **Les capacités = machine** (config 2 couches, 06/12) : la machine déclare les
      connecteurs installés (emplacement + version) ; le **dispatcher**
      `assistant sync <outil>` (WP-0077) **route vers l'emplacement déclaré** — il ne
      connaît pas le contenu du plugin ; capacité absente = outil **indisponible
      signalé** (jamais de skip silencieux).
- [ ] **Liste au panneau « plugins » de `configure`** (décision 10/12) : les
      connecteurs sont listés/installés comme les plugins de la brique 1 (même UI,
      même détection par config machine).
- [ ] **Le pattern est prouvé avant `sp_sync`** : la migration op_sync = la
      démonstration (licence, slot, notice, capacités machine, dispatcher) — **`sp_sync`
      (WP-0096) naît directement dans son propre repo** (plus de `tools/sp_sync/`
      dans le bundle — le WP est amendé en conséquence).
- [ ] **L'ordre d'exécution** du track (remplace l'ordre 06/12 pour le 3°) :
      **1° contrat** (inchangé) → **2° migration op_sync** (le pattern) →
      **3° sp_sync** (le 2ᵉ cas réel, dans son repo) → **4° bibliothèque par diff**
      des 2 implémentations réelles → **5° dispatcher + panneau « plugins »**.
      (Le **worktree** (règle 11/12, v27bq) porte le track de longue haleine : la
      migration + le contrat ne se font **pas** sur la branche d'une autre session.)

## Notes

- **Les 2 briques, un pattern** : brique 1 (WP-0110) = contenu sous licence, repo
  **local sans forge** (jamais redistribué) · brique 2 (ce WP) = connecteurs, repos
  **sur la forge** (GitHub libre + fork GitLab votre organisation) · **commun** : 1 contenu =
  1 plugin = 1 unité (dossier ou repo) + le kit public ne porte que le **slot**.
- **Affinités** : WP-0077 (parent du track : contrat + config 2 couches + dispatcher +
  bibliothèque) · WP-0074 (l'outil OP — le pattern « 1 dossier autonome ») ·
  WP-0095 (le track md = source + push/pull) · WP-0096 (connecteur SP — amendé :
  naît dans son repo) · WP-0110 (brique 1 — le pattern commun) · WP-0030
  (connecteurs de synchro) · WP-0031 (portabilité OpenProject) · décision 17/11
  (politique du fork unidirectionnelle) · N-023 (zéro référence votre organisation dans le public).
- **Forge des repos connecteurs** : l'**org GitHub `openkizuna`** (créée 13/12, journal 035) — le core `openkizuna/openkizuna` y vit déjà (transfert depuis `Moosh-be`) ; les repos connecteurs naîtront `openkizuna/<connecteur>` (1 outil = 1 repo).
- **Reste à trancher** : nom des repos (cascade du nom — sous l'org `openkizuna/…`) · clé de config machine pour
  les connecteurs (à l'instar de WP-0110) · le sort de `tools/op_sync/` dans le
  bundle après migration (suppression vs notice seule — position : **notice seule**,
  le code sort).
