#!/usr/bin/env python3
"""
fullimage.py - 构建整镜像并逐字节验证 (复现测试)。

构建输入只有源码:
  * sources/*.c, sources/asm/*.s  已实现函数 (每函数一个 .tXXXXXX section)
  * data/unresolved_*.c           未实现区域的 C 常量数组 (.bXXXXXX section)
  * funcs.csv                     地址/长度/源文件清单
不读取原始固件文件; 原始固件只在"验证"阶段用于逐字节比较。

芯片规格 (R5F61645N50FPV, H8SX/1645):
  Flash 512 KB (0x00000-0x7FFFF), RAM 40 KB。
  本固件镜像区 0x000000-0x03F653 (259,668 B), 构建产物必须完全等长。

用法:
    python3 tests/fullimage.py                 # 构建 + 验证
    python3 tests/fullimage.py --build-only    # 只构建 (不读原始固件)
    python3 tests/fullimage.py --regen-data    # 维护: 从未实现区域重新生成 data/
"""
import argparse
import csv
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]     # 仓库根目录
SRC = ROOT / "src"                             # 构建树
ORIG = ROOT / "decoded/firmware/FTDX10_MAIN_V0115.bin"
FUNCS = SRC / "funcs.csv"
SOURCES = SRC / "sources"
DATA = SRC / "data"
BUILD = SRC / "build"
INCLUDE = SRC / "include"

CC_NAMES = ["h8300-hms-gcc", "h8300-hitachi-coff-gcc", "h8300-hitachi-coff-gcc-3.4.6"]
AS_NAMES = ["h8300-hitachi-coff-as", "h8300-hms-as"]
LD_NAMES = ["h8300-hitachi-coff-ld", "h8300-hms-ld"]
OC_NAMES = ["h8300-hitachi-coff-objcopy", "h8300-hms-objcopy"]
OD_NAMES = ["h8300-hitachi-coff-objdump", "h8300-hms-objdump"]

CFLAGS = ["-ms", "-O2", "-fomit-frame-pointer", "-Wall", "-fno-inline"]

# ---- 芯片与镜像尺寸上限 ----
CHIP_FLASH = 512 * 1024          # R5F61645N50FPV: 512 KB Flash
CHIP_RAM = 40 * 1024             # 40 KB RAM
IMAGE_SIZE = 0x3F654             # 固件镜像区 0x000000-0x03F653
IMAGE_LIMIT = 0x40000            # 保守构建上限 (镜像区所在的低 256 KB)
SECT_MAX = 37                    # COFF 单目标 section 上限 (GNU binutils 2.16)
BLOBS_PER_FILE = 30              # 生成数据文件的 section 数 (预留编译器 section)
# 新增功能 (不要求与原固件一致; C 实现, 只要求代码不超过预留区间)
FEATURES = [(0x3AA8E, 0x12), (0x3F654, 0x2AC), (0x3F900, 0x8A)]
FEATURE_ADDRS = {a for a, _ in FEATURES}


def find_tool(names):
    for n in names:
        p = shutil.which(n)
        if p:
            return p
    for n in names:
        p = SRC / ".toolchain/usr/bin" / n
        if p.exists():
            return str(p)
    return None


def load_rows():
    with FUNCS.open(newline="") as f:
        lines = [ln for ln in f if not ln.lstrip().startswith("#")]
        rows = []
        for r in csv.DictReader(lines):
            if not r.get("addr"):
                continue
            r["addr"] = int(r["addr"], 16)
            r["size"] = int(r["size"], 16) if r.get("size") else 0
            r["span"] = int(r["span"], 16) if r.get("span") else 0
            for k in ("name", "source", "status", "comment"):
                r[k] = (r.get(k) or "").strip()
            rows.append(r)
        return rows


def run(cmd, cwd=None):
    p = subprocess.run([str(c) for c in cmd], capture_output=True, text=True, cwd=cwd)
    if p.returncode != 0:
        sys.stderr.write(p.stdout)
        sys.stderr.write(p.stderr)
        raise SystemExit("命令失败: %s" % " ".join(str(c) for c in cmd))
    return p


def compile_source(path, obj, cc, asm):
    if path.suffix == ".s":
        run([asm, path, "-o", obj])
    else:
        run([cc] + CFLAGS + ["-I", INCLUDE, "-c", path, "-o", obj])


def section_sizes(obj, od):
    """解析 objdump -h, 返回 {section: size}。"""
    out = run([od, "-h", obj]).stdout
    sizes = {}
    for ln in out.splitlines():
        m = re.match(r"\s*\d+\s+(\S+)\s+([0-9a-fA-F]+)\s+", ln)
        if m and not m.group(1).startswith(("Idx",)):
            try:
                sizes[m.group(1)] = int(m.group(2), 16)
            except ValueError:
                pass
    return sizes


def emit_data(regions, orig):
    """维护模式: 把未实现区域写成 C 常量数组 (提交到 data/); 超出原镜像的部分填 0。"""
    DATA.mkdir(parents=True, exist_ok=True)
    for p in DATA.glob("unresolved_*.c"):
        p.unlink()
    for i in range(0, len(regions), BLOBS_PER_FILE):
        chunk = regions[i:i + BLOBS_PER_FILE]
        name = "unresolved_%02d.c" % (i // BLOBS_PER_FILE)
        lines = [
            "/*",
            " * 未实现区域: 原始机器码/数据原样保留 (C 常量数组, 不是汇编)。",
            " * 每个数组位于自己的 .bXXXXXX section, 链接时放回原始地址",
            " * (section 名中的 6 位十六进制数)。",
            " * 修改该区域后可用 tests/fullimage.py --regen-data 重建。",
            " */",
            '#include "h8sx.h"',
            "",
        ]
        for start, end in chunk:
            data = orig[start:end]
            if len(data) < end - start:
                data = data + b"\x00" * (end - start - len(data))
            lines.append('__attribute__((section(".b%06X")))' % start)
            lines.append("const u8 blob_%06X[%d] = {" % (start, len(data)))
            for j in range(0, len(data), 16):
                lines.append("    " + ", ".join("0x%02X" % b for b in data[j:j + 16]) + ",")
            lines.append("};")
            lines.append("")
        (DATA / name).write_text("\n".join(lines))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--build-only", action="store_true",
                    help="只构建, 不读取原始固件")
    ap.add_argument("--regen-data", action="store_true",
                    help="维护: 从原始固件重新生成 data/ (构建本身不需要)")
    args = ap.parse_args()

    cc, asm, ld, oc, od = (find_tool(CC_NAMES), find_tool(AS_NAMES),
                           find_tool(LD_NAMES), find_tool(OC_NAMES),
                           find_tool(OD_NAMES))
    if not (cc and asm and ld and oc and od):
        sys.exit("缺少 h8300 工具链 (bash tools/setup_toolchain.sh)")

    rows = load_rows()
    ok = [r for r in rows if r["status"] == "ok" and r["source"]
          and (r["size"] or r["span"])]
    for r in ok:
        if not (SRC / r["source"]).exists():
            sys.exit("源文件缺失: %s (%s)" % (r["source"], r["name"]))

    total = max(IMAGE_SIZE, max((r["addr"] + (r["size"] or r["span"])) for r in ok))
    BUILD.mkdir(exist_ok=True)
    if args.regen_data:
        orig = ORIG.read_bytes()
        _, blob_regions = regions_of(ok, total)
        emit_data(blob_regions, orig)
        print("已重新生成 %s/unresolved_*.c (镜像总长 0x%X)" % (DATA.name, total))
        return 0

    # ---- 编译已实现函数 (每个合并文件一次) ----
    objects = {}
    for src in sorted({r["source"] for r in ok}):
        stem = src.replace("sources/", "").replace("/", "_").replace(".", "_")
        obj = BUILD / (stem + ".o")
        compile_source(SRC / src, obj, cc, asm)
        objects[src] = obj

    # ---- 每个函数的 code size 上限检查 ----
    limits = []
    for src, obj in objects.items():
        sizes = section_sizes(obj, od)
        for r in ok:
            if r["source"] != src:
                continue
            span = r["size"] or r["span"]
            sec = ".t%06X" % r["addr"]
            got = sizes.get(sec)
            if got is None:
                limits.append((r["name"], span, None))
            elif got != span and not (r["addr"] in FEATURE_ADDRS and got <= span):
                limits.append((r["name"], span, got))

    # ---- 区域划分 ----
    data_files = sorted(DATA.glob("unresolved_*.c"))
    if not data_files:
        sys.exit("缺少 data/unresolved_*.c (维护: tests/fullimage.py --regen-data)")
    if not (args.build_only or ORIG.exists()):
        sys.exit("缺少原始固件, 仅可用于 --build-only")
    orig = None if args.build_only else ORIG.read_bytes()
    regions, blob_regions = regions_of(ok, total)
    if len(data_files) != (len(blob_regions) + BLOBS_PER_FILE - 1) // BLOBS_PER_FILE:
        sys.exit("data/ 文件数与当前区域划分不一致 (维护: --regen-data)")

    for f in data_files:
        compile_source(f, BUILD / (f.stem + ".o"), cc, asm)

    # ---- 链接脚本 ----
    ld_lines = ['OUTPUT_FORMAT("coff-h8300")', "ENTRY(_main)", "SECTIONS", "{"]
    for start, end, kind, row in regions:
        if kind == "func":
            obj = objects[row["source"]]
            sec = ".t%06X" % start
        else:
            idx = blob_regions.index((start, end))
            obj = BUILD / ("unresolved_%02d.o" % (idx // BLOBS_PER_FILE))
            sec = ".b%06X" % start
        ld_lines.append("  . = 0x%X;" % start)
        ld_lines.append("  .r%06X : { %s(%s) }"
                        % (start, os.path.relpath(obj, SRC), sec))
    implemented = {r["addr"] for r in ok}
    for r in rows:
        if r["addr"] not in implemented:
            ld_lines.append("_%s = 0x%X;" % (r["name"], r["addr"]))
    ld_lines += ["}", ""]
    (BUILD / "full.ld").write_text("\n".join(ld_lines))

    rel_objects = [os.path.relpath(o, SRC) for o in
                   list(objects.values()) + [BUILD / (f.stem + ".o") for f in data_files]]
    elf = BUILD / "FTDX10_MAIN_full.elf"
    binp = BUILD / "FTDX10_MAIN_full.bin"
    run([ld, "-m", "h8300sx", "-T", os.path.relpath(BUILD / "full.ld", SRC)] +
        rel_objects + ["-o", os.path.relpath(elf, SRC)], cwd=SRC)
    run([oc, "-O", "binary", elf, binp])
    image = binp.read_bytes()
    if len(image) < total:
        # 新增功能区间末尾可能留有未用空间 (代码小于预留 span), 补 0 到总长
        image = image + b"\x00" * (total - len(image))
        binp.write_bytes(image)

    # ---- 尺寸/布局校验 ----
    problems = []
    if limits:
        problems.append("函数尺寸与登记长度不一致:")
        for name, span, got in limits:
            problems.append("  %-28s 上限 %d B, 实际 %s" %
                            (name, span, "%d B" % got if got is not None else "缺失"))
    if len(image) > IMAGE_LIMIT:
        problems.append("镜像超出构建上限 0x%X 字节 (芯片 Flash %d KB)"
                        % (IMAGE_LIMIT, CHIP_FLASH // 1024))
    if len(image) != total:
        problems.append("镜像长度 %d B, 应为 %d B" % (len(image), total))

    entry = image[:4]
    if entry != (0x000754).to_bytes(4, "big"):
        problems.append("复位向量异常: %s" % entry.hex())
    if image[0x8C2:0x8C6] != (0x5A032478).to_bytes(4, "big"):
        problems.append("主循环跳转 0x8C2 异常: %s" % image[0x8C2:0x8C6].hex())

    print("=" * 66)
    print("FTDX10 MAIN 镜像构建")
    print("=" * 66)
    print("芯片          : R5F61645N50FPV (H8SX/1645), Flash %d KB, RAM %d KB"
          % (CHIP_FLASH // 1024, CHIP_RAM // 1024))
    print("镜像区        : 0x000000-0x%06X (%d B, 原固件 0x%X), 构建上限 0x%X"
          % (total - 1, total, IMAGE_SIZE, IMAGE_LIMIT))
    print("构建产物      : %d B (%.2f%% of Flash)"
          % (len(image), 100.0 * len(image) / CHIP_FLASH))
    print("已实现函数    : %d 个 / %d B"
          % (len(ok), sum((r["size"] or r["span"]) for r in ok)))
    print("入口校验      : 复位向量 -> 0x000754, 0x8C2 -> jmp @0x32478")
    if limits:
        for p in problems:
            print(p)
    else:
        print("单函数尺寸    : 全部 = 登记长度 (≤ 原函数空间)")

    rc = 0
    if args.build_only:
        print("模式          : 仅构建 (未读取原始固件)")
    else:
        print("-" * 66)
        n = min(len(orig), len(image))
        def is_feature(i):
            return any(s0 <= i < s0 + sz for s0, sz in FEATURES)
        feat_bytes = 0
        same = 0
        for i in range(n):
            if is_feature(i):
                feat_bytes += 1
                continue
            if orig[i] == image[i]:
                same += 1
        cmp_total = n - feat_bytes
        print("原固件区域一致: %d / %d (%.2f%%)  [新增功能 %d B 不计入]"
              % (same, cmp_total, 100.0 * same / cmp_total if cmp_total else 0,
                 feat_bytes))
        bad = []
        for r in ok:
            if any(r["addr"] == s0 for s0, _ in FEATURES):
                continue
            span = r["size"] or r["span"]
            a = r["addr"]
            if orig[a:a + span] != image[a:a + span]:
                bad.append(r["name"])
        if bad:
            print("不一致函数: %s" % ", ".join(bad))
            rc = 1
        else:
            print("逐函数校验    : %d 个原函数全部一致" % (len(ok) - len(FEATURES)))
        if same != cmp_total or len(image) != total:
            rc = 1
    print("输出          : %s" % binp)
    if problems:
        rc = 1
    return rc


def regions_of(ok, total):
    """返回 [(start,end,kind,row)] 与 [(start,end)] 未实现区域。"""
    regions = []
    pos = 0
    for r in sorted(ok, key=lambda x: x["addr"]):
        span = r["size"] or r["span"]
        if r["addr"] < pos:
            sys.exit("函数区间重叠: %s" % r["name"])
        if r["addr"] > pos:
            regions.append((pos, r["addr"], "blob", None))
        regions.append((r["addr"], r["addr"] + span, "func", r))
        pos = r["addr"] + span
    if pos < total:
        regions.append((pos, total, "blob", None))
    return regions, [(s, e) for s, e, k, _ in regions if k == "blob"]


if __name__ == "__main__":
    sys.exit(main())
