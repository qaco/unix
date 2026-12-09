#!/usr/bin/env bash
set -euo pipefail

R="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
"$R/setup.sh"

cp      -- "$R/.xprofile"    "$HOME/.xprofile"

dconf load /org/cinnamon/ < "$R/cinnamon.dconf"
