#!/usr/bin/env bash
# Builds the ChatGPT / Codex plugin package: openai/plugin.json, openai/mcp.json and openai/assets,
# plus the skills and licence shared with the Claude plugin (plugins/mailmunch), zipped into dist/.
# The OpenAI files live outside the Claude plugin folder: Claude's directory only accepts plugin
# folders without them.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
version="$(node -p "require('$root/openai/plugin.json').version")"
out="$root/dist/mailmunch-openai-plugin-$version.zip"
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT
cp "$root/openai/plugin.json" "$root/openai/mcp.json" "$stage/"
cp -R "$root/openai/assets" "$stage/assets"
cp -R "$root/plugins/mailmunch/skills" "$stage/skills"
cp "$root/plugins/mailmunch/LICENSE" "$stage/LICENSE"
mkdir -p "$root/dist"
rm -f "$out"
(cd "$stage" && zip -qrX "$out" plugin.json mcp.json skills assets LICENSE -x '*.DS_Store')
echo "$out"
