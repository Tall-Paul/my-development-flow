#!/usr/bin/env bash
# link.sh — integrate my-development-flow into a Linux/WSL Claude Code config (~/.claude).
#
# Linux counterpart of link.ps1. Symlinks the skill + commands into ~/.claude (symlinks work
# freely on Linux — no admin) and adds the UserPromptSubmit hook pointing at the Node-free
# injector. Idempotent; backs up settings.json before touching it.
#
#   bash link.sh

set -e
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
claude="$HOME/.claude"
mkdir -p "$claude/skills" "$claude/commands"

link_dir() { # $1 = link path, $2 = target
  local link="$1" target="$2"
  [ -e "$target" ] || { echo "  target missing: $target" >&2; exit 1; }
  if [ -L "$link" ]; then rm -f "$link"
  elif [ -e "$link" ]; then echo "  refusing to replace real path: $link (move it first)" >&2; exit 1; fi
  ln -s "$target" "$link"
  echo "  symlink  $link -> $target"
}

echo "Integrating my-development-flow (WSL/Linux)..."
link_dir "$claude/skills/my-flow"   "$repo/claude/skills/my-flow"
link_dir "$claude/commands/myflow"  "$repo/claude/commands"

settings="$claude/settings.json"
cmd="bash \"$repo/claude/hooks/inject-my-flow.sh\" UserPromptSubmit"
if [ -f "$settings" ]; then
  cp "$settings" "$settings.bak"
  python3 - "$settings" "$cmd" <<'PY'
import json, sys
p, cmd = sys.argv[1], sys.argv[2]
try:
    d = json.load(open(p))
except Exception:
    d = {}
d.setdefault("hooks", {})
d["hooks"]["UserPromptSubmit"] = [{"hooks": [{"type": "command", "command": cmd, "timeout": 5}]}]
json.dump(d, open(p, "w"), indent=2)
print("  hook     UserPromptSubmit -> inject-my-flow.sh (backup: settings.json.bak)")
PY
else
  echo "  WARNING: $settings not found — create it or add the hook manually." >&2
fi

echo "Done. Restart the WSL Claude Code session (or open /hooks) to pick up the hook."
echo "Edits in this repo are live via the symlinks above."
