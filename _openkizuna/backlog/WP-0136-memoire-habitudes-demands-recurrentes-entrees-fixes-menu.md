---
wp_id: WP-0136
titre: "La mémoire des habitudes — les demandes récurrentes de l'utilisateur deviennent des entrées fixes du menu (auto-apprentissage, à 2 niveaux : l'instance + le projet)"
type: amelioration
statut: a-faire
priorite: moyenne
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 22/12/2026 (verbatim) : « Puisqu'on utilise de l'IA. Tout ceci peut être avec une espèce d'auto-apprentissage, que ce soit au niveau de l'instance ou au niveau de chaque projet, avoir une mémoire. qui, justement, dans une discussion floue, repère que l'utilisateur vient souvent sur la même demande et elle, petit à petit, devient un élément du menu fixe. »"
créé: 2026-12-22
mis_a_jour: "2026-12-29 — **renuméroté WP-0129 → WP-0136** (2ᵉ doublon préexistant du 22/12, découvert 29/12 à la passe « renum ») ; 2026-12-22 (tracé sur verbatim — face à l'implémentation de WP-0128 v3/v4)"
---

# WP-0136 - La mémoire des habitudes : les demandes récurrentes → entrées fixes du menu

## Objectif

L'auxiliaire **apprend** les habitudes de l'utilisateur : dans une **discussion floue**, il
**repère que l'utilisateur revient souvent sur la même demande** — et, **petit à petit**,
cette demande **devient une entrée FIXE du menu** (WP-0128). L'apprentissage vit à **deux
niveaux** : **l'instance** (la machine / l'installation — les habitudes globales) et **le
projet** (les habitudes propres au projet).

- **Ce que l'IA fait** : détecter la récurrence dans les discussions (le jugement —
  « la même demande » n'est pas un pattern texte, c'est une sémantique).
- **Ce que le moteur fait** : lire la mémoire + l'afficher dans le menu (le déterministe —
  règle N-002 : l'IA propose, le moteur exécute, la source = un fichier Markdown lu par
  le moteur).
- **La montée en puissance** : une demande **observée** (journal des demandes) →
  **récurrence détectée** (≥ N occurrences, [à trancher : N]) → **proposée** à
  l'utilisateur (« tu reviens souvent sur X — l'ajoute au menu fixe ? ») → **validée**
  = **entrée fixe du menu** (l'utilisateur tranche, l'apprentissage ne décide pas —
  même posture que le skill de conseil : le conseil se pose en question).

## 1. Les 2 niveaux de mémoire

| Niveau | Où | Contenu | Exemple |
|---|---|---|---|
| **instance** (machine / installation) | `~/.config/openkizuna/memoire.md` (hors git, pattern des capacités) | les habitudes **globales** — valent pour tous les projets | « toujours vérifier le git avant de finir » |
| **projet** | `<projet>/_openkizuna/registry/memoire.md` (versionné avec le kit, pattern WP-0112) | les habitudes **du projet** | « dans ce projet, on commence toujours par le rapport de phase » |

- **1 fichier Markdown par niveau**, frontmatter + corps (convention du kit : N-005) —
  **lisible humain** (l'utilisateur peut voir, corriger, supprimer une habitude).
- **La cascade = l'instance + le projet** (comme la config, D5 15/12) : le menu du
  projet = les entrées fixes **du projet** + les entrées fixes **de l'instance**
  (le projet ne dédouble pas l'instance, il y ajoute).
- **Le verbatim** : « que ce soit au niveau de l'instance ou au niveau de chaque
  projet » — les 2 niveaux sont **tous deux demandés**, pas l'un ou l'autre.

## 2. Le cycle d'apprentissage (le fil de réalisation)

1. **Observer** : l'IA note les **demandes récurrentes** qu'elle entend (le fichier
   mémoire est alimenté par l'IA — c'est la seule partie non déterministe ; le format
   est contraint par le moteur : `date · demande (reformulée courte) · source`).
2. **Compter** : le moteur (natif) compte les occurrences par habitude (lecture
   déterministe du fichier) — `[à trancher : le seuil de récurrence + la fenêtre
   temporelle]`.
3. **Proposer** : à la récurrence atteinte, l'IA **pose la question** (« tu reviens
   souvent sur X — je l'ajoute au menu fixe ? ») — jamais d'ajout silencieux.
4. **Fixer** : l'utilisateur valide → l'entrée passe **`fixe: oui`** dans le fichier
   mémoire → le menu (WP-0128) l'affiche comme **entrée fixe** (entre le cadrage
   défaut et les skills « à côté »).
5. **Oublier** : une entrée fixe peut être **retirée** par l'utilisateur (le fichier
   est éditable — la mémoire n'est pas un verrou).

## 3. Le menu (WP-0128) — la place des entrées fixes

Le menu « très cadrant » (WP-0128 v3) s'étend d'une section :

```
=== Menu : <projet>  (cadrage) ===
  <annonce 1 ligne : Nom — phase — Méthode — Répertoire  (gate : X)>
  Prochaine action : …

  Entrées fixes (habitudes apprises) :        ← CE WP
    1. <habitude du projet>   [projet]
    2. <habitude globale>     [instance]

  À côté (les skills) :
    1. Compléter les documents recommandés  → …
    2. Ajouter des éléments de travail      → …
    …
```

- **Zéro entrée fixe = la section n'apparaît pas** (pas de section vide).
- **La source** : `Get-Memoire` (moteur, PS+sh en parité) — lit les 2 fichiers,
  fusionne (instance + projet), filtre `fixe: oui`.

## Les critères de réalisation

- [ ] **Le format** : `memoire.md` (2 niveaux) — frontmatter (`config: openkizuna` +
      `niveau: instance|projet`) + corps = les habitudes (1 bloc par habitude :
      description courte, occurrences, `fixe: oui|non`, date d'apparition).
- [ ] **La lecture moteur** : `Get-Memoire` / `memoire` (PS+sh, parité) — fusion
      instance + projet, affiche les entrées fixes (commande `kizuna memoire` =
      l'affiche + le détail des occurrences).
- [ ] **Le menu** : la section « Entrées fixes » dans `Cmd-Menu` / `cmd_menu`
      (PS+sh, parité) — entre le cadrage défaut et les skills « à côté ».
- [ ] **Le protocole agent** : la règle d'observation + de proposition dans
      `AGENT-projet.md` §3 (l'IA alimente le fichier, propose la fixation, ne décide
      pas) + `openkizuna-projet.md`.
- [ ] **Le seuil** : `[à trancher]` N occurrences + fenêtre temporelle.
- [ ] **Recette** : `kizuna memoire` (instance seule / projet seul / les 2) +
      `kizuna menu` avec 0 / 1 / 2 entrées fixes ; parité PS/bash.
- [ ] **Docs** : `docs/install.md` (la commande) + README (la mémoire, 1 paragraphe).

## Notes

- **Affinités** : **WP-0128** (le menu « très cadrant » — ce WP ajoute la section
  « Entrées fixes » ; le skill de conseil y est adjacent : le conseil = la question
  « que faire ? », la mémoire = « tu reviens toujours à ça ») · **WP-0077** (la
  config en 2 natures — la mémoire = 3ᵉ nature ? [à trancher] : elle est une
  **préférence apprise**, pas une capacité) · **D5 (15/12)** (la cascade
  défauts→machine→préconfig→workspace — la mémoire s'y insère : machine (instance)
  + workspace (projet)) · **N-023** (la mémoire d'instance est **hors git** — comme
  les capacités : aucune donnée de machine dans le repo).
- **Posture** : l'apprentissage **propose, ne décide pas** — la fixation au menu est
  **toujours validée par l'utilisateur** (règle de voix WP-0128 : on fait d'abord ce
  que l'utilisateur a en tête).
- **Dépend** : WP-0128 (la structure du menu v3/v4 — la section « Entrées fixes » se
  greffe dessus) ; peut être implémenté **après** v4 (le menu existe d'abord).
