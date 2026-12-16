---
wp_id: WP-0123
titre: "Le renommage des entry-points par famille d'OS — P1 : les 3 entry-points Windows → `.win.ps1` (kizuna/configure/install) + les références actives ; P2 (plus tard) : la passe Unix"
statut: en-cours
priorite: haute
type: amelioration
phase: Suivi-Controle
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 16/12/2026 — GO verbatim porteur (renommage `.win.ps1`, P1 d'abord, « pas de problème si c'est plus de 100 fichiers ») ; décision 16/12 dans registry/decisions.md"
créé: 2026-12-16
mis_a_jour: "2026-12-16 (P1 COMMITTEE commit 182d986 : 3 git mv + shims zéro-breaking + références actives recâblées + détecteurs de bundle élargis + testé (3 shims délèguent, sortie identique ancien/neuf, syntaxe PS/bash OK) ; P2 Unix à trancher dans une passe dédiée)"
---

# WP-0123 — Le renommage des entry-points par famille d'OS

## Objectif

Suffixer les entry-points Windows du kit par la famille d'OS (`.win.ps1`) pour rendre le
nom **parlant** (le `configure.sh` d'hier 15/12 : « le `.sh`, c'est plutôt Unix »). La
compat zéro-breaking (04/11/11/12) s'applique : les noms anciens continuent de fonctionner.

## P1 — la passe Windows (cette passe)

- `git mv` des 3 entry-points du core : `kizuna.ps1` → `kizuna.win.ps1` ·
  `configure.ps1` → `configure.win.ps1` · `install.ps1` → `install.win.ps1`.
- **Zéro-breaking** : les 3 noms anciens restent fonctionnels (shim mince : délégation au
  nouveau nom, pattern des bundles anciens acceptés 11/12 — **le mécanisme exact = à
  trancher à l'exécution** selon le mode d'usage : les workspaces déployés ont leur copie
  locale ; le core est surtout un repo source/cloné).
- **Références actives recâblées** (inventaire 16/12) : les 3 entry-points entre eux
  (cross-refs `kizuna.ps1`/`install.ps1`/`configure.ps1` dans les 3 fichiers) + les
  lanceurs/templates `tools/templates/` (lanceur-openkizuna.ps1, bootstrap-openkizuna.ps1)
  + `README.md` / `README.fr.md` / `README.en.md` (sections actives, pas l'historique)
  + `AGENT-projet.md` + `projet.md` + `fiche.md` + `.gitignore` + les commandes/skills
  **actives** `.opencode/` (`ap-scan-projets`, `ap-statut-projet`, `openkizuna-menu`,
  `ap-notes-en-vrac`) + `docs/` actives si référence.
- **Hors périmètre (le passé)** : les WPs passés (0001-0122), journal, `decisions.md`,
  `logs/`, `versions/` (le historique des versions garde les noms de l'époque).
- **Preuve** : `git grep "kizuna\.ps1\|configure\.ps1\|install\.ps1"` ne renvoie plus que
  l'historique + les shims + les références **volontairement conservées** (doc de compat).
- **Test** : les 3 entry-points nouveaux tournent (menu principal affiché, zéro crash) ;
  les 3 anciens tournent (délégation observée).

## P2 — la passe Unix (plus tard, trancher à ce moment)

- Les `.sh` du core : `kizuna.sh` / `configure.sh` / `install.sh` + les templates bash.
- **Le nom à trancher alors** : symétrique (`.unix.sh` ? `.mac.sh` ne collant pas à
  Linux) vs **asymétrique** (garder `.sh` — le suffixe est déjà la signature Unix) ; la
  décision se fera sur l'usage réel à ce moment (les modules, les templates v2 de
  bootstrap, la parité PS/bash exigée partout).
- **Interdépendance avec D2 (15/12)** : l'entrée unique `okiz` (WP-0117) va fusionner ces
  3 façades en 1 exécutable — **le renommage se fait sur la forme actuelle** ; si
  WP-0117 avance d'abord, c'est lui qui pose le nom final (le WP-0117 sera **amendé**
  pour porter la contrainte `.win.ps1` côté Windows — amendement à faire dans une passe
  dédiée).

## Les critères de réalisation

- [ ] Les 3 `git mv` faits (historique git conservé).
- [ ] Les références actives recâblées (liste ci-dessus, fichier par fichier).
- [ ] La compat zéro-breaking en place + **testée** (les anciens noms tournent).
- [ ] `git grep` : plus aucune référence active aux anciens noms (hors shims + historique).
- [ ] Commit unique (ou par famille) sur master, message daté 16/12 + référence à la
      décision.
- [ ] La ligne `mis_a_jour` de `fiche.md` porte la passe.

## Notes

- **Dépend** : rien (le renommage est autonome) ; **intersecte** : **WP-0117** (entrée
  unique `okiz` + moteur en `lib/` — **le périmètre de ce WP sera amendé** : le nom des
  entry-points Windows est tranché par la décision 16/12) · **WP-0118** (bootstrap v2 —
  le template `tools/templates/bootstrap-openkizuna.ps1` est dans le périmètre P1 si sa
  version actuelle référence les 3 noms) · **12/12** (migration WP-0112 `_meta` →
  `_openkizuna` = le précédent direct : `git mv` + multi-noms + jamais de retouche du
  passé) · **11/12** (compat legacy zéro-breaking — la politique de version 04/11).
- **Pas de push** sans GO séparé (le commit de sauvetage de la passe B + `2505aec` sont
  aussi devant origin — le push reste un acte distinct du porteur).
