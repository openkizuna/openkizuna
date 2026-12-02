---
wp_id: WP-0071
titre: "Synchronisation VS Code ↔ portefeuille — scan VS Code (lecture seule) + comparaison + propositions (placer l'assistant / placer dans la liste VS Code)"
type: livrable
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-239"
source: "session du 30/11/2026 — verbatim utilisateur : « est-il imaginable de créer dans l'assistant une fonctionnalité qui scanne les projets dans visual studio code, et compare à la liste dans le portefeuille de l'assistant et propose de * placer l'assistant dans les projet vsc qui ne l'ont pas * placer les projets du pf assistant dans la liste des "projets" dans vscode ? » (position assistant : pour, avec 3 conditions — voir décision 30/11)"
créé: 2026-11-30
mis_a_jour: "2026-11-30 (tracé — état de la machine vérifié 30/11 : 0 fichier .code-workspace dans code/github + code/gitlab ; la liste « Open Recent » de VS Code ne contient que portefeuille-assistant) (miroir CSV 02/12)"
op_id_doublon: [PROJET-98, PROJET-167]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-239
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487945"
---

# WP-0071 — La synchronisation VS Code ↔ portefeuille

## Objectif

Une **fonctionnalité déterministe** (commande native, zéro IA) qui **scanne les projets
ouverts dans VS Code**, **compare** à la liste des chantiers du
`portefeuille-assistant`, et **propose** (jamais auto) :
1. **placer l'assistant** dans les projets VS Code qui ne l'ont pas ;
2. **placer les chantiers du portefeuille** dans la liste des « projets » de VS Code.

## Les 3 conditions (position 30/11 — à respecter)

1. **Commande native déterministe** (`assistant sync-vscode`, PS + bash, parité) :
   détection + comparaison de chemins normalisés — reproductible à 100 %, **pas** une
   skill IA (règle machine : IA vs automatisation).
2. **Surface d'écriture unique = le fichier `.code-workspace`** : la « liste des projets
   de VS Code » = un `portefeuille-assistant.code-workspace` (champ `folders[]`) vivant
   **dans le chantier portefeuille** — zéro écriture dans le stockage interne de VS Code.
3. **Frontière espace perso intacte** (décision 29/11) : le scan lit VS Code + le code —
   **jamais** l'espace perso de contribution (config `espace_perso`).

## Le scan VS Code (lecture seule — 2 sources)

| Source | Chemin | Ce que c'est | Rôle |
|---|---|---|---|
| `.code-workspace` | `code/github/*.code-workspace` · `code/gitlab/*.code-workspace` | la liste **nommée** de dossiers (propre, versionnable) | **la** liste de projets VS Code |
| `workspaceStorage` | `%APPDATA%\Code\User\workspaceStorage\<hash>/workspace.json` | la liste « Open Recent » (cache interne) | signal **récemment ouvert** — **lecture seule**, jamais écrit |

> État machine vérifié 30/11 : 0 `.code-workspace` dans les deux arbres ; « Open Recent »
> = 1 seul dossier (`portefeuille-assistant`) — la comparaison part d'un état trivial.

## La comparaison (différence d'ensembles)

Clé = **chemin normalisé** (URI `file:///c%3A/...` ↔ champ `source:` des fiches
`portefeuille-assistant/chantiers/`). 3 buckets :

| Bucket | Contenu | Proposition (toujours **proposée**) |
|---|---|---|
| **VS Code ∉ portefeuille** | ouvert dans VS Code, pas de fiche | « placer dans le portefeuille » → si le projet n'a pas l'assistant : **`assistant new`** (projet mince) puis la fiche — **le mode rattrapage de WP-0066**, pas un nouveau mécanisme |
| **portefeuille ∉ VS Code** | fiche présente, jamais ouvert | « ajouter dans VS Code » → créer/mettre à jour le `portefeuille-assistant.code-workspace` (`folders[]` = les chantiers) |
| **intersection** | dans les deux | OK — rien à faire (confirmé dans le rapport) |

## Critères de réalisation

- [ ] `assistant sync-vscode` (PS + bash) : scan des 2 sources (lecture seule) + lecture
      des 29 fiches + affichage des 3 buckets (comme le `menu` hors projet — WP-0039)
- [ ] **Écriture unique** : `portefeuille-assistant/portefeuille-assistant.code-workspace`
      (création + mise à jour des `folders[]`, zéro écrasement d'un fichier existant
      sans confirmation)
- [ ] Le bucket « placer l'assistant » appelle la séquence WP-0066 (vérif/création +
      placement) — **une proposition à la fois**, validation humaine
- [ ] **Jamais** : écriture dans `workspaceStorage` · scan de l'espace perso ·
      placement auto sans GO
- [ ] Parité PS + bash, fichiers en LF, tests sandbox

## Notes

- **Artéfact PfM²** (30/11) : le `.code-workship` du portefeuille est un **premier
  artefact de la méthode portefeuille** plausible (à rattacher au référentiel PfM² —
  WP-0067) : « la vue workspace du portefeuille ».
- **Famille** : WP-0047 (scan v2 — la détection) · WP-0036 (ajouter un projet au
  portefeuille) · WP-0066 (le rattrapage) · WP-0045 (le `.code-workspace` est un artefact
  lisible, format Markdown-adjacent — l'arbo des artefacts portefeuille).
- **Étendue** : la fonctionnalité s'applique à **n'importe quel** chantier portefeuille
  (1 `.code-workspace` par portefeuille) — `portefeuille-assistant` est le 1ᵉʳ cas.
