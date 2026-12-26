# hardware/files/ — FTDX10 反汇编与工具归档

本目录只保留可复现结论所需的反汇编清单与归档二进制工具。报告与操作流程以
`hardware/` 下的文档为准；本目录不包含一次性排查脚本或外部网页存档。

---

## 目录结构

```
hardware/files/
├── README.md                 本文件
├── disasm/                   反汇编清单
│   ├── main_disasm.txt       MAIN S-record 反汇编（h8300sx，主力）
│   ├── main.asm              MAIN .bin 反汇编（交叉核对）
│   └── display_disasm.txt    DISPLAY ARM 反汇编
└── tools/                    Linux x86-64 归档工具
    ├── objdump               H8/300H 反汇编
    ├── objcopy               H8/300H 目标转换
    └── brute_affxor          仿射 XOR 穷举助手（无参数运行会长时间计算，勿直接执行）
```

镜像对应关系：

- `main_disasm.txt` ↔ `decoded/firmware/FTDX10_MAIN_V0115.srec`
- `display_disasm.txt` ↔ `decoded/firmware/FTDX10_DISPLAY_V0106.bin`

---

## 反汇编浏览器

`h8.py` 已并入仓库顶层：[`../../../yaesu_toolkit/h8.py`](../../../yaesu_toolkit/h8.py)。

```bash
# 在 FTDX10_Firmware/ 下执行
python3 ../yaesu_toolkit/h8.py --disasm hardware/files/disasm/main_disasm.txt show 0xa26 0xa60
python3 ../yaesu_toolkit/h8.py --disasm hardware/files/disasm/main_disasm.txt find '0xff2007'
python3 ../yaesu_toolkit/h8.py --disasm hardware/files/disasm/main_disasm.txt ctx 0x7d2e 8 12
```

也可设置 `YAESU_DISASM=hardware/files/disasm/main_disasm.txt` 后省略 `--disasm`。

---

## 工具

`tools/objdump`、`tools/objcopy` 为 GNU binutils 2.42 的 Linux x86-64 构建，
依赖 `libc`、`libzstd`；`brute_affxor` 依赖 `libc`、`libgomp`。

```bash
./tools/objdump --version
./tools/objdump -D -b binary -m h8300sx \
    ../decoded/firmware/FTDX10_MAIN_V0115.bin > /tmp/main.new.asm
```

功率补丁成品与 `srec_patch.py` 在 `../../power/patched/`；功率/TS 工具在
`../../../yaesu_toolkit/`（`power.py` / `ts.py`，`--model ftdx10`）。
