# FTDX10 DISPLAY 固件还原工程
#
#   make / make verify   构建整镜像并逐字节验证 (tests/fullimage.py)
#   make build           只构建 (不读取原始固件)
#   make report          段/可读性统计
#   make clean           清理 build/
#
# 复现测试也可直接运行: tests/verify.sh

PYTHON ?= python3

.PHONY: all verify build report clean

all verify:
	$(PYTHON) tests/fullimage.py

build:
	$(PYTHON) tests/fullimage.py --build-only

report:
	$(PYTHON) tests/report.py

clean:
	rm -rf build
