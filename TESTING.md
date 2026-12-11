# Snow OS installable build: test plan (Acer Chromebook 512, board: sparky)

## Before you start
- Back up everything on the Chromebook. Full ROM firmware replaces ChromeOS's boot firmware.
- Confirm your firmware is UEFI Full ROM, and that hardware write protection is off.
- Use a USB stick of 16 GB or more. The ISO is several gigabytes.

## Step 1: Stock Fedora test
Boot a Fedora Workstation Live USB first. If it doesn't reach a desktop, Wi-Fi, and sound, fix that before testing Snow OS.
Run `uname -r` in a terminal. The Chrultrabook docs ask for kernel 6.19 or newer on this kind of device. An older kernel may fail on some hardware.

## Step 2: Build on a Fedora machine
Run `./build-snow-os.sh` on Fedora (or a Fedora VM). The script first checks that every package exists in that Fedora release, so a missing name stops the build early. The build takes a long time and needs 30 GB of free disk space. The ISO appears in `out/`.

## Step 3: Write the ISO to USB
Run `lsblk` to find the stick, then write the image:
`sudo dd if=out/<name>.iso of=/dev/sdX bs=4M status=progress oflag=sync`
Replace `sdX` with your stick's device. dd overwrites the target without asking.

## Step 4: Boot the live USB and test
- Boot from USB using the boot menu (see the MrChromebox "Booting Your OS" page).
- At the login screen, log in as `snow` with password `snowos`. Choose "Snow OS" from the session menu, or GNOME for the regular desktop.
- Check each item:
  - [ ] Snow OS opens full screen
  - [ ] Wi-Fi connects (GNOME Quick Settings)
  - [ ] Sound plays from the speakers and headphone jack
  - [ ] Keyboard, including the top row
  - [ ] Touchpad: pointer, click, tap, two-finger scroll
  - [ ] Brightness and volume keys work
  - [ ] Battery level shows
  - [ ] Snow OS apps open and work (Files, Notepad, Calculator, Settings, Browser, Calendar, Terminal, Minesweeper, Breakout, Photos & Video)
  - [ ] Close the lid, reopen it, and check the session comes back
  - [ ] Power off and boot again

## Step 5: Install to the internal drive
From the GNOME desktop in the live session, choose "Install to Hard Drive". Follow the installer, then reboot without the USB stick.
After installing, the default `snow` account is still on the system with the password `snowos`. Change its password or delete the account, and create your own user during the install.
Repeat the checklist on the installed system.

## Known limits
- The Snow OS Browser runs inside a web page, so most large websites won't load in it. Use Chromium from the GNOME menu for normal browsing.
- Wi-Fi, Bluetooth, and brightness controls in Snow OS's Settings are placeholders. Use GNOME's Quick Settings for real control.
- Snow OS's files are saved in the browser's storage, not in a normal folder on disk.

## Reporting results
Send me the board name (sparky), the output of `uname -r`, the build date, which checklist items failed, and any error text from the failed step (for installer problems, the output of `journalctl -b`).
