# FTDX10 功率 CAT 使用说明

> 适用机型：Yaesu **FTDX10**（MAIN V01-15，`decoded/firmware/FTDX10_MAIN_V0115.bin`）
> 现行工具：`../../yaesu_toolkit/power.py --model ftdx10`；
> FRAM 快照/恢复与完整表读写用 `../cat/ftdx10_hidden_cat_gui.py`。
> 旧 `power_cat_optimized.py` 已移除，本文不再保留其历史命令。

---

## 1. 它能做什么

`power.py` 提供两层能力：

1. **功率档位**：改 `FRAM[0x0007]` bit3-4（`0x18`=100W / `0x00`=50W /
   `0x08`=20W / `0x10`=10W），写后需整机断电重开。
2. **每频段 RF / MAX POWER**：`set-power` 会选档并把
   `FRAM[0x0335..0x0338]`（RF POWER，F）与 `FRAM[0x046A..0x046D]`
   （MAX POWER，AC）夹到目标档位允许区间；有效上限 = `min(F, AC)`。

`set-class` 只改档位，不动 F/AC；`set-power` 一次写全。

---

## 2. 连接

- USB 虚拟串口的 **Enhanced COM Port**（或后板 RS-232C），8N1 无流控；
- 波特率必须等于菜单 **08 CAT RATE**（`-b` 指定，默认 9600）；
- 连接后先用 `probe` / `show` 只读确认机型与当前值。

```bash
cd FTDX10_Firmware

python3 ../yaesu_toolkit/power.py --model ftdx10 -p /dev/ttyUSB0 probe
python3 ../yaesu_toolkit/power.py --model ftdx10 -p /dev/ttyUSB0 show
```

`probe` 会校验 FRAM 魔数 `A5 5A` 与初始化标志；不符时拒绝写入，
确认风险后可加 `--force`。

---

## 3. 常用命令

```bash
# 离线查看档位与地址
python3 ../yaesu_toolkit/power.py --model ftdx10 list

# 只读当前配置
python3 ../yaesu_toolkit/power.py --model ftdx10 -p /dev/ttyUSB0 show

# 改档位（默认 dry-run）
python3 ../yaesu_toolkit/power.py --model ftdx10 -p /dev/ttyUSB0 set-class 100
python3 ../yaesu_toolkit/power.py --model ftdx10 -p /dev/ttyUSB0 set-class 100 --apply
# → 整机断电重开

# 一键：档位 + RF POWER + MAX POWER（推荐）
python3 ../yaesu_toolkit/power.py --model ftdx10 -p /dev/ttyUSB0 set-power 100
python3 ../yaesu_toolkit/power.py --model ftdx10 -p /dev/ttyUSB0 set-power 100 --apply
# → 整机断电重开
```

写入路径都是读-改-写 + 写后回读校验；默认 dry-run，`--apply` 才落盘。

---

## 4. 快照与恢复

完整 FRAM 备份/恢复、逐字节编辑、`EX` 菜单读写、PE 参数均衡：

```bash
cd FTDX10_Firmware
python3 cat/ftdx10_hidden_cat_gui.py
```

GUI 的“外部 FRAM”页可导出/导入 32 KiB `.bin`；写前先备份。

---

## 5. 实机验证清单

```text
[ ] 备份 FRAM[0x0000..0x0007]（或完整 32 KiB）
[ ] probe / show 记录当前档位、RF POWER、MAX POWER
[ ] set-class 或 set-power 先 dry-run，确认目标字节
[ ] --apply 写入并回读
[ ] 整机断电重开
[ ] 用假负载 + 功率计逐档确认 HF/50M/70M/AM
[ ] 回滚：用 GUI 写回备份，或改回原档位/功率
```

---

## 6. 风险

- 功率档位对应不同市场的法规认证；把 10W/50W 机改成 100W 可能违反当地型号核准。
- 固件/EEPROM 写入有变砖风险；先备份，遵守当地法规。
- 所有写入路径未在本机真机验证；静态逆向结论不等同于实机行为。
