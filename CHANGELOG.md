# Changelog

All notable changes to this project are documented here.
Format follows [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

### Added
- `skills/platform-ui/` — shadcn/ui + Tailwind CSS v4 greenfield platform
  development workflow: input contract, applicability detection (exits on
  antd/MUI legacy projects), P0-P6 staged pipeline, registry guide with
  auth fallback, Radix Colors token mapping, quality checklist.

## [1.0.0] — 2026-05-19

### Added
- Initial release.
- `templates/` — sanitized `settings.json`, `.mcp.json.example`,
  `settings.local.json.example`, `CLAUDE.md.example`.
- `skills/hello-world/` — example skill skeleton.
- `scripts/install.sh` — bootstrap installer with `--dry-run` and auto-backup.
- `scripts/backup.sh` — safe `~/.claude` snapshot (excludes caches & secrets).
- Docs: settings reference, hooks guide, skills guide, MCP guide,
  migration guide, FAQ.
- Security-first `.gitignore`.
- English + 中文 README.
