---
description: Assemble delivery-facing handoff documentation (TSD, TPD, or release-readiness report) from approved QA work using the `release-readiness-agent`.
allowed-tools: Read, Write, Edit, Bash, Agent
---

# Prepare Handoff

Routes to: the `release-readiness-agent` — assembly, approval marking, and the move to `factory/` are defined there and in the factory approval gate (`core/AGENT-RULES.md` → Delivery Location Rules); this command only stages it.

## Preconditions

- Source artifacts (requirements-spec, process-model, RTM, TDRs) exist, approved or clearly marked draft.
- A fitness review covers the target — run `/fitness-review` first if missing; otherwise the `release-readiness-agent` records the gap on the handoff.

## Run

Specify the target (scope, output type: test-strategy / test-plan / release-readiness / combined), then spawn the `release-readiness-agent` (Agent tool) to run end to end per its definition.

## Stop conditions

Do not present drafts as final delivery. Do not hand off work that failed fitness review without an explicit, recorded caveat.
