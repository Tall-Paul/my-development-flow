# Workflow: Jira ticket (specced)

For a specced CT/FT ticket. **Each numbered stage ends at a gate — stop and wait for my
explicit go before moving on.** Load the referenced rule file when you reach its stage.

## 1 · Triage
- Read the ticket (`rules/jira.md` for how). Summarise what it's actually asking for.
- Do **not** give a story-point estimate yet — I estimate first (`rules/estimating.md`).
  Only produce one when I ask.
- 🚦 **Gate:** I confirm the ticket is understood and we move to the readiness check.

## 2 · Readiness gate — "grill it"
- Run the checklist in `rules/readiness-gate.md`: bugs need repro + examples + expected vs
  actual; changes need **all business decisions locked** + acceptance criteria + edge cases.
- Where info is missing, draft the clarifying questions. I'll post them (or accept a drafted
  Jira comment per `rules/jira.md`).
- Hold a future-proofing lens: this change must last years.
- 🚦 **Gate:** I confirm the ticket is **ready**. Do not start building until I say so.
  (If blocked, draft the move to Blocked for my acceptance.)

## 3 · Checkpoint breakdown
- Propose a checkpoint list (`rules/checkpoints.md`): small, independently testable slices.
- 🚦 **Gate:** I approve/adjust the breakdown before any code is written.
- On my go, draft the Jira transition To Do → In Progress for me to accept.

## 4 · Build, checkpoint by checkpoint
- Implement one checkpoint at a time. Follow Crown rules by reference (defensive coding,
  config-over-hardcoded, feature flags) in a Crown app.
- After each checkpoint: run the **full suite** `php artisan test` — must be **green** (no
  regressions/side-effects) before the next. If red, fix before proceeding.
- 🚦 **Gate:** show me the checkpoint result + diff; I say go for the next.

## 5 · Promote to QA
- Only when **all checkpoints done + full suite green**.
- Stand up the non-prod cloned-DB area via the Crown namespace system and draft the QA test
  steps (`rules/qa-deployment.md`).
- 🚦 **Gate:** I review/trigger the deploy and approve the test steps. Draft the transition
  to QA for me to accept.

## 6 · QA loop
- QA tests against the namespace.
- **Fail** → capture the failure, draft transition back to In Progress, return to stage 4.
- **Pass** → development is done. 🚦 **Gate:** move on to deployment discussion.

## 7 · Deployment
- Draft the deployment steps/plan (Crown two-stage: `deploy_prepare` → verify → `deploy_promote`;
  `deploy_rollback` available). Roll any feature flag dev → UAT → prod deliberately.
- 🚦 **Gate:** I approve before anything ships.
