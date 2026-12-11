---
wp_id: WP-0099
titre: "Wizard connexions (3/3) : relire la config existante et la proposer comme valeur courante (parité WP-0097)"
statut: fait
priorite: haute
type: fix
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "test utilisateur du 07/12/2026 — « je teste l'install, je suis surpris de la question, j'ai déjà répondu et il ne m'affiche pas la valeur actuelle » (3/3 — Connexion OpenProject → URL)"
créé: 2026-12-07
mis_a_jour: "2026-12-07 (fait — run A vert sh+ps1, run B ps1 vert ; **validation terrain** = test réel de l'utilisateur 07/12 « c'est pas mal du tout »)"
---

# WP-0099 — Wizard connexions : relire la config existante et la proposer comme valeur courante

## Objectif

Étendre à l'étape **3/3 (connexions)** la règle posée par WP-0097 : *un wizard idempotent lit avant d'écrire et affiche la valeur courante*. Aujourd'hui `install.ps1` / `install.sh` ne relisent le bloc wizard que pour **`racines =`** (+ `genere_le`) : les connexions déjà configurées (OpenProject, SuperProductivity, GitHub, GitLab) sont re-posées **de zéro** à chaque relance, et la valeur courante n'apparaît nulle part dans les questions de détail.

## Diagnostic (07/12, sur le code + la config réelle)

| Constat | Preuve |
|---|---|
| La config n'est **pas perdue** | `.assistant.config` bloc wizard : `openproject = oui` · `openproject_url = https://projet.example.org` · `openproject_token_env = OP_API_TOKEN` · `superproductivity = oui` · `github_issue = oui` + `github_repo = Moosh-be/assistant-projet-pm2` · `gitlab_issue = oui` + `gitlab_url = https://gitlab.example.org` |
| Asymétrie de lecture | `install.ps1` l. 136-142 : le parseur du bloc wizard n'extrait que `racines =` et `genere_le =` ; `install.sh` idem (l. 90-125) |
| `3/3` repart de zéro | `install.ps1` l. 342 : `$opUrl = ""` + `Ask "   URL de l'instance…" "https://<instance>"` — le défaut affiché est le placeholder générique, pas `https://projet.example.org` ; si l'utilisateur valide sans retaper, **l'URL courante est écrasée par le placeholder** |
| Même famille : l'étape 2/3 | le statut opencode est re-détecté (OK) mais un « non » à l'install npm d'opencode sur une machine déjà installée n'est pas proposé avec l'état courant (moins critique : détection réelle) |
| Échos partiels déjà présents | le token : « Variable X déjà présente dans .env » (install.ps1 l. 357) ; `github_repo` est dérivé du remote git à chaque run (l. 383-388) — deux micro-antécédents du même principe, non généralisés |

## Critères de réalisation

- [ ] `install.ps1` + `install.sh` **relisent** dans le bloc wizard : `openproject` / `openproject_url` / `openproject_token_env` · `superproductivity` · `github_issue` / `github_repo` · `gitlab_issue` / `gitlab_url`
- [ ] La question `3/3 — Connexion OpenProject ?` **affiche l'état courant** : si `openproject = oui` + URL, proposer le « oui » courant comme défaut (ex. `3/3 — Connexion OpenProject ? [oui — https://projet.example.org] (o/n)`)
- [ ] Les questions de détail (**URL**, **variable du token**, **repo GitHub**, **URL GitLab**) portent la **valeur courante comme défaut** de `Ask` (Entrée = conserver) — le placeholder générique n'apparaît que si jamais rien n'a été saisi
- [ ] `SuperProductivity` : si `superproductivity = oui`, la question affiche `[oui — déjà connecté]` et le défaut devient « oui »
- [ ] Un « non » explicable reste possible (changer l'avis) ; en cas de bascule oui→non, les sous-clés sont retirées du bloc wizard (cohérent avec l'écriture existante)
- [ ] `genere_le` est mis à jour mais **la valeur courante est signalée** (« déjà configurée le … ») — déjà fait en tête, vérifié que ce contexte est visible aussi à l'étape 3/3
- [ ] Parité `install.sh` (mêmes textes, accents) — pas de divergence entre les deux implémentations
- [ ] Syntaxe validée : parse AST PowerShell + `bash -n` ; **validation terrain** : une relance réelle où chaque Entrée conserve les valeurs de `.assistant.config` (preuve : récap final identique à l'état d'avant)

## Notes

- **Même famille** : WP-0097 (1/3 racines) — règle « lire avant d'écrire, afficher ce qu'on voit ». Ce WP généralise la règle aux 3/3. Le `Ask` (défaut affiché entre crochets, Entrée = défaut) est déjà le bon mécanisme : il ne manque que de **nourrir le défaut depuis la config** au lieu du placeholder statique.
- Le token en lui-même **ne se réaffiche jamais** (règle existante `Upsert-Env` / `AskSecret`) : seule la **présence** de la variable est signalée (déjà le cas).
- Hors périmètre : les clés hors bloc wizard (`journal_notepad`, `espace_perso`…) — pas posées par le wizard, jamais écrites par le wizard ; la règle s'applique aux clés que le wizard **écrit**.
- Lien : WP-0098 (v2 du wizard racines — ordre et commandes) travaille sur la même mécanique d'étape 1/3 ; ce WP porte l'étape 3/3.
