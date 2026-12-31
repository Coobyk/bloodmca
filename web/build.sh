#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
out="$root/dist"

rm -rf "$out"
mkdir -p "$out"
cp "$root/web/index.html" "$root/web/style.css" "$root/web/site.js" "$root/web/icon.svg" "$out/"
cp -R "$root/web/assets" "$out/assets"
