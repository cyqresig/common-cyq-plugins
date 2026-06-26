---
name: codex-mcp-integration
description: Use this skill when adding or reviewing MCP support in a Codex plugin, including `.mcp.json`, `mcpServers` in `.codex-plugin/plugin.json`, stdio or HTTP server config, env vars, and this repository's launcher-based plugin enablement behavior.
---

# Codex MCP Integration

Use this workflow when a Codex plugin exposes MCP servers.

## Plugin Files

Place `.mcp.json` at the plugin root:

```json
{
  "mcpServers": {
    "server-name": {
      "command": "npx",
      "args": ["-y", "package-name@latest"],
      "startup_timeout_sec": 30
    }
  }
}
```

Reference it from `.codex-plugin/plugin.json`:

```json
{
  "name": "plugin-name",
  "mcpServers": "./.mcp.json"
}
```

Rules:

- `mcpServers` in the manifest is a string path.
- `.mcp.json` contains a top-level `mcpServers` object.
- Use stable server names because Codex exposes them as `[mcp_servers.<name>]`.
- Use `env_vars` for credentials or dynamic environment values that should be read from the launcher or shell environment.
- Document required env vars in the plugin root README.
- Do not use plain `"${VAR}"` values in `env`, `args`, or `url`; Codex should not be relied on to expand them. Shell parameter expansion inside a `bash -lc` wrapping command is acceptable because the shell expands it at process start. Dynamic HTTP URLs should have a static default in `.mcp.json` and an optional launcher `-c mcp_servers.<name>.url=...` override.

## Server Shapes

Local stdio server:

```json
{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"],
      "startup_timeout_sec": 30
    }
  }
}
```

Stdio server with a secret forwarded from the local environment:

```json
{
  "mcpServers": {
    "exa-web-search": {
      "command": "npx",
      "args": ["-y", "exa-mcp-server"],
      "env_vars": ["EXA_API_KEY"]
    }
  }
}
```

Stdio server with a dynamic argument:

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "bash",
      "args": ["-lc", "exec npx -y @modelcontextprotocol/server-filesystem \"${CYQ_FILESYSTEM_ROOT:?Missing CYQ_FILESYSTEM_ROOT}\""],
      "env_vars": ["CYQ_FILESYSTEM_ROOT"]
    }
  }
}
```

Remote HTTP server:

```json
{
  "mcpServers": {
    "exa": {
      "type": "http",
      "url": "https://mcp.exa.ai/mcp"
    }
  }
}
```

Use the server's current official docs for exact package names and auth requirements. If the HTTP URL needs to vary by workspace, keep a safe default URL in `.mcp.json` and override it from the generated launcher when the related environment variable is set.

## Repository-Specific Sync Rule

In `plugins/common-cyq-plugins`, plugin enablement is done by `plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-plugin-launcher.sh`. The generated workspace launcher `.codex/config.toml.plugin.sh` loads `.codex/config.toml.plugin.env`, exports dynamic values, and starts Codex with `-c 'plugins."<plugin>@<marketplace>".enabled=true'`.

When adding an MCP plugin here:

1. Add `.mcp.json` to the plugin root.
2. Add `"mcpServers": "./.mcp.json"` to the plugin manifest.
3. Add the plugin name to `ENABLE_PLUGINS` in `sync-codex-plugin-launcher.sh` if it should be active by default.
4. Keep disabled or expensive MCPs out of `ENABLE_PLUGINS` unless the user asked to enable them.
5. Run the setup script in a temporary workspace and inspect the generated `.codex/config.toml.plugin.sh`.

For `CYQ_FILESYSTEM_ROOT`, the launcher sets a default of the workspace root before starting Codex.

## Validation Checklist

- Manifest `mcpServers` points to `./.mcp.json`.
- `.mcp.json` is valid JSON.
- Each server has either `command` or `url`.
- HTTP servers declare `type = "http"` when needed.
- Required env vars are documented and not hardcoded.
- Secret and dynamic env values use `env_vars`.
- Dynamic command arguments use a shell wrapping layer.
- Dynamic HTTP URLs use a static default plus a launcher override when needed.
- `.mcp.json` does not use plain `"${VAR}"` values that rely on Codex expansion.
- Launcher sync is idempotent and does not overwrite other marketplace blocks.
