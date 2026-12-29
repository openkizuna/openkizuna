# openkizuna

**A sovereign, resilient and interoperable Markdown platform for managing business objects and activities, with PM² as the first implemented governance method.**

> **About the name** — *openkizuna* was settled on 2026-12-11. This ends an acknowledged
> hesitation about the name: the full history (candidates "assistant-méthode",
> "auxiliaire", rejection of "PROJET" and "chantier", criteria) lives in the exchange
> journal of the repo (entries 010 → 027). A derivative or fork name must stay
> **distinct and non-misleading** ("Origine & forks" section).

> **The project started as a PM² project setup assistant. It is gradually becoming something more general: an independent layer between your activities, your methods, and the tools that host them.**
>
> A project, an action, a work package, a risk or a decision should not cease to exist because you change tools. The goal is therefore to represent these **business objects in a durable form, readable by humans and usable by machines**, and then let methods, external tools and AI work around that representation.
>
> **The basic principle is deliberately simple: 1 Markdown file = 1 business object.**

Each object combines:

- a **structured frontmatter**, which carries the properties needed to identify, link, filter, transform or synchronize the object;
- a **free Markdown body**, intended for humans: context, explanations, decisions, notes, history, references...

For example:

```text
---
type: work-package
id: WP-0027
status: in-progress
project: openkizuna
---

# WP-0027

Why this work exists, what was decided,
useful elements to understand it, working notes...
```

This deliberately light convention is the foundation of the project.

## Table of contents

- [Why do this?](#why-do-this)
- [Four structuring principles](#four-structuring-principles)
  - [🛟 Resilient: the data outlives the tooling](#-resilient-the-data-outlives-the-tooling)
  - [🔐 Sovereign: your objects live in the file space you choose](#-sovereign-your-objects-live-in-the-file-space-you-choose)
  - [🌍 Universal: methods enrich the model, they do not lock it in](#-universal-methods-enrich-the-model-they-do-not-lock-it-in)
  - [🔌 Interoperable: Markdown as the pivot format](#-interoperable-markdown-as-the-pivot-format)
- [And the assistance in all this?](#and-the-assistance-in-all-this)
- [Current state: PM² is the first complete use case](#current-state-pm-is-the-first-complete-use-case)
- [Quick start](#quick-start)
- [The « thin project » principle](#the--thin-project--principle)
- [The bundle](#the-bundle)
- [Inception: the project uses itself](#inception-the-project-uses-itself)
- [The 3 operating levels: resilient degradation](#the-3-operating-levels-resilient-degradation)
- [In AI mode: agent, command, skill](#in-ai-mode-agent-command-skill)
- [The 3 feeding modes](#the-3-feeding-modes)
- [PM² governance currently implemented](#pm-governance-currently-implemented)
- [Connections](#connections)
- [Forks](#forks)
- [Contributing](#contributing)
- [Vision, values, right to make mistakes](#vision-values-right-to-make-mistakes)
- [License](#license)

## Why do this?

Because our activities quickly end up scattered across tools that each own their representation of work:

**Jira, Microsoft Planner, Microsoft To Do, OpenProject, SuperProductivity, GitHub/GitLab Issues, Ivanti, Excel, SharePoint...**

The goal is NOT to build **yet another tool that would replace all the others**.

The goal is to have an **independent representation of business objects** that methods, management tools, import/export or sync connectors, views and reporting, automations, and human or AI assistants can plug into.

In other words:

**the files carry the business objects; the tools come and use them.**

PM² is today the first method actually implemented, because it is the need that gave birth to the project. **PM² is however not intended to become a limit of the architecture.**

## Four structuring principles

### 🛟 Resilient: the data outlives the tooling

The minimal level of the system is a set of **plain Markdown files**.

The AI can disappear.
OpenCode can disappear.
Obsidian can disappear.
The scripts can disappear.
The bundle itself can temporarily be unavailable.

What remains are files readable and editable with a simple text editor.

So we degrade progressively:

**AI → native automation → files**

We lose capabilities, **never the data**.

The resilience sought is not just a backup strategy: it is the ability of the system to **degrade without locking the information in the technical layer that was exploiting it**.

### 🔐 Sovereign: your objects live in the file space you choose

The project does not impose a server or a proprietary database for your business objects to exist.

They can live in the file space that fits your context:

- a local folder;
- an external drive;
- a versioned space (Git, …);
- a network space (NAS, …);
- an online drive (iCloud Drive, pCloud, Synology Drive, ownCloud, …);
- a synced space;
- or any other solution able to host files.

Location is not the principle.

**The principle is that storage stays under the control of its owner and that it can be used independently of the application that exploits it.**

The project also does not ask you to reorganize an existing environment into a monolithic vault: multiple **activity or project roots** can be declared and kept as they are.

### 🌍 Universal: methods enrich the model, they do not lock it in

The project deliberately starts from what is used today.

The first implementation is therefore strongly structured around **PM² v3.0.1** and its phases, artefacts, roles and gates.

But the architecture is not meant to decree that every activity is a PM² project.

Other practices and methods must be able to enrich the objects and the processes without questioning the foundation:

- PfM² (portfolio governance — skeleton 29/11);
- Scrum;
- Kanban;
- Lean;
- ITIL / ITIL4 (practices — including *IT portfolio management* — skeleton 29/11);
- internal methods;
- or simply an activity following no formalized framework.

**The core stays open; governance is a layer.**

### 🔌 Interoperable: Markdown as the pivot format

Markdown is simple enough for humans and structured enough for machines.

The frontmatter allows converting the properties of a set of objects toward more structured representations:

**Markdown ⇄ JSON / CSV / lists / API / tickets / tabular databases**

and the document body keeps the information that resists reduction to columns: context, reasoning, decisions, explanations, notes...

This opens the way to connectors with the tools actually used by people and organizations, without asking them to migrate to a single tool.

**Interoperability is therefore not about imposing a new place to work. It is about being able to exchange and transform objects between the places where the work already exists.**

---

## And the assistance in all this?

It remains important, but it is no longer necessary to consider **the assistance as the core of the system**.

The assistance is a way of interacting with these objects.

Today, the AI agent notably helps set up and run a PM² project:

- it **asks the questions** corresponding to the artefacts and the phases;
- it progressively fills the documentation with you;
- it can **listen to your exchanges** and propose what deserves to be reported in the appropriate objects;
- it uses the native scripts for everything that requires no reasoning.

> *Asking the question is also a way to teach you to ask it yourself.*

AI is therefore an optional layer above the business objects, not a necessary condition for their existence.

**Principle: whatever can be done without AI is done without AI.**

The native scripts (`kizuna.win.ps1` / `kizuna.sh`) handle the deterministic operations: scanning, classifying, reading frontmatter, creating a thin project, checking its state, finding the bundle or re-establishing a connection.

The agent steps in where reasoning or dialoguing adds something: **driving, listening, interpreting and proposing**.

---

## Current state: PM² is the first complete use case

This broader ambition is the direction of the project.

**The current implementation remains centered on PM² v3.0.1 project management.**

That matters: the repo does not yet claim to provide a finished universal platform.

Today, it concretely allows you to:

- create and maintain **thin PM² projects**;
- manage the `01..05` phases, gates, checklists and artefacts;
- keep a backlog where **1 file = 1 work package**;
- drive projects without AI with PowerShell/bash;
- accompany them with an AI agent;
- work on multiple project roots;
- progressively connect these objects to third-party systems.

You can therefore **use it today as a PM² assistant**, while experimenting with the more general model the project is evolving toward.

---

## Quick start

```text
1. Run the **setup** at the repo root:

   install.win.ps1    Windows
   install.sh         macOS/Linux

   It sets up the cross-cutting config:
   - your environment;
   - OpenCode;
   - your project roots (1..N folders);
   - the optional connections.

   It NEVER reorganizes existing folders. **Re-runnable at any time** (idempotent):
   every value already set is re-proposed, `Enter` = keep.

2. Use the native menu, without AI:

   kizuna.win.ps1     Windows
   kizuna.sh          macOS/Linux

   scan               → list your existing projects
   statut <project>   → phase + gate + progress
   new <name>         → create a THIN project
   add <folder>       → add the assistant to an existing project
   sync               → check bundle + OpenCode harness
   bootstrap          → (re)install or find the bundle
   commence <name>    → open OpenCode in the project

3. Or go through the agent:

   /ap-scan-projets
   /ap-statut-projet
   "start the project <Name>"
   "create a project <Name>"

4. Do you already have projects?

   Start with: scan

   Starting from scratch?

   Create your first project.
```
> **Missing an option? The assistant asks** (wizard — never a refusal): `new` asks the name, then the
> root, then offers another name if the folder exists; `add` offers the folders that can be equipped;
> `commence` / `statut` offer the project list; `remark` asks for the text; an unknown command offers
> the available actions. Non-interactive mode (pipe, agent, CI): no question — `ASSISTANT_NO_WIZARD=1`
> to force it, `ASSISTANT_WIZARD=oui` to force the questions.

> Your projects are already organized, for example in `code/github/…` and `code/gitlab/…`?
>
> **Keep them that way.** The assistant works on multiple roots and does not ask you to move your projects into a centralized vault.

Full walkthrough → [`docs/prise-en-main.md`](docs/prise-en-main.md)
Detailed setup → [`docs/install.md`](docs/install.md)

---

## The « thin project » principle

A project must not carry the tooling needed to manage it.

**The project carries its data.**
**The bundle carries the tooling.**

A project created by the assistant therefore essentially contains:

- `projet.md`;
- the kit folder `_openkizuna/` (state + the `01..05` phases inside it);
- its connection configuration;
- a thin launcher;
- a bootstrap.

Templates, checklists, protocol and agent harness stay in this repo: **the bundle**.

This notably allows syncing or handing a project to a third party without carrying the whole factory around it.

The project stays readable by itself.

> The bootstrap can, **without AI**, re-establish the link between a project and its bundle: point to a known bundle, search for it or install it. The actions are announced and confirmed.

### Versioning

The principle is to introduce no breaking change.

If a breaking change becomes unavoidable, the bundle can keep multiple versions:

`versions/<ref>/`

Each project indicates the version it uses with:

`assistant_ref: <version>`

An old project can therefore keep working and migrate when you decide, not when the tool forces it.

---

## The bundle

```text
kizuna.win.ps1 / kizuna.sh
    ← native engine: scan, statut, new, add, sync, bootstrap, commence

install.win.ps1 / install.sh
    ← setup wizard (re-runnable at any time): cross-cutting config — re-proposes current values, Enter = keep

.openkizuna.version
    ← the bundle version

versions/
    ← pinned versions and backward compatibility

AGENT-projet.md
    ← the AI routing protocol

projet.md
    ← the project sheet template

methode/
    ← the methods: generique/ (inter-method objects) lives in the core; the others are MODULES (1 method = 1 repo of the openkizuna org, declared in modules.json — see “Modules”)

modules.json
    ← the bundle's module list (1 entry = 1 repo: method-* / plugin-* / practice-* of the openkizuna org)

modules/
    ← the fetched-modules cache (local state, gitignored)

tools/
    ← the thin-project skeletons + tools

docs/
    ← getting started and installation + the whole architecture (core / preconfig / modules / projects)

_openkizuna/
    ← this repo managed as its own project
```

> ⚠️ The AI routing note is deliberately named `AGENT-projet.md`, **never `AGENTS.md`**.
>
> In several agent ecosystems, `AGENTS.md` can be auto-loaded and capture a global context. Here, the protocol explicitly loads `AGENT-projet.md`.

---

## Modules (1 module = 1 repo)

> ⭐ **The kit architecture**: the **core** (this repo: the engine, the protocol, `methode/generique/`, `tools/`, the cross-cutting skills) + **1 module = 1 repo** in the GitHub org `openkizuna`:
>
> - **`method-*`**: the methods (17 delivered: `method-pm2`, `method-pfm2`, `method-pmflex`, `method-pgm2`, `method-pmbok8`, `method-scrum`, `method-prince2`, `method-pmp`, `method-safe`, `method-lean`, `method-lean6sigma`, `method-itil4`, `method-gih` (CC BY-SA), `method-doc`, `method-prosci` (licensed slot), `method-p3express` + `method-micro-p3express` (OMIMO, CC BY 4.0 — FR adaptations of the official manuals, 16/12) + **6 stubs** (16/12: `method-togaf`, `method-cobit`, `method-archimate`, `method-bpmn`, `method-uml`, `method-adkar` — repos created, content to come))
> - **`plugin-*`**: the connectors — **first delivery: `plugin-superproductivity`** (the SuperProductivity connector `sp_sync` — core WP-0096 moved into the module); coming: OpenProject (migration of `tools/op_sync/`, WP-0111)
> - **`practice-*`**: the practices (coming — e.g. the notes-in-vrac, once extracted)
>
> Each module repo carries: the method content **at its root** (the `fr/` convention = `methode/<M>/<lang>/`), its **skills** (`skills/`, the `ap-pm2-*` etc.), its **`module.md`** (the descriptor: `nom`, `type`, `version`, `core_min`, `skills`, `licence`) and its **`LICENSE`** (MIT — Gih is CC BY-SA 4.0).
>
> **How it works**: the module list = `modules.json` (root, versioned). At startup (silently) or explicitly (`kizuna modules`), the engine fetches each module into the cache `modules/<repo>/` (gitignored) and **links** it into the bundle: `fr/` → `methode/<NOM>/` + `skills/` → `.opencode/skills/`. The link is **idempotent and non-overwriting** (a module never overwrites the core or another module).
>
> **Backward compatibility**: already-installed kits point at the bundle via their `assistant_ref` (a pinned version in `versions/`) — a module is only consumed by bundles that declare it.

---

## Inception: the project uses itself

This bundle is also a real example of its own model.

The `_openkizuna/` folder contains the state of the repo when it is considered itself as an activity/project:

- `fiche.md` — structuring properties of the repo;
- `backlog/` — **1 file = 1 work package**;
- `logs/` — session journal;
- `report/` — periodic reports;
- `registry/` — registers.

The project therefore fills its own documentation by using it.

**This is not a demo mockup: its own development is a use case.**

---

## The 3 operating levels: resilient degradation

Each level works standalone.

| Level | Requires | Capabilities |
|---|---|---|
| **1 — File** | A file space | Read and directly modify the Markdown objects |
| **2 — Native** | Bundle + PowerShell/bash | Scan, create, check, connect, bootstrap... without AI or Internet |
| **3 — AI** | An agent able to read the folder | Drive the interviews, interpret, listen and propose |

The degradation works like this:

**AI → native → file**

At each step down, you lose conveniences.

**You never lose the business objects.**

And the `bootstrap` then allows climbing back up by re-establishing the connection with the bundle.

> **Your projects in text files, edited even with `nano`, and everything works** — because the worst is a *version* of the kit, not an accident, and the comfort (your interface, your AI, your harness, each one their own) is not copied, it adapts: [from resilient rudimentary to comfort →](docs/du-resilient-rudimentaire-au-confort.md)

---

## In AI mode: agent, command, skill

| Concept | Role | Example |
|---|---|---|
| **agent** | Who dialogues and carries the assistance role | `openkizuna-projet` |
| **command** | Explicitly triggered action, notably toward the native engine | `/ap-scan-projets`, `/ap-statut-projet` |
| **skill** | Specialized procedure loaded when the context requires it | `config-kit` |

**The configuration skill**: every repo of the ecosystem carries a skill that **knows this repo's utilities** (what to wire up, where, how to verify it) — the AI drives them **through deterministic scripts** (user-friendliness + AI-driven adaptation, as few tokens as possible thanks to automation).

The default stack currently uses:

- **OpenCode** as the agent able to read and work on the folder, « the hammer »;
- **Obsidian** as the Markdown consulting and editing environment, « the vault ».

They are **default choices, not conceptual dependencies**.

Any agent able to work on the files can potentially replace OpenCode.

Any environment able to edit Markdown can replace Obsidian.

---

## The 3 feeding modes

Do not confuse with the three operating levels above.

They answer a different question: **how does the information get into the objects?**

| Mode | How it works |
|---|---|
| **A — Direct** | You modify the Markdown directly |
| **B — Interview** | The agent progressively asks the relevant questions and feeds the objects |
| **C — Passive listening** ⭐ | The agent spots potentially relevant information in the exchanges and proposes its integration |

In mode C, the assistant asks for validation when needed. Uncertain information can be stored as `[À confirmer]` with its source rather than prematurely turned into a fact.

---

## PM² governance currently implemented

The current path follows PM²:

**Lancement → RfP → Planification → RfE → Exécution → RfC → Clôture**

with **Follow-up & Control** during the whole cycle.

A gate conditions the next phase: the corresponding exit checklist must be validated before moving on.

This logic belongs to the **PM² layer** of the project.

It must not become a universal constraint imposed on all future activity types.

---

## Connections

The connectors progressively materialize the principle that **business objects exist independently of the tools that consume them**.

### Currently implemented

- **SuperProductivity**: 1 WP = 1 task, with tag `pm2` and `sp_id` in the frontmatter;
- **OpenProject**: artefacts importable as documents, WPs as work packages; MCP read/write planned;
- **GitHub Issues / GitLab Issues**: the Markdown WPs of `_openkizuna/backlog/` can be turned into tickets.

### Planned connections

- **Notion** — publishing the artefacts as pages;
- **MCP (Model Context Protocol)** — direct read/write toward connected systems;
- **Jira / Azure DevOps** — synchronization with enterprise ticketing;
- **Ivanti** — integration of objects from service and activity management;
- **Microsoft Planner / Microsoft To Do** — tasks and actions;
- **Calendar / ICS** — milestones and gates;
- **CSV / Excel** — progress tables and reporting;
- **SharePoint / structured lists** — exposing the object properties;
- **Obsidian Local REST API** — direct queries on an Obsidian space.

The long-term goal is however not to accumulate specific integrations.

It is to establish a **simple enough exchange model that a new tool can become a producer, a consumer or a synchronizer of business objects.**

📬 A connection idea? [Propose it in the dedicated issue](https://github.com/openkizuna/openkizuna/issues/1), specifying the tool, the use case, the desired direction (import, export or bidirectional) and, if available, its API/SDK.

---

## Forks

- **This repo is the public original**: generic contribution, no company data.
- **Private votre organisation fork, GitLab**: adaptation to the PM² de votre organisation v3.0.1 Word templates, the French translations and the internal roles/processes.

This separation is deliberate: the specifics of an organization must not become constraints of the generic model.

---

## Contributing

Contributions are welcome, notably around:

- new business object types;
- new methods and practices;
- connectors;
- Markdown ⇄ structured format transformations;
- native automations;
- procedures/skills for the agents;
- improving the existing PM² layer.

For PM², keep the templates **generic** and do not introduce company-specific data in the public repo.

The current main language of the templates is **French**. English variants are welcome.

---

## Vision, values, right to make mistakes

The content lives in the docs — the README points to it:

- 🧭 **Vision, values, principles, non-goals and the right to make mistakes** → [`docs/philosophie-valeurs.md`](docs/philosophie-valeurs.md)
- 🤝 **Contributing** → the [Contributing](#contributing) section above + [`docs/philosophie-valeurs.md`](docs/philosophie-valeurs.md) §4

## License

**MIT** (see [LICENSE](./LICENSE)).

## Origin & forks

- **Origin**: this repository is the **original** of this work — the name **openkizuna** (repo: `openkizuna`, rename pending) is attached to it.
- **Forks & names**: a fork or a derivative must **cite its origin** (this repository + the author) and use a **distinct, non-misleading name** — it must not present itself as the original, nor as an official extension.
- **votre organisation fork** (`openkizuna-organisation`, private, GitLab): votre organisation pre-configuration of the kit; **one-way flow** — its changes never flow back to this repository.
- Referenced **PM² contributions** (official guides) stay under their original license (CC BY) — separate files, credited.

---

### In one sentence

**Business objects in Markdown that you own, methods to govern them, connectors to exchange them, and AI when it genuinely adds something.**
