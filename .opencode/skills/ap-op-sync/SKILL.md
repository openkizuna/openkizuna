---
name: "ap-op-sync — Synchroniser les WPs avec OpenProject"
description: "Synchronise les WPs du chantier (_openkizuna/backlog/, 1 fichier = 1 WP) avec OpenProject via l'outil isolé tools/op_sync/op_sync.py (v0.3) : crée les work packages manquants, écrit le miroir op_* du ticket dans le frontmatter **en espace d'id lisible** (op_id = PROJET-NNN + op_id_num en trace), met le contenu de la note dans la description du ticket, reconnaît par op_id/op_id_num ou par le token WP-NNNN du sujet, signale les WPs à 2+ tickets (à réconcilier → rebuild-sync), ne supprime JAMAIS côté OpenProject. À utiliser quand l'utilisateur demande de synchroniser / connecter / publier les WPs ou le backlog vers OpenProject, ou de vérifier l'état de la connexion OpenProject."
---

# ap-op-sync — Synchronisation des WPs avec OpenProject

> **Skill comportemental du kit** (hors générateur `tools/gen_skills.py`). L'outil :
> `tools/op_sync/op_sync.py` (Python stdlib, **bien isolé** — voir
> `tools/op_sync/README.md` pour la connexion **manuelle** pas à pas). Ce skill est
> la face **assistée** : l'IA pilote l'outil, annonce chaque écriture, et n'invente
> rien (pas d'id, pas de projet, pas de token).

## Ce que le skill sait faire (déclencheurs)

- « **sync OpenProject** » / « synchronise les WPs » / « publie le backlog sur OpenProject »
- « **vérifie la connexion OpenProject** » / le token ne passe plus
- « **état de la sync** » / quels WPs sont liés
- « le projet X n'est pas sur OpenProject » → création du projet cible (`op_id`)

## Protocole

1. **Localiser la racine du chantier** : celle de la session (le cwd) ; si l'outil
   sync un autre chantier que le cwd : passer `--root <dossier>`.
2. **Toujours `verify` d'abord** (lecture seule) :
   `python tools/op_sync/op_sync.py verify` — si échec : **ne pas deviner** ;
   proposer la **connexion manuelle** (`tools/op_sync/README.md` §2 : token,
   `.openkizuna-projet.env`, `.openkizuna.config`, `op_id`) — c'est une action
   **humaine** (créer le token, coller le cookie SSO) ; l'IA prépare les valeurs,
   l'humain valide/colle.
3. **`plan` avant toute écriture** : montrer **ce qui sera créé** (liste) et
   **demander le GO** avant `sync` (règle du kit : annonce + confirmation avant
   action — comme `bootstrap`). Le plan montre aussi les WPs **à réconcilier**
   (2+ tickets) — `sync` ne les traite pas.
3bis. **`audit` (optionnel, recommandé après un incident)** : le **regard**
   sur l'état réel côté OP — tous les tickets groupés par **token `WP-NNNN`**,
   doublons flaggés, canonique proposé (le plus récent actif), orphelins
   signalés. Lecture seule — c'est le diagnostic de l'incident 3×72 (la lecture
   « aveugle » y saute aux yeux : 0 ticket vu alors que le projet en a).
4. **`sync`** (après GO) : les `op_id` sont écrits dans les frontmatter des WPs
   (jamais le reste) + 1 ligne de log dans `_openkizuna/registry/connexions.md`.
   Annoncer le récap (N créés / N ok / N à réconcilier / N échecs).
   **v0.3** : le miroir est en **espace d'id lisible** — `op_id` =
   `PROJET-NNN` (le `identifier` du ticket, visible dans l'UI), `op_id_num`
   = l'id numérique en trace (rétro-compat des miroirs pré-02/12). La
   reconnaissance = `op_id` puis `op_id_num`, et **sans clé** : le **token
   `WP-NNNN`** du sujet du ticket (le sujet complet n'est plus une clé — le
   titre peut être modifié). La **description du ticket = le contenu de la
   note**. Un WP avec **2+ tickets** est **signalé** (« à réconcilier »),
   pas traité par `sync` — c'est le rôle de `rebuild-sync` (à implémenter,
   WP-0074 : classement `op_id`/`op_id_doublon`/`op_id_closed` + action de
   conflit `--conflit`).
    **Ciblage du projet (03/12)** : un `sync` sans `--project` avec des WPs à
    créer **confirme la cible** avant toute création (le dernier projet utilisé,
    sinon le frontmatter) ; frontmatter ≠ dernier → **choix entre les deux** ;
    refus → **liste des projets** + recherche en tapant des lettres. La cible
    est mémorisée (`openproject_last_project`). L'IA passe **`--project`** (cible
    connue) ou laisse la confirmation passer en TTY — **jamais de création dans
    un projet non confirmé** ; en exécution scriptée : `--project` obligatoire.
5. **Échec 401 / cookie** : proposer l'action humaine correspondante (recréer le
   token / recoller `OP_SSO_COOKIE` depuis le navigateur) — jamais de tentative
   silencieuse en boucle.
6. **Idempotence** : re-sync sans changement = aucun écrit ; le dire (« déjà à
   jour ») au lieu de refaire.

## Règles non négociables (miroirs de l'outil)

- **Jamais de suppression** côté OpenProject — un orphelin (`op_id` local sans WP
  OP) est **signalé**, l'humain tranche.
- **Jamais d'invention** : pas d'`op_id`, pas d'`--project`, pas de token inventés
  — lu de la config / du frontmatter / demandé.
- **Direction unique** : le Markdown local est la source de vérité ; OpenProject
  est un miroir. Un changement fait dans OP n'est **pas** repris dans le local
  (la sync retour est un WP de suivi — le signaler si demandé).
- **1 WP = 1 work package** ; le sujet = `WP-NNNN — <titre>`. La **clé de
  reconnaissance** = le **token `WP-NNNN`** (le sujet complet n'est plus une clé —
  le titre peut être modifié) ; ne pas renommer le WP (le token change) ni
  reformuler le sujet en supprimant le token.
- **Le frontmatter écrit = le miroir, en espace d'id LISIBLE** : `op_id` =
  `PROJET-NNN` + `op_id_num` (id numérique en trace) + champs `op_*`
  (`op_id_doublon` / `op_id_closed` / `op_type` / `op_statut` / `op_cree` /
  `op_modifie` / `op_url`) + `mis_a_jour` — le reste du frontmatter est sacré.
  Les miroirs écrits **avant 02/12** portent `op_id` numérique : l'outil les
  reconnaît (rétro-compat) et les convertit à la prochaine passe.
- **Les doublons** (2+ tickets pour 1 WP) : `sync` les **signale** (« à
  réconcilier »), ne les traite pas — c'est le rôle de `rebuild-sync` (à
  implémenter, WP-0074 : classement + action `--conflit`). Le nettoyage OP des
  perdants reste un **geste humain**.
- Le **type** de work package par défaut = celui de l'instance ; `--type <id>`
  seulement si l'utilisateur donne un **id numérique** (le nom « Tâche » ne
  suffit pas à l'API).

## Commandes (à exécuter via le shell)

| Besoin | Commande |
|---|---|
| Test de connexion | `python tools/op_sync/op_sync.py verify` |
| État des liens | `python tools/op_sync/op_sync.py status` |
| Prévisualisation | `python tools/op_sync/op_sync.py plan` |
| **Regard OP** (regroupement par token, doublons) | `python tools/op_sync/op_sync.py audit` |
| Sync (après GO) | `python tools/op_sync/op_sync.py sync` |
| Sync sans écrire | `python tools/op_sync/op_sync.py sync --dry-run` |
| Test en douceur | ajouter `--limit N` (les N premiers WPs seulement) |
| Autre chantier | ajouter `--root <dossier>` |
| Projet précis | ajouter `--project <id>` |

## Si ça prend de l'ampleur (plugin)

L'outil est **isolé par conception** (`tools/op_sync/` ne référence rien en dehors)
— le passage en plugin = copier `tools/op_sync/` + ce skill et adapter les 3
sources de config (`.openkizuna.config` / `.openkizuna-projet.env` / `_openkizuna/`).
Voir `tools/op_sync/README.md` §5.
