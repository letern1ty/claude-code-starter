# settings.json Reference

Claude Code reads settings from several files, merged in order — **later overrides earlier**:

| File | Scope | Commit to git? |
|------|-------|----------------|
| `~/.claude/settings.json` | User — all projects | ✅ (shared baseline) |
| `<project>/.claude/settings.json` | Project — team-wide | ✅ |
| `<project>/.claude/settings.local.json` | Project — personal | ❌ git-ignored |

> Add `"$schema": "https://json.schemastore.org/claude-code-settings.json"` to the
> top of any settings file to get autocomplete and validation in your editor.

## Fields you'll actually use

### `model`
The default model for sessions.

```json
"model": "opus"
```

Accepts a family alias (`"opus"`, `"sonnet"`, `"haiku"`) or a full model ID
(`"claude-opus-4-7"`). The alias is more portable across versions — prefer it
unless you need to pin.

### `theme`
```json
"theme": "auto"
```
`auto` · `dark` · `light` · `light-daltonized` · `dark-daltonized` · `dark-ansi` · `light-ansi`.

### `permissions`
Controls which tool calls run without a prompt.

```json
"permissions": {
  "allow": ["Bash(git *)", "Read", "Edit(src/**)"],
  "deny":  ["Bash(rm -rf *)"],
  "ask":   ["Write(/etc/**)"],
  "defaultMode": "default"
}
```

Rule syntax:
- `"Read"` — the whole tool, any input
- `"Bash(git *)"` — prefix wildcard: matches `git`, `git status`, `git commit …`
- `"Bash(npm run test)"` — exact match

`defaultMode`: `default` · `plan` · `acceptEdits` · `dontAsk`.

### `enabledPlugins`
Plugins to load, by `plugin-id@marketplace-id`.

```json
"enabledPlugins": {
  "superpowers@claude-plugins-official": true
}
```

On a fresh machine, Claude Code reinstalls these automatically from their
marketplaces — you do **not** copy the `plugins/` cache directory.

### `extraKnownMarketplaces`
Registers marketplaces so `enabledPlugins` can resolve.

```json
"extraKnownMarketplaces": {
  "my-marketplace": {
    "source": { "source": "github", "repo": "owner/repo" }
  }
}
```

### `hooks`
Commands run at lifecycle events. Full treatment in **[hooks-guide.md](hooks-guide.md)**.

```json
"hooks": {
  "PreToolUse": [
    { "matcher": "Bash",
      "hooks": [{ "type": "command", "command": "my-command" }] }
  ]
}
```

### `statusLine`
Custom status line.

```json
"statusLine": { "type": "command", "command": "node /path/statusline.mjs" }
```

⚠️ **This one almost always contains a machine-specific absolute path.** Keep it
in `settings.local.json`, not the shared `settings.json` — see the migration guide.

### `env`
Environment variables for every session.

```json
"env": { "SOME_FLAG": "true" }
```

⚠️ Do not put secrets here if the file is committed.

### `includeCoAuthoredBy`
Whether commits/PRs get the `Co-Authored-By: Claude` trailer. `true` by default.

### Other handy fields
| Field | Purpose |
|-------|---------|
| `cleanupPeriodDays` | Days to keep chat transcripts (default 30) |
| `language` | Preferred response language, e.g. `"japanese"` |
| `alwaysThinkingEnabled` | Toggle extended thinking |
| `autoCompactEnabled` | Auto-compact when context fills |
| `outputStyle` | Assistant output style |

## Portability checklist

Before committing a `settings.json` to a public repo:

- [ ] No absolute paths (`/Users/<name>/...`, `/home/<name>/...`)
- [ ] No secrets in `env`
- [ ] `statusLine` / machine-specific bits moved to `settings.local.json`
- [ ] `model` uses an alias, not a pinned ID (unless intentional)
