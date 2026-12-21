---
name: ap-prep-methode
description: Préparer une nouvelle méthode dans le kit openkizuna — le processus complet (sources → doc MD → templates → pratiques → skills → câblage core → projet de maintenance). À charger quand l'utilisateur veut ajouter une méthode de gestion de projet (ou une pratique) au kit, ou quand un module de méthode est en cours de v2.
---

# Préparer une nouvelle méthode — le processus du kit

> **1 méthode = 1 repo** de l'org `openkizuna` (pattern M2 14/12) : `method-<nom>`.
> La méthode de référence du processus = **les 2 modules OMIMO livrés le 16/12**
> (`method-p3express` / `method-micro-p3express` — contenu v1 complet) et les 6 squelettes
> de 16/12 (togaf · cobit · archimate · bpmn · uml · adkar — v0.1.0, à compléter).
> **Règle de licence** : libre de droit (CC BY, MIT…) → **transformé en MD** + attribution
> dans la `source` de chaque fichier ; **pas libre** → **URL + explication de la licence**
> (pourquoi pas copié, ce qu'on en fait) — jamais de copie non autorisée.

## Les 8 étapes (1 commit propre par étape)

| # | Étape | Livrable | Modèle |
|---|---|---|---|
| 1 | **Le choix** (la méthode, la taille, la licence) | tranchement dans le journal du core | `fr/dossier.md` §1 (le catalogue des ressources + licences) |
| 2 | **Le repo** : `git init` + `module.md` (le descripteur — `nom:` = la clé de liaison) + `LICENSE` + `README.md` (teaser + contenu + utilisation + provenance) | le repo pushé sur l'org `openkizuna` | `method-p3express` (README 52 lignes — le pattern) |
| 3 | **La documentation** (`fr/doc/` + `fr/dossier.md`) | le **mode d'emploi** : manuel complet en MD (1 MD par activité) + NUPP/base + modèles officiels (copiés ou URL) + `ressources-externes.md` (les non-libres : URL + licence) + le **dossier de méthode** (pattern WP-0068 — 10 blocs : ce que c'est · guides · rôles/casquettes · mise en place · artefacts & templates · écarts = WPs · skills humaines · outils OSS · pratiques · sources · liens avec les autres méthodes) | `method-p3express/fr/dossier.md` (le plus abouti du kit) |
| 4 | **Les templates** (`fr/<phase>/<code>-<slug>.md`) | 1 template par document officiel + les écarts tranchés ; **codes** `XX-NN.L/S` (pattern `PM2-01.I` — la lettre = la phase du kit) ; `fr/referentiel-templates-<M>.md` (catalogue 5 colonnes : code · artefact · phase · gate · fichier — **prêt pour `gen_skills.py`**) ; `fr/checklists/` (le gate go/no-go + la clôture) | `method-p3express/fr/` (4 templates + 2 checklists + référentiel) |
| 5 | **L'inventaire des pratiques** (`fr/pratiques.md`) | chaque pratique : définition + activités liées + où elle est portée dans le kit (template / skill / checklist) + compétences humaines ; le §7 du dossier formalisé et exploitable par l'agent | à créer (WP-0004 des 2 modules P3) |
| 6 | **L'agent d'accompagnement** (`skills/` du module) | les skills `ap-<nom>-*` : 1 par template (**générées** par `python tools/gen_skills.py` du core depuis le référentiel, puis **recopiées** dans le module — symétrie 14/12, jamais éditées à la main) + 1 par **pratique cyclique** (go/no-go, gardiens du registre, communication, casquettes…) — le « plus finement » : l'agent accompagne le **rythme** de la méthode, pas seulement le remplissage | `method-p3express/skills/` (4) + `method-micro-p3express/skills/` (1) |
| 7 | **Le câblage du core** (1 commit) | `modules.json` (+ `{ "repo": "method-<nom>" }`) + `.gitignore` (les lignes de liaison `methode/<NOM>/` + `ap-<nom>-*/` — **règle 16/12 : au même commit**) + READMEs fr/en (le compte des livrés) + `AGENT-projet.md` (la liste des méthodes) — **avec l'accord de l'utilisateur** (le core est partagé) | le commit de câblage 16/12 (2 modules P3) |
| 8 | **Le projet de maintenance** (la résilience) | le module est **aussi un projet openkizuna** : `projet.md` à la racine + `_openkizuna/` (fiche, tableau de la méthode de conduite, backlog, registry) — **versionnés** (le projet survit à la conversation) ; l'outillage (bootstrap / lanceurs / `opencode.json`) = **local** (gitignoré, redéployable par le bootstrap — pattern `method-lean`) ; **dogfooding** : la maintenance suit la méthode qu'elle porte (micro.P3 pour les modules micro/P3 — décision porteur 21/12) ; **4 WPs de résilience** tracés (workspace fait · doc v2 · templates v2 · pratiques v2 — les écarts du dossier §4.3/§9.1) | `method-p3express` / `method-micro-p3express` (21/12 — les 2 1ʳᵉˢ du pattern) |

## Garde-fous

- **La fidélité à la source** : chaque MD transformé porte `source:` (l'URL exacte + la
  date de consultation + la licence) ; les **marques** restent au porteur (ex. P3.express
  / NUPP = marques OMIMO — le contenu s'adapte, les noms non).
- **Le dépôt sans licence = référence seulement** (jamais de copie) — décision 16/12
  (`nikibutakov/p3express-docs`).
- **Le léger** : pour les méthodes minimalistes (micro), chaque template/skill ajouté doit
  se justifier par un usage réel (le dogfooding = le test).
- **La hygiène** : zéro chemin `C:\Users\…` durci dans les fichiers versionnés
  (`status.ps1 -hygiene` du core avant commit/push) ; les données machine restent hors git.
- **Les commits** : 1 changement logique = 1 commit (le repo · la doc · les templates ·
  les skills · le câblage · le projet) — push après chaque lot.

## Liens

- Le descripteur de module : `tools/` (WP-0114 — `module.md`) · la liaison des modules :
  WP-0113/0114/0115 · la génération des skills : `tools/gen_skills.py` · le dossier de
  méthode : pattern WP-0068 · le workspace mince : WP-0025/WP-0118 · les cas réels :
  `method-p3express` + `method-micro-p3express` (les 21/12 : gouvernance + dogfooding).
