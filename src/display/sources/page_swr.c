/*
 * page_swr.c - DISPLAY 原生 SWR / 功率表页面 (新增功能, 纯 C 实现)
 *
 * 钩子位置: 0x02FDA4 原来是 "bl 0x01381C" (每帧绘制测试叠加层)。
 *           现在改为 "bl swr_page_hook", 由本文件接管该调用。
 *
 * 页面关闭时: 原样调用 0x01381C, 保持测试叠加层行为不变。
 * 页面打开时: 每帧在同一个帧缓冲上绘制整页 SWR 表, 覆盖普通界面。
 *
 * 开关手势: 屏幕左上角 (x<96, y<40) 长按约 24 帧 (0.4 s)。
 *           再长按一次退出。触摸状态读取固件本帧已经轮询过的结果,
 *           不消费事件, 因此不影响原有 UI。
 *
 * 数据来源: DISPLAY 的状态镜像 mirror = 0x2095CB62
 *           mirror[0x22] 仪表指针位置 (0..255)
 *           mirror[0x2D] 仪表类型 (0..15)
 *           mirror+0x1F  有符号 16-bit 仪表值 (大端)
 *           MAIN 自己的 SWR 扫描曲线在 MAIN RAM, DISPLAY 无法直接读取,
 *           所以本页显示的是本机实时仪表偏转 + 历史曲线。
 *
 * 代码放在原 0xFF 空洞 0x32A4B4-0x32AFE8 (0xB34 字节) 内,
 * 不改变镜像长度, 不触碰 SFL/刷写逻辑。
 */
#include <stdint.h>

#define FSEC __attribute__((section(".t32A4B4")))

typedef void (*fill_fn)(uint32_t fb, uint32_t color, uint32_t y,
                        uint32_t x, uint32_t w, uint32_t h);
typedef void (*clear_fn)(uint32_t fb, uint32_t y, uint32_t x,
                         uint32_t w, uint32_t h);
typedef void (*text_fn)(uint32_t fb, const char *s, uint32_t y, uint32_t x);
typedef int  (*sprintf_fn)(char *dst, const char *fmt, ...);
typedef void (*overlay_fn)(uint32_t fb);

/*
 * 固件运行时把整镜像搬到 0x20100000 执行, 代码里的绝对函数指针/字符串
 * 地址都必须是 0x20100000 + 文件偏移。BL/B 是 PC 相对的, 不受影响。
 */
#define IMAGE_BASE 0x20100000u
#define RELP(p)    ((const char *)((uint32_t)(p) + IMAGE_BASE))

/* 固件内已有函数 (文件偏移见 funcs.csv) */
#define F_FILL    ((fill_fn)(IMAGE_BASE + 0x034B28u))    /* 填充矩形 */
#define F_CLEAR   ((clear_fn)(IMAGE_BASE + 0x034A8Cu))   /* 清矩形   */
#define F_TEXT    ((text_fn)(IMAGE_BASE + 0x0137F8u))    /* 文本     */
#define F_SPRINTF ((sprintf_fn)(IMAGE_BASE + 0x0538E5u)) /* Thumb sprintf */
#define F_OVERLAY ((overlay_fn)(IMAGE_BASE + 0x01381Cu)) /* 原测试叠加层 */

/* RGB565 */
#define C_BG      0x0000u
#define C_TITLE   0x0010u
#define C_FRAME   0x4208u
#define C_GRID    0x2104u
#define C_BAR     0x07E0u
#define C_BARHI   0xF800u
#define C_CURVE   0x07FFu

/* 触摸 (dev0, 固件每帧在 0x217A0 -> 0x2155C -> 0x1FA8 中更新) */
#define TOUCH_ACTIVE ((const volatile uint32_t *)0x20800030u)
#define TOUCH_DOWN   ((const volatile uint32_t *)0x20800034u)
#define TOUCH_X      ((const volatile uint16_t *)0x20835230u)
#define TOUCH_Y      ((const volatile uint16_t *)0x20835234u)

/* DISPLAY 状态镜像 */
#define MIRROR ((const volatile uint8_t *)0x2095CB62u)

/* 持久状态: 数据段 0x209744D0 之后的空闲 RAM */
typedef struct {
    uint32_t magic;
    uint16_t enabled;
    uint16_t pressed;
    uint16_t hold;
    uint16_t latched;
    uint16_t idx;
    uint16_t pad0;
    uint8_t  hist[240];
    uint32_t frames;
} swr_state_t;

#define STATE ((volatile swr_state_t *)0x20980000u)
#define MAGIC 0x53575231u

/*
 * 字符串放在代码同一个 .t32A4B4 段里 (属性 ax)。
 * C 的 section 属性会把 const 数组当成数据段, 与代码段属性冲突,
 * 所以用顶层汇编显式放到同一个可执行段。
 */
extern const char s_title[], s_lvl[], s_type[], s_swr[];
extern const char s_raw[], s_scale[], s_hint[], s_src[];

__asm__(
    ".section .t32A4B4,\"ax\",%progbits\n"
    ".balign 4\n"
    ".global s_title\n"
    "s_title: .asciz \"SWR / TX METER\"\n"
    ".global s_lvl\n"
    "s_lvl:   .asciz \"LEVEL %d\"\n"
    ".global s_type\n"
    "s_type:  .asciz \"METER TYPE %d\"\n"
    ".global s_swr\n"
    "s_swr:   .asciz \"SWR %d.%d\"\n"
    ".global s_raw\n"
    "s_raw:   .asciz \"RAW %d\"\n"
    ".global s_scale\n"
    "s_scale: .asciz \"1.0            2.0            3.0\"\n"
    ".global s_hint\n"
    "s_hint:  .asciz \"HOLD TOP-LEFT TO EXIT\"\n"
    ".global s_src\n"
    "s_src:   .asciz \"SOURCE: LIVE METER (DISPLAY)\"\n"
    ".balign 4\n"
    ".text\n"
);

static FSEC uint16_t be16(const volatile uint8_t *p)
{
    return (uint16_t)(((uint16_t)p[0] << 8) | (uint16_t)p[1]);
}

static FSEC void push_level(volatile swr_state_t *st, uint8_t lvl)
{
    uint16_t i = st->idx;
    st->hist[i] = lvl;
    i++;
    if (i >= 240u)
        i = 0;
    st->idx = i;
}

static FSEC void handle_touch(volatile swr_state_t *st)
{
    uint32_t act = *TOUCH_ACTIVE | *TOUCH_DOWN;

    if (act) {
        uint32_t x = *TOUCH_X;
        uint32_t y = *TOUCH_Y;

        if (x < 96u && y < 40u) {
            if (!st->pressed) {
                st->pressed = 1;
                st->hold = 0;
                st->latched = 0;
            }
            if (st->hold < 60000u)
                st->hold++;
            if (st->hold >= 24u && !st->latched) {
                st->latched = 1;
                st->enabled = (uint16_t)(st->enabled ? 0u : 1u);
                st->idx = 0;
                if (st->enabled) {
                    uint8_t v = MIRROR[0x22];
                    uint16_t k;
                    for (k = 0; k < 240u; k++)
                        st->hist[k] = v;
                }
            }
        } else {
            st->pressed = 0;
            st->hold = 0;
            st->latched = 0;
        }
    } else {
        st->pressed = 0;
        st->hold = 0;
        st->latched = 0;
    }
}

static FSEC void draw_page(uint32_t fb, volatile swr_state_t *st)
{
    uint8_t lvl = MIRROR[0x22];
    uint8_t typ = (uint8_t)(MIRROR[0x2D] & 0x0Fu);
    char buf[32];
    uint32_t i;
    uint32_t x;
    uint32_t y;
    uint32_t wide;

    /* 背景与标题 */
    F_FILL(fb, C_BG, 0, 0, 800, 480);
    F_FILL(fb, C_TITLE, 0, 0, 800, 28);
    F_TEXT(fb, RELP(s_title), 6, 10);

    /* 电平条 */
    wide = ((uint32_t)lvl * 717u) >> 8;
    F_FILL(fb, C_FRAME, 34, 24, 752, 34);
    F_FILL(fb, C_BAR, 38, 28, wide, 26);
    for (i = 1; i < 4u; i++)
        F_FILL(fb, C_GRID, 38, 28u + i * 188u, 2, 26);

    F_SPRINTF(buf, RELP(s_lvl), (int)lvl);
    F_TEXT(fb, buf, 76, 28);

    F_SPRINTF(buf, RELP(s_type), (int)typ);
    F_TEXT(fb, buf, 76, 340);

    if (typ == 2u || typ == 3u) {
        /* SWR 表: 指针偏转 0..255 线性映射到约 1.0..2.9 */
        uint32_t swr10 = 10u + (((uint32_t)lvl * 20u) >> 8);
        uint32_t whole = 1u;
        uint32_t frac = swr10 - 10u;

        if (frac >= 10u) {
            whole = 2u;
            frac -= 10u;
        }
        if (frac >= 10u) {
            whole = 3u;
            frac -= 10u;
        }
        F_SPRINTF(buf, RELP(s_swr), (int)whole, (int)frac);
    } else {
        int raw = (int)(int16_t)be16(MIRROR + 0x1F);
        F_SPRINTF(buf, RELP(s_raw), raw);
    }
    F_TEXT(fb, buf, 76, 560);

    /* 历史曲线框 114..376 */
    F_FILL(fb, C_FRAME, 112, 24, 752, 266);
    F_FILL(fb, C_BG, 114, 26, 748, 262);
    for (i = 1; i < 5u; i++)
        F_FILL(fb, C_GRID, 114u + i * 52u, 26, 748, 1);

    /* 240 点历史曲线 (每点 3 px) */
    for (i = 0; i < 240u; i++) {
        uint32_t j = (uint32_t)st->idx + i;
        uint8_t v;

        if (j >= 240u)
            j -= 240u;
        v = st->hist[j];
        x = 40u + i * 3u;
        y = 376u - (uint32_t)v;
        F_FILL(fb, C_CURVE, y, x, 2, 2);
    }

    F_TEXT(fb, RELP(s_scale), 386, 30);
    F_TEXT(fb, RELP(s_hint), 440, 24);
    F_TEXT(fb, RELP(s_src), 456, 24);
}

FSEC void swr_page_hook(uint32_t fb)
{
    volatile swr_state_t *st = STATE;

    if (st->magic != MAGIC) {
        st->magic = MAGIC;
        st->enabled = 0;
        st->pressed = 0;
        st->hold = 0;
        st->latched = 0;
        st->idx = 0;
        st->frames = 0;
    }

    handle_touch(st);

    if (!st->enabled) {
        F_OVERLAY(fb);
        return;
    }

    push_level(st, MIRROR[0x22]);
    st->frames++;
    draw_page(fb, st);
}
