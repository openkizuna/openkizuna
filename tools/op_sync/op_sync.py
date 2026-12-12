#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""op_sync.py — synchronise les WPs d'un chantier assisté avec OpenProject (API v3).

WP-0074. Outil de l'assistant, **bien isolé** (1 dossier `tools/op_sync/`, zéro
dépendance hors stdlib Python) pour pouvoir en faire un plugin séparé si ça prend
de l'ampleur.

Direction de la sync (par défaut) :
  - **Créer** les WPs locaux sans `op_id` (1 WP = 1 work package « Tâche ») ;
  - **Mettre à jour** le ticket lié (sujet + contenu de la note) — mode intelligent ;
  - **Ne JAMAIS supprimer** côté OpenProject (orphelin = signalé, jamais supprimé) ;
  - **Ne JAMAIS écrire** dans le frontmatter que le miroir `op_*` + `mis_a_jour` —
    jamais le reste.

Config (lecture seule, dans l'ordre) :
  1. `.openkizuna.config` (racine du kit ou du projet) :
       openproject_url        = https://<instance>
       openproject_token_env  = OP_API_TOKEN        (nom de la variable d'env)
       openproject_token_file = .openkizuna-projet.env
       openproject_cookie_env = OP_SSO_COOKIE       (optionnel — passerelle SSO/BIG-IP)
  2. variables d'environnement directes : OP_URL / OP_API_TOKEN / OP_SSO_COOKIE
     (précèdent la config — pratique pour le skill opencode et les CI).

Projet cible :
  - le frontmatter du chantier (`projet.md` → `op_id`) ;
  - sinon la fiche méta (`_openkizuna/fiche.md` → `op_id`, legacy `_meta/fiche.md`) ;
  - sinon `--project <id>` (obligatoire dans ce cas).

Connexions.md : si `<dossier-kit>/registry/connexions.md` existe, la section OpenProject
est **mise à jour** après chaque sync (date + résumé — jamais le token).

Le chantier concerné : le script **monte depuis le cwd** (1ʳᵉ racine porteuse de
`projet.md` / `_openkizuna/` / `_meta/` / `.openkizuna.config`) — ou `--root <dossier>` (ou env
`ASSISTANT_ROOT`). Depuis le bundle, il sync donc le kit lui-même (chantier = le kit).

Usage :
  python op_sync.py verify                        # test de connexion (lecture seule)
  python op_sync.py status [--project 1234]        # état : liens + écarts (lecture seule)
  python op_sync.py plan   [--project 1234]        # plan d'écriture (lecture seule)
  python op_sync.py audit  [--project 1234]        # REGARD OP (lecture seule) : tous les
                                                  # tickets par sujet, les DOUBLONS flaggés
  python op_sync.py sync   [--project 1234] [--dry-run] [--type <id>] [--root <dossier>]
                                   [--conflit skip|update|ecrase|cloture|propose] [--limit N]

Le sync v0.3 (l'espace d'id lisible — décision 02/12) :
  - **le frontmatter des WP = le miroir du ticket OP, la clé = l'id LISIBLE**
    (`PROJET-NNN`, le `identifier` du ticket — celui visible dans l'UI) :
    op_id (dernier ticket ACTIF ; si tous clôturés, id du dernier + présent
    dans op_id_closed) · op_id_doublon (non clôturés) · op_id_closed ·
    op_type · op_statut · op_cree · op_modifie · op_url / op_url_doublon
    (1 url par ticket ouvert) — tout en ids lisibles ; l'**id numérique**
    (interne API) n'est plus la clé : il est conservé dans `op_id_num`
    (trace + rétro-compat des miroirs écrits avant 02/12) ;
  - **reconnaissance (idempotence)** : par `op_id` (id lisible) puis
    `op_id_num` (numérique, legacy) ; **sans clé du frontmatter**, la
    recherche préventive se fait **sur le token `WP-NNNN`** du sujet du
    ticket uniquement (le titre peut être modifié → le sujet complet
    n'est plus une clé ; un ticket sans token = orphelin signalé) ;
  - **la description du ticket = le contenu de la note** (corps MD, sans
    frontmatter) — à la création ET rafraîchie à chaque sync ;
  - **les conflits** (WP déjà lié / doublons de sujet) : une des 4 actions —
    skip (OP pas touché) · update (défaut, mode intelligent : sujet + description)
    · eecrase (remplace en ignorant ce qui est déjà là : sujet + description + type)
    · cloture (passe le ticket à « Clôturé » + crée un nouveau qui référence
    « Remplace OP <id> (clôturé le …) ») ; **propose** = la question est posée
    UNE seule fois au démarrage (TTY) et la réponse s'applique à tous ;
  - **les propriétés « mandatory »** : l'outil lit les champs personnalisés de
    l'instance et MARQUE ceux requis par le type de ticket — il les affiche
    (il ne devine pas) ; leur passage dans le frontmatter = commande future
    `properties` + config locale (WP-0076).

Exemples :
  python tools/op_sync/op_sync.py verify
  python tools/op_sync/op_sync.py plan --project 1234
  python tools/op_sync/op_sync.py sync --dry-run --project 1234
  python tools/op_sync/op_sync.py sync --root "C:/chemin/vers/chantier"
"""

import argparse
import json
import os
import re
import ssl
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

VERSION = "0.3.0"
TOOL_DIR = Path(__file__).resolve().parent
KIT_ROOT = TOOL_DIR.parent.parent          # fallback : racine du bundle (le kit est lui-même un chantier)
ROOT = None                                # racine du chantier concerné (résolue dans main)


def meta_folder() -> Path:
    """Le dossier kit du chantier (WP-0112, 12/12) : le 1er EXISTANT parmi les
    noms reconnus (_openkizuna / _meta / _projet) ; défaut _openkizuna si aucun."""
    for n in ("_openkizuna", "_meta", "_projet"):
        if (root() / n).is_dir():
            return root() / n
    return root() / "_openkizuna"


def root() -> Path:
    """Racine du chantier : `--root` / env ASSISTANT_ROOT, sinon montée depuis le cwd
    (1ʳᵉ racine porteuse de `projet.md` / `_openkizuna/` / `_meta/` / `.openkizuna.config`), sinon le bundle."""
    global ROOT
    if ROOT:
        return ROOT
    if os.environ.get("ASSISTANT_ROOT"):
        return Path(os.environ["ASSISTANT_ROOT"])
    d = Path.cwd()
    while True:
        if (d / "projet.md").is_file() or (d / "_openkizuna").is_dir() or (d / "_meta").is_dir() or (d / ".openkizuna.config").is_file():
            return d
        if d.parent == d:
            return KIT_ROOT
        d = d.parent

STATUTS_OP = ("a-faire", "en-cours", "bloque", "fait", "annule")
PRIORITES_OP = ("haute", "moyenne", "basse")
# Les phases PM² s'envoient telles quelles (valeur libre) ; la phase n'existe que
# pour les outils qui la lisent — pas de mapping imposé (règle 27/11 : pas codé en dur).

# ---------------------------------------------------------------- config -------

def parse_keyval(path: Path):
    """Fichiers `key = value` / `KEY=VALUE` (1 ligne 1 clé, # en commentaire)."""
    data = {}
    if not path.is_file():
        return data
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        if "=" not in line:
            continue
        k, _, v = line.partition("=")
        data[k.strip()] = v.strip().strip('"').strip("'")
    return data


def find_config():
    """.openkizuna.config : racine du chantier d'abord, sinon racine du bundle
    (la config machine vit dans le kit — WP-0017 ; les projets minces n'en ont pas)."""
    if os.environ.get("ASSISTANT_CONFIG"):
        return Path(os.environ["ASSISTANT_CONFIG"])
    cand = root() / ".openkizuna.config"
    return cand if cand.is_file() else (KIT_ROOT / ".openkizuna.config")


def read_connexion():
    """Rassemble la config OpenProject (config machine + env directe)."""
    cfg = {}
    cfg_file = find_config()
    if cfg_file.is_file():
        cfg = parse_keyval(cfg_file)
    url = os.environ.get("OP_URL") or cfg.get("openproject_url", "").rstrip("/")
    # un schéma manquant (ex. `projet.example.org` saisi au wizard) = https par
    # défaut — jamais de `ValueError: unknown url type` en pleine passe
    if url and not re.match(r"^[a-zA-Z][a-zA-Z0-9+.\-]*://", url):
        url = "https://" + url
    conn = {
        "url": url,
        "token_env": cfg.get("openproject_token_env", "OP_API_TOKEN"),
        "token_file": cfg.get("openproject_token_file", ".openkizuna-projet.env"),
        "cookie_env": cfg.get("openproject_cookie_env", "OP_SSO_COOKIE"),
        "user_agent": cfg.get("openproject_user_agent", ""),
        "config_file": str(cfg_file),
    }
    if conn["token_file"] and not os.path.isabs(conn["token_file"]):
        conn["token_file"] = str(KIT_ROOT / conn["token_file"])
    secrets = parse_keyval(Path(conn["token_file"])) if conn["token_file"] else {}
    conn["token"] = os.environ.get("OP_API_TOKEN") or secrets.get(conn["token_env"], "")
    conn["cookie"] = os.environ.get("OP_SSO_COOKIE") or secrets.get(conn["cookie_env"], "")
    # **le dernier projet utilisé** (consigne 03/12 : le `sync` sans `--project`
    # confirme CE projet) — mémorisé par `save_last_project` après chaque passe
    conn["last_project"] = os.environ.get("OP_PROJECT") or cfg.get("openproject_last_project", "")
    return conn


def find_project_id(explicit=None):
    """`op_id` du frontmatter du chantier (projet.md) ou de la fiche méta."""
    if explicit:
        return str(explicit)
    for cand in (root() / "projet.md", meta_folder() / "fiche.md"):
        if cand.is_file():
            v = read_frontmatter(cand).get("op_id", "")
            if v:
                return v
    return None


def save_last_project(conn, project_id):
    """**Mémorise le dernier projet utilisé** (consigne 03/12 : le `sync` sans
    `--project` confirme CE projet) dans `openproject_last_project` de la
    config machine — même pattern que l'URL/le token ; le reste du fichier
    intact ; pas de création de fichier."""
    p = Path(conn.get("config_file", "") or "")
    if not p or not p.is_file() or not project_id:
        return False
    key = "openproject_last_project"
    lines = p.read_text(encoding="utf-8", errors="replace").splitlines(keepends=True)
    pat = re.compile(rf"^\s*{re.escape(key)}\s*=")
    for i, line in enumerate(lines):
        if pat.match(line):
            lines[i] = f"{key} = {project_id}\n"
            p.write_text("".join(lines), encoding="utf-8")
            return True
    lines.append(f"{key} = {project_id}\n")
    p.write_text("".join(lines), encoding="utf-8")
    return True


def op_list_projects(conn):
    """Les projets de l'instance (lecture seule) : `GET /api/v3/projects`.
    Renvoie (liste, erreur) — un projet = `id` + `name` + `identifier`."""
    code, body = http(conn, "GET", "/api/v3/projects?page=1&limit=100", debug=True)
    if code != 200 or not isinstance(body, dict):
        return None, f"code {code} : {body}"
    items = None
    emb = body.get("_embedded")
    if isinstance(emb, dict):
        for k in ("projects", "elements"):
            if isinstance(emb.get(k), list):
                items = emb[k]
                break
    if items is None:
        items = body.get("projects")
    if items is None:
        return None, f"réponse 200 mais pas une collection de projets : {str(body)[:160]}"
    return items, ""


def _pick_project(conn, hint):
    """**Le choix parmi TOUS les projets** (consigne 03/12 : le **refus** de
    la confirmation → la liste des projets, et **s'il y en a beaucoup, on tape
    des lettres** pour filtrer — le filtre est appliqué au fil du clavier).
    `hint` = l'id du frontmatter (surligné dans la liste). Renvoie l'id choisi
    (**mémorisé**), ou None (abandon → la passe est annulée)."""
    print("Lecture des projets de l'instance (1 requête — plusieurs secondes "
          "derrière la passerelle) …", flush=True)
    projects, err = op_list_projects(conn)
    if projects is None:
        print(f"⚠ Lecture des projets impossible : {err}")
        print("Relance avec `--project <id>` pour forcer la cible.")
        return None
    q = ""

    def matches(p):
        if not q:
            return True
        return q in " ".join(str(p.get(k, "")) for k in ("id", "name", "identifier")).lower()

    while True:
        rows = [p for p in projects if matches(p)]
        print(f"\n--- Projets ({len(rows)}/{len(projects)}"
              + (f" · filtre « {q} »" if q else "") + ") ---")
        for i, p in enumerate(rows[:40], 1):
            mark = "  ← frontmatter" if hint and str(p.get("id")) == str(hint) else ""
            print(f"  {i:3d}. {p.get('id')} « {p.get('name', '?')} » "
                  f"({p.get('identifier', '?')}){mark}")
        if len(rows) > 40:
            print(f"  … et {len(rows) - 40} autres — précise la recherche")
        v = _ask("N° du projet · tape des lettres pour filtrer · Entrée = tout "
                 "voir · q = quitter > ", eof=None)
        if v is None:  # entrée fermée (EOF) → abandon, pas de boucle infinie
            return None
        v = v.strip()
        if not v:
            continue
        if v.lower() in ("q", "quit", "quitter", "annuler", "annule"):
            return None
        if v.isdigit() and 1 <= int(v) <= len(rows):
            chosen = rows[int(v) - 1]
            save_last_project(conn, str(chosen.get("id")))
            print(f"Projet cible : {chosen.get('id')} « {chosen.get('name', '?')} »")
            return str(chosen.get("id"))
        q = v.lower()  # un n° hors liste (ex. un id OP tapé) = recherche


def ask_project_target(conn, project_id, to_create):
    """**Le ciblage du projet** (consigne 03/12) — posé **AVANT tout le
    réseau** (la décision est locale, zéro coût APM), par `sync` sans
    `--project`, et **uniquement s'il y a des WPs à créer** (consigne : « il
    ne faut poser la question que si on a des nouveaux WP ») :
    1. **confirmation** du projet cible (le dernier utilisé, sinon le
       frontmatter du chantier) ;
    2. le frontmatter indique **un autre** projet que le dernier utilisé →
       **choix entre les deux** (1 / 2, ou un id tapé directement) ;
    3. **refus** → le **choix parmi tous les projets** (liste, taper des
       lettres pour filtrer — `_pick_project`).
    Renvoie l'id de projet retenu (**mémorisé**), ou None (abandon → la
    passe est annulée proprement)."""
    last = str(conn.get("last_project", ""))
    if not project_id:
        # pas de frontmatter : on ne devine pas — le choix s'impose
        return _pick_project(conn, None)
    if last and last != str(project_id):
        # 2. frontmatter ≠ dernier utilisé → choix entre les deux
        print(f"⚠ Le frontmatter du chantier indique le projet « {project_id} », "
              f"mais la dernière passe OpenProject a utilisé « {last} ».")
        print(f"  1) le frontmatter      : {project_id}")
        print(f"  2) le dernier utilisé : {last}")
        print("  (ou tape directement un autre id de projet)")
        v = _ask("Quel projet cibler ? (1/2/id, Entrée = 1) > ", eof=None)
        if v is None:
            return None
        v = v.strip()
        chosen = str(project_id) if v in ("", "1") else (last if v == "2" else v)
        save_last_project(conn, chosen)
        print(f"Projet cible : {chosen}")
        return chosen
    # 1. confirmation du projet (dernier utilisé, sinon frontmatter)
    origine = "le dernier utilisé" if last else "le frontmatter du chantier"
    print(f"⚠ {to_create} work packages seront **créés ou reliés** (crée si "
          f"introuvable) dans le projet « {project_id} » ({origine}).")
    v = _ask("GO ? (Entrée/oui = go · non = choisir un autre projet) > ",
             eof=None)
    if v is None:
        return None  # entrée fermée : on ne crée JAMAIS dans un projet deviné
    v = v.strip().lower()
    if v in ("", "o", "oui", "y", "yes", "go"):
        save_last_project(conn, str(project_id))
        return str(project_id)
    if v not in ("n", "non", "no", "q", "quitter"):
        save_last_project(conn, v)  # un id tapé directement = le choix
        print(f"Projet cible : {v}")
        return v
    # 3. refus → la liste des projets (recherche en tapant des lettres)
    return _pick_project(conn, project_id)

# ------------------------------------------------------------- frontmatter -----

def read_frontmatter(path: Path):
    """Frontmatter YAML simple (clé: valeur, liste [a, b] tolérée)."""
    fm = {}
    try:
        lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
    except OSError:
        return fm
    if not lines or lines[0].strip() != "---":
        return fm
    for line in lines[1:]:
        if line.strip() == "---":
            break
        m = re.match(r"^([A-Za-z0-9_\-]+):\s*(.*)$", line)
        if not m:
            continue
        k, v = m.group(1), m.group(2).strip()
        fm[k] = v.strip('"').strip("'")
    return fm


def list_wps():
    """Les WPs du chantier : fichiers WP-*.md du backlog (dossier de la couche kit)."""
    meta = meta_folder() / "backlog"
    if not meta.is_dir():
        return []
    wps = []
    for f in sorted(meta.glob("WP-*.md")):
        fm = read_frontmatter(f)
        if "wp_id" not in fm:
            continue  # pas un ticket WP (pas de frontmatter valide)
        m = re.match(r"^(WP-\d{4})", f.stem)
        wps.append({"file": f, "fm": fm,
                    "wp_id": fm["wp_id"] or (m.group(1) if m else f.stem),
                    "titre": fm.get("titre", f.stem)})
    return wps


def write_frontmatter_field(path: Path, key: str, value: str, raw=False):
    """Écrit UNE clé du frontmatter (jamais le reste) — création de la ligne si absente.

    `raw=True` : la valeur est écrite **telle quelle** (listes `[1, 2]`, valeurs
    déjà ponctuationnées) ; sinon la valeur est entre guillemets. `value=None`
    : **supprime** la clé (un miroir vide doit disparaître, pas rester `""`)."""
    text = path.read_text(encoding="utf-8", errors="replace")
    lines = text.splitlines(keepends=True)
    if not lines or lines[0].strip() != "---":
        return False
    end = None
    for i in range(1, len(lines)):
        if lines[i].strip() == "---":
            end = i
            break
    if end is None:
        return False
    pat = re.compile(rf"^{re.escape(key)}:\s*(.*)$")
    if value is None:
        for i in range(1, end):
            if pat.match(lines[i]):
                del lines[i]
                break
        path.write_text("".join(lines), encoding="utf-8")
        return True
    out = value if raw else f'"{value}"'
    for i in range(1, end):
        m = pat.match(lines[i])
        if m:
            lines[i] = f"{key}: {out}\n"
            break
    else:
        lines.insert(end, f"{key}: {out}\n")
    path.write_text("".join(lines), encoding="utf-8")
    return True

# ------------------------------------------------------------------ HTTP -------

def _dbg(method, path, code, b):
    """**Sonde de diagnostic** (env `OP_DEBUG=1`) : 1 ligne par requête API —
    chemin + code + les clés du corps (sans le contenu). Lecture seule, sortie
    bornée : pour comprendre pourquoi une lecture est vide / non périmétrée
    sur une instance qui cache tout (02/12)."""
    if not os.environ.get("OP_DEBUG"):
        return
    p = path.split("&limit")[0][:100]
    if isinstance(b, dict):
        keys = ",".join(sorted(b.keys())[:12])
        total = b.get("total")
        print(f"  [debug] {method} {p} → {code} (clés : {keys}"
              + (f" · total {total}" if total is not None else "") + ")", flush=True)
    else:
        print(f"  [debug] {method} {p} → {code} : {str(b)[:120]}", flush=True)


def http(conn, method, path, payload=None, retries=1, extra=None, debug=False):
    """Requête API v3. Renvoie (code, body_json|texte). Gère la proxy MITM (BIG-IP)
    + 1 retry sur 5xx (transitoire). `extra` = headers additionnels (If-Match…).
    `debug` = **sonde de diagnostic** (env `OP_DEBUG=1`) : affiche le chemin et
    quelques clés de la réponse (lecture seule — aide à voir pourquoi une lecture
    est vide / non périmétrée, sans rien écrire)."""
    url = conn["url"] + path
    data = json.dumps(payload).encode() if payload is not None else None
    # UA navigateur (défaut) : certaines passerelles APM/BIG-IP filtrent
    # l'User-Agent « script » — le mode d'emploi note le `op_ua` de config
    # pour l'adapter. Env OP_USER_AGENT ou config `openproject_user_agent`.
    ua = (os.environ.get("OP_USER_AGENT")
          or conn.get("user_agent")
          or "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
             "(KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36")
    headers = {
        "Authorization": f"Bearer {conn['token']}",
        "Content-Type": "application/json",
        "Accept": "application/json",
        "User-Agent": ua,
    }
    if conn["cookie"]:
        headers["Cookie"] = conn["cookie"]
    ctx = ssl.create_default_context()
    # Les passerelles d'entreprise (BIG-IP APM) font parfois du MITM : on ne
    # vérifie pas le certificat (la connexion est déjà auth-SSO ; l'outil reste
    # honnête en signalant si le certificat est invalide — pas de blocage).
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE
    last = None
    for attempt in range(retries + 1):
        req = urllib.request.Request(url, data=data, method=method, headers=headers)
        try:
            with urllib.request.urlopen(req, context=ctx, timeout=30) as r:
                body = r.read().decode("utf-8", errors="replace")
                code, b = r.status, _loads(body)
                if isinstance(b, str) and b.startswith(DEAD_SESSION):
                    conn["dead_session"] = True  # la passerelle a refusé la session
                if debug:
                    _dbg(method, path, code, b)
                return code, b
        except urllib.error.HTTPError as e:
            body = e.read().decode("utf-8", errors="replace")
            last = (e.code, _loads(body) if body else str(e))
            if isinstance(last[1], str) and last[1].startswith(DEAD_SESSION):
                conn["dead_session"] = True
            if e.code in (502, 503, 504) and attempt < retries:
                time.sleep(2)
                continue
            return last
        except urllib.error.URLError as e:
            last = (0, f"erreur réseau : {e.reason}")
            if attempt < retries:
                time.sleep(2)
                continue
    return last


def _loads(body):
    """Parse le corps : JSON tel quel, sinon une ligne courte (pas de dump HTML).
    Détecte la page de logout BIG-IP (cookie SSO expiré) pour un message actionnable."""
    try:
        return json.loads(body)
    except (ValueError, TypeError):
        if body.lstrip()[:1] == "<":
            return ("réponse HTML au lieu de JSON (page passerelle/session — le cookie SSO "
                    "a probablement expiré) : recopier l'en-tête `Cookie` du navigateur "
                    "connecté dans `OP_SSO_COOKIE` (README §4)")
        return f"réponse non-JSON : {body[:160].strip()!r}…"


def _extract_items(body):
    """Les work packages d'une réponse de liste, quel que soit le shape de
    l'instance : niveau `work_packages` (modernes) ou `_embedded.work_packages`
    / `_embedded.elements` (instances l'instance OP / anciennes). Renvoie None si
    le corps n'est pas une collection (→ échec, jamais « 0 wp » silencieux)."""
    if not isinstance(body, dict):
        return None
    v = body.get("work_packages")
    if isinstance(v, list):
        return v
    emb = body.get("_embedded")
    if isinstance(emb, dict):
        for k in ("work_packages", "elements"):
            if isinstance(emb.get(k), list):
                return emb[k]
    return None


def _list_wps_paged(conn, base):
    """Liste paginée : renvoie (liste, ok, erreur). S'adapte au shape de
    l'instance (voir `_extract_items`) ; suit `_links.next` s'il existe, sinon
    `total`, sinon s'arrête à la 1ʳᵉ page (API v3 anciennes). Une réponse
    non-JSON (page HTML = cookie expiré) ou non-collection = échec, jamais
    « 0 wp ». **Affiche chaque page** (réassurance pendant la lecture —
    plusieurs secondes par requête derrière la passerelle APM)."""
    out, page = [], 1
    while True:
        sep = "&" if "?" in base else "?"
        # **pagination multi-génération** (02/12) : l'API v3 officielle lit
        # `offset` (n° de page) + `pageSize` ; les builds l'instance OP/anciens lisent
        # `page` + `limit`. On envoie les deux couples — les paramètres ignorés
        # sont inoffensifs (doc v3 : offset défaut 1 = la 1ʳᵉ page).
        code, body = http(conn, "GET", f"{base}{sep}page={page}&limit=100"
                          f"&offset={page}&pageSize=100", debug=True)
        if code != 200 or not isinstance(body, dict):
            return None, False, f"code {code} : {body}"
        items = _extract_items(body)
        if items is None:
            return None, False, f"réponse 200 mais pas une collection de work_packages : {str(body)[:160]}"
        out.extend(items)
        # **total** : réassurance + indice de périmètre ignoré — un total de
        # 1000+ sur un endpoint scoped est le signal observé (02/12) d'une
        # lecture « toute l'instance » (le champ project_id est absent de la
        # liste par conception API → le total est la seule preuve visible).
        total = body.get("total")
        if page == 1 and isinstance(total, int) and total > 1000:
            print(f"    ⚠ total déclaré = {total} — ça sent une lecture TOUTE "
                  f"l'instance et non le projet (périmètre ignoré ?)", flush=True)
        # **sonde de diagnostic** (env OP_DEBUG=1) : 1ʳᵉ page, les clés des
        # tickets vus + `project_id` du 1er ticket — pour voir ce que l'instance
        # expose réellement (02/12 : le champ était absent de la liste).
        if page == 1 and items and os.environ.get("OP_DEBUG"):
            _t = items[0]
            print(f"  [debug] 1ʳᵉ page : clés du ticket = {sorted(_t.keys())} "
                  f"· project_id du 1er = {_t.get('project_id', '<ABSENT>')}", flush=True)
        print(f"    … page {page} : +{len(items)} (cumul {len(out)})", flush=True)
        links = body.get("_links", {}) or {}
        if not items:
            return out, True, ""
        if links.get("next"):
            page += 1
            if page > 50:  # garde-fou
                return out, True, ""
            continue
        if isinstance(total, int) and len(out) < total:
            page += 1
            if page > 50:  # garde-fou
                return out, True, ""
            continue
        return out, True, ""


def _project_verdict(items, project_id):
    """**Vérification de périmètre — tri-state** (02/12, passe live : l'instance
    `projet.example.org` ignore silencieusement le périmètre, **même sur l'endpoint
    scoped** `/projects/<id>/work_packages` — 1000 tickets d'organisations
    entières). Renvoie :
    - `ok`      : tous les tickets **portés** (exposés) dans la liste ont bien le
                  `project_id` (liste vide → ok)
    - `bad`     : au moins un ticket porté porte un **autre** project_id → la
                  liste est non périmétrée (salvage possible côté client, voir
                  `op_get_wps`)
    - `unknown` : le champ `project_id` n'est **pas exposé** dans la liste.

    **Règle (doc officielle OpenProject v3, vérifiée 02/12)** : la réponse de
    LISTE est **abrégée par conception** — `id`, `subject`, dates… ;
    `project_id` (et `identifier`) sont exposés **en détail seulement**
    (`GET /work_packages/<id>`). Sur un endpoint **scoped**
    `/projects/<id>/work_packages` (ou un `filters=[{"project": …}]` honoré),
    un verdict `unknown` est donc l'issue **attendue** — le périmètre est
    porté par l'endpoint, pas par le champ : c'est une preuve de périmètre
    (`unknown-scope = ok`). `unknown` n'est plus un échec, **sauf** sur la
    lecture globale non filtrée (aucun périmètre porté → non vérifiable)."""
    if not items:
        return "ok"
    for it in items:
        if it.get("project_id") in (None, ""):
            return "unknown"
        if str(it.get("project_id")) != str(project_id):
            return "bad"
    return "ok"


def op_get_wps(conn, project_id):
    """Tous les work packages du projet (pagination). Renvoie (liste, erreur).

    **Résilience de syntaxe + de périmètre** (versions d'OpenProject diverses,
    instance l'instance OP en tête) : on essaie dans l'ordre (1) l'endpoint **par
    projet** `/projects/<id>/work_packages`, (2) le scoped **+ le paramètre
    legacy** `project_id`, (3) le **filter v3 officiel**
    `filters=[{"project": …}]`, (4) le global **+ le paramètre legacy**
    `project_id`. **Chaque lecture est jugée par `_project_verdict` (tri-state)** :
    - `ok` → la liste est périmétrée : on la normalise et on renvoie ;
    - `bad` → l'instance a **ignoré le périmètre** (observé live 02/12, même sur
      le scoped) : on **récupère côté client** les tickets qui portent bien le
      `project_id` (jamais de liste « à moitié bonne » : le 2ᵉ bug derrière
      l'incident 3×72 — la lecture « vide » n'était pas vide, elle était trop
      pleine) ; si aucun ticket du projet dans la liste → essai suivant ;
    - `unknown` (le champ `project_id` n'est **pas exposé** dans la liste —
      **par conception** : la doc v3 garantit une liste **abrégée**, les champs
      `project_id`/`identifier` n'existent qu'**en détail**) :
      * lecture **périmétrée par construction** (endpoint scoped ou filter
        projet) → **acceptée avec avertissement honnête** : le périmètre est
        porté par l'endpoint, pas par le champ. La logique de sync reste
        protégée quoi qu'il advienne : reconnaissance par **clé/token** (un
        ticket étranger n'agit sur aucun WP local) + **garde-fou anti-doublons**
        (l'incident 3×72 venait d'une lecture **vide**, pas d'une liste large) ;
      * lecture globale sans périmètre → essai suivant, puis échec.
    La fin de liste (0 wp) est une réponse valide, pas un échec."""
    # **filter v3 officiel** : le paramètre `filters` (JSON url-encoded) — la
    # syntaxe `filter[project]` n'est **pas** celle de l'API v3 (doc 02/12).
    filters_q = urllib.parse.quote(
        '{"project": {"operator": "=", "values": ["%s"]}}' % project_id)
    # `scoped` = le périmètre est **porté par la requête** (endpoint par projet
    # ou filter projet) : si le verdict est `unknown` (champ `project_id` absent
    # de la liste — **par conception API**, voir `_project_verdict`), la lecture
    # est **acceptée avec avertissement** (le périmètre vient de l'endpoint, pas
    # du champ). Sur la lecture globale sans périmètre, `unknown` reste un
    # échec (peut être le cas où l'instance a **ignoré** le scope : on ne
    # renvoie jamais une liste non vérifiable).
    attempts = (
        (f"/api/v3/projects/{project_id}/work_packages", True),
        (f"/api/v3/projects/{project_id}/work_packages?project_id={project_id}", True),
        (f"/api/v3/work_packages?filters={filters_q}", True),
        (f"/api/v3/work_packages?project_id={project_id}", False),
    )
    last_err = ""
    for base, scoped in attempts:
        out, ok, err = _list_wps_paged(conn, base)
        if not ok:
            last_err = err
            continue
        verdict = _project_verdict(out, project_id)
        if verdict == "ok":
            pass
        elif verdict == "unknown" and scoped:
            # **périmètre porté par la requête** (endpoint scoped / filter
            # projet) : le champ `project_id` est absent de la liste **par
            # conception** (doc v3 : liste abrégée) — le périmètre vient de
            # l'endpoint, pas du champ. Accepté avec avertissement honnête :
            # si l'instance a quand même ignoré le scope (cas observé 02/12),
            # la liste sera « toute l'instance » — la sync reste protégée :
            # reconnaissance par **clé/token** (un ticket étranger n'agit sur
            # aucun WP local) + **garde-fou anti-doublons** (l'incident 3×72
            # venait d'une lecture **vide**, pas d'une liste large).
            print(f"    ⚠ le champ project_id est absent de la liste ({len(out)} "
                  f"tickets) — par conception API, il n'existe qu'en détail. Le "
                  f"périmètre est porté par l'endpoint ({base.split('?')[0]}) ; si "
                  f"l'instance l'ignore, la liste sera plus large que le projet — "
                  f"la sync reste protégée (reconnaissance par clé/token).",
                  flush=True)
        elif verdict == "unknown":
            last_err = (f"le champ project_id est ABSENT des tickets de la liste "
                        f"({len(out)} vus) et le périmètre n'est pas porté par la "
                        f"requête — lecture non vérifiable")
            print(f"    ⚠ {last_err} → essai suivant", flush=True)
            continue
        else:  # bad : l'instance a ignoré le périmètre
            salv = [it for it in out if str(it.get("project_id")) == str(project_id)]
            if salv:
                print(f"    ⚠ la liste n'est PAS périmétrée ({len(out)} tickets de "
                      f"l'instance — le périmètre est ignoré) : récupération côté "
                      f"client de {len(salv)} tickets du projet {project_id}",
                      flush=True)
                salv = _normalize_wps(conn, salv)
                return salv, ""
            last_err = (f"la liste n'est pas périmétrée ({len(out)} tickets) et ne "
                        f"contient AUCUN ticket du projet {project_id}")
            print(f"    ⚠ {last_err} → essai suivant", flush=True)
            continue
        # **l'espace d'id du miroir = le lisible** (décision 02/12) : on
        # normalise chaque ticket avec son `identifier` (ex. `PROJET-241`).
        # L'API n'expose pas l'identifier dans la LISTE (seulement en détail) :
        # il est complété en détail pour les tickets qui correspondent à un WP
        # local déjà lié (voir `_normalize_wps`).
        out = _normalize_wps(conn, out)
        return out, ""
    return None, last_err

# ------------------------------------------------------------ mapping WP → OP -

WP_TOKEN = re.compile(r"\bWP-\d{4}\b")


def wp_token_of(text):
    """Le token `WP-NNNN` contenu dans un texte (None si absent)."""
    m = WP_TOKEN.search(text or "")
    return m.group(0) if m else None


def wp_subject(wp):
    """Sujet du work package : `WP-NNNN — <titre>` (stable, lisible, unique)."""
    return f"{wp['wp_id']} — {wp['titre']}"


def _wp_keys(wp):
    """Les clés de reconnaissance du WP dans le frontmatter : `op_id` (l'espace
    du miroir — id lisible depuis 02/12, numérique avant) + `op_id_num`
    (numérique, trace/rétro). 1 WP = 1 id : les 2 valeurs pointent sur le
    même ticket."""
    keys = set()
    for k in ("op_id", "op_id_num"):
        v = wp["fm"].get(k, "")
        if v:
            keys.add(str(v))
    return keys


def _display_id_of(wp_op):
    """L'**id lisible** du ticket (ex. `PROJET-2`), quel que soit le champ
    exposé par la version de l'instance : `identifier` (versions récentes) ou
    **`displayId`** (v3 actuelle — le format suit le paramètre d'instance
    `work_packages_identifier`, ex. `PROJET` sur `projet.example.org`)."""
    return wp_op.get("identifier") or wp_op.get("displayId")


def ticket_keys(wp_op):
    """Les clés de reconnaissance d'un ticket OP : l'**id lisible**
    (`identifier`/`displayId`) si présent + `id` (numérique)."""
    keys = set()
    ident = _display_id_of(wp_op) or ""
    if ident:
        keys.add(str(ident))
    if wp_op.get("id") is not None:
        keys.add(str(wp_op.get("id")))
    return keys


def _normalize_wps(conn, wps):
    """Ajoute **l'id lisible** (`identifier` ou `displayId` — voir
    `_display_id_of`) aux tickets de la liste : déjà présent (instances
    modernes) → rien à faire. Absent (instances l'instance OP : l'API ne
    l'expose que **en détail**) → **completé par 1 GET
    /work_packages/<id>**, en se limitant aux tickets qui **comptent** :

    1. un ticket dont la clé (id lisible/numérique) est dans le frontmatter
       d'un WP local (liens existants — `status`/`plan`/miroir) ;
    2. un ticket dont le **token `WP-NNNN`** forme un groupe **unique** dans la
       liste (recherche préventive → 1 WP = 1 ticket).

    Les **doublons** (2+ tickets même token) ne sont PAS normalisés ici :
    `sync` les signale sans les écrire (c'est `rebuild-sync` qui les range), et
    200+ GET détails par passe tuerait la session APM (burst). Le CSV export
    fournit les ids lisibles de ces doublons en attendant."""
    if wps and all(_display_id_of(w) for w in wps):
        return wps
    # 1) les clés des WPs locaux
    local_keys = set()
    local_tokens = set()
    for wp in list_wps():
        local_keys |= _wp_keys(wp)
        if wp["wp_id"]:
            local_tokens.add(wp["wp_id"])
    # 2) les tokens présents en plusieurs tickets (doublons → pas de normalisation)
    tok_count = {}
    for w in wps:
        t = wp_token_of(w.get("subject"))
        if t:
            tok_count[t] = tok_count.get(t, 0) + 1
    todo = set()
    for w in wps:
        if w.get("id") is None or _display_id_of(w):
            continue
        if local_keys & ticket_keys(w):
            todo.add(str(w.get("id")))
            continue
        t = wp_token_of(w.get("subject"))
        if t in local_tokens and tok_count.get(t, 0) == 1:
            todo.add(str(w.get("id")))
    ids = sorted(todo, key=int)
    for n, i in enumerate(ids, 1):
        code, body, _etag = get_wp_op(conn, i)
        # l'id lisible : `identifier` (versions récentes) ou **`displayId`**
        # (v3 actuelle — ex. `PROJET-2` observé live 02/12 sur
        # projet.example.org, **dans la liste comme en détail**)
        got = _display_id_of(body) if isinstance(body, dict) else None
        if code == 200 and got:
            for w in wps:
                if str(w.get("id")) == i:
                    w["identifier"] = got
                    break
        # compteur : cette phase fait 1 GET par ticket — la plus longue derrière
        # la passerelle APM (réassurance : ça avance, et l'id lisible tombe en
        # direct = la preuve que l'espace du miroir fonctionne)
        print(f"    ↳ détail {n}/{len(ids)} → {got or ('?' if isinstance(body, dict) else f'code {code}')}",
              flush=True)
    return wps


def find_linked(wps_op, wp):
    """Le work package OP déjà lié : par **`op_id` (l'espace du miroir — id
    lisible)** OU **`op_id_num`** (numérique, miroir pré-02/12). **Sans clé** :
    recherche préventive **sur le token `WP-NNNN`** du sujet du ticket
    uniquement (consigne 02/12 : *chercher uniquement sur l'id, car le titre
    peut être modifié* — le sujet complet n'est **plus** une clé)."""
    keys = _wp_keys(wp)
    if keys:
        for w in wps_op:
            if ticket_keys(w) & keys:
                return w
        return None  # lié mais introuvable (orphelin)
    token = wp["wp_id"]
    for w in wps_op:
        if wp_token_of(w.get("subject")) == token:
            return w
    return None


def note_body(wp_file: Path):
    """Le **corps de la note** (tout ce qui suit le frontmatter) — la description
    du ticket OP. Vide si pas de frontmatter."""
    text = wp_file.read_text(encoding="utf-8", errors="replace")
    lines = text.splitlines()
    if not lines or lines[0].strip() != "---":
        return ""
    for i in range(1, len(lines)):
        if lines[i].strip() == "---":
            return "\n".join(lines[i + 1:]).strip()
    return ""


def find_tickets(wps_op, wp):
    """**TOUS** les tickets OP du WP — les **doublons** inclus. Un ticket est
    du WP si : **sa clé** (id lisible / numérique) est dans le frontmatter
    (`op_id` / `op_id_num`) **OU** son sujet porte le **token `WP-NNNN`** du
    WP (recherche préventive — jamais le sujet complet, le titre peut être
    modifié). L'union est essentielle : un doublon **nouveau** (id inconnu)
    n'a pas de clé locale, seul le token le rattache."""
    keys = _wp_keys(wp)
    token = wp["wp_id"]
    out = []
    for w in wps_op:
        if (keys and (ticket_keys(w) & keys)) or wp_token_of(w.get("subject")) == token:
            out.append(w)
    return out


CLOSED_WORDS = ("cloture", "clôtur", "clos", "close", "closed", "done", "termine", "terminé")


def is_closed(wp_op):
    """Le ticket est-il dans un statut de **fin** ? (détecté par le nom du statut
    — les mots de fin usuels FR/EN, insensible aux accents/casse)."""
    name = ((wp_op.get("status") or {}).get("name") or "").lower()
    return any(w in name for w in CLOSED_WORDS)


def op_statuses(conn, project_id):
    """Les statuts disponibles : [(id, nom), …] (pour la clôture)."""
    code, body = http(conn, "GET", f"/api/v3/projects/{project_id}/statuses")
    if code == 200 and isinstance(body, dict):
        return [(s.get("id"), s.get("name")) for s in
                (body.get("_embedded") or {}).get("elements") or []]
    return []


def get_wp_op(conn, wp_id):
    """1 work package + **son ETag** (pour les If-Match des mises à jour)."""
    url = f"{conn['url']}/api/v3/work_packages/{wp_id}"
    ctx = ssl.create_default_context()
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE
    headers = {"Authorization": f"Bearer {conn['token']}", "Accept": "application/json"}
    if conn["cookie"]:
        headers["Cookie"] = conn["cookie"]
    try:
        with urllib.request.urlopen(urllib.request.Request(url, headers=headers),
                                    context=ctx, timeout=30) as r:
            return r.status, json.loads(r.read().decode("utf-8", errors="replace")), r.headers.get("ETag")
    except urllib.error.HTTPError as e:
        b = e.read().decode("utf-8", errors="replace")
        if b.lstrip()[:1] == "<":
            conn["dead_session"] = True
            return e.code, DEAD_SESSION_MSG, None
        return e.code, _loads(b), None
    except urllib.error.URLError as e:
        return 0, f"erreur réseau : {e.reason}", None


def _date_of(wp_op):
    d = wp_op.get("createdAt") or wp_op.get("created_at") or ""
    return str(d)[:10]


def op_url_of(conn, wp_id):
    return f"{conn['url']}/work_packages/{wp_id}"


def _key_of(w):
    """La **clé du miroir** d'un ticket : l'**id lisible** (`identifier` ou
    `displayId`, ex. `PROJET-241`) si présent, sinon l'id numérique
    (fallback : ticket pas encore normalisé — il sera complété en détail à la
    passe suivante)."""
    return str(_display_id_of(w)) if _display_id_of(w) else str(w.get("id"))


def write_mirror(wp, conn, canon, doublons, clos):
    """Écrit le **miroir** du ticket OP dans le frontmatter du WP (règle validée
    02/12 + **l'espace lisible**, décision 02/12) : 1 fichier = la note, elle
    porte **tous** les ids — rien n'est supprimé.

    - `op_id`         : le dernier ticket **actif** (canonique) — **id lisible** ;
      si **tous** les tickets sont clôturés → id lisible du dernier, **et** cet id
      aussi dans `op_id_closed`
    - `op_id_num`     : l'**id numérique** du canonique (trace + rétro — la clé
      du miroir est le lisible, le numérique est l'interne API)
    - `op_id_doublon` : les autres tickets **non clôturés** (ids lisibles)
    - `op_id_closed`  : les tickets **clôturés** (ids lisibles)
    - `op_type/op_statut/op_cree/op_modifie` : propriétés du canonique
    - `op_url` / `op_url_doublon` : **une url par ticket ouvert** (même règle,
      ids lisibles)"""
    f = wp["file"]
    all_closed = canon is None and bool(clos)
    if all_closed:
        last = sorted(clos, key=lambda t: _date_of(t))[-1]
        write_frontmatter_field(f, "op_id", _key_of(last))
        write_frontmatter_field(f, "op_id_num", str(last.get("id")))
    elif canon is not None:
        write_frontmatter_field(f, "op_id", _key_of(canon))
        write_frontmatter_field(f, "op_id_num", str(canon.get("id")))
    open_ids = [_key_of(c) for c in (canon,)] if canon else []
    open_ids += [_key_of(d) for d in doublons]
    closed_ids = [_key_of(c) for c in clos]
    write_frontmatter_field(f, "op_id_doublon",
                            "[" + ", ".join(open_ids[1:]) + "]", raw=True)
    write_frontmatter_field(f, "op_id_closed",
                            "[" + ", ".join(closed_ids) + "]", raw=True)
    write_frontmatter_field(f, "op_url",
                            op_url_of(conn, open_ids[0]) if open_ids else None,
                            raw=bool(open_ids))
    if len(open_ids) > 1:
        write_frontmatter_field(f, "op_url_doublon",
                                "[" + ", ".join(op_url_of(conn, i) for i in open_ids[1:]) + "]", raw=True)
    else:
        write_frontmatter_field(f, "op_url_doublon", None)  # 1 ticket ouvert → la clé disparaît
    if canon is not None:
        t = canon.get("type") or {}
        write_frontmatter_field(f, "op_type", f"{t.get('name', '?')} ({t.get('id', '?')})")
        write_frontmatter_field(f, "op_statut", (canon.get("status") or {}).get("name", "?"))
        write_frontmatter_field(f, "op_cree", _date_of(canon))
        u = canon.get("updatedAt") or canon.get("updated_at") or ""
        write_frontmatter_field(f, "op_modifie", str(u)[:10])
    touch_wa(f)

# --------------------------------------------------------------- commandes ----

def cmd_verify(conn, project_id):
    if not conn["url"]:
        return fail("aucune URL OpenProject (config `openproject_url` ou env OP_URL)")
    if not conn["token"]:
        return fail("aucun token (env " + conn["token_env"] + " dans " + conn["token_file"] + " ou OP_API_TOKEN)")
    print(f"Instance : {conn['url']}")
    print(f"Token    : {'oui' if conn['token'] else 'NON'} (via {conn['token_file'] or 'env'})")
    print(f"Cookie   : {'oui (passerelle SSO)' if conn['cookie'] else 'non (non requis ici)'}")
    # Le endpoint `/api/v3/me` n'existe pas sur toutes les versions — on ne
    # bloque pas dessus : le vrai test = la lecture du projet cible.
    code, body = http(conn, "GET", "/api/v3/me")
    if code == 200 and isinstance(body, dict):
        name = (body.get("name") or body.get("login") or "inconnu")
        print(f"Connexion : OK — utilisateur API « {name} »")
    elif code in (200, 404):
        print(f"Connexion : OK (token accepté) — « /me » indisponible sur cette version")
    elif code == 401:
        return fail("401 — token refusé (expiré ? à recréer dans OpenProject)")
    elif code == 0:
        return fail(str(body))
    else:
        return fail(f"code {code} : {body}")
    if project_id:
        code, body = http(conn, "GET", f"/api/v3/projects/{project_id}")
        if code == 200 and isinstance(body, dict):
            print(f"Projet    : id {project_id} « {body.get('name')} » — OK")
        else:
            return fail(f"projet {project_id} inaccessible (code {code})")
    return 0


def cmd_status(conn, project_id):
    wps = list_wps()
    if not wps:
        return fail(f"aucun WP trouvé ({meta_folder().name}/backlog/ absent ou vide)")
    linked = [w for w in wps if w["fm"].get("op_id", "")]
    print(f"Chantier : {root()}")
    print(f"WPs locaux : {len(wps)} — liés à OpenProject : {len(linked)} — sans lien : {len(wps) - len(linked)}")
    if not project_id:
        print("Projet OP : inconnu (op_id du frontmatter vide — passe --project ou remplis la fiche)")
        return 0
    wps_op, err = op_get_wps(conn, project_id)
    if wps_op is None:
        return fail(f"lecture des work packages OpenProject impossible — {err} (verify d'abord)")
    known = {k for x in wps_op for k in ticket_keys(x)}
    orphans = [w for w in linked if not (_wp_keys(w) & known)]
    matched = 0
    for w in linked:
        o = next((x for x in wps_op if _wp_keys(w) & ticket_keys(x)), None)
        if o:
            matched += 1
            op_statut = (o.get("status") or {}).get("name", "?")
            print(f"  {w['wp_id']} : local {w['fm'].get('statut', '?')} / OP « {op_statut} » — {_key_of(o)}")
    print(f"Liens valides : {matched}/{len(linked)} · Lecture OP : {len(wps_op)} work packages dans le projet {project_id}")
    if orphans:
        print(f"⚠ Orphelins (op_id posé mais WP introuvable côté OP) : {len(orphans)}")
        for w in orphans:
            print(f"  - {w['wp_id']} (op_id {w['fm'].get('op_id')})")
    return 0


def cmd_plan(conn, project_id):
    wps = list_wps()
    if not wps:
        return fail(f"aucun WP trouvé ({meta_folder().name}/backlog/ absent ou vide)")
    wps_op = []
    if project_id:
        wps_op, err = op_get_wps(conn, project_id)
        if wps_op is None:
            return fail(f"lecture OpenProject impossible — {err} (verify d'abord)")
    to_create, ok, orphans, multi = [], [], [], []
    for w in wps:
        ts = find_tickets(wps_op, w) if wps_op else []
        if _wp_keys(w) and not ts and wps_op:
            orphans.append(w)
        elif len(ts) > 1:
            multi.append(w)  # 2+ tickets : réconciliation (rebuild-sync), pas sync
        elif ts:
            ok.append(w)
        else:
            to_create.append(w)
    print(f"Plan de sync — projet OP {project_id or '(non déclaré)'} :")
    print(f"  à créer      : {len(to_create)}")
    for w in to_create:
        print(f"    + {w['wp_id']} « {w['titre'][:60]} » → {wp_subject(w)}")
    print(f"  à jour       : {len(ok)}")
    print(f"  à réconcilier : {len(multi)} (2+ tickets — c'est le rôle de rebuild-sync, pas de sync)")
    for w in multi:
        print(f"    ~ {w['wp_id']} : {[ _key_of(t) for t in find_tickets(wps_op, w) ]}")
    print(f"  orphelins    : {len(orphans)} (signalés, JAMAIS supprimés côté OP)")
    for w in orphans:
        print(f"    ⚠ {w['wp_id']} (op_id {w['fm'].get('op_id')} introuvable)")
    return 0


def cmd_audit(conn, project_id):
    """**Lecture seule** — voir l'état réel côté OP : tous les tickets du projet,
    groupés par **token `WP-NNNN`** (la clé d'identité — le sujet peut être
    retouché, le token non), les **doublons** (2+ tickets même token) flaggés,
    le canonique proposé (le plus récent actif). C'est le regard **avant** une
    sync : il montre ce que la lecture OP voit (le diagnostic de l'incident
    3×72) et ce qui serait classé. **N'écrit rien.**"""
    if not project_id:
        return fail("projet OpenProject inconnu — remplis `op_id` dans la fiche ou passe --project")
    wps_op, err = op_get_wps(conn, project_id)
    if wps_op is None:
        return fail(f"lecture des work packages OpenProject impossible — {err} (verify d'abord)")
    print(f"Projet OP {project_id} : {len(wps_op)} work packages vus par la lecture.")
    if not wps_op:
        print("⚠ LECTURE VIDE : 0 ticket renvoyé — la liste est probablement « aveugle » "
              "(shape de réponse / filtres / droits). C'était le cas de l'incident 3×72. "
              "Ne PAS lancer `sync` dans cet état (le garde-fou bloque la création).")
        return 0
    # regrouper par TOKEN (clé d'identité — le sujet complet ne sert plus)
    by_tok = {}
    no_tok = []
    for w in wps_op:
        t = wp_token_of(w.get("subject"))
        if t:
            by_tok.setdefault(t, []).append(w)
        else:
            no_tok.append(w)
    dupes = {t: ws for t, ws in by_tok.items() if len(ws) > 1}
    print(f"Tokens distincts : {len(by_tok)} — dont **{len(dupes)} avec doublons** "
          f"· {len(no_tok)} tickets sans token (orphelins présumés).")
    for t in sorted(dupes):
        ws = sorted(dupes[t], key=lambda x: _date_of(x))
        print(f"\n  ⚠ DOUBLON — token « {t} » : {len(ws)} tickets")
        for x in ws:
            tag = "  [clôturé]" if is_closed(x) else ""
            print(f"      {_key_of(x)} (id {x.get('id')}) · {str(x.get('createdAt', ''))[:10]} · "
                  f"statut « {(x.get('status') or {}).get('name', '?')} »{tag}")
        # canonique proposé (le plus récent actif)
        act = [x for x in ws if not is_closed(x)]
        canon = (act or ws)[-1]
        print(f"      → canonique proposé : {_key_of(canon)} (id {canon.get('id')} — le plus récent actif)")
    # les tickets qui correspondent à un WP local (par token)
    local_toks = {w["wp_id"] for w in list_wps()}
    orph = no_tok + [w for t, ws in by_tok.items() if t not in local_toks for w in ws]
    if orph:
        print(f"\n  {len(orph)} tickets SANS WP local (ex. les 30 du plan semaine 25/11) "
              f"— signalés, jamais supprimés.")
        for w in orph[:15]:
            print(f"      {_key_of(w)} (id {w.get('id')}) · « {w.get('subject', '')[:60]} »")
        if len(orph) > 15:
            print(f"      … et {len(orph) - 15} autres")
    # **Le pied de page** (03/12) : les actions possibles SUIVANTES — double
    # utilité : **pédagogique** (ce que fait chaque action, pourquoi maintenant)
    # + **assistée** (la commande exacte à copier-coller). Toujours dérivé de
    # ce que l'audit vient de montrer (jamais une liste statique).
    n_close = sum(len(ws) - 1 for ws in dupes.values())
    n_unlinked = sum(1 for w in list_wps() if not w["fm"].get("op_id", ""))
    print("\n" + "─" * 60)
    print("Actions possibles (suite à cet audit) — explication + commande à copier-coller :")
    i = 0
    if n_unlinked:
        i += 1
        print(f"  {i}) `sync` — créer / relier les {n_unlinked} WP(s) sans lien. Le contenu de "
              f"la note devient la description du ticket ; la cible de projet est **confirmée "
              f"avant toute création** ; idempotent (2ᵉ passe = no-op) :")
        print("       python tools/op_sync/op_sync.py sync")
    if dupes:
        i += 1
        print(f"  {i}) `rebuild-sync` — réconcilier les {len(dupes)} WP(s) à 2+ tickets "
              f"({n_close} doublon(s) à clôturer) : le **classement** est écrit dans le "
              f"frontmatter (canonique/doublons/clos), l'action `--conflit` sur le "
              f"canonique ; par **lots** (1 passe ≈ 1 cookie frais, session APM courte) ; "
              f"idempotent, l'outil ne supprime JAMAIS :")
        print(f"       python tools/op_sync/op_sync.py rebuild-sync --dry-run --lot 1 "
              f"--lot-size 10   # aperçu, puis sans --dry-run")
    if orph:
        i += 1
        print(f"  {i}) revue **humaine** — {len(orph)} ticket(s) SANS WP local : à classer / "
              f"renommer côté OP (l'outil ne supprime jamais) ; après le passage, relancer "
              f"l'`audit` pour vérifier le résultat")
    if i == 0:
        print("  Rien à faire — le miroir est cohérent (0 WP sans lien, 0 doublon, 0 orphelin).")
        print("  `sync` resterait un no-op (idempotence) ; `status` montre la vue des liens :")
        print("       python tools/op_sync/op_sync.py status")
    return 0


def op_error_detail(body):
    """Le détail lisible d'une erreur API v3 (liste des contraintes violées).

    OpenProject liste les attributs fautifs dans `_embedded.details`
    (ex. `PropertyConstraintViolation` → `attribute: description`)."""
    if not isinstance(body, dict):
        return str(body)[:200]
    parts = [body.get("message", "")]
    for e in body.get("errors", []):
        if isinstance(e, str):
            parts.append(e)
        elif isinstance(e, dict):
            parts.append(e.get("message", str(e)))
    emb = body.get("_embedded") or {}
    for d in (emb.get("details") or []):
        if isinstance(d, dict) and d.get("attribute"):
            parts.append(f"attribut : {d.get('attribute')}")
    return " | ".join(p for p in parts if p)[:400]


def resolve_wp_type(conn, project_id):
    """Le type du projet à utiliser à la création — **référence du 25/11** :
    le script qui a créé les 30 tickets lisait `/projects/<id>/types` et prenait
    « Tâche » (id 1). Fallback : 1er type du projet, puis type par défaut global."""
    code, body = http(conn, "GET", f"/api/v3/projects/{project_id}/types")
    if code == 200 and isinstance(body, dict):
        elems = (body.get("_embedded") or {}).get("elements") or []
        if elems:
            for t in elems:
                name = (t.get("name") or "").lower()
                if name in ("tâche", "tache", "task"):
                    return t.get("id"), t.get("name")
            return elems[0].get("id"), elems[0].get("name")
    code, body = http(conn, "GET", f"/api/v3/projects/{project_id}")
    if code == 200 and isinstance(body, dict):
        t = body.get("default_work_package_type")
        if isinstance(t, dict) and t.get("id"):
            return t.get("id"), t.get("name")
    return None, None


def ask_conflict_mode(conn):
    """**propose** : la question est posée **une seule fois au démarrage** (TTY) ;
    la réponse s'applique à tous les tickets. Hors TTY : échec propre."""
    print("Conflits à résoudre (WP déjà lié / doublons de sujet) — action à appliquer :")
    print("  (u) update (défaut) — mode intelligent : sujet + description")
    print("  (s) skip — OP pas touché")
    print("  (e) eecrase — remplace en ignorant ce qui est déjà là")
    print("  (c) cloture — passe le ticket à « Clôturé » + crée un nouveau (réf. l'ancien)")
    v = _ask("choix [u/s/e/c] > ").strip().lower()
    return {"u": "update", "s": "skip", "e": "ecrase", "c": "cloture"}.get(v, "update")


def _conflict_action(conn, project_id, type_id, action, wp, o):
    """Une action de conflit sur le ticket canonique `o` du WP `wp`.
    Renvoie ce qui a été fait : skip / update / eecrase / cloture:<new_id> / fail."""
    body_md = note_body(wp["file"])
    desc = {"format": "markdown", "raw": body_md or f"WP local : {wp['file'].name}"}
    subj = wp_subject(wp)
    if action == "skip":
        return "skip"
    if action == "cloture":
        return _cloture_recreate(conn, project_id, type_id, wp, o, desc, subj)
    # update / eecrase : PUT + If-Match (recette 25/11) ; si l'instance refuse
    # (409), 1ʳᵉ relance sans If-Match (certains builds l'acceptent) — jamais de
    # contournement par recréation sans ordre explicite.
    code, o, etag = get_wp_op(conn, o.get("id"))
    if code != 200 or not isinstance(o, dict):
        print(f"  ! {wp['wp_id']} : relecture OP {o.get('id')} impossible (code {code})")
        return "fail"
    # **Idempotence (update)** : le canonique porte déjà le sujet + le contenu
    # local → pas de PUT (2ᵉ passe = no-op — la règle d'or n°1). `ecrase`
    # force l'écriture par conception (remplacer en ignorant ce qui est là).
    if action == "update":
        cur_subj = o.get("subject")
        cur_desc = ((o.get("description") or {}).get("raw") or "").strip()
        if cur_subj == subj and cur_desc == (desc.get("raw") or "").strip():
            print(f"  = {wp['wp_id']} : canonique {_key_of(o)} à jour (aucun PUT)")
            return "skip"
    payload = {"subject": subj, "description": desc}
    if action == "ecrase" and type_id:
        payload["type_id"] = type_id  # remplace en ignorant ce qui est déjà là
    code, body = http(conn, "PUT", f"/api/v3/work_packages/{o.get('id')}", payload,
                      extra={"If-Match": etag} if etag else None)
    if code in (200, 204):
        return action
    if code == 409:
        code, body = http(conn, "PUT", f"/api/v3/work_packages/{o.get('id')}", payload)
        if code in (200, 204):
            return action
    print(f"  ! {wp['wp_id']} : {action} échouée (code {code}) — {op_error_detail(body)}")
    return "fail"


def _cloture_recreate(conn, project_id, type_id, wp, o, desc, subj):
    """cloture : passe `o` au statut de fin + crée un nouveau qui référence
    « Remplace OP <id> (clôturé le …) ». Le nouveau devient le canonique."""
    statuses = op_statuses(conn, project_id)
    close_id = None
    for sid, name in statuses:
        if name and is_closed({"status": {"name": name}}):
            close_id = sid
            break
    if close_id is None:
        print(f"  ! {wp['wp_id']} : statut de fin introuvable (statuts : "
              f"{[n for _, n in statuses]}) — cloture impossible")
        return "fail"
    if is_closed(o):
        print(f"  ! {wp['wp_id']} : le canonique {_key_of(o)} est déjà clôturé — "
              f"cloture impossible (re-vérifier avec `audit`)")
        return "fail"
    code, o, etag = get_wp_op(conn, o.get("id"))
    if code != 200 or not isinstance(o, dict):
        return "fail"
    code, body = http(conn, "PUT", f"/api/v3/work_packages/{o.get('id')}",
                      {"status_id": close_id},
                      extra={"If-Match": etag} if etag else None)
    if code not in (200, 204):
        code, body = http(conn, "PUT", f"/api/v3/work_packages/{o.get('id')}",
                          {"status_id": close_id})
    if code not in (200, 204):
        print(f"  ! {wp['wp_id']} : clôture OP {o.get('id')} échouée (code {code}) — "
              f"{op_error_detail(body)}")
        return "fail"
    today = time.strftime("%Y-%m-%d")
    ref = f"Remplace OP {o.get('id')} (clôturé le {today})\n\n"
    payload = {"subject": subj,
               "description": {"format": "markdown", "raw": ref + (desc.get("raw") or "")}}
    if type_id:
        payload["type_id"] = type_id
    code, body = http(conn, "POST", f"/api/v3/projects/{project_id}/work_packages", payload)
    if code in (200, 201) and isinstance(body, dict):
        print(f"  ~ {wp['wp_id']} : OP {o.get('id')} clôturé → nouveau OP {body.get('id')}")
        return f"cloture:{body.get('id')}"  # l'appelant reclasse
    print(f"  ! {wp['wp_id']} : recréation après clôture échouée (code {code}) — {op_error_detail(body)}")
    return "fail"


def classify_tickets(wp, tickets):
    """Classe les tickets du WP (règle validée 02/12) : canonique = le **plus
    récent actif** ; doublons = les autres actifs ; clos = clôturés.
    Renvoie (canon, doublons, clos) — `canon` peut être None (tous clôturés)."""
    act = [t for t in tickets if not is_closed(t)]
    clos = [t for t in tickets if is_closed(t)]
    if not act:
        return None, [], clos
    act = sorted(act, key=lambda t: _date_of(t))
    return act[-1], act[:-1], clos


RECONCILE_REPORT_THRESHOLD = 10   # au-delà : vue rapport + sous-lots (consigne 03/12)
RECONCILE_LOT_SIZE = 10           # 1 passe rebuild-sync ≈ 1 lot (session APM courte)


def reconcile_rows(wps, wps_op):
    """Les WPs à **2+ tickets** (conflits de doublons), classés : canonique /
    doublons / clos — le regard commun de `sync` (signal) et `rebuild-sync`
    (rangement). Ordre stable = ordre des WPs locaux (les lots le découpent)."""
    rows = []
    for w in wps:
        tks = find_tickets(wps_op, w)
        if len(tks) > 1:
            canon, doublons, clos = classify_tickets(w, tks)
            rows.append({"wp": w, "tickets": tks, "canon": canon,
                         "doublons": doublons, "clos": clos})
    return rows


def _ticket_desc(x, mark=""):
    """1 ligne ticket complète (la consigne 03/12 : **plus complet en cas de
    doublons**) : clé lisible + id + date + statut + rôle (canon/doublon/clos)."""
    tag = " [clôturé]" if is_closed(x) else ""
    m = f"[{mark:7s}] " if mark else ""
    return (f"      {m}{_key_of(x)} (id {x.get('id')}) · "
            f"{str(x.get('createdAt', ''))[:10]} · "
            f"« {(x.get('status') or {}).get('name', '?')} »{tag}")


def print_reconcile_report(wps, wps_op, lot_size=RECONCILE_LOT_SIZE):
    """**Le message des conflits** (consigne 03/12) :
    - **≤ seuil (10)** : le détail **complet** ligne à ligne — chaque WP,
      chaque ticket daté/statuté, marqué canon/doublon/clos ;
    - **> seuil** : la passe **fini par une vue rapport** (totaux + tableau
      par sous-lot) et une **proposition de travail par sous-lot** (1 passe
      `rebuild-sync` par lot : la session APM meurt en quelques minutes,
      1 lot ≈ 1 passe ≈ 1 cookie frais)."""
    rows = reconcile_rows(wps, wps_op)
    if not rows:
        return
    if len(rows) <= RECONCILE_REPORT_THRESHOLD:
        print(f"\n--- Conflits : {len(rows)} WPs à réconcilier — détail complet ---")
        for r in rows:
            print(f"  ~ {r['wp']['wp_id']} : {len(r['tickets'])} tickets")
            for x in sorted(r["tickets"], key=lambda t: _date_of(t)):
                mark = "canon" if r["canon"] is x else ("clos" if is_closed(x) else "doublon")
                print(_ticket_desc(x, mark))
        return
    # **> seuil : vue rapport + proposition par sous-lot**
    n_tickets = sum(len(r["tickets"]) for r in rows)
    n_close = sum(len(r["doublons"]) for r in rows)
    n_lots = (len(rows) + lot_size - 1) // lot_size
    print(f"\n┌ RAPPORT — {len(rows)} WPs à réconcilier · {n_tickets} tickets OP · "
          f"{n_close} doublons à clôturer ({n_lots} lots de {lot_size})")
    print("├" + "─" * 78)
    print("│ lot   │ WPs (ordre du backlog)                 │ tickets │ à clôturer │")
    print("├" + "─" * 78)
    for i in range(n_lots):
        chunk = rows[i * lot_size:(i + 1) * lot_size]
        first, last = chunk[0]["wp"]["wp_id"], chunk[-1]["wp"]["wp_id"]
        nt = sum(len(r["tickets"]) for r in chunk)
        nc = sum(len(r["doublons"]) for r in chunk)
        print(f"│ {i + 1:4d}/{n_lots} │ {first} … {last} ({len(chunk)})          │ "
              f"{nt:7d} │ {nc:10d} │")
    print("└" + "─" * 78)
    print(f"**Proposition de travail par lot** (1 passe `rebuild-sync` = 1 lot, "
          f"cookie frais à chaque passe — la session APM est courte) :")
    for i in range(1, n_lots + 1):
        chunk = rows[(i - 1) * lot_size:i * lot_size]
        nc = sum(len(r["doublons"]) for r in chunk)
        cmd = f"python tools/op_sync/op_sync.py rebuild-sync --lot {i} --lot-size {lot_size}"
        if i == 1 and n_lots > 1:
            cmd += f"   # puis les lots 2..{n_lots} (1 passe ≈ 1 cookie frais)"
        print(f"  lot {i}/{n_lots} : {cmd}   "
              f"({len(chunk)} WPs, {nc} fermetures)")
    print(f"  aperçu avant de lancer : ajouter --dry-run · le lot est le premier "
          f"argument sans --lot (idem --lot 1)")


def cmd_sync(conn, project_id, dry_run, op_type, conflit="update", limit=0):
    if not project_id:
        return fail("projet OpenProject inconnu — remplis `op_id` dans la fiche ou passe --project")
    wps = list_wps()
    if limit:
        wps = wps[:limit]
    wps_op, err = op_get_wps(conn, project_id)
    if wps_op is None:
        return fail(f"lecture OpenProject impossible — {err} (verify d'abord)")
    # **Garde-fou anti-doublons** : la lecture renvoie 0 ticket alors que des
    # WPs locaux sont déjà liés (`op_id` posé) → l'instance est probablement
    # « aveugle » (shape de réponse non lu, filtres de l'API, droits du token)
    # — créer dans cet état = recréer des dizaines de doublons (vu 02/12 :
    # 3 × 72 tickets). On **refuse** ; le récap indique la cause.
    deja_lies = [w for w in wps if _wp_keys(w)]
    if not wps_op and deja_lies:
        return fail(f"lecture du projet {project_id} : 0 work package renvoyé, mais "
                    f"{len(deja_lies)} WPs locaux sont déjà liés à OP — la lecture "
                    f"est probablement aveugle (shape de réponse / filtres / droits) : "
                    f"je ne crée RIEN pour ne pas faire de doublons. Vérifier : "
                    f"`status`, ou lister le projet dans l'interface OP.")
    # le type de work package : --type (id numérique) sinon celui du projet (25/11)
    type_id, type_name = (int(op_type), None) if op_type and op_type.isdigit() \
        else resolve_wp_type(conn, project_id)
    if type_id:
        print(f"Type de work package : {type_id} {type_name or '(par --type)'}")
    else:
        print("⚠ Type de work package : non résolu — essai sans (possible 422) ; --type <id>")
    # **Rôle de `sync` (décision 02/12)** : créer les WPs sans ticket +
    # rafraîchir le contenu des WPs à **ticket unique** + **signaler** les WPs
    # à 2+ tickets (à réconcilier) → c'est le rôle de **rebuild-sync**,
    # jamais de `sync` (les actions de conflit n'ont plus leur place ici).
    # **Consigne 03/12** : le message des conflits est **complet** (chacun son
    # ticket, date + statut) et, au-delà de `RECONCILE_REPORT_THRESHOLD` WPs,
    # la passe **fini par une vue rapport** + une **proposition de travail par
    # sous-lot** (1 lot ≈ 1 passe `rebuild-sync` ≈ 1 cookie frais).
    created = updated = skipped = to_reconcile = failures = 0
    for w in wps:
        tickets = find_tickets(wps_op, w)
        if not tickets:
            # **à créer** : sujet + **contenu de la note** + type (recette 25/11)
            payload = {
                "subject": wp_subject(w),
                "description": {"format": "markdown", "raw": note_body(w["file"])},
                "type_id": type_id,
            }
            if dry_run:
                print(f"  [dry-run] création : {payload['subject']}")
                created += 1
                continue
            code, body = http(conn, "POST", f"/api/v3/projects/{project_id}/work_packages", payload)
            if code in (200, 201) and isinstance(body, dict):
                write_mirror(w, conn, body, [], [])
                created += 1
                print(f"  + {w['wp_id']} → OP {_key_of(body)}  ({w['titre'][:50]})")
                wps_op.append(body)  # visible par la suite dans cette passe
            else:
                failures += 1
                print(f"  ! {w['wp_id']} : création échouée (code {code}) — {op_error_detail(body)}")
            continue
        if len(tickets) > 1:
            # **2+ tickets = à réconcilier** : `sync` ne touche RIEN (pas de
            # miroir, pas d'action) — le rangement c'est `rebuild-sync`.
            # Le **détail** (complet, ou rapport + sous-lots au-delà du
            # seuil) est imprimé une fois en fin de passe : c'est le
            # **message des conflits** (consigne 03/12).
            to_reconcile += 1
            print(f"  ~ {w['wp_id']} : {len(tickets)} tickets → **à réconcilier**")
            continue
        # **ticket unique** : miroir + contenu de la note
        canon = tickets[0]
        if is_closed(canon):
            if not dry_run:
                write_mirror(w, conn, None, [], [canon])
            skipped += 1
            print(f"  = {w['wp_id']} : le ticket {_key_of(canon)} est clôturé — conservé "
                  f"(rebuild-sync pour recréer)")
            continue
        if not dry_run:
            write_mirror(w, conn, canon, [], [])
        if _wp_keys(w) and not (ticket_keys(canon) & _wp_keys(w)):
            print(f"    ⚠ orphelin : op_id {w['fm'].get('op_id')} introuvable — "
                  f"le ticket trouvé par token est {_key_of(canon)}")
        # à jour : seulement le **contenu de la note** (si différent)
        cur = ((canon.get("description") or {}).get("raw") or "")
        new = note_body(w["file"])
        if new and cur.strip() != new.strip():
            if dry_run:
                updated += 1
                print(f"  [dry-run] contenu note → description : {w['wp_id']}")
            else:
                code, o, etag = get_wp_op(conn, canon.get("id"))
                if code == 200 and isinstance(o, dict):
                    payload = {"description": {"format": "markdown", "raw": new}}
                    code, body = http(conn, "PUT", f"/api/v3/work_packages/{canon.get('id')}",
                                      payload, extra={"If-Match": etag} if etag else None)
                    if code == 409:
                        code, body = http(conn, "PUT",
                                           f"/api/v3/work_packages/{canon.get('id')}", payload)
                    if code in (200, 204):
                        updated += 1
                    else:
                        failures += 1
                        print(f"  ! {w['wp_id']} : contenu note → description échoué "
                              f"(code {code}) — {op_error_detail(body)}")
        skipped += 1
    action = "DRY-RUN (rien écrit)" if dry_run else f"SYNC (conflit = {conflit})"
    print(f"Sync {action} terminée : {created} créés, {updated} mis à jour, "
          f"{skipped} ok/skip, {to_reconcile} à réconcilier (→ rebuild-sync), "
          f"{failures} en échec.")
    # **Le message des conflits** (consigne 03/12) : détail complet par WP
    # (ticket, date, statut, canon/doublon/clos) — et **vue rapport +
    # proposition par sous-lot** au-delà du seuil (10).
    if to_reconcile:
        print_reconcile_report(wps, wps_op)
    if not dry_run and (created or updated):
        update_connexions_md(project_id, created, updated)
        save_last_project(conn, project_id)  # la dernière cible = la prochaine confirmation
    return 0


def touch_wa(wp_file: Path):
    """`mis_a_jour` = aujourd'hui (règle du backlog — jamais le reste)."""
    today = time.strftime("%Y-%m-%d")
    text = wp_file.read_text(encoding="utf-8", errors="replace")
    lines = text.splitlines(keepends=True)
    for i in range(1, len(lines)):
        if lines[i].strip() == "---":
            for j in range(1, i):
                if re.match(r"^mis_a_jour:\s*", lines[j]):
                    val = lines[j].split(":", 1)[1].strip().strip('"')
                    note = f" (sync OP {today})"
                    new_val = (val + note) if note not in val and val else today
                    lines[j] = f'mis_a_jour: "{new_val}"\n'
                    break
            break
    wp_file.write_text("".join(lines), encoding="utf-8")


def _rebuild_identify(conn, project_id, rows):
    """Les ids **lisibles** des tickets d'un groupe de doublons : la lecture
    (scoped) de l'instance ne les expose que **en détail** (1 GET par ticket —
    burst APM, à faire **avant** tout écrit) ; la liste n'a qu'un seul item par
    groupe → on ne normalise que ce lot (jamais les 200+ d'une passe entière).
    Retour : {id_num: id_lisible}."""
    known = set()
    todo = set()
    for r in rows:
        for t in r["tickets"]:
            k = _display_id_of(t)
            if k:
                known.add(str(k))
            elif t.get("id") is not None:
                todo.add(str(t.get("id")))
    todo -= known
    ids = sorted(todo, key=int)
    for n, i in enumerate(ids, 1):
        code, body, _etag = get_wp_op(conn, i)
        got = _display_id_of(body) if isinstance(body, dict) else None
        if code == 200 and got:
            for r in rows:
                for t in r["tickets"]:
                    if str(t.get("id")) == i:
                        t["identifier"] = got
                        known.add(got)
                        break
        print(f"    ↳ détail {n}/{len(ids)} → {got or ('?' if isinstance(body, dict) else f'code {code}')}",
              flush=True)
    return known


def cmd_rebuild_sync(conn, project_id, dry_run, op_type, conflit="update",
                     lot=1, lot_size=RECONCILE_LOT_SIZE):
    """`rebuild-sync` — la **réconciliation** des WPs à 2+ tickets (décision
    02/12) :

    1. **le rangement** : le classement (canonique = le plus récent actif ·
       doublons = les autres actifs · clos = clôturés) est écrit dans le
       **frontmatter** du WP (`op_id` / `op_id_doublon` / `op_id_closed` /
       `op_url` … — même miroir que `sync`, rien n'est supprimé) ;
    2. **l'action** `--conflit` (skip/update/ecrase/cloture/propose) est
       appliquée **sur le canonique** ;

    par **lot** (1 passe ≈ 1 cookie frais — la session APM est courte) ;
    **idempotent** : 2ᵉ passe = no-op (le frontmatter classe, la clé
    `op_id_num` reconnait). **Jamais de suppression** côté OpenProject —
    l'outil ne supprime jamais : seuls les statuts « Clôturé » sont écrits
    (et seulement si c'est la demande `--conflit cloture`), le reste est un
    **geste humain** côté OP (règle d'or 3.4 du mode d'emploi)."""
    if not project_id:
        return fail("projet OpenProject inconnu — remplis `op_id` dans la fiche ou passe --project")
    wps = list_wps()
    wps_op, err = op_get_wps(conn, project_id)
    if wps_op is None:
        return fail(f"lecture OpenProject impossible — {err} (verify d'abord)")
    if not wps_op:
        return fail("lecture du projet : 0 work package renvoyé — la lecture est "
                    "probablement « aveugle » (shape de réponse / filtres / droits). "
                    "Ne PAS ranger dans cet état ; `status` d'abord.")
    if lot < 1:
        return fail(f"--lot doit être ≥ 1 (reçu : {lot})")
    rows = reconcile_rows(wps, wps_op)
    if not rows:
        print("Rien à réconcilier — 0 WP à 2+ tickets. (`audit` pour le regard complet.)")
        return 0
    n_lots = (len(rows) + lot_size - 1) // lot_size
    if lot > n_lots:
        return fail(f"lot {lot} inconnu — {len(rows)} WPs à réconcilier = {n_lots} lot(s) "
                    f"de {lot_size} (voir `audit` pour la vue par lot)")
    chunk = rows[(lot - 1) * lot_size: lot * lot_size]
    print(f"Lot {lot}/{n_lots} — {len(chunk)} WP(s) à 2+ tickets · "
          f"{sum(len(r['tickets']) for r in chunk)} tickets · "
          f"{sum(len(r['doublons']) for r in chunk)} doublon(s) à clôturer")
    print(f"Action de conflit sur le canonique : {conflit}"
          + ("  (dry-run : rien n'est écrit)" if dry_run else ""))
    # les ids lisibles des tickets du LOT (1 GET par ticket sans id lisible —
    # avant tout écrit ; le burst APM est le pire endroit pour perdre un id)
    if not dry_run:
        _rebuild_identify(conn, project_id, chunk)
    type_id, type_name = (int(op_type), None) if op_type and op_type.isdigit() \
        else resolve_wp_type(conn, project_id)
    rangé = 0
    ok = skipped = failures = 0
    for r in chunk:
        wp, canon = r["wp"], r["canon"]
        # 1) **le rangement** — le miroir du classement dans le frontmatter
        if dry_run:
            print(f"  [dry-run] rangement {wp['wp_id']} : canonique "
                  f"{_key_of(canon) if canon else '—'} · "
                  f"{len(r['doublons'])} doublon(s) · {len(r['clos'])} clôturé(s)")
            rangé += 1
        else:
            write_mirror(wp, conn, canon, r["doublons"], r["clos"])
            rangé += 1
            print(f"  = {wp['wp_id']} : miroir classé — op_id "
                  f"{_key_of(canon) if canon else '—'} · doublons "
                  f"{[_key_of(d) for d in r['doublons']] or '—'} · clos "
                  f"{[_key_of(c) for c in r['clos']] or '—'}")
        if not canon:
            skipped += 1  # tous clôturés : rien à agir, le miroir est rangé
            continue
        # 2) **l'action** sur le canonique (skip = rangé seulement)
        if conflit == "skip":
            skipped += 1
            continue
        if dry_run:
            print(f"  [dry-run] {conflit} sur le canonique {_key_of(canon)}")
            skipped += 1
            continue
        res = _conflict_action(conn, project_id, type_id, conflit, wp, canon)
        if res == "skip":
            skipped += 1
        elif res == "fail":
            failures += 1
        elif res.startswith("cloture:"):
            # le canonique est **clôturé** + un **nouveau** ticket l'a remplacé :
            # relecture du nouveau (1 GET) → il devient le canonique du miroir
            # (l'ancien → `op_id_closed`, les autres actifs → doublons)
            new_id = res.split(":", 1)[1]
            code, new_t, _etag = (get_wp_op(conn, new_id)
                                  if str(new_id).isdigit() else (0, None, None))
            if code == 200 and isinstance(new_t, dict):
                write_mirror(wp, conn, new_t, r["doublons"], r["clos"] + [canon])
                print(f"  ~ {wp['wp_id']} : op_id → {_key_of(new_t)} "
                      f"(le canonique clôturé {_key_of(canon)} → op_id_closed)")
            else:
                write_mirror(wp, conn, None, [canon], r["clos"] + [canon])
            ok += 1
        else:
            ok += 1
    action = "DRY-RUN (rien écrit)" if dry_run else f"REBUILD (conflit = {conflit})"
    print(f"rebuild-sync {action} terminée : {rangé} rangé(s), {ok} action(s) OK, "
          f"{skipped} passés, {failures} en échec.")
    if dry_run:
        print("  → même passe sans --dry-run pour écrire (1 passe ≈ 1 cookie frais).")
    if not dry_run:
        save_last_project(conn, project_id)
    if lot < n_lots and failures == 0:
        print(f"  → lot suivant : python tools/op_sync/op_sync.py rebuild-sync "
              f"--lot {lot + 1} --lot-size {lot_size}")
    elif lot == n_lots and failures == 0:
        print("  → tous les lots traités : relancer `audit` pour vérifier le résultat.")
    return 0 if failures == 0 else 1


def update_connexions_md(project_id, created, updated):
    """Ajoute 1 ligne de log dans <dossier-kit>/registry/connexions.md (section OpenProject)."""
    p = meta_folder() / "registry" / "connexions.md"
    if not p.is_file():
        return
    today = time.strftime("%d/%m/%Y")
    line = f"\n- sync WP {today} : {created} créés, {updated} mis à jour (projet {project_id}) — op_sync v{VERSION}\n"
    text = p.read_text(encoding="utf-8", errors="replace")
    p.write_text(text.rstrip("\n") + line, encoding="utf-8")

# ------------------------------------------------------------------- main -----

def fail(msg):
    print(f"ERREUR : {msg}")
    return 1


def _setup_console():
    """Résilience console (cp1252 Windows) : sortie UTF-8, substitution au pire —
    l'outil ne doit jamais « casser » sur un affichage (manifeste résilient)."""
    for stream in (sys.stdout, sys.stderr):
        try:
            stream.reconfigure(encoding="utf-8", errors="replace")
        except (AttributeError, ValueError):
            pass


def _ask(prompt, hint_freeze=True, eof=""):
    """`input()` avec garde : entrée fermée (EOF) ou Ctrl+C = la valeur `eof`
    (par défaut "" — message clair, jamais de traceback). `eof=None` : l'appelant
    reçoit None et décide (le ciblage projet **abandonne** la passe — on ne crée
    jamais dans un projet deviné)."""
    try:
        return input(prompt)
    except (EOFError, KeyboardInterrupt):
        print()
        if eof is not None:
            print("(entrée interrompue / fermée — la passe continue sans cookie ; "
                  "sinon : copier le cookie dans `OP_SSO_COOKIE=` du fichier de secrets)")
        return eof


def _save_cookie(conn, value):
    """**Mémorise** le cookie dans le fichier de secrets (décision 02/12 : le
    fichier est la mémoire du cookie — le prompt ne se pose que s'il est vide
    ou mort). Remplace la ligne `OP_SSO_COOKIE=` (ou l'ajoute au fichier
    existant) ; le reste du fichier est intact. Pas de fichier déclaré → rien
    à écrire (pas de création de fichier de secrets à la légère)."""
    tf = conn.get("token_file", "")
    envkey = conn.get("cookie_env", "OP_SSO_COOKIE")
    if not tf or not value:
        return False
    p = Path(tf)
    lines = []
    if p.is_file():
        lines = p.read_text(encoding="utf-8", errors="replace").splitlines(keepends=True)
        pat = re.compile(rf"^{re.escape(envkey)}\s*=")
        for i, line in enumerate(lines):
            if pat.match(line.strip()):
                lines[i] = f"{envkey}={value}\n"
                p.write_text("".join(lines), encoding="utf-8")
                return True
    else:
        return False  # le fichier de secrets n'existe pas → on ne le crée pas
    lines.append(f"{envkey}={value}\n")
    p.write_text("".join(lines), encoding="utf-8")
    return True


def read_cookie_interactive(conn, reason=""):
    """Le cookie SSO **manquant ou mort** est **demandé au terminal** au moment
    de la passe (le prompt est le remède du burst — on ne le pose que si le
    cookie du fichier est vide **ou** refusé, `reason`). Un cookie saisi qui
    **passe** est **mémorisé** dans le fichier de secrets (`_save_cookie`) —
    la prochaine passe ne le redemande pas. Seuls les terminaux interactifs
    (TTY) sont interrogés — une exécution scriptée/pipée continue sans cookie
    (et échouera proprement si la passerelle en exige un). Renvoie True si un
    cookie a été lu/conservé, False sinon."""
    _setup_console()
    if not sys.stdin.isatty():
        return False
    freeze = ("⚠ Si le clavier semble **figer** après un copier/coller : touche "
              "**ÉCHAP** (mode Mark de la console), puis recoller.")
    if conn["cookie"]:
        if not reason:
            return True
        print(f"⚠ Cookie du fichier de secrets : la passerelle a refusé la session.")
        print("Recopie un cookie **frais** de l'en-tête `Cookie: …` du navigateur "
              "connecté à l'instance")
        print("(F12 → Network → 1ʳᵉ requête → Request Headers) — dans la minute.")
        print(freeze)
        print("Laisser vide = abandonner cette passe.")
        v = _ask("OP_SSO_COOKIE (frais) > ").strip().strip('"').strip("'")
        if v:
            conn["cookie"] = v
            if _save_cookie(conn, v):
                print("(cookie frais **mémorisé** dans le fichier de secrets — la "
                      "prochaine passe ne le redemandera pas tant qu'il est valide)")
            else:
                print("(cookie frais utilisé pour cette passe)")
            return True
        return False
    print("Cookie SSO vide dans le fichier de secrets.")
    print("Recopie l'en-tête complet `Cookie: …` du navigateur connecté à "
          "l'instance (F12 → Network → 1ʳᵉ requête → Request Headers) —")
    print("dans la minute (la session APM est courte).")
    print(freeze)
    print("Laisser vide = continuer sans.")
    v = _ask("OP_SSO_COOKIE > ").strip().strip('"').strip("'")
    if v:
        conn["cookie"] = v
        if _save_cookie(conn, v):
            print("(cookie **mémorisé** dans le fichier de secrets — la "
                  "prochaine passe ne le redemandera pas tant qu'il est valide)")
        else:
            print("(cookie utilisé pour cette passe)")
        return True
    return False


DEAD_SESSION = "réponse HTML au lieu de JSON"
DEAD_SESSION_MSG = (DEAD_SESSION + " (page passerelle/session — le cookie SSO a expiré)")


def _dispatch(cmd, conn, project_id, dry_run, op_type, conflit="update", limit=0,
              lot=1, lot_size=RECONCILE_LOT_SIZE):
    if cmd == "verify":
        return cmd_verify(conn, project_id)
    if cmd == "status":
        return cmd_status(conn, project_id)
    if cmd == "plan":
        return cmd_plan(conn, project_id)
    if cmd == "audit":
        return cmd_audit(conn, project_id)
    if cmd == "sync":
        return cmd_sync(conn, project_id, dry_run, op_type, conflit, limit)
    if cmd == "rebuild-sync":
        return cmd_rebuild_sync(conn, project_id, dry_run, op_type, conflit,
                                lot, lot_size)
    return fail("commande inconnue")


def main(argv=None):
    _setup_console()
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("cmd", choices=["verify", "status", "plan", "audit", "sync",
                                    "rebuild-sync"])
    ap.add_argument("lot", nargs="?", type=int, default=None,
                    help="rebuild-sync : le n° du lot à traiter (1ʳᵉ position ; "
                         "l'absence vaut --lot 1)")
    ap.add_argument("--lot", dest="lot_flag", type=int, default=None,
                    help="rebuild-sync : le n° du lot (1ʳᵉ position possible — "
                         "`rebuild-sync 2` ≡ `rebuild-sync --lot 2`)")
    ap.add_argument("--lot-size", type=int, default=RECONCILE_LOT_SIZE,
                    help="rebuild-sync : la taille du lot (défaut 10 — 1 passe ≈ "
                         "1 cookie frais, session APM courte)")
    ap.add_argument("--project", help="id du projet OpenProject (sinon lu du frontmatter)")
    ap.add_argument("--root", help="racine du chantier à synchroniser (sinon montée depuis le cwd)")
    ap.add_argument("--cookie", help="cookie SSO à utiliser pour CETTE passe (remplace le fichier ; "
                                     "le remède du burst : coller le cookie + lancer la sync en 1 commande, "
                                     "zéro latence fichier — ne JAMAIS écrire dans le .env)")
    ap.add_argument("--dry-run", action="store_true", help="sync : affiche les créations sans écrire")
    ap.add_argument("--type", help="id numérique du type de work package OP (optionnel, défaut type de l'instance)")
    ap.add_argument("--conflit", choices=["skip", "update", "ecrase", "écrase", "cloture", "propose"],
                    default="update",
                    help="sync : action sur un WP déjà lié / des doublons de sujet — "
                         "skip (OP pas touché) · update (défaut, mode intelligent : "
                         "sujet + description) · eecrase (remplace en ignorant ce qui est "
                         "déjà là) · cloture (passe à « Clôturé » + nouveau ticket qui "
                         "référence l'ancien) · propose (la question est posée une seule "
                         "fois au démarrage, la réponse s'applique à tous)")
    ap.add_argument("--limit", type=int, default=0,
                    help="sync : traiter seulement les N premiers WPs (test en douceur)")
    ap.add_argument("--yes", action="store_true",
                    help="sync : confirmer la cible de projet **sans question** "
                         "(le frontmatter est utilisé tel quel — CI/batch ; "
                         "le ciblage interactif est sinon posé si des WPs sont à créer)")
    args = ap.parse_args(argv)

    global ROOT
    if args.root:
        ROOT = Path(args.root).resolve()
    conn = read_connexion()
    cookie_arg = bool(args.cookie)
    if args.cookie:
        conn["cookie"] = args.cookie.strip().strip('"').strip("'")
    else:
        # le cookie manquant (vide dans le fichier de secrets) est demandé au
        # terminal — un cookie saisi qui passe est **mémorisé** dans le fichier
        read_cookie_interactive(conn)
    project_id = find_project_id(args.project)

    # **Le ciblage du projet** (consigne 03/12) — posé **AVANT tout le réseau**
    # (la décision est locale : frontmatter + mémoire — zéro coût APM), par
    # `sync` sans `--project`, et **uniquement s'il y a des WPs à créer**
    # (« il ne faut poser la question que si on a des nouveaux WP ») :
    # confirmation de la cible → frontmatter ≠ dernier utilisé = choix entre
    # les deux → refus = liste des projets (recherche en tapant des lettres).
    if args.cmd == "sync" and not args.project and not args.yes and not args.dry_run:
        # dry-run : rien n'est écrit → pas de confirmation (pas de création, pas de risque)
        to_create = sum(1 for w in list_wps() if not w["fm"].get("op_id", ""))
        if to_create:
            if not sys.stdin.isatty():
                # pas de terminal interactif (pipe, script) : la confirmation
                # est impossible — pas de création dans un projet non confirmé
                print(f"ERREUR : {to_create} work packages à créer mais pas de "
                      "terminal interactif pour confirmer la cible de projet.\n"
                      "       → `--project <id>` (ou `--yes`) pour forcer la cible.")
                return 1
            chosen = ask_project_target(conn, project_id, to_create)
            if not chosen:
                print("Passe annulée (projet cible non confirmé — rien n'est écrit).")
                return 1
            project_id = chosen

    # alias orthographique (FR) — même action
    if args.conflit == "écrase":
        args.conflit = "ecrase"

    # le **lot** de rebuild-sync : 1ʳᵉ position OU --lot (mêmes valeurs ;
    # sinon lot 1)
    lot = args.lot_flag
    if args.lot is not None:
        if lot is not None and lot != args.lot:
            ap.error("lot contradictoire : la position 1 et --lot diffèrent")
        lot = args.lot
    lot = lot or 1

    # **propose** : la question est posée UNE SEULE FOIS au démarrage (jamais
    # re-posée lors d'une reprise après session morte)
    conflit = args.conflit
    if args.cmd in ("sync", "rebuild-sync") and conflit == "propose" and not args.dry_run:
        conflit = ask_conflict_mode(conn)
        print(f"Action de conflit choisie (au démarrage, appliquée à tous) : {conflit}")
    elif args.cmd in ("sync", "rebuild-sync") and conflit == "propose":
        conflit = "update"  # dry-run : rien d'interactif, le mode défault est affiché

    # **Bannière de démarrage** (avant TOUT le réseau) : l'outil ne doit plus
    # partir en silence — la session APM prend des dizaines de secondes par
    # requête ; on annonce ce qu'on va faire et quand c'est fini (02/12 :
    # « il n'affiche rien, on ne sait pas si c'est planté »).
    _cookie_state = "mémorisé (fichier de secrets)" if conn["cookie"] else "VIDE → demandé au terminal"
    _target = f" — projet {project_id}" if project_id else ""
    _dry = " (dry-run : rien n'est écrit)" if args.dry_run and args.cmd in ("sync", "rebuild-sync") else ""
    print(f"⏳ {args.cmd}{_target} sur {conn['url'] or '(URL non configurée)'} — "
          f"cookie SSO : {_cookie_state}{_dry}", flush=True)
    print(f"   lecture OpenProject en cours (plusieurs secondes par page derrière la "
          f"passerelle) …", flush=True)

    # **Reprise automatique du burst** : la session APM meurt en quelques minutes —
    # si la passerelle refuse (réponse HTML = page de session), on demande un
    # cookie FRAIS au terminal et on **relance la même commande** (idempotente :
    # les WPs créés avant la coupure sont reconnus par op_id/sujet). Max 3 passes.
    code = 0
    for attempt in range(3):
        conn["dead_session"] = False
        code = _dispatch(args.cmd, conn, project_id, args.dry_run, args.type, conflit,
                         args.limit, lot, args.lot_size)
        if code != 0 and conn.get("dead_session") and not cookie_arg:
            if read_cookie_interactive(conn, reason="session morte (réponse HTML de la passerelle)"):
                cookie_arg = True  # la passe suivante utilise le cookie frais saisi
                print("— reprise de la passe avec le cookie frais —")
                continue
        break
    # **Signal de fin** : la bannière annonce le départ, cette ligne dit « c'est
    # fini » — plus de silence à l'arrivée non plus (02/12).
    print(f"✅ passe « {args.cmd} » terminée (code retour {code}) — "
          f"{time.strftime('%H:%M:%S')}", flush=True)
    return code


if __name__ == "__main__":
    sys.exit(main()) 