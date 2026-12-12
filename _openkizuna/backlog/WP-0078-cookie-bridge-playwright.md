---
wp_id: WP-0078
titre: "op_sync plugin — cookie bridge Playwright (profil navigateur persistant, cookie frais à la demande)"
type: amelioration
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-245"
source: "question utilisateur 02/12 : « playwright pourrait être utile pour le plugin sync ? » — position IA : pour, en optionnel, après stabilisation du v0.2"
créé: 2026-12-02
mis_a_jour: "2026-12-04"
op_id_num: "487951"
op_id_doublon: []
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-245
op_type: "? (?)"
op_statut: "?"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
---

# WP-0078 — Cookie bridge Playwright (optionnel, plugin)

## Objectif

Éliminer la friction du cookie SSO manuel (« copier dans la minute ») via un
**bridge Playwright optionnel** : un profil navigateur dédié où l'utilisateur se
connecte **une fois** à l'instance (SSO), puis l'outil y relit un cookie
**frais à chaque passe** — zéro copie manuelle.

## Critères de réalisation

- [ ] **Design — chaîne de fallback du cookie** : `--cookie` (arg) > env
      `OP_SSO_COOKIE` > fichier de secrets (si valide) > **bridge Playwright**
      (si installé + profil validé) > prompt interactif. Le **core reste
      stdlib** : Playwright = import optionnel (try/except), jamais requis.
- [ ] **Profil persistant** : 1ʳᵉ exécution = navigateur visible, l'humain fait
      le login SSO une fois, le profil est conservé (chemin dédié, hors git) ;
      passes suivantes = headless (ou headed si la passerelle APM bloque le
      headless) → `context.cookies()` → cookie frais → passe de sync dans la
      foulée.
- [ ] **Reprise** : si la session APM meurt en cours de passe, le bridge
      re-tire un cookie du profil (le SSO du profil est encore valide) — il
      remplace le prompt dans la boucle de reprise de `main()`.
- [ ] **Forme de la commande** : `op_sync cookie` (tire + mémorise le cookie
      dans le fichier de secrets) et/ou `--auto-cookie` (tout-en-un) — à
      trancher au build.
- [ ] README : section « cookie bridge (optionnel) » + installation
      (`pip install playwright` + navigateur) + dépannage (APM bloque headless
      → headed ; profil verrouillé → fermer l'autre instance sur ce profil).
- [ ] **Hors périmètre** : ne PAS lire le profil Chrome réel de l'utilisateur
      (chiffrement DPAPI + app-bound encryption depuis Chrome 127 = fragile /
      cassé) — profil dédié uniquement.

## Notes

- **Pourquoi Playwright** : le problème exact = « le navigateur a la session,
  le script ne l'a pas » ; un profil persistant dédié est la route robuste
  (`context.cookies()` propre, sans DPAPI).
- **Ce que ça ne fait PAS** : ne répare pas la racine (session APM trop courte
  pour l'API) = la question à l'administrateur de votre organisation reste posée (restant de WP-0074) ;
  ne sert pas aux tests sandbox (le mock local suffit).
- **Utilitaire secondaire** : vérifier en UI (page du projet 1234) ce que la
  lecture API « voit » — cross-check des bugs « lecture aveugle » type
  incident 3×72 (02/12).
- **Affinités** : WP-0074 (l'outil + le prompt cookie actuel) · WP-0077
  (généralisation du pattern — le bridge cookie est réutilisable pour tout
  outillage SSO : Jira, Planner…) · README `tools/op_sync/` § mode burst.
- **À trancher au build** : le bridge vit dans `tools/op_sync/` (1 script
  optionnel de plus) ou dans un mini-dossier `tools/op_cookie/` séparé (plus
  propre pour le découpage plugin).
