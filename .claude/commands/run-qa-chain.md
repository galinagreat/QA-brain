---
description: Run the full QA chain from raw input to validated, decision-backed output (discovery-synthesis-agent through release-readiness-agent).
allowed-tools: Read, Write, Edit, Bash, Agent
---

# Run QA Chain

Purpose: move from raw input to a validated, decision-backed QA output. The chain and its dependency rules are defined in `core/AGENT-RULES.md` → Agent Dependency Chain; each agent executes per its own definition. This command sequences them and holds the human-review gates.

```text
discovery-synthesis-agent
  -> (test-case-agent / test-plan-agent)
  -> traceability-agent
  -> fitness-review-agent
  -> decision-record-agent
  -> release-readiness-agent
```

Cross-cutting at any point: `quality-risk-agent` (when RAID items surface)

## Preconditions

- `core/1.QA-CONTEXT.md` has the required project context (engagement card, problem statement, at minimum).
- Raw materials exist in `input/`, or lack of inputs is intentionally accepted.
- `/drift-check` passes (covers index inventory checks and recent-decision review).

## Run

1. `discovery-synthesis-agent` — establishes the run's `[session-date]-[run-slug]`, reused by every later artifact. **Pause for QA lead review of the synthesis and its proposed landings; apply landings only as approved (AGENT-RULES.md §9).**
2. `test-case-agent` — turn synthesis findings into formal requirements (FR-/NFR-/CON-NNN) and use cases with acceptance criteria. **Pause for QA lead review before proposing registry rows.**
3. `test-plan-agent` — build/update AS-IS and TO-BE process models and gap analysis. Can run concurrently with the test-case-agent when scope is clearly independent.
4. `traceability-agent` — build/update the RTM; surface orphaned requirements and uncovered process steps.
5. `quality-risk-agent` whenever a RAID item needs to be surfaced and tracked.
6. `fitness-review-agent` as an independent audit. **The QA lead resolves or explicitly accepts findings before the chain continues.**
7. `decision-record-agent` for any decision or trade-off that must be recorded as a TDR.
8. `release-readiness-agent` when work is approved.

## Stop conditions

Stop if dependencies are missing, any agent returns `do_not_proceed`, or a fitness-review finding is `blocker` severity.
