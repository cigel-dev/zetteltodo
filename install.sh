#!/bin/bash
# buttertodo installer

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_BIN="${HOME}/.local/bin"
INSTALL_CONFIG="${HOME}/.config/buttertodo"
INSTALL_SYSTEMD="${HOME}/.config/systemd/user"
BUTTER_DIR="${HOME}/.butter"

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

# Check for at (recommended for exact-time reminders)
if ! command -v at &> /dev/null; then
    echo "Recommended: 'at' is not installed"
    echo "Reminders will still work via the systemd timer, but 'at' provides exact-time precision"
    echo "Install with: sudo apt install at (Debian/Ubuntu)"
    echo "              sudo pacman -S at (Arch)"
    echo "              sudo dnf install at (Fedora)"
    echo ""
fi

# Check for notify-send (optional)
if ! command -v notify-send &> /dev/null; then
    echo "Note: notify-send not installed (optional)"
    echo "Install with: sudo apt install libnotify-bin (Debian/Ubuntu)"
    echo "              sudo pacman -S libnotify (Arch)"
    echo "              sudo dnf install libnotify (Fedora)"
    echo ""
fi

# Create directories
mkdir -p "$INSTALL_BIN"
mkdir -p "$INSTALL_CONFIG"
mkdir -p "$INSTALL_SYSTEMD"
mkdir -p "$BUTTER_DIR"

# Install script
cp "$SCRIPT_DIR/bin/buttertodo" "$INSTALL_BIN/buttertodo"
chmod +x "$INSTALL_BIN/buttertodo"

# Install themes
cp "$SCRIPT_DIR/config/theme.rasi" "$INSTALL_CONFIG/theme.rasi"
cp "$SCRIPT_DIR/config/quick.rasi" "$INSTALL_CONFIG/quick.rasi"

# Install systemd timer for due date notifications
cp "$SCRIPT_DIR/systemd/buttertodo-check.timer" "$INSTALL_SYSTEMD/buttertodo-check.timer"
cp "$SCRIPT_DIR/systemd/buttertodo-check.service" "$INSTALL_SYSTEMD/buttertodo-check.service"

# Ask about enabling notifications
echo ""
echo "Enable due date notifications? (checks every 30 minutes)"
read -p "[Y/n] " enable_timer
if [[ ! "$enable_timer" =~ ^[Nn]$ ]]; then
    systemctl --user daemon-reload
    systemctl --user enable --now buttertodo-check.timer
    echo "Notifications enabled!"
else
    echo "Skipped. Enable later with:"
    echo "  systemctl --user enable --now buttertodo-check.timer"
fi

# Check if ~/.local/bin is in PATH
if [[ ":$PATH:" != *":$INSTALL_BIN:"* ]]; then
    echo ""
    echo "Note: $INSTALL_BIN is not in your PATH"
    echo "Add this to your shell rc file:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
fi

echo ""
echo "Done!"
echo ""
echo "Installed:"
echo "  $INSTALL_BIN/buttertodo"
echo "  $INSTALL_CONFIG/theme.rasi"
echo "  $INSTALL_CONFIG/quick.rasi"
echo "  $INSTALL_SYSTEMD/buttertodo-check.timer"
echo "  $INSTALL_SYSTEMD/buttertodo-check.service"
echo ""
echo "Data: $BUTTER_DIR/todos.md"
