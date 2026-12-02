---
wp_id: WP-0059
titre: "Doc : section « Cas d'usage à expérimenter » — la gamme de setups à tester avec l'agent"
type: livrable
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-227"
source: "session du 27/11/2026 — verbatim : « nouveau WP pour ce projet, et a priori attribué à moi + opencode. Créer dans le livrable documentation une section 'cas d'usage à expérimenter'… »"
créé: 2026-11-27
mis_a_jour: "2026-11-27 (v2 — 2 tranches + emplantement + formes du guide, verbatim session 27/11) (miroir CSV 02/12)"
op_id_doublon: [PROJET-86, PROJET-155]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-227
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487933"
---

# WP-0059 — Section « Cas d'usage à expérimenter » dans la documentation

## Objectif

Créer dans la **documentation du produit** une section
**« Cas d'usage à expérimenter »** : la **gamme de scenarios de setup** à expérimenter
avec l'agent, du petit au conséquent.

**Emplantement (tranché 27/11, précision 006 + correction utilisateur)** :
`docs/guides/[rep par guide]/[les versions du guide]` — un **répertoire par guide**,
contenant ses **versions**. « Cas d'usage à expérimenter » est un **placeholder** :
le répertoire porte le **nom du cas**
(ex. cas démo → `docs/guides/demo/reservation-salles/` — **placé le 27/11**).

**3 versions de ce guide (27/11)** :
1. **MD « à lire et exécuter à la main »** — le pas-à-pas manuel.
2. **MD « prompt + contenu »** — un prompt de lancement + le contenu, pour **faire vivre
   la démo dans opencode** (la section s'exécute par l'agent).
3. **PowerPoint** (format **OpenOffice** / ODP) — la version projetée.
   **Règle (tranchée 27/11, journal 009)** : **1 slide = 1 étape, 1 section MD = 1 step**
   — la trame suit l'échine 1:1 (la structure MD/ODP est alignée).

**Mode d'avancement (tranché 27/11)** — 2 tracks en parallèle :
- **Track A — la démo interactive** : ici, en session, avec l'utilisateur (cas #1).
- **Track B — les 8 autres cas** : l'agent **avance en tâche de fond (solo)** sur les cas
  #2→#9 (subagent / en arrière-plan), sans attendre la session interactive.

## Les cas (verbatim 27/11 — liste ouverte, « … »)

| # | Cas | Essence |
|---|---|---|
| 1 | **La démo** | sur base d'un **petit projet** choisi, l'agent **crée ce projet en mode interactif** (preuve vivante du kit — lien WP-0002 commande démo) |
| 2 | **Setup portefeuille** | initier la vue portefeuille (PgM² — WP-0028/0029) |
| 3 | **Setup projet facile (solo)** | 1 personne, minimal, 1 livrable mineur |
| 4 | **Setup projet POC** | court, exploratoire, issue binaire (go / no-go) |
| 5 | **Setup projet normal** | 1 livrable majeur, équipe **3 à 12** personnes |
| 6 | **Setup projet conséquent** | multi-livrables, ressources, sous-traitance à prévoir |
| 7 | **Setup programme** | plusieurs projets reliés, un objectif commun |
| 8 | **Setup projet en cours** | rattrapage : déjà en **Planification** · déjà en **Exécution** · déjà en **Clôturé** (le kit doit accepter d'entrer à N'IMPORTE QUELLE phase) |
| 9 | **Setup service** | un objet de type **service** (continuité, pas livrable ponctuel) |
| … | *(liste ouverte)* | compléter au fil des expérimentations |

## Critères de réalisation

- [x] Emplantement tranché : `docs/guides/[rep par guide]/[les versions du guide]` (27/11, corrigé)
- [x] 3 versions du guide définies (MD manuel · MD prompt+contenu · PowerPoint/OpenOffice) (27/11)
- [ ] **Version 1 — MD à lire/exécuter à la main** : la section « Cas d'usage à
      expérimenter » complète, 1 cas = 1 sous-section, avec **ce qu'on vérifie**
      (l'hypothèse à confirmer/infirmer) + **ce qui manque côté kit** (WPs prérequis,
      ex. portefeuille → WP-0029, programme → ?)
- [x] **Version 2 — MD prompt+contenu** : brouillon livré 27/11 —
      `docs/guides/demo/reservation-salles/brouillon-demo-cartes.md` (scénario à cartes
      0→4 + boss final, boucle open-world « à vous de jouer », source : discussion
      Copilot 27/11 reprise par l'utilisateur) ; **v2 du 27/11** : l'échine complète
      PM² ajoutée (9 actes, idée → clôture, verbatim utilisateur) — les cartes
      s'insèrent dans le remplissage Lancement ; stratégie ~20 min = actes 0–5 en
      direct + 6–9 accéléré *(à valider)* ; reste : validation + exécution en direct
      (Track A)
- [ ] **Version 3 — PowerPoint** (ODP, format OpenOffice)
- [x] Cas « démo » : pt projet choisi = **« Portail de réservation de salles »**
      (27/11 — candidat validé ; critères : neutre, professionnel, pas évènementiel)
- [ ] Track A : la démo interactive faite sur ce projet (résultat consigné dans la section)
- [ ] Cas « en cours » : le protocole de rattrapage (phases sautées signalées, lien WP-0022)
- [x] **Banc d'essai perso** — liste « trucs à essayer » livrée 27/11 :
      `docs/guides/essais/trucs-a-essayer.md` (26 essais + 5 gaps, 5 blocs : commandes
      natives · mode B · événements du monde · cycle de vie · gamme de setups ; verdict
      par essai)
- [x] **Track B** — brouillon livré 27/11 : `docs/guides/demo/reservation-salles/brouillon-track-b.md`
      (subagent, sandbox ; 8 sous-sections + tableau récap ; 5 limites kit remontées ;
      WPs prérequis par cas listés — PgM² = WP **à tracer**)
- [ ] Consolidation Track A+B dans la version 1 finale + emplantement + pointeurs
- [ ] La liste reste marquée **ouverte** (« … ») — chaque expérimentation ajoute son résultat
- [ ] Pointeur depuis la home DOC-DOCHS / le README (à confirmer)

## Notes

- **Attribution a priori** : l'utilisateur (le porteur) + opencode — ce WP est un **banc d'essai** :
  chaque cas expérimentera le kit de l'intérieur (mode B interactif), et les résultats
  nourrissent les WPs de correction.
- **Lien WP-0002** (commande démo) : le cas #1 est concrètement la démo commandée.
- **Lien WP-0055/0056** : cette section vivra dans le **livrable documentation** du produit
  (espace Doc) — à produire avec les skills DOC si l'implantation suit l'espace DOC-*.
