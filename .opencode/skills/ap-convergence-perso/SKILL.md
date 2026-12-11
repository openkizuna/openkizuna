---
name: "ap-convergence-perso — Convergence espace perso / portefeuille"
description: "Compare l'espace perso de contribution aux projets (config machine espace_perso — ex. « 01 PROJETS » d'un second cerveau) avec les chantiers du portefeuille, SUR AUTORISATION : scan en lecture seule + rapport de convergence écrit dans l'espace perso. Direction stricte : perso → chantier (push explicite), jamais l'inverse dans les données du portefeuille. À utiliser quand l'utilisateur demande une convergence / un rapport entre son espace perso et les chantiers du portefeuille."
---

# ap-convergence-perso — Convergence espace perso / portefeuille

> **Skill comportemental du kit** (pas un skill de document de méthode — hors générateur
> `tools/gen_skills.py`). Décision 29/11 : l'assistant ne « prend » jamais dans l'espace
> perso ; c'est l'espace perso qui **pousse** vers les chantiers.

## Le principe (règle d'or)

- **L'espace perso est confidentiel** : c'est le jardin secret (pensées, visions, la
  **contribution personnelle** aux projets). **L'assistant ne le scanne JAMAIS
  automatiquement** — ni au démarrage, ni dans un scan de portefeuille, ni en mode
  rattrapage.
- **Direction stricte** : **perso → chantier** (push d'info par action explicite).
  **Rien** dans la data d'un chantier / du portefeuille ne vient de l'espace perso sans
  cette action. Le **rapport de convergence vit dans l'espace perso**, pas dans le
  portefeuille.
- **Vocabulaire** : côté perso on parle « **projet** » (leur vocabulaire) ; côté assistant
  c'est un « **chantier** ». La note `_portefeuille.md` fait le pont entre les deux mondes.

## La config machine (`.openkizuna.config` — l'instance, liée à la PERSONNE, pas au repo partagé)

| Clé | Défaut | Rôle |
|---|---|---|
| `espace_perso` | — | emplacement du répertoire d'idées perso sur les projets (absent → le skill est inerte) |
| `rapport_convergence` | `rapport-convergence.md` | nom du rapport de convergence |
| `rapport_convergence_chemin` | = `espace_perso` | emplacement du rapport (optionnel) |

## Protocole

1. **Autorisation** : l'utilisateur demande (ou l'assistant propose) → l'assistant
   **demande explicitement l'autorisation de lire** l'espace perso (scope : lecture seule)
   → GO de l'utilisateur.
2. **Scan lecture seule** : repérer les projets de l'espace perso (1 dossier / fiche =
   1 projet, selon la structure existante) + lire les notes `_portefeuille.md` (si
   présentes) — elles identifient déjà le chantier concerné.
3. **Convergence** : matcher chaque projet perso contre les **chantiers du portefeuille**
   (noms + fiches `chantiers/`) : match exact · match proche (`[À confirmer]`) · aucun.
4. **Rapport** : écrire **dans l'espace perso** (racine par défaut) le rapport
   `<rapport_convergence>` : les convergences (projet perso ↔ chantier) + les projets
   perso **sans** convergence (ils restent perso) + recommandations (notes
   `_portefeuille.md` à créer / compléter). **Zéro écriture** dans le portefeuille ou
   les chantiers.
5. **Push (plus tard, action distincte)** : les infos perso → chantier partent **par
   action explicite** (l'utilisateur décide quoi pousser) — le rapport est une
   **proposition**, pas un push.

## La note `_portefeuille.md` (dans un projet de l'espace perso)

- **Optionnelle**, 1 par projet perso, à la **racine** du projet.
- Identifie le **chantier du portefeuille** concerné + stocke des infos.
- L'assistant **peut la lire à l'exécution** (dans un chantier) pour faciliter les push
  perso → dossier chantier.
- **Règle** : rien du côté assistant ne vient de l'espace perso dans le chantier
  automatiquement — la note est un **point de départ** de push, pas un canal.

```markdown
---
chantier: <nom du chantier dans le portefeuille>
portefeuille: <nom du portefeuille>
role: note-perso
créé: AAAA-MM-JJ
---

# Note perso → <chantier>

<infos libres : contexte, pensées, décisions perso qui peuvent alimenter le chantier>
```

## Exemple documenté — le second cerveau (l'usage d'origine, 29/11)

L'utilisateur tient un **second cerveau** (second-cerveau) : côté `code/` le **contenu
partagé/partagable** (pour tous les participants aux projets) ; côté `01 PROJETS` du
second cerveau, sa **vision de personne** (ses pensées, son jardin secret, ses visions).
Les doubles code ↔ 01 PROJETS sont donc **volontaires**. 29/11 : `espace_perso` =
`<second-cerveau>/01 PROJETS` ; convergences trouvées : `projet-personnel-1` · `projet-personnel-13` ·
`projet-personnel-15` (3 notes `_portefeuille.md` créées) ; rapport dans
`01 PROJETS/rapport-convergence.md`. **Le cas second-cerveau est l'exemple, pas la règle** — le
skill est généraliste : « espace perso de contribution aux projets ».

## Limites

- **Lecture seule** de l'espace perso — les seules écritures : le rapport + les notes
  `_portefeuille.md` (et encore, demandées).
- **Aucun push automatique** : chaque info qui traverse la frontière perso → chantier est
  une action explicite.
- `espace_perso` absent de la config → le skill est **inerte** (message, pas d'erreur).
