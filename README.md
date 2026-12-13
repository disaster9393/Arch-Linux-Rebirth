# Arch Linux Rebirth

**Arch-based community distribution concept · 0.1.0 · x86_64**

Arch Linux Rebirth is an early, reproducible ISO profile built on top of the
official `archiso` `releng` profile. It adds KDE Plasma, a macOS-inspired
desktop direction, branding assets, and a small set of quality-of-life defaults.

> Status: development prototype. The generated ISO is a live environment.
> It does not yet include a configured graphical installer, signed release
> process, independent package repository, or long-term support guarantees.

## Features in this prototype

- Arch Linux live ISO built with `archiso`
- KDE Plasma desktop and Wayland session
- SDDM display manager
- NetworkManager, PipeWire, Firefox, Dolphin and Konsole
- Papirus-Dark icon theme and a custom Rebirth wallpaper
- Zsh prompt with Fastfetch
- English and Russian locale generation

## Build requirements

Build on an up-to-date Arch Linux installation. You need internet access and
enough free disk space for downloaded packages and the ISO (allow at least
20–30 GB to be comfortable).

Install the build dependencies:

```bash
sudo pacman -Syu
sudo pacman -S --needed archiso git
```

Clone or unpack this project, then run:

```bash
cd arch-linux-rebirth
./scripts/build-iso.sh
```

The script uses `/usr/share/archiso/configs/releng` as its upstream bootable
profile, overlays the Rebirth files, and writes the ISO to `out/`.

To test the image in QEMU, install `qemu-desktop` and `edk2-ovmf`, then use:

```bash
run_archiso -i out/rebirth-0.1.0-x86_64.iso
```

The exact ISO filename may include a build date or differ according to the
installed `archiso` release. Check `out/` for the generated file.

## Project layout

```text
arch-linux-rebirth/
├── README.md
├── LICENSE
├── VERSION
├── packages/
│   └── packages.x86_64
├── profile/
│   └── airootfs/
│       ├── etc/
│       │   ├── motd
│       │   └── skel/
│       │       ├── .zshrc
│       │       └── .config/kdeglobals
│       └── usr/share/wallpapers/Rebirth/
│           └── contents/images/1920x1080.svg
├── scripts/
│   ├── build-iso.sh
│   └── check-build-host.sh
└── docs/
    ├── ROADMAP.md
    └── DESIGN.md
```

## Important notes

- This project does not replace or claim to be an official Arch Linux release.
- The build script copies the installed official `releng` profile so the
  bootloader and live-system plumbing stay aligned with the installed
  `archiso` package.
- Review package availability and test the ISO in a virtual machine before
  using it on physical hardware.
- Do not use an experimental ISO as the only copy of important data.
- The wallpaper is original project artwork. The macOS-inspired visual
  direction does not include Apple trademarks or proprietary assets.
