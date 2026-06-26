# devfleet

Codex plugin that exposes the Devfleet MCP server for multi-agent orchestration.

## MCP server

- Name: `devfleet`
- Transport: streamable HTTP
- Default URL: `http://localhost:18801/mcp`

Set `DEVFLEET_MCP_URL` in `.codex/config.toml.plugin.env` before launching Codex if you need a different endpoint. The generated launcher forwards it with `-c mcp_servers.devfleet.url=...`.

```text
http://localhost:18801/mcp
```

## Install

Add the marketplace from the repository root:

```text
codex plugin marketplace add ./plugins/common-cyq-plugins
```

Then install `devfleet` from the Codex plugin UI or available plugin commands.
