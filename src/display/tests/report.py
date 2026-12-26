#!/usr/bin/env python3
"""report.py - DISPLAY 工程统计 (段数/代码占比/可读性)。"""
import csv
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main():
    rows = [r for r in csv.DictReader(l for l in open(ROOT / 'funcs.csv')
                                      if not l.startswith('#'))]
    code = [r for r in rows if r['source'].startswith('sources/')]
    data = [r for r in rows if r['source'].startswith('data/')]
    code_b = sum(int(r['size'], 16) for r in code)
    data_b = sum(int(r['size'], 16) for r in data)
    img_b = max(int(r['addr'], 16) + int(r['size'], 16) for r in rows)
    mn = byte = comment = 0
    for p in (ROOT / 'sources').glob('*.s'):
        for ln in p.read_text(encoding='utf-8', errors='replace').splitlines():
            s = ln.strip()
            if not s or s.startswith('/*') or s.startswith('*'):
                comment += 1
                continue
            if s.startswith('.word'):
                byte += 1
            elif s.startswith('.'):
                continue
            else:
                mn += 1
    tot = mn + byte
    print('=' * 58)
    print('DISPLAY 固件还原工程统计')
    print('=' * 58)
    print('镜像大小    : %d B' % img_b)
    print('代码段      : %d 段, 登记 %d B (含新功能预留 span)' % (len(code), code_b))
    print('数据块      : %d 块, %d B' % (len(data), data_b))
    print('可读性      : 指令行 %d (助记符 %d / .word %d, 助记符 %.1f%%)'
          % (tot, mn, byte, 100.0 * mn / tot if tot else 0))
    print('              注释 %d 行' % comment)
    return 0


if __name__ == '__main__':
    sys.exit(main())
