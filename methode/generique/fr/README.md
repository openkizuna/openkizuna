# methode/generique/ — l'interméthode

> **Ce que c'est** : l'espace des **types interméthodes** — les types d'objets qui existent
> **dans plusieurs méthodes** (tâche, livrable, risque, partie prenante, …) et qui portent un
> **nom interméthode** : la fiche du **nom commun** (les éléments de la transversalité), qui
> **pointe vers les fiches spécialisées** de chaque méthode en **présentant les nuances**.
> Les fiches des méthodes restent la source de vérité du contenu ; ici vit **la langue commune**,
> jamais une méthode supplémentaire.

## Pourquoi un espace dédié (et pas « une méthode générique »)

- La décision 27/11 (**le kit cède**) : le kit ne possède plus le vocabulaire du type de
  chantier — la **méthode active** le fournit. Une « méthode sans méthode » posée au même
  niveau que PM²/Scrum/ITIL4 **reprendrait le nommage** que la décision lui a retiré.
- Décision 29/11 : les **phases d'un chantier sont fournies par sa méthode** — un dossier
  `generique/` placé comme méthode livrerait de fausses phases.
- Un espace de **notes objet** (décision 01/12 — « 1 note par type ») n'est **ni un flux, ni un
  référentiel d'artefacts** : il n'entre donc **pas** dans la découverte des méthodes
  (WP-0045 : présence dans `methode/<M>/<lang>/` + `referentiel*.md` → skills générées).
  Aucune skill n'est générée ici — ces notes **ne déclenchent rien**, elles **éclairent**.

## Les règles de la couche (01/12)

| Règle | Contenu |
|---|---|
| **1 type = 1 note** | `objets/<slug>.md` — le nom interméthode est le slug |
| **1ʳᵉ occurrence** | **nom complet (interméthode)** — règle pédagogique 10/11 (WP-0035) |
| **Définition** | le type est **défini dans CHAQUE méthode** (les propriétés y vivent) ; la fiche interméthode **ne définit rien de plus** — elle dit **ce qui est commun** et **pointe** vers les fiches spécialisées **en présentant les nuances** |
| **Jamais de drifte** | la fiche interméthode **cite** les fiches de méthode, ne les réécrit pas — source de vérité = les fiches spécialisées (même discipline que `docs/synthese-methodes.md`) |
| **Comportement** | quand on travaille un objet **sans méthode active** (un WP du `_openkizuna` du kit, un chantier « projet-générique »), c'est **cette fiche** qui s'applique |

## Lien avec l'espace des normes (WP-0048)

Ces fiches sont des **notes de langage commun**, **pas des normes** : elles **ne valident
rien** (pas d'outil de validation, pas de champs « attendus »). Le passage à des normes
(« les informations attendues dans chaque Markdown » + validateur + réparation) relève de
**WP-0048** — la présente couche peut alors y servir de **matière première** (les types
interméthodes = les candidats naturels du dictionnaire commun). Référentiel existant à
réutiliser plutôt qu'à recréer :
[Work Structure Dictionary](https://github.com/Moosh-be/projet-personnel-8/)
(« pas une méthode, pas un framework, un langage commun » — 41 objets, `README` + `schema`
par objet, 6 troncs communs).

## Catalogue des notes

| Note interméthode | Définit dans | Pointe vers |
|---|---|---|
| [Paquet de travail](objets/paquet-de-travail.md) | kit (`_openkizuna/backlog/`) | PM² plan de travail (PM2-06) · Scrum user story · PMBOK WBS · PRINCE2 WBS · ISO 21502 |

> **1ʳᵉ note** : *paquet de travail* (01/12 — discussion « types de WP »). Les autres types
> (livrable, risque, partie prenante, problème, décision, …) = **1 note chacun au besoin**,
> dans l'ordre où ils sont discutés.
