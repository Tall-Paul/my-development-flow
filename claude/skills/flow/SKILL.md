---
name: flow
description: "Zain's personal development workflow — control & checkpoints. Load when starting or working any Jira ticket or project: estimating, the readiness gate, checkpoint-by-checkpoint build with full tests, a pre-PR change review (accuracy + vetted review_diff), code review & PR, QA via a Crown cloned-DB namespace, deployment & rollback, and Jira transitions I must accept. Two flows: ticket (specced) and project (broad/iterative)."
---

# flow — how I develop

My process, in my words. **Control & checkpoints: stop at each gate, wait for my go,
never run ahead.** Pick the flow that matches the work, then load the rule files as each
stage needs them (don't pre-load everything).

## Which flow

| Work | Flow |
|---|---|
| A specced Jira ticket (CT/FT) | `workflows/ticket.md` |
| Broad work, loose/unfinished requirements | `workflows/project.md` |
| Deciding whether to pick a ticket up (backlog triage) | `workflows/investigate.md` |
| Unclear | Ask me which. |

## The rules (load as needed)

| Stage / concern | File |
|---|---|
| Estimating (Fibonacci, I go first) | `rules/estimating.md` |
| **Grill me** — interrogate any plan/decision (used everywhere) | `rules/grill-me.md` |
| **Parallelism & model selection** — fan out into the gate, right model per agent (used everywhere) | `rules/parallelism.md` |
| The "grill it" readiness gate (ticket intake) | `rules/readiness-gate.md` |
| Checkpoint breakdown + full tests after each | `rules/checkpoints.md` |
| Version control: branch-per-ticket, commit each checkpoint | `rules/version-control.md` |
| Security pass before the PR | `rules/security.md` |
| Change review — accuracy vs ticket + vetted `review_diff` (last check before PR; `/flow:review`) | `rules/change-review.md` |
| Code review & PR contents | `rules/review-and-pr.md` |
| QA: Crown cloned-DB namespace (required, after the PR) + test steps | `rules/qa-deployment.md` |
| Deployment & rollback + post-deploy verification | `rules/deployment.md` |
| Jira comments/transitions (I accept each) | `rules/jira.md` |
| When requirements change mid-ticket | `rules/requirement-changes.md` |
| Capturing the "why" (remember / docs) | `rules/knowledge-capture.md` |
| Definition of Done — the final checklist | `rules/definition-of-done.md` |

## Non-negotiables

- **I estimate first.** Never volunteer story points; give yours (Fibonacci) only when I ask.
- **Readiness before code.** Don't start a ticket until repro/examples (bugs) and all
  business decisions (changes) are locked.
- **Grill every plan.** No plan, estimate, or breakdown gets committed to without being
  interrogated first (`rules/grill-me.md`) — at every planning point, in every flow.
- **Checkpoints I approve.** Propose the breakdown; build one at a time; `php artisan test`
  green and a commit before the next.
- **Reviewed before merge.** The **change review** right before the PR (`rules/change-review.md`)
  — fidelity vs the ticket + a vetted `review_diff` (reject advice that isn't beneficial) — plus
  the security pass. Never deploy unreviewed code.
- **QA before ship.** Every change is QA'd on a cloned-DB namespace after the PR — **not
  skippable** except an explicit exceptional call from me (noted with a reason). Never ship un-QA'd code.
- **I accept outward actions.** Jira writes, push/PR, namespace creation, deploy — draft,
  show me, proceed only on my explicit go.
- **Build it to last years.** Future-proof, defensive, framework-idiomatic.
- **Done means done.** Verify `rules/definition-of-done.md` before calling a ticket finished.

## Crown context

In a Crown app repo, apply the `crown-engineering` skill's rules by reference (Engineering
Commandments, feature flags, Genus cautions, Crown MCP) — not duplicated here.
