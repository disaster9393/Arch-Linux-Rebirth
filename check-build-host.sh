#!/usr/bin/env bash
set -euo pipefail

fail() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }

[[ "$(uname -s)" == "Linux" ]] || fail "Build on Arch Linux."
[[ -r /etc/arch-release ]] || fail "This prototype expects an Arch Linux build host."
command -v pacman >/dev/null || fail "pacman was not found."
command -v mkarchiso >/dev/null || fail "Install archiso: sudo pacman -S archiso."
[[ -d /usr/share/archiso/configs/releng ]] || fail "The archiso releng profile is missing."

printf 'Build host checks passed.\n'
