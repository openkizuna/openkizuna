---
wp_id: WP-0127
titre: "kizuna new — projet.md depuis un template VIERGE ({{NOM}}/{{DATE}}) : plus la fiche du kit copiée"
type: fix
statut: fait
priorite: haute
phase: Execution
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 21-22/12 (cas réel : un projet de test externe — nom masqué, repo publique) : kizuna new copiait le projet.md PROPRE DU KIT comme template, mais le pré-remplissage ne remplaçait que les valeurs VIDES (key: \"\") — absentes d'une fiche remplie → chaque nouveau projet héritait de la fiche du kit BYTE-IDENTIQUE (projet: \"openkizuna\", corps = la doc openkizuna). Dégât trouvé le 22/12 en réparant le projet de test : <projet>/projet.md = le manifeste du kit (MD5 3A46F2CB8CA57CD28A60F000E539D57A). Le kit avait rempli sa fiche le 30/11 (commit 2002709, qui a effacé le placeholder <Nom du projet> présent dans 479f407) : depuis, `new` ne produisait plus rien d'exploitable. Le vrai template à placeholders existait déjà (tools/templates/fiche-projet.md) mais n'était utilisé que pour _openkizuna/fiche.md. 2ᵉ victime identifiée, hors périmètre (héritage du découpage M2 = clone du snapshot monolithe, à signaler au porteur) : method-lean/projet.md."
créé: 2026-12-22
mis_a_jour: "2026-12-22 — fait (template tools/templates/projet.md + bascule des 2 moteurs Win/Unix + test sandbox new testwp : fiche vierge, 0 placeholder restant, H1 remplie ; le projet de test réparé (commit e385633 dans sa repo))"
---

# WP-0127 — `new` : `projet.md` depuis un template vierge, plus la fiche du kit

## Objectif

`kizuna new <nom>` doit créer un `projet.md` **vierge et propre** (identité du nouveau
projet, corps `[À remplir]`), **jamais la fiche du kit**. L'ancienne source
(`$ROOT/projet.md`, la fiche du kit) est **remplie** — le pré-remplissage
(regex `key: ""` → valeur, `# <Nom du projet>` → nom) n'opérait sur **rien** →
copie brute byte-identique du manifeste du kit : tout projet créé se présentait
comme un second openkizuna (`projet: "openkizuna"`, `créé: 2026-10-26`).

## Critères de réalisation

- [x] **Template vierge** `tools/templates/projet.md` : frontmatter générique
  (`projet: "{{NOM}}"`, `créé: {{DATE}}`, rôles vides) + corps vierge
  `[À remplir]` (structure = la fiche du projet de test réparée : résumé / 4 rôles / état des
  phases / liens). Sans BOM (cohérent avec `fiche-projet.md`).
- [x] **Win** (`kizuna.win.ps1`, `Deploy-Kit`) : la source = `tools/templates/projet.md`,
  substitution simple `{{NOM}}` / `{{DATE}}` (pattern déjà éprouvé pour `fiche.md`) ;
  template absent → entrée dans `skipped` (message explicite), jamais d'écrasement
  d'un `projet.md` pré-existant. ASCII pur (PS 5.1).
- [x] **Unix** (`kizuna.sh`, `deploy_kit`) : miroir exact (`sed` sur les placeholders,
  nom sécurisé `/ & \`, `elif` sur la présence du template).
- [x] **Le cas testé** : sandbox isolé (moteur + templates + squelettes, sans
  `modules.json`) → `kizuna new testwp` = fiche vierge `projet: "testwp"`,
  `créé: 2026-12-22`, 0 placeholder restant, H1 `# testwp — fiche du projet`.
  Le projet de test réparé dans sa propre repo (`e385633` : manifeste vierge +
  `fiche.md` manquante + squelettes backlog/logs/report).

## Notes

- **Numéro** : tracé WP-0127 — le 0126 était pris entre-temps par le menu contextuel
  (commit `a6d7a13`, session parallèle du 22/12), qui a **embarqué la moitié Win de ce
  fix** dans son commit : d'où le renommage des marqueurs `WP-0126` → `WP-0127` dans
  les 2 moteurs (le contenu du fix est identique, le label suit le ticket).
- **Victimes connues du bug** : le projet de test (réparé) + `method-lean` (héritage M2, **hors
  périmètre** — à décider par le porteur si manifeste à réécrire ou à laisser tel quel).
- **Comportement conservé** : jamais d'écrasement d'un `projet.md` existant
  (`skipped`), même logique que pour `fiche.md` et le reste de `Deploy-Kit`.
