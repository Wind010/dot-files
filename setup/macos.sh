#!/usr/bin/env bash
# Install the tools .zshrc expects on macOS (Homebrew). Safe to re-run.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

if ! has brew; then
    log "Installing Homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    [[ -x "$b" ]] && eval "$("$b" shellenv)" && break
done

log "Installing brew formulae"
brew install \
    git fzf fd ripgrep atuin eza starship zoxide direnv keychain \
    neovim go python cheat navi mysql-client
brew install --cask font-jetbrains-mono-nerd-font

# Homebrew's rustup is keg-only; use the upstream installer (no rc edits)
install_rustup

next_steps
