#!/usr/bin/env python3
"""
diff.py - 打印某个已实现函数的原始字节 vs 构建产物字节对照。

用法:
    python3 tests/diff.py main
    python3 tests/diff.py --all       # 列出全部已实现函数的比对结果
"""
import csv
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "src"
FUNCS = SRC / "funcs.csv"
ORIG = ROOT / "decoded/firmware/FTDX10_MAIN_V0115.bin"
BUILD = SRC / "build/FTDX10_MAIN_full.bin"


def load():
    with FUNCS.open(newline="") as f:
        lines = [ln for ln in f if not ln.lstrip().startswith("#")]
        return [r for r in csv.DictReader(lines) if r.get("addr")]


def main():
    args = sys.argv[1:]
    show_all = "--all" in args
    names = [a for a in args if not a.startswith("--")]
    rows = load()
    got = BUILD.read_bytes()
    orig = ORIG.read_bytes()

    shown = 0
    for r in rows:
        if r["status"] != "ok":
            continue
        if names and r["name"] not in names and not show_all:
            continue
        span = int(r["size"], 16) if r["size"] else int(r["span"], 16)
        a = int(r["addr"], 16)
        ref = orig[a:a + span]
        g = got[a:a + span]
        same = sum(1 for x, y in zip(ref, g) if x == y)
        mark = "OK " if same == span else "DIFF"
        if show_all:
            print("%s %-28s @0x%06X  %d/%d" % (mark, r["name"], a, same, span))
            shown += 1
            continue
        if names or same != span:
            print("%s %s @0x%06X (%d 字节, 一致 %d)" % (mark, r["name"], a, span, same))
            for i in range(0, span, 16):
                print("  O %06X  %s" % (a + i, " ".join("%02X" % b for b in ref[i:i + 16])))
                print("  N %06X  %s" % (a + i, " ".join("%02X" % b for b in g[i:i + 16])))
            shown += 1
    if not shown:
        print("未找到匹配函数 (先运行 tests/fullimage.py 生成构建产物)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
