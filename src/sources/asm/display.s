/*
 * display.s - display 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 * 分支与厂商专有编码用带注释的原始字节, 其余为可读助记符。
 */
	.h8300sx

/* ---- display_prepare_check @ 0x00A758 ---- */
	.section .t00A758
	.global _display_prepare_check
_display_prepare_check:
	btst	#0x6,@0xff200d:32
	/* A760: beq .+46 (0xa790) -> display_prepare */
	.byte 0x47,0x2E

/* ---- display_prepare_select @ 0x00A762 ---- */

	.section .t00A762
	.global _display_prepare_select
_display_prepare_select:
	btst	#0x4,@0xffaac1:32
	/* A76A: beq .+36 (0xa790) -> display_prepare */
	.byte 0x47,0x24
	/* A76C: bra .+46 (0xa79c) -> display_prepare_invert */
	.byte 0x40,0x2E

/* ---- display_prepare_from_flags @ 0x00A76E ---- */

	.section .t00A76E
	.global _display_prepare_from_flags
_display_prepare_from_flags:
	btst	#0x7,@0xff2019:32
	beq .L00A784
	btst	#0x6,@0xff2019:32
	/* A780: beq .+60 (0xa7be) -> display_prepare_clear */
	.byte 0x47,0x3C
	/* A782: bra .+74 (0xa7ce) -> display_prepare_set */
	.byte 0x40,0x4A
.L00A784:
	btst	#0x0,@0xff2012:32
	/* A78C: beq .+48 (0xa7be) -> display_prepare_clear */
	.byte 0x47,0x30
	/* A78E: bra .+62 (0xa7ce) -> display_prepare_set */
	.byte 0x40,0x3E

/* ---- display_prepare @ 0x00A790 ---- */

	.section .t00A790
	.global _display_prepare
_display_prepare:
	btst	#0x7,@0xffaac0:32
	/* A798: beq .+36 (0xa7be) -> display_prepare_clear */
	.byte 0x47,0x24
	/* A79A: bra .+50 (0xa7ce) -> display_prepare_set */
	.byte 0x40,0x32

/* ---- display_prepare_invert @ 0x00A79C ---- */

	.section .t00A79C
	.global _display_prepare_invert
_display_prepare_invert:
	btst	#0x7,@0xffaac0:32
	/* A7A4: beq .+40 (0xa7ce) -> display_prepare_set */
	.byte 0x47,0x28
	/* A7A6: bra .+22 (0xa7be) -> display_prepare_clear */
	.byte 0x40,0x16

/* ---- display_prepare_by_config @ 0x00A7A8 ---- */

	.section .t00A7A8
	.global _display_prepare_by_config
_display_prepare_by_config:
	cmp.b	#0x30,@0xff8a32:32
	/* A7B0: beq .-34 (0xa790) -> display_prepare */
	.byte 0x47,0xDE
	/* A7B2: bra .-24 (0xa79c) -> display_prepare_invert */
	.byte 0x40,0xE8

/* ---- display_prepare_by_flag @ 0x00A7B4 ---- */

	.section .t00A7B4
	.global _display_prepare_by_flag
_display_prepare_by_flag:
	btst	#0x0,@0xff2022:32
	/* A7BC: bne .+16 (0xa7ce) -> display_prepare_set */
	.byte 0x46,0x10

/* ---- display_prepare_clear @ 0x00A7BE ---- */

	.section .t00A7BE
	.global _display_prepare_clear
_display_prepare_clear:
	bclr	#0x0,@0xff2012:32
	mov.l	#0xff20c6,er1
	/* A7CC: bra .+14 (0xa7dc) */
	.byte 0x40,0x0E

/* ---- display_prepare_set @ 0x00A7CE ---- */

	.section .t00A7CE
	.global _display_prepare_set
_display_prepare_set:
	bset	#0x0,@0xff2012:32
	mov.l	#0xff2120,er1
	mov.l	#0xff206c,er2
	mov.b	#0x5a,r0h
.L00A7E4:
	mov.b	@er1+,r0l
	mov.b	r0l,@er2
	inc.l	#1,er2
	dec.b	r0h
	bne .L00A7E4
	rts

/* ---- display_state_save @ 0x00A7F0 ---- */

	.section .t00A7F0
	.global _display_state_save
_display_state_save:
	mov.l	#0xff206c,er1
	mov.l	#0xff20c6,er2
	btst	#0x0,@0xff2012:32
	/* A804: beq .-36 (0xa7e2) */
	.byte 0x47,0xDC
	mov.l	#0xff2120,er2
	/* A80C: bra .-44 (0xa7e2) */
	.byte 0x40,0xD4

/* ---- display_value_peek @ 0x03286A ---- */

	.section .t03286A
	.global _display_value_peek
_display_value_peek:
	jsr	@0x329d2:24
	cmp.b	#0x1,r0l
	bne .L03289E
	mov.l	@0xff230c:32,er0
	mov.l	er0,@-er7
	/* 3287E: add.l	#0x5dc,er0 */
	.byte 0x7A,0x10,0x00,0x00,0x05,0xDC
	mov.l	er0,@0xff230c:32
	jsr	@0x337ce:24
	mov.l	@er7+,er0
	mov.l	er0,@0xff230c:32
	rts
.L03289E:
	jsr	@0x337ce:24
	rts

/* ---- display_value_offset_b @ 0x0328A4 ---- */

	.section .t0328A4
	.global _display_value_offset_b
_display_value_offset_b:
	btst	#0x4,@0xff206d:32
	/* 328AC: beq .+48 (0x328de) */
	.byte 0x47,0x30
	/* 328AE: bra .+20 (0x328c4) */
	.byte 0x40,0x14

/* ---- display_value_offset_a @ 0x0328B0 ---- */

	.section .t0328B0
	.global _display_value_offset_a
_display_value_offset_a:
	btst	#0x0,@0xff206d:32
	bne .L0328DE
	btst	#0x3,@0xff206d:32
	beq .L0328DE
	mov.w	@0xff20b4:32,r0
	exts.l	er0
	mov.l	@0xff230c:32,er1
	add.l	er0,er1
	mov.l	er1,@0xff230c:32
.L0328DE:
	rts

/* ---- display_range_clamp @ 0x0328E0 ---- */

	.section .t0328E0
	.global _display_range_clamp
_display_range_clamp:
	bclr	#0x1,@0xff2026:32
	jsr	@0xac0c:24
	/* 328EC: bne .+156 (0x3298c) */
	.byte 0x58,0x60,0x00,0x9C
	mov.l	@0xff230c:32,er1
	cmp.l	#0x1ab3f00,er1
	/* 328FE: bcs .+138 (0x3298c) */
	.byte 0x58,0x50,0x00,0x8A
	cmp.l	#0x1c52fa1,er1
	bcs .L032936
	cmp.l	#0x2faf080,er1
	bcs .L03298C
	cmp.l	#0x337f981,er1
	bcc .L03298C
	mov.w	@0xffabb2:32,r0
	btst	#0x3,@0xff206e:32
	bne .L03295A
	btst	#0x2,@0xff206e:32
	bne .L03298C
	bra .L032950
.L032936:
	mov.w	@0xffabb0:32,r0
	btst	#0x3,@0xff206e:32
	bne .L03295A
	btst	#0x2,@0xff206e:32
	bne .L03298C
.L032950:
	mov.w	#0x3e8,r2
	mulxu.w	r2,er0
	sub.l	er0,er1
	bra .L032962
.L03295A:
	mov.w	#0x3e8,r2
	mulxu.w	r2,er0
	add.l	er0,er1
.L032962:
	mov.l	er1,@0xff230c:32
	bset	#0x1,@0xff2026:32
	bclr	#0x0,@0xff2026:32
	btst	#0x3,@0xff206e:32
	beq .L03298C
	bset	#0x0,@0xff2026:32
.L03298C:
	rts

/* ---- display_mode_index @ 0x0329D2 ---- */

	.section .t0329D2
	.global _display_mode_index
_display_mode_index:
	mov.b	@0xff206c:32,r0l
	and.b	#0xf,r0l
	rts

/* ---- display_mode_classify @ 0x0329DC ---- */

	.section .t0329DC
	.global _display_mode_classify
_display_mode_classify:
	btst	#0x7,@0xff2051:32
	bne .L032A12
	btst	#0x4,@0xff2050:32
	bne .L032A12
	btst	#0x1,@0xff2016:32
	bne .L032A12
	btst	#0x6,@0xff200d:32
	beq .L032A14
	btst	#0x7,@0xff2023:32
	beq .L032A14
	cmp.b	#0x3,r0l
	beq .L032A14
.L032A12:
	mov.b	#0x2,r0l
.L032A14:
	rts

/* ---- display_range_compare @ 0x0336EA ---- */

	.section .t0336EA
	.global _display_range_compare
_display_range_compare:
	mov.l	er2,@-er7
	jsr	@0x33758:24
	bcs .L033708
	inc.l	#2,er2
	inc.l	#2,er2
	jsr	@0x33758:24
	bcs .L033700
	bne .L033712
.L033700:
	mov.l	@er7+,er2
	orc	#0x1,ccr
	rts
.L033708:
	mov.l	@er7+,er2
	andc	#0xfe,ccr
	orc	#0x4,ccr
	rts
.L033712:
	mov.l	@er7+,er2
	andc	#0xfe,ccr
	andc	#0xfb,ccr
	rts

/* ---- display_value_load @ 0x03371C ---- */

	.section .t03371C
	.global _display_value_load
_display_value_load:
	mov.l	#0xff9892,er1
	btst	#0x5,@0xff2013:32
	bne .L033732
	mov.l	#0xff20b6,er1
.L033732:
	mov.l	@er1,er1
	mov.l	er1,@0xff230c:32
	btst	#0x7,@0xff2018:32
	beq .L033750
	jsr	@0x328b0:24
	jsr	@0x328e0:24
.L033750:
	mov.l	#0xff230c,er1
	rts

/* ---- display_key_compare @ 0x033758 ---- */

	.section .t033758
	.global _display_key_compare
_display_key_compare:
	mov.l	er1,@-er7
	mov.l	er2,@-er7
	mov.b	#0x4,r3l
.L033762:
	mov.b	@er1+,r0l
	mov.b	@er2+,r0h
	cmp.b	r0h,r0l
	bcs .L03377C
	bne .L03377C
	dec.b	r3l
	bne .L033762
	mov.l	@er7+,er2
	mov.l	@er7+,er1
	orc	#0x4,ccr
	rts
.L03377C:
	mov.l	@er7+,er2
	mov.l	@er7+,er1
	andc	#0xfb,ccr
	rts

/* ---- display_offset_format @ 0x033788 ---- */

	.section .t033788
	.global _display_offset_format
_display_offset_format:
	mov.l	#0xff20b4,er2
	jsr	@0x33794:24
	rts

/* ---- display_offset_convert @ 0x033794 ---- */

	.section .t033794
	.global _display_offset_convert
_display_offset_convert:
	mov.b	#0x0,r3l
	mov.b	r3l,@0xffa934:32
	mov.b	r3l,@0xffa935:32
	mov.b	r3l,@0xffa936:32
	mov.b	r3l,@0xffa937:32
	mov.l	#0x3387c,er0
	mov.w	@er2,r2
	bpl .L0337BC
	not.w	r2
	inc.w	#1,r2
.L0337BC:
	jsr	@0x33830:24
	mov.b	r2h,r2l
	jsr	@0x3382c:24
	mov.w	@0xffa936:32,r0
	rts

/* ---- display_value_format @ 0x0337CE ---- */

	.section .t0337CE
	.global _display_value_format
_display_value_format:
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xffa938:32
	mov.b	#0x0,r3l
	mov.b	r3l,@0xffa934:32
	mov.b	r3l,@0xffa935:32
	mov.b	r3l,@0xffa936:32
	mov.b	r3l,@0xffa937:32
	mov.l	#0x3387c,er0
	mov.b	@0xffa93b:32,r2l
	jsr	@0x33830:24
	mov.b	@0xffa93a:32,r2l
	jsr	@0x33830:24
	mov.b	@0xffa939:32,r2l
	jsr	@0x33830:24
	mov.b	@0xffa938:32,r2l
	jsr	@0x33828:24
	rts

/* ---- display_bcd_add3 @ 0x033828 ---- */

	.section .t033828
	.global _display_bcd_add3
_display_bcd_add3:
	mov.b	#0x3,r3l
	/* 3382A: bra .+6 (0x33832) */
	.byte 0x40,0x06

/* ---- display_bcd_add6 @ 0x03382C ---- */

	.section .t03382C
	.global _display_bcd_add6
_display_bcd_add6:
	mov.b	#0x6,r3l
	/* 3382E: bra .+2 (0x33832) */
	.byte 0x40,0x02

/* ---- display_bcd_add8 @ 0x033830 ---- */

	.section .t033830
	.global _display_bcd_add8
_display_bcd_add8:
	mov.b	#0x8,r3l
.L033832:
	shlr.b	r2l
	bcc .L033872
	mov.l	er0,@-er7
	mov.l	#0xffa937,er1
	mov.b	@er0+,r4l
	mov.b	@er1,r4h
	add.b	r4h,r4l
	daa	r4l
	mov.b	r4l,@er1
	dec.l	#1,er1
	mov.b	@er0+,r4l
	mov.b	@er1,r4h
	addx	r4h,r4l
	daa	r4l
	mov.b	r4l,@er1
	dec.l	#1,er1
	mov.b	@er0+,r4l
	mov.b	@er1,r4h
	addx	r4h,r4l
	daa	r4l
	mov.b	r4l,@er1
	dec.l	#1,er1
	mov.b	@er0+,r4l
	mov.b	@er1,r4h
	addx	r4h,r4l
	daa	r4l
	mov.b	r4l,@er1
	mov.l	@er7+,er0
.L033872:
	inc.l	#2,er0
	inc.l	#2,er0
	dec.b	r3l
	bne .L033832
	rts

/* ---- display_band_lookup_6 @ 0x033A58 ---- */

	.section .t033A58
	.global _display_band_lookup_6
_display_band_lookup_6:
	mov.b	#0x0,r4l
	mov.l	#0xff230c,er1
	mov.l	#0x34546,er2
	mov.b	#0x6,r5l
	/* 33A68: bra .+34 (0x33a8c) */
	.byte 0x40,0x22

/* ---- display_band_lookup_14 @ 0x033A6A ---- */

	.section .t033A6A
	.global _display_band_lookup_14
_display_band_lookup_14:
	mov.b	#0x0,r4l
	mov.l	#0xff230c,er1
	mov.l	#0x33ed4,er2
	mov.b	#0xe,r5l
	/* 33A7A: bra .+16 (0x33a8c) */
	.byte 0x40,0x10

/* ---- display_band_lookup_20 @ 0x033A7C ---- */

	.section .t033A7C
	.global _display_band_lookup_20
_display_band_lookup_20:
	mov.b	#0x0,r4l
	mov.l	#0xff230c,er1
	mov.l	#0x33aa0,er2
	mov.b	#0x14,r5l
.L033A8C:
	jsr	@0x33758:24
	bcs .L033A9E
	inc.l	#2,er2
	inc.l	#2,er2
	orc	#0x1,ccr
	inc	r4l
	dec.b	r5l
	bne .L033A8C
.L033A9E:
	rts

/* ---- display_range_lookup_11 @ 0x033AF4 ---- */

	.section .t033AF4
	.global _display_range_lookup_11
_display_range_lookup_11:
	mov.b	#0x0,r4h
	mov.b	#0xb,r4l
	/* 33AF8: mov.l	#0x9bbc,er2 */
	.byte 0x7A,0x02,0x00,0x00,0x9B,0xBC
.L033AFE:
	jsr	@0x336ea:24
	bcs .L033B10
	/* 33B04: add.l	#0x8,er2 */
	.byte 0x7A,0x12,0x00,0x00,0x00,0x08
	inc	r4h
	dec.b	r4l
	bne .L033AFE
.L033B10:
	rts

/* ---- display_range_lookup_13 @ 0x033B12 ---- */

	.section .t033B12
	.global _display_range_lookup_13
_display_range_lookup_13:
	mov.b	#0x0,r4h
	mov.b	#0xd,r4l
	/* 33B16: mov.l	#0x9c24,er2 */
	.byte 0x7A,0x02,0x00,0x00,0x9C,0x24
.L033B1C:
	jsr	@0x336ea:24
	bcs .L033B2E
	/* 33B22: add.l	#0x8,er2 */
	.byte 0x7A,0x12,0x00,0x00,0x00,0x08
	inc	r4h
	dec.b	r4l
	bne .L033B1C
.L033B2E:
	rts

/* ---- display_band_lookup_8 @ 0x033B30 ---- */

	.section .t033B30
	.global _display_band_lookup_8
_display_band_lookup_8:
	mov.b	#0x0,r4l
	mov.l	#0x33b84,er2
	mov.b	#0x8,r5l
	/* 33B3A: bra .+52 (0x33b70) */
	.byte 0x40,0x34

/* ---- display_band_lookup_10 @ 0x033B3C ---- */

	.section .t033B3C
	.global _display_band_lookup_10
_display_band_lookup_10:
	mov.b	#0x0,r4l
	mov.l	#0xff230c,er1
	mov.l	#0x33bbc,er2
	mov.b	#0xa,r5l
	/* 33B4C: bra .+34 (0x33b70) */
	.byte 0x40,0x22


