#!/usr/bin/env bash
# PostToolUse: run SwiftFormat on Swift files Claude writes or edits.
set -euo pipefail
file_path=$(python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input", {}).get("file_path", ""))')
if [[ "$file_path" == *.swift ]] && command -v swiftformat >/dev/null 2>&1; then
  swiftformat --quiet "$file_path"
fi
