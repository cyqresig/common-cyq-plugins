---
name: codex-skill-development
description: Use this skill when creating, updating, or reviewing Codex skills, including `skills/<name>/SKILL.md`, trigger descriptions, progressive disclosure, references, examples, scripts, or converting Claude Code skills to Codex plugin skills.
---

# Codex Skill Development

Use skills for reusable workflows, domain knowledge, and deterministic helper scripts that Codex should discover from a plugin.

## Structure

Every skill needs:

```text
skills/
`-- skill-name/
    `-- SKILL.md
```

Optional resource directories:

```text
skill-name/
|-- SKILL.md
|-- references/
|-- examples/
`-- scripts/
```

Do not add extra README or changelog files inside a skill. Put user-facing plugin docs at the plugin root instead.

## SKILL.md Frontmatter

Use only the fields Codex needs for triggering unless there is a clear local convention:

```markdown
---
name: skill-name
description: Use this skill when the user asks to ...
---
```

Description quality matters more than body length:

- Include concrete trigger phrases users will say.
- State when to use the skill, not what the skill is in abstract terms.
- Use Codex terminology, not Claude-only tool names.
- Mention important file names or concepts that should trigger the skill.

## Body Guidelines

Keep the body short and operational:

- Start with the task workflow.
- Include the minimum examples needed to prevent mistakes.
- Link to `references/` for long background material.
- Link to `scripts/` for repeatable checks or transformations.
- Avoid generic advice Codex already knows.

## Progressive Disclosure

Put only always-needed instructions in `SKILL.md`.

Use `references/` for:

- Detailed schemas and compatibility notes.
- Long examples.
- Migration tables.
- API behavior that might change.

Use `scripts/` for:

- Manifest validation.
- Frontmatter checks.
- Mechanical migrations.
- Repeatable code generation.

When adding a reference or script, mention when to read or run it from `SKILL.md`; otherwise Codex may not discover it at the right time.

## Converting Claude Skills

When adapting Claude Code skills:

- Replace Claude-specific tool names with Codex tool or workflow equivalents.
- Remove claims that Claude Code hooks, slash commands, or subagents are natively available in Codex plugins.
- Keep portable references and examples when they still apply.
- Preserve license notices when copying or closely adapting upstream content.

## Review Checklist

- `SKILL.md` exists and has valid YAML frontmatter.
- `name` matches the skill directory.
- `description` contains strong trigger phrases.
- The body explains exactly what Codex should do.
- Optional resources are referenced from the body.
- No unrelated docs or speculative features were added.
