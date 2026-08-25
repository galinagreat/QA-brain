---
type: input_index
project: "TODO: project name — set when the engagement starts"
date_built: —
maintainer: librarian-agent
---

# Input Index

Compact map of all files in `input/`. Agents must follow the indexed retrieval protocol — read this index first, verify count, then open only relevant files.

**Total files in input/** (excl. `.gitkeep`): **1** (this `INDEX.md` only)

> **Inventory check:** before using this index, run `.claude/scripts/check-indexes.sh`. On MISMATCH, run the `librarian-agent` to update this index.

## Source systems (where inputs come from)

> TODO: list the source systems and repositories from which inputs are pulled (interview/workshop logs, existing SOPs, policy documents, analytics exports, previous reports, stakeholder briefs). Check off each as it is connected.

- [ ] Interview transcripts and workshop notes: `input/interviews/`
- [ ] Call recordings or notes: `input/interviews/calls/`
- [ ] Existing SOPs and process documentation: `input/process-docs/`
- [ ] Stakeholder briefs and internal direction: `input/stakeholder/`
- [ ] Reference material (standards, regulations, vendor docs): `input/reference/`
- [ ] Analytics and performance evidence: `input/analytics/`
- [ ] Research and analysis received from outside: `input/research/`
- [ ] Phase-scoped evidence: `input/transitions/<Pn>/`

---

## Folders

| Folder | Holds |
|--------|-------|
| `interviews/` | Raw interview transcripts, workshop outputs |
| `interviews/calls/` | Call notes and recordings |
| `process-docs/` | Existing SOPs, process maps, procedure documents |
| `stakeholder/` | Stakeholder briefs, internal direction notes |
| `reference/` | External standards, regulations, vendor and domain material |
| `analytics/` | Telemetry, performance, and behavioural evidence |
| `research/` | Evidence-grade analysis received from outside |
| `transitions/` | Phase-bounded evidence per `Pn` transition phase |

**Form decides placement:** a document that *is* a process fact → `process-docs/` or `reference/`; an account of what people said → `interviews/` or `stakeholder/`. Phase-scoped material → `transitions/<Pn>/`.

---

## Schema

| Column | Meaning |
|--------|---------|
| File | Path within `input/` |
| Category | Source folder |
| Use Case | When this input is relevant |
| Summary | ≤25 words — a pointer, not an abstract; `Keywords` carry retrieval |
| Keywords | Comma-separated search terms |

---

## Files

| File | Category | Use Case | Summary | Keywords |
|------|----------|----------|---------|----------|

> TODO: Rows are added here by the `librarian-agent` as inputs are loaded. Keep the declared total above in step with the filesystem.
