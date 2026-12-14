#!/usr/bin/env bash
# 00 Ubuntu 初始化：apt 源 + 基础工具
set -euo pipefail

echo "=== 1. 备份 apt 源 ==="
sudo cp -a /etc/apt/sources.list /etc/apt/sources.list.bak.$(date +%Y%m%d%H%M%S)

echo "=== 2. 探测网络，不通则换清华镜像 ==="
if curl -s -o /dev/null --max-time 15 http://archive.ubuntu.com/ubuntu/dists/jammy/Release; then
  echo "使用 Ubuntu 官方源"
else
  echo "切换清华镜像"
  sudo tee /etc/apt/sources.list >/dev/null <<'EOF'
deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy main restricted universe multiverse
deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy-updates main restricted universe multiverse
deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy-backports main restricted universe multiverse
deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ jammy-security main restricted universe multiverse
EOF
fi

echo "=== 3. 更新并安装基础工具 ==="
sudo apt-get update -y
sudo DEBIAN_FRONTEND=noninteractive apt-get upgrade -y
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y \
  curl wget git vim nano unzip zip build-essential cmake pkg-config \
  lsb-release gnupg ca-certificates software-properties-common \
  net-tools iputils-ping iproute2 htop tree jq less

lsb_release -a
echo "CPU: $(nproc) 核"
free -h
echo INIT_DONE