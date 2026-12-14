# drone-sim · 四轴无人机仿真

PX4 SITL + Gazebo Classic 11 的四轴无人机仿真环境，跑在 Windows + WSL2（Ubuntu 22.04）上。
本仓库集中存放**搭建脚本（code）**与**运行数据（data）**，方便换机器时一条条重放。

- 机型：`iris`（四轴）
- 场景：`empty`（默认空场景）
- 飞控：PX4 SITL，位置 `/home/uav/PX4-Autopilot`

## 目录结构

```
.
├── scripts/                  # 环境搭建与仿真控制脚本（按序号执行）
│   ├── 00-init-ubuntu.sh     # apt 换源 + 基础依赖
│   ├── 01-install-gazebo11.sh
│   ├── 02-clone-px4.sh       # 克隆 PX4-Autopilot
│   ├── 03~06,08,10           # 子模块拉取 / 修复 / 校验（嵌套子模块）
│   ├── 07,09-build*.sh       # SITL 编译
│   ├── 11,12-verify-*.sh     # SITL 启动与自检
│   ├── run-sim.sh            # 启动仿真（默认 iris）
│   └── _*.sh                 # 排障用的一次性诊断脚本
├── data/                     # 运行数据（日志、截图、rosbag 等）
├── 启动仿真.bat               # Windows 侧一键启动（调 WSL）
├── 停止仿真.bat               # 结束 px4 / gzserver / gzclient
├── 仿真运行截图.png            # 跑通后的画面留档
└── 四轴无人机交互演示.html     # 结构 / 线路 / 桨叶 交互演示页
```

## 快速开始

1. 环境只准备一次（在 WSL 里按序号执行）：

```bash
bash scripts/00-init-ubuntu.sh
bash scripts/01-install-gazebo11.sh
bash scripts/02-clone-px4.sh
bash scripts/03-submodules.sh      # 失败就看 04 / 05 / 06 三个修复脚本
bash scripts/07-build-sitl.sh
bash scripts/12-verify-sitl.sh
```

2. 日常启动：双击 `启动仿真.bat`，或

```bash
wsl -d Ubuntu-22.04 -u uav -- bash /mnt/c/Users/X2373/Desktop/doubaotest/scripts/run-sim.sh
```

3. 结束：双击 `停止仿真.bat`（等价于 `pkill -f bin/px4; pkill -f gzserver; pkill -f gzclient`）。

## 踩坑记录

- **子模块**：PX4 的子模块是嵌套的，`git submodule update --init --recursive` 常在中途断，`04/06` 两个脚本是重试 + 清理 `.git/modules` 的补丁版本。
- **apt 源**：`00-init-ubuntu.sh` 会先探测官方源，不通再切清华镜像。
- **日志**：`scripts/*.log` 是历史编译记录，已在 `.gitignore` 中排除，需要时本地保留即可。

## 数据

`data/` 用来放每次跑仿真的产物（截图、飞控日志、rosbag、参数文件）。日志类文件不入库，只提交有留存价值的样本。