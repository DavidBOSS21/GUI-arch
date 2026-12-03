# Gui-Arch (V0.1)

A custom Arch Linux live/rescue ISO builder with a KDE Plasma desktop and the
Calamares graphical installer. Unofficial: not affiliated with or endorsed by Arch Linux.

## Status

V0.1 has only been tested in **VirtualBox with UEFI firmware**.
Not tested yet: real hardware, legacy BIOS boot, other hypervisors.
A bigger customization release is planned as V0.5.

## What you get

- A live KDE Plasma session with a few rescue tools (GParted, TestDisk, ddrescue, smartmontools and more).
- A Calamares installer. The installed system does not keep the installer, the live
  account, or the heavy rescue tools. GParted, TestDisk, ddrescue and smartmontools stay.

## Requirements to build

- An Arch-based host with `archiso` installed (`sudo pacman -S archiso`).
- No extra repositories are needed: the profile only uses `core`, `extra` and the bundled `local_repo`.
- About 15 GB of free space in `/tmp` (it is usually RAM-backed) and an internet connection.
- `sudo` access. The build script asks for your password.

## Build

1. Open a terminal and type `bash`.
2. Run `bash automated-setup.sh` from this folder (or drag the script into the terminal).
3. The script prints where the finished `.iso` was saved.

If something stops working, run the script again.

## Live session

The live ISO has no password. Press Enter when asked.

## Known limitations

- The optional online program picker in the installer is not finished yet.
- The installer still shows default Calamares branding text.
- The installer's `calamares-git` package is prebuilt and kept in `local_repo/`.

## Third-party software

- [Calamares](https://calamares.io/) is licensed under the GPL-3.0-or-later. The bundled
  package was built from upstream commit `d62849a39` (3.4.2.r20).
- Arch Linux and its logo are trademarks of Arch Linux; this project is not affiliated with them.

## Disclaimer

Since this project and the resulting ISO are meant to be as simple and lightweight
as possible while still being relatively user friendly, I cannot be held responsible
for any damage or corruption to any data that may occur.
As an Arch user (current or soon to be), you are responsible for your own data.
