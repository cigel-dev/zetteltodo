#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_BIN="${HOME}/.local/bin"
INSTALL_CONFIG="${HOME}/.config/zetteltodo"
ORG_DIR="${ZETTELTODO_ORG_DIR:-${HOME}/org}"

mkdir -p "$INSTALL_BIN" "$INSTALL_CONFIG" "$ORG_DIR"
touch "$ORG_DIR/todo.org"

cp "$SCRIPT_DIR/bin/zetteltodo" "$INSTALL_BIN/zetteltodo"
chmod +x "$INSTALL_BIN/zetteltodo"
cp "$SCRIPT_DIR/config/theme.rasi" "$INSTALL_CONFIG/theme.rasi"
cp "$SCRIPT_DIR/config/quick.rasi" "$INSTALL_CONFIG/quick.rasi"

if [ -d "$SCRIPT_DIR/systemd" ] && command -v systemctl &>/dev/null; then
    mkdir -p "$HOME/.config/systemd/user"
    cp "$SCRIPT_DIR/systemd/"* "$HOME/.config/systemd/user/" 2>/dev/null || true
    systemctl --user daemon-reload 2>/dev/null || true
fi

echo "✓ zetteltodo installiert nach $INSTALL_BIN/zetteltodo (Daten: $ORG_DIR/todo.org)"
