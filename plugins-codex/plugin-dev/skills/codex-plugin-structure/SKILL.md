---
name: codex-plugin-structure
description: Use this skill when creating, scaffolding, reviewing, or reorganizing a Codex marketplace or plugin, especially questions about `.agents/plugins/marketplace.json`, marketplace scripts, `.codex-plugin/plugin.json`, `skills`, `rules`, `mcpServers`, `.mcp.json`, plugin root layout, or converting Claude Code plugin structure to Codex.
---

# Codex Plugin Structure

Use this workflow to design or review a Codex marketplace or plugin with the smallest structure that can work.

## Marketplace Layout

A Codex marketplace root should contain:

```text
marketplace-root/
|-- .agents/
|   `-- plugins/
|       |-- marketplace.json
|       |-- README.md
|       `-- scripts/
|           |-- sync-codex-plugin-config.sh
|           |-- sync-codex-plugin-launcher.sh
|           |-- disable-codex-plugins.sh
|           `-- sync-codex-rules.sh
`-- plugins-codex/
```

Marketplace scripts are shared by all plugins. Do not duplicate `sync-codex-rules.sh`, launcher sync, or config cleanup scripts inside each plugin. Scripts that may be copied into a target workspace should accept the original marketplace root as an explicit argument.

## Plugin Layout

A Codex plugin root has a required manifest:

```text
plugin-name/
|-- .codex-plugin/
|   `-- plugin.json
|-- skills/
|   `-- skill-name/
|       `-- SKILL.md
|-- rules/
|   `-- rule-name.md
`-- .mcp.json
```

Only create directories the plugin actually uses. A pure skills plugin does not need `.mcp.json`. A pure MCP plugin does not need `skills/`. A rules-only plugin needs `rules/` but should not declare `skills` or `mcpServers` unless it also provides those surfaces.

## Manifest

Create `.codex-plugin/plugin.json` at the plugin root:

```json
{
  "name": "plugin-name",
  "version": "0.1.0",
  "description": "Short purpose statement.",
  "author": {
    "name": "Author"
  },
  "keywords": ["codex", "plugin"],
  "skills": "./skills/",
  "mcpServers": "./.mcp.json",
  "interface": {
    "displayName": "Plugin Name",
    "shortDescription": "Short UI description.",
    "longDescription": "Longer UI description.",
    "developerName": "Author",
    "category": "Productivity",
    "capabilities": ["Read", "Write"]
  }
}
```

Rules:

- `name` is lowercase kebab-case and should match the plugin directory.
- `skills` is a string path, not an array.
- `mcpServers` is a string path, not an array.
- Omit `skills` or `mcpServers` if the plugin does not provide that surface.
- Put `.mcp.json` at the plugin root, not inside `.codex-plugin/`.
- Keep paths relative to the plugin root and start them with `./`.
- Do not add a manifest field for `rules/`; rules are marketplace source files compiled into workspace `AGENTS.md` by `sync-codex-rules.sh`.

## Rules Plugins

Use a rules plugin when the behavior must be loaded by default through `AGENTS.md`.

```text
plugin-name/
|-- .codex-plugin/
|   `-- plugin.json
|-- README.md
`-- rules/
    `-- rule-name.md
```

Each rule file must start with an H1 matching its file stem:

```markdown
# rule-name

Rule text.
```

Do not add a second H1 inside the same rule file; use `##` or deeper headings for sections. Keep rule names unique across the marketplace because the H1 is the managed block identity. Codex does not expand markdown links or file paths listed inside `AGENTS.md`. The actual rule text must be written into `AGENTS.md`. In this repository, the marketplace-level `sync-codex-rules.sh` scans every local plugin's `rules/*.md`, preserves each rule H1, and writes a managed block into the target workspace `AGENTS.md`.

## Marketplace Entry

Repo marketplaces live at `.agents/plugins/marketplace.json`:

```json
{
  "name": "marketplace-name",
  "interface": {
    "displayName": "Marketplace Display Name"
  },
  "plugins": [
    {
      "name": "plugin-name",
      "source": {
        "source": "local",
        "path": "./plugins-codex/plugin-name"
      },
      "policy": {
        "installation": "INSTALLED_BY_DEFAULT",
        "authentication": "ON_INSTALL"
      },
      "category": "Productivity"
    }
  ]
}
```

In this repository, use `INSTALLED_BY_DEFAULT` for plugin entries unless the user explicitly asks otherwise.

## Workspace Launcher

Use a marketplace-level launcher for repo-specific plugin enablement:

- `sync-codex-plugin-launcher.sh` writes `.codex/config.toml.plugin.sh`.
- The launcher loads `.codex/config.toml.plugin.env`, sets workspace defaults such as `CYQ_FILESYSTEM_ROOT`, and starts Codex with `-c 'plugins."<plugin>@<marketplace>".enabled=true'`.
- Do not write plugin enablement into workspace `.codex/config.toml`.
- Keep local secrets in `.codex/config.toml.plugin.env` and keep that file out of version control.

MCP dynamic values:

- Use `env_vars` for secrets and other dynamic environment values.
- Use a shell wrapping layer for dynamic command arguments.
- Do not rely on plain `"${VAR}"` placeholders inside `.mcp.json`; shell parameter expansion inside `bash -lc` wrappers is acceptable.

## Mapping Claude Plugin Concepts

Codex does not load every Claude Code plugin component directly:

- Claude `skills/` map to Codex `skills/` after wording is adjusted from Claude to Codex.
- Claude always-on `rules/` map to plugin-local `rules/*.md` plus marketplace-level `sync-codex-rules.sh` output into workspace `AGENTS.md`.
- Claude `commands/` should usually become Codex skills with workflow instructions.
- Claude `agents/*.md` should become `.codex/agents/*.toml` examples or skill guidance.
- Claude `hooks/hooks.json` should become scripts, Git hooks, AGENTS rules, or validation workflows.
- Claude `.claude/*.local.md` settings should become `.codex/*.local.md`, env vars, or documented script config.

Prefer a Codex-native design instead of copying Claude layout names when the runtime does not support them.
