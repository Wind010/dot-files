#!/usr/bin/env bash
# Install the tools .zshrc expects on Debian / Ubuntu. Safe to re-run.
# Tools that Debian ships too old (or not at all) come from upstream into ~/.local/bin.
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

BIN="$HOME/.local/bin"
mkdir -p "$BIN"
export PATH="$BIN:$HOME/.cargo/bin:$PATH"

case "$(uname -m)" in
    x86_64)        ARCH=x86_64 ;;
    aarch64|arm64) ARCH=arm64 ;;
    *) echo "Unsupported arch: $(uname -m)"; exit 1 ;;
esac

log "Installing apt packages"
sudo apt-get update
sudo apt-get install -y \
    zsh git curl unzip build-essential pkg-config \
    fd-find ripgrep zoxide direnv keychain golang python3 python3-venv

# Debian names the fd binary `fdfind`
[[ -e "$BIN/fd" ]] || ln -s "$(command -v fdfind)" "$BIN/fd"

# fzf: need >= 0.48 for `fzf --zsh` (bookworm ships 0.38)
if ! has fzf || ! fzf --zsh >/dev/null 2>&1; then
    log "Installing fzf from upstream"
    if [[ -d "$HOME/.fzf" ]]; then git -C "$HOME/.fzf" pull --ff-only; else
        git clone --depth 1 https://github.com/junegunn/fzf.git "$HOME/.fzf"; fi
    "$HOME/.fzf/install" --bin
    ln -sf "$HOME/.fzf/bin/fzf" "$BIN/fzf"
fi

# Neovim: Debian's is too old for this nvim config
if ! has nvim || [[ "$(command -v nvim)" == /usr/bin/nvim ]]; then
    log "Installing Neovim from upstream"
    tmp="$(mktemp -d)"
    curl -fsSL -o "$tmp/nvim.tar.gz" \
        "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-$ARCH.tar.gz"
    rm -rf "$HOME/.local/opt/nvim"
    mkdir -p "$HOME/.local/opt/nvim"
    tar -C "$HOME/.local/opt/nvim" --strip-components=1 -xzf "$tmp/nvim.tar.gz"
    ln -sf "$HOME/.local/opt/nvim/bin/nvim" "$BIN/nvim"
    rm -rf "$tmp"
fi

if ! has starship; then
    log "Installing starship"
    curl -sS https://starship.rs/install.sh | sh -s -- --yes --bin-dir "$BIN"
fi

# atuin / navi / eza via cargo: setup.atuin.sh would edit ~/.zshrc (a repo symlink)
install_rustup
for crate in atuin navi eza; do
    if ! has "$crate"; then
        log "cargo install $crate"
        cargo install --locked "$crate"
    fi
done

install_go_tools

# Nerd Font, only on machines with a desktop
if has fc-cache && ! fc-list | grep -qi "JetBrainsMono Nerd"; then
    log "Installing JetBrainsMono Nerd Font"
    tmp="$(mktemp -d)"
    curl -fsSL -o "$tmp/font.zip" \
        https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
    mkdir -p "$HOME/.local/share/fonts/JetBrainsMonoNerd"
    unzip -oq "$tmp/font.zip" -d "$HOME/.local/share/fonts/JetBrainsMonoNerd"
    fc-cache -f >/dev/null
    rm -rf "$tmp"
fi

next_steps
