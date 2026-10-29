# nixos-laptop

A separate, modular NixOS configuration for my laptop.

## Goals

- Install NixOS using the graphical installer, then configure the desktop from a terminal
- KDE Plasma 6 remains installed as the primary full desktop environment
- Hyprland is also available as a Wayland compositor, with a custom pastel Quickshell setup (CozyShell)
- IBM Plex, Inter, JetBrains Mono, and Noto fonts
- Flakes for reproducible system builds
- Home Manager configures [areofyl/fetch](https://github.com/areofyl/fetch) with useful hardware, desktop, and system information
- Flatpak enabled for additional desktop applications
- VLC for media playback, LibreOffice for productivity, and Zoom for meetings
- Proton VPN, Proton Mail & Calendar, Proton Mail Bridge, Proton Pass, and Proton Authenticator packages
- Separate Nix modules for desktop, boot, networking, fonts, and development tools

## Installation workflow

The intended workflow is: **graphical installer → minimal terminal-only NixOS → apply this configuration → reboot into the configured desktop.**

### 1. Install base NixOS graphically

1. Boot the official NixOS graphical installer USB.
2. Use the graphical installer to partition the drive and install NixOS.
3. Select **No desktop environment** (or the equivalent minimal option) so the initial system boots to a terminal rather than installing a desktop you don't plan to use.
4. Create the user `imani` during installation to match this configuration.
5. Finish installation and reboot into the newly installed system.

### 2. Connect to the internet and get this repository

Log in at the terminal. Make sure networking works, then clone the configuration:

```bash
git clone https://github.com/Illumanii/nixos-laptop.git
cd nixos-laptop
```

If Git is not available in the installed system, use the NixOS live USB environment or temporarily make Git available with `nix --extra-experimental-features 'nix-command flakes' shell nixpkgs#git`.

### 3. Add the machine's hardware configuration

The graphical installer generates a hardware-specific file at `/etc/nixos/hardware-configuration.nix`. Copy it into this repository's root, because `configuration.nix` imports it:

```bash
cp /etc/nixos/hardware-configuration.nix ./hardware-configuration.nix
```

Review `modules/boot.nix` and the generated hardware configuration before rebuilding. This repository currently enables systemd-boot with EFI variables, so verify the laptop uses a compatible UEFI setup. Keep the generated filesystem and swap settings appropriate for the actual installation.

Nix flakes need the copied hardware file to be tracked by Git when building from a Git checkout. Stage it locally (do not commit or push machine-specific configuration unless you intend to):

```bash
git add hardware-configuration.nix
```

Never publish disk-encryption details, secrets, passwords, or private keys.

### 4. Build and apply the configuration

From the repository directory, build first to catch configuration errors without switching:

```bash
sudo nixos-rebuild build --flake "$PWD#nixos-laptop"
```

If the build succeeds, activate the configuration:

```bash
sudo nixos-rebuild switch --flake "$PWD#nixos-laptop"
```

This applies the configuration from GitHub locally: KDE Plasma, Hyprland, CozyShell (Quickshell), fonts, applications, Flatpak, and the Home Manager setup for Fetch. It does not push your local hardware file to GitHub.

### 5. Reboot and log in

Once the switch completes, reboot:

```bash
sudo reboot
```

At the login screen, choose KDE Plasma or Hyprland as your session. Noctalia is enabled through its NixOS module; if its shell does not start automatically in Hyprland, check the Noctalia documentation and the session setup.

## Fetch

The flake uses the upstream `areofyl-fetch` input and imports its Home Manager module in `home.nix`. Fetch is configured for the `imani` user and displays OS, host, kernel, uptime, package count, shell, display, window manager, terminal, CPU, GPU, memory, disk, and battery information. The label color is left at the module default. Home Manager manages the config file under `~/.config/fetch/config`.

## Proton notes

The configuration installs Proton VPN, Proton Mail & Calendar, Proton Mail Bridge, Proton Pass, and Proton Authenticator where available in nixpkgs. You'll still need to sign in and configure the apps after installation. Proton Mail Bridge is for connecting a desktop mail client to Proton Mail. Proton Drive does not currently have an official native Linux desktop sync client in this package list; use its web app for Drive access.


## CozyShell

CozyShell is the custom Quickshell setup in `dotfiles/quickshell`. It starts with a rounded Catppuccin-inspired bar using warm dark surfaces, lavender and pink accents, and a small clock. The palette lives in `Theme.qml` so later widgets can share the same colors.

Quickshell is installed and managed by Home Manager. Its user service starts with `graphical-session.target` during a Wayland session. This is an initial foundation; workspace controls, the system tray, launcher popup, notifications, and control center can be added as separate QML components.
