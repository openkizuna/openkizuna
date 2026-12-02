---
wp_id: WP-0061
titre: "Mode amont (pré-projet) dans le kit — collecte → tri → pitch"
type: livrable
statut: a-faire
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-229"
source: "session du 27/11/2026 — journal-echanges 007, réponse utilisateur : « actes 0 et 1 super important dans le kit »"
créé: 2026-11-27
mis_a_jour: "2026-11-27 (miroir CSV 02/12)"
op_id_doublon: [PROJET-88, PROJET-157]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-229
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487935"
---

# WP-0061 — Le mode amont (pré-projet) : collecte → tri → pitch

## Objectif

Aujourd'hui, le kit démarre à `assistant new` + remplissage PM2-01 : **avant**, il n'a
pas de mode. Or l'échine de la démo (WP-0059) commence **avant le RfP** :
- **Acte 0** — je **collecte** ce que j'ai déjà en tête et en documents.
- **Acte 1** — je fais un **premier tri** pour définir un **pitch** pour trouver un sponsor.

L'utilisateur tranche (27/11) : ces actes sont **super importants dans le kit** —
l'amont est un **mode à part entière**, pas un préambule hors périmètre.

## Ce que le mode amont doit faire (hypothèses à valider)

1. **Accueillir du non-structuré** : notes, idées en vrac, documents traditionnels
   (PDF/images/Word) — sans projet créé, sans structure imposée.
2. **Capter en continu** (mode C) : repérer dans la collecte ce qui sera besoin du
   pitch (besoin, valeur, périmètre, contraintes, parties prenantes potentielles).
3. **Faire le tri** : distinguer `fait` / `souhait` / `hypothèse` / `idée` — et
   **formuler le pitch** : le cas d'usage naissant (avant-coureur du PM2-02).
4. **Prémâcher pour le sponsor** (acte 2, frontière de ce WP) : la demande au **bon
   portefeuille** — l'assistant sait que le projet n'existera qu'avec un sponsor +
   un portefeuille identifiés.
5. **Savoir qu'il n'a PAS à créer le projet** : l'amont se termine par la demande
   au sponsor, pas par un `new` (le `new` vient après l'OK — WP-0060).

## Points à trancher

- **Support** : où vit la collecte (un dossier ? un `pitch.md` ? le journal des
  échanges ? une vue « amont » du menu) ?
- **Lien portefeuille** : « le bon portefeuille » suppose la vue portefeuille
  (WP-0028/0029/0036) — l'amont en est-il dépendant, ou fonctionne-t-il sans ?
- **Lien méthode** : le pitch est-il déjà PM² (cas d'usage), ou pré-méthode ?
- **Déclencheur** : quelle commande / quel verbe ouvre le mode amont
  (cf. WP-0060 pour le déclencheur du `new` en aval) ?

## Critères de réalisation

- [ ] Support de la collecte défini + testé (notes + documents)
- [ ] Le tri `fait/souhait/hypothèse/idée` se voit dans le pitch produit
- [ ] Le pitch est un **avant-coureur lisible** du PM2-02 (reprise au `new` sans
      re-saisie)
- [ ] La demande « au bon portefeuille » est formulée (même sans WP-0029)
- [ ] Actes 0–1 de la démo WP-0059 joués avec ce mode (preuve)

## Notes

- **Lien WP-0059** : les actes 0–1 de la démo en dépendent.
- **Lien WP-0028/0029/0036** : la vue portefeuille (amont du portefeuille) —
  l'amont projet et l'amont portefeuille se rejoignent au « bon portefeuille ».
