# Workflow: Working With Inputs

How to use `input/` as the evidence base for QA work.

## Input folders

| Folder | Holds |
|--------|-------|
| `input/interviews/` | Raw interview transcripts, workshop outputs |
| `input/interviews/calls/` | Call notes and recordings |
| `input/process-docs/` | Existing SOPs, process maps, procedure documents |
| `input/stakeholder/` | Stakeholder briefs, internal direction notes |
| `input/reference/` | External standards, regulations, vendor and domain material |
| `input/analytics/` | Telemetry, performance, and behavioural evidence |
| `input/research/` | Evidence-grade analysis received from outside |
| `input/transitions/` | Phase-bounded evidence per `Pn` transition phase |

## Indexed retrieval (required)

`input/` has an `INDEX.md`. When working with it, follow this sequence:

```
1. Read input/INDEX.md       → compact map of all files
2. Inventory check           → run .claude/scripts/check-indexes.sh
   On MISMATCH               → STOP, run the `librarian-agent` to update the index
3. Narrow to relevant files  → match the task's use case and keywords
4. Read selected files       → open only the relevant files
5. Log exclusions            → record skipped files and why
```

This keeps retrieval token-efficient while preserving coverage.

## Adding new inputs

1. Place the file in the correct subfolder (form test: does it *contain* a domain fact → `process-docs/` or `reference/`; is it an account of what someone *said* → `interviews/` or `stakeholder/`; is it phase-scoped → `transitions/<Pn>/`).
2. Run the `librarian-agent` to add its row to `input/INDEX.md` and update the declared total.

## Rule

When relevant inputs exist, do not rely on generic prior knowledge instead. Cite the inputs you used in the output artifact.
