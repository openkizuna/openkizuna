---
wp_id: WP-0117
titre: "L'entrée du kit : nom openkizuna + structure (2 fichiers vs 1 + option configure) + pagination du menu"
statut: a-faire
priorite: moyenne
type: amelioration
phase: Suivi-Controle
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 14/12/2026 — clarification verbatim (transcription) : « deux fichiers de démarrage, deux shells — un pour la configuration de l'écosystème et un pour l'utiliser ; pour l'utiliser ça devrait être openkizuna et pas kizuna ; la configuration = le même outil avec une option pour configurer, mais j'imagine bien un script de type configure qui met en évidence cet appel ; l'alternative = ne plus avoir qu'un seul outil à la racine et une option configure ; derrière ça va chercher dans un sous-répertoire le script dédié à l'activité ; la configuration = menu dynamique avec beaucoup de paginations — un écran, pas un long défilement »"
créé: 2026-12-14
mis_a_jour: "2026-12-15 (TRANCHE PARTIELLE 15/12 — note quotidienne + réponses aux 6 questions du plan, journal 037 traité : Q1 confirmée = `openkizuna` + raccourci `okiz` + moteur en `lib/` · Q4 confirmée + ÉLARGIE = pagination + boucle complète transverse à TOUS les menus (D7) · Q2 partiellement tranchée (façade `configure` conservée, 2 fichiers vs 1+option resté ouvert) · Q3 inchangé (install = alias) — le périmètre s'étend aux templates bootstrap ; voir WP-0118/0120/0121 pour les WPs enfants)"
---

# WP-0117 — L'entrée du kit : nom + structure + pagination

## Objectif

Unifier et **nommer l'entrée** du kit : **`openkizuna`** (le nom produit tranché 11/12,
journal 023) pour **utiliser** l'outil, la **configuration** en option ou en façade
séparée, et le moteur **poussé en sous-répertoire** — avec la **pagination du menu de
configuration** comme critère (un écran, pas un long défilement).

## État du terrain (vérifié 14/12 — preuve, pas invention)

| Élément | État |
|---|---|
| Scripts à la racine | **5** : `kizuna.ps1` · `kizuna.sh` (le moteur) · `configure.ps1` · `configure.sh` (le portail WP-0101) · `install.ps1` (+ `install.sh` / `install-windows.ps1` à inventorier) |
| Le moteur `kizuna.*` | 12 `Cmd-*` (scan/statut/new/add/liste/sync/update/bootstrap/modules/remark/commence/menu/journal-watch) + wizard `Ask-*` paginés |
| `configure` | portail 11 panneaux (WP-0101), **délègue** au wizard machine + `kizuna` — ne réimplémente rien |
| Nommage d'entrée | déjà une bascule : journal 030 (10/12) — `install` à l'abandon en entrée, **alias** de `configure` (WP-0108, a-faire) |
| Nom produit | **openkizuna** tranché 11/12 (journal 023) — mais le moteur s'appelle encore `kizuna.*` |

## Décisions à trancher (question → journal 037 — TRANCHE 15/12)

1. **Nom de l'outil d'utilisation** : ✅ **TRANCHÉ 15/12** — `openkizuna.ps1`/`.sh` à la
   racine **+ le raccourci `okiz`** (verbatim 15/12 : « à la racine j'ai un seul
   executable : openkizuna, et son raccourci okiz ») ; le moteur `kizuna.*` → **sous-
   répertoire `lib/`** (délégation) — `kizuna.*` reste valide le temps de la migration
   (pattern zéro-breaking 11/12). **Précision 15/12 (question 4 du plan)** : `lib/`
   = l'**installation openkizuna** (l'outil) ; dans un **workspace**, le lanceur mince
   reste à la **racine** + le kit vit dans `_openkizuna/` (feeling validé : « pour moins
   polluer »).
2. **La configuration** : 🟠 **partiellement tranché 15/12** — la façade **`configure`**
   est **conservée** (décision 10/12) ; la question « 2 fichiers vs 1 fichier + option »
   reste ouverte (la note 15/12 impose l'entrée **unique** `okiz` — `configure` devient
   probablement une **commande** d'`okiz`, façade mince — à trancher au prototype ;
   N-046 P1).
3. **`install`** : inchangé — à l'abandon en entrée (alias de `configure`, décision 10/12)
   ; l'inventaire des 3 fichiers `install*` se fait dans l'exécution de ce WP.
4. **La pagination** : ✅ **TRANCHÉ + ÉLARGI 15/12** — **pagination (1 écran) + boucle
   complète** (`clear → état → menu → choix → explication → action → résultat → retour
   menu`) = **contrat transverse à TOUS les menus** (bootstrap, wizard machine, portail
   `configure`, menus globaux/workspace) — décisions 15/12 (D7) ; le périmètre du WP
   s'étend au **contrat de boucle** (pas seulement la pagination).

> **Note 15/12 — les WPs enfants de ce WP** : **WP-0118** (bootstrap v2 — le contrat de
> boucle appliqué au bootstrap + le vocabulaire + le harness slot) · **WP-0120**
> (first-config — la 1ʳᵉ exécution + la config MD + la cascade) · **WP-0121** (les menus
> global + workspace v2) · **WP-0122** (le rattrapage des 24 workspaces aux normes 15/12).
> Ce WP (0117) = **l'entrée `okiz` + `lib/`** (le squelette structurel) — le périmètre
> « réécriture complète » est porté par les WPs enfants.

## Périmètre (à détailler après tranchage)

- [ ] Renommage / restructuration des scripts (compat zéro-breaking : les noms anciens
      restent valides le temps de la migration — pattern journal 023)
- [ ] Le moteur dans un sous-répertoire (les scripts de la racine = **façades minces**
      qui déléguent)
- [ ] Le menu de configuration : **pagination** (1 écran, pas de long défilement) —
      lien WP-0107 (wizard pagination, en cours)
- [ ] Parité PS + bash ; mise à jour des références (docs, READMEs, lanceurs de projets)

## Notes

- Dépend : le tranchage du **journal 037** (les 4 questions ci-dessus).
- Intersections : **WP-0108** (l'alias `install` → `configure`) · **WP-0107** (wizard
  pagination) · **WP-0101** (le portail `configure`) · **WP-0063** (le renommage —
  déjà exécuté côté contenu, reste la racine) · **journal 023/030** (l'historique des noms).
