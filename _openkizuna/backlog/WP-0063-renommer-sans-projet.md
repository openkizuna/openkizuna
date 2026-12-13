---
wp_id: WP-0063
titre: "Opération de renommage complète — « openkizuna » (sans « PROJET », sans « assistant »)"
type: livrable
statut: en-cours
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-231"
source: "session du 27/11/2026 — décision 27/11 (opération de renommage complète) — le nom : journal-echanges 010 (traité 11/12) + 023 (traité 11/12) = « openkizuna »"
créé: 2026-11-27
mis_a_jour: "2026-12-11 (v27bs : passe contenu exécutée + compat zéro-breaking + journaux traités + décision consignée — reste le renommage racine)"
op_id_doublon: [PROJET-90, PROJET-159]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-231
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487937"
---

# WP-0063 — Opération de renommage complète (« openkizuna »)

## Objectif

Retirer le mot **« PROJET »** du **nom du repo git** et du **répertoire** du kit
— **nom tranché 11/12 (utilisateur) : « openkizuna »** — opération **complète**
(toutes les références), sous la **politique de versionnage** (pas de breaking change).

## Le nom (tranché 11/12)

- **openkizuna** (tranchement utilisateur 11/12, verbatim ; sens « open » + 絆/kizuna = lien) —
  remplace « auxiliaire » (03/12, journal 023) et « assistant-méthode » (30/11, journal 018).
- Cascade (réponse au journal 023) : repo/répertoire = **openkizuna** (journal 010 traité) ·
  compagnons = **openkizuna-méthode** / **openkizuna-méthode-votre organisation** · moteur =
  **kizuna.ps1/sh** · marqueur = `.openkizuna.version` · agent = `openkizuna-projet` ·
  lanceur/bootstrap = `lanceur-openkizuna.*` / `bootstrap-openkizuna.*`.
- **Vocabulaire d'affichage 08/12 transposé** : « auxiliaire » → **openkizuna**
  (38 occurrences, configure + docs/portail) ; « chantier » **conservé** pour l'espace
  de travail (la tentative 08/12 se poursuit sur ce point seul).

## L'opération complète (inventaire)

- [x] **Passe contenu (11/12)** : 102 fichiers / 313 remplacements (script, dry-run +
      revue des 11 résidus = tous historiques légitimes) + **9 `git mv`**
      (`kizuna.ps1/sh` · `.openkizuna.version` · `tools/templates/lanceur-openkizuna.*` +
      `bootstrap-openkizuna.*` · `.opencode/agent/openkizuna-projet.md` ·
      `.opencode/command/openkizuna-menu.md`)
- [x] **Compat legacy zéro-breaking (11/12)** : config machine = **6 noms lus**
      (3 neufs + 3 anciens, écriture neufs seulement) · **bundles anciens valides**
      (moteur/lanceurs/bootstraps acceptent `assistant.ps1/sh` + `.assistant.version`) ·
      env `ASSISTANT_*` conservés · `opencode.json` `default_agent` = `openkizuna-projet`
- [x] **Transparence (décision 08/12)** : README fr/en — titres sans « (nom provisoire) » +
      **encadré tête** renvoyant au journal (010→027) + section « Et l'assistance dans
      tout ça ? » (EN/FR, ancre mise à jour)
- [x] **Audit de collision web** (dépendance WP-0062) : **0 collision exacte**
      « openkizuna » (11/12)
- [x] **Journaux** : 010 + 023 **traités** (11/12) ; 018 reste traité (historique 30/11,
      supplanté — dit dans 023)
- [x] **Décision consignée** dans `decisions.md` (ligne 11/12)
- [x] **Repo git GitHub** (public : `openkizuna/openkizuna` — transféré depuis `Moosh-be` le 13/12, redirect auto) + **fork de votre organisation** (gitlab :
      `openkizuna-organisation`, remote `upstream` = chemin local du dev → à recâbler)
- [ ] **Répertoire local** du kit (la session tourne dedans → hors session + `session.move`)
- [ ] **Fiches portefeuille** (`portefeuille-assistant/chantiers/` — 3 fiches) +
      **inventaire machine** (`~/.assistant/inventaire.md`)
- [ ] **Migration des projets existants** : « chaque projet migre quand il le sent » —
      **non rétroactive** (antécédent : `meta_folder` WP-0018) — le bundle conserve les
      anciens noms / références (politique versions 04/11)
- [ ] **Retitre OP** PROJET-231 (optionnel, après le renommage)

## Critères de réalisation

- [x] Nom tranché (journal 010 → traité) + consigné dans `decisions.md`
- [ ] Nouveau nom appliqué au repo de dev + à la copie bundle
- [x] Les projets existants continuent de fonctionner avec l'ancien nom (zéro breaking —
      la compat 6 noms + marqueurs anciens est dans le moteur 11/12)
- [x] Zéro occurrence de « PROJET » dans le nom du repo / répertoire (le concept de
      « projet » dans les textes **n'est PAS** renommé — seulement les noms du kit)

## Notes

- **Dépend de** : WP-0062 (vocabulaire neutre — le nom doit passer l'audit de collision)
  → **audit fait 11/12 : 0 collision exacte « openkizuna »** (des projets « kizuna »
  indépendants — kizuna.codes, 01men/kizuna, ts-kizuna, ourkizuna.com — aucun nommé
  openkizuna ; le 2ᵉ temps « racine » reste à faire).
- Le renommage éventuel de `projet.md` (le manifeste d'un chantier) est une
  **décision distincte** — c'est la data d'un chantier, pas le nom du kit
  (ouvert dans WP-0062).
- **Incident de passe 11/12** (signalé) : 1ʳᵉ passe script + `git checkout --` de
  rollback a perdu la ligne `mis_a_jour` v27bq non commitée de `fiche.md` —
  **restaurée depuis le diff sauvegardé** (v27br) puis complétée (v27bs) ; les 3 autres
  fichiers pré-modifiés (WP-0077/0096, decisions) étaient intacts (vérifié au diff).
