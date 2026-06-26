# devfleet

A Claude Code plugin that exposes the Devfleet MCP server.

## Requirements

Configure the Devfleet MCP endpoint after installation through Claude Code plugin settings. The default value is `http://localhost:18801/mcp` for local development; use `https://` for non-local endpoints.

## Install from the local marketplace

First add the marketplace:

```text
/plugin marketplace add ./plugins/common-cyq-plugins
```

Then install the plugin:

```text
/plugin install devfleet@common-cyq-plugins
```

## What it configures

The plugin provides a `.mcp.json` entry named `devfleet`:

- type: `http`
- url: `${user_config.server_url}`

The server URL is supplied through plugin `userConfig`, which Claude Code stores in project-level `settings.json` under the plugin configuration.

## Configure the server URL

When Claude Code enables the plugin, it can prompt for `server_url` automatically. You can also configure it in project-level `settings.json` under `pluginConfigs["devfleet@common-cyq-plugins"].options.server_url`. Keep the default `http://localhost:18801/mcp` for local-only use, and switch to `https://...` when the endpoint is remote.

Example:

```json
{
  "enabledPlugins": {
    "devfleet@common-cyq-plugins": true
  },
  "pluginConfigs": {
    "devfleet@common-cyq-plugins": {
      "options": {
        "server_url": "http://localhost:18801/mcp"
      }
    }
  }
}
```

## Verify

After installation:

1. Run `/mcp`
2. Confirm the `devfleet` server appears
3. Invoke one of the server tools to verify connectivity

If the server does not appear, restart Claude Code and retry. For deeper troubleshooting, use `claude --debug`.
