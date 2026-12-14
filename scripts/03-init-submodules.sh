#!/usr/bin/env bash
# 初始化 PX4 子模块：递归拉取 + 校正到版本锁定提交
# 说明：PX4 仓库带 23 个顶层子模块和若干嵌套子模块，clone 中断会留下空的 .git 指针
set -euo pipefail

PX4_DIR="${1:-/home/uav/PX4-Autopilot}"
cd "$PX4_DIR" || { echo "找不到 PX4 目录: $PX4_DIR"; exit 1; }

echo "=== 1. 递归拉取子模块 ==="
git submodule update --init --recursive

echo "=== 2. 校验 .git 指针有效性，重建失效项 ==="
PATHS=$(git config -f .gitmodules --get-regexp '^submodule\..*\.path$' | awk '{print $2}')
for p in $PATHS; do
  BROKEN=0
  if [ -f "$p/.git" ]; then
    GD=$(sed -n 's/^gitdir: //p' "$p/.git")
    case "$GD" in
      /*) TARGET="$GD" ;;
      *)  TARGET="$p/$GD" ;;
    esac
    [ -d "$TARGET" ] || BROKEN=1
  elif [ -d "$p/.git" ]; then
    BROKEN=0
  else
    BROKEN=1
  fi
  if [ "$BROKEN" = "1" ]; then
    echo "[重建] $p"
    rm -rf "$p" ".git/modules/$p"
    git submodule update --init --force "$p"
  fi
  SHA=$(git ls-tree HEAD "$p" | awk '{print $3}')
  if [ -n "${SHA:-}" ]; then
    CUR=$(git -C "$p" rev-parse HEAD 2>/dev/null || true)
    if [ "$CUR" != "$SHA" ]; then
      echo "[校正] $p -> ${SHA:0:10}"
      git -C "$p" checkout -q --force "$SHA"
    fi
  fi
done

echo "=== 3. 结果 ==="
git submodule status --recursive | grep -c '^[-+]' || true
for f in src/modules/mavlink/mavlink/pymavlink/tools/mavgen.py \
         src/lib/heatshrink/heatshrink/heatshrink_decoder.c; do
  [ -f "$f" ] && echo "OK   $f" || echo "MISS $f"
done