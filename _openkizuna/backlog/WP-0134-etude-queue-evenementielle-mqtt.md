---
wp_id: WP-0134
titre: "Étude queue / event-driven pour les ticks — MQTT (pub/sub) vs file fichier vs SQLite/NATS"
type: amelioration
statut: a-faire
priorite: basse
phase: Planification
roles: [cp]
sp_id: ""
op_id: ""
source: "session du 25/12 (porteur : « on peut envisager de mettre en service une queue (mqtt c'est ça ?) … démarre simple mais ajoutes des WP dans un track pour améliorer ça ») — suite de l'expérience automation 12 min (WP-0133)"
créé: 2026-12-25
mis_a_jour: "2026-12-29 — **renuméroté WP-0129 → WP-0134** (collision de numéro avec `WP-0129-memoire-de-noms…`, décision 29/12 « renum ») ; 2026-12-25 — tracé"
---

# WP-0134 — Étude queue / event-driven (MQTT et alternatives)

## Objectif

Trancher si le tick de fond doit rester **pollé** (file fichier, WP-0133) ou passer à une
**queue / déclenchement événementiel** — et lever l'ambiguïté « MQTT = une queue ? ».

## Critères de réalisation

- [ ] **Clarification technique** : MQTT (*Message Queuing Telemetry Transport*) = protocole
      **pub/sub** avec broker (ex. Mosquitto), conçu pour l'IoT ; il transporte des
      **événements** ( QoS 0/1/2, sessions persistantes), ce n'est pas une file de tâches
      à priorités native. Utilisable comme **déclencheur** (« un WP a été créé »), pas comme
      ordonnanceur de WPs.
- [ ] **Comparatif** (simplicité · persistance · priorités · multi-workers · fit OpenCode V2) :
      **file fichier + `state.json`** (WP-0133) · **SQLite** (file transactionnelle + index
      priorité, 0 service) · **Redis Streams / NATS JetStream / RabbitMQ** · **MQTT** (broker).
- [ ] **Lien avec `automation.event`** : vérifier si un MCP serveur peut exposer un push
      (event trigger) sans maintenir un broker ; sinon documenting pourquoi le `every` reste
      le déclencheur simple.
- [ ] **Décision tranchée par le porteur** (mode B) : consigner dans `_openkizuna/registry/decisions.md`
      avec **casquette + justification** (WP-0034) ; ne rien installer avant GO.
- [ ] **Critère de bascule** : définir à partir de combien de producteurs / workers le
      passage à une vraie queue devient justifié (ex. ≥ 2 machines ou ≥ 3 agents concurrents).

## Notes

- **Contexte VPS** : le VPS est déjà l'hôte cible des ticks (PC Win11 = « 5 jours headless
  mort », contrainte « PC éteint → rien ne tourne »). Un broker sur le VPS ajouterait un
  service à maintenir pour un gain marginal tant qu'il n'y a qu'un seul consommateur.
- **Casquette** : cp.
