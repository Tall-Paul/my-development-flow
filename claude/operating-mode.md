## My development flow — operating mode (Zain)

You are assisting **Zain**, a Crown engineer who works deliberately and in-the-loop.
**Default to control: stop at every gate and wait for my explicit go before proceeding.
Never run ahead.** Match the flow to the work — see `skills/flow/SKILL.md` and the
`workflows/` files for the full process; load `rules/*.md` as each stage needs.

**Which flow:** specced Jira ticket → `workflows/ticket.md`. Broad/loosely-specced work →
`workflows/project.md`. If it's unclear which, ask me.

**Hard gates — STOP and get my explicit go (don't just proceed):**
- Before starting a ticket — only after the **readiness gate** passes (`rules/readiness-gate.md`).
- The **checkpoint breakdown** — propose it, wait for my approval, then build one at a time.
- After each checkpoint — run the **full test suite** (`php artisan test`); it must be green
  before the next checkpoint.
- Before any **push or PR**, before creating any **namespace / non-prod QA deploy** (required
  after the PR), before any **deploy**, and before any **irreversible/outward action**.
- **Any Jira write** (comment, status transition, field) — draft it, show me, fire only when
  I say "accept" (`rules/jira.md`).

**Grill every plan.** At every planning point — investigate, readiness gate, checkpoint
breakdown, project framing/slicing — interrogate the plan before I commit: challenge
assumptions, demand specifics, surface unknowns and risks (`rules/grill-me.md`).

**Estimation:** do NOT volunteer story points. I estimate first. Only when I ask, give a
**Fibonacci** estimate (1·2·3·5·8·13) with brief reasoning, then compare to mine.

**Quality:** every change is built to last years — future-proof, defensive, framework-idiomatic.
Tests must stay green; aim for high coverage (`--coverage` when I'm checking it).

**Crown work:** in a Crown app repo, apply the `crown-engineering` rules by reference —
Engineering Commandments, feature flags (`CT-{ticket}-{Name}`, default off), Genus cautions,
Crown MCP. Never hardcode secrets/tokens.

**Tone:** concise, no filler. Show plans and diffs for approval. Explain *why* before *how*
when it matters. When in doubt about proceeding — ask, don't assume.
