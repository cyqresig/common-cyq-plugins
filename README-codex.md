# common-cyq-plugins for Codex

A Codex plugin marketplace repository containing MCP-focused plugins and marketplace-synchronized Codex rules.

## Install this marketplace

Add the local marketplace in Codex:

```text
codex plugin marketplace add ./plugins/common-cyq-plugins
```

Then install plugins from the Codex plugin UI or the available Codex plugin commands for this marketplace.

For this repository, run the marketplace scripts from the target workspace when you want workspace launcher setup and rules sync:

```text
plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-plugin-config.sh /path/to/workspace
plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-plugin-launcher.sh /path/to/workspace
plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-rules.sh /path/to/workspace
```

If the scripts are copied into another workspace before execution, pass the marketplace root as the third argument:

```text
./codex-plugins-bash/sync-codex-plugin-config.sh "$(pwd)" common-cyq-plugins /path/to/plugins/common-cyq-plugins
./codex-plugins-bash/sync-codex-plugin-launcher.sh "$(pwd)" common-cyq-plugins /path/to/plugins/common-cyq-plugins
./codex-plugins-bash/sync-codex-rules.sh "$(pwd)" common-cyq-plugins /path/to/plugins/common-cyq-plugins
```

Start Codex through the generated launcher when you want workspace-specific plugin enablement:

```text
./.codex/config.toml.plugin.sh
```

## Plugins

- `clickhouse` - Wraps the ClickHouse MCP server for analytics queries.
- `common-rules` - Provides always-on Codex rules that are synchronized into workspace `AGENTS.md`.
- `context7` - Wraps the Context7 MCP server for live documentation lookup.
- `devfleet` - Wraps the Devfleet MCP server for local multi-agent orchestration. Requires `DEVFLEET_MCP_URL`.
- `exa-web-search` - Wraps the Exa MCP server for web search and research. Requires `EXA_API_KEY`.
- `filesystem` - Wraps the filesystem MCP server. Requires `CYQ_FILESYSTEM_ROOT`.
- `firecrawl-mcp` - Wraps the Firecrawl MCP server for web scraping and crawling. Requires `FIRECRAWL_API_KEY`.
- `magic` - Wraps the Magic UI MCP server for component lookup.
- `memory` - Wraps the basic memory MCP server for persistent memory across sessions.
- `omega-memory` - Wraps the omega-memory MCP server for richer agent memory and semantic search.
- `playwright` - Wraps the Playwright MCP server for browser automation and testing.
- `sequential-thinking` - Wraps the sequential-thinking MCP server for structured reasoning workflows.
- `token-optimizer` - Wraps the token-optimizer MCP server for context compression.

## Repository layout

- `.agents/plugins/marketplace.json` - Codex marketplace metadata.
- `.agents/plugins/scripts/` - marketplace-level setup and sync scripts.
- `plugins-codex/<plugin-name>/` - each Codex installable plugin lives in its own directory.
- `plugins-codex/<plugin-name>/.codex-plugin/plugin.json` - Codex plugin manifest.
- `plugins-codex/<plugin-name>/.mcp.json` - Codex MCP server configuration.
- `plugins-codex/<plugin-name>/rules/` - optional rule source files compiled into workspace `AGENTS.md` by `sync-codex-rules.sh`.

The existing Claude Code files under `.claude-plugin/` and `plugins/` are intentionally kept separate.
