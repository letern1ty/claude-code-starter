# Contributing

Thanks for considering a contribution! This repo stays useful by collecting
**generic, shareable** Claude Code config — never anyone's private setup.

## What's welcome

- 🪝 **Hook recipes** — add to `docs/hooks-guide.md`
- 🛠️ **Example skills** — a new folder under `skills/`
- 🔌 **MCP examples** — generic server configs (placeholders only)
- 📝 **Docs** — fixes, clarifications, new guides
- 🐛 **Platform fixes** — macOS / Linux / WSL quirks

## Ground rules

1. **No secrets.** No real tokens, keys, or credentials — placeholders only.
2. **No machine-specific paths.** No `/Users/<name>/...`, no hardcoded versions.
3. **No private/company content.** Skills tied to internal systems don't belong here.
4. **Templates stay sanitized.** Anything in `templates/` must be safe to publish as-is.

## Before you open a PR

```bash
# Catch stray secrets
git grep -nE '(sk-|figd_|ghp_|xox[bp]-|AKIA[0-9A-Z]{16})' && echo "FOUND — fix before PR"

# Validate JSON templates
for f in templates/*.json; do jq empty "$f" && echo "OK $f"; done
```

## Adding an example skill

1. Create `skills/<your-skill>/SKILL.md` (copy `skills/hello-world/` as a base).
2. Write a specific, trigger-rich `description`.
3. Keep it generic and self-contained.
4. Mention it in the README's "What's inside" if it's notable.

## Style

- Markdown, wrapped sensibly, follows `.editorconfig`.
- Shell scripts: `bash`, `set -euo pipefail`, work on macOS + Linux.
- Keep docs concrete — every sentence should teach something.
