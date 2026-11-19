## Robot Package Template

This is a GitHub template. You can make your own copy by clicking the green "Use this template" button.

It is recommended that you keep the repo/package name the same, but if you do change it, ensure you do a "Find all" using your IDE (or the built-in GitHub IDE by hitting the `.` key) and rename all instances of `my_bot` to whatever your project's name is.

Note that each directory currently has at least one file in it to ensure that git tracks the files (and, consequently, that a fresh clone has direcctories present for CMake to find). These example files can be removed if required (and the directories can be removed if `CMakeLists.txt` is adjusted accordingly).


# my_bot

## 1. 项目简介

基于 ROS2 的智能小车项目。

当前目标：
- 树莓派连接相机、雷达和底盘硬件
- 开发机进行可视化、调试和 Web 功能开发
- 后续实现网页控制、导航和运行状态显示

## 2. 当前验证状态

- [ ] 树莓派相机能够发布图像
- [ ] 开发机能够查看相机图像
- [ ] 雷达能够发布扫描数据
- [ ] 底盘能够运动
- [ ] 全新环境已按照本文档验证通过

&gt; 只勾选实际验证过的项目。

## 3. 环境与硬件

### 开发机

- Ubuntu 版本：&lt;例如实际版本&gt;
- ROS2 发行版：&lt;例如实际发行版&gt;
- 工作空间：`~/robot_ws`
- 主要用途：编译、RViz2/RQt 调试、Web 开发

### 树莓派

- 树莓派型号：&lt;实际型号&gt;
- 系统版本：&lt;实际系统及版本&gt;
- ROS2 发行版：&lt;实际发行版&gt;
- 工作空间：`~/robot_ws`
- 相机：&lt;实际相机及连接方式&gt;
- 雷达：&lt;实际型号&gt;
- 底盘/电机驱动：&lt;实际型号&gt;

## 4. 获取项目源码

安装基础工具：

```bash
sudo apt update
sudo apt install -y \
  git \
  python3-colcon-common-extensions \
  python3-rosdep \
  python3-vcstool
```

创建工作空间并克隆主项目：

```bash
mkdir -p ~/robot_ws/src
cd ~/robot_ws/src
git clone &lt;my_bot仓库地址&gt; my_bot
```

### 导入公共源码依赖

如果 `dependencies.repos` 已存在且有内容：

```bash
cd ~/robot_ws
vcs import --shallow src &lt; src/my_bot/dependencies.repos
```

### 树莓派额外导入专用源码依赖

仅在树莓派上执行：

```bash
cd ~/robot_ws
vcs import --shallow src &lt; src/my_bot/dependencies.pi.repos
```

当前包含：

| 仓库 | 用途 | 固定版本 |
|---|---|---|
| &lt;例如相机仓库&gt; | &lt;树莓派相机&gt; | &lt;提交哈希或标签&gt; |

## 5. 安装项目依赖

加载 ROS2 环境：

```bash
source /opt/ros/&lt;ROS2发行版&gt;/setup.bash
```

如果新机器尚未初始化 rosdep，按照ROS2官方文档完成初始化。
不要重复执行已经成功的初始化步骤。

安装工作空间依赖：

```bash
cd ~/robot_ws
rosdep install --from-paths src --ignore-src -r -y
```

额外 Python 依赖：

- 当前是否使用 `requirements.txt`：&lt;是/否&gt;
- 如果使用，在这里记录实际安装方式。

## 6. 树莓派专用系统配置

&gt; 只记录已经验证过的配置，不要把网上看到的命令全部复制进来。

### 串口权限

是否需要：&lt;待确认/是/否&gt;

如果确认需要加入 `dialout` 用户组：

```bash
sudo usermod -aG dialout "$USER"
```

执行后注销并重新登录，或重启树莓派。

### 相机配置

- 需要启用的系统接口：&lt;待确认&gt;
- 需要安装的系统组件：&lt;待确认&gt;
- 其他权限或配置：&lt;待确认&gt;

### udev 规则

- 当前是否需要：&lt;待确认/是/否&gt;
- 规则文件位置：&lt;例如 deploy/udev/99-robot.rules&gt;
- 安装和重新加载方法：&lt;实际需要时补充&gt;

## 7. 编译工作空间

```bash
cd ~/robot_ws
source /opt/ros/&lt;ROS2发行版&gt;/setup.bash
colcon build --symlink-install
source install/setup.bash
```

## 8. 启动项目

树莓派启动命令：

```bash
cd ~/robot_ws
source /opt/ros/&lt;ROS2发行版&gt;/setup.bash
source install/setup.bash
ros2 launch my_bot &lt;树莓派launch文件&gt;
```

开发机启动命令：

```bash
cd ~/robot_ws
source /opt/ros/&lt;ROS2发行版&gt;/setup.bash
source install/setup.bash
ros2 launch my_bot &lt;开发机launch文件&gt;
```

如果目前没有对应 launch 文件，就标注“待补充”，不要编造命令。

## 9. 验证环境是否搭建成功

### 通用检查

```bash
ros2 node list
ros2 topic list
```

应当看到：

- 节点：&lt;预期节点&gt;
- 图像话题：&lt;实际话题&gt;
- 雷达话题：&lt;实际话题&gt;
- 其他关键话题：&lt;实际话题&gt;

### 硬件检查

- [ ] 串口设备能够访问，没有权限错误
- [ ] 相机能够持续发布图像
- [ ] 雷达能够持续发布扫描数据
- [ ] 底盘指令和实际运动符合预期

## 10. 开发机可选工具

这些工具只用于开发调试，不是树莓派运行小车的必需条件。

### rqt_image_view

用途：查看相机图像。

安装：

```bash
source /opt/ros/&lt;ROS2发行版&gt;/setup.bash
sudo apt install "ros-${ROS_DISTRO}-rqt-image-view"
```

## 11. 常见问题

### 问题：&lt;实际报错&gt;

原因：&lt;确认后的原因&gt;

解决方法：&lt;实际验证过的步骤&gt;

验证方法：&lt;怎样确认问题已解决&gt;

## 12. 环境变更记录

每解决一个真实的依赖或系统配置问题，临时记录在这里：

### &lt;日期&gt;：&lt;做了什么&gt;

- 修改原因：
- 新增依赖：
- 修改的系统配置：
- 适用机器：开发机/树莓派
- 验证结果：
- 已同步到：`package.xml` / `.repos` / README / 其他