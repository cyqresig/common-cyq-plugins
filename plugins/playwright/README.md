# playwright

A Claude Code plugin that exposes the Playwright MCP server.

## Requirements

No additional prerequisites are required beyond the MCP server command being available in your environment.

## Install from the local marketplace

First add the marketplace:

```text
/plugin marketplace add ./plugins/common-cyq-plugins
```

Then install the plugin:

```text
/plugin install playwright@common-cyq-plugins
```

## What it configures

The plugin provides a `.mcp.json` entry named `playwright`:

- command: `npx`
- args: `-y @playwright/mcp --browser chrome`

## Verify

After installation:

1. Run `/mcp`
2. Confirm the `playwright` server appears
3. Invoke one of the server tools to verify connectivity

If the server does not appear, restart Claude Code and retry. For deeper troubleshooting, use `claude --debug`.
