#!/usr/bin/env bash
# configure.sh — L'installeur/configurateur de l'openkizuna (WP-0101, tranchage 10/12)
# Parité de configure.win.ps1 : un MENU (affichage type wizard). Chaque panneau s'ouvre
# sur un texte « pourquoi » (docs/portail/*.md) puis DÉLÈGUE à l'outil existant —
# le portail ne réimplémente rien, il oriente.
#
# Principe 10/12 : les options de ligne de commande sont des PRÉ-RÉPONSES au menu,
# pas un mode parallèle. -Option 2 ouvre directement le panneau 2 ; -Projet / -Nom /
# -Dossier / -Doc pré-répondent la question du panneau. Le menu reste la seule interface.
#
# Sans dépendance externe : bash natif (macOS / Linux / Git-Bash).
# Windows : .\configure.win.ps1 (logique identique, ASCII pur pour PS 5.1).
#
# Usage :
#   ./configure.sh                     le menu
#   ./configure.sh -Option 2           directement le panneau 2 (portefeuille)
#   ./configure.sh -Projet <nom>       panneau 7 (un chantier en particulier)
#   ./configure.sh -Nom <nom>          panneau 8 (créer un chantier)
#   ./configure.sh -Dossier <chemin>   panneau 9 (activer un dossier)
#   ./configure.sh -Doc <nom>          panneau 10 (ouvrir une doc)
#   ./configure.sh -Portefeuille       alias de -Option 2 (comme -Installation, -Chantiers, -Participer)

# Signpost cross-OS (P2' 16/12, WP-0123) : ce .sh exécuté sous Windows (Git Bash /
# MSYS2 / Cygwin) -> renvoi vers l'entry-point Windows, sans erreur. WSL passe (uname = Linux).
case "$(uname -s 2>/dev/null)" in
  MINGW*|MSYS*|CYGWIN*)
    echo "Windows détecté : utilisez l'entry-point Windows — $(basename "$0" .sh).win.ps1"
    exit 1 ;;
esac

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ASSISTANT="$ROOT/kizuna.sh"
INSTALL="$ROOT/install.sh"
PORTAIL="$ROOT/docs/portail"

OPTION=0
PROJET=""
NOM=""
DOSSIER=""
DOC=""

while [ $# -gt 0 ]; do
  case "$1" in
    -Option)      OPTION="${2:-0}"; shift 2 ;;
    -Option=*)    OPTION="${1#-Option=}"; shift ;;
    -Projet)      PROJET="${2:-}"; shift 2 ;;
    -Projet=*)    PROJET="${1#-Projet=}"; shift ;;
    -Nom)         NOM="${2:-}"; shift 2 ;;
    -Nom=*)       NOM="${1#-Nom=}"; shift ;;
    -Dossier)     DOSSIER="${2:-}"; shift 2 ;;
    -Dossier=*)   DOSSIER="${1#-Dossier=}"; shift ;;
    -Doc)         DOC="${2:-}"; shift 2 ;;
    -Doc=*)       DOC="${1#-Doc=}"; shift ;;
    -Installation)  OPTION=1; shift ;;
    -Portefeuille)  OPTION=2; shift ;;
    -Chantiers)     OPTION=7; shift ;;
    -Participer)    OPTION=11; shift ;;
    *) shift ;;
  esac
done

# ── Config machine (lecture seule) ─────────────────────────────────────────────
# Même format que install.sh / kizuna.sh : le 1er fichier trouvé fait foi.
CONFIG=""
for cn in .openkizuna.config openkizuna.config openkizuna.config.md .assistant.config assistant.config assistant.config.md; do
  [ -f "$ROOT/$cn" ] && { CONFIG="$ROOT/$cn"; break; }
done

cfg_get() { # cfg_get <clé> → la première valeur de la clé dans la config (trimmée)
  [ -n "$CONFIG" ] || { printf ''; return; }
  grep -m1 "^[[:space:]]*$1[[:space:]]*=" "$CONFIG" 2>/dev/null | sed -E "s/^[[:space:]]*$1[[:space:]]*=[[:space:]]*//" | sed -E 's/[[:space:]]+$//'
}

meta_folder() {
  local v
  v="$(cfg_get meta_folder)"
  [ -n "$v" ] && printf '%s' "$v" || printf '_openkizuna'
}

# Les noms du dossier kit reconnus par lecture (WP-0112, 12/12 — compat zéro-breaking).
meta_names() {
  local cur n out=""
  cur="$(meta_folder)"
  [ -n "$cur" ] && out="$cur"
  for n in _openkizuna _meta _projet; do
    case " $out " in
      *" $n "*) : ;;
      *) out="${out:+$out }$n" ;;
    esac
  done
  printf '%s' "$out"
}

# ── Wizard (famille WP-0106 : ne rale pas, demande) ────────────────────────────
# Aucune question quand personne ne peut répondre (stdin redirigé / CI) :
# on garde alors le message d'usage, non bloquant.
#   CONFIGURE_NO_WIZARD=1   → jamais de question (mode déterministe)
#   CONFIGURE_WIZARD=oui    → toujours (tests, démo, stdin redirigé)
test_wizard() {
  case "${CONFIGURE_NO_WIZARD:-}" in 1|oui|yes|true|on) return 1 ;; esac
  case "${CONFIGURE_WIZARD:-}" in 1|oui|yes|true|on) return 0 ;; esac
  [ -t 0 ]
}

ask() { # ask "<question>" [défaut] → stdout ; vide si entrée fermée
  # Deux voies : tty (interactif, prompt) ou stdin (pipe / test) : la réponse vient
  # de l'ENTRÉE STANDARD — CONFIGURE_WIZARD=oui force le wizard (tests, CI, démo).
  local q="$1" d="${2:-}" ans=""
  if [ -t 0 ]; then
    if [ -n "$d" ]; then read -r -p "$q [$d]: " ans || { printf ''; return; }
    else read -r -p "$q: " ans || { printf ''; return; }; fi
  else
    IFS= read -r ans || { printf ''; return; }
  fi
  ans="$(printf '%s' "$ans" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
  [ -n "$ans" ] && printf '%s' "$ans" || printf '%s' "$d"
}

yn() { # yn <défaut o|n> "<question>" → 0 (oui) / 1 (non) ; défaut appliqué si vide
  local d="$1" q="$2" ans=""
  if [ -t 0 ]; then
    read -r -p "$q (o/n) [$d]: " ans || ans="$d"
  else
    IFS= read -r ans || ans="$d"
  fi
  ans="${ans:-$d}"
  case "$ans" in [oOyY]*) return 0 ;; *) return 1 ;; esac
}

# ── Délégations ─────────────────────────────────────────────────────────────────
run_assistant() {
  echo ""
  echo "  → kizuna.sh $*"
  "$ASSISTANT" "$@"
}
run_install() {
  echo ""
  echo "  → install.sh (le wizard de configuration machine)"
  "$INSTALL"
}

show_pourquoi() { # show_pourquoi <n> <titre> — lit docs/portail/NN-pourquoi.md
  local n="$1" titre="$2" f l
  # Nouvelle page : clear à l'ouverture du panneau (12/12 — parité avec Page-H
  # de install.sh et Show-Pourquoi de configure.win.ps1 ; si stdout redirigé, pas de clear).
  [ -t 1 ] && clear
  echo ""
  echo "================================================"
  echo " $titre"
  echo "================================================"
  f="$(printf '%s/%02d-pourquoi.md' "$PORTAIL" "$n")"
  if [ -f "$f" ]; then
    while IFS= read -r l; do
      echo "  $l"
    done < "$f"
  fi
}

# Les chantiers / candidats viennent de la config machine (les racines) — même
# logique que `kizuna.sh scan` / `add` (les délégués font le travail réel).
read_racines() { # → les chemins des racines, 1 par ligne
  local line r
  [ -n "$CONFIG" ] || return 0
  line="$(cfg_get racines)"
  [ -z "$line" ] && return 0
  [ "$line" = "aucune" ] && return 0
  # Entrées "chemin (note)" séparées par " ; " → extraire le chemin (avant le " (" final).
  printf '%s\n' "$line" | sed 's/ ; /\n/g' | while IFS= read -r r; do
    r="$(printf '%s' "$r" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    [ -z "$r" ] && continue
    r="$(printf '%s' "$r" | sed -E 's/ \([^()]*\)$//')"
    [ -n "$r" ] && printf '%s\n' "$r"
  done
}

list_chantiers() { # <nom>|<chemin> par chantier assisté (projet.md ou <dossier-kit>/fiche.md)
  local mf r d nom
  while IFS= read -r r; do
    [ -d "$r" ] || continue
    for d in "$r"/*/; do
      [ -d "$d" ] || continue
      d="${d%/}"
      nom="$(basename "$d")"
      case "$nom" in .*) continue ;; esac
      if [ -f "$d/projet.md" ]; then
        printf '%s|%s\n' "$nom" "$d"
      else
        for mf in $(meta_names); do
          [ -f "$d/$mf/fiche.md" ] && { printf '%s|%s\n' "$nom" "$d"; break; }
        done
      fi
    done
  done < <(read_racines)
}

list_candidats() { # <nom>|<chemin> par sous-dossier de racine SANS marqueur
  local mf r d nom
  while IFS= read -r r; do
    [ -d "$r" ] || continue
    for d in "$r"/*/; do
      [ -d "$d" ] || continue
      d="${d%/}"
      nom="$(basename "$d")"
      case "$nom" in .*) continue ;; esac
      [ -f "$d/projet.md" ] && continue
      for mf in $(meta_names); do
        [ -f "$d/$mf/fiche.md" ] && continue 2
      done
      printf '%s|%s\n' "$nom" "$d"
    done
  done < <(read_racines)
}

# ── Les panneaux ────────────────────────────────────────────────────────────────
panel_installation() {
  show_pourquoi 1 "Gérer l'installation de l'openkizuna"
  if ! test_wizard; then
    echo "  (pas de saisie possible ici — relancer en mode interactif, ou CONFIGURE_WIZARD=oui)"
    return
  fi
  run_install
}

panel_portefeuille() {
  show_pourquoi 2 "Gérer le portefeuille (connaître les espaces de travail + y placer l'openkizuna)"
  if ! test_wizard; then
    echo "  (ce portefeuille utilise aussi l'openkizuna, par défaut sur PfM² : un espace de travail « portefeuille » distinct)"
    return
  fi
  local r s i n nom chemin
  while true; do
    echo ""
    echo "  1. Voir les espaces de travail des racines (kizuna.sh scan)"
    echo "  2. Placer l'openkizuna dans des espaces de travail (batch, zéro écrasement)"
    echo "  3. Revenir au menu"
    r="$(ask "Choix" "3")"
    case "$r" in
      3|0|"") return ;;
      1) run_assistant scan; continue ;;
      2)
        # Candidats = sous-dossiers des racines sans marqueur (même logique que `add`).
        local cands n
        cands="$(list_candidats)"
        if [ -z "$cands" ]; then
          echo "  Aucun candidat (tous les sous-dossiers des racines sont déjà assistés, ou aucune racine définie)."
          continue
        fi
        n="$(printf '%s\n' "$cands" | wc -l | tr -d ' ')"
        echo ""
        echo "  Espaces de travail sans openkizuna ($n) :"
        i=0
        while IFS='|' read -r nom chemin; do
          [ -z "$nom" ] && continue
          i=$((i+1))
          printf '    %2d. %s   [%s]\n' "$i" "$nom" "$chemin"
        done < <(printf '%s\n' "$cands")
        echo "  Sélection : tous / numéros séparés par espace / chemin collé / aucun"
        local sel ok tmp
        sel=""
        while true; do
          s="$(ask "Quels espaces de travail équiper ?" "aucun")"
          case "$s" in
            aucun|"") sel=""; break ;;
            tous) sel="$(printf '%s\n' "$cands" | cut -d'|' -f2)"; break ;;
          esac
          # Chemin collé seul
          case "$s" in
            [A-Za-z]:*|/*|~*)
              if [ -d "$s" ]; then sel="$(cd "$s" && pwd)"; else echo "   dossier introuvable : $s"; fi
              break
              ;;
          esac
          # Numéros
          ok=1; tmp=""
          for t in $s; do
            if printf '%s' "$t" | grep -qE '^[0-9]+$'; then
              chemin="$(printf '%s\n' "$cands" | sed -n "${t}p" | cut -d'|' -f2)"
              if [ -n "$chemin" ]; then tmp="$tmp$chemin"$'\n'
              else ok=0; echo "   '$t' hors liste (1..$n)"; fi
            else
              ok=0; echo "   '$t' : numéro, tous, chemin ou aucun"
            fi
          done
          [ "$ok" = 1 ] && [ -n "${tmp//[[:space:]]/}" ] && { sel="$(printf '%s' "$tmp" | sed '/^$/d')"; break; }
        done
        if [ -z "$(printf '%s' "$sel" | tr -d '[:space:]')" ]; then
          echo "  (rien à placer)"
          continue
        fi
        ncount="$(printf '%s\n' "$sel" | sed '/^$/d' | wc -l | tr -d ' ')"
        if ! yn o "Activer l'openkizuna dans $ncount espace(s) de travail ?"; then continue; fi
        local done=0 ko=0 p
        while IFS= read -r p; do
          [ -z "$p" ] && continue
          if "$ASSISTANT" add "$p"; then
            if [ -f "$p/projet.md" ]; then done=$((done+1)); else ko=$((ko+1)); fi
          else
            ko=$((ko+1))
          fi
        done < <(printf '%s\n' "$sel" | sed '/^$/d')
        echo ""
        echo "  Placement : $done placé(s) — $ko non placé(s)"
        continue
        ;;
    esac
  done
}

panel_plugins() {
  show_pourquoi 3 "Gérer les plugins (connecteurs)"
  echo ""
  if [ -d "$ROOT/tools" ]; then
    echo "  Connecteurs livrés dans le bundle (tools/) :"
    local d
    for d in "$ROOT/tools"/*/; do
      [ -d "$d" ] || continue
      echo "    - $(basename "$d")"
    done
  else
    echo "  (dossier tools/ absent dans ce bundle)"
  fi
  echo "  État de la config machine (ce qui est branché) :"
  local k v
  for k in openproject superproductivity github_issue gitlab_issue; do
    v="$(cfg_get "$k")"; [ -z "$v" ] && v="-"
    printf '    %-18s %s\n' "$k" "$v"
  done
  echo "  → la synchronisation se fait depuis un chantier :  kizuna.sh sync"
  echo "  → le contrat de connecteur (verify/plan/audit/sync) : WP-0077 (à venir)"
}

panel_skills() {
  show_pourquoi 4 "Gérer les skills"
  echo ""
  local d f n
  if [ -d "$ROOT/.opencode/skills" ]; then
    n=0
    for d in "$ROOT/.opencode/skills"/*/; do [ -d "$d" ] && n=$((n+1)); done
    echo "  Skills du bundle ($n) : .opencode/skills/"
    for d in "$ROOT/.opencode/skills"/*/; do
      [ -d "$d" ] || continue
      echo "    - $(basename "$d")"
    done
  else
    echo "  (dossier .opencode/skills absent dans ce bundle)"
  fi
  if [ -d "$ROOT/.opencode/commands" ]; then
    n=0
    for f in "$ROOT/.opencode/commands"/*; do [ -f "$f" ] && n=$((n+1)); done
    echo ""
    echo "  Slash-commands du bundle ($n) : .opencode/commands/"
  fi
  echo "  → les skills vivent dans le bundle et sont déployées dans un chantier par :  kizuna.sh sync"
}

panel_methodes() {
  show_pourquoi 5 "Gérer les méthodes"
  echo ""
  local d nom meth
  if [ -d "$ROOT/methode" ]; then
    echo "  Méthodes du bundle (methode/) :"
    for d in "$ROOT/methode"/*/; do
      [ -d "$d" ] || continue
      echo "    - $(basename "$d")"
    done
  else
    echo "  (dossier methode/ absent dans ce bundle)"
  fi
  echo ""
  echo "  Méthode active par chantier (frontmatter methode: de projet.md) :"
  local found=0 chemin
  while IFS='|' read -r nom chemin; do
    [ -z "$nom" ] && continue
    meth="$(grep -m1 '^methode:' "$chemin/projet.md" 2>/dev/null | sed 's/^methode:[[:space:]]*//')"
    [ -z "$meth" ] && meth="méthode non déclarée"
    printf '    %-28s %s\n' "$nom" "$meth"
    found=1
  done < <(list_chantiers)
  [ "$found" = 0 ] && echo "    (aucun chantier trouvé dans les racines)"
}

panel_pratiques() {
  show_pourquoi 6 "Gérer les pratiques"
  echo ""
  echo "  À VENIR — WP-0102 (boîte à outils BABOK) + dimension 5 de la décision 27/11."
  echo "  Une pratique = un outil d'action sans flux (RACI, SWOT, standup, …) —"
  echo "  pas une méthode (une méthode prescrit un flux). Les méthodes : panneau 5."
}

panel_chantier() {
  local nom="$1"
  show_pourquoi 7 "Un chantier en particulier"
  if [ -z "$nom" ]; then
    if ! test_wizard; then
      echo "  (usage : configure.sh -Projet <nom>   — les noms : kizuna.sh liste)"
      return
    fi
    nom="$(ask "Chantier (nom du dossier)" "")"
    [ -z "$nom" ] && return
  fi
  run_assistant statut "$nom"
  if test_wizard; then
    if yn n "L'ouvrir avec l'agent (kizuna.sh commence) ?"; then
      run_assistant commence "$nom"
    fi
  fi
}

panel_creer() {
  local nom="$1"
  show_pourquoi 8 "Créer un chantier (projet) neuf"
  if [ -z "$nom" ]; then
    if ! test_wizard; then
      echo "  (usage : configure.sh -Nom <nom>   — délégation : kizuna.sh new <nom>)"
      return
    fi
    nom="$(ask "Nom du chantier à créer" "")"
    [ -z "$nom" ] && return
  fi
  run_assistant new "$nom"
}

panel_activer() {
  local dossier="$1"
  show_pourquoi 9 "Activer l'openkizuna dans un dossier"
  if [ -z "$dossier" ]; then
    if ! test_wizard; then
      echo "  (usage : configure.sh -Dossier <chemin>   — délégation : kizuna.sh add <chemin>)"
      return
    fi
    dossier="$(ask "Dossier à activer (chemin)" "")"
    [ -z "$dossier" ] && return
    dossier="${dossier%\"}"; dossier="${dossier#\"}"
  fi
  run_assistant add "$dossier"
}

panel_doc() {
  local doc="$1"
  show_pourquoi 10 "Consulter la documentation"
  local d f i r
  d="$ROOT/docs"
  [ -d "$d" ] || { echo "  (dossier docs/ absent dans ce bundle)"; return; }
  echo ""
  echo "  Documentation (docs/) :"
  i=0
  local files=()
  for f in "$d"/*.md; do
    [ -f "$f" ] || continue
    files+=("$f")
    i=$((i+1))
    printf '    %2d. %s\n' "$i" "$(basename "$f")"
  done
  if ! test_wizard; then return; fi
  r="$(ask "Doc à ouvrir (numéro, nom, ou Entrée pour fermer)" "")"
  [ -z "$r" ] && return
  if printf '%s' "$r" | grep -qE '^[0-9]+$'; then
    if [ "$r" -ge 1 ] && [ "$r" -le ${#files[@]} ]; then f="${files[$((r-1))]}"
    else echo "  numéro hors liste (1..${#files[@]})"; return; fi
  else
    f="$d/$r"; [ -f "$f" ] || f="$d/$r.md"
    [ -f "$f" ] || { echo "  doc introuvable : $r"; return; }
  fi
  case "$f" in
    *.md)
      if command -v xdg-open >/dev/null 2>&1; then xdg-open "$f"
      elif command -v open >/dev/null 2>&1; then open "$f"
      else echo "  $f"; fi
      ;;
  esac
}

panel_participer() {
  show_pourquoi 11 "Participer au projet « openkizuna »"
  if ! test_wizard; then return; fi
  local r t repo url
  echo ""
  echo "  1. Noter une remarque au vol (kizuna.sh remark)"
  echo "  2. Voir les issues GitHub (gh / le repo)"
  echo "  3. Revenir au menu"
  r="$(ask "Choix" "3")"
  case "$r" in
    1)
      t="$(ask "Remarque (un texte court)" "")"
      [ -z "$t" ] && return
      run_assistant remark "$t"
      ;;
    2)
      repo="$(cfg_get github_repo)"
      if [ -n "$repo" ] && [ "$repo" != "?" ]; then
        url="https://github.com/$repo"
        echo "  → $url/issues"
        if command -v xdg-open >/dev/null 2>&1; then xdg-open "$url/issues" 2>/dev/null
        elif command -v open >/dev/null 2>&1; then open "$url/issues" 2>/dev/null
        fi
      else
        echo "  (repo github non déclaré dans la config machine — panneau 1)"
      fi
      ;;
  esac
}

# ── Le menu ─────────────────────────────────────────────────────────────────────
TITRES=(
  "Gérer l'installation de l'openkizuna"
  "Gérer le portefeuille (connaître les espaces de travail + y placer l'openkizuna)"
  "Gérer les plugins (connecteurs)"
  "Gérer les skills"
  "Gérer les méthodes"
  "Gérer les pratiques"
  "Un chantier en particulier"
  "Créer un chantier (projet) neuf"
  "Activer l'openkizuna dans un dossier"
  "Consulter la documentation"
  "Participer au projet « openkizuna »"
)

invoke_panel() {
  local n="$1"
  case "$n" in
    1) panel_installation ;;
    2) panel_portefeuille ;;
    3) panel_plugins ;;
    4) panel_skills ;;
    5) panel_methodes ;;
    6) panel_pratiques ;;
    7) panel_chantier "$PROJET" ;;
    8) panel_creer "$NOM" ;;
    9) panel_activer "$DOSSIER" ;;
    10) panel_doc "$DOC" ;;
    11) panel_participer ;;
  esac
}

show_menu() {
  local i
  echo ""
  echo "================================================"
  echo " CONFIGURE — installeur/configurateur de l'openkizuna"
  echo "================================================"
  echo " Le menu est l'interface : chaque panneau s'ouvre sur le « pourquoi »"
  echo " puis délègue à l'outil existant (le portail ne réimplémente rien)."
  echo " Bundle   : $ROOT"
  if [ -n "$CONFIG" ]; then echo " Config   : $CONFIG"
  else echo " Config   : (absente — panneau 1)"; fi
  echo ""
  for i in "${!TITRES[@]}"; do
    printf '  %2d. %s\n' "$((i+1))" "${TITRES[$i]}"
  done
  echo "   0. quitter"
}

wizard=0
test_wizard && wizard=1
direkt=0
if [ "$OPTION" -ge 1 ] && [ "$OPTION" -le 11 ]; then
  invoke_panel "$OPTION"
  direkt=1
elif [ -n "$PROJET" ]; then
  invoke_panel 7
  direkt=1
elif [ -n "$NOM" ]; then
  invoke_panel 8
  direkt=1
elif [ -n "$DOSSIER" ]; then
  invoke_panel 9
  direkt=1
elif [ -n "$DOC" ]; then
  invoke_panel 10
  direkt=1
fi
[ "$direkt" = 1 ] && [ "$wizard" = 0 ] && exit 0
if [ "$wizard" = 0 ]; then
  [ "$OPTION" = 0 ] && show_menu
  echo ""
  echo "  (mode non interactif : choisir un panneau avec -Option <n>, 1..11 — ou -Projet / -Nom / -Dossier / -Doc — ou relancer en interactif)"
  exit 0
fi
while true; do
  show_menu
  r=""
  read -r -p "  Choix (1..11, 0 = quitter) : " r || break
  case "$r" in
    0|q|"") break ;;
  esac
  if printf '%s' "$r" | grep -qE '^[0-9]+$'; then
    if [ "$r" -ge 1 ] && [ "$r" -le 11 ]; then invoke_panel "$r"; continue; fi
  fi
  echo "  (numéro entre 1 et 11, ou 0 pour quitter)"
done
