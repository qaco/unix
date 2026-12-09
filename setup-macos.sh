#!/usr/bin/env bash
set -euo pipefail

R="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
"$R/setup.sh"

cp      -- "$R/.bash_profile"       "$HOME/.bash_profile"
