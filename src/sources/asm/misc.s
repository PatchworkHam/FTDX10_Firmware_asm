/*
 * misc.s - misc 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 * 分支与厂商专有编码用带注释的原始字节, 其余为可读助记符。
 */
	.h8300sx

/* ---- isr_default @ 0x000400 ---- */
	.section .t000400
	.global _isr_default
_isr_default:
	/* 0400: bra .+848 (0x754) -> reset_entry */
	.byte 0x58,0x00,0x03,0x50

/* ---- alc_fn_001F02 @ 0x001F02 ---- */

	.section .t001F02
	.global _alc_fn_001F02
_alc_fn_001F02:
	cmp.b #0xff,@0xffa94b:32
	rts

/* ---- alc_fn_00ABAC @ 0x00ABAC ---- */

	.section .t00ABAC
	.global _alc_fn_00ABAC
_alc_fn_00ABAC:
	jsr @0x3298e

/* ---- fram_fn_035C5C @ 0x035C5C ---- */

	.section .t035C5C
	.global _fram_fn_035C5C
_fram_fn_035C5C:
	nop
	rts


