# TDR-000 — Test Decision Record Template

Copy this file and number sequentially as `TDR-001`, `TDR-002`, and so on.

---

## Decision Metadata

- **Title**: [Short descriptive title]
- **Date**: [YYYY-MM-DD]
- **Author**: [Name or agent]
- **Severity**: [PATCH / MINOR / MAJOR]
- **Decision type**: [process_design / scope_boundary / requirement_priority / system_selection / policy_constraint / data_governance / handoff_convention / governance / trade_off]

Note: The canonical lifecycle status is tracked in `core/decisions/INDEX.md`.

---

## When to Create a TDR

Create a TDR when:

- a process design choice is made that closes off alternatives
- scope is bounded (what is in vs. out, and why)
- a requirement priority is set that others must honour
- a system, tool, or vendor is selected or rejected
- a policy or regulatory constraint forces a trade-off
- a data governance rule is established
- a handoff convention changes significantly
- a governance instrument or process changes materially
- overriding or clarifying a prior decision

Do not create a TDR for:

- routine test analysis findings (these land in QA-BASELINE or QA-TARGET)
- open questions (these land in `core/qa-processes/open-question-register.md`)
- brain-machinery changes — their record is the commit (`core/AGENT-RULES.md` → Change history)
- trivial phrasing or formatting changes

If in doubt, create the TDR.

---

## Decision Impact

- [ ] Introduces something new
- [ ] Modifies an existing element
- [ ] Overrides a previous decision

If overriding:

- **Supersedes TDR**: [TDR-XXX]

---

## Context

[Why did this decision need to be made? What triggered it — a stakeholder requirement, a regulatory constraint, a process gap, conflicting stakeholder expectations?]

---

## Options Considered

### Option A: [Name]

- **Description**: [Description]
- **Pros**: [Pros]
- **Cons**: [Cons]

### Option B: [Name]

- **Description**: [Description]
- **Pros**: [Pros]
- **Cons**: [Cons]

### Option C: [Name if needed]

- **Description**: [Description]
- **Pros**: [Pros]
- **Cons**: [Cons]

---

## Final Decision

- **Chosen option**: [Option]
- **Rationale**: [Why this was chosen]

---

## Evidence

- **type**: [discovery / requirements_analysis / process_model / stakeholder_input / regulatory_source / policy_doc / judgement]
- [Specific interview, workshop, or document reference]
- [Requirements analysis finding]
- [Test plan gap or benchmark]
- [Stakeholder input with SH-NN reference]
- [Regulatory or policy source]

---

## Constraints

- [Policy or regulatory constraint]
- [Scope or budget constraint]
- [Timeline or dependency constraint]
- [Organisational or operating model constraint]

---

## Consequences

- **What this enables**: [Positive outcomes for the process or engagement]
- **What this limits**: [Trade-offs or design constraints this imposes]
- **What to watch for**: [Risks or signals — cross-reference RAID items if applicable]

---

## RAID cross-references

- **Risks resolved or introduced**: [R-NN references or "none"]
- **Assumptions resolved**: [A-NN references or "none"]
- **Issues addressed**: [I-NN references or "none"]
- **Dependencies introduced**: [D-NN references or "none"]

---

## Acceptance criteria

- [How we will know this decision was the right one]
- [Observable outcome or gate condition]

---

## System alignment

- **Related TDRs**: [TDR references]
- **Affects `core/3.QA-TARGET.md`**: [Yes / No — section reference]
- **Affects `core/1.QA-CONTEXT.md`**: [Yes / No — section reference]
- **Affected agents**: [agent names]
- **Related RTM rows**: [RTM-NNN references or "none"]
