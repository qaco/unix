#!/usr/bin/env bash
set -euo pipefail
R="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
cp      -- "$R/.bashrc"       "$HOME/.bashrc"
cp      -- "$R/.bash_aliases" "$HOME/.bash_aliases"
ln -sfn -- "$R/.gitconfig"    "$HOME/.gitconfig"
cp      -- "$R/.tmux.conf"    "$HOME/.tmux.conf"

# Install TPM, then the plugins ~/.tmux.conf declares
TPM="$HOME/.tmux/plugins/tpm"
if [[ ! -d "$TPM" ]]; then
    git clone -q https://github.com/tmux-plugins/tpm "$TPM"
fi
"$TPM/bin/install_plugins"
