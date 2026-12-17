---
name: config-kit
description: La configuration du kit openkizuna — les utilitaires à piloter (lanceur okiz, config machine, modules, skills, générateur, harness). À charger quand l'utilisateur parle de la configuration du kit, de la liaison d'un module, de la régénération des skills, ou de réparer un problème d'installation du kit.
---

# Config kit — les utilitaires à piloter

**Règle n°1 : ne pas diagnostiquer en tête — lancer le script.** Le résultat
revient en table (1 ligne par utilitaire, statut ✅/❌ + la fix). C'est
déterministe : l'IA ne devine rien.

| Utilitaire | Où | Script / accès |
|---|---|---|
| **Santé complète** (tout, lecture seule) | — | `powershell -NoProfile -File .opencode\skills\config-kit\scripts\status.ps1` |
| **Hygiène 17/12** (zéro `C:\Users` durci, lent) | — | `status.ps1 -hygiene` — **avant commit/push** |
| Lanceur | `kizuna.win.ps1` (raccourci `okiz`) | natif — le menu |
| Config machine | `.openkizuna.config` (legacy : `.assistant.config` / `openkizuna.config` / `assistant.config`) | le wizard : `powershell -NoProfile -File configure.win.ps1` |
| Modules (liste) | `modules.json` (source de vérité) | 1 module = 1 repo de l'org `openkizuna` |
| Modules (cache) | `modules/` (local, gitignorée) | `kizuna.win.ps1 modules` |
| Skills | `.opencode/skills/` — générées par `tools/gen_skills.py` | `python tools/gen_skills.py` **depuis la racine du kit** |
| Harness | `opencode.json` (tous les MCP `disabled` à la racine du kit) | lecture seule — pattern « activation par contexte » |
| Registres | `_openkizuna/registry/decisions.md` | 1 ligne = `date | décision | source` |

## Procédure

1. **Vérifier** → `status.ps1` (code retour 0 = tout ✅, 1 = un ❌).
2. **Corriger** les ❌ — la colonne Note porte la fix.
3. **Avant commit/push** → `status.ps1 -hygiene` (le scan des fichiers
   versionnés est lent — il ne court pas par défaut).
4. **Re-vérifier** → `status.ps1`.

## Règles

- La **config machine** contient les **chemins de la machine** : gitignorée —
  jamais dans le repo, jamais dans un message.
- Toute modification de `modules.json` / `.gitignore` / `opencode.json` /
  `projet.md` du core : **avec l'accord de l'utilisateur** (le core est
  versionné et partagé).
- **Un module à contenu réel** → `modules.json` **+ `.gitignore`** (les lignes
  de liaison `methode/<NOM>/` + `ap-<nom>-*/`) **au même commit** (règle 16/12).
- Les skills **générées** (`ap-*`) ne se modifient pas à la main : on
  régénère (`gen_skills.py`) puis on recopie dans le module (symétrie 14/12).
- **Hygiène (17/12)** : zéro chemin `C:\Users\…` durci dans les fichiers
  versionnés — vérifié par `status.ps1 -hygiene` (avant commit/push).
