---
wp_id: WP-0094
titre: "Utilisation de l'interface web opencode pour faciliter l'adoption des réfractaires à la console"
type: livrable
statut: a-faire
priorite: moyenne
phase: Execution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 04/12/2026 — découverte de la web UI opencode ; constat : plus user-friendly que le TUI, notamment la lecture des sessions/groupes de projets ; atout pour les réfractaires à la console (liens avec Risk 2 « trop geek » PM2-03 §5)"
créé: 2026-12-04
mis_a_jour: "2026-12-04"
---

# WP-0094 — Interface web opencode : lever le frein « console » à l'adoption

> **P1 (moyenne)** — adoption. La **web UI d'opencode** (même serveur, même sessions) est
> **plus lisible** que le TUI : sessions groupées, historique par dossier, navigation
> sans terminal. C'est un **levier d'adoption** pour les profils **réfractaires à la
> console** (écho direct du **Risk 2 « trop geek »** — PM2-03 §5).

## Objectif
Intégrer l'**interface web** opencode (`opencode pair` → lien/QR → navigateur) dans le kit
comme **mode d'accès de premier niveau** pour les non-techniciens, au même titre que le
TUI et les modes d'utilisation existants (WP-0026 trois modes).

## Sous-risque identifié (04/12) — levé par le lanceur
« Démarrer » reste un geste geek (`opencode pair` dans un terminal) → **lanceur 1-clic** :
`assistant-web.ps1`/`.sh` (convention kit, parité Windows/Linux) qui exécute `opencode pair`,
capture le lien signé (valide 5 min — d'où le script, un simple raccourci vers l'URL ne
signerait pas la session) et l'ouvre dans le navigateur. **+ icône bureau** (raccourci
vers le script) = entrée sans terminal pour les réfractaires.

## Critères de réalisation
- [ ] **Doc** : section « Démarrer sans console » dans `doc/comment-commencer.md` (WP-0042) — `opencode pair`, lien, QR code, port par OS (Windows 28894 / autres 49374)
- [ ] **Lanceur 1-clic** : `assistant-web.ps1` + `assistant-web.sh` (pair → capture du lien → ouverture navigateur) + **icône bureau** documentée dans la doc d'installation
- [ ] **Script d'installation** : `install.ps1`/`.sh` (WP-0004) propose au choix **TUI** ou **web** comme mode d'accès par défaut (+ proposition de créer l'icône bureau)
- [ ] **README** : mention du mode web (README.md / README.fr.md — WP-0006)
- [ ] **Limites documentées** : le web UI est **local** par défaut (localhost) ; `--remote` (OpenTunnel) = option avancée, signalée comme tel
- [ ] **Démo** : capturer un parcours web UI (ouvrir une session existante, lire l'historique d'un projet) pour le kit de démo (WP-0002)

## Affinités
- **WP-0026** (trois modes d'utilisation) — le web est un **quatrième mode** ou une variante du mode « simple » ?
- **WP-0002** (commande démo) · **WP-0042** (doc « comment commencer ») · **WP-0004** (installation)
- **PM2-03 §5** — Risk 2 « trop geek » : ce WP est une **réponse concrète** au risque (outillage non bloquant pour les non-geeks)

## Notes
- **Découverte (04/12/2026)** : la web UI sert le **même serveur** que le TUI (sessions, contextes, config identiques) — **pas de couche supplémentaire** à maintenir, pas de conflit avec la règle GUARD (1 dossier = 1 contexte reste vrai).
- **Argument adoption** : « zéro terminal, un lien à ouvrir » — pertinent pour les challengers et les cas d'usage pitch (WP-0081).
- **À trancher** : le web UI présente-t-il les **mêmes commandes/skills** que le TUI ? (à vérifier lors de la mise en œuvre — sinon adapter la doc)
