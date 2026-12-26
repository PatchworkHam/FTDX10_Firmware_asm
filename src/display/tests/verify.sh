#!/usr/bin/env bash
# 复现测试: 从源码构建 DISPLAY 整镜像, 并与原始固件逐字节比较。
set -euo pipefail
cd "$(dirname "$0")/.."

python3 tests/fullimage.py

cmp build/FTDX10_DISPLAY_full.bin ../../decoded/firmware/FTDX10_DISPLAY_V0106.bin \
    && echo "复现成功: build/FTDX10_DISPLAY_full.bin 与原始固件逐字节一致"
