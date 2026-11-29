#!/usr/bin/env bash
# Launcher for the Ulanzi D200X OpenDeck device plugin.
#
# OpenDeck invokes this with:
#   -port <N> -pluginUUID <UUID> -registerEvent registerPlugin -info <JSON>
#
# When OpenDeck runs as a Flatpak, native plugins are started *inside* the
# sandbox, where the host's python3/hidapi and /dev/hidraw* are not reachable.
# `flatpak-spawn --host` (OpenDeck holds org.freedesktop.Flatpak=talk) runs the
# plugin on the host instead.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN="$SCRIPT_DIR/d200x_plugin.py"

# hidapi, Pillow and websockets come from distro packages, so use the distro's
# interpreter: a pyenv/mise/conda python3 earlier on PATH won't have them.
PY=python3
[[ -x /usr/bin/python3 ]] && PY=/usr/bin/python3

if command -v flatpak-spawn >/dev/null 2>&1; then
	exec flatpak-spawn --host "$PY" "$PLUGIN" "$@"
else
	exec "$PY" "$PLUGIN" "$@"
fi
