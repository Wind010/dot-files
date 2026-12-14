#!/usr/bin/env bash
# Pick the right setup/<os>.sh for this machine. Windows: run setup\windows.ps1.
set -euo pipefail
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/setup"

case "$(uname)" in
    Darwin) exec "$dir/macos.sh" ;;
    Linux)
        . /etc/os-release
        case " ${ID} ${ID_LIKE:-} " in
            *" arch "*)                 exec "$dir/arch.sh" ;;
            *" debian "*|*" ubuntu "*)  exec "$dir/debian.sh" ;;
        esac
        echo "Unsupported distro: ${ID}. Use setup/arch.sh or setup/debian.sh manually." >&2
        exit 1 ;;
    *) echo "Unsupported OS: $(uname). On Windows run setup\\windows.ps1" >&2; exit 1 ;;
esac
