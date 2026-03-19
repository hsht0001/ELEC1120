#!/usr/bin/env bash
set -euo pipefail

echo "[devcontainer] Installing STM32 build/debug dependencies..."
sudo apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y \
  build-essential \
  cmake \
  ninja-build \
  make \
  gcc-arm-none-eabi \
  gdb-multiarch \
  openocd \
  python3 \
  python3-pip

echo "[devcontainer] Tool versions:"
arm-none-eabi-gcc --version | head -n 1 || true
cmake --version | head -n 1 || true
openocd --version | head -n 1 || true

echo "[devcontainer] Setup complete."