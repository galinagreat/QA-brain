# Workflow: Decision Records (TDRs)

How test decisions are captured and tracked.

## What a TDR is

A Test Decision Record captures a significant decision: the context, the options, the chosen option, the rationale, and the consequences. It exists so future QA leads, delivery partners, and agents can retrieve the reasoning instead of re-deriving it.

It is acceptable for a TDR to record a process or governance decision, not only a pure requirements decision — as long as it is significant.

## When to create one

- a process design choice closes off alternatives
- scope is bounded (what is in vs. out, and why)
- a requirement priority is set that others must honour
- a system, tool, or vendor is selected or rejected
- a policy or regulatory constraint forces a trade-off
- a data governance rule is established
- a handoff convention changes significantly
- governance rules change materially

Do not create one for trivial phrasing changes, routine test analysis findings, or open questions (those go to the open-question register).

## How to create one

Use the `/record-decision` command, which routes to the `decision-record-agent`:

1. Provide the decision, context, alternatives, and evidence.
2. The agent assigns the next `TDR-[NNN]`, checks related decisions, and classifies it.
3. Review the draft; on QA lead approval it is stored and added to `core/decisions/INDEX.md`.

## Lifecycle and immutability

- TDR files are **immutable** once approved.
- Status changes are tracked in `core/decisions/INDEX.md` (`proposed`, `approved`, `superseded`, `deprecated`).
- To change a decision, create a **new** TDR that supersedes the old one and update both rows in the index. Never edit the old approved TDR file.
- A proposed (not-yet-approved) TDR may be reworked in place; add a dated revision note in the body.
- If a TDR changes `core/1.QA-CONTEXT.md` or `core/3.QA-TARGET.md`, update those files separately.
- **Factory gate:** a handoff package may not reference a TDR that is still `proposed` — all governing TDRs must be `approved` before the transition closes.
