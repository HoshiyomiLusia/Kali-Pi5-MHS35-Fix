# MHS3.5 LCD Driver Fix (Kali + Pi 5)

Safe installer for MHS3.5 LCD on **Raspberry Pi 5** running **Kali Linux**.
Fixes original vendor script issues (broken boot/network) by preserving UUIDs and using modern `/boot/firmware` paths.

## Usage

**Install:**
```bash
git clone https://github.com/HoshiyomiLusia/Kali-Pi5-MHS35-Fix.git
cd Kali-Pi5-MHS35-Fix
sudo ./install.sh
```

**Rotate (0/90/180/270):**

```bash
sudo ./rotate.sh 180
```

*(System reboots automatically after install or rotation)*

## License

* **Scripts**: MIT License.
* **Drivers**: `.dtb` and calibration files belong to [LCDWiki](https://github.com/lcdwiki/LCD-show-kali) (included for hardware compatibility).