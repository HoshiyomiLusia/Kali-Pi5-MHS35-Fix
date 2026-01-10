#!/bin/bash
set -e

# Path definitions
DTB_FILE="./vendor/mhs35-overlay.dtb"
BOOT_DIR="/boot/firmware"
[ ! -d "$BOOT_DIR" ] && BOOT_DIR="/boot" # Auto-detect path
CONFIG="$BOOT_DIR/config.txt"
CMDLINE="$BOOT_DIR/cmdline.txt"

# Root check
if [ "$EUID" -ne 0 ]; then echo "Error: Run as root"; exit 1; fi

# Verify vendor file
if [ ! -f "$DTB_FILE" ]; then echo "Error: Missing $DTB_FILE"; exit 1; fi

echo "Installing dependencies..."
apt-get update -qq
# Try repo install first, fail silently to local deb if needed
apt-get install -y xserver-xorg-input-evdev 2>/dev/null || dpkg -i ./xserver-xorg-input-evdev*.deb

echo "Configuring boot files..."
# Install overlay
mkdir -p "$BOOT_DIR/overlays"
cp "$DTB_FILE" "$BOOT_DIR/overlays/mhs35.dtbo"

# Backup config
cp "$CONFIG" "$CONFIG.bak.$(date +%s)"

# Clean old config
sed -i '/dtoverlay=mhs35/d' "$CONFIG"
sed -i '/dtparam=spi=on/d' "$CONFIG"

# Append new config
cat >> "$CONFIG" <<EOF
[all]
dtparam=spi=on
dtoverlay=mhs35:rotate=90
EOF

# Enable console display (fbcon)
if ! grep -q "fbcon=map:10" "$CMDLINE"; then
    sed -i 's/$/ fbcon=map:10/' "$CMDLINE"
fi

echo "Configuring X11..."
# Disable libinput to allow evdev to work
[ -f /etc/X11/xorg.conf.d/40-libinput.conf ] && mv /etc/X11/xorg.conf.d/40-libinput.conf /etc/X11/xorg.conf.d/40-libinput.conf.disabled

touch ./.have_installed
echo "Done. Rebooting..."
sleep 2
reboot