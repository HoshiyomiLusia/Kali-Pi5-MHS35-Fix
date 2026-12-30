#!/bin/bash
# MHS3.5 LCD installer for Raspberry Pi 5 on Kali Linux.
# Puts the Xfce desktop on the 3.5" SPI screen and calibrates its touch.
set -e

ROTATE=270
REBOOT_ARG=""
[ "$1" = "--no-reboot" ] && REBOOT_ARG="--no-reboot"

cd "$(dirname "$0")"
VENDOR="./vendor"
SCRIPTS="./scripts"

if [ "$EUID" -ne 0 ]; then echo "Run as root: sudo ./install.sh"; exit 1; fi

BOOT="/boot/firmware"; [ -d "$BOOT" ] || BOOT="/boot"
CONFIG="$BOOT/config.txt"
CMDLINE="$BOOT/cmdline.txt"
DTB="$VENDOR/mhs35-overlay.dtb"
[ -f "$DTB" ] || { echo "Missing $DTB"; exit 1; }

echo "[1/5] Installing the fbdev X driver..."
apt-get update -qq
apt-get install -y xserver-xorg-video-fbdev

echo "[2/5] Installing the device tree overlay..."
install -D -m644 "$DTB" "$BOOT/overlays/mhs35.dtbo"

echo "[3/5] Configuring boot files..."
[ -f "$CONFIG.mhs35-orig" ] || cp "$CONFIG" "$CONFIG.mhs35-orig"
sed -i '/^dtparam=spi=on/d; /^dtoverlay=mhs35/d' "$CONFIG"
{ echo "dtparam=spi=on"; echo "dtoverlay=mhs35:rotate=$ROTATE"; } >> "$CONFIG"
grep -q "fbcon=map:10" "$CMDLINE" || sed -i 's/$/ fbcon=map:10/' "$CMDLINE"

echo "[4/5] Putting the desktop on the SPI screen..."
install -D -m755 "$SCRIPTS/mhs35-xconf" /usr/local/sbin/mhs35-xconf
install -D -m644 "$SCRIPTS/mhs35-xconf.service" /etc/systemd/system/mhs35-xconf.service
systemctl enable mhs35-xconf.service
# Undo the old evdev-based installer if it had disabled libinput.
if [ -f /etc/X11/xorg.conf.d/40-libinput.conf.disabled ]; then
    mv /etc/X11/xorg.conf.d/40-libinput.conf.disabled /etc/X11/xorg.conf.d/40-libinput.conf
fi

echo "[5/5] Calibrating touch and finishing..."
exec sh "$SCRIPTS/mhs35-apply" "$ROTATE" $REBOOT_ARG
