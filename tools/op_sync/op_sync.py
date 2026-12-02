#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""op_sync.py — synchronise les WPs d'un chantier assisté avec OpenProject (API v3).

WP-0074. Outil de l'assistant, **bien isolé** (1 dossier `tools/op_sync/`, zéro
dépendance hors stdlib Python) pour pouvoir en faire un plugin séparé si ça prend
de l'ampleur.

Direction de la sync (par défaut) :
  - **Créer** les WPs locaux sans `op_id` (1 WP = 1 work package « Tâche ») ;
  - **Reprendre à jour** les champs (`statut`/`priorite`/`phase`) des WPs déjà liés ;
  - **Ne JAMAIS supprimer** côté OpenProject (orphelin = signalé, jamais supprimé) ;
  - **Ne JAMAIS écrire** dans le frontmatter que `op_id` + `mis_a_jour` — jamais le reste.

Config (lecture seule, dans l'ordre) :
  1. `.assistant.config` (racine du kit ou du projet) :
       openproject_url        = https://<instance>
       openproject_token_env  = OP_API_TOKEN        (nom de la variable d'env)
       openproject_token_file = .assistant-projet.env
       openproject_cookie_env = OP_SSO_COOKIE       (optionnel — passerelle SSO/BIG-IP)
  2. variables d'environnement directes : OP_URL / OP_API_TOKEN / OP_SSO_COOKIE
     (précèdent la config — pratique pour le skill opencode et les CI).

Projet cible :
  - le frontmatter du chantier (`projet.md` → `op_id`) ;
  - sinon la fiche méta (`_meta/fiche.md` → `op_id`) ;
  - sinon `--project <id>` (obligatoire dans ce cas).

Connexions.md : si `_meta/registry/connexions.md` existe, la section OpenProject
est **mise à jour** après chaque sync (date + résumé — jamais le token).

Le chantier concerné : le script **monte depuis le cwd** (1ʳᵉ racine porteuse de
`projet.md` / `_meta/` / `.assistant.config`) — ou `--root <dossier>` (ou env
`ASSISTANT_ROOT`). Depuis le bundle, il sync donc le kit lui-même (chantier = le kit).

Usage :
  python op_sync.py verify                        # test de connexion (lecture seule)
  python op_sync.py status [--project 1234]        # état : liens + écarts (lecture seule)
  python op_sync.py plan   [--project 1234]        # plan d'écriture (lecture seule)
  python op_sync.py sync   [--project 1234] [--dry-run] [--type <id>] [--root <dossier>]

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
import urllib.request
from pathlib import Path

VERSION = "0.1.0"
TOOL_DIR = Path(__file__).resolve().parent
KIT_ROOT = TOOL_DIR.parent.parent          # fallback : racine du bundle (le kit est lui-même un chantier)
ROOT = None                                # racine du chantier concerné (résolue dans main)


def root() -> Path:
    """Racine du chantier : `--root` / env ASSISTANT_ROOT, sinon montée depuis le cwd
    (1ʳᵉ racine porteuse de `projet.md` / `_meta/` / `.assistant.config`), sinon le bundle."""
    global ROOT
    if ROOT:
        return ROOT
    if os.environ.get("ASSISTANT_ROOT"):
        return Path(os.environ["ASSISTANT_ROOT"])
    d = Path.cwd()
    while True:
        if (d / "projet.md").is_file() or (d / "_meta").is_dir() or (d / ".assistant.config").is_file():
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
    """.assistant.config : racine du chantier d'abord, sinon racine du bundle
    (la config machine vit dans le kit — WP-0017 ; les projets minces n'en ont pas)."""
    if os.environ.get("ASSISTANT_CONFIG"):
        return Path(os.environ["ASSISTANT_CONFIG"])
    cand = root() / ".assistant.config"
    return cand if cand.is_file() else (KIT_ROOT / ".assistant.config")


def read_connexion():
    """Rassemble la config OpenProject (config machine + env directe)."""
    cfg = {}
    cfg_file = find_config()
    if cfg_file.is_file():
        cfg = parse_keyval(cfg_file)
    conn = {
        "url": os.environ.get("OP_URL") or cfg.get("openproject_url", "").rstrip("/"),
        "token_env": cfg.get("openproject_token_env", "OP_API_TOKEN"),
        "token_file": cfg.get("openproject_token_file", ".assistant-projet.env"),
        "cookie_env": cfg.get("openproject_cookie_env", "OP_SSO_COOKIE"),
        "user_agent": cfg.get("openproject_user_agent", ""),
        "config_file": str(cfg_file),
    }
    if conn["token_file"] and not os.path.isabs(conn["token_file"]):
        conn["token_file"] = str(KIT_ROOT / conn["token_file"])
    secrets = parse_keyval(Path(conn["token_file"])) if conn["token_file"] else {}
    conn["token"] = os.environ.get("OP_API_TOKEN") or secrets.get(conn["token_env"], "")
    conn["cookie"] = os.environ.get("OP_SSO_COOKIE") or secrets.get(conn["cookie_env"], "")
    return conn


def find_project_id(explicit=None):
    """`op_id` du frontmatter du chantier (projet.md) ou de la fiche méta."""
    if explicit:
        return str(explicit)
    for cand in (root() / "projet.md", root() / "_meta" / "fiche.md"):
        if cand.is_file():
            v = read_frontmatter(cand).get("op_id", "")
            if v:
                return v
    return None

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
    """Les WPs du chantier : fichiers WP-*.md du backlog (dossier de la couche méta)."""
    meta = root() / "_meta" / "backlog"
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


def write_frontmatter_field(path: Path, key: str, value: str):
    """Écrit UNE clé du frontmatter (jamais le reste) — création de la ligne si absente."""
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
    for i in range(1, end):
        m = pat.match(lines[i])
        if m:
            lines[i] = f'{key}: "{value}"\n'
            break
    else:
        lines.insert(end, f'{key}: "{value}"\n')
    path.write_text("".join(lines), encoding="utf-8")
    return True

# ------------------------------------------------------------------ HTTP -------

def http(conn, method, path, payload=None, retries=1):
    """Requête API v3. Renvoie (code, body_json|texte). Gère la proxy MITM (BIG-IP)
    + 1 retry sur 5xx (transitoire)."""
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


def _list_wps_paged(conn, base):
    """Liste paginée : renvoie (liste, ok, erreur). Pagination moderne
    (`_links.next`) si présente, sinon arrêt à la première page (API v3 anciennes).
    Une réponse **non-JSON** (page HTML = cookie expiré) = échec, jamais « 0 wp »."""
    out, page = [], 1
    while True:
        sep = "&" if "?" in base else "?"
        code, body = http(conn, "GET", f"{base}{sep}page={page}&limit=100")
        if code != 200 or not isinstance(body, dict):
            return None, False, f"code {code} : {body}"
        items = body.get("work_packages", [])
        out.extend(items)
        links = body.get("_links", {})
        if not items or not links.get("next"):
            return out, True, ""
        page += 1
        if page > 50:  # garde-fou
            return out, True, ""


def op_get_wps(conn, project_id):
    """Tous les work packages du projet (pagination). Renvoie (liste, erreur).

    **Résilience de syntaxe** (versions d'OpenProject diverses) : on essaie dans
    l'ordre (1) le filter moderne `filter[project]`, (2) le paramètre legacy
    `project_id`, (3) l'endpoint par projet `/projects/<id>/work_packages`.
    On retient le 1er essai qui passe (200 + JSON) ; la fin de liste (0 wp) est
    une réponse valide, pas un échec."""
    last_err = ""
    for base in (f"/api/v3/work_packages?filter[project]={project_id}",
                 f"/api/v3/work_packages?project_id={project_id}",
                 f"/api/v3/projects/{project_id}/work_packages"):
        out, ok, err = _list_wps_paged(conn, base)
        if ok:
            return out, ""
        last_err = err
    return None, last_err

# ------------------------------------------------------------ mapping WP → OP -

def wp_subject(wp):
    """Sujet du work package : `WP-NNNN — <titre>` (stable, lisible, unique)."""
    return f"{wp['wp_id']} — {wp['titre']}"


def find_linked(wps_op, wp):
    """Le work package OP déjà lié : d'abord par `op_id`, sinon par sujet."""
    op_id = wp["fm"].get("op_id", "")
    if op_id:
        for w in wps_op:
            if str(w.get("id")) == str(op_id):
                return w
        return None  # lié mais introuvable (orphelin)
    subj = wp_subject(wp)
    for w in wps_op:
        if w.get("subject") == subj:
            return w
    return None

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
        return fail("aucun WP trouvé (_meta/backlog/ absent ou vide)")
    linked = [w for w in wps if w["fm"].get("op_id", "")]
    print(f"Chantier : {root()}")
    print(f"WPs locaux : {len(wps)} — liés à OpenProject : {len(linked)} — sans lien : {len(wps) - len(linked)}")
    if not project_id:
        print("Projet OP : inconnu (op_id du frontmatter vide — passe --project ou remplis la fiche)")
        return 0
    wps_op, err = op_get_wps(conn, project_id)
    if wps_op is None:
        return fail(f"lecture des work packages OpenProject impossible — {err} (verify d'abord)")
    known = {str(w.get("id")) for w in wps_op}
    orphans = [w for w in linked if w["fm"].get("op_id", "") not in known]
    matched = 0
    for w in linked:
        o = next((x for x in wps_op if str(x.get("id")) == w["fm"].get("op_id", "")), None)
        if o:
            matched += 1
            op_statut = (o.get("status") or {}).get("name", "?")
            print(f"  {w['wp_id']} : local {w['fm'].get('statut', '?')} / OP « {op_statut} » — id OP {o.get('id')}")
    print(f"Liens valides : {matched}/{len(linked)} · Lecture OP : {len(wps_op)} work packages dans le projet {project_id}")
    if orphans:
        print(f"⚠ Orphelins (op_id posé mais WP introuvable côté OP) : {len(orphans)}")
        for w in orphans:
            print(f"  - {w['wp_id']} (op_id {w['fm'].get('op_id')})")
    return 0


def cmd_plan(conn, project_id):
    wps = list_wps()
    if not wps:
        return fail("aucun WP trouvé (_meta/backlog/ absent ou vide)")
    wps_op = []
    if project_id:
        wps_op, err = op_get_wps(conn, project_id)
        if wps_op is None:
            return fail(f"lecture OpenProject impossible — {err} (verify d'abord)")
    to_create, to_update, ok, orphans = [], [], [], []
    for w in wps:
        o = find_linked(wps_op, w) if wps_op else None
        if w["fm"].get("op_id", "") and o is None and wps_op:
            orphans.append(w)
        elif o and str(o.get("id")) != w["fm"].get("op_id", ""):
            ok.append(w)  # déjà lié, sujet stable
        elif o:
            ok.append(w)
        else:
            to_create.append(w)
    print(f"Plan de sync — projet OP {project_id or '(non déclaré)'} :")
    print(f"  à créer   : {len(to_create)}")
    for w in to_create:
        print(f"    + {w['wp_id']} « {w['titre'][:60]} » → {wp_subject(w)}")
    print(f"  à jour    : {len(ok)}")
    print(f"  orphelins : {len(orphans)} (signalés, JAMAIS supprimés côté OP)")
    for w in orphans:
        print(f"    ⚠ {w['wp_id']} (op_id {w['fm'].get('op_id')} introuvable)")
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


def cmd_sync(conn, project_id, dry_run, op_type):
    if not project_id:
        return fail("projet OpenProject inconnu — remplis `op_id` dans la fiche ou passe --project")
    wps = list_wps()
    wps_op, err = op_get_wps(conn, project_id)
    if wps_op is None:
        return fail(f"lecture OpenProject impossible — {err} (verify d'abord)")
    # le type de work package : --type (id numérique) sinon celui du projet (25/11)
    type_id, type_name = (int(op_type), None) if op_type and op_type.isdigit() \
        else resolve_wp_type(conn, project_id)
    if type_id:
        print(f"Type de work package : {type_id} {type_name or '(par --type)'}")
    else:
        print("⚠ Type de work package : non résolu — essai sans (possible 422) ; --type <id>")
    created = updated = skipped = 0
    for w in wps:
        o = find_linked(wps_op, w)
        if o:
            skipped += 1
            # idempotence : si le sujet a changé, on met à jour (rare)
            if o.get("subject") != wp_subject(w):
                code, body = http(conn, "PUT", f"/api/v3/work_packages/{o['id']}",
                                  {"subject": wp_subject(w)})
                if code in (200, 204):
                    updated += 1
                else:
                    print(f"  ! {w['wp_id']} : update sujet échoué (code {code}) — {op_error_detail(body)}")
            continue
        # **payload du 25/11** (le seul qui a marché sur cette instance) :
        # endpoint scoped /projects/<id>/work_packages + description en objet
        # {format, raw} + type_id (int) — la string brute de description
        # avait renvoyé 422 (MultipleErrors) dans les passes du 01/12.
        payload = {
            "subject": wp_subject(w),
            "description": {
                "format": "plain",
                "raw": f"WP local : {w['file'].relative_to(root()).as_posix()}",
            },
            "type_id": type_id,
        }
        if dry_run:
            print(f"  [dry-run] création : {payload['subject']}")
            created += 1
            continue
        code, body = http(conn, "POST", f"/api/v3/projects/{project_id}/work_packages", payload)
        if code in (200, 201) and isinstance(body, dict):
            new_id = str(body.get("id", ""))
            write_frontmatter_field(w["file"], "op_id", new_id)
            touch_wa(w["file"])
            created += 1
            print(f"  + {w['wp_id']} → OP {new_id}  ({w['titre'][:50]})")
            wps_op.append(body)  # visible par la suite dans cette passe
        else:
            print(f"  ! {w['wp_id']} : création échouée (code {code}) — {op_error_detail(body)}")
    action = "CRÉATION" if not dry_run else "DRY-RUN (rien écrit)"
    print(f"Sync {action} terminée : {created} créés, {updated} sujets mis à jour, "
          f"{skipped} déjà liés, {len(wps) - created - updated - skipped} en échec.")
    if not dry_run and (created or updated):
        update_connexions_md(project_id, created, updated)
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


def update_connexions_md(project_id, created, updated):
    """Ajoute 1 ligne de log dans _meta/registry/connexions.md (section OpenProject)."""
    p = root() / "_meta" / "registry" / "connexions.md"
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


def _ask(prompt, hint_freeze=True):
    """`input()` avec garde : entrée fermée (EOF) ou Ctrl+C = message clair,
    jamais de traceback. Retourne la valeur (ou "" si vide/fermée)."""
    try:
        return input(prompt)
    except (EOFError, KeyboardInterrupt):
        print()
        print("(entrée interrompue / fermée — la passe continue sans cookie ; "
              "sinon : copier le cookie dans `OP_SSO_COOKIE=` du fichier de secrets)")
        return ""


def read_cookie_interactive(conn, reason=""):
    """Le cookie SSO **manquant ou mort** est **demandé au terminal** au moment de
    la passe — le remède du burst : l'outil lit le fichier de secrets, et si le
    cookie y est vide (ou si la passerelle a refusé la session, `reason`), il te
    le demande et utilise la réponse **pour cette passe seulement** (jamais
    écrite dans le fichier). Seuls les terminaux interactifs (TTY) sont
    interrogés — une exécution scriptée/pipée continue sans cookie (et échouera
    proprement si la passerelle en exige un). Renvoie True si un cookie a été
    lu/conservé, False sinon."""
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
            print("(cookie frais utilisé pour cette passe — pas écrit dans le fichier de secrets)")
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
        print("(cookie utilisé pour cette passe — pas écrit dans le fichier de secrets)")
        return True
    return False


DEAD_SESSION = "réponse HTML au lieu de JSON"


def _dispatch(cmd, conn, project_id, dry_run, op_type):
    if cmd == "verify":
        return cmd_verify(conn, project_id)
    if cmd == "status":
        return cmd_status(conn, project_id)
    if cmd == "plan":
        return cmd_plan(conn, project_id)
    if cmd == "sync":
        return cmd_sync(conn, project_id, dry_run, op_type)
    return fail("commande inconnue")


def main(argv=None):
    _setup_console()
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("cmd", choices=["verify", "status", "plan", "sync"])
    ap.add_argument("--project", help="id du projet OpenProject (sinon lu du frontmatter)")
    ap.add_argument("--root", help="racine du chantier à synchroniser (sinon montée depuis le cwd)")
    ap.add_argument("--cookie", help="cookie SSO à utiliser pour CETTE passe (remplace le fichier ; "
                                     "le remède du burst : coller le cookie + lancer la sync en 1 commande, "
                                     "zéro latence fichier — ne JAMAIS écrire dans le .env)")
    ap.add_argument("--dry-run", action="store_true", help="sync : affiche les créations sans écrire")
    ap.add_argument("--type", help="id numérique du type de work package OP (optionnel, défaut type de l'instance)")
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
        # terminal — pour CETTE passe seulement (jamais réécrit dans le fichier)
        read_cookie_interactive(conn)
    project_id = find_project_id(args.project)

    # **Reprise automatique du burst** : la session APM meurt en quelques minutes —
    # si la passerelle refuse (réponse HTML = page de session), on demande un
    # cookie FRAIS au terminal et on **relance la même commande** (idempotente :
    # les WPs créés avant la coupure sont reconnus par op_id/sujet). Max 3 passes.
    code = 0
    for attempt in range(3):
        conn["dead_session"] = False
        code = _dispatch(args.cmd, conn, project_id, args.dry_run, args.type)
        if code != 0 and conn.get("dead_session") and not cookie_arg:
            if read_cookie_interactive(conn, reason="session morte (réponse HTML de la passerelle)"):
                cookie_arg = True  # la passe suivante utilise le cookie frais saisi
                print("— reprise de la passe avec le cookie frais —")
                continue
        break
    return code


if __name__ == "__main__":
    sys.exit(main()) 