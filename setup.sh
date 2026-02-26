#!/bin/bash
# OpenClaw Quick Setup for RunPod
# Installs: build essentials, CMake 3.29, and OpenClaw
set -e

echo "📦 Installing system dependencies..."
apt-get update && apt-get install -y curl build-essential python3

echo "⬇️ Installing CMake 3.29..."
curl -L -O https://github.com/Kitware/CMake/releases/download/v3.29.0/cmake-3.29.0-linux-x86_64.sh
chmod +x cmake-3.29.0-linux-x86_64.sh
./cmake-3.29.0-linux-x86_64.sh --skip-license --prefix=/usr/local
rm -f cmake-3.29.0-linux-x86_64.sh
hash -r
echo "✅ CMake version: $(cmake --version | head -1)"

echo "⬇️ Installing OpenClaw..."
curl -fsSL https://openclaw.ai/install.sh | bash

echo ""
echo "🎉 Setup complete!"
