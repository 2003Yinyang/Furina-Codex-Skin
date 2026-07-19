#!/bin/bash

set -euo pipefail
ENGINE="${CODEX_HOME:-$HOME/.codex}/codex-dream-skin-studio"
exec "$ENGINE/scripts/restore-dream-skin-macos.sh" \
  --restore-base-theme --restart-codex --uninstall
