# Workflow: Jira ticket (specced)

For a specced CT/FT ticket. **Each numbered stage ends at a gate — stop and wait for my
explicit go before moving on.** Load the referenced rule file when you reach its stage.

> If requirements change mid-ticket, don't silently absorb it — follow
> `rules/requirement-changes.md` (stop, re-gate, re-estimate).

## 1 · Triage
- Read the ticket (`rules/jira.md` for how). Summarise what it's actually asking for.
  **If arriving from `workflows/investigate.md` with a pick-up verdict, Triage is already
  done — skip straight to the readiness gate (stage 2), carrying the investigation context.**
- Do **not** give a story-point estimate yet — I estimate first (`rules/estimating.md`).
  Only produce one when I ask.
- 🚦 **Gate:** I confirm the ticket is understood and we move to the readiness check.

## 2 · Readiness gate — "grill it"
- **Grill it** (`rules/grill-me.md`) with the intake checklist in `rules/readiness-gate.md`:
  bugs need repro + examples + expected vs actual; changes need **all business decisions
  locked** + acceptance criteria + edge cases. Also check: is a **feature flag** needed, and is
  my **estimate captured**?
- Where info is missing, draft the clarifying questions. I'll post them (or accept a drafted
  Jira comment per `rules/jira.md`).
- Hold a future-proofing lens: this change must last years.
- 🚦 **Gate:** I confirm the ticket is **ready**. Do not start building until I say so.
  (If blocked, draft the move to Blocked for my acceptance.)

## 3 · Checkpoint breakdown
- Propose a checkpoint list (`rules/checkpoints.md`): small, independently testable slices.
- **Grill the breakdown** (`rules/grill-me.md`): does each slice prove something? Edge cases,
  dependencies, and blast radius covered? Anything hand-waved?
- 🚦 **Gate:** I approve/adjust the breakdown before any code is written.
- On my go, draft the Jira transition To Do → In Progress for me to accept.

## 4 · Build, checkpoint by checkpoint
- **Bug fix?** First write a **failing test that reproduces the bug** (`rules/checkpoints.md`),
  confirm it fails for the right reason, then make it pass — that test is the proof and the
  regression guard.
- Implement one checkpoint at a time. Follow Crown rules by reference (defensive coding,
  config-over-hardcoded, feature flags) in a Crown app.
- Inner loop: **targeted tests only.** At the checkpoint gate run the **full suite** `php artisan
  test` once — must be **green** (no regressions/side-effects) — piping it so only the summary lands
  in context (`rules/checkpoints.md`). Then **commit the green checkpoint** (`rules/version-control.md`).
- 🚦 **Gate:** show me the checkpoint result + diff; I say go for the next.

## 5 · Change review (last check before the PR)
- Only when **all checkpoints done + full suite green**.
- **Fresh context here.** The build conversation is now dead weight — review needs only the
  whole-branch diff + the ticket. `/clear` before this stage drops a large, expensive prefix that
  review would otherwise re-bill on every turn; this gate is a natural boundary to do it.
- Re-run the **self-review + security pass** (`rules/review-and-pr.md`, `rules/security.md`)
  first, so nothing obvious is carried into the review.
- Run the **change review** (`rules/change-review.md`) — also available manually as
  `/flow:review`. It runs **automatically** at this point; I don't have to ask. On the
  whole-branch diff, two parts:
  - **Fidelity** — did I build what the ticket asked? Acceptance criteria met, nothing missing,
    no unrelated scope crept in, root cause not a sticking plaster, bug regression guard present.
  - **Vetted `review_diff`** — run it, then grill **each** finding (real? correct? beneficial?
    in scope?) and disposition **accept / reject / defer** with a reason. Reject suggestions that
    aren't actually beneficial — don't apply wholesale. Fix accepted HIGH/MEDIUM.
- Ends with a **ship / fix-first / not-faithful** verdict.
- 🚦 **Gate:** I review the findings and approve the dispositions/fixes before the PR opens.
  (Fix-first → apply the accepted fixes, re-run the full suite green, commit, re-review.
  Not-faithful → back to stage 4.)

## 6 · Code review & PR
- 🚦 Pushing the branch is outward — wait for my go.
- Open the PR per `rules/review-and-pr.md` — fill the full body template: plain-language
  **description**, **supported tickets**, **full feature-flag list** + states, **steps to
  reproduce**, **how it was verified (QA)** (if QA hasn't run yet, give the planned steps +
  namespace and update the section once it's green), **deployment steps**, **rollback**,
  **review focus**. 🚦 Opening a PR is outward — draft it, wait for my go. Draft the Jira
  transition (`rules/jira.md`) for me to accept.
- Address the Crown **AI review bot**'s findings and any human review.
- Once the PR is open, **QA is required** (stage 7): 🚦 ask me *"shall I stand up the cloned-DB
  QA namespace for this?"* — standing it up is outward, so only on my go, but QA itself isn't
  optional. **Merge only when review is clean and QA has passed.** Skipping QA needs an explicit
  exceptional call from me (with a noted reason).

## 7 · QA via namespace (required)
- **Required after every PR** — not skippable except an explicit exceptional call from me, which
  I note with a reason. On my go, stand up the non-prod cloned-DB area via the Crown namespace
  system and draft the QA test steps (`rules/qa-deployment.md`).
- 🚦 **Gate:** creating a namespace is outward — I review/trigger the deploy and approve the test
  steps. Draft the transition to QA for me to accept.
- **Fail** → capture the failure, draft the transition back to In Progress, return to stage 4;
  the fix pushes to the same branch so the open PR updates, then re-QA.
- **Pass** → 🚦 **Gate:** proceed to deployment.

## 8 · Deployment
- Follow `rules/deployment.md`: rollback plan, schema expand→migrate→contract, the Crown
  two-stage `deploy_prepare` → `deploy_promote` (`deploy_rollback` available), then
  **post-deploy verification** (Loki/Prometheus, watch the flag). Roll the flag dev → UAT → prod.
- 🚦 **Gate:** I approve before anything ships.

## Done?
- Run the full **Definition of Done** (`rules/definition-of-done.md`) before calling it done.
