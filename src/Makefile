# FTDX10 MAIN 固件还原工程
#
#   make / make verify   构建整镜像并逐字节验证 (tests/fullimage.py)
#   make build           只构建 (不读取原始固件)
#   make report          覆盖统计与可读性统计
#   make regen-data      维护: 重新生成 data/unresolved_*.c
#   make clean           清理 build/
#   make setup           安装 h8300 交叉工具链到 .toolchain/
#
# 复现测试也可直接运行: tests/verify.sh

PYTHON ?= python3

.PHONY: all verify build report regen-data clean setup

all verify:
	$(PYTHON) tests/fullimage.py

build:
	$(PYTHON) tests/fullimage.py --build-only

report:
	$(PYTHON) tests/report.py

regen-data:
	$(PYTHON) tests/fullimage.py --regen-data

setup:
	bash tools/setup_toolchain.sh

clean:
	rm -rf build
