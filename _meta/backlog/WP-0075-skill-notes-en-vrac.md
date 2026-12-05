---
wp_id: WP-0075
titre: "Skill ap-notes-en-vrac — le skill comportemental du backlog de notes (dispatch, classement, cycle de vie, routage note→WP)"
type: livrable
statut: en-cours
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-242"
source: "session du 02/12/2026 — verbatim utilisateur : « traite les notes en vrac dans le backlog … il fautrait un agent ou un skill qui explique comment faire, si tu ne le trouve pas on le refabrique » + N-002 (01/12, le skill de classement — matière source)"
créé: 2026-12-02
mis_a_jour: "2026-12-02 (miroir CSV 02/12)"
op_id_doublon: [PROJET-170]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-242
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487948"
---

# WP-0075 — Skill ap-notes-en-vrac (le protocole du backlog de notes)

## Objectif

Un skill opencode **comportemental** qui documente le **fonctionnement du backlog
« notes en vrac »** (règle posée par l'utilisateur le 01/12) : dispatch du journal
quotidien en notes individuelles, classement via les registres (categorie/statut/
tag), cycle de vie, routage note → WP. L'IA (ou l'humain) suit le protocole sans
re-découvrir les règles à chaque session.

## Critères de réalisation

- [x] **Recherche d'existant** (02/12) : 42 skills `ap-*` du bundle examinées —
      **aucun** ne couvre le protocole des notes en vrac → « on le refabrique ».
- [x] **Skill créé** `.opencode/skills/ap-notes-en-vrac/SKILL.md` — comportemental,
      hors générateur `tools/gen_skills.py` (pattern `ap-convergence-perso`).
- [x] **Protocole complet** : les 3 types de notes · dispatch (`----` = 1 prompt,
      contenu verbatim + lien retour dans le journal, zéro écrasement) · classement
      (registres `categorie`/`statut`/`tag` — l'IA propose, jamais invente :
      proposition = 1 ligne `[À confirmer]` dans le registre) · cycle de vie
      `nouvelle → classée → (en-cours →) traitée/ecart` (qui change le tag) ·
      lecture réduite (statut → tags → corps).
- [x] **Nommage + frontmatter** : `AAAA-MM-JJ-NN-slug-court.md` (NN stable du jour,
      N-NNN global stable) + frontmatter note `note · categorie · statut · tags ·
      wp · source · date · mis_a_jour` + registres.
- [x] **Règle automation vs IA** (N-002) : déterministe (découpe, fichiers,
      frontmatter, liens, compteurs) = **commande native** (à faire au moteur) /
      jugement (catégorisation, analyse, routage) = l'IA — en attendant, l'IA fait
      le mécanique à la main en respectant le protocole.
- [ ] **Périmètre tranché vs N-002** : le skill actuel = **resserré** au backlog de
      notes en vrac ; N-002 demandait aussi **dossiers / frontmatter / nommage du
      kit global** → élargir ce skill ou WP séparé ? `[À confirmer]`
- [ ] **Validation utilisateur** : lecture du skill + 1 passe de traitement réelle
      avec (la passe 02/12 a été faite **à la main**, protocole respecté).
- [ ] **Commande native** : le mécanique du dispatch dans `assistant.ps1`/`.sh` —
      ou explicitement laissé à l'IA `[À trancher]`.

## Notes

- **Matière source** : `notes en vrac/README.md` + registres `categorie.md` ·
  `statut.md` · `tag.md` (le skill **réfère** aux registres, il ne les duplique pas
  — un changement de règle se fait dans le registre).
- **Affinités** : N-001 (règle posée 01/12) · N-002 (le skill de classement — le
  besoin d'origine) · N-013 (marquage des 3 origines — section `[À confirmer]` du
  skill) · WP-0050 (le pattern skill) · `ap-convergence-perso` (pattern
  comportemental hors générateur).
- **Preuve de la passe 02/12** : les 2 points ajoutés « pour une passe ultérieure »
  dans le journal `2026-12-01.md` → dispatchés **N-012** (IA vs gestionnaire : qui
  prend en charge quoi — posture, rattachée famille N-011 / WP-0062-0064) +
  **N-013** (marquage 3 origines humain/IA/fruit de l'échange + forme blocs `-----`
  sous la note / marqueur inline `oc_task:` `[À confirmer]` — convention,
  rattachée ce WP).
