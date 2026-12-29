---
wp_id: WP-0146
titre: "Annuaire de serveurs MCP externes — même mécanisme que WP-0145 (référencé pas copié + refresh par le tick)"
type: livrable
statut: a-faire
priorite: basse
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 30/12/2026 — décision « go » sur la liste en attente ; même demande que WP-0145 étendue aux MCP (le design « annuaire skills/MCP » le couplait)"
créé: 2026-12-30
mis_a_jour: "2026-12-30 — tracé"
---

# WP-0146 — L'annuaire de serveurs MCP externes

## Objectif

Étendre le mécanisme de l'annuaire de skills externes (WP-0145) aux
**serveurs MCP** : un serveur MCP externe (un repo git avec sa config de
serveur) **référencé pas copié** dans le projet, installé dans le cache
machine, **référé** dans la section `mcp` de `opencode.json`, rafraîchi
par le tick (WP-0133).

## Le mécanisme (reprenant WP-0145)

- **La clé de config** : `mcp = <liste>` dans la config machine
  (`.openkizuna.config`) — chaque entrée : une **git URL** (+ `@ ref`
  pour pinner) — même pattern que `modules` et `skills`.
- **La résolution** : clone/checkout dans le cache machine
  (`~/.config/openkizuna/mcp/<nom>/`) — annonce + confirmation, zéro
  écrasement.
- **Le rattachement** : `sync`/`bootstrap` **ajoutent** l'entrée du
  serveur dans la section `mcp` de `opencode.json` (la commande de
  lancement + l'environnement déclarés dans le repo du serveur) —
  **jamais de copie** du contenu.
- **Le refresh** : la même tâche de tick (WP-0133) que WP-0145 couvre
  les deux caches (skills + mcp).

## Critères de réalisation

- [ ] **Le contrat du repo MCP externe** : ce que le repo doit porter
      (le serveur + sa déclaration : `mcp.name`, `mcp.command`,
      `mcp.env` — ou un `mcp.md` descripteur, à trancher à l'exécution —
      cohérence avec `module.md` WP-0114 à vérifier).
- [ ] **Le 1ᵉʳ slot** : un serveur MCP réel à installer via ce
      mécanisme (à choisir à l'exécution — les serveurs de la config
      actuelle du kit sont candidats).
- [ ] **La config** : `mcp = <git URLs>` — dégradation : absent/vide =
      comportement actuel — **zéro breaking**.
- [ ] **Le panneau** : « Gérer les MCP » dans `configure` (WP-0101) —
      liste les serveurs externes installés (repo, ref, état).
- [ ] **Le tick** : le refresh dans la file (WP-0133) — annonce des
      versions en attente.
- [ ] **Tests** : sandbox — un serveur MCP externe installé +
      `opencode.json` pointe le cache + le serveur démarre.

## Notes

- **Dépendance** : WP-0145 (le mécanisme de base — ce WP en est
  l'extension MCP).
- **Priorité basse** : le couplage « skills/MCP » venait du design
  initial ; le cas déclencheur (N-042) est une **skill**
  (`op-standup`), pas un MCP — le MCP suit quand le 1ᵉʳ serveur externe
  réellement demandé arrive.
- **Affinités** : WP-0145 (le mécanisme) · WP-0115 (le registre de
  modules) · WP-0133 (le tick — le refresh).
