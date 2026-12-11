---
wp_id: WP-0097
titre: "Wizard racines (1/3) : relire la config existante, la présélectionner, ne jamais l'écraser + sélecteur de dossier + écho de la sélection"
statut: fait
priorite: haute
type: fix
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "test utilisateur du 06/12/2026 — 4 questions sur install.ps1 : « je ne comprends pas la première question » · « ça ne me dit pas qu'il y a déjà une config, et déjà des chemins » · « comment il a trouvé ce qu'il me propose ? » · « quand je clique sur Ajouter, il demande un chemin complet, il n'y a pas de browse »"
créé: 2026-12-06
mis_a_jour: 2026-12-06
---

# WP-0097 — Wizard racines : reprendre la config existante, et la rendre lisible

## Objectif

Le wizard `install.ps1` / `install.sh` (étape 1/3) **écrit** la config machine mais ne la **relit jamais** : à chaque relance il repart de zéro, n'affiche pas les racines déjà configurées, et peut les **écraser** (`racines = aucune`) si l'utilisateur valide sans rien sélectionner — alors que le script se dit « idempotent » et promet de « ne jamais écraser ». En plus, la liste proposée est opaque (voisinage de fichiers du kit, sans explication) et « A » n'offre qu'une saisie texte.

## Diagnostic (06/12, sur le code)

| Constat | Preuve |
|---|---|
| La config n'est jamais **lue** pour les racines | `install.ps1` l. 23-26 (détecte le **nom** du fichier), l. 326 + 335-347 (réécrit le bloc) ; `racines` n'apparaît qu'en **écriture** (grep : l. 326) |
| Asymétrie lecture/écriture | `assistant.ps1` **lit** `racines =` (l. 68-85) ; `install.*` ne le fait pas |
| Écrasement silencieux | `$sel` vide → `$rootsLine = "aucune"` (l. 321) ; `V` et Entrée sortent de la boucle sans avertir |
| Liste opaque | candidats = parent du kit + 2 ancêtres + **5 premiers voisins alphabétiques** (l. 98-127) — aucun rapport avec les projets réels ; aucun texte n'explique la règle |
| `1, A` ne fait rien pour le A | test `$s -like "A*"` sur la **chaîne entière** (l. 156) → le token `A` tombe dans la boucle numérique (l. 163-172) et est ignoré **en silence** (reproduit en test) |
| Aucun écho de la sélection | rien entre la saisie et le récapitulatif final |
| Pas de sélecteur de dossier | `Read-Host "  Chemin a ajouter"` (l. 157) — texte brut, pas d'autocomplétion Tab |
| `install.sh` : boucle cassée | `break` en fin de branche numérique (l. 160) → impossible d'ajouter un chemin **après** des numéros |
| `install.sh` : séparateur faux | `roots_str="${root_entries[*]}"` joint par **espace** (l. 265) alors que le parseur attend `" ; "` → 1 seule racine relue sur N |
| `install.sh` : chemin avec `;` | séparateur `,;` dans `IFS` (l. 150) → coupe un chemin contenant `;` |
| Parseur rigide | `Get-Racines` (assistant.ps1 l. 83) exige le suffixe ` (qualificatif)` : une ligne `racines = C:\x` écrite à la main est ignorée |

## Critères de réalisation

- [x] `install.ps1` + `install.sh` **relisent** `racines =` (+ `genere_le`) dans la config existante et l'**affichent** en tête (« déjà configurée le … », liste des racines)
- [x] Les racines existantes sont **présélectionnées** : relancer l'install ne perd rien
- [x] `V`/Entrée = **garder la sélection** ; `0` = vider **explicitement** (avec avertissement) ; jamais d'`aucune` implicite
- [x] **Écho de la sélection** après chaque saisie (« Sélection : … »)
- [x] `A` accepte `A <chemin>` **sur la même ligne** ; un chemin collé seul (`C:\…`, `/…`, `~/…`) est accepté tel quel (ligne entière = 1 chemin, espaces compris)
- [x] `install.ps1` : **sélecteur de dossier** natif (`FolderBrowserDialog`) avec **fallback texte** (session non interactive / host sans WinForms) — `install.sh` reste en texte (pas de dialogue sous Linux)
- [x] Tokens `A` traités dans la boucle de tokens (fin du bug `1, A` ignoré) + message explicite pour un token non reconnu / un index hors liste
- [x] Le contenu d'un dossier n'est **plus déversé** à chaque relance pour une racine déjà configurée (bruit : 27 lignes)
- [x] `install.sh` : séparateur `" ; "` correct, `break` corrigé (multi-tours), `;` retiré de `IFS`
- [x] `assistant.ps1` `Get-Racines` : tolérance pour une ligne sans qualificatif (parité à vérifier côté `assistant.sh`)
- [x] Textes d'aide alignés (`install.ps1` ASCII, `install.sh` accents) + `docs/install.md` §4 à jour
- [x] Syntaxe validée : parse AST PowerShell + `bash -n`
- [x] Validation terrain : relance réelle du 06/12 — l'écran affiche `deja configuree le 2026-12-03_09:41`, la racine `code\github (27 sous-dossiers)` et la `Selection` présélectionnée (verbatim utilisateur : « c'est chouette il montre les racines connues ») ; le reste du parcours est couvert par les 4 runs isolés

## Tests (06/12 — kit factice, hors config réelle)

| Run | Entrée | Attendu | Résultat |
|---|---|---|---|
| A (sh + ps1) | `Entrée` (garder) | racines existantes conservées, **pas** `aucune`, contenu non re-déversé | ✅ `racines = <racine existante> (…)` ; `'…' : déjà retenu (inchangé)` |
| B (sh + ps1) | `1, A <chemin>` | 2 racines (le `A` n'est plus ignoré) | ✅ `… ; … (vide)` |
| C | relecture par `get_racines` | 2 chemins (avant : 1 seul en sh) | ✅ 2 |
| D | `0` | vidage **explicite** + avertissement | ✅ `ATTENTION … passera à « aucune »` |

## Notes

- **Règle posée** : un wizard **idempotent** doit **lire avant d'écrire**. Toute étape qui réécrit un bloc de config doit d'abord afficher l'état courant (même famille que WP-0007/WP-0008 : « le wizard doit dire ce qu'il voit »).
- Le browse n'est pas une dépendance : `try/catch` + fallback, et **jamais** de code non ASCII dans `install.ps1` (contrainte l. 2 — Windows PowerShell 5.1 lit en ANSI).
- Décision : **ne pas** transformer le browse en dépendance de `install.sh` (pas de `zenity`/`kdialog`) — cohérence « sans dépendance externe ».
- **Trouvé au test** : `opencode --version` **avale l'entrée standard** quand elle n'est pas un terminal (reproduit : après l'appel, plus aucune ligne de stdin). Conséquence : un `install.sh` piloté par pipe/CI perdait **toutes** ses réponses. Sonde détachée (`</dev/null`) dans `install.sh` ; côté PS pas d'équivalent (`<` n'existe pas en PowerShell) — un run interactif n'est pas affecté.
- **Constat hors périmètre (à trancher, WP séparé)** : `assistant.sh` est **checkout en CRLF** sur Windows (`core.autocrlf=true`, aucun `.gitattributes`) → `bash -n assistant.sh` et `./assistant.sh` **échouent** en local (« syntax error near `$'\r'` »). Le code est sain (testé en LF). Fix proposé : `.gitattributes` avec `*.sh text eol=lf` + `*.ps1 text eol=crlf`, puis re-checkout des 2 fichiers.
- Suite possible (non tracée) : expliquer *pourquoi* chaque candidat est proposé (déjà fait par le qualificatif `(dossier du kit)` / `(1 niveau au-dessus…)`) et **trier** les voisins par « contient un projet » (signaux `.git` / `_meta/`) plutôt qu'alphabétiquement.
