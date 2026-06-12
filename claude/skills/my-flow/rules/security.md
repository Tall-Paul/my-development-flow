# Rule: Security checkpoint (pre-PR)

A focused security pass before the PR — don't rely on it being caught downstream.

- **Parameterised queries** for anything that could carry user input (no string-concatenated SQL).
- **`escapeshellarg()`** on user-controlled values in `shell_exec`/`exec` (config values and
  DB-generated integer IDs are trusted).
- **Auth middleware** on sensitive routes (`auth:synergy`); don't duplicate auth in controllers.
- **Validate** `ORDER BY` / column names that come from user input against an allowlist.
- **No secrets/tokens** in code, config, comments, or commit messages — fetch via Crown MCP
  (`get_api_tokens`).
- **Sanitise** error output on public endpoints; log real errors via `Log::error()`, don't leak
  exception detail to users.

For anything non-trivial or security-sensitive, run the **`/security-review`** skill on the
diff. Full detail lives in the `crown-engineering` security rules.
