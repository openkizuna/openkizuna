# OS / éditeurs
.DS_Store
Thumbs.db
desktop.ini

# Obsidian (si le projet est ouvert dans un vault)
.obsidian/workspace*
.trash/

# Python
__pycache__/
*.pyc

# État local machine — ne part jamais sur la forge (WP-0025)
# La connexion à l'assistant : la partie machine est gitignorée, la partie partagée (connexions.md) voyage.
# Les 3 noms neufs (écrits par le kit) + les 3 noms legacy 11/12 (machines existantes, zéro breaking).
# Le dossier kit (12/12, WP-0112) : le NEUF = _openkizuna ; le legacy = _meta (projets non migrés).
_openkizuna/registry/connexions.local.md
_meta/registry/connexions.local.md
.openkizuna.config
openkizuna.config
openkizuna.config.md
.openkizuna-projet.env
.assistant.config
assistant.config
assistant.config.md
.assistant-projet.env

# Harness opencode (machine-local, redéployable par le bootstrap / sync)
.opencode/
