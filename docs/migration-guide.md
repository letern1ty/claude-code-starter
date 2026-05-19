# Migration Guide — Move Claude Code to a New Machine

Claude Code's config lives under `~/.claude/`. Some of it is portable, some is
machine-local, some is secret. This guide sorts every piece.

## TL;DR

Bring **`settings.json` + `skills/` + custom `commands/`**. Everything else is
either auto-regenerated, machine-specific, or a secret you should not move.

## What lives in `~/.claude/`

### Files

| Item | Bring it? | Notes |
|------|-----------|-------|
| `settings.json` | ✅ | Global settings. **Scrub machine paths** (see below). |
| `CLAUDE.md` | ✅ | Global instructions. |
| `.mcp.json` | ⚠️ sanitize | MCP servers — **contains tokens**. Use `${ENV_VAR}` placeholders. |
| `.claude.json` | ❌ | Project list + auth cache + machine state. |
| `*-cache.json`, `.last-cleanup` | ❌ | Caches / timestamps. |
| `history.jsonl` | ⬜ optional | Your input history. Cosmetic. |

### Directories

| Item | Bring it? | Notes |
|------|-----------|-------|
| `skills/` | ✅ | Personal skills. Watch for **symlinks** (see below). |
| `commands/` | ✅ | Custom slash commands. |
| `agents/` | ✅ if non-empty | Custom agents. |
| `plugins/` | ❌ | Auto-reinstalled from marketplaces in `settings.json`. |
| `projects/` | ⚠️ selective | Session transcripts (skip) + auto-memory (`projects/*/memory/`, optionally keep). Can be hundreds of MB. |
| `plans/` | ⬜ optional | Saved implementation plans. |
| `cache/`, `image-cache/`, `paste-cache/`, `file-history/`, `backups/`, `shell-snapshots/` | ❌ | Caches / runtime. |
| `sessions/`, `session-env/`, `tasks/`, `telemetry/`, `ide/` | ❌ | Runtime / telemetry. |

## Three traps

### 1. Machine-specific absolute paths in `settings.json`

`statusLine` (and sometimes a hook command) often hardcodes a path like:

```
/Users/<you>/.nvm/versions/node/v20.19.3/bin/node
```

On a new machine that path won't exist. Fix: move machine-specific bits to
`settings.local.json` (git-ignored), keep `settings.json` path-free.

### 2. Symlinked skills

A skill under `~/.claude/skills/` may be a **symlink** to somewhere else:

```bash
ls -la ~/.claude/skills/        # look for "->" entries
```

Copying `skills/` alone copies dangling links. Copy each link **target** too,
or recreate the links on the new machine.

### 3. Secrets

`.mcp.json` and `*.credentials*` hold tokens. They are in `.gitignore` for a
reason. Never push them. Transfer secrets out-of-band (password manager) or
re-create them on the new machine.

## What does NOT transfer (recreate on the new machine)

- **Login / auth** — log in to Claude Code fresh.
- **CLI tools your hooks depend on** — e.g. `brew install <tool>`.
- **MCP auth caches** — re-run each server's auth flow.
- **Session history & memory** — unless you deliberately copy `projects/*/memory/`.

## Step-by-step

```bash
# On the NEW machine:

# 1. Install Claude Code, then log in.

# 2. Clone your fork of this starter and run the installer.
git clone https://github.com/letern1ty/claude-code-starter.git
cd claude-code-starter
./scripts/install.sh

# 3. Add machine-local + secret files (git-ignored).
cp templates/.mcp.json.example          ~/.claude/.mcp.json
cp templates/settings.local.json.example ~/.claude/settings.local.json
$EDITOR ~/.claude/.mcp.json              # real tokens / ${ENV_VAR}
$EDITOR ~/.claude/settings.local.json    # this machine's node path, etc.

# 4. Install CLI tools your hooks/statusline need.
#    brew install <whatever>

# 5. Launch Claude Code — plugins reinstall from their marketplaces.
```

## Keeping it in sync long-term

Treat your fork of this repo as a dotfiles repo. After tuning config on any
machine, copy the sanitized change back into `templates/`, commit, push. Other
machines `git pull` + re-run `install.sh`.
