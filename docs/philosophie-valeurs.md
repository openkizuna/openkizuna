# Philosophie & valeurs — openkizuna

> **Audience** : tous (contributeurs, utilisateurs, décideurs).
> **Statut** : brouillon — contenu déduit des principes déjà écrits dans le kit (README, `docs/du-resilient-rudimentaire-au-confort.md`, `AGENT-projet.md`) · **`[À confirmer]`** à chaque valeur / anti-objectif.
> **Source du template** : `methode/Doc/fr/01 Livrables/DOC-PHILO.P-philosophie-valeurs.md` (WP-0055) — ce fichier est la **doc produit** qui remplit ce template.

## 1. Vision

**Des objets métier en Markdown qui t'appartiennent, des méthodes pour les gouverner, des connecteurs pour les échanger, et de l'IA quand elle apporte réellement quelque chose.** (verbatim, `README.fr.md` — « En une phrase »)

Un projet, une action, un package de travail, un risque ou une décision ne doit pas cesser d'exister parce qu'on change d'outil. L'assistant est une couche **entre** tes activités, tes méthodes et les outils qui les hébergent — ni un nouveau silo, ni une limite de méthode.

Pour commencer : « **le portefeuille local comme 1ʳᵉ action** » 
(petit passage obligatoire pour gérer l'ensemble des activités. Au début on en a qu'une, mais quand on se prend on jeu, on en ajoute. Le portefeuille est là dès le début pour gérer cet ensemble)
## 2. Valeurs

| Valeur                                | Ce qu'elle implique concrètement                                                                                                                                                                                                         |
| ------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Résilient**                         | Le niveau minimal du système = des fichiers Markdown lisibles avec un simple éditeur. L'IA, le bundle, le marteau, le coffre : tous remplaçables. On descend : **IA → natif → fichier** — on perd des capacités, **jamais les données**. |
| **Souverain**                         | Les objets vivent dans l'espace de fichiers que tu choisis (dossier local, disque externe, espace versionné, espace réseau, drive en ligne, …). Le stockage reste sous le contrôle de son propriétaire, indépendant de l'application qui l'exploite. Pas de coffre monolithe imposé.  |
| **Universel**                         | Les méthodes (PM², PfM², Scrum, …) enrichissent le modèle, elles ne l'enferment pas. PM² est la 1ʳᵉ implémentation, pas une limite.                                                                                                      |
| **Interopérable**                     | Markdown = format pivot : les objets s'échangent avec les outils déjà utilisés, sans migration imposée.                                                                                                                                  |
| **Sans IA quand c'est faisable sans** | Tout ce qui est déterministe (découpe, frontmatter, scan, synchro) est une commande native — rapide, gratuite, reproductible. L'IA raisonne là où c'est nécessaire : conduire, écouter, interpréter, proposer.                           |
| **Ne jamais écraser**                 | Zéro écrasement dans toute action : l'assistant **annonce + confirme** avant d'agir, propose plutôt que d'imposer. Ce qui existe (fichiers, notes, données) est intouchable sans accord.                                                 |
| **Demander c'est éduquer**            | Chaque question posée par l'assistant correspond à un champ du référentiel — c'est aussi apprendre à l'utilisateur à se poser la question lui-même. Posture miroir, pas injonction.                                                      |

`[À confirmer]` — chaque valeur ? Le verbatim d'origine est dans le README FR/EN + `docs/du-resilient-rudimentaire-au-confort.md`.

## 3. Droit à l'erreur

**Le kit est un outil pour des humains qui font des erreurs. L'erreur n'est pas un échec : c'est une donnée.**

- **La donnée survit à l'erreur.** On ne supprime jamais pour corriger — on corrige **à côté** (nouveaux fichiers, notes `en-cours`, WPs `en-cours`). Le passé reste lisible.
- **L'erreur humaine et l'erreur d'IA sont dans le circuit.** L'utilisateur corrige l'IA ; l'IA signale à l'utilisateur quand le prompt peut être amélioré. Correction mutuelle.
- **Les `[À confirmer]` sont des droits, pas des échecs.** Une donnée posée avec `[À confirmer]` n'est pas une faute : c'est une donnée **en attente**, marquée, tracée. Elle sera validée ou amendée — le système la garde.
- **Un artefact erroné se corrige par statut, pas par suppression.** Un artefact abandonné passe `annulé`, pas supprimé. Un WP écarté passe `ecart`, pas supprimé.
- **La réversion est une action du kit, pas un accident.** Le bundle porte les versions (`versions/<ref>/`) — un projet migre quand il le sent, pas quand l'outil l'impose.

## 4. Ce qu'on ne fera pas (anti-objectifs)

- **Pas de coffre monolithe imposé.** L'assistant ne demande pas de déplacer les projets dans un espace central.
- **Pas d'IA là où un script suffit.** La détermination est le job des scripts natifs — l'IA n'est pas un passage obligatoire.
- **Pas d'écrasement.** Jamais d'action qui remplace une donnée existante sans annonce + confirmation.
- **Pas de données entreprise dans le repo public** (Portée 1). 
  Le fork de votre organisation (Portée 2) porte les spécificités — flux unidirectionnel, pas de remontée.
- **Pas de dépendance à un outil d'IA spécifique.** « le marteau » = opencode par défaut, mais tout agent qui lit le dossier peut le remplacer.
- **Pas de contexte global hijacké** (d'où `AGENT-projet.md`, jamais `AGENTS.md`).

## 5. Où ça se voit

| Valeur / principe | Exemple concret |
|---|---|
| Résilient | Le `bootstrap` d'un projet remet le lien vers le bundle **sans IA** — pointer / chercher / installer, annonce + confirmation. |
| Souverain | Plusieurs **racines de projets** (`code/github/`, `code/gitlab/`, …) — pas de monolithe. Le scan travaille sur les racines déclarées, sans rien réorganiser. |
| Universel | `methode/<M>/<lang>/` — PM², PfM², ITIL4, GIH, Doc, … : chaque méthode est un **dossier**, la présence = activation. |
| Interopérable | `tools/op_sync/` (WP-0074) : 1 WP = 1 work package OpenProject, sans suppression côté OP. Les frontmatters `op_id`/`sp_id` portent l'ancrage. |
| Sans IA quand c'est faisable sans | `kizuna.win.ps1`/`kizuna.sh` : `scan`, `statut`, `menu`, `new`, `add`, `sync`, `bootstrap`, `commence` — **zéro IA**. |
| Ne jamais écraser | Le `add` sur un projet existant n'écrase aucun fichier. Le `sync` propose, n'impose pas. Le dispatch des notes en vrac n'écrase pas le journal (append + liens). |
| Demander c'est éduquer | Chaque template PM² a sa section « Questions de l'assistant » — le skill `ap-pm2-*` la pose à l'utilisateur, pas un bloc d'interrogatoire. |

## Liens

- `README.fr.md` / `README.en.md` (manifeste) — pointeurs vers cette doc.
- `docs/du-resilient-rudimentaire-au-confort.md` — le manifeste de la résilience.
- `methode/Doc/fr/01 Livrables/DOC-PHILO.P-philosophie-valeurs.md` — le template de cette doc.
- `_openkizuna/registry/decisions.md` — les décisions portées par ces valeurs.
