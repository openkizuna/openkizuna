---
wp_id: WP-0108
titre: "install = alias de configure (le wizard machine passe à l'abandon en tant qu'entrée)"
statut: tracé
priorite: moyenne
type: amelioration
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 10/12/2026 (verbatim) — « j'étais dans configure (install est à l'abandon (ou alias de configure pour rassurer les utilisateurs)) » — tranchement du journal 030"
créé: 2026-12-10
mis_a_jour: "2026-12-10 (tracé — à faire AU MERGE de la branch wp-0101-configure, pas maintenant : le wizard est en validation terrain)"
---

# WP-0108 — `install` = alias de `configure`

## Objectif

Le **portail `configure`** (WP-0101) est devenu l'entrée unique de configuration machine
(panneau 1 = le wizard). Le nom **`install`** passe à l'abandon **en tant qu'entrée** :
`install.ps1` / `install.sh` restent fonctionnels mais **comme alias** de `configure` —
pour rassurer les utilisateurs qui ont déjà « l'habitude d'installer ».

## Périmètre (à trancher au merge)

| Point | Proposition |
|---|---|
| **Façade** | `install.ps1` / `install.sh` = **alias mince** : message « → le setup est désormais dans `configure` (panneau 1) » + délégation au panneau 1 de `configure` (pas de réimplémentation — règle 08/12). |
| **Le moteur** | Le wizard (racines / opencode / connexions — pagination, reprise, submit = **WP-0107**) **reste le moteur du panneau 1** — son code vit dans le fichier qu'il vit aujourd'hui ; seul le **rôle d'entrée** change de façade. |
| **La doc** | `docs/install.md` + README : « l'installation = `configure` ; `install` = alias maintenu pour la transition ». |
| **Le bash** | Parité `install.sh` (Git-Bash / macOS / Linux). |

## Lien

- Tranchement : **journal 030** (tag prêt, réponse 10/12) + **decisions.md** 10/12 (ligne « install passe à l'abandon »).
- Moteur du panneau 1 : **WP-0107** (pagination + submit) · portail : **WP-0101**.
