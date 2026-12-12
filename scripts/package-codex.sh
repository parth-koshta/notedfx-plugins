#!/bin/sh
# Build the ZIP to upload at platform.openai.com/plugins from the Codex plugin folder (zipped as notedfx/).
set -eu
root="$(cd "$(dirname "$0")/.." && pwd)"
version=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["version"])' "$root/plugins/notedfx-codex/.codex-plugin/plugin.json")
tmp=$(mktemp -d)
cp -R "$root/plugins/notedfx-codex" "$tmp/notedfx"
mkdir -p "$root/dist"
out="$root/dist/notedfx-codex-$version.zip"
rm -f "$out"
(cd "$tmp" && zip -qr "$out" notedfx -x '*.DS_Store')
rm -rf "$tmp"
echo "$out"
