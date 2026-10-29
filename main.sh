#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXPECTED_DIR="$HOME/nixconfig"

echo "╭────────────────────────────────────╮"
echo "│      NixOS Laptop Setup            │"
echo "╰────────────────────────────────────╯"
echo

if [[ "$REPO_DIR" != "$EXPECTED_DIR" ]]; then
  printf 'This repository is expected at %s\n' "$EXPECTED_DIR" >&2
  printf 'Current location: %s\n' "$REPO_DIR" >&2
  exit 1
fi

if [[ ! -f "$REPO_DIR/flake.nix" || ! -f "$REPO_DIR/setup.sh" ]]; then
  printf 'Missing flake.nix or setup.sh; refusing to continue.\n' >&2
  exit 1
fi

echo "[1/3] Creating user configuration directories..."
mkdir -p \
  "$HOME/Fonts" \
  "$HOME/.local/share/fonts" \
  "$HOME/.config/kitty" \
  "$HOME/.config/fish/conf.d"
echo "      ✓ Directories created"
echo

echo "[2/3] Installing Fish helpers and backing up the existing system config..."
bash "$REPO_DIR/setup.sh"
echo

echo "[3/3] Checking for the machine-specific hardware configuration..."
if [[ ! -f "$REPO_DIR/hardware-configuration.nix" ]]; then
  if [[ -f /etc/nixos/hardware-configuration.nix ]]; then
    echo "      A hardware configuration exists at /etc/nixos/hardware-configuration.nix."
    echo "      Copy it into this repo before building:"
    echo "        cp /etc/nixos/hardware-configuration.nix "$REPO_DIR/hardware-configuration.nix""
    echo "        cd "$REPO_DIR" && git add hardware-configuration.nix"
  else
    echo "      ⚠ No /etc/nixos/hardware-configuration.nix found."
    echo "      Ensure hardware-configuration.nix is generated before building."
  fi
else
  echo "      ✓ hardware-configuration.nix already exists"
fi
echo
echo "╭────────────────────────────────────╮"
echo "│          Setup complete!           │"
echo "╰────────────────────────────────────╯"
echo
echo "Open a new Fish shell, or run:"
echo "  source ~/.config/fish/conf.d/nixconfig.fish"
echo
echo "Then build before switching:"
echo "  nrb"
echo
echo "Only run 'nrs' after the build succeeds and you've reviewed the config."
