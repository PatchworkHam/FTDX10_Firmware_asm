/*
 * feature.c - 新增功能 (C 实现)
 *
 * 与原固件既有函数不同, 本文件是新增功能, 不要求逐字节一致;
 * 每个函数仍放在独立的 .tXXXXXX section, 由链接脚本放回登记地址。
 *
 * 1) 驻波扫描 swr_sweep (0x3F654)
 *    中心 = 当前频率, 以 step 为步进向两侧各扫 N 个点,
 *    发射时用本波段最低功率, 逐点读取 SWR (0xFF9697),
 *    结束后恢复频率与功率。曲线写入 0xFF2C00。
 *
 * 2) 按键钩子 key_hook (0x3F900)
 *    - 复现原 ptt_key_scan 开头的 PTT 锁存逻辑
 *    - CW 模式且 keyer 速度有效时: 手咪 UP = 点, DOWN = 划
 *    - 手咪 UP + DOWN 同时按下 -> 启动 swr_sweep
 *
 * 3) ptt_key_scan (0x3AA8E)
 *    原函数入口被替换为: 调用 key_hook, 再继续原函数的后续处理
 *    (radio_fn_03AAA0)。
 *
 * 参数区 (RAM 0xFF2C00-0xFF2C4F):
 *   0xFF2C00 曲线缓冲 (最多 41 点)
 *   0xFF2C30 中心频率 | 0xFF2C34 原功率 | 0xFF2C36 点数
 *   0xFF2C38 当前频率 | 0xFF2C40 步进 (10 Hz 单位, 默认 1000 = 10 kHz)
 *   0xFF2C44 每边点数 (默认 10, 范围 1..20)
 *
 * 注意: 被调用的原固件函数不是标准 C ABI (可能改写 ER4-ER6),
 *       因此本文件的局部变量全部声明为 volatile, 强制放在栈上,
 *       避免跨调用保存在寄存器里被破坏。
 */
#include "h8sx.h"

/* ---- 原固件函数入口 (funcs.csv 中为 todo, 由链接脚本给出绝对符号) ---- */
extern void cat_fn_01450A(void);            /* 0x01450A 应用 0xFF230C 中的频率 */
extern void power_menu_rf_get_level(void);  /* 0x01594C 计算本波段最低功率, ER1=功率槽 */
extern void power_setting_store_byte(u8);   /* 0x0159B4 *ER1 = 功率, 并更新硬件 */
extern u8   power_effective_calc(void);     /* 0x03BBC6 读取当前有效功率 (r0l) */
extern void radio_fn_03AAA0(void);          /* 0x03AAA0 ptt_key_scan 的后续处理 */

/* ---- 参数/状态区 ---- */
#define SWR_CURVE       ((vu8 *)0xFF2C00)   /* 曲线缓冲 */
#define SWR_CENTER      REG32(0xFF2C30)     /* 中心频率 */
#define SWR_SAVED_PWR   REG8(0xFF2C34)      /* 原功率 */
#define SWR_POINTS      REG8(0xFF2C36)      /* 扫描点数 */
#define SWR_FREQ        REG32(0xFF2C38)     /* 当前扫描频率 */
#define SWR_STEP        REG32(0xFF2C40)     /* 步进 (10 Hz) */
#define SWR_HALF        REG8(0xFF2C44)      /* 每边点数 */

/* 等待 n 个系统节拍 (0xFF2390 由定时器中断递增, 与原 0x9F8 的做法一致) */
#define WAIT_TICKS(n)                                                   \
    do {                                                                \
        u8 _n = (u8)(n);                                                \
        REG8(0xFF2390) = 0;                                             \
        while (REG8(0xFF2390) < _n)                                     \
            ;                                                           \
    } while (0)

/* ================= 驻波扫描 ================= */
__attribute__((noinline, section(".t03F654")))
void swr_sweep(void)
{
    volatile u8  n, i, saved;
    volatile u32 center, step, freq, off;
    volatile u16 timeout;

    if (BIT(0xFF2030)->b7)              /* 正在发射: 放弃 */
        return;

    n = SWR_HALF;
    if (n < 1)
        n = 10;
    if (n > 20)
        n = 20;

    center = REG32(0xFF230C);
    SWR_CENTER = center;

    saved = power_effective_calc();

    power_menu_rf_get_level();          /* ER1 -> 本波段功率槽 */
    power_setting_store_byte(5);        /* 最低功率 5 W */

    step = SWR_STEP;
    if (step == 0) {
        step = 1000;                    /* 默认 10 kHz */
        SWR_STEP = step;
    }

    off = 0;
    for (i = 0; i < n; i++)
        off += step;
    freq = center - off;

    SWR_FREQ = freq;
    SWR_POINTS = (u8)((n << 1) + 1);

    for (i = 0; i < (u8)((n << 1) + 1); i++) {
        REG32(0xFF230C) = freq;
        cat_fn_01450A();                /* 应用频率 */
        WAIT_TICKS(10);                 /* 等 PLL 稳定 */

        BIT(0xFF2030)->b7 = 1;          /* 请求发射 */
        timeout = 0xFFFF;
        while (!BIT(0xFF2014)->b5 && --timeout)
            ;                           /* 等 SWR 有效 */
        SWR_CURVE[i] = REG8(0xFF9697);
        BIT(0xFF2030)->b7 = 0;          /* 结束发射 */
        WAIT_TICKS(10);

        freq += step;
        SWR_FREQ = freq;
    }

    REG32(0xFF230C) = center;
    cat_fn_01450A();                    /* 恢复频率 */

    power_menu_rf_get_level();
    power_setting_store_byte(saved);    /* 恢复功率 */
}

/* ================= 按键钩子 ================= */
__attribute__((noinline, section(".t03F900")))
void key_hook(void)
{
    /* 手咪 UP + DOWN 同时按下: 启动驻波扫描 */
    if (BIT(0xFF2019)->b3 && BIT(0xFF2019)->b4) {
        BIT(0xFF2019)->b3 = 0;
        BIT(0xFF2019)->b4 = 0;
        swr_sweep();
    }

    /* 原 ptt_key_scan 逻辑: PTT 请求锁存 */
    if (BIT(0xFF2065)->b2)
        BIT(0xFF2065)->b0 = 1;

    /* 手咪电键: CW 模式且 keyer 速度有效时, UP=点, DOWN=划 */
    if (REG8(0xFFAB04) >= 4 && (REG8(0xFF206C) & 0x0F) == 3) {
        if (BIT(0xFF2019)->b3) {
            BIT(0xFF2019)->b3 = 0;
            BIT(0xFF2069)->b2 = 1;
        } else if (BIT(0xFF2019)->b4) {
            BIT(0xFF2019)->b4 = 0;
            BIT(0xFF2069)->b6 = 1;
        }
    }
}

/* ================= 原函数入口 ================= */
__attribute__((noinline, section(".t03AA8E")))
void ptt_key_scan(void)
{
    key_hook();
    radio_fn_03AAA0();
}
