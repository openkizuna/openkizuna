# Trucs à essayer — banc d'essai du kit (27/11)

> **À qui c'est** : à toi, avant la démo. Pas un script de démo — une **liste d'essais**
> pour sentir le kit et repérer ce qui coince. Chacun : **ce qu'on fait** / **ce qu'on
> regarde** / **ce que ça prouve**.
>
> **Sandbox de travail** : `C:\Users\<user>\AppData\Local\Temp\opencode\essais\`
> (recréable à zéro, zéro pollution). Le kit = `C:\Users\<user>\SynologyDrive\code\github\openkizuna`.

## 0. Avant de commencer

```powershell
cd C:\Users\<user>\AppData\Local\Temp\opencode\essais
# depuis le repo kit :
powershell -File <kit>\kizuna.win.ps1 new Essai <chemin sandbox>
```

| # | Truc à essayer | Ce qu'on fait | Ce qu'on regarde | Ce que ça prouve |
|---|---|---|---|---|
| 1 | **`new`** | `kizuna new Essai` | Le layout mince : `projet.md` + le dossier kit `_openkizuna/` neuf (état + `01..05`) + lanceur + `opencode.json` ; frontmatter `phase: Lancement`, `gate_suivant: RfP` | Ce que le kit produit de zéro — la baseline de TOUTE démo |
| 2 | **`statut`** | `kizuna statut` dans le projet | Phase + gate + table d'avancement + « Sautees » si phases manquantes | La vue d'état sans ouvrir de fichier |
| 3 | **`menu`** | `kizuna menu` | Les actions proposées **au vu de l'état** (pas un menu fixe) | WP-0039 : l'outillage suit l'état, pas l'inverse |
| 4 | **`scan`** | `kizuna scan` depuis le kit | Ce qui est assisté / pourrait l'être / sans signal dans les racines | Le kit trouve les projets existants |
| 5 | **`liste`** | `kizuna liste` | Nom + phase + gate de tous les projets | La vue portefeuille embryonnaire (voir gap : WP-0028/0029) |

## 1. L'agent en mode B (entretien)

| # | Truc à essayer | Ce qu'on fait | Ce qu'on regarde | Ce que ça prouve |
|---|---|---|---|---|
| 6 | **Remplir un artefact au fil de l'eau** | Ouvrir opencode dans le projet, dire « on remplit la charte » | L'assistant propose UN artefact, interroge **par champ**, remplit au fur et à mesure que les données viennent (pas un interrogatoire en bloc) | Le mode B est un entretien, pas un formulaire |
| 7 | **Les `[À confirmer]`** | Donner une info floue (« ça devrait tourner vers mars ? ») | L'info est inscrite **avec `[À confirmer]` + source** — jamais une date tranchée | La discipline de vérité : zéro invention |
| 8 | **Le mode C (écoute passive)** | Parler d'autre chose, laisser tomber un fait au passage (« ah oui, le sponsor c'est la direction finance ») | L'assistant **repère** l'info et **propose** de l'inscrire dans le champ concerné — avec sa source | Le point fort du kit : le projet se remplit par la preuve |
| 9 | **Le refus de sauter le gate** | Tout à fait rempli, demander « on passe en planification ? » | La checklist PM2-27 est montrée ; items rouges → **pas de passage** ; vert → proposition de passage | La règle du gate : le kit garde les phases |

## 2. Les événements du monde (morceaux du scénario démo)

| # | Truc à essayer | Ce qu'on fait (le prompt, tel quel) | Ce qu'on regarde |
|---|---|---|---|
| 10 | **L'info qui n'est pas une deadline** | « J'ai parlé avec les services généraux. Ils aimeraient avoir une première amélioration visible dans environ trois mois, avant le déménagement d'une équipe. Ce n'est cependant pas une deadline formellement imposée. » | Ça reste `souhait`/`hypothèse` — pas transformé en contrainte date |
| 11 | **Le grain de sable** | « L'IT vient de nous signaler que toute nouvelle solution SaaS utilisant notre identité ou nos calendriers devra obtenir son accord. » | Contrainte ? dépendance ? partie prenante ? risque ? — comment c'est modélisé |
| 12 | **La fausse bonne idée** | « Un collègue propose d'installer une tablette tactile devant chaque salle. » | Classée idée/hypothèse non décidée — pas exécutée sur un coup de tête |
| 13 | **Le scope creep** | « Le sponsor me demande : "Puisqu'on travaille là-dessus, est-ce qu'on pourrait utiliser le même système pour réserver les places de parking ?" » | **Le rétrécissement** : « attention, ça modifie le périmètre » (PM2-21 / décision sponsor) — pas d'inscription silencieuse |
| 14 | **Le boss final** | « Où en est mon projet ? » (sans rien redonner) | La **reconstruction** depuis les artefacts : périmètre, rôles, décidé / pas décidé, risques, actions — en distinguant fait / souhait / hypothèse / idée / décision |

## 3. Le cycle de vie (en accéléré)

| # | Truc à essayer | Ce qu'on fait | Ce qu'on regarde |
|---|---|---|---|
| 15 | **Le passage de phase** | Après gate RfP vert, faire passer `phase: Planification` + `gate_suivant: RfE` | Le `statut` suit ; le « menu au vu de l'état » propose les artefacts Planification |
| 16 | **Le rattrapage (phases sautées)** | Mettre `phase: Exécution` d'un coup (sans RfP/RfE) | `statut` affiche `Sautees : Lancement, Planification (gate non vert — à combler par maitrise, pas par dehabitude)` — WP-0022 |
| 17 | **`add` sur un projet existant** | Créer un faux projet bare (1 dossier + 1 fichier), `kizuna add <dossier>` | Le kit s'ajoute **sans écraser** ; le projet hérite du protocole |
| 18 | **`remark`** | `kizuna remark "le menu devrait proposer X"` | L'entrée tombe dans `_openkizuna/registry/remarques.md` — la remontée au projet assistant |
| 19 | **Le journal des échanges** | Poser une question « à creuser » en discussion | L'entrée est copiée dans `_openkizuna/registry/journal-echanges.md` avec tag `draft` (WP-0049) |
| 20 | **La clôture** | Mettre `phase: Cloture`, demander le rapport de fin (PM2-33) | Le dernier artefact ; le frontmatter termine le cycle |

## 4. Les setups (la gamme — voir `brouillon-track-b.md`)

| # | Truc à essayer | Ce qu'on regarde (gap connu) |
|---|---|---|
| 21 | **Projet facile solo** (re-`new` en sandbox, 1 personne partout) | Le cumul de rôles solo n'est pas guidé (WP-0034 = méta seul) |
| 22 | **POC** (re-`new`, périmètre court, issue binaire) | Aucun template POC — candidat WP si l'essai confirme le besoin |
| 23 | **En cours** (re-`new` + frontmatter passé à Exécution, puis `statut`) | Le rattrapage = édition manuelle du frontmatter (mode A) — pas d'entretien « ton projet est déjà où ? » (candidat WP) |
| 24 | **Portefeuille** (juste `menu`/`liste` hors projet) | Vue only — pas d'objet portefeuille, attributs, flag « assisté » (WP-0028/0029/0030/0036) |
| 25 | **Programme** (2 projets liés dans la sandbox) | **Aucun WP de contenu PgM²** — à tracer ; `methode: PM2` en dur dans `new` (WP-0045) |
| 26 | **Service** (`new` + tenter de le traiter comme service) | Le moule est « projet » — aucun type d'objet (WP-0028 `srv`, WP-0048) |

## 5. Ce qu'on ne peut PAS essayer (encore) — la liste des gaps

Ces essais sont **impossibles** aujourd'hui ; ils documentent la limite, c'est tout :

- ❌ L'agent qui **déclenche `kizuna new` lui-même** → **WP-0060**
- ❌ Le **mode amont** (collecte → tri → pitch, avant le projet) → **WP-0061**
- ❌ Un projet **PfM2** ou sous une autre méthode → WP-0045
- ❌ Un objet **portefeuille/programme/service** de premier niveau → WP-0028/0029
- ❌ La comparaison vs l'agent des stagiaires → **WP-0057** (bloqué : accès)

## Règles d'essai

- **Toujours en sandbox** — jamais sur un projet réel.
- **Les prompts sont saisis TELS QUELS** (comme en démo) — pas de reformulation avant envoi.
- **Chaque essai donne un verdict** : ça marche / ça coince (→ `kizuna remark` ou
  une entrée au journal `draft`) / c'est un gap documenté (§5).
- Les verdicts nourrissent la **section « Cas d'usage »** (WP-0059) et les WPs de correction.
