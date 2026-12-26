/*
 * display_2.s - display_2 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 * 分支与厂商专有编码用带注释的原始字节, 其余为可读助记符。
 */
	.h8300sx

/* ---- display_band_lookup_4 @ 0x033B4E ---- */
	.section .t033B4E
	.global _display_band_lookup_4
_display_band_lookup_4:
	mov.b	#0x0,r4l
	mov.l	#0xff230c,er1
	mov.l	#0x33ba8,er2
	mov.b	#0x4,r5l
	/* 33B5E: bra .+16 (0x33b70) */
	.byte 0x40,0x10

/* ---- display_band_lookup_10b @ 0x033B60 ---- */

	.section .t033B60
	.global _display_band_lookup_10b
_display_band_lookup_10b:
	mov.b	#0x0,r4l
	mov.l	#0xff230c,er1
	mov.l	#0x33bbc,er2
	mov.b	#0xa,r5l
.L033B70:
	jsr	@0x33758:24
	bcs .L033B82
	inc.l	#2,er2
	inc.l	#2,er2
	orc	#0x1,ccr
	inc	r4l
	dec.b	r5l
	bne .L033B70
.L033B82:
	rts

/* ---- display_draw_status @ 0x035190 ---- */

	.section .t035190
	.global _display_draw_status
_display_draw_status:
	btst	#0x5,@0xff203d:32
	/* 35198: bne .+160 (0x3523c) */
	.byte 0x58,0x60,0x00,0xA0
	btst	#0x7,@0xff200d:32
	/* 351A4: bne .+146 (0x3523a) */
	.byte 0x58,0x60,0x00,0x92
	btst	#0x4,@0xff200f:32
	beq .L0351F4
	btst	#0x0,@0xff2011:32
	bne .L0351F4
	btst	#0x4,@0xff2010:32
	bne .L0351F4
	btst	#0x6,@0xffaac1:32
	bne .L035204
	jsr	@0x3d848:24
	bcc .L0351F4
	btst	#0x6,@0xff2010:32
	bne .L0351F4
	btst	#0x5,@0xff2010:32
	bne .L0351F4
	btst	#0x1,@0xff201b:32
	beq .L03523A
.L0351F4:
	bset	#0x2,@0xff2057:32
	/* 351FC: mov.b	#0xa,@0xffa933:32 */
	.byte 0x01,0x7D,0x48,0x0A,0x00,0xFF,0xA9,0x33
.L035204:
	bclr	#0x0,@0xff2011:32
	bclr	#0x4,@0xff2010:32
	mov.b	#0xfa,r0l
	mov.b	r0l,@0xff2383:32
	jsr	@0x3530a:24
	btst	#0x7,@0xff2010:32
	bne .L03523A
	bset	#0x7,@0xff2010:32
	/* 35232: mov.b	#0x1,@0xffa252:32 */
	.byte 0x01,0x7D,0x48,0x01,0x00,0xFF,0xA2,0x52
.L03523A:
	rts
	jsr	@0x352f0:24
	bclr	#0x7,@0xff2010:32
	rts

/* ---- display_flush @ 0x035280 ---- */

	.section .t035280
	.global _display_flush
_display_flush:
	btst	#0x4,@0xff200a:32
	/* 35288: beq .+126 (0x3530a) -> display_begin */
	.byte 0x58,0x70,0x00,0x7E
	jsr	@0x353dc:24
	mov.b	@0xff2382:32,r0l
	bne .L0352F0
	bclr	#0x5,@0xff2011:32
	btst	#0x5,@0xff203d:32
	bne .L0352F0
	bset	#0x5,@0xff2011:32
	btst	#0x3,@0xff2011:32
	/* 352BA: bne .+78 (0x3530a) -> display_begin */
	.byte 0x46,0x4E
	jsr	@0x35348:24
	/* 352C0: bcc .+72 (0x3530a) -> display_begin */
	.byte 0x44,0x48
	bclr	#0x5,@0xff2011:32
	btst	#0x7,@0xff2010:32
	/* 352D2: bne .+54 (0x3530a) -> display_begin */
	.byte 0x46,0x36
	btst	#0x7,@0xff204b:32
	beq .L0352E8
	btst	#0x6,@0xff204b:32
	/* 352E6: beq .+34 (0x3530a) -> display_begin */
	.byte 0x47,0x22
.L0352E8:
	mov.b	#0x32,r0l
	mov.b	r0l,@0xff2382:32

/* ---- display_end @ 0x0352F0 ---- */
.L0352F0:

	.section .t0352F0
	.global _display_end
_display_end:
	bclr	#0x4,@0xff2011:32
	bclr	#0x6,@0xff2011:32
	bclr	#0x5,@0xfffba4:32
	rts

/* ---- display_begin @ 0x03530A ---- */

	.section .t03530A
	.global _display_begin
_display_begin:
	bset	#0x4,@0xff2011:32
	mov.b	#0x0,r0l
	mov.b	r0l,@0xff2382:32
	bset	#0x6,@0xff2011:32
	bset	#0x5,@0xfffba4:32
	rts

/* ---- display_countdown @ 0x03532C ---- */

	.section .t03532C
	.global _display_countdown
_display_countdown:
	mov.b	@0xff2382:32,r0l
	beq .L035346
	mov.b	@0xff2392:32,r0h
	sub.b	r0h,r0l
	bcc .L035340
	mov.b	#0x0,r0l
.L035340:
	mov.b	r0l,@0xff2382:32
.L035346:
	rts

/* ---- display_check_threshold @ 0x035348 ---- */

	.section .t035348
	.global _display_check_threshold
_display_check_threshold:
	jsr	@0x35416:24
	mov.b	r0l,r1h
	jsr	@0xac0c:24
	beq .L03537E
	shlr.b	r1h
	cmp.b	#0x9,r1h
	bcs .L0353C4
	andc	#0xfe,ccr
	subx	#0x4,r1h
	btst	#0x6,@0xff2011:32
	beq .L03536A
	add.b	#0x6,r1h
.L03536A:
	jsr	@0x35476:24
	mov.b	@0xff2574:32,r0h
	sub.b	r1h,r0l
	bcs .L0353D0
	cmp.b	r0h,r0l
	bcc .L0353C4
	bra .L0353D0
.L03537E:
	cmp.b	#0xa,r1h
	bcs .L0353C4
	mov.b	@0xffa974:32,r0l
	btst	#0x4,@0xff2070:32
	beq .L035398
	mov.b	@0xffa975:32,r0l
.L035398:
	mov.b	@0xffa976:32,r0h
	sub.b	r0h,r0l
	mov.b	#0x64,r1l
	sub.b	r1h,r1l
	mulxu.b	r0l,r1
	mov.b	#0x5f,r0l
	divxu.b	r0l,r1
	add.b	r0h,r1l
	btst	#0x6,@0xff2011:32
	bne .L0353B8
	add.b	#0xc,r1l
.L0353B8:
	mov.b	@0xff2425:32,r0l
	cmp.b	r1l,r0l
	bcs .L0353C4
	bra .L0353D0
.L0353C4:
	bclr	#0x7,@0xff2011:32
	orc	#0x1,ccr
	rts
.L0353D0:
	bset	#0x7,@0xff2011:32
	andc	#0xfe,ccr
	rts

/* ---- display_update_meter_step @ 0x0353DC ---- */

	.section .t0353DC
	.global _display_update_meter_step
_display_update_meter_step:
	mov.b	@0xff2427:32,r0l
	btst	#0x7,@0xffab9d:32
	bne .L0353EE
	mov.b	#0x0,r0l
.L0353EE:
	mov.b	@0xff2436:32,r0h
	sub.b	r0l,r0h
	beq .L035414
	bcc .L0353FC
	neg.b	r0h
.L0353FC:
	jsr	@0x354e2:24
	bcs .L035414
	mov.b	r0l,@0xff2436:32
	bclr	#0x3,@0xff2032:32
	jsr	@0x3aa8e:24
.L035414:
	rts

/* ---- display_meter_get_step @ 0x035416 ---- */

	.section .t035416
	.global _display_meter_get_step
_display_meter_get_step:
	mov.b	@0xff2436:32,r0l
	mov.b	#0xa,r1l
	mulxu.b	r1l,r0
	mov.b	#0x19,r1l
	divxu.b	r1l,r0
	cmp.b	#0x65,r0l
	bcs .L03542A
	mov.b	#0x64,r0l
.L03542A:
	btst	#0x3,@0xff2032:32
	beq .L03543A
	mov.b	@0xff9691:32,r0l
.L03543A:
	rts

/* ---- display_draw_meter @ 0x03543C ---- */

	.section .t03543C
	.global _display_draw_meter
_display_draw_meter:
	mov.b	@0xff2427:32,r0l
	btst	#0x7,@0xffab9d:32
	beq .L03544E
	mov.b	#0xff,r0l
.L03544E:
	mov.b	@0xff2437:32,r0h
	sub.b	r0l,r0h
	beq .L035474
	bcc .L03545C
	neg.b	r0h
.L03545C:
	jsr	@0x354e2:24
	bcs .L035474
	bclr	#0x7,@0xff2032:32
	mov.b	r0l,@0xff2437:32
	jsr	@0x3aa8e:24
.L035474:
	rts

/* ---- display_meter_get_value @ 0x035476 ---- */

	.section .t035476
	.global _display_meter_get_value
_display_meter_get_value:
	mov.b	@0xff2437:32,r0l
	btst	#0x7,@0xff2032:32
	beq .L03548C
	mov.b	@0xff9690:32,r0l
.L03548C:
	rts

/* ---- display_meter_lookup @ 0x03548E ---- */

	.section .t03548E
	.global _display_meter_lookup
_display_meter_lookup:
	jsr	@0x35476:24
	shlr.b	#2,r0l
	extu.w	r0
	extu.l	er0
	mov.b	@(0x354a2:32,er0),r0l
	rts

/* ---- display_meter_threshold @ 0x0354E2 ---- */

	.section .t0354E2
	.global _display_meter_threshold
_display_meter_threshold:
	btst	#0x2,@0xff2065:32
	bne .L0354F0
	cmp.b	#0x4,r0h
	rts
.L0354F0:
	cmp.b	#0x10,r0h
	rts

/* ---- display_vsync_update @ 0x0354F4 ---- */

	.section .t0354F4
	.global _display_vsync_update
_display_vsync_update:
	btst	#0x7,@0xff200d:32
	bne .L035512
	btst	#0x6,@0xffaac1:32
	bne .L035512
	btst	#0x5,@0xff2011:32
	beq .L035526
.L035512:
	btst	#0x1,@0xff2014:32
	beq .L035542
	bclr	#0x1,@0xff2014:32
	rts
.L035526:
	btst	#0x7,@0xffab9d:32
	beq .L035512
	btst	#0x1,@0xff2014:32
	bne .L035542
	bset	#0x1,@0xff2014:32
.L035542:
	rts

/* ---- display_status_ready @ 0x03D848 ---- */

	.section .t03D848
	.global _display_status_ready
_display_status_ready:
	mov.b	@0xffa268:32,r0l
	cmp.b	#0x1,r0l
	rts


