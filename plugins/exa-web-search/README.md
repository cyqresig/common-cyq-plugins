# exa-web-search

A Claude Code plugin that exposes the Exa MCP server.

## Requirements

Set the Exa API key in your shell environment before installing or using the plugin:

```bash
export EXA_API_KEY="your-exa-api-key"
```

## Install from the local marketplace

First add the marketplace:

```text
/plugin marketplace add ./plugins/common-cyq-plugins
```

Then install the plugin:

```text
/plugin install exa-web-search@common-cyq-plugins
```

## What it configures

The plugin provides a `.mcp.json` entry named `exa-web-search`:

- command: `npx`
- args: `-y exa-mcp-server`
- env: `EXA_API_KEY=${EXA_API_KEY}`

## Verify

After installation:

1. Run `/mcp`
2. Confirm the `exa-web-search` server appears
3. Invoke one of the server tools to verify connectivity

If the server does not appear, restart Claude Code and retry. For deeper troubleshooting, use `claude --debug`.
