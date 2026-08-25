# .claude — Execution Layer

Claude-specific execution helpers that sit on top of the tool-agnostic core. They do not replace `core/`.

## Folders

- `agents/` — the QA agents (discovery-synthesis-agent, test-case-agent, test-plan-agent, traceability-agent, quality-risk-agent, decision-record-agent, fitness-review-agent, release-readiness-agent, librarian-agent), each running in its own context window
- `commands/` — workflow entrypoints as Claude Code commands (drift-check, run-qa-chain, fitness-review, record-decision, prepare-handoff, improve-agents, new-qa-transition, close-qa-transition)
- `scripts/` — mechanical checks (e.g. `check-indexes.sh`, `check-tdr-immutability.sh`, `lint-brain.sh`)
- `mcp/` — MCP server references

## Principle

Agents and commands are Claude Code-native: an agent is delegated automatically when its frontmatter description matches the work, or spawned via a command; commands are user-invoked workflow entrypoints. The source of truth for agent governance remains `core/AGENT-RULES.md`.
