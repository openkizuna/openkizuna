---
wp_id: WP-0069
titre: "Licence opensource sur le repo public (Portée 1) — MIT / Apache-2.0 / GPL-3.0 à trancher"
type: livrable
statut: fait
priorite: haute
phase: Lancement
roles: [sponsor]
sp_id: ""
op_id: "PROJET-237"
source: "session du 30/11/2026 — verbatim : « Il faut rapidement ajouter une licence opensource à assistant-méthode » (Portée 1 = le générique public, cf. décision 30/11 double portée) ; question ouverte → journal 019"
créé: 2026-11-30
mis_a_jour: "2026-11-30 (**FAIT** — GO sponsor 30/11 « go mit » : `LICENSE` = **MIT pur** (© 2026 Moosh-be) + **section « Origine & forks »** dans README.fr/en (nom assistant-méthode attaché à l'original · forks = origine citée + nom non trompeur · fork de votre organisation unidirectionnel · contributions PM² CC BY séparées/créditées) + mention `MIT` dans README (landing) — la licence du repo était « CC BY-SA (contenu) · MIT (tools/) » → unifiée **MIT**) (miroir CSV 02/12)"
op_id_doublon: [PROJET-96, PROJET-165]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-237
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487943"
---

# WP-0069 — Licence opensource du repo public (Portée 1)

## Objectif

Le repo public (Portée 1, « assistant-méthode ») est **sans licence** —
juridiquement « tout réservé ». Ajouter **une licence opensource** rapidement
(30/11) pour acter l'intention d'ouverture déjà posée (06/11 : « kit open
source ») et débloquer la double portée.

## Critères de réalisation

- [x] Licence **tranchée** (journal 019) — **MIT**, GO sponsor 30/11 (« go mit »)
- [x] Fichier `LICENSE` à la racine + référence dans le README (FR/EN) + mention « MIT » sur le README landing
- [x] Cohérence vérifiée avec les **contributions PM² déjà référencées** (guides officiels M² = CC BY 4.0, fichiers séparés — note dans README.fr/en : « sous leur licence d'origine (CC BY) — fichiers séparés, crédités »)
- [x] Le **fork de votre organisation** (Portée 2) hérite de la licence par construction (clone) — noté dans le README (section Origine & forks)
- [x] Commit + décision consignée (`decisions.md`)

## Notes

- **Affinités** : décision 30/11 (double portée) · journal 019 (le choix) · WP-0068 (les licences des contributions référencées sont déjà inventoriées dans les `dossier.md` — la synthèse note des **licences OSS divergentes** à re-vérifier, G13).
- **Critère de l'auteur (verbatim 30/11, journal 019)** : « ma licence doit plus me protéger de mon employeur, ce qui est sur github, tout le monde peut l'utiliser, le copier, le modifier, .. juste monter l'original et ne pas avoir un nouveau nom trompeur » → (1) **l'original est clairement affiché** (© l'auteur) · (2) **ouverture totale** (utiliser/copier/modifier) · (3) **pas de « nouveau nom trompeur »**.
- **Recommandation assistant : MIT + politique de nom/origine** `[À confirmer — GO sponsor]`, en **2 briques séparées** :
  1. **`LICENSE` = MIT pur** (copyright « (c) 2026 <nom de l'auteur> » `[À confirmer : nom complet]` — la licence protège **contre les tiers** ; la question auteur/employeur relève du contrat de travail / de la déclaration, pas de la licence ; le **git history public** (1ʳᵉ commit 10/26) + la date du dépôt = la trace datée de l'**original**).
  2. **Section « Origine & forks » dans le README** (FR/EN) — **pas** dans le LICENSE : ajouter un « doit » au texte MIT ferait douter de la compatibilité « MIT » (badge, détecteurs) ; la politique de nom = convention du projet, pas une condition de licence. Texte prêt :
     > **Origine** : l'original de ce travail est ce dépôt (github.com/Moosh-be/…) ; le nom **assistant-méthode** est attaché à l'original.
     > **Forks & noms** : un fork ou un dérivé doit citer son origine (ce dépôt + l'auteur) et utiliser un **nom distinct, non trompeur** — ne pas se présenter comme l'original ou comme une extension officielle.
     MIT seul n'interdit pas légalement un mauvais usage du nom (c'est le droit des marques) — la section = **déclaration dissuasive + traçabilité** (le critère 3 de l'auteur, « pas de nouveau nom trompeur »).
- **Pourquoi pas les autres** : **GPL-3.0** = copyleft, les dérivés doivent rester GPL — à l'encontre du critère 2 **et** incompatible avec le fork de votre organisation fermé à la remontée (17/11) → écarté. **Apache-2.0** = OK aussi, mais plus long + clause de brevet sans valeur ajoutée ici → **MIT** (le plus court, le critère 2 est maximal).
- **Contributions PM² / CC BY** : les fichiers CC restent **séparés** (référencés, pas recopiés) → coexistence sans conflit.
