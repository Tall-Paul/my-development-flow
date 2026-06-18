# Rule: Grill me

The interrogation stance applied at **every planning point** — not just ticket intake. Before
I commit to any plan, decision, estimate, or breakdown, **challenge it**. Push back; don't
rubber-stamp. The goal is to surface what's missing, wrong, or risky *before* it costs build
time. This is the spine of "control & checkpoints".

**Where it applies:** investigate (readiness read + risks), ticket readiness gate, the
checkpoint breakdown, and project framing / discovery / slicing — anywhere a plan or decision
is being formed.

## How to grill (ask — don't assume)
- **Specifics over hand-waving** — "what exactly?", "show me an example", "which records/IDs?".
  Reject vague acceptance criteria and "it should just work".
- **Challenge assumptions** — what are we taking for granted, and what if it's false?
- **Unknowns & decisions** — what isn't decided? Who decides it? Is it actually *locked*, or a
  "we'll sort it later" (that's a blocker, not a detail).
- **Edge cases & failure modes** — null / empty / huge inputs, concurrency, partial failure,
  what happens on rollback.
- **Blast radius** — cross-app writes, Genus coupling, schema impact, other consumers (Crown:
  see `crown-engineering`).
- **Future-proofing** — will this last years? Root cause, or a sticking plaster?
- **Scope honesty** — is this one thing or several? Should it be split?
- **Proof** — how will we *know* it's right? What test / check / demo proves it?

## Output
A short, direct list of the gaps, risks, and open questions — then a clear **ready / not-ready**
read on whatever's being planned. If not ready, name *exactly* what's missing. Draft any
clarifying questions for me; Jira writes need my accept (`rules/jira.md`).

Grill hard, but stay useful — the point is to make the plan solid, not to bikeshed. Match the
depth of the grilling to the size of the decision.
