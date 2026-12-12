# _openkizuna/ — le développement du repo lui-même (inception)

Ce repo est à la fois un **kit** (templates + protocole pour des projets) et **un projet** (sa propre construction). Ce dossier contient la documentation PM² **du repo vu comme projet** — d'où l'inception : le kit remplit lui-même sa propre documentation.

> ⭐ **Exemple vivant** : ce que vous voyez ici, c'est **exactement** ce qui se passe quand on utilise l'assistant sur un projet. Chaque WP du backlog a produit un commit, chaque session a laissé un log, chaque décision structurante est au registry.

| Sous-dossier / fichier | Contenu |
|---|---|
| `fiche.md` | fiche projet PM² du repo (frontmatter = source de vérité de la couche méta) |
| `backlog/` | **1 fichier = 1 package de travail (WP)** — format transformable en ticket OpenProject / SuperProductivity |
| `backlog/notes en vrac/` | **le backlog de notes** : 1° journal quotidien (intake, séparateur `----`) · 2° notes individuelles (1 note = 1 prompt, versionnées) · 3° notes faites à l'arrache — but : vider la tête + isoler les fils de pensée (règle + registres dans son `README.md`) |
| `logs/` | journal des sessions / échanges (traçabilité) |
| `report/` | états périodiques du projet |
| `registry/` | registres : rôles, connexions, décisions |

> ⚠️ Ne pas confondre : le dossier `_openkizuna/` tient **un seul** espace par projet (WP-0112, 12/12) — l'**état** (fiche, backlog, registry) **et** les artefacts de phase `01..05` (la data des artefacts). La racine du projet = le contenu du projet. Le legacy `_meta/` (état seul, `01..05` à la racine) reste **lu** par le moteur (multi-noms) tant qu'un projet n'est pas migré.
