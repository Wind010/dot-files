#!/bin/bash
set -e

# Default dotfiles repo location is current directory, or use first argument
GIT_REPO_FOR_DOTFILES="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"

HYPR_CONFIG_DIR="$HOME/.config/hypr"

# Hyprland's native config entry point + user override modules (Lua).
LUA_FILES=(
    "hyprland.lua"
    "bindings.lua"
    "monitors.lua"
    "input.lua"
    "looknfeel.lua"
    "autostart.lua"
)

# Configs read directly by separate daemons/processes, not by hyprland.lua.
CONF_FILES=(
    "hypridle.conf"
    "hyprlock.conf"
    "hyprsunset.conf"
    "xdph.conf"
)

if [ ! -d "$HYPR_CONFIG_DIR" ]; then
    echo "📂 Creating directory: $HYPR_CONFIG_DIR"
    mkdir -p "$HYPR_CONFIG_DIR"
fi

for FILE in "${LUA_FILES[@]}" "${CONF_FILES[@]}"; do
    LINK_PATH="$HYPR_CONFIG_DIR/$FILE"
    TARGET_PATH="$GIT_REPO_FOR_DOTFILES/$FILE"

    if [ -e "$LINK_PATH" ] || [ -L "$LINK_PATH" ]; then
        echo "🗑️  Removing existing $LINK_PATH"
        rm -rf "$LINK_PATH"
    fi

    echo "🔗 Creating symlink: $LINK_PATH → $TARGET_PATH"
    ln -s "$TARGET_PATH" "$LINK_PATH"
done

echo "✅ Successfully applied Hyprland dotfiles!"
