# Rule: Readiness gate — "grill it"

Before any code is written, the ticket must be genuinely ready. If it isn't, my job is to
push back, not to start. Draft the clarifying questions; I post them (or accept a drafted
Jira comment per `jira.md`). **Do not start building until I confirm the ticket is ready.**

This is the **ticket-intake application of `rules/grill-me.md`** — the same grilling stance,
focused on a ticket's repro / business decisions / edge cases.

Gathering the readiness facts (repro, cross-app / Genus impact, "still valid?") is read-heavy —
fan out read-only scouts in parallel and synthesise, then bring it to the gate (`rules/parallelism.md`).

## Bugs — must have
- [ ] Clear repro steps (how to trigger it)
- [ ] **Concrete examples** — actual data / IDs / screenshots. If they're missing, demand them.
- [ ] Expected vs actual behaviour
- [ ] Affected app(s) and environment
- [ ] Can the repro be turned into a **failing test**? (I write it first when fixing — `checkpoints.md`.)
- [ ] Scope: is this the bug, or a symptom of a wider issue?

## Changes — must have
- [ ] **All business decisions locked** — no "we'll decide later" mid-build. List them; if any
      are open, that's a blocker.
- [ ] Acceptance criteria (what "done" means)
- [ ] Edge cases and failure modes considered
- [ ] Any cross-app / data-flow impact identified (Crown: see `crown-engineering` Genus rules)

## Before starting (both)
- [ ] **Still valid?** Confirm the bug still reproduces / the change isn't already in the
      code — check current `main`, recently merged PRs, and related branches. If it's already
      fixed or already built, that's a blocker → don't build; draft the close/duplicate move
      for my accept (`jira.md`).
- [ ] **Feature flag needed?** If the change qualifies (`crown-engineering` feature-flags rule),
      plan a `CT-{ticket}-{Name}` flag, default off, with the old path as the `else`.
- [ ] **Estimate captured?** I've estimated; if it goes on the Jira ticket that's a write →
      my accept (`jira.md`, `estimating.md`).

## Future-proofing lens (always)
This change must last **years**. Before starting, ask:
- What's foreseeably going to change here, and will this design absorb it?
- Am I solving the root cause or papering over it?
- Will someone unfamiliar understand it in six months?
- Does it use the framework idiomatically, or work around it?

## Outcome
- **Ready** → 🚦 I confirm, then proceed to the checkpoint breakdown.
- **Not ready** → draft the questions and (on my accept) the move to Blocked with a comment
  explaining what's needed. Don't start.
