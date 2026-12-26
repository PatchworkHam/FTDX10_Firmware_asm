/*
 * boot.c - boot 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 */
#include "h8sx.h"
#include "funcs.h"

/* 同文件前置声明 */
void boot_enter_normal_mode(void);
void boot_fn_007EA6(void);
void boot_version_check(void);
void boot_fn_03A80E(void);
void boot_meter_init(void);
void boot_calibration_load(void);

/* 外部函数 */
void boot_clear_reset(void);
void boot_fn_007D4A(void);
void boot_fn_008074(void);
void boot_fn_008436(void);
void boot_fn_008A8C(void);
void boot_fn_008B3E(void);
void boot_fn_008C02(void);
void boot_fn_008CC4(void);
void boot_fn_008CD8(void);
void boot_fn_008DEE(void);
void boot_fn_008E8C(void);
void boot_fn_008F38(void);
void task_fn_03F004(void);

/* ---- boot_enter_normal_mode @ 0x0008FE ---- */
__attribute__((noinline, section(".t0008FE")))
void boot_enter_normal_mode(void)
{
    boot_fn_008F38();
    boot_clear_reset();
}

/* ---- boot_fn_007EA6 @ 0x007EA6 ---- */
__attribute__((noinline, section(".t007EA6")))
void boot_fn_007EA6(void)
{
    boot_fn_008436();
    boot_fn_008A8C();
    boot_fn_008B3E();
    boot_fn_008C02();
    boot_fn_008CC4();
    boot_fn_008CD8();
    boot_fn_008DEE();
    boot_fn_008074();
    boot_fn_008E8C();
    boot_fn_007D4A();
}

/* ---- boot_version_check @ 0x01376E ---- */
__attribute__((noinline, section(".t01376E")))
void boot_version_check(void)
{

}

/* ---- boot_fn_03A80E @ 0x03A80E ---- */
__attribute__((noinline, section(".t03A80E")))
void boot_fn_03A80E(void)
{
    BIT(0xFF2000)->b0 = 0;
}

/* ---- boot_meter_init @ 0x03D378 ---- */
__attribute__((noinline, section(".t03D378")))
void boot_meter_init(void)
{
    BIT(0xFFFBA4)->b0 = 1;
}

/* ---- boot_calibration_load @ 0x03EFFE ---- */
__attribute__((noinline, section(".t03EFFE")))
void boot_calibration_load(void)
{
    task_fn_03F004();
}
