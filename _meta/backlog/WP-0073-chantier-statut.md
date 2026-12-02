---
wp_id: WP-0073
titre: "Affichage de la progression du chantier — /chantier-statut (documentation · livrables · gestion) en ASCII-art/Markdown, terminal, déterministe"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-240"
source: "session du 30/11/2026 — verbatim utilisateur : « nouveau WP : créer un petit affichage de la progression du chantier * en terme de documentation * en terme de livrables * en terme de traitement des éléments de gestion — une commande /chantier-statut affiche ces informations (en asciiart/markdown) »"
créé: 2026-11-30
mis_a_jour: "2026-11-30 (tracé — idée de l'utilisateur ; 3 volets + commande, pas encore tranchée (grille ASCII exacte / sources précises / emplacement du slash)) (miroir CSV 02/12)"
op_id_doublon: [PROJET-99, PROJET-168]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-240
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487946"
---

# WP-0073 — L'affichage de la progression du chantier (`/chantier-statut`)

## Objectif

Une **commande** (native déterministe + slash-commande pont) qui affiche, **en
ASCII-art / Markdown dans le terminal**, la **progression du chantier** sous **3 volets** :
**documentation**, **livrables**, **gestion**. Un « petit affichage » — léger, immédiat,
sans exécution lourde : on lit l'état du chantier en un coup d'œil.

> **Positionnement** (3 vues du même état, du plus léger au plus riche) :
> - **`/assistant-menu` (WP-0039)** = l'état **d'abord** + les **actions** à envisager
> - **`/chantier-statut` (WP-0073, CE WP)** = l'état **seul**, sous 3 volets, **compact**
> - **site statique (WP-0072)** = le même état en **galerie web** riche (bonus)
> Les 3 lisent **la même source de vérité** (le Markdown du chantier) — pas de 3ᵉ vérité.

## Les 3 volets (verbatim de l'utilisateur)

| Volet | Ce qu'il montre (progression) | Source de vérité |
|---|---|---|
| **1. Documentation** | les artefacts de méthode (PM²) **par phase** : remplissage de chacun (sections remplies / `[À confirmer]` restants / `statut` fait·en cours·à remplir) | frontmatter + corps des artefacts de la **méthode active** (PM² aujourd'hui) — la liste des artefacts **vient de la méthode** (règle 27/11), pas codée en dur |
| **2. Livrables** | les **livrables réels** du chantier (ce qu'il livre) : leur avancement (ex. le kit = le code + docs ; un projet client = ses livrables) | la déclaration des livrables du chantier (frontmatter / `projet.md`) + **git** (commits, état) comme preuve d'avancement |
| **3. Gestion** | le **traitement des éléments de gestion** : WPs (fait / en cours / à faire / bloqué) · journal des échanges (draft / prêt / traité) · décisions (consignées) · risques (identifiés / **réponse posée**?) · changements de périmètre · `[À confirmer]` **global** | `_meta/backlog/` · `journal-echanges.md` · `decisions.md` · PM2-13 (risques) · PM2-12/21 (changements) · compte `[À confirmer]` transversal |

> Le volet **Gestion** est le plus « vivant » : il met en lumière la **dette de traitement**
> (questions en attente, risques sans réponse, `[À confirmer]`) — c'est l'« état des
> choses » au sens PM², pas juste l'avancement.

## Forme de l'affichage (ASCII-art / Markdown)

Compact, lisible en terminal, **barres de progression** + compteurs. Esquisse (à trancher) :

```
┌─ CHANTIER : assistant-projet-pm2 ──────────────────────┐
│ phase: Lancement · gate: RfP (non vert) · méthode: PM² │
├─ DOC ──────────────────────────────────────────────────┤
│ PM2-01 demande   [██████████] 100%  0⚠   fait         │
│ PM2-02 business  [████████░░]  90%  2⚠   en cours     │
│ PM2-03 charte    [███████░░░]  80%  1⚠   en cours     │
├─ LIVRABLES ────────────────────────────────────────────┤
│ kit (code+docs)   [██████░░░░] 47 commits             │
├─ GESTION ──────────────────────────────────────────────┤
│ WPs        69 fait / 3 en cours / 0 bloqué            │
│ journal    5 draft · 0 prêt · 16 traité               │
│ risques    2 identifiés · 1 réponse posée             │
│ [À confirmer] GLOBAL : 7                              │
└────────────────────────────────────────────────────────┘
```

- **Markdown** (pas que ASCII) : les barres `[██░]` + `⚠` restent lisibles en Markdown
  (Obsidian / terminal). Option : sortie « Markdown brut » (`--md`) pour coller dans un doc.

## Critères de réalisation

- [ ] **Commande native** `assistant chantier-statut` (PS + bash, parité) : lit le Markdown
      du chantier → affiche les 3 volets — **déterministe** (même état = même sortie, testable)
- [ ] **Slash-commande** `/chantier-statut` (pont mince, comme `/assistant-menu` WP-0039) —
      nom à trancher (`/chantier-statut` vs `/ap-chantier-statut` — le schéma WP-0023)
- [ ] **Volet Documentation** : les artefacts de la **méthode active** (catalogue lu du
      référentiel — règle 27/11, pas codé) + remplissage (sections / `[À confirmer]` /
      `statut`) — **agnostique de méthode** (PM² aujourd'hui, PfM²/Scrum demain)
- [ ] **Volet Livrables** : les livrables déclarés du chantier + preuve d'avancement (git
      commits / `statut`) — **détecté** (1 chantier = 1 façon de compter), pas codé en dur
- [ ] **Volet Gestion** : WPs · journal · décisions · risques (+ réponse?) · changements ·
      `[À confirmer]` **global** — compteurs + le **⚠** sur ce qui attend un traitement
- [ ] **Zéro IA** (règle machine : IA vs automatisation) — lecture déterministe, reproductible
- [ ] **Léger** : pas de build, pas de serveur — 1 passe dans le terminal (contraire du
  site WP-0072) ; < 1 s sur un chantier moyen
- [ ] Parité PS + bash, fichiers en LF, tests sandbox

## Notes

- **Famille** : WP-0039 (`menu` = état + actions — `/chantier-statut` = l'état **seul**,
  3 volets) · WP-0072 (site statique = la version **riche** du même état) · WP-0065 (barre
  de statut de session — le **footer**, vs ce WP = la **vue complète**) · WP-0045 (les
  artefacts = lu de la **méthode**, pas codé).
- **Réutilisation** : la lecture d'état (compte `[À confirmer]`, statut des artefacts,
  WPs, journal, risques) est **partagée** avec `menu` (WP-0039) — **1 seul lecteur d'état**,
  3 sorties (menu / chantier-statut / site). Éviter 3 lecteurs qui driftent.
- **Étendue** : **1 chantier** (ce que le slash pointe, ou le chantier courant) ; la version
  **portefeuille** (les 29 chantiers en 1 vue) = le futur « dashboard portefeuille »
  (hors périmètre ici, cf WP-0072).
- **Idée, pas décision** : la **grille ASCII exacte**, les **sources précises** de chaque
  compteur, et l'**emplacement/nom du slash** sont **à trancher** avant en-cours —
  la granularité dira probablement « 1 lecteur d'état + 3 formateurs de volet ».
