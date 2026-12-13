#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(cat "$ROOT/VERSION")"
WORK="$ROOT/.build/work"
OUT="$ROOT/out"
PROFILE="$ROOT/.build/profile"
UPSTREAM="/usr/share/archiso/configs/releng"

"$ROOT/scripts/check-build-host.sh"

mkdir -p "$ROOT/.build" "$OUT"
rm -rf "$PROFILE"
cp -a "$UPSTREAM" "$PROFILE"

# Add Rebirth packages to the official releng package list without removing
# the packages required for a bootable Archiso live environment.
while IFS= read -r package; do
    package="${package%%#*}"
    package="${package//[[:space:]]/}"
    [[ -z "$package" ]] && continue
    grep -Fxq "$package" "$PROFILE/packages.x86_64" || \
        printf '%s\n' "$package" >> "$PROFILE/packages.x86_64"
done < "$ROOT/packages/packages.x86_64"

# Overlay our system configuration and artwork onto the copied releng profile.
cp -a "$ROOT/profile/airootfs/." "$PROFILE/airootfs/"

# Set release metadata while preserving the boot configuration supplied by
# the installed archiso releng profile.
sed -i \
  -e 's/^iso_name=.*/iso_name="rebirth"/' \
  -e 's/^iso_label=.*/iso_label="REBIRTH_0_1"/' \
  -e 's/^iso_publisher=.*/iso_publisher="Arch Linux Rebirth Project"/' \
  -e 's/^iso_application=.*/iso_application="Arch Linux Rebirth Live\/Rescue DVD"/' \
  "$PROFILE/profiledef.sh"

printf '\nBuilding Arch Linux Rebirth %s...\n' "$VERSION"
printf 'Profile: %s\nOutput:  %s\n\n' "$PROFILE" "$OUT"

sudo mkarchiso -v -w "$WORK" -o "$OUT" "$PROFILE"

printf '\nBuild finished. Check ISO files in: %s\n' "$OUT"
