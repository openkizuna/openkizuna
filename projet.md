---
projet: "assistant-projet-pm2" # → "assistant-méthode" [À confirmer — nom proposé session 30/11 ; WP-0063 / journal 010 + 018]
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

# assistant-projet-pm2 — le kit vu comme projet (fiche)

> **Méthode** : PM² · **Phase courante** : Lancement · **Gate suivant** : RfP
> **Créé le** : 2026-10-26 (inception) · **GO RfP** donné le 2026-11-09 (sponsor le porteur).
> **La fiche = l'identification 1 page** (QUI/QUOIL, outil portefeuille/arbitrage) ; le **pourquoi** (valeur, vivant) vit dans le **business case** (PM2-02), le **comment** dans les artefacts PM² de phase.
> **Source de vérité méta** : `_meta/fiche.md` (WPs dans `_meta/backlog/`).

## 1. Résumé
- **Pourquoi** (le besoin) : fournir un **kit Markdown + protocole agent** pour constituer et mener un projet selon PM² (templates, gates, un assistant qui **interroge pour remplir**). (source : `_meta/fiche.md` §1)
- **Le résultat attendu** (la valeur livrée) : un **kit clonable** (1 projet = 1 folder) + un **projet de démonstration** mené de bout en bout avec le kit. (source : `_meta/fiche.md` §1)
- **Le périmètre** : templates PM², checklists (gates + rôles), agent (`AGENT-projet.md`), outillage natif (`assistant.ps1`/`.sh`). **Hors périmètre** : les données entreprise votre organisation (repo public). (source : `fiche.md` §1 + PM2-02 §2-3)
- **Les contraintes majeures** : repo **public** → pas de données entreprise ; langue **FR** ; pas d'enveloppe monétaire (temps porteur + challengers, tokens IA). (source : `fiche.md` §1 + PM2-02 §5)

### 1bis. La double portée — 2 projets « compagnons » (décision 30/11 — noms validés, journal 018)

Le projet est déclaré **« double »** au portefeuille : **2 portées = 2 projets « compagnons »** :

| Portée | Chantier (emplacement) | Nom actuel | Nom cible (validé 30/11) | Rôle |
|---|---|---|---|---|
| **1 — générique (public)** | `code/github/assistant-projet-pm2` | assistant-projet-pm2 | **assistant-méthode** | le kit open source, **neutre** : la méthode est un plug-in (PM², PfM², …) |
| **2 — préconfiguration de votre organisation** | `code/gitlab/assistant-projet-pm2-organisation` | assistant-projet-pm2-organisation | **assistant-méthode-organisation** | le fork **préconfiguré votre organisation** (marque locale « gestion-projet-organisation ») |

- **Flux unidirectionnel** (décision 17/11) : GitHub public → fork de votre organisation ; **jamais de remontée** vers le public.
- **Portée 1** : **licence opensource** (30/11) — **MIT + clause de nom/origine recommandée** `[À confirmer — GO sponsor]` (WP-0069 · journal 019).
- **Portée 2** : objet d'une **demande d'initialisation** à destination du **portefeuille « technos »** (votre organisation) — préparation à faire. `[À confirmer]`
- Les deux sont à **déclarer en compagnons** dans le portefeuille local (`portefeuille-assistant/chantiers/`).
(source : session du 30/11/2026 — déclaration du sponsor ; noms validés, journal 018)

## 2. Les 4 rôles piliers
| Rôle | Qui (login) | Identifié + actif ? |
|---|---|---|
| Sponsor | le porteur | ☑ (GO RfP 09/11) |
| Business Manager | le porteur | ☑ (cumul — contrainte protectrice 09/11) |
| Chef de projet / Gestionnaire | le porteur | ☑ (cumul — contrainte protectrice 09/11) |
| MOE / Fournisseur | le porteur | ☑ (cumul — déclaré 30/11, verbatim « fournisseur ») |

- **Cumul de 4 casquettes** sur la **Portée 1 (github/perso)** : sponsor / BM / CP / MOE-Fournisseur = **le porteur** (déclaration 30/11, verbatim : « pour ce qui est dans github/perso je cumule les casquettes pm/bm/sponsor/fournisseur »). La **contrainte protectrice** s'applique (casquette déclarée à chaque décision) — direction : **séparer les personnes physiques au plus vite**. **Portée 2 (votre organisation)** : casquettes à définir (journal 020). **Challengers** (06/11) : rôle exact `[À confirmer]` (PM2-02 §6 · PM2-03 §3). (source : `fiche.md` §2 + décisions 06/11, 09/11 + déclaration 30/11)

**Recommandés** : CM · SPO · QAM → à identifier (`_meta/registry/roles.md` à la 1re confirmation — WP-0034)

## 3. État de la phase (mis à jour par l'assistant à chaque artefact rempli)
| Phase | Artefacts dus | Fait | Check du gate |
|---|---|---|---|
| **Lancement** | PM2-01 · PM2-02 · PM2-03 | **1 fait** (PM2-01) · **2 en cours** (PM2-02 · PM2-03) | RfP : **GO 09/11** — checklist **non verte** : 3 `[À confirmer]` restants |
| **Planification** | PM2-04 → PM2-16 (envisagés) | 0/? | ☐ RfE |
| **Exécution** | PM2-18 + livrables | 0/? | — |
| **Suivi & Contrôle** | PM2-19/22 · PM2-21 | — | — |
| **Clôture** | PM2-33 | 0/1 | ☐ RfC |

**`[À confirmer]` restants avant vert RfP** : PM2-02 §6 (rôle des challengers) · PM2-03 §3 (rôle des challengers) · PM2-03 §4 (dates des comités IA/PMO/COP). (source : PM2-01/02/03 + note fiche 05/11)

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
| (hors catalogue) Décisions | **utilisé** | `_meta/registry/decisions.md` (consigné depuis 11/01) |

## 5. Connexions
| Outil | Id | État |
|---|---|---|
| SuperProductivity | `sp_project:` (vide) | ✅ fonctionnel (API locale 127.0.0.1:3876) — 30 tâches dans **Inbox** ; projet dédié à créer |
| OpenProject | `op_id: 1234` (PROJET « Assistant de maturation de projet ») | ✅ lecture + écriture (vérifié 25/11) |
| OpenProject MCP (17.9) | — | ☐ (plus tard) |

(source : `_meta/registry/connexions.md` — vérifié le 25/11/2026)

## Liens
- [[AGENT-projet|Note de routage IA de ce projet]] · [[referentiel-templates-PM2|Templates]] · [[_meta/fiche|Fiche méta (source de vérité)]]
