# my-development-flow

My personal development workflow, as code. Version-controlled here, edited in place,
and integrated live into Claude Code on this machine. This is **mine** — control &
checkpoints, built from how I actually work, not a framework's defaults.

## What it does

Makes Claude follow *my* process: read it before touching anything, stop at my gates,
never run ahead. Two workflows:

- **Ticket** (specced Jira work) — estimate → readiness gate → build by checkpoints →
  promote to QA (cloned-DB namespace) → QA loop → deploy.
- **Project** (broad work) — iterative stakeholder ↔ developer discovery, then the same
  build → test → QA → deploy core with looser gates.

Full definitions live in `claude/skills/my-flow/`.

## Layout

```
claude/                       # mirrors ~/.claude — integrated via junctions / hook
  operating-mode.md           # my always-on directive (control & checkpoints)
  hooks/inject-my-flow.cjs    # feeds operating-mode.md to Claude each turn
  skills/my-flow/
    SKILL.md                  # index: which flow applies + my core rules
    workflows/ticket.md
    workflows/project.md
    workflows/investigate.md   # read-only pre-flight triage: pick up or not
    rules/                    # one file per concern (see SKILL.md index): grill-me, readiness-gate,
                              #   checkpoints, estimating, version-control, security,
                              #   change-review, review-and-pr, qa-deployment, deployment, jira,
                              #   requirement-changes, knowledge-capture, definition-of-done
  commands/                   # /myflow:investigate, /myflow:ticket, /myflow:project, /myflow:grill, /myflow:review
link.ps1                      # one-time: junctions the above into ~/.claude (no admin needed)
```

## Integrate it (one-time, no admin)

```powershell
pwsh -File link.ps1
```

This creates **directory junctions** (`~/.claude/skills/my-flow`, `~/.claude/commands/myflow`)
pointing at this repo, and repoints the `UserPromptSubmit` hook at
`claude/hooks/inject-my-flow.cjs`. After that, **editing any file in this repo is live** —
no re-sync. Restart Claude Code or open `/hooks` once for the hook change to take effect.

## How it relates to the Crown setup

- This is my **primary** operating mode. It supersedes the earlier "seamless / runs-ahead"
  Crown directive — I want control & checkpoints.
- The `crown-engineering` skill stays installed and is applied **by reference** when I'm in
  a Crown app repo (Engineering Commandments, feature flags, Genus cautions, Crown MCP).
  My flow points at it; it isn't duplicated here.

## Evolving it

The workflow isn't concrete. To change how I work: edit the relevant file under
`claude/skills/my-flow/` (or `operating-mode.md` for global behaviour), commit, done —
it's already live via the junction. Add a new rule by dropping a `rules/<topic>.md` and
referencing it from `SKILL.md`.
