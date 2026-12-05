---
wp_id: WP-0085
titre: "Ergonomie `statut` : prefix-match sans hésitation (second-cerveau → projet-personnel-13) + affichage de la table d'avancement propre (pas de Markdown brut)"
type: amelioration
statut: a-faire
priorite: moyenne
phase: Exécution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 04/12/2026 — verbatim utilisateur (3 points) : « quand je tape juste second-cerveau 0 hésitation tu sais du quelje parle, et l'autocomplete pourrait fonctionner » + « la table est pas tres belle :) » (sortie `statut projet-personnel-13` : la table « Avancement » affichée brute en Markdown — pipes `|`, gras `**`, `|---|---|` visibles) + « statut devrait proposer les commandes suggérées pour continuer (dans l'ordre de la checklist) »"
créé: 2026-12-04
mis_a_jour: 2026-12-04 (tranché 04/12 : **autocomplete = N1 + N2** (prefix-match + `statut ?` = liste des noms) — **N3 écarté** (TabCompletion2 = dépendance) — Point 3 : **périmètre = toutes les cases** du gate · **affichage = liste complète** · la sortie **se termine par la ligne de choix** `role | cadre | verdict | top3 | top8` (rectifié le jour même : « oh pardon je penseais top3 et top8 ») · **filtre INTERACTIF** (prompt `Read-Host` de fin de sortie, le filtre re-affiche la liste ; mode non-interactif/pipe : prompt omis, sortie pipeable `[À confirmer]`)
---

# WP-0085 — Ergonomie `statut` : prefix-match + table propre

## Point 1 — Le prefix-match sans hésitation

**Constat** : `statut second-cerveau` → « Projet 'second-cerveau' introuvable » + la liste (la liste
aide déjà — mais l'utilisateur veut **zéro friction** : `second-cerveau` doit juste
**marcher**, `projet-personnel-13` n'est pas ambigu).

**Proposition** : dans `Find-Project` (PS, ligne 131) / `find_project` (sh, ligne
118) — **le seul point de convergence** (statut + commence en bénéficient) :

1. **Match exact** (actuel) → sinon ;
2. **Prefix-match** (case-insensitive) sur les noms des projets (kit + racines) :
   - **1 seul candidat** → résolu, 1 ligne pédagogique : `→ projet-personnel-13 (prefix « second-cerveau »)` ;
   - **2+ candidats** → « ambigu — candidats : … » + liste (l'utilisateur complète) ;
   - **0** → le message actuel + la liste (inchangé).

**L'« autocomplete » — NIVEAUX TRANCHÉS 04/12 (utilisateur : « n1 + n2 ») : N1 + N2, N3
ÉCARTÉ** (gain marginal < dépendance externe + profile machine + parité sh impossible —
règle du kit « déterministe, sans dépendance ») :
- **N1 — prefix-match** (ci-dessus) : taper 4 lettres, Entrée → c'est fait ;
- **N2 — liste des noms** : `statut ?` (ou un préfixe ambigu) affiche **uniquement
  les noms** (copiables) — l'« autocomplete on demand » sans dépendance ;
- ~~N3 — vrai Tab-completion PowerShell~~ — **écarté 04/12** (TabCompletion2 = dépendance
  externe + profile machine + parité sh impossible).

## Point 2 — La table d'avancement propre

**Constat** : `Cmd-Statut` (PS ligne 582-594) fait `Write-Host $l.Trim()` sur les
lignes `| … |` de la section « 3. État de la phase » → le **Markdown brut** sort
dans la console (pipes, `**`, `|---|---|`, `☐`).

**Proposition** : **render** la table au lieu de la recopier :
- parser les cellules (`-split '\|'`), **supprimer le gras** (`**`), **ignorer la
  ligne de séparation** `|---|` ;
- **colonnes alignées** (largeur = max par colonne) — sortie type :

```
  Avancement :
  Phase            | Artefacts dus              | Fait                    | Check du gate
  Lancement        | PM2-01 · PM2-02 · PM2-03   | 1½/3 (PM2-01 fait …)    | ☐ RfP (checklist)
  Planification    | PM2-04 → PM2-16 (envisagés)| 0/?                     | ☐ RfE
  …
```

- `[À trancher]` : colonne « Fait » souvent longue — **tronquer à la largeur
  terminale** (ou 2ᵉ ligne en dessous) vs colonnes dynamiques larges ?
- **Parité PS + sh** (règle du kit) : le render sh = awk déterministe (ou `column -t`
  si dispo, sinon pad awk) — même sortie.

## Point 3 — Suggérer la suite, dans l'ordre de la checklist

**La checklist = les checklists de gate du bundle** (`methode/PM2/fr/checklists/gate-<RfX>.md` —
transposition du PM2-27, **lue dans l'ordre du fichier** : artefacts dus → décision & rôles →
cadrage → verdict). Identifiée 04/12 (lecture `gate-RfP.md` : l'ordre y est déjà codé).

**Mécanisme natif** (deterministe, sans IA) :
1. `statut` lit `phase` + `gate_suivant` du frontmatter → choisit `gate-<RfX>.md` **dans le
   bundle** (le projet est mince : la checklist vit dans le bundle, pointé par
   `connexions.local.md` — `assistant_local`/`kit_source` `[À confirmer] : les 2 clés ?`);
2. **parse les cases** `- [ ]` / `- [x]` dans l'ordre du fichier ;
3. chaque case « artefact » (PM2-0X) est **croisée** avec le frontmatter `statut:` du fichier
   correspondant dans `01 Lancement/…` du projet (`[x]` si `statut: fait`, reste `[ ]` sinon);
4. **sortie** : les items rouges **dans l'ordre** + **la commande/skill qui les remplit**
   (ex. projet-personnel-13 : `1° PM2-02 business case (en cours) — skill ap-pm2-02-cas-dusage-business-case`
   `2° PM2-03 charte — skill ap-pm2-03-charte-du-projet` …).

**Tranchés 04/12 (utilisateur, verbatim)** :
- **Périmètre = TOUTES les cases** du gate (artefacts + rôles + cadrage + verdict) —
  les non-artefacts affichés sans skill (juste le libellé) ;
- **Affichage = liste COMPLÈTE** (« partons sur liste complète, on fera un top si c'est trop »)
  — la sortie **se termine par la ligne de choix** (verbatim + **rectification 04/12** de
  l'utilisateur : « oh pardon je penseais top3 et top8 ») :
  `Si c'est trop, choisissez : role | cadre | verdict | top3 | top8` ;
- Les **choix** = filtres de la liste (segments des `gate-<RfX>.md` : `role` = « Décision &
  rôles » · `cadre` = « Cadrage » · `verdict` = « Verdict » · `top3` = les **3** premiers items
  rouges · `top8` = les **8** premiers items rouges) — **formule de passage tranchée 04/12 :
  INTERACTIF** (utilisateur : « interactif ») — la sortie finit par la ligne de choix, puis
  un **prompt** (`Read-Host`) : saisir `role`/`cadre`/`verdict`/`top3`/`top8` → le moteur
  **re-affiche la liste filtrée** ; `Enter` vide = retour à la liste complète. (Conséquence
  consignée : `statut` n'est plus strictement non-interactif — **uniquement en fin de sortie
  checklist**, jamais au milieu d'une lecture d'état ; **mode script/pipe** : si l'entrée
  n'est pas interactive (`-NonInteractive` / pipe), le prompt est **silencieusement omis**
  et la sortie reste pipeable `[À confirmer]`.)
- parité PS + sh (parse de la checklist = même logique des 2 moteurs).

## Critères de réalisation

- [ ] **N1** : `statut second-cerveau` → le statut de `projet-personnel-13` + la ligne `→ projet-personnel-13 (prefix)`
- [ ] `statut 2` (ambigu si 2+ projets commencent par « 2 ») → liste des noms (N2)
- [ ] **N2** : `statut ?` → la liste des noms des projets (copiables)
- [ ] `statut xxx` (aucun) → le message actuel + la liste (inchangé)
- [ ] La table « Avancement » sortie **sans pipes, sans `**`, colonnes alignées**
- [ ] `statut` affiche **la suite dans l'ordre de la checklist** (gate du frontmatter) + la
      commande/skill pour le 1ᵉʳ item rouge (test : projet-personnel-13 → PM2-02 en tête)
- [ ] **Prompt interactif de fin** : saisir `top3` (ou role/cadre/verdict/top8) → liste
      filtrée ; `Enter` vide → liste complète ; en mode non-interactif/pipe : pas de prompt
      (sortie pipeable)
- [ ] Parité PS + sh vérifiée (mêmes sorties)

## Affinités

- **WP-0039** (menu natif — la surface) · **WP-0024** (la liste des projets) ·
  **N-014** (menu `assistant.ps1` : le vocabulaire et l'ergonomie du menu)
- **WP-0082** (même session : les commandes du help — l'ergonomie d'ensemble
  du moteur natif)
