# Action Register

Live list of **open QA-lead-owned action items** whose completion improves the brain. This is not a delivery backlog or PM tool — it is a do-not-forget list of analytical and governance tasks the QA lead must personally close.

**The QA lead owns every row.** Agents propose entries; the QA lead approves additions, removals, and date changes. No agent writes to this file unprompted (`core/AGENT-RULES.md` §7).

Lifecycle: `open` → `resolved` (row removed) or `dropped` (row removed with reason logged in the commit message). No DONE archive — a completed row disappears.

---

## Open actions

| ID | Action | Owner | Due / trigger | Depends on | Added by | Notes |
|----|--------|-------|---------------|------------|----------|-------|
| AI-02 | Make run-local IDs unique across runs — qualify `Tn` / `Cn` / `Fn` with the run slug (`2026-08-05-onboarding/T3`) or move them to global sequences | QA lead | Before the second chain run of any engagement | — | Model-complexity review 2026-08-05 | `core/AGENT-RULES.md` → Lean output standard requires downstream artifacts to cite `Tn`/`Fn` rather than restate, but each synthesis run restarts numbering — from run two onward `T3` resolves to more than one theme, silently. Touches the Output schemas of discovery-synthesis, process-model, and fitness-review agents plus the lean-output rule |

> Populate further rows as agents propose them and the QA lead approves. `core/AGENT-RULES.md` §7 governs: agents propose, the QA lead writes.

---

## Triage gate

An action item proposed by an agent must pass this gate before the QA lead adds it:

1. Is it genuinely QA-lead-owned? (If it is a delivery-team task, route to the backlog.)
2. Is it brain-improvement-work? (If it is a domain fact, it lands in a core layer, not here.)
3. Does it have a clear done condition?
4. Is there a realistic due date or trigger condition?

## Required fields

| Field | Meaning |
|-------|---------|
| ID | `AI-NN` — sequential, never reused |
| Action | One-line description of what needs to be done |
| Owner | Always the QA lead or a named analyst |
| Due / trigger | A date (`YYYY-MM-DD`) or a condition ("after TDR-002 is approved") |
| Depends on | Upstream blocker, or "—" |
| Added by | The agent or session that proposed the item |
| Notes | Any context needed to act on it |
