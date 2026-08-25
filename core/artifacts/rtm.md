# Requirements Traceability Matrix (RTM)

Living artifact. Managed by `traceability-agent`. Linked forward from requirement to business objective and process step; linked backward from acceptance criterion to requirement.

The QA lead owns this register — agents propose rows, the QA lead confirms status changes to `approved`.

---

## RTM rows

| RTM-NNN | Requirement ID | Requirement summary | Business objective | Process step(s) | Acceptance criterion/ia | Status | Notes |
|---------|----------------|--------------------|--------------------|-----------------|------------------------|--------|-------|

> TODO: Populate as requirements are specified and process models are built.

---

## Coverage summary

> TODO: Update after each `traceability-agent` run.

| Coverage metric | Count |
|----------------|-------|
| Total requirements | 0 |
| Linked (requirement → objective + process step) | 0 |
| Orphaned (no objective or process step) | 0 |
| Draft (proposed, not yet linked) | 0 |
| Approved | 0 |

**Uncovered process steps** (steps with no requirement covering them):

> TODO: List here, or confirm "none" after each traceability pass.

---

## ID scheme

`RTM-NNN` — sequential three-digit integer, zero-padded. Never reused.

## Status values

| Status | Meaning |
|--------|---------|
| `draft` | Proposed by agent, not yet reviewed |
| `linked` | Requirement linked to objective AND process step |
| `orphaned` | Requirement has no objective or process step link |
| `uncovered` | Process step has no requirement covering it |
| `approved` | QA lead has signed off the row |

## Gate rule

A handoff transition cannot close if any row is `orphaned`. Uncovered process steps must be either covered by a new requirement or explicitly accepted via a TDR before the transition closes.

## Requirement ID types

| Prefix | Type |
|--------|------|
| FR-NNN | Functional requirement |
| NFR-NNN | Non-functional requirement |
| CON-NNN | Constraint |
| UC-NNN | Use case |
