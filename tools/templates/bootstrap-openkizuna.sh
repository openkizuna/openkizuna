#!/usr/bin/env bash
# bootstrap.sh - BOOTSTRAP v2 (WP-0025 / WP-0118, decisions 15/12 D4/D7/D8) - NATIF (sans IA, sans dépendance)
# OpenKizuna, votre auxiliaire de gestion de votre activité - le bootstrap est le script de
# survie d'un workspace mince : il tourne SANS le kit (bundle), il ne fait qu'établir le lien
# (pointer / chercher / installer) et mettre la couche IA EN PLACE (pas la lancer).
#
# Contrat de boucle (D7, 15/12) : clear -> état -> menu -> choix -> explication -> action
# -> résultat -> retour menu. Après CHAQUE action, l'écran est re-clairé et l'ÉTAT RE-
# AFFICHÉ (le nouvel état), 1 écran à la fois (pagination, jamais de long défilement).
# Pédagogie (D6) : chaque action s'ouvre sur son panneau d'explication avant la confirmation.
# Le harness est un SLOT (D4) : l'affichage est une seule ligne "harness : opencode (...)"
# (opencode = un harnais possible, pas le seul).
#
# L'emplacement du bundle est écrit dans <dossier-kit>/registry/connexions.local.md (machine,
# gitignoré). Jamais d'écrasement : seule la ligne assistant_local de la config machine
# (et les fichiers ABSENTS du harness) sont écrits.
set -u
proj="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# conf_path <p> : chemin au format lisible par les 2 moteurs (Windows : C:/... ; POSIX : tel quel).
# Sur Git Bash, les chemins sont en MSYS (/c/..., /tmp/...) ; on les normalise en C:/...
# pour que connexions.local.md / opencode.json soient lus par le lanceur PS, le lanceur
# bash et opencode sur la même machine.
conf_path() {
  case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*) cygpath -w "$1" 2>/dev/null | tr '\\' '/' ;;
    *) printf '%s' "$1" ;;
  esac
}

# --- Helpers ─────────────────────────────────────────────────────────────────
read_conf() { # read_conf <fichier> <clé> → valeur (ou vide)
  local f="$1" k="$2"
  [ -f "$f" ] || return 0
  sed -nE "s/^[[:space:]]*$k[[:space:]]*:[[:space:]]*//p" "$f" | head -n1 | sed 's/[[:space:]]*$//'
}

# Écrit/remplace la ligne "key: value" (zéro écrasement : les autres lignes intactes).
set_conf_line() { # set_conf_line <fichier> <clé> <valeur>
  local f="$1" k="$2" v="$3"
  if [ -f "$f" ] && grep -qE "^[[:space:]]*${k}[[:space:]]*:" "$f"; then
    local tmp; tmp="$(mktemp)"
    sed -E "s|^[[:space:]]*${k}[[:space:]]*:.*|${k}: ${v}|" "$f" > "$tmp" && cat "$tmp" > "$f"
    rm -f "$tmp"
  else
    [ -f "$f" ] || printf '# connexions.local.md - config machine (gitignorée, écrite par le bootstrap)\n' > "$f"
    printf '%s: %s\n' "$k" "$v" >> "$f"
  fi
}

# Clear défensif (certains terminals refusent le clear - bandeau sans clear en cas d'échec).
clear_screen() {
  clear 2>/dev/null || printf '\n'
}

# Annonce + confirmation (o/n). Retourne 0 si oui.
confirm() { # confirm <texte>
  echo ""
  echo "Action à effectuer :"
  printf '  %s\n' "$1"
  echo ""
  printf '  procéder ? (o/n) '
  local a
  IFS= read -r a || a=""
  case "$a" in
    o|O|oui|Oui|yes|YES|y|Y) return 0 ;;
    *) return 1 ;;
  esac
}

# --- État (détection, lecture seule) ─────────────────────────────────────────
# Multi-noms (WP-0112, 12/12) : le 1er registry existant gagne (_openkizuna / _meta / _projet).
mf=""
for mn in _openkizuna _meta _projet; do
  [ -f "$proj/$mn/registry/connexions.md" ] && { mf="$mn"; break; }
done
[ -z "$mf" ] && mf="_openkizuna"
shared="$proj/$mf/registry/connexions.md"
localf="$proj/$mf/registry/connexions.local.md"
mfcfg="$(read_conf "$shared" meta_folder)"
if [ -n "$mfcfg" ]; then
  shared="$proj/$mfcfg/registry/connexions.md"
  localf="$proj/$mfcfg/registry/connexions.local.md"
fi

# Relit l'état depuis le disque à chaque passe de la boucle (l'action pointer
# écrit assistant_local : sans re-lecture, l'état resterait ancien toute la session).
read_state() {
  git_url="$(read_conf "$shared" assistant_git)"
  ref="$(read_conf "$shared" assistant_ref)"
  [ -z "$ref" ] && ref="latest"
  local_path="$(read_conf "$localf" assistant_local)"
}
read_state

# Un bundle valide = un dossier avec kizuna.sh (ou .ps1) + le marqueur .openkizuna.version.
bundle_valid() { # bundle_valid <chemin>
  [ -n "${1:-}" ] && { [ -f "$1/kizuna.sh" ] || [ -f "$1/kizuna.win.ps1" ] || [ -f "$1/kizuna.ps1" ] || [ -f "$1/assistant.sh" ] || [ -f "$1/assistant.ps1" ]; } && { [ -f "$1/.openkizuna.version" ] || [ -f "$1/.assistant.version" ]; }
}

# Resout le moteur effectif (racine du bundle, ou versions/<ref> si assistant_ref != latest).
resolve_engine() { # resolve_engine → chemin du moteur (ou rien)
  bundle_valid "$local_path" || return 1
  local b="$local_path"
  if [ "$ref" != "latest" ] && [ -d "$b/versions" ]; then b="$b/versions/$ref"; fi
  bundle_valid "$b" || return 1
  printf '%s' "$b"
}

# L'état DÉTECTÉ (lecture seule) - D4 : le harness est UNE ligne (slot : opencode = une instance).
show_state() {
  echo ""
  echo "État détecté (lecture seule) :"
  echo "  - config partagée : $shared"
  if [ -n "$git_url" ]; then echo "      assistant_git : $git_url"; else echo "      assistant_git : (non défini)"; fi
  echo "      assistant_ref : $ref"
  if bundle_valid "$local_path"; then
    if [ -f "$local_path/.openkizuna.version" ]; then v="$(head -n1 "$local_path/.openkizuna.version" 2>/dev/null)"; else v="$(head -n1 "$local_path/.assistant.version" 2>/dev/null)"; fi
    echo "  - openkizuna    : présent (version ${v:-?})"
    echo "      assistant_local : $local_path"
  else
    echo "  - openkizuna    : NON détecté sur cette machine"
    if [ -n "$local_path" ]; then echo "      assistant_local : $local_path (invalide)"
    else echo "      assistant_local : (non défini)"; fi
  fi
  bin="présent"
  command -v opencode >/dev/null 2>&1 || bin="ABSENT"
  if [ -f "$proj/.opencode/agent/openkizuna-projet.md" ]; then dep="déployé dans le workspace"
  else dep="absent dans le workspace"; fi
  echo "  - harness       : opencode (binaire $bin) - $dep"
}

# --- Actions ─────────────────────────────────────────────────────────────────

# 1) POINTER - l'utilisateur donne l'emplacement du bundle (validation, écriture config machine).
act_pointer() {
  local ch="${1:-}"
  if [ -z "$ch" ]; then echo "Usage : bootstrap.sh pointer <chemin>"; return; fi
  if [ ! -d "$ch" ]; then echo "Chemin inexistant : $ch"; return; fi
  if ! bundle_valid "$ch"; then
    echo "Bundle openkizuna non détecté dans : $ch"
    echo "  (le dossier doit contenir kizuna.sh / kizuna.win.ps1 ou kizuna.ps1 + le marqueur .openkizuna.version)"
    return
  fi
  if confirm "Définir l'emplacement d'openkizuna (le bundle) : $ch
  (écrit dans $localf - config machine, gitignorée)"; then
    set_conf_line "$localf" "assistant_local" "$(conf_path "$ch")"
    echo "Fait : assistant_local -> $ch"
  fi
}

# 2) CHERCHER - recherche du marqueur .openkizuna.version dans les dossiers indiqués (pas de scan de disque entier).
act_chercher() {
  if [ $# -eq 0 ]; then echo "Usage : bootstrap.sh chercher <dossier...>"; return; fi
  local found=""
  local dir root m
  for dir in "$@"; do
    [ -z "$dir" ] && continue
    if [ ! -d "$dir" ]; then echo "(dossier inexistant : $dir)"; continue; fi
    while IFS= read -r m; do
      root="$(dirname "$m")"
      if bundle_valid "$root"; then
        case "$found" in
          *"$root"*) ;;
          *) found="${found}${root}
" ;;
        esac
      fi
    done < <(find "$dir" -mindepth 1 -maxdepth 3 \( -name ".openkizuna.version" -o -name ".assistant.version" \) -type f 2>/dev/null)
  done
  if [ -z "$found" ]; then
    echo "Rien trouvé (aucun marqueur .openkizuna.version dans les dossiers indiqués)."
    return
  fi
  local n; n="$(printf '%s' "$found" | grep -c .)"
  if [ "$n" -eq 1 ]; then
    act_pointer "$(printf '%s' "$found" | head -n1)"
    return
  fi
  echo ""; echo "Candidats ($n) :"
  local i=1
  while IFS= read -r root; do
    [ -z "$root" ] && continue
    printf '  %d) %s\n' "$i" "$root"
    i=$((i+1))
  done <<< "$found"
  printf '  Emplacement à définir (numéro) : '
  local c
  IFS= read -r c || c=""
  if [[ "$c" =~ ^[0-9]+$ ]] && [ "$c" -ge 1 ] && [ "$c" -le "$n" ]; then
    act_pointer "$(printf '%s' "$found" | sed -n "${c}p")"
  else
    echo "Annulé."
  fi
}

# 3) INSTALLER - git clone du repo openkizuna (assistant_git de la config partagée), puis le définit.
act_installer() {
  local d="${1:-}"
  if [ -z "$git_url" ]; then
    echo "Pas de assistant_git dans la config partagée : $shared"
    echo "  -> utiliser pointer (si le bundle est déjà sur cette machine) ou chercher (pour le trouver sur disque)."
    return
  fi
  if ! command -v git >/dev/null 2>&1; then
    echo "git est requis pour installer le bundle (l'installer, ou utiliser pointer / chercher)."
    return
  fi
  if [ -z "$d" ]; then
    local parent repo
    parent="$(dirname "$proj")"
    repo="$(basename "${git_url%.git}")"
    d="$parent/$repo"
  fi
  local mode="clone"
  [ -d "$d/.git" ] && mode="mise à jour (git pull du clone existant)"
  if confirm "Installer le bundle openkizuna : git $mode
  depuis : $git_url
  vers   : $d
  puis le définir comme emplacement du bundle (assistant_local)"; then
    local rc=0
    if [ -d "$d/.git" ]; then git -C "$d" pull || rc=$?
    else git clone "$git_url" "$d" || rc=$?; fi
    if [ $rc -ne 0 ]; then echo "git a échoué - rien n'a été modifié dans la config."; return; fi
    if bundle_valid "$d"; then
      set_conf_line "$localf" "assistant_local" "$(conf_path "$d")"
      echo "Fait : bundle installé -> $d"
    else
      echo "Le dossier $d ne ressemble pas à un bundle openkizuna (kizuna.sh + .openkizuna.version manquants)."
    fi
  fi
}

# Déploie le harness opencode du workspace depuis le bundle (zéro écrasement).
# Un chemin ajouté par ligne (relatif au workspace).
deploy_harness() { # deploy_harness <bundle>
  local bundle="$1"
  local sub f rel dst mdir
  for sub in agent command; do
    [ -d "$bundle/.opencode/$sub" ] || continue
    while IFS= read -r f; do
      [ -z "$f" ] && continue
      rel="${f#"$bundle"/.opencode/}"
      dst="$proj/.opencode/$rel"
      if [ ! -e "$dst" ]; then
        mdir="$(dirname "$dst")"
        mkdir -p "$mdir"
        cp "$f" "$dst"
        printf '.opencode/%s\n' "$rel"
      fi
    done < <(find "$bundle/.opencode/$sub" -type f 2>/dev/null)
  done
  local oc="$proj/opencode.json"
  if [ ! -f "$oc" ]; then
    printf '{\n  "$schema": "https://opencode.ai/config.json",\n  "default_agent": "openkizuna-projet",\n  "instructions": ["%s/AGENT-projet.md", "projet.md"],\n  "skills": ["%s/.opencode/skills"]\n}\n' "$(conf_path "$bundle")" "$(conf_path "$bundle")" > "$oc"
    printf 'opencode.json\n'
  fi
  local gi="$proj/.gitignore"
  if [ ! -f "$gi" ]; then
    if [ -f "$bundle/tools/templates/gitignore-projet.md" ]; then
      cp "$bundle/tools/templates/gitignore-projet.md" "$gi"
      printf '.gitignore\n'
    fi
  else
    local added=""
    grep -qF '.opencode/' "$gi" || added="${added}.opencode/
"
    grep -qF "$mf/registry/connexions.local.md" "$gi" || added="${added}${mf}/registry/connexions.local.md
"
    if [ -n "$added" ]; then
      printf '%s' "$added" >> "$gi"
      printf '.gitignore (append)\n'
    fi
  fi
  return 0
}

# 4) HARNESS (opencode) - D4 : le slot de la couche IA. Le bootstrap la MET EN PLACE,
# il ne la LANCE PAS (après : "opencode" dans le workspace).
act_harness() {
  echo ""
  echo "--- harness : opencode (la couche IA) ---"
  # a) le binaire
  if ! command -v opencode >/dev/null 2>&1; then
    echo "  opencode (binaire) : ABSENT."
    if command -v npm >/dev/null 2>&1; then
      if confirm "Installer opencode : npm install -g opencode-ai"; then
        npm install -g opencode-ai
        if command -v opencode >/dev/null 2>&1; then echo "  opencode installé."
        else echo "  opencode toujours absent (PATH ?) - ré-exécuter cette étape après redémarrage du terminal."; fi
      fi
    else
      echo "  npm non détecté non plus : installer opencode manuellement (https://opencode.ai), puis ré-exécuter cette étape."
    fi
  else
    echo "  opencode (binaire) : présent."
  fi
  # b) le bundle doit être en place
  local engine
  engine="$(resolve_engine || true)"
  if [ -z "$engine" ]; then
    echo "  Le bundle n'est pas encore en place : pointer / chercher / installer d'abord (actions 1-3)."
    return
  fi
  # c) le harness
  if [ -f "$proj/.opencode/agent/openkizuna-projet.md" ] && [ -f "$proj/opencode.json" ]; then
    echo "  Harness : déjà déployé (.opencode/ + opencode.json) - rien à ajouter."
    return
  fi
  echo "  À déposer (zéro écrasement) :"
  [ -f "$proj/.opencode/agent/openkizuna-projet.md" ] || echo "    + .opencode/agent/ + .opencode/command/  (copies du bundle)"
  [ -f "$proj/opencode.json" ] || echo "    + opencode.json  (instructions -> AGENT-projet.md du bundle + projet.md)"
  echo "    + .gitignore  (lignes machine, en append)"
  if confirm "Déployer le harness opencode dans le workspace"; then
    local out
    out="$(deploy_harness "$engine")"
    if [ -n "$out" ]; then
      while IFS= read -r a; do [ -n "$a" ] && printf '    + %s\n' "$a"; done <<< "$out"
    fi
    echo "  Harness déployé - la couche IA est EN PLACE (démarrer ensuite : opencode dans le workspace)."
  fi
}

# --- Les panneaux d'explication (D6 : pédagogie avant l'action) ──────────────
explain_pointer() {
  echo "  1) pointer : indiquez l'emplacement du bundle openkizuna sur CETTE machine."
  echo "     L'emplacement est écrit dans la config machine (gitignorée) du workspace."
}
explain_chercher() {
  echo "  2) chercher : je cherche le marqueur .openkizuna.version dans les dossiers"
  echo "     que vous indiquez (pas de scan de disque entier) et vous propose les candidats."
}
explain_installer() {
  echo "  3) installer : git clone du repo déclaré dans la config partagée (assistant_git)"
  echo "     à côté du workspace, puis définition de l'emplacement."
}
explain_harness() {
  echo "  4) harness : met la couche IA (opencode) EN PLACE - binaire + .opencode/ + opencode.json."
  echo "     Le bootstrap ne LA LANCE PAS : après, démarrer 'opencode' dans le workspace."
  echo "     (opencode est un harnais possible, déclaré dans la config - le slot est 'harness'.)"
}

# --- L'écran (D7 : 1 écran = en-tête + état + actions) ───────────────────────
show_screen() {
  echo ""
  echo "================================================"
  echo " OpenKizuna, votre auxiliaire de gestion de votre activité"
  echo " bootstrap - établit le lien avec le bundle (sans IA)"
  echo "================================================"
  echo " Si le bundle est déjà sur cette machine : pointer (1) ou chercher (2)."
  echo " Sinon : installer (3) - git clone de la config partagée."
  show_state
  echo ""
  echo " Actions :"
  echo "   1) pointer   - indiquer l'emplacement du bundle openkizuna"
  echo "   2) chercher  - chercher le bundle sur le disque (dossiers à indiquer)"
  echo "   3) installer - installer le bundle (git clone)"
  echo "   4) harness   - le slot de la couche IA (opencode) : la mettre en place"
  echo "   0) quitter   - quitter (rien n'est modifié)"
}

# --- Boucle (D7 : clear -> état -> menu -> choix -> explication -> action
#     -> résultat -> retour ; après chaque action, l'état est RE-affiché) ──────
run_menu() {
  local ch p s ds
  while true; do
    read_state       # l'état est relû depuis le disque à chaque écran (pointer a écrit assistant_local)
    clear_screen
    show_screen
    printf '  Votre choix (0-4) : '
    IFS= read -r ch || ch="0"
    case "$ch" in
      1)
        explain_pointer
        printf "  Emplacement du bundle openkizuna ? "
        IFS= read -r p || p=""
        [ -n "$p" ] && act_pointer "$p"
        ;;
      2)
        explain_chercher
        printf '  Dossiers à chercher ? (séparés par espaces) '
        IFS= read -r s || s=""
        # shellcheck disable=SC2086
        [ -n "$s" ] && act_chercher $s
        ;;
      3)
        explain_installer
        act_installer ""
        ;;
      4)
        explain_harness
        act_harness
        ;;
      0)
        echo "Au revoir."
        break
        ;;
      *)
        echo "  Choix inconnu : $ch (attendu : 0-4)"
        ;;
    esac
    # retour menu : pause, puis l'écran est re-clairé et l'ÉTAT RE-AFFICHÉ (nouvel état).
    if [ "$ch" != "0" ]; then
      echo ""
      printf '  (revenir au menu : appuyer sur entrée) '
      IFS= read -r _ || break
    fi
  done
}

# --- Dispatch ────────────────────────────────────────────────────────────────
c="${1:-}"
case "$c" in
  "") run_menu ;;
  pointer) act_pointer "${2:-}" ;;
  chercher) shift; act_chercher "$@" ;;
  installer)
    shift
    d=""
    while [ $# -gt 0 ]; do
      case "$1" in
        -dossier) d="${2:-}"; shift 2 ;;
        *) d="$1"; shift ;;
      esac
    done
    act_installer "$d" ;;
  harness|opencode) act_harness ;;   # "opencode" = alias de compat (pattern 11/12)
  menu) run_menu ;;
  "\?") run_menu ;;
  *) echo "Action inconnue : $c (actions : pointer / chercher / installer / harness / menu)"; run_menu ;;
esac
