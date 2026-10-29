# Helpers for ~/nixconfig (Fish shell).
# These are functions rather than abbreviations so they work from any directory.

function nxc --description 'Jump to the NixOS laptop configuration repository'
    cd "$HOME/nixconfig"
end

function nrs --description 'Build and activate the nixconfig flake'
    sudo nixos-rebuild switch --flake "$HOME/nixconfig#nixos-laptop"
end

function nrb --description 'Build the nixconfig flake without activating it'
    sudo nixos-rebuild build --flake "$HOME/nixconfig#nixos-laptop"
end

function nrt --description 'Test the nixconfig flake for the current boot'
    sudo nixos-rebuild test --flake "$HOME/nixconfig#nixos-laptop"
end

function nfu --description 'Update flake inputs in ~/nixconfig'
    nix flake update "$HOME/nixconfig"
end

function nfc --description 'Check the ~/nixconfig flake'
    nix flake check "$HOME/nixconfig"
end

function ngs --description 'Show concise Git status for ~/nixconfig'
    git -C "$HOME/nixconfig" status --short --branch
end

function ngd --description 'Show Git diff for ~/nixconfig'
    git -C "$HOME/nixconfig" diff
end

function ngl --description 'Show recent commits in ~/nixconfig'
    git -C "$HOME/nixconfig" log --oneline -10
end
