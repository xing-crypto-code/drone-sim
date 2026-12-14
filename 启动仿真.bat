@echo off
chcp 65001 >nul
title PX4 SITL + Gazebo Classic 仿真
echo ================================================
echo   PX4 SITL + Gazebo Classic 11  无人机仿真
echo   机型: iris (四轴)    场景: empty
echo ================================================
echo.
echo 正在启动，首次约 15-30 秒...
echo 退出: Ctrl+C, 或运行 停止仿真.bat
echo.
wsl -d Ubuntu-22.04 -u uav -- bash /mnt/c/Users/X2373/Desktop/doubaotest/scripts/run-sim.sh
echo.
echo 仿真已退出。
pause