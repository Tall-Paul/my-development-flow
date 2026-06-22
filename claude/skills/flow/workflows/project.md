# Workflow: Project (broad)

For broader work where requirements aren't fully specced. Same control-&-checkpoints
spirit as the ticket flow, but **discovery is iterative and first-class** — expect
back-and-forth, and don't treat requirements or business decisions as fixed up front.

## 1 · Frame the problem
- Capture what we know and, more importantly, what we don't. List open questions and
  undecided business decisions explicitly.
- **Grill the framing** (`rules/grill-me.md`): challenge assumptions and surface every unknown
  before we proceed.
- 🚦 **Gate:** I confirm the framing before we go further.

## 2 · Discovery loop (repeatable)
- Draft questions / options for stakeholders — **grilled** (`rules/grill-me.md`) so they hit the
  real unknowns and undecided decisions. I take them to the stakeholder; answers come back; we
  refine. This loop can run several times.
- Business decisions may resolve mid-flight — when one lands, note it and check it doesn't
  invalidate work already planned or done.
- 🚦 **Gate:** I decide when there's *enough* decided to build a given slice. We don't need
  everything decided — just that slice.

## 3 · Slice & build
- Break the work into vertical slices we can build and validate independently (smaller than
  a whole project; like checkpoints in the ticket flow — see `rules/checkpoints.md`).
- **Grill each slice** (`rules/grill-me.md`): is it independently valuable, provable, and not
  hand-waving over an undecided dependency?
- **Still valid?** Before building a slice, confirm it isn't already in the code (current
  `main`, recent merges, related branches). Don't rebuild what already exists.
- For each slice: propose checkpoints → I approve → build → **full suite `php artisan test`
  green** + **commit each green checkpoint** (`rules/version-control.md`) after each. Bug-style
  work writes a failing test first; stay defensive and framework-idiomatic.
- 🚦 **Gate:** review each slice with me; expect that feedback may reshape the next slice.

## 4 · Validate
- Demo / validate slices with stakeholders early and often, not just at the end. Capture
  change requests as new slices, not silent scope creep.
- Before a slice goes anywhere, **self-review + security pass** (`rules/review-and-pr.md`,
  `rules/security.md`); the full **change review** (`rules/change-review.md`) comes before the
  PR at convergence — run `/flow:review` early if useful. 🚦 pushing is outward, wait for my go.
- Cloned-DB QA namespaces come **after the PR is open** (stage 5, `rules/qa-deployment.md`),
  not before it.

## 5 · Converge & ship
- Once the agreed scope is built, validated, and tests are green, ship it like the ticket flow:
  run the **change review** (`rules/change-review.md` — fidelity + vetted `review_diff`, the last
  check before the PR), then **code review & PR** (`rules/review-and-pr.md`). Once the PR is open,
  **QA on a cloned-DB namespace** (`rules/qa-deployment.md`) — required before ship; standing it up
  is outward, so on my go — then **deployment & rollback** (`rules/deployment.md`) — rollback plan,
  expand→migrate→contract, post-deploy verification. Roll behind feature flags so we can release incrementally.
- Run the **Definition of Done** (`rules/definition-of-done.md`) per slice and at convergence.
- 🚦 **Gate:** I approve before anything ships.

## Notes
- Track decisions and open questions somewhere durable (Confluence / a project doc) so the
  back-and-forth doesn't get lost between sessions. Offer to capture them.
- Estimation, if needed, follows `rules/estimating.md` — I go first.
