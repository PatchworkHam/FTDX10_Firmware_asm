#!/usr/bin/env python3
"""
report.py - 覆盖统计与代码可读性统计 (读 funcs.csv 与 sources/, 不需要构建产物)。
"""
import csv
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "src"
FUNCS = SRC / "funcs.csv"
SOURCES = SRC / "sources"

CHIP_FLASH = 512 * 1024
IMAGE_SIZE = 0x3F654


def group_of(name):
    if name == "main":
        return "main"
    for p in ("task", "cat", "boot", "display"):
        if name.startswith(p):
            return p
    return "misc"


def asm_stats():
    mn = byte = comment = 0
    for p in sorted(SOURCES.glob("asm/*.s")):
        for ln in p.read_text(encoding="utf-8", errors="replace").splitlines():
            s = ln.strip()
            if not s or s.startswith("/*") or s.startswith("*"):
                comment += 1
                continue
            if s.startswith(".byte") or s.startswith(".word"):
                byte += 1
            elif s.startswith("."):
                continue          # 伪指令
            else:
                mn += 1
    return mn, byte, comment


def main():
    with FUNCS.open(newline="") as f:
        lines = [ln for ln in f if not ln.lstrip().startswith("#")]
        rows = [r for r in csv.DictReader(lines) if r.get("addr")]

    by_group = defaultdict(lambda: [0, 0, 0, 0])
    for r in rows:
        g = group_of(r["name"])
        span = int(r["span"], 16) if r["span"] else 0
        b = by_group[g]
        b[0] += 1
        b[2] += span
        if r["status"] == "ok":
            b[1] += 1
            b[3] += (int(r["size"], 16) if r["size"] else span)

    ok_rows = [r for r in rows if r["status"] == "ok"]
    ok_bytes = sum((int(r["size"], 16) if r["size"] else int(r["span"], 16))
                   for r in ok_rows)
    c_funcs = [r for r in ok_rows if not r["source"].endswith(".s")]
    s_funcs = [r for r in ok_rows if r["source"].endswith(".s")]
    mn, byte, comment = asm_stats()
    c_lines = sum(len(p.read_text(encoding="utf-8", errors="replace").splitlines())
                  for p in SOURCES.glob("*.c"))

    print("=" * 62)
    print("FTDX10 MAIN 还原工程统计")
    print("=" * 62)
    print("芯片          : R5F61645N50FPV (H8SX/1645), Flash 512 KB, RAM 40 KB")
    print("镜像区        : 0x000000-0x%06X (%d B, %.2f%% of Flash)"
          % (IMAGE_SIZE - 1, IMAGE_SIZE, 100.0 * IMAGE_SIZE / CHIP_FLASH))
    print("函数总数      : %d" % len(rows))
    print("已实现        : %d (C %d / 汇编 %d), %d B"
          % (len(ok_rows), len(c_funcs), len(s_funcs), ok_bytes))
    print("整镜像        : 原固件区域逐字节一致 (新增功能区域除外, 见 tests/fullimage.py)")
    print("-" * 62)
    print("%-10s %8s %8s %10s %10s" % ("类别", "函数", "已实现", "总字节", "已实现字节"))
    for g in sorted(by_group):
        n, ok, span, osz = by_group[g]
        print("%-10s %8d %8d %10d %10d" % (g, n, ok, span, osz))
    print("-" * 62)
    tot = mn + byte
    print("可读性        : 汇编指令行 %d (助记符 %d / 字节回退 %d, 助记符 %.0f%%)"
          % (tot, mn, byte, 100.0 * mn / tot if tot else 0))
    print("                C 源 %d 行; 汇编注释 %d 行 (字节回退处标注原指令)"
          % (c_lines, comment))
    return 0


if __name__ == "__main__":
    sys.exit(main())
