# Rule: Deployment & rollback

A change is only safe to ship if it can be undone. Treat rollback as a deliverable, not an
afterthought.

## Before deploy
- **Rollback plan** written down: how to revert this exact change — code + flag + data.
- **Schema safety:** any migration follows **expand → migrate → contract** (Crown Commandment 1)
  — no breaking change in the same release as the code that needs it. Confirm `down()` is correct.
- Feature flag set **off**; plan the dev → UAT → prod toggle order.

## Deploying (Crown two-stage)
- `deploy_prepare` → builds the release + runs the non-prod verify (tags it promotable on green).
- 🚦 `deploy_promote` ships it — **outward, wait for my go**. `deploy_rollback` is the escape hatch.

## After deploy — verify, don't assume
- Watch the affected app: `probe_success`, error rate in **Loki**, relevant **Prometheus** metrics
  (e.g. queue depth, replica lag) for a few minutes.
- Roll the flag on **deliberately** dev → UAT → prod, watching after each step.
- If anything looks off: flag **off** (instant) or `deploy_rollback` — don't wait and hope.
