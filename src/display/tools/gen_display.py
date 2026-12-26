#!/usr/bin/env python3
"""生成 DISPLAY 固件还原工程 (一次性)。输出 src/display/。"""
import re
import shutil
import subprocess
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[3]        # 仓库根
OUT = Path(__file__).resolve().parents[1]         # src/display
BIN = REPO / 'decoded/firmware/FTDX10_DISPLAY_V0106.bin'
OBJDUMP = 'arm-none-eabi-objdump'
AS = 'arm-none-eabi-as'
OBJCOPY = 'arm-none-eabi-objcopy'
ARCH = ['-march=armv7-a', '-mthumb-interwork']

CODE_END = 0x64000
CODE_FILE_WIN = 0x10000       # 每个汇编源文件覆盖 64KB
DATA_FILE_WIN = 0x40000       # 每个数据源文件覆盖 256KB

BRANCH_OPS = ('b', 'bl', 'blx', 'beq', 'bne', 'bcs', 'bcc', 'bmi', 'bpl',
              'bvs', 'bvc', 'bhi', 'bls', 'bge', 'blt', 'bgt', 'ble')
RE_BR = re.compile(r'^(' + '|'.join(BRANCH_OPS) + r')\s+0x([0-9a-f]+)$')


def parse_disasm():
    out = subprocess.run([OBJDUMP, '-D', '-b', 'binary', '-m', 'arm', str(BIN)],
                         capture_output=True, text=True, check=True).stdout
    ins = {}
    pat = re.compile(r'^\s*([0-9a-f]+):\t([0-9a-f ]+)\t(.*)$')
    for ln in out.splitlines():
        m = pat.match(ln)
        if not m:
            continue
        a = int(m.group(1), 16)
        word = int(m.group(2).replace(' ', ''), 16)
        ins[a] = (word.to_bytes(4, 'little'), m.group(3).strip())
    return ins


def clean(text):
    t = text.split(' @ ')[0].strip()
    t = t.replace(' {0}', '')
    return t


def branch(text):
    m = RE_BR.match(text)
    if not m:
        return None
    return m.group(1), int(m.group(2), 16)


def precheck(cand, workdir):
    """批量验证唯一指令文本的汇编编码; 返回 {text: 汇编出的字节}。"""
    items = list(cand.items())
    enc = {}
    workdir.mkdir(parents=True, exist_ok=True)

    def batch(part, tag):
        src = workdir / ('p%s.s' % tag)
        obj = workdir / ('p%s.o' % tag)
        binf = workdir / ('p%s.bin' % tag)
        src.write_text('\t.syntax unified\n\t.arm\n\t.text\n' +
                       '\n'.join('\t' + t for t, _ in part) + '\n')
        r = subprocess.run([AS] + ARCH + [str(src), '-o', str(obj)],
                           capture_output=True, text=True)
        if r.returncode != 0:
            if len(part) == 1:
                return
            mid = len(part) // 2
            batch(part[:mid], tag + 'a')
            batch(part[mid:], tag + 'b')
            return
        subprocess.run([OBJCOPY, '-O', 'binary', str(obj), str(binf)], check=True,
                       capture_output=True)
        data = binf.read_bytes()
        if len(data) != 4 * len(part):
            if len(part) == 1:
                return
            mid = len(part) // 2
            batch(part[:mid], tag + 'a')
            batch(part[mid:], tag + 'b')
            return
        for i, (t, bs) in enumerate(part):
            enc[t] = data[4 * i:4 * i + 4]

    for i in range(0, len(items), 400):
        batch(items[i:i + 400], str(i // 400))
    for p in workdir.glob('p*.s'):
        p.unlink()
    for p in workdir.glob('p*.o'):
        p.unlink()
    for p in workdir.glob('p*.bin'):
        p.unlink()
    return enc


def emit_code(chunks, ins, enc, raw):
    """按 64KB 窗口输出汇编文件; 返回 funcs 行。"""
    rows = []
    (OUT / 'sources').mkdir(parents=True, exist_ok=True)
    windows = {}
    for s, e in chunks:
        windows.setdefault(s & ~(CODE_FILE_WIN - 1), []).append((s, e))
    for win, cs in sorted(windows.items()):
        rel = 'sources/code_%06X.s' % win
        lines = [
            '/*',
            ' * DISPLAY 固件代码区 0x%06X-0x%06X' % (win, win + CODE_FILE_WIN - 1),
            ' * 每段一个 .tXXXXXX section, 链接时放回原始地址。',
            ' * 分支用绝对符号 _aXXXXXX; 无法由汇编器精确复现的指令用 .word + 注释。',
            ' */',
            '\t.syntax unified',
            '\t.arm',
            '',
        ]
        for s, e in cs:
            name = 'vector_table' if s == 0 else ('reset_handler' if s == 0x2C
                                                  else 'f_%06X' % s)
            lines.append('/* ---- %s @ 0x%06X (%d B) ---- */' % (name, s, e - s))
            lines.append('\t.section .t%06X,"ax",%%progbits' % s)
            lines.append('\t.global _f%06X' % s)
            lines.append('_f%06X:' % s)
            n_mn = 0
            for a in range(s, e, 4):
                bs, txt = ins.get(a, (None, ''))
                if bs is None:
                    bs = raw[a:a + 4]
                    txt = '(zero/跳过区域)'
                info = branch(txt)
                if info and info[0] == 'blx':
                    lines.append('\t/* %04X: %s */' % (a, txt))
                    lines.append('\t.word 0x%08X' % int.from_bytes(bs, 'little'))
                    continue
                elif info and 0 <= info[1] < len(ins) * 4 and info[1] % 4 == 0:
                    lines.append('\t%s _a%06X' % (info[0], info[1]))
                    n_mn += 1
                    continue
                c = clean(txt)
                if c and enc.get(c) == bs:
                    lines.append('\t' + c)
                    n_mn += 1
                else:
                    lines.append('\t/* %04X: %s */' % (a, txt or '(data)'))
                    lines.append('\t.word 0x%08X' % int.from_bytes(bs, 'little'))
            lines.append('')
            rows.append(dict(addr=s, size=e - s, name=name, source=rel,
                             status='ok',
                             comment=('向量表' if s == 0 else
                                      ('复位入口' if s == 0x2C else '')),
                             span=e - s))
        (OUT / rel).write_text('\n'.join(lines) + '\n')
    return rows


def emit_data(total):
    (OUT / 'data').mkdir(parents=True, exist_ok=True)
    raw = BIN.read_bytes()
    rows = []
    n = 0
    for i in range(CODE_END, total, DATA_FILE_WIN):
        start = i
        end = min(i + DATA_FILE_WIN, total)
        rel = 'data/res_%06X.c' % start
        lines = [
            '/*',
            ' * DISPLAY 固件资源数据 0x%06X-0x%06X (%d 字节)' % (start, end, end - start),
            ' * C 常量数组, 每个块一个 .bXXXXXX section。',
            ' */',
            '#include <stdint.h>',
            '',
        ]
        for a in range(start, end, 0x10000):
            b = min(end, a + 0x10000)
            data = raw[a:b]
            lines.append('__attribute__((section(".b%06X")))' % a)
            lines.append('const uint8_t blob_%06X[%d] = {' % (a, len(data)))
            for j in range(0, len(data), 16):
                lines.append('    ' + ', '.join('0x%02X' % x for x in data[j:j + 16]) + ',')
            lines.append('};')
            lines.append('')
            rows.append(dict(addr=a, size=b - a, name='res_%06X' % a,
                             source=rel, status='ok', comment='资源数据', span=b - a))
            n += 1
        (OUT / rel).write_text('\n'.join(lines) + '\n')
    return rows


def main():
    ins = parse_disasm()
    total = BIN.stat().st_size
    print('指令数:', len(ins), ' 镜像大小: 0x%X' % total)

    # ---- 函数/代码段起点 ----
    starts = {0, 0x2C}
    for a, (bs, txt) in ins.items():
        if a >= CODE_END:
            continue
        info = branch(txt)
        if info and info[0] in ('bl', 'blx') and 0 <= info[1] < CODE_END \
                and info[1] % 4 == 0:
            starts.add(info[1])
        c = clean(txt)
        if c.startswith('push') or c.startswith('stmdb') or c.startswith('stmfd'):
            if 'lr' in c:
                starts.add(a)
    starts = sorted(s for s in starts if 0 <= s < CODE_END)
    chunks = []
    for i, s in enumerate(starts):
        e = starts[i + 1] if i + 1 < len(starts) else CODE_END
        if e > s:
            chunks.append((s, e))
    print('代码段:', len(chunks), ' 起始点去重后:', len(starts))

    # ---- 指令预检 ----
    cand = {}
    for a in range(0, CODE_END, 4):
        bs, txt = ins.get(a, (None, ''))
        if bs is None:
            continue
        c = clean(txt)
        if not c or branch(txt):
            continue
        cand.setdefault(c, bs)
    print('唯一非分支指令:', len(cand))
    enc = precheck(cand, OUT / 'build' / 'precheck')
    exact = sum(1 for t, b in cand.items() if enc.get(t) == b)
    print('可精确汇编:', exact, '(%.1f%%)' % (100.0 * exact / len(cand)))

    OUT.mkdir(parents=True, exist_ok=True)
    for d in ('sources', 'data', 'build'):
        if (OUT / d).exists():
            shutil.rmtree(OUT / d)

    rows = emit_code(chunks, ins, enc, BIN.read_bytes())
    rows += emit_data(total)

    import csv
    with (OUT / 'funcs.csv').open('w', newline='') as f:
        f.write('# DISPLAY 固件函数/数据段清单 (addr,size,name,source,status,comment,span)\n')
        w = csv.writer(f)
        w.writerow(['addr', 'size', 'name', 'source', 'status', 'comment', 'span'])
        for r in rows:
            w.writerow(['0x%06X' % r['addr'], '0x%X' % r['size'], r['name'],
                        r['source'], r['status'], r['comment'], '0x%X' % r['span']])
    print('输出:', OUT)


if __name__ == '__main__':
    sys.exit(main())
