---
wp_id: WP-0060
titre: "L'agent déclenche `assistant new` (et `add`) lui-même — l'initialisation dans la démo"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-228"
source: "session du 27/11/2026 — journal-echanges 008, réponse utilisateur : « oui WP => new »"
créé: 2026-11-27
mis_a_jour: "2026-11-27 (miroir CSV 02/12)"
op_id_doublon: [PROJET-87, PROJET-156]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-228
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487934"
---

# WP-0060 — L'agent déclenche `assistant new` lui-même

## Objectif

Aujourd'hui, la création du projet (`assistant new <nom>`) est une action **humaine**
(PS/bash) — l'agent opencode ne la déclenche pas. Pour la démo (WP-0059, acte 5),
l'échéancier idéal est : le public dit *« on passe en initialisation »* → **l'agent
crée le projet** → on remplit. Tracer le mécanisme qui l'autorise proprement.

## Périmètre à trancher

- **Qui** : l'agent opencode (harness du projet/bundle) — via permission shell, via
  commande `/ap-*`, ou via un slash-command dédié.
- **Quoi** : `new <nom> [racine] [-doc]` en premier — `add <dossier>` est-il dans le
  même WP (même logique : action structurelle sur la data) ?
- **Sécurité** : la règle du kit = **jamais d'écrasement** — `new` refuse déjà si le
  dossier existe ; l'agent doit **annoncer** (nom + racine) et **demander confirmation**
  avant d'exécuter (cohérent avec le bootstrap qui « annonce + confirme avant chaque
  action »).
- **Déclencheur** : dans la démo, le verbe de transition (« on peut passer en
  initialisation selon PM² ») doit être **reconnu** par l'agent comme le signal.

## Critères de réalisation

- [ ] Déclencheur choisi (permission / commande / slash-command)
- [ ] `new` exécuté par l'agent dans la sandbox de la démo, sans erreur, annonce +
      confirmation avant exécution
- [ ] Règle anti-écrasement vérifiée (dossier existant → refus, l'humain tranche)
- [ ] `add` dans le périmètre (oui/non tranché)
- [ ] La démo WP-0059 (acte 5) tourne avec ce mécanisme (preuve)

## Notes

- **Lien WP-0059** : l'acte 5 de la démo en dépend.
- **Lien bootstrap** : le bootstrap du projet fait déjà « pointer / chercher / installer
  » en annonçant + confirmant — le même réflexe doit s'appliquer à `new`.
