---
description: Open a new QA transition (delivery phase) file. Only the QA lead can create a transition; only one may be open at a time.
allowed-tools: Read, Write, Edit, Bash
---

# New QA Transition

Purpose: open a new transition file for a named delivery phase that moves the domain from its current baseline toward the target. The transition lifecycle rules are defined in `core/transitions/README.md`; this command stages the creation.

## Preconditions

- No transition is currently `active` in `core/transitions/` — close the previous one first (`/close-qa-transition`).
- `core/1.QA-CONTEXT.md` has the engagement card and a clear problem statement.
- `core/3.QA-TARGET.md` has at least partially populated sections to delta against.
- The QA lead has explicitly instructed the creation of a new transition (`core/AGENT-RULES.md` §9).

## Run

1. Confirm no active transition exists: check `core/transitions/` for a file with `status: active` in its frontmatter.
2. Confirm the phase goal with the QA lead: what this phase delivers, what requirements it realises, and what the acceptance criteria for "done" look like.
3. Assign the phase ID: `Pn` where n is the next sequential number (P1, P2, ...).
4. Create `core/transitions/Pn-[delivery-goal-slug].md` with:
   - frontmatter: `status: active`, `confidence: low`, `phase: Pn`, `goal: [one-line goal]`
   - the phase's goal, scope, and work streams
   - baseline→target deltas keyed by §N (using the shared skeleton: `core/0.QA-METAMODEL.md`)
   - initiative packages: one per delta, with type (`process_change` / `system_change` / `policy_change` / `training` / `exploration`), statement, benefit hypothesis, and acceptance criteria
   - open decisions (TDRs needed to complete the phase)
   - gap discipline: a § reviewed with no delta is recorded as carried-over, not omitted
5. Note the INITIATIVE-CATALOG equivalent in the transition file itself (or cross-link to `core/transitions/INITIATIVE-CATALOG.md` if it exists).
6. Confirm the file with the QA lead before treating the transition as open.

## Stop conditions

Stop if: a previous transition is still `active`; the phase goal is undefined; the QA lead has not given explicit instruction.
