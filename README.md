# nixos-laptop

A modular, flake-based NixOS configuration for my laptop.

## Features

- Hyprland as the primary Wayland compositor
- SDDM as the graphical login manager
- Quickshell available as the desktop-shell framework
- Pinepuccin-inspired Waybar and Rofi configuration
- Home Manager for user-level configuration
- Areofyl Fetch system information
- Flatpak support
- Development tools, media and productivity applications
- Proton desktop applications available in nixpkgs
- Fish shell helpers for rebuilding and managing the configuration
- Modular NixOS files for boot, desktop, fonts, networking, packages, and Wayland

## Repository layout

- `flake.nix` — flake inputs and the `nixos-laptop` system definition
- `configuration.nix` — main NixOS configuration and module imports
- `hardware-configuration.nix` — generated per-machine hardware settings; add this locally after installation
- `modules/` — modular system configuration
- `programs/` — program-specific system configuration
- `home.nix` — Home Manager user configuration
- `dotfiles/` — Waybar, Rofi, and Fish configuration
- `main.sh` — main setup entry point
- `setup.sh` — installs Fish helpers and backs up the previous system configuration

## Installation

The intended workflow is **graphical installer → minimal NixOS install → clone this repository → add hardware configuration → build → switch**.

### 1. Install base NixOS

1. Boot the official NixOS graphical installer USB.
2. Use the installer to partition the disk and install NixOS.
3. Choose a minimal or no-desktop installation option if available.
4. Create the user `imani` to match this configuration.
5. Reboot into the installed system and make sure networking works.

The configuration expects an x86_64 Linux system and currently configures the hostname as `nixos-laptop`.

### 2. Clone the repository

Clone it directly to `~/nixconfig`, which is the path used by the Fish helper functions:

```bash
git clone https://github.com/Illumanii/nixos-laptop.git ~/nixconfig
cd ~/nixconfig
```

If Git is unavailable, you can temporarily make it available with:

```bash
nix --extra-experimental-features 'nix-command flakes' shell nixpkgs#git
```

### 3. Run setup

Run the main setup entry point:

```bash
cd ~/nixconfig
bash main.sh
```

`main.sh` creates the user configuration directories, runs `setup.sh`, installs the Fish helper functions, and backs up existing system configuration files. It does not replace `.bashrc`; the helpers are for Fish.

The setup script preserves existing backups and stores backups outside the Git repository in:

```text
~/.local/share/nixconfig-backups/
```

It does not automatically rebuild NixOS or modify your repository's Git history.

### 4. Add the machine-specific hardware configuration

The NixOS installer generates `/etc/nixos/hardware-configuration.nix`. Copy it into the repository root:

```bash
cp /etc/nixos/hardware-configuration.nix ~/nixconfig/hardware-configuration.nix
cd ~/nixconfig
git add hardware-configuration.nix
```

The file is machine-specific. Review it and make sure the filesystem, swap, and device settings match this installation. Do not commit or push it to a public repository unless you have checked it and intentionally want to publish it. Never publish secrets, passwords, private keys, or disk-encryption credentials.

The flake needs this file to be included in the local Git checkout for Nix to evaluate the configuration. Staging it with `git add` makes it visible to the flake without requiring a commit.

### 5. Build, then switch

Start by building without activating the new system:

```fish
nrb
```

This runs `sudo nixos-rebuild build --flake ~/nixconfig#nixos-laptop`.

If the build succeeds and you've reviewed the configuration, activate it:

```fish
nrs
```

You can also use the explicit commands from any shell:

```bash
sudo nixos-rebuild build --flake "$HOME/nixconfig#nixos-laptop"
sudo nixos-rebuild switch --flake "$HOME/nixconfig#nixos-laptop"
```

After a successful switch, reboot if needed:

```bash
sudo reboot
```

SDDM is configured as the login manager. Select the Hyprland session at the login screen. Hyprland is enabled with UWSM and XWayland support. Waybar is currently configured to start as a Home Manager user service; Quickshell is installed and available for the desktop-shell configuration. Rofi can be opened with `rofi -show drun`.

## Fish terminal helpers

The functions are installed to `~/.config/fish/conf.d/nixconfig.fish`. Open a new Fish shell, or load them in the current shell:

```fish
source ~/.config/fish/conf.d/nixconfig.fish
```

| Function | Action |
| --- | --- |
| `nxc` | Change to `~/nixconfig` |
| `nrs` | Rebuild and switch using the `nixos-laptop` flake |
| `nrb` | Build without activating |
| `nrt` | Test the configuration for the current boot |
| `nfu` | Update flake inputs |
| `nfc` | Run flake checks |
| `ngs` | Show Git status |
| `ngd` | Show Git diff |
| `ngl` | Show the latest 10 commits |

The helpers do not automatically commit or push changes. Review your Git diff and the effects of flake updates before rebuilding.

## Waybar, Rofi, and Quickshell

The configs in `dotfiles/waybar` and `dotfiles/rofi` adapt the dark purple, cyan, and lavender look of [pinepuccin-rice](https://github.com/Zeibytes/pinepuccin-rice) to this NixOS setup. They avoid machine-specific wallpaper paths, a hard-coded Intel backlight device, and missing custom launcher or power modules. The Rofi theme is self-contained.

Quickshell is installed system-wide and is available for building a QML-based desktop shell for Hyprland. The existing Waybar and Rofi setup remains in place while the Quickshell configuration is developed.

## Fetch

The flake uses the upstream [areofyl/fetch](https://github.com/areofyl/fetch) input and imports its Home Manager module in `home.nix`. Fetch is configured for the `imani` user and displays OS, host, kernel, uptime, package count, shell, display, window manager, terminal, CPU, GPU, memory, disk, and battery information. Home Manager manages its configuration under `~/.config/fetch/config`.

## Proton applications

The configuration includes Proton VPN, Proton Mail desktop, Proton Mail Bridge GUI, Proton Pass, and Proton Authenticator where available in nixpkgs. Sign in and configure these applications after installation. Proton Mail Bridge connects a compatible desktop mail client to Proton Mail. This configuration does not provide a native Proton Drive sync client.

## Safety notes

- Build with `nrb` before switching with `nrs`.
- Inspect changes after updating flake inputs with `nfu`.
- Keep hardware-specific files and secrets private unless you've deliberately reviewed them for publication.
- Backups are stored outside this repository and existing backup files are not overwritten.
