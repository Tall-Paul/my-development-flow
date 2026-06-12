#!/usr/bin/env bash
# WSL/Linux operating-mode injector (Node-free — uses python3).
#
# UserPromptSubmit hook: reads ../operating-mode.md from this repo and returns it to Claude
# as additionalContext, so the control-&-checkpoints workflow applies on every message in a
# Linux/WSL Claude Code session. Linux counterpart of inject-my-flow.cjs (which needs Node).
#
# Fails open: emits nothing on any error and never blocks the prompt.

event="${1:-UserPromptSubmit}"
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
file="$dir/../operating-mode.md"
[ -s "$file" ] || exit 0

python3 - "$event" "$file" <<'PY' 2>/dev/null
import json, sys
event, path = sys.argv[1], sys.argv[2]
try:
    text = open(path, encoding="utf-8").read().strip()
    if text:
        print(json.dumps({"hookSpecificOutput": {"hookEventName": event, "additionalContext": text}}))
except Exception:
    pass
PY
exit 0
