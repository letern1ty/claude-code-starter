#!/usr/bin/env bash
#
# backup.sh — snapshot ~/.claude into a compressed archive,
#             skipping caches, session data, secrets, and plugins.
#
#   ./scripts/backup.sh [output-dir]   (default: current directory)
#
set -euo pipefail

CLAUDE_DIR="${HOME}/.claude"
OUT_DIR="${1:-$(pwd)}"
STAMP="$(date +%Y%m%d-%H%M%S)"
ARCHIVE="${OUT_DIR}/claude-backup-${STAMP}.tar.gz"

[[ -d "$CLAUDE_DIR" ]] || { echo "No ~/.claude found — nothing to back up."; exit 1; }

# Excluded: caches, session data, plugins (reinstallable), and secrets.
EXCLUDES=(
  --exclude='./cache'
  --exclude='./*-cache'
  --exclude='./image-cache'
  --exclude='./paste-cache'
  --exclude='./file-history'
  --exclude='./shell-snapshots'
  --exclude='./backups'
  --exclude='./projects'
  --exclude='./sessions'
  --exclude='./session-env'
  --exclude='./tasks'
  --exclude='./telemetry'
  --exclude='./ide'
  --exclude='./plugins'
  --exclude='./.mcp.json'
  --exclude='./.credentials*'
  --exclude='./.claude.json'
)

printf 'Backing up %s\n' "$CLAUDE_DIR"
printf '  (excluding caches, session data, plugins, and secrets)\n'

tar -czf "$ARCHIVE" -C "$CLAUDE_DIR" "${EXCLUDES[@]}" .

SIZE="$(du -h "$ARCHIVE" | cut -f1)"
printf '\nDone: %s (%s)\n' "$ARCHIVE" "$SIZE"
printf 'Note: secrets (.mcp.json, credentials) were NOT included by design.\n'
