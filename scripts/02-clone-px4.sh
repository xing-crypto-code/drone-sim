#!/usr/bin/env bash
# 02 克隆 PX4 v1.15.4（含子模块）
set -euo pipefail

PX4_VER="v1.15.4"
cd "$HOME"

if [ -d PX4-Autopilot/.git ]; then
  echo "仓库已存在，跳过克隆"
else
  git clone --branch "$PX4_VER" --recursive --jobs 8 \
    https://github.com/PX4/PX4-Autopilot.git
fi

cd PX4-Autopilot
git describe --tags
echo CLONE_DONE