#!/bin/bash
set -e

if [ "$EUID" -ne 0 ]; then echo "Error: Run as root"; exit 1; fi

ANGLE=$1
CALI_FILE="./vendor/99-calibration.conf-mhs35-$ANGLE"

# Validate input
if [[ ! "$ANGLE" =~ ^(0|90|180|270)$ ]]; then
    echo "Usage: sudo ./rotate.sh [0|90|180|270]"
    exit 1
fi

# Check calibration file
if [ ! -f "$CALI_FILE" ]; then echo "Error: Missing calibration file for $ANGLE degree"; exit 1; fi

# Detect config path
CONFIG="/boot/firmware/config.txt"
[ ! -d "/boot/firmware" ] && CONFIG="/boot/config.txt"

echo "Rotating to $ANGLE degrees..."

# Update display rotation
sed -i "s/dtoverlay=mhs35:rotate=[0-9]*/dtoverlay=mhs35:rotate=$ANGLE/g" "$CONFIG"

# Update touch calibration
mkdir -p /etc/X11/xorg.conf.d
cp "$CALI_FILE" /etc/X11/xorg.conf.d/99-calibration.conf

echo "Done. Rebooting..."
sleep 2
reboot