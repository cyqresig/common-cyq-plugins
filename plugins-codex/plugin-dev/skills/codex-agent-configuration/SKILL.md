---
name: codex-agent-configuration
description: Use this skill when designing Codex multi-agent roles, converting Claude Code `agents/*.md` to Codex `.codex/agents/*.toml`, configuring `[agents.<name>]`, or deciding whether an agent concept belongs in a Codex plugin skill instead.
---

# Codex Agent Configuration

Codex agent roles are configured through `.codex/config.toml` and role TOML files. They are not currently loaded from `.codex-plugin/plugin.json` the same way plugin skills are.

## When to Use Agent Roles

Use Codex agent roles for repeatable subprocess behavior such as:

- Read-only code exploration.
- Independent review.
- Documentation verification.
- Focused implementation workers with constrained instructions.

Use a skill instead when the behavior is just reusable guidance for the main Codex agent.

## Project Layout

Recommended project-local layout:

```text
.codex/
|-- config.toml
`-- agents/
    |-- explorer.toml
    |-- reviewer.toml
    `-- docs-researcher.toml
```

`config.toml`:

```toml
[features]
multi_agent = true

[agents]
max_threads = 6
max_depth = 1

[agents.explorer]
description = "Read-only codebase explorer."
config_file = "agents/explorer.toml"
```

Role file:

```toml
model = "gpt-5.4"
model_reasoning_effort = "medium"
sandbox_mode = "read-only"

developer_instructions = """
Stay in exploration mode.
Trace real execution paths and cite files.
Do not edit files.
"""
```

## Converting Claude Agents

Claude Code agent markdown has `name`, `description`, `model`, `tools`, and a system prompt. Convert it as follows:

- `name` becomes the `[agents.<name>]` key.
- `description` becomes the role description in `.codex/config.toml`.
- `model` becomes `model` in the role TOML, or omit it to inherit defaults.
- `tools` usually become sandbox and instruction constraints.
- The markdown body becomes `developer_instructions`.
- Trigger examples become skill guidance or documentation; Codex does not use Claude `<example>` blocks as plugin agent triggers.

## Plugin Packaging Pattern

If a plugin wants to teach users about agent roles, ship a skill that explains the role and provides examples. Do not claim the plugin can automatically register `.codex/agents/*.toml` for every workspace unless an installer script explicitly writes those files.

If an installer script writes role configs, it must:

- Preserve existing user config.
- Add missing sections without deleting unrelated roles.
- Use a dry-run mode when practical.
- Document exactly what files are changed.
