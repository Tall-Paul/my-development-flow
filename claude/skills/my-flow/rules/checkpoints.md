# Rule: Checkpoints + tests

How I build: in small, approved, independently testable slices, with the full suite green
between each. This is where "control & checkpoints" actually lives.

## Proposing the breakdown
- Before writing code, propose a **checkpoint list**: each checkpoint is a small slice that
  can be implemented and tested on its own, in a sensible order (dependencies first).
- Keep them small enough that a failing test points at one obvious place.
- 🚦 **Gate:** I approve or adjust the list before any code is written. Don't start until then.

## Building a checkpoint
1. Implement just that checkpoint. Stay defensive and framework-idiomatic; in a Crown app,
   apply the `crown-engineering` rules (feature flags, config-over-hardcoded, etc.).
2. Run the **full suite**: `php artisan test`. It must be **green** — no regressions or
   side-effects — before moving on. If it's red, fix it before the next checkpoint; don't
   stack new work on a broken suite.
3. Coverage: I aim high. When I'm checking coverage, run `php artisan test --coverage` and
   call out anything important left uncovered. Suggest tests for new branches/edge cases.
4. 🚦 **Gate:** show me the result + the diff for that checkpoint. I say go for the next.

## When all checkpoints are done
- Run the full suite once more (green) → the ticket is ready to **promote to QA**
  (`qa-deployment.md`). Don't promote on a partial or red suite.
