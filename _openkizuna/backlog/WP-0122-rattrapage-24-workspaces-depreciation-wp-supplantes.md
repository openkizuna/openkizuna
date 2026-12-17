---
wp_id: WP-0122
titre: "Le rattrapage des workspaces existants — commande okiz rattrapage (plan/sync, outillage seul, zéro écrasement) + l'audit de dépréciation des WPs supplantés (annule + pointeurs)"
statut: a-faire
priorite: haute
type: amelioration
phase: Suivi-Controle
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 15/12/2026 — demande utilisateur (verbatim : « sans "altérer" le "projet", faire un rattrapage sur les projets déjà là. (pour les remettre aux normes de ces nouvelles décisions) ») + note quotidienne 15/12 (verbatim : « Je veux donc la redécrire et que les WP qui disent le contraire soient cloturé, archivés, et pointés depuis ceux qu'on garde pour challenger mais en gardant à l'esprit qu'ils sont dépréciés ») + GO question 5 du plan (verbatim : « en wp »)"
créé: 2026-12-15
mis_a_jour: "2026-12-15 (périmètre vérifié : 24 workspaces détectés 15/12 — 22 github + 2 gitlab, tous avec registry/connexions.md)"
---

# WP-0122 — Le rattrapage des 24 workspaces + la dépréciation des WPs supplantés

## Objectif

Deux tâches, une seule passe : (1) **mettre les 24 workspaces existants aux normes des
décisions 15/12** (bootstrap v2 + lanceur mince v2) **sans altérer leurs données** ;
(2) **construire la liste des WPs du kit supplantés** par la redescription 15/12 et les
passer en `annule` avec pointeurs (la note 15/12 : « cloturé, archivés, et pointés depuis
ceux qu'on garde pour challenger mais en gardant à l'esprit qu'ils sont dépréciés »).

## Tâche 1 — `okiz rattrapage` (la commande)

- **2 temps** : **`plan`** (lecture seule — par workspace : ce qui est présent, la version du
  bundle qu'il pointe, le diff attendu avec les nouveaux templates) → **`sync`** (après GO —
  application, **annonce + confirmation par workspace**).
- **Périmètre d'écriture = UNIQUEMENT l'outillage du kit** dans le workspace :
  `bootstrap.ps1` / `bootstrap.sh` (template v2 — WP-0118) + `kizuna.ps1` / `kizuna.sh`
  (lanceur mince — le template évolué de WP-0117) + `opencode.json` **si absent** (création
  seule, jamais d'écrasement) + `.gitignore` (append des lignes manquantes, pattern
  bootstrap actuel).
- **JAMAIS** : `projet.md` · `_openkizuna/registry/*` (connexions partagée ou machine) ·
  les artefacts de phase (`01..05`) · les données utilisateur · `.opencode/` (déploiement
  harness = l'action dédiée du bootstrap, pas le rattrapage).
- **Zéro écrasement** : les fichiers existants sont **comparés** (diff affiché) ; un
  workspace a modifié son outillage → **signaler + proposer** (jamais forcer).
- **Périmètre vérifié 15/12** : 24 workspaces (22 github : 2ndb-configs · 2ndb-toolbox ·
  Agile-manifesto-in-ArchiMate · coffre-maintenance · commandschool · data-engineering-books ·
  fess · graphify · immich-go-pilot · moosh_be · msp-to-openproject · op-api · openkizuna (le
  kit lui-même — exclu du lot, c'est la source) · openpracticelibrary-fr · openproject ·
  pfso-content · rtbf · shell_bonjour · souhaits-famille · sp-obsidian · spo-scraper ·
  unofficial-work-structure-dictionary ; 2 gitlab : **openkizuna-ia4rtbf** (pilote) ·
  unofficial project data dictionnaries).
- **Ordre** : **pilote** `openkizuna-ia4rtbf` seul (diff → GO → sync → re-test du bootstrap
  v2) → **lot** github (21, le kit exclu) → **lot** gitlab (1) — GO par lot.

## Tâche 2 — l'audit de dépréciation des WPs

- **L'audit** : liste des WPs dont le contenu **dépasse** les décisions 15/12 (D1-D10) —
  candidats identifiés 15/12 : **WP-0039** (menu v1 — absorbé par WP-0121 ?) · **WP-0101**
  (portail configure 11 panneaux — la structure « 2 fichiers de démarrage » du 14/12 vs
  l'entrée unique du 15/12) · **WP-0108** (alias install — l'entrée change) · **WP-0043**
  (standalone — le harness est un slot) · les notes N-004/N-014/N-032 (le vocabulaire —
  tranchées par D1/D8, à passer `traitée`) · **la liste est à construire par l'audit**
  (WP par WP, pas la liste ci-dessus qui n'est qu'un point de départ).
- **La mécanique (décision D10 15/12)** : un WP supplanté → **`statut: annule`** (jamais
  `fait` — le travail n'a pas été livré, il est **supplanté** ; jamais suppression — règle
  du backlog) + **section « Supplanté par »** (pointeurs vers les WPs qui gardent la trace)
  + `mis_a_jour` datée. **« Archivés » = le statut `annule` + le pointeur** (le WP reste dans
  le backlog, lisible, la trace est conservée — la note 15/12 « pour challenger »).
- **La validation** : la liste est **proposée à l'humain** (1 passe de revue, WP par WP :
  « WP-0039 : absorbé par WP-0121 — annule ? ») — **GO WP par WP** (question 5 du plan :
  « en wp » = la tâche EST un WP, la **validation** reste humaine).
- **Les notes** (N-004/N-014/N-032) : le cycle `statut.md` s'applique (tranchées par D1/D8 →
  `traitée` + tag `archive`).

## Les critères de réalisation

- [ ] `okiz rattrapage plan` = la table des 24 (état actuel / diff attendu / action),
      lecture seule.
- [ ] Le pilote `openkizuna-ia4rtbf` sync'ed + re-testé (bootstrap v2 tourne dans le
      workspace, l'état re-s'affiche, le vocabulaire est v2).
- [ ] Les 23 restants sync'ed (2 lots, GO par lot) — **preuve** : `git status`/diff par
      workspace = **seulement** les fichiers outillage modifiés.
- [ ] La liste de dépréciation construite + validée + les WPs passés `annule` avec
      pointeurs « Supplanté par » + les notes traitées.
- [ ] **Parité PS + bash** de la commande (le rattrapage tourne des 2 côtés).

## Notes

- **Dépend** : WP-0118 (le template bootstrap v2 doit exister avant le sync) + WP-0117
  (le lanceur mince v2) ; intersecte : **WP-0020** (update kit depuis le projet — le
  rattrapage est la version batch multi-workspaces de cette logique) · **WP-0066** (le mode
  rattrapage portefeuille — même principe : annonce → GO → application, zéro écrasement) ·
  **12/12** (la migration WP-0112 `_meta` → `_openkizuna` = le précédent direct : migration
  par `git mv`, historique conservé, moteur multi-noms = zéro breaking).
