#!/usr/bin/env bash
set -Eeuo pipefail

cd "$(git rev-parse --show-toplevel)"

echo "Installing FFmpeg and Chromium..."

sudo apt-get update
sudo apt-get install -y ffmpeg chromium

export CHROME=/usr/bin/chromium

echo "Checking installed tools..."

node --version
python --version
ffmpeg -version | head -n 1

echo "Installing AI Antigravity Video Skill..."

bash scripts/setup.sh

echo "Setup completed!"
