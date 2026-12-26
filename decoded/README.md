# decoded/ — 固件解码产物与分析

> 相关分析脚本已并入仓库顶层 `yaesu_toolkit/`（模块：sfl.py）；仓库上传后改用 git 引用。

对象：`original/firmware/` 里的 5 个 `.SFL`（固定密钥混淆）。
**完整分析见 [`ANALYSIS.md`](ANALYSIS.md)**（容器格式、混淆算法、CRC32 算法还原、三重证据、往返一致性）。
本文件只做目录索引。

---

## 目录结构

```
decoded/
├── README.md              本文件
├── ANALYSIS.md            SFL 混淆/解码分析报告
└── firmware/              5 个固件的解码明文
```

## 明文固件（`firmware/`，由 `../original/firmware/*.SFL` 解码得到）

| 固件 | 文件 |
|---|---|
| AFCPU V01-00 | `firmware/FTDX10_AFCPU_V0100.srec`（248,158 B）、`.bin`（25,207,552 B）、`.ihex`（232,620 B） |
| MAIN V01-15 | `firmware/FTDX10_MAIN_V0115.srec`（738,410 B）、`.bin`（259,668 B，地址 `0x0..0x3F653`）、`.ihex`（730,428 B） |
| DISPLAY V01-06 | `firmware/FTDX10_DISPLAY_V0106.bin`（3,373,532 B） |
| IFDSP V01-20 | `firmware/FTDX10_IFDSP_V0120.bin`（138,460 B） |
| SDR V01-00 | `firmware/FTDX10_SDR_V0100.rawhex`（4,392,218 B，原始 hex 文本）、`.bin`（2,196,108 B） |

> `.srec` / `.rawhex` 是**可回打包的数据段原文**；`.bin` 是装配/解码视图。
> 没有地址记录的载荷（DISPLAY / IFDSP）只输出 `.bin`，不伪造 HEX 基址。

## 脚本

| 文件 | 作用 |
|---|---|
| `../yaesu_toolkit/sfl.py` | 统一编解码工具：`decode` / `encode`；SFL 头不记录裸二进制载荷的加载地址，默认不为 BIN 生成 HEX，需显式 `--hex-base` |

## 快速验证

```bash
# 在 FTDX10_Firmware/ 下执行

# 解码全部固件到 firmware/
python3 ../yaesu_toolkit/sfl.py decode --all original/firmware -o decoded/firmware

# 回环：decode + encode 后与原 SFL 做 cmp
python3 ../yaesu_toolkit/sfl.py encode \
    --template original/firmware/FTDX10_MAIN_V0115.SFL \
    --plain decoded/firmware/FTDX10_MAIN_V0115.srec -o /tmp/roundtrip.SFL
cmp original/firmware/FTDX10_MAIN_V0115.SFL /tmp/roundtrip.SFL
```

> `sfl.py` 支持 `--framing {auto,continuous,perline}`（`decode` / `encode` 均可用）。
> FTDX10 默认 `auto` 仍选 `continuous`；`perline` 用于 FT-710 MAIN 的
> CR 分块 / `T5` 偏移 17 结构，详见
> [`../../FT-710/decoded/ANALYSIS.md`](../../FT-710/decoded/ANALYSIS.md)。
