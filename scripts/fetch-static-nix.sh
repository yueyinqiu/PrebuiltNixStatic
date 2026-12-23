#!/usr/bin/env bash
# Download the latest prebuilt static nix into ./nix-static (or the directory given as $1).
set -euo pipefail

dest="${1:-nix-static}"
arch="$(uname -m)"
base="https://github.com/yueyinqiu/PrebuiltNixStatic/releases/latest/download"

case "$arch" in
  x86_64|aarch64) ;;
  *) echo "unsupported architecture: $arch" >&2; exit 1 ;;
esac

mkdir -p "$dest"
curl -fL "$base/nix-static-$arch-linux.tar.gz" | tar xz -C "$dest"

echo "Installed to: $dest"
"$dest/bin/nix" --version