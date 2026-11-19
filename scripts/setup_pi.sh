#!/usr/bin/env bash
set -euo pipefail

sudo apt update

# Raspberry Pi 版 libcamera 的源码构建依赖 (this is why I have to install these manually: For some reason libqt5widgets does not work)
sudo apt install -y \
  libboost-dev \
  libgnutls28-dev \
  openssl \
  libtiff-dev \
  pybind11-dev \
  qtbase5-dev \
  libqt5core5a \
  meson \
  cmake \
  python3-yaml \
  python3-ply \
  libglib2.0-dev \
  libgstreamer-plugins-base1.0-dev

# 使用 colcon-meson 构建 libcamera
sudo apt install -y python3-colcon-meson