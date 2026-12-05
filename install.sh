#!/usr/bin/env bash
# Install airplay2-tools for the current user.
set -euo pipefail
cd "$(dirname "$0")"

if ! flatpak info dev.geopjr.Turntable >/dev/null 2>&1; then
  echo "Turntable is not installed. Install it with:" >&2
  echo "  flatpak install --user -y flathub dev.geopjr.Turntable" >&2
  exit 1
fi

apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
install -D -m644 desktop/shairport-sync.desktop "$apps/shairport-sync.desktop"
update-desktop-database "$apps" 2>/dev/null || true
echo "Installed $apps/shairport-sync.desktop"
