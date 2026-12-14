#!/usr/bin/env bash
# Install the tools .zshrc expects on Arch Linux / Omarchy. Safe to re-run.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

pkgs=(
    zsh git fzf fd ripgrep atuin eza starship zoxide direnv keychain
    neovim go python navi ttf-jetbrains-mono-nerd
)
# rustup conflicts with the plain `rust` package; only add it if no cargo yet
has cargo || pkgs+=(rustup)

log "Installing pacman packages"
sudo pacman -S --needed --noconfirm "${pkgs[@]}"

if has rustup && ! rustup default >/dev/null 2>&1; then
    rustup default stable
fi

install_go_tools
next_steps
