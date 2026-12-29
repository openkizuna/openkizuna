---
wp_id: WP-0135
titre: "Tick de fond — garde-fous anti-concurrence, retry push et observation des runs"
type: amelioration
statut: a-faire
priorite: moyenne
phase: Execution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 25/12 : retour d'expérience de l'automation `every: 12 minutes` (WPs 0133/0134) + incident `fusermount3 -u -z` (cache VFS non flushé) + diffs CRLF des copies Synology Drive"
créé: 2026-12-25
mis_a_jour: "2026-12-29 — **renuméroté WP-0130 → WP-0135** (regroupement du track tick en 0133/0134/0135, décision 29/12 « renum ») ; 2026-12-25 — tracé"
---

# WP-0135 — Garde-fous du tick automatique

## Objectif

Rendre le tick **sûr sans surveillance** : pas de doublon, pas de commit de pollution CRLF,
pas d'état « fait » non poussé, et visibilité sur chaque exécution.

## Critères de réalisation

- [ ] **Ordre des opérations sûr** : créer la skill → `git add` **explicite** des fichiers
      du ticket → commit → `git push` → vérifier `local == origin/master` → **alors** passer
      le WP en `fait` → synchro Drive (`rclone copyto`) → maj du bloc `[OKIZ]`.
- [ ] **Anti-doublon** : avant création, vérifier que `skills/ap-<préfixe>-<slug>/SKILL.md`
      n'existe pas ; si présent sans WP `fait`, reprendre sans réécrire.
- [ ] **Politique CRLF** : ne jamais `git add -A` dans un clone issu de Synology Drive
      (retours à la ligne Windows + éditions locales non poussées) ; documenter la règle.
- [ ] **Écriture NAS** : ne pas utiliser `fusermount3 -u -z` sur un montage rw (risque de
      tuer le daemon avant upload du cache VFS) → `rclone copyto` direct + vérification
      `rclone cat`.
- [ ] **Observation** : 1 ligne JSON par run (horodatage, `wp_id`, module, résultat,
      durée, SHA du commit, erreur éventuelle) + arrêt propre (`done: true`) quand la file
      est vide ou à expiration.
- [ ] **Alerte** : si 2 échecs consécutifs → pause de l'automation + signal au porteur
      (ne pas boucler indéfiniment sur une erreur).

## Notes

- Le montage NAS et le PAT sont déjà en place sur le VPS ; ce WP formalise les garde-fous
  appris en conditions réelles le 25/12.
- **Casquette** : cp.
