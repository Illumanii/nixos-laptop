# nixos-laptop

A separate, modular NixOS configuration for my laptop.

## Goals

- KDE Plasma 6 remains installed as the primary full desktop environment
- Hyprland is also available as a Wayland compositor, launched through UWSM
- Noctalia Shell provides the shell UI for a Hyprland session
- IBM Plex, Inter, JetBrains Mono, and Noto fonts
- Flakes for reproducible system builds
- Flatpak enabled for additional desktop applications
- Separate Nix modules for desktop, boot, networking, fonts, and development tools
- Validate hardware compatibility on the actual laptop before adding device-specific settings

## Initial setup

1. Install NixOS on the laptop and generate its hardware configuration.
2. Copy the generated `/etc/nixos/hardware-configuration.nix` into this repository's root.
3. Review the bootloader and filesystem settings for the actual installation before rebuilding.
4. Run `nix flake check` and evaluate the intended NixOS configuration before switching.

The hardware configuration is intentionally not checked in yet: it must be generated on the target laptop. Never commit disk-encryption keys, passwords, private keys, or other secrets.

## Starting Noctalia in Hyprland

Noctalia is installed through its flake package. To launch it automatically in your Hyprland session, add this to `~/.config/hypr/hyprland.conf`:

```ini
exec-once = noctalia-shell
```

KDE Plasma remains available from SDDM; enabling Hyprland does not replace or remove Plasma.
