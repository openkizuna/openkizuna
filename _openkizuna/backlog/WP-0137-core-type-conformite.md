---
wp_id: WP-0137
titre: "Nouveau type de module `conformite` — contrat `module.md` (categorie/ref/date_maj) + frontmatter projet `conformites:` + registre"
type: livrable
statut: a-faire
priorite: moyenne
phase: Execution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 29/12/2026 — décision « go » sur la liste en attente (design vague 1 tracé 29/12) ; le module de conformité n'est ni une méthode (pas de flux de phases) ni un plugin (pas de config) ni une pratique (il apporte un référentiel + un questionnaire)"
créé: 2026-12-30
mis_a_jour: "2026-12-30 — tracé"
---

# WP-0137 — Le type de module `conformite` (feature core)

## Objectif

Permettre au kit de **consommer des modules de conformité** en modules de
première classe : un nouveau `type: conformite` dans le descripteur
`module.md` (WP-0114), le projet qui déclare les conformités qu'il cible,
et le registre (WP-0115) qui valide le type **sans breaking** des types
existants. C'est la pièce qui rend les modules `conforme-*` (WP-0138 →
0144) branchables.

## Critères de réalisation

- [ ] **Le contrat `module.md`** : `type: conformite` + les champs
      spécifiques `categorie` (`reglementaire` | `qualification` |
      `certification`) · `ref` (la référence de la norme — ex.
      « RGPD (UE) 2016/679 ») · `date_maj` (la date de dernière revue du
      contenu face à la norme) — extension de WP-0114, types existants
      inchangés.
- [ ] **Le frontmatter projet** : le champ `conformites:` (liste des
      modules de conformité appliqués au projet — ex.
      `[conforme-rgpd, conforme-cra]`) — lu par le moteur, affiché dans
      l'annonce de session (WP-0128).
- [ ] **Le registre** (WP-0115) : lit et valide `type: conformite`
      (erreurs claires : champ manquant, `categorie` inconnue) ; un module
      `conformite` = skills + doc + questionnaire — **pas de
      différentiel de phases/gates** (comme `practice`, décision 27/11
      WP-0114).
- [ ] **La doc** : section « modules de conformité » dans le README de
      l'org — ce qu'un module de conformité apporte : un
      **questionnaire de périmètre** → un verdict d'applicabilité + une
      checklist adaptée.
- [ ] **Tests** : sandbox — un projet avec `conformites:` + un module
      `conforme-*` installé, le moteur lit la déclaration ; un projet sans
      `conformites:` = zéro impact (dégradation).

## Notes

- **Impact core minimal** (décision 29/12) : registre + frontmatter, pas
  de greffage de gates dans ce WP — le **check d'applicabilité aux
  transitions de phase** (greffe sur les gates du cycle) = un WP à tracer
  quand ce WP sera livré.
- **Les modules eux-mêmes** = 1 repo `conforme-<x>` chacun
  (WP-0138 → 0144) — la vague 1 : CRA (haute — le kit est le produit
  concerné), RGPD (haute), NIS2, DORA, ISO 27001, RGAA, SOCI (à
  confirmer).
