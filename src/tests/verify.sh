#!/usr/bin/env bash
# 复现测试: 从源码构建 MAIN 整镜像, 并与原始固件逐字节比较。
set -euo pipefail
cd "$(dirname "$0")/.."

if ! [ -x .toolchain/usr/bin/h8300-hms-gcc ]; then
    echo "[setup] 工具链缺失, 运行 tools/setup_toolchain.sh"
    bash tools/setup_toolchain.sh
fi

python3 tests/fullimage.py

cmp build/FTDX10_MAIN_full.bin ../decoded/firmware/FTDX10_MAIN_V0115.bin \
    && echo "复现成功: build/FTDX10_MAIN_full.bin 与原始固件逐字节一致"
