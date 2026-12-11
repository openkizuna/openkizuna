---
wp_id: WP-0082
titre: "Bug : les commandes « Dans un projet » du help install ne tournent pas — le lanceur mince n'est déployé que par new/add, et l'épigraphe de l'install duplique le menu (update ≠ sync)"
type: fix
statut: a-faire
priorite: haute
phase: Exécution
roles: [cp]
sp_id: ""
op_id: "PROJET-249"
source: "session du 03/12/2026 — verbatim utilisateur : « bug : l'assistant me dit '-- Dans un projet (depuis le dossier du projet) -- statut / update / remark / commence <nom>' mais quand je suis dans le dossier je n'ai pas de commande assistant. Je dois faire quoi ? »"
créé: 2026-12-03
mis_a_jour: "2026-12-04"
op_id_num: "487955"
op_id_doublon: []
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-249
op_type: "? (?)"
op_statut: "?"
op_cree: "2026-12-03"
op_modifie: "2026-12-03"
---

# WP-0082 — Bug : les commandes « Dans un projet » introuvables

## Le bug (reproduit et diagnostiqué le 03/12)

Le **help que l'utilisateur voit** (fin de `install.ps1`, lignes 365-376 — **dupliqué**
dans `install.sh` ~343-352) annonce les commandes « Dans un projet ». Mais :

1. **L'épigraphe duplique le menu au lieu de pointer** : il recopie le menu du moteur
   (`assistant.ps1` `Show-Menu`) — il **dérive** : il dit `update` alors que la commande
   actuelle est `sync` (WP-0025 : « update est devenu sync »), il manque `menu`,
   `journal-watch`, `bootstrap`, `liste`, le détail de `add`, l'option `-doc` de `new`.
   La sortie du 03/12 (verbatim de l'utilisateur) = cette copie périmée.
2. **Les commandes « Dans un projet » n'existent que via le lanceur mince**
   (`tools/templates/lanceur-assistant.ps1/.sh` — délègue au bundle), et le lanceur
   est **seulement déployé par `new` et `add`** (`Deploy-Kit` étape 5). Un projet
   sans lanceur n'a pas de `.\assistant.ps1` — le help promet ce qui n'y est pas.

**Constat terrain 03/12** (scan des racines, `.assistant.config` local) :

| Projet | Lanceur PS/sh | bootstrap | connexions.md | connexions.local.md |
|---|---|---|---|---|
| projet-personnel-13 | oui (entrée pointeur, pas mince) | **non** | oui (sans `assistant_git`/`assistant_ref`) | **non** |
| commandeschool | oui (entrée pointeur) | **non** | oui (`kit_source:` — clé **non prévue** par le lanceur mince) | **non** |
| portefeuille-assistant | **non** | non | **non** | non |
| projet-personnel-3 | **non** | non | **non** | non |
| assistant-projet-pm2 (kit) | oui (le vrai moteur) | non | — | — |

→ Aucun des projets scannés n'est **MINCE complet** : le help de l'install est
promesse rompue sur cette machine.

## Correction (proposition `[À confirmer]`)

| # | Fix | Où |
|---|---|---|
| 1 | **L'épigraphe de fin d'install devient un pointeur** : « Menu natif : `.\assistant.ps1` (aucun arg = le menu complet, toujours à jour) » + au max les 2-3 conseils de démarrage (scan / new / commence) — **fin de la duplication** (la source unique du menu = `Show-Menu` du moteur) | `install.ps1` + `install.sh` (parité) |
| 2 | **Le lanceur mince + bootstrap + `connexions.md` + `connexions.local.md` deviennent réconciliables sur EXISTANT** : `sync` (ou `scan`) **propose** de compléter un projet qui a un marqueur d'assistant (projet.md / _meta/) mais pas le lanceur — ajout des absents seulement, **zéro écrasement** (le `assistant.ps1` **pointeur préexistant** est signalé, jamais remplacé) | `assistant.ps1` + `assistant.sh` (parité) — `Cmd-Sync` fait déjà la moitié (ajoute les lanceurs absents) : étendre à la **détection depuis le scan** + proposition |
| 3 | **Clés de config** : `connexions.md` standard = `assistant_git` / `assistant_ref` / `meta_folder` (+ machine : `assistant_local` dans `connexions.local.md`) — la clé `kit_source:` (projet-personnel-5) : accepter en compat OU corriger le fichier (signal `[À confirmer]`) | moteur + 1 fichier |

**Critères de réalisation** :
- [ ] Fin d'install : plus de liste de commandes copiée — pointeur vers `.\assistant.ps1`
- [ ] Réinstaller (`install.ps1`) sur cette machine → la sortie ne cite plus `update`
- [ ] `scan` (ou `sync`) **signale** les projets « marqueur sans lanceur » et **propose**
      la complétion (test : portefeuille-assistant + projet-personnel-3 passent à complets)
- [ ] Les 2 projets à lanceur préexistant (projet-personnel-13, commandeschool) : `connexions.local.md`
      créé (`assistant_local` = le kit local) — le délègue marche
- [ ] Parité PS + sh vérifiée (règle du kit)

## Affinités

- **WP-0039** (`menu` v1 — le menu natif) · **WP-0025** (projet mince — lanceur + sync)
- **WP-0013** / **WP-0004** (install : config transversale + wizard) · **N-024**
  (help : `install` = une autre commande — même famille de lisibilité) · **N-025**
  (install sur config existante : valeur actuelle/défaut — même surface, à lotter si GO)

## Notes

- **Règle de maintenance posée par ce bug** : le menu n'a **qu'une source**
  (`Show-Menu`) — tout affichage dupliqué des commandes = dérive garantie.
  Les conseils de contexte (fin d'install, sortie de `new`/`add`) **pointent**,
  ils ne recopient pas.
