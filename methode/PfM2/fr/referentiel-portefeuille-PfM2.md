# PfM² — Référentiel de gestion de portefeuille (SQUELETTE)

> **Statut** : squelette créé le 29/11 (WP-0067) — **à compléter en mode B** (entretien
> avec le gestionnaire de portefeuille). Ce référentiel est la **source de vérité de la
> structure du chantier portefeuille** : ses phases, ses gates, ses artefacts, ses rôles.
>
> **Rôle de la méthode** : PfM² est la **méthode de gouvernance du portefeuille** — défaut
> du contexte portefeuille (décision 27/11). Elle s'applique au **portefeuille**
> (l'aggrégat de chantiers + l'arbitrage entre eux) ; chaque **chantier** porte sa propre
> méthode (PM², Scrum…) — les deux ne se mélangent pas (correction 29/11 : les phases
> Lancement→Clôture sont des phases de **projet**, pas du portefeuille).

## 1. Définition

Le **portefeuille** est l'aggrégat de **chantiers** dont il est l'**owner**
(décisions + budget — décision 29/11). Il **identifie** les chantiers qu'il ne possède
pas, sans jamais les posséder. Sa fonction : **arbitrer** — prioriser, financer,
arrêter — et **gouverner** (la vue, le reporting, les choix).

> [À confirmer] : la définition exacte « PfM² » (l'acronyme, la version) —
> la sémantique actuelle est celle des décisions 27-29/11 du kit.

## 2. Ce que le référentiel doit définir (à compléter)

| Bloc | Contenu | État |
|---|---|---|
| **Les phases du portefeuille** | les étapes de vie du portefeuille lui-même (pas des chantiers) — ex. constitution → arbitrage → suivi → consolidation [À confirmer] | ☐ |
| **Les gates** | les points de décision entre phases (ex. validation de la constitution, revue d'arbitrage) [À confirmer] | ☐ |
| **Les artefacts** | 1 catalogue d'artefacts portefeuille (vue portefeuille, fiches chantiers, revue d'arbitrage, reporting, plan de consolidation…) [À confirmer] | ☐ |
| **Les rôles** | le vocabulaire des casquettes **fourni par la méthode** (décision 27/11) : qui arbitre, qui gère la vue, qui est sponsor de portefeuille [À confirmer] | ☐ |
| **Les indicateurs** | ce qu'on mesure au niveau portefeuille (pas chantier) : répartition du budget, valeur livrée, arbitrages faits [À confirmer] | ☐ |
| **Les pratiques associées** | celles que PfM² recommande (lien **doux** `recommandé_par` — décision 27/11) : ex. les pratiques portefeuille d'ITIL4 [À confirmer] | ☐ |

## 3. Ce que le portefeuille doit contenir (contraintes fixes — décisions 27-29/11)

- **`chantiers/`** : 1 fiche Markdown par chantier (identification : emplacement, git,
  statut `[À confirmer]`, rôle `owner` ou `identification`).
- **1 seul owner par chantier** (décisions + budget) ; les autres portefeuilles sont
  « identifiés pour information » (jamais l'inverse).
- **Le portefeuille est lui-même un chantier assisté** (chantier n°1) : `projet.md` +
  `_openkizuna/` — sa structure est **définie par ce référentiel**, pas par PM².
- **Zéro écrasement** : le portefeuille identifie, ne possède pas, ne duplique pas.
- **Frontière espace perso** (29/11) : le portefeuille **ne scanne JAMAIS** l'espace
  perso de contribution (config `espace_perso`) — direction stricte perso → chantier
  (skill `ap-convergence-perso`, sur autorisation).

## 4. Périmètre du chantier (le 1er chantier créé)

- **Pédagogie** (décision 29/11) : simuler la gouvernance de portefeuille — beaucoup de
  chantiers en cours + nécessité de **faire des choix** (comme une équipe de décision
  d'entreprise).

## 5. Liens

- WP-0067 (compléter ce squelette + ITIL4) · WP-0066 (moteur du démarrage) ·
  WP-0045 (découverte des méthodes par présence) · WP-0029/0030 (attributs + connecteurs
  du portefeuille) · décision 27/11 (PfM² = défaut du portefeuille, méthode attachée au
  contexte) · `methode/ITIL4/fr/` (les pratiques associées)
