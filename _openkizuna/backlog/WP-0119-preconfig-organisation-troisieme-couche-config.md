---
wp_id: WP-0119
titre: "Le préconfig d'organisation — la 3ᵉ couche de config (défauts kit → préconfig → machine → workspace) + la disparition du fork de code (repo openkizuna-default-config-rtbf)"
statut: a-faire
priorite: haute
type: livrable
phase: Planification
roles: [sponsor, cp]
sp_id: ""
op_id: ""
source: "session du 15/12/2026 — feedback bootstrap point 3 (verbatim : « ce fork doit disparaitre et devenir un repo "préconfig" c'est à dire un fichier config qui vient se mettre entre les valeurs par défaut d'okiz, et la config locale ») + GO question 6 du plan (verbatim : « on peut supprimer, on va faire un nouveau repo openkizuna-default-config-rtbf ») + note quotidienne 15/12 §ajouter les options"
créé: 2026-12-15
mis_a_jour: "2026-12-15 (tracé ; les 4 questions de conception = journal 038, tag draft — le plan du WP se précise au tranchage)"
---

# WP-0119 — Le préconfig : la 3ᵉ couche de config (remplace le fork)

## Objectif

La « Portée 2 » (30/11 : « fork préconfiguré de l'organisation ») devient **un repo de
préconfig** : **un fichier config qui se met ENTRE les valeurs par défaut d'openkiz et la
config locale** — le fork de code disparaît, le **core reste intouchable** (13/12). Le 1ᵉʳ
cas réel : **`openkizuna-default-config-rtbf`** (RTBF — l'organisation du workspace de test
`openkizuna-ia4rtbf`).

## Les 4 couches de la cascade (confirmée 15/12)

```
défauts kit (le code du kit)
  → préconfig (1 repo template par groupe/organisation — EX : openkizuna-default-config-rtbf)
    → config machine (l'instance — ~/.openkizuna.config ou équivalent XDG)
      → workspace (et son ARBRE : un dossier de workspaces peut contenir workspaces /
                    dossiers neutres / dossiers de workspaces — du plus HAUT vers le plus
                    BAS, le BAS GAGNE)
```

- **Chaque valeur effective est consultable** : commande `okiz config <clé>` = la valeur +
  **sa couche d'origine** (le feedback 15/12 : « on peut retrouver la valeur effective avec
  un système de cascade »).

## Les critères de réalisation

- [ ] **Le format du repo préconfig** : `[À trancher — journal 038 Q1]` — 1 fichier
      `openkizuna.config.md` à la racine (frontmatter `config: openkizuna` + annotations,
      même format que la config machine — D-config 15/12) **ou** plusieurs fichiers (1 par
      module, pour laisser les `module.md` s'y greffer).
- [ ] **Le pointeur** : `[À trancher — journal 038 Q2]` — dans la config partagée du
      workspace (`_openkizuna/registry/connexions.md` — clé `preconfig_git` ?) ou dans la
      config machine (chaque machine peut avoir un préconfig différent) ?
- [ ] **L'ordre de fusion** : `[À trancher — journal 038 Q3]` — confirmation de l'ordre
      `défauts → préconfig → machine → workspace (arbre, le bas gagne)`.
- [ ] **Le manifeste de module** : `[À trancher — journal 038 Q4]` — comment un `module.md`
      (13/12) s'y greffe : le préconfig déclare-t-il `modules = [...]` à la place du kit ?
- [ ] **La lecture** : le moteur (ou la façade) **lit la cascade** (déterministe, sans IA) —
      zéro écrasement, zéro import à l'exécution (le pattern « plugin = 1 dossier à copier »
      06/12 reste intact : le préconfig est **lu**, pas exécuté).
- [ ] **Le 1ᵉʳ repo réel** : `openkizuna-default-config-rtbf` créé (org `openkizuna` GitHub ?
      ou GitLab l'organisation RTBF ? `[À trancher]` — la politique 17/11 : le contenu
      organisation n'est **jamais** sur le public ; si RTBF a une forge, le préconfig y vit,
      sinon repo local sans forge pattern WP-0110).
- [ ] **La disparition du fork** : le fork de code `openkizuna-rtbf` (GitLab) est **supprimé**
      (GO 15/12) — après : (a) récupération de ce qui est à garder (les config RTBF → le
      préconfig) ; (b) le workspace `openkizuna-ia4rtbf` pointe sur le préconfig.
- [ ] **Parité PS + bash** ; recette : 1 préconfig de test appliquée à `openkizuna-ia4rtbf`
      sans toucher au core (la cascade se lit : la valeur effective + sa couche).

## Notes

- **Dépend** : le tranchage du **journal 038** (les 4 questions ci-dessus, tag draft) — le
  plan se précise au tranchage ; la **décision de direction** (15/12 D5b) est déjà posée.
- **Intersections** : **WP-0115** (le registre de modules — le préconfig peut déclarer des
  modules) · **06/12** (la config 2 natures : le préconfig = les **préférences** partagées,
  les **capacités** restent machine) · **13/12** (1 module = 1 repo, core intouchable) ·
  **17/11** (politique du fork unidirectionnelle — le préconfig **supplante** le fork de code
  pour la Personnalisation) · **WP-0118** (le bootstrap v2 doit **connaître** le préconfig —
  l'installer le propose-t-il ?).
