# Cas d'usage à expérimenter — brouillon (Track B, WP-0059)

> **À quoi sert cette section** : c'est le **banc d'essai du kit** — la gamme de **scénarios de
> setup** à tester avec l'agent, du petit au conséquent. Chaque cas = 1 sous-section avec
> **ce qu'on vérifie** (l'hypothèse à confirmer/infirmer), **la setup** (les étapes concrètes),
> **ce qui manque côté kit** (WPs prérequis tracés) et **l'état**. Chaque expérimentation fait
> vivre le kit de l'intérieur (mode B/C) et ses résultats nourrissent les WPs de correction.
>
> **La liste est ouverte (« … »)** — chaque expérimentation peut en ajouter.
>
> **Cas #1 — la démo** (hors périmètre du Track B) : sur un petit projet choisi
> (**« Portail de réservation de salles »**), l'agent crée le projet **en mode interactif** —
> la preuve vivante du kit (lien WP-0002). À traiter en session (Track A).
>
> **Sources de vérité** : le moteur (`assistant.ps1` / `assistant.sh`), le protocole
> (`AGENT-projet.md`), `projet.md` template, le référentiel des templates
> (`methode/PM2/fr/referentiel-templates-PM2.md`) — cette section les résume, elle ne les
> remplace pas. Rien d'inventé : tout ce qui n'est pas implémenté est marqué `[À confirmer]` + WP.

## 2. Setup portefeuille

### Ce qu'on vérifie
L'hypothèse : le kit **initie et tient une vue portefeuille** — l'ensemble des projets avec
leur état de gate — **en identification, pas en gestion** (position WP-0028). À confirmer :
cette vue est-elle suffisante pour démarrer, ou le modèle « portefeuille » (multiples,
attributs, flag « assisté ») est-il nécessaire dès le setup ?

### La setup
1. Prérequis : **plusieurs projets** créés (`assistant new A`, `new B`, `new C` …) dans une racine.
2. **Hors projet**, à la racine du bundle : `assistant menu` → la **vue portefeuille** : tous les
   projets des racines + l'état du gate de chacun + les projets « à pousser » (gate non vert).
3. `assistant statut <nom>` par projet → la vue détaillée (phase + gate + avancement).
4. `assistant scan` → le classement des 3 buckets (assistés · pourraient · sans signal) =
   l'inventaire du portefeuille.
5. (Quand existera) la commande « ajouter un projet au portefeuille » (WP-0036) : existant via
   scan **ou** création avec choix de racine.

### Ce qui manque côté kit
- **PfM² (méthode portefeuille) absente** de `methode/` (seuls : `PM2` · `GestionImpactHumain` ·
  `Doc` · `prosci`) — série WP-0028 → 0032 tracée, **toute a-faire** :
  **WP-0028** (scope multi-niveaux : le niveau `pf` s'ajoute à pgm/prj/prd/srv/vs),
  **WP-0029** (attributs d'un portefeuille : multiples, méthode, position, master + **flag
  « assisté »** par projet), **WP-0030** (connecteurs de synchro avec le lieu master).
- **WP-0036** (la commande d'entrée « ajouter au portefeuille ») + **WP-0037** (registre
  d'inventaire machine — le scan actuel est stateless).
- Aujourd'hui, le « portefeuille » = **la vue `menu` hors projet** (WP-0039, implémenté) — c'est
  tout. Le **moteur ne crée pas de portefeuille** (pas de type d'objet : voir #9) `[À confirmer]`.

### État
`à expérimenter`

## 3. Setup projet facile (solo)

### Ce qu'on vérifie
L'hypothèse : **1 personne, minimal, 1 livrable mineur** — le kit mène de `new` au gate RfP
sans surcharge, et l'anti-surcharge (§4 de `projet.md` : « envisagé / utilisé / ignoré ») tient
: la plupart des plans de gestion restent **ignorés**. À confirmer : l'absence de mode « solo »
explicite (1 personne = les 4 rôles piliers) est-elle un frein ?

### La setup
1. `assistant new Mon-Facile` → le projet mince (vérifié en sandbox : 13 éléments — `projet.md`
   + `01..05` vides + `_meta` neuf + lanceur + bootstrap).
2. `cd Mon-Facile` + `opencode` (ou `assistant commence Mon-Facile`) → l'agent annonce
   **Lancement + gate RfP** et propose le premier artefact dû (PM2-01).
3. **Les 4 rôles piliers** : tous sur 1 personne (sponsor · bm · cp · moe = toi) — à inscrire
   dans le frontmatter (`sponsor`, `bm`, `cp`, `moe`) + la table §2 de `projet.md`.
4. **Entretien (mode B)** : PM2-01 → PM2-02 → PM2-03, au fil de l'eau.
5. **Anti-surcharge** (§4 de `projet.md`) : pour un livrable mineur, prévoir **ignorés** —
   communication (PM2-16), problèmes (PM2-14), externalisation (PM2-07), transition (PM2-09) ;
   **envisagés** au plus : risques (PM2-13), changements (PM2-12). À trancher avec l'agent
   (posture coach).
6. Gate RfP → PM2-27 → Planification (uniquement si le livrable le mérite).

### Ce qui manque côté kit
- **Rien de bloquant** : tout est natif aujourd'hui (`new`, mode B, gates, anti-surcharge dans
  le template).
- **Pas de mode « solo » explicite** : le cumul de rôles sur 1 personne est toléré par le
  frontmatter mais **pas guidé** par le kit (le WP-0034 « cumul de rôles » a un périmètre
  tranché = **le méta-projet seul, PAS le produit**) → à expérimenter et remonter.
- Pas de template « mini-projet » : PM2-01/02/03 restent les 3 artefacts dus — pour un livrable
  mineur, c'est peut-être déjà trop `[À confirmer]` (c'est l'objet de l'expérimentation).

### État
`à expérimenter`

## 4. Setup projet POC

### Ce qu'on vérifie
L'hypothèse : le kit tolère un projet **court, exploratoire, à issue binaire (go / no-go)** —
le « livrable » est une **décision**, pas un objet livré. À confirmer : la clôture RfC +
PM2-33 (rapport de fin) tiennent-elles un verdict « no-go » ?

### La setup
1. `assistant new POC-<objet>` → phase Lancement.
2. **Le PM2-02 (cas d'usage) porte la question du POC** : l'objectif = **répondre à une
   question** (la preuve de faisabilité), le résultat attendu = le **go / no-go** — c'est là
   que l'essence du POC s'inscrit.
3. PM2-01/03 remplis **au minimum** (périmètre restreint, durée courte, 1 rôle).
4. **Anti-surcharge** : tous les plans de gestion **ignorés** (§4 de `projet.md`) — un POC ne
   porte ni plan de transition, ni plan de qualité, ni externalisation.
5. **Clôture** : PM2-33 (rapport de fin) = le **verdict** (go → le vrai projet démarre ;
   no-go → l'abandon est documenté). Discipline du kit : on **ne supprime jamais** un
   artefact/projet (statut `annulé` si abandon — §3.3 de `AGENT-projet.md`).

### Ce qui manque côté kit
- **Pas de template « POC »** dans le référentiel (22 artefacts PM² génériques) — le POC est
  une **manière de conduire** un projet standard (PM2-02 qui porte la question binaire), pas un
  type d'objet. Si l'expérimentation montre un besoin réel → **WP à tracer** (template POC /
  phase « exploration ») `[À confirmer]`.
- Pas de WP prérequis : tout fonctionne avec l'existant (moteur + protocole + templates).

### État
`à expérimenter`

## 5. Setup projet normal (1 livrable majeur, 3 à 12 personnes)

### Ce qu'on vérifie
L'hypothèse : c'est **le cas de référence** — le kit tient une vraie équipe : les 4 rôles
piliers + recommandés, la matrice des parties prenantes, le plan de travail, et la **sélection
des plans de gestion** (ni trop, ni trop peu). À confirmer : le rythme d'entretien (mode B)
et l'écoute passive (mode C) tiennent-ils une équipe de 3 à 12 sans s'essouffler ?

### La setup
1. `assistant new Mon-Projet` → Lancement.
2. **Rôles** : les 4 piliers (sponsor · bm · cp · moe) + recommandés (CM · SPO · QAM) —
   frontmatter + table §2.
3. **Lancement** : PM2-01 (demande) → PM2-02 (cas d'usage, le cas d'école du mode B) →
   PM2-03 (charte) → gate RfP (PM2-27).
4. **Planification** : PM2-04 (manuel) · **PM2-05 (matrice des parties prenantes)** —
   l'artefact clé de l'équipe · PM2-06 (plan de travail : les WPs/tâches).
5. **Sélection des plans** (§4 de `projet.md`, l'agent propose, tu tranches) : pour une équipe
   — **utilisés** : communication (PM2-16), risques (PM2-13), changements (PM2-12) ;
   **envisagés** : qualité (PM2-15), exigences (PM2-11) ; **ignorés** : externalisation,
   transition (sauf migration).
6. **Optionnel** : **GestionImpactHumain** (7 docs GIH, transverse — WP-0051, fait) quand le
   changement touche les équipes ; connexions SuperProductivity (1 WP = 1 tâche) /
   OpenProject pour le suivi d'équipe.

### Ce qui manque côté kit
- **Rien de bloquant** : c'est le cas couvert par construction (le référentiel de 22 artefacts
  + les checklists de gate/rôles existent tous).
- La **valeur de l'expérimentation** = le ressenti du rythme (mode B au fil de l'eau avec une
  équipe) et la justesse de la **sélection de plans** par l'agent — pas un WP manquant.

### État
`à expérimenter`

## 6. Setup projet conséquent (multi-livrables, ressources, sous-traitance)

### Ce qu'on vérifie
L'hypothèse : le kit tient un **projet lourd** — multi-livrables, allocation de ressources,
**sous-traitance** — sans que l'anti-surcharge se retourne (ici, c'est le **plein** de plans
de gestion qui est justifié). À confirmer : PM2-07 (externalisation) + PM2-08 (acceptation des
livrables) portent-ils la sous-traitance, ou le périmètre « 1 projet = 1 folder » devient-il
étroit (→ voir #7 programme) ?

### La setup
1. `assistant new Mon-Gros-Projet` → Lancement, puis PM2-01/02/03 complets.
2. **Rôles** : les 4 piliers + MOE/fournisseur **nommément** (la sous-traitance impose le 4ᵉ
   rôle réel) + CM/SPO/QAM.
3. **Planification — le plein** : PM2-04 · 05 · 06 (plan de travail : **1 livrable = une
   famille de WPs** — le multi-livrables se structure ici) · **PM2-07 (plan d'externalisation)** ·
   **PM2-08 (plan d'acceptation des livrables)** · PM2-09/10 (transition + mise en œuvre,
   selon le cas) · les plans de gestion : risques, changements, problèmes, qualité, exigences,
   communication — **tous utilisés** (§4 de `projet.md`).
4. **Connexions** : SuperProductivity (1 WP = 1 tâche) et/ou OpenProject (artefacts = docs,
   WPs = packages de travail) pour le suivi multi-fournisseur.
5. **Le test du point de bascule** : si le multi-livrables révèle **plusieurs projets
   réellement distincts** (objets, équipes, dates propres) → ce n'est plus 1 projet : passer
   au cas #7 (programme) plutôt que d'étirer le PM2-06.

### Ce qui manque côté kit
- **Rien de bloquant côté PM2** : les templates d'externalisation/acceptation existent.
- **La frontière projet/programme n'est pas guidée** : le kit ne détecte pas « c'est devenu
  trop gros pour 1 projet » `[À confirmer]` — à remonter si l'expérimentation la confirme
  (éventuellement WP à tracer : signal de « décomposition »).

### État
`à expérimenter`

## 7. Setup programme (plusieurs projets reliés, un objectif commun)

### Ce qu'on vérifie
L'hypothèse : le kit accepte de **relier plusieurs projets sous un objectif commun**. À
infirmer probable : **aucun objet « programme » n'existe dans le kit** — le niveau `pgm` n'est
qu'un tracé (WP-0028) et la méthode PgM² est absente de `methode/`.

### La setup
1. **Les projets** : `assistant new Projet-A`, `new Projet-B`, `new Projet-C` (même racine,
   ou racines distinctes).
2. **La vue d'ensemble** : `assistant menu` **hors projet** (la vue portefeuille, WP-0039) =
   l'agrégat brut — phases + gates de tous les projets. C'est le seul « niveau au-dessus »
   dispo aujourd'hui.
3. **Le lien commun** (contournement, à la main en mode A) : un document `programme.md` à la
   racine (objectif commun, les liens entre projets, le plan global) — **pas supporté par le
   moteur** `[À confirmer]` : rien ne le détecte, rien ne le lit.
4. Chaque projet reste mené **normalement** (cas #5) : le programme n'est pas un méta-projet
   PM2, c'est une **vue + un document de liaison**.

### Ce qui manque côté kit
- **WP-0028** (scope multi-niveaux : `pgm` figure dans le modèle tracé pf/pgm/prj/prd/srv/vs —
  a-faire) : sans ce WP, « programme » n'est pas un niveau connu de l'assistant.
- **PgM² (méthode programmes)** : citée dans la liste d'activation (WP-0045, `comment-commencer`
  §5 — taguée **[À confirmer** : « pour les projets »**) mais aucune méthode PgM² dans
  `methode/`, et **aucun WP dédié au contenu PgM²** → **WP à tracer** si le cas est validé.
- **WP-0047** (scan v2) : le classement « programme » existe en tracé (les buckets du scan v2
  incluent `programme`) mais pas dans le scan actuel.
- **Aucune commande native « new programme »** (le moteur ne crée que des projets — vérifié).

### État
`à expérimenter`

## 8. Setup projet en cours (rattrapage — entrer à n'importe quelle phase)

### Ce qu'on vérifie
L'hypothèse : **le kit accepte d'entrer à N'IMPORTE QUELLE phase** — le projet est déjà en
Planification, en Exécution, ou déjà Clôturé quand on l'assiste. À confirmer : l'entrée =
l'édition du frontmatter (mode A) + l'agent reprend la main sur la phase courante, et les
**phases sautées sont signalées** (WP-0022) — pas d'illusion de conformité.

### La setup
1. `assistant new Mon-Projet-En-Cours` (ou `assistant add <dossier>` sur un dossier existant).
2. **L'entrée en phase (mode A — toi, à la main)** : dans le frontmatter de `projet.md`,
   `phase: <phase courante réelle>` + `gate_suivant: <gate>` ; dans la table §3 (« État de la
   phase »), les lignes des phases passées avec leur **véracité** (check ☑ seulement si le
   gate a réellement été vert ; `—`/`☐` sinon).
   - Déjà en **Planification** : `phase: Planification`, `gate_suivant: RfE`.
   - Déjà en **Exécution** : `phase: Exécution`, `gate_suivant: RfC`.
   - Déjà en **Clôturé** : `phase: Clôture` (ou le terminus), `gate_suivant: cloturé`.
3. **Vérification** : `assistant statut` → la phase courante + **`Sautees : …`** si les gates
   antérieurs ne sont pas verts.
4. **L'agent reprend** : `cd <projet>` + `opencode` → l'annonce de phase du protocole
   (`AGENT-projet.md` §3.3) part de la phase réelle, pas de Lancement ; le prochain artefact
   dû est celui de **cette** phase (référentiel).
5. **Pédagogie** : les phases sautées s'expliquent et se **comblent par maîtrise**, pas par
   habitude (le message natif le dit — WP-0022).

> **Testé en sandbox** (27/11, Track B) : `new` + frontmatter passé à `phase: Exécution` /
> `gate_suivant: RfC` → `statut` affiche correctement la phase **et** `Sautees : Lancement,
> Planification (gate non vert - a combler par maitrise, pas par dehabitude)`. Le moteur est
> **phase-agnos** : il lit la donnée, il ne la juge pas. L'expérimentation restante = le
> comportement de **l'agent** (reprise en phase, comblement des sauts) en vraie session.

### Ce qui manque côté kit
- **WP-0022** (pédagogie phases sautées) : le **code est fait** (statut/new/add/menu, tests
  sandbox verts) mais le WP reste **en-cours** — il attend sa **validation terrain** (le 1ᵉʳ
  projet réel). Ce cas est l'occasion de la faire.
- **Pas de commande native « rattrapage »** : l'entrée en phase = édition manuelle du
   frontmatter (mode A). Une commande/entretien dédié (« ton projet est déjà où ? ») =
   **candidat WP** si l'expérimentation montre que le mode A est trop brutal `[À confirmer]`.

### État
`à expérimenter` (la partie moteur est **testée en sandbox et fonctionne** ; la partie agent, non)

## 9. Setup service (un objet de type service — continuité, pas livrable ponctuel)

### Ce qu'on vérifie
L'hypothèse : le kit **ne modélise pas le type d'objet** — `projet.md` n'a pas de clé `type:`
et `new` ne produit **que** des projets PM2 en phase Lancement (vérifié : le moteur n'a ni
option de type, ni option de phase). À infirmer probable : un **service** (continuité, pas de
RfC) est aujourd'hui **forcé** dans un moule projet — et ce forçage doit être visible, pas
silencieux.

### La setup
1. `assistant new Mon-Service` → un « projet » PM2 standard (Lancement, RfP…).
2. **Forçage assumé (mode A)** : adapter `projet.md` à la main — la section §3 (État de la
   phase) ne colle pas (un service n'a pas de clôture RfC) ; le frontmatter porte le nom mais
   pas la nature. `[À confirmer]` : c'est précisément ce qu'on observe dans l'expérimentation.
3. **L'usage « service » toléré** : un service est un **chantier à accompagner au long cours** —
   les PV (PM2-18), le suivi (PM2-19/22), les changements (PM2-21) restent utiles en
   continuité ; ce qui ne l'est pas : PM2-33 (rapport de fin), le gate RfC.
4. Quand la méthode service existera (ci-dessous) : le setup = créer le service avec **sa**
   méthode activée, pas en forçant PM².

### Ce qui manque côté kit
- **Le type d'objet n'est pas modélisé** : pas de `type:` dans le frontmatter (projet /
  service / produit / programme) — le concept existe dans **WP-0048** (espace des normes /
  objets métiers : « **les propriétés activées définissent le type** » — a-faire, à creuser).
- **WP-0028** (scope multi-niveaux) : le niveau `srv` (service) figure dans le modèle tracé
  (pf/pgm/prj/**srv**/prd/vs) — a-faire.
- **Méthode service** : **ITIL (gestion ITSM/ESM)** figure dans la liste d'activation des
  méthodes (**WP-0045** — a-faire, [À confirmer]) mais n'existe pas dans `methode/`.
- **Aucune commande native « new service »** (le moteur ne crée que des projets — vérifié).

### État
`à expérimenter`

## … (liste ouverte)

Compléter au fil des expérimentations — chaque nouveau cas testé est ajouté ici (1 cas = 1
sous-section : ce qu'on vérifie · la setup · ce qui manque · l'état + le résultat).

## Tableau récapitulatif

| # | Cas | Hypothèse (ce qu'on vérifie) | Prérequis kit (WPs) | Statut |
|---|---|---|---|---|
| 1 | La démo (Track A) | l'agent crée un petit projet en mode interactif — preuve vivante | WP-0002 (commande démo, a-faire) | `à expérimenter` (session) |
| 2 | **Portefeuille** | la vue portefeuille tient en identification, pas en gestion | WP-0028 · 0029 · 0030 · 0036 · 0037 (tous a-faire) ; vue actuelle = WP-0039 ✅ | `à expérimenter` |
| 3 | **Facile (solo)** | 1 pers. / 1 livrable mineur : RfP sans surcharge, anti-surcharge tient | aucun bloquant (le cumul de rôles solo n'est pas guidé — WP-0034 hors périmètre produit) | `à expérimenter` |
| 4 | **POC** | le verdict binaire (go/no-go) tient dans PM2-02 + PM2-33 ; l'abandon = `annulé`, pas suppression | aucun bloquant ; template POC = **candidat WP** si besoin confirmé | `à expérimenter` |
| 5 | **Normal (3-12)** | le cas de référence tient : équipe, matrice des PP, sélection des plans | aucun bloquant (complément GIH = WP-0051 ✅) | `à expérimenter` |
| 6 | **Conséquent** | le plein de plans + externalisation/acceptation tiennent ; la frontière projet/programme est-elle guidée ? | aucun bloquant ; signal de « décomposition » = **candidat WP** | `à expérimenter` |
| 7 | **Programme** | plusieurs projets reliés sous un objectif commun | WP-0028 (niveau `pgm`) · WP-0047 (classement scan) · **PgM² = WP à tracer** (méthode absente) | `à expérimenter` |
| 8 | **En cours** | entrée à n'importe quelle phase : frontmatter édité (mode A), sauts signalés | WP-0022 (code fait, **validation terrain** restante) · commande rattrapage = **candidat WP** | `à expérimenter` (moteur testé en sandbox ✅, agent non) |
| 9 | **Service** | le kit ne modélise pas le type d'objet → le service est forcé dans un moule projet, et ce forçage doit être visible | WP-0028 (niveau `srv`) · WP-0045 (ITIL/ESM) · WP-0048 (type d'objet par propriétés) | `à expérimenter` |
| … | *(liste ouverte)* | compléter au fil des expérimentations | — | — |

---
*Brouillon Track B (WP-0059) — session subagent du 27/11/2026. Vérifications moteur faites en
sandbox (`C:\Users\<user>\AppData\Local\Temp\opencode\track-b-wp0059\`) : `new` (layout mince 13
éléments), `statut` (phase + table), `menu` (projet + portefeuille hors projet), rattrapage en
phase Exécution (ligne `Sautees` correcte). Aucun projet existant n'a été touché.*
