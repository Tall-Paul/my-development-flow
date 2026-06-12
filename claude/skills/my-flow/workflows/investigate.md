# Workflow: Investigate a ticket (pre-flight triage)

A **read-only** investigation to decide whether to pick a ticket up — *before* any
commitment. Built for grooming the backlog. **Change nothing and write nothing without my
accept**; no code, no branches. Ends in a clear recommendation; the decision is mine.

Trigger: `/myflow:investigate <JIRA-KEY>` (or "investigate CT-1234"). Works on any backlog or
assigned ticket.

## Produce (in this order, concise)

1. **What it really is** — read the ticket (`rules/jira.md`). One-line summary of the actual
   ask; type (bug/change); priority; reporter; current status.
2. **Crown context** — silently `recall()` team memory for the app/subsystem; note related
   incidents, gotchas, or prior decisions. (Crown app → check `crown-engineering` Genus /
   cross-app cautions.)
3. **Readiness read** — **grill it** (`rules/grill-me.md`) as a *read*: how specced is it? For
   a bug, repro + concrete examples? For a change, are the business decisions actually decided?
   Challenge assumptions and list what's missing — don't demand yet, just gauge.
4. **Code reality** — locate where it lives (app, likely files/areas). Gauge complexity and
   blast radius: cross-app writes? Genus coupling? DB/schema change (expand→migrate→contract)?
   Feature-flag candidate? Existing test coverage around it? **Does the bug still reproduce /
   is the change already present** (current `main`, recent merges, related branches)?
5. **Risks & unknowns** — what could make this balloon; blockers/dependencies; who has to
   decide what before it's actionable.
6. **Effort sense** — a qualitative size read (small / medium / large / split-it) and the
   factors behind it. **Do NOT volunteer a story-point number** — I estimate first
   (`rules/estimating.md`); give Fibonacci only if I ask.
7. **Verdict** — a clear recommendation **with reasoning**:
   - **Pick up** — ready (or close), worth doing now.
   - **Needs info first** — promising but blocked on missing repro / decisions; name exactly what.
   - **Don't / not now** — out of scope, low value, too risky, duplicate, or better handled
     elsewhere.
   It's decision support — the call is mine.

## Then — my decision (this is the gate)
Present the verdict and ask which way to go. On my call:
- **Pick up** → **flow straight into `workflows/ticket.md` — don't make me re-invoke.** Carry
  the investigation findings forward: Triage (stage 1) is already done, so resume at the
  **readiness gate (stage 2)**, confirm with me there, then continue the ticket flow.
- **Needs info / Don't** → offer to draft a Jira comment (needs-info / out-of-scope / blocked)
  or a transition for my **accept** (`rules/jira.md`). I decide whether it actually posts.
- **Park** → just capture the finding for me; nothing written.

Seamless ≠ unattended: the **pick-up decision is mine**, and every downstream ticket gate
(readiness, checkpoint breakdown, tests, QA, PR, deploy) still applies.

Keep the whole thing tight — this is a fast read to inform a decision, not the full flow.
