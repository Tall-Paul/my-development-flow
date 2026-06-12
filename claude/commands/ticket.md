---
description: Start my ticket workflow for a Jira ticket (control & checkpoints)
argument-hint: "<JIRA-KEY> (e.g. CT-2504)"
---

Start my **ticket workflow** for `$ARGUMENTS`.

Load and follow `~/.claude/skills/my-flow/workflows/ticket.md` exactly, honouring every 🚦
gate (stop and wait for my explicit go). In order:

1. Read the ticket via the Atlassian MCP (`rules/jira.md`) and summarise what it's really
   asking for. **Do not estimate** — I go first (`rules/estimating.md`).
2. Run the **readiness gate** (`rules/readiness-gate.md`): for a bug, check repro + concrete
   examples + expected/actual; for a change, check all business decisions are locked. Draft
   any clarifying questions. **Do not start building** until I confirm the ticket is ready.

Then stop and wait for me. Keep it concise.
