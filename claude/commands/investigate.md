---
description: Read-only investigation of a Jira ticket to decide whether to pick it up
argument-hint: "<JIRA-KEY> (e.g. CT-2504)"
---

Run my **investigation / pre-flight triage** for `$ARGUMENTS`.

Load and follow `~/.claude/skills/my-flow/workflows/investigate.md`. It is **read-only** —
read the ticket, recall Crown context, probe the code, assess readiness and risk, and end
with a clear **pick-up / needs-info-first / don't** recommendation and reasoning.

Do not change code, branch, or write to Jira. Any Jira note is drafted for my accept only.
Then stop and wait for my decision. Keep it concise.
