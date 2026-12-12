---
wp_id: WP-0100
titre: "Prise en main de l'ensemble des possibilités de l'auxiliaire en un point unique — rapide, rassurante, progressive"
statut: a-faire
priorite: haute
type: livrable
phase: Lancement
roles: [sponsor, cp]
sp_id: ""
op_id: ""
source: "session du 08/12/2026 (verbatim ci-dessous)"
créé: 2026-12-08
mis_a_jour: "2026-12-08 (affinage 2ᵉ round 08/12 : vision vs objectif — l'objectif = le noyau SMART vérifiable, la description complète = la vision conservée ; **principe de conception « contagion »** (traces, oui par défaut, image `.git`) ; SMART évalué ; verbatims du round)"
---

# WP-0100 — Prise en main de l'ensemble des possibilités de l'auxiliaire en un point

## Objectif (noyau SMART)

**D'un seul point d'entrée** (le configurateur — voir WP-0101), un nouvel utilisateur est **en état d'utiliser l'auxiliaire sur un dossier** dès la **1ʳᵉ lancée** (**avancer sur un dossier**, pas « mettre de l'ordre dans les dossiers »), et peut **déployer l'auxiliaire partout où il peut aider quand il décide** — **sans que l'existant soit menacé**.

**Check SMART (08/12)** : **S** ✅ (point unique + 6 zones + la 1ʳᵉ activité = avancer sur un dossier) · **M** 🟠 (critères testables ; « rapide » et « rassurante » = indicateurs **comportementaux** — 1ʳᵉ utilisation sans long setup · la question « avancer ou apprendre ? » toujours présente) · **A** ✅ (WP-0101 = délégation à l'existant · textes = sponsor) · **R** ✅ (valeur cœur du kit — soutenir les gens dans leur apprentissage et leur exploitation, 03/12) · **T** 🟠 (milestone = **la validation terrain après livraison de WP-0101** — projet solo, pas de calendrier daté).

## La vision (description complète)

**Rapide et rassurante** de **l'existant** :

- **Rapide** = la valeur immédiate, pas un long setup.
- **Rassurante** = ne menace pas, ne remplace pas, s'intègre à ce qui est déjà là — **l'existant reste intact, l'auxiliaire s'ajoute** ; **accepte les lacunes de la personne** (« on verra en temps voulu »), la posture = **« veux-tu avancer ou apprendre ? »**

**Les 2 temps** :

1. **Au plus vite** (1ʳᵉ lancée) → en état **d'utiliser l'auxiliaire sur une activité** — pas « installé », pas « configuré partout » — **utilisable**.
2. **Quand je décide** (à mon rythme, mon choix) → **déployer l'auxiliaire partout où il peut aider** (le menu, les 6 zones, à ma main). L'utilisateur n'est **jamais forcé** d'aller au temps 2.

## Principe de conception — la contagion

L'auxiliaire **laisse des traces** dans les activités qu'il travaille — **oui par défaut** (opt-out). Quand le dossier est **partagé** à d'autres collaborateurs, la trace **propose l'auxiliaire** à ces collaborateurs → **auto-propagation**.

**Image de référence = `.git`** : **passive** (invisible tant qu'on ne l'active pas) · **présente par défaut** (un zip d'un repo contient `.git` même sans git) · **opt-in** (je peux décider de l'utiliser ou non) · **transportable** (elle voyage avec le dossier → le receveur voit la trace → l'auxiliaire se propose).

**Périmètre du principe ici** : capté comme un **pourquoi** + **contrainte de design** de WP-0101 (le panneau « participation » / le partage d'un dossier doit proposer l'auxiliaire) ; l'**implémentation des traces** = **futur livrable** (un WP, hors périmètre du présent).

## Cadrage du besoin (lens BABOK — business need)

- **État actuel** : les possibilités de l'auxiliaire sont **éparpillées** (wizard, menu, docs, skills) — on ne sait pas par où commencer, et la peur de « casser » l'existant fait qu'on ne commence pas.
- **État visé** : en quelques minutes, **utilisable sur un dossier**, **sans menace** pour l'existant.
- **Écart** : la prise en main passe de « éparpillée, intimidante » à « **un point, au rythme de la personne** ».

## Critères de réalisation

- [ ] Les 6 possibilités sont atteignables d'un point unique (le configurateur — voir WP-0101) : 1) l'installation de l'auxiliaire · 2) les activités · 3) les méthodes · 4) les pratiques · 5) la documentation · 6) la participation au projet « auxiliaire »
- [ ] Chaque zone s'ouvre sur le **POURQUOI** (3-6 lignes de philosophie) + renvoi vers la doc détaillée — le pourquoi avant le comment
- [ ] Progressif : 1ʳᵉ lancée = accueil court + l'installation, puis le menu ; relances = menu direct ; chaque zone autonome (on s'arrête sans casse)
- [ ] **Temps 1 (au plus vite)** : un nouvel utilisateur est **en train d'utiliser l'auxiliaire sur un dossier** dès la 1ʳᵉ lancée — sans long setup (indicateur comportemental du « rapide »)
- [ ] **Temps 2 (quand je décide)** : déployer ailleurs reste **toujours possible et au choix de l'utilisateur** — rien n'est imposé
- [ ] **Rassurante** : la prise en main ne modifie **jamais l'existant** (ne rien faire = rien ne change) + la posture **« veux-tu avancer ou apprendre ? »** est toujours offerte (indicateur comportemental du « rassurant »)
- [ ] Pédagogique : un nouvel utilisateur qui ne connaît pas le kit parcourt les 6 zones sans quitter le configurateur (validation terrain)
- [ ] Les textes « pourquoi » sont validés par le sponsor (contenu, pas invention)

## Hors périmètre

- Le code de WP-0101 (le livrable configurateur)
- Le contenu des docs référencées
- **L'implémentation des traces** (le mécanisme de contagion — futur WP)
- « Déployer partout » **comme critère du présent** : le temps 2 reste possible, pas imposé (c'est la vision, pas le critère)

## Notes

- Ce WP est le **CRITÈRE D'ACCEPTATION** du livrable WP-0101 (l'installeur/configurateur) — il passe `fait` **après la validation terrain**, pas après le code écrit.
- **Vision vs objectif (08/12, tranché)** : la description complète (rapide + rassurante + 2 temps + contagion) = **vision** (état final aspirant) ; l'objectif = son **noyau vérifiable** (SMART). Le **principe de contagion** reste capté (design + futur livrable) — pas un critère d'acceptation du présent.
- **Sessions parallèles (08/12)** : WP-0101 (le livrable) est créé dans une autre session — ne pas le dupliquer ici ; **WP-0102** (toolbox **BABOK**) affine ce WP-0100 (l'affinement se fait avec le BABOK — matière → skills, voir la décision 08/12).
- **Contexte (verbatim session du 08/12/2026)** :
  - « on a ici identifié un livrable du projet, avec un objectif (donc 2 wp) — l'objectif : une prise en main sur l'ensemble des possibilités de l'auxiliaire en un point unique, "pédagogique" et "progressif" — le livrable "l'installeur/configurateur" »
  - « l'objectif est une prise en main rapide, et **rassurante** de l'existant. au plus vite être en état d'utiliser l'auxilaire sur une activité, mais aussi de pouvoir "quand je le décide" de déployer l'auxilaire partout où il peut aider. »
  - « Garder en mémoire le coté **contagion**, l'auxilaire peut laisser des traces (**oui par défaut**) dans les activités qu'il travaille pour que quand le dossier est "partagé" à d'autres collaborateurs, l'auxilaire soit proposé à ces collaborateur. »
  - « On peut garder l'image de **.git**, si je prend un .zip d'un repo j'ai les trace de git même si je ne l'utilise pas, mais je peux décider de l'utiliser »
  - « rassurante (ne menace pas, ne remplace pas, s'intègre à ce qui est déjà là) ← **accepte les lacunes de la personne, on sent le "on verra en temps voulu" avec du veux tu avancer ou apprendre ?** »
  - « C'est aussi pour le point 2 : **on avance sur un dossier ou on mets de l'ordre dans les dossiers ?** »
