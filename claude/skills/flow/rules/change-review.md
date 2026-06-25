# Rule: Change review (accuracy + vetted AI review)

The final review of the work **before the PR** — it runs as a stage in the flow (the last
thing before the PR is opened) and is available on demand as `/flow:review`. Two questions:
did I build **what the ticket asked**, and is the AI reviewer's advice **actually worth taking**?

Reviews the **whole branch vs its base** (auto-detect from `origin/HEAD`, never assume) — the
full change the PR will carry, not just uncommitted work. It is **read-only analysis**: it
reports and proposes. Applying fixes, committing, pushing, opening the PR and any Jira write
all stay behind my gate (`operating-mode`, `rules/jira.md`).

The two parts below can fan out across review lenses in parallel — fidelity, Commandments /
security, Genus cautions, flag hygiene — which I then synthesise (`rules/parallelism.md`).

## Part 1 — Fidelity: did I build what was asked?
Read the ticket (freely, `rules/jira.md`) — the actual ask, acceptance criteria, examples —
then walk the diff against it:
- **Every acceptance criterion met?** Map each one to where the diff satisfies it; name any
  that aren't.
- **Asked-for but missing?** Anything the ticket wanted that isn't in the change.
- **In the diff but not asked for?** Unrelated edits / scope creep — call it out (split it
  out, or justify keeping it).
- **Root cause, not a sticking plaster?** Does it fix the underlying thing, and will it last
  years (`rules/grill-me.md` future-proofing lens)?
- **(Bug)** Is there a failing-test-first regression guard proving the fix (`rules/checkpoints.md`)?
- **No ticket** (project work)? Review against the **scope/acceptance we agreed** for the slice.

**Output:** a fidelity read — does the change faithfully deliver the ticket — with any gap named.

## Part 2 — Vetted `review_diff` (don't blindly apply it)
Run **`review_diff`** (Crown review API / MCP) on the diff. It spots issues and suggests
improvements — but **some suggestions aren't beneficial**, so grill each finding on its merits
before acting (`rules/grill-me.md`); never apply wholesale:
- **Real?** Is the issue actually present, or did it misread the diff / lack the context?
- **Correct?** Would the suggested change genuinely improve things, or would it break behaviour,
  fight a framework idiom, or contradict Crown standards / the Engineering Commandments?
- **Beneficial & proportionate?** A net win in this change, or churn / over-engineering /
  bikeshedding that isn't worth the risk?
- **In scope?** Does it belong in this change, or is it a pre-existing/unrelated issue better
  logged separately than ballooning the diff?

Disposition **every** finding:
- **Accept** — act on it. Accepted **HIGH/MEDIUM** are fixed before the push/PR.
- **Reject** — not beneficial; record the **reason** (this is the whole point — `review_diff`
  is advisory, not authoritative). A genuinely-accepted residual risk gets
  `// @ai-review-ignore: <reason>` at the site.
- **Defer** — real but out of scope; capture as a follow-up (ticket / note), don't silently drop.

**Output:** a findings table — finding · severity · verdict (accept / reject / defer) · reason.

## The verdict
End with one clear read on the change as a whole:
- **Ship** — faithful to the ticket, no outstanding HIGH/MEDIUM.
- **Fix first** — list the accepted fixes to make before the PR.
- **Not faithful** — Part 1 gaps mean it doesn't deliver the ticket yet; back to build.

Then **stop**. Propose the fixes for accepted findings; apply them, commit, push or open the PR
only on my go. Fix-first → make the accepted fixes, re-run the full suite green, commit, then
re-review.
