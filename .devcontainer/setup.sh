#!/usr/bin/env bash
set -euo pipefail

# System deps
sudo apt-get update && sudo apt-get install -y \
  curl unzip jq ripgrep fd-find binutils \
  libcompression-dev zlib1g-dev libssl-dev libzip-dev \
  build-essential cmake ninja-build

# ipsw (static Go binary)
IPSW_VER="v3.1.57"  # pin a known-good version
curl -fsSL "https://github.com/blacktop/ipsw/releases/download/${IPSW_VER}/ipsw_${IPSW_VER#v}_linux_amd64.tar.gz" \
  | tar xz -C /usr/local/bin ipsw

# Ghidra 11.3.x (headless only; no GUI needed)
GHIDRA_VER="11.3.2"
GHIDRA_URL="https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_${GHIDRA_VER}_build/ghidra_${GHIDRA_VER}_PUBLIC_20250415.zip"
mkdir -p ~/opt && cd ~/opt
curl -fsSL "$GHIDRA_URL" -o ghidra.zip
unzip -q ghidra.zip && rm ghidra.zip
ln -sfn "ghidra_${GHIDRA_VER}_PUBLIC" ghidra
echo 'export PATH="$HOME/opt/ghidra/support:$PATH"' >> ~/.bashrc

# Python venv for corpus scripts
python3 -m venv ~/venv
source ~/venv/bin/activate
pip install --upgrade pip
# No third-party deps needed — all corpus scripts are stdlib-only
deactivate

echo "[✓] Setup complete. Activate venv with: source ~/venv/bin/activate"
