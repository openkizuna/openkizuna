Un plugin = un connecteur vers un outil (OpenProject, SuperProductivity, ...).

La promesse : un plugin = **1 dossier à copier** (tools/), stdlib-only, jamais
d'import à l'exécution. Le **contrat de connecteur** (verify / plan / audit /
sync, WP-0077) garantit : on planifie d'abord, ton GO, puis la synchro —
l'intégrité d'abord.

Ce que tu configures ici : les **capacités** (URL, tokens) — elles sont
personnelles, elles vivent dans la config machine, **jamais** dans un projet.
