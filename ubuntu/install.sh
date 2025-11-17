#!/usr/bin/env bash
set -e

echo "[ubuntu/install] Updating apt..."
sudo apt update

if [ ! -f "$(dirname "$0")/apt-packages.txt" ]; then
  echo "[ubuntu/install] apt-packages.txt not found!"
  exit 1
fi

echo "[ubuntu/install] Installing packages from apt-packages.txt..."
xargs -a "$(dirname "$0")/apt-packages.txt" sudo apt install -y

echo "[ubuntu/install] Done."
