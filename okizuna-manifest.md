---
projet: "openkizuna" # tranché 11/12 (utilisateur, verbatim) — remplace les candidats 30/11 ; journal 010 + 023 traités, WP-0063
methode: PM2
phase: Lancement
gate_suivant: RfP
sponsor: le porteur
bm: le porteur
cp: le porteur
moe: "le porteur"
sp_project: ""
op_id: "1234"
créé: 2026-10-26
mis_a_jour: "2026-11-30"
---

# openkizuna — le kit vu comme projet (fiche)

> **Méthode** : PM² · **Phase courante** : Lancement · **Gate suivant** : RfP
> **Créé le** : 2026-10-26 (inception) · **GO RfP** donné le 2026-11-09 (sponsor le porteur).
> **La fiche = l'identification 1 page** (QUI/QUOIL, outil portefeuille/arbitrage) ; le **pourquoi** (valeur, vivant) vit dans le **business case** (PM2-02), le **comment** dans les artefacts PM² de phase.
> **Source de vérité méta** : `_openkizuna/fiche.md` (WPs dans `_openkizuna/backlog/`).

## 1. Résumé
- **Pourquoi** (le besoin) : fournir un **kit Markdown + protocole agent** pour constituer et mener un projet selon PM² (templates, gates, un assistant qui **interroge pour remplir**). (source : `_openkizuna/fiche.md` §1)
- **Le résultat attendu** (la valeur livrée) : un **kit clonable** (1 projet = 1 folder) + un **projet de démonstration** mené de bout en bout avec le kit. (source : `_openkizuna/fiche.md` §1)
- **Le périmètre** : templates PM², checklists (gates + rôles), agent (`AGENT-projet.md`), outillage natif (`kizuna.win.ps1`/`.sh`). **Hors périmètre** : les données entreprise votre organisation (repo public). (source : `fiche.md` §1 + PM2-02 §2-3)
- **Les contraintes majeures** : repo **public** → pas de données entreprise ; langue **FR** ; pas d'enveloppe monétaire (temps porteur + challengers, tokens IA). (source : `fiche.md` §1 + PM2-02 §5)

### 1bis. La double portée — 2 projets « compagnons » (décision 30/11 — noms validés, journal 018)

Le projet est déclaré **« double »** au portefeuille : **2 portées = 2 projets « compagnons »** :

| Portée | Chantier (emplacement) | Nom actuel | Nom cible (validé 30/11) | Rôle |
|---|---|---|---|---|
| **1 — générique (public)** | `code/github/openkizuna` | openkizuna | **openkizuna** | le kit open source, **neutre** : la méthode est un plug-in (PM², PfM², …) |
| **2 — préconfiguration de votre organisation** | `code/gitlab/openkizuna-organisation` | openkizuna-organisation | **openkizuna-organisation** | le fork **préconfiguré votre organisation** (marque locale « gestion-projet-organisation ») |

- **Flux unidirectionnel** (décision 17/11) : GitHub public → fork de votre organisation ; **jamais de remontée** vers le public.
- **Portée 1** : **licence opensource** (30/11) — **MIT + clause de nom/origine recommandée** `[À confirmer — GO sponsor]` (WP-0069 · journal 019).
- **Portée 2** : objet d'une **demande d'initialisation** à destination du **portefeuille « technos »** (votre organisation) — préparation à faire. `[À confirmer]`
- Les deux sont à **déclarer en compagnons** dans le portefeuille local (`portefeuille-local/chantiers/` — renommé 12/12, ex. `portefeuille-assistant`).
(source : session du 30/11/2026 — déclaration du sponsor ; noms validés, journal 018)

## 2. Les 4 rôles piliers
| Rôle | Qui (login) | Identifié + actif ? |
|---|---|---|
| Sponsor | le porteur | ☑ (GO RfP 09/11) |
| Business Manager | le porteur | ☑ (cumul — contrainte protectrice 09/11) |
| Chef de projet / Gestionnaire | le porteur | ☑ (cumul — contrainte protectrice 09/11) |
| MOE / Fournisseur | le porteur | ☑ (cumul — déclaré 30/11, verbatim « fournisseur ») |

- **Cumul de 4 casquettes** sur la **Portée 1 (github/perso)** : sponsor / BM / CP / MOE-Fournisseur = **le porteur** (déclaration 30/11, verbatim : « pour ce qui est dans github/perso je cumule les casquettes pm/bm/sponsor/fournisseur »). La **contrainte protectrice** s'applique (casquette déclarée à chaque décision) — direction : **séparer les personnes physiques au plus vite**. **Portée 2 (votre organisation)** : casquettes à définir (journal 020). **Challengers** (06/11, **clarifiés 14/12** — sponsor) : **pas un rôle, une personnalité dans l'écosystème humain du projet** — celles sur lesquelles le porteur compte pour un **feedback constructif** sur la solution (regard externe — contrepartie du cumul des 4 casquettes) ; exigence : **constructif** — « pas donneurs de leçons, pas critique et rebelle ». (PM2-02 §6 · PM2-03 §3) (source : `fiche.md` §2 + décisions 06/11, 09/11 + déclaration 30/11)

**Recommandés** : CM · SPO · QAM → à identifier (`_openkizuna/registry/roles.md` à la 1re confirmation — WP-0034)

## 3. État de la phase (mode rattrapage — audit « ce qui existe déjà », 30/11)

> **Rattrapage** (30/11 — « la charrue avant les boeufs ») : le projet **vit depuis le 26/10**
> (inception, conduit jour après jour dans `_meta/`) ; les documents de Lancement **rattrapent**
> l'existant, au lieu d'en précéder. L'audit ci-dessous est **rempli sur preuve** (ce qui
> existe), pas simulé. Le concept « tolérance à la charrue avant les boeufs » = **skill à
> prévoir** (journal 021).

### 3.1 Ce qui existe déjà (preuve, 30/11)
| Preuve | État |
|---|---|
| **Git** | **47 commits** ; 1ᵉʳ = `9de9009` « Kit PM2 : base publique générique » — le kit est **construit**, pas à construire |
| **Kit fonctionnel** | 13 méthodes livrées (`methode/`) · 40+ skills (`ap-*`) · outillage `kizuna.win.ps1`/`.sh` + `install` · `LICENSE` MIT + section « Origine & forks » (30/11, WP-0069) |
| **Conduite** | `_meta/fiche.md` (v27ah) · `decisions.md` (55 lignes) · journal 001–021 · **~70 WPs** (0069 fait · 0070/0071 tracés) |
| **Les 3 docs de Lancement** | PM2-01 **fait** (0 `[À confirmer]`) · PM2-02 **en cours** (7/7, §6/§7 `[À confirmer]`) · PM2-03 **en cours** (7/7, §1/§3/§4 `[À confirmer]`) |
| **GO** | donné par le sponsor le porteur le **09/11** (PM2-03 §7) — le projet est **formellement lancé de fait** |

### 3.2 Checklist RfP (remplie sur preuve — vert/rouge par case, source : `checklists/gate-RfP.md`)
| Case | État | Preuve / écart |
|---|---|---|
| **PM2-01** complétée + signature demandeur | ✅ | statut `fait`, 0 `[À confirmer]`, demandeur le demandeur (24/11) |
| **PM2-02** complété, **valeur chiffrée** | 🟠 | 7/7 + **exception « valeur qualitative acceptée » confirmée 14/12** (la valeur = la **qualité**, pas un gain de temps — PM2-02 §4) · challengers clarifiés 14/12 (personnalité de feedback) · reste §7 double portée `[À confirmer]` |
| **PM2-03** complétée, approuvée Sponsor | 🟠 | approuvée (GO 09/11) mais §1 `[À confirmer]` (double portée) — challengers clarifiés + dates comités levées 14/12 |
| **Go/no-go** Sponsor | ✅ | GO le porteur 09/11 (PM2-03 §7) |
| **Sponsor** identifié + actif | ✅ | le porteur (conduit le projet) |
| **BM** identifié | 🟠 | = le porteur (**cumul** — pas un rôle séparé) |
| **CP / gestionnaire** désigné | 🟠 | = le porteur (**cumul**) |
| **Fournisseur/MOE** + distinction MOE≠gestionnaire | 🟠 | = le porteur (**cumul assumé 30/11** — la distinction **pas** respectée en pratique) |
| Rôles recommandés SPO · QAM envisagés | 🔴 | non envisagés (projet solo) |
| Périmètre dans/hors noir sur blanc | ✅ | PM2-03 §1 |
| Critères de succès mesurables | ✅ | PM2-01 §6 (« utilisé » = le moins mesurable) |
| Risque principal + **1ʳᵉ réponse** | ✅ | Risk 1 (pro-Copilot) : **1ʳᵉ réponse posée 30/11** — livrables agnostiques LLM/harness (LLM Copilot possible + alternative Microsoft à opencode) ; Risk 2 (trop geek) : réponse = suite non bloquante (PM2-03 §5) |
| Budget d'ordre de grandeur | ✅ | temps porteur+challengers + tokens IA (PM2-03 §6) |
| Méthode choisie + appropriée | ✅ | PM² |
| **PASSAGE EN PLANIFICATION** signé | 🔴 | non signé (date vide) |

### 3.3 Position assistant — le projet est prêt ; la checklist **générique** ne colle pas
**Pour** : sur la substance, le Lancement est **fait** (kit construit, GO donné, périmètre/budget/
critères/méthode posés). Les rouges restants ne sont **pas des trous de projet** mais **3
frictions entre la checklist générique et la réalité d'un projet solo déjà en exécution de fait** :
1. ~~**Valeur chiffrée**~~ → **levée 14/12** : l'exception **« valeur qualitative acceptée » est confirmée** (sponsor verbatim : « je n'ai pas de valeur chiffrée … on ne va pas gagner du temps, **on va gagner de la qualité** ») — la case RfP est traitée par l'exception ; la **mesure du gain de qualité** (adoption des méthodes + succès des projets, base chiffrée avec/sans l'outil pour les gestionnaires du portefeuille) est ouverte `[À trancher — candidate WP]` (PM2-02 §4, 14/12).
2. **Rôles cumulés** — les 4 casquettes = le porteur (assumé 30/11, contrainte protectrice) ; la checklist
   veut 4 rôles **séparés** ; la séparation est **envisagée** (« au plus vite ») → **à trancher**
   (blocant RfP vs déploiement en exécution).
3. ~~**1ʳᵉ réponse au risque**~~ → **levée 30/11** : Risk 1 (pro-Copilot) = les livrables
   **gardent** la possibilité d'utiliser le **LLM Copilot** (dans opencode) **et** une
   **alternative à opencode de chez Microsoft** [À confirmer : quel produit] (PM2-03 §5 +
   décision 30/11) ; Risk 2 = suite non bloquante.

+ **1 `[À confirmer]` factuel** : la **double portée** comme décision structurante (PM2-02 §7 · PM2-03 §1). ~~Le **rôle exact des challengers**~~ → **levé 14/12** : pas un rôle, une **personnalité** (feedback constructif sur la solution — PM2-02 §6 · PM2-03 §3) · ~~Les **dates des comités** IA/PMO/COP~~ → **levée 14/12** : aucune date réelle (innovation solo — PM2-03 §4).

### 3.4 Tableau de phase
| Phase | Artefacts dus | Fait | Check du gate |
|---|---|---|---|
| **Lancement** | PM2-01 · PM2-02 · PM2-03 | PM2-01 fait · PM2-02/03 en cours | 🔴 RfP non vert (3 frictions + 3 `[À confirmer]` — §3.3) |
| **Planification** | PM2-04 → PM2-16 (envisagés) | 0/? | ☐ RfE (**bloqué** tant que RfP rouge) |
| **Exécution** | PM2-18 + livrables | ⚠️ le kit **EST** le livrable — **déjà en exécution de fait** (47 commits) | — |
| **Suivi & Contrôle** | PM2-19/22 · PM2-21 | — | — |
| **Clôture** | PM2-33 | 0/1 | ☐ RfC |

## 4. Les plans de gestion envisagés (anti-surcharge)
| Document | Statut : envisagé / utilisé / ignoré | Pourquoi |
|---|---|---|
| PM2-12 Changements | | |
| PM2-13 Risques | envisagé | petit projet solo, tenue légère |
| PM2-14 Problèmes | | |
| PM2-15 Qualité | | |
| PM2-16 Communication | ignoré | pas d'équipe pour l'instant |
| PM2-11 Exigences | | |
| PM2-07 Externalisation | | |
| PM2-09 Transition | | |
| PM2-10 Mise en œuvre | | |
| PM2-08 Acceptation livrables | | |
| (hors catalogue) Décisions | **utilisé** | `_openkizuna/registry/decisions.md` (consigné depuis 11/01) |

## 5. Connexions
| Outil | Id | État |
|---|---|---|
| SuperProductivity | `sp_project:` (vide) | ✅ fonctionnel (API locale 127.0.0.1:3876) — 30 tâches dans **Inbox** ; projet dédié à créer |
| OpenProject | `op_id: 1234` (PROJET « Assistant de maturation de projet ») | ✅ lecture + écriture (vérifié 25/11) |
| OpenProject MCP (17.9) | — | ☐ (plus tard) |

(source : `_openkizuna/registry/connexions.md` — vérifié le 25/11/2026)

## Liens
- [[AGENT-projet|Note de routage IA de ce projet]] · [[referentiel-templates-PM2|Templates]] · [[_openkizuna/fiche|Fiche méta (source de vérité)]]
