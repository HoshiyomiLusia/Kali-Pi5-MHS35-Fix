# MHS3.5 LCD Fix (Kali + Pi 5)

Installer for the MHS3.5 (ILI9486) SPI LCD on a **Raspberry Pi 5** running **Kali Linux**.
One command puts the Xfce desktop on the 3.5" screen and sets up its touch input.

## Install

```bash
git clone https://github.com/HoshiyomiLusia/Kali-Pi5-MHS35-Fix.git
cd Kali-Pi5-MHS35-Fix
sudo ./install.sh
```

The Pi reboots automatically; the desktop comes up on the LCD. Add `--no-reboot` to reboot yourself.

Touch uses a generic calibration, so it may be a few pixels off near the edges. To fine-tune, edit the `LIBINPUT_CALIBRATION_MATRIX` value in `/etc/udev/rules.d/99-mhs35.rules` and reboot.

## Rotate

```bash
sudo ./rotate.sh 270   # 0 | 90 | 180 | 270
```

## License

Scripts: MIT. The overlay (`vendor/mhs35-overlay.dtb`) and calibration values come from [LCDWiki](https://github.com/lcdwiki/LCD-show-kali).
