# Ownership map — QA × org accountability

Who owns what in this engagement: the process areas under analysis, the deliverables, and the sign-off authority. This is the accountability view — the *work on the analysis*, not the domain's own RACI (which belongs in `core/2.QA-BASELINE.md` §6 / `core/3.QA-TARGET.md` §6).

> TODO: Populate as the engagement structure becomes clear. Each row must be confirmed, not inferred — flag unconfirmed roles as `[Tentative]` with a note on how to confirm.

---

## Process area ownership (QA × engagement)

Who is the QA lead for each in-scope process area, and who is the primary business stakeholder or sign-off authority for that area.

| Process area | QA owner | Business sign-off | Status | Notes |
|--------------|----------|-------------------|--------|-------|

---

## Deliverable sign-off authority

Who can approve each class of deliverable before it moves to `factory/`.

| Deliverable type | Approving authority | Backup approver | Status |
|-----------------|---------------------|-----------------|--------|
| TDR (Test Decision Record) | | | |
| QA-TARGET section | | | |
| Requirements registry row (FR/NFR/CON) | | | |
| TSD / TPD | | | |
| Release-readiness reports | | | |
| Transition open/close | | | |

---

## Integrity

- A missing owner is a stop-and-flag, not a footnote — do not produce or approve a deliverable without a named sign-off authority.
- Confirm each row before the QA lead relies on it for delivery gating.
- The full stakeholder register (engagement priority, preferred communication) is `core/artifacts/stakeholder-register.md`; this file holds the accountability view only.
