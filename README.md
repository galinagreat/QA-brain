# QA Brain — Claude Code Operating Model for Quality Assurance

A structured AI-assisted QA workspace adapting the architecture brain pattern (metamodel + named agents + living registers + decision records) to quality assurance work.

---

## What this repository is

A **QA brain** — a repository that organises all the knowledge, evidence, decisions, and deliverables of a quality assurance engagement so that AI agents can assist the QA lead accurately and without invention.

The brain has three core capabilities:

1. **Structured discovery** — turn raw interviews, workshops, and source documents into traceable findings and stakeholder registers.
2. **Requirements & process design** — specify requirements with acceptance criteria; model AS-IS and TO-BE processes; maintain a Requirements Traceability Matrix.
3. **Governed delivery** — validate work against context and target before packaging TSDs, TPDs, and release-readiness reports for delivery teams.

All AI outputs are drafts until the QA lead explicitly approves them.

---

## Repository structure at a glance

```
/
  README.md         → this file
  CLAUDE.md         → agent operating rules (Claude Code host)
  AGENTS.md         → universal agent boot file (other hosts)
  REPO_MAP.md       → structure and file flow guide

/core
  0.QA-METAMODEL.md   → description model: shared section skeleton, status convention, entry anatomy (the gate)
  1.QA-CONTEXT.md     → problem space + engagement card: stakeholders, goals, scope & constraints, requirements
  2.QA-BASELINE.md    → as-is: current process/data (what it IS)
  3.QA-TARGET.md      → to-be: future process/data (what it must BECOME)
  /transitions        → one file per delivery phase (Pn) moving baseline toward target
  /qa-processes       → the work ON the analysis: test-analysis cadence, sign-off ownership, open actions
  AGENT-RULES.md      → execution rules, dependencies, and agent registry
  GLOSSARY.md         → canonical business terms, variants, definitions
  /decisions          → Test Decision Records (TDRs)
  /artifacts          → structured agent outputs: RTM, RAID log, process models, use cases, stakeholder register

/guides             → human-facing playbooks and onboarding
/input              → raw inputs: interview transcripts, existing docs, policy references, data samples
/lab                → early thinking, draft process sketches
/factory            → approved, delivery-ready outputs (TSD, TPD, release-readiness report)

/.claude
  /agents           → the nine QA agents
  /commands         → workflow entrypoints (/run-qa-chain, /record-decision, etc.)
  /scripts          → mechanical checks (index inventory, TDR immutability)
```

---

## Nine agents

| Agent | Role |
|-------|------|
| `discovery-synthesis-agent` | Turns interview notes, workshop transcripts, source docs into structured findings + stakeholder register proposals |
| `test-case-agent` | Produces FR/NFR/CON requirements, use cases, and acceptance criteria |
| `test-plan-agent` | Builds AS-IS / TO-BE process & data models and gap analysis |
| `traceability-agent` | Maintains the Requirements Traceability Matrix (requirement → process step → criterion) |
| `quality-risk-agent` | Maintains the living RAID log (Risks, Assumptions, Issues, Dependencies) |
| `fitness-review-agent` | ISTQB-conformance check, traceability completeness, section-skeleton parity — the governance gate |
| `decision-record-agent` | Records scope, priority, and process trade-offs as Test Decision Records (TDRs) |
| `release-readiness-agent` | Produces TSD/TPD-style documentation and release-ready epics/stories |
| `librarian-agent` | Index maintenance over `input/` and `core/artifacts/` |

---

## Default workflow

```
discovery-synthesis-agent
  → test-case-agent / test-plan-agent (parallel when scope is independent)
  → traceability-agent
  → fitness-review-agent  ← governance gate
  → decision-record-agent (when a TDR is needed)
  → release-readiness-agent

quality-risk-agent  ← cross-cutting, runs whenever RAID items surface
librarian-agent        ← utility, runs before reads and after writes to input/ or artifacts/
```

---

## Getting started

One engagement, one brain: this repository is the **content-free template**, and each engagement is a clone of it created with `/new-qa-project`. Machinery flows out of the template to the clones by `git pull`; client content never flows back. Full topology, remotes included: `REPO_MAP.md` → Repository Topology.

1. Start from this skeleton (`> TODO:` placeholders in every `core/` file).
2. Boot via `CLAUDE.md` (Claude Code) or `AGENTS.md` (other hosts).
3. Fill `core/1.QA-CONTEXT.md` first — the engagement card.
4. Drop raw material into `input/`, run `librarian-agent` to index it.
5. Run the chain via `/run-qa-chain` or invoke agents individually per `core/AGENT-RULES.md`.

---

## Key principles

- **No silent invention** — agents draft from evidence and defined context only; the QA lead owns sign-off, scope calls, and stakeholder trade-offs.
- **One home per fact** — time boundary test (as-is / to-be / this phase) and subject test (domain fact vs work-on-the-analysis) decide where everything lands.
- **Nothing skips the flow** — raw input → synthesis → requirements + test plan → traceability → fitness review → decisions → handoff → factory.
- **All outputs are drafts** until the QA lead explicitly approves them.
