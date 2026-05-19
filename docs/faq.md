# FAQ

### Is this an official Anthropic project?

No. It's a community starter template. "Claude" and "Claude Code" are
trademarks of Anthropic. This repo just organizes *your* config.

### Will using this overwrite my current Claude Code setup?

`scripts/install.sh` **backs up** your existing `~/.claude` to
`~/.claude.backup.<timestamp>` before writing anything. Run it with
`--dry-run` first to see exactly what it would do.

### Do I copy the `plugins/` folder to a new machine?

No. List plugins in `settings.json` (`enabledPlugins` + `extraKnownMarketplaces`)
and Claude Code reinstalls them from their marketplaces automatically.

### My skill is a symlink — why is it broken after copying?

Copying `~/.claude/skills/` copies the link, not its target. Copy the target
directory too, or recreate the symlink. See the migration guide.

### I accidentally committed a token. Now what?

1. **Rotate the token immediately** — assume it's compromised. Removing it from
   the latest commit does not remove it from git history.
2. Then scrub history (`git filter-repo`) or, simplest, delete and recreate the repo.

### Where do machine-specific values go?

`settings.local.json` (git-ignored). The shared `settings.json` should have no
absolute paths and no secrets.

### Hooks aren't running after I edited settings.json.

Settings aren't always hot-reloaded. Open the `/hooks` menu once, or restart
Claude Code. Also validate the JSON — a malformed `settings.json` silently
disables every setting in it:

```bash
jq empty ~/.claude/settings.json && echo OK
```

### Can I use this on Windows?

The templates and docs are platform-neutral. The shell scripts target
bash/zsh — on Windows use WSL, or apply the templates manually.

### How do I add my own skills/hooks to share?

Drop skills in `skills/`, hook recipes in `docs/hooks-guide.md`, scrub anything
private, commit. See `CONTRIBUTING.md`.

### What should I *not* put in a public fork?

Company-internal skills, anything referencing internal hostnames/APIs, real
tokens, and machine paths with your username. When in doubt, leave it out.
