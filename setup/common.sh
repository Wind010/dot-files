# Shared helpers for setup/*.sh. Sourced, not executed.

has() { command -v "$1" >/dev/null 2>&1; }

log() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }

# rustup without touching shell rc files (.zshrc already adds ~/.cargo/bin)
install_rustup() {
    if has cargo; then return; fi
    log "Installing rustup"
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
    export PATH="$HOME/.cargo/bin:$PATH"
}

install_go_tools() {
    export PATH="$HOME/go/bin:$PATH"
    if ! has cheat; then
        log "Installing cheat"
        go install github.com/cheat/cheat/cmd/cheat@latest
    fi
}

next_steps() {
    local repo
    repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
    log "Done. Next steps"
    cat <<EOF
  1. Link configs:      $repo/create_symlinks.sh $repo
                        (replaces existing ~/.zshrc, ~/.config/nvim, atuin config, ...)
  2. Default shell:     $( [[ "${SHELL##*/}" == zsh ]] && echo "already zsh" || echo "chsh -s \"\$(command -v zsh)\"" )
  3. Atuin sync:        atuin login -u <user>   (first machine: atuin register)
                        atuin import auto && atuin sync
  Do NOT run 'atuin setup' - it appends to ~/.zshrc, which is a symlink into this repo.
EOF
}
