# tools/op_sync — Synchroniser les WPs avec OpenProject

> **Outil de l'assistant** (WP-0074) — **bien isolé** : 1 dossier, 1 script Python
> (stdlib uniquement), zéro dépendance vers le reste du kit. Conçu pour **devenir un
> plugin** si ça prend de l'ampleur (extraction = copier ce dossier + le skill).

**Direction** : les WPs du chantier (`_meta/backlog/`, 1 fichier = 1 WP) → OpenProject
(1 WP = 1 work package « Tâche »). **Jamais** de suppression côté OpenProject, **jamais**
d'écriture dans le frontmatter hors `op_id` + `mis_a_jour` (règle du backlog).

- **Sans opencode** : ce mode d'emploi + le script (Python 3, aucun package à installer).
- **Avec opencode** : le skill `ap-op-sync` pilote l'outil (voir `.opencode/skills/ap-op-sync/`).

## 1. Prérequis

- Python 3 (stdlib seule — `urllib`, `ssl`, `re` ; rien à `pip install`).
- Une instance OpenProject + un **API token** (OpenProject → Avatar → « Mes API Tokens »).
- Le chantier : `_meta/backlog/WP-*.md` avec frontmatter (`wp_id`, `titre`, `statut`, …)
  + `op_id` dans le frontmatter du projet (`projet.md`) ou de la fiche (`_meta/fiche.md`).

## 2. Connexion manuelle (sans IA)

### 2.1 Créer le token

1. Ouvrir OpenProject, se connecter.
2. **Avatar (en haut à droite) → « Mes API Tokens »** → « Ajouter un token ».
3. Copier le token (format `opapi-…`) — **il s'affiche une seule fois**.

### 2.2 Placer le secret (jamais dans git)

Le token vit dans un **fichier local gitignored** — le kit utilise déjà
`.assistant-projet.env` (voir `.gitignore`). Y écrire 1 ligne :

```
OP_API_TOKEN=opapi-……
```

### 2.3 Déclarer l'instance (config machine)

Dans `.assistant.config` (racine du kit/projet — local, gitignored, généré par `install`):

```
openproject = oui
openproject_url = https://projet.example.org
openproject_token_env = OP_API_TOKEN
openproject_token_file = .assistant-projet.env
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
être lisible : frontmatter de `projet.md` **ou** `_meta/fiche.md` :

```yaml
op_id: "1234"
```

Sinon : le passer en argument `--project 1234` (utile pour un essai sans toucher aux fichiers).

## 3. Utilisation

Le script **monte depuis le dossier courant** pour trouver la racine du chantier
(1ʳᵉ racine porteuse de `projet.md` / `_meta/` / `.assistant.config`) — il peut donc
s'exécuter n'importe où dans le chantier, ou sur un chantier précis via
`--root <dossier>` (ou env `ASSISTANT_ROOT`). Depuis le bundle, le chantier sync =
le kit lui-même.

| Commande | Effet | Écrit ? |
|---|---|---|
| `python tools/op_sync/op_sync.py verify` | test de connexion : token (`/me`) + projet cible | non |
| `python tools/op_sync/op_sync.py status [--project N]` | état : WPs locaux, liens `op_id`, orphelins, statuts OP | non |
| `python tools/op_sync/op_sync.py plan [--project N]` | **plan** : ce que `sync` va créer (prévisualisation) | non |
| `python tools/op_sync/op_sync.py sync [--dry-run] [--type ID]` | la sync : crée les WPs sans `op_id`, remplit les `op_id` locaux, met à jour `connexions.md` | **oui** (sans `--dry-run`) |

### La séquence recommandée (1ʳᵉ fois)

```powershell
python tools/op_sync/op_sync.py verify          # 1. la connexion passe-t-elle ?
python tools/op_sync/op_sync.py plan            # 2. qu'est-ce qui va être créé ?
python tools/op_sync/op_sync.py sync --dry-run  # 3. prévisualiser sans écrire
python tools/op_sync/op_sync.py sync            # 4. GO
```

### Règles d'or de la sync

1. **Idempotence** : refaire `sync` = rien ne se passe (les liés restent liés, le
   sujet `WP-NNNN — <titre>` est la clé de reconnaissance).
2. **Jamais de suppression** : un `op_id` local sans work package OP (orphelin) est
   **signalé** (`status`/`plan`) — jamais supprimé, jamais « réconcilié » par la force.
3. **Écriture minimale** : seul `op_id` (et `mis_a_jour`) est touché dans les WPs —
   le reste du frontmatter est sacré (règle du backlog).
4. **La source de vérité reste le Markdown local** : OpenProject est un miroir de
   lecture/diffusion. Un changement fait dans OP **n'est pas repris** dans le local
   (direction unique par conception — la reprise à jour est un WP de suivi).
5. **`--type`** : id numérique du type de work package à utiliser (défaut : le type
   par défaut de l'instance — « Tâche » la plupart du temps). Le nom « Tâche » ne
   suffit pas à l'API : c'est l'id qui compte, par instance.

## 4. Dépannage

| Symptôme | Cause probable / remède |
|---|---|
| `401` | token expiré ou mal copié → en recréer un (2.1) |
| `erreur réseau` / timeout | VPN / passerelle : l'instance est-elle joignable (le navigateur passe-t-il) ? |
| `401` avec cookie expiré | passerelle SSO/BIG-IP : recoller `OP_SSO_COOKIE` (copier l'en-tête `Cookie` du navigateur connecté) |
| `projet N inaccessible` | l'`op_id` est mauvais, ou le token n'a pas les droits sur ce projet |
| `aucun WP trouvé` | exécuter depuis la racine du chantier ; vérifier que `_meta/backlog/WP-*.md` existent |

> **Certificats** : l'outil ne vérifie pas le certificat TLS (`CERT_NONE`) — certains
> proxies d'entreprise (BIG-IP) font du MITM. Sur une instance sans proxy, préférer
> laisser la vérification active (à trancher par config — WP de suivi).

## 5. Passage en plugin (si ça prend de l'ampleur)

L'isolation est volontaire : `tools/op_sync/` ne référence **rien** en dehors de lui
(à part la lecture des fichiers de config du chantier — convention du kit). Pour en
faire un plugin : copier le dossier + le skill `ap-op-sync`, adapter les 3 chemins de
config (`.assistant.config` / `.assistant-projet.env` / `_meta/`) vers la config du
plugin. La surface d'écriture unique est déjà bornée (`op_id` + `mis_a_jour` +
`connexions.md`), ce qui rend le découpe propre.
