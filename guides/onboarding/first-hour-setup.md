# First Hour Setup

A fast path to being productive in this QA brain.

## 1. Read the core

In order:

1. `core/1.QA-CONTEXT.md` — the engagement card (identity, phase), problem statement, goals, stakeholders, scope & constraints, and requirements registry
2. `core/3.QA-TARGET.md` — the target process state (note which sections are still `TBD`); its structure follows `core/0.QA-METAMODEL.md`
3. `core/AGENT-RULES.md` — how work is executed and which agents exist
4. `REPO_MAP.md` — where things live and how they flow

When the task relates to existing/as-is work, also read `core/2.QA-BASELINE.md` — the as-is process state, sharing QA-TARGET's `core/0.QA-METAMODEL.md` skeleton (same §N = same concern, tense decides the file) — plus the active `core/transitions/` phase. Full conditional list: `CLAUDE.md` → Required Reading Order.

## 2. Understand the lifecycle

```text
input/ → core/artifacts/ → core/decisions/ → factory/
```

Raw material enters via `input/`. Agents produce structured outputs in `core/artifacts/`, split by lifespan:

- **Living artifacts** (`raid-log.md`, `rtm.md`, `stakeholder-register.md`) sit at the root and are kept current in place — no date in the filename.
- **Run logs** live under `core/artifacts/logs/`, named `[session-date]-[run-slug]-[type]` so every artifact of one chain-run (synthesis, requirements-spec, process-model, fitness-review, handoff) groups together. The run's `[session-date]-[run-slug]` is set by the `discovery-synthesis-agent` and reused by the rest of the chain.

Decisions are recorded as TDRs in `core/decisions/`. Approved delivery (TSD, TPD, release-readiness report) moves to `factory/`.

## 3. Check current state

- Review `core/decisions/INDEX.md` for recorded test decisions.
- Run the inventory check via the `/drift-check` command.

## 4. Do your first task

- Pick the matching command in `.claude/commands/` (e.g. `/record-decision`, `/fitness-review`, `/run-qa-chain`).
- Follow the agent it routes to.
- Save outputs in the correct location and update the relevant `INDEX.md` via the `librarian-agent`.

## 5. Remember the rules

- No silent invention. Surface gaps.
- Reuse before create.
- All AI output is draft until the QA lead approves it.
