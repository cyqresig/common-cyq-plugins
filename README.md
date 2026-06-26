# common-cyq-plugins

A Claude Code plugin marketplace repository containing multiple installable plugins.

## Install this marketplace

Add the local marketplace in Claude Code:

```text
/plugin marketplace add ./plugins/common-cyq-plugins
```

Then install a plugin from it:

```text
/plugin install firecrawl-mcp@common-cyq-plugins
```

## Plugins

- `clickhouse` — Wraps the ClickHouse MCP server for analytics queries.
- `context7` — Wraps the Context7 MCP server for live documentation lookup.
- `devfleet` — Wraps the Devfleet MCP server for local multi-agent orchestration.
- `exa-web-search` — Wraps the Exa MCP server for web search and research with `EXA_API_KEY` from the environment.
- `filesystem` — Wraps the filesystem MCP server and reads its root path from plugin `userConfig`.
- `firecrawl-mcp` — Wraps the Firecrawl MCP server for web scraping and crawling.
- `magic` — Wraps the Magic UI MCP server for component lookup.
- `memory` — Wraps the basic memory MCP server for persistent memory across sessions.
- `omega-memory` — Wraps the omega-memory MCP server for richer agent memory and semantic search.
- `playwright` — Wraps the Playwright MCP server for browser automation and testing.
- `sequential-thinking` — Wraps the sequential-thinking MCP server for structured reasoning workflows.
- `token-optimizer` — Wraps the token-optimizer MCP server for context compression.

## Repository layout

- `.claude-plugin/marketplace.json` — marketplace metadata
- `plugins/<plugin-name>/` — each installable plugin lives in its own directory

Add future plugins under `plugins/` with their own `.claude-plugin/plugin.json` and optional `.mcp.json`, `skills/`, `agents/`, or `hooks/`.
