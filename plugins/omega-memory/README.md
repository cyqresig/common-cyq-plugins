# omega-memory

A Claude Code plugin that exposes the omega-memory MCP server.

## Requirements

Make sure `uvx` is available in your shell before installing or using the plugin.

## Install from the local marketplace

First add the marketplace:

```text
/plugin marketplace add ./plugins/common-cyq-plugins
```

Then install the plugin:

```text
/plugin install omega-memory@common-cyq-plugins
```

## What it configures

The plugin provides a `.mcp.json` entry named `omega-memory`:

- command: `uvx`
- args: `omega-memory serve`

## Verify

After installation:

1. Run `/mcp`
2. Confirm the `omega-memory` server appears
3. Invoke one of the server tools to verify connectivity

If the server does not appear, restart Claude Code and retry. For deeper troubleshooting, use `claude --debug`.
