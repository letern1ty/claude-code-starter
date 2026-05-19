# MCP Guide

**Model Context Protocol (MCP)** servers extend Claude Code with external tools —
design files, databases, issue trackers, your own services. They are configured
in `.mcp.json`.

## Where `.mcp.json` lives

| Path | Scope |
|------|-------|
| `~/.claude/.mcp.json` | User — all projects |
| `<project>/.mcp.json` | Project — committed for the team |

## Two server types

### stdio (local subprocess)

Claude launches the server as a child process:

```json
{
  "mcpServers": {
    "figma": {
      "command": "npx",
      "args": ["-y", "@anthropic/figma-mcp-server"],
      "env": { "FIGMA_ACCESS_TOKEN": "${FIGMA_ACCESS_TOKEN}" }
    }
  }
}
```

### http (remote)

Claude connects over HTTP/SSE:

```json
{
  "mcpServers": {
    "example-remote": {
      "type": "http",
      "url": "https://mcp.example.com/sse",
      "headers": { "Authorization": "Bearer ${EXAMPLE_MCP_TOKEN}" }
    }
  }
}
```

## 🔒 Secrets — the one rule

**Never hardcode a token in `.mcp.json`.** Use `${ENV_VAR}` placeholders and
export the real value in your shell profile:

```bash
# ~/.zshrc or ~/.bashrc
export FIGMA_ACCESS_TOKEN="figd_xxxxxxxxxxxx"
export EXAMPLE_MCP_TOKEN="xxxxxxxxxxxx"
```

This repo's `.gitignore` excludes `.mcp.json` entirely — only the
`templates/.mcp.json.example` (placeholders, no real values) is committed.

> If you ever committed a real token: **rotate it immediately**. Removing it from
> the latest commit does not remove it from git history.

## Approving servers

Project `.mcp.json` servers require approval before they run. Control this in
`settings.json`:

```json
{
  "enableAllProjectMcpServers": true,
  "enabledMcpjsonServers": ["figma"],
  "disabledMcpjsonServers": ["untrusted-server"]
}
```

## Migrating MCP to a new machine

1. Copy `templates/.mcp.json.example` → `~/.claude/.mcp.json`
2. Fill in real values **or** keep `${ENV_VAR}` and set the vars in your shell profile
3. Re-run any auth flow the server needs (`.mcp.json` auth caches are machine-local
   and do not transfer)
4. Restart Claude Code

## Troubleshooting

| Symptom | Likely cause |
|---------|--------------|
| Server tools don't appear | Not approved — check `enabledMcpjsonServers` |
| Auth errors | `${ENV_VAR}` not exported in the shell that launched Claude Code |
| `command not found` | `npx`/runtime not on `PATH`; stdio servers inherit your shell `PATH` |
| Works in terminal, not in Claude | Claude Code launched from a GUI may have a different `PATH` |
