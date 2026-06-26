# common-rules

Codex rules plugin for always-on workspace guidance.

This plugin stores rule source files under `rules/`. Codex does not load these files directly from the plugin. Run the marketplace-level sync script to compile the rule contents into the target workspace `AGENTS.md`.

Each rule file must start with an H1 matching the file stem. For example, `rules/reply-on-lang.md` must start with `# reply-on-lang`. Do not add another H1 inside the same rule file; use `##` or deeper headings for sections.

```text
plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-rules.sh /path/to/workspace
```

Start a new Codex session after syncing so Codex reloads `AGENTS.md`.
