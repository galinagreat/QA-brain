---
description: Create a new QA project repository by cloning the blank template brain into a destination folder.
allowed-tools: Bash, Read, AskUserQuestion
---

# New QA Project

Purpose: stand up a new engagement repository from the template brain at `C:/Users/DELL/QA_work/QA_adopted`. The template is content-free by design — the structure is the asset, so a clone needs no reset pass (`REPO_MAP.md` → Repository Topology; `guides/onboarding/create-new-project-from-template.md`).

`$ARGUMENTS` may carry the destination. If it is empty, **ask the QA lead for the destination folder before doing anything else.**

## Destination

- A bare name (`1st_Project`) resolves to `C:/Users/DELL/QA_work/<name>`.
- An absolute path is used as given.
- The destination must not already exist, or must be empty. Never clone into a populated folder.

## Preconditions

- The template `C:/Users/DELL/QA_work/QA_adopted` has a clean working tree. `git clone` copies **committed state only** — uncommitted template improvements would be silently dropped from the new project. Commit them first or tell the QA lead they will be missing.
- The template still holds no project content. If `core/1.QA-CONTEXT.md` has real engagement facts instead of `> TODO` placeholders, stop: the template has been contaminated and cloning would leak one client's content into another's repo.

## Run

1. Resolve the destination per the rules above. Confirm it with the QA lead if it was inferred rather than given.
2. Verify the preconditions. Stop on either failure.
3. Clone:
   ```bash
   git clone C:/Users/DELL/QA_work/QA_adopted <destination>
   ```
4. Enable the version-controlled git hooks in the new repo — `core.hooksPath` is local config and is **not** carried by the clone, so TDR immutability is unenforced until this runs:
   ```bash
   git -C <destination> config core.hooksPath .githooks
   ```
5. Verify and report: tracked file count, `origin` (must point at the template), branch tracking `origin/main`, and a hook smoke test (`bash .githooks/pre-commit` — expect exit 0).

## After the clone

Report these to the QA lead as the next steps; do not perform them as part of this command:

- Fill `core/1.QA-CONTEXT.md` — the engagement card, problem statement, and at least one goal. `core/AGENT-RULES.md` §1 names the minimum required fields. Agents must stop cleanly until these exist.
- Run `/drift-check` in the new repo to confirm readiness.

## Keeping projects current

`origin` in the new repo points at the template, which makes it the distribution channel for machinery fixes: commit the improvement in `QA_adopted`, then `git pull` in each project repo.

Direction of flow, the never-push rule, and the template's own `github` remote: `REPO_MAP.md` → Repository Topology.

## Stop conditions

Stop if: no destination was given and the QA lead has not supplied one; the destination exists and is non-empty; the template working tree is dirty; the template contains project content.
