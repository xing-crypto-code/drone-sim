#!/usr/bin/env bash
# 精确停止仿真进程（-x 按进程名精确匹配，避免误杀执行脚本的 shell）
pkill -x gzclient 2>/dev/null
pkill -x gzserver 2>/dev/null
pkill -x px4 2>/dev/null
sleep 1
LEFT=$(pgrep -x -c 'gzserver|gzclient|px4' 2>/dev/null || true)
if pgrep -x gzserver >/dev/null 2>&1 || pgrep -x gzclient >/dev/null 2>&1; then
  pkill -9 -x gzclient 2>/dev/null
  pkill -9 -x gzserver 2>/dev/null
fi
sleep 1
if pgrep -x gzserver >/dev/null 2>&1; then
  echo "仍有残留进程"
else
  echo "已全部停止"
fi