---
doc: "generique/objets/paquet-de-travail"
lang: "fr"
statut: en cours
date_maj: "2026-12-01"
source: "session du 01/12/2026 — discussion « types de WP » : 1 note par type + nom interméthode + fiche du nom commun"
---

# Paquet de travail (interméthode)

> **Lecture** : le **paquet de travail** (interméthode) est l'**unité de travail assignable**
> d'un chantier — l'objet sur lequel on porte **assignation**, **statut**, **avancement** et
> **effort estimé**. Le type est **défini dans chaque méthode** (les propriétés y vivent) ;
> cette fiche dit ce qui est **commun** et **pointe** vers les fiches spécialisées en
> **présentant les nuances**. Elle ne définit rien de plus.

## Ce qui est commun (la transversalité)

- **Un objet de travail fermé** : un périmètre qui finit (des critères de « fini »).
- **Un porteur** : quelqu'un ou quelque chose y est **assigné** (rôle effectif, délégation).
- **Un état de vie** : à faire / en cours / fait / bloqué / annulé (cycle léger).
- **Une taille honnête** : la granularité est fixée par le chantier, pas par la méthode —
  « un WP = une tâche faisable, pas un livrable entier » (`_openkizuna/backlog/README.md`).
- **Traçabilité** : une source (d'où il vient) et une date de création — jamais de
  suppression, jamais de réutilisation d'identifiant.

## Les fiches spécialisées (nom interméthode → définition par méthode)

| Méthode | Nom local | Fiche | Nuance présentée |
|---|---|---|---|
| **kit** (gouvernance `_openkizuna`, agnostique) | **WP — package de travail** | `_openkizuna/backlog/README.md` | l'unité du **déploiement** du kit (un fichier = 1 WP, frontmatter = ticket machine) ; `type` = **livrable / amélioration / fix** — une **orientation valeur**, pas une nature d'objet |
| **PM²** | *unité du* [Plan de travail (PM2-06)](../../PM2/fr/02%20Planification/PM2-06.P-plan-de-travail.md) · *livrable* (PM2-08) | le **plan de travail** est le catalogue des **activités** (WBS) du projet ; la **planification** (délais, jalons) est un artefact séparé — et le **livrable** (PM2-08) est l'objet **accepté** à l'issue : le paquet de travail **mène** au livrable, il n'en est pas |
| **Scrum** | [user story](../../Scrum/fr/dossier.md) · *task* | le **backlog** est **ordré par valeur** (le PO ordonne, la développe pas) ; le **sprint** est le cadenceur — la taille se juge à l'**estimation relative** (story points), pas aux critères de fini du plan de travail |
| **PMBOK (+PMBOK 8ᵉ)** | [WBS — Work Breakdown Structure](../../PMP/fr/dossier.md) | la décomposition est **au service du livrable** (100 % rule) ; le paquet de travail = la **feuille** de la WBS (work package) — la méthode décrit la **connaissance** (non prescriptive), le flux reste au choix |
| **PRINCE2** | [Work Package](../../PRINCE2/fr/dossier.md) | le WBS PRINCE2 est **prescriptif** : chaque Work Package a **sa** gamme, ses **mesures de progrès** et son **réception** — c'est le plus **formalisé** des cousins (chaque paquet est **accepté** à la fin) |
| **ISO 21502** (norme) | *work package* | [À confirmer : lecture de la norme — pas lue en session] | la norme internationale de gouvernance de projet ; le terme courant en anglais pour ce même objet |

> Les méthodes avec **place réservée** (0 template dans le kit) pointent vers leur
> [dossier de méthode](../../../../docs/synthese-methodes.md) — pas de fiche template à citer.
> Tout fait externe absent des dossiers de méthode est `[À confirmer]`, jamais inventé.

## Où la nuance compte (ce qui se joue à l'échelle du type)

- **Planification vs valeur** : PM²/PRINCE2/PMBOK pensent le paquet de travail en
  **délais + jalon + acceptation** ; Scrum pense **valeur ordonnée + cadence**. Un même
  objet peut porter les deux (pont PM²-Agile) — mais **1 seul ordonnancement à la fois**.
- **Le livrable n'est pas le paquet de travail** : dans le kit le `type: livrable` d'un WP
  parle de **l'orientation** (ce WP produit une valeur livrée à l'utilisateur), pas de
  l'objet **accepté** (PM2-08). Les deux vocabulaires coexistent — ne pas fusionner.
- **L'acceptation** : PRINCE2 = par paquet (formel) · PM² = par livrable (PM2-08) ·
  Scrum = par Increment (sprint review) — trois **portes** différentes sur le même objet.

## Liens

- [README de l'espace](../README.md) · [synthèse transversale des 13 méthodes](../../../../docs/synthese-methodes.md)
- [WP-0048 — espace des normes](../../../../_openkizuna/backlog/WP-0048-normes-objets-metiers.md)
  (le passage « note de langage → norme validée ») · [Work Structure Dictionary](https://github.com/Moosh-be/projet-personnel-8/)
  (dictionnaire existant — `26-workpackages` y est déjà un objet)
