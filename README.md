# MHS3.5 LCD Fix (Kali + Pi 5)

MHS3.5 (ILI9486) SPI LCD on Raspberry Pi 5, Kali Linux.

## Install

```bash
git clone https://github.com/HoshiyomiLusia/Kali-Pi5-MHS35-Fix.git
cd Kali-Pi5-MHS35-Fix
sudo ./install.sh
```

Reboots when done. `--no-reboot` to skip.

Touch calibration: `LIBINPUT_CALIBRATION_MATRIX` in `/etc/udev/rules.d/99-mhs35.rules`.

## Rotate

```bash
sudo ./rotate.sh 270   # 0 | 90 | 180 | 270
```

## License

MIT. Overlay and calibration values from [LCDWiki](https://github.com/lcdwiki/LCD-show-kali).
