#!/usr/bin/env bash
set -euo pipefail

sudo apt update

#摄像头相关的依赖
sudo apt install \
  v4l-utils \
  ros-jazzy-image-transport-plugins \
  ros-jazzy-rqt-image-view