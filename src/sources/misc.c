/*
 * misc.c - misc 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 */
#include "h8sx.h"
#include "funcs.h"

/* 同文件前置声明 */
void panel_latch_update(void);
void settings_reinit(void);
void service_item_access(void);
void panel_fn_001628(void);
void system_fn_008086(void);
void service_fn_00A0C2(void);
void service_fn_00A89E(void);
void radio_fn_03F3C2(void);

/* 外部函数 */
void cat_fn_008FBA(void);
void display_state_save(void);
void radio_fn_03EB52(void);
void service_fn_002680(void);
void service_fn_00A0D4(void);
void service_fn_00A1DA(void);
void service_fn_00B9E2(void);
void settings_fn_008E50(void);
void settings_fn_02EDE0(void);
void system_fn_00218A(void);
void system_fn_0080C0(void);
void system_fn_0080E4(void);
void system_fn_00810C(void);
void task_fn_03F258(void);
void task_fn_03F28A(void);

/* ---- panel_latch_update @ 0x001384 ---- */
__attribute__((noinline, section(".t001384")))
void panel_latch_update(void)
{
    if (BIT(0xFF201F)->b0) {
        cat_fn_008FBA();
    }
}

/* ---- settings_reinit @ 0x001570 ---- */
__attribute__((noinline, section(".t001570")))
void settings_reinit(void)
{
    settings_fn_008E50();
    settings_fn_02EDE0();
}

/* ---- service_item_access @ 0x001622 ---- */
__attribute__((noinline, section(".t001622")))
void service_item_access(void)
{
    service_fn_002680();
}

/* ---- panel_fn_001628 @ 0x001628 ---- */
__attribute__((noinline, section(".t001628")))
void panel_fn_001628(void)
{
    system_fn_00218A();
}

/* ---- system_fn_008086 @ 0x008086 ---- */
__attribute__((noinline, section(".t008086")))
void system_fn_008086(void)
{
    system_fn_00810C();
    system_fn_0080E4();
    system_fn_0080C0();
}

/* ---- service_fn_00A0C2 @ 0x00A0C2 ---- */
__attribute__((noinline, section(".t00A0C2")))
void service_fn_00A0C2(void)
{
    service_fn_00A1DA();
    service_fn_00A0D4();
    display_state_save();
    service_fn_00B9E2();
}

/* ---- service_fn_00A89E @ 0x00A89E ---- */
__attribute__((noinline, section(".t00A89E")))
void service_fn_00A89E(void)
{
    BIT(0xFF200E)->b7 = 1;
}

/* ---- radio_fn_03F3C2 @ 0x03F3C2 ---- */
__attribute__((noinline, section(".t03F3C2")))
void radio_fn_03F3C2(void)
{
    task_fn_03F258();
    radio_fn_03EB52();
    task_fn_03F28A();
    BIT(0xFFA4D4)->b1 = 1;
    BIT(0xFF2057)->b7 = 1;
}
