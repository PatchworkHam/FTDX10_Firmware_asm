/*
 * main.c - main 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 */
#include "h8sx.h"
#include "funcs.h"

/* 同文件前置声明 */
int main(void);

/* ---- main @ 0x032478 ---- */
__attribute__((noinline, section(".t032478")))
int main(void)
{
    for (;;) {
        task_tx_ptt_sequence();     /* 0x01052 */
        task_system_tick();         /* 0x3A668 */
        task_audio_dsp();           /* 0x05CCC */
        task_mode_dispatch();       /* 0x3C8F0 */
        task_display_update();      /* 0x324CE */
        task_meter_service();       /* 0x3D8B8 */
        task_display_refresh();     /* 0x3515C */
        task_buffer_alloc();        /* 0x11B4E */
        task_key_encoder();         /* 0x3EA46 */
        task_menu_dispatch();       /* 0x2EE72 */
        task_cat_service();         /* 0x2E548 */
        task_service_mode();        /* 0x35544 */
        task_menu_encoder();        /* 0x146F6 */
        task_panel_matrix_scan();   /* 0x171C8 */
        task_lcd_backlight();       /* 0x3D43A */
        task_lcd_contrast();        /* 0x3D62A */
        task_cat_worker();          /* 0x25B06 */
        task_beep_timer();          /* 0x2DF7E */
        task_tuner_lock();          /* 0x2153C */
        task_frequency_control();   /* 0x35C60 */
        task_alc_meter();           /* 0x058A2 */
    }
}
