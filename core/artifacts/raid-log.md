# RAID Log — living register

**R**isks · **A**ssumptions · **I**ssues · **D**ependencies

Managed by `quality-risk-agent`. The QA lead owns every row — agents propose entries, the QA lead approves additions, resolutions, and removals. Closed rows are deleted; the ID is never reused.

---

## Risks (R-NN)

Undesired future events that may occur and would impede the engagement or the outcome.

| ID | Risk statement | Probability (H/M/L) | Impact (H/M/L) | Treatment | Mitigation / response | Status | Owner | Raised |
|----|---------------|---------------------|----------------|-----------|----------------------|--------|-------|--------|

> TODO: Populate as risks are surfaced during analysis and test analysis.

**Treatment** is one of four (ISO 31000): `avoid` (remove the exposure) · `reduce` (lower probability or impact) · `transfer` (move it to a party better placed to carry it) · `accept` (carry it knowingly). The **Mitigation / response** column then describes the chosen treatment in concrete terms — the token says *which kind of answer this is*, the prose says *what is actually done*. An `accept` with a named owner is a decision; an `accept` with none is an unowned risk wearing a resolution. This gives risks the same "what happens next" gate assumptions already carry through their validation plan.

---

## Assumptions (A-NN)

Statements believed to be true but not yet confirmed. Each assumption must carry a validation plan — how and when it will be tested.

| ID | Assumption statement | Validation plan | Trigger date | Validated? | Status | Owner | Raised |
|----|---------------------|-----------------|--------------|------------|--------|-------|--------|

> TODO: Populate as assumptions are surfaced. An assumption without a validation plan is a risk in disguise — flag it.

---

## Issues (I-NN)

Problems that have already occurred and require resolution before work can proceed.

| ID | Issue statement | Impact | Resolution path | Target resolution | Status | Owner | Raised |
|----|----------------|--------|-----------------|-------------------|--------|-------|--------|

> TODO: Populate as issues are identified. Distinguish from blockers in the action register — an issue is a domain or engagement problem; a blocker is a work-stoppage on a specific task.

---

## Dependencies (D-NN)

External deliverables, decisions, or events this engagement depends on.

| ID | Dependency description | Dependency owner | Needed by | Status | Risk if late | Notes |
|----|------------------------|-----------------|-----------|--------|--------------|-------|

> TODO: Populate as dependencies are identified during test analysis and target design. Where a dependency is currently in danger of slipping, cite the `R-NN` row carrying that exposure in **Risk if late** — the status stays `open` (→ Status values).

---

## ID scheme

| Type | Prefix | Example |
|------|--------|---------|
| Risk | R-NN | R-01 |
| Assumption | A-NN | A-01 |
| Issue | I-NN | I-01 |
| Dependency | D-NN | D-01 |

Sequential integers, zero-padded to two digits. Never reused after closure.

## Status values

`open` · `mitigated` · `resolved` · `accepted` · `closed`

Canonical for every RAID type; agents assign from this list and never coin their own. There is no in-progress status for any type — an item being worked is `open`, because what is being done is already carried by the Mitigation / response, Validation plan, or Resolution path column. What each value means per type:

| Status | Risk | Assumption | Issue | Dependency |
|--------|------|-----------|-------|------------|
| `open` | live, including under active treatment | not yet tested | not yet fixed, including in progress | not yet delivered, including at risk of lateness |
| `mitigated` | treatment landed, exposure reduced | — | — | — |
| `resolved` | can no longer occur | tested — the **Validated?** column says whether it held | fixed | delivered |
| `accepted` | carried knowingly (→ Treatment `accept`) | carried untested as a deliberate choice | tolerated as-is, no fix planned | accepted late or partial |
| `closed` | terminal for every type — the row is deleted and the ID is never reused | | | |

Two collapses are deliberate, because the information they carried already had a home:

- **An assumption is not `validated` / `invalidated`.** It is `resolved` once tested, and the **Validated?** column records which way it went. Two fields for one fact is how they drift apart. An assumption that tested false usually changes the analysis — raise the consequence as an `I-NN` issue or route it to `decision-record-agent`; do not leave the outcome sitting in a status label.
- **A dependency is not `at_risk`.** Endangered is not a lifecycle stage — it is an exposure, and exposures are risks. A dependency in danger stays `open` and its exposure is raised as an `R-NN` row, cross-referenced from **Risk if late**. That way it gets a probability, an impact, a treatment, and an owner, none of which a status label can carry.

**Status is not Treatment.** Treatment (risks only) is *which kind of answer was chosen* and is set once the response is decided; status is *where the row is in its lifecycle*. They move independently: a risk treated `reduce` sits `open` while the reduction is in flight and `mitigated` once it lands. The one pairing to keep straight is `accept` / `accepted` — the treatment records the choice to carry the risk knowingly, the status records that the choice has been taken and the row needs no further action before closure.

## Lifecycle

open → (mitigated | resolved | accepted) → closed (row deleted). The commit message records what the item was and how it closed.
