#!/usr/bin/env python3
"""
fullimage.py - DISPLAY 固件构建与逐字节验证。

构建输入:
  sources/*.s, sources/*.c   代码 (每段一个 .tXXXXXX section)
  data/res_*.c               资源数据 (每块一个 .bXXXXXX section)
  funcs.csv                  段清单

分支目标用绝对符号 `_aXXXXXX` (由本脚本从源码中提取并在链接脚本中定义)。

新增功能段 (FEATURES) 放在镜像内原有的 0xFF 空洞里:
  链接时用 `. = span;` + `=0xFF` 把未用完的字节填回 0xFF,
  因此镜像长度不变, 也不需要改 SFL/刷写逻辑。

用法:
    python3 tests/fullimage.py            # 构建 + 逐字节验证
    python3 tests/fullimage.py --build-only
"""
import argparse
import csv
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent      # src/display
REPO = ROOT.parent.parent                          # 仓库根
ORIG = REPO / "decoded/firmware/FTDX10_DISPLAY_V0106.bin"
FUNCS = ROOT / "funcs.csv"
BUILD = ROOT / "build"

AS = "arm-none-eabi-as"
CC = "arm-none-eabi-gcc"
LD = "arm-none-eabi-ld"
OC = "arm-none-eabi-objcopy"
OD = "arm-none-eabi-objdump"

# 新功能段: addr -> 预留 span。实际代码可小于 span, 其余填 0xFF。
FEATURES = {0x32A4B4: 0xB34}

# 预期内的字节修改: (addr, len)。0x2FDA4 的 bl 改为 swr_page_hook。
PATCHES = [(0x2FDA4, 4)]

ASFLAGS = ["-march=armv7-a"]
CFLAGS = [
    "-march=armv7-a", "-marm", "-O2", "-ffreestanding", "-fno-builtin",
    "-fno-common", "-fno-pic", "-fno-pie", "-fno-stack-protector",
    "-fno-asynchronous-unwind-tables", "-fno-unwind-tables",
    "-fno-jump-tables",
]


def load_rows():
    with FUNCS.open(newline="") as f:
        lines = [ln for ln in f if not ln.lstrip().startswith("#")]
        return [r for r in csv.DictReader(lines) if r.get("addr")]


def run(cmd, cwd=None):
    p = subprocess.run([str(c) for c in cmd], capture_output=True, text=True, cwd=cwd)
    if p.returncode != 0:
        sys.stderr.write(p.stdout + p.stderr)
        raise SystemExit("命令失败: %s" % " ".join(str(c) for c in cmd))
    return p


def obj_sections(obj):
    """解析 objdump -h, 返回 {section: size}。"""
    p = run([OD, "-h", obj])
    out = {}
    for ln in p.stdout.splitlines():
        m = re.match(r"\s*\d+\s+(\S+)\s+([0-9a-fA-F]+)\s+", ln)
        if m:
            out[m.group(1)] = int(m.group(2), 16)
    return out


def sec_name(source, addr):
    return (".t%06X" if source.replace("\\", "/").startswith("sources/") else ".b%06X") % addr


def expected_byte(a):
    for base, span in FEATURES.items():
        if base <= a < base + span:
            return True
    for base, ln in PATCHES:
        if base <= a < base + ln:
            return True
    return False


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--build-only", action="store_true")
    args = ap.parse_args()

    for t in (AS, CC, LD, OC, OD):
        if not shutil.which(t):
            sys.exit("缺少 ARM 工具链: %s" % t)

    rows = load_rows()
    BUILD.mkdir(exist_ok=True)
    objects = {}
    for src in sorted({r["source"] for r in rows}):
        p = ROOT / src
        obj = BUILD / (src.replace("/", "_").replace(".", "_") + ".o")
        if p.suffix == ".s":
            run([AS] + ASFLAGS + [p, "-o", obj])
        else:
            run([CC] + CFLAGS + ["-c", p, "-o", obj])
        objects[src] = obj

    # 功能段大小不得超过预留 span
    too_big = []
    for r in rows:
        addr = int(r["addr"], 16)
        if addr not in FEATURES:
            continue
        got = obj_sections(objects[r["source"]]).get(sec_name(r["source"], addr), 0)
        if got > FEATURES[addr]:
            too_big.append((r["name"], FEATURES[addr], got))
        print("功能段 %-16s 实际 %4d B / 预留 %4d B" % (r["name"], got, FEATURES[addr]))
    if too_big:
        for name, span, got in too_big:
            print("超出预留: %s %d > %d" % (name, got, span))
        raise SystemExit(1)

    syms = set()
    for src in objects:
        text = (ROOT / src).read_text(encoding="utf-8", errors="replace")
        syms.update(re.findall(r"_a([0-9A-F]{6})\b", text))

    ld_lines = ["ENTRY(_f00002C)", "SECTIONS", "{"]
    for r in rows:
        addr = int(r["addr"], 16)
        sec = sec_name(r["source"], addr)
        rel = os.path.relpath(objects[r["source"]], ROOT)
        ld_lines.append("  . = 0x%X;" % addr)
        if addr in FEATURES:
            ld_lines.append("  .r%06X : { %s(%s) . = 0x%X; } =0xFF"
                            % (addr, rel, sec, FEATURES[addr]))
        else:
            ld_lines.append("  .r%06X : { %s(%s) }" % (addr, rel, sec))
    for s in sorted(syms):
        ld_lines.append("_a%s = 0x%s;" % (s, s))
    ld_lines += ["}", ""]
    (BUILD / "display.ld").write_text("\n".join(ld_lines))

    elf = BUILD / "FTDX10_DISPLAY_full.elf"
    binp = BUILD / "FTDX10_DISPLAY_full.bin"
    rel = [os.path.relpath(o, ROOT) for o in objects.values()]
    run([LD, "-T", os.path.relpath(BUILD / "display.ld", ROOT)] + rel +
        ["-o", os.path.relpath(elf, ROOT)], cwd=ROOT)
    run([OC, "-O", "binary", elf, binp])
    image = binp.read_bytes()

    print("=" * 66)
    print("DISPLAY 固件构建")
    print("=" * 66)
    print("重建大小: %d B" % len(image))
    print("入口    : 复位向量 -> 0x00002C, ENTRY(_f00002C)")
    if args.build_only:
        print("模式    : 仅构建 (未读取原始固件)")
        return 0

    orig = ORIG.read_bytes()
    print("原始大小: %d B" % len(orig))
    n = min(len(orig), len(image))
    same = 0
    expected_diff = 0
    unexpected = []
    for a in range(n):
        if orig[a] == image[a]:
            same += 1
        elif expected_byte(a):
            expected_diff += 1
        else:
            unexpected.append(a)

    print("整镜像逐字节一致: %d / %d (%.2f%%)" % (same, n, 100.0 * same / n))
    print("预期内差异    : %d B (新功能段 + 钩子)" % expected_diff)
    if unexpected:
        print("意外差异      : %d B, 首个 0x%X" % (len(unexpected), unexpected[0]))

    # 按段校验: 功能段整体跳过, 与钩子重叠的段跳过 4 字节比较
    bad = []
    for r in rows:
        addr = int(r["addr"], 16)
        size = int(r["size"], 16)
        if addr in FEATURES:
            continue
        a0, a1 = addr, addr + size
        patched = any(not (a1 <= p or a0 >= p + ln) for p, ln in PATCHES)
        if patched:
            mine = bytearray(image[a0:a1])
            want = orig[a0:a1]
            for p, ln in PATCHES:
                s, e = max(a0, p), min(a1, p + ln)
                for k in range(s, e):
                    mine[k - a0] = want[k - a0]
            if bytes(mine) != want:
                bad.append(r["name"])
        elif orig[a0:a1] != image[a0:a1]:
            bad.append(r["name"])

    print("段校验: %d 段, %s" % (len(rows), "全部一致" if not bad else "不一致 %d 段" % len(bad)))
    if bad[:10]:
        print("  " + ", ".join(bad[:10]))

    ok = (not unexpected[:1] and len(orig) == len(image) and not bad)
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
