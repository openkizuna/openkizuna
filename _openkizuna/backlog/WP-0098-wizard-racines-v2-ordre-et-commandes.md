---
wp_id: WP-0098
titre: "Wizard racines v2 : ordre question → explication → état → dossiers repérés → commandes nommées (rescan / browse / ajout / ignore / fin / create)"
statut: a-faire
priorite: haute
type: amelioration
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 06/12/2026 (verbatim) — « est-ce qu'il n'est pas logique de d'abord montrer la question (1/2 où sont les projets ?), expliquer, puis montrer ce qui est déjà configuré ; puis montrer en disant “dossiers repérés” ; et dire “rescan, browse, ajout chemin, fin, ignore” » + décision 07/12 : **renommage install → setup** groupé ici (phase 2 du choix « setup en 2 temps » — journal 026)"
créé: 2026-12-06
mis_a_jour: "2026-12-10 (nom cible du renommage remis en cause : « setup » (07/12) → le portail d'entrée s'appelle maintenant `configure` (10/12, WP-0101) — le wizard machine garde `install` tant que non tranché ; voir WP-0101) — 2026-12-12 (session 12/12, utilisateur verbatim) : **explication des candidats par panneau interactif** — quand l'utilisateur choisit un numéro de candidat, le wizard affiche d'abord un court texte explicatif (rôle du kit = dispatcher + centre documentaire ; la détection cherche les espaces de travail / dépôts de fichiers ; un dossier parent qui contient plusieurs espaces suffit), puis reprend la sélection ; la détection par signaux reste la fondation) — **tranchement 032** : le texte du panneau = **formulation d'écran** (pas le positionnement définitif — la doc « pourquoi » garde ses formulations) · le **panneau reste dans ce WP** (implémenté avec la v2) ; texte verbatim consigné en § « Le panneau d'explication »"
---

# WP-0098 — Wizard racines v2 : l'ordre de l'écran et un vocabulaire de commandes

## Objectif

Le wizard 1/3 (corrigé en WP-0097) **contient** la bonne information mais la **présente dans le mauvais ordre** : il ouvre sur `Config : …` / `Racines deja retenues :` alors que l'utilisateur n'a pas encore lu **la question**. Et son vocabulaire (`A`, `0`, `V`, numéros) demande d'apprendre des sigles au lieu de nommer les actes.

Cible : **question → explication → état actuel → dossiers repérés → commandes nommées**.

## Écran cible

```
1/2 - Où vivent tes projets ?  (les racines)
 Une racine = un dossier qui CONTIENT des projets (1 projet = 1 sous-dossier).
 Rien n'est déplacé : le kit s'en sert pour scan / liste / new.

 Déjà configuré (2026-12-03) :
   [x] C:\...\code\github              (27 sous-dossiers, 11 projets)

 Dossiers repérés :
   1) C:\...\code                      (7 sous-dossiers, 6 projets)
   2) C:\...\SynologyDrive             (33 sous-dossiers, 9 projets)
   3) C:\...\code\gitlab               (3 sous-dossiers, 2 projets)

 Commandes : 1 2 3 = cocher/décocher · rescan [tout] · browse · ajout <chemin>
             ignore <n> · fin · create        (? = aide)
>
```

### Le panneau d'explication (032 — tranché 12/12)

Quand l'utilisateur **choisit un numéro de candidat**, le wizard ouvre **d'abord un
panneau court** qui explique la détection, puis reprend la sélection. **Le texte du
panneau est fourni par l'utilisateur (verbatim 12/12)** :

> « Ici on est dans le **dispatcher** et le **centre documentaire**. On va commencer par
> chercher tous les dossiers qui contiennent un **espace de travail**, un **dépôt de
> fichier**. Si vous avez un dossier qui contient plusieurs de ces espaces, ça sera
> suffisant. »

**Tranchement 032 (question 12/12, options validées)** :
- **C'est une formulation d'écran** (le panneau du wizard) — **pas** le positionnement
  définitif du kit : la doc « pourquoi » / README « Et l'assistance dans tout ça ? »
  **garde** ses formulations actuelles (on ne fige pas le positionnement sur un texte d'UI).
- **Le panneau reste dans ce WP (WP-0098)** — implémenté avec la v2 complète, pas séparément.
  (Le « dispatcher + centre documentaire » n'est **pas** transposé dans la doc produit.)

## Commandes

| Commande | Sens | Détail |
|---|---|---|
| `<numéros>` | cocher/décocher un dossier repéré (ou déjà configuré) | l'écho `Sélection : …` suit chaque saisie (WP-0097) |
| `rescan` | **relancer la détection** des dossiers repérés | périmètre par défaut : ancêtres du kit + racines configurées + `~` (profondeur limitée) ; `rescan tout` = disque entier, **avec confirmation** et affichage progressif |
| `browse` | **naviguer** pour trouver un dossier à scanner | `FolderBrowserDialog` (déjà en place, WP-0097) ; le dossier choisi passe en `repéré` **et** coché |
| `ajout <chemin>` | prendre un chemin **à scanner** (sans passer par la liste) | accepte un chemin collé seul ; le chemin devient une racine candidate |
| `ignore <n>` | **ignorer** un dossier repéré | doit **persister** (`racines_ignorees =` dans la config machine) — sinon il revient à chaque relance |
| `fin` | on est content de la liste | écrit la config (remplace `V`/`Entrée`) |
| `create` | **créer** un nouveau projet | demande le **nom** + la **racine** (parmi la sélection), puis délègue à la logique de `kizuna new` — après écriture de la config |

## La détection (« dossiers repérés ») — ce qui est proposé aujourd'hui vs demain

**Aujourd'hui (WP-0008)** : géométrie pure — dossier du kit + 2 ancêtres + 5 voisins alphabétiques. Défendable mais opaque : aucun rapport avec les projets réels (verbatim 06/12 : « comment il a trouvé ce qu'il me propose ? »).

**Demain** : on ne propose **pas des projets, on propose leurs PARENTS** (une racine = un dossier qui *contient* des projets). Algorithme proposé :

1. **Signaux de projet** par dossier : `.git` · `projet.md` · `_meta/` · `package.json` / `pyproject.toml` / `pom.xml` / `Cargo.toml` · `.obsidian/` (coffre) · `.vscode/` (workspace) · `AGENT-projet.md` (kit PM²).
2. **Agrégation** : chaque dossier qui **contient ≥ 2 enfants** porteurs d'un signal devient **candidat racine**, noté `(n sous-dossiers, k projets)`.
3. **Tri** : par nombre de projets décroissant, puis par proximité du kit.
4. **Exclusions** : `.git`, `node_modules`, `vendor`, `.venv`, `dist`, `build`, corbeilles ; + la liste `racines_ignorees`.
5. **Coût** : profondeur bornée (défaut 3), sortie **progressive** (« 128 dossiers vus… »), interruption possible ; `rescan tout` = disque entier, confirmation explicite.

## Décisions à trancher

| # | Question | Position assistant |
|---|---|---|
| 1 | `1/2` ou `1/3` ? | **Pour `1/2`** : opencode n'est pas une étape, c'est un prérequis vérifié en silence (installé ? sinon proposer). L'étape 2 = connexions. |
| 2 | `create` crée-t-il un **projet** ou une **racine** (dossier neuf) ? | **Pour le projet** (verbe demandé), mais **délégué** à `kizuna new` — le wizard ne réimplémente pas la création. |
| 3 | Périmètre par défaut de `rescan` | **Pour borné** (ancêtres + racines + `~`, profondeur 3) ; `rescan tout` seulement sur demande (coût + bruit). |
| 4 | Où persiste `ignore` ? | **Pour la config machine** (`racines_ignorees =`), pas un fichier séparé (1 seul endroit à sauvegarder). |
| 5 | Garder les sigles `A` / `0` / `V` ? | **Pour les garder en alias** (`A`=`ajout`, `V`=`fin`, `0`=tout décocher) — muscle memory des runs précédents. |
| 6 | Parité `install.sh` | **Pour** la même grammaire ; `browse` = saisie texte (pas de dépendance graphique). |

## Critères de réalisation

- [ ] Ordre de l'écran : question → explication (3 lignes) → `Déjà configuré` → `Dossiers repérés` → `Commandes`
- [ ] Les racines déjà configurées apparaissent **dans** la liste, cochées (plus de doublon avec la section « déjà configuré »)
- [ ] Détection par signaux + agrégation sur le parent + tri par nombre de projets + exclusions
- [ ] `rescan` (borné) / `rescan tout` (confirmé) / `browse` / `ajout <chemin>` / `ignore <n>` (persistant) / `fin` / `create`
- [ ] Alias `A`, `V`, `0` conservés ; `?` affiche l'aide
- [ ] **Panneau d'explication** (032) : au choix d'un numéro de candidat, afficher le texte verbatim (dispatcher + centre documentaire / espaces de travail / dépôt de fichier / un parent suffit) **avant** de reprendre la sélection — formulation d'écran seulement (pas de transposition doc)
- [ ] Parité `install.ps1` (ASCII) + `install.sh` ; parse AST + `bash -n` + runs isolés comme WP-0097
- [ ] `docs/install.md` §5 à jour
- [ ] **Rénommage `install` → `setup`** (décision 07/12, journal 026 — phase 2 du choix « setup en 2 temps ») : `setup.ps1` / `setup.sh` (git mv), ~60 références dans les docs/README/`_meta` (hors WP faits = historique), bandeau + `docs/install.md` → `docs/setup.md` à décider ; le texte « SETUP — re-lançable à volonté » est **déjà en place** (phase 1, 07/12)

## Notes

- Suite directe de WP-0097 (même écran, même famille de bugs) : la **reprise** est faite, l'**ordre** et le **vocabulaire** restent.
- Le coût du `rescan tout` sur une machine SynologyDrive peut être de plusieurs minutes → **jamais** par défaut, et jamais bloquant sans affichage.
- `create` suppose que la config est écrite **avant** l'appel : ordre = `fin` implicite, puis `kizuna new`.
