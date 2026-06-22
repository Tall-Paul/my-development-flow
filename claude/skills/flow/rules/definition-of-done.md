# Rule: Definition of Done

A ticket isn't done until **all** of these are true. Run the checklist before calling it
done — half-finished is how regressions and "I thought QA covered that" happen.

- [ ] All checkpoints implemented; **acceptance criteria met**
- [ ] Full suite green (`php artisan test`); coverage checked, new branches/edge cases covered
- [ ] **(Bug)** a test that reproduces the original bug now passes
- [ ] **Change review** done (`rules/change-review.md`): change is faithful to the ticket, and
      `review_diff` findings are dispositioned — accepted HIGH/MEDIUM fixed, rejected ones reasoned,
      residual risk annotated `// @ai-review-ignore: <reason>`
- [ ] **PR raised and approved** (Crown AI review bot + human); merged
- [ ] Security pass done (`rules/security.md`) — no unparameterised SQL, unsafe shell, missing
      auth, or secrets in the diff
- [ ] Feature flag in place if the change qualified (default off, `else` = old path)
- [ ] No new hardcoded paths / `env()` in app code (Crown standards)
- [ ] **QA passed** on the non-prod namespace (**required**, after the PR) — skipped only in an
      explicit exceptional case I called, and noted with a reason
- [ ] Jira at the correct status (with my accept); estimate recorded
- [ ] The **"why" captured** where it'll be found later (code comment / Confluence / `remember()`)
- [ ] **Deployment + rollback plan** agreed (`rules/deployment.md`)
