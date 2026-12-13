# Design direction

Arch Linux Rebirth uses a macOS-inspired desktop language without copying
Apple artwork, icons, fonts, trademarks or proprietary UI assets.

## Principles
- Dark navy / violet wallpaper with subtle gradients.
- Calm typography using Noto Sans.
- Papirus-Dark icon theme.
- KDE Plasma remains the native desktop and settings environment.
- A top-panel + dock workflow is a target for a later tested Plasma layout.
- Keyboard navigation and accessibility must remain practical.

## Current implementation
The prototype installs KDE Plasma, Papirus-Dark and Noto fonts and sets
Breeze Dark as the initial color scheme. The wallpaper is installed under
`/usr/share/wallpapers/Rebirth/`. Wallpaper selection and the exact panel
layout may still need to be set in Plasma's desktop settings after boot.
