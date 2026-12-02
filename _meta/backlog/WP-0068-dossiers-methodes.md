---
wp_id: WP-0068
titre: "Dossiers de méthodes — 1 note « dossier » par méthode (<M>/<lang>/dossier.md) : guides officiels, rôles, mise en place, artefacts, skills, outils, sources, MCP, articulation inter-méthodes"
type: livrable
statut: en-cours
priorite: haute
phase: Planification
roles: [cp]
sp_id: ""
op_id: "PROJET-236"
source: "session du 29/11/2026 — verbatim : « Commencer à remplir la documentation de chaque méthode … les guides officiels (FR/EN/autres) · un récap des rôles · un guide de mise en place · la liste des artefacts et leur template en .md · la liste des skills humaines · les outils opensource · les pratiques/métiers/compétences · les sources d'infos · les skills et mcp utiles · les liens, redondances, contradictions avec les autres méthodes » + périmètre tranché 29/11 : les 5 implémentées + 8 places réservées ; emplacement `methode/<M>/<lang>/dossier.md` ; web = websearch/webfetch natifs"
créé: 2026-11-29
mis_a_jour: "2026-11-29 (**13/13 dossiers livrés** — tous LF, frontmatter valides ; trouvailles structurantes : **famille M² complète** (3 guides officiels UE libres : PM² v3.1 · PM²-PgM v1.0 · PM²-PfM v1.5) + **PM²-Agile v3.0.1** (EN/ES/FR) = pont agile officiel · PMBOK 8ᵉ éd. 11/2025 · ITIL 5 annoncée (ITIL 4 sunset 31/12/2027) · SAFe : modèle membership 04/12/2024 · pointeurs `docs/` posés ; **synthèse livrée** `docs/synthese-methodes.md` (271 lignes — 13 décisions G1–G13 en attente utilisateur ; déviation remontée : licences OSS divergentes entre dossiers → re-vérification à tracer) ; **restant : note prosci locale (G3, si GO) + référentiels alimentés (G4, mode B WP-0067)**) (miroir CSV 02/12)"
op_id_doublon: [PROJET-95, PROJET-164]
op_id_closed: []
op_url: https://projet.example.org/work_packages/PROJET-236
op_type: "Tâche"
op_statut: "Nouveau"
op_cree: "2026-12-02"
op_modifie: "2026-12-02"
op_id_num: "487942"
---

# WP-0068 — Dossiers de méthodes (1 par méthode)

## Objectif

Pour **chaque méthode** du kit, un **dossier de connaissance** en
`methode/<M>/<lang>/dossier.md` (à côté du référentiel) : ce que la méthode est,
où la trouver, qui la porte, ce qu'elle demande aux humains et aux outils —
**10 sections fixes** (dossier PM2 = le modèle) :

1. **Guides officiels** (FR/EN/autres) + statut de licence
2. **Récap des rôles** (alimente les futurs `roles.md` par méthode — décision 27/11)
3. **Guide de mise en place** (adoption par une équipe/organisation)
4. **Artefacts & templates `.md`** — catalogue officiel complet + statut dans le kit + écarts = WPs de templates à créer
5. **Skills « humaines »** nécessaires (par rôle)
6. **Outils opensource** dédiés
7. **Pratiques, métiers, compétences**
8. **Sources d'informations** et sites de référence
9. **Skills & MCP « utiles »** (skills `ap-*` existantes/candidates + serveurs MCP)
10. **Liens, redondances, contradictions** avec les autres méthodes

**Discipline** : FR · frontmatter `statut`/`date_maj`/`source` · `[À confirmer]` +
source sur tout fait non vérifié · **zéro écrasement** (les dossiers *alimentent*
les référentiels, ne les réécrivent pas) · marque blanche sur les méthodes
propriétaires (pas de texte officiel copié).

## Périmètre (13 dossiers + 1 slot local)

| # | Méthode | Dossier | État |
|---|---|---|---|
| 1 | **PM2** (v3.0.1) | `methode/PM2/fr/dossier.md` | ✅ 29/11 — 275 lignes ; v3.1 (2025) courante (PM2-20 EVM retiré) · 11 codes manquants vs kit (4 logs + 5 checklists + agenda + EVM) · 2 écosystèmes certification (PM² GROUP / PM² Alliance) · OpenProject = implémentation native + MCP officiel |
| 2 | **PfM2** | `methode/PfM2/fr/dossier.md` | ✅ 29/11 — 283 lignes ; **guide officiel PM²-PfM v1.5 trouvé** (op.europa.eu, libre) → le nom « PfM² » est dérivé du modèle officiel (pattern famille M²) ; 5 processus officiels + catalogue officiel (Annexe D du PM² PM Guide v3.0) ; questions mode B WP-0067 consignées |
| 3 | **ITIL4** | `methode/ITIL4/fr/dossier.md` | ✅ 29/11 — 259 lignes ; site officiel = itil.com ; 34 pratiques (dont 3 techniques) ; **ITIL (Version 5) annoncée** (AI-native, ITIL 4 sunset prévu 31/12/2027) [À confirmer] |
| 4 | **GestionImpactHumain** | `methode/GestionImpactHumain/fr/dossier.md` | ✅ 29/11 — 310 lignes ; CMBoK 2ᵉ éd. + APMG (certif FR) · Prosci cantonné au slot licence · niche opensource vide → le kit Markdown est l'outil |
| 5 | **Doc** | `methode/Doc/fr/dossier.md` | ✅ 29/11 — 322 lignes ; Diátaxis (CC BY-SA) = référence du domaine ; signaux : MkDocs 1.x fermé, Material for MkDocs EOL 05/2027 → Zensical ; nuance DOC-ROLES.P ≠ `roles.md` de méthode |
| 6 | **Scrum** | `methode/Scrum/fr/dossier.md` | ✅ 29/11 — 332 lignes ; Scrum Guide 2020 (CC BY-SA) + traduction FR officielle (impose le vocabulaire EN) ; **PM²-Agile Guide v3.0.1 (UE, EN/ES/FR)** = pont officiel PM²↔agile ; Focalboard non maintenu |
| 7 | **SAFe** | `methode/SAFe/fr/dossier.md` | ✅ 29/11 — 219 lignes ; **pas de « SAFe 7.0 » officiel** (Core SAFe + branche AI-Native SAFe 2026) ; modèle de licence changé 04/12/2024 (membership SAFe Studio) ; compteur WP-0054 déjà conçu pour SAFe |
| 8 | **PRINCE2** | `methode/PRINCE2/fr/dossier.md` | ✅ 29/11 — 319 lignes ; 7ᵉ éd. (2023) : 7 « thèmes » renommés 7 « pratiques » + dimension people ; FR confirmée (examens 14 langues) ; correspondances complètes ↔ PM2 (la redondance la plus forte du kit) |
| 9 | **PMP (+ PMBOK)** | `methode/PMP/fr/dossier.md` | ✅ 29/11 — 378 lignes ; **PMBOK 8ᵉ éd. (11/2025)** : 6 principes + 7 domaines + 40 processus ; 7ᵉ éd. FR confirmée ; bifurcation licence (a)/(b) tracée (journal 017 draft) |
| 10 | **PMFLEX** | `methode/PMFLEX/fr/dossier.md` | ✅ 29/11 — 418 lignes ; = PMflex (BVA DE, marque déposée, révision 02/2026) ; tailoring 3 étapes (S/M/L, 8 critères) ; BVA n'a publié aucun artefact de portefeuille ; **recommandation : (c) référence + 2 extractions** (tailoring = pratique · guide PfM = matière WP-0067) |
| 11 | **Lean** | `methode/Lean/fr/dossier.md` | ✅ 29/11 — 308 lignes ; *The Toyota Way* = Liker (corrigé vs brief) ; 5 principes Lean Thinking + 14 Toyota Way (pas de « 12 » confirmé) ; LTF (LEI) = cadre actuel |
| 12 | **Lean6Sigma** | `methode/Lean6Sigma/fr/dossier.md` | ✅ 29/11 — 350 lignes ; correction : Pocket Toolbook ≠ Pyzdek (George/Maxey/Rowlands/Price) ; durées réelles GB 2-6 mois / BB 6-12 mois ; JASP + **LibRE Sigma** (2026, MIT) |
| 13 | **PgM2** | `methode/PgM2/fr/dossier.md` | ✅ 29/11 — 322 lignes ; **PM²-PgM Guide v1.0 trouvé** (op.europa.eu, 2021, ISBN 978-92-76-29635-5) → **famille M² du kit complète** (PM2↔PM² · PgM2↔PM²-PgM · PfM2↔PM²-PfM, tous libres) ; 2025 Edition = « coming soon » |
| — | **prosci** | note **locale** dans le slot gitignored `methode/prosci/` (jamais poussée) — **en dernier**, seulement si GO | ☐ (après la synthèse) |

## Critères de réalisation

- [x] Dossier PM2 créé + validé (modèle des suivants) — 29/11 (275 lignes : v3.1 courante — PM2-20 EVM retiré · 11 codes manquants vs kit · 2 écosystèmes de certification · OpenProject = implémentation native + MCP officiel)
- [x] Dossiers PfM2 + ITIL4 (passe 2 — **matière du WP-0067** mode B) — 29/11 (283/259 lignes ; **PM²-PfM Guide v1.5 trouvé** (op.europa.eu, libre) = référence officielle de la famille M² → le nom « PfM² » est dérivé du modèle officiel ; 5 processus officiels + catalogue officiel ; **ITIL (Version 5) annoncée** (sunset ITIL 4 prévu 31/12/2027) ; 5 questions mode B consignées en fin des 2 dossiers)
- [x] Dossiers GIH + Doc (passe 3 — marque blanche, peu de web) — **29/11** : `GestionImpactHumain/fr/dossier.md` (réf. CMBoK/Prosci/Kotter/HBR, slot prosci) + `Doc/fr/dossier.md` (réf. Diátaxis CC BY-SA / WTD / guides de style Google+Microsoft+IBM ; signaux : MkDocs 1.x fermé, Material EOL 05/2027 → Zensical ; nuance DOC-ROLES.P ≠ `roles.md` de méthode)
- [x] Dossiers Scrum + SAFe (passe 4 — attention audit vocabulaire 27/11) — 29/11 (332/219 lignes ; vocabulaire réservé documenté : sprint/épique/feature = Scrum, initiative = SAFe — **le kit cède** ; **pas de « SAFe 7.0 » officiel** : Core SAFe + branche AI-Native 2026 ; modèle de licence SAFe changé 04/12/2024 = membership ; Scrum Guide 2020 CC BY-SA + traduction FR officielle)
- [x] Dossiers PRINCE2 + PMP + PMFLEX (passe 5) — 29/11 (319/378/418 lignes ; PRINCE2 7ᵉ éd. (2023) : 7 « thèmes » → 7 « pratiques » + dimension people, FR confirmée, correspondances complètes ↔ PM2 ; **PMBOK 8ᵉ éd. (11/2025)** : 6 principes + 7 domaines + 40 processus, 7ᵉ éd. FR confirmée ; PMFLEX = **PMflex** (BVA DE, marque déposée, révision 02/2026) : tailoring 3 étapes S/M/L, BVA n'a publié aucun artefact de portefeuille, **recommandation (c) référence + 2 extractions**)
- [x] Dossiers Lean + Lean6Sigma + PgM2 (passe 6) — 29/11 (308/350/393 lignes ; *The Toyota Way* = Liker (corrigé) ; **PM²-PgM Guide v1.0 trouvé** → la **famille M² du kit est complète** (3 méthodes maison ↔ 3 guides officiels libres) ; **correction : ISO 21503 = programmes, ISO 21504 = portefeuilles** ; Pocket Toolbook ≠ Pyzdek)
- [ ] Synthèse transversale (passe 7) : section 10 complétée sur les 13 + **matrice de synthèse** (collisions vocabulaire, redondances d'artefacts, articulations) — **faite 29/11** : `docs/synthese-methodes.md` (271 lignes, LF, blocs A–H : matrice des 13 · famille M² · collisions vocabulaire · redondances d'artefacts · graphe d'articulations + 5 tensions · signaux & dates · **13 décisions en attente (G1–G13)** · liens) ; emplacement `docs/` tranché 29/11 (déjà référencé par `guide.md` §6.5 + `comment-commencer.md` §5) — **déviation remontée : divergences de licences d'outils OSS entre dossiers** (SuperProductivity GPL-3.0 vs MIT · OpenProject GPL-3.0 vs AGPL-3.0 · ProjectLibre CPAL vs LGPL) → passe de re-vérification à tracer
- [ ] `[À confirmer]` journal 001 (18/11) : PRINCE2/PMBOK = « méthodes non libres » → les dossiers = connaissance générale + liens officiels (style marque blanche GIH), **pas** de templates copiés dans le kit — 29/11 : posture **appliquée** (marque blanche, 0 texte officiel copié, 0 template) ; bifurcation (a)/(b) tracée dans les 2 dossiers + journal 017 (draft, en attente de réponse utilisateur)
- [ ] Note prosci locale (slot gitignored) — en dernier, si GO
- [ ] Référentiels alimentés sans écrasement (questions de mode B du WP-0067 pour PfM²/ITIL4) — **attendu : entretien utilisateur** (les 5 questions sont consignées en fin des dossiers PfM2/ITIL4)
- [x] `docs/comment-commencer.md` §5 + `docs/guide.md` §6 : pointeurs vers les dossiers — 29/11 (colonne « Dossier » + liste des 13 + §6.5 guide)
- [x] Fichiers en LF, frontmatter YAML valide — 29/11 vérifié : 13/13 CRLF=0, 6/6 clés frontmatter

## Notes

- **Effet « présence » (WP-0045)** : créer `methode/<M>/<lang>/dossier.md` rend la
  méthode **visible par présence** dans `methode/` — aucun effet sur le générateur
  de skills (`tools/gen_skills.py` ne détecte que les `referentiel*.md` + catalogue)
  → pas de skills générées tant qu'il n'y a pas de catalogue : le dossier **précède**
  l'implémentation.
- **Passe par passe** : chaque passe est validée par l'utilisateur avant la suivante ;
  exécution en tâches de fond (subagents), la passe 1 = PM2.
- **Lien WP-0067** : la passe 2 (PfM2 + ITIL4) EST le mode B du WP-0067 — les
  dossiers y servent de matière d'entretien.
- **Lien WP-0056** : le dossier PM2 (bloc 1) alimente la doc produit du kit.
