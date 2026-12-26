/*
 * task.c - task 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 */
#include "h8sx.h"
#include "funcs.h"

/* 同文件前置声明 */
void task_fn_001372(void);
void task_alc_meter(void);
void task_audio_dsp(void);
void task_menu_encoder(void);
void task_beep_timer(void);
void task_fn_02F0C0(void);
void task_fn_032390(void);
void task_fn_03BDA0(void);
void task_fn_03C238(void);
void task_fn_03C472(void);
void task_meter_service(void);
void task_fn_03F004(void);
void task_fn_03F28A(void);

/* 外部函数 */
void audio_chain_config(void);
void audio_chain_init(void);
void audio_chain_output(void);
void audio_chain_step1(void);
void audio_chain_step2(void);
void audio_chain_step3(void);
void audio_chain_step4(void);
void audio_chain_step5(void);
void audio_chain_update(void);
void cat_fn_0099D4(void);
void display_prepare_clear(void);
void display_prepare_set(void);
void display_state_save(void);
void menu_apply_a(void);
void menu_apply_b(void);
void menu_apply_c(void);
void menu_apply_d(void);
void menu_cursor_update(void);
void menu_draw(void);
void menu_encoder_poll(void);
void menu_value_update(void);
void task_fn_0323C8(void);
void task_fn_032418(void);
void task_fn_03BDC2(void);
void task_fn_03BDFE(void);
void task_fn_03BE68(void);
void task_fn_03BED2(void);
void task_fn_03BFAE(void);
void task_fn_03C05C(void);
void task_fn_03C088(void);
void task_fn_03C0B4(void);
void task_fn_03C262(void);
void task_fn_03C29E(void);
void task_fn_03C2CE(void);
void task_fn_03C322(void);
void task_fn_03C34E(void);
void task_fn_03C37A(void);
void task_fn_03C3BA(void);
void task_fn_03C3D4(void);
void task_fn_03C3F6(void);
void task_fn_03C41C(void);
void task_fn_03C488(void);
void task_fn_03C564(void);
void task_fn_03C596(void);
void task_fn_03C5E8(void);
void task_fn_03C61C(void);
void task_fn_03F01A(void);
void task_fn_03F258(void);
void task_fn_03F2A2(void);

/* ---- task_fn_001372 @ 0x001372 ---- */
__attribute__((noinline, section(".t001372")))
void task_fn_001372(void)
{
    display_prepare_clear();
    cat_fn_0099D4();
    display_prepare_set();
    cat_fn_0099D4();
}

/* ---- task_alc_meter @ 0x0058A2 ---- */
__attribute__((noinline, section(".t0058A2")))
void task_alc_meter(void)
{
    alc_meter_reset();
    alc_meter_apply();
}

/* ---- task_audio_dsp @ 0x005CCC ---- */
__attribute__((noinline, section(".t005CCC")))
void task_audio_dsp(void)
{
    audio_chain_init();
    audio_chain_config();

    if (BIT(0xFF200A)->b6) {
        audio_chain_step1();
        audio_chain_step2();
        audio_chain_step3();
        audio_chain_step4();
        audio_chain_step5();
        audio_chain_update();
        audio_chain_output();
    }
}

/* ---- task_menu_encoder @ 0x0146F6 ---- */
__attribute__((noinline, section(".t0146F6")))
void task_menu_encoder(void)
{
    if (BIT(0xFF2065)->b4)
        return;

    menu_encoder_poll();
    menu_cursor_update();
    menu_value_update();
    menu_draw();

    if (BIT(0xFF2009)->b2) {
        menu_apply_a();
        menu_apply_b();
        menu_apply_c();
        menu_apply_d();
    }
}

/* ---- task_beep_timer @ 0x02DF7E ---- */
__attribute__((noinline, section(".t02DF7E")))
void task_beep_timer(void)
{
    beep_timer_dec();
    beep_timer_task();
}

/* ---- task_fn_02F0C0 @ 0x02F0C0 ---- */
__attribute__((noinline, section(".t02F0C0")))
void task_fn_02F0C0(void)
{
    BIT(0xFF200E)->b7 = 1;
}

/* ---- task_fn_032390 @ 0x032390 ---- */
__attribute__((noinline, section(".t032390")))
void task_fn_032390(void)
{
    task_fn_0323C8();
    task_fn_032418();
}

/* ---- task_fn_03BDA0 @ 0x03BDA0 ---- */
__attribute__((noinline, section(".t03BDA0")))
void task_fn_03BDA0(void)
{
    task_fn_03BDC2();
    task_fn_03BDFE();
    task_fn_03BE68();
    task_fn_03BED2();
    task_fn_03BFAE();
    task_fn_03C05C();
    task_fn_03C088();
    task_fn_03C0B4();
}

/* ---- task_fn_03C238 @ 0x03C238 ---- */
__attribute__((noinline, section(".t03C238")))
void task_fn_03C238(void)
{
    task_fn_03C262();
    task_fn_03C29E();
    task_fn_03C2CE();
    task_fn_03C322();
    task_fn_03C34E();
    task_fn_03C37A();
    task_fn_03C3BA();
    task_fn_03C3D4();
    task_fn_03C3F6();
    task_fn_03C41C();
}

/* ---- task_fn_03C472 @ 0x03C472 ---- */
__attribute__((noinline, section(".t03C472")))
void task_fn_03C472(void)
{
    task_fn_03C488();
    task_fn_03C564();
    task_fn_03C596();
    task_fn_03C5E8();
    task_fn_03C61C();
}

/* ---- task_meter_service @ 0x03D8B8 ---- */
__attribute__((noinline, section(".t03D8B8")))
void task_meter_service(void)
{
    meter_scan();
    meter_mode_dispatch();
    meter_timer();
}

/* ---- task_fn_03F004 @ 0x03F004 ---- */
__attribute__((noinline, section(".t03F004")))
void task_fn_03F004(void)
{
    task_fn_03F258();
    BIT(0xFFFBA6)->b3 = 0;
    task_fn_03F01A();
    task_fn_03F28A();
}

/* ---- task_fn_03F28A @ 0x03F28A ---- */
__attribute__((noinline, section(".t03F28A")))
void task_fn_03F28A(void)
{
    display_state_save();
    task_fn_03F2A2();
}
