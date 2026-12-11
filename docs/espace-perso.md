# L'espace perso de contribution aux projets

> **La règle en une phrase** : l'assistant ne « prend » **jamais** dans l'espace perso —
> c'est l'espace perso qui **pousse** vers les chantiers (direction stricte **perso →
> chantier**), par action explicite et sur autorisation. (Décision 29/11.)

## Pourquoi cette règle

- Un **chantier** (repo) porte le **contenu partagé / partageable** : celui de **tous**
  les participants.
- L'**espace perso** (second cerveau, notes personnelles, « 01 PROJETS » d'un vault…)
  porte la **vision de la personne** : ses pensées, son jardin secret, ses visions, sa
  contribution personnelle aux projets.
- Les **doubles** entre les deux sont donc **volontaires** : même sujet, deux points de
  vue (partagé vs perso). Ce n'est pas un doublon à dédoublonner — c'est la frontière.
- Conséquence : **l'assistant ne scanne jamais l'espace perso automatiquement** (ni au
  démarrage, ni dans un scan de portefeuille, ni en mode rattrapage). S'il le faisait,
  du contenu confidentiel finirait dans les données du portefeuille — **l'inverse de la
  direction voulue**.

## Ce qui existe (29/11)

| Élément | Où | Rôle |
|---|---|---|
| **Config** `espace_perso` | `.openkizuna.config` (machine — liée à la **personne**, pas au repo partagé) | l'emplacement du répertoire d'idées perso sur les projets ; absent = rien n'est actif |
| **Config** `rapport_convergence` (défaut `rapport-convergence.md`) + `rapport_convergence_chemin` (défaut = `espace_perso`) | idem | le nom et l'emplacement du rapport de convergence |
| **Skill** `ap-convergence-perso` | bundle `.opencode/skills/` | la convergence **sur autorisation** : lecture seule → rapport écrit **dans l'espace perso** |
| **Note** `_portefeuille.md` | 1 par projet perso (optionnelle, à la racine du projet) | identifie le chantier du portefeuille + stocke des infos ; l'assistant peut la **lire** à l'exécution pour faciliter les push perso → chantier |

## Le flux, dans l'ordre

1. **Autorisation** : tu demandes (ou l'assistant propose) → l'assistant demande
   explicitement l'autorisation de **lire** l'espace perso.
2. **Scan lecture seule** : les projets de l'espace perso + les notes `_portefeuille.md`.
3. **Convergence** : chaque projet perso est matché contre les chantiers du portefeuille
   (exact / proche `[À confirmer]` / aucun).
4. **Rapport** : écrit **dans l'espace perso** (son chez-lui) — les convergences, les
   projets perso sans convergence (ils restent perso), les recommandations.
   **Zéro écriture** côté portefeuille / chantiers.
5. **Push** (action séparée, plus tard) : tu décides quoi pousser de perso vers le
   chantier — l'assistant t'aide à le faire dans le dossier du chantier.

## Le vocabulaire (attention à la frontière)

| Côté perso (ex. second-cerveau) | Côté assistant |
|---|---|
| « **projet** » (leur vocabulaire) | « **chantier** » |

La note `_portefeuille.md` est le pont : écrite côté perso, elle utilise le vocabulaire
assistant dans son frontmatter (`chantier:` / `portefeuille:`) et le vocabulaire perso
dans son corps.

## Exemple — le second cerveau (usage d'origine)

`espace_perso = <second-cerveau>/01 PROJETS`. Les convergences 29/11 : `projet-personnel-1` ·
`projet-personnel-13` · `projet-personnel-15` — chacun avec sa note `_portefeuille.md` ;
le rapport : `01 PROJETS/rapport-convergence.md`. Le second cerveau est **l'exemple
documenté**, pas la règle : le skill est généraliste (« espace perso de contribution aux
projets »).

## Ce que l'assistant ne fait JAMAIS

- Scanner l'espace perso sans autorisation (même en mode rattrapage).
- Écrire dans le portefeuille / un chantier **à partir de** l'espace perso, sans action
  explicite de push.
- Déplacer, renommer, ranger des projets de l'espace perso.
