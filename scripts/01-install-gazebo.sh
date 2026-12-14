#!/usr/bin/env bash
# 01 安装 PX4 全套依赖，但 Gazebo 用 Classic 11（Ubuntu 官方源）
# 注意：PX4 v1.15 官方脚本在 22.04 上默认装 gz-garden（新版 Gazebo），
#       这里把它替换成 gazebo11，才能用 Gazebo Classic。
set -euo pipefail

PX4_VER="v1.15.4"
WORK="$HOME/px4setup"
mkdir -p "$WORK"
cd "$WORK"

echo "=== 1. 下载官方依赖脚本 ==="
curl -fsSL --max-time 120 \
  "https://raw.githubusercontent.com/PX4/PX4-Autopilot/${PX4_VER}/Tools/setup/ubuntu.sh" -o ubuntu.sh
curl -fsSL --max-time 120 \
  "https://raw.githubusercontent.com/PX4/PX4-Autopilot/${PX4_VER}/Tools/setup/requirements.txt" -o requirements.txt

echo "=== 2. 把 gz-garden 换成 gazebo11 ==="
sed -i 's/gazebo_packages="gz-garden"/gazebo_packages="gazebo libgazebo-dev"/' ubuntu.sh
grep -n 'gazebo_packages=' ubuntu.sh | head -3

echo "=== 3. 移除 osrf 新版 gz 源，避免与 Classic 混装 ==="
sudo rm -f /etc/apt/sources.list.d/gazebo-stable.list
sudo apt-get update -y --quiet

echo "=== 4. 安装 Gazebo 11 ==="
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
  gazebo libgazebo-dev

echo "=== 5. 跑官方依赖脚本（其余依赖）==="
bash ubuntu.sh --no-nuttx

echo "=== 6. 核对（若 gazebo 被脚本卸掉，重装一次）==="
if ! command -v gzserver >/dev/null 2>&1; then
  echo "gazebo 主包被移除，重新安装"
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y gazebo
fi
gzserver --version | head -2
echo GAZEBO_DONE