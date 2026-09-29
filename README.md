# nixos-laptop

A separate, modular NixOS configuration for my laptop.

## Goals

- KDE Plasma as the initial desktop environment
- Flakes for reproducible system builds
- Separate Nix modules for desktop, boot, networking, power management, packages, and development tools
- Validate hardware compatibility on the actual laptop before adding device-specific settings

## Initial setup

1. Install NixOS on the laptop and generate its hardware configuration.
2. Copy the generated `/etc/nixos/hardware-configuration.nix` into this repository's root.
3. Review the bootloader and filesystem settings for the actual installation before rebuilding.
4. Run `nix flake check` and evaluate the intended NixOS configuration before switching.

The hardware configuration is intentionally not checked in yet: it must be generated on the target laptop. Never commit disk-encryption keys, passwords, private keys, or other secrets.
