#!/bin/sh
# Build the ZIP to upload at platform.openai.com/plugins: the plugin folder without the Claude-only manifest.
set -eu
cd "$(dirname "$0")/../plugins"
version=$(python3 -c 'import json; print(json.load(open("notedfx/.codex-plugin/plugin.json"))["version"])')
mkdir -p ../dist
out="../dist/notedfx-codex-$version.zip"
rm -f "$out"
zip -qr "$out" notedfx -x 'notedfx/.claude-plugin/*' -x '*.DS_Store'
echo "$out"
