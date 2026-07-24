#!/usr/bin/env bash

set -e

FLAKE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_NAME="${1:-base}"

echo "[init] copying hardware-configuration.nix..."
sudo cp /etc/nixos/hardware-configuration.nix "${FLAKE_DIR}/hardware-configuration.nix"

echo "[init] building config: ${CONFIG_NAME}"
sudo nixos-rebuild switch --flake "${FLAKE_DIR}#${CONFIG_NAME}"
