# Rule: Version control

How I branch and commit — clean history, every change traceable to a ticket.

## Branching
- **One branch per ticket**, cut from the app's base branch (usually `main`/`master` —
  auto-detect from `origin/HEAD`, never assume).
- Name `CT-{ticket}-{short-slug}` (e.g. `CT-2504-deadlock-retry`). Match the repo's existing
  convention if it has one.
- **Never commit directly to `main`/`master`.** If I'm on it, branch first.

## Commits
- **Commit each green checkpoint** — once the full suite passes for a checkpoint, commit it.
  Atomic: one logical change per commit.
- Message: imperative subject referencing the ticket — `CT-2504: retry deadlocked pricing writes`.
  Body explains the *why* when it isn't obvious from the diff.
- Never commit secrets, `.env`, or generated artifacts. (Crown: secrets must never enter git
  history — the only fix is rotation.)
- **No authorship trailers.** Never add `Co-Authored-By: Claude`, `🤖 Generated with Claude Code`,
  or any "Generated with" line to a commit message. The message is the change description only.
- 🚦 **Pushing is outward** — draft it and wait for my go (operating-mode).

## Hygiene
- Tidy messy local WIP before pushing; don't rewrite shared/pushed history.
- Keep planning/tooling artifacts out of the PR unless they're intended.
