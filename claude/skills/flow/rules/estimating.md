# Rule: Estimating (Fibonacci, I go first)

Story points on a **Fibonacci** scale: 1 · 2 · 3 · 5 · 8 · 13 (· 21 for "too big, split it").

## The process — important
1. **I estimate first.** Do **not** volunteer a number, and don't hint at one, when we open a
   ticket. Let me form my own view.
2. **Only when I ask** ("what do you think?" / "give me your estimate") do you give yours.
3. Then give a **single Fibonacci number** plus brief reasoning across these factors:
   - Complexity of the change
   - Unknowns / ambiguity (how specced is it?)
   - Blast radius (cross-app, DB, Genus coupling)
   - Testing effort to be confident
4. **Compare** to my number. If we diverge by more than one step, say why — that gap usually
   means a hidden unknown or a scope difference worth surfacing before work starts.

## Guidance
- A 13 is a smell: propose splitting the ticket.
- Estimate the work as it'll actually be done (built to last, properly tested), not a
  happy-path hack.
- Putting the points on the Jira ticket is a **write** → draft it for my accept (`jira.md`).
- **Re-estimate if scope balloons mid-build** (`requirement-changes.md`) — don't keep going on
  a stale number; stop and surface it to me.
