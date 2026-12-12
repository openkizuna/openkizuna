# tools/op_sync — Synchroniser les WPs avec OpenProject

> **Outil de l'assistant** (WP-0074) — **bien isolé** : 1 dossier, 1 script Python
> (stdlib uniquement), zéro dépendance vers le reste du kit. Conçu pour **devenir un
> plugin** si ça prend de l'ampleur (extraction = copier ce dossier + le skill).

**Direction** : les WPs du chantier (`_openkizuna/backlog/`, 1 fichier = 1 WP) → OpenProject
(1 WP = 1 work package « Tâche »). **Jamais** de suppression côté OpenProject.
Le frontmatter des WPs est le **miroir du ticket OP** (`op_id` + champs `op_*` — §3.2),
tout le reste est sacré (règle du backlog).

- **Sans opencode** : ce mode d'emploi + le script (Python 3, aucun package à installer).
- **Avec opencode** : le skill `ap-op-sync` pilote l'outil (voir `.opencode/skills/ap-op-sync/`).

## 1. Prérequis

- Python 3 (stdlib seule — `urllib`, `ssl`, `re` ; rien à `pip install`).
- Une instance OpenProject + un **API token** (OpenProject → Avatar → « Mes API Tokens »).
- Le chantier : `_openkizuna/backlog/WP-*.md` avec frontmatter (`wp_id`, `titre`, `statut`, …)
  + `op_id` dans le frontmatter du projet (`projet.md`) ou de la fiche (`_openkizuna/fiche.md`, legacy `_meta/fiche.md`).

## 2. Connexion manuelle (sans IA)

### 2.1 Créer le token

1. Ouvrir OpenProject, se connecter.
2. **Avatar (en haut à droite) → « Mes API Tokens »** → « Ajouter un token ».
3. Copier le token (format `opapi-…`) — **il s'affiche une seule fois**.

### 2.2 Placer le secret (jamais dans git)

Le token vit dans un **fichier local gitignored** — le kit utilise déjà
`.openkizuna-projet.env` (voir `.gitignore`). Y écrire 1 ligne :

```
OP_API_TOKEN=opapi-……
```

### 2.3 Déclarer l'instance (config machine)

Dans `.openkizuna.config` (racine du kit/projet — local, gitignored, généré par `install`):

```
openproject = oui
openproject_url = https://projet.example.org
openproject_token_env = OP_API_TOKEN
openproject_token_file = .openkizuna-projet.env
# optionnel — si l'instance passe par une passerelle SSO/BIG-IP (cookie de session
# navigateur à recoller quand il expire) :
openproject_cookie_env = OP_SSO_COOKIE
```

Alternative **sans config** : variables d'environnement directes (elles **précèdent**
la config) — `OP_URL`, `OP_API_TOKEN`, `OP_SSO_COOKIE` :

```powershell
# PowerShell
$env:OP_URL = "https://projet.example.org"
$env:OP_API_TOKEN = "opapi-……"
python tools/op_sync/op_sync.py verify
```

### 2.4 Déclarer le projet cible

L'`op_id` (id numérique du projet OpenProject — visible dans l'URL du projet) doit
être lisible : frontmatter de `projet.md` **ou** `_openkizuna/fiche.md` (legacy `_meta/fiche.md`) :

```yaml
op_id: "1234"
```

Sinon : le passer en argument `--project 1234` (utile pour un essai sans toucher aux fichiers).

## 3. Utilisation

Le script **monte depuis le dossier courant** pour trouver la racine du chantier
(1ʳᵉ racine porteuse de `projet.md` / `_openkizuna/` / `_meta/` / `.openkizuna.config`) — il peut donc
s'exécuter n'importe où dans le chantier, ou sur un chantier précis via
`--root <dossier>` (ou env `ASSISTANT_ROOT`). Depuis le bundle, le chantier sync =
le kit lui-même.

| Commande | Effet | Écrit ? |
|---|---|---|
| `python tools/op_sync/op_sync.py verify` | test de connexion : token (`/me`) + projet cible | non |
| `python tools/op_sync/op_sync.py status [--project N]` | état : WPs locaux, liens `op_id`, orphelins, statuts OP | non |
| `python tools/op_sync/op_sync.py plan [--project N]` | **plan** : à créer / à jour / **à réconcilier** (2+ tickets) / orphelins | non |
| `python tools/op_sync/op_sync.py audit [--project N]` | **REGARD** : tous les tickets par **token `WP-NNNN`**, doublons flaggés, canonique proposé, orphelins (le diagnostic de l'incident 3×72) | non |
| `python tools/op_sync/op_sync.py sync [--dry-run] [--type ID] [--limit N]` | crée les WPs sans ticket, **miroir** `op_*` (ids **lisibles**), contient les notes dans les tickets, **signale** les WPs à 2+ tickets (→ `rebuild-sync`), `connexions.md` | **oui** (sans `--dry-run`) |
| `python tools/op_sync/op_sync.py rebuild-sync [LOT] [--lot N] [--lot-size N] [--dry-run] [--conflit A]` | **la réconciliation** des WPs à 2+ tickets : **classement** dans le frontmatter (canonique/doublons/clos) + **action `--conflit`** sur le canonique, **par lot** (1 passe ≈ 1 cookie frais) ; idempotent, **jamais de suppression** | **oui** (sans `--dry-run`) |

### 3.1 La séquence recommandée (1ʳᵉ fois)

```powershell
python tools/op_sync/op_sync.py verify          # 1. la connexion passe-t-elle ?
python tools/op_sync/op_sync.py plan            # 2. qu'est-ce qui va être créé ?
python tools/op_sync/op_sync.py sync --dry-run  # 3. prévisualiser sans écrire
python tools/op_sync/op_sync.py sync            # 4. GO
```

### 3.2 Le frontmatter = le miroir du ticket OP — **l'espace d'id lisible** (décision 02/12)

À la **création** et à chaque `sync`, l'outil écrit dans le frontmatter du WP (jamais
le reste). **La clé du miroir = l'id LISIBLE du ticket** (le `identifier`,
ex. `PROJET-241`) — celui qu'on voit dans l'UI OP et dans les exports CSV.
L'**id numérique** (interne API) n'est plus la clé : il est conservé en trace
dans `op_id_num` (c'est aussi la **rétro-compat** des miroirs écrits avant 02/12,
où `op_id` portait le numérique) :

| Clé | Contenu |
|---|---|
| `op_id` | le **dernier ticket actif** (le plus récent) — **id lisible** ; si **tous** les tickets sont clôturés → id lisible du dernier, **et** cet id aussi dans `op_id_closed` |
| `op_id_num` | l'**id numérique** du ticket de `op_id` (trace / rétro) |
| `op_id_doublon` | les autres tickets **non clôturés** (ids lisibles) |
| `op_id_closed` | les tickets **clôturés** (ids lisibles) |
| `op_type` | type du canonique (ex. `Tâche (1)`) |
| `op_statut` | statut du canonique |
| `op_cree` / `op_modifie` | `createdAt` / `updatedAt` du canonique |
| `op_url` / `op_url_doublon` | **une url par ticket ouvert** (`/work_packages/<id lisible>`) |

**La reconnaissance (idempotence)** : par `op_id` (lisible) puis `op_id_num`
(numérique, legacy) ; **sans clé**, la recherche préventive se fait **sur le
token `WP-NNNN`** du sujet du ticket **uniquement** (consigne 02/12 : le titre
peut être modifié → le sujet complet n'est plus une clé ; un ticket sans
token = orphelin signalé).

**L'`identifier` dans la liste** : les instances modernes l'exposent ; les
instances l'instance OP (comme `projet.example.org`) ne l'exposent qu'**en détail** —
l'outil le **complète en détail** pour les tickets qui comptent (liens du
frontmatter + groupes de token **uniques**) ; les **doublons** (2+ tickets
même token) ne sont pas normalisés par passe (ça tuerait la session APM) —
leur carte lisible = l'**export CSV** de l'instance (ou `rebuild-sync`).

**La description du ticket = le contenu de la note** (corps MD, frontmatter exclu) —
écrite à la création et rafraîchie à chaque `sync` quand elle a changé. La note
locale = **1 seul fichier** : elle porte **tous** les ids, rien n'est jamais
supprimé ni clôturé **par la sync seule** — le nettoyage OP reste un geste humain.

### 3.3 Les actions de conflit — le rôle de **`rebuild-sync`** (décision 02/12)

**Le découpage posé le 02/12** : `sync` = créer + rafraîchir le contenu des WPs
à **ticket unique** ; **un WP avec 2+ tickets, `sync` ne le touche pas** — il
le **signale** (« à réconcilier ») dans `sync`/`plan`/`status`. La
**réconciliation** est le rôle de **`rebuild-sync`** (implémentée 04/12, WP-0074)
— **2 gestes par groupe de doublons** :

1. **le rangement** : le classement (canonique = le **plus récent actif** ·
   doublons = les autres actifs · clos = clôturés) est **écrit dans le
   frontmatter** du WP (`op_id` / `op_id_doublon` / `op_id_closed` /
   `op_url` …) — même miroir que `sync`, **rien n'est supprimé** ;
2. **l'action** `--conflit` (table ci-dessous), **appliquée sur le
   canonique** uniquement.

| Option | flag | Effet sur le ticket OP |
|---|---|---|
| **skip** | `--conflit skip` | OP pas touché (le miroir local est quand même classé) |
| **update** *(défaut)* | `--conflit update` | **mode intelligent** : sujet + contenu de la note sur le canonique (`PUT` + `If-Match`) |
| **écraser** | `--conflit eecrase` (ou `écrase`) | **remplace en ignorant ce qui est déjà là** : sujet + description + type recopiés bruts du local (l'historique OP reste intact) |
| **clôturer** | `--conflit cloture` | passe le canonique au statut « Clôturé » + **crée un nouveau** dont la description référence `Remplace OP <id> (clôturé le …)` ; l'ancien canonique → `op_id_closed`, le miroir est re-rangé |
| **propose** | `--conflit propose` | la question est posée **une seule fois au démarrage** (TTY), la réponse s'applique à tous — jamais re-posée |

**Le travail par lot** : la session APM meurt en quelques minutes → 1 passe =
**1 lot** (défaut 10 WPs, `--lot N --lot-size N` ou la 1ʳᵉ position
`rebuild-sync 2`) ≈ 1 cookie frais ; la passe est **idempotente** (le
frontmatter classe, `op_id_num` reconnaît) — une passe morte se relance telle
quelle. Les ids **lisibles** des tickets du lot sont complétés **avant** tout
écrit (1 GET par ticket sans `identifier`) — le burst APM est le pire endroit
pour en perdre. **Après tous les lots** : relancer `audit` pour vérifier ; le
**nettoyement** des doublons fermés reste un **geste humain** côté OP (l'outil
ne supprime jamais — seuls les statuts « Clôturé » sont écrits, et seulement
avec `--conflit cloture`).

### 3.4 Règles d'or de la sync

1. **Idempotence** : refaire `sync` = rien ne se passe (reconnaissance par
   `op_id` — **id lisible** — et `op_id_num` — numérique legacy — ; **sans
   clé**, par le **token `WP-NNNN`** du sujet du ticket, jamais le sujet
   complet (le titre peut être modifié) ; le contenu de note n'est réécrit
   que s'il a changé).
2. **Jamais de suppression** : un `op_id` local sans work package OP (orphelin) est
   **signalé** (`status`/`plan`) — jamais supprimé, jamais « réconcilié » par la force.
3. **Écriture bornée** : dans les WPs, seuls les champs `op_*` + `mis_a_jour` sont
   touchés — le reste du frontmatter est sacré (règle du backlog).
4. **La source de vérité reste le Markdown local** : OpenProject est un miroir de
   lecture/diffusion. Un changement fait dans OP **n'est pas repris** dans le local
   (direction unique par conception — la reprise à jour est un WP de suivi).
5. **`--type`** : id numérique du type de work package à utiliser (défaut : le type
   par défaut de l'instance — « Tâche » la plupart du temps). Le nom « Tâche » ne
   suffit pas à l'API : c'est l'id qui compte, par instance.
6. **`--limit N`** : traiter seulement les N premiers WPs (test en douceur avant la
   passe complète).
7. **Le ciblage du projet** (consigne 03/12) : un `sync` **sans `--project`** ne
   crée que dans un projet **confirmé**. S'il y a des WPs sans lien (à créer —
   détecté **localement, zéro réseau**) :
   1. **confirmation** de la cible (« le dernier utilisé » sinon le frontmatter) ;
   2. le frontmatter ≠ le dernier utilisé → **choix entre les deux** (1 / 2, ou un
      id tapé) ;
   3. **refus** → la **liste des projets** de l'instance (`GET /api/v3/projects`),
      avec **recherche en tapant des lettres** (filtre progressif, le n° de la liste
      filtrée choisit).
   La cible retenue est **mémorisée** (`openproject_last_project` de la config
   machine, mise à jour après chaque sync réussie et à chaque choix). En **pipe /
   script** (pas de TTY), la confirmation est impossible → `ERREUR` + `--project`
   ou `--yes` (jamais de création dans un projet non confirmé). `--dry-run` et
   `--project <id>` (cible explicite) ne posent jamais la question.

## 4. Dépannage

| Symptôme | Cause probable / remède |
|---|---|
| **Prompt `OP_SSO_COOKIE >` visible mais le clavier n'accepte rien** | le **copier du cookie** a mis la console Windows en **mode Mark** (QuickEdit) — le programme est **suspendu** pendant l'attente. Touche **ÉCHAP** → le clavier revient → coller le cookie. (Alternative : désactiver QuickEdit — clic droit sur la barre de titre → Propriétés → Options → décocher « Activer la sélection au survol ». L'outil affiche le rappel à chaque prompt.) |
| `401` | token expiré ou mal copié → en recréer un (2.1) |
| `erreur réseau` / timeout | VPN / passerelle : l'instance est-elle joignable (le navigateur passe-t-il) ? |
| `réponse HTML (page de session)` | cookie SSO expiré → le **recopier** depuis le navigateur (voir ci-dessous) |
| `réponse HTML` **intermittent** (ça passe, ça casse) | la passerelle APM **assèche** la session SSO en quelques requêtes (observé 01/12 : session morte après ~10 s, `Set-Cookie: MRHSequence=deleted`, page de logout **mise en cache** `Age: …`). Contournement : **faire la sync d'une traite** (1 `sync` complet, pas 5 requêtes espacées de quelques minutes) + cookie **copié dans la minute** de la capture |
| **L'`audit` lit TOUTE l'instance** (1000 tickets d'organisations entières, sujets qui ne ressemblent pas au projet) | l'instance **ignore silencieusement le périmètre** — même sur l'endpoint scoped (observé live 02/12 sur `projet.example.org`, même en 1ʳᵉ position). Comportement de l'outil (commit `ce9530e` + suite 02/12) : 4 essais de lecture (scoped, scoped+legacy, **filter v3** `filters=[{"project": …}]`, global+legacy) jugés par un **verdict tri-state** (`ok` / `bad` = périmètre ignoré / `unknown` = champ `project_id` non exposé). **`unknown` est l'issue normale** : la doc officielle v3 garantit une liste **abrégée** — `project_id`/`identifier` n'existent qu'**en détail** (`GET /work_packages/<id>`). Sur une lecture **périmétrée par construction** (endpoint scoped / filter projet), `unknown` est **accepté avec avertissement** : le périmètre est porté par l'endpoint, pas par le champ — la sync reste protégée (reconnaissance par **clé/token** + **garde-fou anti-doublons**) ; sur la lecture globale sans périmètre, `unknown` reste un échec. Sur `bad`, **récupération côté client** des tickets qui portent bien le `project_id` du projet (`⚠ la liste n'est PAS périmétrée … récupération côté client de N tickets`) — jamais de liste « à moitié bonne » (le 2ᵉ bug de l'incident 3×72 : la lecture « vide » n'était pas vide, elle était **trop pleine**) · `total` déclaré > 1000 = signal de lecture « toute l'instance » (`⚠ total déclaré = …`) · pour voir ce que l'instance expose réellement : `OP_DEBUG=1 python tools/op_sync/op_sync.py audit` (sonde : 1 ligne par requête + clés du 1ᵉʳ ticket, sortie bornée) |
| `projet N inaccessible` | l'`op_id` est mauvais, ou le token n'a pas les droits sur ce projet |
| `aucun WP trouvé` | exécuter depuis la racine du chantier ; vérifier que `_openkizuna/backlog/WP-*.md` existent |

**Recopier un cookie SSO (passerelle BIG-IP)** : ouvrir l'instance dans le
navigateur (connecté) → **F12 → Network** → rafraîchir → 1ʳᵉ requête vers
l'instance → **Request Headers → `Cookie: …`** → copier la valeur **complète**
→ remplacer la ligne `OP_SSO_COOKIE=…` dans le fichier de secrets. **Le faire
immédiatement avant le `sync`** (la session APM est courte — la section
dépannage ci-dessus).

**User-Agent** : l'outil envoie par défaut un UA **navigateur** (certaines
passerelles APM filtrent les UA « script »). Pour l'adapter : config
`openproject_user_agent = …` ou env `OP_USER_AGENT`.

### Mode burst (passerelle APM à session courte — observé 01/12 sur projet.example.org)

Si la session SSO meurt en **quelques minutes** (page de logout mise en cache,
`MRHSequence=deleted`) : **lance la sync et colle le cookie quand l'outil te le
demande** — le prompt du terminal est le moment du burst (zéro latence fichier) :

```powershell
cd C:\Users\<user>\SynologyDrive\code\github\openkizuna
# cookie VIDE dans le fichier de secrets -> l'outil le demande au terminal :
python tools/op_sync/op_sync.py sync
#   Cookie SSO vide dans le fichier de secrets.
#   ... F12 → Network → Request Headers → valeur complète de Cookie ...
#   OP_SSO_COOKIE > <coller ici, dans la minute>
```

- **Mémoire du cookie = le fichier de secrets** (`.openkizuna-projet.env`,
  `OP_SSO_COOKIE=`) : le cookie **a réussi une passe** → il est **mémorisé** dans
  le fichier ; la prochaine passe l'utilise sans demander. Le prompt ne se pose
  que si le cookie est **vide** ou **mort** (la passerelle a refusé la session).
  `--cookie <valeur>` (argument) reste possible et a la priorité.
- La sync d'un backlog complet fait ~N×2 requêtes (1 lecture paginée + 1 création
  par WP) en quelques dizaines de secondes — **1 passe suffit**.
- Si la passe est **coupée** au milieu (session morte en cours de route) : les WPs
  déjà créés sont **reconnus** à la passe suivante (par `op_id` / `op_id_num`,
  ou par le token `WP-NNNN` du sujet si le frontmatter n'a pas été écrit)
  → coller un cookie frais + relancer `sync` = **reprise là où on s'est arrêté**
  (idempotence).
- Hors terminal interactif (script/pipeline) : pas de prompt, l'outil continue
  sans cookie et échoue proprement si la passerelle en exige un.
- **Session morte EN COURS de passe** (le cookie colle mais la passerelle le
  refuse à mi-route) : l'outil le **détecte** (réponse HTML = page de session),
  **demande un cookie frais** au terminal et **relance la même commande**
  (idempotente — les WPs créés avant la coupure sont reconnus, max 3 passes).
- La vraie cause (session APM trop courte pour l'API) = **question à poser à
  l'administrateur de votre organisation** (durée de session APM / bypass pour les appels API tokenisés).

> **Certificats** : l'outil ne vérifie pas le certificat TLS (`CERT_NONE`) — certains
> proxies d'entreprise (BIG-IP) font du MITM. Sur une instance sans proxy, préférer
> laisser la vérification active (à trancher par config — WP de suivi).

## 5. Passage en plugin (si ça prend de l'ampleur)

L'isolation est volontaire : `tools/op_sync/` ne référence **rien** en dehors de lui
(à part la lecture des fichiers de config du chantier — convention du kit). Pour en
faire un plugin : copier le dossier + le skill `ap-op-sync`, adapter les 3 chemins de
config (`.openkizuna.config` / `.openkizuna-projet.env` / `_openkizuna/`) vers la config du
plugin. La surface d'écriture unique est déjà bornée (`op_id` + `mis_a_jour` +
`connexions.md`), ce qui rend le découpe propre.
