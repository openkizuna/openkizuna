---
wp_id: WP-0114
titre: "Module.md — le descripteur de module (format + exemples method/plugin/practice)"
type: livrable
statut: en cours
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 13/12/2026 — découle du WP-0113 (tracé même session, GO « reco partout ») : le descripteur est la pièce contractuelle de l'architecture modules"
créé: 2026-12-13
mis_a_jour: 2026-12-14
---

# WP-0114 — `module.md`, le descripteur de module

## Objectif

Définir et livrer le **descripteur `module.md`** — le contrat entre un module
(méthode, plugin ou pratique) et le kit qui le consomme. C'est ce que le registre
de modules (WP-0115) lit, et ce que l'humain lit avant d'installer.

## Critères de réalisation

- [ ] **Le format** (frontmatter YAML, convention du kit — 1 fichier = 1 objet) :
      `nom` (id du module, sans préfixe : le préfixe est dans le **nom du repo**) ·
      `type: method|plugin|practice` · `version` (semver) · `core_min` (version du
      core requise) · `config_keys` (liste des clés de config que le module consomme
      — ex. `openproject_url` pour un plugin de sync) · `skills` (chemin du dossier
      des skills apportées, optionnel) · `licence` (MIT par défaut ; CC BY-SA pour
      Gih) + corps libre (description, prérequis, exemples de config).
- [ ] **3 exemples réels** (1 par type) : `method-pm2/module.md` ·
      `plugin-<un connecteur>/module.md` (quand WP-0111 migre op_sync — sinon le
      plugin sous licence local WP-0110 comme 1ᵉʳ exemple réel) · `practice-<une
      pratique>/module.md` (ex. notes en vrac, quand elle est extraite).
- [ ] **La doc** : section « Créer un module » dans le README de l'org +
      `module-template/` (template GitHub, WP-0113) + `docs/guide.md` (§ personnalisation).
- [ ] **La compat WP-0110** : le descripteur s'applique **totalement** aux plugins
      sous licence **locaux sans forge** (même contrat, même lecture — le registre
      ne distingue pas forge/local, seulement le chemin/URL).
- [ ] **Tests** : le registre (WP-0115) valide un `module.md` (erreurs claires :
      champ manquant, `type` inconnu, `core_min` non satisfait) — sandbox.

## Exécution (14/12)

- **Le format est livré** : `nom` · `type` · `version` · `core_min` · `config_keys` · `skills` · `licence` — porté par les **15 `module.md`** des repos `method-*` (1 par type existant : method ; plugin/practice à la demande).
- **Reste** : le 1ᵉʳ exemple `plugin-*` (quand WP-0111 migre un connecteur) · le 1ᵉʳ `practice-*` (quand une pratique est extraite) · la validation machine par le registre (WP-0115).

## Notes

- **Affinités** : WP-0113 (l'architecture — ce WP est sa pièce contractuelle) ·
  WP-0115 (le registre — 1ᵉʳ consommateur machine) · WP-0110 (le plugin local sous
  licence = 1ᵉʳ consommateur réel) · convention frontmatter du kit (`backlog/README.md`
  — le pattern déjà éprouvé : machine + lisible).
- **Décision à l'exécution** : `type: practice` — les pratiques n'ont **pas** de flux
  (décision 27/11 : outil d'action sans flux) : le descripteur doit rester compatible
  (pas d'obligation de phases/gates) ; les pratiques apportent skills + doc, pas de
  référentiel de phases.
