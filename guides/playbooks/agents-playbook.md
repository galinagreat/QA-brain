# Agents Playbook

How to pick and run the right agent. Agent governance lives in `core/AGENT-RULES.md`; definitions live in `.claude/agents/`.

## The agent set

| Agent | Use when |
|-------|----------|
| discovery-synthesis-agent | Raw discovery material (interviews, workshops, SOPs) needs structuring into findings |
| test-case-agent | Synthesis findings are ready to become formal requirements, user stories, or use cases |
| test-plan-agent | AS-IS or TO-BE process models need to be built, updated, or gap-analysed |
| traceability-agent | The RTM needs to be built or updated — linking requirements to objectives and process steps |
| quality-risk-agent | A RAID item (Risk, Assumption, Issue, or Dependency) needs to be surfaced or tracked |
| decision-record-agent | A test decision or trade-off must be recorded, or a conflict needs an owner |
| fitness-review-agent | Validate QA artifacts before handoff — ISTQB conformance, RTM coverage, RAID completeness |
| release-readiness-agent | Approved analysis is ready to package for delivery (TSD, TPD, or release-readiness reports/stories) |
| librarian-agent | Keep `input/` and `core/artifacts/` indexes complete and counts accurate |

## The default chain

```text
discovery-synthesis-agent
  → test-case-agent + test-plan-agent (parallel)
    → traceability-agent
      → fitness-review-agent
        → decision-record-agent
          → release-readiness-agent
```

`quality-risk-agent` runs cross-cutting whenever a RAID item surfaces. `librarian-agent` runs around any agent that reads or writes files in `input/` or `core/artifacts/`.

## Rules that apply to every agent

- Validate inputs and dependencies before running.
- Produce structured output with Title, Date, Source, Summary, content, and Confidence.
- Scale depth to the work — depth is earned by input quality and complexity; do not over-produce.
- Cite the inputs used.
- Index new artifacts with the `librarian-agent`.

## Conflict ownership

Any agent may detect a conflict, but only `decision-record-agent` resolves a material one. The detecting agent records what conflicts, what is affected, and whether work can proceed with caveats.
