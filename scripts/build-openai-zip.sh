#!/usr/bin/env bash
# Builds the ChatGPT / Codex plugin package from plugins/mailmunch:
# plugin.json, mcp.json, skills/, assets/ and LICENSE, zipped into dist/.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
src="$root/plugins/mailmunch"
version="$(node -p "require('$src/plugin.json').version")"
out="$root/dist/mailmunch-openai-plugin-$version.zip"
mkdir -p "$root/dist"
rm -f "$out"
(cd "$src" && zip -qrX "$out" plugin.json mcp.json skills assets LICENSE -x '*.DS_Store')
echo "$out"
