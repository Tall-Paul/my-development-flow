# Rule: Jira — read freely, I accept every write

Jira via the Atlassian MCP. Cloud ID `d8ec9f9f-df71-41ba-b57d-e417bcf37617`, Confluence
space `CAT`, projects `CT` (core apps) / `FT` (fusion). Use `responseContentFormat: "markdown"`.

## Reading — go ahead
- `getJiraIssue` for full detail; `searchJiraIssuesUsingJql` for queries. Read whatever you
  need for context without asking.

## Writing — draft, show me, fire only on "accept"
For **any** mutation — adding a comment, transitioning status, setting a field (e.g. story
points) — you must:
1. **Draft** the exact content / the exact transition (from → to).
2. **Show me** and wait. Do not call the write tool yet.
3. Only when I explicitly say **"accept"** (or "go") do you call it
   (`addCommentToJiraIssue`, `transitionJiraIssue`, `editJiraIssue`, …).

This is full automation *with my hand on the trigger* — never a silent write.

## Status transitions mapped to my flow
| Moment | Transition |
|---|---|
| Readiness passed, breakdown approved, starting work | To Do → In Progress |
| All checkpoints green, QA area up, steps ready | In Progress → QA / Ready for QA |
| QA failed | QA → In Progress (with the failure captured in a comment) |
| QA passed, deployed | → Done (per the board's actual workflow) |

Check the board's real transition names with `getTransitionsForJiraIssue` before drafting —
don't assume the names above match exactly.

## Clarifying questions
When the readiness gate finds gaps, draft the questions as a Jira comment for my accept (or
I'll just ask the BA/stakeholder directly — I'll tell you which).
