/*
 * funcs.h - 已识别函数的原型 (人可读命名)
 *
 * 命名规则见 funcs.csv 顶部注释。
 * 所有函数地址均为 MAIN 固件文件偏移, 与链接脚本中的绝对符号一一对应。
 */
#ifndef FTDX10_FUNCS_H
#define FTDX10_FUNCS_H

#include "h8sx.h"

/* ---- main() 主循环的 21 个周期任务 (0x32478 起) ---- */
void task_tx_ptt_sequence(void);      /* 0x01052 发射/PTT 时序 */
void task_system_tick(void);          /* 0x3A668 系统节拍/时钟 */
void task_audio_dsp(void);            /* 0x05CCC 音频/DSP 链路 */
void task_mode_dispatch(void);        /* 0x3C8F0 工作模式派发 */
void task_display_update(void);       /* 0x324CE 显示刷新 */
void task_meter_service(void);        /* 0x3D8B8 仪表服务 */
void task_display_refresh(void);      /* 0x3515C 显示内容刷新 */
void task_buffer_alloc(void);         /* 0x11B4E 缓冲/槽位分配 */
void task_key_encoder(void);          /* 0x3EA46 按键/编码器扫描 */
void task_menu_dispatch(void);        /* 0x2EE72 菜单派发 */
void task_cat_service(void);          /* 0x2E548 CAT 服务 */
void task_service_mode(void);         /* 0x35544 服务模式 */
void task_menu_encoder(void);         /* 0x146F6 菜单编码器 */
void task_panel_matrix_scan(void);    /* 0x171C8 面板矩阵扫描 */
void task_lcd_backlight(void);        /* 0x3D43A LCD 背光 */
void task_lcd_contrast(void);         /* 0x3D62A LCD 对比度 */
void task_cat_worker(void);           /* 0x25B06 CAT 接收 worker */
void task_beep_timer(void);           /* 0x2DF7E 蜂鸣器倒计时 */
void task_tuner_lock(void);           /* 0x2153C 调谐锁定 */
void task_frequency_control(void);    /* 0x35C60 频率控制 */
void task_alc_meter(void);            /* 0x058A2 ALC/表头 */

/* ---- main 任务的直接辅助函数 ---- */
void alc_meter_reset(void);           /* 0x058AC */
void alc_meter_apply(void);           /* 0x05C8E */
void meter_scan(void);                /* 0x3D9BC */
void meter_mode_dispatch(void);       /* 0x3D8C6 */
void meter_timer(void);               /* 0x3E25A */
void beep_timer_dec(void);            /* 0x2DF88 */
void beep_timer_task(void);           /* 0x2DFB4 */
void cat_service_poll(void);          /* 0x2E5E4 */
void cat_service_handle(void);        /* 0x2E686 */
void jump_table_dispatch(void);       /* 0x35A20 通用跳转表派发器 */

/* ---- 显示子系统 ---- */
void display_prepare(void);           /* 0x00A790 显示准备 */
void display_draw_status(void);       /* 0x035190 绘制状态栏 */
void display_flush(void);             /* 0x035280 显示刷新/提交 */
void display_begin(void);             /* 0x03530A 打开显示使能 */
void display_end(void);               /* 0x0352F0 关闭显示使能 */
void display_countdown(void);         /* 0x03532C 显示计数递减 */
int  display_check_threshold(void);   /* 0x035348 显示阈值检查 (0=通过) */
void display_update_meter_step(void); /* 0x0353DC 表头步进更新 */
u8   display_meter_get_step(void);    /* 0x035416 表头步进值 (0..100) */
void display_draw_meter(void);        /* 0x03543C 表头绘制/更新 */
u8   display_meter_get_value(void);   /* 0x035476 表头当前值 */
u8   display_meter_lookup(void);      /* 0x03548E 表头查表 */
int  display_meter_threshold(u8 delta); /* 0x0354E2 表头阈值比较 */
void display_vsync_update(void);      /* 0x0354F4 垂直同步更新 */
int  display_status_ready(void);      /* 0x03D848 显示状态就绪 */
void boot_display_init(void);         /* 0x03C7FE 启动: 显示单元初始化 */
void boot_lcd_init(void);             /* 0x03E2B2 启动: LCD 初始化 */
void ptt_key_scan(void);              /* 0x03AA8E PTT 按键扫描 */
int  menu_mode_is_group_a(void);      /* 0x00AC0C 菜单模式组判定 */

/* ---- LCD 背光/对比度任务辅助函数 ---- */
void task_fn_005230(void);            /* 0x005230 LCD 显示提交 A */
void task_fn_0052B2(void);            /* 0x0052B2 LCD 显示提交 B */
void task_fn_00FAEA(void);            /* 0x00FAEA LCD 计时器复位/比较 */
void task_fn_00FB12(void);            /* 0x00FB12 LCD 计时器更新 */
void task_fn_033F3A(void);            /* 0x033F3A LCD 状态同步 */
void task_fn_03D590(u8 index);        /* 0x03D590 LCD 菜单派发 */
void task_fn_03D6BE(void);            /* 0x03D6BE LCD 超时检查 */
int  cat_fn_03D6F2(void);             /* 0x03D6F2 LCD 状态复位 (carry=1) */
int  cat_fn_03D736(void);             /* 0x03D736 显示关闭检查/复位 (carry) */
void cat_fn_03D556(void);             /* 0x03D556 LCD 背光状态复位 */

/* ---- 显示值/频段辅助函数 (供 task_display_update 使用) ---- */
void display_prepare_check(void);     /* 0x00A758 */
void display_prepare_select(void);    /* 0x00A762 */
void display_prepare_from_flags(void);/* 0x00A76E */
void display_prepare_clear(void);     /* 0x00A7BE */
void display_prepare_set(void);       /* 0x00A7CE */
void display_prepare_invert(void);    /* 0x00A79C */
void display_prepare_by_config(void); /* 0x00A7A8 */
void display_prepare_by_flag(void);   /* 0x00A7B4 */
void display_state_save(void);        /* 0x00A7F0 */
u8   display_mode_index(void);        /* 0x0329D2 */
u8   display_mode_classify(u8 mode);  /* 0x0329DC */
void display_value_load(void);        /* 0x03371C */
void display_value_format(void);      /* 0x0337CE */
u16  display_offset_format(void);     /* 0x033788 */
void display_value_offset_a(void);    /* 0x0328B0 */
void display_value_offset_b(void);    /* 0x0328A4 */
void display_range_clamp(void);       /* 0x0328E0 */
void display_value_peek(void);        /* 0x03286A */
u8   display_band_lookup_6(void);     /* 0x033A58 */
u8   display_band_lookup_14(void);    /* 0x033A6A */
u8   display_band_lookup_20(void);    /* 0x033A7C */
u8   display_band_lookup_4(void);     /* 0x033B4E */
u8   display_band_lookup_10(void);    /* 0x033B3C */
u8   display_band_lookup_10b(void);   /* 0x033B60 */
u8   display_band_lookup_8(void);     /* 0x033B30 */
u8   display_range_lookup_11(u32 key);/* 0x033AF4 键地址 (如 0xFF2338) */
u8   display_range_lookup_13(u32 key);/* 0x033B12 键地址 (如 0xFF2358) */
int  display_key_compare(u32 a, u32 b);   /* 0x033758 0=相等, <0/>0 比较 */
int  display_range_compare(u32 key, u32 rec); /* 0x0336EA 0=范围内 */

#endif /* FTDX10_FUNCS_H */
