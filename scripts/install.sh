#!/usr/bin/env bash
#
# install.sh — apply the starter-kit templates to ~/.claude
#
#   ./scripts/install.sh            apply (backs up existing config first)
#   ./scripts/install.sh --dry-run  show what would happen, change nothing
#
set -euo pipefail

DRY_RUN=0
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=1

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLAUDE_DIR="${HOME}/.claude"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="${HOME}/.claude.backup.${STAMP}"

say()  { printf '  %s\n' "$*"; }
step() { printf '\n\033[1m%s\033[0m\n' "$*"; }
run()  { if [[ $DRY_RUN -eq 1 ]]; then say "[dry-run] $*"; else eval "$*"; fi; }

step "Claude Code Starter Kit — installer"
[[ $DRY_RUN -eq 1 ]] && say "(dry-run: nothing will be written)"
say "repo:   ${REPO_DIR}"
say "target: ${CLAUDE_DIR}"

# ── 1. Backup existing config ────────────────────────────────────
step "1. Back up existing ~/.claude"
if [[ -d "$CLAUDE_DIR" ]]; then
  run "cp -R '${CLAUDE_DIR}' '${BACKUP_DIR}'"
  say "backed up to ${BACKUP_DIR}"
else
  run "mkdir -p '${CLAUDE_DIR}'"
  say "no existing ~/.claude — created fresh"
fi

# ── 2. settings.json ─────────────────────────────────────────────
step "2. Install settings.json"
if [[ -f "${CLAUDE_DIR}/settings.json" ]]; then
  say "settings.json already exists — left untouched (backup has the old one)"
  say "review templates/settings.json and merge by hand if needed"
else
  run "cp '${REPO_DIR}/templates/settings.json' '${CLAUDE_DIR}/settings.json'"
  say "installed templates/settings.json"
fi

# ── 3. CLAUDE.md ─────────────────────────────────────────────────
step "3. Install global CLAUDE.md"
if [[ -f "${CLAUDE_DIR}/CLAUDE.md" ]]; then
  say "CLAUDE.md already exists — left untouched"
else
  run "cp '${REPO_DIR}/templates/CLAUDE.md.example' '${CLAUDE_DIR}/CLAUDE.md'"
  say "installed templates/CLAUDE.md.example -> CLAUDE.md"
fi

# ── 4. Skills ────────────────────────────────────────────────────
step "4. Link example skills"
run "mkdir -p '${CLAUDE_DIR}/skills'"
if [[ -d "${REPO_DIR}/skills" ]]; then
  for skill in "${REPO_DIR}"/skills/*/; do
    [[ -d "$skill" ]] || continue
    name="$(basename "$skill")"
    dest="${CLAUDE_DIR}/skills/${name}"
    if [[ -e "$dest" ]]; then
      say "skill '${name}' already present — skipped"
    else
      run "ln -s '${skill%/}' '${dest}'"
      say "linked skill '${name}'"
    fi
  done
fi

# ── Done ─────────────────────────────────────────────────────────
step "Done."
cat <<EOF

  Next steps (these files are git-ignored — keep secrets here):

    cp templates/.mcp.json.example           ~/.claude/.mcp.json
    cp templates/settings.local.json.example ~/.claude/settings.local.json
    \$EDITOR ~/.claude/.mcp.json               # real tokens / \${ENV_VAR}
    \$EDITOR ~/.claude/settings.local.json     # this machine's paths

  Then install any CLI tools your hooks need, and restart Claude Code.
EOF
[[ $DRY_RUN -eq 1 ]] && say "" && say "(dry-run complete — re-run without --dry-run to apply)"
