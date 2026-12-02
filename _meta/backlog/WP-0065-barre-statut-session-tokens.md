---
wp_id: WP-0065
titre: "Barre de statut de session — tokens casquette + WP persistants (slot prompt.footer.status)"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-233"
source: "session du 27-28/11/2026 — décision 27/11 (casquette « visible, limite qu'on voit [plan][projet toto][as BM][WP-blahblah] ») + précision 28/11 (afficher dans la ligne du mode actif, sous la zone prompt ; s'activer dans tout opencode d'un environnement géré par l'assistant)"
créé: 2026-11-28
mis_a_jour: "2026-11-28 (miroir CSV 02/12)"
op_id_doublon: [PROJET-92, PROJET-161]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-233
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487939"
---

# WP-0065 — Barre de statut de session : `[as BM] [WP-0062]` visible en permanence

## Objectif

Rendre **visibles en permanence** les dimensions que la TUI opencode ne connaît
pas : la **casquette** (par session) et le **WP en cours** (par chantier) — en
complément de ce qu'opencode affiche déjà nativement dans la ligne sous la zone
prompt (mode `plan`/`build`, agent, modèle/variant) via le slot
**`prompt.footer.status`** (les contributions apparaissent après les indicateurs
de santé, avant la version — **sans remplacer** la ligne existante).

## Ce que le plugin doit faire

1. **Activité conditionnelle** : au chargement, chercher `_meta/` depuis le
   dossier de la session **vers le haut** (découverte type opencode, comme les
   `opencode.json` imbriqués). Pas de `_meta/` → **inerte** (sessions hors
   assistant : second-cerveau, projet-personnel-13, … = zéro changement visible).
   `session_move` → ré-évaluer.
2. **Rendu** : `slot({ append: "prompt.footer.status", render: ({ sessionID }) => … })`
   → ex. `· as BM · WP-0062` ; lire le dossier courant (contexte) pour le token
   chantier si affiché.
3. **Réactivité** : `fs.watch` sur le fichier d'état → ré-affichage immédiat
   quand l'assistant pivote (la casquette change en cours de session).

## Qui écrit quoi (séparation stricte)

| Token | Source | Mécanisme |
|---|---|---|
| `[plan]`/`[build]` · agent · modèle/variant | opencode | affiché **nativement** — rien à faire |
| `[chantier]` (nom) | le dossier de la session | lisible (`context.location.directory`) |
| `[as BM]` (casquette) | **l'assistant** (état sémantique, par **session**) | l'assistant écrit le fichier d'état à chaque pivot (dédution confirmée WP-0034 / déclaration) |
| `[WP-xxx]` (WP en cours) | **l'assistant** (par **chantier**) | idem ; pré-remplissable depuis la fiche du chantier |

**Fichier d'état** : `_meta/etat-session.json` — **indexé par sessionID**
`{ sessionID: { casquette, casquette_source, wp, mis_a_jour } }` : la casquette
est par **session** (qui je suis ICI), le WP par **chantier** (dernier en cours)
— un fichier, deux granularités, pas de fuite entre sessions.

## Décisions prises (28/11)

- **Plugin global** `~/.config/opencode/plugins/` (harness, transverse — pas
  déployé par `sync`) ; ~30-80 lignes, paquet opencode.
- **`_meta/etat-session.json` gitignoré** (la casquette est personnelle ;
  l'environnement géré est partagé).
- Le **protocole d'écriture** (QUAND l'assistant update la casquette/WP : à
  chaque décision, à chaque ouverture de session, à chaque bascule de WP) vit
  dans le **kit** (protocole `AGENT-projet.md` / section dédiée) — le plugin est
  **lecteur pur**, l'assistant est l'unique écrivain.

## Points à trancher

- Format exact du fichier d'état (YAML vs JSON — JSON retenu, `fs.watch` simple).
- Le token `[chantier]` est-il affiché (le nom du dossier est souvent déjà
  évident) ou seulement `[as BM] [WP-xxx]` ?
- Fallback quand le fichier d'état n'existe pas encore (session première,
  casquette non déduite) : rien afficher ou `[as ?]` ?

## Critères de réalisation

- [ ] Dans un chantier assisté : la ligne du footer affiche `· as <casquette> · WP-<id>` — visible **en permanence**, pas seulement à chaque réponse
- [ ] Pivot de casquette en session → la barre change **immédiatement** (fs.watch)
- [ ] Hors assistant (pas de `_meta/`) : zéro rendu, zéro impact
- [ ] `session_move` vers un autre chantier → la barre suit
- [ ] Compatibilité **Herdr** vérifiée (le plugin et l'intégration Herdr cohabitent sur la même ligne)
- [ ] Le protocole d'écriture est tracé dans le kit (AGENT-projet.md) + le plugin est testé dans le bundle ET dans un chantier mince

## Notes

- **Attache** : WP-0062 (le modèle de dimensions est la **source de vérité** des
  tokens affichés — la barre matérialise la dimension casquette + le suivi WP).
- **API** : `context.ui.slot({ append: "prompt.footer.status", … })` — la
  contribution s'insère **dans** la ligne de statut native (mode/agent/modèle)
  sans la remplacer ; le render reçoit `{ sessionID, width }`.
- **Charge** : le plugin se **no-op** si `_meta/` n'est pas trouvé (la
  découverte coûte un `readdir` remontant — à borner, ex. 5 niveaux ou stop au
  root).
