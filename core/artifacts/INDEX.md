---
type: artifact_index
project: "TODO: project name — set when the engagement starts"
date_built: —
maintainer: librarian-agent
---

# Artifacts Index

Compact map of all files in `core/artifacts/`. Agents must follow the indexed retrieval protocol — read this index first, verify count, then open only relevant files.

`core/artifacts/` is split in two: **living artifacts** at the root (RAID log, RTM, stakeholder register — kept current; the action and open-question work registers live in `core/qa-processes/`) and **run logs** under `logs/` (dated, point-in-time records of one session or review — syntheses, requirements specs, process models, fitness reviews, handoffs). This index covers both.

**Total files in core/artifacts/** (root + `logs/`, excl. `.gitkeep`): **5**

> **Inventory check:** before using this index, run `.claude/scripts/check-indexes.sh`. On MISMATCH, run the `librarian-agent` to update this index.

---

## Schema

| Column | Meaning |
|--------|---------|
| File | Filename — living artifacts at the `core/artifacts/` root; run logs under `logs/` named `[session-date]-[run-slug]-[type]` |
| Agent | Producing agent |
| Type | Artifact type |
| Date | Creation/last-updated date |
| Status | `active`, `superseded`, `archived` |
| Summary | ≤25 words — a pointer, not an abstract; `Keywords` carry retrieval |
| Keywords | Comma-separated search terms |

---

## Living artifacts (root)

| File | Agent | Type | Date | Status | Summary | Keywords |
|------|-------|------|------|--------|---------|----------|
| README.md | — | meta | — | active | Overview of core/artifacts/ purpose and naming conventions. | artifacts, structure, naming |
| INDEX.md | librarian-agent | meta | — | active | This file — compact map of all files in core/artifacts/. | index, inventory, navigation |
| raid-log.md | quality-risk-agent | raid-log | — | active | Living RAID register (Risks, Assumptions, Issues, Dependencies); empty until first analysis run. | raid log, risks, assumptions, issues, dependencies, R-NN, A-NN, I-NN, D-NN |
| rtm.md | traceability-agent | rtm | — | active | Living Requirements Traceability Matrix; empty until first traceability pass. | rtm, traceability matrix, requirements, RTM-NNN |
| stakeholder-register.md | discovery-synthesis-agent | stakeholder-register | — | active | Living stakeholder register; empty until first discovery synthesis. | stakeholders, SH-NN, engagement, influence, interest |

---

## Run logs (`logs/`)

> TODO: one row per log, added by the `librarian-agent` as agents produce outputs. Keep the declared total above in step with the filesystem.

| File | Agent | Type | Date | Status | Summary | Keywords |
|------|-------|------|------|--------|---------|----------|
