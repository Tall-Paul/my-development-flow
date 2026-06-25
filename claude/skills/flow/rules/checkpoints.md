# Rule: Checkpoints + tests

How I build: in small, approved, independently testable slices, with the suite green and a
commit between each. This is where "control & checkpoints" actually lives.

## Proposing the breakdown
- Before writing code, propose a **checkpoint list**: each checkpoint is a small slice that
  can be implemented and tested on its own, in a sensible order (dependencies first).
- Keep them small enough that a failing test points at one obvious place.
- 🚦 **Gate:** I approve or adjust the list before any code is written. Don't start until then.

## Building a checkpoint
1. **Bug fix? Write the failing test first** — one that reproduces the reported bug. Confirm it
   fails for the right reason, then implement until it passes. That test is the proof the bug is
   fixed and the guard against it returning. (New features: write tests as part of the checkpoint.)
2. Implement just that checkpoint. Stay defensive and framework-idiomatic; in a Crown app,
   apply the `crown-engineering` rules (feature flags, config-over-hardcoded, etc.).
3. Tests: while iterating, run **targeted tests only** (the relevant file/`--filter`) — that's the
   inner loop. The **full suite** `php artisan test` must be **green** before the checkpoint is
   done, but run it **once, at the checkpoint gate** — never promote on a partial run.
   **Keep test output out of context:** pipe the full-suite run so only the summary returns
   (e.g. `php artisan test 2>&1 | tail -n 5`, or a compact reporter), writing the full log to a
   file I read **only if it's red**. A wall of green PHPUnit lines sits in the conversation and is
   re-billed on every turn after — it's pure token cost; don't carry it.
4. Coverage: I aim high, but `--coverage` is **on-demand only — never a per-checkpoint step.** Its
   output is large; when I explicitly ask, run `php artisan test --coverage` once, write the full
   report to a file, and report back only the uncovered branches/edge cases worth a test.
5. **Commit the green checkpoint** (`rules/version-control.md`) — atomic, ticket-referenced.
6. 🚦 **Gate:** show me the result + the diff for that checkpoint. I say go for the next.

## When all checkpoints are done
- Run the full suite once more (green) → on to the **change review**, then the PR
  (`rules/change-review.md` → `rules/review-and-pr.md`). Don't move on with a partial or red suite.
