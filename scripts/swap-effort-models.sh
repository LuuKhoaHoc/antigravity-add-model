#!/usr/bin/env bash
# Install the grouped-effort model list. Run with Antigravity closed.
set -euo pipefail
d="$HOME/.gemini/antigravity"
if pgrep -f '/opt/Antigravity/antigravity' >/dev/null; then echo "Close Antigravity first." >&2; exit 1; fi
cp -p "$d/custom_models.json" "$d/custom_models.json.bak-pre-effort"
cp -p "$d/custom_models.effort.json" "$d/custom_models.json"
rm -f "$HOME"/.config/Antigravity/Singleton*
echo "installed $(python3 -c "import json;print(len(json.load(open('$d/custom_models.json'))['models']))") entries; backup custom_models.json.bak-pre-effort"
