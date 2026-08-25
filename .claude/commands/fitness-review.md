---
description: Run an independent QA fitness review (`fitness-review-agent`) before handoff or delivery.
allowed-tools: Read, Write, Edit, Bash, Agent
---

# Fitness Review

Routes to: the `fitness-review-agent` — checks, findings, verdict, routing, and indexing are defined there; this command only stages it.

## Preconditions

- A review target exists (proposed or existing QA artifacts, requirements spec, test plan, or RTM).
- `core/1.QA-CONTEXT.md`, `core/3.QA-TARGET.md`, and `core/decisions/` are current — run `/drift-check` first.

## Run

Identify the review target, then spawn the `fitness-review-agent` (Agent tool) to run end to end per its definition.

## Stop conditions

Stop downstream handoff if the verdict is `do_not_proceed`.
