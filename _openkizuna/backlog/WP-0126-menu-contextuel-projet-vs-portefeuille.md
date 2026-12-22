---
wp_id: WP-0126
titre: "kizuna (sans arg) — le menu est CONTEXTUEL : dans un projet = les actions projet uniquement (plus les commandes portefeuille en section pointeur)"
type: amelioration
statut: fait
priorite: moyenne
phase: Execution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 22/12 (cas réel : un projet de test externe — nom masqué, repo publique) : le lanceur mince d'un projet (<projet>/kizuna.ps1) delegue au bundle sans arg -> le menu complet est affiche, dont les actions PORTEFEUILLE (scan, liste, new, add, install) qui n'ont aucun sens depuis un dossier projet. Verbatim porteur : « Je suis dans un rep qui est 'un dossier projet'… je ne vois pas pourquoi il y a Configure, parce que Configure c'est une action de OpenKizuna, donc dans le corps. Ici, je doit juste avoir un lanceur pour gerer le projet courant. »"
créé: 2026-12-22
mis_a_jour: "2026-12-22 — fait (Win kizuna.win.ps1 + Unix kizuna.sh en miroir + doc install + testé sur le projet de test)"
---

# WP-0126 — le menu sans arg est contextuel (projet vs portefeuille)

## Objectif

`kizuna` **sans argument** (= `?`) affiche aujourd'hui **le même menu statique** partout :
les 2 sections (« Gérer les projets » + « Dans un projet »). Depuis un **dossier projet**
(ou via le **lanceur mince** d'un projet, qui délègue au bundle sans ajouter d'arg), les
commandes **portefeuille** (`scan`, `liste`, `new`, `add`, `install`) n'ont **pas de sens** —
elles appartiennent au **corps du kit** (le bundle). Le menu doit devenir **contextuel** :

- **dans un projet** (`Test-ProjectDir` / `is_projet` du CWD — le **même test** que
  `menu` WP-0039) → **les actions projet uniquement** (statut, sync, bootstrap, modules,
  remark, commence, menu, journal-watch, `?` pour le menu complet) + **1 ligne pointeur**
  vers le bundle pour les commandes portefeuille ;
- **hors projet** (racine du kit, `~/bin`, …) → le menu **complet actuel** (les 2 sections),
  inchangé.

## Critères de réalisation

- [x] **Win** (`kizuna.win.ps1`) : `Show-Menu` factorisé en 3 fonctions
  (`Show-Menu` = dispatch sur le CWD ; `Show-Menu-Projecte` = la section projet + le
  pointeur ; `Show-Menu-Kit` = le menu complet actuel). Aucune suppression de commande :
  `scan`/`liste`/`new`/`add`/`install` continuent de **fonctionner** depuis un projet
  quand elles sont **invocées explicitement** (l'annonce du périmètre, pas le refus —
  l'esprit WP-0106). ASCII pur.
- [x] **Unix** (`kizuna.sh`) : miroir exact (`show_menu` / `show_menu_projet` /
  `show_menu_kit`, `is_projet` + accents conservés).
- [x] **Header d'usage** des 2 scripts : la ligne `? / (aucun arg)` documente la
  contextualité (« dans un projet : le menu projet (WP-0126) »).
- [x] **doc** : `docs/install.md` — la ligne `? / (aucun arg)` de la table du menu natif.
- [x] **Le cas testé** : lancé depuis le dossier du projet de test (chemin omis, repo externe)
  → menu projet uniquement (pas de `scan`/`liste`/`new`/`add`/`install`), avec le pointeur
  vers le bundle ; lancé depuis un dossier **non projet** → le menu complet des 2 sections.

## Notes

- **Périmètre** : la seule entrée concernée = **aucun argument** (et `?`, qui affiche le
  menu complet par définition). Le **wizard** de commande inconnue (WP-0106) est **inchangé** :
  il propose les actes selon le contexte de l'erreur, pas selon le CWD.
- **Le lanceur mince** (`tools/templates/lanceur-openkizuna.ps1`) n'est **pas modifié** :
  il délègue au bundle, et c'est le **moteur** qui rend le menu contextuel (source unique —
  la logique vit une seule fois dans le bundle).
