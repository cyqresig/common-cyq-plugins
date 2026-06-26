# exa-web-search

Codex plugin that exposes the Exa MCP server for web search, research, and data ingestion.

## MCP server

- Name: `exa-web-search`
- Command: `npx -y exa-mcp-server`
- Required environment: `EXA_API_KEY`
- Codex config: forwarded with `env_vars = ["EXA_API_KEY"]`

## Install

Add the marketplace from the repository root:

```text
codex plugin marketplace add ./plugins/common-cyq-plugins
```

Then install `exa-web-search` from the Codex plugin UI or available plugin commands.
