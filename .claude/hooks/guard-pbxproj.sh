#!/usr/bin/env bash
# PreToolUse: block hand edits to project.pbxproj. Hook input arrives as JSON on stdin.
set -euo pipefail
file_path=$(python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input", {}).get("file_path", ""))')
if [[ "$file_path" == *project.pbxproj* ]]; then
  echo "Blocked: don't hand-edit project.pbxproj. Edit tools/generate_xcodeproj.py and run it." >&2
  exit 2
fi
