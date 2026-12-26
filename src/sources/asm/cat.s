/*
 * cat.s - cat 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 * 分支与厂商专有编码用带注释的原始字节, 其余为可读助记符。
 */
	.h8300sx

/* ---- cat_fn_009D9C @ 0x009D9C ---- */
	.section .t009D9C
	.global _cat_fn_009D9C
_cat_fn_009D9C:
	jsr @0xa2f2

/* ---- cat_fn_009F14 @ 0x009F14 ---- */

	.section .t009F14
	.global _cat_fn_009F14
_cat_fn_009F14:
	jsr @0xa2f2

/* ---- cat_fn_009F24 @ 0x009F24 ---- */

	.section .t009F24
	.global _cat_fn_009F24
_cat_fn_009F24:
	jsr @0xa2f2

/* ---- cat_fn_00A89A @ 0x00A89A ---- */

	.section .t00A89A
	.global _cat_fn_00A89A
_cat_fn_00A89A:
	jsr @0x9ff8

/* ---- cat_fn_00ABD0 @ 0x00ABD0 ---- */

	.section .t00ABD0
	.global _cat_fn_00ABD0
_cat_fn_00ABD0:
	jsr @0x3298e

/* ---- cat_fn_00AC48 @ 0x00AC48 ---- */

	.section .t00AC48
	.global _cat_fn_00AC48
_cat_fn_00AC48:
	jsr @0x3298e

/* ---- cat_fn_00D9B0 @ 0x00D9B0 ---- */

	.section .t00D9B0
	.global _cat_fn_00D9B0
_cat_fn_00D9B0:
	btst #0x4,@0xffaac3:32
	rts

/* ---- cat_fn_00DCE0 @ 0x00DCE0 ---- */

	.section .t00DCE0
	.global _cat_fn_00DCE0
_cat_fn_00DCE0:
	jsr @0x52c6

/* ---- cat_reply_ack @ 0x027A5A ---- */

	.section .t027A5A
	.global _cat_reply_ack
_cat_reply_ack:
	mov.b #0x41,r0l
	/* 27A5C: bra .+2 (0x27a60) */
	.byte 0x40,0x02

/* ---- cat_cmd_AN @ 0x02831A ---- */

	.section .t02831A
	.global _cat_cmd_AN
_cat_cmd_AN:
	/* 2831A: bra .-2240 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xF7,0x40

/* ---- cat_cmd_BG @ 0x028568 ---- */

	.section .t028568
	.global _cat_cmd_BG
_cat_cmd_BG:
	/* 28568: bra .-2830 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xF4,0xF2

/* ---- cat_cmd_DP @ 0x028F56 ---- */

	.section .t028F56
	.global _cat_cmd_DP
_cat_cmd_DP:
	/* 28F56: bra .-5372 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xEB,0x04

/* ---- cat_cmd_DS @ 0x028F5A ---- */

	.section .t028F5A
	.global _cat_cmd_DS
_cat_cmd_DS:
	/* 28F5A: bra .-5376 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xEB,0x00

/* ---- cat_cmd_FK @ 0x029A28 ---- */

	.section .t029A28
	.global _cat_cmd_FK
_cat_cmd_FK:
	/* 29A28: bra .-8142 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xE0,0x32

/* ---- cat_cmd_FR @ 0x029A74 ---- */

	.section .t029A74
	.global _cat_cmd_FR
_cat_cmd_FR:
	/* 29A74: bra .-8218 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xDF,0xE6

/* ---- cat_cmd_FS @ 0x029A78 ---- */

	.section .t029A78
	.global _cat_cmd_FS
_cat_cmd_FS:
	/* 29A78: bra .-8222 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xDF,0xE2

/* ---- cat_cmd_KC @ 0x029F6A ---- */

	.section .t029F6A
	.global _cat_cmd_KC
_cat_cmd_KC:
	/* 29F6A: bra .-9488 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xDA,0xF0

/* ---- cat_cmd_MK @ 0x02AAC2 ---- */

	.section .t02AAC2
	.global _cat_cmd_MK
_cat_cmd_MK:
	/* 2AAC2: bra .-12392 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xCF,0x98

/* ---- cat_cmd_RO @ 0x02C06E ---- */

	.section .t02C06E
	.global _cat_cmd_RO
_cat_cmd_RO:
	/* 2C06E: bra .-17940 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xB9,0xEC

/* ---- cat_cmd_SY @ 0x02CBC0 ---- */

	.section .t02CBC0
	.global _cat_cmd_SY
_cat_cmd_SY:
	/* 2CBC0: bra .-20838 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xAE,0x9A

/* ---- cat_cmd_UL @ 0x02CC80 ---- */

	.section .t02CC80
	.global _cat_cmd_UL
_cat_cmd_UL:
	/* 2CC80: bra .-21030 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xAD,0xDA

/* ---- cat_cmd_VF @ 0x02CD4E ---- */

	.section .t02CD4E
	.global _cat_cmd_VF
_cat_cmd_VF:
	/* 2CD4E: bra .-21236 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xAD,0x0C

/* ---- cat_cmd_VT @ 0x02CE7A ---- */

	.section .t02CE7A
	.global _cat_cmd_VT
_cat_cmd_VT:
	/* 2CE7A: bra .-21536 (0x27a5e) -> cat_reply_error */
	.byte 0x58,0x00,0xAB,0xE0

/* ---- cat_fn_02E8F8 @ 0x02E8F8 ---- */

	.section .t02E8F8
	.global _cat_fn_02E8F8
_cat_fn_02E8F8:
	jsr @0x52b2

/* ---- cat_fn_02EE56 @ 0x02EE56 ---- */

	.section .t02EE56
	.global _cat_fn_02EE56
_cat_fn_02EE56:
	mov.b @0xff969c:32,r0l
	rts

/* ---- cat_fn_035064 @ 0x035064 ---- */

	.section .t035064
	.global _cat_fn_035064
_cat_fn_035064:
	mov.b #0x2,r0l
	/* 35066: bra .+32 (0x35088) */
	.byte 0x40,0x20

/* ---- cat_fn_03D1AE @ 0x03D1AE ---- */

	.section .t03D1AE
	.global _cat_fn_03D1AE
_cat_fn_03D1AE:
	mov.b @0xff23c4:32,r0l
	rts

/* ---- cat_fn_03D556 @ 0x03D556 ---- */

	.section .t03D556
	.global _cat_fn_03D556
_cat_fn_03D556:
	bclr	#0x7,@0xff2047:32
	bclr	#0x3,@0xff2047:32
	bclr	#0x0,@0xff2047:32
	bclr	#0x2,@0xff2047:32
	bclr	#0x1,@0xff2047:32
	bclr	#0x4,@0xff2047:32
	/* 03D586: mov.b #0x0,@0xffa254:32 (H8SX 01 7d 48 编码) */
	.byte	0x01,0x7D,0x48,0x00,0x00,0xFF,0xA2,0x54
	rts

/* ---- cat_fn_03D6F2 @ 0x03D6F2 ---- */

	.section .t03D6F2
	.global _cat_fn_03D6F2
_cat_fn_03D6F2:
	mov.b	#0x0,r0l
	mov.b	r0l,@0xffa268:32
	bclr	#0x7,@0xff203d:32
	bclr	#0x4,@0xff2015:32
	bclr	#0x6,@0xff203d:32
	bclr	#0x5,@0xff203d:32
	bclr	#0x7,@0xff203c:32
	bclr	#0x6,@0xff203c:32
	jsr	@0x33f3a:24
	orc	#0x1,ccr
	rts
	andc	#0xfe,ccr
	rts

/* ---- cat_fn_03D736 @ 0x03D736 ---- */

	.section .t03D736
	.global _cat_fn_03D736
_cat_fn_03D736:
	btst	#0x7,@0xff203d:32
	/* 3D73E: beq .-20 (0x3d72e) */
	.byte 0x58,0x70,0xFF,0xEC
	jsr	@0x3d6f2:24
	/* 3D746: bra .-24 (0x3d732) */
	.byte 0x58,0x00,0xFF,0xE8


