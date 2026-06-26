#!/usr/bin/env bash
set -euo pipefail

WORKSPACE="${1:-$(pwd)}"
MARKETPLACE="${2:-common-cyq-plugins}"
MARKETPLACE_ROOT_ARG="${3:-}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -n "$MARKETPLACE_ROOT_ARG" ]]; then
  MARKETPLACE_ROOT="$(cd "$MARKETPLACE_ROOT_ARG" && pwd)"
else
  MARKETPLACE_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
fi
MARKETPLACE_FILE="$MARKETPLACE_ROOT/.agents/plugins/marketplace.json"

ENABLE_PLUGINS=(context7 exa-web-search filesystem firecrawl-mcp clickhouse memory sequential-thinking plugin-dev common-rules)

CONFIG_DIR="$WORKSPACE/.codex"
LAUNCHER_FILE="$CONFIG_DIR/config.toml.plugin.sh"

if [[ ! -f "$MARKETPLACE_FILE" ]]; then
  echo "Marketplace file not found: $MARKETPLACE_FILE" >&2
  exit 1
fi

mkdir -p "$CONFIG_DIR"

enabled_plugins="$(IFS=,; echo "${ENABLE_PLUGINS[*]}")"

python3 - "$LAUNCHER_FILE" "$MARKETPLACE" "$enabled_plugins" <<'PY'
import re
import shlex
import sys
from pathlib import Path

launcher_file = Path(sys.argv[1])
marketplace = sys.argv[2]
enabled_plugins = [name for name in sys.argv[3].split(",") if name]

if not re.fullmatch(r"[A-Za-z0-9._-]+", marketplace):
    raise SystemExit(f"Unsafe marketplace name: {marketplace}")
for plugin in enabled_plugins:
    if not re.fullmatch(r"[A-Za-z0-9._-]+", plugin):
        raise SystemExit(f"Unsafe plugin name: {plugin}")

begin_prefix = "# BEGIN MANAGED CODEX PLUGIN FLAGS: "
end_prefix = "# END MANAGED CODEX PLUGIN FLAGS: "
begin = f"{begin_prefix}{marketplace}"
end = f"{end_prefix}{marketplace}"

flags = []
for plugin in enabled_plugins:
    key = f'plugins."{plugin}@{marketplace}".enabled=true'
    flags.append(f"  -c {shlex.quote(key)}")

new_block = "\n".join(
    [
        begin,
        "CODEX_PLUGIN_CONFIG_ARGS+=(",
        *flags,
        ")",
        end,
    ]
)

existing_blocks = []
if launcher_file.exists():
    lines = launcher_file.read_text(encoding="utf-8").splitlines()
    i = 0
    while i < len(lines):
        line = lines[i]
        if line.startswith(begin_prefix):
            name = line[len(begin_prefix):]
            block = [line]
            i += 1
            while i < len(lines):
                block.append(lines[i])
                if lines[i] == f"{end_prefix}{name}":
                    i += 1
                    break
                i += 1
            if name != marketplace:
                existing_blocks.append((name, "\n".join(block)))
            continue
        i += 1

existing_blocks.append((marketplace, new_block))
blocks_text = "\n\n".join(block for _name, block in existing_blocks)

content = f'''#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${{BASH_SOURCE[0]}}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$WORKSPACE_ROOT"

if [[ -f "$SCRIPT_DIR/config.toml.plugin.env" ]]; then
  set -a
  source "$SCRIPT_DIR/config.toml.plugin.env"
  set +a
fi

export CYQ_FILESYSTEM_ROOT="${{CYQ_FILESYSTEM_ROOT:-$WORKSPACE_ROOT}}"

CODEX_PLUGIN_CONFIG_ARGS=()

toml_string() {{
  python3 -c 'import json, sys; print(json.dumps(sys.argv[1]))' "$1"
}}

{blocks_text}

if [[ -n "${{DEVFLEET_MCP_URL:-}}" ]]; then
  CODEX_PLUGIN_CONFIG_ARGS+=(
    -c "mcp_servers.devfleet.url=$(toml_string "$DEVFLEET_MCP_URL")"
  )
fi

exec codex "${{CODEX_PLUGIN_CONFIG_ARGS[@]}}" "$@"
'''

launcher_file.write_text(content, encoding="utf-8")
launcher_file.chmod(0o755)
PY

ENV_FILE="$CONFIG_DIR/config.toml.plugin.env"
if [[ ! -f "$ENV_FILE" ]]; then
  {
    echo '# Local environment for .codex/config.toml.plugin.sh.'
    echo '# Keep this file out of version control.'
    echo '# EXA_API_KEY=""'
    echo '# FIRECRAWL_API_KEY=""'
    echo '# DEVFLEET_MCP_URL="http://localhost:18801/mcp"'
    echo '# CYQ_FILESYSTEM_ROOT=""'
  } > "$ENV_FILE"
fi

GITIGNORE="$WORKSPACE/.gitignore"
if [[ -f "$GITIGNORE" ]] && ! grep -Fxq ".codex/config.toml.plugin.env" "$GITIGNORE"; then
  {
    printf '\n'
    printf '.codex/config.toml.plugin.env\n'
  } >> "$GITIGNORE"
fi

echo "Updated $LAUNCHER_FILE"
