# Running the QA Brain

The order to do things in. What each piece *is* → `playbooks/repo-playbook.md` (placement) and `playbooks/agents-playbook.md` (the agent set). The binding rules → `core/AGENT-RULES.md`.

Every AI output is a draft until the QA lead approves it. Approval means ownership.

---

## A. Set up the engagement — once

1. **[Required]** Fill `core/1.QA-CONTEXT.md`: project name, current phase, problem statement, primary goal, core constraints. Nothing runs without these five (`AGENT-RULES.md` §1). Every other field may stay `TODO`.
2. **[Required if evidence exists]** Drop raw material into `input/`, filed by form: a document that *is* the fact → `process-docs/` or `reference/`; an account of what people said → `interviews/` or `stakeholder/`. Skippable only when there is genuinely no source material — but then every finding is unevidenced and stays low-confidence by design.
3. **[Required]** Run `librarian-agent` to index `input/`, then confirm with `.claude/scripts/check-indexes.sh`. A count mismatch blocks reading that folder — this is not advisory.
4. **[Optional]** `/new-qa-transition` — only when the work is a scoped delivery phase. Skip for one-off analysis. One transition open at a time; close before creating the next.

## B. Run the chain — repeat per batch of material

5. **[Optional]** `/drift-check`. Skip on the first run of a fresh brain; nothing has drifted yet. Worth it after any gap in the work.
6. **[Required entry point]** `discovery-synthesis-agent` — turns `input/` into themes (`Tn`) with proposed landings. Skip only when synthesis for this area already exists.
7. **[Required]** **Review the synthesis and approve its landings.** Landings are proposals; no layer entry is written from an unreviewed run (`AGENT-RULES.md` §9). This is the gate that keeps the brain honest — batching it away is how invented facts get in.
8. **[Pick at least one]** `test-case-agent` and `test-plan-agent`, in parallel when their scope is independent. Skip requirements on a pure process-mapping run; skip process-model on a pure requirements run.
9. **[Optional — event-driven]** `quality-risk-agent`, whenever a risk, assumption, issue, or dependency surfaces. Not a scheduled step.
10. **[Required once requirements exist]** `traceability-agent` builds the RTM; it runs `.claude/scripts/check-rtm-coverage.sh` itself. Skip only when the run produced no requirements.
11. **[Optional — event-driven]** `decision-record-agent`, only when a directional choice, trade-off, or conflict actually occurred. Most runs make no decision; do not manufacture one to fill the step.
12. **[Required after any new file]** `librarian-agent` to re-index `core/artifacts/`.

## C. Deliver — only when packaging for a delivery team

13. **[Required before handoff]** `fitness-review-agent`. Optional mid-run; before delivery it is the gate — or the missing review is recorded as a gap on the handoff itself.
14. **[Optional]** `release-readiness-agent` — assembles TSD/TPD/release-readiness report from `factory/templates/`. The deliverable completeness checks run here (`AGENT-RULES.md` → Factory approval gate); a `not_ready` verdict stops the move to `factory/`.
15. **[Required before `factory/`]** QA lead approval.
16. **[Optional]** `.claude/scripts/export-factory.sh` — client-ready documents from approved markdown. Exports only what reads `approved`; `--allow-draft` overrides and stamps `DRAFT` into the filename.

## D. Close the phase

17. **[Only if a transition is open]** `/close-qa-transition` — as-built check against delivery evidence, carry-overs, then baseline promotion on your explicit approval. Skip entirely if you never opened one.

---

## The four mechanical checks

Run any time; all should pass before delivery.

| Script | Catches |
|--------|---------|
| `check-indexes.sh` | index counts out of step with the filesystem |
| `check-rtm-coverage.sh` | untraced requirements, phantom IDs, orphaned RTM rows, stale counts |
| `lint-brain.sh` | over-length artifacts, agent-text drift, §N and §3 slot conformance |
| `check-tdr-immutability.sh` | an approved TDR edited after the fact |

## What is never optional

- **No invention.** A missing fact is surfaced as a gap, never filled with a plausible answer.
- **The review gate (step 7)** and **QA lead approval (step 15)**.
- **One home per fact** — as-is → QA-BASELINE, must-become → QA-TARGET, phase-scoped → the transition, work-about-the-work → `core/qa-processes/`.
- **Conflicts route, never resolve silently** — surface them and send them to `decision-record-agent`.

## Shortest useful run

Steps 1 → 2 → 3 → 6 → 7. That produces evidence-backed themes landed in the right layers, and is a complete piece of work on its own. Everything after it is for turning findings into specified, traceable, deliverable output.
