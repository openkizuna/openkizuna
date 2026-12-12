# -*- coding: utf-8 -*-
"""Sandbox `rebuild-sync` (WP-0074) — mock API v3 local, **zéro réseau réel**.

Scénarios :
  a. liste sans `identifier` (l'instance OP) + 2 WPs à 2+ tickets (1 lot de 2)
  b. `--dry-run` : rien n'est écrit (frontmatter intact), les actions sont montrées
  c. passe réelle `skip` : le **rangement** dans le frontmatter, OP pas touché
  d. 2ᵉ passe = **no-op** (idempotence — 0 WP à 2+ tickets, tout est rangé)
  e. lot inconnu → erreur propre ; lot contradictoire → erreur propre
  f. `--conflit update` : PUT sur le canonique (mock vérifie sujet + description)
  g. `--conflit cloture` : statut de fin sur le canonique + création d'un nouveau
     qui référence l'ancien → miroir re-rangé (anc. canon → `op_id_closed`)

Lancement :  python tools/op_sync/test_rebuild_sync.py
"""
import http.server
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import threading
from pathlib import Path

HERE = Path(__file__).resolve().parent
KITS = HERE.parent.parent
SCRIPT = HERE / "op_sync.py"

# ----------------------------------------------------------------- le monde ----

WP_TPL = """---
wp_id: {wp}
titre: "titre {wp}"
type: livrable
statut: a-faire
op_id: "{op_id}"
op_id_num: "{op_num}"
op_id_doublon: []
op_id_closed: []
op_url: ""
mis_a_jour: "2026-12-04"
---

# {wp} — titre {wp}

Corps de la note {wp} (v2).
"""

FICHE = """---
projet: sandbox
op_id: "900"
mis_a_jour: "2026-12-04"
---

# sandbox
"""


DEFAULT_FILES = {
    "WP-0001": ("SAND-1", "101", "SAND-901"),      # 3 tickets : 901, 902 (doublons)
    "WP-0002": ("SAND-2", "102", "SAND-902"),      # 2 tickets : 902, 903
    "WP-0003": ("SAND-3", "103", None),            # 1 ticket unique
}


def build_sandbox(tmp: Path, meta: str = "_meta", files=None):
    # `meta` = le nom du dossier kit : `_meta` (legacy) OU `_openkizuna` (neuf) —
    # le multi-noms de op_sync doit lire/écrire les deux de façon identique.
    if files is None:
        files = DEFAULT_FILES
    (tmp / meta / "backlog").mkdir(parents=True)
    (tmp / meta / "registry").mkdir(parents=True)
    (tmp / "projet.md").write_text(FICHE, encoding="utf-8")
    for wp, (oid, onum, _d) in files.items():
        (tmp / meta / "backlog" / f"{wp}-slug.md").write_text(
            WP_TPL.format(wp=wp, op_id=oid, op_num=onum), encoding="utf-8")
    cfg = tmp / ".openkizuna.config"
    cfg.write_text("openproject_url = __URL__\n"
                   "openproject_token_env = OP_API_TOKEN\n"
                   "openproject_token_file = .env\n", encoding="utf-8")
    (tmp / ".env").write_text("OP_API_TOKEN = tok-sandbox\nOP_SSO_COOKIE = c\n",
                              encoding="utf-8")
    return cfg


class World:
    """L'état OP du mock : les tickets + les écritures observées."""

    def __init__(self):
        # (id, subject, statut, created, identifier) — 2 tickets PARTAGÉS entre
        # les 2 WPs (c'est le cas réel : les bursts recréent parfois le même id
        # lisible) → la déduplication par (id, identifier) de find_tickets doit
        # tenir.
        self.tickets = {
            101: {"id": 101, "subject": "WP-0001 — titre v1", "status": {"name": "Nouveau"},
                   "createdAt": "2026-12-01", "updatedAt": "2026-12-01", "type": {"name": "Tâche", "id": 1}},
            102: {"id": 102, "subject": "WP-0002 — titre v1", "status": {"name": "Nouveau"},
                   "createdAt": "2026-12-01", "updatedAt": "2026-12-01", "type": {"name": "Tâche", "id": 1}},
            103: {"id": 103, "subject": "WP-0003 — titre v1", "status": {"name": "Nouveau"},
                   "createdAt": "2026-12-01", "updatedAt": "2026-12-01", "type": {"name": "Tâche", "id": 1}},
            901: {"id": 901, "subject": "WP-0001 — titre v1", "status": {"name": "Nouveau"},
                   "createdAt": "2026-12-02", "updatedAt": "2026-12-02", "type": {"name": "Tâche", "id": 1}},
            902: {"id": 902, "subject": "WP-0002 — titre v1", "status": {"name": "Nouveau"},
                   "createdAt": "2026-12-02", "updatedAt": "2026-12-02", "type": {"name": "Tâche", "id": 1}},
            903: {"id": 903, "subject": "WP-0002 — titre v1", "status": {"name": "Clôturé"},
                   "createdAt": "2026-12-02", "updatedAt": "2026-12-02", "type": {"name": "Tâche", "id": 1}},
        }
        self.identifiers = {101: "SAND-1", 102: "SAND-2", 103: "SAND-3",
                            901: "SAND-901", 902: "SAND-902", 903: "SAND-903"}
        self.next_id = 1000
        self.writes = []          # (méthode, path, payload)
        self.new = {}             # les tickets créés (cloture)
        self.status = [(1, "Nouveau"), (3, "Clôturé"), (4, "Résolu")]

    def list_page(self):
        # shape l'instance OP : _embedded + **sans project_id** (l'identifier est
        # exposé — instance moderne ; le cas « sans identifier » est couvert
        # par le sandbox v0.3 de WP-0074)
        items = [{k: v for k, v in t.items() if k != "project_id"}
                 for t in self.tickets.values()]
        return {"_embedded": {"elements": items}, "total": len(items)}

    def detail(self, wid):
        t = self.tickets.get(wid)
        if t is None and wid in self.new:
            t = self.new[wid]
        if t is None:
            return 404, {"errors": ["not found"]}
        d = dict(t)
        d["identifier"] = self.identifiers.get(wid, f"SAND-{wid}")
        d["project_id"] = 900
        return 200, d


WORLD = World()


class Handler(http.server.BaseHTTPRequestHandler):
    def log_message(self, *a):
        pass

    def _send(self, code, body):
        data = json.dumps(body).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("ETag", '"et-tag"')
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        p = self.path.split("?")[0]
        m = re.match(r"^/api/v3/projects/900/work_packages$", p)
        if m:
            return self._send(200, WORLD.list_page())
        m = re.match(r"^/api/v3/work_packages/(\d+)$", p)
        if m:
            return self._send(*WORLD.detail(int(m.group(1))))
        if p == "/api/v3/projects/900/types":
            return self._send(200, {"_embedded": {"elements": [
                {"id": 1, "name": "Tâche"}]}})
        if p == "/api/v3/projects/900/statuses":
            return self._send(200, {"_embedded": {"elements": [
                {"id": s, "name": n} for s, n in WORLD.status]}})
        if p == "/api/v3/projects/900":
            return self._send(200, {"id": 900, "name": "sandbox",
                                    "default_work_package_type": {"id": 1, "name": "Tâche"}})
        if p == "/api/v3/projects":
            return self._send(200, {"_embedded": {"elements": [
                {"id": 900, "name": "sandbox", "identifier": "SBX"}]}})
        if p == "/api/v3/me":
            return self._send(200, {"_embedded": {"user": {"id": 1}}})
        return self._send(404, {"errors": [p]})

    def do_PUT(self):
        m = re.match(r"^/api/v3/work_packages/(\d+)$", self.path.split("?")[0])
        if not m:
            return self._send(404, {})
        wid = int(m.group(1))
        n = int(self.headers.get("Content-Length", 0))
        payload = json.loads(self.rfile.read(n).decode() or "{}")
        WORLD.writes.append(("PUT", wid, payload))
        t = WORLD.tickets.get(wid)
        if t is None:
            return self._send(404, {"errors": ["not found"]})
        if "status_id" in payload:
            t["status"] = {"name": dict(WORLD.status)[payload["status_id"]]}
        if "subject" in payload:
            t["subject"] = payload["subject"]
        if "description" in payload:
            t["description"] = payload["description"]
        t["updatedAt"] = "2026-12-04"
        return self._send(200, WORLD.detail(wid))

    def do_POST(self):
        p = self.path.split("?")[0]
        if p == "/api/v3/projects/900/work_packages":
            n = int(self.headers.get("Content-Length", 0))
            payload = json.loads(self.rfile.read(n).decode() or "{}")
            wid = WORLD.next_id
            WORLD.next_id += 1
            self.identifiers = dict(WORLD.identifiers)
            WORLD.identifiers[wid] = f"SAND-{wid}"
            WORLD.tickets[wid] = {
                "id": wid, "subject": payload.get("subject", "?"),
                "status": {"name": "Nouveau"}, "createdAt": "2026-12-04",
                "updatedAt": "2026-12-04", "type": {"name": "Tâche", "id": 1},
                "description": payload.get("description"),
            }
            WORLD.writes.append(("POST", wid, payload))
            return self._send(200, WORLD.detail(wid)[1])  # l'instance OP répond 200 au POST
        return self._send(404, {"errors": [p]})


# ------------------------------------------------------------------- la passe --

FAILS = []


def check(name, cond, detail=""):
    print(f"  {'✅' if cond else '❌'} {name}" + (f" — {detail}" if detail and not cond else ""))
    if not cond:
        FAILS.append(name)


def run(tmp, *extra):
    env = dict(os.environ)
    env.update({"ASSISTANT_ROOT": str(tmp), "ASSISTANT_CONFIG": str(tmp / ".openkizuna.config"),
                "OP_URL": "http://127.0.0.1:8765", "OP_API_TOKEN": "tok-sandbox",
                "OP_SSO_COOKIE": "c"})
    r = subprocess.run([sys.executable, str(SCRIPT), *extra], capture_output=True,
                       text=True, encoding="utf-8", errors="replace", env=env, timeout=60)
    return r.returncode, r.stdout + r.stderr


def fm(tmp, wp, meta="_meta"):
    p = next((tmp / meta / "backlog").glob(f"{wp}-*.md"))
    text = p.read_text(encoding="utf-8")
    m = re.search(r"^---\n(.*?)\n---", text, re.S)
    return dict(re.match(r"^(\w+):\s*(.*)$", l).groups() for l in m.group(1).splitlines())


def main():
    for s in (sys.stdout, sys.stderr):
        try:
            s.reconfigure(encoding="utf-8", errors="replace")
        except (AttributeError, ValueError):
            pass
    server = http.server.ThreadingHTTPServer(("127.0.0.1", 8765), Handler)
    threading.Thread(target=server.serve_forever, daemon=True).start()
    tmp = Path(tempfile.mkdtemp(prefix="op_sync_rebuild_"))
    build_sandbox(tmp)
    try:
        print("— a/b. dry-run : rien n'est écrit —")
        rc, out = run(tmp, "rebuild-sync", "--dry-run", "--conflit", "update")
        check("dry-run rc 0", rc == 0, out[-800:])
        check("dry-run annonce le lot", "Lot 1/1" in out and "2 WP(s)" in out, out[-800:])
        f1 = fm(tmp, "WP-0001")
        check("dry-run : frontmatter intact (op_id_doublon vide)",
              f1["op_id_doublon"].strip() in ("[]", ""), f1)
        check("dry-run : aucun écrit OP", WORLD.writes == [], WORLD.writes)

        print("— c. passe réelle skip : rangement sans toucher OP —")
        rc, out = run(tmp, "rebuild-sync", "--conflit", "skip")
        check("skip rc 0", rc == 0, out[-800:])
        f1 = fm(tmp, "WP-0001")
        check("rangement : op_id = le plus récent actif (SAND-901)",
              f1["op_id"].strip('"') == "SAND-901", f1)
        check("rangement : le doublon non clos (SAND-1) dans op_id_doublon",
              "SAND-1" in f1["op_id_doublon"], f1)
        check("rangement : op_id_num = id numérique du canonique",
              f1["op_id_num"].strip('"') == "901", f1)
        check("rangement : 1 seul op_url (ticket ouvert = le canonique)",
              f1["op_url"].count("SAND") == 1, f1)
        check("rangement : OP pas touché", WORLD.writes == [], WORLD.writes)
        check("rangement : mis_a_jour touché", "sync OP" in f1["mis_a_jour"], f1)
        f3 = fm(tmp, "WP-0003")
        check("le WP à ticket unique n'est pas touché",
              f3["op_id"].strip('"') == "SAND-3" and "sync OP" not in f3["mis_a_jour"], f3)

        print("— d. 2ᵉ passe : idempotence (rangé = reconnu → ré-exécuté en no-op) —")
        rc, out = run(tmp, "rebuild-sync", "--conflit", "skip")
        check("2ᵉ passe rc 0", rc == 0, out[-400:])
        check("2ᵉ passe : aucun écrit OP", len(WORLD.writes) == 0, WORLD.writes)

        print("— e. erreurs propres —")
        rc, out = run(tmp, "rebuild-sync", "--lot", "99")
        check("lot inconnu → rc 1 + message", rc == 1 and "lot 99 inconnu" in out, out[-400:])
        rc, out = run(tmp, "rebuild-sync", "2", "--lot", "3", "--conflit", "skip")
        check("lot contradictoire → rc 2 (argparse) + message",
              rc == 2 and "lot contradictoire" in out, out[-400:])
        rc, out = run(tmp, "rebuild-sync", "abc")
        check("lot non numérique → rc 2 (argparse)", rc == 2, out[-400:])

        # reset pour les actions : nouveau monde (2 doublons à 2+ tickets)
        for f in (tmp / "_meta" / "backlog").glob("WP-*.md"):
            f.unlink()
        files = {
            "WP-0001": ("SAND-1", "101"),
            "WP-0002": ("SAND-2", "102"),
        }
        for wp, (oid, onum) in files.items():
            (tmp / "_meta" / "backlog" / f"{wp}-slug.md").write_text(
                WP_TPL.format(wp=wp, op_id=oid, op_num=onum), encoding="utf-8")
        WORLD.tickets.pop(103, None)
        WORLD.writes.clear()

        print("— f. --conflit update : PUT sur le canonique —")
        rc, out = run(tmp, "rebuild-sync", "--conflit", "update")
        check("update rc 0", rc == 0, out[-800:])
        puts = [w for w in WORLD.writes if w[0] == "PUT"]
        check("1 PUT par WP (sur le canonique le plus récent actif)",
              sorted(w[1] for w in puts) == [901, 902], puts)
        if puts:
            _m, wid, payload = puts[0]
            check("PUT : sujet = le sujet du WP local",
                  payload.get("subject") == "WP-0001 — titre WP-0001", payload)
            check("PUT : description = le corps de la note",
                  "Corps de la note WP-0001 (v2)" in (payload.get("description") or {}).get("raw", ""),
                  payload)
        n_put_1 = len(WORLD.writes)
        rc, out = run(tmp, "rebuild-sync", "--conflit", "update")
        check("2ᵉ passe update : rc 0", rc == 0, out[-800:])
        check("2ᵉ passe update : aucun écrit OP (canoniques déjà à jour)",
              len(WORLD.writes) == n_put_1, WORLD.writes[n_put_1:])
        check("2ᵉ passe update : signal « à jour (aucun PUT) »",
              "à jour (aucun PUT)" in out, out[-800:])

        # reset pour cloture
        for f in (tmp / "_meta" / "backlog").glob("WP-*.md"):
            f.unlink()
        for wp, (oid, onum) in files.items():
            (tmp / "_meta" / "backlog" / f"{wp}-slug.md").write_text(
                WP_TPL.format(wp=wp, op_id=oid, op_num=onum), encoding="utf-8")
        WORLD.writes.clear()

        print("— g. --conflit cloture : canonique clos + nouveau qui référence —")
        rc, out = run(tmp, "rebuild-sync", "--conflit", "cloture")
        check("cloture rc 0", rc == 0, out[-1600:])
        puts = [w for w in WORLD.writes if w[0] == "PUT" and "status_id" in w[2]]
        posts = [w for w in WORLD.writes if w[0] == "POST"]
        check("1 PUT de statut de fin par WP (Clôturé = id 3)",
              len(puts) == 2 and all(w[2].get("status_id") == 3 for w in puts), puts)
        check("1 POST de recréation par WP", len(posts) == 2, posts)
        if posts:
            check("POST : la description référence l'ancien (Remplace OP …)",
                  "Remplace OP" in (posts[0][2].get("description") or {}).get("raw", ""),
                  posts[0][2])
        f1 = fm(tmp, "WP-0001")
        check("miroir re-rangé : l'anc. canonique (SAND-901) dans op_id_closed",
              "SAND-901" in f1["op_id_closed"], f1)
        check("miroir re-rangé : le nouveau ticket (SAND-1000) = op_id",
              f1["op_id"].strip('"') == "SAND-1000", f1)
        check("miroir re-rangé : l'ancien doublon actif (SAND-1) → op_id_doublon",
              "SAND-1" in f1["op_id_doublon"], f1)

        # h. variante dossier kit `_openkizuna` (nom neuf) — même lecture +
        # écriture miroir, prouve le multi-noms du chemin de kit.
        print("— h. variante `_openkizuna` (dossier kit au nom neuf) —")
        # repli de l'état OP (f/g l'ont modifié) à l'état initial de c
        WORLD.tickets = {
            101: {"id": 101, "subject": "WP-0001 — titre v1", "status": {"name": "Nouveau"},
                   "createdAt": "2026-12-01", "updatedAt": "2026-12-01", "type": {"name": "Tâche", "id": 1}},
            102: {"id": 102, "subject": "WP-0002 — titre v1", "status": {"name": "Nouveau"},
                   "createdAt": "2026-12-01", "updatedAt": "2026-12-01", "type": {"name": "Tâche", "id": 1}},
            901: {"id": 901, "subject": "WP-0001 — titre v1", "status": {"name": "Nouveau"},
                   "createdAt": "2026-12-02", "updatedAt": "2026-12-02", "type": {"name": "Tâche", "id": 1}},
            902: {"id": 902, "subject": "WP-0002 — titre v1", "status": {"name": "Nouveau"},
                   "createdAt": "2026-12-02", "updatedAt": "2026-12-02", "type": {"name": "Tâche", "id": 1}},
            903: {"id": 903, "subject": "WP-0002 — titre v1", "status": {"name": "Clôturé"},
                   "createdAt": "2026-12-02", "updatedAt": "2026-12-02", "type": {"name": "Tâche", "id": 1}},
        }
        WORLD.identifiers = {101: "SAND-1", 102: "SAND-2", 901: "SAND-901",
                             902: "SAND-902", 903: "SAND-903"}
        WORLD.next_id = 1000
        WORLD.writes.clear()
        tmp2 = Path(tempfile.mkdtemp(prefix="op_sync_rebuild_ok_"))
        try:
            build_sandbox(tmp2, meta="_openkizuna")
            rc, out = run(tmp2, "rebuild-sync", "--conflit", "skip")
            check("openkizuna rc 0", rc == 0, out[-800:])
            f1o = fm(tmp2, "WP-0001", meta="_openkizuna")
            check("openkizuna : lecture du backlog `_openkizuna/` (op_id = SAND-901)",
                  f1o["op_id"].strip('"') == "SAND-901", f1o)
            check("openkizuna : écriture miroir dans `_openkizuna/` (doublon SAND-1)",
                  "SAND-1" in f1o["op_id_doublon"], f1o)
            rc, out = run(tmp2, "rebuild-sync", "--conflit", "skip")
            check("openkizuna : 2ᵉ passe idempotente (aucun écrit OP)",
                  rc == 0 and len(WORLD.writes) == 0, WORLD.writes)
        finally:
            shutil.rmtree(tmp2, ignore_errors=True)

        # la passe d'après : le nouveau ticket (SAND-1000) est vu par la clé
        # op_id_doublon → groupe 2 tickets → pas encore stable ; l'audit le verrait.
        # La stabilisation complète = la passe d'après (idempotente sur le rangé).
        print("— fin —")
    finally:
        server.shutdown()
        shutil.rmtree(tmp, ignore_errors=True)
    if FAILS:
        print(f"\n{len(FAILS)} ÉCHEC(S) : {FAILS}")
        return 1
    print("\nSANDBOX VERT — rebuild-sync")
    return 0


if __name__ == "__main__":
    sys.exit(main())
