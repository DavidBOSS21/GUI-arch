#!/usr/bin/env bash
set -e

# 1. Find the absolute path of this script wherever it was extracted
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_ROOT/arch_iso_build/profile/"

# 2. Work out where the finished ISO should go (the user's Desktop)
OUT_DIR="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
if [ -z "$OUT_DIR" ] || [ "$OUT_DIR" = "$HOME" ]; then
    OUT_DIR="$HOME/Desktop"
fi
mkdir -p "$OUT_DIR"

sudo rm -rf work/ out/ /tmp/archiso-tmp

echo "ARCH-BUILD==> Configuring local repository path..."
sed -i "s|^Server = file://.*|Server = file://$PWD/../../local_repo|" pacman.conf

echo "ARCH-BUILD==> Updating host package databases non-interactively..."
sudo pacman -Syu --noconfirm

echo "ARCH-BUILD==> Clearing package sync cache and syncing local repo..."
sudo rm -rf /var/lib/pacman/sync/*
sudo pacman -Sy --config ./pacman.conf --noconfirm

echo "ARCH-BUILD==> Building Arch Linux ISO hands-free..."
sudo mkarchiso -v -r -w /tmp/archiso-tmp -o "$OUT_DIR" .

# mkarchiso runs as root, so hand the ISO back to the normal user
sudo chown "$(id -u):$(id -g)" "$OUT_DIR"/archlinux-*.iso

echo " "
echo " "
echo "V   V   V   V   V   V   V   V   V   V"
echo "ARCH-BUILD==> Build complete! ISO is in: $OUT_DIR"
