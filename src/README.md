# FTDX10 MAIN 固件还原工程

把 Yaesu FTDX10 的 MAIN 固件（`decoded/firmware/FTDX10_MAIN_V0115.bin`，
Renesas H8SX/1645）还原为可编译、可阅读、可修改的 C / 汇编源码工程。
构建输入只有源码与已提交的数据数组，**不读取原始固件文件**；
构建产物与原始固件逐字节一致。

本工程已实现 **154 个函数 / 5140 字节**（C 49 + 汇编 105），其中
display/LCD 子系统 48/48 个函数、`main` 全部实现。其余函数与数据表
以 C 常量数组原样保留在 `data/`，保证镜像完整。

## 芯片规格与尺寸上限

| 项目 | 规格 |
|---|---|
| MCU | Renesas R5F61645N50FPV（H8SX/1645，LQFP-144，50 MHz） |
| Flash | 512 KB（0x00000–0x7FFFF） |
| RAM | 40 KB |
| 本固件镜像区 | 0x000000–0x03F653，**259,668 字节**（占 Flash 49.53%） |
| 构建产物长度 | 必须 **= 259,668 字节**；保守上限 0x40000（低 256 KB 区域） |
| 单函数尺寸上限 | 编译后 section 长度必须 **= 登记长度**（原函数空间 span），超出会导致地址错位，`tests/fullimage.py` 直接报错 |
| 工具链限制 | COFF 单目标文件最多 37 个 section；当前每文件上限：C ≤30 函数、汇编 ≤32 函数、数据 ≤30 数组 |

入口固定：复位向量 `0x000000 → 0x000754`，`0x0008C2: jmp @0x32478`（主循环）。
构建时自动校验这两处入口与镜像长度。

## 校验结论

1. `make` 输出：**整镜像 259,668 / 259,668 字节（100.00%）逐字节一致**，
   154 个已实现函数逐函数比对全部 100%，`cmp` 独立复核通过。
   逐字节一致意味着与原机执行行为完全相同。
2. 构建不读取原始固件：`make build`（`--build-only`）只编译
   `sources/` + `data/`；把原始固件文件移走后仍能构建出完整镜像
   （已在无原固件文件的情况下实测）。
3. 布局完整：每个函数/数据块以自己的地址命名 section（`.t0324CE` /
   `.b033AA0`），链接脚本按 funcs.csv 放回原始地址；未实现函数由
   绝对符号 `_name = 0xADDR` 解析；区域无重叠，镜像长度精确。
4. 可读性（`make report`）：汇编指令行 **92% 为助记符**（1000/1092）；
   其余 92 行为 GAS 无法精确复现的长分支与 H8SX 专有编码，全部带
   `/* 地址: 原始指令 */` 注释，跨函数分支还标注目标函数名，
   可按地址对照镜像阅读与修改。

## 目录结构

```
src/
├── Makefile              make / build / report / regen-data
├── funcs.csv             函数清单: 地址/长度/名称/源文件 (构建依据)
├── include/
│   ├── h8sx.h            基础类型、REG8/16/32、BIT() 位域宏
│   └── funcs.h           函数原型
├── sources/              已实现函数源码 (每函数一个 .tXXXXXX section)
│   ├── main.c  task.c  cat.c  boot.c  misc.c
│   └── asm/display.s  display_2.s  cat.s  task.s  boot.s  misc.s
├── data/                 未实现区域 (C 常量数组, .bXXXXXX section, 已提交)
├── tests/                复现测试脚本
│   ├── fullimage.py      构建 + 尺寸/入口/逐字节验证
│   ├── verify.sh         一键复现 (工具链检查 + 构建 + cmp)
│   ├── report.py         覆盖与可读性统计
│   └── diff.py           单函数字节对照
└── tools/setup_toolchain.sh
```

## 构建与验证

```bash
cd src
bash tools/setup_toolchain.sh   # 首次: 安装 h8300 工具链到 .toolchain/
make                            # 构建 + 验证 (等价 tests/verify.sh)
make build                      # 只构建, 不读原始固件
make report                     # 覆盖/尺寸/可读性统计
```

`make` 依次检查：单函数尺寸 = 登记长度、镜像长度 = 259,668、
复位向量与主循环入口、整镜像与逐函数逐字节一致。
`cmp build/FTDX10_MAIN_full.bin ../decoded/firmware/FTDX10_MAIN_V0115.bin`
可独立确认。

## 新增功能（已集成在源码树中）

`SWR 扫描` 与 `手咪电键` 直接实现在 **C 源文件 `sources/feature.c`**，并登记在
`funcs.csv`（`swr_sweep` / `key_hook` / `ptt_key_scan`），随 `make` 一起构建，
不再有单独的补丁层，也不使用汇编。

* **驻波扫描**：手咪 **UP+DOWN 同时按下**触发。中心=当前频率，步进/点数取自
  RAM 参数区，该波段**最低功率**（5 W）发射，逐点读 SWR（`0xFF9697`），结束后
  恢复原频率/功率。
  * `0xFF2C40` 步进，单位 10 Hz（默认 0x3E8 = 10 kHz）
  * `0xFF2C44` 每边点数（默认 10，范围 1–20）
  * `0xFF2C00` 曲线缓冲（最多 41 点）
* **手咪电键**：CW 模式下且 keyer 速度 `0xFFAB04 >= 4` 时，手咪 **UP=点、
  DOWN=划**（复用 keyer 参数，不改 PTT）。

`ptt_key_scan`（0x3AA8E）是原函数的入口钩子：C 版调用 `key_hook()` 后继续
执行原函数的后续处理 `radio_fn_03AAA0`。新增功能位于镜像尾部
`0x3F654–0x3F989`（原固件只到 `0x3F653`），原固件区域仍逐字节一致。

> 参数当前为 RAM 值；原生屏幕曲线与菜单化的步进/点数编辑属于 DISPLAY
> 固件阶段（进行中）。扫描会真实发射，务必接假负载。

## DISPLAY 新增功能：SWR / 功率表页面

DISPLAY 子工程在 `src/display/`，新增页面全部用 C 实现
（`src/display/sources/page_swr.c`），放在镜像原有的 0xFF 空洞
`0x32A4B4–0x32AFE7`，通过 `0x2FDA4` 的 4 字节 BL 钩子接入每帧绘制。
镜像长度不变（3,373,532 B），不改 SFL/刷写逻辑。

* 屏幕左上角长按约 0.4 s 进入/退出。
* 显示实时电平条、仪表类型、数值和 240 点历史曲线。
* 数据取自 DISPLAY 状态镜像 `0x2095CB62`；MAIN 的扫描曲线
  （MAIN RAM `0xFF2C00`）尚不能跨处理器读取，详见
  `src/display/README.md` 的“已知限制”。

## 源码如何映射到固件

* `funcs.csv` 每行：`addr,size,name,source,status,comment,span`。
  `status=ok` 来自 `source` 文件；`status=todo` 由 `data/` 原样保留。
* C 函数带 `__attribute__((noinline, section(".tXXXXXX")))`，
  编译选项固定 `-ms -O2 -fomit-frame-pointer -fno-inline`。
* 调用未实现函数时，链接脚本提供绝对符号 `_name = 0xADDR`；
  未实现区域的字节来自 `data/`，不依赖原始固件文件。
* ROM 数据表（频段边界、BCD 权重等）的地址 = 文件偏移，
  可直接按地址在镜像中查阅。

## 阅读汇编源码

`sources/asm/*.s` 中，短分支、调用与常规指令写为助记符；
仅长分支（GAS 无对应长跳转编码）与 H8SX 专有编码写为带原始地址和
反汇编注释的字节（跨函数分支带目标函数名）：

```asm
	btst	#0x4,@0xff2067:32
	bne .L03D63E
	btst	#0x7,@0xff203d:32
	beq .L03D642
.L03D63E:
	jsr	@0x3d6be:24
.L03D642:
	cmp.b	#0xff,@0xffa255:32
	/* 3D65C: beq .+48 (0x3d690) */      ← 长分支, 字节保留, 修改需重算编码
	.byte 0x58,0x70,0x00,0x30
```

## 修改代码

* 修改 C 函数：改 `sources/<类别>.c` 后 `make`。若与原始字节出现差异，
  `make` 列出函数与一致率，`python3 tests/diff.py <函数名>` 查看对照。
* 修改汇编函数：同文件内修改助记符；分支/字节行按注释中的地址与
  指令重新编码，`make` 会校验最终字节。
* 新增函数：在 `funcs.csv` 登记 `addr/size/name/span`，源码加入对应
  类别文件并使用 `.tXXXXXX` section，`status` 设为 `ok`。
* 用源码替换未实现区域时，从 `data/*.c` 中删除对应数组（或
  `make regen-data` 重新生成），并保持每个函数长度不超过原 span。
