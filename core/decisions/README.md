# Decisions

This folder stores Test Decision Records (TDRs).

Use TDRs when a decision:

- changes process design direction
- bounds engagement scope (what is in vs. out)
- sets a requirement priority that others must honour
- selects or rejects a system, tool, or vendor
- accepts a trade-off between competing business objectives
- establishes a data governance or policy rule
- changes a handoff convention
- overrides or clarifies a prior decision
- would need to be understood by a future team member or delivery partner

It is acceptable for a TDR to record a process or governance decision, not only a pure requirements decision — as long as it is significant and worth retrieving later.

**Lineage.** A TDR is this brain's **architecture decision record** (Nygard/MADR), scoped to business rather than software decisions: same context → options → decision → consequences shape, same immutability once approved, same supersede-never-edit rule. Naming the lineage is the whole of the borrow — the template's `Consequences` section already carries what an ADR requires, and nothing further is imported.

## Files

- `INDEX.md` is the decision registry and the canonical source for TDR lifecycle status.
- `TDR-000-template.md` is the template for new decisions.
- `TDR-[###]-[slug].md` files are individual decision records.

## Rules

- Do not silently resolve meaningful conflicts between stakeholder requirements or design options.
- Lifecycle mechanics — immutability, proposed-TDR rework-in-place, status changes, supersession, and the status-label sync — live in `INDEX.md` → Lifecycle Rules.
- Keep `INDEX.md` current when a TDR is added or its status changes.
- A TDR is not approved until the QA lead explicitly signs off. `proposed` status means the decision is documented, not ratified.

Use the `decision-record-agent` (entrypoint: `/record-decision`) to create or update decision records.
