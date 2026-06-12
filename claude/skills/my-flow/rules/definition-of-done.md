# Rule: Definition of Done

A ticket isn't done until **all** of these are true. Run the checklist before calling it
done — half-finished is how regressions and "I thought QA covered that" happen.

- [ ] All checkpoints implemented; **acceptance criteria met**
- [ ] Full suite green (`php artisan test`); coverage checked, new branches/edge cases covered
- [ ] **(Bug)** a test that reproduces the original bug now passes
- [ ] Self-review done; `review_diff` clean (HIGH/MEDIUM fixed, or `@ai-review-ignore: <reason>`)
- [ ] **PR raised and approved** (Crown AI review bot + human); merged
- [ ] Security pass done (`rules/security.md`) — no unparameterised SQL, unsafe shell, missing
      auth, or secrets in the diff
- [ ] Feature flag in place if the change qualified (default off, `else` = old path)
- [ ] No new hardcoded paths / `env()` in app code (Crown standards)
- [ ] **QA passed** on the non-prod namespace
- [ ] Jira at the correct status (with my accept); estimate recorded
- [ ] The **"why" captured** where it'll be found later (code comment / Confluence / `remember()`)
- [ ] **Deployment + rollback plan** agreed (`rules/deployment.md`)
