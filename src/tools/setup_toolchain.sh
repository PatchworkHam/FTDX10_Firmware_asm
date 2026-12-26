#!/usr/bin/env bash
# 获取可用的 H8SX/H8S 汇编 + H8S C 交叉工具链到 src/.toolchain/
#
# 说明:
#   - 原始固件由 Renesas H8SX C/C++ Compiler 编译, 该工具链为商业软件且无 Linux 版。
#   - 本工程使用 GNU binutils 的 h8300sx 汇编器做字节级核对, 用 GCC 3.4 的
#     h8300 后端生成 H8S 代码。H8S 指令是 H8SX 的子集, 常用指令编码一致。
#   - 脚本只依赖 apt/dpkg, 不需要 root。
set -euo pipefail

HERE="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$HERE/.toolchain"
DEB="$DEST/deb"

mkdir -p "$DEB"
cd "$DEB"

echo "[1/3] 下载 deb 包 (gcc-h8300-hms, binutils-h8300-hms)"
apt-get download gcc-h8300-hms binutils-h8300-hms

echo "[2/3] 解包到 $DEST"
for d in *.deb; do
    dpkg-deb -x "$d" "$DEST"
done

echo "[3/3] 检查"
for t in h8300-hms-gcc h8300-hitachi-coff-ld h8300-hitachi-coff-objcopy; do
    if [ -x "$DEST/usr/bin/$t" ]; then
        echo "  OK  $t"
    else
        echo "  缺少 $t" >&2
        exit 1
    fi
done

echo
echo "完成。构建: python3 tools/build.py"
