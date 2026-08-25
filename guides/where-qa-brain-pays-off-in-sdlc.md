# Where a QA brain actually pays off in SDLC

This guide answers the practical question: on any given engagement, where does running the QA brain give real leverage — as opposed to the everyday QA work that a spreadsheet and a test management tool already handle?

The framework has six leverage points, ranked by return. Higher-ranked points prevent defects and rework earlier; lower-ranked points make execution more consistent. If you can only adopt part of the brain at first, adopt from the top.

---

## 1. Requirements review — before dev starts

**What runs.** `fitness-review-agent` against `core/1.QA-CONTEXT.md` and the incoming user stories in `input/`.

**What it catches.**

- Acceptance criteria that cannot be tested (subjective wording, missing measurable outcome, undefined actor)
- Missing non-functional requirements (performance target, accessibility, error-handling contract)
- Vague terminology that the glossary doesn't resolve
- Requirements that conflict with an approved TDR or with `core/3.QA-TARGET.md`

**Why it matters.** The defect that never reaches dev is the cheapest defect you will ever prevent. Every hour spent here saves multiples in retest and rework later. When PMs push back — "we'll figure it out in dev" — the fitness-review verdict is a documented, dated artifact you can point to instead of arguing.

**Signal you're using it well.** The QA lead is the first person to reject a story back to the PO, not the last.

---

## 2. Test design that survives audits

**What runs.** `test-case-agent` on each approved user story, using the Gherkin-generation prompt promoted from Downloads/CodeMie into `.claude/agents/`.

**What it produces.**

- Positive, negative, and edge-case scenarios in Feature / Scenario / Given / When / Then format
- An AC-coverage matrix (every AC maps to at least one test case)
- Every test case linked to its `FR-`/`NFR-`/`CON-NNN` requirement ID in the RTM

**Why it matters.** The moment someone asks "why did you test that particular flow?", the RTM answers with a requirement ID and a decision. No test case exists in isolation. When a scenario is dropped, it's a documented deletion, not a silent gap.

**Signal you're using it well.** The number of test cases stops growing at "everything reasonable" and starts being defended by "everything the requirements demand" — no more, no less.

---

## 3. Risk-based prioritization you can defend

**What runs.** `quality-risk-agent` maintains `core/artifacts/raid-log.md` (Risks / Assumptions / Issues / Dependencies) with severity, probability, and owner.

**What it produces.**

- A living register of quality risks by ID (`R-NN`)
- Per-risk decisions: mitigate, accept, transfer, or defer — each dated and owned
- A trace from each risk to the test cases that address it (or, when accepted, to the TDR that records the acceptance)

**Why it matters.** "We are not testing X in this release" stops being a hallway conversation and becomes an owned, documented call. PMs stop pushing back because the trade-off is visible — and when a defect leaks in a not-tested area, the accepted-risk row shows the decision was informed, not accidental.

**Signal you're using it well.** After every release, the accepted-risk rows are reviewed against what actually leaked. Wrong calls get discussed; right calls get reused.

---

## 4. Defect reports that don't get bounced back

**What runs.** A defect intake pattern (a lightweight sub-agent, or a well-shaped prompt) that normalizes raw observations into a consistent shape before they land in Jira.

**What every defect report carries.**

- Title (one-line, action-and-observation shape)
- Environment (build, browser/device, data state)
- Reproduction steps (numbered, deterministic)
- Expected vs actual
- Severity per your `core/3.QA-TARGET.md` definitions
- Evidence attached (screenshot, HAR, log excerpt) — never described in prose

**Why it matters.** Devs stop asking for missing information. Triage time drops because every defect fits the same shape. When leadership asks "how many criticals?", "critical" means the same thing every time.

**Signal you're using it well.** The bounce-rate on new defects (rejected as "cannot reproduce" or "need more info") is measurably lower after a month.

---

## 5. Release readiness as a real deliverable

**What runs.** `release-readiness-agent` produces a signed draft into `factory/release-reports/`.

**What it produces.**

- AC coverage table: every `FR-`/`NFR-`/`CON-NNN` → covering test cases → last-run verdict
- Open defects grouped by severity, with owner and status
- Quality risks accepted for the release (each cites `R-NN` and the QA lead's rationale)
- Test debt carried over to the next phase
- Go / go-with-caveats / no-go recommendation with named blockers

**Why it matters.** Replaces the "yeah I think we're good" conversation with a document leadership can read, question, and sign off on. When a release later has an incident, the report shows what was known, what was accepted, and what was outside test scope — separating "missed" from "chose not to cover."

**Signal you're using it well.** The release-readiness report is what release approvers ask for by name — before you have to send it.

---

## 6. Regression memory between releases

**What runs.** The `core/transitions/` file for each release/sprint. Its close-out records what test debt was left over — under-covered areas, deferred exploratory sessions, environments that weren't tested — and carries it forward into the next transition's scope.

**What it produces.**

- A phase-by-phase record of what was tested, what was not, and why
- A carried-over test debt list that the next phase inherits automatically
- An as-built check that keeps `core/2.QA-BASELINE.md` honest: the baseline reflects what was actually verified, not what was planned

**Why it matters.** Every release starts knowing what's under-covered from the last one. You stop rediscovering the same coverage gaps as production incidents. The baseline of "what our test suite actually covers" is real, not aspirational.

**Signal you're using it well.** Six months in, someone new joins the team and can answer "what areas have thin coverage right now?" from the transition files alone.

---

## What the brain does not do

- It does not replace judgment about scope, risk tolerance, or release readiness — the QA lead owns those calls; the brain drafts and structures.
- It does not automate testing. This is a manual-QA operating model. Automation is a separate decision recorded as a TDR when it happens.
- It does not track work-in-progress task states. Jira / Zephyr remain the source of truth for test execution status. The brain owns the structured knowledge (context, requirements, decisions, artifacts, sign-off packages).
- It does not enforce process. Every artifact here is a draft until the QA lead approves it; the machinery is a scaffold, not a supervisor.

---

## Adoption sequence

Do not try to switch every project to the QA brain on the same day. A pragmatic sequence:

1. **One engagement, one week.** Pick a current project. Fill `core/1.QA-CONTEXT.md`. Drop one week of user stories into `input/`. Run `test-case-agent` on each. Keep the RTM up to date.
2. **After two weeks, add fitness review.** Once test cases are flowing, add the pre-dev fitness review step. Measure the drop in AC-clarification-questions from dev.
3. **After the first release cycle, add release-readiness.** Produce the release report for real. Measure how leadership responds.
4. **After two release cycles, add transitions.** Formalize the phase close. Carry test debt forward.
5. **Everything else grows from evidence.** Only add agents and artifacts you have found you need in real work — never speculatively.
