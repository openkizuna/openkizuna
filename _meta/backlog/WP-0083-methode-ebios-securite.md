---
wp_id: WP-0083
titre: "Méthode EBIOS (EBIOS Risk Manager) — analyse des risques de sécurité (ANSSI) : dossier de méthode + référentiel (cadrage → menaces → arbres d'attaque → scénarios → cibles de sécurité → traitement)"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-250"
source: "session du 03/12/2026 — verbatim : « WP à ajouter : une méthode pour la sécurité dans mes projets => EBIOS (Expression des Besoins et Identification des Objectifs de Sécurité) is a French information-system risk analysis method created in 1995 and maintained by ANSSI, now modernized as EBIOS Risk Manager. »"
créé: 2026-12-03
mis_a_jour: "2026-12-04"
chantier_sec: "SECWP-04 (texte 04/12) — voir table de renumérotation WP-0086"
op_id_num: "487956"
op_id_doublon: []
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-250
op_type: "? (?)"
op_statut: "?"
op_cree: "2026-12-03"
op_modifie: "2026-12-03"
---

# WP-0083 — Méthode EBIOS (EBIOS Risk Manager)

## Ce que c'est

**EBIOS** — méthode française d'**appréciation et de traitement du risque numérique** des systèmes
d'information, **développée en 1995 par la DCSSI** (Direction centrale de la sécurité des systèmes
d'information) et **maintenue par l'ANSSI**, modernisée en **EBIOS Risk Manager (EBIOS RM)** (v1.5).
La dénomination **EBIOS** = « **E**xpression des **B**esoins et **I**dentification des **O**bjectifs de
**S**écurité » est l'acronyme **retenu d'usage** (citée dans les sources) —
`[À confirmer : le sigle d'origine 1995 de la DCSSI]`.

**Approche** : **centrée sur la menace** (contraste avec l'approche **centrée sur l'actif / la perte**
d'ISO 27005) — on part des **menaces et des agents** qui les exploitent, pas de l'inventaire d'actifs.

## La gratuité (vérifié web 03/12 — le critère de priorité)

- **Le guide de la méthode + ses fiches : GRATUITS** — téléchargeables sur le site de l'ANSSI
  (`messervices.cyber.gouv.fr`), **publiés sous Licence Ouverte** ;
- **l'outil de l'ANSSI : gratuit** (logique open source — l'écosystème en cite des déclinaisons MIT) ;
- **payant** : les **formations** et les **logiciels tiers** qui l'outillent (Aurorisk, All4tec…).
- **Décision 03/12** : la gratuité fait d'EBIOS une **priorité** sur les méthodes à licence payante
  (PRINCE2 / PMP… — cf. journal 001 : « elles ne sont pas "libres" », dossiers WP-0068 « exemple seulement »).

## Le flux (les 6 phases EBIOS RM)

| Phase | C'est quoi | Artefact |
|---|---|---|
| **1. Cadrage** | contexte, objectifs, limites, parties prenantes, actifs critiques | le cadre de l'analyse |
| **2. Cartographie des menaces** | actifs + **agents de menace** + motivations + vecteurs d'attaque | la carte des menaces |
| **3. Arbres d'attaque** | décomposer chaque menace en **chemins d'attaque** (le moyen de réaliser la cible) | les arbres d'attaque |
| **4. Scénarios de menace** | la **feuille** d'un arbre d'attaque = un scénario (probabilité + impact) | les scénarios |
| **5. Cibles de sécurité** | **ce qu'il faut protéger** pour neutraliser les scénarios (objectifs de sécurité) | les cibles de sécurité |
| **6. Mesures de traitement** | choisir les **mesures** (contrôles), le **risque résiduel**, le plan de traitement | le plan de traitement |

(source : verbatim utilisateur 03/12 + guide méthodologique ANSSI — [À confirmer : détail des phases en mode B])

## Le WP — ce qu'on construit dans le kit

> **À trancher d'abord (le placement)** : le kit a un vocabulaire précis (décision 27/11) —
> **méthode** (préscrit un flux) · **pratique** (outil d'action sans flux, lien doux `recommandé_par`) ·
> **norme** (les informations attendues). EBIOS a un **flux** (les 6 phases) → candidat **méthode**
> (`methode/EBIOS/fr/`). **Mais** : EBIOS ne **gouverne pas un projet entier** — c'est une **technique
> d'analyse des risques** appliquée **dans** un projet (elle sert **PM2-13** plan de gestion des risques,
> phase Planification). → **à trancher** : `methode/EBIOS/fr/` (méthode à part entière) vs **pratique**
> (une technique qui sert PM2-13) — l'assistant propose **méthode** (le flux existe) mais la nuance compte.

- [ ] **Trancher le placement** (méthode vs pratique — voir ci-dessus)
- [ ] `methode/EBIOS/fr/dossier.md` (pattern WP-0068 — 10 blocs : guides officiels ANSSI, rôles, mise en place, artefacts & templates, skills, outils, sources, MCP, liens inter-méthodes)
- [ ] `referentiel-EBIOS.md` (squelette — **à compléter en mode B** : 1 artefact par phase du flux — cadrage / cartographie menaces / arbres d'attaque / scénarios / cibles de sécurité / plan de traitement)
- [ ] **1 template par artefact** (format `*.P`) → **1 skill générée** (`ap-ebios-*`, gen_skills.py WP-0050)
- [ ] **Lien PM2-13** : EBIOS **alimente** le plan de gestion des risques du projet (la sortie de l'analyse = les risques + le plan de traitement)
- [ ] **Sources** : guide méthodologique ANSSI (FR, gratuit — ssi.gouv.fr) + EBIOS RM (le logiciel ANSSI) + ISO 27005 (l'alternative **centrée sur l'actif** — contraste) `[À confirmer — en mode B]`

## Affinités

- **WP-0068** (dossiers de méthodes — le pattern du `dossier.md` 10 blocs)
- **WP-0045** (activation des méthodes : présence dans `methode/` = existe)
- **WP-0050** (1 skill par document — `tools/gen_skills.py` génère les `ap-ebios-*`)
- **PM2-13** (plan de gestion des risques — EBIOS le **sert** / l'**alimente**)
- **ITIL4** (*Information security management* — la pratique IT de sécurité)
- **WP-0084** (CyFun — le framework de **conformité** ; EBIOS = l'**analyse** → les deux servent la sécurité, angles complémentaires)
- **Chantier sécurité 10 WP (SECWP-*)** — ce WP = **SECWP-04** du texte reçu 04/12 (EBIOS RM). Table de renumérotation complète : **WP-0086**. Les 8 WP frères créés 04/12 : WP-0086 (inventaire) · WP-0087 (modélisation) · WP-0088 (OWASP) · WP-0089 (pratiques) · WP-0090 (artefacts) · WP-0091 (skills) · WP-0092 (outils) · WP-0093 (validation).
- **WP-0048** (espace des normes — si EBIOS est vu comme une norme plutôt qu'une méthode)

## Notes

- **Articulation EBIOS ↔ CyFun** (WP-0084) : **EBIOS = la méthode** (comment **analyser** les risques de
  sécurité — le **flux**) · **CyFun = la norme** (à quoi **se conformer** — le **référentiel de contrôles**).
  Les deux servent la **sécurité dans les projets** mais de **deux angles** : l'analyse (EBIOS) + la
  conformité (CyFun).
- **EBIOS RM = méthode + outil** : la méthode (le guide, gratuit ANSSI) + le logiciel (EBIOS Risk Manager,
  l'outil ANSSI) — le kit **documente la méthode** (marque blanche, comme GIH) ; l'outil ANSSI est un
  **outillage optionnel** (le kit reste outillage-agnostique).
- **Marque blanche** (cohérent GIH/ITIL4) : décrire la méthode en connaissances générales, **aucun**
  texte exact du guide ANSSI copié — les artefacts sont **réinterprétés** en templates du kit.
