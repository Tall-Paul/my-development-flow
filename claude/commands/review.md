---
description: Review my changes for accuracy against the ticket, then a critically-vetted review_diff
argument-hint: "[JIRA-KEY] (optional — inferred from the branch if omitted)"
---

Run my **change review** for `$ARGUMENTS` — the last check before a PR (it also runs
automatically at that point in the ticket/project flow).

Load and follow `~/.claude/skills/my-flow/rules/change-review.md`. Review the **whole branch
vs its base** (auto-detect from `origin/HEAD`, never assume). Get the ticket from `$ARGUMENTS`;
if blank, infer it from the branch name (`CT-…` / `FT-…`), else ask me. For project work with
no ticket, review against the scope we agreed.

Two parts:
1. **Fidelity** — did I build what the ticket asked? Acceptance criteria met, nothing missing,
   nothing unrelated crept in, root cause not a sticking plaster (bug → regression guard present).
2. **Vetted `review_diff`** — run it, then grill **each** finding (real? correct? beneficial?
   in scope?) and disposition it **accept / reject / defer** with a reason. Don't apply
   suggestions wholesale — reject the ones that aren't actually worth it.

End with a **ship / fix-first / not-faithful** verdict and the proposed fixes. Read-only: don't
apply fixes, commit, push, open the PR, or write to Jira without my go. Then stop. Keep it tight.
