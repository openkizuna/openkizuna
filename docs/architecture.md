# Architecture — l'ensemble openkizuna (la mécanique)

> **Ce que c'est** : la vue d'architecture de l'ensemble — les 4 entités (core · préconfig ·
> modules · projets), la mécanique d'installation de bout en bout, la cascade de config,
> le nommage des entry-points. Ce doc dit **ce qui est en place** (le réel) et **ce qui est
> prévu** (les WPs ouverts), sans mélanger les deux.
> **Liens** : [prise-en-main](prise-en-main.md) (l'usage) · [install](install.md) (la machine) ·
> [guide](guide.md) (les 6 chapitres) · le registre de modules = `modules.json` (racine du core).

## 1. Les 4 entités

```
┌─────────────────────────┐   ┌──────────────────────────┐   ┌─────────────────────────┐
│  1. LE CORE (le kit)     │   │  2. LA PRÉCONFIG          │   │  3. LES MODULES          │
│  github.com/openkizuna/  │   │  1 org/groupe = 1 repo    │   │  1 méthode/pratique/     │
│  openkizuna (public)     │   │  de CONFIG (pas de code)  │   │  plugin = 1 repo de      │
│  ─────────────────────   │   │  ─────────────────────    │   │  l'org openkizuna        │
│  moteur kizuna.* (PS+sh) │   │  ex : GitLab RTBF         │   │  method-pm2, method-     │
│  protocole (AGENT-       │   │  openkizuna-default-      │   │  scrum, method-togaf…    │
│  projet.md) + templates  │   │  config-rtbf (privé)      │   │  plugin-superproductivity│
│  checklists, docs        │   │  = la 3ᵉ couche de config │   │  ─────────────────────   │
│  harness opencode        │   │  (module.md + contenu     │   │  chacun porte un         │
│  modules.json (le        │   │   partagé : skills, docs) │   │  module.md (descripteur) │
└─────────────────────────┘   └──────────────────────────┘   └─────────────────────────┘
                    \                    |                       /
                     \                   |                      /
                      └──────────────────┴──────────────────────┘
                                      ▼
                        ┌──────────────────────────┐
                        │  4. LES PROJETS (minces)  │
                        │  1 dossier = 1 projet     │
                        │  data : projet.md +       │
                        │  _openkizuna/ (état +     │
                        │  phases 01..05)           │
                        │  le projet NE PORTE PAS   │
                        │  le code : il pointe      │
                        └──────────────────────────┘
                        vers le bundle (core)
```

- **Le core est le pilier central** : tout passe par lui. Il se récupère **par un checkout git**
  (ou un zip). Les 3 autres entités se branchent sur lui — aucune n'est autonome.
- **Le core reste intouchable** (décision 13/12) : une organisation ne fork jamais le code ;
  elle apporte **de la config** (la préconfig) et **des contributions** (PR vers le core).
- **Les modules** : 1 module = 1 repo de l'org `openkizuna` (13/12). Le core ne porte que la
  **liste** (`modules.json`, versionnée) ; le contenu est **mis en cache** sur la machine
  (`modules/<repo>/`, gitignorée) et **lié** dans le bundle (`fr/` → `methode/<NOM>/` +
  fusion des skills). 15 méthodes livrées + 6 squelettes (16/12 : togaf, cobit, archimate,
  bpmn, uml, adkar — repos créés, contenu à venir).

## 2. La mécanique d'installation, de bout en bout

### 2.1 Récupérer le core

- **checkout git** : `git clone https://github.com/openkizuna/openkizuna` (ou le zip du repo).
- **l'emplacement** : le kit est un dossier comme un autre — il vit là où tu le mets.

### 2.2 La 1ʳᵉ exécution : confirmer l'emplacement, ou s'autodéplacer

Tu télécharges le kit et tu le lances parfois depuis n'importe où (`/download` ou autre).
À la 1ʳᵉ exécution, le kit :

1. se rend compte qu'il **n'est pas configuré** (pas de config machine) ;
2. **propose d'être placé au bon endroit** :
   - **(a) confirmer rester là** → on passe à la configuration ;
   - **(b) se déplacer** → tu donnes la destination, le kit **valide avant** (existe,
     accessible) puis **s'autodéplace à l'endroit définitif** et affiche la liste de
     commandes à copier-coller avant de se terminer (verrou de dossier pendant le move) ;
   - la **2ᵉ exécution** détecte « installé au bon endroit » → confirme → la suite.

> **État** : la question d'emplacement existe déjà dans le wizard d'installation
> (`install.win.ps1` / `install.sh` : les racines sont proposées et re-proposées —
> WP-0097/0099). Le **scénario complet** (détection 1ʳᵉ exécution + autodéplacement de
> l'install lui-même, « Option 2 » la plus résiliente) est **prévu = WP-0120** (first-config).

### 2.3 La 1ʳᵉ configuration : la question neutre de la config partagée

Pendant la configuration, le kit pose **une question neutre** :

> **« Y a-t-il une config partagée disponible pour ton groupe/organisation ? »**

- **la valeur est passable en paramètre** : la doc interne de l'organisation précise comment
  démarrer en chargeant **directement** la config préparée (ex. RTBF : pointer sur le repo
  préconfig GitLab). L'usage interne se documente dans **la préconfig elle-même** — jamais
  dans le core public (le core est neutre, il ne connaît pas les organisations) ;
- **la réponse alimente la cascade** (§4) : la config partagée devient la 3ᵉ couche, entre
  les défauts du kit et la config machine.

> **État** : la question est **prévue = WP-0119** (le préconfig, 3ᵉ couche) + **WP-0120**
> (le la propose dans le first-config). Le 1ᵉʳ repo préconfig réel existe déjà
> (`openkizuna-default-config-rtbf` — GitLab RTBF privé, 16/12) ; le **pointeur** est déclaré
> dans `connexions.md` du projet (clé `preconfig:`) en attendant la standardisation.

### 2.4 La récupération des modules

Pendant la configuration (ou à tout moment : `kizuna modules`), le kit **propose de récupérer
les modules** existants dans l'org `openkizuna` :

- **la liste** : `modules.json` (racine du core, versionnée) — 1 entrée = 1 repo
  (`"repo"` + `"org"` par défaut `openkizuna` + `"ref"` par défaut `master`) ;
- **la mécanique** : `git clone` du repo module dans la **cache machine** `modules/<repo>/`
  (gitignorée), puis **liaison idempotente** dans le bundle : `fr/` → `methode/<NOM>/`
  (convention `methode/<M>/<lang>/`) + fusion des skills dans `.opencode/skills/` —
  **jamais d'écrasement** (un contenu existant n'est jamais écrasé) ;
- **le descripteur** : chaque module porte un `module.md` (`nom`, `type`, `version`,
  `core_min`, `config_keys`, `skills`, `licence`) — lu par le registre du core (WP-0114/0115) ;
- **les squelettes** : un repo module créé sans contenu n'est **pas déclaré** dans
  `modules.json` (le loader ne lie que du contenu réel) — la déclaration se fait à
  l'arrivée du contenu de chaque méthode (16/12).

### 2.5 La préconfig présélectionne les modules

**La config préparée d'une organisation présélectionne les modules pertinents** pour l'usage
dans l'entreprise : au lieu de partir de la liste complète du core, l'utilisateur de l'org
part de la **pré-sélection** posée dans le repo préconfig (le reste reste ajoutable).
L'org garde la main sur **ce qui est proposé par défaut** sans toucher au core.

> **État** : **prévu** — c'est la question 4 du WP-0119 (journal 038) : comment un
> `module.md` se greffe dans le préconfig (le préconfig déclare-t-il `modules = [...]` ?).
> Le 1ᵉʳ cas réel (RTBF) : le préconfig porte déjà ses **skills** (`ap-rtbf-ia-*`) et son
> contenu (`rtbf/`) — la présélection de modules arrive avec la standardisation.

## 3. Le projet mince (ce qui reste dans le dossier du projet)

Le projet **ne porte pas le code** : il pointe sur le bundle.

| Dans le projet (il voyage) | Dans le bundle (le core) |
|---|---|
| `projet.md` (la data : frontmatter + fiche) | moteur `kizuna.*` + protocole + templates + checklists + docs |
| `_openkizuna/` (l'état + phases `01..05`) | le harness opencode (agent + commandes + skills transverses) |
| `kizuna.ps1` / `kizuna.sh` (le **lanceur mince** — il appelle le bundle) | les modules (cache machine `modules/`, gitignorée) |
| `bootstrap.ps1` / `bootstrap.sh` (le **script de survie**) | — |

- **Le bootstrap** (WP-0025, v2 = WP-0118) : il tourne **sans le kit** et rétablit le lien
  avec le bundle — **pointer** (dire où est le bundle sur cette machine) / **chercher**
  (chercher le marqueur `.openkizuna.version` dans les dossiers indiqués) / **installer**
  (`git clone` du `assistant_git` de la config partagée) / **harness** (poser la couche IA,
  sans la lancer). L'emplacement du bundle est écrit dans `connexions.local.md` (config
  machine, gitignorée) — **jamais d'écrasement**.
- **La config du projet** : `_openkizuna/registry/connexions.md` (partagée, voyage :
  `assistant_git`, `assistant_ref`, `preconfig`) + `connexions.local.md` (machine :
  `assistant_local`).

## 4. La cascade de config (D5, 15/12)

Chaque option a une valeur par défaut ; **le bas gagne** :

```
défauts du kit (le code du core)
  → préconfig (le repo de l'organisation : module.md + contenu partagé)
    → config machine (l'instance : .openkizuna.config à la racine du kit)
      → workspace / projet (et son arbre : du haut vers le bas, le bas gagne)
```

- **la valeur effective est consultable** : commande `okiz config <clé>` = la valeur **+ sa
  couche d'origine** (le feedback 15/12) — `[À faire : WP-0119/0120]` ;
- **les 2 natures de config** (06/12) : la préconfig porte les **préférences** partagées ;
  les **capacités** (ce qui est installé sur la machine) restent machine.

## 5. Les entry-points : le nom parle de sa famille d'OS

| Famille | Entry-point | Compat (les anciens noms) |
|---|---|---|
| **Windows** | `kizuna.win.ps1` · `configure.win.ps1` · `install.win.ps1` | `kizuna.ps1` · `configure.ps1` · `install.ps1` = **shims** (délégation, zéro-breaking 16/12) |
| **Unix** (Linux · macOS · BSD) | `kizuna.sh` · `configure.sh` · `install.sh` | — (le `.sh` **n'a jamais été renommé**) |

- **Le nommage** (16/12, WP-0123) : `.win.ps1` = le token Windows explicite (`ps1` seul est
  ambigu — PowerShell tourne partout) ; `.sh` = déjà la signature Unix, **pas de renommage**
  (P2 tranchée 16/12 : l'asymétrie est le choix — un token ajouté n'apportait zéro information).
- **Le signpost cross-OS (P2', 16/12)** : un entry-point lancé **sur l'autre famille** ne
  plante pas, il renvoie vers le bon :
  - un `.sh` exécuté sous **Windows** (Git Bash / MSYS2 / Cygwin) →
    `Windows détecté : utilisez l'entry-point Windows — kizuna.win.ps1` ;
    (**WSL passe** : `uname` y dit `Linux`, c'est un vrai Unix) ;
  - un `.win.ps1` exécuté sous **pwsh non-Windows** →
    `Non-Windows detected: use the Unix entry point - kizuna.sh` ;
  - le nom **explicite** (`kizuna.win.ps1`) sur n'importe quel OS = **pas de garde** :
    c'est un choix assumé, il peut échouer.

## 6. Un cas réel : le flux RTBF (les 4 entités en vrai)

Le cas qui a fait naître la préconfig (15/12, D5b) :

1. **le core** : le workspace `openkizuna-ia4rtbf` (le projet de développement de
   l'extension IA RTBF) pointe sur le core GitHub public (`assistant_git` de sa
   `connexions.md`) ;
2. **la préconfig** : `gitlab.rtbf.be/ctg/openkizuna-default-config-rtbf` (privé) =
   **la config pour utiliser okiz à la RTBF** : `module.md` (le descripteur de
   l'extension) + les skills `ap-rtbf-ia-*` + le contenu `rtbf/` (le workflow IA,
   la base de connaissance, les déclarations) ;
3. **le projet** : `projet.md` + `_openkizuna/` (mince) — le ticket de développement
   de l'extension (RTBF-0001) vit dans **le projet**, pas dans la préconfig ;
4. **le flux unidirectionnel** (17/11) : **aucune donnée RTBF ne remonte vers le core
   public** — le préconfig est **lu** (pas exécuté), et l'amélioration générale du kit
   passe par une **PR** vers l'upstream.

## 7. État de la mécanique (le réel vs le prévu)

| Mécanique | État | Où |
|---|---|---|
| Core par checkout git, pilote l'ensemble | ✅ en place | ce repo |
| Bootstrap projet : pointer / chercher / installer / harness (v2, boucle D7) | ✅ en place | `tools/templates/bootstrap-openkizuna.*` + `kizuna bootstrap` |
| Modules : 1 repo par module, `modules.json`, cache + liaison idempotente, `module.md` | ✅ en place (v0) | `kizuna modules` + WP-0113/0114/0115 (M2 14/12) |
| 1ʳᵉ exécution : placement + autodéplacement (« Option 2 ») | 🟠 prévu | **WP-0120** (first-config) |
| La question neutre « config partagée disponible ? » + paramètre | 🟠 prévu | **WP-0119** + WP-0120 |
| Préconfig : format du repo, pointeur standard, ordre de fusion | 🟠 prévu (repo RTBF réel existe) | **WP-0119** (journal 038 : 4 questions à trancher) |
| Préconfig présélectionne les modules | 🟠 prévu | WP-0119 Q4 (journal 038) |
| Cascade complète lue + `okiz config <clé>` (valeur + couche) | 🟠 prévu | WP-0119/0120 (D5 15/12) |
| Nommage entry-points par famille + signposts cross-OS | ✅ en place (16/12) | WP-0123 (P1 + P2') |
| L'entrée unique `okiz` (fusion des 3 façades) | 🟠 prévu | WP-0117 |

> **Lecture** : le doc décrit la mécanique **cible** (le « comment ça tournera ») ;
> la colonne État dit **ce qui tourne déjà** et **ce qui attend son WP** — le code de ce
> doc est **le réel**, les cases 🟠 sont **le projet** (chaque case = un WP dans
> `_openkizuna/backlog/`).
