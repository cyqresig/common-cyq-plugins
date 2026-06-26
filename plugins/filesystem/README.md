# filesystem

A Claude Code plugin that exposes the filesystem MCP server.

## Requirements

Configure the root directory after installation through Claude Code plugin settings. This plugin does not hardcode any filesystem path.

## Install from the local marketplace

First add the marketplace:

```text
/plugin marketplace add ./plugins/common-cyq-plugins
```

Then install the plugin:

```text
/plugin install filesystem@common-cyq-plugins
```

## What it configures

The plugin provides a `.mcp.json` entry named `filesystem`:

- command: `npx`
- args: `-y @modelcontextprotocol/server-filesystem ${user_config.root_path}`

The root path is supplied through plugin `userConfig`, which Claude Code stores in project-level `settings.json` under the plugin configuration.

## Configure the root path

When Claude Code enables the plugin, it can prompt for `root_path` automatically. You can also configure it in project-level `settings.json` under `pluginConfigs["filesystem@common-cyq-plugins"].options.root_path`.

Example:

```json
{
  "enabledPlugins": {
    "filesystem@common-cyq-plugins": true
  },
  "pluginConfigs": {
    "filesystem@common-cyq-plugins": {
      "options": {
        "root_path": "/absolute/path/to/projects"
      }
    }
  }
}
```

## Verify

After installation:

1. Run `/mcp`
2. Confirm the `filesystem` server appears
3. Invoke one of the server tools to verify connectivity

If the server does not appear, restart Claude Code and retry. For deeper troubleshooting, use `claude --debug`.
