---
wp_id: WP-0084
titre: "CyFun (CyberFundamentals Framework) — Niveau Essential : framework de maturité cyber (218 contrôles, 100 % des types d'attaques courantes, cible par défaut NIS2 essentielles) — ce que c'est + ce qu'il implique"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-251"
source: "session du 03/12/2026 — verbatim : « en un autre à ajouter : CyFun – Niveau Essential : ce que c'est et ce qu'il implique. Le niveau Essential du CyberFundamentals Framework (CyFun®) est le plus élevé des trois niveaux de maturité (Basic, Important, Essential), avec 218 contrôles couvrant 100 % des types d'attaques courantes, et est par défaut visé par les entités NIS2 essentielles »"
créé: 2026-12-03
mis_a_jour: "2026-12-04"
chantier_sec: "SECWP-05 (texte 04/12) — voir table de renumérotation WP-0086"
op_id_num: "487957"
op_id_doublon: []
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-251
op_type: "? (?)"
op_statut: "?"
op_cree: "2026-12-03"
op_modifie: "2026-12-03"
---

# WP-0084 — CyFun (CyberFundamentals Framework) — Niveau Essential

## Ce que c'est

**CyFun** = **CyberFundamentals Framework** — le **framework belge** de maturité cyber (publié par le
**CCB** — Centre for Cyber Security Belgium / Sécurité informatique en Wallonie-Bruxelles) : un
**référentiel de contrôles** (pas un flux — **pas une méthode**) : **6 fonctions** (GOUVERNER,
IDENTIFIER, PROTÉGER, DÉTECTER, RÉPONDRE, RÉTABLIR) → **22 catégories** → exigences, organisées en
**niveaux d'assurance CUMULATIFS** :

| Niveau | Exigences | Cumul | Place |
|---|---|---|---|
| **Basic** | 34 | 34 | le plus bas — les fondamentaux (attaques opportunistes) |
| **Important** | +99 | **133** | le milieu — ciblé **NIS2** (PME du périmètre) |
| **Essential** | +85 | **218** | **le plus élevé** — **100 % des types d'attaques courantes** ; **cible par défaut** des **entités NIS2 « essentielles »** |

> (source : verbatim utilisateur 03/12 + vérification web 03/12 — cyfun.eu / CCB Safeonweb /
> directive-nis2.eu ; détail des 218 exigences en mode B)

**Ce que l'Essential implique** : viser le niveau **Essential** = couvrir **tous** les types d'attaques
courantes (les 218 exigences) — c'est le **niveau de référence** pour les entités **essentielles** au
sens de la **directive NIS2** (directive (UE) 2022/2555 — transposition belge : CCB). Un **projet** qui
vise CyFun Essential = un **projet de conformité NIS2** (le framework sert à **évaluer** + **montrer**
la conformité). **Routes de preuve** (vérifié 03/12) : Basic/Important = **vérification** · Essential =
**certification** — une entité avec une vérification/certification valable est **estimée conforme** à ses
obligations de sécurité NIS2.

**Bases de l'édifice** (vérifié 03/12) : CyFun assemble **4 référentiels internationaux** — **NIST
Cybersecurity Framework 2.0** · **ISO/IEC 27001 + 27002** · **CIS Critical Security Controls** ·
**IEC 62443** (environnement industriel) — + les législations nationales/européennes (dont NIS2).

## La gratuité (vérifié web 03/12 — le critère de priorité)

- **Le framework : GRATUIT** (publication CCB — cyfun.eu, Safeonweb) ;
- **payant** : la **vérification** (Basic/Important) et la **certification** (Essential) par les
  organismes accrédités (CAB) ;
- **Décision 03/12** : la gratuité fait de CyFun une **priorité** sur les référentiels à licence payante
  (PRINCE2 / PMP… — cf. journal 001 : « elles ne sont pas "libres" »).

## Le WP — ce qu'on construit dans le kit

> **À trancher d'abord (le placement)** : CyFun est un **référentiel de contrôles / une norme de
> maturité** — **pas un flux** → **pas une méthode**. Il sert de **cible de conformité** (comme ISO 27001
> / NIS2). → **candidat : une norme** (l'**espace des normes**, **WP-0048** — à creuser) — le kit
> **réfère** le framework (catégorie + lien officiel + ce que l'Essential implique) **sans recopier**
> les 218 contrôles (propriété CyFun — marque blanche, comme GIH/ITIL4).

- [ ] **Trancher le placement** (norme / espace des normes WP-0048 — vs un « dossier » comme WP-0068)
- [ ] **La fiche CyFun** (catégorie : framework de maturité cyber ; les 3 niveaux Basic/Important/Essential ; la source officielle + licence)
- [ ] **Le Niveau Essential** : ce que c'est (218 contrôles, 100 % des types d'attaques courantes) + **ce qu'il implique** (cible NIS2 essentielles ; le journey de maturité Basic→Important→Essential)
- [ ] **Lien NIS2** : le framework sert à **montrer la conformité** des entités NIS2 essentielles (directive (UE) 2022/2555) `[À confirmer — en mode B]`
- [ ] **Zéro recopie** : le kit **réfère** (catégorie + lien + implication), **ne recopie pas** les 218 contrôles (propriété) — un **projet** qui vise CyFun Essential **réfère** le framework, et l'assistant **structure** le projet de conformité (les 218 contrôles restent dans la source officielle)

## Affinités

- **WP-0083** (EBIOS — la **méthode d'analyse** des risques ; CyFun = la **norme de conformité** — angles complémentaires de la sécurité)
- **WP-0048** (espace des normes — CyFun est une **norme/framework**, pas une méthode)
- **WP-0068** (dossiers de méthodes — le pattern de « fiche de connaissance » si on le traite comme un dossier)
- **PM2** (un **projet de conformité NIS2/CyFun** = un chantier PM2 qui **réfère** le framework comme **cible**)
- **ITIL4** (*Information security management* — la pratique IT de sécurité)
- **Chantier sécurité 10 WP (SECWP-*)** — ce WP = **SECWP-05** du texte reçu 04/12 (CyFun). Table de renumérotation complète : **WP-0086**. Les 8 WP frères créés 04/12 : WP-0086 (inventaire) · WP-0087 (modélisation) · WP-0088 (OWASP) · WP-0089 (pratiques) · WP-0090 (artefacts) · WP-0091 (skills) · WP-0092 (outils) · WP-0093 (validation).

## Notes

- **CyFun ≠ EBIOS** : **CyFun** = **à quoi se conformer** (le **framework** de contrôles, la **cible**) ·
  **EBIOS** (WP-0083) = **comment analyser** les risques (la **méthode**, le **flux**). Les deux servent
  la **sécurité dans les projets** — l'un est la **cible de conformité**, l'autre l'**analyse des risques**.
- **CyFun = ® (marque)** : c'est un framework **marqué** (CyFun®) — le kit **réfère** sans recopier
  (marque blanche, cohérent GIH/ITIL4) ; la **propriété** des 218 contrôles reste au propriétaire CyFun.
- **Niveau Essential = le focus** : le verbatim cible le **Niveau Essential** spécifiquement (le plus
  élevé) — le WP se concentre sur l'Essential (218 contrôles, NIS2 essentielles) ; les 2 autres niveaux
  (Basic/Important) = le **contexte** de la gamme `[À trancher : scope = Essential seul ou la gamme complète]`.
