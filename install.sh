#!/bin/bash
# buttertodo installer

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_BIN="${HOME}/.local/bin"
INSTALL_CONFIG="${HOME}/.config/buttertodo"
INSTALL_DATA="${HOME}/.local/share/buttertodo"

echo "Installing buttertodo..."

# Check for rofi
if ! command -v rofi &> /dev/null; then
    echo "Warning: rofi is not installed"
    echo "The CLI will work, but the GUI requires rofi"
    echo "Install with: sudo apt install rofi (Debian/Ubuntu)"
    echo "              sudo pacman -S rofi (Arch)"
    echo "              sudo dnf install rofi (Fedora)"
    echo ""
fi

# Check for notify-send (optional)
if ! command -v notify-send &> /dev/null; then
    echo "Note: notify-send is not installed (optional)"
    echo "Install for desktop notifications:"
    echo "              sudo apt install libnotify-bin (Debian/Ubuntu)"
    echo "              sudo pacman -S libnotify (Arch)"
    echo "              sudo dnf install libnotify (Fedora)"
    echo ""
fi

# Create directories
mkdir -p "$INSTALL_BIN"
mkdir -p "$INSTALL_CONFIG"
mkdir -p "$INSTALL_DATA"

# Install script
cp "$SCRIPT_DIR/buttertodo" "$INSTALL_BIN/buttertodo"
chmod +x "$INSTALL_BIN/buttertodo"

# Install theme
cp "$SCRIPT_DIR/theme.rasi" "$INSTALL_CONFIG/theme.rasi"

# Check if ~/.local/bin is in PATH
if [[ ":$PATH:" != *":$INSTALL_BIN:"* ]]; then
    echo ""
    echo "Note: $INSTALL_BIN is not in your PATH"
    echo "Add this to your shell rc file:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
fi

echo "Done!"
echo ""
echo "Installed:"
echo "  $INSTALL_BIN/buttertodo"
echo "  $INSTALL_CONFIG/theme.rasi"
