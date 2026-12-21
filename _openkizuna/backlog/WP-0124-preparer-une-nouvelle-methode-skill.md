---
wp_id: WP-0124
titre: "Le skill « préparer une nouvelle méthode » — le processus transverse du kit (sources → doc MD → templates → pratiques → skills → câblage → projet de maintenance)"
type: skill
statut: fait
priorite: haute
phase: Exécution
roles: [cp]
sp_id: ""
op_id: ""
source: "demande porteur 21/12 (verbatim) : « Il faut comme à chaque fois et ça doit devenir un espèce de skill de OpenKizuna. Skill pour préparer une nouvelle méthode. On doit essayer de retrouver un maximum de documentation et de ressources. Les transformer dans des fichiers MD. Donc la doc, c'est le guide, le mode d'emploi, si libre de droit, sinon ce seront des URL vers là où ça se trouve avec une explication de la licence. En deuxième partie, on va essayer de retrouver tous les templates qui vont pouvoir servir à appliquer la méthode. Et puis un inventaire de toutes les pratiques à exploiter quand on utilise cette méthode. On va voir aussi un agent d'accompagnement qui prend en charge, euh, plus finement cette méthode. Finalement, la création des ponts de OpenKizuna plugins vers OpenKizuna de base. En tant que projet. Car en effet, ces deux plugins vont chaque fois être eux-mêmes développés en suivant la méthodologie P3 Micro-Express. Dès que le git init est prêt et envoyé sur guy [GitHub], alors. Pensait à faire des commits propres à chaque fois que quelque chose a changé. »"
créé: 2026-12-21
mis_a_jour: "2026-12-21 — fait (skill `.opencode/skills/ap-prep-methode/` + les 2 modules P3 exécutés le processus en cas réel — la gouvernance 21/12 est la 8ᵉ étape)"
---

# WP-0124 — Le skill « préparer une nouvelle méthode »

## Objectif

Formaliser le **processus de création d'un module de méthode** en **skill du core**
(transverse à tous les modules — il ne vit dans aucun d'eux), à partir des **cas réels**
exécutés 16/12 (les 2 modules OMIMO, contenu v1 complet) et 21/12 (la gouvernance + le
dogfooding) : les 8 étapes, les garde-fous, les modèles de référence.

## Critères de réalisation

- [x] **La skill** : `.opencode/skills/ap-prep-methode/SKILL.md` — mince (le pattern
      `config-kit` : SKILL.md court, chaque point pointe un cas réel du kit), chargée
      quand l'utilisateur veut ajouter une méthode au kit ou compléter un module.
- [x] **Les 8 étapes** (choix · repo · doc · templates · pratiques · agent · câblage core ·
      projet de maintenance) — chacune : le livrable + le modèle de référence (un fichier
      ou un commit existant, rien d'inventé).
- [x] **La règle de licence** (verbatim porteur) : libre de droit → MD + attribution ;
      sinon URL + explication de la licence — portée dans la skill **et** dans les
      WPs-0002 des 2 modules P3 (le cas réel).
- [x] **L'agent d'accompagnement « plus finement »** (verbatim) : les skills par
      **pratique cyclique** (pas seulement par template) — portée dans la skill (étape 6)
      + WP-0004 des 2 modules.
- [x] **Les ponts plugins ↔ base « en tant que projet »** (verbatim) : la 8ᵉ étape (le
      module = un projet openkizuna, dogfooding) — exécutée en cas réel sur les 2 modules
      P3 (21/12 : `projet.md` + `_openkizuna/` versionnés, registres en miroir).
- [x] **Les commits propres** (verbatim) : 1 changement logique = 1 commit — portée dans
      les garde-fous de la skill + appliquée sur les 3 commits du 21/12 (p3 · micro · core).

## Notes

- **Cas réels de référence** : `method-p3express` (commit `d8ea4ed`) ·
  `method-micro-p3express` (commit `f336201`) — les 2 modules OMIMO sont la **1ʳᵉ
  exécution complète** du processus ; la skill est **extrapolée** de ces cas (pas
  inversée : la skill décrit, les repos prouvent).
- **Hors périmètre** : l'exécution de WP-0002…0004 des 2 modules (leur backlog, leur
  go/no-go hebdo) · les 6 squelettes de 16/12 (leur v1 = l'application de cette skill,
  à caler dans leur propre projet de maintenance).
- **Casquette** : cp (exécution) — sponsor = le porteur (GO 21/12, verbatim).
