/*
 * boot.s - boot 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 * 分支与厂商专有编码用带注释的原始字节, 其余为可读助记符。
 */
	.h8300sx

/* ---- boot_fn_03507C @ 0x03507C ---- */
	.section .t03507C
	.global _boot_fn_03507C
_boot_fn_03507C:
	mov.b #0x8,r0l
	/* 3507E: bra .+8 (0x35088) */
	.byte 0x40,0x08

/* ---- boot_display_init @ 0x03C7FE ---- */

	.section .t03C7FE
	.global _boot_display_init
_boot_display_init:
	mov.b	#0x0,r0l
	mov.b	r0l,@0xff2390:32
	mov.b	r0l,@0xff2391:32
	mov.b	r0l,@0xff2392:32
	rts

/* ---- boot_lcd_init @ 0x03E2B2 ---- */

	.section .t03E2B2
	.global _boot_lcd_init
_boot_lcd_init:
	mov.b	#0x0,r0l
	mov.b	r0l,@0xfff602:32
	mov.b	#0x0,r0l
	mov.b	r0l,@0xfff600:32
	mov.b	#0x5,r0l
	mov.b	r0l,@0xfff601:32
	jsr	@0x35c3e:24
	mov.b	#0x70,r0l
	mov.b	r0l,@0xfff602:32
	mov.b	#0x0,r0l
	mov.b	r0l,@0xfff604:32
	mov.b	#0xf2,r0l
	mov.b	r0l,@0xfff606:32
	rts


