# Operating model — the ways of working

How the QA engagement actually runs: test analysis posture, cadence, escalation discipline, governance instruments, reporting. Facts about the *work on the analysis* live here; facts about the *domain itself* land in the description layers (the subject test: `core/0.QA-METAMODEL.md` → Content boundary rule).

> TODO: Note the primary sources for this file (e.g. kickoff or ways-of-working session logs in `core/artifacts/logs/`) and the date the model was last re-baselined.

## Test Analysis posture

- Work is organised across the three analysis layers — as-is (`core/2.QA-BASELINE.md`), target (`core/3.QA-TARGET.md`), phase movement (`core/transitions/`) — plus the tactical duty of keeping the active transition unblocked.

> TODO: State the engagement's current test analysis posture — deliberate sequencing choices (e.g. gather current-state evidence before overlaying target design), access constraints, and interview approach. Source: ways-of-working sessions and QA lead direction.

## Cadence

> TODO: List the agreed test analysis and review cadence — the recurring project forums, stakeholder review sessions, who represents the team, and any internal preparation checkpoints. Source: the ways of working agreed with the client.

## Escalation discipline

- Distinguish a **genuine blocker** from a **job to be done** — a gap with a known workaround is analysis work, not a blocker.
- Try to resolve ambiguities with evidence and test analysis first; escalate **with a proposed resolution** (what was tried, what is still open); handle contentious scope decisions in a small room with the right people.
- **Reframe an unqualified "blocker" into a challenge with a proposed direction** — it changes the message to stakeholders entirely.

> TODO: Add the engagement-specific escalation path and a canonical non-blocker example once they emerge from real cases.

## Governance instruments

- **Sign-off precedes delivery** — the binding gate lives in `core/3.QA-TARGET.md` §5 (policy constraints) and `core/qa-processes/ownership-map.md`.

> TODO: Name the client's approval and governance instruments (steering committee, business sign-off authority, review board), state what each is — and is not — used for, and link the binding gates in `core/3.QA-TARGET.md` §5.

## Reporting

- Present the QA position as **gaps and findings positioned against the target state, with open points and risks surfaced**.
- For internal working purposes, content over polish: a short stakeholder map plus the gap analysis positioning is enough.

> TODO: Name the deliverable(s) that feed leadership reporting, the reporting rhythm, and any formal-feedback expectations the client holds.

## Work streams

The process side of the core deliverables — goals, status, blockers — lives in `work-status.md` (three streams, one file; each populates its core counterpart and links, never restates).
