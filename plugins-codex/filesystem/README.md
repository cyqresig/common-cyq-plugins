# filesystem

Codex plugin that exposes the filesystem MCP server with an environment-configured root path.

## MCP server

- Name: `filesystem`
- Command: `bash -lc 'exec npx -y @modelcontextprotocol/server-filesystem "${CYQ_FILESYSTEM_ROOT:?Missing CYQ_FILESYSTEM_ROOT}"'`
- Required environment: `CYQ_FILESYSTEM_ROOT`
- Codex config: forwarded with `env_vars = ["CYQ_FILESYSTEM_ROOT"]`

## Install

Add the marketplace from the repository root:

```text
codex plugin marketplace add ./plugins/common-cyq-plugins
```

Then install `filesystem` from the Codex plugin UI or available plugin commands.
