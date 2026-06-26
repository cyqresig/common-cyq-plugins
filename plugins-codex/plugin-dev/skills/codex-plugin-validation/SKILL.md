---
name: codex-plugin-validation
description: Use this skill when validating a Codex marketplace or plugin, checking marketplace scripts, `.codex-plugin/plugin.json`, skill frontmatter, rules sync output, `.mcp.json`, marketplace entries, config sync output, or reviewing a plugin before publishing or installing.
---

# Codex Plugin Validation

Validate the marketplace or plugin with direct file checks first, then run any project-specific setup checks.

## Core Checks

From the repository root, inspect the plugin path:

```bash
python3 -m json.tool path/to/plugin/.codex-plugin/plugin.json
```

If the plugin has MCP:

```bash
python3 -m json.tool path/to/plugin/.mcp.json
```

Check skill files:

```bash
find path/to/plugin/skills -name SKILL.md -maxdepth 2 -print
```

For each skill:

- `SKILL.md` exists.
- Frontmatter starts and ends with `---`.
- `name` exists and matches the directory.
- `description` exists and includes concrete trigger phrases.
- Body content is operational and not just marketing copy.

## Manifest Checks

Validate `.codex-plugin/plugin.json`:

- `name` is lowercase kebab-case.
- `version` exists for marketplace plugins.
- `description` is non-empty.
- `skills` is a string path if present.
- `mcpServers` is a string path if present.
- `interface.displayName` exists.
- Paths resolve from plugin root.
- Rules-only plugins omit `skills` and `mcpServers` unless they also provide those surfaces.

## Marketplace Checks

Validate `.agents/plugins/marketplace.json`:

- Top-level `name` exists.
- `plugins` is an array.
- Plugin entry has `name`, `source.source`, `source.path`, `policy.installation`, `policy.authentication`, and `category`.
- In `common-cyq-plugins`, default `policy.installation` is `INSTALLED_BY_DEFAULT`.
- `source.path` resolves from the marketplace root.

Validate marketplace scripts:

- `.agents/plugins/scripts/sync-codex-plugin-config.sh` exists when the marketplace cleans old workspace `.codex/config.toml` plugin/MCP sections.
- `.agents/plugins/scripts/sync-codex-plugin-launcher.sh` exists when the marketplace manages workspace plugin enablement.
- `.agents/plugins/scripts/disable-codex-plugins.sh` exists when the marketplace documents disabling installed plugins.
- `.agents/plugins/scripts/sync-codex-rules.sh` exists when any plugin contains `rules/`.
- `.agents/plugins/README.md` documents every marketplace-level script users need to copy or run.
- Copied scripts can still locate the original marketplace root through an explicit argument.

## MCP Checks

If the plugin has `.mcp.json`:

- Top-level object is `mcpServers`.
- Each server has `command` or `url`.
- Remote HTTP servers use `type: "http"` when required by Codex.
- Env var names are documented and secrets are not hardcoded.
- Dynamic secrets and environment values use `env_vars`, not `env` with `"${VAR}"`.
- Dynamic command arguments use a shell wrapping layer, not raw standalone `"${VAR}"` placeholders in `args`.
- Dynamic URLs use a static default plus a launcher override when needed, not raw `"${VAR}"` placeholders in `url`.

## Rules Checks

If the plugin has `rules/`:

- Rule files are markdown files under `rules/*.md`.
- Each rule file's first line is exactly `# <file-stem>`.
- Rule file stems are unique across the marketplace.
- Each rule file has only one H1 heading; use `##` or deeper headings inside the body.
- Rule content is written as final AGENTS guidance, not as references to other files.
- The plugin does not carry a duplicate per-plugin `sync-codex-rules.sh`.
- The marketplace-level `sync-codex-rules.sh` writes the rules into a target workspace `AGENTS.md` managed block and preserves each rule H1.
- Updating one rule file replaces the matching H1 block in `AGENTS.md`; deleted rule files are removed from the managed block.
- Running the script twice does not duplicate rules.

For this repository, verify rules sync with:

```bash
tmp="$(mktemp -d)"
plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-rules.sh "$tmp"
sed -n '1,240p' "$tmp/AGENTS.md"
plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-rules.sh "$tmp"
sed -n '1,240p' "$tmp/AGENTS.md"
```

## Repository Launcher Sync Checks

For this repository, verify launcher sync:

```bash
tmp="$(mktemp -d)"
plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-plugin-launcher.sh "$tmp"
bash -n "$tmp/.codex/config.toml.plugin.sh"
sed -n '1,240p' "$tmp/.codex/config.toml.plugin.sh"
```

Confirm expected plugin enablement flags and local env loading. Remove the temporary directory after inspection.

Also verify config cleanup when migrating older workspaces:

```bash
tmp="$(mktemp -d)"
plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-plugin-config.sh "$tmp"
sed -n '1,240p' "$tmp/.codex/config.toml"
```

## Report Format

Lead with findings:

```text
Findings:
- [severity] path:line - issue

Checks run:
- command

Residual risk:
- any unverified runtime behavior
```

If there are no issues, say that clearly and list remaining runtime assumptions.
