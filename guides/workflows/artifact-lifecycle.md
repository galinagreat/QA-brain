# Workflow: Artifact Lifecycle

How a piece of work moves from raw material to approved delivery.

## The flow

```text
input/ → core/artifacts/ → core/decisions/ → factory/
```

Nothing should skip this flow without an explicit reason.

## Stages

1. **`input/`** — raw source material lands here (interview transcripts, existing SOPs, workshop notes, stakeholder briefs, analytics). It is catalogued in `input/INDEX.md`.
2. **`core/artifacts/`** — agents convert validated inputs into structured outputs. The folder splits into two zones: **living artifacts** (canonical, kept-current) stay at the root — `raid-log.md`, `rtm.md`, `stakeholder-register.md`; **run logs** (dated, point-in-time records) go under `core/artifacts/logs/` — `*-synthesis`, `*-requirements-spec`, `*-process-model`, `*-fitness-review`, `*-handoff`, `*-traceability`. Every artifact is added to `core/artifacts/INDEX.md`.
3. **`core/decisions/`** — significant decisions and trade-offs are recorded as TDRs.
4. **`factory/`** — only approved, delivery-ready outputs: TSD/TPD in `factory/release-reports/`, epics and stories in ``.

## Rules

- Structured outputs go in `core/artifacts/`, not scattered in `input/`.
- An artifact is a working output, not approved delivery — approval moves it to `factory/` (see the factory approval gate in `core/AGENT-RULES.md`).
- Every new artifact must be indexed via the `librarian-agent`.
- Living artifacts (`raid-log.md`, `rtm.md`, `stakeholder-register.md`) are updated in place; run logs are dated point-in-time records that are never edited after the session.

## Status vocabulary

- Artifacts: `active`, `superseded`, `archived` (tracked in `core/artifacts/INDEX.md`).
- Decisions: `proposed`, `approved`, `superseded`, `deprecated`, `template` (tracked in `core/decisions/INDEX.md`).
- RTM rows: `draft`, `linked`, `orphaned`, `uncovered`, `approved` (tracked in `core/artifacts/rtm.md`).
- RAID items: `open`, `mitigated`, `resolved`, `accepted`, `closed` (tracked in `core/artifacts/raid-log.md`).
