#!/bin/bash

# 设置 Flutter 路径
export PATH="/home/es/sdk/flutter/flutter_linux_3.35.7-stable/flutter/bin:$PATH"
export FLUTTER_STORAGE_BASE_URL=https://mirrors.tuna.tsinghua.edu.cn/flutter

# 设置项目根目录
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODEL_BUILD_SCRIPT="${PROJECT_DIR}/fjdtrionmodel/build_for_android_armv8.sh"
MODEL_BUILD_DIR="${PROJECT_DIR}/android_model_build/arm64-v8a/release"

# 检查 C++ 库是否已编译
if [ ! -f "${MODEL_BUILD_DIR}/lib/libiphone_scan_wrapper.so" ]; then
    echo "C++ 库未找到，开始编译..."
    if [ -f "${MODEL_BUILD_SCRIPT}" ]; then
        cd "${PROJECT_DIR}/fjdtrionmodel"
        bash build_for_android_armv8.sh
        cd "${PROJECT_DIR}"
    else
        echo "错误: 找不到构建脚本 ${MODEL_BUILD_SCRIPT}"
        exit 1
    fi
else
    echo "C++ 库已存在，跳过编译"
fi

# 执行 Flutter 构建
flutter build apk -v