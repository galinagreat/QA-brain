# Repository Playbook

How to work inside this QA brain day to day.

## The mental model

Two layers:

- **Core** (`core/`) — stable, governing knowledge: context, baseline, target, agent governance, decisions, structured memory.
- **Execution** — inputs, agent definitions, and delivery.

Work flows: `input/ → core/artifacts/ → core/decisions/ → factory/`.

## Before any substantial task

1. Read `core/1.QA-CONTEXT.md`, `core/3.QA-TARGET.md`, `core/AGENT-RULES.md`, `REPO_MAP.md`.
2. If the task relates to existing/as-is work, also read `core/2.QA-BASELINE.md` and the active `core/transitions/` phase (full conditional list: `CLAUDE.md` → Required Reading Order).
3. Run the `/drift-check` command.
4. Check `core/decisions/INDEX.md` and relevant `core/artifacts/`.

## Choosing where work goes

| What it is | Where it goes |
|------------|---------------|
| Raw source material (transcripts, SOPs, briefs) | `input/` |
| An as-is process fact | `core/2.QA-BASELINE.md` |
| A target process rule the work is validated against | `core/3.QA-TARGET.md` |
| A phase-scoped fact (scope, deltas, handoff approach) | `core/transitions/<Pn>.md` |
| A fact about the work on the analysis (cadence, ownership, open questions, actions) | `core/qa-processes/` |
| Structured agent output — living artifact (`raid-log.md`, `rtm.md`, `stakeholder-register.md`) | `core/artifacts/` (root) |
| Structured agent output — run log (`*-synthesis`, `*-requirements-spec`, `*-process-model`, `*-fitness-review`, `*-handoff`, `*-traceability`) | `core/artifacts/logs/` |
| A recorded test decision | `core/decisions/` |
| Approved delivery (TSD, TPD, epics, stories) | `factory/` |
| A human guide | `guides/` |
| A workflow entrypoint | `.claude/commands/` |

## Non-negotiables

- No silent invention — surface gaps and stop if a critical dependency is missing.
- Reuse before create — check QA-TARGET, artifacts, and decisions first.
- Surface decisions explicitly — route trade-offs and conflicts to the `decision-record-agent`.
- Human approval — all output is draft until the QA lead approves it.
- Keep indexes current — run the `librarian-agent` after creating files in `input/` or `core/artifacts/`.

## When something conflicts

Do not resolve it silently. State the conflict, name the affected artifacts/decisions, and route to the `decision-record-agent` for a TDR.
