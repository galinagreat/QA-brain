---
description: Close the active QA transition (delivery phase) after its work is done or abandoned. Checks each delta against evidence of what was actually built, records outcomes and carry-overs, and promotes only evidence-backed facts into QA-BASELINE.
allowed-tools: Read, Write, Edit, Bash, Agent
---

# Close QA Transition

Purpose: formally close the active transition — record what was delivered, carry forward what was not, promote delivered facts into `core/2.QA-BASELINE.md`, and flip the transition status to `delivered` or `abandoned`. Only the QA lead can close a transition (`core/AGENT-RULES.md` §9).

The close mechanics are defined in `core/transitions/README.md`; this command sequences the steps.

## Preconditions

- One transition is `active` in `core/transitions/`.
- The QA lead has explicitly instructed the close.
- A fitness review of the transition's deliverables exists or the QA lead explicitly waives it.

## Run

1. Identify the active transition file.
2. **Outcomes:** for each initiative in the transition, record whether it was `delivered`, `partial`, or `not_delivered`.
3. **As-built check:** for each delta, compare its acceptance criteria against evidence of what was **actually built** — `input/transitions/<Pn>/` and the referenced delivery artefacts — and record an as-built verdict: `as_designed`, `drifted`, `not_delivered`, or `unverified` (`core/transitions/README.md` → As-built check). A declared-delivered initiative with no supporting evidence is `unverified`, not `as_designed`. Route an unrecorded directional drift to `decision-record-agent` before the close.
4. **Carry-overs:** list every undelivered initiative, every `unverified` delta, open TDR, open RAID item, and open question that must transfer to the next transition. These become the seed list for the next `Pn` file.
5. **Baseline promotion:** propose the §N updates to `core/2.QA-BASELINE.md` for the QA lead's review — **what the evidence shows was built, never what the delta intended**, each entry citing its evidence. A `drifted` delta promotes the as-built form; an `unverified` one promotes nothing. Apply only on explicit approval (AGENT-RULES.md §9).
6. **Status flip:** change the transition's frontmatter `status` from `active` to `delivered` (or `abandoned` if the phase was stopped without completion). Update `confidence` to reflect the evidence quality.
7. Update `core/qa-processes/work-status.md` — set the Delivery Handoff stream's status to `complete`, and any stream the phase closed out.
8. Confirm with the QA lead before treating the transition as closed.

## Stop conditions

Stop if: no active transition exists; the QA lead has not given explicit instruction; the fitness review is missing and the QA lead has not explicitly waived it.
