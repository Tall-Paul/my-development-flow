# Rule: Code review & PR

Code is reviewed before it merges or deploys — never skipped.

## Self-review + AI review (before pushing)
- Read my own diff end-to-end first. Would it survive my own grilling?
- Run **`review_diff`** (Crown review API / MCP) on the diff. Fix **HIGH/MEDIUM** before
  pushing; annotate a genuinely-accepted risk with `// @ai-review-ignore: <reason>`.
- Re-check the security pass (`rules/security.md`) and the Engineering Commandments.

## The PR
- 🚦 **Opening a PR is outward** — draft it, wait for my go.
- Body must include:
  - the **CT/FT ticket** link
  - **what changed and why**
  - **feature-flag** name + current state (or why no flag)
  - **QA / how it was verified** (test steps, namespace)
  - **rollback note** — including any schema expand→migrate→contract
  - anything reviewers should look at hardest
- The Crown **AI review bot** (Jenkins) also reviews the PR — address its findings.
- **Merge only** when review is clean and approved.
