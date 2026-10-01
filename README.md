# nixos-laptop

A separate, modular NixOS configuration for my laptop.

## Goals

- KDE Plasma 6 remains installed as the primary full desktop environment
- Hyprland is also available as a Wayland compositor, with Noctalia Shell
- IBM Plex, Inter, JetBrains Mono, and Noto fonts
- Flakes for reproducible system builds
- Home Manager configures [areofyl/fetch](https://github.com/areofyl/fetch) with useful hardware, desktop, and system information
- Flatpak enabled for additional desktop applications
- VLC for media playback, LibreOffice for productivity, and Zoom for meetings
- Proton VPN, Proton Mail & Calendar, Proton Mail Bridge, Proton Pass, and Proton Authenticator packages
- Separate Nix modules for desktop, boot, networking, fonts, and development tools

## Initial setup

1. Install NixOS on the laptop and generate its hardware configuration.
2. Copy the generated `/etc/nixos/hardware-configuration.nix` into this repository's root.
3. Review the bootloader and filesystem settings for the actual installation before rebuilding.
4. Run `nix flake check` and evaluate the intended NixOS configuration before switching.

The hardware configuration is intentionally not checked in yet: it must be generated on the target laptop. Never commit disk-encryption keys, passwords, private keys, or other secrets.

## Fetch

The flake uses the upstream `areofyl-fetch` input and imports its Home Manager module in `home.nix`. Fetch is configured for the `imani` user and displays OS, host, kernel, uptime, package count, shell, display, window manager, terminal, CPU, GPU, memory, disk, and battery information. The label color is left at the module default. Home Manager manages the config file under `~/.config/fetch/config`.

## Starting Noctalia in Hyprland

Noctalia is enabled through its NixOS module. To launch it automatically in your Hyprland session, add this to `~/.config/hypr/hyprland.conf` if needed:

```ini
exec-once = noctalia-shell
```

KDE Plasma remains available from SDDM; enabling Hyprland does not replace or remove Plasma.

## Proton notes

The configuration installs Proton VPN, Proton Mail & Calendar, Proton Mail Bridge, Proton Pass, and Proton Authenticator where available in nixpkgs. You'll still need to sign in and configure the apps after installation. Proton Mail Bridge is for connecting a desktop mail client to Proton Mail. Proton Drive does not currently have an official native Linux desktop sync client in this package list; use its web app for Drive access.
