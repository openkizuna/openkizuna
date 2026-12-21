# Installation - le marteau (opencode) + le coffre (Obsidian) + le menu natif (kizuna.win.ps1 / .sh)

> Par défaut : **opencode** (agent IA) + **Obsidian** (coffre Markdown).
> Les deux sont interchangeables : n'importe quel **agent qui lit un dossier de Markdown** (opencode, Claude Code, gemini-cli…) + n'importe quel **gestionnaire de notes Markdown** (Obsidian, Logseq, VS Code…). Ici on installe la pile par défaut.

## 1. Le coffre — Obsidian

1. Installer **Obsidian** (<https://obsidian.md>) — gratuit pour usage perso.
2. **Créer un vault** : « Open folder as vault » → le dossier qui contiendra tes projets (ex. `C:\vault` ou un dossier git).
3. **Aucun plugin requis** par l'assistant (tout est Markdown + frontmatter). Optionnel recommandé :
   - **Templater** ou **Core Templates** : pour cloner le squelette d'un projet mince en un clic (§ prise-en-main §6).
4. (Recommandé) mettre le vault **sous git** (`git init`) → chaque projet est versionné.

## 2. Le marteau — opencode

1. Prérequis : **Node.js ≥ 18** (<https://nodejs.org>).
2. Installer opencode (global) :

   ```bash
   npm install -g opencode-ai
   ```

3. Vérifier :

   ```bash
   opencode --version
   ```

4. Se connecter (première fois) : `opencode /login` (ou configure ton provider/LLM).
5. **Lancer dans un projet** :

   ```bash
   cd <vault>/projects/Mon-Projet
   opencode
   ```

6. (Optionnel) dans `opencode.json` du projet ou du vault : autoriser l'écriture dans le dossier projet.

> **Projet mince (WP-0025)** : le `opencode.json` du projet pointe sur l'`AGENT-projet.md` **du bundle** (chemin absolu) + la copie machine de l'harness vit **dans** le projet (`.opencode/` — créée par `sync` / `bootstrap`). Le projet ne porte pas lui-même le protocole.
>
> **Pourquoi « le marteau » ?** l'agent est l'outil qui frappe : il ne contient pas la connaissance du projet — **c'est le dossier projet (la data) + le bundle (l'outillage) qui la contiennent**. Changer de marteau ne change rien au projet.

## 3. Le menu natif - `kizuna.win.ps1` / `kizuna.sh` (sans IA)

> **Principe** : *tout ce qui est faisable sans IA, se fait sans IA.* Le script natif (sans dépendance, aucun package) fait le travail **déterministe** ; l'agent ne raisonne que pour conduire, écouter, décider.

À la racine du **bundle** :

- Windows : `.\kizuna.win.ps1 <cmd>` (PowerShell 5.1+ / pwsh, ASCII pur)
- macOS / Linux : `./kizuna.sh <cmd>`

| Commande | Nature | Ce qu'elle fait |
| --- | --- | --- |
| `scan` | déterministe | les projets des racines : 3 buckets (assistés **mince / copie complète** · pourraient · sans signal) + signaux + phase/gate |
| `statut <projet>` | déterministe | phase + gate + rôles + tickets + tableau d'avancement |
| `new <nom> [racine] [-doc]` | déterministe | crée un projet **MINCE** (doc `projet.md` + le dossier kit `_openkizuna/` neuf : l'état + `01..05`, config de connexion, lanceur mince, bootstrap — `projet.md` pré-rempli) · **`-doc`** = projet sans code : seul le dossier kit est créé (fiche + squelette + `01..05`), l'outillage n'est pas déployé — à compléter plus tard avec `add` · **la destination exacte est affichée + confirmée avant de créer** (`<racine>/<nom>` — WP-0125 ; mode non interactif : affichage seul, sans question) |
| `add <dossier>` | déterministe | ajoute l'assistant (mince) à un projet existant — **jamais d'écrasement** (le pré-existant est signalé et ignoré) |
| `sync [--force-harness]` *(depuis un projet)* | déterministe | (remplace `update` — WP-0025) vérifie le **bundle** (version, `assistant_ref`) + déploie le **harness opencode** du projet (`.opencode/` + `opencode.json`, zéro écrasement). Chemins écrits en `C:/...` (lisibles PS + bash + opencode) |
| `bootstrap` *(depuis un projet)* | déterministe | (ré)installe le bundle sur **cette machine** : `pointer` / `chercher` / `installer` + harness — **sans IA**, annonce + confirmation avant chaque action. C'est ce que le lanceur mince d'un projet sync chez un tiers déclenche si le bundle est introuvable |
| `commence <nom>` | handoff IA | ouvre opencode dans le projet — l'agent prend le relais (mode B/C) |
| `menu` | déterministe | les actions à envisager **AU VU DE L'ÉTAT** (WP-0039) : dans un projet = état (phase, gate, avancement, `[À confirmer]`, rôles, WPs, git) + actions proposées ; hors projet = portefeuille (projets des racines + état du gate) |
| `?` / (aucun arg) | — | le menu — **contextuel** (WP-0126) : dans un dossier projet = les **actions projet** uniquement (+ pointeur vers le bundle pour les commandes portefeuille, qui restent invocables explicitement) ; hors projet (kit, `~/bin`) = le menu **complet** (toutes les commandes) |

> **Projet mince (WP-0025)** : le projet ne contient **que** la doc + la config de connexion (`_openkizuna/registry/connexions.md` partagée, `connexions.local.md` machine gitignorée) + le lanceur mince + le bootstrap. L'outillage (templates, checklists, protocole, harness) **vit dans le bundle** et reste là.
> **Une option manquante ? On demande (WP-0106)** : chaque commande passe en **wizard** quand une option **requise** manque (`new` → nom puis racine puis cible existante ; `add` → dossier ; `commence`/`statut` → projet ; `remark` → texte) et une commande inconnue propose les actes. Jamais de refus. Les options à défaut évident (`-doc`, `--force-harness`) ne se demandent pas. **Mode non interactif** (pipe, agent, CI) : aucune question, le message d'usage revient — `ASSISTANT_NO_WIZARD=1` pour le forcer, `ASSISTANT_WIZARD=oui` pour forcer les questions.
> **Source unique** : la logique de scan/statut/menu vit **une seule fois** — dans le script. Les commandes opencode `/ap-scan-projets`, `/ap-statut-projet` et `/openkizuna-menu` **l'appellent** ; l'agent présente le résultat et conduit (il ne re-développe pas la logique).

## 4. Brancher le bundle (une fois)

```bash
git clone <url-du-repo> ~/templates/openkizuna
```

Puis pour chaque projet : `kizuna.win.ps1 new <Nom>` (création, **projet mince**) ou `kizuna.win.ps1 add <dossier>` (projet existant) — depuis le bundle, ou depuis un projet (le lanceur mince délègue au bundle). La config partagée du projet pointe sur le repo (`assistant_git`) ; le bootstrap `installer` le clone là où tu le dis.

## 5. Projets déjà organisés (multi-racines)

Tu as déjà tes dossiers de projets, peut-être par plateforme (`code/github/…`, `code/gitlab/…`) ? **Ne change rien** : l'assistant ne demande jamais de réorganiser, déplacer ou renommer.

- Le **setup** (`install.win.ps1` / `install.sh` - le bandeau s'affiche **SETUP**) est **paginé par étape** (WP-0107) : `1/3` emplacement des espaces de travail, `2/3` opencode, `3/3` connexions — chaque écran tient sur ~10 lignes, l'écran est **effacé entre les étapes** (`clear` en terminal, bandeau sinon) et chaque étape finit par **« Entrée = continuer, A = tout revoir »**, comme les questions multi-étapes de l'agent.
- **1/3 — Emplacement de tes espaces de travail** : **1 ou plusieurs racines** (pas un « vault » monolithe). **Une racine = un dossier qui *contient* des projets (1 projet = 1 sous-dossier)** — rien n'est déplacé, le kit s'en sert pour `scan` / `liste` / `new`. L'écran montre **d'abord les racines déjà retenues** (chacune retirable : `D1`, `D2`… ; `T` = tout retirer, avec avertissement), puis **les candidats** : le **dossier du bundle + 2 niveaux au-dessus** + **les dossiers à côté** (max 5, alphabétiques) — **un dossier déjà retenu ne figure plus parmi les candidats** (pas de doublon « 1) le dossier qui est déjà là »). Tu choisis par numéro(s), `A` pour **ajouter un chemin** (sélecteur de dossier sous Windows, saisie texte ailleurs ; `A <chemin>` sur la même ligne marche aussi, et un chemin collé seul — `C:\…`, `/…`, `~/…` — est accepté tel quel, espaces compris), `V`/Entrée pour **passer à l'étape suivante**.
- **Les connexions sous le 3/3** (WP-0099) : l'écran 3/3 affiche d'abord la ligne `Déjà retenu : OpenProject (https://…) · …` (ou `aucune connexion`), puis chaque question porte son **état courant** entre crochets (`3/3 — Connexion OpenProject ? [oui — https://…] (o/n)`) et chaque valeur (URL, variable du token, repo, URL GitLab) est **proposée comme défaut** — `Entrée` = conserver. Un « non » explicable reste possible : la bascule **oui → non retire les sous-clés** du bloc wizard. Le **token en lui-même n'est jamais réaffiché** (sa présence seulement).
- **Submit avant écriture** (WP-0107) : à la fin, le **récap complet de la config** est affiché et un GO est demandé (`Entrée = valider, N = annuler sans écrire`) — le bloc wizard n'est écrit **qu'après** ; `non` = rien d'écrit (config et `.env` inchangés).
- **Relancer le setup ne perd rien** (WP-0097) : si une config existe déjà, la tête affiche `Config : …` + `déjà configurée le …`, et **chaque étape reprend sa partie** : racines présélectionnées sous le 1/3 (l'écho `Sélection : …` suit chaque saisie), connexions sous le 3/3. Un écrasement n'arrive que sur un `T`/`0` **explicite** (avec avertissement) — l'ancien comportement (`Entrée` → `racines = aucune`) est corrigé.
- **Racine non vide** → le wizard la liste (« je te montre, tu valides ») et note `déjà rempli, rien ne sera déplacé` dans le registre. **Racine absente** → création **uniquement** si tu confirmes.
- Les racines sont écrites dans la **config machine à la racine du bundle** (`.openkizuna.config`, gitignored — WP-0017 ; le wizard utilise le 1ᵉʳ des 3 noms possibles `.openkizuna.config` / `openkizuna.config` / `openkizuna.config.md`). Les **secrets** (tokens) vivent dans `.openkizuna-projet.env` (généré par le wizard, saisie masquée), jamais dans la config ni dans un registre. **Convention de chemin** : les chemins partagés (racines, `assistant_local`) sont écrits en `C:/...` (barres obliques) sur Windows — lisibles par le moteur PS, le moteur bash (MSYS) et opencode.
- Dans chaque projet, la **data** = **manifeste** (`projet.md`, frontmatter source de vérité) + le dossier kit **`_openkizuna/`** (fiche, backlog, registres, les phases `01..05`, **config de connexion** `registry/connexions.md` + `connexions.local.md`). Ajouter l'assistant à un dossier existant = **layout mince seulement** (doc + config + lanceur + bootstrap) ; un conflit (`projet.md` ou `_openkizuna/` déjà présent) est signalé, rien n'est écrasé.
- **Scan** : `kizuna.win.ps1 scan` (natif) — ou `/ap-scan-projets` dans l'agent (même logique, source unique) → liste les projets en **3 buckets** (`assistés` — suffixés **mince** (outillage dans le bundle) ou **copie complète** (legacy pré-WP-0025) / `pourraient` (≥1 signal léger : `.git`, `package.json`, `README`…) / `sans signal`) + les `à compléter` (partiels), annonce la phase des projets déjà connus, propose l'ajout aux dossiers « pourraient ».
- **Ajout** : `kizuna.win.ps1 add <dossier>` (natif, jamais d'écrasement) — le pré-existant (`projet.md` ou `_openkizuna/`) est signalé et ignoré.
- **Chez un tiers** : un projet mince sync ne porte pas la config machine (`connexions.local.md` gitignorée) ni le bundle. Son lanceur mince localise le bundle (lecture seule) ; s'il est introuvable, il lance le **bootstrap** : `pointer` (tu donnes l'emplacement) / `chercher` (scan des dossiers) / `installer` (git clone du `assistant_git` de la config partagée) — **annonce + confirmation avant chaque action**, puis propose le harness opencode.
- À l'**activation** d'un projet (« commence le projet X », ou `kizuna commence <nom>`), l'agent propose les **add-ons pertinents** d'après les signaux de CE projet (ex. `.git` + remote GitHub → GitHub Issue avec le repo pré-rempli) et remplit le frontmatter du projet (`op_id`, `sp_project`).

## 6. Tests de fumée

- [ ] `opencode --version` OK
- [ ] `install.win.ps1` / `install.sh` relançable : récap honnête, registre à jour, zéro dossier parasite, **menu natif + conseil affichés à la fin** (scan si projets existants, sinon créer un premier projet)
- [ ] `kizuna.win.ps1 scan` / `./kizuna.sh scan` : les racines sont scannées, les 3 buckets affichés, les projets « assistés » annoncés avec leur phase **+ suffixe mince / copie complète**
- [ ] `kizuna new <nom>` (dossier temp) : `projet.md` pré-rempli + `_openkizuna/` (l'état + `01..05/` dedans) + `kizuna.ps1/.sh` + `bootstrap.ps1/.sh` + `opencode.json` + config de connexion présents — **SANS** `AGENT-projet.md`, `checklists/`, `tools/`, `.opencode/` (le projet est mince)
- [ ] `kizuna add <dossier>` (dossier temp avec contenu pré-existant) : zéro écrasement, les ignorés sont signalés
- [ ] Depuis le projet : `kizuna sync` → « Bundle … Version … (référence : latest) », le harness `.opencode/` déployé au 1ᵉʳ `o`, **idempotent** au 2ᵉ sync
- [ ] Scénario tiers : copier le projet (sans `connexions.local.md` ni `.opencode/`) → le lanceur mince détecte l'absence → **bootstrap** (pointer) → délégation au bundle ; les chemins écrits sont en `C:/...`
- [ ] `/ap-scan-projets` + `/ap-statut-projet` dans opencode : appellent le script natif (pas une 2ᵉ implémentation)
- [ ] Dans opencode : `commence le projet Mon-Projet` → l'agent annonce la phase Lancement et propose le PM2-01
