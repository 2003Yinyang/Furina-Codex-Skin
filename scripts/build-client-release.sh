#!/bin/bash

set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
VERSION="$(/usr/bin/tr -d '[:space:]' < "$ROOT/VERSION")"
OUTPUT="${1:-$HOME/Desktop/Furina-Codex-Skin-v$VERSION.zip}"

"$ROOT/scripts/build-release.sh" --skip-tests
/bin/mkdir -p "$(dirname "$OUTPUT")"
/bin/cp "$ROOT/release/Furina-Codex-Skin-v$VERSION.zip" "$OUTPUT"
SHA256="$(/usr/bin/shasum -a 256 "$OUTPUT" | /usr/bin/awk '{print $1}')"
/usr/bin/printf 'Created %s\nSHA-256 %s\n' "$OUTPUT" "$SHA256"
