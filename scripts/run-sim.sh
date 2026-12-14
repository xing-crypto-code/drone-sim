#!/usr/bin/env bash
# PX4 SITL + Gazebo Classic 启动脚本
# 用法: bash run-sim.sh [模型]   默认 iris
set -u
MODEL="${1:-iris}"

cd /home/uav/PX4-Autopilot || { echo "找不到 PX4 目录"; exit 1; }
export DISPLAY="${DISPLAY:-:0}"

echo "=== 启动 PX4 SITL + Gazebo Classic（模型 $MODEL）==="
echo "=== 退出：Ctrl+C 或运行 stop-sim.sh ==="

if [ "$MODEL" = "iris" ]; then
  make px4_sitl gazebo
else
  PX4_SITL_MODEL="$MODEL" make px4_sitl gazebo
fi