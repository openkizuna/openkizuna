#!/usr/bin/env bash
# kizuna.sh — LANCEUR MINCE (WP-0025)
# Le projet = la data (projet.md + le dossier kit _openkizuna/ : l'état + les phases 01..05). L'outillage = le bundle
# (le repo assistant, pointé par la config). Ce script ne fait rien lui-même :
# il localise le bundle et délègue TOUTES les commandes au moteur du bundle.
#   - config partagée :  <dossier-kit>/registry/connexions.md       (assistant_git, assistant_ref, meta_folder)
#   - config machine   :  <dossier-kit>/registry/connexions.local.md (assistant_local — écrit par le bootstrap)
# Bundle introuvable → le bootstrap est lancé (pointer / chercher / installer).
set -u
proj="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

read_conf() { # read_conf <fichier> <clé> → valeur (ou vide)
  local f="$1" k="$2"
  [ -f "$f" ] || return 0
  sed -nE "s/^[[:space:]]*$k[[:space:]]*:[[:space:]]*//p" "$f" | head -n1 | sed 's/[[:space:]]*$//'
}

# Multi-noms (WP-0112, 12/12) : le 1er registry existant gagne (_openkizuna / _meta / _projet).
mf=""
for mn in _openkizuna _meta _projet; do
  [ -f "$proj/$mn/registry/connexions.md" ] && { mf="$mn"; break; }
done
[ -z "$mf" ] && mf="_openkizuna"
shared="$proj/$mf/registry/connexions.md"
localf="$proj/$mf/registry/connexions.local.md"
mfcfg="$(read_conf "$shared" "meta_folder")"
if [ -n "$mfcfg" ]; then
  shared="$proj/$mfcfg/registry/connexions.md"
  localf="$proj/$mfcfg/registry/connexions.local.md"
fi
ref="$(read_conf "$shared" "assistant_ref")"
[ -z "$ref" ] && ref="latest"

resolve_engine() {
  local b
  b="$(read_conf "$localf" "assistant_local")"
  [ -z "$b" ] && return 1
  if [ "$ref" != "latest" ] && [ -d "$b/versions" ]; then b="$b/versions/$ref"; fi
  # Moteur + marqueur : nouveau OU ancien nom (bundle ancien encore valide - zéro breaking 11/12).
  { [ -f "$b/kizuna.sh" ] || [ -f "$b/assistant.sh" ]; } && { [ -f "$b/.openkizuna.version" ] || [ -f "$b/.assistant.version" ]; } || return 1
  printf '%s' "$b"
}

bundle="$(resolve_engine || true)"
if [ -z "$bundle" ]; then
  echo ""
  echo "L'assistant (bundle) n'est pas localisé sur cette machine."
  echo "  Config partagée : $shared"
  echo "Lancement du bootstrap (pointer / chercher / installer)..."
  echo ""
  [ -f "$proj/bootstrap.sh" ] && bash "$proj/bootstrap.sh"
  bundle="$(resolve_engine || true)"
fi
if [ -z "$bundle" ]; then
  echo "Pas de bundle valide. Relancer :  ./bootstrap.sh"
  exit 1
fi
if [ -f "$bundle/kizuna.sh" ]; then bash "$bundle/kizuna.sh" "$@"; else bash "$bundle/assistant.sh" "$@"; fi
