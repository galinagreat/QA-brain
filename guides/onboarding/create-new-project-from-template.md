# Create a New Project From This Template

Each engagement gets its own brain, cloned from the content-free template at `C:/Users/DELL/QA_work/QA_adopted`. Topology — template vs project, remotes, direction of flow: `REPO_MAP.md` → Repository Topology.

## The normal path: clone the template

Run `/new-qa-project` and give it a destination. It clones the template, enables the version-controlled git hooks, and verifies the result.

There is **no reset pass**. The template is content-free by design — every register, index, and core file already holds only headers, legends, and `> TODO` placeholders. The structure is the asset; a fresh clone is already a blank brain.

After the clone:

1. **Fill `core/1.QA-CONTEXT.md`** — the engagement card (identity, phase), problem statement, and at least one goal. `core/AGENT-RULES.md` §1 names the minimum required fields. Agents stop cleanly until these exist.
2. **Run `/drift-check`** to confirm readiness.

Then work normally: `core/2.QA-BASELINE.md` and `core/3.QA-TARGET.md` stay on the shared `core/0.QA-METAMODEL.md` skeleton with sections at `TBD` until defined, and the registers fill as the engagement produces evidence.

## The fallback: seeding from a populated repo

Only needed when the source is a **project** brain holding a client's material rather than the blank template — for example turning a finished engagement into the basis for a new one. Copy the tree without carrying the source's git history, then strip the content:

1. **Copy the structure.** Keep `core/`, `guides/`, `.claude/` (including `.claude/agents/` and `.claude/commands/`), `input/`, `factory/`, and the root governance files (`README.md`, `CLAUDE.md`, `AGENTS.md`, `REPO_MAP.md`).

2. **Reset `core/1.QA-CONTEXT.md`.** It gets the new engagement's engagement card (identity, phase), problem statement, goals, stakeholders, scope & constraints, and an empty requirements registry. Keep the section structure; `AGENT-RULES.md` §1 names the minimum-required fields.

3. **Reset `core/3.QA-TARGET.md` and `core/2.QA-BASELINE.md`.** Keep `core/0.QA-METAMODEL.md` as is (it is the structure, not content) and keep both files on its shared §1–§7 skeleton. Set sections to `TBD` until defined.

4. **Reset `core/GLOSSARY.md`.** Keep the purpose, status convention, and maintenance rules; clear the canonical-terms table — terms are project content.

5. **Reset the living registers.**
   - `core/qa-processes/action-register.md` — keep the authoring rule, triage gate, required fields, and lifecycle; empty the register table.
   - `core/qa-processes/open-question-register.md` — keep the header rules; empty the entries.
   - `core/artifacts/raid-log.md` — keep the section headers and ID scheme; empty all four RAID tables.
   - `core/artifacts/rtm.md` — keep the header and coverage summary; empty the RTM rows table.
   - `core/artifacts/stakeholder-register.md` — keep the header and ID scheme; empty the stakeholders table.

6. **Reset decisions.** Keep `core/decisions/TDR-000-template.md` and `README.md`. Reset `INDEX.md` to the single template row only.

7. **Reset artifacts.** Keep `core/artifacts/README.md`, `INDEX.md` (meta rows only), and the `core/artifacts/logs/` subfolder; clear the log table in `INDEX.md`.

8. **Reset inputs.** Empty the `input/` subfolders (keep `.gitkeep`) and reset `input/INDEX.md` to the meta rows only.

9. **Reset transitions.** Remove any phase files in `core/transitions/`; a new engagement opens its own with `/new-qa-transition`.

10. **Review agents.** The agents are general-purpose for QA work; adjust the registry in `core/AGENT-RULES.md` if the new engagement needs different agents.

11. **Enable the hooks.** `git config core.hooksPath .githooks` — local config, never carried by a copy or a clone, and TDR immutability is unenforced until it runs.

12. **Confirm readiness.** Run `/drift-check`. Execution should stop cleanly if the minimum context is not yet filled.

If what you produce this way is meant to become the new blank template, verify it is genuinely content-free before anything is cloned from it.

## Principle

The structure is the asset. Reset the content, keep the system.
