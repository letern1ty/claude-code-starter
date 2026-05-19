# Skills Guide

A **skill** is a reusable, on-demand instruction set. Claude reads every skill's
`name` + `description` up front, and pulls in the full body only when the
description matches what you're doing. Think of skills as "expertise modules"
Claude loads just-in-time.

## Anatomy

```
my-skill/
├── SKILL.md          # required
├── references/       # optional — docs the skill reads on demand
│   └── deep-dive.md
└── scripts/          # optional — helpers the skill runs
    └── helper.sh
```

### SKILL.md frontmatter

```yaml
---
name: my-skill
description: One sentence describing WHEN to use this skill. Include concrete
             trigger words and situations.
---
```

| Field | Rule |
|-------|------|
| `name` | kebab-case, matches the folder name |
| `description` | The matcher. Specific > clever. Name trigger phrases. |

The body (everything after the frontmatter) is the actual instruction set. It
only enters context when the skill fires, so it can be as long as it needs to be.

## Writing a good `description`

This is the whole game. Claude decides whether to load a skill from its
description alone.

❌ `description: Helps with documentation.`
✅ `description: Use when the user asks to write release notes, generate a changelog, or runs /changelog. Produces a categorized changelog from git history.`

Rules of thumb:
- Lead with **"Use when…"**
- Name **trigger phrases** the user might say
- Name **slash commands** if the skill is invocable as one
- State what it **produces**

## Where skills live

| Location | Scope | Travels via |
|----------|-------|-------------|
| `~/.claude/skills/<name>/` | Personal, all projects on this machine | Manual copy / dotfiles repo |
| `<project>/.claude/skills/<name>/` | Project | git (with the repo) |
| Plugin package | Wherever the plugin is installed | Marketplace |

> ⚠️ If a personal skill is a **symlink** (e.g. `~/.claude/skills/foo -> ~/elsewhere/foo`),
> copying `~/.claude/skills/` alone copies a dangling link. Copy the link target too.

## Creating a new skill

1. Copy the example:
   ```bash
   cp -r skills/hello-world ~/.claude/skills/my-skill
   ```
2. Edit `SKILL.md`:
   - Rename `name:` to `my-skill`
   - Rewrite `description:` (see above — this matters most)
   - Replace the body with your instructions
3. Restart Claude Code (or open `/skills`) so it's picked up.
4. Test: start a task that should trigger it, confirm Claude announces it.

## Project skills + this repo

The `skills/` directory in this repo holds **shareable example skills**. To make
one of your own skills public, drop it here, scrub anything private, and it ships
with the repo. To make it active on a machine, `install.sh` symlinks it (or copy
it) into `~/.claude/skills/`.

## Anti-patterns

- **Kitchen-sink skill** — one giant skill for everything. Split by trigger.
- **Vague description** — it never fires. Be concrete.
- **Secrets in the body** — skills can end up in a public repo; treat them like code.
- **Machine paths in scripts** — keep helper scripts relative / portable.
