#!/usr/bin/env bash
set -e

echo "[node/install] Installing NVM if not exists..."

if [ ! -d "$HOME/.nvm" ]; then
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
else
  echo "[node/install] NVM already installed, skipping..."
fi

# Load nvm vào shell hiện tại
export NVM_DIR="$HOME/.nvm"
# shellcheck disable=SC1090
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

echo "[node/install] Installing latest LTS Node..."
nvm install --lts
nvm use --lts
nvm alias default 'lts/*'

echo "[node/install] Installing Yarn (v1) globally..."
corepack disable || true
npm install -g yarn@1.22.22

echo "[node/install] Node version: $(node -v)"
echo "[node/install] Yarn version: $(yarn -v)"
