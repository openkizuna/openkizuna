---
wp_id: WP-0120
titre: "first-config — la 1ʳᵉ exécution : placement résilient (Option 2) + la config MD frontmatter + la cascade complète + la suite de la 1ʳᵉ config (okiz / optionnels / workspaces / doc / action)"
statut: a-faire
priorite: haute
type: livrable
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 15/12/2026 — note quotidienne 15/12 (§first-config : « à la première exécution il va afficher qu'il se rend compte qu'il n'y a pas de configuration et va proposer d'être placé au bon endroit… Option 1… Option 2… Conseille moi sur 2 stratégies pour trouver la plus résiliente ») + GO question 1 du plan (verbatim : « je confirme option 2 ») + décision 15/12 D3 + D-config"
créé: 2026-12-15
mis_a_jour: "2026-12-15"
---

# WP-0120 — first-config : la 1ʳᵉ exécution de okiz

## Objectif

Le scénario d'usage 15/12 de bout en bout : **zip téléchargé ou git checkout → 1ʳᵉ exécution →
placement au bon endroit → 1ʳᵉ configuration → prêt à travailler** — sans IA, 1 écran à la
fois, boucle complète (D7).

## Le flux (note quotidienne 15/12, verbatim repris)

1. **Détection** : la 1ʳᵉ exécution se rend compte qu'il **n'y a pas de configuration** →
   propose d'être **placé au bon endroit** (« parfois on est dans /download ou autre et on
   lance l'app »).
   - (a) **confirmer rester là** → on passe à la suite ;
   - (b) **déplacer** : browse de la destination → **validation de la destination AVANT
     l'affichage** (existe, accessible, contenu accepté — position 15/12 : l'**Option 2** est
     la plus résiliente : `cd [destination] ; mv [source] . ; relance` — la destination est le
     shell de travail, la liste est courte, et le script **valide avant** ce qu'il demande) →
     **affiche la liste de commandes à copier-coller et SE TERMINE** (verrou de dossier
     pendant le `mv`) → la **2ᵉ exécution** détecte « installé au bon endroit » → confirme →
     la suite.
2. **La 1ʳᵉ configuration** (menu, 1 écran à la fois, D7) :
   - **configuration générale d'okiz** : le nom du sous-dossier des artefacts (`_openkizuna`
     par défaut), **le mode d'assistance/apprentissage** (défaut : un panneau d'explication
     avant chaque action — D6 15/12), + les options qui apparaîtront pendant le développement
     (« on va voir pendant la réflexion sur ce développement qu'il y a des options qu'on va
     vouloir proposer et c'est ici que ça va se passer » — verbatim) ;
   - **choisir les éléments optionnels** : fouille des workspaces déjà trouvés (leurs configs
     → propositions d'extensions nécessaires) + menu par catégories (méthodes, pratiques,
     skills, documents, agents, scripts, bundle…) + **ajouter un dossier de préconfiguration**
     (les configs template partagées pour un groupe — WP-0119) + configurer les éléments
     optionnels (chaque élément a son **manifeste de config** : ses propriétés + défauts —
     `module.md` 13/12) ;
   - **trouver les workspaces** : les dossiers qui contiennent des workspaces · les **arbres
     de workspace** (un dossier de workspaces peut contenir un workspace, un dossier neutre,
     ou un dossier de workspace) · les workspaces isolés · un dossier où créer des workspaces ;
   - **lire la documentation** et se faire conseiller ;
   - **quitter la configuration et passer à l'action**.

## La config (D-config 15/12)

- **1 fichier Markdown** : **frontmatter** (les clés — la 1ʳᵉ clé = **`config: openkizuna`**
  = la signature du fichier, lue en 1ʳᵉ ligne, déterministe) + **corps = les annotations**
  (lisible humain) — le nom de fichier : `openkizuna.config.md` `[À confirmer]`.
- **La cascade** (confirmée 15/12) : `défauts kit → machine → préconfig → workspace (arbre
  haut→bas, le bas gagne)` — **la valeur effective consultable** (valeur + couche d'origine).
- **Compat lecture de l'ancien format clé-valeur** pendant la migration (pattern 11/12).

## Les critères de réalisation

- [ ] Le flux 1→2 complet (rester / déplacer Option 2 / 2ᵉ exécution) — **boucle complète
      D7** à chaque écran.
- [ ] Le placement **valide la destination avant** d'afficher les commandes ; le script se
      termine après l'affichage (verrou) ; la 2ᵉ exécution **reconnaît** l'état « au bon
      endroit ».
- [ ] La config `openkizuna.config.md` créée à la fin de la 1ʳᵉ config (frontmatter +
      annotations) ; lecture des 2 formats (nouveau + clé-valeur legacy).
- [ ] La cascade lue (défauts / machine / préconfig / workspace-arbre) + **`okiz config
      <clé>`** = valeur effective + couche d'origine.
- [ ] Le menu « trouver les workspaces » (4 sous-actions de la note) + le menu des
      optionnels (fouille + catégories + préconfig + manifestes) + la doc + la sortie
      « passer à l'action ».
- [ ] **Parité PS + bash** ; recette : zip → `okiz` → déplacé → configuré → 1 workspace
      trouvé, **sans IA, 1 écran à la fois**.

## Notes

- **Dépend** : WP-0117 (l'entrée `okiz` + `lib/` — le first-config tourne DÈS l'entrée en
  place) · intersecte : **WP-0119** (le préconfig = une option du first-config) ·
  **WP-0121** (le menu global = ce que « passer à l'action » ouvre) · **WP-0100** (la prise
  en main : le first-config EST la « 1ʳᵉ lancée » du temps 1) · **WP-0107** (la pagination
  du wizard machine — même contrat de boucle) · **D3/D6/D7/D8** (décisions 15/12).
