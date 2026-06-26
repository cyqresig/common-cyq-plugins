# firecrawl-mcp

A Claude Code plugin that exposes the Firecrawl MCP server.

## Requirements

Set the Firecrawl API key in your shell environment before installing or using the plugin:

```bash
export FIRECRAWL_API_KEY="your-firecrawl-api-key"
```

## Install from the local marketplace

First add the marketplace:

```text
/plugin marketplace add ./plugins/common-cyq-plugins
```

Then install the plugin:

```text
/plugin install firecrawl-mcp@common-cyq-plugins
```

## What it configures

The plugin provides a `.mcp.json` entry named `firecrawl`:

- command: `npx`
- args: `-y firecrawl-mcp`
- env: `FIRECRAWL_API_KEY=${FIRECRAWL_API_KEY}`

## Verify

After installation:

1. Run `/mcp`
2. Confirm the `firecrawl` server appears
3. Invoke a Firecrawl MCP tool to verify connectivity and authentication

If the server does not appear, restart Claude Code and retry. For deeper troubleshooting, use `claude --debug`.
