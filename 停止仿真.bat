@echo off
chcp 65001 >nul
title Stop Drone Simulation
echo Stopping PX4 / Gazebo ...
wsl -d Ubuntu-22.04 -u uav -- bash /mnt/c/Users/X2373/Desktop/doubaotest/scripts/stop-sim.sh
echo.
echo Done.
pause