# Tools

Everything `.zshrc` / `Microsoft.Powershell_profile.ps1` expect to find.

| Tool | Used for | Link |
|------|----------|------|
| zsh + git | shell; zinit self-installs via git on first run | https://github.com/zdharma-continuum/zinit |
| fzf | fuzzy finder, Ctrl+T / Alt+C, fzf-tab (needs >= 0.48 for `fzf --zsh`) | https://github.com/junegunn/fzf |
| fd | file finder feeding fzf | https://github.com/sharkdp/fd |
| ripgrep | fast grep (`rg`) | https://github.com/BurntSushi/ripgrep |
| atuin | synced shell history, owns Ctrl+R / Up | https://github.com/atuinsh/atuin |
| eza | `ls` / `ll` aliases, OMZ eza plugin | https://github.com/eza-community/eza |
| starship | zsh prompt | https://github.com/starship/starship |
| zoxide | smarter `cd` (`z`) | https://github.com/ajeetdsouza/zoxide |
| direnv | auto-load `.envrc` (OMZ direnv plugin) | https://github.com/direnv/direnv |
| keychain | SSH agent / passphrase caching (Linux, macOS) | https://github.com/funtoo/keychain |
| neovim | `vi` / `vim` aliases | https://github.com/neovim/neovim |
| go | `~/go/bin` on PATH, `go install` tools | https://go.dev |
| rust (rustup) | `~/.cargo/bin` on PATH, `cargo install` tools | https://rustup.rs |
| python3 | `python` alias, `createvenv` / `activate` | https://www.python.org |
| cheat | cheatsheets | https://github.com/cheat/cheat |
| navi | interactive cheatsheets | https://github.com/denisidoro/navi |
| Nerd Font | icons for eza / starship / Terminal-Icons | https://www.nerdfonts.com |
| mysql-client | macOS only, on PATH via Homebrew | https://formulae.brew.sh/formula/mysql-client |


## Install

Each script is safe to re-run; it skips what is already installed and does not touch
any config files. Link configs afterwards with `create_symlinks.sh` / `create_symlinks_windows.ps1`.

| OS | Command | How tools are installed |
|----|---------|-------------------------|
| Arch / Omarchy | `./setup.sh` (or `setup/arch.sh`) | pacman; cheat via `go install` |
| Debian / Ubuntu | `./setup.sh` (or `setup/debian.sh`) | apt for what's current enough; fzf, neovim, starship from upstream into `~/.local/bin`; atuin, navi, eza via `cargo install` |
| macOS | `./setup.sh` (or `setup/macos.sh`) | Homebrew (installed if missing); rustup from upstream |
| Windows | `.\setup\windows.ps1` (PowerShell 7) | winget + PSGallery; cheat via `go install` |

Atuin's own installer (`setup.atuin.sh`) and `atuin setup` are avoided on purpose: both
append to `~/.zshrc` / `$PROFILE`, which are symlinks into this repo and already init atuin.

SSH agent on Windows: use the built-in `ssh-agent` service instead of keychain
(`Get-Service ssh-agent | Set-Service -StartupType Automatic; Start-Service ssh-agent`).


## Atuin setup (all OSes)

Config lives in `atuin/config.toml`, symlinked to `~/.config/atuin/config.toml` by
`create_symlinks.sh` / `create_symlinks_windows.ps1` (atuin uses `~/.config/atuin` on every OS).

```sh
atuin login -u <user>     # first machine: atuin register -u <user> -e <email>
atuin import auto         # pull in existing shell history
atuin sync
```
Use the same encryption key on every machine (`atuin key` on the first one prints it).
