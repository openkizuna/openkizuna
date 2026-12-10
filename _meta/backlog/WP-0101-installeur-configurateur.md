---
wp_id: WP-0101
titre: "Installeur/configurateur : configure.ps1/configure.sh — portail à 11 panneaux, menu = interface, options = pré-réponses"
statut: en-cours
priorite: haute
type: livrable
phase: Lancement
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 08/12/2026 (verbatim menu 6 entrées ci-dessus) + tranchage 08/12 N-040 (liste/scan + n° candidat + install → intégrés ici)"
créé: 2026-12-08
mis_a_jour: "2026-12-10 (TRANCHE 10/12 : nom configure, menu 11 panneaux, options = pré-réponses, panneau portefeuille = connaître + placer ; implémentation PS + sh + textes docs/portail/ ; N-040 livré + testé côté assistant.ps1/.sh)"
---

# WP-0101 — L'installeur/configurateur : le portail `configure` à 11 panneaux

> **TRANCHE 10/12 (session du 10/12) — amendements au design 08/12** :
> 1. **Nom** : `configure.ps1` / `configure.sh` (remplace « setup » de 07/12, journal 026 — verbatim utilisateur : « appelle le configure.sh »). Le WP-0098 (renommage `install` → `setup`) est **remis en cause sur son nom cible** : la phase 2 (renommage + ordre des écrans) reste à faire, vers `configure` — à confirmer.
> 2. **Le menu = l'interface unique ; les options CLI = des PRÉ-RÉPONSES du menu, pas un mode parallèle** (verbatim 10/12 : « les options servent juste à pré-répondre au menu ») : `-Option 2` ouvre le panneau 2 ; `-Projet` / `-Nom` / `-Dossier` / `-Doc` pré-répondent la question du panneau et **ouvrent le panneau correspondant** ; les switches `-Installation` / `-Portefeuille` / `-Chantiers` / `-Participer` = alias de `-Option`.
> 3. **Menu 11 panneaux** (le panneau « gérer les activités » de 08/12 est **explosé** en 3 : un chantier en particulier / créer / activer un dossier ; + portefeuille, plugins, skills sortis) :
>    1. **gérer l'installation de l'auxiliaire** → délègue `install.ps1`/`.sh` (le wizard machine)
>    2. **gérer le portefeuille** → **connaître les chantiers** (délègue `scan`) + **y placer l'auxiliaire** (batch de `add`, zéro écrasement) — **PAS** la gouvernance PfM² : « la gestion du portefeuille au sens PfM², c'est en allant dans le dossier du portefeuille et en lançant l'auxiliaire qui est configuré sur PfM² » (verbatim 10/12)
>    3. **gérer les plugins** (connecteurs) → liste `tools/` + état des connexions de la config machine
>    4. **gérer les skills** → liste `.opencode/skills/` (+ commands) ; déploiement par `sync`
>    5. **gérer les méthodes** → liste `methode/` + méthode active par chantier (frontmatter `methode:`)
>    6. **gérer les pratiques** → « à venir » (WP-0102)
>    7. **un chantier en particulier** → délègue `statut <nom>` (+ propose `commence`)
>    8. **créer un chantier neuf** → délègue `new <nom>`
>    9. **activer l'auxiliaire dans un dossier** → délègue `add <chemin>`
>    10. **consulter la documentation** → liste `docs/` + ouverture
>    11. **participer au projet « auxiliaire »** → `remark` + issues GitHub
> 4. **Chaque panneau s'ouvre sur un texte « pourquoi »** lu de `docs/portail/NN-pourquoi.md` (les `.ps1` ASCII pur / `.sh` bash UTF-8) — **11 textes livrés 10/12** (validation sponsor : WP-0100).
> 5. **Délégation systématique** : le portail ne réimplémente rien (règle 08/12) — les seules logiques propres = la lecture de la config machine (racines) + la liste des chantiers/candidats (même logique que `scan`/`add`) pour le batch du panneau 2.

## Historique 08/12 (design d'origine — le menu 6 panneaux est supplanté par la tranche 10/12 ci-dessus)

Faire de l'installeur/configurateur le **point unique d'entrée de l'auxiliaire** : un **menu de panneaux** en affichage type wizard. Chaque panneau **s'ouvre sur un texte qui rappelle la philosophie (le pourquoi) et renvoie à la doc plus détaillée** — puis **délègue** à l'outil existant qui fait le travail : le portail ne réimplémente rien, il oriente.

Verbatim 08/12 : « configure.ps1 ou setup.ps1 est mieux, avec derrière un menu et un affichage wizard. dans le menu on a : gérer l'installation de l'auxiliaire / gérer les activités / gérer les méthodes / gérer les pratiques / consulter la documentation / participer au projet "auxiliaire". dans chaque panneau on commence par un petit texte qui rappelle la philosophie et propose la doc plus détaillée — un texte plus sur le pourquoi que le comment ».

## Critères de réalisation (design 10/12)

- [x] `configure.ps1` (ASCII pur, PS 5.1) + `configure.sh` (bash UTF-8) — **le portail** : menu 11 panneaux en affichage type wizard ; **délégation, jamais de réimplémentation** (le panneau 2 porte la seule logique propre : liste des candidats + batch `add` — même logique que `scan`/`add`) :
    1. **gérer l'installation de l'auxiliaire** → délègue `install.ps1`/`.sh` (le wizard machine : racines / opencode / connexions)
    2. **gérer le portefeuille** → connaître les chantiers (délègue `scan`) + y placer l'auxiliaire (batch `add`, zéro écrasement) — **PAS** la gouvernance PfM² (celle-ci = dans le dossier du portefeuille, auxiliaire configuré sur `PfM²`)
    3. **gérer les plugins** → liste `tools/` + état des connexions (config machine)
    4. **gérer les skills** → liste `.opencode/skills/` (+ commands)
    5. **gérer les méthodes** → liste `methode/` + méthode active par chantier (frontmatter `methode:`)
    6. **gérer les pratiques** → « à venir » (WP-0102)
    7. **un chantier en particulier** → délègue `statut <nom>` (+ propose `commence`)
    8. **créer un chantier neuf** → délègue `new <nom>`
    9. **activer l'auxiliaire dans un dossier** → délègue `add <chemin>`
    10. **consulter la documentation** → liste `docs/` + ouverture
    11. **participer au projet « auxiliaire »** → `remark` + issues GitHub
- [x] **Options = pré-réponses du menu** (10/12) : `-Option <n>` (1..11) ouvre le panneau directement ; `-Projet` / `-Nom` / `-Dossier` / `-Doc` pré-répondent la question du panneau **et ouvrent le panneau correspondant** (7/8/9/10) ; `-Installation` / `-Portefeuille` / `-Chantiers` / `-Participer` = alias de `-Option` ; le menu reste la seule interface (pas de mode parallèle).
- [x] Textes « pourquoi » : **11 fichiers** `docs/portail/NN-pourquoi.md` **lus par le script** à l'ouverture de chaque panneau (les `.ps1` restent ASCII pur ; les `.sh` bash UTF-8) — **validation sponsor : WP-0100**.
- [x] **Mode non interactif** (famille WP-0106, adapté) : `CONFIGURE_NO_WIZARD=1` = jamais de question (usage affiché, non bloquant) · `CONFIGURE_WIZARD=oui` = forcé (tests, stdin redirigé) · sinon : `IsInputRedirected` / `[ -t 0 ]`. Les **questions lisent stdin** quand c'est un pipe (tests) — `ask`/`yn` bash : voie tty (prompt) ou stdin (pipe).
- [x] Parité PS + bash : même menu, même délégation, même batch (tests W1-W4 PS + B1-B7 bash, 10/12).
- [x] **Réconciliation `liste`/`scan`** (tranchage 08/12, N-040) — **livré 10/12 côté `assistant.ps1`/`.sh`** : `liste` = comme avant + **colonne méthode primaire AVANT le statut** (frontmatter `methode:`, fallback « méthode non déclarée » explicite) + hint « scan / liste full » ; `liste full` = liste + le scan complet ; `scan` = un **n° global** par dossier candidat (par racine, par groupe à compléter→pourraient→sans signal) + fin de scan : question wizard « Placer l'assistant sur un n° ? » → `add <chemin>` ; `add <n>` = re-scan dans le **même ordre** (déterministe, fonctionne même non-interactif).
- [ ] Aucune régression du wizard : les critères **WP-0097** / **WP-0099** restent verts (ré-exécuter leurs runs de test — le portail n'a pas touché `install.*` / `assistant.*` : à vérifier au merge).
- [ ] **Le renommage `install` → `configure`** (si confirmé 10/12) : `configure` = le **portail** (menu) ; le **wizard machine** reste `install.ps1`/`.sh` **ou** est renommé — **à trancher** (voir Notes : l'ancien « setup » de 07/12 est abandonné au profit de « configure » pour le portail ; le wizard machine garde `install` tant que non tranché).

## Livraison (nuit du 10/12)

- `configure.ps1` + `configure.sh` (nouveaux, à la racine du bundle) + `docs/portail/01..11-pourquoi.md` (nouveaux).
- Tests (10/12, branch `wp-0101-configure`) :
  - **PS** : P1 menu non-interactif · P2 panneau 2 · P3 panneau 5 (15 méthodes + méthode par chantier) · P4 panneau 3 (connecteurs + config) · exit 0 sur tous les panneaux · W1 menu→2→1→3→0 (flux interactif pipé) · W2 panneau 2 → 2 → sélection « 1 » → refus « n » (7 candidats détectés : les 7 chantiers non assistés) · W3 `-Projet openproject` (délégation `statut` + refus `commence`) · W4 `-Dossier <test>` (vrai placement 13 éléments, `README.md` pré-existant préservé).
  - **bash** : B1-B2 panneau 5 (fix `read_racines` : suppression de la note « (… ) » des chemins de racines) · B3 panneau 2 non-interactif · B4 `-Dossier <test>` (vrai placement, layout mince complet) · B5 `-Projet openproject` · B6-B7 flux wizard portefeuille pipé (fix `ask`/`yn` : lecture stdin en mode pipe).
  - **Bogue corrigé en cours de route** : `-Projet`/`-Nom`/`-Dossier`/`-Doc` sans `-Option` ne rouvraient pas le panneau (PS + bash) → routé : la pré-réponse ouvre le panneau correspondant.
  - **Incident** : un test bash avec `CONFIGURE_WIZARD=oui` a délégué `install.sh` avec de l'entrée parasite qui a ré-écrit le bloc wizard de `.assistant.config` (racines → « aucune ») ; **restauré** (valeurs du 07/12 vérifiées avant le test). Le wizard machine reste vulnérable à l'entrée parasite — à trancher (protection ?) — signalé ici.
- **Tests N-040 (10/12, suite)** :
  - **PS** : `liste` (colonne méthode avant statut, 22 chantiers, hint) · `liste full` (liste + scan complet) · `scan` (n° globaux 1..9 par racine + groupe) · `add 8` sur un dossier de test temp (13 éléments placés, 0 ignoré, nettoyé après) · `add 99` hors plage refusé proprement · wizard forcé (`ASSISTANT_WIZARD=oui`, réponse pipée « 8 ») → placement réel.
  - **bash** : `bash -n` OK · idem `liste` / `liste full` / `scan` / `add 8` / `add 99` / wizard pipé → placement réel 13 éléments.
  - **Bogues corrigés en cours de route** : (1) `assistant.ps1` tronqué en pleine chaîne (fin de la case `default` du dispatch perdue par une écriture) → reconstitué en miroir du bash · (2) `add <n>` refusé en non-interactif → levé (le n° est déterministe : pas de question) PS + bash · (3) `n°` corrompait l'ASCII pur du PS → `numero` · (4) `assistant.sh` : chaînes de classement multi-lignes avec espace parasite (`${n}` + LF + espace) → noms vides + erreurs awk → corrigé (5 chaînes) · (5) apostrophe du printf wizard bash (`l''assistant` = deux chaînes adjacentes, apostrophe avalée) → `l'\''assistant`.

## Notes

- **Nom du portail** : `configure` (10/12, verbatim : « appelle le configure.sh ») — **abandonne** le nom « setup » tranché le 07/12 (journal 026) pour le point d'entrée ; le wizard machine conserve `install` (sa phase 2 WP-0098 — renommage + ordre des écrans — est **remise en cause** sur le nom cible : vers `configure` ou vers un nom distinct — **à trancher**).
- **Séparation clé (verbatim 10/12)** : « gérer le portefeuille dans configure = **connaître les projets et y placer l'assistant** ; la gestion du portefeuille au sens PfM² = **en allant dans le dossier du portefeuille et en lançant l'auxiliaire configuré sur PfM²** » — deux choses distinctes, ne pas confondre (panneau 2 ≠ le chantier portefeuille).
- **Acceptation** : WP-0100 (les textes « pourquoi » + l'usage).
- **Libellé** : « **auxiliaire** » dans l'affichage (position N-032 option (a) — le code garde « assistant » en attendant WP-0063) ; les libellés de ce portail sont déjà en « auxiliaire » (cohérent avec la décision 08/12 « en dur, terme tentatif »).
- Les panneaux **méthodes** / **pratiques** pointent sur du contenu encore en construction (WP-0062, WP-0102) : le panneau **liste ce qui existe** et affiche « à venir » pour le reste — jamais de liste inventée.
- **Périmètre du panneau 2** : le batch place l'auxiliaire dans les **sous-dossiers des racines** (candidats = sans marqueur) ; il ne crée pas de fiche dans le chantier portefeuille (`portefeuille-assistant/chantiers/`) — c'est le rôle du moteur WP-0066 / WP-0036 (à faire plus tard, hors de ce WP).
