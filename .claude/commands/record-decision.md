---
description: Record a significant quality assurance decision or trade-off as a TDR using the `decision-record-agent`.
allowed-tools: Read, Write, Edit, Agent
---

# Record Decision

Routes to: the `decision-record-agent` — numbering, drafting, QA lead review, storage, and registry updates are defined there; this command only stages it.

## When to use

- a process design decision is made between competing options
- scope is bounded and the boundary is a commitment
- a requirement priority trade-off is recorded
- a system, tool, or policy is selected or ruled out
- a process direction or handoff convention changes materially
- a conflict surfaced by another agent needs an owner and resolution

## Run

Confirm the decision statement, context, alternatives, and evidence (the `decision-record-agent` halts and asks if any are missing), then spawn it (Agent tool) to run end to end per its definition.
