# Rule: When requirements change mid-ticket

The readiness gate passing once doesn't freeze reality. If a business decision shifts, a new
edge case surfaces, or scope grows while I'm building:

- **Stop** at the current checkpoint — don't silently absorb the change.
- **Re-run** the relevant part of the readiness gate (`readiness-gate.md`) against the new info.
- **Re-estimate** if it's materially bigger (`estimating.md`) and surface it to me — it may
  warrant splitting the ticket or a scope conversation with the BA/stakeholder.
- **Draft** any Jira comment recording the change for my accept (`jira.md`).
- **Resume** building only once the new scope is locked and I confirm.

Silent scope creep is how a 3-pointer becomes a two-week ticket. Name it.
