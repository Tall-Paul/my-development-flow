# Rule: Parallelism & model selection — many agents, one set of gates

Running several agents at once, and picking the right model per agent — to go faster and
cheaper **without loosening control**. The flow is deliberately serial and gated; parallelism
serves those gates (faster research and review *into* a gate), it never bypasses one. Every
parallel result still lands at my approval point, same as solo work (`operating-mode`).

## The one rule that governs the rest
**Parallel work feeds a gate; it never crosses one.** Agents may fan out to *read, analyse,
review, or build in isolation* — but merging, pushing, the PR, QA, deploy, and every Jira write
stay exactly where they are: behind my explicit go (`operating-mode`, `rules/jira.md`). More
agents means more eyes on the decision, never fewer decisions by me.

## Where it fits (and where it doesn't)
| Stage | Fan out? | How |
|---|---|---|
| **Investigate / readiness gate** | ✅ | Read-only **Explore** scouts in parallel — codebase map, cross-app writes & Genus coupling, docstore path variants, repro, the "still valid?" check (`readiness-gate.md`). Synthesise → bring to the gate. |
| **Independent tickets** (gas/elec pair, unrelated CTs) | ✅ | One agent per ticket, **each in its own git worktree** so parallel edits can't collide. |
| **Change review** (pre-PR) | ✅ | Fan out by lens — fidelity-vs-ticket, Engineering Commandments / security, Genus cautions, feature-flag hygiene — then I synthesise and vet `review_diff` (`change-review.md`). |
| PR / Jira drafts | ◐ optional | Draft in parallel; I still *accept* each (`jira.md`). |
| **Checkpoint build** | seq ❌ / within ✅ | The checkpoint *sequence* stays serial — the control heartbeat; building *within* one checkpoint can fan out. See **Inside a single ticket** below. |
| Estimate · breakdown · QA · deploy | ❌ | Single-threaded and gated — my call (`estimating.md`, `qa-deployment.md`, `deployment.md`). |

**Fan-out is opt-in, not the per-ticket default.** A normal specced ticket on familiar code wants a
**single pass** — one Explore scout, one review pass. Reserve the multi-agent sweeps above for jobs
that *earn* them: a large or unfamiliar surface, a gas/elec pair, a genuinely ambiguous investigation.
Each parallel agent is a full, separate context that re-reads from scratch, so N scouts cost ≈ N× the
tokens of one — spend that breadth only when it's real. When unsure, go solo and escalate if the
single pass comes back thin.

## Inside a single ticket
The intra-ticket fan-outs above (investigate/readiness, change review) are the easy wins. The
build phase has a sharper line:

- **The checkpoint *sequence* stays serial.** One slice → full suite green → I review → commit →
  next (`checkpoints.md`). That heartbeat *is* the control — don't trade it for speed. *Exception,
  my explicit call at breakdown:* genuinely independent slices (a gas/elec mirror, two unrelated
  fixes) may build in parallel worktrees — but each still merges and goes full-suite-green **one
  at a time**, so I keep per-slice green and can still bisect. If slices are that independent,
  first ask whether it's really one ticket (`grill-me.md` scope honesty).
- **Building *within* one checkpoint can fan out** — provided it converges to a single green,
  reviewable checkpoint:
  - **Scout first** (read): call sites, ripple of a change, test patterns to mirror, cross-app
    consumers — parallel, cheap models.
  - **Mechanical fan-out** (write): only for *substantial, independent* edits (same interface
    across modules, a non-trivial gas/elec mirror) — not a routine rename. Disjoint files → one
    tree; overlapping → isolate.
  - **Verify at the green gate**: fan out review lenses on this checkpoint's diff before I commit.
- **The invariant:** the full suite runs on the **combined** result, never the isolated pieces —
  two edits green alone can break together. One green, reviewable checkpoint; my gate unchanged.

## Model per role — what makes parallel *efficient*, not just *expensive*
Relative to Opus: **Sonnet ≈ 1.7× cheaper, Haiku 5× cheaper and fastest.** A fan-out all on
Opus just multiplies cost — tier it. Keep the **control loop on Opus**; give each worker the
cheapest model that can do its slice.

| Role | Model |
|---|---|
| Main loop, planning, grilling, **build**, review synthesis, anything correctness-critical | **Opus** `claude-opus-4-8` |
| Well-specified mechanical build, PR / Jira drafts, mid-complexity sub-tasks | **Sonnet** `claude-sonnet-4-6` |
| Scouts / fan-out reads — locate code, "where is X used", logs, grep-style search, extraction | **Haiku** `claude-haiku-4-5` |

When in doubt, default the worker **up** a tier — a wrong cheap answer that reaches a gate costs
more than the tokens it saved.

## Two mechanisms
- **Agent tool** — everyday parallelism. Launch several in one message → they run concurrently;
  `run_in_background: true` for async; `isolation: "worktree"` for parallel edits;
  `subagent_type: Explore` (cheap, read-only) for scouts; `model` per agent.
- **Workflow tool** — heavier, deterministic orchestration (fan-out → adversarially verify →
  synthesise). **Opt-in only** (high token cost) — reserve it for the *repeatable* fan-outs: the
  investigate sweep and the change-review lenses. Don't reach for it on a quick job.

## Guards (built to last)
- **Worktree-isolate every parallel writer.** Two agents editing the same repo collide; give each
  its own worktree, or scope each to a different repo (Crown's gas/elec split is ideal for this —
  `crown-engineering`, `version-control.md`). Never let a background agent mutate my working tree
  unannounced.
- **Review before merge.** Parallel build output is a *proposal* — I read each branch's diff and
  run the full suite green before anything merges (`checkpoints.md`, `change-review.md`).
- **No silent fan-out behind a gate.** While I'm at an approval point, parallel agents do the
  read/analysis that informs it — they don't push past it while I decide.
- **Cost discipline.** Match agent count and model tier to the job; say what was parallelised and
  on which models, so the spend is visible. Don't fan out ten Opus agents at a quiet `grep`.
- **Crown standards apply per agent.** Every worker — not just the main loop — honours the
  Engineering Commandments, feature flags, Genus cautions, and never hardcodes secrets.
