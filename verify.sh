#!/bin/bash

set -euo pipefail
ENGINE="${CODEX_HOME:-$HOME/.codex}/codex-dream-skin-studio"
exec "$ENGINE/scripts/verify-dream-skin-macos.sh" "$@"
