# firecrawl-mcp

Codex plugin that exposes Firecrawl MCP tools for web scraping and crawling.

## MCP server

- Name: `firecrawl`
- Command: `npx -y firecrawl-mcp`
- Required environment: `FIRECRAWL_API_KEY`
- Codex config: forwarded with `env_vars = ["FIRECRAWL_API_KEY"]`

## Install

Add the marketplace from the repository root:

```text
codex plugin marketplace add ./plugins/common-cyq-plugins
```

Then install `firecrawl-mcp` from the Codex plugin UI or available plugin commands.
