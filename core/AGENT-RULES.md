# AGENT-RULES.md — Agent Governance and Registry

## Purpose

`AGENT-RULES.md` defines:

- global execution guardrails
- agent dependencies
- output standards
- the canonical agent registry

This file governs how the QA agents work. (The filename is kept for pointer stability — rules across the repo cite `AGENT-RULES.md §N`.)

The `.claude/agents/` folder contains the individual agent definitions. Each agent runs in its own context window; the main loop delegates to it via the Agent tool or a `.claude/commands/` entrypoint. An agent's frontmatter `description` is the delegation trigger — when to use an agent is defined there and in the registry's Purpose column, nowhere else.

**Orchestration.** Agents do not spawn other agents. A "Routes to" hand-off and the `librarian-agent` indexing step are fulfilled by the **main loop** when the agent returns: it routes the follow-up to the next agent, runs the `librarian-agent` after any artifact save, and carries every proposal (register rows, TDR drafts, term promotions) to the QA lead. Applying reviewed landings to the description layers and keeping the populating work-stream current are main-loop steps as well, gated by §9. An agent's report states what it hands off; it does not perform the hand-off.

The report itself is lean: hand-offs, proposals, verification results (what was checked and how), and deltas — never a paste of the artifact it wrote. Keep it under ~250 words unless the main loop asked for more.

---

## Global Guardrails

### Non-negotiables

- No invention of missing facts, goals, constraints, processes, or components
- No silent contradiction of approved decisions
- No skipping required dependencies
- No delivery without human approval
- No silent terminology choices — use canonical names from `core/GLOSSARY.md`; flag ambiguities, do not pick a spelling

### Human approval rule

All AI outputs are drafts until approved by the QA lead.

No output may be:

- sent to a client
- treated as final delivery
- handed to delivery teams as approved work

without explicit human approval.

---

## Execution Rules

### 1. Required input validation

Before running an agent, confirm:

- `core/1.QA-CONTEXT.md` contains the minimum required context: project name and current phase (→ Engagement), the problem statement, the primary goal, and core constraints (→ Scope & constraints)
- `core/3.QA-TARGET.md` is present for domain-dependent work (note sections may still be `TBD`)
- `core/2.QA-BASELINE.md` and the active `core/transitions/` file are consulted when the work depends on the current state or a delivery phase
- required upstream artifacts exist
- the request is clear enough to execute
- relevant raw inputs in `input/` have been checked when the task depends on process docs, regulations, interview transcripts, or stakeholder direction

If a critical dependency is missing, execution must stop.

### 2. Dependency rule

Agents must follow their prerequisite chain.

An agent must not execute if:

- required upstream outputs are missing
- required decisions are unresolved
- the request depends on undefined process steps or constraints

### 3. Freshness rule

Agents must use the latest valid project state.

Inputs must not be:

- outdated
- superseded
- contradicted by approved TDRs

When relevant project inputs exist in the repository, agents should prefer them over generic prior knowledge.

Default input lookup order:

1. `input/reference/` for external standards, regulations, and policy documents
2. `input/process-docs/` for hard-fact documents on existing processes — SOPs, org charts, process maps, system documentation
3. `input/stakeholder/` for human accounts — briefs, internal direction documents
4. `input/interviews/` and `input/interviews/calls/` for interview transcripts, workshop notes, and session summaries
5. `input/transitions/<Pn>/` for evidence bounded to one delivery phase — its requirements and calls; a closed transition's folder freezes as its evidence archive
6. `input/research/` for evidence-grade analysis received from outside — own exploration homes in `lab/researches/`, never here
7. `input/analytics/` for metrics, KPI, and performance evidence

Form decides between `process-docs/` and `stakeholder/`: a document that *is* the fact homes in `process-docs/`; an account of what people said homes in `stakeholder/` or `interviews/`. The order expresses default weight — when the question itself is phase-scoped, start at `input/transitions/<Pn>/`.

### 4. Explicit iteration rule

Iteration is allowed, but changes must be explicit.

If later work invalidates earlier outputs:

- update the relevant artifact
- log the change appropriately
- create a TDR if the change is directional or structural

### 5. Conflict ownership rule

Agents may detect conflicts, but they must not silently resolve conflicts outside their scope.

When a conflict affects approved artifacts, constraints, decisions, requirements, or process feasibility, route it to the `decision-record-agent` unless it is an obvious correction to a single upstream artifact.

The detecting agent must record:

- what conflicts
- which artifacts or decisions are affected
- whether work can proceed with caveats
- which downstream outputs must be updated after resolution

### 6. Terminology consistency rule

`core/GLOSSARY.md` is the source of truth for naming. Every agent must consult it and use canonical terms in every output, map variants to their canonical term, and **flag, never guess**: when a term is undefined or two names appear for one thing, raise an ambiguity flag for the QA lead (record it in the artifact and add an `ambiguous` row) rather than silently choosing a spelling.

Capture points, promotion triggers, and the variants convention live in `core/GLOSSARY.md` → How this file is maintained. Promotion to `confirmed` stays the QA lead's call (or a TDR when the term encodes a real process/system choice).

### 7. Action register rule

`core/qa-processes/action-register.md` is a **do-not-forget list of QA-lead-owned action items** — a live list of OPEN actions only, not a delivery backlog or PM tool.

**The QA lead owns every row. The agent never adds, removes, or drops a row on its own — it proposes each change and writes only what the QA lead has explicitly approved, one change at a time.**

- New items come from call/discovery material (proposed by the `discovery-synthesis-agent`, after the register's triage gate) or from the QA lead directly. Other agents surface candidates in their own output; they do not write to the register.
- **Stale checkpoints and triggers.** A passed checkpoint — or a passed dated trigger/depends-on — is flagged to the QA lead with a proposed new date (or a removal/drop proposal), never silently advanced. The check fires at every `fitness-review-agent` run (brain-hygiene step) and every drift-check.

Triage gates, required fields, lifecycle (resolve/drop), and the cross-linking convention live in `core/qa-processes/action-register.md`.

### 8. Pending-approval QA-TARGET reconciliation rule

Reconcile `core/3.QA-TARGET.md` against a **proposed** (not-yet-approved) TDR as soon as the decision is captured, so the spec reflects the intended state without breaching "approval = ownership" — a `[Tentative]` entry is not presented as final.

**Never block a QA-TARGET entry solely because its backing TDR is not yet approved.** Write the evidence at lower confidence instead. Per reconciled entry:

- **Write it at `[Tentative]`** with an inline citation to the TDR and its state — e.g. `(TDR-002, proposed)`. A proposed TDR, or recorded QA lead direction with a TDR still pending, is enough to write the entry. Only a point with no backing at all stays `[TBD]` — surface it and recommend the `decision-record-agent`.
- **Do not invent what the TDR leaves open.** Sub-questions it does not resolve stay `[TBD]`; never filled to complete a section.
- **Do not touch the TDR.** No edits to TDR files; no status flip in `core/decisions/INDEX.md`.

**Promotion (on TDR approval):** flip the cited entries `[Tentative]` → `[Confirmed]`.

### 9. Layer write and lifecycle rule

The description layers are approval-owned to different degrees. Per layer:

- `core/0.QA-METAMODEL.md` — the structure gate. Skeleton or convention changes land here first, only as a QA-lead-approved machinery change.
- `core/1.QA-CONTEXT.md` — requirement rows (`FR-`/`NFR-`/`CON-NNN`) may be added with provenance; changes to the problem, goals, or scope are QA-lead-approved and recorded through a TDR — never landed silently.
- `core/2.QA-BASELINE.md` — evidence-backed observed facts only, at the confidence the evidence supports; never changed because a target was decided. Promoting a delivered phase's outcomes into the baseline follows the transition lifecycle below, and lands only what the as-built check evidences (`core/transitions/README.md` → As-built check): a delta's intent is never promoted in place of what was actually built.
- `core/3.QA-TARGET.md` — per §8 (status-tagged, TDR-cited reconciliation).
- `core/transitions/` — a transition file is created only on the QA lead's explicit instruction, never inferred from scope talk. One transition is open at a time: the next is created only after the previous closes with its carry-over recorded (`core/transitions/README.md`). Agents propose deltas and status changes; the `active` → `delivered`/`abandoned` flip is the QA lead's explicit call, and the outcome-fact promotion into `core/2.QA-BASELINE.md` is executed only on that approval.
- `core/qa-processes/` — process facts (subject test). After a run's landings are reviewed, the main loop updates the populating stream's status in `core/qa-processes/work-status.md` when it actually changed — status and blockers only; the record of what landed is the layer file's git history.

**Landings are proposals.** A `lands_in` assignment in a synthesis or analysis artifact is a routing proposal; the main loop applies it to a layer only after the QA lead has reviewed the producing artifact (the chain's review pause). No layer entry is written from an unreviewed run.

---

## Output Standards

### Structured output requirements

All agent outputs saved to `core/artifacts/` must include:

- Title
- Date in `YYYY-MM-DD`
- Source
- Summary
- Main structured content
- Confidence level

### Lean output standard

The artifacts are required — their weight is not. Every generated file follows:

1. **One format.** Each fact is written once. An agent's Output schema is the **skeleton of the file** (its headings, tables, fields) — never an appended yaml restatement of the prose above it.
2. **Executive block first.** Every run log opens with ≤10 lines: purpose and verdict, key counts, what the QA lead must know, hand-offs. The default reader stops there.
3. **Deltas, not restatement.** Reference upstream facts by ID (`Tn`, `Cn`, `Fn`, `R-NN`, `A-NN`, `RTM-NNN`, `OQ#8`, `AI-014`); re-state a fact only to correct it. Producers make this possible: every theme, conflict, finding, and scenario carries a stable ID. Cite evidence as `path:line` or ID pointers; quote source text only when the exact wording is itself the finding.
4. **Conditional sections.** A section whose content would be "None" is omitted. Trailing lists (excluded inputs, coverage gaps, next hand-offs) are one line per item, no narrative.
5. **Budgets** — exceed only with the reason stated in the executive block:

| Artifact | Budget |
|----------|--------|
| synthesis | ≤ 120 lines |
| fitness-review | ≤ 80 lines |
| process-model | ≤ 90 lines |
| raid narrative log | ≤ 40 lines (rows live in the register) |
| handoff | ≤ 150 lines |
| INDEX `Summary` cell | ≤ 25 words (`Keywords` carry retrieval) |

### Change history

Change history lives in git. Files keep no version-history tables, change-log sections, or audit rows — and no meta-commentary about an edit inside the artifact itself. A machinery decision's record is its commit — the project TDR registry records test decisions, not brain-tooling ones.

### Quality bar

Structured output is required, but structure is not the goal.

All agents should optimise for:

- usefulness before completeness
- prioritised insight before exhaustive field-filling
- clear judgment before generic neutrality
- depth scaled to the work — early, low-confidence, or time-boxed work stays shallow; depth is earned by input quality and complexity, never spent on ceremony

### Naming conventions

`core/artifacts/` is split by lifespan: **living artifacts** (stakeholder-register, RAID log, RTM, and living process models — the canonical definition of the domain state, kept current) at the root, and **run logs** (dated, point-in-time records of one session or review) under `logs/`. Save each artifact to the location its type dictates.

Living artifacts (root) — no date in the filename; updated in place, carrying `status` + `confidence` in frontmatter:

- `stakeholder-register.md`
- `raid-log.md` (global `R-NN` / `A-NN` / `I-NN` / `D-NN` sequences; updated in place)
- `rtm.md` (global `RTM-NNN` sequence; updated in place)
- `process-model-[capability].md`
- `use-case-[name].md`

Run logs (`logs/`) — named `[session-date]-[run-slug]-[type]` so every artifact of one chain-run groups together. The run's `[session-date]-[run-slug]` is established with the first artifact (synthesis) and **reused unchanged** by every downstream artifact:

- `logs/[session-date]-[run-slug]-synthesis.md`
- `logs/[session-date]-[run-slug]-requirements-spec.md`
- `logs/[session-date]-[run-slug]-process-model.md`
- `logs/[session-date]-[run-slug]-fitness-review.md`
- `logs/[session-date]-[run-slug]-handoff.md`
- `logs/[session-date]-[run-slug]-raid.md` (when narrative analysis is needed beyond RAID log rows)
- `logs/[session-date]-[run-slug]-traceability.md` (when coverage narrative is needed beyond RTM rows)
- `logs/input-inventory-[YYYY-MM-DD].md` (exception — a folder snapshot, not tied to a run)

Decisions:

- `TDR-[NNN]-[slug].md`

---

## Delivery Location Rules

Placement rules for every output type live in `REPO_MAP.md` → Placement Rules. The rules below govern the two location decisions agents actually make: when something is *approved delivery* and when something is *not analysis*.

### Factory approval gate

Nothing lands in `factory/` without explicit QA lead sign-off (Human approval rule). The gate, per artifact:

1. The underlying living artifact's `status` flips `draft` → `approved` on the QA lead's word.
2. A fitness review covering the artifact exists — or the missing review is recorded as a gap on the handoff itself.
3. The `release-readiness-agent` produces the delivery-ready packaging and moves it to `factory/`; the working original stays in `core/artifacts/`.
4. The deliverable passes the completeness checks below.

#### Deliverable completeness checks

The fitness review audits the **brain**; these check the **deliverable**. Every check is a yes/no against something the brain already requires — packaging introduces no new standard — and nothing is scored: a check either holds, or it is a named gap carrying the ID it concerns.

**Every type**

- Status reads `draft` or `approved`; nothing reads `approved` without the QA lead's word.
- Every requirement, stakeholder, RAID, and decision reference resolves to a real ID in its register. A reference that resolves nowhere is invention that survived packaging.
- Acceptance criteria reproduced verbatim from the requirements-spec artifact.
- Open items listed, not filled.

**TSD** — every `FR-`/`NFR-`/`CON-NNN` cited is defined in `core/1.QA-CONTEXT.md`; every requirement carries an acceptance criterion; stakeholders cite `SH-NN`; goals cite `Gn`/`DR-n`, and a metric with no agreed value reads "target TBD" rather than a supplied figure; assumptions and risks cite `A-NN`/`R-NN`; `§3.N` slots no requirement covers are listed as test analysis gaps.

**TPD** — process flows cite approved `process-model-*` (`PM-NN`); data entities use canonical `core/GLOSSARY.md` names; interface conventions cite `core/3.QA-TARGET.md` §4.N; policy constraints cite §5 with their `input/reference/` source; quality attributes key to `§3.N` carrying both adoption and design response; RTM summary present, with `.claude/scripts/check-rtm-coverage.sh` passing and no `orphaned` row (rtm.md → Gate rule).

**Release-readiness report** — every `FR-`/`NFR-`/`CON-NNN` in scope has at least one covering test case row and a last-run verdict; every open defect names severity, owner, and status; every accepted quality risk cites `R-NN` and the QA lead's rationale; the verdict is one of `go` / `go_with_caveats` / `no_go`, and when it is not `go`, blockers are named.

**Cross-artifact** (when more than one type ships for one scope) — TSD, TPD, and release-readiness report cover the same requirement set; a requirement present in one and absent from another is a gap, not an editorial choice; TDR references agree across the set.

Verdict: `ready` · `ready_with_gaps` (each gap named, and accepted by the QA lead) · `not_ready`. A `not_ready` deliverable does not move to `factory/`.

### Content boundary rule

Where facts land is description-model jurisdiction: the rule — core vs lab, the subject test, process vs deliverable, the time boundary test — lives at `core/0.QA-METAMODEL.md` → Content boundary rule.

### Evidence Usage Rule

If an agent produces analysis, synthesis, prioritisation, or recommendations, it should cite or reference the most relevant repository inputs it used.

Do not act as though `input/` is optional when raw project materials are present.

---

## Canonical Agent Registry

| Agent | Purpose | Requires | Produces |
|-------|---------|----------|----------|
| discovery-synthesis-agent | Transform raw inputs — interview transcripts, workshop notes, existing SOPs, stakeholder briefs — into structured finding themes and stakeholder register proposals | Raw input, relevant context | `logs/*-synthesis` artifact; stakeholder register proposals |
| test-case-agent | Produce formal FR/NFR/CON requirements, use cases, and acceptance criteria | QA-CONTEXT, synthesis findings | `logs/*-requirements-spec` artifact; proposed registry rows; `use-case-*` artifacts |
| test-plan-agent | Build/update AS-IS and TO-BE process models (swimlane-style) and gap analysis | QA-CONTEXT, QA-TARGET, synthesis findings | `logs/*-process-model` artifact; living `process-model-*` artifacts |
| traceability-agent | Maintain RTM: requirement → business objective → process step → acceptance criterion | Requirements-spec and process-model artifacts | `rtm.md` update (living); optional `logs/*-traceability` narrative |
| quality-risk-agent | Surface and track RAID items (Risks, Assumptions, Issues, Dependencies) with severity, owner, and mitigation | Relevant context | `raid-log.md` update (living); optional `logs/*-raid` narrative |
| fitness-review-agent | Validate QA artifacts against QA-CONTEXT, QA-TARGET, and TDRs; ISTQB-conformance check; the governance gate before handoff | Target artifacts and current core files | `logs/*-fitness-review` artifact |
| decision-record-agent | Record scope, priority, process, and system decisions as TDRs; owns formal conflict resolution | Relevant context and evidence | New TDR in `core/decisions/` and index update |
| release-readiness-agent | Package approved QA work into TSD/TPD/release-readiness report output for delivery teams | Approved requirements, process models, TDRs, RTM | `logs/*-handoff` artifact; `factory/` output |
| librarian-agent | Build, update, or audit `input/INDEX.md` and `core/artifacts/INDEX.md` | Target directory | Updated `INDEX.md` in the target directory |

---

## Agent Dependency Chain

The default QA workflow is:

1. `discovery-synthesis-agent`
2. `test-case-agent` — and/or `test-plan-agent` (parallel when scope is independent)
3. `traceability-agent`
4. `fitness-review-agent`
5. `decision-record-agent` (when a decision or trade-off must be recorded)
6. `release-readiness-agent`

Parallel or partial execution is allowed only when dependencies are still satisfied.

### Cross-cutting agents

- `quality-risk-agent` can run at any point a RAID item needs to be surfaced and tracked.
- `decision-record-agent` is also the owner for formal conflict resolution when another agent surfaces a conflict it cannot resolve in its own scope.

```text
Conflict detected by any agent -> decision-record-agent -> proceed, revise, record decision, or route back to the relevant agents
```

### Index Maintenance (utility — not step-bound)

The `librarian-agent` is a utility agent, not a step in the QA chain. It runs **before** any agent that reads from `input/` or `core/artifacts/` when the index may be stale (the inventory check below), **after** any agent that creates a file in either directory (add the new rows), and on request for a periodic coverage audit.

**Indexed retrieval protocol.** `input/` and `core/artifacts/` each carry an `INDEX.md` — a compact map of every file (File / Category / Use Case / Summary / Keywords). `core/artifacts/INDEX.md` covers both the living artifacts at its root and the run logs under `logs/`; the file count recurses into `logs/`. Before reading either directory, follow this sequence:

1. Read `INDEX.md`.
2. Inventory check — run `.claude/scripts/check-indexes.sh` (or count index rows vs actual files). On mismatch, **stop** and run the `librarian-agent`; do not proceed on an incomplete index.
3. Narrow to files matching the task's use case and keywords.
4. Read only those files, not the full set.
5. Log exclusions — list the skipped files and why.
