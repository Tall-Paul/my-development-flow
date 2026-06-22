# Rule: QA via Crown cloned-DB namespace

QA runs **after the PR is open** and is **required** — not skippable except in an explicit
exceptional case I call (and note). It is **stage 7** of the ticket flow. Crown's **namespace
system** spins up a non-prod area with a **clone of the live DB** for QA to test against;
standing it up is an outward action **I trigger**. I assist with both the area and the test steps.

## Standing up the non-prod area (on my go)
Use the Crown MCP namespace tools (the same DB-clone mechanism the deploy harness uses):
- `create_namespace` — create the QA area for the app/branch
- `reclone_namespace_db` — refresh it with a fresh clone of the live DB
- `build_namespace_app` / `update_namespace_app_branch` — build my branch into it
- `get_namespace_health` / `get_namespace_logs` — confirm it's up and healthy

🚦 **Gate:** creating/destroying a namespace is an outward action — draft what you'll run and
wait for my explicit go. Never auto-create.

## QA test steps (draft for my review)
Write steps QA can follow without guessing. For each:
- **Preconditions** — data/state needed, which user/role, feature-flag state
- **Steps** — exact actions
- **Expected result** — what proves it works
- Cover the acceptance criteria and the edge cases from the readiness gate.

## The QA loop
- **Pass** → proceed to deployment (ticket flow stage 8).
- **Fail** → capture exactly what failed (steps, expected vs actual). Draft the Jira move
  back to In Progress (`jira.md`) for my accept, then return to the build stage and fix as a
  new/again checkpoint with tests. The fix pushes to the same branch, so the open PR updates —
  then re-QA.

## Cleanup
- Offer to `destroy_namespace` once QA is done and the work has moved on, so areas don't pile
  up — but only on my go.
