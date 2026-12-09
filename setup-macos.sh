#!/usr/bin/env bash
set -euo pipefail

R="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
"$R/setup.sh"

cp      -- "$R/.bash_profile"       "$HOME/.bash_profile"

# Append rather than overwrite: ~/.bashrc.local also holds hand-written settings
SDKROOT_LINE='export SDKROOT="$(xcrun --sdk macosx --show-sdk-path)"'
grep -qxF -- "$SDKROOT_LINE" "$HOME/.bashrc.local" 2>/dev/null ||
    echo "$SDKROOT_LINE" >> "$HOME/.bashrc.local"
