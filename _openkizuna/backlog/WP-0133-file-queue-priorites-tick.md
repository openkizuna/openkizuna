---
wp_id: WP-0133
titre: "Tick de fond v1 — file de tâches fichier + priorités déterministes (expérience 12 min)"
type: amelioration
statut: a-faire
priorite: haute
phase: Execution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 25/12 : expérience automation OpenCode V2 sur le VPS (`every: 12 minutes`, 1 WP par tick) — 36 WPs de skills posés dans les 18 modules, 4 livrés à la main, 32 restants ; remplace le bloc libre de `09 scratch/ne-pas-toucher-document-pour-taches-de-fond.md.donteditmanually` pour le périmètre code"
créé: 2026-12-25
mis_a_jour: "2026-12-29 — **renuméroté WP-0128 → WP-0133** (collision de numéro avec `WP-0128-menu-annonce…`, décision 29/12 « renum ») ; 2026-12-25 — tracé (prototypé en direct par l'automation 12 min)"
---

# WP-0133 — Tick de fond v1 : file fichier + priorités

## Objectif

Formaliser le **mécanisme de file de tâches déterministe** qui fait avancer les WPs de
développement des modules sans session interactive : **1 ticket = 1 livrable**, reprise
propre, priorité explicite, traçabilité et idempotence — sans dépendre d'un broker.

## Critères de réalisation

- [ ] **File = les WPs eux-mêmes** (`_openkizuna/backlog/WP-*.md`, champ `statut` +
      `priorite`) : pas de liste dupliquée ; ajouter un WP = ajouter une tâche, clore un WP =
      retirer de la file.
- [ ] **Ordre déterministe** : `priorite` (`haute` > `moyenne` > `basse`) → ordre de
      `modules.json` → `mise-en-place` avant `definition-des-roles` → numéro `WP-NNNN`.
      Passer un WP en `haute` le fait remonter immédiatement.
- [ ] **Verrou naturel** : `statut: fait` = déjà traité (jamais refait) ; le WP reste
      `a-faire` **jusqu'au push réussi** (évite un état « fait » non poussé).
- [ ] **État léger** : 1 fichier d'état JSON par périmètre (dernier WP traité, date,
      résultat push, compteur) + journal append-only des runs — zéro secret, zéro chemin
      machine durci dans les fichiers versionnés.
- [ ] **Portabilité** : le même mécanisme fonctionne pour d'autres backlogs (core, modules,
      projets) — documenté dans `docs/` ou `_openkizuna/backlog/README.md` (section « File »).
- [ ] **Expérience 25/12** : vérifier sur les 32 WPs restants (automation `every: 12 minutes`,
      expire 24 h) → taux de réussite, doublons = 0, conflits Drive = 0.

## Notes

- **Décision « démarrer simple »** (porteur 25/12) : pas de broker pour commencer ; MQTT /
  NATS / SQLite sont étudiés séparément dans WP-0134.
- Le bloc `[OKIZ]` de `09 scratch/ne-pas-toucher-document-pour-taches-de-fond.md.donteditmanually`
  reste le miroir lisible côté coffre (état + consignes), pas la source de vérité.
- **Casquette** : cp.
