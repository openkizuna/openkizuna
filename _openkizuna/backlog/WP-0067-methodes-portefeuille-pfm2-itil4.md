---
wp_id: WP-0067
titre: "Les méthodes du portefeuille — PfM² + ITIL4 (squelettes → références) + « Portefolio de l'assistant »"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-235"
source: "session du 29/11/2026 — verbatim : « ce ne sont pas les phases d'un portefeuille mais d'un projet donc elles ne sont pas correctes. mais on va améliorer ca, il faut ajouter les méthodos gestion de portefeuille PfM2 et ITIL4 et Portefolio de l'assistant » (décision 29/11 dans decisions.md)"
créé: 2026-11-29
mis_a_jour: "2026-11-29 (tracé — 2 squelettes créés dans le kit : `methode/PfM2/fr/referentiel-portefeuille-PfM2.md` + `methode/ITIL4/fr/referentiel-portefeuille-ITIL4.md`) (miroir CSV 02/12) — 2026-12-12 (session 12/12) : **réserve utilisateur sur PfM²** (verbatim, en réponse au tranchement du nom du portefeuille → `portefeuille-local`) : « mon problème de choisir PFM², c'est que PfM² est fait pour regrouper des projets PM² et PM² Agile, mais pas pour tout ce qui peut se présenter comme activité » → le choix de la **méthode du portefeuille** est remis en cause : PfM² ne couvre que les flux PM²/PM²-Agile ; le portefeuille local regroupe aussi des activités sans méthode (pratiques, opérations, chantiers non PM²) — à trancher dans ce WP"
op_id_doublon: [PROJET-94, PROJET-163]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-235
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487941"
---

# WP-0067 — Les méthodes du portefeuille

## Objectif

Fournir les **méthodes de gestion de portefeuille** du kit (29/11) : **PfM²** (le flux de
gouvernance), **ITIL4** (les pratiques) et le 3ᵉ élément **« Portefolio de l'assistant »**
([À confirmer] nature). Elles définissent **la structure du chantier portefeuille** —
phases, gates, artefacts, rôles — qui n'est **pas** celle d'un projet PM² (correction
29/11 : les 5 dossiers `01..05` supprimés du chantier portefeuille).

## Périmètre

- [ ] **PfM²** — compléter `methode/PfM2/fr/referentiel-portefeuille-PfM2.md` en mode B
      (entretien) : les **phases** du portefeuille (constitution → arbitrage → suivi →
      consolidation [À confirmer]) · les **gates** · le **catalogue d'artefacts**
      portefeuille · les **rôles/casquettes** (vocabulaire fourni par la méthode —
      décision 27/11) · les **indicateurs** · les **pratiques associées** (lien doux
      `recommandé_par`)
- [ ] **ITIL4** — compléter `methode/ITIL4/fr/referentiel-portefeuille-ITIL4.md` en mode B
      : *IT portfolio management* détaillée · les pratiques candidates tranchées
      (stratégie / budget / demande / amélioration continue) · le template par pratique
      retenue (format `DOC-*.P`/`GIH-*.P`) · version (ITIL4 2019) + convention versions
      (WP-0045)
- [ ] **« Portefolio de l'assistant »** — **TRANCHÉ 29/11 (verbatim utilisateur)** : ce n'est **pas** une « méthode maison » mais une **« méthode pour l'assistant »** = **la méthode du portefeuille de l'assistant** (PfM² + ITIL4 appliquées à CE portefeuille) — reste la forme dans `methode/` (dossier dédié [À confirmer le nom] ou extension des squelettes) :
      **méthode maison** (« marque locale » 27/11 — ex. `methode/PortefolioAssistant/fr/`)
      ou le **bénéficiaire** des 2 méthodes (le portefeuille de l'assistant tel qu'instancié
      29/11)
- [ ] **Consommation** : le chantier `portefeuille-local` (ex. `portefeuille-assistant`, renommé 12/12) adopte la structure PfM²
      (`projet.md` §3 + frontmatter `phase`/`gate_suivant` remplis) — le moteur (WP-0066)
      créera les dossiers de phase **d'un portefeuille** à partir des noms lus dans
      `methode/PfM2/fr/` (source unique — convention WP-0040), comme il le fait déjà pour
      les phases PM² d'un projet
- [ ] **Skills** : si des templates d'artefacts portefeuille naissent → 1 skill opencode
      par document (générateur `tools/gen_skills.py` — WP-0050) [À confirmer]
- [ ] Parité PS + bash, fichiers en LF, tests sandbox

## Notes

- **Réserve 12/12 (verbatim utilisateur)** : « mon problème de choisir PFM², c'est que
  PfM² est fait pour regrouper des projets **PM² et PM² Agile**, mais **pas pour tout ce qui
  peut se présenter comme activité** » → le **défaut `methode: PfM2` du portefeuille est
  remis en cause** : PfM² couvre les flux PM²/PM²-Agile, pas les activités sans méthode
  (pratiques, opérations, chantiers non PM²). Options à trancher dans ce WP : (a) PfM² pour
  la sous-partie PM² + une méthode de portefeuille plus générale pour le reste · (b) une
  méthode de portefeuille neutre qui **référence** PfM² pour les sous-portefeuilles PM² ·
  (c) garder PfM² et documenter la limite. Conséquence immédiate : le frontmatter
  `methode: PfM2` du chantier `portefeuille-local` reste **à confirmer** tant que non tranché.
- **Règle de non-mélange (29/11)** : un chantier = sa méthode de **projet** (PM²…) ; le
  portefeuille = sa méthode de **portefeuille** (PfM² + ITIL4) — la méthode est attachée
  au **contexte**, pas au « projet » (décision 27/11).
- **ITIL4** : marque blanche (comme `methode/GestionImpactHumain/fr/`) — connaissances
  générales, **aucun** texte exact du livre ITIL.
- **WP-0045** : la découverte est par présence dans `methode/` — l'ajout des 2 squelettes
  les rend déjà « existantes » pour l'assistant.
- **WP-0066** : le moteur du démarrage porte la correction (dossiers de phases portefeuille
  ≠ PM²) — voir sa `mis_a_jour` 29/11.
