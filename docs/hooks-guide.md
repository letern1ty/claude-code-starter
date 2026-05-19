# Hooks Guide

Hooks run a command (or prompt, or agent) at a specific point in Claude Code's
lifecycle. They are the mechanism behind "do X automatically whenever Y happens" —
memory and instructions can't trigger automated actions, hooks can.

## Structure

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          { "type": "command", "command": "your-command", "timeout": 30 }
        ]
      }
    ]
  }
}
```

- **Event** (`PreToolUse`, …) — when it fires
- **matcher** — which tool it applies to (`Bash`, `Write`, `Edit`, `Write|Edit`, …); ignored for non-tool events
- **hooks[]** — what to run

## Events

| Event | Fires | Can block? |
|-------|-------|------------|
| `PreToolUse` | Before a tool runs | Yes |
| `PostToolUse` | After a tool succeeds | — |
| `PostToolUseFailure` | After a tool fails | — |
| `UserPromptSubmit` | When you submit a prompt | Yes |
| `Stop` | When Claude finishes a turn | Yes |
| `SessionStart` | When a session starts | — |
| `PreCompact` / `PostCompact` | Around context compaction | — |
| `Notification` | On a notification | — |

## Hook input

The hook receives a JSON object on **stdin**:

```json
{
  "session_id": "abc123",
  "tool_name": "Write",
  "tool_input": { "file_path": "/path/to/file", "content": "..." },
  "tool_response": { "success": true }
}
```

Parse it with `jq`. Extract values **safely** — quote them, don't `xargs`:

```bash
jq -r '.tool_input.file_path' | { read -r f; do-something "$f"; }
```

## Hook output

A hook can stay silent (exit 0) or return JSON to influence behavior:

```json
{ "systemMessage": "Shown to the user",
  "continue": false,
  "stopReason": "Why it was blocked" }
```

For `PreToolUse`, decide allow/deny via `hookSpecificOutput.permissionDecision`.

---

## Recipe book

### 1. Auto-format files after Write/Edit

```json
{
  "hooks": {
    "PostToolUse": [{
      "matcher": "Write|Edit",
      "hooks": [{
        "type": "command",
        "command": "jq -r '.tool_response.filePath // .tool_input.file_path' | { read -r f; prettier --write \"$f\"; } 2>/dev/null || true"
      }]
    }]
  }
}
```

### 2. Log every Bash command

```json
{
  "hooks": {
    "PreToolUse": [{
      "matcher": "Bash",
      "hooks": [{
        "type": "command",
        "command": "jq -r '.tool_input.command' >> ~/.claude/bash-log.txt"
      }]
    }]
  }
}
```

### 3. Run tests after code changes

```json
{
  "hooks": {
    "PostToolUse": [{
      "matcher": "Write|Edit",
      "hooks": [{
        "type": "command",
        "command": "jq -r '.tool_input.file_path' | grep -qE '\\.(ts|js)$' && npm test || true"
      }]
    }]
  }
}
```

### 4. Desktop notification when Claude finishes (macOS)

```json
{
  "hooks": {
    "Stop": [{
      "hooks": [{
        "type": "command",
        "command": "osascript -e 'display notification \"Claude finished\" with title \"Claude Code\"'"
      }]
    }]
  }
}
```

---

## Testing a hook before you trust it

1. **Pipe-test the raw command** with a synthetic payload:
   ```bash
   echo '{"tool_name":"Bash","tool_input":{"command":"ls"}}' | <your-command>
   ```
   Check the exit code *and* the side effect.

2. **Validate the JSON shape** after editing settings:
   ```bash
   jq -e '.hooks.PreToolUse[] | select(.matcher=="Bash")' ~/.claude/settings.json
   ```
   A malformed `settings.json` silently disables **all** settings from that file.

3. **Reload.** Settings changes are not always hot-reloaded — open the `/hooks`
   menu once, or restart Claude Code.

## Gotchas

- A broken `settings.json` (bad JSON) disables every setting in it — validate.
- Hooks run in your shell; `PATH` is your login shell's `PATH`. A tool that
  works in your terminal may not be found if installed oddly.
- Wrap recipes in `2>/dev/null || true` so a hook failure never blocks your work
  (unless you *want* a blocking gate).
- `Stop` / `SessionStart` fire outside a tool turn — you can't prove they fired
  from within a turn; check a sentinel file.
