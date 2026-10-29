#!/usr/bin/env bash
set -euo pipefail

CONFIG_DIR="$HOME/nixconfig"
FISH_CONFIG_DIR="$HOME/.config/fish/conf.d"
FISH_CONFIG_SOURCE="$CONFIG_DIR/dotfiles/fish/nixconfig.fish"
FISH_CONFIG_DEST="$FISH_CONFIG_DIR/nixconfig.fish"
BACKUP_DIR="$HOME/.local/share/nixconfig-backups"

if [[ "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" != "$CONFIG_DIR" ]]; then
  printf 'Please put this repository at %s first.\n' "$CONFIG_DIR" >&2
  printf 'Example: git clone https://github.com/Illumanii/nixos-laptop.git "$CONFIG_DIR"\n' >&2
  exit 1
fi

if [[ ! -f "$CONFIG_DIR/flake.nix" ]]; then
  printf 'Could not find flake.nix in %s; refusing to continue.\n' "$CONFIG_DIR" >&2
  exit 1
fi

mkdir -p "$FISH_CONFIG_DIR"

if [[ ! -f "$FISH_CONFIG_DEST" || "$FISH_CONFIG_SOURCE" -nt "$FISH_CONFIG_DEST" ]]; then
  install -m 0644 "$FISH_CONFIG_SOURCE" "$FISH_CONFIG_DEST"
  printf 'Installed Fish helpers: %s\n' "$FISH_CONFIG_DEST"
else
  printf 'Fish helpers already exist; leaving them unchanged.\n'
fi

# Keep the original system configuration outside the Git repository.
# Never overwrite a backup that already exists.
if [[ -f /etc/nixos/configuration.nix ]]; then
  mkdir -p "$BACKUP_DIR"
  if [[ ! -e "$BACKUP_DIR/configuration.nix" ]]; then
    sudo cat /etc/nixos/configuration.nix > "$BACKUP_DIR/configuration.nix"
    chmod 0600 "$BACKUP_DIR/configuration.nix"
    printf 'Backed up /etc/nixos/configuration.nix to %s\n' "$BACKUP_DIR/configuration.nix"
  else
    printf 'Existing configuration backup preserved: %s\n' "$BACKUP_DIR/configuration.nix"
  fi
else
  printf 'No /etc/nixos/configuration.nix found; skipping that backup.\n'
fi

if [[ -f /etc/nixos/hardware-configuration.nix ]]; then
  mkdir -p "$BACKUP_DIR"
  if [[ ! -e "$BACKUP_DIR/hardware-configuration.nix" ]]; then
    sudo cat /etc/nixos/hardware-configuration.nix > "$BACKUP_DIR/hardware-configuration.nix"
    chmod 0600 "$BACKUP_DIR/hardware-configuration.nix"
    printf 'Backed up hardware configuration to %s\n' "$BACKUP_DIR/hardware-configuration.nix"
  else
    printf 'Existing hardware configuration backup preserved.\n'
  fi
fi

printf '\nSetup complete. Open a new Fish shell, or run:\n'
printf '  source %s\n' "$FISH_CONFIG_DEST"
printf '\nTry: nxc, nrs, nrb, nrt, nfu, nfc, ngs, ngd\n'
printf 'Reminder: review your hardware-configuration.nix before the first rebuild.\n'
