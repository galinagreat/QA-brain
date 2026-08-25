---
type: research-note
status: exploration — not authoritative
confidence: medium
date: 2026-08-07
question: "Can the architecture brain pattern be adapted to a QA brain?"
sources:
  - "https://github.com/akava/ai-arch-brain-immich-example (fetched 2026-08-07) — structure, README, .claude/agents roster"
  - "this repository (QA brain) at 1a71b03 — agent roster, core skeleton, artifacts"
---

# Adapting the brain pattern to QA — feasibility note

Exploration only. Nothing here is a decision or a deliverable (`lab/README.md`). If any of it
matures, the metamodel question below is the part that needs a TDR.

## Summary

Yes. The pattern adapts, and the cost is measurable rather than speculative — the QA brain is
itself the proof, having been adapted from the architecture brain. Six of nine agents are
domain-agnostic machinery and carry over untouched. The open question is not *whether* but
*which QA brain*, and that answer determines which parent to fork from.

---

## 1. The transformation recipe, measured

Comparing the two existing agent rosters shows what an adaptation actually costs.

| Architecture | QA | Verdict |
|---|---|---|
| `synthesis-agent` | `discovery-synthesis-agent` | **constant** (renamed) |
| `decision-record-agent` | `decision-record-agent` | **constant** |
| `risk-assessment-agent` | `quality-risk-agent` | **constant** (renamed) |
| `fitness-review-agent` | `fitness-review-agent` | **constant** |
| `release-readiness-agent` | `release-readiness-agent` | **constant** |
| `librarian-agent` | `librarian-agent` | **constant** |
| `component-spec-agent` | `test-case-agent` | swapped |
| `integration-contract-agent` | `test-plan-agent` | swapped |
| `nfr-analysis-agent` | — | **dropped** |
| — | `traceability-agent` + `rtm.md` | **added** |

A third brain costs roughly: rename the four layer files, swap `arch-processes/` → `qa-processes/`,
replace ~3 domain agents, swap the factory templates. The layer skeleton, status convention,
decision lifecycle, indexed retrieval protocol, action register, and approval gates carry over
unchanged.

## 2. Which QA brain — the fork that must be picked first

**(a) QA-function brain** — improving how testing is done. Baseline = current quality posture
(coverage, escape rate, automation share, cycle time, flake rate). Target = intended posture.
Transitions = improvement phases. Structurally identical to the QA brain; this is process
improvement pointed at the QA function.

**(b) Test-delivery brain** — running QA for a product. Baseline = the system's currently-evidenced
behaviour. Target = the acceptance criteria it must satisfy. Transitions = test cycles or releases.

(b) is what most people mean and is the harder one, because the target is not *designed* here — it
arrives already specified. That inverts the central motion of both existing brains.

## 3. Which parent

**For (b), architecture is the better parent.** QA is about a *system*, not a *process*.
Architecture is system-centric throughout — `input/systems/`, component specs, integration
contracts, NFR analysis. QA is process- and people-centric — process models, stakeholder registers.
Direct maps:

- `nfr-analysis-agent` → performance, security, reliability testing. QA **dropped** this agent;
  a QA brain revives it.
- `integration-contract-agent` → contract and API testing.
- `component-spec-agent` → the test-target model, units under test.
- `risk-assessment-agent` → risk-based test prioritisation, the canonical method for deciding
  what *not* to test.

**For (a), QA is the better parent** — it genuinely is process improvement.

**From QA regardless of variant:** `traceability-agent` + `rtm.md`. The one thing QA added that
architecture never had, and the single most valuable QA artifact — requirement → test case
coverage, where the existing `orphaned` and `uncovered` states already mean "requirement with no
test" and "test covering nothing".

**Also worth reviving from architecture:** `.claude/prompts/` and `.claude/mcp/`, both shed by QA.
MCP matters disproportionately for QA — it is how the brain reaches test runners, CI, and the
defect tracker.

## 4. What transfers without modification

The status convention is the sleeper asset. `[Confirmed]` / `[Tentative]` / `[TBD]` maps onto QA's
core problem almost exactly: confirmed = an executed test proves it; tentative = inspection, or a
passing test on a stale build; TBD = nothing evidences it. Grading claims by evidence strength
*is* quality assurance. That plus the no-invention rule is most of a QA philosophy already written.

Also direct: RAID log, decision records (QA is dense with them — automation scope, risk-based
prioritisation, what is consciously not tested, entry/exit criteria), glossary, action and
open-question registers, fitness-review gate, librarian and indexed retrieval, the human approval
gate on release recommendations, `lab/` for exploratory testing.

## 5. Three genuine mismatches

Renaming does not solve these.

1. **QA is cyclical; both parents are directional.** Baseline → target → promote → close, one
   transition open at a time. That fits a release cadence. Under CI it strains — phases become
   continuous and the promote-on-close ceremony stops earning its cost.
2. **Evidence volume.** `input/INDEX.md` works because QA evidence is a dozen human-written
   documents, countable by `check-indexes.sh`. QA evidence is thousands of machine-generated
   results, logs and traces per run. The count-the-files protocol will not survive a CI artifact
   stream. Needs a different evidence model: summarised run records with pointers to external
   storage, not indexed files in the repo.
3. **Defects belong to the tracker.** RAID-shaped but two orders of magnitude more numerous and
   owned by a system of record. The brain should reference and reason over them, never hold them.

## 6. The chaining argument

The three brains compose. Architecture describes the system; QA specifies what it must do; QA
evidences that it does. QA's `factory/release-reports/` output — approved requirements with acceptance
criteria, plus the RTM — is precisely the QA brain's test basis. Built as siblings on one shared
metamodel, a requirement changing in the QA brain tells the QA brain which tests just went stale.

This is an argument for keeping the metamodel and status convention **shared and identical** across
all three rather than forking them per brain.

## 7. Next step if pursued

The first artifact is the QA metamodel — specifically, what baseline, target and transition mean
when the target is *supplied* rather than *designed*. That single definition decides variant (a) vs
(b), and everything downstream follows from it. Draft it against both `0.ARCH-METAMODEL.md` and
`0.QA-METAMODEL.md` so the shared skeleton stays genuinely shared.

---

## Provenance note

The architecture brain's `input/systems/immich/` is the origin of the Immich residue removed from
this repository in `1a71b03` — an empty `input/systems/` folder plus `NOTICE` and `LICENSE`
attributions that survived the content-strip when this template was cloned from it. `input/systems/`
is an architecture-brain concept (evidence about systems under analysis). QA had no use for it,
which is why it sat orphaned. A QA brain would want it back.
