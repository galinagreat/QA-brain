# Factory

Approved, delivery-ready outputs. Only outputs that have been reviewed and approved by the QA lead belong here.

## Folders

| Folder | Holds |
|--------|-------|
| `release-reports/` | Approved TSDs (Test Strategy Documents), TPDs (Test Plan Documents), and release-readiness reports for release approvers and delivery partners |
| `templates/` | Empty skeletons the `release-readiness-agent` copies from — scaffolding, not deliverables, and the one thing here that carries no project content |

## Rules

- Nothing enters `release-reports/` without explicit QA lead approval. `templates/` is exempt: a template holds no project facts and delivers nothing, so it needs no sign-off — but it is also never sent to anyone.
- Working drafts stay in `core/artifacts/logs/`; only the approved version is promoted here.
- Approved outputs must trace back to the RTM rows and TDRs that produced them.
- Each deliverable passes its type's completeness checks before it moves here (`core/AGENT-RULES.md` → Deliverable completeness checks). A `not_ready` verdict stops the move; a `ready_with_gaps` one ships only with each gap named and QA-lead-accepted.
- The `release-readiness-agent` produces outputs into `factory/release-reports/`, copying the matching skeleton from `templates/`; the QA lead reviews and approves before sharing with delivery teams.
- A template's sections mirror the `release-readiness-agent` assembly steps. Change the agent first, then the template — never only one.

## Export

Markdown here is the source of truth. Client-ready documents are generated, not stored:

```
.claude/scripts/export-factory.sh [--allow-draft] [--format docx] [file...]
```

Exports land in `factory/export/`, which is gitignored — a `.docx` does not diff, and a stale committed export is worse than none. Regenerate rather than keep.

Export is the moment content leaves the repository, so the script reads each document's own `Status` line and exports only what says `approved`. A draft, or a template copy whose status was never filled in, is refused. `--allow-draft` overrides that on purpose and stamps `DRAFT` into the filename, so the override survives the file leaving the repo.

Requires `pandoc` (`winget install --id JohnMacFarlane.Pandoc`). `--format pdf` additionally needs a PDF engine — LaTeX, typst, or wkhtmltopdf — which is not installed by default.
