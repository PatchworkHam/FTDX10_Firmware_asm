/*
 * task.s - task 类已实现函数 (逐字节一致, 由 tests/fullimage.py 构建)
 * 每个函数位于自己的 .tXXXXXX section, 链接时放回原始地址。
 * 分支与厂商专有编码用带注释的原始字节, 其余为可读助记符。
 */
	.h8300sx

/* ---- task_tx_ptt_sequence @ 0x001052 ---- */
	.section .t001052
	.global _task_tx_ptt_sequence
_task_tx_ptt_sequence:
	btst	#0x0,@0xff2009:32
	beq .L00108A
	btst	#0x2,@0xff200a:32
	bne .L0010B6
	btst	#0x3,@0xff200a:32
	bne .L00108C
	btst	#0x3,@0xffff40:32
	bne .L00108A
	bset	#0x3,@0xff200a:32
	mov.b	#0x64,r0l
	mov.b	r0l,@0xff2005:32
.L00108A:
	rts
.L00108C:
	btst	#0x3,@0xffff40:32
	beq .L0010A0
	bclr	#0x3,@0xff200a:32
	rts
.L0010A0:
	jsr	@0x3aa8e:24
	mov.b	@0xff2005:32,r0l
	dec.b	r0l
	mov.b	r0l,@0xff2005:32
	bne .L00108A
	bra .L0010E4
.L0010B6:
	btst	#0x3,@0xffff40:32
	bne .L0010CA
	mov.b	#0x2,r0l
	mov.b	r0l,@0xff2005:32
	rts
.L0010CA:
	mov.b	@0xff2005:32,r0l
	dec.b	r0l
	mov.b	r0l,@0xff2005:32
	bne .L00108A
	bclr	#0x2,@0xff200a:32
	rts
.L0010E4:
	jsr	@0x908:24
	jsr	@0x1238:24
	jsr	@0xb53a:24
	jsr	@0x1372:24
	jsr	@0x1384:24
	jsr	@0x131e:24
	/* 10FC: bra .+58 (0x1138) -> system_restart */
	.byte 0x40,0x3A
	jsr	@0x908:24
	jsr	@0x1238:24
	jsr	@0xb53a:24
	jsr	@0x1372:24
	jsr	@0x1384:24
	/* 1112: bra .+36 (0x1138) -> system_restart */
	.byte 0x40,0x24
	jsr	@0x1238:24
	/* 1118: bra .+30 (0x1138) -> system_restart */
	.byte 0x40,0x1E

/* ---- task_fn_00E7E6 @ 0x00E7E6 ---- */
	.section .t00E7E6
	.global _task_fn_00E7E6
_task_fn_00E7E6:
	cmp.b #0x0,@0xffab15:32
	rts

/* ---- task_fn_00E7F0 @ 0x00E7F0 ---- */
	.section .t00E7F0
	.global _task_fn_00E7F0
_task_fn_00E7F0:
	cmp.b #0x0,@0xffab16:32
	rts

/* ---- task_fn_0138D2 @ 0x0138D2 ---- */
	.section .t0138D2
	.global _task_fn_0138D2
_task_fn_0138D2:
	jsr @0xfb8a

/* ---- task_display_update @ 0x0324CE ---- */
	.section .t0324CE
	.global _task_display_update
_task_display_update:
	bclr	#0x6,@0xff2010:32
	bclr	#0x5,@0xff2010:32
	btst	#0x7,@0xff200e:32
	bne .L0324F4
	btst	#0x5,@0xff200e:32
	bne .L0324F4
	rts
.L0324F4:
	jsr	@0xa762:24
	jsr	@0x3371c:24
	jsr	@0x328e0:24
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff235c:32
	jsr	@0x337ce:24
	mov.l	@0xffa934:32,er0
	mov.l	er0,@0xff2324:32
	jsr	@0x328b0:24
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff2358:32
	mov.l	er0,@0xff2330:32
	mov.l	#0xff2358,er1
	jsr	@0x33b12:24
	mov.b	r4h,@0xff236e:32
	btst	#0x0,@0xff206d:32
	beq .L032560
	jsr	@0x3286a:24
	bra .L032564
.L032560:
	jsr	@0x337ce:24
.L032564:
	mov.l	@0xffa934:32,er0
	mov.l	er0,@0xff2328:32
	jsr	@0x329d2:24
	jsr	@0x329dc:24
	mov.b	r0l,@0xff2363:32
	jsr	@0x33a7c:24
	mov.b	r4l,@0xff2365:32
	jsr	@0x33b60:24
	mov.b	r4l,@0xff2367:32
	jsr	@0x33a58:24
	mov.b	r4l,@0xff236a:32
	jsr	@0xa7be:24
	jsr	@0x3371c:24
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff2340:32
	jsr	@0x329d2:24
	mov.b	r0l,@0xff2361:32
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff2348:32
	jsr	@0x337ce:24
	mov.l	@0xffa934:32,er0
	mov.l	er0,@0xff2314:32
	jsr	@0x328a4:24
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff2344:32
	mov.l	#0xff2344,er1
	jsr	@0x33b12:24
	mov.b	r4h,@0xff236c:32
	mov.l	#0xff2344,er1
	jsr	@0x33b30:24
	mov.b	r4l,@0xff236f:32
	btst	#0x0,@0xff206d:32
	beq .L03262E
	jsr	@0x337ce:24
	jsr	@0x3286a:24
	bra .L032632
.L03262E:
	jsr	@0x337ce:24
.L032632:
	mov.l	@0xffa934:32,er0
	mov.l	er0,@0xff2318:32
	jsr	@0x33788:24
	mov.w	r0,@0xff232c:32
	jsr	@0xa7ce:24
	jsr	@0x3371c:24
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff234c:32
	jsr	@0x329d2:24
	mov.b	r0l,@0xff2362:32
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff2354:32
	jsr	@0x337ce:24
	mov.l	@0xffa934:32,er0
	mov.l	er0,@0xff231c:32
	jsr	@0x328a4:24
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff2350:32
	mov.l	#0xff2350,er1
	jsr	@0x33b12:24
	mov.b	r4h,@0xff236d:32
	mov.l	#0xff2350,er1
	jsr	@0x33b30:24
	mov.b	r4l,@0xff2370:32
	btst	#0x0,@0xff206d:32
	beq .L0326DA
	jsr	@0x337ce:24
	jsr	@0x3286a:24
	bra .L0326DE
.L0326DA:
	jsr	@0x337ce:24
.L0326DE:
	mov.l	@0xffa934:32,er0
	mov.l	er0,@0xff2320:32
	jsr	@0x33788:24
	mov.w	r0,@0xff232e:32
	jsr	@0x11c04:24
	jsr	@0xa758:24
	jsr	@0x3371c:24
	btst	#0x6,@0xff200d:32
	/* 3270C: bne .+140 (0x3279c) */
	.byte 0x58,0x60,0x00,0x8C
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff2334:32
	jsr	@0x329d2:24
	mov.b	r0l,@0xff2360:32
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff233c:32
	jsr	@0x337ce:24
	mov.l	@0xffa934:32,er0
	mov.l	er0,@0xff2310:32
	jsr	@0x328a4:24
	mov.l	@0xff230c:32,er0
	mov.l	er0,@0xff2338:32
	mov.l	#0xff2338,er1
	jsr	@0x33af4:24
	mov.b	r4h,@0xff236b:32
	jsr	@0x33a7c:24
	mov.b	r4l,@0xff2364:32
	jsr	@0x33b4e:24
	mov.b	r4l,@0xff2366:32
	jsr	@0x33a6a:24
	mov.b	r4l,@0xff2368:32
	jsr	@0x33b3c:24
	mov.b	r4l,@0xff2369:32
	bra .L0327A4
	jsr	@0x328b0:24
	jsr	@0x328e0:24
.L0327A4:
	jsr	@0x680a:24
	jsr	@0x34f32:24
	jsr	@0x33c32:24
	jsr	@0x3456a:24
	jsr	@0xa790:24
	jsr	@0x32a16:24
	jsr	@0x32a38:24
	jsr	@0x35190:24
	jsr	@0x3d060:24
	jsr	@0x33f3a:24
	jsr	@0x34454:24
	jsr	@0xa758:24
	jsr	@0x73e8:24
	jsr	@0x7468:24
	jsr	@0x7222:24
	jsr	@0x729c:24
	jsr	@0x7316:24
	jsr	@0x7366:24
	jsr	@0x7552:24
	jsr	@0x75c2:24
	jsr	@0x7a1c:24
	jsr	@0x7a4e:24
	jsr	@0x6cea:24
	jsr	@0x5fe0:24
	jsr	@0x76d8:24
	bclr	#0x1,@0xff2027:32
	jsr	@0x7684:24
	jsr	@0x76d8:24
	jsr	@0x792a:24
	jsr	@0x79da:24
	jsr	@0x6c3a:24
	jsr	@0x6c78:24
	jsr	@0x7a92:24
	jsr	@0x73b6:24
	bclr	#0x7,@0xff2029:32
	bclr	#0x6,@0xff2029:32
	bclr	#0x7,@0xff2016:32
	bclr	#0x5,@0xff2029:32
	bclr	#0x4,@0xff2029:32
	bclr	#0x7,@0xff200e:32
	bclr	#0x5,@0xff200e:32
	rts

/* ---- task_fn_035060 @ 0x035060 ---- */
	.section .t035060
	.global _task_fn_035060
_task_fn_035060:
	mov.b #0x1,r0l
	/* 35062: bra .+36 (0x35088) */
	.byte 0x40,0x24

/* ---- task_fn_035068 @ 0x035068 ---- */
	.section .t035068
	.global _task_fn_035068
_task_fn_035068:
	mov.b #0x3,r0l
	/* 3506A: bra .+28 (0x35088) */
	.byte 0x40,0x1C

/* ---- task_fn_03506C @ 0x03506C ---- */
	.section .t03506C
	.global _task_fn_03506C
_task_fn_03506C:
	mov.b #0x4,r0l
	/* 3506E: bra .+56 (0x350a8) */
	.byte 0x40,0x38

/* ---- task_fn_035070 @ 0x035070 ---- */
	.section .t035070
	.global _task_fn_035070
_task_fn_035070:
	mov.b #0x5,r0l
	/* 35072: bra .+20 (0x35088) */
	.byte 0x40,0x14

/* ---- task_fn_035074 @ 0x035074 ---- */
	.section .t035074
	.global _task_fn_035074
_task_fn_035074:
	mov.b #0x6,r0l
	/* 35076: bra .+16 (0x35088) */
	.byte 0x40,0x10

/* ---- task_fn_035078 @ 0x035078 ---- */
	.section .t035078
	.global _task_fn_035078
_task_fn_035078:
	mov.b #0x7,r0l
	/* 3507A: bra .+12 (0x35088) */
	.byte 0x40,0x0C

/* ---- task_fn_035080 @ 0x035080 ---- */
	.section .t035080
	.global _task_fn_035080
_task_fn_035080:
	mov.b #0x9,r0l
	/* 35082: bra .+36 (0x350a8) */
	.byte 0x40,0x24

/* ---- task_display_refresh @ 0x03515C ---- */
	.section .t03515C
	.global _task_display_refresh
_task_display_refresh:
	btst	#0x7,@0xff200d:32
	bne .L035176
	jsr	@0xa790
	jsr	@0x35190
	jsr	@0x3543c
	jsr	@0x35280
.Lready:
.L035176:
	bclr	#0x1,@0xff201b:32
	jsr	@0x354f4
	rts

/* ---- task_fn_03A876 @ 0x03A876 ---- */
	.section .t03A876
	.global _task_fn_03A876
_task_fn_03A876:
	mov.b #0x64,@0xff23cb:32
	rts

/* ---- task_fn_03C6A6 @ 0x03C6A6 ---- */
	.section .t03C6A6
	.global _task_fn_03C6A6
_task_fn_03C6A6:
	jsr @0xa762

/* ---- task_lcd_backlight @ 0x03D43A ---- */
	.section .t03D43A
	.global _task_lcd_backlight
_task_lcd_backlight:
	btst	#0x5,@0xff2048:32
	bne .L03D44E
	btst	#0x7,@0xff2048:32
	beq .L03D4A8
.L03D44E:
	btst	#0x6,@0xff2047:32
	beq .L03D492
	bclr	#0x6,@0xff2047:32
	cmp.b	#0xff,@0xffa255:32
	beq .L03D494
	cmp.b	#0x1,@0xffa255:32
	bne .L03D492
	cmp.b	#0x0,@0xffa259:32
	bne .L03D492
	bclr	#0x7,@0xff2048:32
	bclr	#0x5,@0xff2048:32
	jsr	@0x5230:24
.L03D492:
	rts
.L03D494:
	bclr	#0x7,@0xff2048:32
	bclr	#0x5,@0xff2048:32
	/* 3D4A4: bra .+160 (0x3d548) */
	.byte 0x58,0x00,0x00,0xA0
.L03D4A8:
	btst	#0x7,@0xff2047:32
	beq .L03D4CA
	mov.b	@0xffa254:32,r0l
	jsr	@0x35a20:24
	/* 3D4BC: .word	H'0,H'2 */
	.byte 0x00,0x02
	/* 3D4BE: .word	H'0,H'3 */
	.byte 0x00,0x03
	xor.b	#0xe8,r4h
	/* 3D4C2: .word	H'0,H'3 */
	.byte 0x00,0x03
	xor.b	#0xea,r4h
	/* 3D4C6: .word	H'0,H'3 */
	.byte 0x00,0x03
	xor.b	#0xb2,r5h
.L03D4CA:
	btst	#0x6,@0xff2047:32
	beq .L03D4E6
	bclr	#0x6,@0xff2047:32
	cmp.b	#0xff,@0xffa255:32
	beq .L03D548
.L03D4E6:
	rts
	rts
	btst	#0x6,@0xff2047:32
	beq .L03D546
	bclr	#0x6,@0xff2047:32
	cmp.b	#0xff,@0xffa255:32
	beq .L03D548
	cmp.b	#0x0,@0xffa255:32
	bne .L03D556
	mov.b	@0xffa259:32,r0h
	mov.b	@0xffa25a:32,r0l
	mov.w	r0,@0xffa25e:32
	jsr	@0xfaea:24
	bset	#0x5,@0xff2047:32
	/* 3D52E: mov.b	#0x1,@0xffa25d:32 */
	.byte 0x01,0x7D,0x48,0x01,0x00,0xFF,0xA2,0x5D
	bset	#0x0,@0xff2047:32
	/* 3D53E: mov.b	#0x2,@0xffa254:32 */
	.byte 0x01,0x7D,0x48,0x02,0x00,0xFF,0xA2,0x54
.L03D546:
	rts
.L03D548:
	mov.b	@0xffa259:32,r0l
	jsr	@0x3d590:24
	jsr	@0x52b2:24

/* ---- task_fn_03D590 @ 0x03D590 ---- */
.L03D556:
	.section .t03D590
	.global _task_fn_03D590
_task_fn_03D590:
	jsr	@0x35a20:24
	/* 3D594: .word	H'0,H'6 */
	.byte 0x00,0x06
	/* 3D596: .word	H'0,H'2 */
	.byte 0x00,0x02
	or.b	r1l,r4l
	/* 3D59A: .word	H'0,H'2 */
	.byte 0x00,0x02
	or.b	r3l,r0h
	/* 3D59E: .word	H'0,H'2 */
	.byte 0x00,0x02
	or.b	r4l,r4h
	/* 3D5A2: .word	H'0,H'2 */
	.byte 0x00,0x02
	or.b	r5l,r0l
	/* 3D5A6: .word	H'0,H'2 */
	.byte 0x00,0x02
	or.b	r6l,r4l
	/* 3D5AA: .word	H'0,H'2 */
	.byte 0x00,0x02
	xor.b	r0h,r0h
	/* 3D5AE: .word	H'0,H'2 */
	.byte 0x00,0x02
	xor.b	r1h,r4h
	btst	#0x6,@0xff2047:32
	beq .L03D5E4
	bclr	#0x6,@0xff2047:32
	cmp.b	#0xff,@0xffa255:32
	/* 3D5CC: beq .-136 (0x3d548) */
	.byte 0x58,0x70,0xFF,0x78
	cmp.b	#0x0,@0xffa255:32
	beq .L03D5E6
	cmp.b	#0x1,@0xffa255:32
	beq .L03D612
.L03D5E4:
	rts
.L03D5E6:
	mov.b	@0xffa259:32,r0h
	mov.b	@0xffa25a:32,r0l
	mov.w	r0,@0xffa25e:32
	jsr	@0xfaea:24
	jsr	@0xfb12:24
	bset	#0x5,@0xff2047:32
	/* 3D608: mov.b	#0x1,@0xffa25d:32 */
	.byte 0x01,0x7D,0x48,0x01,0x00,0xFF,0xA2,0x5D
	rts
.L03D612:
	cmp.b	#0x0,@0xffa259:32
	bne .L03D5E4
	bclr	#0x1,@0xff2047:32
	jsr	@0x33f3a:24
	rts

/* ---- task_lcd_contrast @ 0x03D62A ---- */
	.section .t03D62A
	.global _task_lcd_contrast
_task_lcd_contrast:
	btst	#0x4,@0xff2067:32
	bne .L03D63E
	btst	#0x7,@0xff203d:32
	beq .L03D642
.L03D63E:
	jsr	@0x3d6be:24
.L03D642:
	btst	#0x5,@0xff2067:32
	beq .L03D68E
	bclr	#0x5,@0xff2067:32
	cmp.b	#0xff,@0xffa255:32
	/* 3D65C: beq .+48 (0x3d690) */
	.byte 0x58,0x70,0x00,0x30
	cmp.b	#0x1,@0xffa255:32
	bne .L03D68E
	cmp.b	#0x0,@0xffa259:32
	bne .L03D68E
	btst	#0x4,@0xff2067:32
	beq .L03D68A
	bclr	#0x4,@0xff2067:32
	jsr	@0x5230:24
.L03D68A:
	jsr	@0x3d6f2:24
.L03D68E:
	rts
	bclr	#0x4,@0xff2067:32
	mov.b	@0xffa259:32,r0l
	jsr	@0x3d590:24
	jsr	@0x3d6f2:24
	cmp.b	#0x3,@0xffa259:32
	beq .L03D6B8
	bclr	#0x0,@0xff2020:32
.L03D6B8:
	jsr	@0x52b2:24
	rts

/* ---- task_fn_03D6BE @ 0x03D6BE ---- */
	.section .t03D6BE
	.global _task_fn_03D6BE
_task_fn_03D6BE:
	btst	#0x0,@0xff2009:32
	beq .L03D6F0
	btst	#0x6,@0xff203d:32
	bne .L03D6DC
	btst	#0x5,@0xff203d:32
	beq .L03D6F0
.L03D6DC:
	mov.w	@0xffa266:32,r0
	dec.w	#1,r0
	mov.w	r0,@0xffa266:32
	bne .L03D6F0
	jsr	@0x3d6f2:24
.L03D6F0:
	rts

/* ---- task_fn_03EDA4 @ 0x03EDA4 ---- */
	.section .t03EDA4
	.global _task_fn_03EDA4
_task_fn_03EDA4:
	btst #0x2,@0xffa4b8:32
	rts

