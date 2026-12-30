#!/bin/bash
# Change the MHS3.5 screen orientation and its matching touch calibration.
set -e

cd "$(dirname "$0")"
SCRIPTS="./scripts"

if [ "$EUID" -ne 0 ]; then echo "Run as root: sudo ./rotate.sh [0|90|180|270]"; exit 1; fi

ANGLE="$1"
REBOOT_ARG=""
[ "$2" = "--no-reboot" ] && REBOOT_ARG="--no-reboot"
if [[ ! "$ANGLE" =~ ^(0|90|180|270)$ ]]; then
    echo "Usage: sudo ./rotate.sh [0|90|180|270] [--no-reboot]"
    exit 1
fi

CONFIG="/boot/firmware/config.txt"; [ -f "$CONFIG" ] || CONFIG="/boot/config.txt"

echo "Rotating display to $ANGLE..."
sed -i "s/^dtoverlay=mhs35:rotate=[0-9]*/dtoverlay=mhs35:rotate=$ANGLE/" "$CONFIG"

echo "Updating touch calibration and finishing..."
exec sh "$SCRIPTS/mhs35-apply" "$ANGLE" $REBOOT_ARG
