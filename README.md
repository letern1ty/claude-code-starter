<h1 align="center">Claude Code Starter Kit</h1>

<p align="center">
  <b>A batteries-included starter kit for <a href="https://claude.com/claude-code">Claude Code</a></b><br>
  Opinionated settings · hooks · skills · MCP · painless multi-machine sync
</p>

<p align="center">
  <img alt="License" src="https://img.shields.io/badge/license-MIT-blue.svg">
  <img alt="Claude Code" src="https://img.shields.io/badge/Claude%20Code-ready-7C3AED">
  <img alt="Platform" src="https://img.shields.io/badge/platform-macOS%20%7C%20Linux%20%7C%20WSL-lightgrey">
  <img alt="PRs Welcome" src="https://img.shields.io/badge/PRs-welcome-brightgreen.svg">
  <img alt="Shell" src="https://img.shields.io/badge/shell-bash%20%7C%20zsh-89e051">
</p>

<p align="center">
  <a href="#-quick-start">Quick Start</a> ·
  <a href="#-whats-inside">What's Inside</a> ·
  <a href="#-multi-machine-sync">Multi-Machine Sync</a> ·
  <a href="docs/">Docs</a> ·
  <a href="README.zh-CN.md">中文文档</a>
</p>

---

## 🎬 Demo

One command backs up your current config and applies the templates — with a
`--dry-run` so you can see exactly what it does first:

```console
$ ./scripts/install.sh --dry-run
  (dry-run: nothing will be written)

1. Back up existing ~/.claude
  [dry-run] cp -R ~/.claude ~/.claude.backup.20260519-101500

2. Install settings.json
  [dry-run] installed templates/settings.json

3. Install global CLAUDE.md
  [dry-run] installed templates/CLAUDE.md.example -> CLAUDE.md

4. Link example skills
  [dry-run] linked skill 'hello-world'

Done.
  Next steps (git-ignored — keep secrets here):
    cp templates/.mcp.json.example ~/.claude/.mcp.json
    ...
  (dry-run complete — re-run without --dry-run to apply)
```

<!-- Want an animated GIF here? Install vhs (`brew install vhs`), run
     `vhs docs/demo.tape`, then add:  ![demo](docs/demo.gif)  above. -->

## Why this exists

You set up Claude Code just right — a tuned `settings.json`, a few hooks, custom skills, an MCP server or two. Then you get a new laptop, or a teammate asks "how do I get your setup?", and you realize all that config lives in scattered files under `~/.claude/` with **machine-specific paths and secrets baked in**.

**Claude Code Starter Kit** is a clean, documented, security-first template for that config. Fork it, drop in your own values, and your Claude Code setup becomes a portable, version-controlled, shareable thing.

> New to Claude Code config? This repo doubles as a **guided tour** of how `settings.json`, hooks, skills, and MCP actually fit together — every template ships with a matching doc.

## ✨ Features

- 🧩 **Settings templates** — a sane, commented-by-doc `settings.json` baseline you can grow into
- 🪝 **Hooks cookbook** — copy-paste recipes for auto-format, command logging, test gating, and more
- 🛠️ **Skill scaffolding** — a working example skill plus a guide to authoring your own
- 🔌 **MCP setup** — `.mcp.json` template with **zero secrets** (env-var placeholders only)
- 💻 **Multi-machine sync** — a full migration guide + scripts so a new machine takes minutes, not hours
- 🔒 **Security-first** — a `.gitignore` engineered to make leaking a token *hard*
- 📚 **Docs for everything** — five focused guides, no hand-waving

## 🚀 Quick Start

```bash
# 1. Use this template (click "Use this template" on GitHub) or clone it
git clone https://github.com/letern1ty/claude-code-starter.git
cd claude-code-starter

# 2. Preview what the installer would do — no changes made
./scripts/install.sh --dry-run

# 3. Install: backs up your existing ~/.claude config, then applies the templates
./scripts/install.sh

# 4. Add your secrets locally (these files are git-ignored, never committed)
cp templates/.mcp.json.example ~/.claude/.mcp.json
$EDITOR ~/.claude/.mcp.json        # fill in real tokens here

# 5. Restart Claude Code
```

That's it. Plugins listed in `settings.json` reinstall themselves from their marketplaces on first launch.

## 📂 Repo layout

```
claude-code-starter/
├── README.md                     # you are here
├── README.zh-CN.md               # 中文版
├── LICENSE                       # MIT
├── CONTRIBUTING.md
├── .gitignore                    # the security backbone — read it
├── .editorconfig
├── templates/                    # drop-in config, sanitized
│   ├── settings.json             # global settings baseline
│   ├── settings.local.json.example
│   ├── .mcp.json.example         # MCP servers, env-var placeholders only
│   └── CLAUDE.md.example         # global instructions
├── skills/
│   ├── hello-world/              # a working example skill
│   │   └── SKILL.md
│   └── platform-ui/              # shadcn + Tailwind v4 greenfield platform workflow
│       ├── SKILL.md
│       ├── references/           # design tokens · component map · registry guide
│       └── assets/               # quality checklist
├── scripts/
│   ├── install.sh                # bootstrap a machine (with --dry-run)
│   └── backup.sh                 # snapshot ~/.claude safely
└── docs/
    ├── settings-reference.md     # every settings.json field that matters
    ├── hooks-guide.md            # hooks explained + a recipe book
    ├── skills-guide.md           # how skills work, how to write one
    ├── mcp-guide.md              # MCP servers, safely
    ├── migration-guide.md        # move your setup to a new machine
    └── faq.md
```

## 🧩 Skills

| Skill | What it does | Invoke |
| --- | --- | --- |
| `hello-world` | Minimal example skill — a template for authoring your own | `/hello-world` |
| `platform-ui` | Greenfield platform development workflow on shadcn/ui + Tailwind CSS v4: input contract, applicability detection (auto-exits on antd/MUI legacy projects), staged P0–P6 pipeline, registry guide with auth fallback, Radix Colors token mapping, PR-ready quality checklist | `/platform-ui <your platform brief>` |

## 🧰 What's inside

### Settings (`templates/settings.json`)
A minimal, opinionated baseline: model selection, theme, permission scaffolding, an empty hooks block ready to fill. Every field is explained in **[docs/settings-reference.md](docs/settings-reference.md)**.

### Hooks (`docs/hooks-guide.md`)
Hooks run commands at lifecycle events (`PreToolUse`, `PostToolUse`, `Stop`, …). The guide ships ready-to-paste recipes:
- Auto-format files after `Write`/`Edit`
- Log every Bash command
- Block commits when tests fail
- Desktop notification when Claude finishes

### Skills (`skills/hello-world/`)
A skill is a folder with a `SKILL.md`. The example is fully working; **[docs/skills-guide.md](docs/skills-guide.md)** covers the frontmatter format, when skills load, and how to scaffold your own.

### MCP (`templates/.mcp.json.example`)
Model Context Protocol servers extend Claude with external tools. The template uses **`${ENV_VAR}` placeholders only** — no real credentials ever touch the repo. See **[docs/mcp-guide.md](docs/mcp-guide.md)**.

## 💻 Multi-machine sync

The whole reason this repo is shaped like a dotfiles repo. The flow:

1. Fork → put your real (sanitized) config in `templates/`
2. New machine: `git clone` → `./scripts/install.sh`
3. Add machine-local secrets (`.mcp.json`, `settings.local.json`) — git-ignored
4. `brew install` any CLI tools your hooks depend on
5. Log in to Claude Code

Full walkthrough, including what does **not** travel (auth, session history, caches), is in **[docs/migration-guide.md](docs/migration-guide.md)**.

## 🔒 Security

This kit assumes the repo will be **public**. Three rules are baked in:

1. **Secrets never get template'd.** `.mcp.json`, `settings.local.json`, `*.credentials*`, `.env` are all in `.gitignore`. Real values live only in `*.example` companions or on-machine.
2. **No machine-specific absolute paths** in committed templates (e.g. a hardcoded `node` path). The migration guide flags every place this bites.
3. **`scripts/install.sh` backs up before it writes.** Your existing `~/.claude` is snapshotted to `~/.claude.backup.<timestamp>` first.

> ⚠️ Before your first push: run `git grep -nE '(sk-|figd_|ghp_|xox|AKIA)'` to catch a stray token. If you ever committed a secret, **rotate it** — git history is forever.

## 📚 Docs

| Guide | What it covers |
|-------|----------------|
| [settings-reference.md](docs/settings-reference.md) | Every `settings.json` field worth knowing |
| [hooks-guide.md](docs/hooks-guide.md) | Hook events, structure, and a recipe book |
| [skills-guide.md](docs/skills-guide.md) | Skill anatomy and authoring |
| [mcp-guide.md](docs/mcp-guide.md) | MCP servers without leaking credentials |
| [migration-guide.md](docs/migration-guide.md) | Moving your setup to a new machine |
| [faq.md](docs/faq.md) | Common questions |

## 🤝 Contributing

Hook recipes, skill examples, and platform fixes are all welcome. See **[CONTRIBUTING.md](CONTRIBUTING.md)**.

## 📄 License

[MIT](LICENSE) — use it, fork it, ship it.

## ⭐ Star History

If this saved you some setup pain, a star helps others find it.

<a href="https://star-history.com/#letern1ty/claude-code-starter&Date">
  <img src="https://api.star-history.com/svg?repos=letern1ty/claude-code-starter&type=Date" alt="Star History Chart" width="600">
</a>

---

<p align="center"><sub>Not affiliated with Anthropic. "Claude" and "Claude Code" are trademarks of Anthropic.</sub></p>
