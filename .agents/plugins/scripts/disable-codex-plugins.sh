#!/usr/bin/env bash
set -euo pipefail

CONFIG="${1:-$HOME/.codex/config.toml}"
BACKUP="${CONFIG}.bak.$(date +%Y%m%d-%H%M%S)"

if [[ ! -f "$CONFIG" ]]; then
  echo "Config not found: $CONFIG" >&2
  exit 1
fi

cp "$CONFIG" "$BACKUP"

python3 - "$CONFIG" <<'PY'
from pathlib import Path
import re
import sys

path = Path(sys.argv[1])
text = path.read_text()
lines = text.splitlines()
out = []
in_plugin = False

for line in lines:
    stripped = line.strip()
    if re.match(r'^\[plugins\.".+"\]$', stripped):
        in_plugin = True
        out.append(line)
        continue
    if stripped.startswith('[') and stripped.endswith(']') and not re.match(r'^\[plugins\.".+"\]$', stripped):
        in_plugin = False
        out.append(line)
        continue
    if in_plugin and re.match(r'^enabled\s*=\s*(true|false)\s*$', stripped):
        indent = re.match(r'^(\s*)', line).group(1)
        out.append(f'{indent}enabled = false')
    else:
        out.append(line)

path.write_text('\n'.join(out) + ('\n' if text.endswith('\n') else ''))
PY

echo "Updated: $CONFIG"
echo "Backup:  $BACKUP"
