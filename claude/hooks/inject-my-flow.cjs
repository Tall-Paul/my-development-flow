#!/usr/bin/env node
// my-development-flow operating-mode injector.
//
// UserPromptSubmit hook: reads ../operating-mode.md from THIS repo and returns it to
// Claude as additionalContext, so my personal control-&-checkpoints workflow applies
// on every message. Because it reads straight from the repo, edits to operating-mode.md
// are live with no re-sync.
//
// Fails open: if the file is missing/unreadable it emits nothing and never blocks a prompt.

const fs = require('fs');
const path = require('path');

try {
  const event = process.argv[2] || 'UserPromptSubmit';
  const file = path.join(__dirname, '..', 'operating-mode.md');
  const text = fs.readFileSync(file, 'utf8').trim();
  if (!text) process.exit(0);
  process.stdout.write(
    JSON.stringify({
      hookSpecificOutput: { hookEventName: event, additionalContext: text },
    })
  );
} catch (err) {
  process.exit(0);
}
