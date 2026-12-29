#!/usr/bin/env bash
# kizuna.sh — openkizuna : ENTRY-POINT NATIF (déterministe, sans IA, sans dépendance)
# Principe : tout ce qui est faisable sans IA se fait sans IA.
#   - l'IA (l'agent opencode) n'intervient QUE pour : conduire (mode B), écouter (mode C), décider (add-ons).
#   - le reste (trouver les projets, classer, lire le frontmatter, déployer) est déterministe → ici.
#   - une option REQUISE manquante → une QUESTION, jamais un refus (WP-0106 : wizard par défaut).
#     ASSISTANT_NO_WIZARD=1 → jamais de question (script/CI) ; ASSISTANT_WIZARD=oui → toujours.
#
# ARCHITECTURE (WP-0025) : le projet est MINCE.
#   - la data = projet.md + le dossier kit (_openkizuna/ : l'état + les phases 01..05) — elle voyage (sync chez un tiers).
#   - l'outillage = ce repo (le « bundle ») : moteur, protocole, templates, checklists, harness opencode.
#   - la config de connexion = <dossier-kit>/registry/connexions.md (partagée, voyage) + connexions.local.md (machine).
#   - le bootstrap (bootstrap.sh, dans le projet) rétablit le bundle SANS IA : pointer/chercher/installer,
#     en annonçant + confirmant avant chaque action, puis propose le harness opencode.
#
# Usage : ./kizuna.sh <cmd> [args]      (Windows : .\kizuna.win.ps1 <cmd> [args])
#   scan               liste les chantiers des racines (assistés / pourraient / sans signal) - les candidats portent un n° : add <n>
#   statut <projet>    phase + gate + avancement d'un projet (sans argument : le projet courant, ou la liste)
#   liste                les chantiers (nom + methode + phase + gate) - depuis le kit ou les racines (full : + le scan)
#   new <nom> [racine] crée un projet MINCE (data + config + lanceur mince + bootstrap)
#   add <dossier>      ajoute l'assistant (mince) à un projet existant (jamais d'écrasement)
#   sync [--force-harness]  (depuis un projet) vérifie le bundle (version) + le harness opencode (remplace update)
#   bootstrap          (depuis un projet) (ré)installe le bundle : pointer / chercher / installer + harness
#   remark <texte>     (depuis un projet) journal des remarques au vol (remontée au projet assistant)
#   commence <nom>     → l'agent : ouvre opencode dans le projet (handoff)
#   menu              les actions à envisager AU VU DE L'ÉTAT (projet courant ou portefeuille) — WP-0039
#   journal-watch       watcher du journal des échanges : ouvre l'éditeur de note à chaque création/modification (WP-0049)
#   modules           les modules déclarés dans modules.json (fetch + merge des skills) - WP-0113/0114/0115
#   ? / (aucun arg)    le menu (contextuel WP-0126 : dans un projet = les actions projet ; hors projet = toutes les commandes)
#
# La logique de scan/statut vit ICI (source unique) : les commandes opencode /ap-scan-projets /ap-statut-projet l'appellent.

# Signpost cross-OS (P2' 16/12, WP-0123) : ce .sh exécuté sous Windows (Git Bash /
# MSYS2 / Cygwin) -> renvoi vers l'entry-point Windows, sans erreur. WSL passe (uname = Linux).
case "$(uname -s 2>/dev/null)" in
  MINGW*|MSYS*|CYGWIN*)
    echo "Windows détecté : utilisez l'entry-point Windows — $(basename "$0" .sh).win.ps1"
    exit 1 ;;
esac

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Version du rendu des surfaces (beta-v1, WP-0128 22/12 : le porteur compare les
# variantes du rendu pendant la bête — la prochaine = beta-v2).
VERSION_MENU="beta-v1"

# ── Modules (WP-0113/0114/0115 v0) ──────────────────────────────────────────
# 1 module = 1 repo ; le bundle les met en cache sous modules/<repo>/ et les merge :
#   methode/<NOM>/ + .opencode/skills/. (voir Cmd-Modules de kizuna.win.ps1, parité bash.)
# - modules.json (racine, versionné) = la liste. Entrée : "repo" + "org" (défaut openkizuna) + "ref" (défaut master).
# - La cache (modules/, gitignorée) : le bundle public ne porte que la liste.
# - Liaison idempotente : methode/<nom>/ + skills ; JAMAIS d'écrasement (jamais un contenu existant).
# - Le nom = champ "nom" du module.md (ex. PM2) ; à défaut : le repo sans préfixe ni tirets.
# - Pas de git -> avertissement ; pas de modules.json -> "aucun module".
cmd_modules() {
  local silent=${SILENT:-0}
  local list="$ROOT/modules.json"
  if [ ! -f "$list" ]; then
    echo "  Aucun modules.json - aucun module déclaré (liste vide)."
    return 0
  fi
  if ! command -v git >/dev/null 2>&1; then
    echo "  git introuvable : impossible de fetcher les modules (à installer)."
    return 0
  fi
  local cache="$ROOT/modules"
  mkdir -p "$cache"
  # Extraction des entrées "repo"/"org"/"ref" de modules.json (un objet par module).
  # Lecture simple : chaque clé au format  "key": "value"  (pas de JSON complexe attendu).
  local repos=() orgs=() refs=()
  local line key val
  while IFS= read -r line; do
    key=""; val=""
    if printf '%s' "$line" | grep -Eq '"repo"[[:space:]]*:'; then key="repo"; fi
    if printf '%s' "$line" | grep -Eq '"org"[[:space:]]*:'; then key="org"; fi
    if printf '%s' "$line" | grep -Eq '"ref"[[:space:]]*:'; then key="ref"; fi
    case "$key" in
      "") continue ;;
      *) val="$(printf '%s' "$line" | sed -n 's/.*:[[:space:]]*"\([^"]*\)".*/\1/p')" ;;
    esac
    if [ "$key" = "repo" ] && [ -n "$val" ]; then
      repos+=("$val"); orgs+=(""); refs+=("")
    elif [ "$key" = "org" ] && [ -n "$val" ] && [ ${#repos[@]} -gt 0 ]; then
      orgs[$((${#repos[@]}-1))]="$val"
    elif [ "$key" = "ref" ] && [ -n "$val" ] && [ ${#repos[@]} -gt 0 ]; then
      refs[$((${#repos[@]}-1))]="$val"
    fi
  done < "$list"

  if [ ${#repos[@]} -eq 0 ]; then
    echo "  modules.json : liste vide (aucun module)."
    return 0
  fi

  local i repo org ref dir nom md dst src_dir e2 t sk_src sk_dst s linked
  local okN=0 skipN=0
  for i in "${!repos[@]}"; do
    linked=0
    repo="${repos[$i]}"; org="${orgs[$i]}"; ref="${refs[$i]}"
    [ -z "$org" ] && org="openkizuna"
    [ -z "$ref" ] && ref="master"
    dir="$cache/$repo"
    if [ ! -d "$dir" ]; then
      echo "  [..] fetch ${org}/${repo} (${ref})"
      if ! git clone -q --depth 1 --branch "$ref" "https://github.com/${org}/${repo}.git" "$dir" 2>/dev/null; then
        echo "  [!] $repo : clone échoué (offline ? repo absent ?) - module passé."
        continue
      fi
    fi
    # nom du module = "nom" du module.md ; sinon le repo sans préfixe/tirets
    nom=""
    md="$dir/module.md"
    if [ -f "$md" ]; then
      nom="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^nom:/){sub(/^nom:[[:space:]]*/,""); gsub(/^["'"'"']|["'"'"']$/,""); print; exit}}' "$md")"
    fi
    if [ -z "$nom" ]; then
      nom="$(printf '%s' "$repo" | sed -E 's/^(method|plugin|practice)-//; s/-//g')"
    fi
    # liaison methode/<NOM>/fr -> methode/<NOM>/ (idempotent, jamais d'écrasement)
    src_dir="$dir/fr"
    if [ -d "$src_dir" ]; then
      dst="$ROOT/methode/$nom/fr"
      [ -d "$dst" ] || { mkdir -p "$dst"; okN=$((okN+1)); linked=1; }
      for e2 in "$src_dir"/*; do
        [ -e "$e2" ] || continue
        t="$dst/$(basename "$e2")"
        if [ -e "$t" ]; then skipN=$((skipN+1)); continue; fi
        cp -R "$e2" "$t" && { okN=$((okN+1)); linked=1; }
      done
    fi
    # liaison skills/ -> .opencode/skills/
    sk_src="$dir/skills"
    if [ -d "$sk_src" ]; then
      sk_dst="$ROOT/.opencode/skills"
      mkdir -p "$sk_dst"
      for s in "$sk_src"/*/; do
        [ -d "$s" ] || continue
        t="$sk_dst/$(basename "$s")"
        if [ -e "$t" ]; then skipN=$((skipN+1)); continue; fi
        cp -R "$s" "$t" && { okN=$((okN+1)); linked=1; }
      done
    fi
    if [ "$silent" = "0" ] || [ "$linked" = "1" ]; then echo "  [OK] $repo -> methode/$nom (module)"; fi
  done
  if [ "$silent" = "0" ] || [ "$okN" -gt 0 ]; then   echo "  Modules : ${okN} élément(s) lié(s), ${skipN} déjà présent(s) (non écrasés)."; fi
}

# conf_path <p> : chemin au format lisible par les 2 moteurs (Windows : C:/... ; POSIX : tel quel).
# Sur Git Bash, pwd retourne /c/... ou /tmp/... (MSYS) ; cygpath -w donne C:\... -> normalisé en /.
# Les chemins écrits dans connexions.local.md / opencode.json DOIVENT être dans ce format :
# le lanceur PS, le lanceur bash et opencode doivent tous les lire sur la même machine.
conf_path() {
  case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*) cygpath -w "$1" 2>/dev/null | tr '\\' '/' ;;
    *) printf '%s' "$1" ;;
  esac
}
# Registre du kit lui-même (inception) : le dossier kit = _openkizuna (12/12, WP-0112) ;
# le fallback _meta = le kit avant migration (zéro breaking pendant la passe).
REG_DIR="$ROOT/_openkizuna/registry"
[ -d "$REG_DIR" ] || REG_DIR="$ROOT/_meta/registry"
OLD_CONN="$REG_DIR/connexions.md"   # registre ANCIEN (fallback de transition)

# Config machine à la racine du kit (WP-0017) : 1er des 6 noms qui existe (3 nouveaux + 3 legacy 11/12).
CONFIG=""
for c in .openkizuna.config openkizuna.config openkizuna.config.md .assistant.config assistant.config assistant.config.md; do
  [ -f "$ROOT/$c" ] && { CONFIG="$ROOT/$c"; break; }
done

# Nom du dossier méta (défaut _openkizuna — 12/12, WP-0112) — lu de la config s'il existe.
get_meta_folder() {
  if [ -n "$CONFIG" ] && [ -f "$CONFIG" ]; then
    local v
    v="$(grep -m1 '^[[:space:]]*meta_folder[[:space:]]*=' "$CONFIG" 2>/dev/null | sed -E 's/^[[:space:]]*meta_folder[[:space:]]*=[[:space:]]*//' | sed 's/[[:space:]]*$//')"
    [ -n "$v" ] && { printf '%s' "$v"; return; }
  fi
  printf '_openkizuna'
}
META="$(get_meta_folder)"

# Les noms du dossier kit reconnus par lecture (WP-0112, 12/12 — compat zéro-breaking) :
# le NEUF = _openkizuna ; les anciens = _meta / _projet (les projets non migrés restent
# visibles — la migration est faite WP-0112, pas le moteur qui juge).
get_meta_names() {
  local cur n out=""
  cur="$(get_meta_folder)"
  [ -n "$cur" ] && out="$cur"
  for n in _openkizuna _meta _projet; do
    case " $out " in
      *" $n "*) : ;;
      *) out="${out:+$out }$n" ;;
    esac
  done
  printf '%s' "$out"
}

# Le dossier kit d'un projet (WP-0112, multi-noms) : le 1er EXISTANT parmi les noms
# reconnus (_openkizuna / _meta / _projet) ; vide si aucun.
meta_folder_for() {
  local dir="$1" mn
  for mn in $META $(get_meta_names); do
    [ -d "$dir/$mn" ] && { printf '%s' "$mn"; return; }
  done
  printf ''
}

# is_projet <dir> → 0 si c'est un projet (projet.md OU <dossier-kit>/fiche.md — multi-noms WP-0112).
is_projet() {
  local d="$1" mn
  [ -f "$d/projet.md" ] && return 0
  for mn in $META $(get_meta_names); do
    [ -f "$d/$mn/fiche.md" ] && return 0
  done
  return 1
}

# Source de vérité d'un projet (WP-0019) : projet.md sinon <dossier-kit>/fiche.md (multi-noms WP-0112).
projet_source() {
  local dir="$1" mn
  [ -f "$dir/projet.md" ] && { printf '%s' "$dir/projet.md"; return; }
  for mn in $META $(get_meta_names); do
    [ -f "$dir/$mn/fiche.md" ] && { printf '%s' "$dir/$mn/fiche.md"; return; }
  done
  printf '%s' "$dir/projet.md"
}

# Lit une ligne "key = value" de la config machine (vide si absente).
get_config_key() {
  if [ -n "$CONFIG" ] && [ -f "$CONFIG" ]; then
    local v
    v="$(grep -m1 "^[[:space:]]*$1[[:space:]]*=" "$CONFIG" 2>/dev/null | sed -E 's/^[[:space:]]*'"$1"'[[:space:]]*=[[:space:]]*//' | sed 's/[[:space:]]*$//')"
    [ -n "$v" ] && { printf '%s' "$v"; return; }
  fi
  printf ''
}

# pid_alive <pid> : le process est-il vivant ? Sur MINGW, kill -0 ne VOIT PAS les
# process d'une autre session console (« No such process » sur un powershell vivant)
# — on passe par tasklist dans ce cas (vérifié 18/11).
pid_alive() {
  case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*) tasklist //FI "PID eq $1" 2>/dev/null | grep -qw "$1" ;;
    *) kill -0 "$1" 2>/dev/null ;;
  esac
}

# kill_pid <pid> : tuer un process (même visibilité MINGW : taskkill).
kill_pid() {
  case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*) taskkill //PID "$1" //F >/dev/null 2>&1 ;;
    *) kill "$1" 2>/dev/null ;;
  esac
}

# ── Helpers ─────────────────────────────────────────────────────────────────
get_racines() {
  local line=""
  # Source principale : la config (racines = ...)
  if [ -n "$CONFIG" ]; then
    line="$(grep -m1 '^[[:space:]]*racines[[:space:]]*=' "$CONFIG" 2>/dev/null | sed -E 's/^[[:space:]]*racines[[:space:]]*=[[:space:]]*//')"
  fi
  # Fallback de transition : le registre ancien (- racines: ...)
  if [ -z "$line" ] && [ -f "$OLD_CONN" ]; then
    line="$(grep -m1 '^\s*- racines:' "$OLD_CONN" 2>/dev/null | sed -E 's/^[[:space:]]*- racines:[[:space:]]*//')"
  fi
  [ -z "$line" ] && { echo ""; return; }
  [ "$line" = "aucune" ] && { echo ""; return; }
  # Chaque entrée : "<chemin> (<qualificatif>)" ; le chemin ne contient pas de "(".
  local out
  out="$(printf '%s' "$line" | grep -oE '(^|; )[^()]* \(' | sed -E 's/^; //; s/ \($//' | sed 's/^ *//; s/ *$//' | grep -v '^$')"
  if [ -z "$out" ]; then
    # Tolérance (WP-0097) : ligne écrite à la main sans qualificatif -> "a ; b"
    out="$(printf '%s\n' "$line" | tr ';' '\n' | sed 's/^[[:space:]]*//; s/[[:space:]]*$//; s/^"//; s/"$//' | grep -v '^$' | grep -v '^aucune$')"
  fi
  [ -n "$out" ] && printf '%s\n' "$out"
  return 0
}

get_signaux() { # get_signaux <dir> → un signal par ligne
  local d="$1"
  [ -d "$d/.git" ] && echo ".git"
  for f in package.json pyproject.toml requirements.txt pom.xml build.gradle go.mod Cargo.toml Dockerfile README.md; do
    [ -f "$d/$f" ] && echo "$f"
  done
  [ -d "$d/src" ] && echo "src/"
  local mn
  for mn in $META $(get_meta_names); do [ -d "$d/$mn" ] && { echo "$mn/"; return 0; }
  done
  return 0
}

find_project() { # find_project <nom> → chemin du projet (projet.md OU <dossier-kit>/fiche.md) ou rien
  local name="$1" c
  c="$ROOT/$name"; is_projet "$c" && { cd "$c" && pwd; return; }
  c="$(pwd)/$name"; is_projet "$c" && { cd "$c" && pwd; return; }
  local r
  while IFS= read -r r; do
    [ -z "$r" ] && continue
    c="$r/$name"
    is_projet "$c" && { cd "$c" && pwd; return; }
  done < <(get_racines)
  return 1
}

# ── Wizard (WP-0106) : « ne râle pas, demande » ───────────────────────────────
# Règle : une option REQUISE manquante -> une QUESTION, jamais un refus.
# Ce qui ne se demande pas : les options à défaut évident (-doc, --force-harness, -statut).
# Aucune question quand personne ne peut répondre (stdin non-TTY / agent / CI / script) :
# on garde alors le message d'usage, non bloquant.
#   ASSISTANT_NO_WIZARD=1 -> jamais de question ; ASSISTANT_WIZARD=oui -> toujours (tests, démo).
wizard_on() {
  case "${ASSISTANT_NO_WIZARD:-}" in 1|oui|yes|true|on) return 1 ;; esac
  case "${ASSISTANT_WIZARD:-}" in 1|oui|yes|true|on) return 0 ;; esac
  [ -t 0 ] || return 1
  return 0
}

ask_texte() { # ask_texte <question> [defaut] -> REPLY ; retour 1 = entrée fermée (EOF)
  local q="$1" d="${2:-}" suf="" r=""
  [ -n "$d" ] && suf="  [Entrée = $d]"
  printf '  %s%s\n' "$q" "$suf" >&2
  printf '  > ' >&2
  if ! IFS= read -r r; then
    REPLY=""; printf '\n' >&2; return 1
  fi
  r="${r%$'\r'}"   # tolere une fin de ligne CRLF (pipe Windows -> bash)
  [ -z "$r" ] && r="$d"
  REPLY="$r"
  return 0
}

ask_obligatoire() { # réponse obligatoire (on redemande, sans reproche) -> REPLY ("" + 1 si EOF)
  local q="$1"
  while :; do
    ask_texte "$q" || return 1
    [ -n "$REPLY" ] && return 0
    printf '  (une valeur est nécessaire pour continuer)\n' >&2
  done
}

ask_choix() { # ask_choix <question> <defaut> <options...> -> REPLY = numéro (0 = annuler ; 1 = EOF)
  local q="$1" d="${2:-1}" o azero=1 i=1 r
  shift 2
  printf '\n  %s\n' "$q" >&2
  for o in "$@"; do
    printf '    %d. %s\n' "$i" "$o" >&2
    case "$o" in annul*) azero=0 ;; esac
    i=$((i+1))
  done
  [ "$azero" -eq 1 ] && printf '    0. annuler\n' >&2
  local n=$#
  while :; do
    ask_texte "Choix" "$d" || return 1
    r="$REPLY"
    case "$r" in
      ''|*[!0-9]*) : ;;
      *) if [ "$r" -ge 0 ] && [ "$r" -le "$n" ]; then REPLY="$r"; return 0; fi ;;
    esac
    printf '  Réponds par un numéro de 1 à %d, ou 0 pour annuler.\n' "$n" >&2
  done
}

ask_dossier() { # ask_dossier <question> [defaut] -> REPLY = dossier EXISTANT (créé sur demande) ou vide
  local q="$1" d="${2:-}" p
  while :; do
    ask_texte "$q" "$d" || { REPLY=""; return 0; }
    [ -z "$REPLY" ] && continue
    p="$REPLY"
    if [ -d "$p" ]; then REPLY="$(cd "$p" && pwd)"; return 0; fi
    ask_choix "Ce dossier n'existe pas : $p" 1 "le créer" "saisir un autre chemin" "annuler" || { REPLY=""; return 0; }
    case "$REPLY" in
      1) mkdir -p "$p" 2>/dev/null && { REPLY="$(cd "$p" && pwd)"; return 0; }; REPLY="" ;;
      0) REPLY=""; return 0 ;;
    esac
  done
}

# confirm_creation <chemin> -> 0 = continuer, 1 = annuler (WP-0125 : annonce +
# confirmation avant création — pattern bootstrap de la décision 04/11). Mode non
# interactif (stdin redirigé / ASSISTANT_NO_WIZARD) : pas de question — la destination
# est affichée et on continue (le mode machine ne doit jamais s'arrêter sur une entrée
# fermée). EOF à la question = annuler.
confirm_creation() {
  local target="$1"
  wizard_on || { printf '  Sera créé : %s\n' "$target" >&2; return 0; }
  printf '  Le projet sera créé ici : %s\n' "$target" >&2
  ask_choix "Créer à cette adresse ?" 1 "oui" "annuler" || return 1
  case "$REPLY" in
    0) return 1 ;;
  esac
  return 0
}

projets_paths() { # projets_paths -> 1 chemin de projet par ligne (projet.md ou <meta>/fiche.md)
  local r d seen=" "
  while IFS= read -r r; do
    [ -n "$r" ] && [ -d "$r" ] || continue
    for d in "$r"/*/; do
      [ -d "$d" ] || continue
      d="${d%/}"
      is_projet "$d" || continue
      case "$seen" in *" $d "*) continue ;; esac
      seen="$seen$d "
      printf '%s\n' "$d"
    done
  done < <(get_racines)
}

ask_projet() { # ask_projet <question> -> REPLY = chemin du projet choisi (vide = annulé ou EOF)
  local q="$1" p
  local liste=() chemins=()
  while IFS= read -r p; do
    [ -z "$p" ] && continue
    liste+=("$(basename "$p")  [$p]")
    chemins+=("$p")
  done < <(projets_paths)
  if [ "${#liste[@]}" -eq 0 ]; then printf '  Aucun projet dans les racines (voir : scan).\n' >&2; REPLY=""; return 0; fi
  ask_choix "$q" 1 "${liste[@]}" || { REPLY=""; return 0; }
  if [ "$REPLY" -eq 0 ]; then REPLY=""; return 0; fi
  REPLY="${chemins[$((REPLY-1))]}"
}

# Dépôt MINCE du projet (WP-0025) : la data + la config de connexion + le lanceur mince + le bootstrap.
# L'outillage (protocole, templates, checklists, docs, tools, .opencode) NE PART PAS : il vit
# dans le bundle (ce repo), pointé par la config. $nom = nom du projet. $skipfile = fichier de sortie.
# (un fichier et pas une variable : deploy_kit est appelé via $(...) = sous-shell, les variables globales y sont perdues)
# Jamais d'écrasement : un fichier/dossier pré-existant est signalé et ignoré.
deploy_kit() {
  local target="$1" nom="$2" skipfile="$3"
  local date; date="$(date +%F)"
  local copied=0; local skipped=()

  # 1) projet.md : copie du template avec pré-remplissage (nom + date), sans écraser
  #    WP-0127 : le template = tools/templates/projet.md (VIERGE, {{NOM}}/{{DATE}}).
  #    L'ancienne source (le projet.md DU KIT — la fiche du kit, remplie) produisait des
  #    projets COPIES byte-identiques du kit : le pré-remplissage ne touchait que les
  #    valeurs vides (key: ""), absentes d'une fiche remplie.
  if [ -e "$target/projet.md" ]; then skipped+=("projet.md")
  elif [ -f "$ROOT/tools/templates/projet.md" ]; then
    nomsed="$(printf '%s' "$nom" | sed -e 's/[\/&\\]/\\&/g')"   # sécurise / & \
    sed -e "s/{{NOM}}/${nomsed}/g" -e "s/{{DATE}}/${date}/g" \
      "$ROOT/tools/templates/projet.md" > "$target/projet.md"
    copied=$((copied+1))
  else
    skipped+=("projet.md (template absent : tools/templates/projet.md)")
  fi

  # 2) Dossiers de phases (01..05) VIDES DANS LE DOSSIER KIT (WP-0112, 12/12) :
  #    un projet = projet.md + son contenu + UN seul dossier _openkizuna (l'état + les artefacts).
  # Noms des phases = la méthode PM2 FR du bundle (WP-0040 : methode/PM2/fr/).
  # (v2 : la méthode du projet (frontmatter methode:) choisira l'arbo methode/<M>/<lang>/)
  local d base t
  for d in "$ROOT"/methode/PM2/fr/*; do
    [ -d "$d" ] || continue
    base="$(basename "$d")"
    case "$base" in
      0*) ;;  # dossier de phase "01 Lancement" etc.
      *) continue ;;
    esac
    t="$target/$META/$base"
    if [ -e "$t" ]; then skipped+=("$base/")
    else
      mkdir -p "$t"
      : > "$t/.gitkeep"
      copied=$((copied+1))
    fi
  done

  # 3) dossier méta NEUF (pas celui du kit) + la config de connexion (partagée + machine)
  local meta="$META"
  if [ -e "$target/$meta" ]; then
    skipped+=("$meta/ (pré-existant, non touché)")
  else
    mkdir -p "$target/$meta/backlog" "$target/$meta/logs" "$target/$meta/report" "$target/$meta/registry"
    sed -e "s/{{NOM}}/$nom/g" -e "s/{{DATE}}/$date/g" \
      "$ROOT/tools/templates/fiche-projet.md" > "$target/$meta/fiche.md"
    [ -f "$ROOT/$meta/backlog/README.md" ] && cp "$ROOT/$meta/backlog/README.md" "$target/$meta/backlog/README.md"
    [ -f "$ROOT/$meta/registry/README.md" ] && cp "$ROOT/$meta/registry/README.md" "$target/$meta/registry/README.md"
    # config de connexion PARTAGÉE (voyage avec le projet)
    local git_url
    git_url="$(git -C "$ROOT" remote get-url origin 2>/dev/null | head -n1 || true)"
    {
      echo "# registry/connexions.md - config de connexion PARTAGÉE (voyage avec le projet - WP-0025)"
      echo "# assistant_git : le repo assistant (pour le bootstrap : installer)"
      echo "# assistant_ref : latest = la dernière version du bundle (ou <version> -> versions/<version>/)"
      echo "assistant_git: $git_url"
      echo "assistant_ref: latest"
      echo "meta_folder: $meta"
    } > "$target/$meta/registry/connexions.md"
    # config de connexion MACHINE (gitignorée, écrite par le bootstrap - pré-remplie : le bundle est sur CETTE machine)
    {
      echo "# registry/connexions.local.md - config de connexion MACHINE (gitignorée, écrite par le bootstrap)"
      echo "assistant_local: $(conf_path "$ROOT")"
    } > "$target/$meta/registry/connexions.local.md"
    : > "$target/$meta/logs/.gitkeep"
    : > "$target/$meta/report/.gitkeep"
    copied=$((copied+1))
  fi

  # 4) .gitignore (template projet : gitignore la partie machine de la config + le harness)
  if [ -e "$target/.gitignore" ]; then skipped+=(".gitignore")
  else cp "$ROOT/tools/templates/gitignore-projet.md" "$target/.gitignore"; copied=$((copied+1)); fi

  # 5) Lanceur mince + bootstrap (les 2 : PS + bash, un par OS)
  local pair dstname srcname
  # Le lanceur Windows du PROJET garde le nom court kizuna.ps1 (WP-0123 P1 : core seul).
  for pair in "kizuna.ps1 lanceur-openkizuna.ps1" "kizuna.sh lanceur-openkizuna.sh" "bootstrap.ps1 bootstrap-openkizuna.ps1" "bootstrap.sh bootstrap-openkizuna.sh"; do
    dstname="${pair%% *}"
    srcname="${pair#* }"
    if [ -e "$target/$dstname" ]; then skipped+=("$dstname")
    else cp "$ROOT/tools/templates/$srcname" "$target/$dstname"; copied=$((copied+1)); fi
  done

  # 6) opencode.json : le harness pointe le protocole DANS LE BUNDLE (chemin absolu, en /)
  if [ -e "$target/opencode.json" ]; then skipped+=("opencode.json")
  else
    printf '{\n  "$schema": "https://opencode.ai/config.json",\n  "default_agent": "openkizuna-projet",\n  "instructions": ["%s/AGENT-projet.md", "projet.md"],\n  "skills": ["%s/.opencode/skills"]\n}\n' "$(conf_path "$ROOT")" "$(conf_path "$ROOT")" > "$target/opencode.json"
    copied=$((copied+1))
  fi

  if [ ${#skipped[@]} -gt 0 ]; then printf '%s\n' "${skipped[@]}" > "$skipfile"; else : > "$skipfile"; fi
  echo "$copied"
}

# ── Commandes ───────────────────────────────────────────────────────────────
# Resync du HARNESS opencode (remplace le resync du kit - WP-0025) :
# zéro écrasement, seuls les fichiers ABSENTS du projet sont ajoutés.
# deploy_harness <projet> <bundle> <meta> → un chemin ajouté par ligne (relatif au projet)
deploy_harness() {
  local target="$1" bundle="$2" meta="$3"
  local sub src dst rel mdir
  # 1) .opencode/agent + command (fichiers manquants, récursif) — les SKILLS ne se copient PAS :
  #    l'opencode.json du projet les pointe dans le bundle (champ "skills", toujours frais)
  for sub in agent command; do
    src="$bundle/.opencode/$sub"
    [ -d "$src" ] || continue
    dst="$target/.opencode/$sub"
    mkdir -p "$dst"
    local sl="${src%/}"
    find "$src" -type f | while IFS= read -r m; do
      rel="${m#"$sl"/}"
      if [ ! -e "$dst/$rel" ]; then
        mdir="$(dirname "$dst/$rel")"
        mkdir -p "$mdir"
        cp "$m" "$dst/$rel"
        printf '.opencode/%s/%s\n' "$sub" "$rel"
      fi
    done
  done
  # 2) opencode.json (créé si absent - JAMAIS écrasé : il pointe le bundle de CETTE machine)
  local oc="$target/opencode.json"
  if [ ! -e "$oc" ]; then
    printf '{\n  "$schema": "https://opencode.ai/config.json",\n  "default_agent": "openkizuna-projet",\n  "instructions": ["%s/AGENT-projet.md", "projet.md"],\n  "skills": ["%s/.opencode/skills"]\n}\n' "$(conf_path "$bundle")" "$(conf_path "$bundle")" > "$oc"
    printf 'opencode.json\n'
  fi
  # 3) .gitignore : les lignes machine (append, jamais d'écrasement)
  local gi="$target/.gitignore"
  if [ ! -e "$gi" ]; then
    if [ -f "$bundle/tools/templates/gitignore-projet.md" ]; then
      cp "$bundle/tools/templates/gitignore-projet.md" "$gi"
      printf '.gitignore\n'
    fi
  else
    local added=""
    grep -qE '^[[:space:]]*\.opencode/' "$gi" || added="${added}.opencode/
"
    grep -qF "$meta/registry/connexions.local.md" "$gi" || added="${added}${meta}/registry/connexions.local.md
"
    if [ -n "$added" ]; then
      printf '%s' "$added" >> "$gi"
      printf '.gitignore (append)\n'
    fi
  fi
  return 0
}

# cmd_sync (WP-0025 - remplace update) : le projet est MINCE - il n'y a plus de copie locale
# de l'outillage à resynchroniser. sync vérifie : le bundle (référence + version + arrière
# local git, best effort), la présence du lanceur mince + du bootstrap (ajout des absents),
# et le harness opencode (ajout des manquants ; --force-harness pour régénérer).
cmd_sync() {
  local force="${1:-}"
  local p; p="$(pwd)"
  is_projet "$p" || { echo "Tu n'es pas dans un projet (relancer depuis le dossier d'un projet — avec projet.md ou un dossier kit)."; return; }
  # Config de connexion du projet (partagée + machine) - même logique que le lanceur mince.
  # Multi-noms (WP-0112) : le 1er registry existant gagne (_openkizuna / _meta / _projet).
  local meta="$META"
  local shared localf mn
  shared=""; localf=""
  for mn in $META $(get_meta_names); do
    if [ -f "$p/$mn/registry/connexions.md" ]; then
      shared="$p/$mn/registry/connexions.md"
      localf="$p/$mn/registry/connexions.local.md"
      meta="$mn"
      break
    fi
  done
  [ -z "$shared" ] && { shared="$p/$meta/registry/connexions.md"; localf="$p/$meta/registry/connexions.local.md"; }
  local mfcfg; mfcfg="$(grep -m1 -E '^[[:space:]]*meta_folder:' "$shared" 2>/dev/null | sed -E 's/^[[:space:]]*meta_folder:[[:space:]]*//')"
  if [ -n "$mfcfg" ]; then
    meta="$mfcfg"
    shared="$p/$meta/registry/connexions.md"
    localf="$p/$meta/registry/connexions.local.md"
  fi
  local ref; ref="$(grep -m1 -E '^[[:space:]]*assistant_ref:' "$shared" 2>/dev/null | sed -E 's/^[[:space:]]*assistant_ref:[[:space:]]*//')"
  [ -z "$ref" ] && ref="latest"
  local b; b="$(grep -m1 -E '^[[:space:]]*assistant_local:' "$localf" 2>/dev/null | sed -E 's/^[[:space:]]*assistant_local:[[:space:]]*//')"
  if [ "$ref" != "latest" ] && [ -n "$b" ] && [ -d "$b/versions" ]; then b="$b/versions/$ref"; fi
  # Bundle valide : moteur (nouveau ou ancien nom) + marqueur version (nouveau ou ancien) - zéro breaking (11/12).
  if [ -z "$b" ] || { [ ! -f "$b/kizuna.sh" ] && [ ! -f "$b/assistant.sh" ]; } || { [ ! -f "$b/.openkizuna.version" ] && [ ! -f "$b/.assistant.version" ]; }; then
    echo ""
    if [ -n "$b" ]; then echo "Pas de bundle valide sur cette machine (assistant_local : $b)."
    else echo "Pas de bundle valide sur cette machine (assistant_local : (non défini))."; fi
    echo "  -> lancer le bootstrap :  ./bootstrap.sh   (pointer / chercher / installer)"
    return
  fi
  echo ""
  echo "sync - projet : $p"
  echo "  Bundle  : $b"
  local ver
  if [ -f "$b/.openkizuna.version" ]; then ver="$(head -n1 "$b/.openkizuna.version" 2>/dev/null)"; else ver="$(head -n1 "$b/.assistant.version" 2>/dev/null)"; fi
  printf '  Version : %s   (référence : %s)\n' "${ver:-?}" "$ref"
  # Si le bundle est un repo git local : arrière local vs upstream (sans réseau, best effort).
  if [ -d "$b/.git" ]; then
    local behind
    behind="$(git -C "$b" rev-list --count "HEAD..@{u}" 2>/dev/null | head -n1 || true)"
    case "$behind" in
      ''|*[!0-9]*) : ;;
      0) : ;;
      *) echo "  NB : le bundle est $behind commit(s) arrière de son upstream local (git pull possible - c'est à toi de le faire)." ;;
    esac
  fi
  # 2) Présence du lanceur mince + du bootstrap (ajout des absents seulement).
  local f src addedfiles=""
  # Noms du lanceur du PROJET non changés (WP-0123 P1 = core seul ; WP-0117 tranchera).
  for f in kizuna.ps1 kizuna.sh bootstrap.ps1 bootstrap.sh; do
    case "$f" in
      kizuna.ps1) src="lanceur-openkizuna.ps1" ;;
      kizuna.sh) src="lanceur-openkizuna.sh" ;;
      bootstrap.ps1) src="bootstrap-openkizuna.ps1" ;;
      bootstrap.sh) src="bootstrap-openkizuna.sh" ;;
    esac
    if [ -f "$b/tools/templates/$src" ] && [ ! -e "$p/$f" ]; then
      cp "$b/tools/templates/$src" "$p/$f"
      addedfiles="${addedfiles}${addedfiles:+, }$f"
    fi
  done
  [ -n "$addedfiles" ] && echo "  Lanceur : ajoutés (absents) - $addedfiles"
  # 3) Le harness opencode
  local ocagent="$p/.opencode/agent/openkizuna-projet.md"
  local ocjson="$p/opencode.json"
  local need=0
  { [ ! -f "$ocagent" ] || [ ! -f "$ocjson" ]; } && need=1
  if [ "$force" = "--force-harness" ]; then
    echo "  Harness : --force-harness -> régénération depuis le bundle (remplace .opencode/agent+command + opencode.json, skills pointées)."
    printf '  Confirmer ? (o/n) '
    local a; IFS= read -r a || a=""
    case "$a" in
      o|O|oui|Oui|yes|YES|y|Y)
        rm -rf "$p/.opencode/agent" "$p/.opencode/command" "$ocjson"
        local out; out="$(deploy_harness "$p" "$b" "$meta")"
        if [ -n "$out" ]; then
          while IFS= read -r x; do [ -n "$x" ] && printf '    + %s\n' "$x"; done <<< "$out"
        fi
        ;;
      *) echo "  Annulé." ;;
    esac
  elif [ $need -eq 1 ]; then
    echo "  Harness : incomplet/absent (à ajouter, zéro écrasement) :"
    [ -f "$ocagent" ] || echo "    + .opencode/agent/ + .opencode/command/  (copies du bundle)"
    [ -f "$ocjson" ] || echo "    + opencode.json  (instructions -> AGENT-projet.md du bundle + skills -> .opencode/skills du bundle + projet.md)"
    echo "    + .gitignore  (lignes machine, en append)"
    printf '  Déployer ? (o/n) '
    local a2; IFS= read -r a2 || a2=""
    case "$a2" in
      o|O|oui|Oui|yes|YES|y|Y)
        local out2; out2="$(deploy_harness "$p" "$b" "$meta")"
        if [ -n "$out2" ]; then
          while IFS= read -r x; do [ -n "$x" ] && printf '    + %s\n' "$x"; done <<< "$out2"
        fi
        ;;
      *) echo "  Passé - à refaire :  ./kizuna.sh sync" ;;
    esac
  else
    echo "  Harness : déployé."
  fi
  echo ""
  echo "  sync OK."
  if [ "$ref" = "latest" ]; then
    echo "  (Pour figer une version : assistant_ref: <version> dans $shared - le projet migre quand il le sent.)"
  fi
}

# cmd_bootstrap (WP-0025) : lance le bootstrap DU PROJET (rétablit le bundle sans IA :
# pointer / chercher / installer + le harness opencode).
cmd_bootstrap() {
  local p; p="$(pwd)"
  is_projet "$p" || { echo "Tu n'es pas dans un projet (relancer depuis le dossier d'un projet)."; return; }
  if [ -f "$p/bootstrap.sh" ]; then
    bash "$p/bootstrap.sh" "$@"
  else
    echo "bootstrap.sh absent dans $p (projet incomplet - relancer l'add sur ce dossier)."
  fi
}

cmd_scan() {
  local roots
  roots="$(get_racines)"
  if [ -z "$(echo "$roots" | tr -d '[:space:]')" ]; then
    echo "Aucune racine définie."
    echo "  -> relancer l'install (install.sh) pour définir les racines, puis relancer le scan."
    return
  fi
  local wizard=0
  wizard_on || wizard=1
  local tk=0 tp=0 tpo=0 tpl=0 r
  local cand_num=0
  local cand_chemin=()
  while IFS= read -r r; do
    [ -z "$r" ] && continue
    echo ""; echo "=== $r ==="
    if [ ! -d "$r" ]; then echo "  (racine absente)"; continue; fi
    local mi_n=0 le_n=0 p_n=0 po_n=0 pl_n=0
    local mince="" legacy="" parts="" pourrs="" plain=""
    local d
    while IFS= read -r d; do
      [ -z "$d" ] && continue
      local n; n="$(basename "$d")"
      local hasP=0 hasA=0 hasM=0 mn
      [ -f "$d/projet.md" ] && hasP=1
      [ -f "$d/AGENT-projet.md" ] && hasA=1
      for mn in $META $(get_meta_names); do [ -d "$d/$mn" ] && { hasM=1; break; }
      done
      if [ $hasP -eq 1 ] && [ $hasM -eq 1 ]; then
        # Assiste (WP-0025) : data (projet.md) + meta.
        # "mince" = l'outillage est dans le bundle ; "copie complete" = legacy (pre-WP-0025).
        if [ $hasA -eq 1 ]; then
          legacy="${legacy}${n}
"; le_n=$((le_n+1))
        else
          mince="${mince}${n}
"; mi_n=$((mi_n+1))
        fi
      elif [ $hasP -eq 1 ] || [ $hasA -eq 1 ] || [ $hasM -eq 1 ]; then
        parts="${parts}${n}
"; p_n=$((p_n+1))
      else
        local sig; sig="$(get_signaux "$d" | tr '\n' ' ')"
        if [ -n "$sig" ]; then
          local s4; s4="$(echo "$sig" | awk '{cnt=NF; if(cnt>4)cnt=4; for(i=1;i<=cnt;i++) printf "%s%s", $i, (i<cnt?", ":""); print ""}')"
          pourrs="${pourrs}${n} :: ${s4}
"; po_n=$((po_n+1))
        else
          plain="${plain}${n}
"; pl_n=$((pl_n+1))
        fi
      fi
    done < <(find "$r" -mindepth 1 -maxdepth 1 -type d ! -name '.*' 2>/dev/null | sort)

    if [ $((mi_n+le_n)) -gt 0 ]; then
      echo "  [Assistés]"
      local rows=""
      while IFS= read -r n; do
        [ -z "$n" ] && continue
        local fm_phase fm_gate fm_meth
        fm_meth="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^methode:/){sub(/^methode:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$r/$n/projet.md")"
        fm_phase="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^phase:/){sub(/^phase:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$r/$n/projet.md")"
        fm_gate="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^gate_suivant:/){sub(/^gate_suivant:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$r/$n/projet.md")"
        rows="${rows}${n:0:38}|${fm_meth:-methode non declaree}|${fm_phase:-?}|${fm_gate:-?}|mince
"
      done <<< "$mince"
      while IFS= read -r n; do
        [ -z "$n" ] && continue
        local fm_phase fm_gate fm_meth
        fm_meth="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^methode:/){sub(/^methode:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$r/$n/projet.md")"
        fm_phase="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^phase:/){sub(/^phase:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$r/$n/projet.md")"
        fm_gate="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^gate_suivant:/){sub(/^gate_suivant:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$r/$n/projet.md")"
        rows="${rows}${n:0:38}|${fm_meth:-methode non declaree}|${fm_phase:-?}|${fm_gate:-?}|copie complete, pre-WP-0025
"
      done <<< "$legacy"
      local w5; w5="$(printf '%s\n' "$rows" | awk -F'|' '{print $5}' | awk '{if(length($0)>m)m=length($0)} END{print (m>6)?m:6}')"
      printf '    %-38s %-20s %-14s %-8s %s\n' "nom" "methode" "phase" "gate" "statut"
      printf '    %s %s %s %s %s\n' "--------------------------------------" "--------------------" "--------------" "--------" "$(printf '%*s' "$w5" '' | tr ' ' '-')"
      while IFS='|' read -r c1 c2 c3 c4 c5; do
        [ -z "$c1" ] && continue
        printf '    %-38s %-20s %-14s %-8s %s\n' "$c1" "$c2" "$c3" "$c4" "$c5"
      done <<< "$rows"
    fi
    if [ $p_n -gt 0 ]; then
      echo "  [À compléter]  (le n° sert à :  kizuna add <n>)"
      local rows=""
      while IFS= read -r n; do
        [ -z "$n" ] && continue
        cand_num=$((cand_num+1)); cand_chemin+=("$r/$n")
        local hP=0 hA=0 hM=0
        [ -f "$r/$n/projet.md" ] && hP=1
        [ -f "$r/$n/AGENT-projet.md" ] && hA=1
        local mn
        for mn in $META $(get_meta_names); do [ -d "$r/$n/$mn" ] && { hM=1; break; }
        done
        local detail="partiel (projet.md + un dossier kit attendus)"
        if [ $hM -eq 1 ] && [ $hP -eq 0 ]; then detail="projet sans code (ne contient que le dossier kit) -> kizuna add"
        elif [ $hP -eq 1 ] && [ $hM -eq 0 ]; then detail="manque le dossier kit -> kizuna add"
        elif [ $hA -eq 1 ] && [ $hP -eq 0 ]; then detail="copie du kit sans projet.md -> kizuna add"
        fi
        local nn; if [ ${#n} -gt 34 ]; then nn="${n:0:33}..."; else nn="$n"; fi
        rows="${rows}${cand_num}|${nn}|${detail}
"
      done <<< "$parts"
      local w3; w3="$(printf '%s\n' "$rows" | awk -F'|' '{print $3}' | awk '{if(length($0)>m)m=length($0)} END{print (m>6)?m:6}')"
      printf '    %-4s %-34s %s\n' "n" "nom" "detail"
      printf '    %s %s %s\n' "----" "----------------------------------" "$(printf '%*s' "$w3" '' | tr ' ' '-')"
      while IFS='|' read -r c1 c2 c3; do
        [ -z "$c1" ] && continue
        printf '    %-4s %-34s %s\n' "$c1" "$c2" "$c3"
      done <<< "$rows"
    fi
    if [ $po_n -gt 0 ]; then
      echo "  [Pourraient (signaux)]  (le n° sert à :  kizuna add <n>)"
      local rows=""
      while IFS= read -r line; do
        [ -z "$line" ] && continue
        local nn ss; nn="${line%% :: *}"; ss="${line##* :: }"
        cand_num=$((cand_num+1)); cand_chemin+=("$r/$nn")
        if [ ${#nn} -gt 34 ]; then nn="${nn:0:33}..."; fi
        rows="${rows}${cand_num}|${nn}|${ss}
"
      done <<< "$pourrs"
      local w3; w3="$(printf '%s\n' "$rows" | awk -F'|' '{print $3}' | awk '{if(length($0)>m)m=length($0)} END{print (m>7)?m:7}')"
      printf '    %-4s %-34s %s\n' "n" "nom" "signaux"
      printf '    %s %s %s\n' "----" "----------------------------------" "$(printf '%*s' "$w3" '' | tr ' ' '-')"
      while IFS='|' read -r c1 c2 c3; do
        [ -z "$c1" ] && continue
        printf '    %-4s %-34s %s\n' "$c1" "$c2" "$c3"
      done <<< "$rows"
    fi
    if [ $pl_n -gt 0 ]; then
      echo "  [Sans signal]  (le n° sert à :  kizuna add <n>)"
      printf '    %-4s %-34s %s\n' "n" "nom" ""
      printf '    %s %s\n' "----" "----------------------------------"
      while IFS= read -r n; do
        [ -z "$n" ] && continue
        cand_num=$((cand_num+1)); cand_chemin+=("$r/$n")
        if [ ${#n} -gt 34 ]; then n="${n:0:33}..."; fi
        printf '    %-4s %s\n' "$cand_num" "$n"
      done <<< "$plain"
    fi
    local total=$((mi_n+le_n+p_n+po_n+pl_n))
    printf '  -> %d dossiers : %d assistés, %d à compléter, %d pourraient, %d sans signal\n' "$total" "$((mi_n+le_n))" "$p_n" "$po_n" "$pl_n"
    tk=$((tk+mi_n+le_n)); tp=$((tp+p_n)); tpo=$((tpo+po_n)); tpl=$((tpl+pl_n))
  done <<< "$roots"
  echo ""
  printf 'Total : %d dossiers - %d assistés, %d à compléter, %d pourraient, %d sans signal\n' "$((tk+tp+tpo+tpl))" "$tk" "$tp" "$tpo" "$tpl"
  echo "Travailler sur un projet :  kizuna commence <nom>   (ou, dans opencode : « commence le projet <nom> »)"
  echo "Ajouter l'assistant (mince) à un dossier :  kizuna add <dossier>   (ou  add <n> = le n° d'un candidat ci-dessus)   (jamais d'écrasement)"
  if [ "$wizard" -eq 0 ] && [ "${#cand_chemin[@]}" -gt 0 ]; then
    local sel=""
    printf '  Placer l'\''assistant sur un n° de candidat ? (vide = ne rien faire) : '
    IFS= read -r sel || sel=""
    sel="${sel%$'\r'}"
    [ -n "$sel" ] || return 0
    local okt=1
    for t in $sel; do
      case "$t" in
        *[!0-9]*|'') okt=0; printf '  '\''%s'\'' : numéro inconnu (1..%d)\n' "$t" "$cand_num" ;;
        *) if [ "$t" -lt 1 ] || [ "$t" -gt "$cand_num" ]; then okt=0; printf '  '\''%s'\'' : numéro inconnu (1..%d)\n' "$t" "$cand_num"; fi ;;
      esac
    done
    [ "$okt" -eq 1 ] || return 0
    for t in $sel; do
      cmd_add "${cand_chemin[$((t-1))]}"
    done
  fi
}
# fm_val <file> <cle> : la valeur d'une cle du frontmatter (vide si absente) - WP-0024/N-040.
fm_val() {
  awk -v k="$2" '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if($0 ~ ("^"k":")){sub("^"k":[ \t]*",""); gsub(/^"|"$/,""); print; exit}}' "$1"
}

# liste_projects : la liste des chantiers (methode + nom + phase + gate) - WP-0024 + N-040.
# La methode primaire s'affiche AVANT le statut (decision 08/12) : frontmatter methode: ;
# le fallback est explicite (« méthode non déclarée »), jamais un vide [ / ].
# Argument « full » (N-040) : liste + le scan complet (les candidats y portent un n° = kizuna add <n>).
liste_projects() {
  local full="${1:-}"
  local seen="" rows=""
  local r d src ph gt nom meth
  while IFS= read -r r; do
    [ -n "$r" ] || continue
    [ -d "$r" ] || continue
    for d in "$r"/*/; do
      [ -d "$d" ] || continue
      d="${d%/}"
      is_projet "$d" || continue
      case "$seen" in *"|$d|"*) continue ;; esac
      seen="$seen|$d|"
      src="$(projet_source "$d")"
      meth="$(fm_val "$src" methode)"
      [ -z "$meth" ] && meth="méthode non déclarée"
      ph="$(fm_val "$src" phase)"
      gt="$(fm_val "$src" gate_suivant)"
      nom="$(basename "$d")"
      rows="$rows$(printf '    %-28s %-14s  [%s / %s]\n' "$nom" "$meth" "$ph" "$gt")
"
    done
  done < <(get_racines)
  echo ""
  if [ -z "$rows" ]; then echo "Aucun chantier trouvé dans les racines."; return; fi
  local n=0 line
  while IFS= read -r line; do [ -n "$line" ] && n=$((n+1)); done <<< "$rows"
  printf '  Chantiers (%d) :  statut <nom>  (le nom = le nom du dossier)\n' "$n"
  printf '%s' "$rows"
  if [ "$full" = "full" ]; then
    echo ""
    echo "  Les dossiers SANS l'assistant (le n° sert à :  kizuna add <n>) :"
    cmd_scan
  else
    echo "  (les dossiers SANS l'assistant (candidats à installer) :  scan   -  ou :  liste full)"
  fi
}
cmd_statut() {
  local name="$1" p="" nowiz=0
  wizard_on || nowiz=1
  if [ -z "$name" ]; then
    # Sans argument : le projet du dossier courant (si c'en est un) — pour le /ap-statut-projet depuis le projet.
    # Hors projet : la liste des projets (WP-0024), puis on demande lequel (WP-0106).
    if is_projet "$(pwd)"; then p="$(pwd)"
    else
      liste_projects
      [ "$nowiz" -eq 1 ] && return
      ask_projet "Voir le détail de quel projet ?"
      p="$REPLY"
      [ -z "$p" ] && return
    fi
  else
    p="$(find_project "$name")"
    if [ -z "$p" ]; then
      echo "Projet '$name' introuvable (cherche dans le kit, le dossier courant et les racines)."
      liste_projects
      [ "$nowiz" -eq 1 ] && return
      ask_projet "Voir le détail de quel projet ?"
      p="$REPLY"
      [ -z "$p" ] && return
    fi
  fi
  # Source de vérité : projet.md sinon <dossier-kit>/fiche.md (projet sans code — WP-0019,
  # multi-noms WP-0112 : _openkizuna / _meta / _projet).
  local src; src="$(projet_source "$p")"
  echo ""; echo "=== Statut : $(basename "$p") ==="
  echo "  (source : $(basename "$src"))"
  local phase gate sp op spon bm cp moe
  phase="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^phase:/){sub(/^phase:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$src")"
  gate="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^gate_suivant:/){sub(/^gate_suivant:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$src")"
  printf '  Phase : %s   |   Gate suivant : %s\n' "${phase:-?}" "${gate:-?}"
  # Pédagogie (WP-0022) : phases sautées = signalées (la table d'avancement = source de vérité).
  local curp="Lan"
  case "$phase" in Plan*) curp="Pla";; Ex*) curp="Ex";; Cl*) curp="Cl";; esac
  local rows; rows="$(awk -F'|' '{sub(/\r$/,"")} /^## 3\./{in3=1;next} in3 && /^## /{exit} in3 {
      n=split($0, cc, "|");
      if (n < 6) next;
      name=cc[2]; gate=cc[5];
      gsub(/[*]/, "", name); gsub(/^ +| +$/, "", name);
      gsub(/^ +| +$/, "", gate);
      if (name == "Phase" || name ~ /^-+$/) next;
      if (gate != "") print name "\t" gate
    }' "$src")"
  local idx=0 k=0 name gate
  while IFS=$'\t' read -r name gate; do
    [ -n "$name" ] || continue
    k=$((k+1))
    case "$name" in ${curp}*) idx=$k ;; esac
  done <<< "$rows"
  if [ "$idx" -gt 1 ]; then
    local j=0 sautees=""
    while IFS=$'\t' read -r name gate; do
      [ -n "$name" ] || continue
      j=$((j+1))
      if [ "$j" -lt "$idx" ]; then
        case "$gate" in
          "☑"*|✅*) : ;;
          "—"*) : ;;
          *) sautees="${sautees:+$sautees, }$name" ;;
        esac
      fi
    done <<< "$rows"
    [ -n "$sautees" ] && printf '  Sautees : %s   (gate non vert - a combler par maitrise, pas par dehabitude)\n' "$sautees"
  fi
  spon="$(awk -F': *' '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^sponsor:/){print $2; exit}}' "$src" | sed 's/^"//;s/"$//')"
  bm="$(awk -F': *' '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^bm:/){print $2; exit}}' "$src" | sed 's/^"//;s/"$//')"
  cp2="$(awk -F': *' '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^cp:/){print $2; exit}}' "$src" | sed 's/^"//;s/"$//')"
  moe="$(awk -F': *' '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^moe:/){print $2; exit}}' "$src" | sed 's/^"//;s/"$//')"
  local roles=""
  [ -n "$spon" ] && roles="sponsor: $spon"
  [ -n "$bm" ] && roles="${roles:+$roles  |  }bm: $bm"
  [ -n "$cp2" ] && roles="${roles:+$roles  |  }cp: $cp2"
  [ -n "$moe" ] && roles="${roles:+$roles  |  }moe: $moe"
  if [ -n "$roles" ]; then printf '  Rôles   : %s\n' "$roles"; else echo "  Rôles   : (non identifiés)"; fi
  sp="$(awk -F': *' '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^sp_project:/){print $2; exit}}' "$src" | sed 's/^"//;s/"$//')"
  op="$(awk -F': *' '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^op_id:/){print $2; exit}}' "$src" | sed 's/^"//;s/"$//')"
  local tix=""
  [ -n "$sp" ] && tix="SP: $sp"
  [ -n "$op" ] && tix="${tix:+$tix  |  }OP: $op"
  if [ -n "$tix" ]; then printf '  Tickets : %s\n' "$tix"; else echo "  Tickets : (aucune connexion active)"; fi
  echo "  Avancement :"
  awk '{sub(/\r$/,"")} /^## 3\./{in3=1;next} in3 && /^## /{exit} in3 && /^[[:space:]]*\|/{print "    " $0}' "$src"
}

cmd_new() {
  local name="$1" rooto="$2" doc="$3" nowiz=0 n r rroot
  wizard_on || nowiz=1
  # Nom (requis) : question si manquant.
  if [ -z "$name" ]; then
    if [ "$nowiz" -eq 1 ]; then echo "Usage : kizuna new <nom> [racine] [-doc]"; return; fi
    echo ""
    echo "  Création d'un projet MINCE : la doc + la config de connexion + le lanceur (l'outillage reste dans le bundle)."
    ask_obligatoire "Nom du projet" || { echo "  Annulé : rien n'a été créé."; return; }
    name="$REPLY"
  fi
  while printf '%s' "$name" | grep -qE '[<>:"/\\|?*]'; do
    if [ "$nowiz" -eq 1 ]; then echo "Nom invalide : $name (caractères interdits : < > : / \ | ? *)"; return; fi
    echo "  Ce nom ne peut pas être un dossier (< > : / \ | ? * sont interdits)."
    ask_obligatoire "Nom du projet" || { echo "  Annulé : rien n'a été créé."; return; }
    name="$REPLY"
  done
  rroot="$rooto"
  if [ -z "$rroot" ]; then
    local roots=()
    while IFS= read -r r; do [ -n "$r" ] && roots+=("$r"); done < <(get_racines)
    if [ "$nowiz" -eq 1 ]; then
      if [ "${#roots[@]}" -eq 0 ]; then echo "Aucune racine définie : passe une racine (kizuna new <nom> <racine>) ou lance install."; return; fi
      rroot="${roots[0]}"
    elif [ "${#roots[@]}" -gt 0 ]; then
      ask_choix "Dans quelle racine créer '$name' ?" 1 "${roots[@]}" "autre chemin (à saisir)" || { echo "  Annulé : rien n'a été créé."; return; }
      n="$REPLY"
      if [ "$n" -eq 0 ]; then echo "  Annulé : rien n'a été créé."; return; fi
      if [ "$n" -eq "$((${#roots[@]}+1))" ]; then
        ask_dossier "Dossier parent du projet (chemin)"
        rroot="$REPLY"
        [ -z "$rroot" ] && { echo "  Annulé : rien n'a été créé."; return; }
      else
        rroot="${roots[$((n-1))]}"
      fi
    else
      echo "  Aucune racine n'est configurée : on peut en indiquer une maintenant (elle n'est pas enregistrée)."
      ask_dossier "Dossier parent du projet (chemin)"
      rroot="$REPLY"
      [ -z "$rroot" ] && { echo "  Annulé : rien n'a été créé."; return; }
    fi
  elif [ ! -d "$rroot" ]; then
    if [ "$nowiz" -eq 1 ]; then echo "Racine introuvable : $rroot"; return; fi
    ask_dossier "Dossier parent du projet (chemin)" "$rroot"
    rroot="$REPLY"
    [ -z "$rroot" ] && { echo "  Annulé : rien n'a été créé."; return; }
  fi
  local target="$rroot/$name"
  while [ -e "$target" ]; do
    if [ "$nowiz" -eq 1 ]; then echo "'$target' existe déjà → rien n'est créé ni écrasé."; return; fi
    ask_choix "'$target' existe déjà — que faire ?" 1 "choisir un autre nom" "ajouter l'assistant à ce dossier (add)" "annuler" || { echo "  Annulé : rien n'a été créé."; return; }
    n="$REPLY"
    case "$n" in
      1) ask_obligatoire "Autre nom" || { echo "  Annulé : rien n'a été créé."; return; }
         name="$REPLY"
         while printf '%s' "$name" | grep -qE '[<>:"/\\|?*]'; do
           echo "  Ce nom ne peut pas être un dossier (< > : / \ | ? * sont interdits)."
           ask_obligatoire "Autre nom" || { echo "  Annulé : rien n'a été créé."; return; }
           name="$REPLY"
         done
         target="$rroot/$name" ;;
      2) cmd_add "$target"; return ;;
      *) echo "  Annulé : rien n'a été créé."; return ;;
    esac
  done
  if [ "$doc" = "1" ]; then
    # Projet sans code (WP-0019) : SEUL le dossier kit est créé (fiche + squelette + phases), pas le kit.
    confirm_creation "$target" || { echo "  Annulé : rien n'a été créé."; return; }
    local date; date="$(date +%F)"
    mkdir -p "$target/$META/backlog" "$target/$META/logs" "$target/$META/report" "$target/$META/registry"
    local pd
    for pd in "$ROOT"/methode/PM2/fr/*; do
      [ -d "$pd" ] || continue
      case "$(basename "$pd")" in 0*) mkdir -p "$target/$META/$(basename "$pd")"; : > "$target/$META/$(basename "$pd")/.gitkeep";; esac
    done
    sed -e "s/{{NOM}}/$name/g" -e "s/{{DATE}}/$date/g" \
      "$ROOT/tools/templates/fiche-projet.md" > "$target/$META/fiche.md"
    : > "$target/$META/logs/.gitkeep"
    : > "$target/$META/report/.gitkeep"
    echo ""; echo "Projet documentaire créé (sans kit) : $target"
    echo "  $META/ à l'état (fiche + squelette + phases 01..05) — le repo ne contient que la couche kit."
    echo ""; echo "  Plus tard, si le kit complet est utile : kizuna add <nom>  (zéro écrasement, $META conservé)"
    echo "  Prochain pas :"
    echo "    avec l'agent : kizuna add <nom>  puis  cd $target  +  opencode  (test : il annonce la phase)"
    echo "    sans l'agent : ouvrir $META/fiche.md et travailler le markdown directement"
    return
  fi
  confirm_creation "$target" || { echo "  Annulé : rien n'a été créé."; return; }
  mkdir -p "$target"
  local skipfile; skipfile="$(mktemp)"
  local copied
  copied="$(deploy_kit "$target" "$name" "$skipfile")"
  local nsk; nsk="$(grep -c . "$skipfile" 2>/dev/null || true)"
  echo ""; echo "Projet créé : $target"
  echo "  $copied éléments copiés, ${nsk:-0} ignorés."
  while IFS= read -r s; do [ -n "$s" ] && echo "  - ignoré (pré-existant) : $s"; done < "$skipfile"
  rm -f "$skipfile"
  echo ""
  echo "  Le projet est MINCE : la doc (projet.md + $META/ : l'état, les phases 01..05, la config de connexion) + le lanceur + le bootstrap."
  echo "  L'outillage (protocole, templates, checklists, harness) vit dans le bundle (le repo assistant), pointé par $META/registry/connexions.md."
  echo ""
  echo "  Méthode PM2 : 4 phases (Lancement → Planification → Exécution → Clôture), chacune clôturée par un gate (checklist)."
  echo "  On attaque par la Lancement. Une phase peut être sautée, mais le statut le signalera ensuite — à faire par maîtrise ou curiosité."
  echo ""
  echo "  Prochain pas : aller dans le projet et lancer l'agent :"
  echo "    cd $target"
  echo "    opencode   (l'agent lit le protocole via opencode.json → annonce la phase + gate : C'EST LE TEST)"
  echo "  Puis tester :  /ap-statut-projet   (phase + gate + avancement)  -  et dire : « commence le projet »"
  echo "  Vérifier le bundle + le harness :  ./kizuna.sh sync   (depuis le projet)"
  echo "  Une remarque sur le kit ? Note-la :  kizuna remark '...'  (depuis le projet, remonte au projet assistant)"
  echo "  (ou, sans ouvrir opencode : kizuna commence ${name})"
}

# resolve_add_target <chemin|nom> -> chemin du dossier cible (vide = introuvable)
resolve_add_target() {
  local path="$1" r
  [ -z "$path" ] && return 0
  if [ -d "$path" ]; then (cd "$path" && pwd); return 0; fi
  while IFS= read -r r; do
    [ -n "$r" ] && [ -d "$r/$path" ] && { (cd "$r/$path" && pwd); return 0; }
  done < <(get_racines)
  return 0
}

cmd_add() {
  local path="$1" nowiz=0 n target
  wizard_on || nowiz=1
  # Un numéro = le n° d'un candidat du scan (N-040) : mêmes règles et même ordre que le scan.
  # Le n° est DETERMINISTE (re-scan dans l'ordre du scan) : il ne pose aucune question,
  # il fonctionne donc même en mode non interactif (script/CI).
  case "$path" in
    ''|*[!0-9]*) : ;;
    *)
      n="$path"
      echo ""
      echo "  Le n° $n vient du scan : je repère les candidats..."
      # Même ordre que le scan : par racine, par groupe (à compléter -> pourraient -> sans signal),
      # ordre alpha dans le groupe (find | sort, comme le scan).
      local cands2=()
      while IFS= read -r r; do
        [ -n "$r" ] && [ -d "$r" ] || continue
        local parts2="" pourrs2="" plain2=""
        while IFS= read -r d; do
          [ -z "$d" ] && continue
          local hP=0 hA=0 hM=0
          [ -f "$d/projet.md" ] && hP=1
          [ -f "$d/AGENT-projet.md" ] && hA=1
          local mn
          for mn in $META $(get_meta_names); do [ -d "$d/$mn" ] && { hM=1; break; }
          done
          if [ $hP -eq 1 ] && [ $hM -eq 1 ]; then continue
          elif [ $hP -eq 1 ] || [ $hA -eq 1 ] || [ $hM -eq 1 ]; then parts2="${parts2}${d}
"
          elif [ -n "$(get_signaux "$d")" ]; then pourrs2="${pourrs2}${d}
"
          else plain2="${plain2}${d}
"
          fi
        done < <(find "$r" -mindepth 1 -maxdepth 1 -type d ! -name '.*' 2>/dev/null | sort)
        local x
        while IFS= read -r x; do [ -n "$x" ] && cands2+=("$x"); done <<< "$parts2$pourrs2$plain2"
      done < <(get_racines)
      if [ "${#cands2[@]}" -lt "$n" ]; then
        echo "  Le n° $n n'existe pas (${#cands2[@]} candidat(s) repérés) - relancer :  kizuna scan"
        return
      fi
      path="${cands2[$((n-1))]}"
      echo "  -> $path"
      ;;
  esac
  if [ -z "$path" ]; then
    if [ "$nowiz" -eq 1 ]; then echo "Usage : kizuna add <dossier>"; return; fi
    # Les candidats : les dossiers des racines qui n'ont PAS encore l'assistant.
    local r d cands=() chemins=()
    while IFS= read -r r; do
      [ -n "$r" ] && [ -d "$r" ] || continue
      for d in "$r"/*/; do
        [ -d "$d" ] || continue
        d="${d%/}"
        is_projet "$d" && continue
        cands+=("$(basename "$d")  ->  $d"); chemins+=("$d")
      done
    done < <(get_racines)
    echo ""
    echo "  Ajout de l'assistant à un dossier existant (zéro écrasement)."
    local opts=() k=0
    while [ "$k" -lt "${#cands[@]}" ] && [ "$k" -lt 20 ]; do opts+=("${cands[$k]}"); k=$((k+1)); done
    local ncand=${#opts[@]}
    opts+=("saisir un chemin" "créer un projet NEUF (new)" "annuler")
    ask_choix "Quel dossier équiper ?" 1 "${opts[@]}" || { echo "  Annulé."; return; }
    n="$REPLY"
    if [ "$n" -eq 0 ] || [ "$n" -eq "${#opts[@]}" ]; then echo "  Annulé."; return; fi
    if [ "$n" -eq "$((${#opts[@]}-1))" ]; then
      ask_obligatoire "Nom du projet à créer" || { echo "  Annulé."; return; }
      cmd_new "$REPLY" "" 0
      return
    fi
    if [ "$n" -eq "$((ncand+1))" ]; then
      ask_obligatoire "Chemin du dossier" || { echo "  Annulé."; return; }
      path="$REPLY"
    else path="${chemins[$((n-1))]}"; fi
  fi
  target="$(resolve_add_target "$path")"
  while [ -z "$target" ]; do
    if [ "$nowiz" -eq 1 ]; then echo "Dossier introuvable : $path (cherche le dossier courant + les racines) — pour un projet NEUF : kizuna new <nom>"; return; fi
    echo "  Dossier introuvable : $path  (cherche le dossier courant + les racines)"
    ask_choix "Que faire ?" 1 "saisir un autre chemin" "créer ce dossier et l'équiper" "annuler" || { echo "  Annulé."; return; }
    n="$REPLY"
    case "$n" in
      0) echo "  Annulé."; return ;;
      1) ask_obligatoire "Chemin du dossier" || { echo "  Annulé."; return; }; path="$REPLY" ;;
      2) if ! mkdir -p "$path" 2>/dev/null; then
           ask_obligatoire "Chemin du dossier" || { echo "  Annulé."; return; }
           path="$REPLY"
         fi ;;
    esac
    target="$(resolve_add_target "$path")"
  done
  if [ ! -f "$target/projet.md" ] && [ ! -f "$target/AGENT-projet.md" ]; then
    echo "Aucun marqueur de kit dans '$target' : ajout du kit dans un dossier vierge (OK)."
  fi
  local skipfile; skipfile="$(mktemp)"
  local copied
  copied="$(deploy_kit "$target" "$(basename "$target")" "$skipfile")"
  local nsk; nsk="$(grep -c . "$skipfile" 2>/dev/null || true)"
  echo ""; echo "Assistant ajouté (mince) : $target"
  echo "  $copied éléments copiés, ${nsk:-0} ignorés."
  while IFS= read -r s; do [ -n "$s" ] && echo "  - ignoré (pré-existant) : $s"; done < "$skipfile"
  rm -f "$skipfile"
  echo ""
  echo "  Le projet est MINCE : la doc (projet.md + $META/ : l'état, les phases 01..05, la config de connexion) + le lanceur + le bootstrap."
  echo "  L'outillage (protocole, templates, checklists, harness) vit dans le bundle (le repo assistant), pointé par $META/registry/connexions.md."
  echo ""
  echo "  Méthode PM2 : 4 phases (Lancement → Planification → Exécution → Clôture), chacune clôturée par un gate (checklist)."
  echo "  On attaque par la Lancement. Une phase peut être sautée, mais le statut le signalera ensuite — à faire par maîtrise ou curiosité."
  echo ""
  echo "  Prochain pas : aller dans le projet et lancer l'agent :"
  echo "    cd $target"
  echo "    opencode   (l'agent lit le protocole via opencode.json → annonce la phase + gate : C'EST LE TEST)"
  echo "  Puis tester :  /ap-statut-projet   (phase + gate + avancement)  -  et dire : « commence le projet »"
  echo "  Vérifier le bundle + le harness :  ./kizuna.sh sync   (depuis le projet)"
  echo "  (ou, sans ouvrir opencode : kizuna commence $(basename "$target"))"
}

cmd_commence() {
  local name="$1" p="" nowiz=0 n
  wizard_on || nowiz=1
  if [ -z "$name" ]; then
    if [ "$nowiz" -eq 1 ]; then echo "Usage : kizuna commence <nom>"; return; fi
    if [ -z "$(projets_paths)" ]; then
      echo "  Aucun projet dans les racines : on peut en créer un tout de suite."
      ask_choix "Que faire ?" 1 "créer un projet NEUF (new)" "annuler" || { echo "  Annulé."; return; }
      [ "$REPLY" -ne 1 ] && { echo "  Annulé."; return; }
      ask_obligatoire "Nom du projet" || { echo "  Annulé."; return; }
      cmd_new "$REPLY" "" 0
      return
    fi
    ask_projet "Quel projet ouvrir avec l'agent ?"
    p="$REPLY"
    [ -z "$p" ] && { echo "  Annulé."; return; }
    name="$(basename "$p")"
  else
    p="$(find_project "$name")"
  fi
  while [ -z "$p" ]; do
    if [ "$nowiz" -eq 1 ]; then echo "Projet '$name' introuvable. Pour le créer : kizuna new ${name}"; return; fi
    echo "  Projet '$name' introuvable."
    ask_choix "Que faire ?" 1 "le créer maintenant (new)" "choisir un projet existant" "annuler" || { echo "  Annulé."; return; }
    case "$REPLY" in
      0|3) echo "  Annulé."; return ;;
      1) cmd_new "$name" "" 0; return ;;
      *) ask_projet "Quel projet ouvrir avec l'agent ?"
         p="$REPLY"
         [ -z "$p" ] && { echo "  Annulé."; return; }
         name="$(basename "$p")" ;;
    esac
  done
  if ! command -v opencode >/dev/null 2>&1; then
    if [ "$nowiz" -eq 1 ]; then echo "opencode absent. L'installer : npm install -g opencode-ai  (puis relancer)"; return; fi
    ask_choix "opencode n'est pas installé sur cette machine — que faire ?" 1 "afficher la commande d'installation" "afficher le chemin du projet" "annuler" || { echo "  Annulé."; return; }
    case "$REPLY" in
      1) echo "  npm install -g opencode-ai   (puis relancer : kizuna commence $name)" ;;
      2) echo "  Projet : $p" ;;
      *) echo "  Annulé." ;;
    esac
    return
  fi
  echo ""; echo "Handoff vers l'agent : démarrage de '$name' dans opencode."
  echo "  (l'agent lit AGENT-projet.md ou $META/fiche.md → annonce la phase → propose le prochain artefact)"
  ( cd "$p" && exec opencode )
}

# cmd_remark : journal des remarques au vol (WP-0021) — lancé DEPUIS le projet.
cmd_remark() {
  local msg="$1" nowiz=0 l lignes
  wizard_on || nowiz=1
  local p; p="$(pwd)"
  if ! is_projet "$p"; then
    if [ "$nowiz" -eq 1 ]; then
      echo "Tu n'es pas dans un projet (relancer depuis le dossier d'un projet — avec projet.md ou un dossier kit)."
      return
    fi
    ask_projet "Tu n'es pas dans un projet : noter la remarque dans quel projet ?"
    p="$REPLY"
    [ -z "$p" ] && { echo "  Annulé : rien n'a été noté."; return; }
  fi
  if [ -z "$msg" ]; then
    if [ "$nowiz" -eq 1 ]; then echo "Usage : kizuna remark <ta remarque>"; return; fi
    echo "  Ta remarque (une ligne vide pour terminer) :"
    lignes=""
    while :; do
      printf '  > ' >&2
      if ! IFS= read -r l; then break; fi
      [ -z "$l" ] && break
      lignes="${lignes:+$lignes }$l"
    done
    [ -z "$lignes" ] && { echo "  Annulé : rien n'a été noté."; return; }
    msg="$lignes"
  fi
  local dir="$p/$(meta_folder_for "$p")/registry"
  [ -z "$(meta_folder_for "$p")" ] && dir="$p/$META/registry"
  mkdir -p "$dir"
  local f="$dir/remarques.md"
  local date; date="$(date +%F)"
  local line="- [$date] $msg"
  if [ -f "$f" ]; then
    printf '%s\n' "$line" >> "$f"
  else
    {
      echo "# remarques.md — journal des remarques au vol"
      echo "> Notes pendant l'usage (kit ou projet) ; l'agent propose de remonter au projet assistant les entrées marquées [pour l'assistant]."
    } > "$f"
    printf '%s\n' "$line" >> "$f"
  fi
  echo "Notée : $f"
  echo "  Pour une amélioration du kit : ajouter [pour l'assistant] dans l'entrée."
}

# ── Menu CADRANT (WP-0128, beta-v1) : "kizuna menu" ─────────────
# Le menu ne propose pas une liste, il PINCE LE CADRE (tranché 22/12) :
#   dans un projet  -> le CADRAGE : l'annonce 1 ligne (Nom - phase - Méthode - Répertoire)
#                      + le gate + la PROCHAINE ACTION (le gate filtre) + les entrées
#                      fixes (mémoire, WP-0129) + les activités "côté" (1 skill = 1 activité)
#   hors projet     -> le portefeuille (projets des racines + état du gate) + les projets à pousser
# L'état COMPLET (à confirmer, rôles, WPs, git) = la surface "statut" (strict, sans proposition).
# Même règle que statut/scan : lecture déterministe, source unique dans le moteur.
#
# mémoire des habitudes (WP-0129) : les entrées FIXES (fixe: oui), 2 niveaux :
#   projet   : <projet>/<dossier-kit>/registry/memoire.md
#   instance : ~/.config/openkizuna/memoire.md  (hors git - pattern des capacités, N-023)
# Format : 1 bloc par habitude, la ligne "- <description>" + une ligne "fixe: oui|non" dessous.
memoire_fixes() {
  local p="$1" f desc="" fixed=0 line
  local cands=()
  for mn in $(get_meta_names); do cands+=("$p/$mn/registry/memoire.md|projet"); done
  cands+=("$HOME/.config/openkizuna/memoire.md|instance")
  for f in "${cands[@]}"; do
    local file="${f%|*}" niv="${f#*|}"
    [ -f "$file" ] || continue
    desc=""; fixed=0
    while IFS= read -r line || [ -n "$line" ]; do
      if printf '%s' "$line" | grep -qE '^[[:space:]]*-[^-]' && ! printf '%s' "$line" | grep -qE '^[[:space:]]*-[[:space:]]*(fixe|date|niveau)[[:space:]]*:'; then
        if [ "$fixed" = "1" ] && [ -n "$desc" ]; then
          printf '%s\n' "$desc|$niv"
        fi
        desc="$(printf '%s' "$line" | sed -E 's/^[[:space:]]*-[[:space:]]*//;s/[[:space:]]+$//')"
        fixed=0
      elif printf '%s' "$line" | grep -qE '^[[:space:]]*fixe[[:space:]]*:[[:space:]]*oui' && [ -n "$desc" ]; then
        fixed=1
      fi
    done < "$file"
    if [ "$fixed" = "1" ] && [ -n "$desc" ]; then
      printf '%s\n' "$desc|$niv"
    fi
  done
  return 0
}

cmd_memoire() {
  local p; p="$(pwd)"
  local n=0 line
  echo ""
  echo "=== Mémoire des habitudes   ($VERSION_MENU) ==="
  while IFS= read -r line; do
    [ -n "$line" ] || continue
    n=$((n+1))
    printf '  %s. %s   [%s]\n' "$n" "${line%|*}" "${line#*|}"
  done <<< "$(memoire_fixes "$p")"
  if [ "$n" = "0" ]; then
    echo "  (aucune habitude fixe pour l'instant - l'IA alimente la mémoire des demandes récurrentes ; la fixation est proposée, jamais décidée)"
  fi
  echo ""
  local f mn
  if is_projet "$p"; then
    for mn in $(get_meta_names); do
      f="$p/$mn/registry/memoire.md"
      [ -f "$f" ] && echo "  fichier : $f"
    done
  fi
  f="$HOME/.config/openkizuna/memoire.md"
  if [ -f "$f" ]; then echo "  fichier : $f"; fi
  return 0
}

# projet_etat <dossier> [lite] : écrit l'état au format clé=valeur (1 par ligne)
projet_etat() {
  local p="$1" lite="${2:-}"
  local src
  src="$(projet_source "$p")"
  if [ ! -f "$src" ]; then
    printf 'phase=\ngate=\nmethode=\ngatecell=\navancement=\nroles=\naconfirmer=0\nwps=0\nwps_hautes=\ndirty=-1\n'
    return
  fi
  local phase gate roles
  phase="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^phase:/){sub(/^phase:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$src")"
  gate="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^gate_suivant:/){sub(/^gate_suivant:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$src")"
  roles="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^(sponsor|bm|cp|moe):/){v=$0; sub(/^[a-z_]+:[ \t]*/,"",v); gsub(/^"|"$/,"",v); if (v!="") print}}' "$src" | paste -sd, -)"
  local curp="Lan"
  case "$phase" in Plan*) curp="Pla";; Ex*) curp="Ex";; Cl*) curp="Cl";; esac
  # La ligne de la phase courante dans la table d'avancement (section 3) : avancement + check du gate.
  local cur
  cur="$(awk -F'|' -v cp="$curp" '{sub(/\r$/,"")} /^## 3\./{in3=1;next} in3 && /^## /{exit} in3 {
      n=split($0, cc, "|");
      if (n < 6) next;
      name=cc[2]; gsub(/[*]/,"",name); gsub(/^ +| +$/,"",name);
      if (name=="Phase" || name ~ /^-+$/) next;
      if (index(name, cp) == 1) { printf "%s\t%s", cc[4], cc[5]; exit }
    }' "$src")"
  local methode
  methode="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^methode:/){sub(/^methode:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$src")"
  printf 'phase=%s\n' "$phase"
  printf 'gate=%s\n' "$gate"
  printf 'methode=%s\n' "$methode"
  printf 'gatecell=%s\n' "$(printf '%s' "$cur" | cut -f2)"
  printf 'avancement=%s\n' "$(printf '%s' "$cur" | cut -f1)"
  printf 'roles=%s\n' "$roles"
  if [ -n "$lite" ]; then
    printf 'aconfirmer=0\nwps=0\nwps_hautes=\ndirty=-1\n'
    return
  fi
  # [À confirmer] dans les artefacts de phase : les dossiers 0* de la racine (rétro-compat),
  # dans le dossier kit (WP-0112 : _openkizuna/01..05) ET (WP-0040) le kit lui-même
  # tient les siens sous methode/<M>/<lang>/0*.
  local n=0 f d mn
  for d in "$p"/0* "$p"/methode/*/*/0*; do
    [ -d "$d" ] || continue
    n=$((n + $(find "$d" -name '*.md' -not -path '*node_modules*' -type f -exec grep -ohE 'À confirmer|A confirmer' {} + 2>/dev/null | wc -l)))
  done
  for mn in $META $(get_meta_names); do
    [ -d "$p/$mn" ] || continue
    for d in "$p/$mn"/0*; do
      [ -d "$d" ] || continue
      n=$((n + $(find "$d" -name '*.md' -not -path '*node_modules*' -type f -exec grep -ohE 'À confirmer|A confirmer' {} + 2>/dev/null | wc -l)))
    done
  done
  printf 'aconfirmer=%s\n' "$n"
  # WPs ouverts (si le dossier est aussi un kit : <dossier-kit>/backlog - multi-noms WP-0112)
  local w=0 wh="" whn=0 wf ws wprio
  local bl=""
  for mn in $META $(get_meta_names); do
    [ -d "$p/$mn/backlog" ] && { bl="$p/$mn/backlog"; break; }
  done
  if [ -n "$bl" ]; then
    for wf in "$bl"/WP-*.md; do
      [ -f "$wf" ] || continue
      ws="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^statut:/){sub(/^statut:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$wf")"
      wprio="$(awk '{sub(/\r$/,"")} /^---$/{c++;next} c==1{if(/^priorite:/){sub(/^priorite:[ \t]*/,""); gsub(/^"|"$/,""); print; exit}}' "$wf")"
      case "$ws" in
        a-faire|en-cours)
          w=$((w+1))
          if [ "$wprio" = "haute" ] && [ "$whn" -lt 3 ]; then wh="${wh:+$wh, }$(basename "$wf" .md | sed 's/^WP-[0-9]*-//')"; whn=$((whn+1)); fi
          ;;
      esac
    done
  fi
  printf 'wps=%s\n' "$w"
  printf 'wps_hautes=%s\n' "$wh"
  # Repo git : fichiers modifiés
  local dirty=-1
  if [ -d "$p/.git" ]; then
    dirty="$(git -C "$p" status --porcelain 2>/dev/null | grep -c .)"
    [ -n "$dirty" ] || dirty=0
  fi
  printf 'dirty=%s\n' "$dirty"
}

cmd_menu() {
  local p; p="$(pwd)"
  local ok1="☑" ok2="✅" dash="—"
  if is_projet "$p"; then
    local phase="" gate="" methode="" gatecell="" avancement="" roles="" aconf=0 wps=0 whautes="" dirty=-1
    while IFS='=' read -r k v; do
      case "$k" in
        phase) phase="$v";;
        gate) gate="$v";;
        methode) methode="$v";;
        gatecell) gatecell="$v";;
        avancement) avancement="$v";;
        roles) roles="$v";;
        aconfirmer) aconf="$v";;
        wps) wps="$v";;
        wps_hautes) whautes="$v";;
        dirty) dirty="$v";;
      esac
    done <<< "$(projet_etat "$p")"
    local leaf; leaf="$(basename "$p")"
    local green=0
    case "$gatecell" in "$ok1"*|"$ok2"*) green=1;; esac
    local gate_lbl="${gate:-?}"
    echo ""
    # L'annonce 1 ligne (WP-0128) : Nom - phase - Méthode - Répertoire
    printf '%s  -  %s  -  %s  -  %s\n' "$leaf" "${phase:-?}" "${methode:-?}" "$p"
    printf '   (gate : %s)\n' "$gate_lbl"
    echo ""
    # Le cadre : on est bien sur la cible ? + la prochaine action du projet (le gate filtre)
    if [ "$green" -eq 0 ]; then
      printf '  Prochaine action : compléter le prochain artefact de la phase  ->  commence %s\n' "$leaf"
      printf '  Gate à valider : methode/PM2/fr/checklists/gate-%s.md (rien de la phase suivante tant qu’il n’est pas vert)\n' "$gate_lbl"
    else
      echo "  Gate VERT : proposer le passage à la phase suivante (gate_suivant -> phase + 1, à valider)."
    fi
    # Les entrées fixes (la mémoire des habitudes, WP-0129) - entre le cadre et les activités
    local nf=0 fixline
    while IFS= read -r fixline; do
      [ -n "$fixline" ] || continue
      if [ "$nf" = "0" ]; then echo ""; echo "  Entrées fixes (habitudes apprises) :"; fi
      nf=$((nf+1))
      printf '  %s. %s   [%s]\n' "$nf" "${fixline%|*}" "${fixline#*|}"
    done <<< "$(memoire_fixes "$p")"
    # Les activités "côté" (le cadre est souple : on peut en sortir) - 1 skill = 1 activité
    echo ""
    echo "  Côté (les activités) :"
    local na=0
    na=$((na+1)); printf '  %s. Compléter les documents recommandés  ->  commence %s   (l’entretien du template)\n' "$na" "$leaf"
    na=$((na+1)); echo "  $na. Ajouter des éléments de travail (objectifs, tâches)  ->  le plan de travail / le backlog"
    na=$((na+1)); echo "  $na. Configurer les préférences de l’auxiliaire  ->  configure"
    na=$((na+1)); echo "  $na. Faire un audit  ->  à venir   (à tracer)"
    na=$((na+1)); echo "  $na. Préparer une session avec des participants  ->  à venir   (WP-0080)"
    na=$((na+1)); echo "  $na. Choisir la bonne méthode / la bonne activité  ->  le skill de conseil (à venir)"
    echo ""
    echo "  (l’état strict : statut   -   la mémoire : memoire   -   toutes les commandes : ?)"
    echo "  ($VERSION_MENU)"
  else
    echo ""
    echo "=== Menu : portefeuille  (hors projet — au vu de l'état des racines) ==="
    local roots; roots="$(get_racines)"
    if [ -z "$(printf '%s' "$roots" | tr -d '[:space:]')" ]; then
      echo "  Aucune racine définie  ->  install.sh (définir les racines)."
    else
      local r d i nred=0 c2=0
      local names=() phases=() gates=() etats=()
      while IFS= read -r r; do
        [ -z "$r" ] && continue
        [ -d "$r" ] || continue
        while IFS= read -r d; do
          [ -z "$d" ] && continue
          is_projet "$d" || continue
          local et ph gt gc st
          et="$(projet_etat "$d" lite)"
          ph="$(printf '%s\n' "$et" | sed -n 's/^phase=//p')"
          gt="$(printf '%s\n' "$et" | sed -n 's/^gate=//p')"
          gc="$(printf '%s\n' "$et" | sed -n 's/^gatecell=//p')"
          st="?"
          case "$gc" in
            "$ok1"*|"$ok2"*) st="gate VERT";;
            "") : ;;
            "$dash"*|"-"*) st="sans gate";;
            *) st="gate ROUGE";;
          esac
          names+=("$(basename "$d")"); phases+=("$ph"); gates+=("$gt"); etats+=("$st")
        done < <(find "$r" -mindepth 1 -maxdepth 1 -type d 2>/dev/null)
      done <<< "$roots"
      if [ ${#names[@]} -eq 0 ]; then
        echo "  Aucun projet trouvé dans les racines  ->  scan (les espaces inconnus)."
      else
        printf '  %-28s %-14s %-8s %s\n' "nom" "phase" "gate" "état"
        for i in "${!names[@]}"; do
          printf '  %-28s %-14s %-8s %s\n' "${names[$i]}" "${phases[$i]}" "${gates[$i]}" "${etats[$i]}"
        done
        for i in "${!names[@]}"; do [ "${etats[$i]}" = "gate ROUGE" ] && nred=$((nred+1)); done
        if [ "$nred" -gt 0 ]; then
          echo ""
          printf '  À pousser (gate non vert) : %s projet(s) :\n' "$nred"
          for i in "${!names[@]}"; do
            if [ "${etats[$i]}" = "gate ROUGE" ] && [ "$c2" -lt 5 ]; then
              printf '    - %s   (%s / %s)\n' "${names[$i]}" "${phases[$i]}" "${gates[$i]}"
              c2=$((c2+1))
            fi
          done
        fi
      fi
    fi
    local n=0
    echo ""
    echo "  Actions à envisager :"
    n=$((n+1)); echo "  $n. Les espaces inconnus des racines  ->  scan"
    n=$((n+1)); echo "  $n. La liste des chantiers (nom + méthode + phase + gate)  ->  liste   (full : + le scan)"
    n=$((n+1)); echo "  $n. Le détail d'un projet  ->  statut <nom>"
    n=$((n+1)); echo "  $n. Travailler un projet avec l'agent  ->  commence <nom>   (ouvre opencode)"
    n=$((n+1)); echo "  $n. Créer un projet MINCE  ->  new <nom> [racine]   (-doc : sans code)"
    n=$((n+1)); echo "  $n. Ajouter l'assistant à un projet existant  ->  add <dossier>"
    echo ""
    echo "  ($VERSION_MENU   -   toutes les commandes : ?)"
  fi
}

# ── journal-watch (WP-0049) ───────────────────────────────────────────────────
# Watcher du journal des échanges : ouvre l'éditeur de note (config note_editor) à chaque
# création/modification du journal. Polling 2 s (mtime + size). Sans argument = démarrer
# (idempotent) ; -statut ; -stop ; -run = mode interne (process détaché).
cmd_journal_watch() {
  local sub="${1:-}"
  local j ed pf
  if [ "$sub" = "-run" ]; then
    j="${2:-}"; ed="${3:-}"; pf="${4:-}"
    if [ -z "$j" ] || [ -z "$ed" ] || [ -z "$pf" ]; then echo "usage (interne): journal-watch -run <journal> <editor> <pidfile> [token]"; return; fi
    # NB : sur ce build MSYS, $$ est un PID VIRTUEL (pas le PID Windows, vérifié
    # 18/11) — le lanceur (MINGW) remplace ce contenu par le VRAI PID (WMI).
    echo $$ > "$pf"
    local last=""
    [ -f "$j" ] && last="$(stat -c '%Y %s' "$j" 2>/dev/null || stat -f '%m %z' "$j" 2>/dev/null)"
    while true; do
      sleep 2
      local cur=""
      [ -f "$j" ] && cur="$(stat -c '%Y %s' "$j" 2>/dev/null || stat -f '%m %z' "$j" 2>/dev/null)"
      if [ -n "$cur" ] && [ "$cur" != "$last" ]; then
        # Lancement direct, détaché. Pas de `cmd /c start ""` : sur ce build MSYS,
        # l'argument titre vide de `start` TRONQUE la ligne de commande Windows
        # (tout ce qui suit le titre est perdu — le bat n'était pas exécuté ;
        # tests 18/11 : le lancement direct du .bat/.exe passe sans start).
        "$ed" "$j" >/dev/null 2>&1 &
        last="$cur"
      fi
      if [ -z "$cur" ]; then last=""; fi
    done
    return
  fi
  local flag editor
  flag="$(get_config_key journal_notepad)"
  editor="$(get_config_key note_editor)"
  # journal = du projet courant (ou de la racine du kit si hors projet)
  local p root
  p="$(pwd)"
  root="$p"
  is_projet "$p" || root="$ROOT"
  local rootmf; rootmf="$(meta_folder_for "$root")"
  [ -z "$rootmf" ] && rootmf="$META"
  j="$root/$rootmf/registry/journal-echanges.md"
  # pidfile déterministe : hash du chemin CANNONIQUE du journal (partagé entre PS et bash)
  local jw hash tmpdir
  jw="$(conf_path "$j")"
  hash="$(printf '%s' "$jw" | md5sum 2>/dev/null | cut -c1-12)"
  [ -z "$hash" ] && hash="default"
  case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*) tmpdir="$(cygpath -w "${TEMP:-/tmp}" 2>/dev/null | tr '\\' '/' | sed 's|/$||')" ;;
    *) tmpdir="${TMPDIR:-/tmp}" ;;
  esac
  pf="$tmpdir/assistant-jw-$hash.pid"
  case "$sub" in
    -statut)
      local pidv=""; [ -f "$pf" ] && pidv="$(tr -d '[:space:]' < "$pf" 2>/dev/null)"
      if [ -n "$pidv" ] && pid_alive "$pidv"; then echo "watcher du journal EN COURS (PID $pidv) : $j"
      elif [ -n "$pidv" ]; then echo "watcher du journal : PID $pidv mort (pidfile stale) - relancer journal-watch"
      else echo "watcher du journal : PAS en cours ($j)"; fi
      ;;
    -stop)
      local pidv=""; [ -f "$pf" ] && pidv="$(tr -d '[:space:]' < "$pf" 2>/dev/null)"
      if [ -n "$pidv" ] && pid_alive "$pidv"; then kill_pid "$pidv"; echo "watcher du journal ARRETE (PID $pidv)"
      elif [ -n "$pidv" ]; then echo "watcher du journal : deja mort (PID $pidv)"
      else echo "watcher du journal : rien a arreter"; fi
      rm -f "$pf"
      ;;
    *)
      case "$flag" in
        oui|yes|true|1) : ;;
        *) echo "journal_notepad n'est pas active dans la config machine (journal_notepad = $flag)"
           echo "  -> ajouter dans .openkizuna.config :  journal_notepad = oui"; return ;;
      esac
      if [ -z "$editor" ]; then echo "note_editor manquant dans la config machine (.openkizuna.config)"
        echo "  -> ajouter :  note_editor = <chemin de l'editeur de note>"; return; fi
      local pidv=""; [ -f "$pf" ] && pidv="$(tr -d '[:space:]' < "$pf" 2>/dev/null)"
      if [ -n "$pidv" ] && pid_alive "$pidv"; then echo "watcher du journal DEJA en cours (PID $pidv) : $j"; return; fi
      # </dev/null : sans stdin détaché, le watcher meurt quand la console qui
      # l'a lancé (ex. le shell-outil de l'IA) est détruite (vérifié 18/11).
      local token="" realpid="" wpid=""
      case "$(uname -s)" in
        MINGW*|MSYS*|CYGWIN*)
          # Ce build MSYS expose des PIDs VIRTUELS ($$ / $! ne sont PAS les PIDs
          # Windows — vérifié 18/11 : $$ = 1824 alors que le PID Windows = 43444).
          # Un token unique dans la ligne de commande permet de retrouver le VRAI
          # PID du fils via WMI (le pidfile doit contenir le PID Windows : il est
          # partagé avec le moteur PS).
          token="jw-$(date +%s)-$RANDOM"
          nohup bash "$ROOT/kizuna.sh" journal-watch -run "$j" "$editor" "$pf" "$token" </dev/null >/dev/null 2>&1 &
          wpid=$!
          disown 2>/dev/null || true
          local i
          for i in 1 2 3 4 5 6; do
            sleep 1
            realpid="$(powershell -NoProfile -Command "Get-CimInstance Win32_Process -Filter \"Name='bash.exe'\" | Where-Object { \$_.CommandLine -like \"*${token}*\" } | Select-Object -First 1 -ExpandProperty ProcessId" 2>/dev/null | tr -d '[:space:]')"
            [ -n "$realpid" ] && break
          done
          [ -n "$realpid" ] && echo "$realpid" > "$pf"
          ;;
        *)
          nohup bash "$ROOT/kizuna.sh" journal-watch -run "$j" "$editor" "$pf" </dev/null >/dev/null 2>&1 &
          wpid=$!
          disown 2>/dev/null || true
          sleep 0.5
          pid_alive "$wpid" && realpid="$wpid"
          ;;
      esac
      if [ -n "$realpid" ]; then
        echo "watcher du journal demarre (PID $realpid) : $j"
        echo "  -> l'editeur s'ouvrira a chaque creation/modification du journal (polling 2s)"
        echo "  -> arret : kizuna journal-watch -stop   -   statut : kizuna journal-watch -statut"
      else
        echo "ATTENTION : demarrage du watcher echoue - relancer journal-watch"
      fi
      ;;
  esac
}

# Menu sans arg / "?" (WP-0126) : CONTEXTUEL — même test que cmd_menu (WP-0039) :
# dans un projet (is_projet du CWD) = le menu PROJET (les actions projet seulement ;
# les commandes portefeuille n'ont pas de sens depuis un dossier projet) ; hors projet
# (racine du bundle, ~/bin, ...) = le menu COMPLET. Aucune commande n'est supprimée :
# scan/liste/new/add/install restent invocables explicitement depuis un projet.
show_menu() {
  if is_projet "$(pwd)"; then show_menu_projet; else show_menu_kit; fi
}

show_menu_projet() {
  local leaf; leaf="$(basename "$(pwd)")"
  cat <<EOF

================================================
 assistant - menu : $leaf  (projet - sans IA : rapide, gratuit)
  PM2 : Lancement → Planification → Exécution → Clôture  (1 gate = 1 checklist par phase)
================================================
  statut               le statut du projet courant (sans argument)
  sync [--force-harness]  vérifier le bundle (version) + le harness opencode (remplace update - WP-0025)
  bootstrap          (ré)installer le bundle sur cette machine : pointer / chercher / installer + harness
  modules            les modules déclarés dans modules.json (fetch + merge des skills) — WP-0113/0114/0115
  remark <texte>       journal des remarques au vol (remontée au projet assistant)
  commence <nom>       → L'AGENT : ouvre opencode dans le projet (conduite, mode B/C)
   menu                 le CADRAGE ($VERSION_MENU) : le projet cible + la prochaine action + les entrées fixes + les activités — WP-0128
   memoire            la mémoire des habitudes apprises (entrées fixes du menu, niveaux instance + projet) — WP-0129
   journal-watch [-statut|-stop]  watcher du journal des échanges : ouvre l'éditeur (note_editor) à chaque création/modification — WP-0049
  ?                  le menu COMPLET (aussi les commandes portefeuille, qui restent invocables explicitement)

  Les commandes portefeuille (scan / liste / new / add / install) vivent dans le BUNDLE (le corps du kit) : depuis la racine du bundle  $ROOT
  Une option manquante ? Elle est demandée (wizard) — jamais un refus.  (WP-0106)
  Mode non interactif : ASSISTANT_NO_WIZARD=1   |   Forcer les questions : ASSISTANT_WIZARD=oui

EOF
}

show_menu_kit() {
  cat <<'EOF'

================================================
 assistant - menu  (sans IA : rapide, gratuit)
================================================
  PM2 : Lancement → Planification → Exécution → Clôture  (1 gate = 1 checklist par phase)
  methode/ : les méthodes (PM2/fr — à venir : PfM2, PMFLEX, SAFe, Scrum, PRINCE2, Lean…)

  -- Gérer les projets (depuis le kit ou les racines) --
  scan                 les projets des racines : assistés (mince / copie complète) / pourraient / sans signal
  liste                les chantiers (nom + méthode + phase + gate)
  liste full           idem + le scan complet (les candidats à installer)
  statut <projet>      phase + gate + avancement d'un projet par son nom
  new <nom> [racine] [-doc]   créer un projet MINCE  (-doc = SEUL $META, sans outillage : projet sans code)
  add <dossier>        ajouter l'assistant (mince) à un projet existant (jamais d'écrasement)
  install.sh           (re)initialiser la config transversale (racines, connexions)

  -- Dans un projet (depuis le dossier du projet) --
  statut               le statut du projet courant (sans argument)
  sync [--force-harness]  vérifier le bundle (version) + le harness opencode (remplace update - WP-0025)
  bootstrap          (ré)installer le bundle sur cette machine : pointer / chercher / installer + harness
  modules            les modules déclarés dans modules.json (fetch + merge des skills) — WP-0113/0114/0115
  remark <texte>       journal des remarques au vol (remontée au projet assistant)
  commence <nom>       → L'AGENT : ouvre opencode dans le projet (conduite, mode B/C)
   menu                 le CADRAGE ($VERSION_MENU) : le projet cible + la prochaine action + les entrées fixes + les activités — WP-0128
   memoire            la mémoire des habitudes apprises (entrées fixes du menu, niveaux instance + projet) — WP-0129
   journal-watch [-statut|-stop]  watcher du journal des échanges : ouvre l'éditeur (note_editor) à chaque création/modification — WP-0049
  ? / (aucun arg)      ce menu (toutes les commandes)

  Dans un dossier projet, sans arg = le menu PROJET (les actions projet seulement) — WP-0126
  Une option manquante ? Elle est demandée (wizard) — jamais un refus.  (WP-0106)
  Mode non interactif : ASSISTANT_NO_WIZARD=1   |   Forcer les questions : ASSISTANT_WIZARD=oui

EOF
}

# Auto-liaison des modules declares (silencieuse : fetch seulement des modules
# manquants de la cache ; aucun affichage si tout est deja lie) - WP-0113.
if [ -f "$ROOT/modules.json" ]; then SILENT=1 cmd_modules; fi

# ── Dispatch ────────────────────────────────────────────────────────────────
if [ $# -eq 0 ]; then show_menu; exit 0; fi
c="${1#/}"; c="${c#-}"
case "$c" in
  scan) cmd_scan ;;
  statut) cmd_statut "${2:-}" ;;
  new)
    # arguments de new : <nom> [racine] [-doc] (l'ordre du flag importe peu)
    nname=""; nroot=""; ndoc=0
    shift
    for a in "$@"; do
      if [ "$a" = "-doc" ]; then ndoc=1; elif [ -z "$nname" ]; then nname="$a"; else nroot="$a"; fi
    done
    cmd_new "$nname" "$nroot" "$ndoc" ;;
  add) cmd_add "${2:-}" ;;
  liste) liste_projects "${2:-}" ;;
  sync) cmd_sync "${2:-}" ;;
  update) echo "update est devenu sync (WP-0025 : projet mince - plus de copie locale à resynchroniser)"; cmd_sync "${2:-}" ;;
  bootstrap) shift; cmd_bootstrap "$@" ;;
  modules) cmd_modules ;;
  remark)
    # Le texte = le reste des arguments joints (avant : seul le 1er mot etait lu).
    shift
    cmd_remark "$*" ;;
  commence) cmd_commence "${2:-}" ;;
  menu) cmd_menu ;;
  memoire) cmd_memoire ;;
  journal-watch) shift; cmd_journal_watch "$@" ;;
  \?) show_menu_kit ;;
  *)
    # WP-0106 : commande inconnue -> on demande l'acte, on ne râle pas.
    if wizard_on; then
      echo ""
      echo "  Je ne connais pas la commande '$c'. Dis-moi ce que tu veux faire :"
      ask_choix "Que veux-tu faire ?" 1 \
        "scan - les projets des racines" \
        "liste - les chantiers (nom + méthode + phase + gate)" \
        "statut - le détail d'un projet" \
        "new - créer un projet MINCE" \
        "add - ajouter l'assistant à un dossier existant" \
        "commence - ouvrir un projet avec l'agent" \
        "menu - le cadrage (projet cible + prochaine action + entrées fixes + activités)" \
        "memoire - la mémoire des habitudes (entrées fixes du menu)" \
        "annuler" || { echo "  Annulé."; exit 0; }
      case "$REPLY" in
        1) cmd_scan ;;
        2) liste_projects ;;
        3) cmd_statut "" ;;
        4) cmd_new "" "" 0 ;;
        5) cmd_add "" ;;
        6) cmd_commence "" ;;
        7) cmd_menu ;;
        8) cmd_memoire ;;
        *) echo "  Annulé." ;;
      esac
      exit 0
    fi
    echo "Commande inconnue : $c"; show_menu ;;
esac