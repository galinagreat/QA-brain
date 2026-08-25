# Decision Index

This file is the canonical registry of all Test Decision Records (TDRs).

TDR files are immutable once approved. Lifecycle changes are tracked here.

**Scope:** TDRs record decisions about the process domain and engagement scope — not the brain's own machinery (`core/AGENT-RULES.md` → Change history).

---

## Registry

| TDR | Title | Date | Status | Severity | Supersedes | Superseded By | Author |
|-----|-------|------|--------|----------|------------|---------------|--------|
| TDR-000 | Template | — | template | — | — | — | — |

> TODO: Rows are added here by the `decision-record-agent` as decisions are made during the engagement.

---

## Status Definitions

| Status | Meaning |
|--------|---------|
| `proposed` | Decision documented; awaiting QA lead sign-off |
| `approved` | Decision approved and active; file is now immutable |
| `superseded` | Replaced by a newer TDR |
| `deprecated` | No longer applicable to the current engagement state |
| `template` | Template entry only |

---

## Lifecycle Rules

- Do not edit an **approved** TDR file; an approved TDR is immutable — supersede it with a new TDR. A **proposed** (not-yet-approved) TDR is a self-sufficient draft and may be reworked in place (add a dated revision note in the body to keep the TDR portable outside git).
- Record status changes in this index.
- **Status-label sync (not a decision change).** The body of a TDR may carry a `Status:` note that mirrors this registry. When this registry changes a TDR's status, sync the body label and add a dated revision note. A label-only sync does not breach immutability.
- When superseding a TDR, create a new TDR and update both rows in this table.
- If a TDR changes `core/1.QA-CONTEXT.md` or `core/3.QA-TARGET.md`, update those files separately.
- **Factory approval gate**: a handoff package (TSD, TPD, release-readiness report) may not reference a TDR that is still in `proposed` status. All TDRs governing the handoff scope must be `approved` before the transition closes.
