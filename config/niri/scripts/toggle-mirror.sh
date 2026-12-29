#!/usr/bin/env bash
set -euo pipefail

if pgrep -x wl-mirror >/dev/null 2>&1; then
  pkill -x wl-mirror
  exit 0
fi

if ! command -v wl-mirror >/dev/null 2>&1; then
  notify-send "wl-mirror not found" "Install wl-mirror first (e.g. sudo pacman -S wl-mirror)" 2>/dev/null || true
  exit 1
fi

if ! niri msg -j outputs | jq -e '.["HDMI-A-1"]' >/dev/null 2>&1; then
  notify-send "Mirror failed" "HDMI-A-1 is not connected" 2>/dev/null || true
  exit 1
fi

export __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/50_mesa.json
exec wl-mirror --fullscreen-output HDMI-A-1 eDP-1
