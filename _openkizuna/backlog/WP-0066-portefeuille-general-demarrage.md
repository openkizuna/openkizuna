---
wp_id: WP-0066
titre: "Portefeuille général local au démarrage — vérif/création + placement du 1ᵉʳ chantier + enregistrement de l'appartenance (1 owner / N identifiés)"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-234"
source: "session du 29/11/2026 — verbatim : « l'assitant doit commencer par vérifier qu'on a un portefeuille 'général' local. si pas le créer. (c'est un dossier à part de celui de l'assistant, et c'est un 'chantier', le premier créé) » (décision 29/11 complète dans decisions.md)"
créé: 2026-11-29
mis_a_jour: "2026-11-29 (tracé — GO utilisateur · **AMENDEMENT 29/11 mode rattrapage** : « je suis dans un projet » → l'assistant réclame l'emplacement du portefeuille ; la séquence démarre AUSSI sur un chantier existant · **séquence exécutée manuellement 29/11** : `portefeuille-general` créé (à côté du kit, 1ʳᵉ chantier) + 71 chantiers placés — **CORRIGÉ 29/11 (correction espace perso)** : 45 fiches vault retirées (l'espace perso n'est jamais scanné) → **29 fiches code** + portefeuille **renommé `portefeuille-assistant`** + rattrapage enrichi (repli des morceaux trouvés + phases précédentes manquantes/évitées) + frontière espace_perso → la **moteurisation** reste à faire) · **CORRIGÉ 29/11 (structure)** : les 5 dossiers de phases PM² (`01..05`, vides) supprimés de la racine du portefeuille (phases de **projet**, pas de portefeuille) ; `methode: PfM2` + phase/gate vides (à définir par la méthode) → les méthodes du portefeuille (PfM² + ITIL4 + « Portefolio de l'assistant ») = **WP-0067**) (miroir CSV 02/12)"
op_id_doublon: [PROJET-93, PROJET-162]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-234
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487940"
---

# WP-0066 — Le portefeuille général local au démarrage

## Objectif

Séparer la **séquence de démarrage** de l'assistant : la **1ʳᵉ action** = vérifier
qu'un portefeuille local « **général** » existe, **le créer sinon**, puis créer le
1ᵉʳ chantier réel et **le placer** dans ce portefeuille. Le portefeuille général
est **lui-même un chantier assisté** (PfM²) — le **premier créé**.

## Décisions (29/11 — tranchées, dans `decisions.md`)

- Le portefeuille général : **dossier à part du kit**, chantier (le 1ᵉʳ créé),
  **vérifié/créé au démarrage** (raffine la décision 27/11 « créé à la mise en
  service » → « 1ʳᵉ action de l'assistant »).
- **Appartenance** : un chantier **n'appartient qu'à UN portefeuille** = son
  **owner** (celui qui fournit **décisions + budget**) ; il peut être **identifié
  pour information** dans **plusieurs** autres portefeuilles.
- **Pédagogie** : sur petit projet / portefeuille personnel, simuler la
  gouvernance — **beaucoup de chantiers en cours + faire des choix** (comme une
  équipe de décision d'entreprise).

## Périmètre (à trancher — journal 013–016)

- [ ] **Au démarrage** (bootstrap / 1ʳᵉ `new` / ?) : vérif présence du
      portefeuille général → création sinon — **annonce + confirmation, zéro
      écrasement** (qui : moteur natif ou agent ? **journal 013**)
- [ ] Emplacement du dossier général (config machine ? racine dédiée ? —
      **journal 013**)
- [ ] `new` (1ᵉʳ chantier réel) : **placement** dans le portefeuille général +
      **enregistrement de l'appartenance** (`master:` / owner dans le frontmatter
      du chantier + identification dans la fiche des portefeuilles —
      **journal 014**)
- [ ] Le kit (inception) : placé dans le général ou hors portefeuille —
      **journal 015**
- [ ] **Pédagogie** : forme (flag « mode pédagogie » ou scénario de démo —
      **journal 016**) — voisin de WP-0059 (cas « facile solo »)
- [ ] **Mode rattrapage** (amendement 29/11) : dans un chantier existant
      (« je suis dans un projet ») → l'assistant **réclame l'emplacement du
      portefeuille** → vérif/création + placement du chantier courant
      (exécution manuelle du 29/11 = la baseline de ce périmètre :
      `portefeuille-assistant` + 29 fiches code) — **skill de repli des morceaux
      trouvés** (décision 29/11) : le rattrapage tente de **replacer les morceaux**
      trouvés (données d'un chantier sans assistant) et **propose au gestionnaire les
      éléments de phases précédents** à celle annoncée qui n'auraient pas été trouvés
      (ou validés comme **évités**)
- [ ] **Frontière espace perso (correction 29/11)** : le placement **ne scanne JAMAIS
      l'espace perso** (config `espace_perso`) — la convergence passe par le skill
      `ap-convergence-perso` (sur autorisation, rapport dans le perso, direction
      perso → chantier)

## Critères de réalisation

- [ ] Démarrage sans portefeuille général : il est créé (premier chantier), le
      kit reste fonctionnel (zéro écrasement, idempotent)
- [ ] 1ᵉʳ chantier créé → placé + owner enregistré (preuve : frontmatter + fiche
      du portefeuille général)
- [ ] 1 chantier **identifié** dans 2 portefeuilles avec **1 seul owner**
      (preuve : les fiches des 2 portefeuilles + le frontmatter du chantier)
- [ ] Pédagogie : un scénario est jouable (N chantiers « en cours » → arbitrage
      de choix présenté)

## Notes

- **Série portefeuille** (WP-0028 → 0032) : **WP-0029** (attributs — le
  « master » = **owner** : décisions + budget) · **WP-0030** (connecteurs —
  la synchro vise l'**owner**) · **WP-0028** (scope multi-niveaux).
- **Liens** : WP-0062 (conception des dimensions — le portefeuille conçu avec
  le projet-générique, journal 011) · WP-0059 (cas d'usage à expérimenter —
  pédagogie) · WP-0037 (scan/inventaire — la détection du portefeuille
  général).
- **Journal** : 013 (qui/où créer) · 014 (format d'enregistrement) · 015 (le
  kit dans le général ?) · 016 (forme pédagogique).
