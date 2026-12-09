#!/usr/bin/env bash
set -euo pipefail

OUT=~/iso-output

nix build .#nixosConfigurations.ronas-installer.config.system.build.isoImage --out-link "$OUT"