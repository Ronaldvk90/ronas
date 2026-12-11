#!/usr/bin/env bash

# Fail on everything. All has to go well for this installerscript to finish.
set -euo pipefail

# Information on usage.
echo "deploy.sh <machine IP> <machine hostname (uit flake)>"

# Required variables and one optional variable.
HOST="${1:?Target IP}"
MACHINE="${2:?Machine name}"

# Install the designated machine with nixos-anywhere also copying the agenix key in place.
nix shell nixpkgs#nixos-anywhere -c nixos-anywhere --flake .#$MACHINE root@"$HOST"