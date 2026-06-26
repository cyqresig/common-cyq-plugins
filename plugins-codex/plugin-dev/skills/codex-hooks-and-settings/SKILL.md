---
name: codex-hooks-and-settings
description: Use this skill when converting Claude Code plugin hooks or settings to Codex, designing validation scripts, Git hooks, AGENTS rules, `.codex/*.local.md` settings, or deciding how to replace `hooks/hooks.json` and `.claude/plugin.local.md` patterns.
---

# Codex Hooks and Settings

Codex plugins do not currently provide Claude Code-style event hooks such as `PreToolUse`, `PostToolUse`, `SessionStart`, or `Stop`. Treat hooks as a design intent and choose a Codex-compatible replacement.

## Hook Replacement Options

Choose the smallest replacement that enforces the needed behavior:

- Use a skill for workflow guidance and reminders.
- Use a validation script for deterministic checks.
- Use Git hooks for commit or push boundaries.
- Use AGENTS.md rules for always-on behavioral guidance.
- Use MCP tools only when the policy needs external state or a service.

Do not silently port `hooks/hooks.json` into a Codex plugin; Codex will not load it as a Claude Code hook.

## Common Mappings

Claude `PreToolUse` validation:

- Prefer a script users run before risky work.
- For repository boundaries, use `pre-commit` or `pre-push`.
- For assistant behavior, add an AGENTS.md rule and a validation skill.

Claude `PostToolUse` processing:

- Prefer explicit commands/scripts after a workflow step.
- For formatting or linting, use existing project scripts.

Claude `SessionStart` context loading:

- Put stable guidance in AGENTS.md. If it comes from a rules plugin, store the source under plugin `rules/` and use the marketplace-level `sync-codex-rules.sh` to write the actual text into workspace `AGENTS.md`.
- Put task-specific guidance in skills.

Claude `Stop` or `SessionEnd` summaries:

- Use a skill checklist or a script that reads local state and prints a summary.

## Settings Pattern

For Codex plugin-local settings, prefer one of:

```text
.codex/plugin-name.local.md
.codex/plugin-name.local.toml
```

Use markdown frontmatter only when humans need to edit the file:

```markdown
---
enabled: true
mode: strict
---

Optional notes for the workflow.
```

Use TOML when scripts need reliable parsing:

```toml
enabled = true
mode = "strict"
```

Rules:

- Treat `*.local.*` as untracked user state.
- Do not store secrets; use environment variables.
- If a script reads settings, validate missing or malformed values clearly.
- Document defaults in the plugin README or the skill using the settings.

## Implementation Checklist

- Identify which Claude hook behavior is actually required.
- Pick one Codex replacement surface.
- Keep enforcement deterministic when correctness or security depends on it.
- Add a script only if the behavior is repeatable and fragile.
- Include a clear failure message and non-zero exit for validation scripts.
- Mention any `.gitignore` entries needed for local settings.
