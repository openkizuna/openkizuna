#!/usr/bin/env bash
# install.sh — SETUP de l'espace de travail openkizuna
# Sans dépendance externe : bash natif (macOS / Linux / Git-Bash).
# Idempotent : relançable, re-écrit son bloc de config sans écraser le reste.
# Windows : lancer .\install.win.ps1 (logique identique).
#
# Principe racines (WP-0005) : pas de « vault » monolithe. Le kit s'appuie sur les
# RACINES de projets (1..N). Il ne demande JAMAIS de réorganiser des dossiers
# existants : il les liste, tu valides, et il n'ajoute que manifeste + _openkizuna/.

# Signpost cross-OS (P2' 16/12, WP-0123) : ce .sh exécuté sous Windows (Git Bash /
# MSYS2 / Cygwin) -> renvoi vers l'entry-point Windows, sans erreur. WSL passe (uname = Linux).
case "$(uname -s 2>/dev/null)" in
  MINGW*|MSYS*|CYGWIN*)
    echo "Windows détecté : utilisez l'entry-point Windows — $(basename "$0" .sh).win.ps1"
    exit 1 ;;
esac

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REG_DIR="$ROOT/_openkizuna/registry"
OLD_CONN="$REG_DIR/connexions.md"   # bloc wizard ANCIEN (migration WP-0017)
os="$(uname -s)"

# ── Config machine (WP-0017) ─────────────────────────────────────────────
# Fichier de config à la RACINE du kit (gitignored) — entièrement wizard-généré
# (régénéré à chaque relance, ne pas éditer à la main). 3 noms possibles,
# le code lit/écrit le 1er qui existe (défaut : .openkizuna.config) ;
# les 3 noms legacy 11/12 (assistant.config...) restent LUS (zéro breaking) mais JAMAIS écrits :
#   .openkizuna.config  (défaut, caché)  |  openkizuna.config  |  openkizuna.config.md
for c in .openkizuna.config openkizuna.config openkizuna.config.md .assistant.config assistant.config assistant.config.md; do
  [ -f "$ROOT/$c" ] && { CONFIG="$ROOT/$c"; break; }
done
[ -z "${CONFIG:-}" ] && CONFIG="$ROOT/.openkizuna.config"
ENV_FILE="$ROOT/.openkizuna-projet.env"   # secrets (gitignored) — par défaut

env_upsert() { # env_upsert <fichier-env> <VARIABLE> <valeur> — sans jamais afficher la valeur
  local file="$1" var="$2" val="$3"
  if [ ! -f "$file" ]; then
    printf '# openkizuna — secrets (généré par install — gitignored, ne JAMAIS commit)\n' > "$file"
  fi
  # Réécriture ligne à ligne (robuste : aucune valeur n'a de caractère « spécial » à échapper)
  local found=0 out="" line
  while IFS= read -r line || [ -n "$line" ]; do
    if printf '%s' "$line" | grep -qE "^[[:space:]]*${var}[[:space:]]*="; then
      out="${out}${var}=${val}"$'\n'; found=1
    else
      out="${out}${line}"$'\n'
    fi
  done < "$file"
  [ $found -eq 0 ] && out="${out}${var}=${val}"$'\n'
  printf '%s' "$out" > "$file"
}

# ── Migration WP-0017 : le bloc wizard de l'ancien registre (connexions.md) a déménagé ──
if [ -f "$OLD_CONN" ] && grep -q 'wizard:start' "$OLD_CONN"; then
  # 1) le token posé dans token_env (valeur longue, pas un nom de variable court) → migré dans le .env
  old_tok="$(sed -nE 's/.*token_env:[[:space:]]*([A-Za-z0-9_-]+).*/\1/p' "$OLD_CONN" | head -n1)"
  if [ -n "$old_tok" ] && printf '%s' "$old_tok" | grep -qE '^[A-Za-z0-9_-]{32,}$'; then
    env_upsert "$ENV_FILE" "OP_API_TOKEN" "$old_tok"
    echo " Migration : le token de l'ancien registre est déplacé dans .openkizuna-projet.env (variable OP_API_TOKEN)."
  fi
  # 2) le registre ne garde que le registre de projet (le bloc wizard → config à la racine,
  #    régénérée plus bas dans cette même installation à partir des réponses)
  printf '# _openkizuna/registry/connexions.md — registres des connexions DU PROJET (ids sp_project / op_id / MCP)\n# La config machine (racines, connexions transversales) vit dans %s à la racine du kit (WP-0017).\n' "$(basename "$CONFIG")" > "$OLD_CONN"
  echo " Migration : le bloc wizard de l'ancien registre est remplacé par la config à la racine du kit ($CONFIG)."
  echo "             Les réponses de ce setup le remplissent (les anciens choix sont ré-proposés)."
fi

have() { command -v "$1" >/dev/null 2>&1; }

ask() { # ask "<question>" [défaut]
  local q="$1" d="${2:-}" ans=""
  if [ -n "$d" ]; then read -r -p "$q [$d]: " ans; printf '%s\n' "${ans:-$d}"
  else read -r -p "$q: " ans; printf '%s\n' "$ans"; fi
}

yn() { # yn <défaut y|n> "<question>" [état courant] → renvoie 0 (oui) / 1 (non)
  # Script en français : affiche (o/n) et accepte "o" (oui) ET "y" (yes) ;
  # si rien n'est tapé, c'est le défaut (ici "non") qui s'applique.
  # $cur (optionnel, WP-0099) : l'état courant est affiché ET devient le défaut
  # (Entrée = garder) — la même règle que la présélection des racines (WP-0097).
  local d="$1" q="$2" cur="${3:-}" ans="" hint=""
  if [ -n "$cur" ]; then
    case "$cur" in [yYoO]*) d="y" ;; *) d="n" ;; esac
    hint=" [$cur]"
  fi
  read -r -p "$q$hint (o/n) : " ans
  ans="${ans%$'\r'}"   # pipe CRLF (test / CI) : on ne garde pas le \r
  ans="${ans:-$d}"
  case "$ans" in [yYoO]*) return 0 ;; *) return 1 ;; esac
}

# ── Pagination du wizard (10/12) : écran ≤ ~10 lignes, clear entre étapes ──
# Page-H : haut d'écran (titre + position). Clear si terminal ; sinon bandeau (pipe/log).
page_h() {
  if [ -t 1 ]; then clear 2>/dev/null || true; fi
  echo "================================================"
  echo " $1"
  echo "================================================"
}
# Step-Next : bas d'écran, comme les questions multi-étapes de l'agent.
# Entrée = continuer (les défauts déjà posés s'appliquent), A = tout revoir.
step_next() {
  local pos="$1" last="$2" t="" r=""
  [ -n "$last" ] && t=" (dernière étape : la config sera écrite)"
  IFS= read -r -p " [$pos]$t  Entrée = continuer, A = tout revoir" r || r=""
  r="$(printf '%s' "$r" | tr '[:lower:]' '[:upper:]' | tr -d '[:space:]')"
  [ "$r" = "A" ] && return 0
  return 1
}
# Set-Submit : confirmation finale de la config AVANT écriture (zéro écrasement sans GO).
# 0 = écriture autorisée (Entrée/O/Y), 1 = annulé.
set_submit() {
  echo " Récap de la config qui va être écrite dans :"
  echo "   $1   (le bloc wizard est régénéré ; le reste du fichier est conservé)"
  IFS= read -r -p " Valider ? (Entrée = oui) " r || r=""
  r="${r%$'\r'}"
  case "$r" in [nN]|[nN]on) return 1 ;; *) return 0 ;; esac
}

echo "================================================"
echo " SETUP — openkizuna"
echo "================================================"
echo " À relancer à tout moment : chaque valeur déjà posée est re-proposée"
echo " (Entrée = conserver). Ce n'est PAS une installation à faire une seule fois."
echo " OS       : $os"
echo " Kit      : $ROOT"
have git      && echo " git      : $(git --version)"
have node     && echo " node     : $(node --version)"
# stdin de la sonde détaché : `opencode --version` avale l'entrée standard quand elle n'est
# pas un terminal (constaté en test, WP-0097) -> sans ça, un install piloté par pipe/CI
# perd toutes ses réponses.
if have opencode; then echo " opencode : $(opencode --version 2>/dev/null </dev/null | head -1)"; else echo " opencode : NON détecté"; fi
echo

# ── 1/3 — Racines de projets (1..N dossiers) ──────────────────────────
# Reprise de la config existante (WP-0097) : relancer l'install ne perd rien.
existing_paths=(); existing_notes=()
cfg_genere_le=""
# Valeurs courantes des connexions (WP-0099) : le wizard relit la config AVANT d'écrire
# → les valeurs courantes sont affichées et proposées comme défauts (Entrée = conserver).
op_oui=0; op_url_cur=""; op_tokenenv_cur=""
sp_oui=0
gh_oui=0; gh_repo_cur=""
gl_oui=0; gl_url_cur=""
cfg_get() { # cfg_get <clé> → la première valeur de la clé dans la config (trimmée)
  grep -m1 "^[[:space:]]*$1[[:space:]]*=" "$CONFIG" 2>/dev/null | sed -E "s/^[[:space:]]*$1[[:space:]]*=[[:space:]]*//" | sed -E 's/[[:space:]]+$//'
}
if [ -f "$CONFIG" ]; then
  old_line="$(grep -m1 '^[[:space:]]*racines[[:space:]]*=' "$CONFIG" 2>/dev/null | sed -E 's/^[[:space:]]*racines[[:space:]]*=[[:space:]]*//')"
  cfg_genere_le="$(grep -m1 '^[[:space:]]*genere_le[[:space:]]*=' "$CONFIG" 2>/dev/null | sed -E 's/^[[:space:]]*genere_le[[:space:]]*=[[:space:]]*//')"
  # WP-0099 : les connexions que le wizard écrit lui-même (le reste du fichier n'est pas interprété)
  if [ "$(cfg_get openproject)" = "oui" ]; then op_oui=1; fi
  op_url_cur="$(cfg_get openproject_url)"
  op_tokenenv_cur="$(cfg_get openproject_token_env)"
  if [ "$(cfg_get superproductivity)" = "oui" ]; then sp_oui=1; fi
  if [ "$(cfg_get github_issue)" = "oui" ]; then gh_oui=1; fi
  gh_repo_cur="$(cfg_get github_repo)"
  if [ "$(cfg_get gitlab_issue)" = "oui" ]; then gl_oui=1; fi
  gl_url_cur="$(cfg_get gitlab_url)"
  if [ -n "$old_line" ] && [ "$old_line" != "aucune" ]; then
    while IFS= read -r part; do
      [ -z "$part" ] && continue
      p="$part"; note=""
      case "$part" in
        *" ("*")") p="${part%% (*}"; note="${part##* (}"; note="${note%)}" ;;
      esac
      p="$(printf '%s' "$p" | sed 's/[[:space:]]*$//')"
      [ -n "$p" ] && { existing_paths+=("$p"); existing_notes+=("$note"); }
    done < <(printf '%s\n' "$old_line" | tr ';' '\n' | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
  fi
  echo " Config    : $CONFIG"
  [ -n "$cfg_genere_le" ] && echo "             déjà configurée le $cfg_genere_le — les choix actuels sont repris à chaque étape."
  # La liste des racines retenues est affichée SOUS le 1/3 (10/12) ;
  # celle des connexions SOUS le 3/3 : chaque étape montre ce qui est déjà posé.
  # Connexions déjà configurées (WP-0099) : l'étape 3/3 les re-propose avec leur valeur courante.
  conn_cur=()
  if [ "$op_oui" = "1" ]; then
    if [ -n "$op_url_cur" ] && [ "$op_url_cur" != "https://<instance>" ]; then conn_cur+=("OpenProject ($op_url_cur)"); else conn_cur+=("OpenProject"); fi
  fi
  [ "$sp_oui" = "1" ] && conn_cur+=("SuperProductivity")
  if [ "$gh_oui" = "1" ]; then
    if [ -n "$gh_repo_cur" ] && [ "$gh_repo_cur" != "?" ]; then conn_cur+=("GitHub Issue ($gh_repo_cur)"); else conn_cur+=("GitHub Issue"); fi
  fi
  if [ "$gl_oui" = "1" ]; then
    if [ -n "$gl_url_cur" ]; then conn_cur+=("GitLab Issue ($gl_url_cur)"); else conn_cur+=("GitLab Issue"); fi
  fi
else
  echo " Config    : $CONFIG (nouvelle — première configuration)"
fi
echo

# Les racines déjà configurées ne figurent plus parmi les candidats (10/12) :
# elles sont affichées (et modifiables) dans le bloc « déjà retenu » du 1/3.
is_known() {
  local x="$1" k
  for k in "${existing_paths[@]}"; do [ "$k" = "$x" ] && return 0; done
  return 1
}
roots=("${existing_paths[@]}")
parent="$(dirname "$ROOT")"
cands=()
if [ -n "$parent" ]; then
  # Candidats 1..3 : le dossier du kit + 2 niveaux au-dessus.
  # Cas fréquent : le kit est cloné DANS le dossier de projets
  # → c'est le PARENT qu'il faut comme racine, pas les projets à côté.
  cands=(); notes=()
  up="$parent"; depth=0
  upnotes=("dossier du kit" "1 niveau au-dessus du kit" "2 niveaux au-dessus du kit")
  while [ $depth -le 2 ]; do
    is_known "$up" || { cands+=("$up"); notes+=("${upnotes[$depth]}"); }
    upn="$(dirname "$up")"
    [ -z "$upn" ] || [ "$upn" = "$up" ] && break
    up="$upn"; depth=$((depth+1))
  done
  # Candidats suivants : les dossiers à côté du kit (max 5, comme avant).
  sib=0
  while IFS= read -r d; do
    [ $sib -ge 5 ] && break
    is_known "$d" || { cands+=("$d"); notes+=(""); sib=$((sib+1)); }
  done < <(find "$parent" -mindepth 1 -maxdepth 1 -type d ! -name '.*' 2>/dev/null | sort)
fi
shown=${#cands[@]}
[ $shown -gt 8 ] && shown=8
page_h "SETUP — 1/3 : emplacement de tes espaces de travail (racines : 1 ou plusieurs dossiers)"
echo " Une racine = un dossier qui CONTIENT des projets (1 projet = 1 sous-dossier)."
echo " Ex. : « code/github » est une racine ; « code/github/mon-projet » est un projet dedans."
echo " Rien n'est déplacé : le kit s'en sert pour lister/créer des projets (scan, liste, new)."
# 1) les racines DÉJÀ configurées (elles ne figurent plus dans les candidats) :
#    chaque ligne peut être RETIRÉE, et « T » les retire toutes.
if [ ${#existing_paths[@]} -gt 0 ]; then
  echo " Déjà retenu (config existante — à retirer si c'est plus d'actualité) :"
  i=0
  for e in "${existing_paths[@]}"; do
    i=$((i+1))
    printf '   D%d) %s   [retirer : D%d]\n' "$i" "$e" "$i"
  done
else
  echo " Déjà retenu : aucune (première configuration)"
fi
echo
if [ $shown -gt 0 ]; then
  echo " Ajouter des dossiers (candidats : les déjà retenus ne figurent plus ici) :"
  i=0
  for d in "${cands[@]}"; do
    i=$((i+1))
    [ $i -gt $shown ] && break
    n=0
    while IFS= read -r _; do n=$((n+1)); done < <(find "$d" -mindepth 1 -maxdepth 1 -type d ! -name '.*' 2>/dev/null)
    tag=""
    [ -f "$d/AGENT-projet.md" ] && tag="  (déjà un kit PM2)"
    note="${notes[$((i-1))]}"
    [ -n "$note" ] && note=" ($note)"
    printf '   %d) %s%s  [%d sous-dossiers%s]\n' "$i" "$d" "$note" "$n" "$tag"
  done
else
  echo " (aucun candidat — saisis des chemins avec A)"
fi
echo " Choix : 1,3 = ajouter les numéros  A = ajouter un chemin"
echo "         D1 = retirer un déjà retenu  T = tout retirer  V ou Entrée = passer à l'étape suivante"
show_sel() {
  if [ ${#roots[@]} -eq 0 ]; then echo "  Sélection : (vide)"; return; fi
  local s="" x
  for x in "${roots[@]}"; do s="${s}${x} ; "; done
  echo "  Sélection : ${s% ; }"
}
ask_racines() { read -r -p "  Racines (ex : 1,3 / A / D1 / T / V) : " rsel || rsel=""; rsel="${rsel%$'\r'}"; }
show_sel
ask_racines
while [ -n "$rsel" ]; do
  s="$(printf '%s' "$rsel" | tr '[:lower:]' '[:upper:]' | tr -d ' ')"
  [ "$s" = "V" ] && break
  if [ "$s" = "0" ] || [ "$s" = "T" ]; then
    roots=()
    echo "   -> sélection vidée : la config passera à « aucune » (aucun projet ne sera plus trouvé)."
    show_sel; ask_racines; continue
  fi
  # Chemin collé directement (C:\…, /…, ~/…) : la ligne ENTIÈRE = 1 chemin
  # (donc un chemin avec espaces passe sans guillemets).
  case "$rsel" in
    [A-Za-z]:[\\/]*|/*|~*)
      p="${rsel%\"}"; p="${p#\"}"
      case " ${roots[*]:-} " in *" $p "*) ;; *) roots+=("$p");; esac
      show_sel; ask_racines; continue ;;
  esac
  # Pas de « ; » dans l'IFS : un chemin peut en contenir un (on le signale au lieu de le couper).
  IFS=', ' read -ra toks <<< "$rsel"
  ntok=${#toks[@]}; k=0
  while [ $k -lt $ntok ]; do
    t="${toks[$k]}"; k=$((k+1))
    if [[ "$t" =~ ^[0-9]+$ ]]; then
      idx=$((t-1))
      if [ $idx -ge 0 ] && [ $idx -lt $shown ]; then
        p="${cands[$idx]}"
        case " ${roots[*]:-} " in *" $p "*) ;; *) roots+=("$p");; esac
      else
        echo "   « $t » hors liste (1..$shown) — ignoré."
      fi
      continue
    fi
    tu="$(printf '%s' "$t" | tr '[:lower:]' '[:upper:]')"
    if [ "$tu" = "A" ]; then
      p=""
      # « A <chemin> » sur la même ligne
      if [ $k -lt $ntok ] && ! [[ "${toks[$k]}" =~ ^[0-9]+$ ]]; then
        p="${toks[$k]}"; k=$((k+1))
      fi
      if [ -z "$p" ]; then
        read -r -p "  Chemin à ajouter (Entrée pour annuler) : " p
        p="${p%$'\r'}"
      fi
      p="${p%\"}"; p="${p#\"}"
      if [ -n "$p" ]; then
        case " ${roots[*]:-} " in *" $p "*) ;; *) roots+=("$p");; esac
      else
        echo "   (ajout annulé)"
      fi
      continue
    fi
    # Dn : retirer une racine déjà retenu (10/12 — le « tout retirer » est sous la liste).
    if [[ "$tu" =~ ^D([0-9]+)$ ]]; then
      di=$((BASH_REMATCH[1]-1))
      if [ $di -ge 0 ] && [ $di -lt ${#existing_paths[@]} ]; then
        dp="${existing_paths[$di]}"
        keep=(); found=0
        for x in "${roots[@]}"; do
          [ "$x" = "$dp" ] && found=1 || keep+=("$x")
        done
        if [ $found -eq 1 ]; then roots=("${keep[@]}"); echo "   retiré : $dp";
        else echo "   « $dp » n'est pas dans la sélection."; fi
      else
        echo "   « D${BASH_REMATCH[1]} » hors liste déjà retenue (D1..D${#existing_paths[@]}) — ignoré."
      fi
      continue
    fi
    echo "   « $t » non reconnu (numéro, A, Dn, T ou V)."
  done
  show_sel
  ask_racines
done
step_next "1/3 racines"

root_entries=()
for r in "${roots[@]}"; do
  [ -z "$r" ] && continue
  if [ ! -d "$r" ]; then
    echo " '$r' n'existe pas."
    if yn no "   Je le crée ?"; then
      mkdir -p "$r"
      root_entries+=("$r (créé, vide)")
    else
      root_entries+=("$r (ABSENT — non créé)")
    fi
    continue
  fi
  kids=()
  while IFS= read -r d; do kids+=("$d"); done < <(find "$r" -mindepth 1 -maxdepth 1 -type d ! -name '.*' 2>/dev/null)
  if [ ${#kids[@]} -eq 0 ]; then
    root_entries+=("$r (vide)")
  else
    root_entries+=("$r (${#kids[@]} sous-dossiers — déjà rempli, rien ne sera déplacé)")
    if is_known "$r"; then
      echo "   '$r' : déjà retenu (inchangé)"
    else
      echo "   Contenu de '$r' :"
      for k in "${kids[@]}"; do echo "     - $(basename "$k")"; done
    fi
  fi
done
if [ ${#root_entries[@]} -eq 0 ]; then
  if [ ${#existing_paths[@]} -gt 0 ]; then
    echo " ATTENTION : la liste est vidée -> la config passera à « aucune » (les projets ne seront plus trouvés)."
  else
    echo " Aucune racine retenue : le setup continue sans (relance le script pour en définir)."
  fi
fi
echo
# Chaîne racines (Séparateur « ; » : c'est ce que lisent kizuna.sh / kizuna.win.ps1, WP-0097) :
# calculée ici, avant le récap + submit de fin.
if [ ${#root_entries[@]} -gt 0 ]; then
  roots_str="$(printf '%s ; ' "${root_entries[@]}")"
  roots_str="${roots_str% ; }"
else
  roots_str="aucune"
fi

# ── 2/3 — opencode (le marteau) ─────────────────────────────────────────
page_h "SETUP — 2/3 : opencode (le marteau)"
opencode_statut="non installé"
if have opencode; then
  opencode_statut="installé"
  echo " opencode détecté."
else
  echo " opencode non détecté."
  if yn no "2/3 — L'installer maintenant (npm install -g opencode-ai) ?"; then
    if have npm; then
      if npm install -g opencode-ai; then opencode_statut="installé (via npm)"; else echo " Échec de l'installation npm."; fi
    else
      echo " Node.js requis avant d'installer opencode : https://nodejs.org"
    fi
  fi
fi
step_next "2/3 opencode"

# ── 3/3 — Connexions / plugins ──────────────────────────────────────────
# Règle dure : un « non » = aucune question de détail.
op_url=""; op_token_env=""; op_statut="non"; op_token_state=""
sp_statut="non"
gh_repo=""; gh_statut="non"
glab_url=""; glab_statut="non"

page_h "SETUP — 3/3 : connexions / plugins"
# Connexions déjà configurées (WP-0099) : affichées SOUS le 3/3 (10/12), comme les
# racines sous le 1/3 : chaque étape montre ce qui est déjà posé.
if [ ${#conn_cur[@]} -gt 0 ]; then
  echo " Déjà retenu : ${conn_cur[*]}"
else
  echo " Déjà retenu : aucune connexion (première configuration)"
fi
have op && echo " CLI OpenProject (op) détectée."
# WP-0099 : l'état courant est proposé (défaut = conserver). Un « non » explicable reste
# possible (la bascule oui → non retire les sous-clés du bloc wizard à l'écriture).
op_cur_hint=""
if [ "$op_oui" = "1" ]; then
  op_cur_hint="oui"
  if [ -n "$op_url_cur" ] && [ "$op_url_cur" != "https://<instance>" ]; then op_cur_hint="oui — $op_url_cur"; fi
fi
if yn no "3/3 — Connexion OpenProject ?" "$op_cur_hint"; then
  op_statut="oui"
  op_url_def="https://<instance>"
  if [ -n "$op_url_cur" ] && [ "$op_url_cur" != "https://<instance>" ]; then op_url_def="$op_url_cur"; fi
  op_url="$(ask "   URL de l'instance (celle qui charge ta page d'accueil OpenProject)" "$op_url_def")"
  # Page « Mes jetons d'accès » où on fabrique la clé API.
  op_key_link="$(printf '%s' "$op_url" | sed 's#/*$##')/my/access_tokens"
  echo "   -> fabriquer la clé API : $op_key_link"
  op_token_env_def="OP_API_TOKEN"
  if [ -n "$op_tokenenv_cur" ]; then op_token_env_def="$op_tokenenv_cur"; fi
  op_token_env="$(ask "   Variable d'env du token API" "$op_token_env_def")"
  # Le token est une VALEUR DE CONFIG : il vit dans le .env dédié du kit (généré ici), jamais dans le repo.
  if [ -f "$ENV_FILE" ] && grep -qE "^[[:space:]]*${op_token_env}[[:space:]]*=[[:space:]]*[^[:space:]]" "$ENV_FILE"; then
    echo "   Variable ${op_token_env} déjà présente dans $(basename "$ENV_FILE") — je la mets à jour si tu saisis une nouvelle clé."
  fi
  if yn no "   Saisir la clé API maintenant ?"; then
    read -r -s -p "   Clé API (masquée, Entrée pour valider) : " op_tok_secret
    printf '\n'
    if [ -n "$op_tok_secret" ]; then
      env_upsert "$ENV_FILE" "$op_token_env" "$op_tok_secret"
      op_token_state="saisie dans $(basename "$ENV_FILE")"
      echo "   -> token écrit dans $(basename "$ENV_FILE") (gitignored — jamais dans le repo)."
    else
      env_upsert "$ENV_FILE" "$op_token_env" ""
      op_token_state="placeholder vide dans $(basename "$ENV_FILE") (à remplir)"
      echo "   -> variable ${op_token_env}= laissée vide dans $(basename "$ENV_FILE") : remplis-la plus tard."
    fi
  else
    # Pas de saisie maintenant : on s'assure que la variable existe (placeholder) pour un remplissage plus tard.
    if [ ! -f "$ENV_FILE" ] || ! grep -qE "^[[:space:]]*${op_token_env}[[:space:]]*=" "$ENV_FILE"; then
      env_upsert "$ENV_FILE" "$op_token_env" ""
    fi
    op_token_state="placeholder vide dans $(basename "$ENV_FILE") (à remplir)"
    echo "   -> à faire plus tard : coller la clé dans $(basename "$ENV_FILE") (variable ${op_token_env})."
  fi
fi

if yn no "   Connexion SuperProductivity (tâches locales) ?" "$([ "$sp_oui" = "1" ] && echo oui)"; then
  sp_statut="oui"
fi

have gh && echo " CLI GitHub (gh) détectée."
gh_cur_hint=""
if [ "$gh_oui" = "1" ]; then
  gh_cur_hint="oui"
  if [ -n "$gh_repo_cur" ] && [ "$gh_repo_cur" != "?" ]; then gh_cur_hint="oui — $gh_repo_cur"; fi
fi
if yn no "   Connexion GitHub Issue ?" "$gh_cur_hint"; then
  gh_statut="oui"
  gh_default="$(git -C "$ROOT" remote get-url origin 2>/dev/null | sed -nE 's#^.*/github.com[:/]([^/]+/[^/.]+).*#\1#p')"
  # Le repo courant de la config prime ; à défaut, il est dérivé du remote git d'ici.
  if [ -n "$gh_repo_cur" ] && [ "$gh_repo_cur" != "?" ]; then gh_default="$gh_repo_cur"; fi
  gh_repo="$(ask "   Repo (owner/name)" "$gh_default")"
fi

have glab && echo " CLI GitLab (glab) détectée."
glab_cur_hint=""
if [ "$gl_oui" = "1" ]; then
  glab_cur_hint="oui"
  if [ -n "$gl_url_cur" ]; then glab_cur_hint="oui — $gl_url_cur"; fi
fi
if yn no "   Connexion GitLab Issue ?" "$glab_cur_hint"; then
  glab_statut="oui"
  glab_url_def="https://gitlab.com"
  if [ -n "$gl_url_cur" ]; then glab_url_def="$gl_url_cur"; fi
  glab_url="$(ask "   URL de l'instance GitLab" "$glab_url_def")"
fi

# ── Récapitulatif + submit ─────────────────────────────────────────────────
# La config est écrite APRÈS confirmation (submit, 10/12) : le récap est affiché, le GO
# est demandé, et seulement alors le bloc wizard est écrit. « non » = annulé (rien d'écrit).
echo
echo "================================================"
echo " Récap de la config (Entrée = valider, N = annuler sans écrire)"
echo "================================================"
echo " Racines       : $roots_str"
echo " opencode      : $opencode_statut"
echo " OpenProject   : $op_statut$( [ "$op_statut" = "oui" ] && echo "  (token : $op_token_state)" )"
echo " Sprod         : $sp_statut"
echo " GitHub Issue  : $gh_statut"
echo " GitLab Issue  : $glab_statut"
if ! set_submit "$CONFIG"; then
  echo " ANNULÉ : rien n'a été écrit (config et .env inchangés)."
  exit 0
fi

# ── Persistance : config machine à la racine du kit (idempotent) ───────────
# roots_str est déjà posé avant le récap + submit (séparateur « ; », WP-0097).

# Lignes conditionnelles (une connexion « oui » dépliée en sous-clés)
op_line="openproject = $op_statut"
if [ "$op_statut" = "oui" ]; then
  op_line="openproject = oui
openproject_url = $op_url
openproject_token_env = $op_token_env
openproject_token_file = $ENV_FILE"
fi
gh_line="github_issue = $gh_statut"
[ "$gh_statut" = "oui" ] && gh_line="github_issue = oui
github_repo = ${gh_repo:-?}"
gl_line="gitlab_issue = $glab_statut"
[ "$glab_statut" = "oui" ] && gl_line="gitlab_issue = oui
gitlab_url = $glab_url"

# Header statique (explique les 3 noms possibles + meta_folder + env_file)
cfg_name="$(basename "$CONFIG")"
cfg_header="# $cfg_name — Config machine de l'espace openkizuna-projet (WP-0017)
# Généré par le wizard de setup — le bloc wizard est régénéré à chaque relance.
# Fichier local à la MACHINE : chemins/instances de l'utilisateur (jamais de données entreprise).
# Gitignored : ne part jamais sur la forge.
#
# 3 noms possibles (le wizard utilise le 1er trouvé, défaut = le 1er) :
#   .openkizuna.config      (défaut, caché)
#   openkizuna.config       (visible)
#   openkizuna.config.md    (lisible dans Obsidian)
#
# Les secrets (tokens) ne vivent PAS ici : ils vivent dans le fichier pointé par env_file.

# Dossier de documentation du projet (défaut _openkizuna — 12/12, WP-0112)
meta_folder = _openkizuna
# Fichier des secrets (tokens, etc.)
env_file = .openkizuna-projet.env
"

wizard_block="<!-- wizard:start (généré par install.sh / install.win.ps1 - ne pas éditer) -->
généré_le = $(date +%F_%R)
os = $os
racines = $roots_str
opencode = $opencode_statut
$op_line
superproductivity = $sp_statut
$gh_line
$gl_line
<!-- wizard:end -->"

mkdir -p "$(dirname "$CONFIG")"
if [ -f "$CONFIG" ] && grep -q 'wizard:start' "$CONFIG"; then
  # Remplace uniquement le bloc wizard (conserve le header + tout contenu avant/après)
  tmp_block="$(mktemp)"
  printf '%s\n' "$wizard_block" > "$tmp_block"
  awk -v f="$tmp_block" '
    /<!-- wizard:start/ { while ((getline line < f) > 0) print line; skip = 1; next }
    /<!-- wizard:end/  { skip = 0; next }
    !skip { print }
  ' "$CONFIG" > "$CONFIG.tmp" && mv "$CONFIG.tmp" "$CONFIG"
  rm -f "$tmp_block"
else
  printf '%s\n' "$cfg_header" > "$CONFIG"
  printf '%s\n' "$wizard_block" >> "$CONFIG"
fi

# ── Confirmation de fin ───────────────────────────────────────────────────
echo
echo "================================================"
echo " Setup terminé : la config transversale est en place"
echo "================================================"
echo " Config        : $CONFIG"
echo " Secrets       : $ENV_FILE"
echo
echo " Menu natif (sans IA : rapide, gratuit) :  ./kizuna.sh"
echo "   -- Gérer les projets (depuis le kit ou les racines) --"
echo "   scan                 tes projets existants : 3 buckets (assistés / pourraient / sans signal) + phase"
echo "   liste                les projets (nom + phase + gate)"
echo "   statut <projet>      où en est un projet (phase + gate + avancement)"
echo "   new <nom> [racine]   créer un projet (kit + _openkizuna neuf)"
echo "   add <dossier>        ajouter le kit à un projet existant (jamais d'écrasement)"
echo "   -- Dans un projet (depuis le dossier du projet) --"
echo "   statut               le statut du projet courant (sans argument)"
echo "   update               resync le kit de CE projet (zéro écrasement)"
echo "   remark <texte>       journal des remarques au vol (remontée au projet assistant)"
echo "   commence <nom>       → l'AGENT : ouvre opencode dans le projet"
echo
if [ "$roots_str" != "aucune" ]; then
  echo " Conseil : tu as des projets existants ? Commence par :  ./kizuna.sh scan"
  echo " Puis, pour travailler sur un projet :  ./kizuna.sh commence <Nom>   (l'agent prend le relais)."
else
  echo " Conseil : aucun projet scanné pour l'instant → crée ton premier projet :"
  echo "   ./kizuna.sh new <Nom>   (ou, dans l'agent : « crée un projet <Nom> »)"
  echo " ...ou relance le setup pour définir des racines."
fi
