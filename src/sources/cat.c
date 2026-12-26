/*
 * cat.c - cat 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 */
#include "h8sx.h"
#include "funcs.h"

/* 同文件前置声明 */
void cat_fn_001562(void);
void cat_fn_009AC2(void);
void cat_fn_00A888(void);
void cat_fn_00ACEC(void);
void cat_fn_00B6AC(void);
void cat_fn_00B6C2(void);
void cat_fn_00DCBA(void);
void cat_fn_00E68E(void);
void cat_fn_01269A(void);
void cat_fn_01279A(void);
void cat_fn_0138D6(void);
void cat_fn_013DE8(void);
void cat_fn_0260A4(void);
void cat_fn_028CBA(void);
void cat_fn_02ED1A(void);
void cat_fn_02FB64(void);
void cat_fn_031354(void);
void cat_fn_032A70(void);
void cat_fn_03D852(void);
void cat_fn_03F61C(void);
void cat_fn_03F626(void);

/* 外部函数 */
void boot_display_init(void);
void boot_fn_007D4A(void);
void cat_fn_005304(void);
void cat_fn_008EF0(void);
void cat_fn_009178(void);
void cat_fn_00932A(void);
void cat_fn_009338(void);
void cat_fn_009810(void);
void cat_fn_009828(void);
void cat_fn_009840(void);
void cat_fn_00ABF0(void);
void cat_fn_00DCE4(void);
void cat_fn_00E698(void);
void cat_fn_02794C(void);
void cat_fn_02DE8C(void);
void cat_fn_031342(void);
void cat_fn_032A76(void);
void cat_fn_03F5F6(void);
void cat_fn_03F62C(void);
void display_prepare_select(void);
void display_state_save(void);
void isr_fn_009AC8(void);
void service_fn_002680(void);
void service_fn_00A89E(void);
void settings_save_block1(void);
void task_fn_005230(void);
void task_fn_02FB32(void);
void task_fn_03F258(void);

/* ---- cat_fn_001562 @ 0x001562 ---- */
__attribute__((noinline, section(".t001562")))
void cat_fn_001562(void)
{
    BIT(0xFF2020)->b7 = 1;
    service_fn_002680();
}

/* ---- cat_fn_009AC2 @ 0x009AC2 ---- */
__attribute__((noinline, section(".t009AC2")))
void cat_fn_009AC2(void)
{
    isr_fn_009AC8();
}

/* ---- cat_fn_00A888 @ 0x00A888 ---- */
__attribute__((noinline, section(".t00A888")))
void cat_fn_00A888(void)
{
    BIT(0xFF200E)->b5 = 1;
}

/* ---- cat_fn_00ACEC @ 0x00ACEC ---- */
__attribute__((noinline, section(".t00ACEC")))
void cat_fn_00ACEC(void)
{
    BIT(0xFF2021)->b7 = 0;
    BIT(0xFF2060)->b4 = 0;
}

/* ---- cat_fn_00B6AC @ 0x00B6AC ---- */
__attribute__((noinline, section(".t00B6AC")))
void cat_fn_00B6AC(void)
{
    BIT(0xFFAAC0)->b0 = 0;
    BIT(0xFFAAC1)->b4 = 0;
    cat_fn_009178();
}

/* ---- cat_fn_00B6C2 @ 0x00B6C2 ---- */
__attribute__((noinline, section(".t00B6C2")))
void cat_fn_00B6C2(void)
{
    BIT(0xFFAAC1)->b4 = 1;
    cat_fn_009178();
}

/* ---- cat_fn_00DCBA @ 0x00DCBA ---- */
__attribute__((noinline, section(".t00DCBA")))
void cat_fn_00DCBA(void)
{
    cat_fn_008EF0();
    cat_fn_00932A();
    cat_fn_009338();
    BIT(0xFF2020)->b7 = 0;
    cat_fn_005304();
    cat_fn_00DCE4();
    boot_fn_007D4A();
    service_fn_00A89E();
}

/* ---- cat_fn_00E68E @ 0x00E68E ---- */
__attribute__((noinline, section(".t00E68E")))
void cat_fn_00E68E(void)
{
    cat_fn_00E698();
    display_state_save();
}

/* ---- cat_fn_01269A @ 0x01269A ---- */
__attribute__((noinline, section(".t01269A")))
void cat_fn_01269A(void)
{
    cat_fn_009828();
    display_state_save();
    cat_fn_00A888();
    task_fn_005230();
    BIT(0xFF200B)->b0 = 1;
}

/* ---- cat_fn_01279A @ 0x01279A ---- */
__attribute__((noinline, section(".t01279A")))
void cat_fn_01279A(void)
{
    cat_fn_009840();
    display_state_save();
    cat_fn_00A888();
    task_fn_005230();
    BIT(0xFF200B)->b0 = 1;
}

/* ---- cat_fn_0138D6 @ 0x0138D6 ---- */
__attribute__((noinline, section(".t0138D6")))
void cat_fn_0138D6(void)
{
    BIT(0xFF2067)->b7 = 0;
}

/* ---- cat_fn_013DE8 @ 0x013DE8 ---- */
__attribute__((noinline, section(".t013DE8")))
void cat_fn_013DE8(void)
{
    if (BIT(0xFF2020)->b4) {
        settings_save_block1();
        boot_display_init();
        service_fn_00A89E();
    }
}

/* ---- cat_fn_0260A4 @ 0x0260A4 ---- */
__attribute__((noinline, section(".t0260A4")))
void cat_fn_0260A4(void)
{
    cat_fn_02DE8C();
    cat_fn_02794C();
}

/* ---- cat_fn_028CBA @ 0x028CBA ---- */
__attribute__((noinline, section(".t028CBA")))
void cat_fn_028CBA(void)
{
    display_state_save();
    cat_fn_00A888();
}

/* ---- cat_fn_02ED1A @ 0x02ED1A ---- */
__attribute__((noinline, section(".t02ED1A")))
void cat_fn_02ED1A(void)
{
    display_prepare_select();
    BIT(0xFF2019)->b0 = 0;
    BIT(0xFF206D)->b2 = 0;
    cat_fn_009810();
    display_state_save();
}

/* ---- cat_fn_02FB64 @ 0x02FB64 ---- */
__attribute__((noinline, section(".t02FB64")))
void cat_fn_02FB64(void)
{
    task_fn_02FB32();
}

/* ---- cat_fn_031354 @ 0x031354 ---- */
__attribute__((noinline, section(".t031354")))
void cat_fn_031354(void)
{
    cat_fn_031342();
}

/* ---- cat_fn_032A70 @ 0x032A70 ---- */
__attribute__((noinline, section(".t032A70")))
void cat_fn_032A70(void)
{
    cat_fn_032A76();
}

/* ---- cat_fn_03D852 @ 0x03D852 ---- */
__attribute__((noinline, section(".t03D852")))
void cat_fn_03D852(void)
{
    display_prepare_select();
    cat_fn_00ABF0();
}

/* ---- cat_fn_03F61C @ 0x03F61C ---- */
__attribute__((noinline, section(".t03F61C")))
void cat_fn_03F61C(void)
{
    task_fn_03F258();
    cat_fn_03F5F6();
}

/* ---- cat_fn_03F626 @ 0x03F626 ---- */
__attribute__((noinline, section(".t03F626")))
void cat_fn_03F626(void)
{
    cat_fn_03F62C();
}
