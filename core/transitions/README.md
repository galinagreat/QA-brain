# Transitions

One file per transition — a named, delivery-goal-scoped phase that moves the process from the baseline (`core/2.QA-BASELINE.md`) toward the target (`core/3.QA-TARGET.md`). The three files answer three questions: what the process **is** (QA-BASELINE), what it must **become** (QA-TARGET), and **how this phase moves it** (the transition).

## Rules

- **Named `Pn-` plus its delivery goal**, not a number alone: `P1-discovery-baseline.md`. The phase prefix `Pn` is the transition's identity — one phase, one transition.
- **Living while active** — carries `status` (`active` / `delivered` / `abandoned`) and `confidence` in frontmatter; updated in place; change history lives in git.
- **Contains:** the goal, scope and work streams, the baseline→target deltas this phase delivers, the handoff approach, the binding gates it passes through (`core/3.QA-TARGET.md` §5), and its open decisions.
- **Links out, never restates** — tracked items are referenced by ID (`AI-NN`, `TDR-NNN`, `OQ#n`, `R-NN`); the transition is the phase view over them, not a second registry.
- **Deltas key by the shared skeleton** (`core/0.QA-METAMODEL.md`): baseline §N → target §N. Gap discipline: a § reviewed with no delta is recorded as carried-over, not omitted.
- **Deltas are initiative-shaped** — each delta carries an initiative type from the canonical list (`core/0.QA-METAMODEL.md` → Transitions), a one-phrase statement, a benefit hypothesis, and acceptance criteria, sized to fit the phase.
- **Backbone before depth.** Deltas are sequenced so the phase's thin end-to-end slice — the **backbone**, the minimum set that lets real work traverse the process start to finish — lands before any § is deepened. A phase that perfects §1.2 while §1.3 has no working handoff has delivered nothing traversable, and its as-built check will say so. State the backbone explicitly in the phase scope; deltas outside it are depth, and depth waits. (Borrowed from story mapping as a *sequencing constraint* only — the map itself is not an artifact here)
- **HLA here, LLD with the teams** — the transition file is the QA-lead-owned high-level view of the phase; the delivery teams' detailed design and build artefacts are referenced, never stored here.
- **One transition is open at a time; close before create.** A new transition is created only once the previous one is closed. The close runs the formal checks — the phase's delivered outcome facts land in `core/2.QA-BASELINE.md` (the new as-is) under a fitness review — and **records every unimplemented initiative and open piece of work in the closing file's "Carried over" section**; nothing is dropped silently. The status flips to `delivered` (or `abandoned`) and the file stays as the phase record. Creation and close are the QA lead's explicit calls (`core/AGENT-RULES.md` §9).
- **RTM gate:** before a transition closes, `traceability-agent` must confirm zero orphaned requirements and zero uncovered process steps for the phase scope.
- **TDR gate:** all TDRs governing the phase scope must be `approved` before the transition closes.
- **As-built gate:** no delta's outcome reaches `core/2.QA-BASELINE.md` without an evidence-backed as-built verdict (→ As-built check). A delta with no delivery evidence is `unverified` and promotes nothing.

## As-built check (before baseline promotion)

`core/2.QA-BASELINE.md` states what **is** — observed reality, evidence-cited. The close is where that rule is easiest to break: a phase ends, its deltas are declared delivered, and each delta's *intended* statement is written into the baseline as though intent were observation. That lands a target in the as-is layer, which the description model forbids (`core/0.QA-METAMODEL.md` → Time boundary test: QA-BASELINE "changes only when reality changes … never because a target was decided").

So each delta is checked against evidence of what was **actually built** — the phase's own evidence in `input/transitions/<Pn>/` (`core/AGENT-RULES.md` §3) and the delivery teams' referenced build artefacts.

| Verdict | Meaning | What promotes |
|---------|---------|---------------|
| `as_designed` | evidence shows the delta's acceptance criteria met | the delivered fact, `[Confirmed]`, citing the evidence |
| `drifted` | evidence shows something different was built | **what was actually built**, evidence-cited — never the delta's statement |
| `not_delivered` | the delta did not land | nothing; it goes to Carried over |
| `unverified` | no evidence either way | nothing; the gap is recorded and the delta carries over unresolved |

Three rules govern the outcome:

- **Evidence decides, not intent.** What promotes is what the evidence shows. A delta whose goal was met in a different form promotes the form that exists.
- **Absence of evidence is `unverified`, never `as_designed`.** A phase that delivered without leaving evidence has not earned a baseline change — record the gap and carry it rather than assuming the happy case.
- **A `drifted` delta that changed direction needs a record.** Where the difference was a deliberate choice nobody wrote down, route it to `decision-record-agent` before the close: the baseline may now state what was built, but an unrecorded directional change leaves QA-TARGET asserting something no longer intended.

## Creating and closing transitions

Use the commands:
- `/new-qa-transition` — opens a new phase transition (checks no active transition exists first)
- `/close-qa-transition` — formally closes the active transition, records outcomes and carry-overs, and proposes baseline promotion facts
