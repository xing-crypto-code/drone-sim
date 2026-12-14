#!/usr/bin/env bash
# 编译 PX4 SITL（Gazebo Classic 目标）
set -u
cd /home/uav/PX4-Autopilot || { echo "找不到 PX4 目录"; exit 1; }

echo "=== 编译开始 $(date +%H:%M:%S) ==="
make px4_sitl gazebo > /home/uav/build.log 2>&1
RC=$?
echo "=== 编译结束 $(date +%H:%M:%S) exit=$RC ==="

if [ $RC -ne 0 ]; then
  echo "--- 失败详情 ---"
  tail -30 /home/uav/build.log
else
  ls -l build/px4_sitl_default/bin/px4
fi