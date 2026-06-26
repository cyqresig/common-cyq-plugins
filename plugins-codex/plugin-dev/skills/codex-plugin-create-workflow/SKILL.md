---
name: codex-plugin-create-workflow
description: Use this skill when the user wants to create a new Codex marketplace or plugin end to end, scaffold plugin files, decide needed skills, rules, scripts, or MCP servers, migrate a Claude Code plugin to Codex, or asks for a guided plugin creation workflow.
---

# Codex Plugin Create Workflow

Use this workflow to create a Codex marketplace or plugin from concept to validation. Keep changes small and only add components that the target needs.

## 1. Define Intent

Clarify:

- Whether the target is a new marketplace or a plugin inside an existing marketplace.
- What problem it solves and who will use it.
- Which surfaces are needed: skills, rules, MCP, marketplace scripts, agent role examples, or settings.
- What is explicitly out of scope.

If the request is ambiguous, inspect the existing repository first, then ask the minimum needed question.

## 2. Choose Components

Default choices:

- Use `skills/` for reusable workflows and user-invoked procedures.
- Use `rules/` for always-on guidance that must be synced into `AGENTS.md`; do not use skills as a substitute for always-on rules.
- Use `.mcp.json` only for external tools or services.
- Use marketplace-level scripts for repeated workspace setup shared by many plugins.
- Use `.codex/agents/*.toml` examples only when multi-agent roles are part of the deliverable.
- Do not add hooks unless implementing a Codex-compatible replacement such as Git hooks or validation scripts.

## 3. Create Marketplace Structure

For a new Codex marketplace, create:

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

Marketplace-level scripts are shared by all plugins in that marketplace. Do not copy those scripts into each plugin. If scripts are copied into a target workspace before execution, support passing the original marketplace root as an explicit argument. Copy scripts into a workspace subdirectory named after the marketplace, such as `./codex-plugins-bash/<marketplace>/`.

## 4. Create Plugin Structure

Inside an existing marketplace, create only the plugin directory and marketplace entry. Use the minimal layout for the surfaces the plugin provides:

```text
plugin-name/
|-- .codex-plugin/
|   `-- plugin.json
|-- README.md
|-- skills/
|   `-- first-skill/
|       `-- SKILL.md
|-- rules/
|   `-- first-rule.md
`-- .mcp.json
```

Add `skills/`, `rules/`, or `.mcp.json` only when needed.

## 5. Write Manifest

Use:

```json
{
  "name": "plugin-name",
  "version": "0.1.0",
  "description": "Short purpose statement.",
  "author": {
    "name": "Author"
  },
  "skills": "./skills/",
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

Add `"mcpServers": "./.mcp.json"` only when `.mcp.json` exists.

For a rules-only plugin, omit both `"skills"` and `"mcpServers"`. Codex will not load arbitrary plugin `rules/*.md` directly; the marketplace `sync-codex-rules.sh` script must write their contents into the workspace `AGENTS.md`.

## 6. Implement Skills

For each skill:

- Use a kebab-case directory.
- Make `name` match the directory.
- Write a strong `description` with concrete trigger phrases.
- Keep body instructions short and actionable.
- Move long examples or compatibility notes into `references/`.
- Add scripts only for repeatable deterministic behavior.

## 7. Implement Rules

For always-on rules:

- Put source files in `rules/*.md`.
- Make the file stem match the first line H1 exactly: `rules/reply-on-lang.md` must start with `# reply-on-lang`.
- Keep rule file stems unique across the marketplace, because `sync-codex-rules.sh` uses the H1 as the managed block identity.
- Use only one H1 per rule file. Additional sections must use `##` or deeper headings.
- Keep each rule file focused and directly usable once embedded in `AGENTS.md`.
- Do not create per-plugin sync scripts.
- Rely on the marketplace-level `scripts/sync-codex-rules.sh` to compile all plugin rules into the workspace `AGENTS.md` managed block, preserving each rule's H1 as the visible rule boundary.
- Do not implement rules as skills when the requirement is default, always-on loading.

## 8. Register in Marketplace

If the plugin belongs to a repo marketplace, add it to `.agents/plugins/marketplace.json`.

For `plugins/common-cyq-plugins`, use:

```json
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
```

If the plugin should be enabled by default in this repository, update `ENABLE_PLUGINS` in `sync-codex-plugin-launcher.sh`. Do not write `[plugins.*]` into workspace `.codex/config.toml`; the launcher must use `codex -c 'plugins."<plugin>@<marketplace>".enabled=true'`.

## 9. Implement MCP Dynamic Values

For MCP plugins:

- Static command, args, URL, and env values can live directly in `.mcp.json`.
- Secrets and dynamic environment values must use `env_vars`, for example `"env_vars": ["EXA_API_KEY"]`; do not write `"env": {"EXA_API_KEY": "${EXA_API_KEY}"}`.
- Dynamic command arguments must use a shell wrapping layer that expands the environment at process start, for example `bash -lc 'exec npx ... "${CYQ_FILESYSTEM_ROOT:?Missing CYQ_FILESYSTEM_ROOT}"'`.
- Dynamic HTTP URLs cannot be solved by `env_vars`; keep a static default URL in `.mcp.json` and add a launcher `-c mcp_servers.<name>.url=...` override when the related environment variable is set.
- Document required variables in the plugin README and in the marketplace launcher env file comments.

## 10. Validate

Run JSON validation for manifests. Inspect skill frontmatter. For this repository, run `sync-codex-plugin-launcher.sh` against a temporary workspace and inspect `.codex/config.toml.plugin.sh`. If the marketplace has rules, run `sync-codex-rules.sh` against a temporary workspace and inspect `AGENTS.md`.

Stop when the marketplace or plugin is installable, discoverable, and its scripts, skills, or rules work without requiring hidden assumptions.
