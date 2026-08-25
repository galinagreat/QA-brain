# Artifacts

This folder stores structured working outputs created by agents.

These are the working memory of the QA engagement: discovery syntheses, test case specifications, process models, use cases, traceability and RAID analysis, fitness reviews, and handoff drafts.

## Layout

`core/artifacts/` is split by lifespan:

- **Living artifacts** — kept at the root. These are the canonical definition of the domain state, maintained as the analysis progresses: the RAID log, the RTM, the stakeholder register, process models, and use cases. Other work points back to them.
- **Run logs** — kept under `logs/`. These are dated, point-in-time records of a single session, run, or review: syntheses, requirements specs, process models, fitness reviews, handoff drafts, and input inventories. New runs produce new files; old ones are not reopened.

The action register and open-question register are **not** here — work-about-the-work homes in `core/qa-processes/` (`core/0.QA-METAMODEL.md` → Content boundary rule, subject test).

`README.md` and `INDEX.md` (meta) also live at the root.

## Files

- `INDEX.md` is the compact retrieval map for every artifact — root and `logs/` alike. Read it first; verify its count against the filesystem (the `find` count recurses into `logs/`) before narrowing scope.

## Naming conventions

Defined once in `core/AGENT-RULES.md` → Naming conventions, and not repeated here: living artifacts take no date and are updated in place, run logs are named `[session-date]-[run-slug]-[type]` so one chain-run's artifacts group together. Consult that section before naming a new file.

## Living-document lifecycle

Living artifacts are maintained in place, not reissued as new dated files:

- **No date in the filename** — the filename is stable; dates live in the content.
- **State** — carried in frontmatter: `status` (`active` / `superseded` / `archived`) and `confidence`.
- **History** — git; artifacts keep no change-log section.

Run logs, by contrast, keep the date in the filename and are never reopened.

## Rules

- Every new artifact — living or log — must be added to `INDEX.md` (run the `librarian-agent`).
- Artifacts are working outputs, not approved delivery. Approved outputs move to `factory/`.
- Drafts and experiments belong in `lab/`, not here.
