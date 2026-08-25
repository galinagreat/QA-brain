# REPO_MAP.md

## Purpose

This file explains how the repository is structured and how information should move through it.

It is not a project brief and it is not a QA specification.
It is a guide to **where things live, how they connect, and how to work inside the system**.

---

## Overview

This repository is organized into two layers:

- **Core** → stable project knowledge and governance
- **Execution** → inputs, exploration, agent definitions, and delivery outputs

The goal is to keep:

- stable knowledge clear and reusable
- working files separate from governing files
- outputs traceable from input to delivery

---

## Repository Map

```text
/
  README.md         → repository overview
  CLAUDE.md         → agent operating rules
  REPO_MAP.md       → structure and file flow guide
  AGENTS.md         → universal agent boot file

/core
  0.QA-METAMODEL.md   → the description model: shared section skeleton, status convention, entry anatomy (the gate)
  1.QA-CONTEXT.md     → problem space + engagement card: stakeholders, goals, scope & constraints, essential requirements (FR-/NFR-/CON-NNN)
  2.QA-BASELINE.md    → as-is domain on the shared skeleton: current processes, current systems, current roles, observed pain points
  3.QA-TARGET.md      → to-be domain: approved process patterns, policy constraints, quality targets, role conventions
  /transitions        → one living file per delivery phase (Pn) moving baseline toward target
  /qa-processes       → the QA processes: operating model (ways of working), ownership map (QA × org), interim work registers
    action-register.md          → open QA-lead-owned actions that improve the brain (AI-NN; live list, no DONE archive)
    open-question-register.md   → live registry of open questions (OQ#n; concluded rows deleted)
  AGENT-RULES.md         → execution rules, dependencies, and agent registry
  GLOSSARY.md       → canonical terminology: terms, variants, definitions, status
  /decisions        → Test Decision Records (TDRs) and decision index
  /artifacts        → structured working outputs created by agents + living registers
    INDEX.md               → lightweight map of structured artifacts
    raid-log.md            → living RAID register (R-NN / A-NN / I-NN / D-NN)
    rtm.md                 → living Requirements Traceability Matrix (RTM-NNN)
    stakeholder-register.md → living stakeholder register (SH-NN)

/.claude/agents     → the nine QA agents (discovery-synthesis, requirements-spec, process-model, traceability, risk-assumption, decision-record, fitness-review, handoff, librarian)
/.claude/commands   → workflow entrypoints as Claude Code commands (user-invoked chains)
/guides             → human-facing playbooks, onboarding, and workflows
/input              → raw project inputs
  INDEX.md          → lightweight map of raw inputs
/lab                → experiments, drafts, and exploration
/factory            → approved delivery-ready outputs
  /templates        → TSD, TPD, and release-readiness report skeletons the release-readiness-agent copies from
  /release-reports  → approved TSDs, TPDs, and release-readiness reports
```

---

## Core Layer

The `core/` folder is the stable knowledge layer of the repository.

Use it for:

- project context
- target process and capability constraints
- workflow governance
- test decisions
- structured project memory

This is the most important part of the system.

### `core/1.QA-CONTEXT.md`

`1.QA-CONTEXT.md` is the problem space plus the engagement card (project identity, phase): the problem statement, goals and success metrics, scope & constraints, the stakeholder table, and the essential-requirements registry (`FR-`/`NFR-`/`CON-NNN` — defined only there; solution files cite by ID). All substantial work must align with both.

### `core/0.QA-METAMODEL.md`

The description model — the constitution of the QA description: one domain-of-interest across problem / solution / process spaces, the shared section skeleton for BASELINE and TARGET, entry anatomy, status convention, source and naming rules. Structure changes (sections, viewpoints, ID schemes) land here first — this file is the gate.

### `core/3.QA-TARGET.md`

Defines (on the shared skeleton):

- the target test plan and approved patterns
- the supporting systems and tools
- quality-attribute adoptions per requirement ID
- process interface and naming conventions
- binding policy and regulatory constraints

No structured QA output should contradict this file.

### `core/2.QA-BASELINE.md` and `core/transitions/`

Three files describe the domain across time: `2.QA-BASELINE.md` (what it **is** — evidence-backed as-is), `3.QA-TARGET.md` (what it must **become** — the target rules), and one `transitions/` file per delivery phase (how **this phase** moves baseline toward target; named `Pn-[goal].md`, living while active). BASELINE and TARGET share one section skeleton (`core/0.QA-METAMODEL.md`): same §N = same concern, the tense decides the file — which makes gap analysis a §-to-§ comparison and transition deltas mechanical.

### `core/AGENT-RULES.md`

Defines:

- how work is executed
- what dependencies apply
- how outputs are validated
- which agents exist and when to use them

### `core/GLOSSARY.md`

Defines:

- canonical business terms and their meaning
- variants/aliases seen in inputs
- term status (`confirmed` / `tentative` / `ambiguous` / `deprecated`)

### The living registers

Three living registers, one per concern type:

- **`core/artifacts/raid-log.md`** — Risks (`R-NN`), Assumptions (`A-NN`), Issues (`I-NN`), Dependencies (`D-NN`); the living RAID register.
- **`core/artifacts/rtm.md`** — Requirements Traceability Matrix (`RTM-NNN`); links each requirement to its business objective, process step, and acceptance criterion.
- **`core/artifacts/stakeholder-register.md`** — Stakeholder register (`SH-NN`); RACI and engagement details.
- **`core/qa-processes/action-register.md`** — live list of **QA-lead-owned actions whose completion improves the brain** (an open question to resolve, a QA-TARGET section to fill, a TDR to approve). Not a delivery backlog. Open actions only.
- **`core/qa-processes/open-question-register.md`** — the live registry of what is not yet known (`OQ#n`); a concluded question's row is removed, its answer lands in its home.

### `core/decisions/`

Stores Test Decision Records (TDRs).

Use this folder when:

- process direction changes
- scope trade-offs are made
- requirement priorities are committed
- assumptions are challenged
- business rules or process logic change materially

TDR files are the memory of important QA decisions.

### `core/artifacts/`

Stores structured outputs created by agents.

Examples:

- discovery synthesis logs
- test case specification logs
- test plan logs and living test plan files
- fitness review logs
- handoff logs
- use case files

`core/artifacts/INDEX.md` is a compact retrieval map for major artifacts. It helps agents reuse project memory without scanning the whole folder.

---

## Execution Layer

### `.claude/agents/`

Contains the individual agent definitions. Each agent runs in its own context window; its frontmatter `description` is the delegation trigger.

The nine QA agents:

- `discovery-synthesis-agent`, `test-case-agent`, `decision-record-agent` — discovery synthesis, specification, decision records
- `test-plan-agent`, `traceability-agent`, `quality-risk-agent`, `fitness-review-agent` — the analysis layer
- `release-readiness-agent` — TSD/TPD/release-readiness report documentation
- `librarian-agent` — building, updating, and auditing `input/INDEX.md` and `core/artifacts/INDEX.md`

### `input/`

Stores raw source material.

Examples:

- interview transcripts and workshop notes
- existing process documentation and SOPs
- stakeholder briefs and internal direction documents
- regulatory and policy reference material
- performance data and metrics

These are not structured outputs yet.

`input/INDEX.md` is a committed map of raw inputs.

**Input subfolders:**

| Folder | Content |
|--------|---------|
| `input/interviews/` | Interview transcripts, workshop notes, facilitation outputs |
| `input/interviews/calls/` | Call notes and transcripts |
| `input/process-docs/` | Existing SOPs, process maps, org charts, system documentation |
| `input/stakeholder/` | Stakeholder briefs, internal direction documents |
| `input/reference/` | External standards, regulations, ISTQB references, policy documents |
| `input/research/` | Research and benchmarking material |
| `input/analytics/` | Metrics, KPI data, performance evidence |
| `input/transitions/` | Phase-bounded evidence (one subfolder per transition) |

### `lab/`

Stores exploration and temporary work.

Examples:

- rough process sketches
- early stakeholder diagrams
- prompt experiments
- temporary working notes

### `guides/`

Contains human-facing documentation for using the repository.

### `.claude/commands/`

Contains workflow entrypoints as Claude Code commands.

Key commands:

- `/new-qa-project` — create a new engagement repository by cloning this template
- `/run-qa-chain` — run the full QA chain from raw input to validated output
- `/drift-check` — confirm context, target, and decisions are consistent before work
- `/fitness-review` — run an independent fitness review
- `/record-decision` — record a TDR
- `/prepare-handoff` — assemble delivery-facing output
- `/new-qa-transition` — open a new delivery phase
- `/close-qa-transition` — close the active phase and promote delivered facts

### `factory/`

Stores approved delivery-ready outputs.

Examples:

- Test Strategy Documents (TSDs)
- Test Plan Documents (TPDs)
- Release-readiness reports

Only approved outputs should go in `release-reports/`. The factory approval gate is defined in `core/AGENT-RULES.md` → Delivery Location Rules.

`factory/templates/` is the exception: empty TSD/TPD/release-readiness report skeletons the `release-readiness-agent` copies from. They carry no project content and are never delivered, so the approval gate does not apply to them. Their sections mirror the `release-readiness-agent` assembly steps — change the agent first, then the template.

---

## Information Flow

The intended system flow is:

1. Raw information enters through `input/`
2. Exploration and rough thinking may happen in `lab/`
3. Agents convert validated inputs into structured outputs in `core/artifacts/`
4. Important decisions are recorded in `core/decisions/`
5. Approved delivery outputs are moved to `factory/`

The default end-to-end path is:

1. Evidence and understanding: `discovery-synthesis-agent`
2. Specification and analysis: `test-case-agent`, `test-plan-agent`
3. Traceability: `traceability-agent`
4. Validation: `fitness-review-agent`
5. Decision and delivery: `decision-record-agent` → `release-readiness-agent`
6. Cross-cutting support as needed: `quality-risk-agent`, `librarian-agent`

---

## Placement Rules

Ask this before saving a file:

**What kind of thing is this?**

- Stable project knowledge → save in `core/`
- Structured working output → save in `core/artifacts/`
- Decision record → save in `core/decisions/`
- Raw source material → save in `input/`
- Experiment or temporary draft → save in `lab/`
- A fact about the domain → the layer the time test picks: as-is → `core/2.QA-BASELINE.md`, must-become rule → `core/3.QA-TARGET.md`, phase-scoped → `core/transitions/` (subject + time tests: `core/0.QA-METAMODEL.md` → Content boundary rule; shared skeleton: `core/0.QA-METAMODEL.md`)
- A stakeholder need, goal, or requirement statement (`FR-`/`NFR-`/`CON-NNN`) → `core/1.QA-CONTEXT.md` — defined only there; solution files cite the ID
- A fact about the work on the analysis (access, capacity, review progress, cadence, reporting, ownership map) → save in `core/qa-processes/` — never in an analysis layer
- Approved delivery output → save in `factory/release-reports/` or ``
- An empty skeleton a delivery output is assembled from → save in `factory/templates/` (no project content, no approval gate, never delivered)
- Human guide or playbook → save in `guides/`
- Workflow entrypoint → save in `.claude/commands/`

---

## Working Principle

Use the repository in this order:

1. Start with `core/1.QA-CONTEXT.md`
2. Validate against `core/3.QA-TARGET.md` (structure rules: `core/0.QA-METAMODEL.md`)
3. Follow the rules in `core/AGENT-RULES.md`
4. Save structured outputs in `core/artifacts/`
5. Record decisions in `core/decisions/`
6. Move approved outputs to `factory/`

This structure matters because the system only works when context, execution, decisions, and delivery stay connected.

---

## Repository Topology

This brain exists in two forms. Both share the same tree; they differ only in what fills it and where `git` points.

- **The template brain** — `C:/Users/DELL/QA_work/QA_adopted`. Deliberately **content-free**: every register, index, and core file holds headers, legends, and `> TODO` placeholders, never engagement facts. The structure is the asset, which is why a clone needs no reset pass.
- **A project brain** — one clone per engagement at `C:/Users/DELL/QA_work/<project>`, created by `/new-qa-project`. Holds exactly one client's material.

Tell them apart with `git remote -v`:

| What you see | Where you are |
|---|---|
| `origin` → `C:/Users/DELL/QA_work/QA_adopted` | a **project** brain |
| no `origin`; `github` → `https://github.com/sergenk-gml/qa-brain.git` | the **template** |

### Direction of flow

Machinery flows **out** of the template; content never flows back.

- Machinery improvements — agent definitions, rules, metamodel, scripts, commands — are committed in the template and reach live engagements by `git pull` in each project repo. This is the intended and only distribution path.
- **Never commit engagement facts to the template.** Contaminate it once and every future clone leaks one client's material into another's repo.
- **Never push a project repo to `origin`.** Its `origin` *is* the template, so a push drives client content into the distribution channel.

### Publishing the template

The template carries a second remote, `github`, pointing at the private mirror `https://github.com/sergenk-gml/qa-brain.git` (added 2026-08-20, backup and sharing of the machinery). It is deliberately **not** named `origin`, so no push or pull targets it implicitly: publishing is always explicit (`git push github <branch>`) and happens only on the QA lead's instruction. Confirm the template is still content-free before pushing.

Project brains have no GitHub remote and are not published.

---

## Sibling Repository

This QA brain can be part of a multi-brain programme: a sibling brain — for example an architecture brain or UX brain — may exist for the same programme.

- An architecture brain owns system components, integration contracts, and NFR targets.
- A UX brain owns user journeys and design-system knowledge.
- This brain owns business context, process analysis, requirements, and delivery.

Sibling-brain artifacts may be used as **inputs** here, but they are not authoritative for test decisions. The source of truth for QA work remains `core/` and `.claude/agents/` in this repository.
