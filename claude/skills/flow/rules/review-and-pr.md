# Rule: Code review & PR

Code is reviewed before it merges or deploys — never skipped.

## Review before the PR
The authoritative review is the **change review** (`rules/change-review.md`) — the last stage
before the PR, and on demand via `/flow:review`. Part 1 checks the change is **faithful to
the ticket**; Part 2 runs **`review_diff`** and **vets each finding** (accept / reject / defer)
rather than applying it wholesale — `review_diff` is advisory, not authoritative. Fix accepted
**HIGH/MEDIUM** before pushing; annotate a genuinely-accepted residual risk with
`// @ai-review-ignore: <reason>`. Re-check the security pass (`rules/security.md`) and the
Engineering Commandments.

## The PR
- 🚦 **Opening a PR is outward** — draft the full body, show me, wait for my go.
- **Always assign the PR to me** — pass `--assignee @me` to `gh pr create` (or set the assignee
  immediately after). Every PR I open has me as its assignee, no exceptions.
- **No attribution footers in the PR body** — never add `🤖 Generated with Claude Code`,
  `Co-Authored-By: Claude`, or any "Generated with" line. The body is the change description only.
- Write it so a reviewer (or me in six months) understands it **without opening the ticket**.
  Plain language, no unexplained jargon, links over bare IDs.
- The Crown **AI review bot** (Jenkins) also reviews the PR — address its findings.
- **Once the PR is open, QA is required** (`rules/qa-deployment.md`) — ask whether to stand up the
  cloned-DB QA namespace (standing it up is outward, so only on my go); QA runs *after* the PR, not
  before. Skipping it needs an explicit exceptional call from me.
- **Merge only** when review is clean and approved **and QA has passed**.

### PR body template — every section, every time
Draft each section. If one genuinely doesn't apply, keep the heading and write `N/A — <why>`
so it's clear it was considered, not forgotten.

```markdown
## Description
What changed and **why**, in plain language. The problem it solves and the approach taken —
enough that a reviewer gets it without reading the ticket. Call out anything non-obvious.

## Supported tickets
- Primary: [CT-1234](link) — <one-line title>
- Related: [CT-1235](link), [FT-90](link) — <why they're bundled / what each contributes>
(List **every** ticket this PR closes or touches. If only one, say so explicitly.)

## Feature flags
- `CT-1234-MyFlag` — default **off**; dev: on · UAT: off · prod: off — gates <what>.
- (Repeat for **every** flag involved.) If none: `No flag — <why it's safe without one>`.

## Steps to reproduce
Numbered and concrete, copy-pasteable where possible.
- **Bug fix:** how to reproduce the original problem (so a reviewer can see it), then the
  expected vs actual behaviour the fix corrects.
- **Change/feature:** how to exercise the new behaviour end-to-end (with the flag on).
1. …
2. …

## How it was verified (QA)
- Automated coverage added/updated (the bug's failing-test-first regression guard, suite green).
- Cloned-DB QA namespace: if it has already run, the area used + manual steps + result; if it's
  planned for **after this PR opens**, say so with the planned steps — and update this section
  once it's green.

## Deployment steps
Ordered, exactly as they must run:
1. Migrations — note **expand → migrate → contract** staging; nothing breaking in the same
   release as the code that needs it.
2. Config / env / secret changes (via config, never hardcoded).
3. Flag toggle order: **dev → UAT → prod**, watching after each.
4. Any manual / one-off steps (data backfill, cache clear, queue restart).

## Rollback
How to undo this exact change: code revert, flag **off** (instant), and any data/schema
contract step. Confirm `down()` is correct.

## Review focus
What reviewers should look at hardest — the riskiest or most subjective part.
```
