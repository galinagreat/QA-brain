# Work status — the three deliverable streams

Where the work on each analysis layer currently stands. This file is the **process** side of the core deliverables; every durable fact lands in the layer the stream populates, and this file links, never restates (`core/0.QA-METAMODEL.md` → Process vs deliverable).

What landed and when is git history on the layer file, not a table here (`core/AGENT-RULES.md` → Change history).

| Stream | Populates | Status |
|--------|-----------|--------|
| Discovery & Test Analysis | `core/2.QA-BASELINE.md` | `not started` |
| Target Process Design | `core/3.QA-TARGET.md` | `not started` |
| Delivery Handoff | active `core/transitions/` file | `not started` |

Status values: `not started` · `in progress` · `blocked` · `complete`. The run order across all three is `guides/running-the-qa-brain.md`.

---

## Discovery & Test Analysis

**Goal** — an evidence-cited `core/2.QA-BASELINE.md` the QA lead has signed off as a fair description of the as-is landscape; every substantive claim traces to a source in `input/` or a run log.

**Blockers** — > TODO: active blockers only, with `OQ#n` or `AI-NN` cross-links. A gap with a known workaround is analysis work, not a blocker.

**Next step** — > TODO: load discovery material into `input/` and run `discovery-synthesis-agent`.

---

## Target Process Design

**Goal** — a signed-off `core/3.QA-TARGET.md` covering all in-scope process areas, each prescriptive statement `[Confirmed]` and backed by a TDR where a material design choice was made. Does not start until the as-is layer is sufficiently confirmed.

**Blockers** — > TODO: active blockers only, with `OQ#n` or `AI-NN` cross-links.

**Next step** — > TODO: confirm `core/2.QA-BASELINE.md` §1 and §6 are stable enough to design against.

---

## Delivery Handoff

**Goal** — a signed-off handoff package covering every requirement in the active phase, with full RTM coverage and zero orphaned requirements. Does not start until a transition is open and a fitness review has passed.

**Blockers** — > TODO: active blockers only, with `OQ#n` or `AI-NN` cross-links.

**Next step** — > TODO: open a phase with `/new-qa-transition` when the work is a scoped delivery phase.
