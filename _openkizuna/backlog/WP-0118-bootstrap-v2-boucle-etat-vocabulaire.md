---
wp_id: WP-0118
titre: "Bootstrap v2 — la boucle complète (clear → état → menu → choix → explication → action → résultat → retour) + re-affichage de l'état + pagination 1 écran + vocabulaire (openkizuna / auxiliaire de gestion de votre activité / workspace) + harness = un slot"
statut: a-faire
priorite: haute
type: amelioration
phase: Suivi-Controle
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 15/12/2026 — feedback bootstrap (7 points) + note quotidienne 15/12 + décisions 15/12 (D4, D7, D8)"
créé: 2026-12-15
mis_a_jour: "2026-12-15"
---

# WP-0118 — Bootstrap v2 : la boucle + l'état + le vocabulaire + le harness slot

## Objectif

Réécrire le **template bootstrap** (`tools/templates/bootstrap-openkizuna.ps1` + `.sh`) selon les
décisions 15/12 — le bootstrap est le script de survie du workspace mince : il doit être
**lisible, autonome (sans le kit) et respectueux de la boucle**.

## Les critères de réalisation

- [ ] **La boucle complète** (D7) : `clear → état → menu → choix → explication → action →
      résultat → retour menu` — après **chaque** action, **re-clear + re-affichage de l'état
      (le NOUVEL état) + re-menu** (le feedback 15/12 point 1 : « il me redemande 0-4 sans me
      préciser le menu… il devrait me remontrer le nouvel état »).
- [ ] **Pagination** (D7) : 1 écran à la fois, jamais de long défilement (le feedback point 2
      — même principe que le wizard WP-0107).
- [ ] **L'explication avant l'action** : chaque entrée du menu s'ouvre sur le **panneau
      d'explication** (contexte + objectif + ce qui sera demandé + ce qui va se passer) avant
      la confirmation (le D6 pédagogie par défaut — le bootstrap le respecte en dur, c'est le
      script le plus « seul » de l'installation).
- [ ] **Le vocabulaire** (D1 + D8) : « **OpenKizuna, votre auxiliaire de gestion de votre
      activité** » (remplace « l'assistant de gestion de projet ») ; « **openkizuna** » (plus
      « assistant » comme nom) ; « **workspace** » (plus « projet/espace projet » dans
      l'affichage) ; la ligne `assistant_local` reste la **clé de config** (les clés
      techniques ne changent pas — l'affichage change).
- [ ] **Le harness = un slot** (D4) : l'affichage passe de 2 lignes parallèles
      (« opencode : present » + « harness : absent ») à **`harness : opencode (binaire
      présent/absent)`** + **`harness : opencode (déployé/absent dans le workspace)`** ;
      l'action « 4) opencode » est relabelée « 4) harness (opencode) » et son texte précise :
      « le bootstrap **met la couche IA EN PLACE** (binaire + `.opencode/` + `opencode.json`),
      **il ne la lance pas** — après : `opencode` dans le workspace » (le feedback point 7).
- [ ] **Parité PS + bash** (règle du kit) ; recette : projet mince vierge → pointer →
      **l'état re-s'affiche** → harness → retour menu, 1 écran, 0 erreur.
- [ ] **Le kit lui-même** : `bootstrap.ps1`/`.sh` à la racine du kit (le kit est un workspace
      comme un autre — le rapport résilience 14/12 « bootstrap absent à la racine » se referme
      avec lui) — ou la façade mince qui délègue, selon le tranchement de l'entrée (WP-0117).

## Notes

- **Bootstrap à la racine du kit — tranché session du 15/12 (passe B)** : ne PAS créer dans
  cette passe. Le tranchement de l'entrée (WP-0117 Q1, 15/12) = `openkizuna`/`okiz` à la
  racine + moteur en `lib/` — le squelette structurel est le périmètre de la **passe C**. Le
  bootstrap à la racine du kit (copie du template ou façade déléguant) se referme avec cette
  structure, dans la passe C. Le livrable de la passe B = le **template** seul.
- Le bootstrap tourne **SANS le kit** (c'est sa raison d'être chez un tiers) : les textes
  d'explication doivent donc **porter leur propre pédagogie** (pas de délégation au bundle).
- Dépend : D4/D7/D8 tranchées (15/12) · intersecte : **WP-0117** (l'entrée `okiz` + la
  pagination transverse) · **WP-0107** (le wizard machine — même contrat de boucle) ·
  **WP-0025** (le projet mince — le bootstrap est son contrat de survie) · **le rattrapage
  WP-0122** (les 24 workspaces porteront CE template).
