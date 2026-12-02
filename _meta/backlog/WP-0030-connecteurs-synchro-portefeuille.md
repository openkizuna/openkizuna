---
wp_id: WP-0030
titre: "Connecteurs de synchronisation avec le portefeuille (lieu master)"
statut: a-faire
priorite: basse
phase: Planification
roles: [cp]
sp_id: ""
op_id: "487905"
source: "session du 09/11/2026 — verbatim : « Je peux pointer l'endroit de gestion master de ce portefeuille. On tentera de proposer des connecteurs de synchronisation avec ce portefeuille. »"
créé: 2026-11-09
mis_a_jour: 2026-11-09 (tracé)
op_id_doublon: []
op_id_closed: []
op_url: https://projet.example.org/work_packages/487905
op_type: "? (?)"
op_statut: "?"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
---

# WP-0030 — Connecteurs de synchronisation portefeuille

## Objectif
Proposer des **connecteurs de synchronisation** entre l'assistant et le **lieu de
gestion « master »** d'un portefeuille (pointé dans WP-0029). La synchro est à
**proposer**, pas imposée.

## Critères de réalisation
- [ ] Un connecteur lit le portefeuille master (**identification**, pas gestion)
- [ ] Synchro **proposée** (l'utilisateur décide), pas automatique par défaut
- [ ] Direction / rythme de la synchro définis (pull ? push ? brouillon → validation)

## Ouvert (à trancher)
- Quels outils « master » cibler en premier (OpenProject ? autre) ?
- Synchro en **lecture seule** (on identifie) vs bidirectionnelle ?
- Fréquence / déclencheur (à la demande, récurrent) ?

## Notes
- Dépend de WP-0029 (le pointeur « master »).
- **29/11** : le « lieu master » prend la sémantique de l'**owner** du chantier (décisions + budget, unique) — les connecteurs de synchro visent donc **l'owner** ; l'identification (pour information) dans les autres portefeuilles reste hors synchro.
- Série « portefeuille » (WP-0028 → 0032) · voir **WP-0066** (portefeuille général au démarrage).
