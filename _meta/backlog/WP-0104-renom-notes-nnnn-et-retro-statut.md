---
wp_id: WP-0104
titre: "Notes : N-NNN dans le nom (N-035) + rétro-application du statut aux notes actives (N-034) — renommage en UNE passe"
statut: fait
priorite: moyenne
type: fix
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "notes N-035 + N-034 (journal 2026-12-07, points 10 et 9) — GO tranchage 08/12 (N-035 P1 = (a) « clairement a, pas besoin de nn » ; P2 = « ok pour grouper avec 034, pour moi c'est go validé »)"
créé: 2026-12-08
mis_a_jour: 2026-12-10
---

# WP-0104 — Nom des notes : `N-NNN` dans le nom + rétro-application du statut (groupé N-034 + N-035)

## Objectif

Une **seule passe de renommage** du dossier `notes en vrac/` qui pose, en même temps, les
deux règles de nommage tranchées 08/12 — pour ne renommer **qu'une fois** :

1. **N-035 (forme du nom)** : `N-NNN` **remplace `NN`** → `AAAA-MM-JJ--N-NNN--statut--slug`
   (le segment `NN` local-au-jour **sort** — la clé `N-NNN` est unique globalement, elle fait
   le travail de `NN`).
2. **N-034 (rétro-application)** : le **statut** entre dans le nom des notes **actives**
   antérieures au 07/12 (position IA (c) — périmètre à confirmer à l'exécution, cf. Note 5).

Le nom devient fiable pour trier : date · clé · statut · slug — sans ouvrir le frontmatter.

## Règles du renommage

- **Schéma cible** : `AAAA-MM-JJ--N-NNN--statut--slug.md` (4 segments, doubles tirets — règle
  N-027, segment `NN` remplacé par `N-NNN`).
- **`statut`** = le `statut:` du **frontmatter** (source de vérité), segment minuscules-traits
  **translittéré** (sans accents — N-027 P3, GO 07/12 : `classee` · `en-cours` · `traitee` ·
  `ecart`).
- **`N-NNN`** = le `note:` du frontmatter (jamais réutilisé — clé stable, règle 07/12).
- **Le slug reste** tel quel (pas de réécriture de texte — le minimum).
- **Jamais d'écrasement** : le renommage est un `Move-Item` (le dossier est **gitignoré**
  depuis la décision 05/12 — plus de `git mv`) ; si une cible existe déjà, **s'arrêter et
  signaler**, pas écraser.

## Critères de réalisation

- [x] **Règle écrite** : `notes en vrac/README.md` §Nommage (segment `N-NNN` remplace `NN` ;
  le statut dans le nom pour les notes créées après la règle + les actives rétro-appliquées)
  + le `statut.md` (la ligne « l'IA renomme à chaque transition » tient) + le skill
  `ap-notes-en-vrac` (§Nommage) — **une** passe sur la règle (N-027/N-034/N-035 même ligne).
- [x] **Renommage de tout le dossier** (notes `AAAA-MM-JJ*.md` — journaux `AAAA-MM-JJ.md`
  **et** registres **in touchés**) au schéma cible.
- [x] **Réparation des liens** : les journaux `AAAA-MM-JJ.md` (table de dispatch) + toutes
  les notes/WPs/fichiers qui citent l'ancien **chemin** d'une note (recensement par
  `Select-String` sur les noms anciens avant de bouger quoi que ce soit).
- [x] **Vérification** : 0 fichier `AAAA-MM-JJ--NN--` (ancien format) restant · 0 lien mort
  vers un ancien chemin · le dossier reste triable par nom (date → N-NNN).
- [x] **Frontmatter inchangé** sauf `mis_a_jour` si besoin — le corps n'est **pas** réécrit.

## Exécution

### Passe du 10/12 (GO 09/12 — N-043, périmètre « avant le 07/12 » + ad-hoc des 07/12–08/12)

- **45 notes** passées au schéma cible `AAAA-MM-JJ--N-NNN--statut--slug` (01/12 → 09/12,
  N-001 → N-045 — **tout le dossier**, plus que le périmètre minimum « avant le 07/12 » :
  le geste était déjà amorcé en tranche `NN`, corriger au complet dans le même passage
  = ne renommer qu'une fois, comme prévu par le WP) ; **0 écrasement** (chaque `Move-Item`
  refusé si la cible existe).
- **Écarts corrigés dans la même passe** : 32 noms portant le résidu `--n-cours--` du
  renommage intermédiaire + 4 noms encore accentués (`classée` / `traitée` → `classee` /
  `traitee`) + 16 noms dont le segment `statut` ne correspondait pas au frontmatter.
- **Liens réparés** : les 5 journaux qui avaient des tables (01/02/03/07/08) — 0 lien
  mort au contrôle final ; **WP-0103** + **WP-0105** (citations de chemin dans `source:`
  / §Notes) — cette passe.
- **Règle écrite** : README §Nommage · `statut.md` · skill `ap-notes-en-vrac` (3 points :
  le schéma du type 2°, la création au dispatch, §Nommage + limites).
- **Reste à faire** :
  - les notes **N-027** (P2 « go pour tout renommer ») · **N-034** · **N-035** passent
    `traitée` + tag `archive` **quand ce WP est fait** — le WP n'est pas encore fait :
    reste à **clôturer** (fiche + WPs liés) ;
  - le critère « 0 fichier `AAAA-MM-JJ--NN--` restant » est **vrai** (0 anormal).

## Notes

- **Groupement** : N-035 + N-034 = **un seul renommage** (la décision humaine, 08/12) — les
  deux notes passent `traitée` (+ tag `archive`) **quand ce WP est fait**.
- **Le « 30 notes »** de N-035 : le dossier a grossi depuis (N-033 → N-040) — **compter au
  moment de l'exécution**, pas en dur ici.
- **Automatisation** : le geste est déterministe (recensement + renommage + réparation des
  liens) → **commande native** si possible (`assistant.ps1` / script `tools/`) ; sinon
  exécution scriptée à la main en respectant le protocole (zéro écrasement). Signalé :
  c'est un bon candidat à la toolbox second-cerveau.
- **Dépendances** : aucune (WP-0098/WP-0101 ne touchent pas ces fichiers).
- **Conflit de numérotation à connaître** : le `NN` qui sort du **nom** reste dans le
  `source:` du frontmatter (« point N du journal ») — les deux ne se confondent plus
  (c'est le but).
- **À confirmer à l'exécution (le seul point ouvert)** : le **périmètre N-034** — position
  IA **(c)** : rétro-application **aux notes actives seulement** (`classée` / `en-cours`) ;
  les `traitée`/`ecart` gardent leur nom d'origine (renommer une archive = casser des liens
  pour un gain nul). Si (c) : le critère « 0 fichier ancien format » devient
  « 0 fichier ancien format **actif** ».
