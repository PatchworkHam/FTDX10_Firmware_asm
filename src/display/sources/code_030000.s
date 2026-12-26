/*
 * DISPLAY 固件代码区 0x030000-0x03FFFF
 * 每段一个 .tXXXXXX section, 链接时放回原始地址。
 * 分支用绝对符号 _aXXXXXX; 无法由汇编器精确复现的指令用 .word + 注释。
 */
	.syntax unified
	.arm

/* ---- f_0300A0 @ 0x0300A0 (76 B) ---- */
	.section .t0300A0,"ax",%progbits
	.global _f0300A0
_f0300A0:
	ldr	r3, [pc, #516]	@ 0x302ac
	add	r0, r3, r0, lsl #2
	ldrh	r3, [r0]
	sub	ip, r3, #10
	cmp	ip, r1
	bgt _a0300E4
	add	r3, r3, #60	@ 0x3c
	cmp	r3, r1
	bls _a0300E4
	ldrh	r0, [r0, #2]
	sub	r1, r0, #10
	cmp	r1, r2
	bgt _a0300E4
	add	r0, r0, #60	@ 0x3c
	cmp	r0, r2
	movhi	r0, #1
	bhi _a0300E8
	mov	r0, #0
	bx	lr

/* ---- f_0300EC @ 0x0300EC (464 B) ---- */
	.section .t0300EC,"ax",%progbits
	.global _f0300EC
_f0300EC:
	push	{r4, r5, r6, r7, lr}
	mov	r5, r0
	add	r0, pc, #436	@ 0x1b4
	ldr	r6, [pc, #-2796]	@ 0x2f614
	sub	sp, sp, #28
	ldr	r7, [pc, #428]	@ 0x302b4
	ldr	r0, [r0]
	mov	r4, r1
	str	r0, [sp, #24]
	ldrb	r0, [r6, #21]
	cmp	r0, #6
	ldrcc	pc, [pc, r0, lsl #2]
	b _a030168
	andscs	r0, r3, r8, ror #2
	andscs	r0, r3, r8, lsr r1
	andscs	r0, r3, r0, ror r1
	andscs	r0, r3, r8, lsr #3
	andscs	r0, r3, r0, ror #3
	andscs	r0, r3, r8, lsl r2
	mov	r2, r1
	mov	r1, r5
	bl _a0300A0
	cmp	r0, #0
	beq _a030168
	strh	r5, [r7]
	strh	r4, [r7, #2]
	ldrb	r0, [r6, #21]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	strb	r0, [r6, #21]
	bl _a025B78
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, pc}
	mov	r2, r1
	mov	r1, r5
	bl _a0300A0
	cmp	r0, #0
	beq _a030168
	strh	r5, [r7, #4]
	strh	r4, [r7, #6]
	ldrb	r0, [r6, #21]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	strb	r0, [r6, #21]
	bl _a025B78
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, pc}
	mov	r2, r1
	mov	r1, r5
	bl _a0300A0
	cmp	r0, #0
	beq _a030168
	strh	r5, [r7, #8]
	strh	r4, [r7, #10]
	ldrb	r0, [r6, #21]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	strb	r0, [r6, #21]
	bl _a025B78
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, pc}
	mov	r2, r1
	mov	r1, r5
	bl _a0300A0
	cmp	r0, #0
	beq _a030168
	strh	r5, [r7, #12]
	strh	r4, [r7, #14]
	ldrb	r0, [r6, #21]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	strb	r0, [r6, #21]
	bl _a025B78
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, pc}
	mov	r2, r1
	mov	r1, r5
	bl _a0300A0
	cmp	r0, #0
	beq _a030168
	mov	r0, #5
	bl _a032D2C
	ldr	r0, [pc, #-680]	@ 0x2ff94
	ldr	r0, [r0]
	bl _a031DAC
	mov	r1, #480	@ 0x1e0
	mov	r2, #0
	str	r1, [sp]
	mov	r3, #800	@ 0x320
	mov	r1, r2
	bl _a034A8C
	bl _a032F48
	ldr	r1, [pc, #84]	@ 0x302b8
	mov	r2, #20
	strh	r5, [r7, #16]
	add	r0, sp, #4
	strh	r4, [r7, #18]
	bl _a05405C
	add	r1, sp, #4
	mov	r0, #0
	bl _a002C34
	ldr	r1, [pc, #44]	@ 0x302b4
	mov	r0, #1
	bl _a002C34
	mov	r1, #4
	add	r0, sp, #24
	bl _a015308
	mov	r0, #0
	strb	r0, [r6, #21]
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, pc}
	/* 302A8: @ <UNDEFINED> instruction: 0x2016cff8 */
	.word 0x2016CFF8
	andscs	ip, r6, ip, lsr #16
	andeq	r0, r0, r5, ror #1
	addscs	sp, r5, r4, lsr r2
	andscs	ip, r6, r8, asr #16

/* ---- f_0302BC @ 0x0302BC (48 B) ---- */
	.section .t0302BC,"ax",%progbits
	.global _f0302BC
_f0302BC:
	ldr	r1, [pc, #52]	@ 0x302f8
	ldrb	r0, [r1]
	cmp	r0, #0
	beq _a0302E0
	cmp	r0, #1
	cmpne	r0, #255	@ 0xff
	bne _a0302DC
	strb	r0, [r1, #1]
	bx	lr
	mov	r0, #0
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_0302EC @ 0x0302EC (16 B) ---- */
	.section .t0302EC,"ax",%progbits
	.global _f0302EC
_f0302EC:
	ldr	r0, [pc, #-3292]	@ 0x2f618
	ldrb	r0, [r0, #11]
	bx	lr
	addscs	sp, r5, r8, asr #4

/* ---- f_0302FC @ 0x0302FC (4 B) ---- */
	.section .t0302FC,"ax",%progbits
	.global _f0302FC
_f0302FC:
	b _a05C184

/* ---- f_030300 @ 0x030300 (4 B) ---- */
	.section .t030300,"ax",%progbits
	.global _f030300
_f030300:
	b _a05C0A0

/* ---- f_030304 @ 0x030304 (4 B) ---- */
	.section .t030304,"ax",%progbits
	.global _f030304
_f030304:
	b _a05C378

/* ---- f_030308 @ 0x030308 (4 B) ---- */
	.section .t030308,"ax",%progbits
	.global _f030308
_f030308:
	b _a05C4C4

/* ---- f_03030C @ 0x03030C (4 B) ---- */
	.section .t03030C,"ax",%progbits
	.global _f03030C
_f03030C:
	b _a05C294

/* ---- f_030310 @ 0x030310 (4 B) ---- */
	.section .t030310,"ax",%progbits
	.global _f030310
_f030310:
	b _a05C834

/* ---- f_030314 @ 0x030314 (4 B) ---- */
	.section .t030314,"ax",%progbits
	.global _f030314
_f030314:
	b _a05C750

/* ---- f_030318 @ 0x030318 (4 B) ---- */
	.section .t030318,"ax",%progbits
	.global _f030318
_f030318:
	b _a05C3E4

/* ---- f_03031C @ 0x03031C (4 B) ---- */
	.section .t03031C,"ax",%progbits
	.global _f03031C
_f03031C:
	b _a05C210

/* ---- f_030320 @ 0x030320 (32 B) ---- */
	.section .t030320,"ax",%progbits
	.global _f030320
_f030320:
	push	{r4, r5, r6, lr}
	movw	r1, #862	@ 0x35e
	ldr	r5, [pc, #2308]	@ 0x30c34
	add	r0, r5, #0
	ldrb	r4, [r5, #788]	@ 0x314
	/* 30334: blx	0x54150 */
	.word 0xFA008F85
	strb	r4, [r5, #788]	@ 0x314
	pop	{r4, r5, r6, pc}

/* ---- f_030340 @ 0x030340 (1104 B) ---- */
	.section .t030340,"ax",%progbits
	.global _f030340
_f030340:
	push	{r3, lr}
	mov	r3, #0
	cmp	r0, #16
	str	r3, [sp]
	ldrcc	pc, [pc, r0, lsl #2]
	b _a03078C
	mulscs	r3, r8, r3
	/* 3035C: @ <UNDEFINED> instruction: 0x201303d4 */
	.word 0x201303D4
	andscs	r0, r3, r0, lsr r4
	andscs	r0, r3, ip, lsl #9
	/* 30368: @ <UNDEFINED> instruction: 0x201304b8 */
	.word 0x201304B8
	andscs	r0, r3, ip, lsl r5
	andscs	r0, r3, ip, ror #10
	/* 30374: @ <UNDEFINED> instruction: 0x201305bc */
	.word 0x201305BC
	andscs	r0, r3, r8, lsl #12
	andscs	r0, r3, ip, lsr r6
	andscs	r0, r3, r8, ror #12
	andscs	r0, r3, ip, lsl #15
	andscs	r0, r3, ip, lsl #15
	mulscs	r3, ip, r6
	andscs	r0, r3, r4, ror #13
	andscs	r0, r3, r0, asr #14
	cmp	r2, #0
	beq _a0303C4
	ldr	r2, [pc, #2192]	@ 0x30c38
	ldrb	r1, [r1, #101]	@ 0x65
	ldrb	r2, [r2, #101]	@ 0x65
	and	r3, r1, #192	@ 0xc0
	and	r2, r2, #192	@ 0xc0
	cmp	r2, r3
	lsrne	r1, r1, #6
	beq _a03078C
	b _a030564
	ldr	r1, [pc, #2156]	@ 0x30c38
	ldrb	r1, [r1, #101]	@ 0x65
	lsr	r1, r1, #6
	b _a030564
	cmp	r2, #0
	beq _a030414
	ldr	r2, [pc, #2132]	@ 0x30c38
	ldrb	r2, [r2, #101]	@ 0x65
	and	r3, r2, #63	@ 0x3f
	ldrb	r2, [r1, #101]	@ 0x65
	and	ip, r2, #63	@ 0x3f
	cmp	r3, ip
	beq _a03078C
	tst	r2, #48	@ 0x30
	beq _a030770
	mov	r2, #16
	strb	r2, [sp, #2]
	ldrb	r1, [r1, #101]	@ 0x65
	and	r1, r1, #15
	b _a030564
	ldr	r1, [pc, #2076]	@ 0x30c38
	ldrb	r1, [r1, #101]	@ 0x65
	tst	r1, #48	@ 0x30
	beq _a030770
	mov	r2, #16
	strb	r2, [sp, #2]
	b _a03040C
	cmp	r2, #0
	beq _a03046C
	ldr	r2, [pc, #2040]	@ 0x30c38
	ldrb	r3, [r2, #102]	@ 0x66
	ldrb	r2, [r1, #102]	@ 0x66
	cmp	r3, r2
	beq _a03078C
	mov	r3, #16
	and	r2, r3, r2, lsr #3
	strb	r2, [sp, #1]
	ldrb	r1, [r1, #102]	@ 0x66
	and	r1, r1, #3
	add	r1, r1, r2
	strb	r1, [sp, #1]
	b _a030770
	ldr	r1, [pc, #1988]	@ 0x30c38
	mov	r2, #16
	ldrb	r1, [r1, #102]	@ 0x66
	and	r2, r2, r1, lsr #3
	and	r1, r1, #3
	add	r1, r1, r2
	strb	r1, [sp, #1]
	b _a030770
	cmp	r2, #0
	beq _a0304AC
	ldr	r2, [pc, #1948]	@ 0x30c38
	ldrb	r1, [r1, #103]	@ 0x67
	ldrb	r2, [r2, #103]	@ 0x67
	cmp	r2, r1
	beq _a03078C
	b _a030564
	ldr	r1, [pc, #1924]	@ 0x30c38
	ldrb	r1, [r1, #103]	@ 0x67
	b _a030564
	cmp	r2, #0
	beq _a030500
	ldr	r3, [pc, #1904]	@ 0x30c38
	ldrb	r2, [r1, #104]	@ 0x68
	ldrb	ip, [r3, #104]	@ 0x68
	cmp	ip, r2
	bne _a0304E4
	ldrb	r3, [r3, #105]	@ 0x69
	ldrb	ip, [r1, #105]	@ 0x69
	cmp	r3, ip
	beq _a03078C
	lsl	r2, r2, #4
	strb	r2, [sp, #1]
	ldrb	r1, [r1, #105]	@ 0x69
	and	r1, r1, #3
	add	r1, r1, r2
	strb	r1, [sp, #1]
	b _a030770
	ldr	r1, [pc, #1840]	@ 0x30c38
	ldrb	r2, [r1, #104]	@ 0x68
	ldrb	r1, [r1, #105]	@ 0x69
	and	r1, r1, #3
	add	r1, r1, r2, lsl #4
	strb	r1, [sp, #1]
	b _a030770
	cmp	r2, #0
	beq _a03054C
	ldr	r2, [pc, #1804]	@ 0x30c38
	ldrb	r3, [r2, #106]	@ 0x6a
	ldrb	r2, [r1, #106]	@ 0x6a
	cmp	r3, r2
	beq _a03078C
	mov	r3, #16
	and	r2, r3, r2, lsr #2
	strb	r2, [sp, #1]
	ldrb	r1, [r1, #106]	@ 0x6a
	b _a030598
	ldr	r1, [pc, #1764]	@ 0x30c38
	mov	r2, #16
	ldrb	r1, [r1, #106]	@ 0x6a
	and	r2, r2, r1, lsr #2
	ubfx	r1, r1, #4, #1
	add	r1, r1, r2
	strb	r1, [sp, #1]
	b _a030770
	cmp	r2, #0
	beq _a0305A0
	ldr	r2, [pc, #1724]	@ 0x30c38
	ldrb	r3, [r2, #107]	@ 0x6b
	ldrb	r2, [r1, #107]	@ 0x6b
	cmp	r3, r2
	beq _a03078C
	mov	r3, #16
	and	r2, r3, r2, lsr #2
	strb	r2, [sp, #1]
	ldrb	r1, [r1, #107]	@ 0x6b
	ubfx	r1, r1, #4, #1
	b _a0305EC
	ldr	r1, [pc, #1680]	@ 0x30c38
	mov	r2, #16
	ldrb	r1, [r1, #107]	@ 0x6b
	and	r2, r2, r1, lsr #2
	ubfx	r1, r1, #4, #1
	add	r1, r1, r2
	b _a030564
	cmp	r2, #0
	beq _a0305F4
	ldr	r2, [pc, #1644]	@ 0x30c38
	ldrb	r3, [r2, #107]	@ 0x6b
	ldrb	r2, [r1, #107]	@ 0x6b
	cmp	r3, r2
	beq _a03078C
	and	r2, r2, #4
	lsl	r2, r2, #2
	strb	r2, [sp, #1]
	ldrb	r1, [r1, #107]	@ 0x6b
	and	r1, r1, #3
	add	r1, r1, r2
	b _a030564
	ldr	r1, [pc, #1596]	@ 0x30c38
	ldrb	r1, [r1, #107]	@ 0x6b
	and	r2, r1, #4
	lsl	r2, r2, #2
	b _a0305E8
	cmp	r2, #0
	beq _a03062C
	ldr	r2, [pc, #1568]	@ 0x30c38
	ldrb	r1, [r1, #108]	@ 0x6c
	ldrb	r2, [r2, #108]	@ 0x6c
	cmp	r2, r1
	andne	r1, r1, #3
	beq _a03078C
	b _a030564
	ldr	r1, [pc, #1540]	@ 0x30c38
	ldrb	r1, [r1, #108]	@ 0x6c
	and	r1, r1, #3
	b _a030564
	cmp	r2, #0
	beq _a03065C
	ldr	r2, [pc, #1516]	@ 0x30c38
	ldrb	r1, [r1, #109]	@ 0x6d
	ldrb	r2, [r2, #109]	@ 0x6d
	cmp	r2, r1
	beq _a03078C
	b _a030564
	ldr	r1, [pc, #1492]	@ 0x30c38
	ldrb	r1, [r1, #109]	@ 0x6d
	b _a030564
	cmp	r2, #0
	bne _a03078C
	ldr	r1, [pc, #1472]	@ 0x30c38
	ldrb	r1, [r1, #110]	@ 0x6e
	ands	r2, r1, #48	@ 0x30
	strb	r2, [sp, #2]
	beq _a03068C
	and	r2, r1, #15
	strb	r2, [sp, #1]
	and	r1, r1, #15
	ldr	r2, [pc, #1444]	@ 0x30c3c
	strb	r1, [r2, #5]
	b _a030770
	cmp	r2, #0
	beq _a0306D0
	ldr	r2, [pc, #1420]	@ 0x30c38
	ldrb	r1, [r1, #111]	@ 0x6f
	ldrb	r2, [r2, #111]	@ 0x6f
	cmp	r2, r1
	beq _a03078C
	ubfx	r1, r1, #5, #2
	strb	r1, [sp, #2]
	and	r1, r1, #255	@ 0xff
	add	r1, r1, #16
	strb	r1, [sp, #2]
	b _a030770
	ldr	r1, [pc, #1376]	@ 0x30c38
	ldrb	r1, [r1, #111]	@ 0x6f
	ubfx	r1, r1, #5, #2
	strb	r1, [sp, #2]
	b _a0306C0
	cmp	r2, #0
	beq _a030724
	ldr	r2, [pc, #1348]	@ 0x30c38
	ldrb	r3, [r2, #111]	@ 0x6f
	ldrb	r2, [r1, #111]	@ 0x6f
	cmp	r3, r2
	beq _a03078C
	ubfx	r2, r2, #3, #2
	strb	r2, [sp, #2]
	ldrb	r1, [r1, #111]	@ 0x6f
	and	r1, r1, #7
	strb	r1, [sp, #1]
	ldrb	r1, [sp, #2]
	add	r1, r1, #16
	strb	r1, [sp, #2]
	b _a030770
	ldr	r1, [pc, #1292]	@ 0x30c38
	ldrb	r1, [r1, #111]	@ 0x6f
	ubfx	r2, r1, #3, #2
	strb	r2, [sp, #2]
	and	r1, r1, #7
	strb	r1, [sp, #1]
	b _a030714
	ldr	r0, [pc, #1264]	@ 0x30c38
	cmp	r2, #0
	ldrb	r0, [r0, #34]	@ 0x22
	strbeq	r0, [sp, #1]
	beq _a030764
	ldrb	r1, [r1, #34]	@ 0x22
	cmp	r0, r1
	strbne	r0, [sp, #1]
	beq _a03078C
	mov	r0, #16
	strb	r0, [sp, #2]
	mov	r0, #49	@ 0x31
	add	r0, r0, #17
	mov	r1, #3
	strb	r0, [sp]
	mov	r0, sp
	bl _a01513C
	mov	r0, #1
	bl _a04F7C0
	pop	{r3, pc}

/* ---- f_030790 @ 0x030790 (68 B) ---- */
	.section .t030790,"ax",%progbits
	.global _f030790
_f030790:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	mov	r4, #0
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a030340
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #16
	bcs _a0307D0
	cmp	r4, #11
	cmpne	r4, #12
	beq _a0307B0
	b _a0307A0
	pop	{r4, r5, r6, pc}

/* ---- f_0307D4 @ 0x0307D4 (36 B) ---- */
	.section .t0307D4,"ax",%progbits
	.global _f0307D4
_f0307D4:
	ldr	r1, [pc, #1112]	@ 0x30c34
	ldr	r3, [pc, #1120]	@ 0x30c40
	ldrb	r2, [r1, #854]	@ 0x356
	strb	r0, [r2, r3]
	ldrb	r0, [r1, #854]	@ 0x356
	add	r0, r0, #1
	and	r0, r0, #63	@ 0x3f
	strb	r0, [r1, #854]	@ 0x356
	bx	lr

/* ---- f_0307F8 @ 0x0307F8 (512 B) ---- */
	.section .t0307F8,"ax",%progbits
	.global _f0307F8
_f0307F8:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	subs	r9, r1, #0
	mov	r7, r0
	mov	r0, #40	@ 0x28
	mov	r6, #0
	ble _a0309F4
	ldr	r8, [pc, #1052]	@ 0x30c34
	sub	sl, r0, #1
	movw	r0, #706	@ 0x2c2
	add	r0, r0, r8
	add	fp, r8, #50	@ 0x32
	str	r0, [sp]
	mov	r2, #0
	ldrb	r4, [r7], #1
	cmp	r4, #16
	beq _a0308D4
	bgt _a030858
	cmp	r4, #0
	beq _a0308DC
	cmp	r4, #6
	beq _a0308D4
	cmp	r4, #10
	beq _a030940
	b _a030868
	cmp	r4, #28
	beq _a0308DC
	cmp	r4, #29
	beq _a0308D4
	ldr	r0, [pc, #972]	@ 0x30c3c
	ldrb	r0, [r0, #5]
	cmp	r0, #1
	moveq	r3, #8
	beq _a0308E8
	cmp	r0, #4
	ldrne	r3, [pc, #956]	@ 0x30c44
	moveq	r3, #3
	movne	r0, #0
	beq _a0308E8
	add	r1, r3, r0
	ldrb	ip, [r1, #235]	@ 0xeb
	cmp	ip, r4
	beq _a030940
	ldrb	ip, [r1, #282]	@ 0x11a
	cmp	ip, r4
	beq _a030940
	ldrb	r1, [r1, #329]	@ 0x149
	cmp	r1, r4
	beq _a030940
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r0, #47	@ 0x2f
	bcc _a030890
	cmp	r2, #0
	moveq	r4, #32
	b _a030940
	mov	r0, r4
	bl _a0307D4
	cmp	r4, #32
	bne _a0309E4
	b _a030940
	ldr	ip, [pc, #852]	@ 0x30c44
	mov	r0, #0
	cmp	r3, #3
	add	r1, ip, r0
	beq _a030928
	ldrb	r5, [r1, #376]	@ 0x178
	cmp	r5, r4
	beq _a030940
	ldrb	r1, [r1, #423]	@ 0x1a7
	cmp	r1, r4
	beq _a030940
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r0, #47	@ 0x2f
	bcc _a0308F0
	b _a0308C8
	ldrb	r5, [r1, #141]	@ 0x8d
	cmp	r5, r4
	beq _a030940
	ldrb	r1, [r1, #188]	@ 0xbc
	cmp	r1, r4
	bne _a030914
	cmp	r4, #10
	ldrb	r0, [r8, #4]
	strb	r4, [r0, fp]
	beq _a030960
	ldrb	r0, [r8, #4]
	cmp	r0, sl
	addlt	r0, r0, #1
	blt _a0309E0
	mov	r4, #0
	mov	r1, #41	@ 0x29
	add	r0, r4, r4, lsl #3
	add	r0, r0, r4, lsl #5
	add	r5, r0, r8
	add	r0, r5, #91	@ 0x5b
	/* 30978: blx	0x54150 */
	.word 0xFA008DF4
	add	r1, r5, #132	@ 0x84
	add	r0, r5, #91	@ 0x5b
	mov	r2, #41	@ 0x29
	bl _a05405C
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #15
	bcc _a030964
	ldr	r0, [sp]
	mov	r1, #41	@ 0x29
	/* 309A4: blx	0x54150 */
	.word 0xFA008DE9
	ldrb	r0, [r8, #4]
	add	r1, r8, #50	@ 0x32
	add	r2, r0, #1
	ldr	r0, [sp]
	bl _a05405C
	mov	r1, #41	@ 0x29
	add	r0, r8, #50	@ 0x32
	/* 309C4: blx	0x54150 */
	.word 0xFA008DE1
	ldrb	r0, [r8, #3]
	cmp	r0, #16
	bcs _a0309DC
	add	r0, r0, #1
	strb	r0, [r8, #3]
	mov	r0, #0
	strb	r0, [r8, #4]
	add	r0, r6, #1
	and	r6, r0, #255	@ 0xff
	cmp	r6, r9
	blt _a030828
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0309F8 @ 0x0309F8 (592 B) ---- */
	.section .t0309F8,"ax",%progbits
	.global _f0309F8
_f0309F8:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	ldrb	r0, [r0, #1]
	sub	sp, sp, #44	@ 0x2c
	ldr	r9, [pc, #556]	@ 0x30c3c
	mov	r4, #0
	ldr	r7, [pc, #540]	@ 0x30c34
	and	r8, r0, #63	@ 0x3f
	lsrs	r0, r0, #7
	strb	r0, [r9, #1]
	moveq	r5, #50	@ 0x32
	beq _a030B60
	strb	r4, [r9, #3]
	ldrb	r0, [r7, #788]	@ 0x314
	cmp	r0, #101	@ 0x65
	beq _a030A94
	bgt _a030AB0
	cmp	r0, #10
	mov	r1, #10
	beq _a030A94
	bgt _a030A78
	cmp	r0, #7
	mov	r2, #14
	ldrcc	pc, [pc, r0, lsl #2]
	b _a030B54
	mulscs	r3, r4, sl
	andscs	r0, r3, r4, lsr #22
	/* 30A64: @ <UNDEFINED> instruction: 0x20130af4 */
	.word 0x20130AF4
	/* 30A68: @ <UNDEFINED> instruction: 0x20130af4 */
	.word 0x20130AF4
	mulscs	r3, r4, sl
	andscs	r0, r3, r0, lsr fp
	andscs	r0, r3, r0, lsr fp
	cmp	r0, #14
	beq _a030A94
	bgt _a030A9C
	cmp	r0, #11
	cmpne	r0, #12
	cmpne	r0, #13
	bne _a030B54
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	cmp	r0, #15
	beq _a030A94
	cmp	r0, #100	@ 0x64
	beq _a030B30
	b _a030B54
	sub	r0, r0, #102	@ 0x66
	cmp	r0, #13
	ldrcc	pc, [pc, r0, lsl #2]
	b _a030B54
	andscs	r0, r3, ip, lsr fp
	andscs	r0, r3, r4, asr #22
	andscs	r0, r3, r4, asr #22
	andscs	r0, r3, r4, asr #22
	andscs	r0, r3, ip, asr #22
	mulscs	r3, r4, sl
	mulscs	r3, r4, sl
	mulscs	r3, r4, sl
	mulscs	r3, r4, sl
	mulscs	r3, r4, sl
	mulscs	r3, r4, sl
	mulscs	r3, r4, sl
	mulscs	r3, r4, sl
	ldrb	r0, [r9, #5]
	cmp	r0, #1
	cmpne	r0, #2
	cmpne	r0, #3
	bne _a030B24
	ldrb	r0, [r9, #4]
	cmp	r0, #0
	movne	r0, #12
	beq _a030B24
	strb	r0, [r7, #788]	@ 0x314
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	strb	r2, [r7, #788]	@ 0x314
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	strb	r1, [r7, #788]	@ 0x314
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mov	r0, #111	@ 0x6f
	b _a030B18
	mov	r0, #109	@ 0x6d
	b _a030B18
	mov	r0, #107	@ 0x6b
	b _a030B18
	strb	r4, [r7, #788]	@ 0x314
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	add	r0, r6, r5
	ldrb	r1, [r0, #3]
	cmp	r1, #32
	cmpne	r1, #254	@ 0xfe
	bne _a030B80
	sub	r0, r5, #1
	ands	r5, r0, #255	@ 0xff
	bne _a030B60
	str	r4, [sp]
	str	r4, [sp, #4]
	mov	r1, #41	@ 0x29
	str	r4, [sp, #8]
	add	r0, r7, #9
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	str	r4, [sp, #40]	@ 0x28
	/* 30BB4: blx	0x54150 */
	.word 0xFA008D65
	mov	r2, r5
	add	r1, r6, #4
	mov	r0, sp
	bl _a05405C
	mov	r2, r5
	add	r1, r6, #4
	add	r0, r7, #9
	bl _a05405C
	strb	r5, [r7, #5]
	ldrb	r0, [r9, #5]
	cmp	r0, #1
	cmpne	r0, #2
	cmpne	r0, #3
	beq _a030C14
	cmp	r0, #4
	bne _a030A94
	mov	r0, #15
	cmp	r8, #50	@ 0x32
	strb	r0, [r7, #788]	@ 0x314
	movhi	r8, #50	@ 0x32
	strb	r8, [r7, #789]	@ 0x315
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	ldrb	r0, [r7, #788]	@ 0x314
	cmp	r0, #5
	moveq	r0, #6
	strbeq	r0, [r7, #788]	@ 0x314
	strbne	r4, [r7, #788]	@ 0x314
	strb	r4, [r7, #789]	@ 0x315
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	addscs	lr, r5, r0, asr #18
	addscs	ip, r5, r2, ror #22
	addcs	r4, r3, r0, asr fp
	addscs	lr, r5, r6, asr ip
	addcs	r2, r0, r7, lsr r3

/* ---- f_030C48 @ 0x030C48 (28 B) ---- */
	.section .t030C48,"ax",%progbits
	.global _f030C48
_f030C48:
	ldr	r0, [pc, #-28]	@ 0x30c34
	mov	r1, #0
	strb	r1, [r0, #855]	@ 0x357
	strb	r1, [r0, #854]	@ 0x356
	mov	r1, #64	@ 0x40
	ldr	r0, [pc, #-36]	@ 0x30c40
	b _a054148

/* ---- f_030C64 @ 0x030C64 (120 B) ---- */
	.section .t030C64,"ax",%progbits
	.global _f030C64
_f030C64:
	ldr	ip, [pc, #-56]	@ 0x30c34
	ldrb	r1, [ip, #855]	@ 0x357
	ldrb	r2, [ip, #854]	@ 0x356
	cmp	r1, r2
	moveq	r0, #0
	bxeq	lr
	push	{r4}		@ (str r4, [sp, #-4]!)
	mov	r4, #0
	ldr	r2, [pc, #-76]	@ 0x30c40
	ldrb	r3, [r1, r2]
	cmp	r3, r0
	beq _a030CBC
	cmp	r3, #0
	beq _a030CB0
	strb	r4, [r1, r2]
	ldrb	r0, [ip, #855]	@ 0x357
	add	r0, r0, #1
	and	r0, r0, #63	@ 0x3f
	strb	r0, [ip, #855]	@ 0x357
	mov	r0, #0
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	strb	r4, [r1, r2]
	ldrb	r0, [ip, #855]	@ 0x357
	add	r0, r0, #1
	and	r0, r0, #63	@ 0x3f
	strb	r0, [ip, #855]	@ 0x357
	mov	r0, #1
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_030CDC @ 0x030CDC (1300 B) ---- */
	.section .t030CDC,"ax",%progbits
	.global _f030CDC
_f030CDC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, #0
	sub	sp, sp, #8
	add	r0, pc, #748	@ 0x2ec
	ldr	r9, [pc, #-188]	@ 0x30c38
	str	r6, [sp]
	ldr	r0, [r0]
	ldr	r5, [pc, #-196]	@ 0x30c3c
	str	r0, [sp, #4]
	ldrb	r0, [r9, #110]	@ 0x6e
	and	r0, r0, #15
	strb	r0, [r5, #5]
	add	r0, r5, #0
	ldrb	r1, [r9, #7]
	ldrb	r0, [r0, #1]
	tst	r1, #128	@ 0x80
	beq _a030D2C
	cmp	r0, #0
	moveq	r2, #1
	beq _a030D30
	mov	r2, #0
	tst	r1, #128	@ 0x80
	strb	r2, [r5, #2]
	cmpne	r0, #0
	and	r8, r1, #64	@ 0x40
	beq _a030D78
	ldrb	r0, [r5, #3]
	cmp	r0, #20
	bhi _a030D78
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	strb	r0, [r5, #3]
	cmp	r0, #20
	bls _a030D78
	mov	r1, #2
	add	r0, sp, #4
	bl _a015308
	mov	r0, #99	@ 0x63
	strb	r0, [r5, #3]
	mov	r7, #1
	ldr	r4, [pc, #-336]	@ 0x30c34
	mov	sl, #3
	mov	r2, #27
	mov	r1, #16
	ldrb	r0, [r4, #788]	@ 0x314
	cmp	r0, #101	@ 0x65
	beq _a031024
	bgt _a030E1C
	cmp	r0, #10
	strbeq	r1, [sp]
	strbeq	r6, [sp, #1]
	strbeq	r6, [sp, #2]
	beq _a030EAC
	bgt _a030DE0
	cmp	r0, #7
	mov	r3, #100	@ 0x64
	ldrcc	pc, [pc, r0, lsl #2]
	b _a0311E8
	andscs	r0, r3, r0, ror #28
	andscs	r0, r3, r4, ror lr
	andscs	r0, r3, r0, ror #29
	/* 30DD0: @ <UNDEFINED> instruction: 0x20130ef4 */
	.word 0x20130EF4
	andscs	r0, r3, r4, lsl pc
	andscs	r0, r3, r8, lsr #30
	andscs	r0, r3, r4, asr pc
	cmp	r0, #14
	beq _a030F98
	bgt _a030E08
	cmp	r0, #11
	beq _a030F60
	cmp	r0, #12
	beq _a030F78
	cmp	r0, #13
	beq _a030FE0
	b _a0311E8
	cmp	r0, #15
	beq _a030E6C
	cmp	r0, #100	@ 0x64
	beq _a030FF8
	b _a0311E8
	sub	r0, r0, #102	@ 0x66
	cmp	r0, #13
	ldrcc	pc, [pc, r0, lsl #2]
	b _a0311E8
	andscs	r1, r3, r0, asr #32
	andscs	r1, r3, ip, asr r0
	andscs	r1, r3, ip, ror r0
	/* 30E38: mulscs	r3, r0, r0 */
	.word 0x20131090
	ldrsbcs	r1, [r3], -r0
	andscs	r1, r3, r0, lsl r1
	andscs	r1, r3, ip, lsr #2
	andscs	r1, r3, ip, asr #2
	andscs	r1, r3, ip, ror #2
	andscs	r1, r3, r0, lsl #3
	/* 30E54: @ <UNDEFINED> instruction: 0x201311b0 */
	.word 0x201311B0
	andscs	r1, r3, r4, asr #3
	/* 30E5C: @ <UNDEFINED> instruction: 0x201311dc */
	.word 0x201311DC
	ldrb	r0, [r5, #2]
	cmp	r0, #0
	strbne	r7, [r4, #788]	@ 0x314
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r0, [r5, #5]
	cmp	r0, #1
	cmpne	r0, #2
	cmpne	r0, #3
	bne _a030ED4
	cmp	r8, #0
	beq _a030ED4
	strb	r2, [sp]
	ldrb	r0, [r9, #110]	@ 0x6e
	ands	r1, r0, #48	@ 0x30
	strb	r1, [sp, #2]
	beq _a030EAC
	and	r0, r0, #15
	strb	r0, [sp, #1]
	mov	r1, #3
	mov	r0, sp
	bl _a01513C
	bl _a030C48
	ldrb	r0, [r4, #788]	@ 0x314
	add	r0, r0, #1
	strb	r0, [r4, #788]	@ 0x314
	strb	r7, [r5, #4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	strb	sl, [r4, #788]	@ 0x314
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #6
	bl _a030C64
	cmp	r0, #0
	beq _a030E6C
	b _a031034
	strb	r1, [sp]
	mov	r1, #3
	strb	r7, [sp, #1]
	mov	r0, sp
	strb	r6, [sp, #2]
	bl _a01513C
	bl _a030C48
	b _a031034
	mov	r0, #6
	bl _a030C64
	cmp	r0, #0
	beq _a030E6C
	b _a031034
	ldrb	r0, [r5, #2]
	cmp	r0, #0
	beq _a030F40
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq _a030F48
	mov	r0, #10
	b _a031104
	ldrb	r0, [r5]
	cmp	r0, #1
	bne _a030E6C
	strb	r3, [r4, #788]	@ 0x314
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #16
	bl _a030C64
	cmp	r0, #0
	bne _a031034
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r0, [r5, #5]
	cmp	r0, #1
	cmpne	r0, #2
	cmpne	r0, #3
	bne _a030F98
	ldrb	r0, [r5, #4]
	cmp	r0, #1
	beq _a030FA8
	strb	r6, [r4, #788]	@ 0x314
	bl _a030C48
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r0, [r9, #110]	@ 0x6e
	ands	r1, r0, #48	@ 0x30
	strb	r1, [sp, #2]
	beq _a030FC0
	and	r0, r0, #15
	strb	r0, [sp, #1]
	mov	r1, #3
	strb	r2, [sp]
	mov	r0, sp
	bl _a01513C
	strb	r6, [r5, #4]
	bl _a030C48
	b _a031034
	strheq	r0, [r0], -r3
	mov	r0, #6
	bl _a030C64
	cmp	r0, #0
	bne _a031034
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	strb	r2, [sp]
	ldrb	r0, [r9, #110]	@ 0x6e
	ands	r1, r0, #48	@ 0x30
	strb	r1, [sp, #2]
	beq _a031014
	and	r0, r0, #15
	strb	r0, [sp, #1]
	mov	r1, #3
	mov	r0, sp
	bl _a01513C
	b _a031034
	mov	r0, #6
	bl _a030C64
	cmp	r0, #0
	beq _a030E6C
	ldrb	r0, [r4, #788]	@ 0x314
	add	r0, r0, #1
	b _a031104
	strb	r1, [sp]
	mov	r1, #3
	strb	r7, [sp, #1]
	mov	r0, sp
	strb	r6, [sp, #2]
	bl _a01513C
	b _a030FD4
	mov	r0, #6
	bl _a030C64
	cmp	r0, #0
	beq _a030E6C
	strh	sl, [r5, #6]
	ldrb	r0, [r4, #788]	@ 0x314
	add	r0, r0, #1
	b _a031104
	ldrh	r0, [r5, #6]
	cmp	r0, #0
	bne _a03113C
	mov	r0, #105	@ 0x69
	b _a031104
	mov	r0, #29
	ldr	r1, [pc, #2184]	@ 0x31924
	strb	r0, [sp]
	ldrb	r0, [r4, #789]	@ 0x315
	ldrb	r1, [r0, r1]
	add	r0, r0, #1
	strb	r1, [sp, #1]
	mov	r1, #3
	strb	r0, [r4, #789]	@ 0x315
	mov	r0, sp
	strb	r6, [sp, #2]
	bl _a01513C
	bl _a030C48
	ldrb	r0, [r4, #788]	@ 0x314
	add	r0, r0, #1
	b _a031104
	mov	r0, #29
	bl _a030C64
	cmp	r0, #0
	beq _a030E6C
	ldrb	r0, [r4, #789]	@ 0x315
	ldrb	r1, [r4, #5]
	cmp	r0, r1
	bcc _a031088
	ldrb	r0, [r4, #788]	@ 0x314
	add	r0, r0, #1
	strb	r0, [r4, #788]	@ 0x314
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	strb	r0, [r4, #788]	@ 0x314
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r0, [r5, #5]
	cmp	r0, #1
	movne	r0, #33	@ 0x21
	strheq	r7, [r5, #6]
	strhne	r0, [r5, #6]
	mov	r0, #108	@ 0x6c
	b _a031104
	ldrh	r0, [r5, #6]
	cmp	r0, #0
	moveq	r0, #109	@ 0x6d
	beq _a031104
	sub	r0, r0, #1
	strh	r0, [r5, #6]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	strb	r1, [sp]
	mov	r1, #3
	strb	r6, [sp, #1]
	mov	r0, sp
	strb	r6, [sp, #2]
	bl _a01513C
	bl _a030C48
	b _a031034
	mov	r0, #16
	bl _a030C64
	cmp	r0, #0
	beq _a030E6C
	b _a031034
	strb	r2, [sp]
	mov	r1, #3
	strb	r6, [sp, #1]
	mov	r0, sp
	strb	r6, [sp, #2]
	bl _a01513C
	ldrb	r0, [r4, #788]	@ 0x314
	add	r0, r0, #1
	strb	r0, [r4, #788]	@ 0x314
	bl _a030C48
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #6
	bl _a030C64
	cmp	r0, #0
	beq _a030E6C
	b _a031034
	mov	r1, #2
	add	r0, sp, #4
	bl _a015308
	ldrb	r0, [r4, #788]	@ 0x314
	add	r0, r0, #1
	b _a031104
	strb	r6, [r5]
	mov	r0, #5
	b _a031104
	strb	r6, [r4, #788]	@ 0x314
	b _a0311A4

/* ---- f_0311F0 @ 0x0311F0 (1076 B) ---- */
	.section .t0311F0,"ax",%progbits
	.global _f0311F0
_f0311F0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	ldr	r0, [pc, #1836]	@ 0x31928
	sub	sp, sp, #84	@ 0x54
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #80]	@ 0x50
	mov	r9, #0
	ldr	r0, [pc, #1816]	@ 0x3192c
	ldrh	r1, [r0, #2]
	str	r1, [sp]
	ldrh	r3, [r0]
	sub	r0, r0, #8
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #80]	@ 0x50
	bl _a034A8C
	ldr	r0, [pc, #1784]	@ 0x31930
	ldrh	r1, [r0, #2]
	str	r1, [sp]
	ldrh	r3, [r0]
	sub	r0, r0, #4
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #80]	@ 0x50
	bl _a034A8C
	mov	r8, #0
	ldr	r7, [pc, #-1580]	@ 0x30c34
	str	r8, [sp, #16]
	add	r0, sp, #16
	str	r8, [sp, #20]
	str	r8, [sp, #24]
	add	r1, r7, #50	@ 0x32
	str	r8, [sp, #28]
	str	r8, [sp, #32]
	str	r8, [sp, #36]	@ 0x24
	str	r8, [sp, #40]	@ 0x28
	str	r8, [sp, #44]	@ 0x2c
	str	r8, [sp, #48]	@ 0x30
	str	r8, [sp, #52]	@ 0x34
	str	r8, [sp, #56]	@ 0x38
	str	r8, [sp, #60]	@ 0x3c
	str	r8, [sp, #64]	@ 0x40
	str	r8, [sp, #68]	@ 0x44
	str	r8, [sp, #72]	@ 0x48
	str	r8, [sp, #76]	@ 0x4c
	ldrb	r2, [r7, #4]
	bl _a05405C
	ldr	r6, [pc, #1668]	@ 0x31938
	ldr	r1, [pc, #1660]	@ 0x31934
	sub	fp, r6, #28
	ldrh	r0, [r6]
	strd	r0, [sp]
	ldrh	r1, [r6, #2]
	ldrb	r2, [r7, #6]
	ldrh	r0, [fp, #2]
	ldrh	r3, [fp]
	mla	r0, r1, r2, r0
	add	r1, sp, #16
	uxth	r2, r0
	ldr	r0, [sp, #80]	@ 0x50
	bl _a0352A4
	ldrb	r1, [r7, #789]	@ 0x315
	ldrb	r0, [r7, #5]
	ldrb	r2, [r7, #7]
	cmp	r1, r0
	movhi	r1, r0
	cmp	r2, r0
	bcs _a03133C
	sub	r3, r0, r1
	cmp	r3, r2
	movge	r9, r1
	bge _a031318
	sub	r1, r0, r2
	and	r9, r1, #255	@ 0xff
	sub	r0, r0, r3
	and	r0, r0, #255	@ 0xff
	cmp	r0, r9
	subhi	r0, r0, r9
	movls	r4, #0
	andhi	r4, r0, #255	@ 0xff
	sub	r0, r2, r4
	and	sl, r0, #255	@ 0xff
	b _a03134C
	sub	r1, r0, r1
	and	sl, r1, #255	@ 0xff
	sub	r0, r0, sl
	and	r4, r0, #255	@ 0xff
	str	r8, [sp, #16]
	add	r0, r7, r9
	str	r8, [sp, #20]
	str	r8, [sp, #24]
	add	r1, r0, #9
	str	r8, [sp, #28]
	mov	r2, r4
	str	r8, [sp, #32]
	add	r0, sp, #16
	str	r8, [sp, #36]	@ 0x24
	str	r8, [sp, #40]	@ 0x28
	str	r8, [sp, #44]	@ 0x2c
	str	r8, [sp, #48]	@ 0x30
	str	r8, [sp, #52]	@ 0x34
	str	r8, [sp, #56]	@ 0x38
	str	r8, [sp, #60]	@ 0x3c
	str	r8, [sp, #64]	@ 0x40
	str	r8, [sp, #68]	@ 0x44
	str	r8, [sp, #72]	@ 0x48
	str	r8, [sp, #76]	@ 0x4c
	bl _a05405C
	ldrh	r0, [r6]
	ldr	r1, [pc, #1424]	@ 0x3193c
	ldr	r5, [pc, #1424]	@ 0x31940
	strd	r0, [sp]
	add	r1, sp, #16
	ldrh	r3, [r5]
	ldrh	r2, [r5, #2]
	ldr	r0, [sp, #80]	@ 0x50
	bl _a0352A4
	add	r0, r9, r4
	str	r8, [sp, #16]
	add	r0, r0, r7
	str	r8, [sp, #20]
	str	r8, [sp, #24]
	add	r1, r0, #9
	str	r8, [sp, #28]
	mov	r2, sl
	str	r8, [sp, #32]
	add	r0, sp, #16
	str	r8, [sp, #36]	@ 0x24
	str	r8, [sp, #40]	@ 0x28
	str	r8, [sp, #44]	@ 0x2c
	str	r8, [sp, #48]	@ 0x30
	str	r8, [sp, #52]	@ 0x34
	str	r8, [sp, #56]	@ 0x38
	str	r8, [sp, #60]	@ 0x3c
	str	r8, [sp, #64]	@ 0x40
	str	r8, [sp, #68]	@ 0x44
	str	r8, [sp, #72]	@ 0x48
	str	r8, [sp, #76]	@ 0x4c
	bl _a05405C
	ldrh	r0, [r6]
	ldr	sl, [pc, #1292]	@ 0x31934
	str	r0, [sp]
	str	sl, [sp, #4]
	ldrh	r1, [r5]
	ldrh	r2, [r5, #2]
	mla	r0, r0, r4, r1
	add	r1, sp, #16
	uxth	r3, r0
	ldr	r0, [sp, #80]	@ 0x50
	bl _a0352A4
	ldrb	r0, [r7, #6]
	rsb	r1, r0, #16
	uxth	r4, r1
	ldrb	r1, [r7, #8]
	cmp	r1, r4
	bhi _a031468
	sub	r1, r4, r1
	uxth	r4, r1
	mov	r5, #0
	cmp	r4, #0
	moveq	r9, #1
	movne	r9, #0
	cmp	r0, #0
	bls _a031530
	add	r0, r4, r4, lsl #3
	str	r8, [sp, #16]
	add	r0, r0, r4, lsl #5
	str	r8, [sp, #20]
	add	r6, r0, r7
	str	r8, [sp, #24]
	add	r0, r6, #91	@ 0x5b
	str	r8, [sp, #28]
	str	r8, [sp, #32]
	str	r8, [sp, #36]	@ 0x24
	str	r8, [sp, #40]	@ 0x28
	str	r8, [sp, #44]	@ 0x2c
	str	r8, [sp, #48]	@ 0x30
	str	r8, [sp, #52]	@ 0x34
	str	r8, [sp, #56]	@ 0x38
	str	r8, [sp, #60]	@ 0x3c
	str	r8, [sp, #64]	@ 0x40
	str	r8, [sp, #68]	@ 0x44
	str	r8, [sp, #72]	@ 0x48
	str	r8, [sp, #76]	@ 0x4c
	/* 314D0: blx	0x53ffe */
	.word 0xFB008AC9
	mov	r2, r0
	add	r1, r6, #91	@ 0x5b
	add	r0, sp, #16
	bl _a05405C
	ldr	r0, [pc, #1100]	@ 0x31938
	ldrh	r1, [r0]
	str	sl, [sp, #4]
	str	r1, [sp]
	ldrh	r0, [r0, #2]
	ldrh	r1, [fp, #2]
	ldrh	r3, [fp]
	mla	r0, r0, r5, r1
	add	r1, sp, #16
	uxth	r2, r0
	ldr	r0, [sp, #80]	@ 0x50
	bl _a0352A4
	add	r0, r5, #1
	uxth	r5, r0
	add	r0, r4, #1
	uxth	r4, r0
	ldrb	r0, [r7, #6]
	cmp	r0, r5
	bhi _a031480
	cmp	r9, #0
	bne _a031564
	ldrb	r0, [r7, #3]
	ldrb	r1, [r7, #6]
	cmp	r0, r1
	bls _a031564
	sub	r0, r0, r1
	ldrb	r1, [r7, #8]
	cmp	r0, r1
	ble _a031564
	mov	r0, #1
	strb	r0, [r7, #857]	@ 0x359
	b _a031568
	strb	r8, [r7, #857]	@ 0x359
	ldr	r4, [pc, #980]	@ 0x31944
	ldr	r3, [pc, #980]	@ 0x31948
	sub	r5, r4, #24
	ldrh	r0, [r4]
	ldrh	r1, [r5]
	add	r0, r0, r1
	ldrh	r1, [r5, #2]
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #80]	@ 0x50
	bl _a034DA0
	ldrh	r0, [r4, #4]
	ldrh	r1, [r5]
	ldr	r3, [pc, #928]	@ 0x3194c
	add	r0, r0, r1
	ldrh	r1, [r5, #2]
	uxth	r2, r0
	ldrh	r0, [r4, #6]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #80]	@ 0x50
	bl _a034DA0
	ldrb	r0, [r7, #3]
	ldrb	r1, [r7, #6]
	cmp	r0, r1
	bhi _a0315E8
	mov	r2, #0
	mov	r1, r2
	mov	r0, r2
	b _a0315F4
	ldrb	r3, [r7, #8]
	sub	r2, r0, r1
	sub	r2, r2, r3
	ldr	r3, [pc, #852]	@ 0x31950
	ldrh	ip, [r3, #2]
	strd	r0, [sp, #8]
	str	r2, [sp, #4]
	str	ip, [sp]
	ldrh	r3, [r3]
	ldrh	r2, [r4, #8]
	ldrh	r1, [r4, #10]
	ldr	r0, [sp, #80]	@ 0x50
	bl _a035A54
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_031624 @ 0x031624 (832 B) ---- */
	.section .t031624,"ax",%progbits
	.global _f031624
_f031624:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	sub	sp, sp, #20
	mov	sl, r2
	mov	fp, r1
	mov	r0, #0
	ldr	r4, [sp, #60]	@ 0x3c
	ldr	r6, [sp, #56]	@ 0x38
	bl _a031DAC
	mov	r9, r0
	ldrb	r0, [r4]
	cmp	r0, #123	@ 0x7b
	cmpne	r6, #0
	beq _a031660
	bl _a030320
	ldr	r4, [pc, #748]	@ 0x31954
	mov	r2, #5
	ldr	r0, [pc, #-2620]	@ 0x30c34
	mov	r6, #3
	mov	r1, fp
	movw	r3, #798	@ 0x31e
	sub	r7, r4, #36	@ 0x24
	strh	fp, [r4, #2]
	add	r8, r7, #12
	strh	sl, [r4]
	strb	r2, [r0, #6]
	mov	r2, #40	@ 0x28
	strb	r2, [r0, #7]
	strb	r5, [r0]
	add	r0, r7, #40	@ 0x28
	ldrh	r2, [r7]
	movw	r5, #12678	@ 0x3186
	strh	r2, [r0]
	ldrh	r2, [r7, #2]
	strh	r2, [r0, #2]
	add	r0, r8, #32
	ldrh	r2, [r8]
	strh	r2, [r0]
	ldrh	r2, [r8, #2]
	strh	r2, [r0, #2]
	mov	r2, sl
	mov	r0, r9
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a034F74
	str	r5, [sp, #4]
	mov	r3, #232	@ 0xe8
	str	r6, [sp]
	mov	r0, r9
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	bl _a034FA8
	sub	r0, r8, #24
	str	r5, [sp, #4]
	str	r6, [sp]
	movw	r3, #798	@ 0x31e
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	mov	r0, r9
	bl _a034F74
	sub	sl, r8, #20
	str	r5, [sp, #4]
	str	r6, [sp]
	mov	r3, #232	@ 0xe8
	ldrh	r2, [sl]
	mov	r0, r9
	ldrh	r1, [sl, #2]
	bl _a034FA8
	str	r5, [sp, #4]
	movw	r3, #798	@ 0x31e
	str	r6, [sp]
	ldrh	r0, [r7]
	sub	r0, r0, #3
	uxth	r2, r0
	ldrh	r0, [r7, #2]
	sub	r0, r0, #3
	uxth	r1, r0
	mov	r0, r9
	bl _a034F74
	str	r5, [sp, #4]
	add	r0, sl, #16
	str	r6, [sp]
	add	r1, sl, #24
	ldrh	r0, [r0, #2]
	ldrh	r1, [r1, #2]
	add	r0, r0, r1
	add	r0, r0, #3
	uxth	r3, r0
	add	r0, sl, #4
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	mov	r0, r9
	bl _a034FA8
	str	r5, [sp, #4]
	movw	r3, #694	@ 0x2b6
	str	r6, [sp]
	ldrh	r0, [r8]
	sub	r0, r0, #3
	uxth	r2, r0
	ldrh	r0, [r8, #2]
	sub	r0, r0, #3
	uxth	r1, r0
	mov	r0, r9
	bl _a034F74
	str	r5, [sp, #4]
	add	r4, sl, #56	@ 0x38
	str	r6, [sp]
	ldrh	r1, [sl]
	ldrh	r0, [r4, #8]
	sub	r1, r1, r0
	sub	r0, r0, #3
	uxth	r3, r1
	uxth	r2, r0
	ldrh	r1, [r4, #10]
	mov	r0, r9
	bl _a034F74
	str	r5, [sp, #4]
	str	r6, [sp]
	ldrh	r0, [sl]
	ldrh	r1, [r4, #8]
	sub	r0, r0, r1
	ldrh	r1, [r4, #6]
	uxth	r3, r0
	ldrh	r0, [r4, #4]
	sub	r0, r0, #3
	uxth	r2, r0
	mov	r0, r9
	bl _a034F74
	ldr	r5, [pc, #300]	@ 0x31958
	ldrh	r0, [r5, #2]
	str	r0, [sp]
	mov	r0, r9
	ldrh	r3, [r5]
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	bl _a034A8C
	ldrh	r2, [r4]
	add	r3, r5, #0
	ldrh	r1, [r4, #2]
	mov	r0, r9
	bl _a034DA0
	add	r6, sl, #32
	ldr	r3, [pc, #228]	@ 0x31948
	ldrh	r0, [r4]
	ldrh	r1, [r6]
	add	r0, r0, r1
	ldrh	r1, [r6, #2]
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, r9
	bl _a034DA0
	ldrh	r0, [r5, #2]
	str	r0, [sp]
	mov	r0, r9
	ldrh	r3, [r5]
	ldrh	r2, [r4, #4]
	ldrh	r1, [r4, #6]
	bl _a034A8C
	ldrh	r2, [r4, #4]
	add	r3, r5, #0
	ldrh	r1, [r4, #6]
	mov	r0, r9
	bl _a034DA0
	ldrh	r0, [r4, #4]
	ldrh	r1, [r6]
	ldr	r3, [pc, #132]	@ 0x3194c
	add	r0, r0, r1
	ldrh	r1, [r6, #2]
	uxth	r2, r0
	ldrh	r0, [r4, #6]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, r9
	bl _a034DA0
	mov	r0, #0
	bl _a0325EC
	add	r1, sl, #36	@ 0x24
	mov	r0, #0
	ldrh	r2, [r1, #2]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	str	r0, [sp, #12]
	mov	r0, r9
	str	r2, [sp]
	ldrh	r3, [r1]
	ldrh	r2, [r4, #8]
	ldrh	r1, [r4, #10]
	bl _a035A54
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addscs	lr, r5, r9, asr #18
	addcs	r4, r3, r8, lsr #24
	addcs	r4, r3, ip, ror #22
	addcs	r4, r3, r4, ror fp
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, r4, lsl #23
	addcs	r0, r0, ip, lsr pc
	addcs	r4, r3, r8, ror fp
	umullcs	r4, r3, r4, fp
	andscs	sp, r6, r8, lsr r0
	andscs	sp, r6, r8, asr #32
	addcs	r4, r3, r0, lsl #23
	addcs	r4, r3, r8, lsl #23
	andscs	sp, r6, r8, lsr #32
	ldr	r0, [pc, #72]	@ 0x319ac
	b _a059C4C

/* ---- f_031964 @ 0x031964 (8 B) ---- */
	.section .t031964,"ax",%progbits
	.global _f031964
_f031964:
	ldr	r0, [pc, #64]	@ 0x319ac
	b _a058EF0

/* ---- f_03196C @ 0x03196C (12 B) ---- */
	.section .t03196C,"ax",%progbits
	.global _f03196C
_f03196C:
	mov	r1, r0
	ldr	r0, [pc, #52]	@ 0x319ac
	b _a058EA4

/* ---- f_031978 @ 0x031978 (16 B) ---- */
	.section .t031978,"ax",%progbits
	.global _f031978
_f031978:
	mov	r1, r0
	ldr	r0, [pc, #40]	@ 0x319ac
	mov	r2, #0
	b _a059770

/* ---- f_031988 @ 0x031988 (12 B) ---- */
	.section .t031988,"ax",%progbits
	.global _f031988
_f031988:
	mov	r1, r0
	ldr	r0, [pc, #24]	@ 0x319ac
	b _a059B4C

/* ---- f_031994 @ 0x031994 (12 B) ---- */
	.section .t031994,"ax",%progbits
	.global _f031994
_f031994:
	mov	r1, r0
	ldr	r0, [pc, #12]	@ 0x319ac
	b _a058510

/* ---- f_0319A0 @ 0x0319A0 (268 B) ---- */
	.section .t0319A0,"ax",%progbits
	.global _f0319A0
_f0319A0:
	ldr	r0, [pc, #4]	@ 0x319ac
	add	r1, pc, #4
	bl _a059518
	addscs	lr, r5, r0, lsr #25
	movtpl	r4, #20825	@ 0x5159
	strbpl	r2, [r6], #-85	@ 0xffffffab
	eorscc	r5, r1, r4, asr #16
	subpl	r4, r9, #32, 12	@ 0x2000000
	subpl	r5, r1, #20185088	@ 0x1340000
	subspl	r2, r5, r5, asr #32
	ldrbmi	r4, [r4, #-324]	@ 0xfffffebc
	andeq	r0, r0, r0
	ldr	r2, [pc, #2012]	@ 0x321b4
	tst	r0, #255	@ 0xff
	sub	sp, sp, #4
	ldrb	r1, [r2]
	bic	r0, r2, r2, lsr #16
	beq _a031A18
	bic	r1, r1, #3
	strb	r1, [r2]
	ldrb	r1, [r2]
	strb	r1, [sp]
	ldrb	r1, [r0, #52]	@ 0x34
	bic	r1, r1, #16
	strb	r1, [r0, #52]	@ 0x34
	ldrb	r1, [r0, #68]	@ 0x44
	tst	r1, #16
	bne _a031A04
	add	sp, sp, #4
	bx	lr
	bic	r1, r1, #2
	strb	r1, [r2]
	ldrb	r1, [r2]
	strb	r1, [sp]
	ldrb	r1, [r0, #52]	@ 0x34
	bic	r1, r1, #32
	strb	r1, [r0, #52]	@ 0x34
	ldrb	r1, [r0, #68]	@ 0x44
	tst	r1, #32
	bne _a031A34
	add	sp, sp, #4
	bx	lr
	tst	r0, #255	@ 0xff
	ldr	r0, [pc, #1892]	@ 0x321b8
	ldr	r2, [pc, #1884]	@ 0x321b4
	sub	sp, sp, #4
	ldrb	r1, [r0, #52]	@ 0x34
	orreq	r1, r1, #32
	orrne	r1, r1, #16
	strb	r1, [r0, #52]	@ 0x34
	beq _a031A94
	ldrb	r1, [r0, #68]	@ 0x44
	tst	r1, #16
	beq _a031A6C
	ldrb	r0, [r2]
	orr	r0, r0, #1
	strb	r0, [r2]
	ldrb	r0, [r2]
	strb	r0, [sp]
	add	sp, sp, #4
	bx	lr
	ldrb	r1, [r0, #68]	@ 0x44
	tst	r1, #32
	beq _a031A94
	ldrb	r0, [r2]
	orr	r0, r0, #2
	b _a031A80

/* ---- f_031AAC @ 0x031AAC (68 B) ---- */
	.section .t031AAC,"ax",%progbits
	.global _f031AAC
_f031AAC:
	cmp	r0, #0
	beq _a031AEC
	ldr	r1, [pc, #1792]	@ 0x321bc
	str	r1, [r0]
	add	r1, r1, #20
	str	r1, [r0, #4]
	sub	r1, r1, #10
	str	r1, [r0, #8]
	add	r1, r1, #20
	str	r1, [r0, #12]
	mov	r1, #0
	str	r1, [r0, #16]
	str	r1, [r0, #20]
	str	r1, [r0, #24]
	ldr	r1, [pc, #1748]	@ 0x321c0
	str	r1, [r0, #28]
	bx	lr

/* ---- f_031AF0 @ 0x031AF0 (92 B) ---- */
	.section .t031AF0,"ax",%progbits
	.global _f031AF0
_f031AF0:
	cmp	r1, #0
	beq _a031B48
	add	r0, r0, r0, lsl #2
	ldr	r2, [pc, #1728]	@ 0x321c4
	add	r2, r2, r0, lsl #1
	str	r2, [r1]
	ldr	r2, [pc, #1720]	@ 0x321c8
	add	r2, r2, r0, lsl #1
	str	r2, [r1, #4]
	ldr	r2, [pc, #1712]	@ 0x321cc
	add	r2, r2, r0, lsl #1
	str	r2, [r1, #8]
	ldr	r2, [pc, #1704]	@ 0x321d0
	add	r2, r2, r0, lsl #1
	str	r2, [r1, #12]
	mov	r2, #0
	str	r2, [r1, #16]
	str	r2, [r1, #20]
	str	r2, [r1, #24]
	ldr	r2, [pc, #1680]	@ 0x321d4
	add	r0, r2, r0, lsl #1
	str	r0, [r1, #28]
	bx	lr

/* ---- f_031B4C @ 0x031B4C (104 B) ---- */
	.section .t031B4C,"ax",%progbits
	.global _f031B4C
_f031B4C:
	ldr	r0, [pc, #1668]	@ 0x321d8
	mov	r2, #0
	push	{r4, r5}
	mov	ip, #16
	mov	r3, #2
	mov	r4, #1
	strb	r2, [r0]
	cmp	r1, #0
	strb	r2, [r0, #1]
	mov	r5, #4
	strh	ip, [r0, #2]
	strb	r3, [r0, #4]
	strb	r4, [r0, #5]
	beq _a031B9C
	mov	r1, #207	@ 0xcf
	strh	r1, [r0, #6]
	strh	r5, [r0, #8]
	strb	r3, [r0, #10]
	pop	{r4, r5}
	bx	lr
	mov	r1, #175	@ 0xaf
	strh	r1, [r0, #6]
	strh	r5, [r0, #8]
	strb	r3, [r0, #10]
	pop	{r4, r5}
	bx	lr

/* ---- f_031BB4 @ 0x031BB4 (228 B) ---- */
	.section .t031BB4,"ax",%progbits
	.global _f031BB4
_f031BB4:
	push	{r4, lr}
	cmp	r0, #0
	sub	sp, sp, #24
	mov	r4, #480	@ 0x1e0
	mov	r2, #0
	mov	r3, #1
	mov	ip, #800	@ 0x320
	beq _a031C1C
	strb	r3, [sp]
	cmp	r1, #0
	strb	r2, [sp, #1]
	beq _a031C58
	movw	r1, #627	@ 0x273
	str	r2, [sp, #16]
	strh	r1, [sp, #2]
	movw	r1, #1055	@ 0x41f
	strh	r1, [sp, #4]
	mov	r1, #27
	strh	r1, [sp, #8]
	mov	r1, #600	@ 0x258
	strh	r1, [sp, #10]
	mov	r1, #216	@ 0xd8
	strh	r1, [sp, #12]
	strh	r2, [sp, #6]
	strh	ip, [sp, #14]
	b _a031C88
	strb	r3, [sp]
	movw	r1, #503	@ 0x1f7
	strb	r2, [sp, #1]
	strh	r1, [sp, #2]
	movw	r1, #891	@ 0x37b
	strh	r1, [sp, #4]
	mov	r1, #12
	strh	r1, [sp, #8]
	mov	r1, #46	@ 0x2e
	strh	r1, [sp, #12]
	strh	r2, [sp, #6]
	strh	r4, [sp, #10]
	strh	ip, [sp, #14]
	str	r2, [sp, #16]
	b _a031C88
	mov	r1, #516	@ 0x204
	str	r2, [sp, #16]
	strh	r1, [sp, #2]
	movw	r1, #1087	@ 0x43f
	strh	r1, [sp, #4]
	mov	r1, #31
	strh	r1, [sp, #8]
	mov	r1, #224	@ 0xe0
	strh	r1, [sp, #12]
	strh	r2, [sp, #6]
	strh	r4, [sp, #10]
	strh	ip, [sp, #14]
	mov	r1, sp
	bl _a016704
	add	sp, sp, #24
	pop	{r4, pc}

/* ---- f_031C98 @ 0x031C98 (152 B) ---- */
	.section .t031C98,"ax",%progbits
	.global _f031C98
_f031C98:
	push	{r4, r5, lr}
	movs	r5, r0
	sub	sp, sp, #52	@ 0x34
	mov	r2, r1
	mov	r0, sp
	mov	r4, #0
	beq _a031CE4
	cmp	r2, #0
	movweq	r3, #543	@ 0x21f
	movwne	r3, #527	@ 0x20f
	add	r1, r0, #4
	strh	r3, [sp]
	mov	r0, r2
	strh	r4, [sp, #2]
	bl _a031AF0
	strb	r4, [sp, #36]	@ 0x24
	strb	r4, [sp, #37]	@ 0x25
	strb	r4, [sp, #38]	@ 0x26
	b _a031D08
	movw	r1, #445	@ 0x1bd
	add	r0, r0, #4
	strh	r1, [sp]
	strh	r4, [sp, #2]
	bl _a031AAC
	strb	r4, [sp, #36]	@ 0x24
	mov	r0, #1
	strb	r4, [sp, #37]	@ 0x25
	strb	r0, [sp, #38]	@ 0x26
	mov	r1, sp
	strb	r4, [sp, #40]	@ 0x28
	mov	r0, r5
	strb	r4, [sp, #41]	@ 0x29
	strb	r4, [sp, #39]	@ 0x27
	strb	r4, [sp, #42]	@ 0x2a
	str	r4, [sp, #44]	@ 0x2c
	bl _a0167A0
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, pc}

/* ---- f_031D30 @ 0x031D30 (124 B) ---- */
	.section .t031D30,"ax",%progbits
	.global _f031D30
_f031D30:
	push	{r4, r5, r6, r7}
	cmp	r1, #0
	ldr	r6, [pc, #1180]	@ 0x321dc
	mov	r7, #12
	mov	r5, #21
	beq _a031D88
	ldrh	r1, [r6, #8]
	add	r1, r1, r2
	bfi	ip, r1, #0, #16
	ldrh	r1, [r6, #12]
	bfi	ip, r7, #16, #16
	add	r1, r1, r3
	bfi	r4, r1, #0, #16
	bfi	r4, r5, #16, #16
	strh	r4, [r0]
	lsr	r1, r4, #16
	strh	r1, [r0, #2]
	lsr	r1, ip, #16
	strh	ip, [r0, #4]
	strh	r1, [r0, #6]
	pop	{r4, r5, r6, r7}
	bx	lr
	ldrh	r1, [r6]
	add	r1, r1, r2
	bfi	ip, r1, #0, #16
	ldrh	r1, [r6, #4]
	bfi	ip, r7, #16, #16
	add	r1, r1, r3
	bfi	r4, r1, #0, #16
	bfi	r4, r5, #16, #16
	b _a031D68

/* ---- f_031DAC @ 0x031DAC (112 B) ---- */
	.section .t031DAC,"ax",%progbits
	.global _f031DAC
_f031DAC:
	cmp	r0, #6
	ldrcc	pc, [pc, r0, lsl #2]
	b _a031E14
	/* 31DB8: @ <UNDEFINED> instruction: 0x20131dd0 */
	.word 0x20131DD0
	/* 31DBC: @ <UNDEFINED> instruction: 0x20131ddc */
	.word 0x20131DDC
	andscs	r1, r3, r4, ror #27
	/* 31DC4: @ <UNDEFINED> instruction: 0x20131df4 */
	.word 0x20131DF4
	/* 31DC8: @ <UNDEFINED> instruction: 0x20131dfc */
	.word 0x20131DFC
	andscs	r1, r3, r8, lsl #28
	ldr	r0, [pc, #1032]	@ 0x321e0
	ldr	r1, [pc, #1032]	@ 0x321e4
	b _a031DEC
	ldr	r0, [pc, #1028]	@ 0x321e8
	bx	lr
	ldr	r0, [pc, #1012]	@ 0x321e0
	ldr	r1, [pc, #1020]	@ 0x321ec
	add	r0, r0, r1
	bx	lr
	ldr	r0, [pc, #996]	@ 0x321e0
	bx	lr
	ldr	r0, [pc, #988]	@ 0x321e0
	ldr	r1, [pc, #1000]	@ 0x321f0
	b _a031DEC
	ldr	r0, [pc, #976]	@ 0x321e0
	ldr	r1, [pc, #992]	@ 0x321f4
	b _a031DEC
	mov	r0, #0
	bx	lr

/* ---- f_031E1C @ 0x031E1C (1004 B) ---- */
	.section .t031E1C,"ax",%progbits
	.global _f031E1C
_f031E1C:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r2, #480	@ 0x1e0
	sub	sp, sp, #60	@ 0x3c
	mov	r0, #800	@ 0x320
	ldr	r3, [sp, #60]	@ 0x3c
	cmp	r3, #0
	beq _a031E5C
	cmp	r1, #0
	beq _a031E78
	mov	r1, #87	@ 0x57
	bfi	r5, r1, #0, #16
	mov	r1, #216	@ 0xd8
	bfi	r6, r1, #0, #16
	bfi	r5, r2, #16, #16
	bfi	r6, r0, #16, #16
	b _a031E90
	mov	r1, #12
	bfi	r5, r1, #0, #16
	mov	r1, #46	@ 0x2e
	bfi	r6, r1, #0, #16
	bfi	r5, r2, #16, #16
	bfi	r6, r0, #16, #16
	b _a031E90
	mov	r1, #31
	bfi	r5, r1, #0, #16
	mov	r1, #224	@ 0xe0
	bfi	r6, r1, #0, #16
	bfi	r5, r2, #16, #16
	bfi	r6, r0, #16, #16
	mov	sl, #0
	mov	r0, #1
	bfi	r7, sl, #0, #8
	bfi	r8, sl, #0, #8
	strb	sl, [sp, #36]	@ 0x24
	mov	fp, #1600	@ 0x640
	bfi	r7, r0, #8, #8
	bfi	r8, sl, #8, #8
	mov	r0, #6
	str	sl, [sp, #28]
	bfi	r7, sl, #16, #8
	bfi	r8, sl, #16, #8
	str	sl, [sp, #32]
	bfi	r7, sl, #24, #8
	bfi	r8, r0, #24, #8
	mov	r0, sl
	bl _a031DAC
	mov	r2, r0
	mov	r0, #1
	bl _a031DAC
	str	r0, [sp, #44]	@ 0x2c
	mov	r0, #3
	bl _a031DAC
	str	r0, [sp, #40]	@ 0x28
	mov	r0, #5
	bl _a031DAC
	str	r5, [sp, #20]
	mov	r9, r0
	str	r7, [sp]
	mov	r1, #3
	ldr	r0, [sp, #60]	@ 0x3c
	str	r2, [sp, #4]
	mov	r2, sp
	str	fp, [sp, #8]
	str	r6, [sp, #24]
	str	r8, [sp, #16]
	str	sl, [sp, #12]
	bl _a0169E4
	movs	r4, r0
	bne _a0321A8
	ldr	r0, [sp, #60]	@ 0x3c
	add	r3, sp, #28
	mov	r2, #1
	mov	r1, #3
	bl _a016E0C
	movs	r4, r0
	bne _a0321A8
	ldr	r0, [sp, #60]	@ 0x3c
	mov	r1, #3
	bl _a032C04
	movs	r4, r0
	bne _a0321A8
	str	r6, [sp, #24]
	ldr	r0, [sp, #44]	@ 0x2c
	mov	r2, sp
	str	r5, [sp, #20]
	mov	r1, #4
	str	r7, [sp]
	str	r0, [sp, #4]
	ldr	r0, [sp, #60]	@ 0x3c
	str	r8, [sp, #16]
	str	sl, [sp, #12]
	str	fp, [sp, #8]
	bl _a0169E4
	movs	r4, r0
	bne _a031FC4
	ldr	r0, [sp, #60]	@ 0x3c
	add	r3, sp, #28
	mov	r2, #1
	mov	r1, #4
	bl _a016E0C
	movs	r4, r0
	bne _a031FC4
	ldr	r0, [sp, #60]	@ 0x3c
	mov	r1, #4
	bl _a032C04
	mov	r4, r0
	ldr	r1, [pc, #556]	@ 0x321f8
	ldr	r0, [sp, #4]
	cmp	r4, #0
	str	r0, [r1]
	bne _a0321A8
	str	r5, [sp, #20]
	mov	r2, sp
	str	r7, [sp]
	mov	r1, #5
	ldr	r0, [sp, #40]	@ 0x28
	str	r6, [sp, #24]
	str	r8, [sp, #16]
	str	r0, [sp, #4]
	ldr	r0, [sp, #60]	@ 0x3c
	str	sl, [sp, #12]
	str	fp, [sp, #8]
	bl _a0169E4
	movs	r4, r0
	bne _a03203C
	ldr	r0, [sp, #60]	@ 0x3c
	add	r3, sp, #28
	mov	r2, #1
	mov	r1, #5
	bl _a016E0C
	movs	r4, r0
	bne _a03203C
	ldr	r0, [sp, #60]	@ 0x3c
	mov	r1, #5
	bl _a032C04
	mov	r4, r0
	ldr	r1, [pc, #440]	@ 0x321fc
	ldr	r0, [sp, #4]
	cmp	r4, #0
	str	r0, [r1]
	bne _a0321A8
	str	r5, [sp, #20]
	mov	r3, #240	@ 0xf0
	str	r7, [sp]
	mov	r2, #400	@ 0x190
	ldr	r1, [sp, #60]	@ 0x3c
	add	r0, sp, #40	@ 0x28
	str	r6, [sp, #24]
	str	r9, [sp, #4]
	str	fp, [sp, #8]
	str	r8, [sp, #16]
	str	sl, [sp, #12]
	bl _a031D30
	ldrh	r0, [sp, #40]	@ 0x28
	ldr	r1, [pc, #336]	@ 0x321dc
	mov	r2, r0
	strh	r0, [r1, #16]
	ldrh	ip, [sp, #42]	@ 0x2a
	strh	ip, [r1, #18]
	ldrh	r3, [sp, #44]	@ 0x2c
	strh	r3, [r1, #20]
	ldrh	r0, [sp, #46]	@ 0x2e
	strh	r0, [r1, #22]
	mov	r1, #6
	strh	r2, [sp, #20]
	mov	r2, sp
	strh	r3, [sp, #24]
	strh	ip, [sp, #22]
	strh	r0, [sp, #26]
	ldr	r0, [sp, #60]	@ 0x3c
	bl _a0169E4
	movs	r4, r0
	bne _a0320FC
	ldr	r0, [sp, #60]	@ 0x3c
	add	r3, sp, #28
	mov	r2, #1
	mov	r1, #6
	bl _a016E0C
	movs	r4, r0
	bne _a0320FC
	ldr	r0, [sp, #60]	@ 0x3c
	mov	r1, #6
	bl _a032C04
	mov	r4, r0
	ldr	r0, [pc, #252]	@ 0x32200
	ldr	r1, [pc, #252]	@ 0x32204
	cmp	r4, #0
	str	r1, [r0, #8]
	str	r9, [r0]
	str	sl, [r0, #4]
	str	sl, [r0, #12]
	bne _a0321A8
	ldr	r0, [sp, #60]	@ 0x3c
	bl _a032710
	movs	r4, r0
	bne _a0321A8
	mov	r0, #2
	strb	r0, [sp, #52]	@ 0x34
	add	r4, sp, #52	@ 0x34
	ldr	r0, [sp, #60]	@ 0x3c
	add	r2, sp, #48	@ 0x30
	mov	r1, #3
	str	r4, [sp, #48]	@ 0x30
	bl _a016AB4
	mov	r0, #3
	add	r2, sp, #48	@ 0x30
	strb	r0, [sp, #52]	@ 0x34
	mov	r1, #4
	ldr	r0, [sp, #60]	@ 0x3c
	str	r4, [sp, #48]	@ 0x30
	bl _a016AB4
	ldr	r0, [sp, #60]	@ 0x3c
	add	r2, sp, #48	@ 0x30
	mov	r1, #5
	bl _a016AB4
	movs	r4, r0
	bne _a0321A8
	movw	r0, #13400	@ 0x3458
	str	sl, [sp, #40]	@ 0x28
	dmb	oshst
	ldr	r1, [sp, #40]	@ 0x28
	add	r1, r1, #1
	cmp	r1, r0
	str	r1, [sp, #40]	@ 0x28
	bcc _a032188
	mov	r0, #1
	bl _a032738
	add	sp, sp, #68	@ 0x44
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldc2l	4, cr0, [lr], #224	@ 0xe0
	/* 321B8: ldc2l	0, cr0, [lr] */
	.word 0xFCFE0000
	eorscs	r2, fp, r8, asr #12
	eorscs	r2, fp, r0, ror r6
	eorscs	r2, fp, sl, ror r6
	eorscs	r2, fp, r2, lsr #13
	eorscs	r2, fp, lr, lsl #13
	/* 321D0: ldrhtcs	r2, [fp], -r6 */
	.word 0x203B26B6
	eorscs	r2, fp, sl, asr #13
	addscs	lr, r5, ip, lsr lr
	addcs	r4, r3, r8, ror #23
	andvs	r0, r0, r0
	andeq	fp, fp, r0, lsl #16
	subsvs	r2, r0, r0
	andseq	r7, r7, r0
	eoreq	r2, r3, r0, lsl #16
	eoreq	lr, lr, r0
	addscs	lr, r5, r8, asr #28
	addscs	lr, r5, r8, asr lr
	addscs	lr, r5, r8, ror #28
	/* 32204: strdcs	r4, [r3], r8 */
	.word 0x20834BF8

/* ---- f_032208 @ 0x032208 (60 B) ---- */
	.section .t032208,"ax",%progbits
	.global _f032208
_f032208:
	push	{r4, lr}
	mov	r4, r0
	bl _a032724
	cmp	r0, #0
	bne _a032240
	mvn	r1, #0
	mov	r0, r4
	bl _a016AF8
	cmp	r0, #0
	bne _a032240
	mov	r0, r4
	pop	{r4, lr}
	mvn	r1, #0
	b _a016B34
	pop	{r4, pc}

/* ---- f_032244 @ 0x032244 (44 B) ---- */
	.section .t032244,"ax",%progbits
	.global _f032244
_f032244:
	push	{r4, lr}
	mov	r4, r0
	bl _a032208
	cmp	r0, #0
	bne _a03226C
	mov	r2, r4
	pop	{r4, lr}
	mov	r0, r2
	ldr	r1, [pc, #992]	@ 0x3264c
	b _a016660
	pop	{r4, pc}

/* ---- f_032270 @ 0x032270 (268 B) ---- */
	.section .t032270,"ax",%progbits
	.global _f032270
_f032270:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #8
	mov	r0, #1
	bl _a032244
	ldr	r6, [pc, #-176]	@ 0x321dc
	movs	r4, r0
	mov	r0, #46	@ 0x2e
	str	r0, [r6]
	mov	r0, #12
	str	r0, [r6, #4]
	bne _a032370
	mov	r0, #6
	mov	r1, #0
	strb	r0, [sp]
	cmp	r5, #0
	strb	r1, [sp, #1]
	beq _a0322CC
	mov	r1, r5
	mov	r0, #1
	bl _a031B4C
	str	r0, [sp, #4]
	b _a0322D8
	mov	r0, #1
	bl _a031B4C
	str	r0, [sp, #4]
	mov	r3, #1
	ldr	r2, [pc, #876]	@ 0x32650
	mov	r1, sp
	mov	r0, r3
	bl _a0165B8
	movs	r4, r0
	bne _a032370
	mov	r1, r5
	mov	r0, #1
	bl _a031BB4
	movs	r4, r0
	bne _a032370
	mov	r1, r5
	mov	r0, #1
	bl _a031C98
	cmp	r5, #0
	mov	r4, r0
	beq _a03233C
	mov	r1, #0
	mov	r0, r1
	bl _a001D9C
	mov	r0, #216	@ 0xd8
	str	r0, [r6, #8]
	mov	r0, #87	@ 0x57
	b _a032354
	mov	r1, #1
	mov	r0, #0
	bl _a001D9C
	mov	r0, #224	@ 0xe0
	str	r0, [r6, #8]
	mov	r0, #31
	cmp	r4, #0
	str	r0, [r6, #12]
	bne _a032370
	mov	r1, r5
	mov	r0, #1
	bl _a031E1C
	mov	r4, r0
	add	sp, sp, #8
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_03237C @ 0x03237C (420 B) ---- */
	.section .t03237C,"ax",%progbits
	.global _f03237C
_f03237C:
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #8
	bl _a033560
	bl _a033770
	bl _a02133C
	bl _a032ADC
	bl _a036998
	bl _a0329B4
	mov	r0, #0
	bl _a032750
	ldr	r7, [pc, #-464]	@ 0x321dc
	cmp	r0, #0
	mov	r5, #0
	mov	r8, #46	@ 0x2e
	mov	r6, #12
	movne	r4, #7
	bne _a032424
	mov	r3, #0
	strb	r5, [sp]
	mov	r1, sp
	ldr	r2, [pc, #636]	@ 0x32650
	mov	r0, r3
	strb	r5, [sp, #1]
	str	r5, [sp, #4]
	bl _a0165B8
	movs	r4, r0
	bne _a032424
	mov	r1, #0
	mov	r0, r1
	bl _a031BB4
	movs	r4, r0
	bne _a032424
	mov	r1, #0
	mov	r0, r1
	bl _a031C98
	str	r6, [r7, #4]
	movs	r4, r0
	str	r8, [r7]
	bne _a032424
	mov	r0, #0
	bl _a0326F4
	mov	r4, r0
	mov	r0, #1
	bl _a032750
	cmp	r0, #0
	movne	r4, #7
	dmb	oshst
	cmp	r4, #0
	bne _a032508
	mov	r0, #6
	strb	r0, [sp]
	mov	r1, #0
	strb	r5, [sp, #1]
	mov	r0, #1
	bl _a031B4C
	ldr	r2, [pc, #496]	@ 0x32650
	mov	r3, #1
	str	r0, [sp, #4]
	mov	r1, sp
	mov	r0, r3
	bl _a0165B8
	cmp	r0, #0
	bne _a032508
	mov	r1, #0
	mov	r0, #1
	bl _a031BB4
	cmp	r0, #0
	bne _a032508
	mov	r1, #0
	mov	r0, #1
	bl _a031C98
	mov	r4, r0
	mov	r1, #1
	mov	r0, #0
	bl _a001D9C
	str	r8, [r7, #8]!
	cmp	r4, #0
	str	r6, [r7, #4]
	bne _a032508
	mov	r0, #1
	bl _a0326F4
	cmp	r0, #0
	bne _a032508
	mov	r1, #0
	mov	r0, r1
	bl _a031E1C
	cmp	r0, #0
	bne _a032508
	mov	r1, #0
	mov	r0, #1
	bl _a031E1C
	cmp	r0, #0
	bne _a032508
	mov	r0, #0
	bl _a02FC34
	mov	r0, #0
	bl _a032208
	mov	r0, #1
	bl _a032208
	mov	r0, #0
	bl _a032244
	mov	r0, #1
	bl _a032244
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_032520 @ 0x032520 (204 B) ---- */
	.section .t032520,"ax",%progbits
	.global _f032520
_f032520:
	cmp	r0, #6
	ldrcc	pc, [pc, r0, lsl #2]
	b _a032588
	andscs	r2, r3, r4, asr #10
	andscs	r2, r3, r8, asr r5
	andscs	r2, r3, r0, asr r5
	andscs	r2, r3, r0, ror r5
	andscs	r2, r3, r8, ror #10
	andscs	r2, r3, ip, ror r5
	ldr	r0, [pc, #-876]	@ 0x321e0
	ldr	r1, [pc, #-876]	@ 0x321e4
	b _a032560
	ldr	r0, [pc, #-880]	@ 0x321e8
	bx	lr
	ldr	r0, [pc, #-896]	@ 0x321e0
	ldr	r1, [pc, #-888]	@ 0x321ec
	add	r0, r0, r1
	bx	lr
	ldr	r0, [pc, #-912]	@ 0x321e0
	bx	lr
	ldr	r0, [pc, #-920]	@ 0x321e0
	ldr	r1, [pc, #-908]	@ 0x321f0
	b _a032560
	ldr	r0, [pc, #-932]	@ 0x321e0
	ldr	r1, [pc, #-916]	@ 0x321f4
	b _a032560
	mov	r0, #0
	bx	lr
	ldr	r1, [pc, #-948]	@ 0x321e4
	cmp	r0, #6
	ldrcc	pc, [pc, r0, lsl #2]
	bx	lr
	/* 325A0: @ <UNDEFINED> instruction: 0x201325b8 */
	.word 0x201325B8
	andscs	r2, r3, r0, asr #11
	andscs	r2, r3, r8, asr #11
	/* 325AC: @ <UNDEFINED> instruction: 0x201325d0 */
	.word 0x201325D0
	/* 325B0: @ <UNDEFINED> instruction: 0x201325d8 */
	.word 0x201325D8
	andscs	r2, r3, r0, ror #11
	ldr	r0, [pc, #148]	@ 0x32654
	b _a001090
	ldr	r0, [pc, #-992]	@ 0x321e8
	b _a001090
	ldr	r0, [pc, #136]	@ 0x32658
	b _a001090
	ldr	r0, [pc, #-1016]	@ 0x321e0
	b _a001090
	ldr	r0, [pc, #124]	@ 0x3265c
	b _a001090
	ldr	r1, [pc, #120]	@ 0x32660
	ldr	r0, [pc, #120]	@ 0x32664
	b _a001090

/* ---- f_0325EC @ 0x0325EC (40 B) ---- */
	.section .t0325EC,"ax",%progbits
	.global _f0325EC
_f0325EC:
	ldr	r2, [pc, #116]	@ 0x32668
	mov	r1, #1
	str	r1, [r2, r0, lsl #2]
	bx	lr
	ldr	r2, [pc, #100]	@ 0x32668
	mov	r3, #0
	ldr	r1, [r2, r0, lsl #2]
	str	r3, [r2, r0, lsl #2]
	mov	r0, r1
	bx	lr

/* ---- f_032614 @ 0x032614 (8 B) ---- */
	.section .t032614,"ax",%progbits
	.global _f032614
_f032614:
	ldr	r0, [pc, #80]	@ 0x3266c
	bx	lr

/* ---- f_03261C @ 0x03261C (8 B) ---- */
	.section .t03261C,"ax",%progbits
	.global _f03261C
_f03261C:
	ldr	r0, [pc, #76]	@ 0x32670
	bx	lr

/* ---- f_032624 @ 0x032624 (8 B) ---- */
	.section .t032624,"ax",%progbits
	.global _f032624
_f032624:
	ldr	r0, [pc, #72]	@ 0x32674
	bx	lr

/* ---- f_03262C @ 0x03262C (8 B) ---- */
	.section .t03262C,"ax",%progbits
	.global _f03262C
_f03262C:
	ldr	r1, [pc, #68]	@ 0x32678
	ldr	r0, [pc, #-1112]	@ 0x321e0

/* ---- f_032634 @ 0x032634 (84 B) ---- */
	.section .t032634,"ax",%progbits
	.global _f032634
_f032634:
	push	{r4, lr}
	/* 32638: blx	0x5419c */
	.word 0xFA0086D7
	pop	{r4, lr}
	ldr	r1, [pc, #52]	@ 0x3267c
	ldr	r0, [pc, #-1124]	@ 0x321e8
	b _a054194
	andscs	r1, r3, r8, asr #20
	/* 32650: @ <UNDEFINED> instruction: 0x201319d0 */
	.word 0x201319D0
	andvs	fp, fp, r0, lsl #16
	andsvs	r7, r7, r0
	eorvs	r2, r3, r0, lsl #16
	andeq	r1, r1, r0, lsl #6
	eorvs	lr, lr, r0
	addscs	lr, r5, r8, ror lr
	subsvs	lr, fp, r0, asr #7
	subsvs	sp, fp, r0, lsl #16
	subsvs	sp, fp, r0, ror #29
	eoreq	pc, pc, r0, lsl #6
	andeq	ip, sp, r0, asr #7
	/* 32680: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_032688 @ 0x032688 (48 B) ---- */
	.section .t032688,"ax",%progbits
	.global _f032688
_f032688:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	/* 32690: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	str	r0, [sp]
	ldr	r0, [r4, #4]
	ldr	r1, [sp]
	sub	r0, r1, r0
	str	r0, [r4]
	ldr	r0, [sp]
	str	r0, [r4, #4]
	ldr	r0, [r4]
	pop	{r3, r4, r5, pc}

/* ---- f_0326B8 @ 0x0326B8 (8 B) ---- */
	.section .t0326B8,"ax",%progbits
	.global _f0326B8
_f0326B8:
	b _a032688
	ldr	r0, [pc, #884]	@ 0x32a38

/* ---- f_0326C0 @ 0x0326C0 (52 B) ---- */
	.section .t0326C0,"ax",%progbits
	.global _f0326C0
_f0326C0:
	push	{r4, lr}
	bl _a0326B8
	ldr	r0, [pc, #876]	@ 0x32a3c
	ldr	r1, [r0, #20]
	add	r1, r1, #1
	str	r1, [r0, #20]
	ldr	r1, [r0, #12]
	cmp	r1, #0
	beq _a0326F0
	ldr	r1, [r0, #12]
	sub	r1, r1, #1
	str	r1, [r0, #12]
	pop	{r4, pc}

/* ---- f_0326F4 @ 0x0326F4 (28 B) ---- */
	.section .t0326F4,"ax",%progbits
	.global _f0326F4
_f0326F4:
	ldr	r1, [pc, #836]	@ 0x32a40
	mov	r2, #3
	strb	r2, [r1]
	mov	r2, #0
	str	r2, [r1, #4]
	strh	r2, [r1, #8]
	b _a01680C

/* ---- f_032710 @ 0x032710 (20 B) ---- */
	.section .t032710,"ax",%progbits
	.global _f032710
_f032710:
	ldr	r2, [pc, #808]	@ 0x32a40
	ldr	r1, [pc, #808]	@ 0x32a44
	str	r1, [r2, #4]
	add	r1, r2, #0
	b _a01680C

/* ---- f_032724 @ 0x032724 (20 B) ---- */
	.section .t032724,"ax",%progbits
	.global _f032724
_f032724:
	ldr	r2, [pc, #788]	@ 0x32a40
	mov	r1, #0
	str	r1, [r2, #4]
	add	r1, r2, #0
	b _a01680C

/* ---- f_032738 @ 0x032738 (24 B) ---- */
	.section .t032738,"ax",%progbits
	.global _f032738
_f032738:
	ldr	r1, [pc, #764]	@ 0x32a3c
	str	r0, [r1, #12]
	ldr	r0, [r1, #12]
	cmp	r0, #0
	bne _a032740
	bx	lr

/* ---- f_032750 @ 0x032750 (4 B) ---- */
	.section .t032750,"ax",%progbits
	.global _f032750
_f032750:
	ldr	r1, [pc, #752]	@ 0x32a48

/* ---- f_032754 @ 0x032754 (40 B) ---- */
	.section .t032754,"ax",%progbits
	.global _f032754
_f032754:
	push	{r4, lr}
	mov	r4, #0
	mov	r0, r4
	bl _a04E228
	cmp	r0, #0
	ble _a032778
	mov	r0, #78	@ 0x4e
	bl _a016354
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_03277C @ 0x03277C (108 B) ---- */
	.section .t03277C,"ax",%progbits
	.global _f03277C
_f03277C:
	push	{r4, lr}
	bl _a03261C
	mov	r4, r0
	ldr	r0, [pc, #700]	@ 0x32a4c
	bl _a0326B8
	ldr	r0, [pc, #676]	@ 0x32a3c
	ldr	r1, [r0, #20]
	add	r1, r1, #1
	str	r1, [r0, #20]
	ldr	r0, [pc, #680]	@ 0x32a50
	ldrb	r0, [r0]
	tst	r0, #16
	beq _a0327C4
	ldrb	r0, [r4]
	cmp	r0, #0
	beq _a0327C4
	strb	r0, [r4, #424]	@ 0x1a8
	strb	r0, [r4, #425]	@ 0x1a9
	mov	r0, r4
	bl _a0337A8
	bl _a037024
	mov	r0, #3
	bl _a01F7B0
	mov	r0, #3
	bl _a01FDB8
	pop	{r4, lr}
	b _a037010

/* ---- f_0327E8 @ 0x0327E8 (136 B) ---- */
	.section .t0327E8,"ax",%progbits
	.global _f0327E8
_f0327E8:
	push	{r4, lr}
	bl _a037024
	mov	r0, #3
	bl _a01F7B0
	bl _a037010
	mov	r0, #3
	bl _a01FDB8
	ldr	r0, [pc, #584]	@ 0x32a54
	ldrb	r1, [r0, #3]
	tst	r1, #1
	ldr	r1, [pc, #576]	@ 0x32a58
	beq _a032840
	ldrb	r2, [r0, #3]
	bic	r2, r2, #1
	strb	r2, [r0, #3]
	ldr	r2, [r1, #12]
	add	r2, r2, #1
	str	r2, [r1, #12]
	ldr	r2, [pc, #516]	@ 0x32a3c
	ldr	r3, [r2]
	add	r3, r3, #1
	str	r3, [r2]
	ldrb	r2, [r0, #3]
	tst	r2, #4
	beq _a032864
	ldrb	r2, [r0, #3]
	bic	r2, r2, #4
	strb	r2, [r0, #3]
	ldr	r0, [r1, #8]
	add	r0, r0, #1
	str	r0, [r1, #8]
	mov	r0, #3
	pop	{r4, lr}
	b _a01F73C

/* ---- f_032870 @ 0x032870 (180 B) ---- */
	.section .t032870,"ax",%progbits
	.global _f032870
_f032870:
	push	{r4, r5, r6, lr}
	bl _a032624
	ldr	r4, [pc, #472]	@ 0x32a58
	mov	r6, r0
	add	r0, r4, #40	@ 0x28
	bl _a0326B8
	ldr	r0, [r4, #4]
	ldr	r5, [pc, #424]	@ 0x32a3c
	add	r0, r0, #1
	str	r0, [r4, #4]
	ldr	r0, [r5, #16]
	add	r0, r0, #1
	str	r0, [r5, #16]
	mov	r0, r6
	bl _a021344
	bl _a037058
	mov	r0, #4
	bl _a01F7B0
	ldr	r0, [pc, #412]	@ 0x32a5c
	ldrb	r1, [r0]
	tst	r1, #1
	beq _a0328EC
	ldr	r1, [r5, #4]
	add	r1, r1, #1
	str	r1, [r5, #4]
	ldr	r1, [r4, #20]
	add	r1, r1, #1
	str	r1, [r4, #20]
	ldrb	r1, [r0]
	bic	r1, r1, #1
	strb	r1, [r0]
	ldrb	r1, [r0]
	tst	r1, #4
	beq _a032910
	ldr	r1, [r4, #16]
	add	r1, r1, #1
	str	r1, [r4, #16]
	ldrb	r1, [r0]
	bic	r1, r1, #4
	strb	r1, [r0]
	mov	r0, #4
	bl _a01FDB8
	pop	{r4, r5, r6, lr}
	b _a037044
	ldr	r0, [pc, #312]	@ 0x32a60

/* ---- f_032924 @ 0x032924 (40 B) ---- */
	.section .t032924,"ax",%progbits
	.global _f032924
_f032924:
	push	{r4, lr}
	bl _a0326B8
	ldr	r0, [pc, #264]	@ 0x32a3c
	ldr	r1, [r0, #24]
	add	r1, r1, #1
	str	r1, [r0, #24]
	mov	r0, #3
	pop	{r4, lr}
	b _a01F73C
	ldr	r0, [pc, #276]	@ 0x32a64

/* ---- f_03294C @ 0x03294C (36 B) ---- */
	.section .t03294C,"ax",%progbits
	.global _f03294C
_f03294C:
	push	{r4, lr}
	bl _a0326B8
	ldr	r0, [pc, #224]	@ 0x32a3c
	ldr	r1, [r0, #28]
	add	r1, r1, #1
	str	r1, [r0, #28]
	mov	r0, #4
	pop	{r4, lr}
	b _a01F73C

/* ---- f_032970 @ 0x032970 (8 B) ---- */
	.section .t032970,"ax",%progbits
	.global _f032970
_f032970:
	ldr	r1, [pc, #240]	@ 0x32a68
	mov	r0, #0

/* ---- f_032978 @ 0x032978 (60 B) ---- */
	.section .t032978,"ax",%progbits
	.global _f032978
_f032978:
	push	{r4, lr}
	bl _a04E228
	cmp	r0, #0
	ble _a0329B0
	movw	r0, #457	@ 0x1c9
	bl _a016354
	ldr	r1, [pc, #212]	@ 0x32a6c
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a0329B0
	movw	r0, #449	@ 0x1c1
	pop	{r4, lr}
	b _a016354
	pop	{r4, pc}

/* ---- f_0329B4 @ 0x0329B4 (224 B) ---- */
	.section .t0329B4,"ax",%progbits
	.global _f0329B4
_f0329B4:
	push	{r4, lr}
	bl _a03261C
	mov	r1, r0
	ldr	r0, [pc, #168]	@ 0x32a70
	movw	r2, #1700	@ 0x6a4
	bl _a036550
	bl _a032624
	mov	r1, r0
	ldr	r0, [pc, #152]	@ 0x32a74
	mov	r2, #1200	@ 0x4b0
	bl _a036774
	ldr	r0, [pc, #144]	@ 0x32a78
	bl _a037038
	ldr	r0, [pc, #140]	@ 0x32a7c
	bl _a03706C
	mov	r0, #3
	bl _a01F6D0
	mov	r0, #3
	bl _a01FDB8
	bl _a037010
	mov	r0, #3
	bl _a01F73C
	mov	r0, #4
	bl _a01F6D0
	mov	r0, #4
	bl _a01FDB8
	bl _a037044
	mov	r0, #4
	bl _a01F73C
	bl _a04D954
	ldr	r1, [pc, #8]	@ 0x32a3c
	str	r0, [r1, #8]
	pop	{r4, pc}
	addscs	lr, r5, r8, lsr #29
	addcs	r4, r3, r0, lsl #24
	addscs	lr, r5, r8, asr #29
	/* 32A44: @ <UNDEFINED> instruction: 0x201326bc */
	.word 0x201326BC
	eorscs	r2, fp, r0, ror #13
	/* 32A4C: @ <UNDEFINED> instruction: 0x2095eeb0 */
	.word 0x2095EEB0
	addcs	r5, r3, r8, ror #1
	stmda	r0, {sp, lr, pc}
	umullscs	lr, r5, r0, lr
	stmda	r0, {r0, r1, fp, sp, lr, pc}
	/* 32A60: @ <UNDEFINED> instruction: 0x2095eed8 */
	.word 0x2095EED8
	addscs	lr, r5, r0, ror #29
	/* 32A68: ldrshtcs	r2, [fp], -r4 */
	.word 0x203B26F4
	eorscs	r2, fp, r8, lsl #14
	stmda	r0, {r2, sp, lr, pc}
	stmda	r0, {r2, fp, sp, lr, pc}
	andscs	r2, r3, ip, ror r7
	andscs	r2, r3, r0, ror r8
	ldr	r1, [pc, #128]	@ 0x32b08
	ldrb	r0, [r1, r0]
	ldr	r1, [pc, #124]	@ 0x32b0c
	strh	r0, [r1]
	bx	lr

/* ---- f_032A94 @ 0x032A94 (32 B) ---- */
	.section .t032A94,"ax",%progbits
	.global _f032A94
_f032A94:
	push	{r3, lr}
	str	r3, [sp]
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #96]	@ 0x32b10
	bl _a05A884
	pop	{r3, pc}

/* ---- f_032AB4 @ 0x032AB4 (40 B) ---- */
	.section .t032AB4,"ax",%progbits
	.global _f032AB4
_f032AB4:
	push	{r3, lr}
	str	r3, [sp]
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #64]	@ 0x32b10
	bl _a05AA34
	pop	{r3, pc}
	ldr	r0, [pc, #52]	@ 0x32b10
	b _a05A860

/* ---- f_032ADC @ 0x032ADC (32 B) ---- */
	.section .t032ADC,"ax",%progbits
	.global _f032ADC
_f032ADC:
	push	{r4, lr}
	mov	r0, #0
	bl _a0126F0
	ldr	r1, [pc, #28]	@ 0x32b0c
	str	r0, [r1, #4]
	pop	{r4, lr}
	ldr	r0, [pc, #20]	@ 0x32b10
	b _a05AD08

/* ---- f_032AFC @ 0x032AFC (24 B) ---- */
	.section .t032AFC,"ax",%progbits
	.global _f032AFC
_f032AFC:
	ldr	r0, [pc, #8]	@ 0x32b0c
	ldr	r0, [r0, #4]
	bx	lr
	eorscs	r2, fp, ip, lsl r7
	addcs	r4, r3, r0, lsr #24
	addscs	lr, r5, r8, ror #29

/* ---- f_032B14 @ 0x032B14 (240 B) ---- */
	.section .t032B14,"ax",%progbits
	.global _f032B14
_f032B14:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r3
	mov	r7, r2
	mov	r6, r1
	mov	r5, r0
	bl _a016D94
	movs	r3, r0
	bne _a032BFC
	add	r0, r5, r5, lsl #4
	ldr	r1, [pc, #1872]	@ 0x33290
	add	r0, r0, r5, lsl #6
	cmp	r4, #0
	add	r0, r1, r0, lsl #2
	add	r1, r6, r6, lsl #3
	strb	r7, [r0, r1, lsl #2]!
	beq _a032BF4
	ldr	r1, [r4]
	ldr	r2, [r4, #4]
	ldr	ip, [r4, #8]
	str	r1, [r0, #8]
	add	r1, r0, #8
	str	r2, [r0, #12]
	str	ip, [r0, #16]
	str	r1, [r0, #4]
	ldr	r1, [r4]
	cmp	r1, #0
	beq _a032BA8
	ldrh	r2, [r1]
	strh	r2, [r0, #20]
	ldrh	r2, [r1, #2]
	strh	r2, [r0, #22]
	ldrh	r2, [r1, #4]
	strh	r2, [r0, #24]
	ldrh	r2, [r1, #6]
	add	r1, r0, #20
	strh	r2, [r0, #26]
	str	r1, [r0, #8]
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq _a032BD4
	ldrh	r2, [r1]
	strh	r2, [r0, #28]
	ldrh	r2, [r1, #2]
	strh	r2, [r0, #30]
	ldrh	r1, [r1, #4]
	strh	r1, [r0, #32]
	add	r1, r0, #28
	str	r1, [r0, #12]
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq _a032BFC
	ldrb	r1, [r1]
	strb	r1, [r0, #34]	@ 0x22
	add	r1, r0, #34	@ 0x22
	str	r1, [r0, #16]
	b _a032BFC
	mov	r1, #0
	str	r1, [r0, #4]
	mov	r0, r3
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_032C04 @ 0x032C04 (36 B) ---- */
	.section .t032C04,"ax",%progbits
	.global _f032C04
_f032C04:
	add	r2, r0, r0, lsl #4
	add	r3, r2, r0, lsl #6
	ldr	r2, [pc, #1660]	@ 0x33290
	add	ip, r2, r3, lsl #2
	add	r2, r1, r1, lsl #3
	add	r3, ip, r2, lsl #2
	ldrb	r2, [ip, r2, lsl #2]
	ldr	r3, [r3, #4]
	b _a016D94

/* ---- f_032C28 @ 0x032C28 (140 B) ---- */
	.section .t032C28,"ax",%progbits
	.global _f032C28
_f032C28:
	ldr	r3, [pc, #1632]	@ 0x33290
	add	r0, r0, r0, lsl #3
	add	r0, r3, r0, lsl #2
	ldrb	r3, [r0]
	cmp	r3, #1
	bne _a032CAC
	ldr	r0, [r0, #4]
	cmp	r0, #0
	beq _a032CAC
	ldr	r3, [r0, #4]
	cmp	r3, #0
	beq _a032CAC
	ldrb	r3, [r3, #3]
	cmp	r3, #0
	beq _a032CAC
	ldr	r0, [r0]
	cmp	r0, #0
	beq _a032CAC
	ldrh	r3, [r0, #4]
	cmp	r3, r1
	bhi _a032CAC
	ldrh	ip, [r0, #6]
	add	r3, r3, ip
	cmp	r1, r3
	bcs _a032CAC
	ldrh	r1, [r0]
	cmp	r2, r1
	bcc _a032CAC
	ldrh	r0, [r0, #2]
	add	r0, r0, r1
	cmp	r2, r0
	movcc	r0, #1
	bcc _a032CB0
	mov	r0, #0
	bx	lr

/* ---- f_032CB4 @ 0x032CB4 (120 B) ---- */
	.section .t032CB4,"ax",%progbits
	.global _f032CB4
_f032CB4:
	push	{r4, lr}
	mov	r2, #0
	sub	sp, sp, #32
	mov	r4, r0
	mov	r0, #800	@ 0x320
	mov	r3, sp
	strh	r2, [sp, #28]
	mov	r1, r4
	strh	r0, [sp, #30]
	mov	r0, #480	@ 0x1e0
	strh	r2, [sp, #24]
	strh	r2, [sp, #12]
	strh	r0, [sp, #26]
	add	r0, sp, #24
	strb	r2, [sp, #14]
	str	r0, [sp]
	add	r0, sp, #12
	strb	r2, [sp, #15]
	strb	r2, [sp, #16]
	str	r0, [sp, #4]
	mov	r0, r2
	str	r2, [sp, #8]
	bl _a032B14
	mov	r3, sp
	mov	r2, #0
	mov	r1, r4
	mov	r0, #1
	bl _a032B14
	add	sp, sp, #32
	pop	{r4, pc}

/* ---- f_032D2C @ 0x032D2C (128 B) ---- */
	.section .t032D2C,"ax",%progbits
	.global _f032D2C
_f032D2C:
	push	{r4, lr}
	mov	r2, #0
	sub	sp, sp, #32
	mov	r4, r0
	mov	r0, #800	@ 0x320
	mov	r3, sp
	strh	r2, [sp, #28]
	mov	r1, r4
	strh	r0, [sp, #30]
	mov	r0, #480	@ 0x1e0
	strh	r2, [sp, #24]
	strh	r2, [sp, #12]
	strh	r0, [sp, #26]
	add	r0, sp, #24
	strb	r2, [sp, #14]
	str	r0, [sp]
	mov	r0, #255	@ 0xff
	strb	r0, [sp, #15]
	add	r0, sp, #12
	strb	r2, [sp, #16]
	str	r0, [sp, #4]
	mov	r0, #0
	str	r2, [sp, #8]
	mov	r2, #1
	bl _a032B14
	mov	r2, #1
	mov	r3, sp
	mov	r1, r4
	mov	r0, r2
	bl _a032B14
	add	sp, sp, #32
	pop	{r4, pc}

/* ---- f_032DAC @ 0x032DAC (124 B) ---- */
	.section .t032DAC,"ax",%progbits
	.global _f032DAC
_f032DAC:
	push	{r4, lr}
	mov	r2, #0
	sub	sp, sp, #32
	mov	r4, r0
	mov	r0, #800	@ 0x320
	mov	r3, sp
	strh	r2, [sp, #28]
	mov	r1, r4
	strh	r0, [sp, #30]
	mov	r0, #480	@ 0x1e0
	strh	r2, [sp, #12]
	strh	r2, [sp, #24]
	strb	r2, [sp, #14]
	strh	r0, [sp, #26]
	add	r0, sp, #24
	str	r0, [sp]
	add	r0, sp, #12
	strb	r2, [sp, #15]
	strb	r2, [sp, #16]
	str	r0, [sp, #4]
	mov	r0, #0
	str	r2, [sp, #8]
	mov	r2, #1
	bl _a032B14
	mov	r2, #1
	mov	r3, sp
	mov	r1, r4
	mov	r0, r2
	bl _a032B14
	add	sp, sp, #32
	pop	{r4, pc}

/* ---- f_032E28 @ 0x032E28 (160 B) ---- */
	.section .t032E28,"ax",%progbits
	.global _f032E28
_f032E28:
	push	{r4, lr}
	movs	r2, r1
	sub	sp, sp, #32
	mov	r1, #0
	mov	r4, r0
	mov	r0, #800	@ 0x320
	strh	r1, [sp, #28]
	mov	r3, #2
	strh	r1, [sp, #24]
	strh	r0, [sp, #30]
	mov	r0, #480	@ 0x1e0
	strh	r0, [sp, #26]
	add	r0, sp, #24
	str	r0, [sp, #8]
	beq _a032E78
	mov	r0, #5
	strh	r0, [sp]
	strb	r3, [sp, #2]
	strb	r1, [sp, #3]
	b _a032E8C
	mvn	r0, #4
	strh	r0, [sp]
	mov	r0, #255	@ 0xff
	strb	r3, [sp, #2]
	strb	r0, [sp, #3]
	mov	r0, sp
	strb	r1, [sp, #4]
	add	r3, sp, #8
	strd	r0, [sp, #12]
	mov	r2, #1
	mov	r1, r4
	mov	r0, #0
	bl _a032B14
	mov	r2, #1
	add	r3, sp, #8
	mov	r1, r4
	mov	r0, r2
	bl _a032B14
	add	sp, sp, #32
	pop	{r4, pc}

/* ---- f_032EC8 @ 0x032EC8 (44 B) ---- */
	.section .t032EC8,"ax",%progbits
	.global _f032EC8
_f032EC8:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r1, r0
	mov	r0, #0
	bl _a016AF8
	strb	r0, [sp]
	mov	r1, r4
	mov	r0, #1
	bl _a016AF8
	strb	r0, [sp]
	pop	{r3, r4, r5, pc}

/* ---- f_032EF4 @ 0x032EF4 (84 B) ---- */
	.section .t032EF4,"ax",%progbits
	.global _f032EF4
_f032EF4:
	push	{r4, lr}
	cmp	r0, #3
	sub	sp, sp, #16
	mov	r4, r0
	moveq	r0, #2
	movne	r0, #3
	strb	r0, [sp, #4]
	add	r0, sp, #4
	str	r0, [sp]
	mov	r2, sp
	mov	r1, r4
	mov	r0, #0
	bl _a016AB4
	strb	r0, [sp, #8]
	mov	r2, sp
	mov	r1, r4
	mov	r0, #1
	bl _a016AB4
	strb	r0, [sp, #8]
	add	sp, sp, #16
	pop	{r4, pc}

/* ---- f_032F48 @ 0x032F48 (436 B) ---- */
	.section .t032F48,"ax",%progbits
	.global _f032F48
_f032F48:
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, [pc, #832]	@ 0x33294
	ldr	r0, [r4]
	bl _a031DAC
	ldr	r1, [pc, #824]	@ 0x33298
	add	r2, r1, #0
	str	r0, [r1]
	mov	r1, #4
	mov	r0, #0
	bl _a016A54
	ldr	r2, [pc, #800]	@ 0x33298
	mov	r1, #4
	mov	r0, #1
	bl _a016A54
	ldr	r0, [r4, #4]
	bl _a031DAC
	ldr	r1, [pc, #780]	@ 0x3329c
	add	r2, r1, #0
	str	r0, [r1]
	mov	r1, #5
	mov	r0, #0
	bl _a016A54
	ldr	r2, [pc, #756]	@ 0x3329c
	mov	r1, #5
	mov	r0, #1
	bl _a016A54
	ldr	r5, [pc, #744]	@ 0x332a0
	ldrh	r1, [r4, #8]
	ldrh	r0, [r5]
	eor	r0, r0, r1
	tst	r0, #512	@ 0x200
	/* 32FC4: blne	0x33d10 */
	.word 0x1B000351
	ldr	r0, [r5]
	ldr	r6, [pc, #720]	@ 0x332a4
	mov	r1, #1
	mov	r5, #3
	tst	r0, #32
	str	r0, [r4, #8]
	mov	r0, #2
	beq _a033044
	str	r5, [r4, #4]
	ldr	r2, [r4]
	cmp	r2, #1
	beq _a03301C
	str	r1, [r4]
	bl _a031DAC
	mov	r5, r0
	ldr	r0, [r4]
	bl _a031DAC
	mov	r2, r6
	mov	r1, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b _a05405C
	str	r0, [r4]
	mov	r0, #1
	bl _a031DAC
	mov	r5, r0
	ldr	r0, [r4]
	bl _a031DAC
	mov	r2, r6
	mov	r1, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b _a05405C
	ldr	r2, [r4]
	cmp	r2, #1
	beq _a0330A8
	mov	r0, #2
	str	r1, [r4]
	bl _a031DAC
	mov	r7, r0
	ldr	r0, [r4]
	bl _a031DAC
	mov	r2, r6
	mov	r1, r7
	bl _a036B4C
	ldr	r0, [r4, #4]
	cmp	r0, #3
	beq _a0330D0
	mov	r0, #4
	str	r5, [r4, #4]
	bl _a031DAC
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl _a031DAC
	mov	r2, r6
	mov	r1, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b _a05405C
	str	r0, [r4]
	mov	r0, #1
	bl _a031DAC
	mov	r7, r0
	ldr	r0, [r4]
	bl _a031DAC
	mov	r2, r6
	mov	r1, r7
	bl _a036B4C
	b _a033074
	mov	r0, #4
	str	r0, [r4, #4]
	mov	r0, #3
	bl _a031DAC
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl _a031DAC
	mov	r2, r6
	mov	r1, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b _a05405C

/* ---- f_0330FC @ 0x0330FC (316 B) ---- */
	.section .t0330FC,"ax",%progbits
	.global _f0330FC
_f0330FC:
	push	{r4, r5, r6, lr}
	cmp	r0, #0
	ldr	r5, [pc, #408]	@ 0x332a4
	ldr	r4, [pc, #388]	@ 0x33294
	beq _a033148
	ldr	r0, [r4, #4]
	cmp	r0, #3
	beq _a03320C
	mov	r0, #3
	str	r0, [r4, #4]
	mov	r0, #4
	bl _a031DAC
	mov	r6, r0
	ldr	r0, [r4, #4]
	bl _a031DAC
	mov	r2, r5
	mov	r1, r6
	pop	{r4, r5, r6, lr}
	b _a05405C
	ldr	r0, [r4]
	bl _a031DAC
	ldr	r1, [pc, #320]	@ 0x33298
	add	r2, r1, #0
	str	r0, [r1]
	mov	r1, #4
	mov	r0, #0
	bl _a016A54
	ldr	r2, [pc, #296]	@ 0x33298
	mov	r1, #4
	mov	r0, #1
	bl _a016A54
	ldr	r0, [r4, #4]
	bl _a031DAC
	ldr	r1, [pc, #276]	@ 0x3329c
	add	r2, r1, #0
	str	r0, [r1]
	mov	r1, #5
	mov	r0, #0
	bl _a016A54
	ldr	r2, [pc, #252]	@ 0x3329c
	mov	r1, #5
	mov	r0, #1
	bl _a016A54
	ldr	r0, [r4]
	cmp	r0, #1
	beq _a0331E0
	mov	r0, #1
	str	r0, [r4]
	mov	r0, #2
	bl _a031DAC
	mov	r6, r0
	ldr	r0, [r4]
	bl _a031DAC
	mov	r2, r5
	mov	r1, r6
	pop	{r4, r5, r6, lr}
	b _a036B4C
	mov	r0, #2
	str	r0, [r4]
	mov	r0, #1
	bl _a031DAC
	mov	r6, r0
	ldr	r0, [r4]
	bl _a031DAC
	mov	r2, r5
	mov	r1, r6
	pop	{r4, r5, r6, lr}
	b _a036B4C
	mov	r0, #4
	str	r0, [r4, #4]
	mov	r0, #3
	bl _a031DAC
	mov	r6, r0
	ldr	r0, [r4, #4]
	bl _a031DAC
	mov	r2, r5
	mov	r1, r6
	pop	{r4, r5, r6, lr}
	b _a05405C

/* ---- f_033238 @ 0x033238 (44 B) ---- */
	.section .t033238,"ax",%progbits
	.global _f033238
_f033238:
	push	{r4, lr}
	mov	r4, r0
	bl _a032F48
	ldr	r0, [pc, #72]	@ 0x33294
	ldr	r0, [r0, #4]
	bl _a031DAC
	mov	r1, r0
	mov	r0, r4
	pop	{r4, lr}
	ldr	r2, [pc, #64]	@ 0x332a4
	b _a05405C

/* ---- f_033264 @ 0x033264 (68 B) ---- */
	.section .t033264,"ax",%progbits
	.global _f033264
_f033264:
	push	{r4, lr}
	mov	r4, r0
	mov	r0, #5
	bl _a032D2C
	ldr	r0, [pc, #24]	@ 0x33294
	ldr	r0, [r0, #4]
	bl _a031DAC
	mov	r1, r4
	ldr	r2, [pc, #24]	@ 0x332a4
	pop	{r4, lr}
	b _a05405C
	addscs	pc, r5, r4, asr r0	@ <UNPREDICTABLE>
	addcs	r4, r3, r8, lsr #24
	addscs	lr, r5, r8, asr #28
	addscs	lr, r5, r8, asr lr
	addcs	r5, r3, r8, ror #1
	andeq	fp, fp, r0, lsl #16

/* ---- f_0332A8 @ 0x0332A8 (44 B) ---- */
	.section .t0332A8,"ax",%progbits
	.global _f0332A8
_f0332A8:
	push	{r4, lr}
	mov	r4, r0
	mov	r1, r0
	ldr	r0, [pc, #16]	@ 0x332cc
	bl _a057AB8
	mov	r1, r4
	ldr	r0, [pc, #8]	@ 0x332d0
	pop	{r4, lr}
	b _a057AB8
	subcs	r1, r7, r0, lsl #5
	subcs	r5, r7, r4, asr ip

/* ---- f_0332D4 @ 0x0332D4 (60 B) ---- */
	.section .t0332D4,"ax",%progbits
	.global _f0332D4
_f0332D4:
	cmp	r3, #0
	mov	ip, #0
	bxle	lr
	push	{r4, r5, r6}
	add	r4, r2, ip, lsl #1
	ldrb	r5, [r1, ip]
	add	ip, ip, #1
	ldrsh	r4, [r4]
	ldrb	r6, [r0, r4]
	cmp	r6, r5
	strbcc	r5, [r0, r4]
	cmp	ip, r3
	blt _a0332E4
	pop	{r4, r5, r6}
	bx	lr

/* ---- f_033310 @ 0x033310 (108 B) ---- */
	.section .t033310,"ax",%progbits
	.global _f033310
_f033310:
	push	{r4, r5, r6, r7}
	cmp	r2, #0
	ldrsh	ip, [r1]
	mov	r5, #0
	ldr	r4, [sp, #16]
	sub	r6, ip, #1
	ble _a033374
	add	ip, r1, r5, lsl #1
	ldrsh	ip, [ip]
	cmp	ip, r6
	ldrb	r6, [r3, r4]
	strbne	r6, [r0, ip]
	bne _a033360
	add	r7, r3, r4
	ldrb	r7, [r7, #-1]
	cmp	r6, r7
	strbcc	r7, [r0, ip]
	bcc _a033360
	cmp	r6, #0
	strbne	r6, [r0, ip]
	add	r5, r5, #1
	cmp	r5, r2
	mov	r6, ip
	add	r4, r4, #1
	blt _a03332C
	pop	{r4, r5, r6, r7}
	bx	lr

/* ---- f_03337C @ 0x03337C (20 B) ---- */
	.section .t03337C,"ax",%progbits
	.global _f03337C
_f03337C:
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #516]	@ 0x33594
	b _a063460

/* ---- f_033390 @ 0x033390 (20 B) ---- */
	.section .t033390,"ax",%progbits
	.global _f033390
_f033390:
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #500]	@ 0x33598
	b _a063460

/* ---- f_0333A4 @ 0x0333A4 (20 B) ---- */
	.section .t0333A4,"ax",%progbits
	.global _f0333A4
_f0333A4:
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #476]	@ 0x33594
	b _a063408

/* ---- f_0333B8 @ 0x0333B8 (20 B) ---- */
	.section .t0333B8,"ax",%progbits
	.global _f0333B8
_f0333B8:
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #460]	@ 0x33598
	b _a063408

/* ---- f_0333CC @ 0x0333CC (20 B) ---- */
	.section .t0333CC,"ax",%progbits
	.global _f0333CC
_f0333CC:
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #436]	@ 0x33594
	b _a063460

/* ---- f_0333E0 @ 0x0333E0 (32 B) ---- */
	.section .t0333E0,"ax",%progbits
	.global _f0333E0
_f0333E0:
	cmp	r0, #15
	bge _a0333FC
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #408]	@ 0x33594
	b _a063408
	bx	lr

/* ---- f_033400 @ 0x033400 (20 B) ---- */
	.section .t033400,"ax",%progbits
	.global _f033400
_f033400:
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #384]	@ 0x33594
	b _a062F3C

/* ---- f_033414 @ 0x033414 (20 B) ---- */
	.section .t033414,"ax",%progbits
	.global _f033414
_f033414:
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #368]	@ 0x33598
	b _a062F3C

/* ---- f_033428 @ 0x033428 (100 B) ---- */
	.section .t033428,"ax",%progbits
	.global _f033428
_f033428:
	push	{r4, r5, r6, r7}
	cmp	r3, #0
	ldrsh	ip, [r2]
	ldrb	r6, [r1]
	sub	r5, ip, #1
	mov	ip, #0
	ble _a033484
	add	r7, r5, #1
	add	r4, r2, ip, lsl #1
	ldrsh	r4, [r4]
	cmp	r4, r7
	ble _a03346C
	add	r5, r5, r0
	ldrb	r7, [r1, ip]
	add	r6, r6, r7
	lsr	r6, r6, #1
	strb	r6, [r5, #1]
	mov	r5, r4
	ldrb	r6, [r1, ip]
	add	ip, ip, #1
	cmp	ip, r3
	strb	r6, [r0, r4]
	blt _a033444
	pop	{r4, r5, r6, r7}
	bx	lr

/* ---- f_03348C @ 0x03348C (164 B) ---- */
	.section .t03348C,"ax",%progbits
	.global _f03348C
_f03348C:
	push	{r4, r5, r6, r7, r8}
	cmp	r3, #0
	ldrsh	ip, [r2]
	sub	r6, ip, #1
	ldrb	ip, [r1]
	bfi	r4, ip, #0, #8
	ldrb	ip, [r1, #1]
	bfi	r4, ip, #8, #8
	mov	ip, #0
	ble _a033528
	add	r7, r6, #1
	add	r5, r2, ip, lsl #1
	ldrsh	r5, [r5]
	cmp	r5, r7
	ble _a0334F8
	and	r7, r4, #255	@ 0xff
	ldrb	r8, [r1, ip, lsl #1]
	add	r6, r0, r6, lsl #1
	add	r7, r7, r8
	add	r8, r1, ip, lsl #1
	lsr	r7, r7, #1
	strb	r7, [r6, #2]
	ldrb	r8, [r8, #1]
	ubfx	r7, r4, #8, #8
	add	r7, r7, r8
	lsr	r7, r7, #1
	strb	r7, [r6, #3]
	add	r7, r1, ip, lsl #1
	add	r8, r0, r5, lsl #1
	add	ip, ip, #1
	ldrb	r6, [r7]
	cmp	ip, r3
	ldrb	r7, [r7, #1]
	bfi	r4, r6, #0, #8
	strb	r6, [r8]
	mov	r6, r5
	strb	r7, [r8, #1]
	bfi	r4, r7, #8, #8
	blt _a0334B4
	pop	{r4, r5, r6, r7, r8}
	bx	lr

/* ---- f_033530 @ 0x033530 (16 B) ---- */
	.section .t033530,"ax",%progbits
	.global _f033530
_f033530:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #92]	@ 0x3359c
	b _a062E8C

/* ---- f_033540 @ 0x033540 (16 B) ---- */
	.section .t033540,"ax",%progbits
	.global _f033540
_f033540:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #76]	@ 0x3359c
	b _a062DD8

/* ---- f_033550 @ 0x033550 (16 B) ---- */
	.section .t033550,"ax",%progbits
	.global _f033550
_f033550:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #60]	@ 0x3359c
	b _a062EE4

/* ---- f_033560 @ 0x033560 (8 B) ---- */
	.section .t033560,"ax",%progbits
	.global _f033560
_f033560:
	ldr	r1, [pc, #56]	@ 0x335a0
	ldr	r0, [pc, #40]	@ 0x33594

/* ---- f_033568 @ 0x033568 (64 B) ---- */
	.section .t033568,"ax",%progbits
	.global _f033568
_f033568:
	push	{r4, lr}
	bl _a062FD8
	ldr	r1, [pc, #40]	@ 0x335a0
	ldr	r0, [pc, #28]	@ 0x33598
	bl _a062FD8
	ldr	r3, [pc, #32]	@ 0x335a4
	pop	{r4, lr}
	ldr	r0, [pc, #16]	@ 0x3359c
	sub	r2, r3, #400	@ 0x190
	sub	r1, r3, #800	@ 0x320
	b _a062E38
	/* 33594: @ <UNDEFINED> instruction: 0x2095f2dc */
	.word 0x2095F2DC
	addscs	pc, r5, ip, lsl r3	@ <UNPREDICTABLE>
	addscs	pc, r5, ip, asr r3	@ <UNPREDICTABLE>
	eorscs	r2, fp, r2, lsr #14
	eorscs	lr, fp, r6, lsr #7

/* ---- f_0335A8 @ 0x0335A8 (4 B) ---- */
	.section .t0335A8,"ax",%progbits
	.global _f0335A8
_f0335A8:
	movw	r3, #10000	@ 0x2710

/* ---- f_0335AC @ 0x0335AC (52 B) ---- */
	.section .t0335AC,"ax",%progbits
	.global _f0335AC
_f0335AC:
	push	{r4, lr}
	mov	r4, r2
	mul	r0, r0, r3
	bl _a05435C
	mul	r0, r0, r4
	movw	r1, #9900	@ 0x26ac
	add	r0, r0, r1
	ldr	r1, [pc, #924]	@ 0x3396c
	smull	r1, r0, r1, r0
	asr	r1, r0, #12
	sub	r0, r1, r0, asr #31
	uxth	r0, r0
	pop	{r4, pc}

/* ---- f_0335E0 @ 0x0335E0 (168 B) ---- */
	.section .t0335E0,"ax",%progbits
	.global _f0335E0
_f0335E0:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	subs	r6, r0, #0
	mov	sl, r2
	mov	r4, #0
	ldr	r9, [sp, #56]	@ 0x38
	ble _a033680
	mov	r5, #0
	add	r0, r9, r4, lsl #1
	ldrh	r7, [r0]
	cmp	r7, #0
	addhi	fp, sl, r4, lsl #1
	bls _a033674
	ldrh	r0, [r9]
	mov	r2, r5
	mov	r1, r7
	sub	r0, r0, r5
	sub	r0, r0, #1
	mul	r8, r0, r6
	ldrh	r0, [fp]
	bl _a0335A8
	ldrh	r1, [sl]
	add	r2, r8, r4
	sub	r0, r1, r0
	ldr	r1, [sp, #4]
	sub	r0, r0, #1
	mla	r0, r0, r6, r4
	ldr	r1, [r1, #4]
	add	r0, r1, r0, lsl #1
	ldrh	r1, [r0]
	ldr	r0, [sp, #12]
	ldr	r0, [r0, #4]
	add	r0, r0, r2, lsl #1
	strh	r1, [r0]
	add	r0, r5, #1
	uxth	r5, r0
	cmp	r7, r5
	bhi _a033610
	add	r4, r4, #1
	cmp	r4, r6
	blt _a0335F8
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_033688 @ 0x033688 (28 B) ---- */
	.section .t033688,"ax",%progbits
	.global _f033688
_f033688:
	adds	r0, r0, r1
	movmi	r0, #0
	bmi _a0336A0
	cmp	r0, #255	@ 0xff
	movgt	r0, #255	@ 0xff
	andle	r0, r0, #255	@ 0xff
	bx	lr

/* ---- f_0336A4 @ 0x0336A4 (28 B) ---- */
	.section .t0336A4,"ax",%progbits
	.global _f0336A4
_f0336A4:
	push	{r3, lr}
	strh	r1, [sp]
	mov	r1, sp
	strh	r2, [sp, #2]
	mov	r2, r3
	bl _a033400
	pop	{r3, pc}

/* ---- f_0336C0 @ 0x0336C0 (44 B) ---- */
	.section .t0336C0,"ax",%progbits
	.global _f0336C0
_f0336C0:
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, #1
	mov	r2, sp
	mov	r1, r5
	mov	r0, r4
	bl _a033400
	add	r4, r4, #1
	cmp	r4, #30
	blt _a0336CC
	pop	{r3, r4, r5, pc}

/* ---- f_0336EC @ 0x0336EC (132 B) ---- */
	.section .t0336EC,"ax",%progbits
	.global _f0336EC
_f0336EC:
	push	{r4, r5, lr}
	mov	r2, #2
	sub	sp, sp, #12
	mov	r1, #4
	mov	r3, sp
	mov	r0, #1
	bl _a0336A4
	mov	r2, #2
	mov	r3, sp
	mov	r1, #4
	mov	r0, r2
	bl _a0336A4
	mov	r3, sp
	mov	r2, #2
	mov	r1, #784	@ 0x310
	mov	r0, #1
	bl _a0336A4
	mov	r2, #2
	mov	r3, sp
	mov	r1, #784	@ 0x310
	mov	r0, r2
	bl _a0336A4
	mov	r4, #0
	mov	r5, r4
	add	r0, sp, #4
	str	r5, [sp, #4]
	strh	r4, [sp, #4]
	bl _a0336C0
	add	r4, r4, #1
	cmp	r4, #800	@ 0x320
	blt _a03374C
	add	sp, sp, #12
	pop	{r4, r5, pc}

/* ---- f_033770 @ 0x033770 (8 B) ---- */
	.section .t033770,"ax",%progbits
	.global _f033770
_f033770:
	ldr	r1, [pc, #504]	@ 0x33970
	ldr	r0, [pc, #504]	@ 0x33974

/* ---- f_033778 @ 0x033778 (20 B) ---- */
	.section .t033778,"ax",%progbits
	.global _f033778
_f033778:
	push	{r4, lr}
	/* 3377C: blx	0x5419c */
	.word 0xFA008286
	pop	{r4, lr}
	ldr	r0, [pc, #488]	@ 0x33974
	b _a057598

/* ---- f_03378C @ 0x03378C (12 B) ---- */
	.section .t03378C,"ax",%progbits
	.global _f03378C
_f03378C:
	mov	r1, r0
	ldr	r0, [pc, #476]	@ 0x33974
	b _a056A00

/* ---- f_033798 @ 0x033798 (16 B) ---- */
	.section .t033798,"ax",%progbits
	.global _f033798
_f033798:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #460]	@ 0x33974
	b _a056BF0

/* ---- f_0337A8 @ 0x0337A8 (12 B) ---- */
	.section .t0337A8,"ax",%progbits
	.global _f0337A8
_f0337A8:
	mov	r1, r0
	ldr	r0, [pc, #448]	@ 0x33974
	b _a056B10

/* ---- f_0337B4 @ 0x0337B4 (12 B) ---- */
	.section .t0337B4,"ax",%progbits
	.global _f0337B4
_f0337B4:
	mov	r1, r0
	ldr	r0, [pc, #436]	@ 0x33974
	b _a056EB4

/* ---- f_0337C0 @ 0x0337C0 (12 B) ---- */
	.section .t0337C0,"ax",%progbits
	.global _f0337C0
_f0337C0:
	mov	r1, r0
	ldr	r0, [pc, #424]	@ 0x33974
	b _a056BE4

/* ---- f_0337CC @ 0x0337CC (8 B) ---- */
	.section .t0337CC,"ax",%progbits
	.global _f0337CC
_f0337CC:
	ldr	r0, [pc, #416]	@ 0x33974
	b _a056A84

/* ---- f_0337D4 @ 0x0337D4 (16 B) ---- */
	.section .t0337D4,"ax",%progbits
	.global _f0337D4
_f0337D4:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #400]	@ 0x33974
	b _a056CF4

/* ---- f_0337E4 @ 0x0337E4 (32 B) ---- */
	.section .t0337E4,"ax",%progbits
	.global _f0337E4
_f0337E4:
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #380]	@ 0x33974
	b _a05733C
	mov	r1, r0
	ldr	r0, [pc, #368]	@ 0x33974
	b _a0571F4

/* ---- f_033804 @ 0x033804 (16 B) ---- */
	.section .t033804,"ax",%progbits
	.global _f033804
_f033804:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #352]	@ 0x33974
	b _a057278

/* ---- f_033814 @ 0x033814 (16 B) ---- */
	.section .t033814,"ax",%progbits
	.global _f033814
_f033814:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #336]	@ 0x33974
	b _a0621D8

/* ---- f_033824 @ 0x033824 (20 B) ---- */
	.section .t033824,"ax",%progbits
	.global _f033824
_f033824:
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #316]	@ 0x33974
	b _a062284

/* ---- f_033838 @ 0x033838 (28 B) ---- */
	.section .t033838,"ax",%progbits
	.global _f033838
_f033838:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #300]	@ 0x33974
	mov	r3, #0
	b _a056F40
	ldr	r0, [pc, #288]	@ 0x33974
	b _a056F40

/* ---- f_033854 @ 0x033854 (44 B) ---- */
	.section .t033854,"ax",%progbits
	.global _f033854
_f033854:
	ldr	r1, [pc, #284]	@ 0x33978
	cmp	r0, #8
	beq _a033870
	cmp	r0, #9
	beq _a033878
	add	r0, r1, #16
	b _a0633B8
	add	r0, r1, #156	@ 0x9c
	b _a0633C0
	ldr	r0, [pc, #252]	@ 0x3397c
	b _a0633A0

/* ---- f_033880 @ 0x033880 (40 B) ---- */
	.section .t033880,"ax",%progbits
	.global _f033880
_f033880:
	push	{r3, lr}
	mov	ip, r1
	mov	r1, #0
	mov	r3, r2
	str	r1, [sp]
	mov	r1, r0
	ldr	r0, [pc, #212]	@ 0x33974
	mov	r2, ip
	bl _a062148
	pop	{r3, pc}

/* ---- f_0338A8 @ 0x0338A8 (28 B) ---- */
	.section .t0338A8,"ax",%progbits
	.global _f0338A8
_f0338A8:
	push	{r3, lr}
	mov	r1, r0
	ldr	r0, [pc, #188]	@ 0x33974
	ldr	ip, [sp, #8]
	str	ip, [sp]
	bl _a062148
	pop	{r3, pc}

/* ---- f_0338C4 @ 0x0338C4 (12 B) ---- */
	.section .t0338C4,"ax",%progbits
	.global _f0338C4
_f0338C4:
	mov	r1, r0
	ldr	r0, [pc, #164]	@ 0x33974
	b _a062130

/* ---- f_0338D0 @ 0x0338D0 (32 B) ---- */
	.section .t0338D0,"ax",%progbits
	.global _f0338D0
_f0338D0:
	mov	r1, r0
	ldr	r0, [pc, #152]	@ 0x33974
	mov	r2, #0
	b _a056FB8
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #132]	@ 0x33974
	b _a056FB8

/* ---- f_0338F0 @ 0x0338F0 (16 B) ---- */
	.section .t0338F0,"ax",%progbits
	.global _f0338F0
_f0338F0:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #116]	@ 0x33974
	b _a062210

/* ---- f_033900 @ 0x033900 (36 B) ---- */
	.section .t033900,"ax",%progbits
	.global _f033900
_f033900:
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	ldr	r0, [pc, #96]	@ 0x33974
	bl _a056BB8
	mov	r1, r4
	ldr	r0, [pc, #84]	@ 0x33974
	pop	{r4, lr}
	b _a05774C

/* ---- f_033924 @ 0x033924 (12 B) ---- */
	.section .t033924,"ax",%progbits
	.global _f033924
_f033924:
	mov	r1, r0
	ldr	r0, [pc, #68]	@ 0x33974
	b _a05774C

/* ---- f_033930 @ 0x033930 (12 B) ---- */
	.section .t033930,"ax",%progbits
	.global _f033930
_f033930:
	mov	r1, r0
	ldr	r0, [pc, #56]	@ 0x33974
	b _a057798

/* ---- f_03393C @ 0x03393C (12 B) ---- */
	.section .t03393C,"ax",%progbits
	.global _f03393C
_f03393C:
	mov	r1, r0
	ldr	r0, [pc, #44]	@ 0x33974
	b _a056EC0

/* ---- f_033948 @ 0x033948 (12 B) ---- */
	.section .t033948,"ax",%progbits
	.global _f033948
_f033948:
	mov	r1, r0
	ldr	r0, [pc, #32]	@ 0x33974
	b _a056BBC

/* ---- f_033954 @ 0x033954 (8 B) ---- */
	.section .t033954,"ax",%progbits
	.global _f033954
_f033954:
	ldr	r0, [pc, #24]	@ 0x33974
	b _a0577BC

/* ---- f_03395C @ 0x03395C (40 B) ---- */
	.section .t03395C,"ax",%progbits
	.global _f03395C
_f03395C:
	ldr	r0, [pc, #28]	@ 0x33980
	bx	lr
	ldr	r0, [pc, #8]	@ 0x33974
	b _a0577E4
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^
	andeq	r2, r8, r8, ror #24
	subcs	sl, r7, r8, lsr #12
	subcs	r5, r7, r4, asr ip
	subcs	r9, r7, ip, lsr r5
	subcs	r4, r8, r7, lsr #5

/* ---- f_033984 @ 0x033984 (88 B) ---- */
	.section .t033984,"ax",%progbits
	.global _f033984
_f033984:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r9, r3
	mov	r6, r2
	mov	r7, r1
	mov	r8, r0
	mov	r4, #0
	add	r0, r6, r4, lsl #1
	ldrh	r5, [r0]
	cmp	r5, #0
	bne _a0339C4
	mov	r0, r9
	uxth	r2, r8
	uxth	r1, r4
	bl _a032C28
	cmp	r0, #0
	beq _a0339CC
	add	r0, r7, r4, lsl #1
	strh	r5, [r0]
	add	r4, r4, #1
	cmp	r4, #800	@ 0x320
	blt _a03399C
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_0339DC @ 0x0339DC (76 B) ---- */
	.section .t0339DC,"ax",%progbits
	.global _f0339DC
_f0339DC:
	push	{r4, r5, r6, r7}
	mov	r2, #0
	mov	r5, #248	@ 0xf8
	mov	r6, #252	@ 0xfc
	add	r3, r0, r2, lsl #1
	add	ip, r2, r2, lsl #1
	add	r4, ip, r1
	add	r2, r2, #1
	ldrh	r3, [r3]
	cmp	r2, #800	@ 0x320
	and	r7, r5, r3, lsr #8
	strb	r7, [r4, #2]
	and	r7, r6, r3, lsr #3
	strb	r7, [r4, #1]
	lsl	r3, r3, #3
	strb	r3, [r1, ip]
	blt _a0339EC
	pop	{r4, r5, r6, r7}
	bx	lr

/* ---- f_033A28 @ 0x033A28 (216 B) ---- */
	.section .t033A28,"ax",%progbits
	.global _f033A28
_f033A28:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	sl, r0
	mov	r3, r0
	ldr	r0, [pc, #612]	@ 0x33ca0
	mov	r2, #54	@ 0x36
	mov	r1, #1
	bl _a0428C0
	cmp	r0, #0
	beq _a033AF8
	mov	r0, #0
	bl _a031DAC
	mov	r8, r0
	ldr	r0, [pc, #580]	@ 0x33ca4
	ldr	r0, [r0]
	bl _a032520
	mov	r7, r0
	ldr	r0, [pc, #568]	@ 0x33ca8
	ldr	r0, [r0]
	bl _a032520
	ldr	r9, [pc, #560]	@ 0x33cac
	mov	r6, r0
	movw	r4, #479	@ 0x1df
	mov	r2, #1600	@ 0x640
	add	r0, r4, r4, lsl #3
	add	r5, r0, r4, lsl #4
	ldr	r0, [pc, #536]	@ 0x33cac
	add	r1, r8, r5, lsl #6
	bl _a05405C
	ldr	r1, [pc, #524]	@ 0x33cac
	add	r2, r7, r5, lsl #6
	mov	r3, #4
	mov	r0, r4
	bl _a033984
	ldr	r1, [pc, #504]	@ 0x33cac
	add	r2, r6, r5, lsl #6
	mov	r3, #5
	mov	r0, r4
	bl _a033984
	ldr	r0, [pc, #484]	@ 0x33cac
	add	r1, r9, #1600	@ 0x640
	bl _a0339DC
	mov	r3, sl
	mov	r2, #2400	@ 0x960
	mov	r1, #1
	add	r0, r9, #1600	@ 0x640
	bl _a0428C0
	cmp	r0, #0
	beq _a033AF8
	subs	r4, r4, #1
	bpl _a033A80
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #1
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_033B00 @ 0x033B00 (528 B) ---- */
	.section .t033B00,"ax",%progbits
	.global _f033B00
_f033B00:
	push	{r4, lr}
	mov	r0, #73	@ 0x49
	sub	sp, sp, #112	@ 0x70
	add	r2, sp, #108	@ 0x6c
	add	r1, sp, #104	@ 0x68
	bl _a04AAC4
	cmp	r0, #0
	bne _a033C50
	ldr	r2, [sp, #108]	@ 0x6c
	ldr	r1, [sp, #104]	@ 0x68
	mov	r0, #0
	adds	r2, r2, r0
	adc	r0, r0, r1
	ldr	r1, [pc, #372]	@ 0x33cb0
	subs	r1, r2, r1
	sbcs	r0, r0, #0
	bcc _a033C50
	ldr	r0, [pc, #360]	@ 0x33cb4
	ldrb	r0, [r0]
	cmp	r0, #122	@ 0x7a
	beq _a033C58
	bl _a02FDF8
	mov	r0, #0
	bl _a0330FC
	mvn	r0, #0
	bl _a0514D4
	add	r0, pc, #328	@ 0x148
	bl _a04B654
	cmp	r0, #0
	beq _a033C60
	bl _a04B6FC
	add	r1, sp, #100	@ 0x64
	add	r0, sp, #96	@ 0x60
	add	r3, sp, #92	@ 0x5c
	add	r2, sp, #88	@ 0x58
	strd	r0, [sp]
	add	r1, sp, #84	@ 0x54
	add	r0, sp, #80	@ 0x50
	bl _a01481C
	ldrb	r0, [sp, #100]	@ 0x64
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r1, r1, r0, lsl #1
	ldrb	r0, [sp, #96]	@ 0x60
	and	r2, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r2, r2, r0, lsl #1
	ldrb	r0, [sp, #92]	@ 0x5c
	str	r1, [sp, #12]
	and	r3, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r3, r3, r0, lsl #1
	ldrb	r0, [sp, #88]	@ 0x58
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	and	ip, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r0, ip, r0, lsl #1
	str	r0, [sp]
	ldrb	r0, [sp, #84]	@ 0x54
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r3, r1, r0, lsl #1
	ldrb	r0, [sp, #80]	@ 0x50
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r2, r1, r0, lsl #1
	add	r1, pc, #160	@ 0xa0
	add	r0, sp, #16
	/* 33C2C: blx	0x538e4 */
	.word 0xFA007F2C
	add	r1, pc, #200	@ 0xc8
	add	r0, sp, #16
	bl _a040D00
	movs	r4, r0
	beq _a033C50
	bl _a033A28
	mov	r0, r4
	bl _a041234
	mov	r0, #1
	bl _a0330FC
	add	sp, sp, #112	@ 0x70
	pop	{r4, pc}
	add	r0, pc, #156	@ 0x9c
	bl _a04B654
	cmp	r0, #0
	beq _a033C8C
	bl _a04B6FC
	add	r0, pc, #60	@ 0x3c
	bl _a04B130
	cmp	r0, #0
	beq _a033B7C
	bl _a04CBA0
	b _a033C50
	add	r0, pc, #112	@ 0x70
	bl _a04B130
	cmp	r0, #0
	bne _a033C84
	b _a033C74
	addcs	r4, r3, r4, lsr ip
	addcs	r4, r3, r8, lsr #24
	addcs	r4, r3, ip, lsr #24
	addscs	pc, r5, r0, lsl #13
	andseq	r9, r1, r6, lsr r4
	addscs	ip, r5, r2, ror #22
	ldrbmi	r3, [ip], -r9, asr #20
	/* 33CBC: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	/* 33CC0: cmpvs	r3, r0, lsr ip */
	.word 0x61435C30
	rsbsvc	r7, r5, #112, 8	@ 0x70000000
	andeq	r0, r0, r5, rrx
	ldrbmi	r3, [ip], -r9, asr #20
	/* 33CD0: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	/* 33CD4: cmpvs	r3, r0, lsr ip */
	.word 0x61435C30
	rsbsvc	r7, r5, #112, 8	@ 0x70000000
	eorscc	r5, r2, r5, ror #24
	ldrtvs	r3, [r2], #-37	@ 0xffffffdb
	ldrtvs	r3, [r2], #-37	@ 0xffffffdb
	ldrtvs	r3, [r2], #-37	@ 0xffffffdb
	eorscc	r2, r0, #398458880	@ 0x17c00000
	eorscc	r2, r0, #100, 10	@ 0x19000000
	eorscc	r2, r0, #100, 10	@ 0x19000000
	stclvs	14, cr2, [r2, #-400]!	@ 0xfffffe70
	andeq	r0, r0, r0, ror r0
	andeq	r0, r0, r7, ror r0
	ldrbmi	r3, [ip], -r9, asr #20
	/* 33D08: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	andeq	r0, r0, r0, lsr r0

/* ---- f_033D10 @ 0x033D10 (292 B) ---- */
	.section .t033D10,"ax",%progbits
	.global _f033D10
_f033D10:
	push	{r4, r5, lr}
	sub	sp, sp, #108	@ 0x6c
	add	r1, sp, #100	@ 0x64
	add	r0, sp, #96	@ 0x60
	add	r3, sp, #92	@ 0x5c
	add	r2, sp, #88	@ 0x58
	strd	r0, [sp]
	add	r1, sp, #84	@ 0x54
	add	r0, sp, #80	@ 0x50
	bl _a01481C
	ldrb	r0, [sp, #100]	@ 0x64
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r1, r1, r0, lsl #1
	ldrb	r0, [sp, #96]	@ 0x60
	and	r2, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r2, r2, r0, lsl #1
	ldrb	r0, [sp, #92]	@ 0x5c
	str	r1, [sp, #12]
	and	r3, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r3, r3, r0, lsl #1
	ldrb	r0, [sp, #88]	@ 0x58
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	and	ip, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r0, ip, r0, lsl #1
	str	r0, [sp]
	ldrb	r0, [sp, #84]	@ 0x54
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r3, r1, r0, lsl #1
	ldrb	r0, [sp, #80]	@ 0x50
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r2, r1, r0, lsl #1
	add	r1, pc, #72	@ 0x48
	add	r0, sp, #16
	/* 33DC8: blx	0x538e4 */
	.word 0xFA007EC5
	mov	r4, #2
	sub	r1, pc, #216	@ 0xd8
	add	r0, sp, #16
	bl _a040D00
	movs	r5, r0
	beq _a033DF8
	bl _a033A28
	mov	r0, r5
	bl _a041234
	add	sp, sp, #108	@ 0x6c
	pop	{r4, r5, pc}
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	subs	r4, r4, #1
	bcs _a033DD0
	add	sp, sp, #108	@ 0x6c
	pop	{r4, r5, pc}
	subscc	r3, ip, #299008	@ 0x49000
	eorscc	r2, r0, #48, 10	@ 0xc000000
	eorscc	r2, r0, #100, 10	@ 0x19000000
	eorscc	r2, r0, #100, 10	@ 0x19000000
	eorcc	r5, r5, r4, ror #30
	eorcc	r6, r5, r2, lsr r4
	eorcc	r6, r5, r2, lsr r4
	eorvs	r6, lr, #838860800	@ 0x32000000
	andeq	r7, r0, sp, rrx

/* ---- f_033E34 @ 0x033E34 (12 B) ---- */
	.section .t033E34,"ax",%progbits
	.global _f033E34
_f033E34:
	mov	r1, r0
	ldr	r0, [pc, #144]	@ 0x33ed0
	b _a060B94

/* ---- f_033E40 @ 0x033E40 (12 B) ---- */
	.section .t033E40,"ax",%progbits
	.global _f033E40
_f033E40:
	mov	r1, r0
	ldr	r0, [pc, #132]	@ 0x33ed0
	b _a0607C8

/* ---- f_033E4C @ 0x033E4C (12 B) ---- */
	.section .t033E4C,"ax",%progbits
	.global _f033E4C
_f033E4C:
	mov	r1, r0
	ldr	r0, [pc, #120]	@ 0x33ed0
	b _a05FF7C

/* ---- f_033E58 @ 0x033E58 (12 B) ---- */
	.section .t033E58,"ax",%progbits
	.global _f033E58
_f033E58:
	mov	r1, r0
	ldr	r0, [pc, #108]	@ 0x33ed0
	b _a060244

/* ---- f_033E64 @ 0x033E64 (12 B) ---- */
	.section .t033E64,"ax",%progbits
	.global _f033E64
_f033E64:
	mov	r1, r0
	ldr	r0, [pc, #96]	@ 0x33ed0
	b _a05FBCC

/* ---- f_033E70 @ 0x033E70 (12 B) ---- */
	.section .t033E70,"ax",%progbits
	.global _f033E70
_f033E70:
	mov	r1, r0
	ldr	r0, [pc, #84]	@ 0x33ed0
	b _a05FAEC

/* ---- f_033E7C @ 0x033E7C (12 B) ---- */
	.section .t033E7C,"ax",%progbits
	.global _f033E7C
_f033E7C:
	mov	r1, r0
	ldr	r0, [pc, #72]	@ 0x33ed0
	b _a060F0C

/* ---- f_033E88 @ 0x033E88 (12 B) ---- */
	.section .t033E88,"ax",%progbits
	.global _f033E88
_f033E88:
	mov	r1, r0
	ldr	r0, [pc, #60]	@ 0x33ed0
	b _a05FCA8

/* ---- f_033E94 @ 0x033E94 (12 B) ---- */
	.section .t033E94,"ax",%progbits
	.global _f033E94
_f033E94:
	mov	r1, r0
	ldr	r0, [pc, #48]	@ 0x33ed0
	b _a061160

/* ---- f_033EA0 @ 0x033EA0 (12 B) ---- */
	.section .t033EA0,"ax",%progbits
	.global _f033EA0
_f033EA0:
	mov	r1, r0
	ldr	r0, [pc, #36]	@ 0x33ed0
	b _a061310

/* ---- f_033EAC @ 0x033EAC (12 B) ---- */
	.section .t033EAC,"ax",%progbits
	.global _f033EAC
_f033EAC:
	mov	r1, r0
	ldr	r0, [pc, #24]	@ 0x33ed0
	b _a0603E8

/* ---- f_033EB8 @ 0x033EB8 (12 B) ---- */
	.section .t033EB8,"ax",%progbits
	.global _f033EB8
_f033EB8:
	mov	r1, r0
	ldr	r0, [pc, #12]	@ 0x33ed0
	b _a060548

/* ---- f_033EC4 @ 0x033EC4 (16 B) ---- */
	.section .t033EC4,"ax",%progbits
	.global _f033EC4
_f033EC4:
	mov	r1, r0
	ldr	r0, [pc]	@ 0x33ed0
	b _a061530
	addscs	r0, r6, r0, lsr #12

/* ---- f_033ED4 @ 0x033ED4 (40 B) ---- */
	.section .t033ED4,"ax",%progbits
	.global _f033ED4
_f033ED4:
	cmp	r0, #4
	movle	r0, #0
	bxle	lr
	cmp	r0, #240	@ 0xf0
	movge	r0, #180	@ 0xb4
	bxge	lr
	sub	r0, r0, #4
	mov	r2, #236	@ 0xec
	ldr	r1, [pc, #924]	@ 0x34298
	mov	r3, #0

/* ---- f_033EFC @ 0x033EFC (64 B) ---- */
	.section .t033EFC,"ax",%progbits
	.global _f033EFC
_f033EFC:
	push	{r4, lr}
	smull	r0, r1, r0, r1
	bl _a053860
	bl _a0348C8
	mov	r2, #179	@ 0xb3
	mov	r1, r0
	asr	r3, r0, #31
	mov	ip, #0
	umull	r0, r4, r1, r2
	mla	r2, r3, r2, r4
	mov	r3, ip
	mla	r1, r1, ip, r2
	ldr	r2, [pc, #872]	@ 0x3429c
	bl _a053860
	adds	r0, r0, #1
	pop	{r4, pc}

/* ---- f_033F3C @ 0x033F3C (60 B) ---- */
	.section .t033F3C,"ax",%progbits
	.global _f033F3C
_f033F3C:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #36	@ 0x24
	mov	r0, sp
	bl _a012648
	ldr	r2, [pc, #844]	@ 0x342a0
	ldr	r3, [pc, #844]	@ 0x342a4
	ldr	r1, [sp]
	ldrh	r0, [r2, #4]
	add	r3, r3, r0, lsl #1
	add	r0, r0, #1
	and	r0, r0, #31
	strh	r1, [r3]
	strh	r0, [r2, #4]
	add	sp, sp, #36	@ 0x24
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_033F78 @ 0x033F78 (56 B) ---- */
	.section .t033F78,"ax",%progbits
	.global _f033F78
_f033F78:
	ldr	r3, [pc, #800]	@ 0x342a0
	asr	r1, r0, #31
	add	r0, r0, r1, lsr #27
	ldr	r1, [r3, #24]
	asr	r0, r0, #5
	cmn	r1, #1
	streq	r0, [r3, #24]
	ldr	r1, [r3, #24]
	sub	r2, r1, r0
	add	r2, r2, #9
	cmp	r2, #19
	movcc	r0, r1
	strcs	r0, [r3, #24]
	bx	lr

/* ---- f_033FB0 @ 0x033FB0 (60 B) ---- */
	.section .t033FB0,"ax",%progbits
	.global _f033FB0
_f033FB0:
	push	{r4, lr}
	mov	r4, r0
	ldr	r2, [pc, #740]	@ 0x342a4
	mov	r0, #0
	mov	r1, r0
	add	r3, r2, r1, lsl #1
	add	r1, r1, #1
	cmp	r1, #32
	ldrh	r3, [r3]
	add	r0, r0, r3
	blt _a033FC4
	bl _a033F78
	asr	r0, r0, #4
	str	r0, [r4]
	pop	{r4, pc}

/* ---- f_033FEC @ 0x033FEC (508 B) ---- */
	.section .t033FEC,"ax",%progbits
	.global _f033FEC
_f033FEC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	ldr	r0, [pc, #688]	@ 0x342a8
	sub	sp, sp, #8
	ldr	r0, [r0]
	bl _a031DAC
	mov	r5, r0
	add	r0, sp, #4
	bl _a033FB0
	ldr	r0, [sp, #4]
	bl _a033ED4
	ldr	r6, [pc, #644]	@ 0x342a0
	ldr	r3, [pc, #652]	@ 0x342ac
	ldr	r4, [r6, #28]
	cmp	r4, r0
	ble _a034170
	sub	r2, r4, r0
	cmp	r2, #1
	mov	r1, #0
	beq _a034054
	mov	r1, #1
	str	r1, [r6, #32]
	sub	r1, r0, r4
	smull	r2, r1, r3, r1
	subs	r1, r1, r1, asr #31
	beq _a03406C
	b _a034070
	ldr	r2, [r6, #32]
	cmp	r2, #0
	beq _a03406C
	sub	r2, r2, #1
	str	r2, [r6, #32]
	b _a034070
	mvn	r1, #0
	add	r4, r4, r1
	cmp	r4, r0
	bge _a034080
	mov	r4, r0
	cmp	r4, #180	@ 0xb4
	movge	r4, #180	@ 0xb4
	bge _a034094
	cmp	r4, #0
	movlt	r4, #0
	ldr	r8, [pc, #532]	@ 0x342b0
	mov	r0, #80	@ 0x50
	str	r4, [r6, #28]
	str	r0, [sp]
	mov	r3, #280	@ 0x118
	mov	r0, r5
	ldrh	r2, [r8]
	ldrh	r1, [r8, #2]
	bl _a034A8C
	mov	r0, #17
	add	r7, r8, #4
	str	r0, [sp]
	mov	r3, #64	@ 0x40
	ldrh	r2, [r7]
	mov	r0, r5
	ldrh	r1, [r7, #2]
	bl _a034A8C
	ldrh	r2, [r8]
	add	r9, r8, #50	@ 0x32
	ldrh	r1, [r8, #2]
	mov	r0, r5
	ldr	r3, [r9, r4, lsl #2]
	bl _a034DA0
	ldr	r0, [r6, #20]
	cmp	r0, r4
	bge _a034108
	str	r4, [r6, #20]
	ldrh	r0, [r6]
	strh	r0, [r6, #2]
	mov	sl, #0
	ldrh	r0, [r6, #2]
	cmp	r0, #0
	streq	sl, [r6, #20]
	beq _a034148
	ldr	r0, [r6, #20]
	ldrh	r2, [r8]
	ldrh	r1, [r8, #2]
	ldr	r3, [r9, r0, lsl #2]
	mov	r0, r5
	bl _a034DA0
	ldrh	r0, [r6, #2]
	cmp	r0, #33	@ 0x21
	subcs	r0, r0, #33	@ 0x21
	strhcs	r0, [r6, #2]
	strhcc	sl, [r6, #2]
	ldr	r0, [pc, #356]	@ 0x342b4
	ldrb	r0, [r0, #7]
	and	r0, r0, #48	@ 0x30
	cmp	r0, #16
	ldreq	r3, [pc, #344]	@ 0x342b8
	beq _a034194
	cmp	r0, #32
	ldreq	r3, [pc, #336]	@ 0x342bc
	beq _a034194
	b _a0341AC
	bge _a034080
	sub	r1, r0, r4
	smull	r2, r1, r3, r1
	subs	r1, r1, r1, asr #31
	addeq	r4, r4, #1
	addne	r4, r4, r1
	cmp	r4, r0
	ble _a034080
	b _a03407C
	cmp	r3, #0
	beq _a0341AC
	mov	r0, r5
	ldrh	r2, [r7]
	ldrh	r1, [r7, #2]
	bl _a034DA0
	ldr	r0, [pc, #268]	@ 0x342c0
	ldrb	r0, [r0]
	tst	r0, #1
	beq _a0341E0
	ldr	r0, [pc, #256]	@ 0x342c4
	ldr	r0, [r0]
	bl _a031DAC
	mov	r1, #100	@ 0x64
	mov	r3, #70	@ 0x46
	str	r1, [sp]
	mov	r2, #3
	mov	r1, r4
	bl _a0350E4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_0341E8 @ 0x0341E8 (232 B) ---- */
	.section .t0341E8,"ax",%progbits
	.global _f0341E8
_f0341E8:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #12
	mov	r7, r2
	mov	r5, r1
	mov	r0, #0
	bl _a031DAC
	mov	r6, r0
	cmp	r7, #0
	ldrb	r0, [r4, #11]
	and	r4, r0, #7
	ldrb	r0, [r5, #11]
	and	r0, r0, #7
	cmpeq	r4, r0
	beq _a034290
	mov	r1, #80	@ 0x50
	mov	r0, #280	@ 0x118
	cmp	r4, #6
	mov	r3, #0
	strd	r0, [sp]
	movcs	r4, #5
	mov	r2, #10
	mov	r1, r3
	mov	r0, r6
	bl _a034B28
	mov	r0, #0
	bl _a0325EC
	ldr	r3, [pc, #108]	@ 0x342c8
	mov	r2, #0
	mov	r1, #10
	mov	r0, r6
	bl _a034DA0
	ldr	r0, [pc, #92]	@ 0x342cc
	ldr	r3, [r0, r4, lsl #2]
	sub	r0, r0, #30
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	mov	r0, r6
	bl _a034DA0
	ldr	r1, [pc, #20]	@ 0x342a0
	mov	r0, #0
	strh	r0, [r1]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}
	addseq	r9, r8, r0, lsl #13
	andeq	r4, pc, r0, asr #4
	umullcs	r4, r3, r0, ip
	addscs	r0, r6, r4, ror #25
	addcs	r4, r3, r8, lsr #24
	ldrbpl	r5, [r5, #-1366]	@ 0xfffffaaa
	umullcs	r4, r3, sl, ip
	addscs	ip, r5, r2, ror #22
	eorscs	sl, pc, r0, lsl r1	@ <UNPREDICTABLE>
	eorscs	sl, pc, r0, lsr #2
	addcs	r5, r3, r8, ror #1
	addcs	r4, r3, ip, lsr #24
	eorscs	sl, pc, r0, lsl #2
	/* 342CC: @ <UNDEFINED> instruction: 0x20834cb4 */
	.word 0x20834CB4

/* ---- f_0342D0 @ 0x0342D0 (100 B) ---- */
	.section .t0342D0,"ax",%progbits
	.global _f0342D0
_f0342D0:
	push	{r4, lr}
	ldr	r2, [pc, #732]	@ 0x345b8
	sub	sp, sp, #16
	ldr	r0, [r2, #28]
	ldr	r1, [r2, #32]
	ldr	r2, [r2, #36]	@ 0x24
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04E07C
	cmp	r0, #0
	ble _a03432C
	ldr	r4, [pc, #688]	@ 0x345bc
	ldr	r1, [pc, #680]	@ 0x345b8
	str	r0, [r4, #4]
	mov	r0, #0
	bl _a04F174
	cmp	r0, #0
	ble _a03432C
	mov	r1, #0
	str	r0, [r4, #8]
	bl _a050700
	add	sp, sp, #16
	pop	{r4, pc}

/* ---- f_034334 @ 0x034334 (364 B) ---- */
	.section .t034334,"ax",%progbits
	.global _f034334
_f034334:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r0
	sub	sp, sp, #3024	@ 0xbd0
	mov	sl, r1
	add	r5, sp, #2048	@ 0x800
	mov	r3, r1
	add	r5, r5, #964	@ 0x3c4
	mov	r2, #1
	mov	r1, #3
	mov	r0, r5
	bl _a041C9C
	cmp	r0, #1
	mvnlt	r0, #0
	blt _a034420
	mov	r4, #0
	mov	r0, r5
	strb	r4, [sp, #3015]	@ 0xbc7
	/* 34378: blx	0x53cac */
	.word 0xFA007E4B
	lsl	r5, r0, #16
	add	r8, sp, #2048	@ 0x800
	add	r8, r8, #968	@ 0x3c8
	lsrs	r5, r5, #16
	strh	r5, [r6, #2]
	beq _a0343FC
	mov	r2, #1
	mov	r3, sl
	mov	r1, r2
	mov	r0, r8
	bl _a041C9C
	mov	r7, sp
	add	r1, r5, r5, lsl #1
	mov	r3, sl
	mov	r2, #1
	mov	r0, r7
	bl _a041C9C
	add	r9, sp, #2048	@ 0x800
	mov	r3, sl
	add	r9, r9, #956	@ 0x3bc
	mov	r2, #1
	mov	r1, #4
	mov	r0, r9
	bl _a041C9C
	strb	r4, [sp, #3008]	@ 0xbc0
	mov	r0, r9
	/* 343E4: blx	0x53cac */
	.word 0xFA007E30
	lsl	r0, r0, #16
	lsrs	r0, r0, #16
	strh	r0, [r6]
	beq _a034428
	b _a034430
	mov	r2, #1
	mov	r3, sl
	mov	r1, r2
	mov	r0, r8
	bl _a041C9C
	ldrb	r1, [sp, #3016]	@ 0xbc8
	cmp	r1, #10
	bne _a0343FC
	mov	r0, #0
	add	sp, sp, #3024	@ 0xbd0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #1000	@ 0x3e8
	strh	r0, [r6]
	cmp	r5, #0
	addgt	r9, sp, #2048	@ 0x800
	strb	r4, [sp, #3002]	@ 0xbba
	mov	r4, #0
	addgt	r9, r9, #952	@ 0x3b8
	ble _a034480
	add	r0, r4, r4, lsl #1
	mov	r2, #16
	ldrb	r1, [r0, r7]!
	strb	r1, [sp, #3000]	@ 0xbb8
	mov	r1, #0
	ldrb	r0, [r0, #1]
	strb	r0, [sp, #3001]	@ 0xbb9
	mov	r0, r9
	bl _a04D608
	add	r1, r6, r4
	add	r4, r4, #1
	cmp	r5, r4
	strb	r0, [r1, #4]
	bgt _a034448
	mov	r2, #1
	mov	r3, sl
	mov	r1, r2
	mov	r0, r8
	bl _a041C9C
	add	sp, sp, #3024	@ 0xbd0
	mov	r0, #1
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_0344A0 @ 0x0344A0 (348 B) ---- */
	.section .t0344A0,"ax",%progbits
	.global _f0344A0
_f0344A0:
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #3072	@ 0xc00
	sub	sp, sp, #564	@ 0x234
	bl _a004094
	cmp	r0, #0
	beq _a0345AC
	add	r4, sp, #3072	@ 0xc00
	add	r0, pc, #252	@ 0xfc
	add	r4, r4, #508	@ 0x1fc
	str	r0, [sp]
	add	r3, pc, #256	@ 0x100
	add	r2, pc, #280	@ 0x118
	mov	r1, #50	@ 0x32
	mov	r0, r4
	/* 344D8: blx	0x5390c */
	.word 0xFA007D0B
	add	r1, pc, #272	@ 0x110
	mov	r0, r4
	bl _a040D00
	movs	r9, r0
	beq _a0345AC
	add	r5, sp, #4
	ldr	r7, [pc, #252]	@ 0x345f8
	add	r6, sp, #3008	@ 0xbc0
	sub	r8, r7, #12
	movw	r1, #3000	@ 0xbb8
	add	r0, r5, #4
	/* 34508: blx	0x5419c */
	.word 0xFA007F23
	mov	r1, r9
	mov	r0, r5
	bl _a034334
	cmn	r0, #1
	beq _a0345A0
	cmp	r0, #1
	bne _a034594
	mov	r1, #572	@ 0x23c
	ldrb	r4, [sp, #8]
	mov	r0, r6
	/* 34534: blx	0x5419c */
	.word 0xFA007F18
	mov	r0, #0
	add	r1, r0, r0, lsl #1
	ldrb	r1, [r7, r1, lsl #2]
	cmp	r1, r4
	bne _a034560
	add	r1, r5, #4
	ldrh	r2, [sp, #6]
	mov	r0, r6
	bl _a0541EC
	b _a03456C
	add	r0, r0, #1
	cmp	r0, #25
	bcc _a03453C
	ldrb	r0, [sp, #3008]	@ 0xbc0
	cmp	r0, #0
	beq _a034580
	mov	r0, r6
	bl _a0152F8
	ldrh	r0, [sp, #4]
	movw	r1, #52429	@ 0xcccd
	mul	r0, r0, r1
	lsr	r0, r0, #19
	bl _a04F7C0
	ldrb	r0, [r8, #1]
	cmp	r0, #2
	bne _a034500
	mov	r0, r9
	bl _a041234
	mov	r0, #1
	add	sp, sp, #3072	@ 0xc00
	add	sp, sp, #564	@ 0x234
	pop	{r4, r5, r6, r7, r8, r9, pc}
	strhcs	r4, [r2], #-180	@ 0xffffff4c
	addcs	r4, r3, r0, lsr #31
	strbmi	r4, [lr], #-1363	@ 0xfffffaad
	strbmi	r4, [sp], #-863	@ 0xfffffca1
	ldrbpl	r5, [r8], #-1070	@ 0xfffffbd2
	andeq	r0, r0, r0
	ldrbmi	r3, [ip], -r9, asr #20
	/* 345D4: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	strbmi	r5, [r4, #-3120]	@ 0xfffff3d0
	svcpl	0x00475542
	/* 345E0: @ <UNDEFINED> instruction: 0x56434552 */
	.word 0x56434552
	strbmi	r4, [sp], #-863	@ 0xfffffca1
	andeq	r0, r0, r0
	ldrbcs	r7, [ip, #-805]	@ 0xfffffcdb
	andeq	r0, r0, r3, ror r0
	andeq	r0, r0, r2, ror r0
	addcs	r4, r3, ip, lsr #31

/* ---- f_0345FC @ 0x0345FC (96 B) ---- */
	.section .t0345FC,"ax",%progbits
	.global _f0345FC
_f0345FC:
	push	{r4, r5, r6, r7, lr}
	mov	r5, #2
	ldr	r4, [pc, #-80]	@ 0x345bc
	sub	sp, sp, #12
	mvn	r6, #0
	mov	r7, #1
	strb	r5, [r4, #1]
	add	r3, sp, #4
	str	r6, [sp]
	mov	r2, #5
	ldr	r0, [r4, #4]
	movw	r1, #65535	@ 0xffff
	bl _a051864
	cmp	r0, #0
	bne _a034654
	ldr	r0, [sp, #4]
	cmp	r0, #1
	bne _a034618
	strb	r7, [r4, #1]
	bl _a0344A0
	strb	r5, [r4, #1]
	b _a034618
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}

/* ---- f_03465C @ 0x03465C (16 B) ---- */
	.section .t03465C,"ax",%progbits
	.global _f03465C
_f03465C:
	ldr	r0, [pc, #-168]	@ 0x345bc
	mov	r1, #1
	ldr	r0, [r0, #4]
	b _a04FF80

/* ---- f_03466C @ 0x03466C (16 B) ---- */
	.section .t03466C,"ax",%progbits
	.global _f03466C
_f03466C:
	ldr	r1, [pc, #-184]	@ 0x345bc
	mov	r0, #2
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_03467C @ 0x03467C (12 B) ---- */
	.section .t03467C,"ax",%progbits
	.global _f03467C
_f03467C:
	ldr	r0, [pc, #-200]	@ 0x345bc
	ldrb	r0, [r0, #1]
	bx	lr

/* ---- f_034688 @ 0x034688 (304 B) ---- */
	.section .t034688,"ax",%progbits
	.global _f034688
_f034688:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	sub	sp, sp, #12
	mov	r6, r2
	add	r1, pc, #240	@ 0xf0
	bl _a040D00
	movs	r8, r0
	beq _a034788
	mov	r9, #1000	@ 0x3e8
	mov	r3, r6
	add	r2, pc, #220	@ 0xdc
	mov	r1, #5
	mov	r0, sp
	/* 346BC: blx	0x5390c */
	.word 0xFA007C92
	mov	r3, r8
	mov	r2, #1
	mov	r1, #4
	mov	r0, sp
	bl _a0428C0
	sub	r7, r6, #1
	mov	r4, #0
	cmp	r7, #0
	ble _a034718
	mov	r1, #4
	ldrb	r3, [r5, r4]
	add	r2, pc, #168	@ 0xa8
	mov	r0, sp
	/* 346F4: blx	0x5390c */
	.word 0xFA007C84
	mov	r3, r8
	mov	r2, #1
	mov	r1, #3
	mov	r0, sp
	bl _a0428C0
	add	r4, r4, #1
	cmp	r7, r4
	bgt _a0346E4
	add	r0, r5, r6
	add	r2, pc, #128	@ 0x80
	mov	r1, #4
	ldrb	r3, [r0, #-1]
	mov	r0, sp
	/* 3472C: blx	0x5390c */
	.word 0xFA007C76
	mov	r3, r8
	mov	r2, #1
	mov	r1, #2
	mov	r0, sp
	bl _a0428C0
	mov	r3, r9
	add	r2, pc, #92	@ 0x5c
	mov	r1, #6
	mov	r0, sp
	/* 34754: blx	0x5390c */
	.word 0xFA007C6C
	mov	r3, r8
	mov	r2, #1
	mov	r1, #5
	mov	r0, sp
	bl _a0428C0
	mov	r2, #1
	mov	r3, r8
	mov	r1, r2
	add	r0, pc, #52	@ 0x34
	bl _a0428C0
	mov	r0, r8
	bl _a041234
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	andeq	r0, r0, r1, rrx
	ldrtvs	r3, [r3], #-37	@ 0xffffffdb
	andeq	r0, r0, sl, lsr r0
	ldmdavc	r2!, {r0, r2, r5, ip, sp}
	andeq	r0, r0, r0, lsr #32
	ldmdavc	r2!, {r0, r2, r5, ip, sp}
	andeq	r0, r0, r0
	ldrtcc	r2, [r0], #-1338	@ 0xfffffac6
	andeq	r0, r0, r4, rrx
	andeq	r0, r0, sl

/* ---- f_0347B8 @ 0x0347B8 (272 B) ---- */
	.section .t0347B8,"ax",%progbits
	.global _f0347B8
_f0347B8:
	push	{r4, r5, lr}
	mov	r5, r1
	sub	sp, sp, #60	@ 0x3c
	mov	r4, r0
	bl _a004094
	cmp	r0, #0
	beq _a034884
	ldrb	r0, [r4]
	sub	r3, pc, #528	@ 0x210
	ldr	r1, [pc, #-552]	@ 0x345bc
	sub	r2, pc, #508	@ 0x1fc
	strb	r0, [r1]
	add	r0, pc, #172	@ 0xac
	str	r0, [sp]
	mov	r1, #50	@ 0x32
	add	r0, sp, #4
	/* 347F8: blx	0x5390c */
	.word 0xFA007C43
	add	r1, pc, #164	@ 0xa4
	add	r0, sp, #4
	bl _a040D00
	cmp	r0, #0
	bne _a034854
	sub	r0, pc, #584	@ 0x248
	bl _a04B130
	cmp	r0, #0
	beq _a034840
	add	r0, pc, #132	@ 0x84
	bl _a04B130
	cmp	r0, #0
	bne _a03488C
	sub	r0, pc, #616	@ 0x268
	bl _a04B130
	cmp	r0, #0
	bne _a03488C
	add	r0, sp, #4
	add	r1, pc, #92	@ 0x5c
	bl _a040D00
	cmp	r0, #0
	beq _a03488C
	bl _a041234
	add	r0, pc, #88	@ 0x58
	sub	r3, pc, #660	@ 0x294
	str	r0, [sp]
	sub	r2, pc, #640	@ 0x280
	mov	r1, #50	@ 0x32
	add	r0, sp, #4
	/* 34870: blx	0x5390c */
	.word 0xFA007C25
	mov	r2, r5
	mov	r1, r4
	add	r0, sp, #4
	bl _a034688
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, pc}
	bl _a04CBA0
	add	sp, sp, #60	@ 0x3c
	mvn	r0, #0
	pop	{r4, r5, pc}
	/* 3489C: cfstr64vs	mvdx7, [sp, #-400]!	@ 0xfffffe70 */
	.word 0x6D6D7564
	ldmdavc	r4!, {r0, r3, r4, r5, r6, r9, sl, fp, sp}^
	andeq	r0, r0, r4, ror r0
	andeq	r6, r0, r7, ror r2
	ldrbmi	r3, [ip], -r9, asr #20
	/* 348B0: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	andeq	r0, r0, r0, lsr r0
	/* 348B8: @ <UNDEFINED> instruction: 0x56434552 */
	.word 0x56434552
	strbmi	r4, [sp], #-863	@ 0xfffffca1
	ldrbpl	r5, [r8], #-1070	@ 0xfffffbd2
	andeq	r0, r0, r0

/* ---- f_0348C8 @ 0x0348C8 (96 B) ---- */
	.section .t0348C8,"ax",%progbits
	.global _f0348C8
_f0348C8:
	mov	r2, r0
	ldr	r0, [pc, #292]	@ 0x349f8
	cmp	r1, #0
	mvnlt	r1, #0
	movge	r1, #1
	smull	r3, r0, r0, r2
	asr	r3, r0, #2
	sub	r0, r3, r0, asr #31
	rsb	r3, r0, #0
	add	r3, r3, r3, lsl #2
	add	r3, r2, r3, lsl #1
	mul	r3, r3, r1
	cmp	r3, #5
	beq _a034908
	ble _a034914
	b _a034910
	tst	r2, #1
	beq _a034914
	add	r0, r0, r1
	bx	lr
	eor	r0, r0, r0, lsl #13
	eor	r0, r0, r0, lsr #17
	eor	r0, r0, r0, lsl #15
	bx	lr

/* ---- f_034928 @ 0x034928 (24 B) ---- */
	.section .t034928,"ax",%progbits
	.global _f034928
_f034928:
	lsr	r1, r0, #4
	and	r0, r0, #15
	add	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #1
	sxtb	r0, r0
	bx	lr

/* ---- f_034940 @ 0x034940 (24 B) ---- */
	.section .t034940,"ax",%progbits
	.global _f034940
_f034940:
	ldrb	r1, [r0]
	ldrb	r0, [r0, #1]
	lsl	r1, r1, #8
	sxth	r1, r1
	orr	r0, r0, r1
	bx	lr

/* ---- f_034958 @ 0x034958 (16 B) ---- */
	.section .t034958,"ax",%progbits
	.global _f034958
_f034958:
	lsr	r2, r0, #8
	strb	r2, [r1]
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_034968 @ 0x034968 (84 B) ---- */
	.section .t034968,"ax",%progbits
	.global _f034968
_f034968:
	ldrb	r1, [r0]
	ldrb	r2, [r0, #1]
	lsl	r1, r1, #24
	orr	r1, r1, r2, lsl #16
	ldrb	r2, [r0, #2]
	ldrb	r0, [r0, #3]
	orr	r1, r1, r2, lsl #8
	orr	r0, r0, r1
	bx	lr
	ldr	r1, [pc, #104]	@ 0x349fc
	mov	r2, r0
	ldr	r3, [pc, #100]	@ 0x34a00
	mov	r0, #10
	cmp	r2, r1
	bcs _a0349B8
	sub	r0, r0, #1
	umull	ip, r1, r3, r1
	and	r0, r0, #255	@ 0xff
	lsr	r1, r1, #3
	b _a03499C
	bx	lr

/* ---- f_0349BC @ 0x0349BC (72 B) ---- */
	.section .t0349BC,"ax",%progbits
	.global _f0349BC
_f0349BC:
	push	{r4, lr}
	mov	r4, r0
	/* 349C4: blx	0x53ffe */
	.word 0xFB007D8C
	ands	r1, r0, #255	@ 0xff
	movne	r3, #0
	beq _a0349F4
	add	r2, r4, r1
	ldrb	r0, [r2, #-1]
	cmp	r0, #32
	bne _a0349F4
	sub	r0, r1, #1
	strb	r3, [r2, #-1]
	ands	r1, r0, #255	@ 0xff
	bne _a0349D4
	pop	{r4, pc}
	strbtvs	r6, [r6], -r7, ror #12
	/* 349FC: blcc	0xfe6e7204 */
	.word 0x3B9ACA00
	stclgt	12, cr12, [ip], {205}	@ 0xcd

/* ---- f_034A04 @ 0x034A04 (88 B) ---- */
	.section .t034A04,"ax",%progbits
	.global _f034A04
_f034A04:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r3
	add	r3, r1, r1, lsl #3
	mov	r4, #0
	ldr	r8, [sp, #32]
	add	r1, r3, r1, lsl #4
	ldr	r7, [sp, #36]	@ 0x24
	add	r1, r2, r1, lsl #5
	cmp	r7, #0
	lsl	r9, r8, #1
	add	r5, r0, r1, lsl #1
	ble _a034A58
	mov	r2, r9
	mov	r1, r6
	mov	r0, r5
	bl _a05405C
	add	r4, r4, #1
	add	r6, r6, r8, lsl #1
	cmp	r7, r4
	add	r5, r5, #1600	@ 0x640
	bgt _a034A34
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_034A5C @ 0x034A5C (48 B) ---- */
	.section .t034A5C,"ax",%progbits
	.global _f034A5C
_f034A5C:
	cmp	r0, #480	@ 0x1e0
	add	r3, r3, r0
	add	r2, r2, r1
	bcs _a034A84
	cmp	r3, #480	@ 0x1e0
	cmpls	r1, #800	@ 0x320
	bcs _a034A84
	cmp	r2, #800	@ 0x320
	movls	r0, #1
	bls _a034A88
	mov	r0, #0
	bx	lr

/* ---- f_034A8C @ 0x034A8C (72 B) ---- */
	.section .t034A8C,"ax",%progbits
	.global _f034A8C
_f034A8C:
	push	{r4, r5, r6, r7, r8, lr}
	lsl	r7, r3, #1
	add	r3, r1, r1, lsl #3
	mov	r4, #0
	add	r1, r3, r1, lsl #4
	ldr	r6, [sp, #24]
	add	r1, r2, r1, lsl #5
	cmp	r6, #0
	add	r5, r0, r1, lsl #1
	ble _a034AD0
	mov	r1, r7
	mov	r0, r5
	/* 34ABC: blx	0x54150 */
	.word 0xFA007DA3
	add	r4, r4, #1
	add	r5, r5, #1600	@ 0x640
	cmp	r6, r4
	bgt _a034AB4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_034AD4 @ 0x034AD4 (84 B) ---- */
	.section .t034AD4,"ax",%progbits
	.global _f034AD4
_f034AD4:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r3
	mov	r5, r2
	mov	r6, r1
	ldr	ip, [sp, #24]
	mov	r7, r0
	mov	r2, r4
	mov	r1, r5
	mov	r0, r6
	mov	r3, ip
	bl _a034A5C
	cmp	r0, #0
	beq _a034B24
	mov	r3, r4
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	str	ip, [sp]
	bl _a034A8C
	mov	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_034B28 @ 0x034B28 (128 B) ---- */
	.section .t034B28,"ax",%progbits
	.global _f034B28
_f034B28:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r3
	mov	ip, r2
	cmp	r1, #0
	ldr	r2, [sp, #28]
	ldr	r3, [sp, #24]
	beq _a034B94
	add	r4, ip, ip, lsl #3
	add	r4, r4, ip, lsl #4
	add	r6, r2, ip
	cmp	r6, ip
	add	r0, r0, r4, lsl #6
	addgt	r4, r3, r5
	ble _a034B90
	mov	r2, r5
	cmp	r4, r2
	ble _a034B80
	add	r3, r0, r2, lsl #1
	add	r2, r2, #1
	cmp	r4, r2
	strh	r1, [r3]
	bgt _a034B6C
	add	ip, ip, #1
	cmp	r6, ip
	add	r0, r0, #1600	@ 0x640
	bgt _a034B60
	pop	{r3, r4, r5, r6, r7, pc}
	str	r2, [sp]
	mov	r2, r5
	mov	r1, ip
	bl _a034A8C
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_034BA8 @ 0x034BA8 (100 B) ---- */
	.section .t034BA8,"ax",%progbits
	.global _f034BA8
_f034BA8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r3
	sub	sp, sp, #8
	mov	r6, r2
	mov	r7, r1
	mov	r8, r0
	ldr	r4, [sp, #32]
	mov	r1, r5
	ldr	ip, [sp, #36]	@ 0x24
	mov	r0, r6
	mov	r2, r4
	mov	r3, ip
	bl _a034A5C
	cmp	r0, #0
	beq _a034C04
	mov	r3, r5
	mov	r2, r6
	mov	r1, r7
	mov	r0, r8
	str	r4, [sp]
	str	ip, [sp, #4]
	bl _a034B28
	mov	r0, #1
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_034C0C @ 0x034C0C (172 B) ---- */
	.section .t034C0C,"ax",%progbits
	.global _f034C0C
_f034C0C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r8, r3
	sub	sp, sp, #8
	mov	r7, r2
	mov	r9, r1
	mov	sl, r0
	ldr	r4, [sp, #48]	@ 0x30
	ldr	r5, [sp, #40]	@ 0x28
	ldr	r6, [sp, #44]	@ 0x2c
	str	r4, [sp, #4]
	str	r5, [sp]
	bl _a034B28
	add	r0, r7, r6
	mov	r3, r8
	sub	r0, r0, r4
	mov	r1, r9
	str	r4, [sp, #4]
	uxth	r2, r0
	mov	r0, sl
	str	r5, [sp]
	bl _a034B28
	rsb	r0, r4, #0
	add	r7, r7, r4
	mov	r3, r8
	mov	r1, r9
	add	r0, r6, r0, lsl #1
	str	r4, [sp]
	uxth	r2, r7
	uxth	r6, r0
	mov	r0, sl
	str	r6, [sp, #4]
	bl _a034B28
	add	r0, r8, r5
	mov	r1, r9
	sub	r0, r0, r4
	str	r4, [sp]
	uxth	r2, r7
	uxth	r3, r0
	mov	r0, sl
	str	r6, [sp, #4]
	bl _a034B28
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_034CB8 @ 0x034CB8 (124 B) ---- */
	.section .t034CB8,"ax",%progbits
	.global _f034CB8
_f034CB8:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r3
	sub	sp, sp, #12
	mov	r7, r2
	mov	r8, r1
	mov	r9, r0
	ldr	r4, [sp, #44]	@ 0x2c
	mov	r1, r6
	ldr	r5, [sp, #40]	@ 0x28
	mov	r0, r7
	ldr	ip, [sp, #48]	@ 0x30
	mov	r3, r4
	mov	r2, r5
	bl _a034A5C
	cmp	r0, #0
	beq _a034D2C
	cmp	r4, ip, lsl #1
	cmpcs	r5, ip, lsl #1
	movcc	r0, #0
	bcc _a034D2C
	mov	r3, r6
	mov	r2, r7
	mov	r1, r8
	mov	r0, r9
	str	r4, [sp, #4]
	str	ip, [sp, #8]
	str	r5, [sp]
	bl _a034C0C
	mov	r0, #1
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_034D34 @ 0x034D34 (108 B) ---- */
	.section .t034D34,"ax",%progbits
	.global _f034D34
_f034D34:
	push	{r4, r5, r6, r7, r8}
	add	r4, r1, r1, lsl #3
	add	r4, r4, r1, lsl #4
	ldr	ip, [sp, #20]
	ldr	r5, [sp, #28]
	add	r4, r0, r4, lsl #6
	ldr	r6, [sp, #24]
	add	r7, ip, r1
	cmp	r7, r1
	addgt	r3, r3, r2
	ble _a034D98
	mov	ip, r2
	cmp	r3, ip
	ble _a034D88
	add	r0, r4, ip, lsl #1
	add	ip, ip, #1
	ldrh	r8, [r0]
	cmp	r8, r6
	strheq	r5, [r0]
	cmp	r3, ip
	bgt _a034D6C
	add	r1, r1, #1
	cmp	r7, r1
	add	r4, r4, #1600	@ 0x640
	bgt _a034D60
	pop	{r4, r5, r6, r7, r8}
	bx	lr

/* ---- f_034DA0 @ 0x034DA0 (160 B) ---- */
	.section .t034DA0,"ax",%progbits
	.global _f034DA0
_f034DA0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r6, r3
	ldrh	fp, [r3]
	add	r3, r1, r1, lsl #3
	add	r1, r3, r1, lsl #4
	mov	r4, #0
	mov	r5, r4
	add	r1, r2, r1, lsl #5
	add	r9, r0, r1, lsl #1
	ldr	r0, [r6, #4]
	cmp	r0, #0
	movhi	sl, #2
	bls _a034E3C
	ldr	r0, [r6, #8]
	add	r1, sl, r5, lsl #2
	ldrh	r1, [r0, r1]
	add	r0, r0, r5, lsl #2
	ldrh	r7, [r0]
	subs	r8, r1, #1
	bcc _a034E2C
	mov	r1, fp
	mov	r0, r7
	bl _a05435C
	add	r2, r0, r0, lsl #3
	subs	r8, r8, #1
	add	r0, r2, r0, lsl #4
	add	r7, r7, #1
	add	r0, r1, r0, lsl #5
	ldr	r1, [r6, #12]
	add	r0, r9, r0, lsl #1
	add	r1, r1, r4, lsl #1
	add	r4, r4, #1
	ldrh	r1, [r1]
	strh	r1, [r0]
	bcs _a034DF0
	ldr	r0, [r6, #4]
	add	r5, r5, #1
	cmp	r0, r5
	bhi _a034DD4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_034E40 @ 0x034E40 (76 B) ---- */
	.section .t034E40,"ax",%progbits
	.global _f034E40
_f034E40:
	push	{r4, r5, r6, lr}
	mov	ip, r3
	mov	r4, r2
	mov	r5, r1
	ldrh	r3, [r3, #2]
	mov	r6, r0
	ldrh	r2, [ip]
	mov	r1, r4
	mov	r0, r5
	bl _a034A5C
	cmp	r0, #0
	beq _a034E88
	mov	r3, ip
	mov	r2, r4
	mov	r1, r5
	mov	r0, r6
	bl _a034DA0
	mov	r0, #1
	pop	{r4, r5, r6, pc}

/* ---- f_034E8C @ 0x034E8C (156 B) ---- */
	.section .t034E8C,"ax",%progbits
	.global _f034E8C
_f034E8C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r3
	add	r3, r1, r1, lsl #3
	mov	r6, #0
	add	r1, r3, r1, lsl #4
	mov	r8, r6
	add	r1, r2, r1, lsl #5
	add	r9, r0, r1, lsl #1
	ldr	r0, [r5, #4]
	cmp	r0, #0
	bls _a034F24
	ldr	r0, [r5, #8]
	mov	r4, #0
	add	r7, r0, r8, lsl #3
	ldr	r0, [r7, #4]
	cmp	r0, #0
	bls _a034F14
	ldr	r0, [r7]
	ldrh	r1, [r5]
	add	r0, r0, r4
	bl _a055148
	add	r2, r0, r0, lsl #3
	add	r4, r4, #1
	add	r0, r2, r0, lsl #4
	add	r0, r1, r0, lsl #5
	ldr	r1, [r5, #12]
	add	r0, r9, r0, lsl #1
	add	r1, r1, r6, lsl #1
	add	r6, r6, #1
	ldrh	r1, [r1]
	strh	r1, [r0]
	ldr	r0, [r7, #4]
	cmp	r0, r4
	bhi _a034ED0
	ldr	r0, [r5, #4]
	add	r8, r8, #1
	cmp	r0, r8
	bhi _a034EB8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_034F28 @ 0x034F28 (76 B) ---- */
	.section .t034F28,"ax",%progbits
	.global _f034F28
_f034F28:
	push	{r4, r5, r6, lr}
	mov	ip, r3
	mov	r4, r2
	mov	r5, r1
	ldrh	r3, [r3, #2]
	mov	r6, r0
	ldrh	r2, [ip]
	mov	r1, r4
	mov	r0, r5
	bl _a034A5C
	cmp	r0, #0
	beq _a034F70
	mov	r3, ip
	mov	r2, r4
	mov	r1, r5
	mov	r0, r6
	bl _a034E8C
	mov	r0, #1
	pop	{r4, r5, r6, pc}

/* ---- f_034F74 @ 0x034F74 (52 B) ---- */
	.section .t034F74,"ax",%progbits
	.global _f034F74
_f034F74:
	push	{r4, lr}
	mov	r4, r1
	sub	sp, sp, #8
	ldr	r1, [sp, #16]
	ldr	ip, [sp, #20]
	str	r3, [sp]
	mov	r3, r2
	str	r1, [sp, #4]
	mov	r2, r4
	mov	r1, ip
	bl _a034B28
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_034FA8 @ 0x034FA8 (52 B) ---- */
	.section .t034FA8,"ax",%progbits
	.global _f034FA8
_f034FA8:
	push	{r4, lr}
	mov	r4, r1
	sub	sp, sp, #8
	ldr	r1, [sp, #16]
	ldr	ip, [sp, #20]
	str	r3, [sp, #4]
	mov	r3, r2
	str	r1, [sp]
	mov	r2, r4
	mov	r1, ip
	bl _a034B28
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_034FDC @ 0x034FDC (96 B) ---- */
	.section .t034FDC,"ax",%progbits
	.global _f034FDC
_f034FDC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	ldr	r0, [r0, #4]
	mov	r7, #0
	mov	r8, r1
	mov	r4, r7
	cmp	r0, #0
	bls _a035038
	ldr	r0, [r6, #8]
	add	r5, r0, r4, lsl #2
	ldr	r0, [r6, #12]
	add	r1, r0, r7, lsl #1
	ldrh	r0, [r5, #2]
	lsl	r2, r0, #1
	ldrh	r0, [r5]
	add	r0, r8, r0, lsl #1
	bl _a05405C
	ldrh	r0, [r5, #2]
	add	r4, r4, #1
	add	r7, r7, r0
	ldr	r0, [r6, #4]
	cmp	r0, r4
	bhi _a034FFC
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03503C @ 0x03503C (168 B) ---- */
	.section .t03503C,"ax",%progbits
	.global _f03503C
_f03503C:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	lsl	r5, r2, #1
	sub	sp, sp, #308	@ 0x134
	cmp	r5, #0
	mov	r8, r1
	mov	r4, #0
	ldr	r7, [sp, #360]	@ 0x168
	ble _a0350DC
	ldr	r9, [pc, #1100]	@ 0x354b0
	lsl	r6, r5, #2
	mov	sl, #15
	mov	fp, #10
	mov	r1, #300	@ 0x12c
	add	r0, sp, #8
	/* 35074: blx	0x5419c */
	.word 0xFA007C48
	rsb	r0, r4, #0
	add	r1, sp, #8
	add	r0, r6, r0, lsl #2
	sub	r0, r0, #4
	lsr	r0, r8, r0
	and	r0, r0, #15
	cmp	r0, #10
	addcc	r0, r0, #16
	addcs	r0, r0, #55	@ 0x37
	add	r0, r9, r0, lsl #2
	ldr	r0, [r0, #8]
	bl _a034FDC
	add	r0, r4, r4, lsl #1
	str	fp, [sp]
	add	r0, r0, r4, lsl #3
	ldr	r1, [sp, #320]	@ 0x140
	add	r0, r0, r7
	add	r3, sp, #8
	str	sl, [sp, #4]
	uxth	r2, r0
	ldr	r0, [sp, #308]	@ 0x134
	bl _a034A04
	add	r4, r4, #1
	cmp	r4, r5
	blt _a03506C
	add	sp, sp, #324	@ 0x144
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0350E4 @ 0x0350E4 (212 B) ---- */
	.section .t0350E4,"ax",%progbits
	.global _f0350E4
_f0350E4:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	subs	r5, r2, #0
	sub	sp, sp, #308	@ 0x134
	mov	r4, #0
	ldr	r6, [sp, #360]	@ 0x168
	ble _a0351B0
	ldr	r7, [pc, #944]	@ 0x354b4
	mov	r9, #15
	ldr	r8, [pc, #932]	@ 0x354b0
	mov	sl, #10
	sub	r2, r5, r4
	mov	r1, #1
	sub	r2, r2, #1
	mov	r0, #0
	cmp	r2, #0
	ble _a035138
	add	r1, r1, r1, lsl #2
	add	r0, r0, #1
	cmp	r2, r0
	lsl	r1, r1, #1
	bgt _a035124
	ldr	r0, [sp, #312]	@ 0x138
	bl _a055148
	umull	r2, r1, r7, r0
	lsr	r1, r1, #3
	rsb	r1, r1, #0
	add	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #1
	mov	r1, #300	@ 0x12c
	cmp	r0, #10
	addcc	fp, r0, #16
	addcs	fp, r0, #55	@ 0x37
	add	r0, sp, #8
	/* 35168: blx	0x5419c */
	.word 0xFA007C0B
	add	r0, r8, fp, lsl #2
	add	r1, sp, #8
	ldr	r0, [r0, #8]
	bl _a034FDC
	add	r0, r4, r4, lsl #1
	str	sl, [sp]
	add	r0, r0, r4, lsl #3
	ldr	r1, [sp, #320]	@ 0x140
	add	r0, r0, r6
	add	r3, sp, #8
	str	r9, [sp, #4]
	uxth	r2, r0
	ldr	r0, [sp, #308]	@ 0x134
	bl _a034A04
	add	r4, r4, #1
	cmp	r4, r5
	blt _a03510C
	add	sp, sp, #324	@ 0x144
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0351B8 @ 0x0351B8 (236 B) ---- */
	.section .t0351B8,"ax",%progbits
	.global _f0351B8
_f0351B8:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	sl, r1
	sub	sp, sp, #612	@ 0x264
	lsl	r6, r2, #1
	mov	r0, #0
	add	r1, sp, #308	@ 0x134
	ldr	r5, [sp, #668]	@ 0x29c
	ldr	r7, [sp, #672]	@ 0x2a0
	ldr	r9, [sp, #664]	@ 0x298
	add	r2, r1, r0, lsl #1
	add	r0, r0, #1
	cmp	r0, #150	@ 0x96
	strh	r5, [r2]
	bcc _a0351DC
	cmp	r6, #0
	mov	r4, #0
	lslgt	r8, r6, #2
	ble _a03529C
	rsb	r0, r4, #0
	mov	r2, #300	@ 0x12c
	add	r1, sp, #308	@ 0x134
	add	r0, r8, r0, lsl #2
	sub	r0, r0, #4
	lsr	r0, sl, r0
	and	r0, r0, #15
	cmp	r0, #10
	addcc	fp, r0, #16
	addcs	fp, r0, #55	@ 0x37
	add	r0, sp, #8
	bl _a0541EC
	ldr	r0, [pc, #632]	@ 0x354b0
	add	r1, sp, #8
	add	r0, r0, fp, lsl #2
	ldr	r0, [r0, #8]
	bl _a034FDC
	mov	r0, #0
	add	r2, sp, #8
	add	r1, r2, r0, lsl #1
	add	r0, r0, #1
	ldrh	r3, [r1]
	cmp	r3, r5
	strhne	r7, [r1]
	cmp	r0, #150	@ 0x96
	bcc _a03524C
	mov	r1, #15
	mov	r0, #10
	add	r3, sp, #8
	strd	r0, [sp]
	add	r0, r4, r4, lsl #2
	ldr	r1, [sp, #624]	@ 0x270
	add	r0, r9, r0, lsl #1
	uxth	r2, r0
	ldr	r0, [sp, #612]	@ 0x264
	bl _a034A04
	add	r4, r4, #1
	cmp	r4, r6
	blt _a035200
	add	sp, sp, #628	@ 0x274
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0352A4 @ 0x0352A4 (108 B) ---- */
	.section .t0352A4,"ax",%progbits
	.global _f0352A4
_f0352A4:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r9, r3
	mov	fp, r2
	mov	r8, r1
	ldr	r6, [sp, #60]	@ 0x3c
	mov	r0, r1
	ldr	r7, [sp, #56]	@ 0x38
	/* 352C0: blx	0x53ffe */
	.word 0xFB007B4D
	lsl	r5, r0, #16
	mov	r4, #0
	lsrs	r5, r5, #16
	ldrne	sl, [pc, #480]	@ 0x354b8
	beq _a035308
	ldrb	r0, [r8, r4]
	mov	r1, fp
	ldrb	r0, [sl, r0]
	ldr	r3, [r6, r0, lsl #2]
	mla	r0, r7, r4, r9
	uxth	r2, r0
	ldr	r0, [sp]
	bl _a034DA0
	add	r0, r4, #1
	uxth	r4, r0
	cmp	r5, r4
	bhi _a0352D8
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_035310 @ 0x035310 (128 B) ---- */
	.section .t035310,"ax",%progbits
	.global _f035310
_f035310:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	sl, r0
	mov	r4, r3
	mov	r9, r2
	ldr	r6, [sp, #32]
	mov	r8, r1
	mov	r0, r1
	/* 3532C: blx	0x53ffe */
	.word 0xFB007B32
	uxth	r0, r0
	ldr	r7, [pc, #380]	@ 0x354b8
	add	r1, r8, r0
	ldrb	r1, [r1, #-1]
	ldrb	r1, [r7, r1]
	ldr	r1, [r6, r1, lsl #2]
	ldrh	r1, [r1]
	add	r1, r1, r4
	subs	r4, r0, #1
	uxth	r5, r1
	bmi _a03538C
	mov	r1, r9
	ldrb	r0, [r8, r4]
	ldrb	r0, [r7, r0]
	ldr	r3, [r6, r0, lsl #2]
	ldrh	r0, [r3]
	sub	r0, r5, r0
	uxth	r5, r0
	mov	r0, sl
	mov	r2, r5
	bl _a034DA0
	subs	r4, r4, #1
	bpl _a03535C
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_035390 @ 0x035390 (304 B) ---- */
	.section .t035390,"ax",%progbits
	.global _f035390
_f035390:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r0
	sub	sp, sp, #332	@ 0x14c
	mov	r5, r3
	add	r0, sp, #8
	mov	r7, r2
	ldr	r6, [sp, #364]	@ 0x16c
	mov	r9, r1
	str	r0, [sp, #324]	@ 0x144
	mov	r0, #0
	ldr	r4, [sp, #360]	@ 0x168
	str	r0, [sp, #264]	@ 0x108
	str	r0, [sp, #268]	@ 0x10c
	str	r0, [sp, #272]	@ 0x110
	str	r0, [sp, #276]	@ 0x114
	str	r0, [sp, #280]	@ 0x118
	str	r0, [sp, #284]	@ 0x11c
	str	r0, [sp, #288]	@ 0x120
	str	r0, [sp, #292]	@ 0x124
	str	r0, [sp, #296]	@ 0x128
	str	r0, [sp, #300]	@ 0x12c
	str	r0, [sp, #304]	@ 0x130
	str	r0, [sp, #308]	@ 0x134
	str	r0, [sp, #312]	@ 0x138
	str	r0, [sp, #316]	@ 0x13c
	str	r0, [sp, #320]	@ 0x140
	mov	r0, r1
	/* 353FC: blx	0x53ffe */
	.word 0xFB007AFE
	mov	r2, r0
	mov	r1, r9
	add	r0, sp, #264	@ 0x108
	bl _a05405C
	add	r2, sp, #324	@ 0x144
	add	r1, pc, #160	@ 0xa0
	add	r0, sp, #264	@ 0x108
	bl _a04D564
	mov	r9, r0
	mov	r1, r0
	mov	r3, r5
	mov	r2, r7
	mov	r0, r8
	str	r4, [sp]
	str	r6, [sp, #4]
	bl _a0352A4
	mov	r0, r9
	/* 35444: blx	0x53ffe */
	.word 0xFB007AEC
	mla	r0, r0, r4, r5
	cmp	r9, #0
	uxth	r5, r0
	beq _a0354A8
	ldr	r0, [sp, #324]	@ 0x144
	add	r2, sp, #324	@ 0x144
	add	r1, pc, #84	@ 0x54
	bl _a04D564
	movs	r9, r0
	beq _a0354A8
	add	r0, r5, r4, lsr #1
	mov	r2, r7
	mov	r1, r9
	uxth	r5, r0
	mov	r0, r8
	str	r4, [sp]
	str	r6, [sp, #4]
	mov	r3, r5
	bl _a0352A4
	mov	r0, r9
	/* 35498: blx	0x53ffe */
	.word 0xFB007AD7
	mla	r0, r0, r4, r5
	uxth	r5, r0
	b _a035458
	add	sp, sp, #332	@ 0x14c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	addcs	r3, r0, r8, lsl #19
	stclgt	12, cr12, [ip], {205}	@ 0xcd
	/* 354B8: strdcs	r1, [r0], r8 */
	.word 0x20801CF8
	andeq	r0, r0, r0, lsr #32

/* ---- f_0354C0 @ 0x0354C0 (156 B) ---- */
	.section .t0354C0,"ax",%progbits
	.global _f0354C0
_f0354C0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	fp, r0
	sub	sp, sp, #12
	mov	r5, #0
	mov	r9, r3
	mov	sl, r2
	ldr	r6, [sp, #48]	@ 0x30
	mov	r7, r1
	ldr	r8, [sp, #52]	@ 0x34
	mov	r4, r5
	mov	r0, r1
	/* 354EC: blx	0x53ffe */
	.word 0xFB007AC2
	cmp	r0, #0
	bls _a035518
	ldrb	r0, [r7, r4]
	add	r4, r4, #1
	cmp	r0, #32
	mov	r0, r7
	addeq	r5, r5, #1
	/* 3550C: blx	0x53ffe */
	.word 0xFB007ABA
	cmp	r0, r4
	bhi _a0354F8
	mov	r0, r7
	/* 3551C: blx	0x53ffe */
	.word 0xFB007AB6
	sub	r0, r0, r5
	lsr	r1, r6, #1
	mov	r2, sl
	str	r6, [sp]
	mul	r0, r0, r6
	str	r8, [sp, #4]
	mla	r0, r5, r1, r0
	mov	r1, r7
	uxth	r0, r0
	sub	r0, r9, r0, lsr #1
	uxth	r3, r0
	mov	r0, fp
	bl _a035390
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_03555C @ 0x03555C (36 B) ---- */
	.section .t03555C,"ax",%progbits
	.global _f03555C
_f03555C:
	push	{r4, lr}
	mov	r4, #10
	ldr	ip, [pc, #-188]	@ 0x354b0
	sub	sp, sp, #8
	str	r4, [sp]
	str	ip, [sp, #4]
	bl _a0352A4
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_035580 @ 0x035580 (216 B) ---- */
	.section .t035580,"ax",%progbits
	.global _f035580
_f035580:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r0
	ldr	r0, [pc, #1768]	@ 0x35c78
	sub	sp, sp, #12
	mov	r7, r2
	mov	r8, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r7, #0
	mov	r4, #0
	mov	fp, r0
	mvn	r6, #0
	mov	r5, r4
	movgt	sl, #200	@ 0xc8
	ble _a035650
	mov	r1, #32
	ldrb	ip, [r9, r5]
	ldrb	r0, [r8, r5]
	cmp	ip, r0
	movwne	r0, #65504	@ 0xffe0
	movweq	r0, #38066	@ 0x94b2
	tst	r5, #31
	beq _a035608
	cmp	r4, #0
	beq _a035610
	tst	r5, #1
	addeq	r4, r4, #2
	tst	r5, #3
	addeq	r4, r4, #2
	tst	r5, #7
	addeq	r4, r4, #2
	tst	r5, #15
	addeq	r4, r4, #2
	b _a035610
	mov	r4, #0
	add	r6, r6, #1
	add	r2, r4, #2
	str	r0, [sp, #8]
	rsb	r0, r6, r6, lsl #3
	str	r1, [sp, #4]
	uxth	r2, r2
	add	r0, sl, r0, lsl #1
	mov	r1, ip
	uxth	r3, r0
	str	r2, [sp]
	mov	r2, #1
	mov	r0, fp
	bl _a0351B8
	add	r5, r5, #1
	add	r4, r4, #21
	cmp	r5, r7
	blt _a0355BC
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_035658 @ 0x035658 (264 B) ---- */
	.section .t035658,"ax",%progbits
	.global _f035658
_f035658:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	fp, r0
	ldr	r0, [pc, #1552]	@ 0x35c78
	sub	sp, sp, #20
	mov	r9, r2
	mov	sl, r1
	ldr	r0, [r0]
	bl _a031DAC
	mov	r4, #0
	cmp	r9, #0
	mvn	r6, #0
	mov	r5, r4
	str	r0, [sp, #12]
	ble _a035724
	ldrb	r1, [fp, r5]
	mov	r8, #32
	ldrb	r0, [sl, r5]
	cmp	r1, r0
	movwne	r7, #65504	@ 0xffe0
	movweq	r7, #38066	@ 0x94b2
	tst	r5, #31
	beq _a0356DC
	cmp	r4, #0
	beq _a0356E4
	tst	r5, #1
	addeq	r4, r4, #2
	tst	r5, #3
	addeq	r4, r4, #2
	tst	r5, #7
	addeq	r4, r4, #2
	tst	r5, #15
	addeq	r4, r4, #2
	b _a0356E4
	mov	r4, #0
	add	r6, r6, #1
	add	r0, r4, #2
	str	r8, [sp, #4]
	rsb	r2, r6, r6, lsl #3
	str	r7, [sp, #8]
	uxth	r0, r0
	str	r0, [sp]
	mov	r0, #2
	add	r0, r0, r2, lsl #1
	mov	r2, #1
	uxth	r3, r0
	ldr	r0, [sp, #12]
	bl _a0351B8
	add	r5, r5, #1
	add	r4, r4, #21
	cmp	r5, r9
	blt _a035690
	mov	r0, #2
	str	r0, [sp]
	rsb	r0, r6, r6, lsl #3
	mov	r1, #16
	str	r8, [sp, #4]
	add	r0, r1, r0, lsl #1
	str	r7, [sp, #8]
	mov	r2, #1
	uxth	r3, r0
	ldr	r0, [pc, #1324]	@ 0x35c7c
	ldrb	r1, [r0]
	ldr	r0, [sp, #12]
	bl _a0351B8
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_035760 @ 0x035760 (264 B) ---- */
	.section .t035760,"ax",%progbits
	.global _f035760
_f035760:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	add	sl, r1, #1
	sub	sp, sp, #12
	mov	r6, r3
	mov	r8, r1
	mov	r9, r2
	ldr	r7, [sp, #64]	@ 0x40
	uxth	r1, sl
	sub	fp, r7, #2
	ldrd	r4, [sp, #68]	@ 0x44
	uxth	r3, fp
	ldr	r0, [sp, #12]
	strd	r4, [sp]
	bl _a034FA8
	add	r0, r9, r6
	strd	r4, [sp]
	sub	r0, r0, r4
	uxth	r3, fp
	uxth	r2, r0
	uxth	r1, sl
	ldr	r0, [sp, #12]
	bl _a034FA8
	sub	fp, r6, #2
	add	sl, r9, #1
	ldr	r0, [sp, #12]
	mov	r1, r8
	uxth	r3, fp
	uxth	r2, sl
	strd	r4, [sp]
	bl _a034F74
	add	r0, r8, r7
	strd	r4, [sp]
	sub	r0, r0, r4
	uxth	r3, fp
	uxth	r2, sl
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034F74
	add	r0, r8, r8, lsl #3
	add	r0, r0, r8, lsl #4
	add	r1, r9, r0, lsl #5
	ldr	r0, [sp, #12]
	add	r0, r0, r1, lsl #1
	movw	r1, #801	@ 0x321
	mul	r1, r4, r1
	add	r1, r0, r1, lsl #1
	strh	r5, [r1]
	add	r1, r4, r4, lsl #3
	add	r1, r1, r4, lsl #4
	add	r1, r6, r1, lsl #5
	sub	r1, r1, r4
	add	r1, r0, r1, lsl #1
	strh	r5, [r1, #-2]
	sub	r1, r7, r4
	sub	r1, r1, #1
	add	r2, r1, r1, lsl #3
	add	r1, r2, r1, lsl #4
	add	r2, r4, r1, lsl #5
	add	r1, r6, r1, lsl #5
	sub	r1, r1, r4
	add	r2, r0, r2, lsl #1
	add	r0, r0, r1, lsl #1
	strh	r5, [r2]
	strh	r5, [r0, #-2]
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_035868 @ 0x035868 (40 B) ---- */
	.section .t035868,"ax",%progbits
	.global _f035868
_f035868:
	push	{r4, r5, lr}
	movw	ip, #63872	@ 0xf980
	sub	sp, sp, #12
	ldr	r5, [sp, #28]
	ldr	r4, [sp, #24]
	str	ip, [sp, #8]
	strd	r4, [sp]
	bl _a035760
	add	sp, sp, #12
	pop	{r4, r5, pc}

/* ---- f_035890 @ 0x035890 (452 B) ---- */
	.section .t035890,"ax",%progbits
	.global _f035890
_f035890:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r3
	sub	sp, sp, #20
	mov	r9, r2
	mov	r5, r1
	ldr	sl, [sp, #80]	@ 0x50
	ldr	r4, [sp, #72]	@ 0x48
	ldr	r6, [sp, #88]	@ 0x58
	str	r3, [sp]
	mov	r3, r2
	ldr	r8, [sp, #84]	@ 0x54
	mov	r2, r1
	ldr	r0, [sp, #20]
	mov	r1, r6
	str	r4, [sp, #4]
	bl _a034B28
	add	r0, r4, #2
	mov	fp, #2
	str	r0, [sp, #12]
	uxth	r3, r0
	sub	r0, r9, #2
	str	fp, [sp]
	str	r6, [sp, #4]
	uxth	r2, r0
	sub	r0, r5, #1
	str	r0, [sp, #8]
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034FA8
	ldr	r0, [sp, #12]
	str	fp, [sp]
	str	r6, [sp, #4]
	uxth	r3, r0
	add	r0, r9, r7
	uxth	r2, r0
	ldr	r0, [sp, #8]
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034FA8
	add	r0, r7, #2
	str	fp, [sp]
	str	r0, [sp, #12]
	uxth	r3, r0
	sub	r0, r9, #1
	str	r6, [sp, #4]
	str	r0, [sp, #8]
	uxth	r2, r0
	sub	r0, r5, #2
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034F74
	ldr	r0, [sp, #12]
	str	r6, [sp, #4]
	add	r6, r5, r4
	str	fp, [sp]
	uxth	r1, r6
	uxth	r3, r0
	ldr	r0, [sp, #8]
	uxth	r2, r0
	ldr	r0, [sp, #20]
	bl _a034F74
	cmp	sl, r8
	ble _a035A4C
	add	r0, r4, r4, lsl #2
	mov	r1, sl
	lsl	r0, r0, #1
	bl _a05435C
	ldr	r1, [sp, #76]	@ 0x4c
	mov	ip, r0
	ldr	r3, [pc, #724]	@ 0x35c80
	mul	r1, r0, r1
	mul	r0, r0, r8
	smull	r2, r1, r3, r1
	asr	r2, r1, #2
	sub	r1, r2, r1, asr #31
	smull	r0, r2, r3, r0
	add	r1, r1, r5
	uxth	r1, r1
	asr	r0, r2, #2
	sub	r0, r0, r2, asr #31
	uxth	r2, r0
	cmp	r2, r4
	bls _a0359E8
	sub	r0, r2, r4
	sub	r0, r2, r0
	uxth	r2, r0
	mov	r0, ip
	sub	ip, sl, r8
	mul	r0, r0, ip
	smull	r3, r0, r3, r0
	asr	r3, r0, #2
	sub	r0, r3, r0, asr #31
	add	r0, r0, r5
	add	r0, r0, r2
	cmp	r0, r6
	bge _a035A1C
	sub	r0, r6, r0
	add	r0, r0, r2
	uxth	r2, r0
	cmp	r1, r5
	bcc _a035A4C
	add	r0, r1, r2
	cmp	r6, r0
	bcc _a035A4C
	str	r7, [sp]
	ldr	r0, [sp, #20]
	mov	r3, r9
	str	r2, [sp, #4]
	mov	r2, r1
	movw	r1, #25388	@ 0x632c
	bl _a034B28
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_035A54 @ 0x035A54 (40 B) ---- */
	.section .t035A54,"ax",%progbits
	.global _f035A54
_f035A54:
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	add	r7, sp, #40	@ 0x28
	ldm	r7, {r4, r5, r6, ip}
	mov	r7, #0
	str	r7, [sp, #16]
	stm	sp, {r4, r5, r6, ip}
	bl _a035890
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, pc}

/* ---- f_035A7C @ 0x035A7C (196 B) ---- */
	.section .t035A7C,"ax",%progbits
	.global _f035A7C
_f035A7C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r9, r2
	add	r2, r1, r1, lsl #3
	mov	r6, #0
	add	r1, r2, r1, lsl #4
	ldr	fp, [sp, #44]	@ 0x2c
	mov	r5, r3
	mov	r8, r6
	add	r1, r9, r1, lsl #5
	add	sl, r0, r1, lsl #1
	ldr	r0, [r3, #4]
	cmp	r0, #0
	bls _a035B3C
	ldr	r0, [r5, #8]
	mov	r4, #0
	add	r7, r0, r8, lsl #2
	ldrh	r0, [r7, #2]
	cmp	r0, #0
	ble _a035B2C
	ldrh	r0, [r7]
	ldrh	r1, [r5]
	add	r0, r0, r4
	bl _a05435C
	ldr	r3, [sp, #40]	@ 0x28
	add	r2, r9, r1
	cmp	r2, r3
	cmpge	fp, r2
	blt _a035B18
	add	r2, r0, r0, lsl #3
	add	r0, r2, r0, lsl #4
	add	r0, r1, r0, lsl #5
	add	r0, sl, r0, lsl #1
	ldrh	r1, [r0]
	cmp	r1, #0
	bne _a035B18
	ldr	r1, [r5, #12]
	add	r1, r1, r6, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r0]
	add	r4, r4, #1
	ldrh	r0, [r7, #2]
	add	r6, r6, #1
	cmp	r0, r4
	bgt _a035AC8
	ldr	r0, [r5, #4]
	add	r8, r8, #1
	cmp	r0, r8
	bhi _a035AB0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_035B40 @ 0x035B40 (112 B) ---- */
	.section .t035B40,"ax",%progbits
	.global _f035B40
_f035B40:
	push	{r4, r5, r6}
	add	r5, r1, r1, lsl #3
	add	r1, r5, r1, lsl #4
	mov	r5, #0
	ldr	r4, [sp, #12]
	ldr	ip, [sp, #16]
	add	r1, r2, r1, lsl #5
	cmp	r4, #0
	add	r2, r0, r1, lsl #1
	bls _a035BA8
	cmp	r3, #0
	mov	r0, #0
	bls _a035B94
	add	r1, r2, r0, lsl #1
	add	r0, r0, #1
	ldrh	r6, [r1]
	uxth	r0, r0
	cmp	r6, #0
	strheq	ip, [r1]
	cmp	r0, r3
	bcc _a035B74
	add	r0, r5, #1
	add	r2, r2, #1600	@ 0x640
	uxth	r5, r0
	cmp	r5, r4
	bcc _a035B68
	pop	{r4, r5, r6}
	bx	lr

/* ---- f_035BB0 @ 0x035BB0 (212 B) ---- */
	.section .t035BB0,"ax",%progbits
	.global _f035BB0
_f035BB0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r9, r2
	add	r2, r1, r1, lsl #3
	mov	r6, #0
	add	r1, r2, r1, lsl #4
	ldr	fp, [sp, #44]	@ 0x2c
	mov	r5, r3
	mov	r8, r6
	add	r1, r9, r1, lsl #5
	add	sl, r0, r1, lsl #1
	ldr	r0, [r3, #4]
	cmp	r0, #0
	bls _a035C74
	ldr	r0, [r5, #8]
	mov	r4, #0
	add	r7, r0, r8, lsl #2
	ldrh	r0, [r7, #2]
	cmp	r0, #0
	ble _a035C64
	ldrh	r0, [r7]
	ldrh	r1, [r5]
	add	r0, r0, r4
	bl _a05435C
	ldr	r3, [sp, #40]	@ 0x28
	add	r2, r9, r1
	cmp	r2, r3
	cmpge	fp, r2
	blt _a035C50
	add	r2, r0, r0, lsl #3
	add	r0, r2, r0, lsl #4
	add	r0, r1, r0, lsl #5
	add	r0, sl, r0, lsl #1
	ldrh	r1, [r0]
	cmp	r1, #0
	cmpne	r1, #31
	bne _a035C50
	ldr	r1, [r5, #12]
	add	r1, r1, r6, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r0]
	add	r4, r4, #1
	ldrh	r0, [r7, #2]
	add	r6, r6, #1
	cmp	r0, r4
	bgt _a035BFC
	ldr	r0, [r5, #4]
	add	r8, r8, #1
	cmp	r0, r8
	bhi _a035BE4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	addcs	r4, r3, ip, lsr #24
	subcs	r0, r5, ip, lsr r0
	strbtvs	r6, [r6], -r7, ror #12

/* ---- f_035C84 @ 0x035C84 (2252 B) ---- */
	.section .t035C84,"ax",%progbits
	.global _f035C84
_f035C84:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r9, r0
	ldr	r0, [pc, #1120]	@ 0x360f4
	sub	sp, sp, #8
	ldr	r0, [r0]
	bl _a031DAC
	mov	r8, r0
	bl _a012614
	ldr	r7, [pc, #1100]	@ 0x360f8
	cmp	r0, #0
	beq _a0364F4
	mov	r6, #10
	ldr	r5, [pc, #1088]	@ 0x360fc
	ldrb	r0, [r7, #16]
	tst	r0, #1
	beq _a036218
	str	r5, [sp, #4]
	ldr	r0, [pc, #1072]	@ 0x36100
	mov	r3, #2
	str	r6, [sp]
	mov	r2, #1
	ldr	r1, [r0]
	mov	r0, r8
	bl _a0352A4
	ldr	r0, [r7]
	ldr	r4, [pc, #1044]	@ 0x36104
	cmp	r0, #0
	bne _a035D28
	ldr	r0, [r4]
	cmp	r0, #1
	beq _a0362D4
	cmp	r0, #2
	beq _a0362E4
	movw	r1, #48059	@ 0xbbbb
	cmp	r0, r1
	bne _a035D20
	ldr	r0, [pc, #1004]	@ 0x36108
	ldr	r0, [r0, #16]
	str	r0, [r7, #4]
	mov	r0, #1
	str	r0, [r7]
	mov	r0, #2
	str	r0, [sp]
	mov	r3, #20
	ldr	r1, [r7, #4]
	mov	r2, #4
	mov	r0, r8
	bl _a03503C
	ldr	r0, [r7, #12]
	add	r0, r0, #1
	str	r0, [r7, #12]
	ldr	r1, [r7, #8]
	cmp	r0, r1
	bne _a035DB4
	mov	r0, #0
	str	r0, [r7, #12]
	mov	r3, #130	@ 0x82
	mov	r2, #2
	add	r1, pc, #920	@ 0x398
	mov	r0, r8
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a0352A4
	mov	r0, #100	@ 0x64
	ldr	r3, [pc, #900]	@ 0x36110
	mul	r2, r9, r0
	mov	r1, r3
	mov	r0, #0
	umlal	r1, r0, r2, r3
	mov	r3, #2
	mov	r2, #3
	lsr	r1, r0, #17
	mov	r0, #165	@ 0xa5
	str	r0, [sp]
	mov	r0, r8
	bl _a0350E4
	mov	r3, #210	@ 0xd2
	mov	r2, #2
	add	r1, pc, #848	@ 0x350
	mov	r0, r8
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a0352A4
	bl _a014AE4
	mov	r2, #225	@ 0xe1
	mov	r1, r0
	str	r2, [sp]
	mov	r3, #2
	mov	r2, #4
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #772]	@ 0x360fc
	mov	r0, #10
	mov	r3, #280	@ 0x118
	mov	r2, #2
	strd	r0, [sp]
	add	r1, pc, #780	@ 0x30c
	mov	r0, r8
	bl _a0352A4
	movw	r0, #295	@ 0x127
	mov	r3, #2
	str	r0, [sp]
	mov	r2, #3
	ldr	r0, [pc, #756]	@ 0x3611c
	ldr	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #708]	@ 0x360fc
	mov	r0, #10
	mov	r3, #340	@ 0x154
	mov	r2, #2
	strd	r0, [sp]
	add	r1, pc, #724	@ 0x2d4
	mov	r0, r8
	bl _a0352A4
	movw	r0, #355	@ 0x163
	mov	r3, #2
	str	r0, [sp]
	mov	r2, #3
	ldr	r0, [pc, #700]	@ 0x36124
	ldr	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #644]	@ 0x360fc
	mov	r0, #10
	movw	r3, #410	@ 0x19a
	mov	r2, #2
	strd	r0, [sp]
	add	r1, pc, #668	@ 0x29c
	mov	r0, r8
	bl _a0352A4
	bl _a015510
	movw	r2, #425	@ 0x1a9
	mov	r3, #2
	mov	r1, r0
	str	r2, [sp]
	mov	r2, r3
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #580]	@ 0x360fc
	mov	r0, #10
	mov	r3, #460	@ 0x1cc
	mov	r2, #2
	strd	r0, [sp]
	add	r1, pc, #608	@ 0x260
	mov	r0, r8
	bl _a0352A4
	bl _a015524
	movw	r2, #475	@ 0x1db
	mov	r3, #2
	mov	r1, r0
	str	r2, [sp]
	mov	r2, r3
	mov	r0, r8
	bl _a0350E4
	ldrb	r0, [r4]
	movw	r3, #510	@ 0x1fe
	ldrb	r1, [r4, #8]
	mov	r2, #2
	lsl	r0, r0, #28
	and	r1, r1, #15
	orr	r4, r1, r0, lsr #24
	ldr	r1, [pc, #488]	@ 0x360fc
	mov	r0, #10
	strd	r0, [sp]
	add	r1, pc, #528	@ 0x210
	mov	r0, r8
	bl _a0352A4
	movw	r0, #525	@ 0x20d
	mov	r3, #2
	str	r0, [sp]
	mov	r2, #1
	mov	r1, r4
	mov	r0, r8
	bl _a03503C
	ldr	r1, [pc, #436]	@ 0x360fc
	mov	r0, #10
	mov	r3, #560	@ 0x230
	mov	r2, #2
	strd	r0, [sp]
	add	r1, pc, #472	@ 0x1d8
	mov	r0, r8
	bl _a0352A4
	bl _a014AF0
	movw	r2, #575	@ 0x23f
	mov	r1, r0
	str	r2, [sp]
	mov	r3, #2
	mov	r2, #4
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #372]	@ 0x360fc
	mov	r0, #10
	mov	r3, #50	@ 0x32
	mov	r2, #210	@ 0xd2
	strd	r0, [sp]
	add	r1, pc, #412	@ 0x19c
	mov	r0, r8
	bl _a0352A4
	ldr	r0, [pc, #404]	@ 0x3613c
	mov	r4, #105	@ 0x69
	str	r4, [sp]
	mov	r3, #210	@ 0xd2
	mov	r2, #2
	ldr	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	mov	r0, #138	@ 0x8a
	mov	r3, #210	@ 0xd2
	str	r0, [sp]
	mov	r2, #1
	ldr	r0, [pc, #360]	@ 0x36140
	ldrh	r1, [r0]
	mov	r0, r8
	bl _a03503C
	ldr	r1, [pc, #276]	@ 0x360fc
	mov	r0, #10
	mov	r9, #233	@ 0xe9
	mov	r3, #50	@ 0x32
	mov	r2, r9
	strd	r0, [sp]
	add	r1, pc, #324	@ 0x144
	mov	r0, r8
	bl _a0352A4
	ldr	r0, [pc, #320]	@ 0x3614c
	mov	r3, r9
	str	r4, [sp]
	mov	r2, #2
	ldr	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #212]	@ 0x360fc
	mov	r0, #10
	mov	r9, #256	@ 0x100
	mov	r3, #50	@ 0x32
	mov	r2, r9
	strd	r0, [sp]
	add	r1, pc, #272	@ 0x110
	mov	r0, r8
	bl _a0352A4
	ldr	r0, [pc, #264]	@ 0x36154
	mov	r3, r9
	str	r4, [sp]
	mov	r2, #4
	ldrh	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #148]	@ 0x360fc
	mov	r0, #10
	movw	sl, #279	@ 0x117
	mov	r3, #50	@ 0x32
	mov	r2, sl
	strd	r0, [sp]
	add	r1, pc, #216	@ 0xd8
	mov	r0, r8
	bl _a0352A4
	ldr	r0, [pc, #208]	@ 0x3615c
	mov	r3, sl
	str	r4, [sp]
	mov	r2, #4
	ldrh	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r0, [pc, #184]	@ 0x36160
	mov	r9, #160	@ 0xa0
	str	r9, [sp]
	mov	r3, sl
	mov	r2, #3
	ldrh	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #52]	@ 0x360fc
	mov	r0, #10
	movw	sl, #302	@ 0x12e
	mov	r3, #50	@ 0x32
	mov	r2, sl
	strd	r0, [sp]
	add	r1, pc, #132	@ 0x84
	mov	r0, r8
	bl _a0352A4
	ldr	r0, [pc, #124]	@ 0x36168
	mov	r3, sl
	mov	r2, #4
	b _a03616C
	addcs	r4, r3, ip, lsr #24
	/* 360F8: ldrdcs	r5, [r3], r8 */
	.word 0x208350D8
	addcs	r3, r0, r8, lsl #19
	addcs	r0, r0, r8, asr #5
	addscs	r6, r4, r4, lsl #22
	/* 36108: ldmdane	ip!, {}	@ <UNPREDICTABLE> */
	.word 0x183C0000
	subseq	r5, r5, r3, asr #32
	strbge	sl, [r5, r7, asr #24]
	andeq	r0, r0, sp, asr #32
	andeq	r0, r0, r3, asr r0
	addcs	r4, r3, r8, lsl ip
	andeq	r0, r0, r4, asr #32
	addcs	r4, r3, ip, lsl ip
	andeq	r0, r0, r4, ror r0
	andeq	r0, r0, lr, rrx
	andeq	r0, r0, r2, rrx
	andeq	r0, r0, r4, rrx
	rsbeq	r6, lr, r4, asr pc
	addcs	r0, r0, r0, lsl #8
	/* 36140: strdcs	r0, [r0], ip */
	.word 0x208003FC
	uqsaxvs	r6, r6, r4
	andeq	r0, r0, r0
	addcs	r0, r0, r4, lsl #8
	rsbseq	r7, r1, r9, ror #4
	ldrdcs	r0, [r0], r4
	andeq	r0, r0, r8, ror r0
	ldrdcs	r0, [r0], sl
	ldrdcs	r0, [r0], r6
	andeq	r0, r0, r9, ror r0
	ldrdcs	r0, [r0], ip
	str	r4, [sp]
	ldrh	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r0, [pc, #896]	@ 0x36504
	mov	r3, sl
	str	r9, [sp]
	mov	r2, #3
	ldrh	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #-164]	@ 0x360fc
	mov	r0, #10
	movw	r9, #325	@ 0x145
	mov	r3, #50	@ 0x32
	mov	r2, r9
	strd	r0, [sp]
	sub	r1, pc, #132	@ 0x84
	mov	r0, r8
	bl _a0352A4
	ldr	r0, [pc, #836]	@ 0x36508
	mov	r3, r9
	str	r4, [sp]
	mov	r2, #4
	ldrh	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r1, [pc, #-228]	@ 0x360fc
	mov	r0, #10
	mov	r9, #348	@ 0x15c
	mov	r3, #50	@ 0x32
	mov	r2, r9
	strd	r0, [sp]
	add	r1, pc, #788	@ 0x314
	mov	r0, r8
	bl _a0352A4
	ldr	r0, [pc, #780]	@ 0x36510
	mov	r3, r9
	str	r4, [sp]
	mov	r2, #10
	ldr	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldrb	r0, [r7, #16]
	tst	r0, #2
	beq _a03629C
	mov	r4, #512	@ 0x200
	ldr	r1, [pc, #740]	@ 0x36514
	mov	r2, r4
	ldr	r0, [pc, #736]	@ 0x36518
	/* 36234: blx	0x53f58 */
	.word 0xFA007747
	cmp	r0, #0
	beq _a036260
	mov	r2, r4
	ldr	r1, [pc, #712]	@ 0x36514
	ldr	r0, [pc, #712]	@ 0x36518
	bl _a035580
	ldr	r1, [pc, #704]	@ 0x36518
	movw	r2, #571	@ 0x23b
	ldr	r0, [pc, #692]	@ 0x36514
	bl _a05405C
	ldr	r1, [pc, #692]	@ 0x3651c
	mov	r4, #32
	ldr	r0, [pc, #688]	@ 0x36520
	mov	r2, r4
	/* 36270: blx	0x53f58 */
	.word 0xFA007738
	cmp	r0, #0
	beq _a03629C
	mov	r2, r4
	ldr	r1, [pc, #660]	@ 0x3651c
	ldr	r0, [pc, #660]	@ 0x36520
	bl _a035658
	ldr	r1, [pc, #652]	@ 0x36520
	movw	r2, #1025	@ 0x401
	ldr	r0, [pc, #640]	@ 0x3651c
	bl _a05405C
	ldr	r0, [r7, #16]
	mov	r4, #15
	tst	r0, #96	@ 0x60
	beq _a036368
	tst	r0, #32
	beq _a0362F4
	mov	r3, #640	@ 0x280
	mov	r2, #2
	add	r1, pc, #608	@ 0x260
	mov	r0, r8
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a0352A4
	b _a036318
	ldr	r0, [pc, #588]	@ 0x36528
	ldr	r0, [r0, #16]
	str	r0, [r7, #4]
	b _a035D20
	ldr	r0, [pc, #576]	@ 0x3652c
	ldr	r0, [r0, #16]
	str	r0, [r7, #4]
	b _a035D20
	ldrb	r0, [r7, #20]
	tst	r0, #32
	beq _a036318
	mov	r2, #640	@ 0x280
	mov	r1, #2
	mov	r3, #20
	mov	r0, r8
	str	r4, [sp]
	bl _a034A8C
	ldrb	r0, [r7, #16]
	tst	r0, #64	@ 0x40
	beq _a036344
	movw	r3, #666	@ 0x29a
	mov	r2, #2
	add	r1, pc, #508	@ 0x1fc
	mov	r0, r8
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a0352A4
	b _a036368
	ldrb	r0, [r7, #20]
	tst	r0, #64	@ 0x40
	beq _a036368
	movw	r2, #666	@ 0x29a
	mov	r1, #2
	mov	r3, #20
	mov	r0, r8
	str	r4, [sp]
	bl _a034A8C
	ldrh	r0, [r7, #16]
	tst	r0, #1024	@ 0x400
	beq _a0363B4
	mov	r3, #680	@ 0x2a8
	mov	r2, #2
	add	r1, pc, #432	@ 0x1b0
	mov	r0, r8
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a0352A4
	movw	r0, #705	@ 0x2c1
	mov	r3, #2
	str	r0, [sp]
	mov	r2, #1
	ldr	r0, [pc, #400]	@ 0x36538
	ldrb	r1, [r0]
	mov	r0, r8
	bl _a03503C
	b _a0363D8
	ldrh	r0, [r7, #20]
	tst	r0, #1024	@ 0x400
	beq _a0363D8
	mov	r2, #680	@ 0x2a8
	mov	r1, #2
	mov	r3, #50	@ 0x32
	mov	r0, r8
	str	r4, [sp]
	bl _a034A8C
	ldr	r9, [pc, #348]	@ 0x3653c
	mov	r4, #111	@ 0x6f
	ldrh	r0, [r9]
	cmp	r0, #0
	beq _a036420
	mov	r3, #100	@ 0x64
	mov	r2, r3
	sub	r1, pc, #744	@ 0x2e8
	mov	r0, r8
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a0352A4
	str	r4, [sp]
	mov	r3, #100	@ 0x64
	ldrh	r1, [r9]
	mov	r2, #4
	mov	r0, r8
	bl _a0350E4
	ldr	r9, [pc, #280]	@ 0x36540
	ldr	r0, [r9]
	cmp	r0, #0
	beq _a036468
	mov	r3, #500	@ 0x1f4
	mov	r2, #100	@ 0x64
	sub	r1, pc, #800	@ 0x320
	mov	r0, r8
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a0352A4
	movw	r0, #511	@ 0x1ff
	mov	r3, #100	@ 0x64
	str	r0, [sp]
	mov	r2, #8
	ldr	r1, [r9]
	mov	r0, r8
	bl _a0350E4
	ldr	r9, [pc, #212]	@ 0x36544
	ldr	r0, [r9]
	cmp	r0, #0
	beq _a0364AC
	mov	r3, #100	@ 0x64
	mov	r2, r3
	sub	r1, pc, #880	@ 0x370
	mov	r0, r8
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a0352A4
	str	r4, [sp]
	mov	r3, #100	@ 0x64
	ldr	r1, [r9]
	mov	r2, #8
	mov	r0, r8
	bl _a0350E4
	ldr	r0, [pc, #148]	@ 0x36548
	ldr	r1, [r0]
	cmp	r1, #0
	beq _a0364F4
	mov	r0, #300	@ 0x12c
	str	r0, [sp]
	mov	r3, #20
	mov	r2, #3
	mov	r0, r8
	bl _a0350E4
	movw	r0, #350	@ 0x15e
	mov	r3, #20
	str	r0, [sp]
	mov	r2, #3
	ldr	r0, [pc, #96]	@ 0x3654c
	ldr	r1, [r0]
	mov	r0, r8
	bl _a0350E4
	ldr	r0, [r7, #16]
	str	r0, [r7, #20]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrdcs	r0, [r0], r8
	addcs	r0, r0, r4, ror #1
	andeq	r0, r0, r0, ror r0
	addcs	r0, r0, r0, ror #1
	addscs	r0, r6, r4, lsr #26
	subcs	r0, r6, r0, lsl #8
	addscs	r0, r6, pc, asr pc
	subcs	r0, r6, fp, lsr r6
	andeq	r3, r0, r6, asr #12
	/* 36528: ldmdane	lr!, {}	@ <UNPREDICTABLE> */
	.word 0x183E0000
	/* 3652C: ldmdane	pc!, {}	@ <UNPREDICTABLE> */
	.word 0x183F0000
	andeq	r3, r0, r6, asr #14
	andeq	r4, r0, r2, asr r6
	subcs	r0, r5, r4, lsl #4
	addcs	r0, r0, r4, ror #3
	addcs	r0, r0, ip, asr #3
	addcs	r0, r0, r4, lsl r2
	addcs	r0, r0, ip, lsl r2
	addcs	r0, r0, r0, lsr #4

/* ---- f_036550 @ 0x036550 (548 B) ---- */
	.section .t036550,"ax",%progbits
	.global _f036550
_f036550:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, #0
	ldr	r4, [pc, #2088]	@ 0x36d88
	mov	r8, r0
	str	r5, [sp]
	mov	r6, r2
	mov	r7, r1
	ldr	r0, [r4, #360]	@ 0x168
	orr	r0, r0, #2
	str	r0, [r4, #360]	@ 0x168
	ldr	r0, [r4, #360]	@ 0x168
	orr	r0, r0, #8
	str	r0, [r4, #360]	@ 0x168
	mov	r0, #46	@ 0x2e
	bl _a016398
	ldr	r0, [pc, #2040]	@ 0x36d8c
	str	r5, [r0, #4]
	ldr	r3, [pc, #2036]	@ 0x36d90
	ldr	r0, [r3, #8]
	ldr	r1, [pc, #2032]	@ 0x36d94
	orr	r0, r0, r1
	str	r0, [r3, #8]
	str	r5, [r4, #364]	@ 0x16c
	add	r9, r4, #364	@ 0x16c
	mov	r3, #983040	@ 0xf0000
	mov	r2, #16
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #61440	@ 0xf000
	mov	r2, #12
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #2097152	@ 0x200000
	mov	r2, #21
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #1048576	@ 0x100000
	mov	r2, #20
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #-2147483648	@ 0x80000000
	mov	r2, #31
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #268435456	@ 0x10000000
	mov	r2, #28
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #134217728	@ 0x8000000
	mov	r2, #27
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #16777216	@ 0x1000000
	mov	r2, #24
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #1073741824	@ 0x40000000
	mov	r2, #30
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #536870912	@ 0x20000000
	mov	r2, #29
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #4194304	@ 0x400000
	mov	r2, #22
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #1792	@ 0x700
	mov	r2, #8
	mov	r1, #2
	mov	r0, r9
	bl _a056060
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #8
	mov	r2, #3
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #7
	mov	r2, #0
	mov	r1, #5
	mov	r0, r9
	bl _a056060
	str	r5, [r4, #368]	@ 0x170
	str	r5, [r4, #372]	@ 0x174
	str	r8, [r4, #320]	@ 0x140
	str	r7, [r4, #324]	@ 0x144
	str	r6, [r4, #328]	@ 0x148
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	add	r0, r4, #768	@ 0x300
	bl _a056060
	ldr	r1, [pc, #1636]	@ 0x36d98
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a036764
	mov	r0, #46	@ 0x2e
	bl _a016354
	mov	r3, #1
	add	sp, sp, #4
	mov	r2, #0
	mov	r1, r3
	bic	r0, r9, r3, lsl #2
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b _a056060
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	ldr	r0, [pc, #1580]	@ 0x36d9c
	ldr	r0, [r0]
	bx	r0

/* ---- f_036774 @ 0x036774 (548 B) ---- */
	.section .t036774,"ax",%progbits
	.global _f036774
_f036774:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, #0
	ldr	r4, [pc, #1540]	@ 0x36d88
	mov	r8, r0
	str	r5, [sp]
	mov	r6, r2
	mov	r7, r1
	ldr	r0, [r4, #296]	@ 0x128
	orr	r0, r0, #2
	str	r0, [r4, #296]	@ 0x128
	ldr	r0, [r4, #296]	@ 0x128
	orr	r0, r0, #8
	str	r0, [r4, #296]	@ 0x128
	mov	r0, #45	@ 0x2d
	bl _a016398
	ldr	r0, [pc, #1492]	@ 0x36d8c
	str	r5, [r0]
	ldr	r3, [pc, #1488]	@ 0x36d90
	ldr	r0, [r3, #8]
	movw	r1, #306	@ 0x132
	orr	r0, r0, r1
	str	r0, [r3, #8]
	str	r5, [r4, #300]	@ 0x12c
	add	r9, r4, #300	@ 0x12c
	mov	r3, #983040	@ 0xf0000
	mov	r2, #16
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #61440	@ 0xf000
	mov	r2, #12
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #2097152	@ 0x200000
	mov	r2, #21
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #1048576	@ 0x100000
	mov	r2, #20
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #-2147483648	@ 0x80000000
	mov	r2, #31
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #268435456	@ 0x10000000
	mov	r2, #28
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #134217728	@ 0x8000000
	mov	r2, #27
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #16777216	@ 0x1000000
	mov	r2, #24
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #1073741824	@ 0x40000000
	mov	r2, #30
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #536870912	@ 0x20000000
	mov	r2, #29
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #4194304	@ 0x400000
	mov	r2, #22
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #1792	@ 0x700
	mov	r2, #8
	mov	r1, #2
	mov	r0, r9
	bl _a056060
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #8
	mov	r2, #3
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #7
	mov	r2, #0
	mov	r1, #4
	mov	r0, r9
	bl _a056060
	str	r5, [r4, #304]	@ 0x130
	str	r5, [r4, #308]	@ 0x134
	str	r8, [r4, #256]	@ 0x100
	str	r7, [r4, #260]	@ 0x104
	str	r6, [r4, #264]	@ 0x108
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	add	r0, r4, #768	@ 0x300
	bl _a056060
	ldr	r1, [pc, #1096]	@ 0x36da0
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a036988
	mov	r0, #45	@ 0x2d
	bl _a016354
	mov	r3, #1
	add	sp, sp, #4
	mov	r2, #0
	mov	r1, r3
	bic	r0, r9, r3, lsl #2
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b _a056060
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	ldr	r0, [pc, #1040]	@ 0x36da4
	ldr	r0, [r0]
	bx	r0

/* ---- f_036998 @ 0x036998 (4 B) ---- */
	.section .t036998,"ax",%progbits
	.global _f036998
_f036998:
	ldr	r0, [pc, #1032]	@ 0x36da8

/* ---- f_03699C @ 0x03699C (432 B) ---- */
	.section .t03699C,"ax",%progbits
	.global _f03699C
_f03699C:
	push	{r4, r5, r6, lr}
	ldr	r1, [r0]
	orr	r1, r1, #2
	str	r1, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #4
	str	r1, [r0]
	add	r5, r0, #4
	mov	r4, #0
	str	r4, [r5]
	mov	r3, #983040	@ 0xf0000
	mov	r2, #16
	mov	r1, #7
	mov	r0, r5
	bl _a056060
	mov	r3, #61440	@ 0xf000
	mov	r2, #12
	mov	r1, #7
	mov	r0, r5
	bl _a056060
	mov	r3, #2097152	@ 0x200000
	mov	r2, #21
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #1048576	@ 0x100000
	mov	r2, #20
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #-2147483648	@ 0x80000000
	mov	r2, #31
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #268435456	@ 0x10000000
	mov	r2, #28
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #134217728	@ 0x8000000
	mov	r2, #27
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #16777216	@ 0x1000000
	mov	r2, #24
	mov	r1, #1
	mov	r0, r5
	bl _a056060
	mov	r3, #1073741824	@ 0x40000000
	mov	r2, #30
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #536870912	@ 0x20000000
	mov	r2, #29
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #4194304	@ 0x400000
	mov	r2, #22
	mov	r1, #1
	mov	r0, r5
	bl _a056060
	mov	r3, #1792	@ 0x700
	mov	r2, #8
	mov	r1, #4
	mov	r0, r5
	bl _a056060
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	mov	r0, r5
	bl _a056060
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	mov	r0, r5
	bl _a056060
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #8
	mov	r2, #3
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r2, #0
	mov	r3, #7
	mov	r1, r2
	mov	r0, r5
	bl _a056060
	add	r0, r5, #4
	str	r4, [r0]
	add	r0, r0, #4
	str	r4, [r0]
	mov	r3, #1
	pop	{r4, r5, r6, lr}
	mov	r2, #0
	mov	r1, r3
	add	r0, r0, #716	@ 0x2cc
	b _a056060

/* ---- f_036B4C @ 0x036B4C (84 B) ---- */
	.section .t036B4C,"ax",%progbits
	.global _f036B4C
_f036B4C:
	mov	r3, r0
	ldr	r0, [pc, #592]	@ 0x36da8
	ldr	ip, [r0]
	orr	ip, ip, #2
	str	ip, [r0]
	ldr	ip, [r0]
	orr	ip, ip, #8
	str	ip, [r0]
	ldr	ip, [r0]
	orr	ip, ip, #4
	str	ip, [r0]
	sub	ip, r0, #40	@ 0x28
	str	r1, [ip]
	sub	r1, r0, #36	@ 0x24
	str	r3, [r1]
	sub	r1, r0, #32
	str	r2, [r1]
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	b _a056060

/* ---- f_036BA0 @ 0x036BA0 (12 B) ---- */
	.section .t036BA0,"ax",%progbits
	.global _f036BA0
_f036BA0:
	ldr	r1, [pc, #516]	@ 0x36dac
	mov	r0, #0
	b _a04E228

/* ---- f_036BAC @ 0x036BAC (544 B) ---- */
	.section .t036BAC,"ax",%progbits
	.global _f036BAC
_f036BAC:
	push	{r3, r4, r5, lr}
	mov	r4, #0
	ldr	r1, [pc, #500]	@ 0x36db0
	mov	r5, r0
	str	r4, [sp]
	ldr	r0, [r1]
	orr	r0, r0, #2
	str	r0, [r1]
	ldr	r0, [r1]
	orr	r0, r0, #8
	str	r0, [r1]
	mov	r0, #50	@ 0x32
	bl _a016398
	ldr	r0, [pc, #420]	@ 0x36d8c
	str	r4, [r0, #8]
	ldr	r1, [pc, #416]	@ 0x36d90
	ldr	r0, [r1, #16]
	uxth	r0, r0
	str	r0, [r1, #16]
	cmp	r5, #0
	ldr	r0, [r1, #16]
	ldrne	r2, [pc, #428]	@ 0x36db4
	ldreq	r2, [pc, #428]	@ 0x36db8
	orr	r0, r0, r2
	str	r0, [r1, #16]
	ldr	r5, [pc, #420]	@ 0x36dbc
	str	r4, [r5]
	mov	r3, #983040	@ 0xf0000
	mov	r2, #16
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #61440	@ 0xf000
	mov	r2, #12
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #2097152	@ 0x200000
	mov	r2, #21
	mov	r1, #1
	mov	r0, r5
	bl _a056060
	mov	r3, #1048576	@ 0x100000
	mov	r2, #20
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #-2147483648	@ 0x80000000
	mov	r2, #31
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #268435456	@ 0x10000000
	mov	r2, #28
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #134217728	@ 0x8000000
	mov	r2, #27
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #16777216	@ 0x1000000
	mov	r2, #24
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #1073741824	@ 0x40000000
	mov	r2, #30
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #536870912	@ 0x20000000
	mov	r2, #29
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #4194304	@ 0x400000
	mov	r2, #22
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #1792	@ 0x700
	mov	r2, #8
	mov	r1, #2
	mov	r0, r5
	bl _a056060
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	mov	r0, r5
	bl _a056060
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	mov	r0, r5
	bl _a056060
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #8
	mov	r2, #3
	mov	r1, #0
	mov	r0, r5
	bl _a056060
	mov	r3, #7
	mov	r2, #0
	mov	r1, #1
	mov	r0, r5
	bl _a056060
	add	r0, r5, #4
	str	r4, [r0]
	orr	r0, r0, r0, lsr #25
	str	r4, [r0]
	mov	r0, #50	@ 0x32
	pop	{r3, r4, r5, lr}
	b _a016354
	/* 36D88: stmda	r0!, {}	@ <UNPREDICTABLE> */
	.word 0xE8200000
	/* 36D8C: strdcs	r5, [r3], r0 */
	.word 0x208350F0
	/* 36D90: ldc2l	0, cr1, [lr] */
	.word 0xFCFE1000
	/* 36D94: @ <UNDEFINED> instruction: 0x012e0000 */
	.word 0x012E0000
	strdcs	r4, [r2], #-176	@ 0xffffff50
	addcs	r5, r3, r4, lsl #2
	ldrdcs	r4, [r2], #-188	@ 0xffffff44
	addcs	r5, r3, r0, lsl #2
	stmda	r0!, {r3, r5, sl}
	subcs	r4, r2, r4, lsl #24
	stmda	r0!, {r3, r5, r6, sl}
	/* 36DB4: @ <UNDEFINED> instruction: 0x01210000 */
	.word 0x01210000
	/* 36DB8: @ <UNDEFINED> instruction: 0x01250000 */
	.word 0x01250000
	stmda	r0!, {r2, r3, r5, r6, sl}
	ldr	r0, [pc, #564]	@ 0x36ffc
	ldr	r0, [r0]
	bx	r0

/* ---- f_036DCC @ 0x036DCC (12 B) ---- */
	.section .t036DCC,"ax",%progbits
	.global _f036DCC
_f036DCC:
	ldr	r1, [pc, #556]	@ 0x37000
	mov	r0, #0
	b _a04E228

/* ---- f_036DD8 @ 0x036DD8 (568 B) ---- */
	.section .t036DD8,"ax",%progbits
	.global _f036DD8
_f036DD8:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, #0
	ldr	r4, [pc, #540]	@ 0x37004
	mov	r9, r0
	str	r5, [sp]
	mov	r6, r3
	mov	r7, r2
	mov	r8, r1
	ldr	r0, [r4]
	orr	r0, r0, #2
	str	r0, [r4]
	ldr	r0, [r4]
	orr	r0, r0, #8
	str	r0, [r4]
	mov	r0, #51	@ 0x33
	bl _a016398
	ldr	r0, [pc, #-148]	@ 0x36d8c
	str	r5, [r0, #12]
	ldr	r0, [pc, #-152]	@ 0x36d90
	ldr	r1, [r0, #20]
	bfc	r1, #0, #16
	str	r1, [r0, #20]
	cmp	r9, #0
	ldr	r1, [r0, #20]
	movwne	r2, #290	@ 0x122
	movweq	r2, #294	@ 0x126
	orr	r1, r1, r2
	str	r1, [r0, #20]
	ldr	r9, [pc, #440]	@ 0x37008
	str	r5, [r9]
	mov	r3, #983040	@ 0xf0000
	mov	r2, #16
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #61440	@ 0xf000
	mov	r2, #12
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #2097152	@ 0x200000
	mov	r2, #21
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #1048576	@ 0x100000
	mov	r2, #20
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #-2147483648	@ 0x80000000
	mov	r2, #31
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #268435456	@ 0x10000000
	mov	r2, #28
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #134217728	@ 0x8000000
	mov	r2, #27
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #16777216	@ 0x1000000
	mov	r2, #24
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #1073741824	@ 0x40000000
	mov	r2, #30
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #536870912	@ 0x20000000
	mov	r2, #29
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #4194304	@ 0x400000
	mov	r2, #22
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #1792	@ 0x700
	mov	r2, #8
	mov	r1, #2
	mov	r0, r9
	bl _a056060
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	mov	r0, r9
	bl _a056060
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #8
	mov	r2, #3
	mov	r1, #0
	mov	r0, r9
	bl _a056060
	mov	r3, #7
	mov	r2, #0
	mov	r1, #2
	mov	r0, r9
	bl _a056060
	add	r0, r9, #4
	str	r5, [r0]
	add	r0, r0, #4
	str	r5, [r0]
	sub	r0, r0, #52	@ 0x34
	str	r8, [r0]
	add	r0, r0, #4
	str	r7, [r0]
	add	r0, r0, #4
	str	r6, [r0]
	mov	r0, #51	@ 0x33
	bl _a016354
	add	sp, sp, #4
	mov	r0, r4
	mov	r3, #1
	mov	r2, #0
	pop	{r4, r5, r6, r7, r8, r9, lr}
	mov	r1, r3
	b _a056060
	ldr	r0, [pc, #20]	@ 0x3700c
	ldr	r0, [r0]
	bx	r0
	addcs	r5, r3, r8, lsl #2
	subcs	r4, r2, r8, lsl ip
	stmda	r0!, {r3, r5, r7, sl}
	stmda	r0!, {r2, r3, r5, r7, sl}
	addcs	r5, r3, ip, lsl #2

/* ---- f_037010 @ 0x037010 (20 B) ---- */
	.section .t037010,"ax",%progbits
	.global _f037010
_f037010:
	ldr	r0, [pc, #200]	@ 0x370e0
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	b _a056060

/* ---- f_037024 @ 0x037024 (20 B) ---- */
	.section .t037024,"ax",%progbits
	.global _f037024
_f037024:
	ldr	r0, [pc, #180]	@ 0x370e0
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	b _a056060

/* ---- f_037038 @ 0x037038 (12 B) ---- */
	.section .t037038,"ax",%progbits
	.global _f037038
_f037038:
	ldr	r1, [pc, #164]	@ 0x370e4
	str	r0, [r1, #4]
	bx	lr

/* ---- f_037044 @ 0x037044 (20 B) ---- */
	.section .t037044,"ax",%progbits
	.global _f037044
_f037044:
	ldr	r0, [pc, #156]	@ 0x370e8
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	b _a056060

/* ---- f_037058 @ 0x037058 (20 B) ---- */
	.section .t037058,"ax",%progbits
	.global _f037058
_f037058:
	ldr	r0, [pc, #136]	@ 0x370e8
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	b _a056060

/* ---- f_03706C @ 0x03706C (12 B) ---- */
	.section .t03706C,"ax",%progbits
	.global _f03706C
_f03706C:
	ldr	r1, [pc, #112]	@ 0x370e4
	str	r0, [r1]
	bx	lr

/* ---- f_037078 @ 0x037078 (20 B) ---- */
	.section .t037078,"ax",%progbits
	.global _f037078
_f037078:
	ldr	r0, [pc, #108]	@ 0x370ec
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	b _a056060

/* ---- f_03708C @ 0x03708C (20 B) ---- */
	.section .t03708C,"ax",%progbits
	.global _f03708C
_f03708C:
	ldr	r0, [pc, #88]	@ 0x370ec
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	b _a056060

/* ---- f_0370A0 @ 0x0370A0 (12 B) ---- */
	.section .t0370A0,"ax",%progbits
	.global _f0370A0
_f0370A0:
	ldr	r1, [pc, #60]	@ 0x370e4
	str	r0, [r1, #8]
	bx	lr

/* ---- f_0370AC @ 0x0370AC (20 B) ---- */
	.section .t0370AC,"ax",%progbits
	.global _f0370AC
_f0370AC:
	ldr	r0, [pc, #60]	@ 0x370f0
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	b _a056060

/* ---- f_0370C0 @ 0x0370C0 (20 B) ---- */
	.section .t0370C0,"ax",%progbits
	.global _f0370C0
_f0370C0:
	ldr	r0, [pc, #40]	@ 0x370f0
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	b _a056060

/* ---- f_0370D4 @ 0x0370D4 (32 B) ---- */
	.section .t0370D4,"ax",%progbits
	.global _f0370D4
_f0370D4:
	ldr	r1, [pc, #8]	@ 0x370e4
	str	r0, [r1, #12]
	bx	lr
	stmda	r0!, {r3, r5, r6, r8}
	addcs	r5, r3, r0, lsl #2
	stmda	r0!, {r3, r5, r8}
	stmda	r0!, {r3, r5, r6, sl}
	stmda	r0!, {r3, r5, r7, sl}

/* ---- f_0370F4 @ 0x0370F4 (256 B) ---- */
	.section .t0370F4,"ax",%progbits
	.global _f0370F4
_f0370F4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r0, #0
	ldr	ip, [pc, #1768]	@ 0x377ec
	ldr	r6, [sp, #56]	@ 0x38
	ldr	r7, [sp, #52]	@ 0x34
	ldr	r8, [sp, #48]	@ 0x30
	ldr	r5, [ip]
	ldr	r9, [sp, #44]	@ 0x2c
	ldr	sl, [sp, #40]	@ 0x28
	cmp	r5, #0
	ldr	fp, [sp, #36]	@ 0x24
	ldrgt	lr, [pc, #1736]	@ 0x377f0
	ble _a0371EC
	ldr	ip, [lr, r0, lsl #2]
	ldr	r4, [ip]
	cmp	r4, #0
	blt _a037140
	cmp	r4, r1
	bne _a0371E0
	ldr	r4, [ip, #4]
	cmp	r4, #0
	blt _a037154
	cmp	r4, r2
	bne _a0371E0
	ldr	r4, [ip, #8]
	cmp	r4, #0
	blt _a037168
	cmp	r4, r3
	bne _a0371E0
	ldr	r4, [ip, #12]
	cmp	r4, #0
	blt _a03717C
	cmp	r4, fp
	bne _a0371E0
	ldr	r4, [ip, #16]
	cmp	r4, #0
	blt _a037190
	cmp	r4, sl
	bne _a0371E0
	ldr	r4, [ip, #20]
	cmp	r4, #0
	blt _a0371A4
	cmp	r4, r9
	bne _a0371E0
	ldr	r4, [ip, #24]
	cmp	r4, #0
	blt _a0371B8
	cmp	r4, r8
	bne _a0371E0
	ldr	r4, [ip, #28]
	cmp	r4, #0
	blt _a0371CC
	cmp	r4, r7
	bne _a0371E0
	ldr	ip, [ip, #32]
	cmp	ip, #0
	blt _a0371F0
	cmp	ip, r6
	beq _a0371F0
	add	r0, r0, #1
	cmp	r0, r5
	blt _a037128
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0371F4 @ 0x0371F4 (1164 B) ---- */
	.section .t0371F4,"ax",%progbits
	.global _f0371F4
_f0371F4:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r2
	sub	sp, sp, #40	@ 0x28
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r0, #2
	bcs _a0374A4
	ldr	r0, [sp, #44]	@ 0x2c
	cmp	r0, #0
	ble _a0374A4
	cmp	r0, #1
	bgt _a0374A4
	ldr	r0, [sp, #40]	@ 0x28
	mov	r5, #0
	add	r1, r0, r0, lsl #6
	add	r0, r1, r0, lsl #9
	ldr	r1, [pc, #1468]	@ 0x377f4
	add	r1, r1, r0, lsl #2
	ldr	r0, [sp, #44]	@ 0x2c
	add	r2, r0, r0, lsl #6
	add	r0, r2, r0, lsl #9
	add	r0, r1, r0, lsl #2
	movw	r1, #2308	@ 0x904
	sub	r4, r0, r1
	mov	r0, #1
	add	r1, r4, r0, lsl #2
	add	r0, r0, #1
	cmp	r0, #10
	str	r5, [r1, #2264]	@ 0x8d8
	blt _a037254
	str	r6, [r4, #2264]	@ 0x8d8
	ldr	r0, [sp, #40]	@ 0x28
	str	r0, [r4, #8]
	ldr	r0, [sp, #44]	@ 0x2c
	str	r0, [r4, #16]
	add	r0, r4, #2144	@ 0x860
	ldrb	r1, [r6, #26]
	strb	r1, [r4, #32]
	ldrb	r1, [r6, #27]
	strb	r1, [r4, #33]	@ 0x21
	ldrb	r1, [r6, #28]
	strb	r1, [r4, #34]	@ 0x22
	ldrh	r1, [r6, #30]
	strh	r1, [r4, #36]	@ 0x24
	ldrh	r1, [r6, #32]
	strh	r1, [r4, #38]	@ 0x26
	ldrh	r1, [r6, #34]	@ 0x22
	strh	r1, [r4, #40]	@ 0x28
	ldrb	r1, [r6, #36]	@ 0x24
	strb	r1, [r4, #42]	@ 0x2a
	ldrb	r1, [r6, #37]	@ 0x25
	strb	r1, [r4, #43]	@ 0x2b
	ldrb	r1, [r6, #38]	@ 0x26
	strb	r1, [r4, #44]	@ 0x2c
	mov	r1, #120	@ 0x78
	/* 372CC: blx	0x5419c */
	.word 0xFA0073B2
	mov	r0, #1
	movw	r2, #2047	@ 0x7ff
	str	r0, [r6]
	add	r1, r4, #78	@ 0x4e
	mov	r0, r6
	bl _a03A5F0
	movs	r8, r0
	bmi _a0374A4
	mvn	r1, #0
	ldrh	r0, [r4, #80]	@ 0x50
	cmp	r8, r0
	movgt	r8, r0
	add	r0, r4, #78	@ 0x4e
	add	ip, r4, r8
	mov	r3, r8
	add	r9, ip, #78	@ 0x4e
	cmp	r9, r0
	bne _a037360
	mov	r0, #0
	strb	r0, [ip, #78]	@ 0x4e
	cmp	r1, #0
	blt _a0374A4
	mov	r0, r6
	bl _a03A684
	ldr	fp, [pc, #1204]	@ 0x377ec
	mov	r9, #0
	mov	r5, r9
	ldr	r0, [fp]
	cmp	r0, #0
	ldrgt	sl, [pc, #1188]	@ 0x377f0
	ble _a0373E8
	ldr	r0, [pc, #1188]	@ 0x377f8
	ldr	r0, [r0, r5, lsl #2]
	cmp	r0, #0
	bne _a0373C4
	b _a037394
	ldrb	r2, [r0]
	cmp	r2, #0
	beq _a0374A4
	cmp	r2, r3
	bgt _a0374A4
	ldrb	sl, [r0, #1]
	cmp	sl, #2
	bne _a037388
	cmp	r1, #0
	ldrblt	r1, [r0, #5]
	sub	r3, r3, r2
	add	r0, r0, r2
	b _a037310
	str	r5, [r4, #4]
	mov	r2, r4
	ldr	r0, [sl, r5, lsl #2]
	ldr	r1, [r0, #36]	@ 0x24
	str	r1, [r4, #2304]	@ 0x900
	ldr	r0, [sl, r5, lsl #2]
	ldr	r3, [r0, #36]	@ 0x24
	ldrd	r0, [sp, #40]	@ 0x28
	blx	r3
	ldr	r0, [r4, #4]
	cmp	r0, #0
	bge _a0373DC
	ldr	r0, [fp]
	add	r5, r5, #1
	cmp	r5, r0
	blt _a03734C
	cmp	r9, #0
	beq _a0373E8
	add	sp, sp, #52	@ 0x34
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r5, [r6, #36]	@ 0x24
	ldrb	r1, [r6, #26]
	ldrb	fp, [r6, #27]
	ldrb	r3, [r6, #28]
	ldrh	sl, [r6, #30]
	ldrh	r9, [r6, #32]
	ldrh	r0, [r6, #34]	@ 0x22
	str	r5, [sp, #32]
	ldrb	ip, [r6, #37]	@ 0x25
	str	ip, [sp, #28]
	ldrb	r2, [r6, #38]	@ 0x26
	str	r0, [sp, #8]
	str	r5, [sp, #12]
	str	ip, [sp, #16]
	str	r2, [sp, #20]
	str	sl, [sp]
	ldr	r0, [sp, #40]	@ 0x28
	str	r2, [sp, #24]
	mov	r2, fp
	str	r9, [sp, #4]
	bl _a0370F4
	cmp	r0, #0
	blt _a0374A4
	ldr	r1, [pc, #932]	@ 0x377f0
	ldr	r0, [r1, r0, lsl #2]
	ldr	r0, [r0, #36]	@ 0x24
	str	r0, [sp, #8]
	str	r0, [r4, #2304]	@ 0x900
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq _a0374A4
	str	r8, [sp]
	ldr	r0, [sp]
	mov	fp, #1
	mov	r8, #0
	add	r5, r4, #78	@ 0x4e
	cmp	r0, #0
	ble _a0375F0
	ldrb	r0, [r5]
	str	r0, [sp, #4]
	ldrb	r0, [r5, #1]
	cmp	r0, #4
	ldrbeq	r7, [r5, #2]
	beq _a0375D4
	cmp	r0, #5
	beq _a0374B0
	b _a0375D4
	add	sp, sp, #52	@ 0x34
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r2, [r5, #5]
	add	r8, r8, #1
	ldrb	r0, [r5, #4]
	ldrb	ip, [r5, #2]
	ldrb	r1, [r5, #3]
	add	r0, r0, r2, lsl #8
	ldrb	r3, [r5, #6]
	uxth	r2, r0
	add	r0, r8, r8, lsl #1
	add	r0, r4, r0, lsl #2
	strb	ip, [r0, #2144]	@ 0x860
	strb	r1, [r0, #2145]	@ 0x861
	str	r2, [r0, #2148]	@ 0x864
	str	r3, [r0, #2152]	@ 0x868
	ldr	r0, [sp, #32]
	cmp	r0, #8
	beq _a037500
	cmp	r0, #3
	beq _a037528
	b _a0375A8
	ldr	r0, [sp, #28]
	cmp	r0, #6
	bne _a0375A8
	ldr	r0, [sp, #24]
	cmp	r0, #80	@ 0x50
	bne _a0375A8
	mov	r0, #3
	bics	r0, r0, r1
	bne _a0375A8
	b _a0375A0
	cmp	fp, #2
	beq _a0375A0
	movw	r0, #7847	@ 0x1ea7
	cmp	sl, r0
	cmpeq	r9, #102	@ 0x66
	bne _a037548
	cmp	r7, #1
	bne _a0375A0
	movw	r0, #9639	@ 0x25a7
	cmp	sl, r0
	bne _a037568
	movw	r0, #64097	@ 0xfa61
	cmp	r9, r0
	bne _a037568
	cmp	r7, #1
	bne _a0375A0
	movw	r0, #1118	@ 0x45e
	cmp	sl, r0
	bne _a037588
	movw	r0, #1970	@ 0x7b2
	cmp	r9, r0
	bne _a037588
	cmp	r7, #1
	bne _a0375A0
	movw	r0, #1390	@ 0x56e
	cmp	sl, r0
	cmpeq	r9, #308	@ 0x134
	bne _a0375A8
	cmp	r7, #1
	beq _a0375A8
	sub	r8, r8, #1
	b _a0375D4
	mov	r1, r5
	mov	r0, r6
	str	r7, [r4, #2128]	@ 0x850
	bl _a039B54
	cmp	r0, #0
	beq _a037610
	mov	r1, #0
	str	r1, [r0]
	add	r1, r4, r8, lsl #2
	add	fp, fp, #1
	str	r0, [r1, #2264]	@ 0x8d8
	ldr	r0, [sp, #4]
	add	r5, r5, r0
	ldrd	r0, [sp]
	sub	r0, r0, r1
	cmp	r0, #0
	str	r0, [sp]
	bgt _a037480
	str	fp, [r4, #28]
	ldr	r3, [sp, #8]
	mov	r2, r4
	ldrd	r0, [sp, #40]	@ 0x28
	blx	r3
	add	sp, sp, #52	@ 0x34
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	fp, #1
	mov	r5, #1
	movgt	r7, #0
	ble _a037644
	add	r6, r4, r5, lsl #2
	ldr	r0, [r6, #2264]	@ 0x8d8
	cmp	r0, #0
	beq _a037638
	bl _a039F6C
	str	r7, [r6, #2264]	@ 0x8d8
	add	r5, r5, #1
	cmp	r5, fp
	blt _a037620
	mov	r0, #0
	str	r0, [r4, #2264]	@ 0x8d8
	add	sp, sp, #52	@ 0x34
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r0, #2
	bcs _a037678
	cmp	r1, #0
	ble _a037678
	cmp	r1, #1
	bgt _a037678
	cmp	r2, #0
	bne _a037680
	mvn	r0, #0
	bx	lr

/* ---- f_037680 @ 0x037680 (320 B) ---- */
	.section .t037680,"ax",%progbits
	.global _f037680
_f037680:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r2
	ldr	r3, [pc, #356]	@ 0x377f4
	add	r2, r0, r0, lsl #6
	add	r2, r2, r0, lsl #9
	add	r2, r3, r2, lsl #2
	add	r3, r1, r1, lsl #6
	add	r3, r3, r1, lsl #9
	add	r2, r2, r3, lsl #2
	movw	r3, #2308	@ 0x904
	sub	r6, r2, r3
	ldr	r3, [r6, #2304]	@ 0x900
	cmp	r3, #0
	beq _a0376C0
	mov	r2, #0
	blx	r3
	ldr	r0, [r4, #8]
	ldr	r7, [r6, #28]
	ldr	r1, [r0, #72]	@ 0x48
	cmp	r1, r4
	bne _a0376DC
	add	r0, r0, #64	@ 0x40
	bl _a039F6C
	cmp	r7, #1
	mov	r4, #1
	mov	r8, #0
	ble _a037710
	add	r5, r6, r4, lsl #2
	ldr	r0, [r5, #2264]	@ 0x8d8
	cmp	r0, #0
	beq _a037704
	bl _a039F6C
	str	r8, [r5, #2264]	@ 0x8d8
	add	r4, r4, #1
	cmp	r4, r7
	blt _a0376EC
	mov	r0, #0
	str	r8, [r6, #2264]	@ 0x8d8
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r3, [pc, #200]	@ 0x377ec
	mov	r1, #0
	ldr	r2, [r3]
	cmp	r2, #12
	mvnge	r0, #0
	bge _a0377BC
	ldr	ip, [r0]
	cmp	ip, #0
	ldr	ip, [r0, #4]
	movge	r1, #1
	cmp	ip, #0
	ldr	ip, [r0, #8]
	movge	r1, #1
	cmp	ip, #0
	ldr	ip, [r0, #12]
	movge	r1, #1
	cmp	ip, #0
	ldr	ip, [r0, #16]
	movge	r1, #1
	cmp	ip, #0
	ldr	ip, [r0, #20]
	movge	r1, #1
	cmp	ip, #0
	ldr	ip, [r0, #24]
	movge	r1, #1
	cmp	ip, #0
	ldr	ip, [r0, #28]
	movge	r1, #1
	cmp	ip, #0
	ldr	ip, [r0, #32]
	movge	r1, #1
	cmp	ip, #0
	add	ip, r2, #1
	str	ip, [r3]
	movge	r1, #1
	ldr	r3, [pc, #64]	@ 0x377f0
	str	r0, [r3, r2, lsl #2]
	add	r0, r3, #48	@ 0x30
	str	r1, [r0, r2, lsl #2]
	mov	r0, #0
	bx	lr

/* ---- f_0377C0 @ 0x0377C0 (60 B) ---- */
	.section .t0377C0,"ax",%progbits
	.global _f0377C0
_f0377C0:
	b _a03771C
	add	r2, r0, r0, lsl #6
	add	r0, r2, r0, lsl #9
	ldr	r2, [pc, #32]	@ 0x377f4
	add	r0, r2, r0, lsl #2
	add	r2, r1, r1, lsl #6
	add	r1, r2, r1, lsl #9
	add	r0, r0, r1, lsl #2
	movw	r1, #2308	@ 0x904
	sub	r0, r0, r1
	bx	lr
	addcs	r5, r3, r0, lsl r1
	addscs	r1, r6, r0, ror #6
	addscs	r1, r6, r0, asr #7
	umullscs	r1, r6, r0, r3

/* ---- f_0377FC @ 0x0377FC (188 B) ---- */
	.section .t0377FC,"ax",%progbits
	.global _f0377FC
_f0377FC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r0, #0
	ldr	r6, [pc, #2340]	@ 0x38130
	mov	r4, r0
	ldr	r8, [pc, #2336]	@ 0x38134
	add	r7, r8, #2480	@ 0x9b0
	str	r0, [r6]
	rsb	r0, r4, r4, lsl #5
	add	r0, r0, r0, lsl #2
	add	r5, r8, r0, lsl #3
	mov	r0, r4
	mov	r1, r5
	bl _a03A800
	cmp	r0, #0
	bge _a037840
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	add	r0, r4, r4, lsl #7
	mov	r2, #1
	add	r3, r7, r0, lsl #8
	ldr	r0, [r6]
	add	ip, r2, r2, lsl #7
	rsb	r1, r2, r2, lsl #3
	add	r2, r2, #1
	add	ip, r3, ip, lsl #6
	add	r1, r5, r1, lsl #4
	add	ip, ip, r0
	cmp	r2, #4
	sub	ip, ip, #8256	@ 0x2040
	bic	ip, ip, r0
	str	ip, [r1, #136]	@ 0x88
	ble _a037850
	ldr	r0, [r5, #36]	@ 0x24
	bl _a04D980
	ldr	r0, [r5, #40]	@ 0x28
	bl _a04D980
	mov	r0, r4
	bl _a03A4FC
	add	r4, r4, #1
	cmp	r4, #2
	blt _a037818
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	bx	lr
	mov	r0, #0
	bx	lr

/* ---- f_0378B8 @ 0x0378B8 (36 B) ---- */
	.section .t0378B8,"ax",%progbits
	.global _f0378B8
_f0378B8:
	ldr	r1, [r0, #12]
	mov	r2, #256	@ 0x100
	ldr	r0, [r0, #4]
	ldr	r3, [pc, #2156]	@ 0x38138
	ldr	r0, [r0, #8]
	ldr	r1, [r3, r1, lsl #2]
	strh	r2, [r0, r1]
	mov	r0, #0
	bx	lr

/* ---- f_0378DC @ 0x0378DC (40 B) ---- */
	.section .t0378DC,"ax",%progbits
	.global _f0378DC
_f0378DC:
	ldr	r0, [r1]
	cmp	r0, #1
	moveq	r0, #0
	beq _a037900
	ldr	r2, [r1, #20]!
	ldr	r0, [r1, #4]
	cmp	r0, #0
	movne	r0, #128	@ 0x80
	orr	r0, r0, r2
	bx	lr

/* ---- f_037904 @ 0x037904 (132 B) ---- */
	.section .t037904,"ax",%progbits
	.global _f037904
_f037904:
	push	{r4, r5, r6, lr}
	mov	r6, r1
	ldrd	r4, [r0, #8]
	cmp	r4, #0
	beq _a037980
	ldr	r0, [r0, #4]
	cmp	r0, #0
	movne	r3, #1
	beq _a037970
	rsb	r0, r3, r3, lsl #3
	add	r0, r4, r0, lsl #4
	add	ip, r0, #64	@ 0x40
	ldr	r0, [r0, #80]	@ 0x50
	cmp	r0, #0
	beq _a037974
	ldr	r0, [ip, #8]
	cmp	r0, #0
	beq _a037974
	ldr	r0, [r0, #12]
	cmp	r0, r5
	bne _a037974
	mov	r1, ip
	mov	r0, #0
	bl _a0378DC
	cmp	r0, r6
	bne _a037974
	mov	r0, ip
	pop	{r4, r5, r6, pc}
	add	r3, r3, #1
	cmp	r3, #10
	blt _a037928
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_037988 @ 0x037988 (52 B) ---- */
	.section .t037988,"ax",%progbits
	.global _f037988
_f037988:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r4, r1
	mov	r6, r0
	bl _a03A790
	ldr	r0, [r6, #8]
	mov	r3, #39	@ 0x27
	and	r2, r5, #39	@ 0x27
	ldrh	ip, [r0, r4]
	and	ip, ip, r3
	cmp	ip, r2
	bne _a0379A8
	pop	{r4, r5, r6, pc}

/* ---- f_0379BC @ 0x0379BC (676 B) ---- */
	.section .t0379BC,"ax",%progbits
	.global _f0379BC
_f0379BC:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r0, [r0, #56]	@ 0x38
	sub	sp, sp, #20
	mov	r7, #0
	movs	r5, r3
	mov	r6, r1
	mov	r8, r7
	str	r0, [sp, #4]
	sub	fp, r7, #1004	@ 0x3ec
	ldr	r0, [r4, #100]	@ 0x64
	mov	r9, #129	@ 0x81
	mov	sl, #500	@ 0x1f4
	str	r0, [sp, #8]
	beq _a037AF8
	ldr	r0, [r6, #4]
	cmp	r0, #0
	beq _a037BD8
	ldr	r0, [r6, #48]	@ 0x30
	cmp	r0, #0
	bne _a037BD8
	str	r8, [r4, #88]	@ 0x58
	ldr	r0, [r4, #8]
	strh	r8, [r0, #96]	@ 0x60
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #92]	@ 0x5c
	orr	r1, r1, #272	@ 0x110
	strh	r1, [r0, #92]	@ 0x5c
	mvn	r1, #0
	ldr	r0, [sp, #4]
	bl _a051A8C
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #32]
	and	r1, r1, #256	@ 0x100
	orr	r1, r1, #32
	strh	r1, [r0, #32]
	mov	r2, #32
	mov	r1, r2
	mov	r0, r4
	bl _a037988
	ldr	r0, [sp, #28]
	cmp	r5, #0
	sub	r1, r5, #1
	ble _a037A84
	ldr	r3, [r4, #8]
	ldrb	r2, [r0], #1
	strb	r2, [r3, #23]
	subs	r2, r1, #0
	sub	r1, r1, #1
	bgt _a037A6C
	ldr	r1, [r4, #8]
	mov	r0, #32768	@ 0x8000
	strh	r0, [r1, #34]	@ 0x22
	ldr	r0, [sp, #4]
	bl _a050268
	ldr	r0, [sp, #8]
	mov	r1, #0
	bl _a04DDD8
	rsb	r0, r7, r7, lsl #3
	add	r0, r4, r0, lsl #4
	str	r8, [r0, #132]	@ 0x84
	ldr	r0, [r4, #8]
	strh	r9, [r0, #96]	@ 0x60
	add	r3, sp, #12
	ldr	r0, [sp, #8]
	mov	r2, #1
	mov	r1, #27
	str	sl, [sp]
	bl _a051864
	cmp	r0, #0
	bne _a037BD8
	ldr	r0, [sp, #12]
	tst	r0, #8
	tsteq	r0, #16
	bne _a037BD8
	tst	r0, #2
	bne _a037BC8
	tst	r0, #1
	beq _a037BD8
	ldr	r0, [r6, #4]
	cmp	r0, #0
	beq _a037BD8
	ldr	r0, [r6, #48]	@ 0x30
	cmp	r0, #0
	bne _a037BD8
	rsb	r1, r7, r7, lsl #3
	mov	r0, #1
	add	r6, r4, r1, lsl #4
	str	r0, [r6, #88]	@ 0x58
	ldr	r0, [r4, #8]
	strh	r8, [r0, #96]	@ 0x60
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #92]	@ 0x5c
	bic	r1, r1, #16
	strh	r1, [r0, #92]	@ 0x5c
	mvn	r1, #0
	ldr	r0, [sp, #4]
	bl _a051A8C
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #32]
	bic	r1, r1, #39	@ 0x27
	strh	r1, [r0, #32]
	mov	r2, #0
	mov	r1, #32
	mov	r0, r4
	bl _a037988
	ldr	r1, [r4, #8]
	mov	r0, #16384	@ 0x4000
	strh	r0, [r1, #34]	@ 0x22
	ldr	r0, [sp, #4]
	bl _a050268
	ldr	r0, [sp, #8]
	mov	r1, #0
	bl _a04DDD8
	str	r8, [r6, #132]	@ 0x84
	ldr	r0, [r4, #8]
	strh	r9, [r0, #96]	@ 0x60
	add	r3, sp, #12
	ldr	r0, [sp, #8]
	mov	r2, #1
	mov	r1, #27
	str	sl, [sp]
	bl _a051864
	cmp	r0, #0
	bne _a037BD8
	ldr	r0, [sp, #12]
	tst	r0, #8
	tsteq	r0, #16
	bne _a037BD8
	tst	r0, #2
	beq _a037BD0
	mov	r5, fp
	b _a037BDC
	tst	r0, #1
	bne _a037BDC
	mvn	r5, #0
	ldr	r0, [r4, #8]
	strh	r8, [r0, #96]	@ 0x60
	cmp	r5, #0
	movlt	r6, #0
	bge _a037C54
	ldr	r0, [r4, #8]
	ldrh	r0, [r0, #96]	@ 0x60
	tst	r0, #32
	beq _a037C14
	mov	r0, #5
	bl _a04F7C0
	add	r6, r6, #1
	cmp	r6, #50	@ 0x32
	blt _a037BF0
	ldr	r0, [sp, #4]
	mvn	r1, #0
	bl _a051A8C
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #32]
	bic	r1, r1, #7
	orr	r2, r1, #32
	strh	r2, [r0, #32]
	mov	r1, #32
	mov	r0, r4
	bl _a037988
	ldr	r1, [r4, #8]
	mov	r0, #16384	@ 0x4000
	strh	r0, [r1, #34]	@ 0x22
	ldr	r0, [sp, #4]
	bl _a050268
	add	sp, sp, #36	@ 0x24
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_037C60 @ 0x037C60 (620 B) ---- */
	.section .t037C60,"ax",%progbits
	.global _f037C60
_f037C60:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r0, [r0, #56]	@ 0x38
	sub	sp, sp, #12
	mov	r6, r1
	mov	r7, #0
	mov	r9, #16384	@ 0x4000
	str	r0, [sp, #4]
	ldr	r0, [r1, #4]
	ldr	fp, [r4, #100]	@ 0x64
	cmp	r0, #0
	beq _a037E48
	ldr	r0, [r6, #48]	@ 0x30
	cmp	r0, #0
	bne _a037E48
	mov	r0, #1
	str	r0, [r4, #88]	@ 0x58
	str	r7, [r4, #120]	@ 0x78
	strd	r2, [r4, #112]	@ 0x70
	ldr	r0, [r4, #8]
	strh	r7, [r0, #96]	@ 0x60
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #92]	@ 0x5c
	bic	r1, r1, #272	@ 0x110
	strh	r1, [r0, #92]	@ 0x5c
	mvn	r1, #0
	ldr	r0, [sp, #4]
	bl _a051A8C
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #32]
	bic	r1, r1, #39	@ 0x27
	strh	r1, [r0, #32]
	mov	r2, #0
	mov	r1, #32
	mov	r0, r4
	bl _a037988
	ldr	r0, [r4, #8]
	strh	r9, [r0, #34]	@ 0x22
	ldr	r0, [sp, #4]
	bl _a050268
	mov	r1, #0
	mov	r0, fp
	bl _a04DDD8
	str	r7, [r4, #132]	@ 0x84
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #96]	@ 0x60
	orr	r1, r1, #129	@ 0x81
	strh	r1, [r0, #96]	@ 0x60
	mov	sl, #500	@ 0x1f4
	add	r3, sp, #8
	mov	r2, #1
	mov	r1, #27
	mov	r0, fp
	str	sl, [sp]
	bl _a051864
	cmp	r0, #0
	bne _a037E48
	ldr	r0, [sp, #8]
	tst	r0, #8
	tsteq	r0, #16
	bne _a037E48
	tst	r0, #2
	ldr	r8, [pc, #988]	@ 0x3813c
	bne _a037E38
	tst	r0, #1
	beq _a037E48
	ldr	r0, [r6, #4]
	ldr	r5, [r4, #120]	@ 0x78
	cmp	r0, #0
	beq _a037E48
	ldr	r0, [r6, #48]	@ 0x30
	cmp	r0, #0
	bne _a037E48
	str	r7, [r4, #88]	@ 0x58
	ldr	r0, [r4, #8]
	strh	r7, [r0, #96]	@ 0x60
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #92]	@ 0x5c
	orr	r1, r1, #16
	strh	r1, [r0, #92]	@ 0x5c
	mvn	r1, #0
	ldr	r0, [sp, #4]
	bl _a051A8C
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #32]
	and	r1, r1, #256	@ 0x100
	orr	r1, r1, #32
	strh	r1, [r0, #32]
	mov	r2, #32
	mov	r1, r2
	mov	r0, r4
	bl _a037988
	ldr	r1, [r4, #8]
	mov	r0, #49152	@ 0xc000
	strh	r0, [r1, #34]	@ 0x22
	ldr	r0, [sp, #4]
	bl _a050268
	mov	r1, #0
	mov	r0, fp
	bl _a04DDD8
	str	r7, [r4, #132]	@ 0x84
	mov	r0, #129	@ 0x81
	ldr	r1, [r4, #8]
	strh	r0, [r1, #96]	@ 0x60
	add	r3, sp, #8
	mov	r2, #1
	mov	r1, #27
	mov	r0, fp
	str	sl, [sp]
	bl _a051864
	cmp	r0, #0
	bne _a037E48
	ldr	r0, [sp, #8]
	tst	r0, #8
	tsteq	r0, #16
	bne _a037E48
	tst	r0, #2
	beq _a037E40
	mov	r5, r8
	b _a037E4C
	tst	r0, #1
	bne _a037E4C
	mvn	r5, #0
	ldr	r0, [r4, #8]
	strh	r7, [r0, #96]	@ 0x60
	cmp	r5, #0
	movlt	r6, #0
	bge _a037EC0
	ldr	r0, [r4, #8]
	ldrh	r0, [r0, #96]	@ 0x60
	tst	r0, #32
	beq _a037E84
	mov	r0, #5
	bl _a04F7C0
	add	r6, r6, #1
	cmp	r6, #50	@ 0x32
	blt _a037E60
	ldr	r0, [sp, #4]
	mvn	r1, #0
	bl _a051A8C
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #32]
	bic	r1, r1, #7
	orr	r2, r1, #32
	strh	r2, [r0, #32]
	mov	r1, #32
	mov	r0, r4
	bl _a037988
	ldr	r0, [r4, #8]
	strh	r9, [r0, #34]	@ 0x22
	ldr	r0, [sp, #4]
	bl _a050268
	add	sp, sp, #12
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_037ECC @ 0x037ECC (108 B) ---- */
	.section .t037ECC,"ax",%progbits
	.global _f037ECC
_f037ECC:
	cmp	r0, #0
	beq _a037EE0
	ldr	r1, [r0, #8]
	cmp	r1, #0
	bne _a037EE8
	mvn	r0, #0
	bx	lr
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldrb	r3, [r0, #24]
	ldr	ip, [pc, #584]	@ 0x38140
	ldrb	r4, [r0, #20]
	ldr	r2, [r0, #12]
	add	r3, ip, r3, lsl #1
	ldr	r1, [r1, #8]
	ldrb	ip, [r0, #25]
	ldrb	r0, [r0, #21]
	ldrh	r3, [r3]
	orr	ip, ip, r4, lsl #11
	lsl	r0, r0, #8
	orr	r0, r0, r3, lsl #6
	ldr	r3, [pc, #544]	@ 0x38144
	orr	r0, r0, ip
	ldr	r2, [r3, r2, lsl #2]
	strh	r0, [r1, r2]
	mov	r0, #0
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_037F38 @ 0x037F38 (528 B) ---- */
	.section .t037F38,"ax",%progbits
	.global _f037F38
_f037F38:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movs	r5, r1
	sub	sp, sp, #12
	mov	r6, r2
	mov	r7, #0
	mvneq	r0, #0
	beq _a038128
	ldr	r4, [r5, #8]
	mvn	r1, #0
	ldr	fp, [r4, #1192]	@ 0x4a8
	mov	r0, fp
	bl _a051A8C
	ldr	r0, [r5, #4]
	mov	r8, #0
	cmp	r0, #0
	beq _a0380EC
	ldr	r0, [r5, #48]	@ 0x30
	cmp	r0, #0
	bne _a0380EC
	ldr	r0, [r5, #44]	@ 0x2c
	str	r0, [r4, #140]	@ 0x8c
	ldr	r0, [r5, #48]	@ 0x30
	str	r0, [r4, #144]	@ 0x90
	mov	r0, r5
	str	r5, [r4, #72]	@ 0x48
	bl _a037ECC
	ldrb	r0, [r5, #22]
	cmp	r0, #0
	bne _a037FC8
	ldrb	r0, [r5, #24]
	cmp	r0, #2
	bne _a037FC8
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #60]	@ 0x3c
	orr	r1, r1, #256	@ 0x100
	strh	r1, [r0, #60]	@ 0x3c
	mov	r9, #16384	@ 0x4000
	mov	sl, #500	@ 0x1f4
	ldr	r0, [r5, #16]
	str	r0, [r4, #108]	@ 0x6c
	ldrb	r1, [r5, #12]
	orr	r0, r0, r1, lsl #12
	ldr	r1, [r4, #8]
	strh	r0, [r1, #94]	@ 0x5e
	ldrh	r0, [r6]
	ldr	r1, [r4, #8]
	strh	r0, [r1, #84]	@ 0x54
	ldrh	r0, [r6, #2]
	ldr	r1, [r4, #8]
	strh	r0, [r1, #86]	@ 0x56
	ldrh	r0, [r6, #4]
	ldr	r1, [r4, #8]
	strh	r0, [r1, #88]	@ 0x58
	ldrh	r0, [r6, #6]
	ldr	r1, [r4, #8]
	strh	r0, [r1, #90]	@ 0x5a
	ldr	r0, [r4, #8]
	strh	r8, [r0, #92]	@ 0x5c
	mvn	r1, #3
	ldr	r0, [r4, #28]
	bl _a04DDD8
	ldr	r0, [r4, #8]
	strh	r9, [r0, #96]	@ 0x60
	add	r3, sp, #4
	str	sl, [sp]
	mov	r2, #1
	ldr	r0, [r4, #28]
	mov	r1, #3
	bl _a051864
	cmp	r0, #0
	beq _a03806C
	ldr	r0, [r4, #8]
	mvn	r7, #0
	ldrh	r1, [r0, #96]	@ 0x60
	orr	r1, r1, #2048	@ 0x800
	strh	r1, [r0, #96]	@ 0x60
	b _a0380F0
	ldr	r0, [sp, #4]
	tst	r0, #2
	beq _a038088
	add	r7, r7, #1
	cmp	r7, #3
	blt _a037FD0
	b _a0380EC
	ldrb	r0, [r6]
	mov	r1, r5
	ldr	r2, [sp, #24]
	ldr	r3, [sp, #64]	@ 0x40
	tst	r0, #128	@ 0x80
	mov	r0, r4
	beq _a0380AC
	bl _a037C60
	b _a0380B0
	bl _a0379BC
	mov	r7, r0
	ldrb	r0, [r6]
	tst	r0, #224	@ 0xe0
	bne _a0380F0
	ldrb	r0, [r6, #1]
	cmp	r0, #1
	bne _a0380F0
	mov	r0, r5
	ldrh	r1, [r6, #4]
	bl _a037904
	cmp	r0, #0
	beq _a0380EC
	bl _a0378B8
	cmp	r0, #0
	beq _a0380F0
	mvn	r7, #0
	ldrb	r0, [r5, #22]
	cmp	r0, #0
	bne _a038118
	ldrb	r0, [r5, #24]
	cmp	r0, #2
	bne _a038118
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #60]	@ 0x3c
	bic	r1, r1, #256	@ 0x100
	strh	r1, [r0, #60]	@ 0x3c
	mov	r0, fp
	str	r8, [r4, #72]	@ 0x48
	bl _a050268
	mov	r0, r7
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r5, r3, r4, lsl r1
	addscs	r2, r6, r8, asr #11
	subcs	r4, r2, ip, asr ip
	/* 3813C: @ <UNDEFINED> instruction: 0xfffffc14 */
	.word 0xFFFFFC14
	subcs	r4, r2, ip, lsr #24
	umaalcs	r4, r2, ip, ip

/* ---- f_038148 @ 0x038148 (28 B) ---- */
	.section .t038148,"ax",%progbits
	.global _f038148
_f038148:
	push	{r3, lr}
	ldr	ip, [sp, #8]
	str	ip, [sp]
	bl _a037F38
	pop	{r3, pc}
	mov	r0, #0
	bx	lr

/* ---- f_038164 @ 0x038164 (20 B) ---- */
	.section .t038164,"ax",%progbits
	.global _f038164
_f038164:
	ldr	ip, [r0, #8]
	mov	r3, #0
	strh	r3, [ip, r1]
	mov	r1, r2
	b _a03815C

/* ---- f_038178 @ 0x038178 (40 B) ---- */
	.section .t038178,"ax",%progbits
	.global _f038178
_f038178:
	cmp	r0, #0
	moveq	r0, #24
	beq _a038194
	cmp	r0, #1
	mvnne	r0, #0
	moveq	r0, #28
	bne _a03819C
	str	r0, [r1]
	mov	r0, #0
	bx	lr

/* ---- f_0381A0 @ 0x0381A0 (132 B) ---- */
	.section .t0381A0,"ax",%progbits
	.global _f0381A0
_f0381A0:
	push	{r4, r5}
	mov	r3, #1
	ldr	ip, [r0, #8]
	bics	r3, r3, r1
	mov	r4, #32
	add	ip, ip, #22
	beq _a0381E8
	and	r5, r2, #1
	add	r2, r2, r2, lsr #31
	asr	r3, r2, #1
	cmp	r3, #0
	ble _a0381E4
	ldrh	r2, [r1], #2
	strh	r2, [ip]
	sub	r3, r3, #1
	cmp	r3, #0
	bgt _a0381D0
	mov	r2, r5
	ldr	r0, [r0, #8]
	add	r3, ip, #1
	ldrh	ip, [r0, r4]
	bic	ip, ip, #3072	@ 0xc00
	strh	ip, [r0, r4]
	cmp	r2, #0
	ble _a038218
	ldrb	r0, [r1], #1
	strb	r0, [r3]
	sub	r2, r2, #1
	cmp	r2, #0
	bgt _a038204
	mov	r0, #0
	pop	{r4, r5}
	bx	lr

/* ---- f_038224 @ 0x038224 (672 B) ---- */
	.section .t038224,"ax",%progbits
	.global _f038224
_f038224:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	movs	r9, r1
	sub	sp, sp, #28
	ldrne	r6, [r4, #60]	@ 0x3c
	moveq	r6, #2
	mov	fp, r3
	mvn	r1, #0
	add	r0, r4, r6, lsl #2
	ldr	r0, [r0, #48]	@ 0x30
	str	r0, [sp, #4]
	ldr	r0, [pc, #2184]	@ 0x38ae0
	ldr	r5, [r0, r6, lsl #2]
	add	r0, r0, #12
	ldr	sl, [r0, r6, lsl #2]
	sub	r0, r0, #52	@ 0x34
	ldr	r7, [r0, r9, lsl #2]
	rsb	r0, r9, r9, lsl #3
	add	r0, r4, r0, lsl #4
	str	r0, [sp, #20]
	ldr	r0, [r0, #100]	@ 0x64
	str	r0, [sp, #8]
	ldr	r0, [sp, #4]
	bl _a051A8C
	ldr	r0, [sp, #36]	@ 0x24
	uxth	r8, r9
	tst	r0, #1
	ldr	r0, [r4, #8]
	orreq	r8, r8, #1024	@ 0x400
	cmp	r6, #2
	ldrh	r1, [r0, r5]
	cmpne	fp, #0
	orrne	r8, r8, #4096	@ 0x1000
	and	r1, r1, #256	@ 0x100
	orr	r1, r1, r8
	strh	r1, [r0, r5]
	mov	r2, r8
	mov	r1, r5
	mov	r0, r4
	bl _a037988
	ldr	r1, [r4, #8]
	mov	r0, #0
	strh	r0, [r1, r7]
	cmp	fp, #0
	beq _a03836C
	cmp	r6, #2
	beq _a0382F8
	add	r1, sp, #16
	mov	r0, r6
	bl _a038178
	cmp	r0, #0
	beq _a03830C
	b _a03835C
	ldr	r1, [sp, #36]	@ 0x24
	mov	r2, fp
	mov	r0, r4
	bl _a0381A0
	b _a03835C
	ldr	r0, [r4, #8]
	mov	r2, #0
	ldr	r1, [sp, #16]
	add	r0, r0, r1
	mov	r1, fp
	str	r0, [sp]
	ldr	r3, [r4]
	ldr	r0, [sp, #36]	@ 0x24
	mov	r0, #0
	cmp	r0, #0
	bge _a03835C
	mov	r2, r9
	mov	r1, r7
	mov	r0, r4
	bl _a038164
	ldr	r0, [sp, #4]
	bl _a050268
	add	sp, sp, #44	@ 0x2c
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [r4, #8]
	mov	r0, #32768	@ 0x8000
	strh	r0, [r1, sl]
	b _a038378
	ldr	r1, [r4, #8]
	mov	r0, #49152	@ 0xc000
	strh	r0, [r1, sl]
	cmp	r6, #2
	cmpne	fp, #0
	beq _a038398
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, r5]
	movw	r2, #4103	@ 0x1007
	bic	r1, r1, r2
	strh	r1, [r0, r5]
	ldr	r0, [sp, #4]
	bl _a050268
	ldr	r0, [sp, #8]
	mov	r1, #0
	bl _a04DDD8
	ldr	r0, [sp, #20]
	mov	r9, #0
	str	r9, [r0, #132]	@ 0x84
	mov	r0, #1
	ldr	r1, [r4, #8]
	strh	r0, [r1, r7]
	mov	r0, #500	@ 0x1f4
	str	r0, [sp]
	add	r3, sp, #12
	ldr	r0, [sp, #8]
	mov	r2, #1
	mov	r1, #27
	bl _a051864
	cmp	r0, #0
	ldr	r0, [sp, #12]
	mov	r6, #0
	mvnne	r6, #0
	tst	r0, #8
	mvnne	r6, #0
	tst	r0, #16
	mvnne	r6, #0
	tst	r0, #2
	ldrne	r6, [pc, #-720]	@ 0x3813c
	and	r0, r0, #1
	orrs	r0, r0, r6
	mvneq	r6, #0
	beq _a038420
	cmp	r6, #0
	beq _a0384B8
	ldr	r0, [sp, #4]
	mvn	r1, #0
	bl _a051A8C
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, r5]
	and	r1, r1, #256	@ 0x100
	orr	r1, r1, r8
	strh	r1, [r0, r5]
	mov	r2, r8
	mov	r1, r5
	mov	r0, r4
	bl _a037988
	ldr	r0, [r4, #8]
	strh	r9, [r0, r7]
	mov	r0, #16384	@ 0x4000
	ldr	r1, [r4, #8]
	strh	r0, [r1, sl]
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, r5]
	and	r1, r1, #256	@ 0x100
	strh	r1, [r0, r5]
	ldr	r0, [sp, #4]
	bl _a050268
	mov	r5, #0
	ldr	r0, [r4, #8]
	ldrh	r0, [r0, r7]
	tst	r0, #32
	beq _a0384A4
	mov	r0, #5
	bl _a04F7C0
	add	r5, r5, #1
	cmp	r5, #50	@ 0x32
	blt _a038480
	ldr	r1, [r4, #8]
	mov	r0, #512	@ 0x200
	strh	r0, [r1, r7]
	ldr	r0, [r4, #8]
	strh	r9, [r0, r7]
	add	sp, sp, #44	@ 0x2c
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0384C4 @ 0x0384C4 (180 B) ---- */
	.section .t0384C4,"ax",%progbits
	.global _f0384C4
_f0384C4:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r1
	ldr	r9, [r0, #4]
	mov	r4, r2
	ldr	r8, [r0, #12]
	mov	sl, r2
	ldr	r0, [r0, #8]
	mvn	r2, #3
	ldr	r1, [r9, #1236]	@ 0x4d4
	add	r2, r2, r8, lsl #2
	ldr	r7, [r1, r2]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq _a038570
	ldr	r0, [r0, #48]	@ 0x30
	cmp	r0, #0
	bne _a038570
	cmp	r4, #0
	beq _a038554
	ble _a03854C
	cmp	r4, r7
	mov	r2, r6
	movgt	r5, r7
	movle	r5, r4
	mov	r3, r5
	mov	r1, r8
	mov	r0, r9
	bl _a038224
	cmp	r0, #0
	bne _a038550
	sub	r4, r4, r5
	cmp	r4, #0
	add	r6, r6, r5
	bgt _a038514
	mov	r0, sl
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r3, #0
	mov	r1, r8
	mov	r2, r3
	mov	r0, r9
	bl _a038224
	cmp	r0, #0
	beq _a03854C
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_038578 @ 0x038578 (20 B) ---- */
	.section .t038578,"ax",%progbits
	.global _f038578
_f038578:
	ldr	r1, [pc, #-1104]	@ 0x38130
	ldr	r1, [r1]
	ands	r0, r0, r1
	mvnne	r0, #0
	bx	lr

/* ---- f_03858C @ 0x03858C (144 B) ---- */
	.section .t03858C,"ax",%progbits
	.global _f03858C
_f03858C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r4, r2
	mov	r8, r1
	mov	r5, #0
	mov	r0, r1
	bl _a038578
	cmp	r0, #0
	cmpne	r4, #0
	beq _a038604
	ble _a0385FC
	ldr	r0, [r6, #72]	@ 0x48
	cmp	r4, #8192	@ 0x2000
	movgt	r7, #8192	@ 0x2000
	movle	r7, r4
	add	r1, r8, r5
	mov	r2, r7
	bl _a05405C
	ldr	r1, [r6, #72]	@ 0x48
	mov	r2, r7
	mov	r0, r6
	bl _a0384C4
	cmp	r0, #0
	blt _a038600
	sub	r4, r4, r0
	cmp	r4, #0
	add	r5, r5, r0
	bgt _a0385B8
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r2, r4
	mov	r1, r8
	mov	r0, r6
	bl _a0384C4
	mov	r5, r0
	b _a0385FC

/* ---- f_03861C @ 0x03861C (444 B) ---- */
	.section .t03861C,"ax",%progbits
	.global _f03861C
_f03861C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r9, r1
	ldr	r4, [r0, #4]
	mov	r1, r0
	ldr	r0, [r0, #12]
	mov	r7, r2
	ldr	r3, [pc, #1192]	@ 0x38ae4
	sub	sp, sp, #8
	ldr	r2, [pc, #-1292]	@ 0x38138
	add	r3, r3, r0, lsl #2
	rsb	ip, r0, r0, lsl #3
	ldr	r8, [r3, #-4]
	add	r5, r4, ip, lsl #4
	ldr	r3, [r1, #8]
	ldr	r6, [r2, r0, lsl #2]
	sub	r2, r2, #40	@ 0x28
	add	r2, r2, r0, lsl #2
	ldr	sl, [r5, #100]	@ 0x64
	ldr	ip, [r3, #4]
	ldr	r2, [r2, #-4]
	cmp	ip, #0
	beq _a038698
	ldr	r3, [r3, #48]	@ 0x30
	cmp	r3, #0
	bne _a038698
	ldr	r3, [r1, #28]
	cmp	r3, #0
	bne _a0386CC
	sub	r0, r0, #1
	cmp	r0, #4
	bcc _a0386A4
	add	sp, sp, #8
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [r4, #8]
	ldrh	r3, [r0, r2]
	orr	r3, r3, #256	@ 0x100
	strh	r3, [r0, r2]
	ldr	r1, [r1, #44]	@ 0x2c
	add	r0, r7, r1
	sub	r0, r0, #1
	bl _a05435C
	ldr	r1, [r4, #8]
	strh	r0, [r1, r8]
	mov	r8, #0
	str	r7, [r5, #116]	@ 0x74
	mov	r1, r8
	str	r8, [r5, #120]	@ 0x78
	mov	r0, sl
	str	r9, [r5, #112]	@ 0x70
	bl _a04DDD8
	str	r8, [r5, #132]	@ 0x84
	mov	r0, #1
	ldr	r1, [r4, #8]
	strh	r0, [r1, r6]
	mvn	r0, #0
	str	r0, [sp]
	add	r3, sp, #4
	mov	r2, #1
	mov	r1, #27
	mov	r0, sl
	bl _a051864
	cmp	r0, #0
	beq _a038724
	mvn	r5, #0
	b _a038754
	ldr	r0, [sp, #4]
	tst	r0, #8
	tsteq	r0, #16
	bne _a03871C
	tst	r0, #2
	ldrne	r5, [pc, #-1540]	@ 0x3813c
	bne _a038754
	tst	r0, #1
	beq _a03871C
	ldr	r5, [r5, #120]	@ 0x78
	cmp	r5, #0
	bge _a0387CC
	ldr	r0, [r4, #8]
	strh	r8, [r0, r6]
	mvn	r1, #0
	ldr	r0, [r4, #56]	@ 0x38
	bl _a051A8C
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #32]
	and	r1, r1, #256	@ 0x100
	strh	r1, [r0, #32]
	mov	r2, #0
	mov	r1, #32
	mov	r0, r4
	bl _a037988
	ldr	r0, [r4, #56]	@ 0x38
	bl _a050268
	mov	r7, #0
	ldr	r0, [r4, #8]
	ldrh	r0, [r0, r6]
	tst	r0, #32
	beq _a0387B8
	mov	r0, #5
	bl _a04F7C0
	add	r7, r7, #1
	cmp	r7, #50	@ 0x32
	blt _a038794
	ldr	r1, [r4, #8]
	mov	r0, #512	@ 0x200
	strh	r0, [r1, r6]
	ldr	r0, [r4, #8]
	strh	r8, [r0, r6]
	add	sp, sp, #8
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_0387D8 @ 0x0387D8 (200 B) ---- */
	.section .t0387D8,"ax",%progbits
	.global _f0387D8
_f0387D8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r8, r0
	mov	r4, r2
	mov	r9, r1
	mov	r6, #0
	mov	r0, r1
	bl _a038578
	cmp	r0, #0
	beq _a038854
	cmp	r4, #0
	ble _a03884C
	ldr	r1, [r8, #72]	@ 0x48
	cmp	r4, #8192	@ 0x2000
	mov	r0, r8
	movgt	r7, #8192	@ 0x2000
	movle	r7, r4
	mov	r2, r7
	bl _a03861C
	movs	r5, r0
	bmi _a038850
	ldr	r1, [r8, #72]	@ 0x48
	add	r0, r9, r6
	mov	r2, r5
	bl _a05405C
	cmp	r5, r7
	sub	r4, r4, r5
	cmpge	r4, #0
	add	r6, r6, r5
	bgt _a038804
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r2, r4
	mov	r1, r9
	mov	r0, r8
	bl _a03861C
	mov	r6, r0
	b _a03884C
	movs	r0, r1
	mov	ip, r2
	mvneq	r0, #0
	beq _a038898
	mov	r2, r3
	ldr	r1, [r0, #24]
	cmp	r1, #0
	mov	r1, ip
	beq _a038894
	b _a0387D8
	b _a03858C
	bx	lr
	b _a03886C

/* ---- f_0388A0 @ 0x0388A0 (88 B) ---- */
	.section .t0388A0,"ax",%progbits
	.global _f0388A0
_f0388A0:
	rsb	r0, r0, r0, lsl #5
	ldr	r2, [pc, #-1912]	@ 0x38134
	mov	ip, #1
	push	{r4}		@ (str r4, [sp, #-4]!)
	add	r0, r0, r0, lsl #2
	add	r3, r2, r0, lsl #3
	mov	r0, #0
	rsb	r2, r0, r0, lsl #3
	add	r2, r3, r2, lsl #4
	ldr	r4, [r2, #80]	@ 0x50
	add	r2, r2, #64	@ 0x40
	cmp	r4, #0
	beq _a0388E0
	ldr	r4, [r2, #76]	@ 0x4c
	cmp	r4, r1
	streq	ip, [r2, #80]	@ 0x50
	add	r0, r0, #1
	cmp	r0, #10
	blt _a0388BC
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	bx	lr

/* ---- f_0388F8 @ 0x0388F8 (496 B) ---- */
	.section .t0388F8,"ax",%progbits
	.global _f0388F8
_f0388F8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r9, r0
	add	r2, r1, #64	@ 0x40
	add	r3, r1, #48	@ 0x30
	add	ip, r1, #66	@ 0x42
	add	r5, r1, #50	@ 0x32
	/* 38910: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	rsb	r0, r0, r0, lsl #5
	ldr	r1, [pc, #-2028]	@ 0x38134
	add	r0, r0, r0, lsl #2
	add	r4, r1, r0, lsl #3
	ldrh	r1, [r2]
	mvn	r0, r1
	strh	r0, [r2]
	ldrh	r2, [r3]
	ldrh	r6, [ip]
	mvn	r0, r6
	strh	r0, [ip]
	ldrh	ip, [r5]
	mov	r5, #0
	mov	r7, r5
	tst	r1, #32768	@ 0x8000
	mov	r8, r7
	mov	r0, r5
	beq _a03896C
	ldr	r0, [r4, #1196]	@ 0x4ac
	add	r0, r0, #1
	str	r0, [r4, #1196]	@ 0x4ac
	mov	r0, #1
	tst	r1, #8192	@ 0x2000
	beq _a038984
	ldr	r0, [r4, #1200]	@ 0x4b0
	add	r0, r0, #1
	str	r0, [r4, #1200]	@ 0x4b0
	mov	r0, #1
	tst	r1, #1024	@ 0x400
	tstne	r2, #1024	@ 0x400
	beq _a0389A8
	ldr	r0, [r4, #1204]	@ 0x4b4
	bic	r2, r2, #1024	@ 0x400
	mov	r5, #8
	add	r0, r0, #1
	str	r0, [r4, #1204]	@ 0x4b4
	mov	r0, #1
	tst	r1, #512	@ 0x200
	tstne	r2, #512	@ 0x200
	beq _a0389CC
	ldr	r0, [r4, #1208]	@ 0x4b8
	bic	r2, r2, #512	@ 0x200
	orr	r5, r5, #16
	add	r0, r0, #1
	str	r0, [r4, #1208]	@ 0x4b8
	mov	r0, #1
	tst	r1, #256	@ 0x100
	tstne	r2, #256	@ 0x100
	beq _a0389F8
	ldr	r0, [r4, #1212]	@ 0x4bc
	bic	r2, r2, #256	@ 0x100
	mov	r8, #1
	add	r0, r0, #1
	str	r0, [r4, #1212]	@ 0x4bc
	mov	r0, #0
	str	r0, [r4, #1188]	@ 0x4a4
	b _a038A14
	cmp	r0, #0
	bne _a038A14
	cmp	r1, #0
	beq _a038A14
	ldr	r0, [r4, #1216]	@ 0x4c0
	add	r0, r0, #1
	str	r0, [r4, #1216]	@ 0x4c0
	strh	r2, [r3]
	tst	r6, #2048	@ 0x800
	tstne	ip, #2048	@ 0x800
	beq _a038A34
	ldr	r0, [r4, #1220]	@ 0x4c4
	orr	r5, r5, #2
	add	r0, r0, #1
	str	r0, [r4, #1220]	@ 0x4c4
	tst	r6, #4096	@ 0x1000
	beq _a038A6C
	ldr	r0, [r4, #1224]	@ 0x4c8
	tst	ip, #4096	@ 0x1000
	add	r0, r0, #1
	str	r0, [r4, #1224]	@ 0x4c8
	beq _a038A6C
	orr	r5, r5, #1
	mov	r1, #0
	mov	r0, r9
	bl _a03A540
	mov	r1, #0
	mov	r0, r9
	bl _a0388A0
	tst	r6, #32
	beq _a038A84
	ldr	r0, [r4, #1228]	@ 0x4cc
	mov	r7, #2
	add	r0, r0, #1
	str	r0, [r4, #1228]	@ 0x4cc
	tst	r6, #16
	beq _a038A9C
	ldr	r0, [r4, #1232]	@ 0x4d0
	orr	r7, r7, #1
	add	r0, r0, #1
	str	r0, [r4, #1232]	@ 0x4d0
	cmp	r5, #0
	beq _a038AB0
	ldr	r0, [r4, #20]
	mov	r1, r5
	bl _a04FF80
	cmp	r8, #0
	beq _a038AC4
	ldr	r0, [r4, #32]
	mov	r1, r8
	bl _a04FF80
	cmp	r7, #0
	beq _a038ADC
	ldr	r0, [r4, #28]
	mov	r1, r7
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a04FF80
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	subcs	r4, r2, r4, lsl #25
	subcs	r4, r2, r8, asr #24

/* ---- f_038AE8 @ 0x038AE8 (208 B) ---- */
	.section .t038AE8,"ax",%progbits
	.global _f038AE8
_f038AE8:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r1
	ldr	r9, [pc, #2272]	@ 0x393d8
	sub	sp, sp, #12
	mov	r6, r0
	mov	r5, #0
	mov	sl, #6
	rsb	r0, r5, r5, lsl #3
	add	r4, r9, r0, lsl #2
	ldr	r7, [r4]
	tst	r8, r7
	beq _a038BA0
	bl _a03A76C
	ldr	r1, [r4, #8]
	mov	fp, r0
	ldr	r0, [r6, #8]
	ldrh	r2, [r0, r1]
	bic	r2, r2, #2048	@ 0x800
	strh	r2, [r0, r1]
	ldr	r0, [r6, #8]
	ldr	r1, [r4, #12]
	ldrh	r2, [r0, r1]
	bic	r2, r2, #2048	@ 0x800
	strh	r2, [r0, r1]
	mvn	r1, r7
	ldr	r0, [r6, #20]
	bl _a04DDD8
	mov	r0, fp
	bl _a03A77C
	ldr	r2, [r6, #8]
	ldr	r0, [r4, #16]
	ldrh	r0, [r2, r0]
	tst	r0, #2
	ldr	r0, [r4, #24]
	ldrh	r1, [r2, r0]
	orreq	r1, r1, #128	@ 0x80
	bicne	r1, r1, #128	@ 0x80
	strh	r1, [r2, r0]
	mov	r3, #0
	mov	r2, r3
	mov	r1, r3
	mov	r0, r6
	str	r5, [sp]
	str	r5, [sp, #4]
	str	sl, [sp, #8]
	bl _a03A088
	add	r5, r5, #1
	cmp	r5, #1
	blt _a038B04
	add	sp, sp, #12
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_038BB8 @ 0x038BB8 (224 B) ---- */
	.section .t038BB8,"ax",%progbits
	.global _f038BB8
_f038BB8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r0
	ldr	r8, [pc, #-2704]	@ 0x38138
	mvn	sl, #0
	mov	r9, #1
	ldr	r0, [r5, #8]
	mov	r7, #0
	ldrh	r6, [r0, #72]	@ 0x48
	mvn	r1, r6
	strh	r1, [r0, #72]	@ 0x48
	mov	r4, r7
	tst	r6, #1
	beq _a038C58
	ldr	r0, [r5, #8]
	ldr	r1, [r8, r4, lsl #2]
	mov	r7, #1
	ldrh	r0, [r0, r1]
	tst	r0, #2
	rsb	r0, r4, r4, lsl #3
	add	r0, r5, r0, lsl #4
	beq _a038C1C
	mov	r1, #2
	str	sl, [r0, #132]	@ 0x84
	ldr	r0, [r0, #100]	@ 0x64
	b _a038C54
	ldr	r1, [r0, #144]	@ 0x90
	cmp	r1, #0
	bne _a038C4C
	ldr	r1, [r0, #132]	@ 0x84
	add	r1, r1, #1
	cmp	r1, #3
	str	r1, [r0, #132]	@ 0x84
	bge _a038C4C
	ldr	r0, [r5, #8]
	ldr	r1, [r8, r4, lsl #2]
	strh	r9, [r0, r1]
	b _a038C58
	ldr	r0, [r0, #100]	@ 0x64
	mov	r1, #16
	bl _a04FF80
	add	r4, r4, #1
	lsr	r6, r6, #1
	cmp	r4, #10
	blt _a038BE4
	cmp	r7, #0
	bne _a038BCC
	bl _a03A76C
	mov	r1, r0
	ldr	r0, [r5, #8]
	ldrh	r2, [r0, #48]	@ 0x30
	orr	r2, r2, #512	@ 0x200
	strh	r2, [r0, #48]	@ 0x30
	mov	r0, r1
	bl _a03A77C
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_038C98 @ 0x038C98 (536 B) ---- */
	.section .t038C98,"ax",%progbits
	.global _f038C98
_f038C98:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	movs	r9, r1
	sub	sp, sp, #20
	ldrne	r6, [r5, #60]	@ 0x3c
	moveq	r6, #2
	add	r0, r5, r6, lsl #2
	ldr	r0, [r0, #48]	@ 0x30
	str	r0, [sp, #4]
	ldr	r0, [pc, #-484]	@ 0x38ae0
	ldr	r8, [r0, r6, lsl #2]
	add	r0, r0, #12
	ldr	r0, [r0, r6, lsl #2]
	str	r0, [sp, #12]
	ldr	r0, [pc, #-2976]	@ 0x38138
	ldr	r0, [r0, r9, lsl #2]
	str	r0, [sp, #8]
	rsb	r0, r9, r9, lsl #3
	add	r0, r5, r0, lsl #4
	add	r4, r0, #64	@ 0x40
	ldr	r7, [r0, #152]	@ 0x98
	cmp	r7, #0
	beq _a038D80
	ldr	r1, [r4, #92]	@ 0x5c
	ldr	r0, [r7, #8]
	add	r1, r7, r1, lsl #1
	ldrh	r2, [r1, #36]	@ 0x24
	ldrh	r1, [r1, #38]	@ 0x26
	add	fp, r0, r2
	add	r0, r0, r1
	mvn	r1, #0
	sub	sl, r0, fp
	ldr	r0, [sp, #4]
	bl _a051A8C
	uxth	r2, r9
	ldr	r0, [r5, #8]
	tst	fp, #1
	orreq	r2, r2, #1024	@ 0x400
	cmp	r6, #2
	ldrh	r1, [r0, r8]
	cmpne	sl, #0
	orrne	r2, r2, #4096	@ 0x1000
	and	r1, r1, #256	@ 0x100
	orr	r1, r1, r2
	strh	r1, [r0, r8]
	mov	r1, r8
	mov	r0, r5
	bl _a037988
	cmp	sl, #0
	beq _a038E0C
	cmp	r6, #2
	beq _a038D94
	add	r1, sp, #16
	mov	r0, r6
	bl _a038178
	cmp	r0, #0
	beq _a038DA8
	b _a038DF8
	ldr	r2, [r5, #8]
	mov	r0, #0
	ldr	r1, [sp, #8]
	strh	r0, [r2, r1]
	b _a038DEC
	mov	r2, sl
	mov	r1, fp
	mov	r0, r5
	bl _a0381A0
	b _a038DF8
	ldr	r0, [r5, #8]
	mov	r2, #0
	ldr	r1, [sp, #16]
	add	r0, r0, r1
	mov	r1, sl
	str	r0, [sp]
	mov	r0, fp
	ldr	r3, [r5]
	mov	r0, #0
	cmp	r0, #0
	bge _a038DF8
	ldr	r1, [sp, #8]
	mov	r2, r9
	mov	r0, r5
	bl _a038164
	ldr	r0, [sp, #4]
	bl _a050268
	add	sp, sp, #20
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r2, [r5, #8]
	mov	r1, #32768	@ 0x8000
	ldr	r0, [sp, #12]
	strh	r1, [r2, r0]
	b _a038E1C
	ldr	r2, [r5, #8]
	mov	r1, #49152	@ 0xc000
	ldr	r0, [sp, #12]
	strh	r1, [r2, r0]
	cmp	r6, #2
	cmpne	sl, #0
	beq _a038E38
	ldr	r0, [r5, #8]
	ldrh	r1, [r0, r8]
	and	r1, r1, #256	@ 0x100
	strh	r1, [r0, r8]
	ldr	r0, [sp, #4]
	bl _a050268
	ldr	r0, [r4, #92]	@ 0x5c
	add	r0, r0, #1
	str	r0, [r4, #92]	@ 0x5c
	ldr	r1, [r7, #32]
	cmp	r0, r1
	bcc _a038EA4
	ldr	r2, [r7, #16]
	cmp	r2, #0
	beq _a038E70
	ldr	r0, [r7, #20]
	mov	r1, #0
	blx	r2
	ldr	r0, [r4, #100]	@ 0x64
	add	r0, r0, #1
	str	r0, [r4, #100]	@ 0x64
	ldr	r1, [r4, #96]	@ 0x60
	cmp	r0, r1
	mov	r0, #0
	beq _a038EA0
	str	r0, [r4, #92]	@ 0x5c
	ldrb	r0, [r4, #100]	@ 0x64
	and	r0, r0, #1
	add	r0, r4, r0, lsl #2
	ldr	r0, [r0, #104]	@ 0x68
	str	r0, [r4, #88]	@ 0x58
	add	sp, sp, #20
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_038EB0 @ 0x038EB0 (168 B) ---- */
	.section .t038EB0,"ax",%progbits
	.global _f038EB0
_f038EB0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r6, #0
	ldr	r0, [r7, #8]
	ldrh	r5, [r0, #74]	@ 0x4a
	mvn	r1, r5
	strh	r1, [r0, #74]	@ 0x4a
	mov	r4, r6
	tst	r5, #1
	beq _a038F18
	rsb	r0, r4, r4, lsl #3
	add	r0, r7, r0, lsl #4
	ldr	r1, [r0, #88]	@ 0x58
	cmp	r1, #0
	bne _a038F18
	ldr	r1, [r0, #148]	@ 0x94
	mov	r6, #1
	cmp	r1, #0
	beq _a038F0C
	mov	r1, r4
	mov	r0, r7
	bl _a038C98
	b _a038F18
	ldr	r0, [r0, #100]	@ 0x64
	mov	r1, #1
	bl _a04FF80
	add	r4, r4, #1
	lsr	r5, r5, #1
	cmp	r4, #10
	blt _a038ED0
	cmp	r6, #0
	bne _a038EB8
	bl _a03A76C
	mov	r1, r0
	ldr	r0, [r7, #8]
	ldrh	r2, [r0, #48]	@ 0x30
	orr	r2, r2, #1024	@ 0x400
	strh	r2, [r0, #48]	@ 0x30
	mov	r0, r1
	bl _a03A77C
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_038F58 @ 0x038F58 (500 B) ---- */
	.section .t038F58,"ax",%progbits
	.global _f038F58
_f038F58:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r0, #140]	@ 0x8c
	mov	r6, r1
	cmp	r0, r6
	bne _a038F7C
	ldr	r0, [r5, #28]
	mov	r1, #2
	bl _a04FF80
	mov	r4, #0
	rsb	r0, r4, r4, lsl #3
	add	r0, r5, r0, lsl #4
	add	r2, r0, #64	@ 0x40
	ldr	r0, [r0, #80]	@ 0x50
	cmp	r0, #0
	beq _a038FB0
	ldr	r0, [r2, #76]	@ 0x4c
	cmp	r0, r6
	bne _a038FB0
	ldr	r0, [r2, #36]	@ 0x24
	mov	r1, #16
	bl _a04FF80
	add	r4, r4, #1
	cmp	r4, #10
	blt _a038F80
	pop	{r4, r5, r6, pc}
	sub	sp, sp, #24
	/* 38FC4: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	cmp	r0, #0
	bge _a038FDC
	mvn	r0, #0
	bl _a0514D4
	b _a038FD0
	rsb	r0, r0, r0, lsl #5
	ldr	r1, [pc, #-3764]	@ 0x38134
	ldr	r7, [pc, #1004]	@ 0x393d8
	mvn	r9, #0
	add	r0, r0, r0, lsl #2
	movw	sl, #257	@ 0x101
	mov	r8, #7
	movw	fp, #514	@ 0x202
	add	r6, r1, r0, lsl #3
	ldr	r0, [r6, #20]
	str	r0, [sp, #16]
	add	r3, sp, #12
	ldr	r0, [sp, #16]
	mov	r2, #1
	movw	r1, #65535	@ 0xffff
	str	r9, [sp]
	bl _a051864
	cmp	r0, #0
	beq _a039034
	mov	r0, #200	@ 0xc8
	bl _a04F7C0
	b _a039008
	ldr	r0, [sp, #12]
	tst	r0, sl
	movne	r4, #0
	beq _a03910C
	ldr	r1, [sp, #12]
	rsb	r0, r4, r4, lsl #3
	add	r5, r7, r0, lsl #2
	ldr	r0, [r5, #4]
	tst	r0, r1
	beq _a039100
	ldr	r0, [r6, #8]
	ldr	r1, [r5, #8]
	ldrh	r0, [r0, r1]
	tst	r0, #4096	@ 0x1000
	beq _a039100
	bl _a03A76C
	ldr	r1, [r6, #8]
	mov	r3, r0
	ldr	r0, [r5, #8]
	ldrh	r2, [r1, r0]
	bic	r2, r2, #4096	@ 0x1000
	strh	r2, [r1, r0]
	ldr	r1, [r6, #8]
	ldr	r0, [r5, #20]
	ldrh	r2, [r1, r0]
	bic	r2, r2, #16
	strh	r2, [r1, r0]
	mov	r0, r3
	bl _a03A77C
	mov	r0, #10
	bl _a04F7C0
	bl _a03A76C
	ldr	r1, [r5, #8]
	mov	r2, r0
	ldr	r0, [r6, #8]
	ldrh	r3, [r0, r1]
	orr	r3, r3, #2048	@ 0x800
	strh	r3, [r0, r1]
	mov	r0, r2
	bl _a03A77C
	mov	r3, #0
	mov	r0, r6
	mov	r2, r3
	mov	r1, r3
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r8, [sp, #8]
	bl _a03A088
	mov	r1, r4
	mov	r0, r6
	bl _a038F58
	add	r4, r4, #1
	cmp	r4, #1
	blt _a039044
	ldr	r1, [sp, #12]
	tst	r1, fp
	beq _a039120
	mov	r0, r6
	bl _a038AE8
	ldr	r0, [sp, #12]
	tst	r0, #8
	beq _a039134
	mov	r0, r6
	bl _a038EB0
	ldr	r0, [sp, #12]
	tst	r0, #16
	beq _a039008
	mov	r0, r6
	bl _a038BB8
	b _a039008

/* ---- f_03914C @ 0x03914C (104 B) ---- */
	.section .t03914C,"ax",%progbits
	.global _f03914C
_f03914C:
	ldr	r0, [r0, #8]
	mov	r3, #1
	bics	ip, r3, r1
	add	r3, r0, #22
	beq _a03918C
	add	r0, r2, r2, lsr #31
	and	ip, r2, #1
	asr	r0, r0, #1
	cmp	r0, #0
	ble _a039188
	ldrh	r2, [r3]
	sub	r0, r0, #1
	cmp	r0, #0
	strh	r2, [r1], #2
	bgt _a039174
	mov	r2, ip
	add	r0, r3, #1
	cmp	r2, #0
	ble _a0391AC
	ldrb	r3, [r0]
	sub	r2, r2, #1
	cmp	r2, #0
	strb	r3, [r1], #1
	bgt _a039198
	mov	r0, #0
	bx	lr

/* ---- f_0391B4 @ 0x0391B4 (556 B) ---- */
	.section .t0391B4,"ax",%progbits
	.global _f0391B4
_f0391B4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	cmp	r1, #1
	mov	r6, r1
	mov	r4, r0
	cmpne	r6, #2
	sub	sp, sp, #28
	ldreq	r7, [r4, #60]	@ 0x3c
	movne	r7, #2
	mvn	r1, #0
	add	r0, r4, r7, lsl #2
	ldr	r0, [r0, #48]	@ 0x30
	str	r0, [sp, #16]
	ldr	r0, [pc, #-1804]	@ 0x38ae0
	ldr	r9, [r0, r7, lsl #2]
	add	r0, r0, #12
	ldr	r0, [r0, r7, lsl #2]
	str	r0, [sp]
	ldr	r0, [pc, #476]	@ 0x393dc
	ldr	r0, [r0, r6, lsl #2]
	str	r0, [sp, #12]
	rsb	r0, r6, r6, lsl #3
	add	r5, r4, r0, lsl #4
	ldr	r0, [r5, #112]	@ 0x70
	str	r0, [sp, #4]
	ldrd	sl, [r5, #116]	@ 0x74
	ldr	r0, [sp, #16]
	bl _a051A8C
	ldr	r0, [sp, #4]
	uxth	r2, r6
	tst	r0, #1
	ldr	r0, [r4, #8]
	orreq	r2, r2, #1024	@ 0x400
	cmp	r7, #2
	ldrh	r1, [r0, r9]
	orrne	r2, r2, #4096	@ 0x1000
	and	r1, r1, #256	@ 0x100
	orr	r1, r1, r2
	strh	r1, [r0, r9]
	mov	r1, r9
	mov	r0, r4
	bl _a037988
	ldr	r0, [r4, #8]
	ldr	r1, [sp]
	str	r0, [sp, #8]
	ldrh	r0, [r0, r1]
	cmp	r6, #0
	bic	r8, r0, #61440	@ 0xf000
	add	fp, fp, r8
	beq _a0392A8
	ldr	r0, [r4, #1236]	@ 0x4d4
	mvn	r1, #3
	add	r1, r1, r6, lsl #2
	ldr	r0, [r0, r1]
	cmp	r0, r8
	bhi _a0392D8
	ldr	r1, [r5, #108]	@ 0x6c
	mov	r0, r8
	bl _a05435C
	cmp	r1, #0
	bne _a0392D8
	b _a0392D0
	cmp	r8, #0
	beq _a0392D8
	ldr	r1, [r4, #108]	@ 0x6c
	mov	r0, r8
	bl _a05435C
	cmp	r1, #0
	bne _a0392D8
	cmp	fp, sl
	bge _a0392D8
	b _a0392E0
	cmp	fp, sl
	blt _a0392E0
	mov	r6, #1
	b _a0392E4
	mov	r6, #0
	cmp	fp, sl
	ble _a0392F8
	ldr	r0, [r5, #100]	@ 0x64
	mov	r1, #16
	b _a0393A4
	cmp	r6, #0
	beq _a039310
	ldrd	r0, [sp, #8]
	ldrh	r1, [r0, r1]!	@ <UNPREDICTABLE>
	bic	r1, r1, #3
	strh	r1, [r0]
	cmp	r8, #0
	ldr	r0, [sp, #4]
	add	r0, r0, r8
	str	r0, [r5, #112]	@ 0x70
	beq _a039344
	cmp	r7, #2
	beq _a039358
	add	r1, sp, #20
	mov	r0, r7
	bl _a038178
	cmp	r0, #0
	beq _a03936C
	b _a039390
	ldr	r2, [r4, #8]
	mov	r1, #16384	@ 0x4000
	ldr	r0, [sp]
	strh	r1, [r2, r0]
	b _a039390
	ldr	r1, [sp, #4]
	mov	r2, r8
	mov	r0, r4
	bl _a03914C
	b _a039390
	ldr	r0, [r4, #8]
	mov	r2, #1
	ldr	r1, [sp, #20]
	add	r0, r0, r1
	mov	r1, r8
	str	r0, [sp]
	ldr	r3, [r4]
	ldr	r0, [sp, #4]
	mov	r0, #0
	cmp	r6, #0
	str	fp, [r5, #120]	@ 0x78
	beq _a0393A8
	ldr	r0, [r5, #100]	@ 0x64
	mov	r1, #1
	bl _a04FF80
	cmp	r7, #2
	beq _a0393C4
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, r9]
	movw	r2, #4103	@ 0x1007
	bic	r1, r1, r2
	strh	r1, [r0, r9]
	ldr	r0, [sp, #16]
	bl _a050268
	add	sp, sp, #28
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	strhcs	r4, [r2], #-196	@ 0xffffff3c
	subcs	r4, r2, ip, asr ip

/* ---- f_0393E0 @ 0x0393E0 (508 B) ---- */
	.section .t0393E0,"ax",%progbits
	.global _f0393E0
_f0393E0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	movs	fp, r1
	sub	sp, sp, #12
	ldrne	r7, [r5, #60]	@ 0x3c
	moveq	r7, #2
	rsb	r1, fp, fp, lsl #3
	add	r1, r5, r1, lsl #4
	add	r0, r5, r7, lsl #2
	add	r4, r1, #64	@ 0x40
	ldr	r0, [r0, #48]	@ 0x30
	str	r0, [sp, #4]
	ldr	r0, [pc, #-2360]	@ 0x38ae0
	ldr	r9, [r0, r7, lsl #2]
	add	r0, r0, #12
	ldr	r0, [r0, r7, lsl #2]
	str	r0, [sp]
	ldr	r0, [pc, #-80]	@ 0x393dc
	ldr	r6, [r1, #152]	@ 0x98
	ldr	r0, [r0, fp, lsl #2]
	cmp	r6, #0
	beq _a039454
	ldr	r1, [r4, #92]	@ 0x5c
	ldr	r0, [r6, #8]
	ldr	sl, [r6, #28]
	add	r1, r6, r1, lsl #1
	ldrh	r1, [r1, #36]	@ 0x24
	add	r8, r0, r1
	b _a039468
	ldr	r2, [r5, #8]
	mov	r1, #0
	strh	r1, [r2, r0]
	mov	r8, r1
	mov	sl, r1
	ldr	r0, [sp, #4]
	mvn	r1, #0
	bl _a051A8C
	ldr	r0, [r5, #8]
	tst	r8, #1
	uxth	r2, fp
	ldrh	r1, [r0, r9]
	orreq	r2, r2, #1024	@ 0x400
	cmp	r7, #2
	orrne	r2, r2, #4096	@ 0x1000
	and	r1, r1, #256	@ 0x100
	orr	r1, r1, r2
	strh	r1, [r0, r9]
	mov	r1, r9
	mov	r0, r5
	bl _a037988
	ldr	r0, [r5, #8]
	ldr	r1, [sp]
	ldrh	r1, [r0, r1]
	bic	fp, r1, #61440	@ 0xf000
	cmp	fp, sl
	movgt	fp, sl
	cmp	fp, #0
	beq _a0394F0
	cmp	r8, #0
	beq _a0395B0
	cmp	r7, #2
	beq _a039508
	add	r1, sp, #8
	mov	r0, r7
	bl _a038178
	cmp	r0, #0
	beq _a03951C
	b _a039540
	ldr	r1, [sp]
	mov	r2, #16384	@ 0x4000
	strh	r2, [r0, r1]
	cmp	r8, #0
	bne _a039540
	b _a0395B0
	mov	r2, fp
	mov	r1, r8
	mov	r0, r5
	bl _a03914C
	b _a039540
	ldr	r0, [r5, #8]
	mov	r2, #1
	ldr	r1, [sp, #8]
	add	r0, r0, r1
	mov	r1, fp
	str	r0, [sp]
	mov	r0, r8
	ldr	r3, [r5]
	mov	r0, #0
	ldr	r0, [r4, #92]	@ 0x5c
	add	r0, r6, r0, lsl #1
	strh	fp, [r0, #36]	@ 0x24
	ldr	r0, [r4, #92]	@ 0x5c
	add	r0, r0, #1
	str	r0, [r4, #92]	@ 0x5c
	ldr	r1, [r6, #32]
	cmp	r0, r1
	bcc _a0395B0
	ldr	r2, [r6, #16]
	cmp	r2, #0
	beq _a03957C
	ldr	r0, [r6, #20]
	mov	r1, #0
	blx	r2
	ldr	r0, [r4, #100]	@ 0x64
	add	r0, r0, #1
	str	r0, [r4, #100]	@ 0x64
	ldr	r1, [r4, #96]	@ 0x60
	cmp	r0, r1
	mov	r0, #0
	beq _a0395AC
	str	r0, [r4, #92]	@ 0x5c
	ldrb	r0, [r4, #100]	@ 0x64
	and	r0, r0, #1
	add	r0, r4, r0, lsl #2
	ldr	r0, [r0, #104]	@ 0x68
	str	r0, [r4, #88]	@ 0x58
	cmp	r7, #2
	beq _a0395C8
	ldr	r0, [r5, #8]
	ldrh	r1, [r0, r9]
	and	r1, r1, #256	@ 0x100
	strh	r1, [r0, r9]
	ldr	r0, [sp, #4]
	bl _a050268
	add	sp, sp, #12
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0395DC @ 0x0395DC (296 B) ---- */
	.section .t0395DC,"ax",%progbits
	.global _f0395DC
_f0395DC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r8, #0
	mov	r6, #0
	ldr	r0, [r7, #8]
	ldrh	r5, [r0, #70]	@ 0x46
	mvn	r1, r5
	strh	r1, [r0, #70]	@ 0x46
	mov	r4, r6
	tst	r5, #1
	beq _a03964C
	rsb	r0, r4, r4, lsl #3
	add	r1, r7, r0, lsl #4
	ldr	r0, [r1, #88]	@ 0x58
	cmp	r0, #0
	beq _a03964C
	ldr	r0, [r1, #148]	@ 0x94
	mov	r6, #1
	cmp	r0, #0
	beq _a03963C
	mov	r1, r4
	mov	r0, r7
	bl _a0393E0
	b _a03964C
	str	r8, [r1, #132]	@ 0x84
	mov	r1, r4
	mov	r0, r7
	bl _a0391B4
	add	r4, r4, #1
	lsr	r5, r5, #1
	cmp	r4, #10
	blt _a039600
	cmp	r6, #0
	bne _a0395E8
	bl _a03A76C
	mov	r1, r0
	ldr	r0, [r7, #8]
	ldrh	r2, [r0, #48]	@ 0x30
	orr	r2, r2, #256	@ 0x100
	strh	r2, [r0, #48]	@ 0x30
	mov	r0, r1
	bl _a03A77C
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	sub	sp, sp, #8
	/* 39690: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	cmp	r0, #0
	bge _a0396A8
	mvn	r0, #0
	bl _a0514D4
	b _a03969C
	rsb	r0, r0, r0, lsl #5
	ldr	r1, [pc, #2216]	@ 0x39f5c
	mvn	r4, #0
	add	r0, r0, r0, lsl #2
	add	r5, r1, r0, lsl #3
	ldr	r6, [r5, #32]
	add	r3, sp, #4
	mov	r2, #1
	movw	r1, #65535	@ 0xffff
	str	r4, [sp]
	mov	r0, r6
	bl _a051864
	cmp	r0, #0
	beq _a0396EC
	mov	r0, #200	@ 0xc8
	bl _a04F7C0
	b _a0396C0
	ldr	r0, [sp, #4]
	tst	r0, #1
	beq _a0396C0
	mov	r0, r5
	bl _a0395DC
	b _a0396C0

/* ---- f_039704 @ 0x039704 (384 B) ---- */
	.section .t039704,"ax",%progbits
	.global _f039704
_f039704:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	rsb	r0, r0, r0, lsl #5
	ldr	r2, [pc, #2120]	@ 0x39f5c
	add	r0, r0, r0, lsl #2
	add	r5, r2, r0, lsl #3
	rsb	r0, r1, r1, lsl #3
	ldr	r1, [pc, #-844]	@ 0x393d8
	add	r8, r1, r0, lsl #2
	ldr	r0, [r5, #8]
	ldr	r4, [r8, #20]
	ldrh	r1, [r0, r4]
	bic	r1, r1, #16
	strh	r1, [r0, r4]
	mov	r0, #10
	bl _a04F7C0
	ldr	r0, [r5, #8]
	ldrh	r1, [r0, r4]
	orr	r1, r1, #64	@ 0x40
	strh	r1, [r0, r4]
	mov	r0, #10
	bl _a04F7C0
	ldr	r0, [r5, #8]
	ldrh	r1, [r0, r4]
	bic	r1, r1, #64	@ 0x40
	orr	r1, r1, #16
	strh	r1, [r0, r4]
	mov	r0, #2
	bl _a04F7C0
	mov	r9, #0
	mov	r6, r9
	mov	r7, r9
	bl _a04D430
	mov	sl, r0
	b _a0397F8
	ldr	r0, [r5, #8]
	ldrh	r0, [r0, r4]
	tst	r0, #4
	movne	r0, #2
	beq _a0397B0
	bl _a04F7C0
	cmp	r9, #0
	beq _a0397F8
	b _a039808
	ands	r1, r0, #7
	moveq	r0, #5
	beq _a0397A0
	cmp	r1, #1
	beq _a0397E0
	cmp	r1, #2
	beq _a0397EC
	cmp	r1, #3
	bne _a0397A4
	mov	r6, #1
	mov	r7, #0
	b _a039810
	mov	r6, #1
	mov	r7, #2
	b _a039810
	mov	r6, #1
	mov	r7, r6
	b _a039810
	bl _a04D430
	sub	r0, r0, sl
	cmp	r0, #10
	bcc _a03978C
	cmp	r6, #0
	beq _a039850
	bl _a03A76C
	ldr	r1, [r5, #8]
	ldr	r2, [r8, #12]
	ldrh	r3, [r1, r2]
	bic	r3, r3, #4096	@ 0x1000
	strh	r3, [r1, r2]
	ldr	r1, [r5, #8]
	ldr	r2, [r8, #8]
	ldrh	r3, [r1, r2]
	orr	r3, r3, #4096	@ 0x1000
	strh	r3, [r1, r2]
	bl _a03A77C
	cmp	r6, #0
	movne	r0, r7
	bne _a039880
	b _a03987C
	bl _a03A76C
	ldr	r1, [r5, #8]
	ldrh	r2, [r1, r4]
	bic	r2, r2, #16
	strh	r2, [r1, r4]
	ldr	r1, [r5, #8]
	ldr	r2, [r8, #8]
	ldrh	r3, [r1, r2]
	orr	r3, r3, #2048	@ 0x800
	strh	r3, [r1, r2]
	bl _a03A77C
	mov	r0, #7
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_039884 @ 0x039884 (84 B) ---- */
	.section .t039884,"ax",%progbits
	.global _f039884
_f039884:
	push	{r4, r5}
	ldrb	r5, [r0, #2]
	ldr	r4, [sp, #8]
	ldr	ip, [sp, #12]
	and	r5, r5, #128	@ 0x80
	str	r5, [r2]
	ldrb	r2, [r0, #2]
	and	r2, r2, #31
	strb	r2, [r3]
	ldrb	r2, [r0, #3]
	and	r2, r2, #3
	strb	r2, [r1]
	ldrb	r2, [r0, #5]
	ldrb	r1, [r0, #4]
	add	r1, r1, r2, lsl #8
	bic	r1, r1, #260096	@ 0x3f800
	strh	r1, [r4]
	ldrb	r0, [r0, #6]
	strb	r0, [ip]
	pop	{r4, r5}
	bx	lr

/* ---- f_0398D8 @ 0x0398D8 (12 B) ---- */
	.section .t0398D8,"ax",%progbits
	.global _f0398D8
_f0398D8:
	cmp	r0, #0
	mvneq	r0, #0
	bxeq	lr

/* ---- f_0398E4 @ 0x0398E4 (252 B) ---- */
	.section .t0398E4,"ax",%progbits
	.global _f0398E4
_f0398E4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r5, [r0, #8]
	cmp	r5, #0
	mvneq	r0, #0
	beq _a0399DC
	ldr	r1, [r4, #12]
	ldr	r0, [r5, #8]
	ldr	r2, [pc, #1620]	@ 0x39f60
	ldr	r8, [r4, #20]
	ldr	r3, [r0, #8]
	add	r2, r2, r1, lsl #2
	ldr	r2, [r2, #-4]
	strh	r1, [r3, #100]	@ 0x64
	ldr	r3, [r4, #28]
	ldr	ip, [r4, #24]
	cmp	r3, #0
	movne	r6, #32768	@ 0x8000
	moveq	r6, #16384	@ 0x4000
	cmp	ip, #0
	movne	r7, #0
	moveq	r7, #16
	orr	r6, r6, r7
	cmp	r3, #0
	orr	r6, r6, r8
	movne	r3, #0
	moveq	r3, #384	@ 0x180
	uxth	r6, r6
	orr	r6, r6, r3
	bne _a039974
	cmp	ip, #0
	beq _a039974
	ldr	r3, [r0, #8]
	ldrh	ip, [r3, r2]
	orr	ip, ip, #512	@ 0x200
	strh	ip, [r3, r2]
	ldr	r2, [r0, #8]
	strh	r6, [r2, #104]	@ 0x68
	ldr	r2, [r4, #28]
	cmp	r2, #0
	beq _a039994
	ldr	r3, [r0, #8]
	ldrb	r2, [r4, #32]
	strh	r2, [r3, #110]	@ 0x6e
	ldrb	r3, [r5, #12]
	ldrh	r2, [r4, #44]	@ 0x2c
	orr	r2, r2, r3, lsl #12
	ldr	r3, [r0, #8]
	strh	r2, [r3, #108]	@ 0x6c
	mov	r2, #256	@ 0x100
	ldr	r3, [pc, #-1496]	@ 0x393dc
	ldr	r0, [r0, #8]
	ldr	r1, [r3, r1, lsl #2]
	strh	r2, [r0, r1]
	mov	r1, #0
	ldr	r0, [r4, #36]	@ 0x24
	bl _a04DDD8
	mov	r0, #0
	str	r0, [r4, #84]	@ 0x54
	ldr	r0, [r5, #12]
	str	r0, [r4, #64]	@ 0x40
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_0399E0 @ 0x0399E0 (12 B) ---- */
	.section .t0399E0,"ax",%progbits
	.global _f0399E0
_f0399E0:
	cmp	r0, #0
	bxeq	lr
	mov	ip, r1

/* ---- f_0399EC @ 0x0399EC (288 B) ---- */
	.section .t0399EC,"ax",%progbits
	.global _f0399EC
_f0399EC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	sub	sp, sp, #32
	ldr	r8, [r0, #8]
	mov	r6, r0
	add	r2, sp, #24
	add	r0, sp, #8
	mov	r7, r3
	str	r0, [sp]
	add	r3, sp, #20
	str	r2, [sp, #4]
	add	r2, sp, #16
	add	r1, sp, #12
	mov	r0, ip
	bl _a039884
	cmp	r5, r7
	ldrhle	r2, [sp, #8]
	bgt _a039AD0
	rsb	r0, r5, r5, lsl #3
	add	r0, r8, r0, lsl #4
	add	r4, r0, #64	@ 0x40
	ldr	r1, [r0, #80]	@ 0x50
	ldr	r0, [r0, #104]	@ 0x68
	cmp	r1, #0
	bne _a039A5C
	cmp	r0, r2
	movge	r0, #1
	bge _a039A60
	mov	r0, #0
	cmp	r0, #0
	beq _a039AC4
	mov	ip, #1
	str	r6, [r4, #8]
	mov	r3, #0
	str	ip, [r4, #16]
	ldrb	r0, [sp, #20]
	str	r0, [r4, #20]
	ldr	r0, [sp, #16]
	str	r0, [r4, #24]
	ldrh	r0, [sp, #8]
	str	r0, [r4, #44]	@ 0x2c
	ldrb	r0, [sp, #12]
	cmp	r0, #3
	beq _a039ADC
	strb	r3, [r4, #32]
	str	r3, [r4, #28]
	ldr	r0, [r6, #44]	@ 0x2c
	str	r0, [r4, #76]	@ 0x4c
	mov	r0, r6
	str	r3, [r4, #80]	@ 0x50
	bl _a037ECC
	add	sp, sp, #32
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	add	r5, r5, #1
	cmp	r5, r7
	ble _a039A34
	add	sp, sp, #32
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	ldrb	r2, [sp, #24]
	mov	r1, #2
	mov	r0, #0
	cmp	r1, r2
	bge _a039B00
	add	r0, r0, #1
	cmp	r0, #7
	lsl	r1, r1, #1
	blt _a039AE8
	strb	r0, [r4, #32]
	str	ip, [r4, #28]
	b _a039AA4

/* ---- f_039B0C @ 0x039B0C (36 B) ---- */
	.section .t039B0C,"ax",%progbits
	.global _f039B0C
_f039B0C:
	push	{r4, lr}
	mov	r3, #4
	mov	r2, #1
	bl _a0399E0
	subs	r4, r0, #0
	beq _a039B2C
	bl _a0398D8
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_039B30 @ 0x039B30 (36 B) ---- */
	.section .t039B30,"ax",%progbits
	.global _f039B30
_f039B30:
	push	{r4, lr}
	mov	r3, #9
	mov	r2, #6
	bl _a0399E0
	subs	r4, r0, #0
	beq _a039B50
	bl _a0398D8
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_039B54 @ 0x039B54 (48 B) ---- */
	.section .t039B54,"ax",%progbits
	.global _f039B54
_f039B54:
	cmp	r0, #0
	beq _a039B80
	ldrb	r2, [r1, #3]
	and	r2, r2, #3
	cmp	r2, #2
	beq _a039B7C
	cmp	r2, #3
	movne	r0, #0
	bne _a039B80
	b _a039B30
	b _a039B0C
	bx	lr

/* ---- f_039B84 @ 0x039B84 (152 B) ---- */
	.section .t039B84,"ax",%progbits
	.global _f039B84
_f039B84:
	push	{r4, r5, r6}
	mov	r3, #8
	ldr	r4, [r0, #1236]	@ 0x4d4
	mov	r1, #0
	mvn	r5, #0
	ldr	r2, [r0, #8]
	add	ip, r1, #1
	strh	ip, [r2, #100]	@ 0x64
	rsb	ip, ip, ip, lsl #3
	ldr	r2, [r4, r1, lsl #2]
	add	ip, r0, ip, lsl #4
	cmp	r2, #0
	str	r2, [ip, #104]	@ 0x68
	beq _a039BCC
	add	r2, r2, #63	@ 0x3f
	asr	ip, r2, #31
	add	r2, r2, ip, lsr #26
	add	r2, r5, r2, asr #6
	ldr	r6, [r0, #8]
	orr	ip, r3, r2, lsl #10
	strh	ip, [r6, #106]	@ 0x6a
	beq _a039BE4
	add	r2, r2, r3
	add	r3, r2, #1
	add	r1, r1, #1
	cmp	r1, #5
	blt _a039B98
	mov	r1, #6
	mov	r2, #64	@ 0x40
	rsb	r3, r1, r1, lsl #3
	add	r1, r1, #1
	cmp	r1, #9
	add	r3, r0, r3, lsl #4
	str	r2, [r3, #104]	@ 0x68
	ble _a039BF8
	pop	{r4, r5, r6}
	mov	r0, #0
	bx	lr

/* ---- f_039C1C @ 0x039C1C (20 B) ---- */
	.section .t039C1C,"ax",%progbits
	.global _f039C1C
_f039C1C:
	rsb	r0, r0, r0, lsl #5
	ldr	r1, [pc, #820]	@ 0x39f5c
	add	r0, r0, r0, lsl #2
	add	r0, r1, r0, lsl #3
	bx	lr

/* ---- f_039C30 @ 0x039C30 (116 B) ---- */
	.section .t039C30,"ax",%progbits
	.global _f039C30
_f039C30:
	push	{r4, lr}
	mov	r4, r0
	bl _a03A76C
	mov	r2, r0
	ldr	r0, [r4, #8]
	ldrh	r3, [r0, #54]	@ 0x36
	movw	r1, #1023	@ 0x3ff
	orr	r3, r3, r1
	strh	r3, [r0, #54]	@ 0x36
	ldr	r0, [r4, #8]
	ldrh	r3, [r0, #56]	@ 0x38
	orr	r3, r3, r1
	strh	r3, [r0, #56]	@ 0x38
	ldr	r0, [r4, #8]
	ldrh	r3, [r0, #58]	@ 0x3a
	orr	r1, r1, r3
	strh	r1, [r0, #58]	@ 0x3a
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #48]	@ 0x30
	orr	r1, r1, #1792	@ 0x700
	strh	r1, [r0, #48]	@ 0x30
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, #50]	@ 0x32
	orr	r1, r1, #2096	@ 0x830
	strh	r1, [r0, #50]	@ 0x32
	mov	r0, r2
	bl _a03A77C
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_039CA4 @ 0x039CA4 (72 B) ---- */
	.section .t039CA4,"ax",%progbits
	.global _f039CA4
_f039CA4:
	ldr	r1, [r0, #8]
	ldrh	r2, [r1, #16]
	strh	r2, [r1, #16]
	ldrh	r2, [r1, #18]
	strh	r2, [r1, #18]
	ldrh	r2, [r1, #32]
	bic	r2, r2, #256	@ 0x100
	strh	r2, [r1, #32]
	ldr	r1, [r0, #8]
	ldrh	r2, [r1, #40]	@ 0x28
	bic	r2, r2, #256	@ 0x100
	strh	r2, [r1, #40]	@ 0x28
	ldr	r0, [r0, #8]
	ldrh	r1, [r0, #44]	@ 0x2c
	bic	r1, r1, #256	@ 0x100
	strh	r1, [r0, #44]	@ 0x2c
	bx	lr
	bx	lr

/* ---- f_039CEC @ 0x039CEC (16 B) ---- */
	.section .t039CEC,"ax",%progbits
	.global _f039CEC
_f039CEC:
	ldr	r0, [r0, #8]
	mov	r1, #3
	strh	r1, [r0, #2]
	bx	lr

/* ---- f_039CFC @ 0x039CFC (200 B) ---- */
	.section .t039CFC,"ax",%progbits
	.global _f039CFC
_f039CFC:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [pc, #600]	@ 0x39f64
	ldrh	r1, [r0]
	tst	r1, #2
	bne _a039D28
	ldrh	r1, [r0]
	orr	r1, r1, #2
	strh	r1, [r0]
	mov	r0, #2
	bl _a04F7C0
	ldr	r1, [r4, #8]
	mov	r0, #16384	@ 0x4000
	add	r1, r1, #256	@ 0x100
	strh	r0, [r1, #2]
	mov	r0, r4
	bl _a039CEC
	mov	r0, r4
	/* 39D44: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r0, [r4, #8]
	ldrh	r1, [r0]
	bic	r1, r1, #1
	strh	r1, [r0]
	ldr	r0, [r4, #8]
	ldrh	r1, [r0]
	orr	r1, r1, #1
	strh	r1, [r0]
	ldr	r0, [r4, #8]
	ldrh	r1, [r0]
	orr	r1, r1, #64	@ 0x40
	strh	r1, [r0]
	ldr	r0, [r4, #8]
	ldrh	r1, [r0]
	orr	r1, r1, #128	@ 0x80
	strh	r1, [r0]
	mov	r0, r4
	bl _a039CA4
	ldr	r0, [r4, #8]
	ldrh	r1, [r0]
	orr	r1, r1, #32
	strh	r1, [r0]
	mov	r1, #0
	ldr	r0, [r4]
	/* 39DA8: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	mov	r0, r4
	bl _a039B84
	mov	r0, r4
	bl _a039C30
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_039DC4 @ 0x039DC4 (32 B) ---- */
	.section .t039DC4,"ax",%progbits
	.global _f039DC4
_f039DC4:
	cmp	r1, #0
	cmpne	r1, #1
	beq _a039DD8
	cmp	r1, #2
	movne	r1, #2
	str	r1, [r0, #60]	@ 0x3c
	mov	r0, #0
	bx	lr

/* ---- f_039DE4 @ 0x039DE4 (12 B) ---- */
	.section .t039DE4,"ax",%progbits
	.global _f039DE4
_f039DE4:
	cmp	r0, #2
	mvncs	r0, #0
	bxcs	lr

/* ---- f_039DF0 @ 0x039DF0 (104 B) ---- */
	.section .t039DF0,"ax",%progbits
	.global _f039DF0
_f039DF0:
	push	{r4, r5, r6, lr}
	mov	ip, r0
	mov	r5, r3
	ldr	r3, [pc, #344]	@ 0x39f5c
	rsb	r0, r0, ip, lsl #5
	add	r0, r0, r0, lsl #2
	add	r4, r3, r0, lsl #3
	ldr	r0, [r4, #4]
	cmp	r0, #0
	mvnne	r0, #0
	bne _a039E48
	str	r1, [r4, #8]
	mov	r1, r2
	mov	r0, r4
	str	ip, [r4]
	bl _a039DC4
	mov	r0, #1
	str	r0, [r4, #4]
	mov	r0, r4
	str	r5, [r4, #1236]	@ 0x4d4
	bl _a039CFC
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	cmp	r1, #0
	mvneq	r0, #0
	bxeq	lr

/* ---- f_039E58 @ 0x039E58 (276 B) ---- */
	.section .t039E58,"ax",%progbits
	.global _f039E58
_f039E58:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	ldr	r0, [r1, #12]
	ldr	r4, [r1, #4]
	ldr	r3, [pc, #252]	@ 0x39f68
	cmp	r0, #0
	ldr	sl, [r1, #36]	@ 0x24
	moveq	r2, #2
	ldrne	r2, [r4, #60]	@ 0x3c
	sub	r1, r3, #40	@ 0x28
	ldr	r5, [r1, r0, lsl #2]
	ldr	r6, [r3, r2, lsl #2]
	add	r2, r4, r2, lsl #2
	ldr	r9, [r2, #48]	@ 0x30
	bl _a03A76C
	mov	r2, r0
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, r5]
	bic	r1, r1, #3
	strh	r1, [r0, r5]
	mov	r0, r2
	bl _a03A77C
	bl _a04D430
	mov	r7, r0
	movw	r8, #61407	@ 0xefdf
	bl _a04D430
	sub	r0, r0, r7
	cmp	r0, #50	@ 0x32
	bhi _a039EE4
	ldr	r0, [r4, #8]
	ldrh	r0, [r0, r5]
	bics	r0, r0, r8
	beq _a039EE4
	mov	r0, #2
	bl _a04F7C0
	b _a039EB8
	mvn	r1, #0
	mov	r0, r9
	bl _a051A8C
	ldr	r0, [r4, #8]
	ldrh	r1, [r0, r6]
	and	r1, r1, #256	@ 0x100
	strh	r1, [r0, r6]
	mov	r2, #0
	mov	r1, r6
	mov	r0, r4
	bl _a037988
	bl _a03A76C
	mov	r7, r0
	ldr	r0, [r4, #8]
	ldrh	r6, [r0, r5]
	orr	r1, r6, #512	@ 0x200
	strh	r1, [r0, r5]
	bl _a03A790
	ldr	r1, [r4, #8]
	bic	r0, r6, #512	@ 0x200
	strh	r0, [r1, r5]
	mov	r0, r7
	bl _a03A77C
	mov	r1, #8
	mov	r0, sl
	bl _a04FF80
	mov	r0, r9
	bl _a050268
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	addscs	r2, r6, r8, asr #11
	subcs	r4, r2, r4, lsr ip
	/* 39F64: stmda	r1, {}	@ <UNPREDICTABLE> */
	.word 0xE8010000
	subcs	r4, r2, r4, lsl #25

/* ---- f_039F6C @ 0x039F6C (12 B) ---- */
	.section .t039F6C,"ax",%progbits
	.global _f039F6C
_f039F6C:
	cmp	r0, #0
	mvneq	r0, #0
	bxeq	lr

/* ---- f_039F78 @ 0x039F78 (100 B) ---- */
	.section .t039F78,"ax",%progbits
	.global _f039F78
_f039F78:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #36]	@ 0x24
	mov	r1, #8
	bl _a04FF80
	mov	r0, #0
	str	r0, [r4, #16]
	pop	{r4, pc}
	mov	r0, r1
	b _a0378B8
	rsb	r3, r0, r0, lsl #5
	cmp	r0, #3
	add	ip, r3, r3, lsl #2
	ldr	r3, [pc, #-88]	@ 0x39f5c
	add	r3, r3, ip, lsl #3
	bcs _a039FD8
	cmp	r1, #0
	bne _a039FD8
	ldr	r0, [r3, #8]
	cmp	r2, #0
	ldrh	r1, [r0, #8]
	bicne	r1, r1, #512	@ 0x200
	orreq	r1, r1, #512	@ 0x200
	strh	r1, [r0, #8]
	bx	lr

/* ---- f_039FDC @ 0x039FDC (88 B) ---- */
	.section .t039FDC,"ax",%progbits
	.global _f039FDC
_f039FDC:
	push	{r4, lr}
	movs	r4, r3
	ldr	r3, [r0, #8]
	sub	sp, sp, #16
	ldr	ip, [pc, #-152]	@ 0x39f5c
	rsb	r3, r3, r3, lsl #5
	add	r3, r3, r3, lsl #2
	add	ip, ip, r3, lsl #3
	ldr	r3, [r0, #2264]	@ 0x8d8
	movne	r0, #6
	moveq	r0, #7
	ldrb	r3, [r3, #25]
	str	r0, [sp, #8]
	mov	r0, ip
	strd	r2, [sp]
	mov	r3, r1
	mov	r2, #0
	mov	r1, r2
	bl _a03A088
	add	sp, sp, #16
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_03A034 @ 0x03A034 (84 B) ---- */
	.section .t03A034,"ax",%progbits
	.global _f03A034
_f03A034:
	push	{lr}		@ (str lr, [sp, #-4]!)
	ldr	ip, [r0, #8]
	sub	sp, sp, #12
	ldr	r0, [r0, #2264]	@ 0x8d8
	rsb	ip, ip, ip, lsl #5
	ldrb	r0, [r0, #25]
	add	r3, ip, ip, lsl #2
	ldr	ip, [pc, #-252]	@ 0x39f5c
	str	r2, [sp]
	mov	r2, #0
	add	ip, ip, r3, lsl #3
	mov	r3, #8
	str	r0, [sp, #4]
	mov	r0, ip
	str	r3, [sp, #8]
	mov	r3, r1
	mov	r1, r2
	bl _a03A088
	add	sp, sp, #12
	mov	r0, #0
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_03A088 @ 0x03A088 (100 B) ---- */
	.section .t03A088,"ax",%progbits
	.global _f03A088
_f03A088:
	push	{r4, r5, r6, lr}
	and	r1, r1, #15
	and	r2, r2, #15
	ldrd	r4, [sp, #16]
	ldr	ip, [r0]
	ldr	r0, [pc, #1268]	@ 0x3a598
	ldr	r6, [sp, #24]
	add	r0, r0, ip, lsl #3
	lsl	ip, ip, #24
	orr	r1, ip, r1, lsl #20
	orr	r1, r1, r2, lsl #16
	and	r2, r3, #15
	ldr	r0, [r0, #4]
	orr	r1, r1, r2, lsl #12
	and	r2, r4, #15
	orr	r1, r1, r2, lsl #8
	and	r2, r5, #15
	orr	r1, r1, r2, lsl #4
	and	r2, r6, #15
	orr	r1, r1, r2
	mov	r2, #0
	bl _a050388
	cmp	r0, #0
	mvnne	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_03A0EC @ 0x03A0EC (140 B) ---- */
	.section .t03A0EC,"ax",%progbits
	.global _f03A0EC
_f03A0EC:
	push	{r4, lr}
	ldr	r3, [r0]
	mov	r0, #0
	add	ip, r3, r3, lsl #2
	add	r3, ip, r3, lsl #3
	ldr	ip, [pc, #1172]	@ 0x3a59c
	add	r3, ip, r3, lsl #2
	add	ip, r0, r0, lsl #2
	add	ip, ip, r0, lsl #3
	add	r4, r3, ip, lsl #2
	ldrb	ip, [r4, #22]
	cmp	ip, r1
	bne _a03A164
	ldrb	ip, [r4, #23]
	cmp	ip, r2
	bne _a03A164
	ldr	ip, [r4, #4]
	cmp	ip, #0
	beq _a03A164
	ldr	r3, [r4, #40]	@ 0x28
	cmp	r3, #0
	beq _a03A154
	mov	r2, r4
	ldrd	r0, [r4, #8]
	ldr	r0, [r0]
	blx	r3
	mov	r0, #0
	str	r0, [r4, #4]
	str	r0, [r4, #40]	@ 0x28
	pop	{r4, pc}
	add	r0, r0, #1
	cmp	r0, #1
	blt _a03A108
	mvn	r0, #0
	pop	{r4, pc}

/* ---- f_03A178 @ 0x03A178 (116 B) ---- */
	.section .t03A178,"ax",%progbits
	.global _f03A178
_f03A178:
	push	{r4}		@ (str r4, [sp, #-4]!)
	mov	ip, r0
	ldr	r0, [r0]
	mov	r2, #0
	add	r3, r0, r0, lsl #2
	add	r0, r3, r0, lsl #3
	ldr	r3, [pc, #1028]	@ 0x3a59c
	add	r3, r3, r0, lsl #2
	add	r0, r2, r2, lsl #2
	add	r0, r0, r2, lsl #3
	add	r0, r3, r0, lsl #2
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq _a03A1C8
	add	r2, r2, #1
	cmp	r2, #1
	blt _a03A198
	pop	{r4}		@ (ldr r4, [sp], #4)
	mov	r0, #0
	bx	lr
	mov	r2, #1
	str	r2, [r0, #4]
	mov	r2, #0
	str	ip, [r0, #8]
	str	r1, [r0, #44]	@ 0x2c
	str	r2, [r0, #40]	@ 0x28
	str	r2, [r0, #48]	@ 0x30
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_03A1EC @ 0x03A1EC (784 B) ---- */
	.section .t03A1EC,"ax",%progbits
	.global _f03A1EC
_f03A1EC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	lsr	r0, r1, #24
	sub	sp, sp, #268	@ 0x10c
	ubfx	sl, r1, #20, #4
	ubfx	r9, r1, #16, #4
	ubfx	fp, r1, #12, #4
	ubfx	r8, r1, #8, #4
	ubfx	r5, r1, #4, #4
	str	r0, [sp, #256]	@ 0x100
	bl _a039C1C
	mov	r4, r0
	ldr	r0, [sp, #256]	@ 0x100
	mov	r1, #0
	add	r2, r0, r0, lsl #2
	add	r0, r2, r0, lsl #3
	ldr	r2, [pc, #876]	@ 0x3a59c
	add	r0, r2, r0, lsl #2
	add	r2, r1, r1, lsl #2
	add	r2, r2, r1, lsl #3
	add	r2, r0, r2, lsl #2
	ldr	r3, [r2, #4]
	cmp	r3, #0
	beq _a03A274
	ldrb	r3, [r2, #22]
	cmp	r3, fp
	bne _a03A274
	ldrb	r2, [r2, #23]
	cmp	r2, r8
	bne _a03A274
	mov	r2, r8
	mov	r1, fp
	mov	r0, r4
	bl _a03A0EC
	b _a03A280
	add	r1, r1, #1
	cmp	r1, #1
	blt _a03A230
	mov	r1, r5
	mov	r0, r4
	bl _a03A178
	movs	r4, r0
	mvneq	r0, #0
	movne	r6, #0
	strne	r5, [sp, #260]	@ 0x104
	beq _a03A2C0
	mov	r0, r6
	add	r6, r6, #1
	cmp	r0, #3
	ble _a03A2C8
	mov	r0, #0
	str	r0, [r4, #4]
	str	r0, [r4, #40]	@ 0x28
	mvn	r0, #0
	add	sp, sp, #268	@ 0x10c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #10
	bl _a04F7C0
	ldr	r0, [sp, #256]	@ 0x100
	mov	r1, r8
	bl _a039704
	cmp	r0, #0
	cmpne	r0, #1
	cmpne	r0, #2
	beq _a03A2F8
	cmp	r0, #7
	moveq	r6, #4
	b _a03A2A0
	ldr	r1, [sp, #260]	@ 0x104
	strb	r1, [r4, #25]
	mov	r1, #0
	ldr	r7, [r4, #12]
	str	r1, [r4, #12]
	mov	r1, sp
	strb	sl, [r4, #20]
	strb	r9, [r4, #21]
	strb	fp, [r4, #22]
	strb	r8, [r4, #23]
	strb	r0, [r4, #24]
	mov	r0, #8
	mov	r2, r0
	str	r0, [r4, #16]
	mov	r0, r4
	bl _a03A5A4
	cmp	r0, #0
	blt _a03A35C
	mov	r1, r7
	ldrb	r0, [sp, #7]
	str	r0, [r4, #16]
	mov	r0, r4
	bl _a03A63C
	cmp	r0, #0
	bge _a03A364
	str	r7, [r4, #12]
	b _a03A2A0
	mov	r0, #10
	str	r7, [r4, #12]
	bl _a04F7C0
	mov	r5, #0
	mov	r2, #18
	mov	r1, sp
	mov	r0, r4
	bl _a03A5A4
	cmp	r0, #0
	bge _a03A39C
	add	r5, r5, #1
	cmp	r5, #3
	ble _a03A374
	b _a03A2A0
	ldrb	r2, [sp, #4]
	mov	r5, #0
	ldrb	r1, [sp, #5]
	ldrb	r0, [sp, #6]
	strb	r2, [r4, #26]
	strb	r1, [r4, #27]
	strb	r0, [r4, #28]
	ldrb	r1, [sp, #9]
	ldrb	r0, [sp, #8]
	ldrb	r3, [sp, #13]
	add	r2, r0, r1, lsl #8
	ldrb	r1, [sp, #11]
	ldrb	r0, [sp, #10]
	add	r1, r0, r1, lsl #8
	ldrb	r0, [sp, #12]
	strh	r2, [r4, #30]
	strh	r1, [r4, #32]
	add	r0, r0, r3, lsl #8
	strh	r0, [r4, #34]	@ 0x22
	mov	r2, #255	@ 0xff
	mov	r1, sp
	mov	r0, r4
	bl _a03A5F0
	cmp	r0, #0
	bge _a03A410
	add	r5, r5, #1
	cmp	r5, #3
	ble _a03A3E8
	b _a03A2A0
	ldrb	r1, [sp, #3]
	ldrb	r0, [sp, #2]
	add	r1, r0, r1, lsl #8
	mov	r0, sp
	ldrb	r3, [r0, #1]
	ldrb	r2, [r0]
	cmp	r3, #4
	bne _a03A448
	ldrb	r5, [r0, #5]
	ldrb	ip, [r0, #6]
	ldrb	r3, [r0, #7]
	strb	r5, [r4, #36]	@ 0x24
	strb	ip, [r4, #37]	@ 0x25
	strb	r3, [r4, #38]	@ 0x26
	sub	r1, r1, r2
	cmp	r1, #0
	add	r0, r0, r2
	bgt _a03A420
	ldr	r0, [sp, #256]	@ 0x100
	mov	r2, r4
	mov	r1, r7
	bl _a0371F4
	cmp	r0, #0
	ldreq	r0, [pc, #300]	@ 0x3a5a0
	streq	r0, [r4, #40]	@ 0x28
	add	sp, sp, #268	@ 0x10c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [pc, #272]	@ 0x3a598
	sub	sp, sp, #8
	add	r6, r1, r0, lsl #3
	ldr	r7, [r6, #4]
	mvn	r2, #0
	mov	r1, sp
	mov	r0, r7
	bl _a050D44
	cmp	r0, #0
	beq _a03A4B4
	mov	r0, #500	@ 0x1f4
	bl _a04F7C0
	b _a03A490
	ldr	r4, [sp]
	ubfx	r9, r4, #12, #4
	ubfx	r8, r4, #8, #4
	lsr	r0, r4, #24
	and	r5, r4, #15
	bl _a039C1C
	cmp	r5, #6
	beq _a03A4EC
	cmp	r5, #7
	bne _a03A490
	mov	r2, r8
	mov	r1, r9
	bl _a03A0EC
	b _a03A490
	mov	r1, r4
	mov	r0, r6
	bl _a03A1EC
	b _a03A490

/* ---- f_03A4FC @ 0x03A4FC (68 B) ---- */
	.section .t03A4FC,"ax",%progbits
	.global _f03A4FC
_f03A4FC:
	add	r2, r0, r0, lsl #2
	mov	r1, #0
	add	r0, r2, r0, lsl #3
	ldr	r2, [pc, #140]	@ 0x3a59c
	mov	r3, r1
	add	r2, r2, r0, lsl #2
	add	r0, r1, r1, lsl #2
	add	r0, r0, r1, lsl #3
	add	ip, r1, #1
	add	r1, r1, #1
	add	r0, r2, r0, lsl #2
	cmp	r1, #1
	str	r3, [r0, #8]
	str	ip, [r0, #12]
	blt _a03A514
	mov	r0, #0
	bx	lr

/* ---- f_03A540 @ 0x03A540 (100 B) ---- */
	.section .t03A540,"ax",%progbits
	.global _f03A540
_f03A540:
	add	r3, r0, r0, lsl #2
	mov	r2, #0
	add	r0, r3, r0, lsl #3
	ldr	r3, [pc, #72]	@ 0x3a59c
	mov	ip, #1
	push	{r4}		@ (str r4, [sp, #-4]!)
	add	r3, r3, r0, lsl #2
	add	r0, r2, r2, lsl #2
	add	r0, r0, r2, lsl #3
	add	r0, r3, r0, lsl #2
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq _a03A580
	ldr	r4, [r0, #44]	@ 0x2c
	cmp	r4, r1
	streq	ip, [r0, #48]	@ 0x30
	add	r2, r2, #1
	cmp	r2, #1
	blt _a03A55C
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	bx	lr
	addscs	r3, r7, r8, ror r1
	addscs	r3, r7, r8, lsl #3
	andscs	r7, r3, r8, asr r6

/* ---- f_03A5A4 @ 0x03A5A4 (76 B) ---- */
	.section .t03A5A4,"ax",%progbits
	.global _f03A5A4
_f03A5A4:
	push	{lr}		@ (str lr, [sp, #-4]!)
	mov	r3, r1
	sub	sp, sp, #20
	mov	r1, #128	@ 0x80
	strb	r1, [sp, #8]
	mov	r1, #6
	strb	r1, [sp, #9]
	mov	r1, #256	@ 0x100
	strh	r1, [sp, #10]
	mov	r1, #0
	strh	r1, [sp, #12]
	mov	r1, r0
	strh	r2, [sp, #14]
	mov	r0, #0
	str	r2, [sp]
	add	r2, sp, #8
	bl _a038148
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_03A5F0 @ 0x03A5F0 (76 B) ---- */
	.section .t03A5F0,"ax",%progbits
	.global _f03A5F0
_f03A5F0:
	push	{lr}		@ (str lr, [sp, #-4]!)
	mov	r3, r1
	sub	sp, sp, #20
	mov	r1, #128	@ 0x80
	strb	r1, [sp, #8]
	mov	r1, #6
	strb	r1, [sp, #9]
	mov	r1, #512	@ 0x200
	strh	r1, [sp, #10]
	mov	r1, #0
	strh	r1, [sp, #12]
	mov	r1, r0
	strh	r2, [sp, #14]
	mov	r0, #0
	str	r2, [sp]
	add	r2, sp, #8
	bl _a038148
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_03A63C @ 0x03A63C (72 B) ---- */
	.section .t03A63C,"ax",%progbits
	.global _f03A63C
_f03A63C:
	push	{lr}		@ (str lr, [sp, #-4]!)
	mov	r2, r1
	sub	sp, sp, #20
	mov	r1, #0
	mov	r3, #5
	strb	r1, [sp, #8]
	strb	r3, [sp, #9]
	mov	r3, r1
	strh	r1, [sp, #12]
	strh	r2, [sp, #10]
	add	r2, sp, #8
	strh	r1, [sp, #14]
	str	r1, [sp]
	mov	r1, r0
	mov	r0, #0
	bl _a038148
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_03A684 @ 0x03A684 (72 B) ---- */
	.section .t03A684,"ax",%progbits
	.global _f03A684
_f03A684:
	push	{lr}		@ (str lr, [sp, #-4]!)
	mov	r2, r1
	sub	sp, sp, #20
	mov	r1, #0
	mov	r3, #9
	strb	r1, [sp, #8]
	strb	r3, [sp, #9]
	mov	r3, r1
	strh	r1, [sp, #12]
	strh	r2, [sp, #10]
	add	r2, sp, #8
	strh	r1, [sp, #14]
	str	r1, [sp]
	mov	r1, r0
	mov	r0, #0
	bl _a038148
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_03A6CC @ 0x03A6CC (72 B) ---- */
	.section .t03A6CC,"ax",%progbits
	.global _f03A6CC
_f03A6CC:
	push	{lr}		@ (str lr, [sp, #-4]!)
	mov	r3, r1
	sub	sp, sp, #20
	mov	r1, #160	@ 0xa0
	strb	r1, [sp, #8]
	mov	r1, #6
	strb	r1, [sp, #9]
	mov	r1, #0
	strh	r1, [sp, #12]
	strh	r1, [sp, #10]
	mov	r1, r0
	strh	r2, [sp, #14]
	mov	r0, #0
	str	r2, [sp]
	add	r2, sp, #8
	bl _a038148
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_03A714 @ 0x03A714 (8 B) ---- */
	.section .t03A714,"ax",%progbits
	.global _f03A714
_f03A714:
	ldr	r1, [pc, #204]	@ 0x3a7e8
	mov	r0, #73	@ 0x49

/* ---- f_03A71C @ 0x03A71C (80 B) ---- */
	.section .t03A71C,"ax",%progbits
	.global _f03A71C
_f03A71C:
	push	{r4, lr}
	bl _a016224
	mov	r0, #73	@ 0x49
	bl _a016354
	ldr	r3, [pc, #184]	@ 0x3a7ec
	mov	r2, #2
	ldr	r1, [pc, #180]	@ 0x3a7f0
	mov	r0, #0
	bl _a039DE4
	ldr	r1, [pc, #172]	@ 0x3a7f4
	mov	r0, #74	@ 0x4a
	bl _a016224
	mov	r0, #74	@ 0x4a
	bl _a016354
	pop	{r4, lr}
	mov	r2, #2
	ldr	r3, [pc, #136]	@ 0x3a7ec
	mov	r0, #1
	ldr	r1, [pc, #140]	@ 0x3a7f8
	b _a039DE4

/* ---- f_03A76C @ 0x03A76C (16 B) ---- */
	.section .t03A76C,"ax",%progbits
	.global _f03A76C
_f03A76C:
	push	{r4, lr}
	bl _a04FCBC
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_03A77C @ 0x03A77C (20 B) ---- */
	.section .t03A77C,"ax",%progbits
	.global _f03A77C
_f03A77C:
	b _a051C04
	bx	lr
	bx	lr
	/* 3A788: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_03A790 @ 0x03A790 (112 B) ---- */
	.section .t03A790,"ax",%progbits
	.global _f03A790
_f03A790:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	/* 3A798: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	str	r0, [sp, #4]
	/* 3A7A0: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	ldr	r1, [sp, #4]
	str	r0, [sp]
	sub	r0, r0, r1
	cmp	r0, #3
	bls _a03A7A0
	ldr	r0, [sp]
	sub	r0, r0, r1
	ldr	r1, [pc, #52]	@ 0x3a7fc
	str	r0, [r1]
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)
	ldr	r1, [pc, #24]	@ 0x3a7f0
	mov	r0, #0
	b _a0388F8
	ldr	r1, [pc, #20]	@ 0x3a7f8
	mov	r0, #1
	b _a0388F8
	ldrdcs	r4, [r2], #-192	@ 0xffffff40
	addcs	r5, r3, ip, lsl r1
	/* 3A7F0: stmda	r1, {}	@ <UNPREDICTABLE> */
	.word 0xE8010000
	ldrdcs	r4, [r2], #-204	@ 0xffffff34
	stmda	r0!, {ip, sp, lr}
	addcs	r5, r3, r8, lsl r1

/* ---- f_03A800 @ 0x03A800 (868 B) ---- */
	.section .t03A800,"ax",%progbits
	.global _f03A800
_f03A800:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldr	r0, [pc, #680]	@ 0x3aab8
	mov	r5, r1
	mov	r2, r4
	add	r1, pc, #672	@ 0x2a0
	add	r0, r0, r4, lsl #4
	mov	r6, r0
	/* 3A820: blx	0x538e4 */
	.word 0xFA00642F
	ldr	r0, [pc, #664]	@ 0x3aac4
	mov	r1, r6
	bl _a04D828
	cmp	r0, #0
	blt _a03AAB0
	str	r0, [r5, #20]
	ldr	r0, [pc, #644]	@ 0x3aac8
	mov	r2, r4
	add	r1, pc, #640	@ 0x280
	add	r0, r0, r4, lsl #4
	mov	r6, r0
	/* 3A850: blx	0x538e4 */
	.word 0xFA006423
	ldr	r0, [pc, #616]	@ 0x3aac4
	mov	r1, r6
	bl _a04D828
	cmp	r0, #0
	blt _a03AAB0
	str	r0, [r5, #32]
	ldr	r0, [pc, #608]	@ 0x3aad4
	mov	r2, r4
	add	r1, pc, #604	@ 0x25c
	add	r0, r0, r4, lsl #4
	mov	r6, r0
	/* 3A880: blx	0x538e4 */
	.word 0xFA006417
	ldr	r0, [pc, #568]	@ 0x3aac4
	mov	r1, r6
	bl _a04D828
	cmp	r0, #0
	blt _a03AAB0
	str	r0, [r5, #28]
	ldr	r0, [pc, #576]	@ 0x3aae4
	mov	r2, r4
	add	r1, pc, #572	@ 0x23c
	add	r0, r0, r4, lsl #4
	mov	r6, r0
	/* 3A8B0: blx	0x538e4 */
	.word 0xFA00640B
	ldr	r0, [pc, #520]	@ 0x3aac4
	mov	r1, r6
	bl _a04D828
	cmp	r0, #0
	blt _a03AAB0
	str	r0, [r5, #24]
	ldr	r0, [pc, #540]	@ 0x3aaf0
	mov	r2, r4
	add	r1, pc, #524	@ 0x20c
	add	r0, r0, r4, lsl #4
	mov	r6, r0
	/* 3A8E0: blx	0x538e4 */
	.word 0xFA0063FF
	ldr	r0, [pc, #520]	@ 0x3aaf4
	mov	r1, r6
	bl _a04D7C8
	cmp	r0, #0
	blt _a03AAB0
	str	r0, [r5, #1184]	@ 0x4a0
	ldr	r0, [pc, #500]	@ 0x3aaf8
	mov	r2, r4
	add	r1, pc, #496	@ 0x1f0
	add	r0, r0, r4, lsl #4
	mov	r6, r0
	/* 3A910: blx	0x538e4 */
	.word 0xFA0063F3
	ldr	r0, [pc, #472]	@ 0x3aaf4
	mov	r1, r6
	bl _a04D7C8
	cmp	r0, #0
	blt _a03AAB0
	str	r0, [r5, #1192]	@ 0x4a8
	ldr	r0, [pc, #464]	@ 0x3ab04
	add	r1, r4, r4, lsl #1
	mov	r6, #0
	add	r8, r0, r1, lsl #4
	mov	r3, r6
	add	r0, r8, r6, lsl #4
	mov	r2, r4
	mov	r7, r0
	add	r1, pc, #436	@ 0x1b4
	/* 3A950: blx	0x538e4 */
	.word 0xFA0063E3
	ldr	r0, [pc, #408]	@ 0x3aaf4
	mov	r1, r7
	bl _a04D7C8
	cmp	r0, #0
	blt _a03AAB0
	add	r1, r5, r6, lsl #2
	add	r6, r6, #1
	cmp	r6, #3
	str	r0, [r1, #48]	@ 0x30
	blt _a03A93C
	add	r1, r4, r4, lsl #2
	ldr	r0, [pc, #396]	@ 0x3ab14
	mov	r6, #0
	add	r9, r0, r1, lsl #5
	rsb	r0, r6, r6, lsl #3
	mov	r3, r6
	mov	r2, r4
	add	r7, r5, r0, lsl #4
	add	r0, r9, r6, lsl #4
	mov	r8, r0
	add	r1, pc, #364	@ 0x16c
	str	r6, [r7, #76]	@ 0x4c
	str	r5, [r7, #68]	@ 0x44
	/* 3A9B0: blx	0x538e4 */
	.word 0xFA0063CB
	ldr	r0, [pc, #264]	@ 0x3aac4
	mov	r1, r8
	bl _a04D828
	cmp	r0, #0
	blt _a03AAB0
	add	r6, r6, #1
	cmp	r6, #10
	str	r0, [r7, #100]	@ 0x64
	blt _a03A98C
	mov	r2, r4
	ldr	r0, [pc, #320]	@ 0x3ab24
	add	r1, pc, #320	@ 0x140
	add	r0, r0, r4, lsl #4
	mov	r6, r0
	/* 3A9EC: blx	0x538e4 */
	.word 0xFA0063BC
	ldr	r0, [pc, #312]	@ 0x3ab30
	mov	r1, r6
	str	r4, [r0, #4]
	bl _a04D7F4
	cmp	r0, #0
	blt _a03AAB0
	str	r0, [r5, #36]	@ 0x24
	ldr	r0, [pc, #288]	@ 0x3ab34
	mov	r2, r4
	add	r1, pc, #176	@ 0xb0
	add	r0, r0, r4, lsl #4
	mov	r6, r0
	/* 3AA20: blx	0x538e4 */
	.word 0xFA0063AF
	ldr	r1, [pc, #268]	@ 0x3ab38
	ldr	r0, [pc, #264]	@ 0x3ab38
	str	r4, [r1, #4]
	mov	r1, r6
	bl _a04D7F4
	cmp	r0, #0
	blt _a03AAB0
	str	r0, [r5, #40]	@ 0x28
	ldr	r0, [pc, #240]	@ 0x3ab3c
	mov	r2, r4
	add	r1, pc, #236	@ 0xec
	add	r0, r0, r4, lsl #4
	mov	r5, r0
	/* 3AA58: blx	0x538e4 */
	.word 0xFA0063A1
	ldr	r0, [pc, #232]	@ 0x3ab4c
	mov	r1, r5
	bl _a04D928
	cmp	r0, #0
	blt _a03AAB0
	mov	r2, r4
	ldr	r1, [pc, #212]	@ 0x3ab50
	add	r1, r1, r4, lsl #3
	str	r0, [r1, #4]
	add	r1, pc, #208	@ 0xd0
	ldr	r0, [pc, #200]	@ 0x3ab54
	add	r0, r0, r4, lsl #4
	mov	r5, r0
	/* 3AA90: blx	0x538e4 */
	.word 0xFA006393
	ldr	r0, [pc, #196]	@ 0x3ab60
	mov	r1, r5
	str	r4, [r0, #4]
	bl _a04D7F4
	cmp	r0, #0
	movge	r0, #0
	bge _a03AAB4
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	/* 3AAB8: @ <UNDEFINED> instruction: 0x209732d0 */
	.word 0x209732D0
	ldrtcc	r3, [r9], -sp, ror #10
	rsbeq	r2, r4, r9, ror #10
	subcs	r4, r2, r8, ror #25
	/* 3AAC8: @ <UNDEFINED> instruction: 0x209732f0 */
	.word 0x209732F0
	ldrtcc	r3, [r9], -sp, ror #10
	rsbeq	r2, r4, r2, ror r5
	addscs	r3, r7, r0, lsl r3
	ldrtcc	r3, [r9], -sp, ror #10
	strtvs	r7, [r5], #-1395	@ 0xfffffa8d
	andeq	r0, r0, r0
	addscs	r3, r7, r0, ror r4
	ldrtcc	r3, [r9], -sp, ror #10
	rsbeq	r2, r4, r1, ror #10
	umullscs	r3, r7, r0, r4
	subcs	r4, r2, r4, lsl #26
	/* 3AAF8: @ <UNDEFINED> instruction: 0x209734b0 */
	.word 0x209734B0
	ldrtcc	r3, [r9], -sp, ror #10
	rsbeq	r2, r4, r3, ror #10
	addscs	r3, r7, r0, ror r2
	ldrtcc	r3, [r9], -sp, ror #10
	strtvs	r6, [r5], #-2406	@ 0xfffff69a
	andeq	r6, r0, r5, lsr #8
	addscs	r3, r7, r0, lsr r3
	ldrtcc	r3, [r9], -sp, ror #10
	strbtvc	r2, [r4], #-1380	@ 0xfffffa9c
	andeq	r6, r0, r5, lsr #8
	/* 3AB24: @ <UNDEFINED> instruction: 0x209731f0 */
	.word 0x209731F0
	ldrtcc	r3, [r9], -sp, ror #10
	rsbeq	r2, r4, sp, ror #10
	addcs	r5, r3, r0, lsr r1
	addscs	r3, r7, r0, lsl r2
	addcs	r5, r3, ip, asr #2
	addscs	r3, r7, r0, asr r2
	/* 3AB40: @ <UNDEFINED> instruction: 0x76656475 */
	.word 0x76656475
	strbcs	r7, [fp, #-884]!	@ 0xfffffc8c
	andeq	r0, r0, r4, rrx
	strdcs	r4, [r2], #-196	@ 0xffffff3c
	addscs	r3, r7, r8, ror r1
	addscs	r3, r7, r0, lsr r2
	/* 3AB58: @ <UNDEFINED> instruction: 0x76656475 */
	.word 0x76656475
	andeq	r6, r0, r5, lsr #8
	addcs	r5, r3, r8, ror #2

/* ---- f_03AB64 @ 0x03AB64 (4 B) ---- */
	.section .t03AB64,"ax",%progbits
	.global _f03AB64
_f03AB64:
	b _a0156A0

/* ---- f_03AB68 @ 0x03AB68 (4 B) ---- */
	.section .t03AB68,"ax",%progbits
	.global _f03AB68
_f03AB68:
	b _a0156FC

/* ---- f_03AB6C @ 0x03AB6C (76 B) ---- */
	.section .t03AB6C,"ax",%progbits
	.global _f03AB6C
_f03AB6C:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r6, [pc, #56]	@ 0x3abb4
	mov	r4, #0
	ldr	r0, [pc, #48]	@ 0x3abb4
	add	r1, pc, #48	@ 0x30
	str	r4, [r6, #4]
	bl _a04D7F4
	cmp	r0, #0
	bgt _a03AB9C
	mvn	r0, #0
	pop	{r4, r5, r6, pc}
	add	r4, r4, #1
	str	r0, [r5], #776	@ 0x308
	cmp	r4, #2
	blt _a03AB7C
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	addcs	r5, r3, r4, lsl #3

/* ---- f_03ABB8 @ 0x03ABB8 (8 B) ---- */
	.section .t03ABB8,"ax",%progbits
	.global _f03ABB8
_f03ABB8:
	stmdbmi	r8, {r0, r2, r4, r6, fp, lr}^
	andeq	r0, r0, r4, asr #32

/* ---- f_03ABC0 @ 0x03ABC0 (8 B) ---- */
	.section .t03ABC0,"ax",%progbits
	.global _f03ABC0
_f03ABC0:
	ldr	r0, [pc, #2464]	@ 0x3b568
	mov	r1, #1552	@ 0x610

/* ---- f_03ABC8 @ 0x03ABC8 (64 B) ---- */
	.section .t03ABC8,"ax",%progbits
	.global _f03ABC8
_f03ABC8:
	push	{r4, lr}
	/* 3ABCC: blx	0x5419c */
	.word 0xFA006572
	ldr	r0, [pc, #2448]	@ 0x3b568
	bl _a03AB6C
	cmp	r0, #0
	blt _a03ABF0
	bl _a03B900
	cmp	r0, #0
	movge	r0, #0
	bge _a03ABF4
	mvn	r0, #0
	pop	{r4, pc}
	ldr	r2, [r1, #8]
	cmp	r2, #256	@ 0x100
	mvngt	r0, #0
	bxgt	lr

/* ---- f_03AC08 @ 0x03AC08 (128 B) ---- */
	.section .t03AC08,"ax",%progbits
	.global _f03AC08
_f03AC08:
	push	{r4, r5, r6, lr}
	add	r2, r0, r0, lsl #5
	ldr	r3, [pc, #2384]	@ 0x3b568
	add	r2, r2, r0, lsl #6
	add	r4, r3, r2, lsl #3
	ldr	r2, [r4, #28]
	cmp	r2, #0
	mvnne	r0, #0
	bne _a03AC84
	str	r0, [r4, #4]
	mov	r6, #1
	ldr	r0, [r1]
	ldr	r2, [r1, #4]
	ldr	r1, [r1, #8]
	str	r0, [r4, #8]
	str	r2, [r4, #12]
	str	r1, [r4, #16]
	str	r6, [r4, #20]
	ldr	r0, [r4]
	bl _a04D980
	mov	r5, #0
	ldr	r0, [r4, #24]
	cmp	r0, #0
	bne _a03AC7C
	mov	r0, #5
	bl _a04F7C0
	add	r5, r5, #1
	cmp	r5, #200	@ 0xc8
	blt _a03AC5C
	mov	r0, #0
	str	r6, [r4, #28]
	pop	{r4, r5, r6, pc}

/* ---- f_03AC88 @ 0x03AC88 (12 B) ---- */
	.section .t03AC88,"ax",%progbits
	.global _f03AC88
_f03AC88:
	add	r1, r0, r0, lsl #5
	add	r0, r1, r0, lsl #6
	ldr	r1, [pc, #2256]	@ 0x3b568

/* ---- f_03AC94 @ 0x03AC94 (92 B) ---- */
	.section .t03AC94,"ax",%progbits
	.global _f03AC94
_f03AC94:
	push	{r4, r5, r6, lr}
	add	r4, r1, r0, lsl #3
	ldr	r0, [r4, #28]
	cmp	r0, #0
	mvneq	r0, #0
	beq _a03ACEC
	mov	r6, #0
	str	r6, [r4, #20]
	ldr	r0, [r4, #4]
	ldr	r1, [r4, #12]
	bl _a03B9DC
	mov	r5, #0
	ldr	r0, [r4, #24]
	cmp	r0, #0
	beq _a03ACE4
	mov	r0, #5
	bl _a04F7C0
	add	r5, r5, #1
	cmp	r5, #200	@ 0xc8
	blt _a03ACC4
	mov	r0, #0
	str	r6, [r4, #28]
	pop	{r4, r5, r6, pc}

/* ---- f_03ACF0 @ 0x03ACF0 (12 B) ---- */
	.section .t03ACF0,"ax",%progbits
	.global _f03ACF0
_f03ACF0:
	add	r3, r0, r0, lsl #5
	add	r0, r3, r0, lsl #6
	ldr	r3, [pc, #2152]	@ 0x3b568

/* ---- f_03ACFC @ 0x03ACFC (252 B) ---- */
	.section .t03ACFC,"ax",%progbits
	.global _f03ACFC
_f03ACFC:
	push	{r4, r5, r6, lr}
	add	r3, r3, r0, lsl #3
	sub	sp, sp, #16
	ldr	r0, [r3, #20]
	cmp	r0, #0
	beq _a03ADEC
	cmp	r1, #0
	bne _a03ADEC
	ldr	r0, [r3, #32]
	cmp	r0, #6
	bne _a03ADEC
	mov	r0, #0
	strb	r0, [sp, #12]
	mov	r5, #1
	ldr	r4, [r3, #248]	@ 0xf8
	cmp	r4, #0
	ble _a03ADBC
	add	r1, r3, r0
	ldrb	ip, [r1, #252]	@ 0xfc
	cmp	ip, #1
	bne _a03AD68
	ldrb	ip, [r2]
	tst	ip, #1
	beq _a03ADB0
	ldrb	r6, [sp, #12]
	orr	ip, r6, r5, lsl r0
	strb	ip, [sp, #12]
	ldrb	ip, [r1, #252]	@ 0xfc
	cmp	ip, #2
	bne _a03AD8C
	ldrb	ip, [r2]
	tst	ip, #2
	beq _a03ADB0
	ldrb	r6, [sp, #12]
	orr	ip, r6, r5, lsl r0
	strb	ip, [sp, #12]
	ldrb	r1, [r1, #252]	@ 0xfc
	cmp	r1, #3
	bne _a03ADB0
	ldrb	r1, [r2]
	tst	r1, #4
	beq _a03ADB0
	ldrb	ip, [sp, #12]
	orr	r1, ip, r5, lsl r0
	strb	r1, [sp, #12]
	add	r0, r0, #1
	cmp	r4, r0
	bgt _a03AD40
	add	r1, sp, #12
	ldrb	r0, [r3, #8]
	mov	r2, #9
	str	r5, [sp, #8]
	strd	r0, [sp]
	mov	r1, #33	@ 0x21
	ldr	r0, [r3, #4]
	mov	r3, #512	@ 0x200
	bl _a03B954
	cmp	r0, #1
	moveq	r0, #0
	beq _a03ADF0
	mvn	r0, #0
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}

/* ---- f_03ADF8 @ 0x03ADF8 (124 B) ---- */
	.section .t03ADF8,"ax",%progbits
	.global _f03ADF8
_f03ADF8:
	push	{r4, r5, r6, r7}
	and	r4, r1, #7
	cmp	r4, #0
	mov	ip, #0
	addne	r3, r1, #7
	moveq	r5, r2
	bicne	r6, r3, #7
	moveq	r6, r1
	subne	r3, r6, r1
	subne	r5, r2, r3
	mov	r3, #0
	cmp	r5, #0
	ble _a03AE44
	add	r7, r6, r3
	ldrb	r7, [r0, r7, asr #3]
	orr	ip, ip, r7, lsl r3
	add	r3, r3, #8
	cmp	r5, r3
	bgt _a03AE2C
	cmp	r4, #0
	beq _a03AE5C
	rsb	r3, r4, #8
	ldrb	r0, [r0, r1, asr #3]
	lsl	r3, ip, r3
	orr	ip, r3, r0, lsr r4
	mov	r0, #1
	pop	{r4, r5, r6, r7}
	lsl	r0, r0, r2
	sub	r0, r0, #1
	and	r0, r0, ip
	bx	lr

/* ---- f_03AE74 @ 0x03AE74 (240 B) ---- */
	.section .t03AE74,"ax",%progbits
	.global _f03AE74
_f03AE74:
	push	{r4, r5}
	ldr	r3, [r0]
	ldrb	ip, [r3], #1
	ands	ip, ip, #3
	beq _a03AF50
	cmp	ip, #1
	beq _a03AF1C
	cmp	ip, #2
	ldr	r4, [pc, #1744]	@ 0x3b56c
	beq _a03AEDC
	cmp	ip, #3
	bne _a03AF14
	cmp	r2, #0
	ldrb	ip, [r3, #1]
	ldrb	r5, [r3]
	orr	ip, r5, ip, lsl #8
	str	ip, [r1]
	beq _a03AED0
	ldrb	r2, [r3, #1]
	tst	r2, #128	@ 0x80
	beq _a03AED0
	orr	r2, ip, r4
	str	r2, [r1]
	ldr	r1, [r0]
	add	r1, r1, #5
	b _a03AF10
	ldrb	ip, [r3, #1]
	cmp	r2, #0
	ldrb	r5, [r3]
	orr	ip, r5, ip, lsl #8
	str	ip, [r1]
	beq _a03AF08
	ldrb	r2, [r3, #1]
	tst	r2, #128	@ 0x80
	beq _a03AF08
	orr	r2, ip, r4
	str	r2, [r1]
	ldr	r1, [r0]
	add	r1, r1, #3
	str	r1, [r0]
	pop	{r4, r5}
	bx	lr
	ldrb	ip, [r3]
	cmp	r2, #0
	str	ip, [r1]
	beq _a03AF44
	ldrb	r2, [r3]
	tst	r2, #128	@ 0x80
	beq _a03AF44
	mvn	r2, #255	@ 0xff
	orr	r2, r2, ip
	str	r2, [r1]
	ldr	r1, [r0]
	add	r1, r1, #2
	b _a03AF10
	mov	r2, #0
	str	r2, [r1]
	ldr	r1, [r0]
	add	r1, r1, #1
	b _a03AF10

/* ---- f_03AF64 @ 0x03AF64 (1548 B) ---- */
	.section .t03AF64,"ax",%progbits
	.global _f03AF64
_f03AF64:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, #0
	sub	sp, sp, #48	@ 0x30
	mov	r5, r0
	mvn	fp, #0
	movw	r0, #517	@ 0x205
	str	r9, [sp, #40]	@ 0x28
	add	r6, r5, r0
	str	r9, [sp, #28]
	mov	r1, r9
	str	fp, [r5, #32]
	mov	r0, r9
	str	fp, [r5, #196]	@ 0xc4
	str	fp, [r5, #212]	@ 0xd4
	str	fp, [r5, #220]	@ 0xdc
	add	r2, r5, r0, lsl #4
	add	r0, r0, #1
	cmp	r0, #10
	str	fp, [r2, #36]	@ 0x24
	blt _a03AFA0
	str	fp, [r5, #244]	@ 0xf4
	strb	r1, [r5, #260]	@ 0x104
	mov	r4, #0
	str	r1, [sp, #12]
	mov	r8, r4
	ldr	r0, [sp, #52]	@ 0x34
	mov	r7, r4
	str	r1, [sp, #16]
	mov	sl, r4
	str	r1, [sp, #24]
	str	r0, [sp, #32]
	ldr	r0, [sp, #56]	@ 0x38
	str	fp, [sp]
	str	r1, [sp, #8]
	cmp	r0, #0
	str	fp, [sp, #4]
	str	r1, [sp, #20]
	ble _a03B0B8
	ldr	r0, [sp, #32]
	ldrb	r0, [r0]
	and	r0, r0, #252	@ 0xfc
	cmp	r0, #128	@ 0x80
	beq _a03B250
	bge _a03B058
	cmp	r0, #24
	beq _a03B0D8
	bge _a03B03C
	cmp	r0, #4
	beq _a03B0C4
	cmp	r0, #8
	beq _a03B198
	cmp	r0, #20
	beq _a03B228
	b _a03B090
	cmp	r0, #36	@ 0x24
	beq _a03B23C
	cmp	r0, #40	@ 0x28
	beq _a03B138
	cmp	r0, #116	@ 0x74
	beq _a03B200
	b _a03B090
	cmp	r0, #160	@ 0xa0
	beq _a03B4F0
	bgt _a03B080
	cmp	r0, #132	@ 0x84
	beq _a03B424
	cmp	r0, #144	@ 0x90
	beq _a03B454
	cmp	r0, #148	@ 0x94
	beq _a03B214
	b _a03B090
	cmp	r0, #176	@ 0xb0
	beq _a03B530
	cmp	r0, #192	@ 0xc0
	beq _a03B544
	mov	r2, #0
	add	r1, sp, #36	@ 0x24
	add	r0, sp, #32
	bl _a03AE74
	ldr	r0, [sp, #52]	@ 0x34
	ldr	r1, [sp, #32]
	sub	r1, r1, r0
	ldr	r0, [sp, #56]	@ 0x38
	cmp	r1, r0
	blt _a03AFFC
	add	sp, sp, #60	@ 0x3c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r2, #0
	add	r1, sp, #24
	add	r0, sp, #32
	bl _a03AE74
	b _a03B0A0
	mov	r2, #0
	mov	r1, sp
	add	r0, sp, #32
	bl _a03AE74
	ldr	r0, [sp]
	cmp	r0, #0
	blt _a03B0A0
	ldr	r1, [sp, #4]
	cmp	r1, #0
	blt _a03B0A0
	cmp	r0, r1
	movle	r1, #0
	bgt _a03B0A0
	cmp	r4, #256	@ 0x100
	bge _a03B124
	cmp	r0, #256	@ 0x100
	strbge	r1, [r6, r4]
	strblt	r0, [r6, r4]
	add	r4, r4, #1
	ldr	r2, [sp, #4]
	add	r0, r0, #1
	cmp	r0, r2
	ble _a03B10C
	b _a03B0A0
	mov	r2, #0
	add	r1, sp, #4
	add	r0, sp, #32
	bl _a03AE74
	ldr	r0, [sp]
	cmp	r0, #0
	blt _a03B0A0
	ldr	r1, [sp, #4]
	cmp	r1, #0
	blt _a03B0A0
	cmp	r0, r1
	movle	r1, #0
	bgt _a03B0A0
	cmp	r4, #256	@ 0x100
	bge _a03B184
	cmp	r0, #256	@ 0x100
	strbge	r1, [r6, r4]
	strblt	r0, [r6, r4]
	add	r4, r4, #1
	ldr	r2, [sp, #4]
	add	r0, r0, #1
	cmp	r0, r2
	ble _a03B16C
	b _a03B0A0
	mov	r2, #0
	add	r1, sp, #36	@ 0x24
	add	r0, sp, #32
	bl _a03AE74
	ldr	r0, [sp, #36]	@ 0x24
	cmp	r9, #0
	str	r0, [sp, #40]	@ 0x28
	beq _a03B1D4
	cmp	r4, #256	@ 0x100
	bge _a03B0A0
	cmp	r0, #256	@ 0x100
	bcs _a03B1F0
	strb	r0, [r6, r4]
	add	r4, r4, #1
	b _a03B0A0
	ldr	r1, [sp, #24]
	tst	r1, #65280	@ 0xff00
	bne _a03B0A0
	ldr	r1, [r5, #32]
	cmp	r1, #0
	strlt	r0, [r5, #32]
	b _a03B0A0
	mov	r0, #0
	strb	r0, [r6, r4]
	add	r4, r4, #1
	b _a03B0A0
	mov	r2, #0
	add	r1, sp, #8
	add	r0, sp, #32
	bl _a03AE74
	b _a03B0A0
	mov	r2, #0
	add	r1, sp, #12
	add	r0, sp, #32
	bl _a03AE74
	b _a03B0A0
	mov	r2, #1
	add	r1, sp, #16
	add	r0, sp, #32
	bl _a03AE74
	b _a03B0A0
	mov	r2, #1
	add	r1, sp, #20
	add	r0, sp, #32
	bl _a03AE74
	b _a03B0A0
	mov	r2, #0
	add	r1, sp, #36	@ 0x24
	add	r0, sp, #32
	bl _a03AE74
	ldr	r0, [r5, #32]
	cmp	r0, #0
	blt _a03B278
	ldr	r0, [sp, #28]
	cmp	r0, r8
	beq _a03B288
	mov	r4, #0
	str	fp, [sp]
	str	fp, [sp, #4]
	b _a03B0A0
	ldr	r0, [sp, #24]
	cmp	r0, #1
	beq _a03B2A8
	cmp	r0, #7
	beq _a03B32C
	cmp	r0, #9
	beq _a03B3C4
	b _a03B418
	ldr	r0, [sp, #36]	@ 0x24
	cmp	r0, #2
	cmpne	r0, #6
	bne _a03B418
	ldr	r1, [sp, #12]
	cmp	r1, r4
	bne _a03B4B4
	cmp	r1, #0
	mov	r0, #0
	ble _a03B418
	ldrb	r1, [r6, r0]
	sub	r2, r1, #48	@ 0x30
	cmp	r2, #9
	bhi _a03B318
	sub	r1, r1, #48	@ 0x30
	add	r1, r5, r1, lsl #4
	ldr	r2, [r1, #36]	@ 0x24
	cmp	r2, #0
	bge _a03B318
	ldr	r2, [sp, #8]
	mla	r2, r2, r0, r7
	str	r2, [r1, #36]	@ 0x24
	ldr	r2, [sp, #8]
	str	r2, [r1, #40]	@ 0x28
	ldr	r2, [sp, #20]
	str	r2, [r1, #44]	@ 0x2c
	ldr	r2, [sp, #16]
	str	r2, [r1, #48]	@ 0x30
	add	r0, r0, #1
	ldr	r1, [sp, #12]
	cmp	r0, r1
	blt _a03B2D0
	b _a03B418
	ldr	r0, [sp, #36]	@ 0x24
	cmp	r0, #2
	beq _a03B344
	cmp	r0, #0
	beq _a03B384
	b _a03B418
	ldr	r2, [sp, #12]
	cmp	r2, r4
	bne _a03B4B4
	cmp	r2, #8
	bgt _a03B4B4
	ldr	r0, [sp, #8]
	cmp	r0, #1
	bne _a03B4B4
	ldr	r0, [r5, #196]	@ 0xc4
	cmp	r0, #0
	bge _a03B414
	str	r2, [r5, #200]	@ 0xc8
	mov	r1, r6
	add	r0, r5, #204	@ 0xcc
	str	r7, [r5, #196]	@ 0xc4
	b _a03B410
	ldr	r0, [sp, #12]
	cmp	r0, #8
	tstle	r7, #7
	bne _a03B4B4
	ldr	r1, [sp, #8]
	cmp	r1, #8
	bne _a03B4B4
	ldr	r1, [r5, #212]	@ 0xd4
	cmp	r1, #0
	bge _a03B414
	asr	r1, r7, #31
	str	r0, [r5, #216]	@ 0xd8
	add	r1, r7, r1, lsr #29
	asr	r1, r1, #3
	str	r1, [r5, #212]	@ 0xd4
	b _a03B414
	ldr	r0, [sp, #36]	@ 0x24
	cmp	r0, #2
	bne _a03B418
	ldr	r0, [sp, #12]
	cmp	r4, r0
	movgt	r4, r0
	cmp	r0, #16
	bgt _a03B4B4
	ldr	r0, [sp, #8]
	cmp	r0, #1
	bne _a03B4B4
	ldr	r0, [r5, #220]	@ 0xdc
	cmp	r0, #0
	bge _a03B414
	str	r4, [r5, #224]	@ 0xe0
	mov	r2, r4
	mov	r1, r6
	add	r0, r5, #228	@ 0xe4
	str	r7, [r5, #220]	@ 0xdc
	bl _a05405C
	strb	r8, [r5, #260]	@ 0x104
	ldrd	r0, [sp, #8]
	mla	r7, r0, r1, r7
	b _a03B278
	mov	r2, #0
	add	r1, sp, #28
	add	r0, sp, #32
	bl _a03AE74
	ldr	r0, [r5, #32]
	cmp	r0, #0
	cmpge	r8, #0
	bne _a03B0A0
	ldr	r8, [sp, #28]
	mov	r7, #8
	mov	sl, #0
	b _a03B0A0
	mov	r2, #0
	add	r1, sp, #36	@ 0x24
	add	r0, sp, #32
	bl _a03AE74
	ldr	r0, [r5, #32]
	cmp	r0, #0
	blt _a03B278
	ldr	r0, [sp, #28]
	cmp	r0, r8
	bne _a03B278
	ldr	r0, [sp, #24]
	cmp	r0, #8
	bne _a03B4E4
	ldr	r0, [sp, #36]	@ 0x24
	cmp	r0, #2
	bne _a03B4E4
	ldr	r0, [sp, #12]
	cmp	r4, r0
	movgt	r4, r0
	cmp	r0, #8
	bgt _a03B4B4
	ldr	r0, [sp, #8]
	cmp	r0, #1
	beq _a03B4C0
	add	sp, sp, #60	@ 0x3c
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r5, #244]	@ 0xf4
	cmp	r0, #0
	bge _a03B4E4
	str	r4, [r5, #248]	@ 0xf8
	mov	r2, r4
	mov	r1, r6
	add	r0, r5, #252	@ 0xfc
	str	sl, [r5, #244]	@ 0xf4
	bl _a05405C
	ldrd	r0, [sp, #8]
	mla	sl, r0, r1, sl
	b _a03B278
	mov	r2, #0
	add	r1, sp, #36	@ 0x24
	add	r0, sp, #32
	bl _a03AE74
	cmp	r9, #0
	bne _a03B51C
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r0, #6
	bne _a03B51C
	mov	r0, #7
	str	r0, [sp, #24]
	mov	r4, #0
	add	r9, r9, #1
	str	fp, [sp]
	str	fp, [sp, #4]
	b _a03B0A0
	mov	r2, #0
	add	r1, sp, #36	@ 0x24
	add	r0, sp, #32
	bl _a03AE74
	b _a03B278
	mov	r2, #0
	add	r1, sp, #36	@ 0x24
	add	r0, sp, #32
	bl _a03AE74
	mov	r4, #0
	sub	r9, r9, #1
	str	fp, [sp]
	str	fp, [sp, #4]
	b _a03B0A0
	/* 3B568: @ <UNDEFINED> instruction: 0x209734d0 */
	.word 0x209734D0
	/* 3B56C: @ <UNDEFINED> instruction: 0xffff0000 */
	.word 0xFFFF0000

/* ---- f_03B570 @ 0x03B570 (912 B) ---- */
	.section .t03B570,"ax",%progbits
	.global _f03B570
_f03B570:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	add	r1, r0, r0, lsl #5
	add	r0, r1, r0, lsl #6
	ldr	r1, [pc, #-28]	@ 0x3b568
	sub	sp, sp, #52	@ 0x34
	mov	r9, #1
	mov	sl, #0
	add	fp, sp, #16
	add	r4, r1, r0, lsl #3
	movw	r0, #261	@ 0x105
	add	r7, r4, r0
	mov	r0, #9
	str	r9, [r4, #24]
	add	r8, sp, #26
	str	r0, [sp, #8]
	mov	r3, #512	@ 0x200
	str	r7, [sp, #4]
	mov	r2, #6
	str	sl, [sp]
	mov	r1, #128	@ 0x80
	ldr	r0, [r4, #4]
	bl _a03B954
	cmp	r0, #9
	bne _a03B8E8
	ldrb	r0, [r7, #3]
	ldrb	r1, [r7, #2]
	orr	r5, r1, r0, lsl #8
	cmp	r5, #256	@ 0x100
	bge _a03B8E8
	str	r5, [sp, #8]
	str	r7, [sp, #4]
	mov	r3, #512	@ 0x200
	str	sl, [sp]
	mov	r2, #6
	ldr	r0, [r4, #4]
	mov	r1, #128	@ 0x80
	bl _a03B954
	cmp	r0, r5
	mov	r1, r0
	bne _a03B8E8
	mov	r5, #0
	strb	sl, [r7, r1]
	mov	r0, r7
	mov	ip, r5
	cmp	r1, #0
	ble _a03B698
	ldrb	r2, [r0]
	cmp	r2, #0
	beq _a03B698
	cmp	r2, r1
	bgt _a03B698
	ldrb	r3, [r0, #1]
	cmp	r3, #4
	beq _a03B654
	cmp	r3, #33	@ 0x21
	beq _a03B66C
	b _a03B68C
	ldrb	r3, [r0, #2]
	ldr	ip, [r4, #8]
	cmp	r3, ip
	movne	ip, #0
	moveq	ip, #1
	b _a03B68C
	cmp	ip, #0
	beq _a03B68C
	ldrb	r3, [r0, #6]
	cmp	r3, #34	@ 0x22
	bne _a03B68C
	ldrb	r3, [r0, #8]
	ldrb	r5, [r0, #7]
	orr	r5, r5, r3, lsl #8
	sub	r1, r1, r2
	add	r0, r0, r2
	b _a03B620
	cmp	r5, #0
	ble _a03B8E8
	cmp	r5, #256	@ 0x100
	bge _a03B8E8
	mov	r3, #1
	ldrb	r0, [r4, #8]
	mov	r2, #11
	str	sl, [sp, #4]
	mov	r1, #33	@ 0x21
	str	sl, [sp, #8]
	str	r0, [sp]
	ldr	r0, [r4, #4]
	bl _a03B954
	ldrb	r0, [r4, #8]
	mov	r3, #8704	@ 0x2200
	str	r7, [sp, #4]
	mov	r2, #6
	str	r5, [sp, #8]
	mov	r1, #129	@ 0x81
	str	r0, [sp]
	ldr	r0, [r4, #4]
	bl _a03B954
	movs	r2, r0
	bmi _a03B8E8
	mov	r1, r7
	mov	r0, r4
	bl _a03AF64
	cmp	r0, #0
	blt _a03B8E8
	ldr	r0, [r4, #32]
	cmp	r0, #2
	cmpne	r0, #4
	beq _a03B728
	cmp	r0, #5
	cmpne	r0, #6
	bne _a03B8E8
	mov	r3, #0
	ldrb	r0, [r4, #8]
	mov	r2, #10
	str	sl, [sp, #4]
	mov	r1, #33	@ 0x21
	str	sl, [sp, #8]
	str	r0, [sp]
	ldr	r0, [r4, #4]
	bl _a03B954
	ldr	r0, [r4, #4]
	ldr	r1, [r4, #32]
	bl _a03AB64
	ldr	r0, [r4, #20]
	cmp	r0, #0
	beq _a03B8DC
	ldr	r0, [r4, #4]
	ldr	r1, [r4, #12]
	mov	r2, r7
	ldr	r3, [r4, #16]
	bl _a03B9B0
	cmp	r0, #0
	blt _a03B8DC
	ldrb	r0, [r4, #260]	@ 0x104
	cmp	r0, #0
	beq _a03B798
	ldrb	r1, [r7]
	cmp	r0, r1
	bne _a03B758
	str	sl, [sp, #20]
	str	sl, [sp, #24]
	str	sl, [sp, #28]
	str	sl, [sp, #32]
	str	sl, [sp, #36]	@ 0x24
	str	sl, [sp, #40]	@ 0x28
	str	sl, [sp, #44]	@ 0x2c
	ldr	r0, [r4, #32]
	cmp	r0, #2
	str	r0, [sp, #16]
	cmpne	r0, #4
	cmpne	r0, #5
	beq _a03B828
	cmp	r0, #6
	bne _a03B8CC
	ldr	r0, [r4, #196]	@ 0xc4
	cmp	r0, #0
	blt _a03B7FC
	ldrb	r0, [r4, #204]	@ 0xcc
	strb	r0, [sp, #20]
	mov	r0, r7
	ldr	r1, [r4, #196]	@ 0xc4
	ldr	r2, [r4, #200]	@ 0xc8
	bl _a03ADF8
	strb	r0, [sp, #21]
	ldr	r0, [r4, #212]	@ 0xd4
	cmp	r0, #0
	blt _a03B8CC
	ldr	r0, [r4, #216]	@ 0xd8
	str	r0, [sp, #24]
	ldr	r0, [r4, #212]	@ 0xd4
	ldr	r2, [r4, #216]	@ 0xd8
	add	r1, r0, r7
	add	r0, fp, #12
	bl _a05405C
	b _a03B8CC
	ldr	r0, [r4, #220]	@ 0xdc
	cmp	r0, #0
	blt _a03B850
	ldrb	r0, [r4, #228]	@ 0xe4
	strb	r0, [sp, #20]
	mov	r0, r7
	ldr	r1, [r4, #220]	@ 0xdc
	ldr	r2, [r4, #224]	@ 0xe0
	bl _a03ADF8
	strh	r0, [sp, #22]
	mov	r5, #0
	add	r6, r4, r5, lsl #4
	ldr	r0, [r6, #36]	@ 0x24
	cmp	r0, #0
	blt _a03B8C0
	ldrh	r0, [sp, #24]
	orr	r0, r0, r9, lsl r5
	strh	r0, [sp, #24]
	mov	r0, r7
	ldr	r1, [r6, #36]	@ 0x24
	ldr	r2, [r6, #40]	@ 0x28
	bl _a03ADF8
	ldr	r1, [r6, #48]	@ 0x30
	cmp	r1, #0
	bge _a03B8B8
	ldr	r1, [r6, #40]	@ 0x28
	sub	r2, r1, #1
	tst	r0, r9, lsl r2
	beq _a03B8B8
	lsl	r1, r9, r1
	sub	r1, r1, #1
	mvn	r1, r1
	orr	r0, r0, r1
	add	r1, r8, r5, lsl #1
	strh	r0, [r1]
	b _a03B8C0
	add	r1, r8, r5, lsl #1
	strh	r0, [r1]
	add	r5, r5, #1
	cmp	r5, #10
	blt _a03B854
	ldr	r0, [r4, #4]
	add	r1, sp, #16
	bl _a03AB68
	b _a03B758
	ldr	r0, [r4, #4]
	mvn	r1, #0
	bl _a03AB64
	str	sl, [r4, #24]!
	mvn	r0, #0
	str	r0, [r4, #8]
	bl _a04F96C
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_03B900 @ 0x03B900 (8 B) ---- */
	.section .t03B900,"ax",%progbits
	.global _f03B900
_f03B900:
	ldr	r0, [pc, #604]	@ 0x3bb64
	mov	r1, #0

/* ---- f_03B908 @ 0x03B908 (76 B) ---- */
	.section .t03B908,"ax",%progbits
	.global _f03B908
_f03B908:
	push	{r4, lr}
	str	r1, [r0]
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	str	r1, [r0, #12]
	str	r1, [r0, #16]
	str	r1, [r0, #20]
	str	r1, [r0, #24]
	str	r1, [r0, #28]
	str	r1, [r0, #32]
	str	r1, [r0, #36]	@ 0x24
	str	r1, [r0, #40]	@ 0x28
	str	r1, [r0, #44]	@ 0x2c
	ldr	r0, [pc, #548]	@ 0x3bb68
	bl _a0377C0
	cmp	r0, #0
	mvnlt	r0, #0
	movge	r0, #0
	pop	{r4, pc}

/* ---- f_03B954 @ 0x03B954 (92 B) ---- */
	.section .t03B954,"ax",%progbits
	.global _f03B954
_f03B954:
	push	{r4, r5, r6, lr}
	add	r0, r0, r0, lsl #1
	sub	sp, sp, #16
	ldr	r6, [pc, #508]	@ 0x3bb64
	ldrd	r4, [sp, #32]
	ldr	r0, [r6, r0, lsl #3]
	ldr	ip, [sp, #40]	@ 0x28
	cmp	r0, #0
	mvneq	r0, #0
	beq _a03B9A8
	strb	r1, [sp, #8]
	strb	r2, [sp, #9]
	add	r2, sp, #8
	strh	r4, [sp, #12]
	strh	r3, [sp, #10]
	mov	r3, r5
	strh	ip, [sp, #14]
	str	ip, [sp]
	ldr	r1, [r0, #2264]	@ 0x8d8
	ldr	r0, [r0, #8]
	bl _a038148
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}

/* ---- f_03B9B0 @ 0x03B9B0 (44 B) ---- */
	.section .t03B9B0,"ax",%progbits
	.global _f03B9B0
_f03B9B0:
	ldr	ip, [pc, #428]	@ 0x3bb64
	add	r0, r0, r0, lsl #1
	ldr	r0, [ip, r0, lsl #3]
	cmp	r0, #0
	mvneq	r0, #0
	beq _a03B9D8
	add	r1, r0, r1, lsl #2
	ldr	r0, [r0, #8]
	ldr	r1, [r1, #2264]	@ 0x8d8
	b _a03886C
	bx	lr

/* ---- f_03B9DC @ 0x03B9DC (44 B) ---- */
	.section .t03B9DC,"ax",%progbits
	.global _f03B9DC
_f03B9DC:
	ldr	r2, [pc, #384]	@ 0x3bb64
	add	r0, r0, r0, lsl #1
	ldr	r0, [r2, r0, lsl #3]
	cmp	r0, #0
	mvneq	r0, #0
	beq _a03BA04
	add	r1, r0, r1, lsl #2
	ldr	r0, [r0, #8]
	ldr	r1, [r1, #2264]	@ 0x8d8
	b _a039E4C
	bx	lr

/* ---- f_03BA08 @ 0x03BA08 (156 B) ---- */
	.section .t03BA08,"ax",%progbits
	.global _f03BA08
_f03BA08:
	mvn	r2, #0
	str	r2, [r0, #4]
	mov	r2, #0
	str	r2, [r0, #8]
	ldr	r2, [r1, #2128]	@ 0x850
	str	r2, [r0]
	mov	r2, #1
	ldr	r3, [r1, #28]
	cmp	r3, #1
	ble _a03BA9C
	add	r3, r2, r2, lsl #1
	add	r3, r1, r3, lsl #2
	ldrb	ip, [r3, #2145]	@ 0x861
	cmp	ip, #3
	bne _a03BA68
	ldrb	ip, [r3, #2144]	@ 0x860
	tst	ip, #128	@ 0x80
	beq _a03BA68
	ldr	ip, [r0, #4]
	cmp	ip, #0
	bge _a03BA68
	str	r2, [r0, #4]
	ldr	r3, [r3, #2148]	@ 0x864
	str	r3, [r0, #8]
	add	r2, r2, #1
	ldr	r3, [r1, #28]
	cmp	r2, r3
	blt _a03BA30
	ldr	r1, [r0, #4]
	cmp	r1, #0
	blt _a03BA9C
	ldr	r0, [r0, #8]
	cmp	r0, #0
	ble _a03BA9C
	cmp	r0, #256	@ 0x100
	movle	r0, #0
	ble _a03BAA0
	mvn	r0, #0
	bx	lr

/* ---- f_03BAA4 @ 0x03BAA4 (200 B) ---- */
	.section .t03BAA4,"ax",%progbits
	.global _f03BAA4
_f03BAA4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	ldr	r1, [pc, #176]	@ 0x3bb64
	movs	r8, r2
	mov	r7, r0
	movne	r5, #0
	moveq	r0, #0
	beq _a03BB18
	add	r0, r5, r5, lsl #1
	add	r4, r1, r0, lsl #3
	ldr	r0, [r4]
	cmp	r0, #0
	beq _a03BAE8
	add	r5, r5, #1
	cmp	r5, #2
	blt _a03BAC4
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r1, r2
	add	r0, r4, #12
	bl _a03BA08
	cmp	r0, #0
	blt _a03BAE4
	str	r6, [r4, #8]
	str	r7, [r4, #4]
	add	r1, r4, #12
	mov	r0, r5
	str	r8, [r4]
	pop	{r4, r5, r6, r7, r8, lr}
	b _a03ABF8
	add	r2, r0, r0, lsl #1
	add	r4, r1, r2, lsl #3
	ldr	r2, [r4, #4]
	cmp	r2, r7
	bne _a03BB54
	ldr	r2, [r4, #8]
	cmp	r2, r6
	bne _a03BB54
	ldr	r2, [r4]
	cmp	r2, #0
	beq _a03BB54
	bl _a03AC88
	mov	r0, #0
	str	r0, [r4]
	pop	{r4, r5, r6, r7, r8, pc}
	add	r0, r0, #1
	cmp	r0, #2
	blt _a03BB18
	pop	{r4, r5, r6, r7, r8, pc}
	addscs	r3, r7, r0, ror #21
	subcs	r4, r2, r4, lsl sp

/* ---- f_03BB6C @ 0x03BB6C (56 B) ---- */
	.section .t03BB6C,"ax",%progbits
	.global _f03BB6C
_f03BB6C:
	push	{r4, lr}
	cmp	r0, #1
	ldr	r2, [r1, #4]
	beq _a03BB8C
	ldr	r0, [r2, #4]
	blx	r0
	mov	r0, #0
	pop	{r4, pc}
	ldr	r0, [r1]
	ldr	r1, [r2]
	add	r0, r0, #512	@ 0x200
	ldrsh	r0, [r0, #196]	@ 0xc4
	pop	{r4, lr}
	bx	r1

/* ---- f_03BBA4 @ 0x03BBA4 (112 B) ---- */
	.section .t03BBA4,"ax",%progbits
	.global _f03BBA4
_f03BBA4:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r0, #0
	ldr	r1, [r5]
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #172]	@ 0xac
	ldr	r1, [r5, #4]
	ldr	r1, [r1, #44]	@ 0x2c
	blx	r1
	mov	r4, #0
	ldr	r0, [r5, #4]
	mov	r2, #0
	ldr	r3, [r5]
	mov	r1, r2
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, r2
	blx	ip
	cmp	r0, #0
	beq _a03BC00
	add	r4, r4, #1
	cmp	r4, #3
	blt _a03BBCC
	b _a03BC0C
	cmp	r4, #3
	movlt	r0, #0
	blt _a03BC10
	mvn	r0, #8
	pop	{r4, r5, r6, pc}

/* ---- f_03BC14 @ 0x03BC14 (488 B) ---- */
	.section .t03BC14,"ax",%progbits
	.global _f03BC14
_f03BC14:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r7, [pc, #2016]	@ 0x3c404
	mov	r5, #0
	ldr	r0, [r4, #4]
	mov	r2, #0
	ldr	r3, [r4]
	mov	r1, r2
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #55	@ 0x37
	blx	ip
	cmp	r0, #0
	beq _a03BCDC
	mov	r5, #0
	ldr	r0, [r4, #4]
	mov	r2, r7
	ldr	r3, [r4]
	mov	r1, #0
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #1
	blx	ip
	cmp	r0, #0
	beq _a03BC78
	mvn	r0, #8
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r3, [r0, #76]	@ 0x4c
	mov	r0, #3
	blx	r3
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, #-2147483648	@ 0x80000000
	beq _a03BCC4
	ldr	r1, [r4]
	mvn	r0, #0
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #196]	@ 0xc4
	mov	r0, #1
	ldr	r1, [r4]
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #198]	@ 0xc6
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #1
	add	r5, r5, #1
	bl _a03EF80
	cmp	r5, #1000	@ 0x3e8
	bcc _a03BC4C
	b _a03BDF4
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4, #4]
	mov	r2, #0
	ldr	r3, [r4]
	mov	r1, #1
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #41	@ 0x29
	blx	ip
	cmp	r0, #0
	bne _a03BD6C
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #3
	blx	r2
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	ands	r6, r0, r7
	beq _a03BD6C
	cmp	r5, #3
	movlt	r5, #0
	bge _a03BDF4
	ldr	r0, [r4, #4]
	mov	r2, #0
	ldr	r3, [r4]
	mov	r1, r2
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #55	@ 0x37
	blx	ip
	cmp	r0, #0
	bne _a03BDE0
	b _a03BD7C
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03BC24
	b _a03BDF4
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4, #4]
	mov	r2, r6
	ldr	r3, [r4]
	mov	r1, #1
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #41	@ 0x29
	blx	ip
	cmp	r0, #0
	bne _a03BDE0
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #3
	blx	r2
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, #-2147483648	@ 0x80000000
	beq _a03BDE0
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #1
	add	r5, r5, #1
	bl _a03EF80
	cmp	r5, #1000	@ 0x3e8
	bcc _a03BD44
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03BDFC @ 0x03BDFC (560 B) ---- */
	.section .t03BDFC,"ax",%progbits
	.global _f03BDFC
_f03BDFC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r3, [r0]
	movw	r2, #426	@ 0x1aa
	ldr	r0, [r0, #4]
	mov	r1, #0
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #8
	blx	ip
	cmp	r0, #0
	bne _a03BE50
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #7
	blx	r2
	ldr	r3, [r4]
	movw	r1, #426	@ 0x1aa
	ldr	r0, [r3, #688]	@ 0x2b0
	cmp	r0, r1
	beq _a03BE58
	mvn	r0, #8
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #4]
	mov	r2, #0
	mov	r1, r2
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #5
	blx	ip
	cmp	r0, #0
	mvneq	r0, #4
	beq _a03BE54
	ldr	r7, [pc, #1408]	@ 0x3c404
	mov	r5, #0
	ldr	r0, [r4, #4]
	mov	r2, #0
	ldr	r3, [r4]
	mov	r1, r2
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #55	@ 0x37
	blx	ip
	cmp	r0, #0
	bne _a03BF4C
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4, #4]
	mov	r2, #0
	ldr	r3, [r4]
	mov	r1, #1
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #41	@ 0x29
	blx	ip
	cmp	r0, #0
	bne _a03BF4C
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #3
	blx	r2
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	ands	r6, r0, r7
	beq _a03BF4C
	cmp	r5, #3
	movlt	r5, #0
	bge _a03C024
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03BE54
	ldr	r0, [r4, #4]
	ldr	r3, [r4]
	mov	r2, #0
	mov	r1, r2
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #55	@ 0x37
	blx	ip
	cmp	r0, #0
	bne _a03C010
	b _a03BF5C
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03BE84
	b _a03C024
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4, #4]
	orr	r2, r6, #1090519040	@ 0x41000000
	ldr	r3, [r4]
	mov	r1, #1
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #41	@ 0x29
	blx	ip
	cmp	r0, #0
	bne _a03C010
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #3
	blx	r2
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, #-2147483648	@ 0x80000000
	beq _a03C010
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, #1073741824	@ 0x40000000
	moveq	r0, #1
	beq _a03BE54
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #28]
	mov	r0, #0
	blx	r1
	mov	r1, r0
	ldr	r0, [r4]
	ldr	r2, [r0, #688]	@ 0x2b0
	tst	r2, #16777216	@ 0x1000000
	beq _a03C008
	cmp	r1, #0
	bne _a03C008
	add	r0, r0, #512	@ 0x200
	ldrh	r1, [r0, #192]	@ 0xc0
	orr	r1, r1, #4
	strh	r1, [r0, #192]	@ 0xc0
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #1
	add	r5, r5, #1
	bl _a03EF80
	cmp	r5, #1000	@ 0x3e8
	bcc _a03BF10
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03C02C @ 0x03C02C (256 B) ---- */
	.section .t03C02C,"ax",%progbits
	.global _f03C02C
_f03C02C:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, #0
	mov	r2, #0
	ldr	r0, [r4, #4]
	mov	r1, r2
	ldr	r3, [r4]
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #11
	blx	ip
	cmp	r0, #0
	beq _a03C06C
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C038
	b _a03C124
	cmp	r5, #3
	bge _a03C124
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4]
	ldr	r1, [pc, #884]	@ 0x3c408
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, r1
	mvnne	r0, #22
	bne _a03C128
	mov	r1, r4
	mov	r0, #0
	bl _a03BB6C
	cmp	r0, #0
	bne _a03C128
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #16]
	blx	r0
	cmp	r0, #2
	bne _a03C124
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #56]	@ 0x38
	blx	r0
	mov	r0, #10
	bl _a03EF80
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #20]
	blx	r0
	cmp	r0, #0
	bne _a03C128
	mov	r1, r4
	mov	r0, #1
	bl _a03BB6C
	cmp	r0, #0
	bne _a03C128
	mov	r0, #1
	bl _a03EF80
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #16]
	blx	r0
	cmp	r0, #3
	moveq	r0, #0
	beq _a03C128
	mvn	r0, #8
	pop	{r4, r5, r6, pc}

/* ---- f_03C12C @ 0x03C12C (152 B) ---- */
	.section .t03C12C,"ax",%progbits
	.global _f03C12C
_f03C12C:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, #0
	mov	r2, #0
	ldr	r0, [r4, #4]
	mov	r1, r2
	ldr	r3, [r4]
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #2
	blx	ip
	cmp	r0, #0
	beq _a03C16C
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C138
	b _a03C174
	cmp	r5, #3
	blt _a03C17C
	mvn	r0, #8
	pop	{r4, r5, r6, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #2
	blx	r2
	mov	r1, #0
	movw	r2, #529	@ 0x211
	ldr	r0, [r4]
	add	r3, r1, #688	@ 0x2b0
	add	ip, r1, r2
	ldrb	r3, [r0, r3]
	strb	r3, [r0, ip]
	add	r0, r1, #1
	and	r1, r0, #255	@ 0xff
	cmp	r1, #16
	bcc _a03C198
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_03C1C4 @ 0x03C1C4 (316 B) ---- */
	.section .t03C1C4,"ax",%progbits
	.global _f03C1C4
_f03C1C4:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, #0
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #198]	@ 0xc6
	cmp	r0, #1
	beq _a03C260
	ldr	r0, [r4, #4]
	ldr	r3, [r4]
	mov	r2, #0
	mov	r1, r2
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #3
	blx	ip
	cmp	r0, #0
	beq _a03C218
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C1E4
	b _a03C29C
	cmp	r5, #3
	bge _a03C29C
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #6
	blx	r2
	ldr	r0, [r4]
	ldr	r1, [r0, #688]	@ 0x2b0
	add	r0, r0, #512	@ 0x200
	lsr	r1, r1, #16
	strh	r1, [r0, #170]	@ 0xaa
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, #57344	@ 0xe000
	mvnne	r0, #7
	bne _a03C2A0
	b _a03C2F8
	ldr	r0, [r4, #4]
	mov	r2, #65536	@ 0x10000
	ldr	r3, [r4]
	mov	r1, #0
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #3
	blx	ip
	cmp	r0, #0
	beq _a03C294
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C260
	b _a03C29C
	cmp	r5, #3
	blt _a03C2A4
	mvn	r0, #8
	pop	{r4, r5, r6, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r1, [r4]
	mov	r0, #1
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #170]	@ 0xaa
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, #14155776	@ 0xd80000
	beq _a03C2F8
	and	r1, r0, #14155776	@ 0xd80000
	cmp	r1, #4194304	@ 0x400000
	bne _a03C2F0
	and	r0, r0, #7680	@ 0x1e00
	cmp	r0, #1024	@ 0x400
	beq _a03C2F8
	mvn	r0, #22
	pop	{r4, r5, r6, pc}
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_03C300 @ 0x03C300 (156 B) ---- */
	.section .t03C300,"ax",%progbits
	.global _f03C300
_f03C300:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, #0
	movw	r0, #682	@ 0x2aa
	ldr	r3, [r4]
	mov	r1, #0
	ldrh	r0, [r0, r3]
	lsl	r2, r0, #16
	ldr	r0, [r4, #4]
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #9
	blx	ip
	cmp	r0, #0
	beq _a03C348
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C30C
	b _a03C350
	cmp	r5, #3
	blt _a03C358
	mvn	r0, #8
	pop	{r4, r5, r6, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #2
	blx	r2
	mov	r1, #0
	movw	r2, #513	@ 0x201
	ldr	r0, [r4]
	add	r3, r1, #688	@ 0x2b0
	add	ip, r1, r2
	add	r1, r1, #1
	cmp	r1, #16
	ldrb	r3, [r0, r3]
	strb	r3, [r0, ip]
	blt _a03C374
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_03C39C @ 0x03C39C (112 B) ---- */
	.section .t03C39C,"ax",%progbits
	.global _f03C39C
_f03C39C:
	ldrb	r2, [r0]
	lsrs	r1, r2, #6
	cmpne	r1, #1
	bne _a03C3FC
	ubfx	r1, r2, #2, #4
	cmp	r1, #0
	cmpne	r1, #1
	cmpne	r1, #2
	bne _a03C3FC
	ldrb	r1, [r0, #1]
	tst	r1, #128	@ 0x80
	bne _a03C3FC
	ldrb	r1, [r0, #3]
	tst	r1, #128	@ 0x80
	bne _a03C3FC
	ldrb	r1, [r0, #5]
	and	r1, r1, #15
	cmp	r1, #11
	bhi _a03C3FC
	ldrb	r0, [r0, #14]
	and	r0, r0, #3
	cmp	r0, #1
	movls	r0, #0
	bls _a03C400
	mvn	r0, #4
	bx	lr
	rscseq	r8, pc, r0
	sbceq	r0, r8, #8

/* ---- f_03C40C @ 0x03C40C (112 B) ---- */
	.section .t03C40C,"ax",%progbits
	.global _f03C40C
_f03C40C:
	ldrb	r1, [r0]
	lsr	r2, r1, #6
	cmp	r2, #3
	bhi _a03C474
	ubfx	r1, r1, #2, #4
	cmp	r1, #4
	bhi _a03C474
	ldrb	r1, [r0, #1]
	tst	r1, #128	@ 0x80
	bne _a03C474
	ldrb	r1, [r0, #3]
	tst	r1, #128	@ 0x80
	bne _a03C474
	ldrb	r1, [r0, #5]
	and	r1, r1, #15
	cmp	r1, #11
	bhi _a03C474
	ldrb	r1, [r0, #12]
	ubfx	r1, r1, #2, #3
	cmp	r1, #7
	bhi _a03C474
	ldrb	r0, [r0, #14]
	and	r0, r0, #3
	cmp	r0, #1
	movls	r0, #0
	bls _a03C478
	mvn	r0, #4
	bx	lr

/* ---- f_03C47C @ 0x03C47C (352 B) ---- */
	.section .t03C47C,"ax",%progbits
	.global _f03C47C
_f03C47C:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, #0
	movw	r0, #682	@ 0x2aa
	ldr	r3, [r4]
	mov	r1, #0
	ldrh	r0, [r0, r3]
	lsl	r2, r0, #16
	ldr	r0, [r4, #4]
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #10
	blx	ip
	cmp	r0, #0
	beq _a03C4C4
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C488
	b _a03C4CC
	cmp	r5, #3
	blt _a03C4D4
	mvn	r0, #8
	pop	{r4, r5, r6, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #2
	blx	r2
	mov	r1, #0
	movw	r2, #529	@ 0x211
	ldr	r0, [r4]
	add	r3, r1, #688	@ 0x2b0
	add	ip, r1, r2
	add	r1, r1, #1
	cmp	r1, #16
	ldrb	r3, [r0, r3]
	strb	r3, [r0, ip]
	blt _a03C4F0
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	ldrb	r1, [r0]
	cmp	r1, #0
	bne _a03C53C
	ldrb	r1, [r0, #1]
	cmp	r1, #0
	bne _a03C53C
	ldrb	r1, [r0, #2]
	cmp	r1, #0
	beq _a03C5D4
	ldrb	r1, [r0, #3]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #4]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #5]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #6]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #7]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #8]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #9]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #10]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #11]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #12]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r1, [r0, #13]
	cmp	r1, #0
	bne _a03C5CC
	ldrb	r0, [r0, #14]
	cmp	r0, #0
	beq _a03C5D4
	mov	r0, #0
	bx	lr
	mvn	r0, #4
	bx	lr

/* ---- f_03C5DC @ 0x03C5DC (156 B) ---- */
	.section .t03C5DC,"ax",%progbits
	.global _f03C5DC
_f03C5DC:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	mov	r4, #0
	ldr	r3, [r5]
	movw	r0, #682	@ 0x2aa
	mov	r1, #0
	ldrh	r0, [r0, r3]
	lsl	r2, r0, #16
	ldr	r0, [r5, #4]
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #13
	blx	ip
	cmp	r0, #0
	beq _a03C628
	add	r4, r4, #1
	cmp	r4, #3
	blt _a03C5EC
	b _a03C630
	cmp	r4, #3
	blt _a03C638
	mvn	r0, #8
	pop	{r4, r5, r6, pc}
	ldr	r0, [r5, #4]
	ldr	r1, [r5]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r5]
	ldr	r2, [pc, #2604]	@ 0x3d084
	ldr	r1, [r0, #688]	@ 0x2b0
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #198]	@ 0xc6
	ldr	r0, [r2, r0, lsl #2]
	tst	r1, r0
	mvnne	r0, #22
	moveq	r0, #0
	streq	r1, [r6]
	pop	{r4, r5, r6, pc}

/* ---- f_03C678 @ 0x03C678 (200 B) ---- */
	.section .t03C678,"ax",%progbits
	.global _f03C678
_f03C678:
	push	{r4, r5, r6, lr}
	cmp	r0, #0
	mov	r4, r1
	mov	r5, #0
	lslne	r6, r0, #16
	beq _a03C6C4
	ldr	r0, [r4, #4]
	mov	r2, r6
	ldr	r3, [r4]
	mov	r1, #0
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #7
	blx	ip
	cmp	r0, #0
	beq _a03C6F8
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C690
	b _a03C700
	ldr	r0, [r4, #4]
	mov	r2, #0
	ldr	r3, [r4]
	mov	r1, r2
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #7
	blx	ip
	cmp	r0, #0
	beq _a03C704
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C6C4
	b _a03C700
	cmp	r5, #3
	blt _a03C708
	mvn	r0, #8
	pop	{r4, r5, r6, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4]
	ldr	r2, [pc, #2400]	@ 0x3d088
	ldr	r1, [r0, #688]	@ 0x2b0
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #198]	@ 0xc6
	ldr	r0, [r2, r0, lsl #2]
	ands	r0, r0, r1
	mvnne	r0, #22
	pop	{r4, r5, r6, pc}

/* ---- f_03C740 @ 0x03C740 (248 B) ---- */
	.section .t03C740,"ax",%progbits
	.global _f03C740
_f03C740:
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r1, r0
	mov	r0, sp
	bl _a03C5DC
	cmp	r0, #0
	bne _a03C814
	ldr	r0, [sp]
	and	r0, r0, #7680	@ 0x1e00
	cmp	r0, #2048	@ 0x800
	beq _a03C830
	cmp	r0, #2560	@ 0xa00
	bne _a03C798
	mov	r1, r5
	mov	r0, #0
	bl _a03C678
	cmp	r0, #0
	bne _a03C814
	ldr	r0, [sp]
	and	r0, r0, #7680	@ 0x1e00
	cmp	r0, #2560	@ 0xa00
	beq _a03C818
	ldr	r0, [sp]
	and	r0, r0, #7680	@ 0x1e00
	cmp	r0, #1536	@ 0x600
	beq _a03C818
	cmp	r0, #3072	@ 0xc00
	mvnne	r0, #8
	bne _a03C814
	ldrd	r0, [r5]
	ldr	r1, [r1, #84]	@ 0x54
	blx	r1
	cmp	r0, #0
	moveq	r4, #0
	bne _a03C814
	mov	r1, r5
	mov	r0, sp
	bl _a03C5DC
	cmp	r0, #0
	bne _a03C814
	ldr	r0, [sp]
	and	r0, r0, #7680	@ 0x1e00
	cmp	r0, #2048	@ 0x800
	beq _a03C830
	ldr	r0, [r5, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03C814
	add	r4, r4, #1
	cmp	r4, #131072	@ 0x20000
	bcc _a03C7CC
	mvn	r0, #0
	pop	{r3, r4, r5, pc}
	ldr	r0, [r5]
	mov	r1, r5
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #170]	@ 0xaa
	bl _a03C678
	pop	{r3, r4, r5, pc}
	mov	r0, #0
	pop	{r3, r4, r5, pc}

/* ---- f_03C838 @ 0x03C838 (336 B) ---- */
	.section .t03C838,"ax",%progbits
	.global _f03C838
_f03C838:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, [r0]
	movw	r1, #545	@ 0x221
	add	r7, r0, r1
	mov	r0, r4
	bl _a03C740
	cmp	r0, #0
	bne _a03C910
	ldr	r0, [r4, #4]
	ldr	r2, [r4]
	mov	r1, #1
	ldr	r3, [r0, #80]	@ 0x50
	mov	r0, #8
	blx	r3
	cmp	r0, #0
	bne _a03C910
	mov	r5, #0
	ldr	r6, [pc, #2052]	@ 0x3d08c
	movw	r0, #682	@ 0x2aa
	ldr	r3, [r4]
	mov	r1, #0
	ldrh	r0, [r0, r3]
	lsl	r2, r0, #16
	ldr	r0, [r4, #4]
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #55	@ 0x37
	blx	ip
	cmp	r0, #0
	bne _a03C8F4
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r3, [r4]
	ldr	r0, [r3, #688]	@ 0x2b0
	tst	r0, r6
	bne _a03C938
	ldr	r0, [r4, #4]
	mov	r2, #0
	mov	r1, #1
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #51	@ 0x33
	blx	ip
	cmp	r0, #0
	beq _a03C904
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C884
	b _a03C90C
	cmp	r5, #3
	blt _a03C914
	mvn	r0, #8
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, r6
	beq _a03C940
	mvn	r0, #22
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #68]	@ 0x44
	mov	r0, #4
	blx	r1
	cmp	r0, #0
	bne _a03C910
	ldr	r0, [r4, #4]
	mov	r1, #8
	ldr	r2, [r0, #92]	@ 0x5c
	mov	r0, r7
	blx	r2
	cmp	r0, #0
	bne _a03C910
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #68]	@ 0x44
	mov	r0, #2
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r1

/* ---- f_03C988 @ 0x03C988 (212 B) ---- */
	.section .t03C988,"ax",%progbits
	.global _f03C988
_f03C988:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r6, [pc, #1780]	@ 0x3d08c
	mov	r5, #0
	ldr	r3, [r4]
	movw	r0, #682	@ 0x2aa
	mov	r1, #0
	ldrh	r0, [r0, r3]
	lsl	r2, r0, #16
	ldr	r0, [r4, #4]
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #55	@ 0x37
	blx	ip
	cmp	r0, #0
	bne _a03CA14
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r3, [r4]
	ldr	r0, [r3, #688]	@ 0x2b0
	tst	r0, r6
	beq _a03C9F0
	mvn	r0, #22
	pop	{r4, r5, r6, pc}
	mov	r0, #684	@ 0x2ac
	mov	r1, #1
	ldrh	r2, [r0, r3]
	ldr	r0, [r4, #4]
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #6
	blx	ip
	cmp	r0, #0
	beq _a03CA28
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03C998
	mvn	r0, #8
	pop	{r4, r5, r6, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4]
	ldr	r1, [r4, #4]
	add	r0, r0, #512	@ 0x200
	ldr	r1, [r1, #44]	@ 0x2c
	ldrh	r0, [r0, #172]	@ 0xac
	blx	r1
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_03CA5C @ 0x03CA5C (336 B) ---- */
	.section .t03CA5C,"ax",%progbits
	.global _f03CA5C
_f03CA5C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, [r0]
	movw	r1, #553	@ 0x229
	add	r7, r0, r1
	mov	r0, r4
	bl _a03C740
	cmp	r0, #0
	bne _a03CB34
	ldr	r0, [r4, #4]
	ldr	r2, [r4]
	mov	r1, #1
	ldr	r3, [r0, #80]	@ 0x50
	mov	r0, #64	@ 0x40
	blx	r3
	cmp	r0, #0
	bne _a03CB34
	mov	r5, #0
	ldr	r6, [pc, #1504]	@ 0x3d08c
	movw	r0, #682	@ 0x2aa
	ldr	r3, [r4]
	mov	r1, #0
	ldrh	r0, [r0, r3]
	lsl	r2, r0, #16
	ldr	r0, [r4, #4]
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #55	@ 0x37
	blx	ip
	cmp	r0, #0
	bne _a03CB18
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r3, [r4]
	ldr	r0, [r3, #688]	@ 0x2b0
	tst	r0, r6
	bne _a03CB5C
	ldr	r0, [r4, #4]
	mov	r2, #0
	mov	r1, #1
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #13
	blx	ip
	cmp	r0, #0
	beq _a03CB28
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03CAA8
	b _a03CB30
	cmp	r5, #3
	blt _a03CB38
	mvn	r0, #8
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4]
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, r6
	beq _a03CB64
	mvn	r0, #22
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #68]	@ 0x44
	mov	r0, #4
	blx	r1
	cmp	r0, #0
	bne _a03CB34
	ldr	r0, [r4, #4]
	mov	r1, #64	@ 0x40
	ldr	r2, [r0, #92]	@ 0x5c
	mov	r0, r7
	blx	r2
	cmp	r0, #0
	bne _a03CB34
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #68]	@ 0x44
	mov	r0, #2
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r1

/* ---- f_03CBAC @ 0x03CBAC (260 B) ---- */
	.section .t03CBAC,"ax",%progbits
	.global _f03CBAC
_f03CBAC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r0, [r1]
	mov	r4, r1
	movw	r1, #617	@ 0x269
	add	r6, r0, r1
	mov	r0, r4
	bl _a03C740
	cmp	r0, #0
	bne _a03CC38
	ldr	r0, [r4, #4]
	ldr	r2, [r4]
	mov	r1, #1
	ldr	r3, [r0, #80]	@ 0x50
	mov	r0, #64	@ 0x40
	blx	r3
	cmp	r0, #0
	moveq	r5, #0
	bne _a03CC38
	ldr	r0, [r4, #4]
	mov	r2, r7
	ldr	r3, [r4]
	mov	r1, #0
	ldr	ip, [r0, #72]	@ 0x48
	mov	r0, #6
	blx	ip
	cmp	r0, #0
	beq _a03CC2C
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03CBF8
	b _a03CC34
	cmp	r5, #3
	blt _a03CC3C
	mvn	r0, #8
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #4]
	ldr	r1, [r4]
	ldr	r2, [r0, #76]	@ 0x4c
	mov	r0, #1
	blx	r2
	ldr	r0, [r4]
	ldr	r1, [pc, #1076]	@ 0x3d090
	ldr	r0, [r0, #688]	@ 0x2b0
	tst	r0, r1
	mvnne	r0, #22
	bne _a03CC38
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #68]	@ 0x44
	mov	r0, #4
	blx	r1
	cmp	r0, #0
	bne _a03CC38
	ldr	r0, [r4, #4]
	mov	r1, #64	@ 0x40
	ldr	r2, [r0, #92]	@ 0x5c
	mov	r0, r6
	blx	r2
	cmp	r0, #0
	bne _a03CC38
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #68]	@ 0x44
	mov	r0, #2
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r1

/* ---- f_03CCB0 @ 0x03CCB0 (264 B) ---- */
	.section .t03CCB0,"ax",%progbits
	.global _f03CCB0
_f03CCB0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r1, r0
	mvn	r0, #-16777216	@ 0xff000000
	bl _a03CBAC
	cmp	r0, #0
	bne _a03CD1C
	ldr	r0, [r4]
	ldrb	r0, [r0, #630]	@ 0x276
	ands	r0, r0, #2
	beq _a03CD1C
	mov	r6, #15
	ldr	r7, [pc, #940]	@ 0x3d094
	mov	r5, #0
	orr	r8, r7, r6, lsl #31
	mov	r1, r4
	mov	r0, r7
	bl _a03CBAC
	cmp	r0, #0
	bne _a03CD1C
	ldr	r0, [r4]
	ldrb	r1, [r0, #617]	@ 0x269
	ldrb	r2, [r0, #618]	@ 0x26a
	orr	r1, r2, r1, lsl #8
	cmp	r1, #800	@ 0x320
	bls _a03CD20
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	ldrb	r1, [r0, #634]	@ 0x27a
	cmp	r1, #1
	bne _a03CD38
	ldrb	r1, [r0, #646]	@ 0x286
	tst	r1, #2
	bne _a03CD80
	ldrb	r0, [r0, #633]	@ 0x279
	bics	r0, r6, r0
	beq _a03CD1C
	mov	r1, r4
	mov	r0, r8
	bl _a03CBAC
	cmp	r0, #0
	bne _a03CD1C
	ldr	r0, [r4]
	ldrb	r0, [r0, #633]	@ 0x279
	and	r0, r0, #15
	cmp	r0, #1
	ldr	r0, [r4, #4]
	beq _a03CD94
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03CD1C
	add	r5, r5, #1
	cmp	r5, #131072	@ 0x20000
	bcc _a03CCEC
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r1, [r0, #48]	@ 0x30
	mov	r0, #1
	blx	r1
	ldr	r1, [r4]
	mov	r0, #2
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #196]	@ 0xc4
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03CDB8 @ 0x03CDB8 (748 B) ---- */
	.section .t03CDB8,"ax",%progbits
	.global _f03CDB8
_f03CDB8:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r5, r0
	ldr	r0, [r0, #4]
	ldr	r1, [r0, #60]	@ 0x3c
	mov	r0, #0
	blx	r1
	mov	r1, r5
	mvn	r0, #-16777216	@ 0xff000000
	bl _a03CBAC
	cmp	r0, #0
	bne _a03CFB8
	ldr	r0, [r5]
	ldr	r9, [pc, #676]	@ 0x3d094
	mov	sl, #8
	ldrb	r0, [r0, #630]	@ 0x276
	tst	r0, #8
	beq _a03CE08
	mov	r6, #8
	ldr	r4, [pc, #656]	@ 0x3d098
	b _a03CE40
	tst	r0, #16
	beq _a03CE1C
	mov	r6, #16
	ldr	r4, [pc, #640]	@ 0x3d09c
	b _a03CE40
	tst	r0, #4
	beq _a03CE30
	mov	r6, #4
	ldr	r4, [pc, #624]	@ 0x3d0a0
	b _a03CE40
	ands	r0, r0, #2
	beq _a03CFB8
	mov	r4, r9
	mov	r6, #2
	mov	r7, #0
	mov	fp, #2
	ldr	r0, [r5, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03CFB8
	mov	r1, r5
	mov	r0, r4
	bl _a03CBAC
	cmp	r0, #0
	bne _a03CFB8
	ldr	r0, [r5, #4]
	and	r8, r4, #15
	ldr	r1, [r0, #28]
	mov	r0, r8
	blx	r1
	mov	r2, r0
	ldr	r0, [r5]
	ldrb	r1, [r0, #617]	@ 0x269
	ldrb	r3, [r0, #618]	@ 0x26a
	orr	r1, r3, r1, lsl #8
	cmp	r1, #800	@ 0x320
	cmpls	r2, #0
	beq _a03CEF4
	cmp	r8, #1
	beq _a03D07C
	cmp	r8, #3
	beq _a03CEC0
	cmp	r8, #4
	beq _a03CEDC
	b _a03CEE8
	ldrb	r0, [r0, #630]	@ 0x276
	tst	r0, #16
	beq _a03CEE8
	lsl	r0, r6, #25
	add	r4, r4, #1
	lsr	r6, r0, #24
	b _a03CFA8
	lsr	r6, r6, #2
	sub	r4, r4, #2
	b _a03CFA8
	lsr	r6, r6, #1
	sub	r4, r4, #1
	b _a03CFA8
	ldrb	r1, [r0, #634]	@ 0x27a
	cmp	r1, #1
	bne _a03CF0C
	ldrb	r2, [r0, #646]	@ 0x286
	tst	r2, r6
	bne _a03CFA8
	cmp	r4, r9
	beq _a03CF28
	cmp	r1, #1
	bne _a03CF28
	ldrb	r1, [r0, #640]	@ 0x280
	tst	r1, sl
	bne _a03CFA8
	mov	r1, #15
	ldrb	r2, [r0, #633]	@ 0x279
	bics	r2, r1, r2
	beq _a03D07C
	ldrb	r0, [r0, #632]	@ 0x278
	bics	r0, r1, r0, lsr #4
	beq _a03CFB8
	orr	r0, r4, #-2147483648	@ 0x80000000
	mov	r1, r5
	bl _a03CBAC
	cmp	r0, #0
	bne _a03CFB8
	ldr	r0, [r5]
	ldrb	r1, [r0, #633]	@ 0x279
	and	r2, r1, #15
	cmp	r2, r8
	bne _a03CFA8
	cmp	r4, r9
	beq _a03CF84
	ldrb	r0, [r0, #632]	@ 0x278
	ubfx	r2, r4, #12, #4
	cmp	r2, r0, lsr #4
	bne _a03CFA8
	and	r0, r1, #15
	cmp	r0, #1
	beq _a03CFBC
	cmp	r0, #2
	beq _a03CFEC
	cmp	r0, #3
	beq _a03D01C
	cmp	r0, #4
	beq _a03D050
	add	r7, r7, #1
	cmp	r7, #131072	@ 0x20000
	bcc _a03CE48
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [r5, #4]
	ldr	r1, [r0, #60]	@ 0x3c
	mov	r0, #1
	blx	r1
	ldr	r1, [r5]
	mov	r0, #1
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #194]	@ 0xc2
	ldr	r0, [r5]
	add	r0, r0, #512	@ 0x200
	strh	fp, [r0, #196]	@ 0xc4
	b _a03D07C
	ldr	r0, [r5, #4]
	ldr	r1, [r0, #60]	@ 0x3c
	mov	r0, #2
	blx	r1
	ldr	r0, [r5]
	add	r0, r0, #512	@ 0x200
	strh	fp, [r0, #194]	@ 0xc2
	mov	r0, #3
	ldr	r1, [r5]
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #196]	@ 0xc4
	b _a03D07C
	ldr	r0, [r5, #4]
	ldr	r1, [r0, #60]	@ 0x3c
	mov	r0, #3
	blx	r1
	ldr	r1, [r5]
	mov	r0, #3
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #194]	@ 0xc2
	mov	r0, #4
	ldr	r1, [r5]
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #196]	@ 0xc4
	b _a03D07C
	ldr	r0, [r5, #4]
	ldr	r1, [r0, #60]	@ 0x3c
	mov	r0, #4
	blx	r1
	ldr	r1, [r5]
	mov	r0, #4
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #194]	@ 0xc2
	ldr	r0, [r5]
	add	r0, r0, #512	@ 0x200
	strh	fp, [r0, #196]	@ 0xc4
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	subcs	r4, r2, r4, asr #26
	subcs	r4, r2, ip, lsr sp
	svceq	0x00f98008
	rscshi	r0, r8, #8
	/* 3D094: ldrshteq	pc, [pc], #241	@ <UNPREDICTABLE> */
	.word 0x00FFFFF1
	/* 3D098: ldrshteq	r3, [pc], #243 */
	.word 0x00FF3FF3
	/* 3D09C: ldrshteq	r3, [pc], #244 */
	.word 0x00FF3FF4
	/* 3D0A0: ldrshteq	r3, [pc], #242 */
	.word 0x00FF3FF2

/* ---- f_03D0A4 @ 0x03D0A4 (296 B) ---- */
	.section .t03D0A4,"ax",%progbits
	.global _f03D0A4
_f03D0A4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	ldr	r1, [r0, #52]	@ 0x34
	mov	r0, #0
	blx	r1
	mov	r1, r4
	mvn	r0, #-16777216	@ 0xff000000
	bl _a03CBAC
	cmp	r0, #0
	bne _a03D14C
	ldr	r0, [r4]
	ldrb	r0, [r0, #626]	@ 0x272
	ands	r0, r0, #1
	beq _a03D14C
	ldr	r1, [r4, #4]
	ldr	r6, [pc, #2036]	@ 0x3d8e0
	mov	r7, #1
	mov	r0, #0
	ldr	r1, [r1, #24]
	blx	r1
	cmp	r0, #0
	bne _a03D148
	mov	r5, #0
	mov	r8, #15
	ldr	r0, [r4, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03D14C
	mov	r1, r4
	mov	r0, r6
	bl _a03CBAC
	cmp	r0, #0
	bne _a03D14C
	ldr	r0, [r4]
	ldrb	r1, [r0, #617]	@ 0x269
	ldrb	r2, [r0, #618]	@ 0x26a
	orr	r1, r2, r1, lsl #8
	cmp	r1, #800	@ 0x320
	bls _a03D150
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	ldrb	r1, [r0, #634]	@ 0x27a
	cmp	r1, #1
	bne _a03D168
	ldrb	r1, [r0, #642]	@ 0x282
	tst	r1, r7
	bne _a03D1B8
	ldrb	r0, [r0, #632]	@ 0x278
	bics	r0, r8, r0
	beq _a03D14C
	orr	r0, r6, #-2147483648	@ 0x80000000
	mov	r1, r4
	bl _a03CBAC
	cmp	r0, #0
	bne _a03D14C
	ldr	r1, [r4]
	ubfx	r0, r6, #8, #4
	ldrb	r1, [r1, #632]	@ 0x278
	and	r1, r1, #15
	cmp	r1, r0
	bne _a03D1B8
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #52]	@ 0x34
	mov	r0, #0
	blx	r1
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	add	r5, r5, #1
	cmp	r5, #131072	@ 0x20000
	bcc _a03D108
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03D1CC @ 0x03D1CC (104 B) ---- */
	.section .t03D1CC,"ax",%progbits
	.global _f03D1CC
_f03D1CC:
	push	{r4, lr}
	mov	r4, r0
	mov	r0, #1
	ldr	r1, [r4]
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #196]	@ 0xc4
	ldr	r1, [r4]
	ldrb	r0, [r1, #545]	@ 0x221
	ands	r0, r0, #15
	beq _a03D230
	ldrb	r0, [r1, #517]	@ 0x205
	ands	r0, r0, #64	@ 0x40
	beq _a03D230
	ldrb	r0, [r1, #704]	@ 0x2c0
	tst	r0, #4
	mov	r0, r4
	beq _a03D228
	bl _a03D0A4
	cmp	r0, #0
	bne _a03D230
	mov	r0, r4
	pop	{r4, lr}
	b _a03CDB8
	pop	{r4, lr}
	b _a03CCB0
	pop	{r4, pc}

/* ---- f_03D234 @ 0x03D234 (308 B) ---- */
	.section .t03D234,"ax",%progbits
	.global _f03D234
_f03D234:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03D34C
	ldr	r1, [r4]
	mov	r0, #0
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #192]	@ 0xc0
	ldr	r1, [r4]
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #194]	@ 0xc2
	ldr	r1, [r4]
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #196]	@ 0xc4
	ldr	r1, [r4]
	add	r1, r1, #512	@ 0x200
	strh	r0, [r1, #198]	@ 0xc6
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #48]	@ 0x30
	mov	r0, #0
	blx	r1
	mov	r1, r4
	mov	r0, #1
	bl _a03BB6C
	cmp	r0, #0
	bne _a03D34C
	mov	r0, #1
	bl _a03EF80
	mov	r0, r4
	bl _a03BBA4
	cmp	r0, #0
	bne _a03D34C
	mov	r0, r4
	bl _a03BDFC
	cmp	r0, #0
	beq _a03D320
	cmp	r0, #1
	beq _a03D350
	cmn	r0, #9
	bne _a03D34C
	ldr	r0, [r4]
	add	r0, r0, #512	@ 0x200
	ldrh	r1, [r0, #192]	@ 0xc0
	orr	r1, r1, #1
	strh	r1, [r0, #192]	@ 0xc0
	mov	r0, r4
	bl _a03BC14
	cmp	r0, #0
	bne _a03D34C
	mov	r0, r4
	bl _a03C12C
	cmp	r0, #0
	bne _a03D34C
	mov	r0, r4
	pop	{r4, lr}
	b _a03C1C4
	ldr	r0, [r4]
	add	r1, r0, #512	@ 0x200
	ldrh	r0, [r1, #192]	@ 0xc0
	orr	r0, r0, #2
	tst	r0, #4
	strh	r0, [r1, #192]	@ 0xc0
	beq _a03D304
	mov	r0, r4
	bl _a03C02C
	cmp	r0, #0
	beq _a03D304
	pop	{r4, pc}
	ldr	r0, [r4]
	add	r0, r0, #512	@ 0x200
	ldrh	r1, [r0, #192]	@ 0xc0
	orr	r1, r1, #1
	strh	r1, [r0, #192]	@ 0xc0
	b _a03D304

/* ---- f_03D368 @ 0x03D368 (108 B) ---- */
	.section .t03D368,"ax",%progbits
	.global _f03D368
_f03D368:
	push	{r4, lr}
	mov	r4, r0
	bl _a03C300
	cmp	r0, #0
	bne _a03D3D0
	ldr	r1, [r4]
	movw	r0, #710	@ 0x2c6
	ldrh	r2, [r0, r1]
	movw	r0, #513	@ 0x201
	add	r0, r0, r1
	cmp	r2, #1
	beq _a03D3A0
	bl _a03C39C
	b _a03D3A4
	bl _a03C40C
	cmp	r0, #0
	bne _a03D3D0
	mov	r0, r4
	bl _a03C47C
	cmp	r0, #0
	bne _a03D3D0
	ldr	r0, [r4]
	pop	{r4, lr}
	movw	r1, #529	@ 0x211
	add	r0, r0, r1
	b _a03C518
	pop	{r4, pc}

/* ---- f_03D3D4 @ 0x03D3D4 (84 B) ---- */
	.section .t03D3D4,"ax",%progbits
	.global _f03D3D4
_f03D3D4:
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r3
	mov	r5, r2
	mov	r1, r3
	bl _a03C678
	cmp	r0, #0
	bne _a03D424
	ldr	r0, [r4, #4]
	ldr	r2, [r4]
	mov	r1, r5
	ldr	r3, [r0, #80]	@ 0x50
	mov	r0, r6
	blx	r3
	cmp	r0, #0
	bne _a03D424
	mov	r1, r4
	pop	{r4, r5, r6, lr}
	mov	r0, #0
	b _a03C678
	pop	{r4, r5, r6, pc}

/* ---- f_03D428 @ 0x03D428 (76 B) ---- */
	.section .t03D428,"ax",%progbits
	.global _f03D428
_f03D428:
	push	{r4, lr}
	mov	r4, r0
	bl _a03C838
	cmp	r0, #0
	bne _a03D45C
	ldr	r0, [r4]
	ldrb	r1, [r0, #546]	@ 0x222
	tst	r1, #4
	beq _a03D460
	add	r0, r0, #512	@ 0x200
	mov	r1, #2
	strh	r1, [r0, #172]	@ 0xac
	mov	r0, #0
	pop	{r4, pc}
	add	r0, r0, #512	@ 0x200
	mov	r1, #0
	strh	r1, [r0, #172]	@ 0xac
	mov	r0, r1
	pop	{r4, pc}

/* ---- f_03D474 @ 0x03D474 (132 B) ---- */
	.section .t03D474,"ax",%progbits
	.global _f03D474
_f03D474:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	ldr	r1, [r3]
	mov	r4, r3
	mov	r6, r2
	ldrb	r1, [r1, #704]	@ 0x2c0
	tst	r1, #2
	movne	r5, r0
	lsleq	r5, r0, #9
	mov	r0, r3
	bl _a03C740
	cmp	r0, #0
	bne _a03D4F4
	ldr	r0, [r4]
	movw	r1, #706	@ 0x2c2
	ldrh	r3, [r1, r0]
	cmp	r3, #2
	cmpne	r3, #3
	bne _a03D4D4
	ldr	r1, [r4, #4]
	ldr	r1, [r1, #64]	@ 0x40
	blx	r1
	cmp	r0, #0
	bne _a03D4F4
	ldr	r0, [r4, #4]
	ldr	r3, [r4]
	mov	r2, r6
	mov	r1, r7
	ldr	ip, [r0, #88]	@ 0x58
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03D4F8 @ 0x03D4F8 (168 B) ---- */
	.section .t03D4F8,"ax",%progbits
	.global _f03D4F8
_f03D4F8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r3, #4]
	mov	r4, r3
	mov	r6, r2
	mov	r7, r1
	ldr	r0, [r0, #12]
	blx	r0
	cmp	r0, #0
	mvnne	r0, #6
	bne _a03D590
	ldr	r0, [r4]
	ldrb	r0, [r0, #704]	@ 0x2c0
	tst	r0, #2
	mov	r0, r4
	lsleq	r5, r5, #9
	bl _a03C740
	cmp	r0, #0
	bne _a03D590
	ldr	r0, [r4]
	movw	r1, #706	@ 0x2c2
	ldrh	r3, [r1, r0]
	cmp	r3, #2
	cmpne	r3, #3
	bne _a03D570
	ldr	r1, [r4, #4]
	ldr	r1, [r1, #64]	@ 0x40
	blx	r1
	cmp	r0, #0
	bne _a03D590
	ldr	r0, [r4, #4]
	ldr	r3, [r4]
	mov	r2, r6
	mov	r1, r7
	ldr	ip, [r0, #96]	@ 0x60
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r0, #4]
	ldr	r0, [r0, #8]
	bx	r0

/* ---- f_03D5A0 @ 0x03D5A0 (112 B) ---- */
	.section .t03D5A0,"ax",%progbits
	.global _f03D5A0
_f03D5A0:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r0
	ldr	r0, [r0, #20]
	mov	r5, r1
	ldr	r7, [sp, #32]
	mov	r8, r3
	mov	r9, r2
	cmp	r0, r5
	mvnls	r0, #1
	movhi	r4, #0
	bls _a03D60C
	ldr	r0, [r7, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03D60C
	ldr	r0, [r6, #48]	@ 0x30
	mov	r3, r7
	mov	r2, r8
	mov	r1, r9
	add	r0, r0, r5
	bl _a03D474
	cmp	r0, #0
	beq _a03D60C
	add	r4, r4, #1
	cmp	r4, #3
	blt _a03D5CC
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_03D610 @ 0x03D610 (112 B) ---- */
	.section .t03D610,"ax",%progbits
	.global _f03D610
_f03D610:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r0
	ldr	r0, [r0, #20]
	mov	r5, r1
	ldr	r7, [sp, #32]
	mov	r8, r3
	mov	r9, r2
	cmp	r0, r5
	mvnls	r0, #1
	movhi	r4, #0
	bls _a03D67C
	ldr	r0, [r7, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03D67C
	ldr	r0, [r6, #48]	@ 0x30
	mov	r3, r7
	mov	r2, r8
	mov	r1, r9
	add	r0, r0, r5
	bl _a03D4F8
	cmp	r0, #0
	beq _a03D67C
	add	r4, r4, #1
	cmp	r4, #1
	blt _a03D63C
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_03D680 @ 0x03D680 (208 B) ---- */
	.section .t03D680,"ax",%progbits
	.global _f03D680
_f03D680:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r4, r1
	mov	r3, r4
	mov	r2, #1
	add	r1, r0, #1
	mov	r0, #0
	bl _a03D474
	cmp	r0, #0
	bne _a03D700
	ldr	r0, [r4]
	add	r1, r0, #1
	mov	r0, r5
	bl _a04833C
	cmp	r0, #0
	bne _a03D6FC
	ldr	r0, [r4]
	mov	r3, r4
	mov	r2, #1
	add	r1, r0, #1
	ldr	r0, [r5, #48]	@ 0x30
	bl _a03D474
	cmp	r0, #0
	bne _a03D700
	ldr	r0, [r4]
	add	r1, r0, #1
	mov	r0, r5
	bl _a048210
	cmp	r0, #0
	bge _a03D704
	mvn	r0, #3
	pop	{r4, r5, r6, pc}
	ldrb	r0, [r5, #16]
	cmp	r0, #32
	bne _a03D748
	ldr	r0, [r5, #48]	@ 0x30
	ldrh	r1, [r5, #58]	@ 0x3a
	mov	r3, r4
	mov	r2, #1
	add	r0, r0, r1
	ldr	r1, [r4]
	add	r1, r1, #1
	bl _a03D474
	cmp	r0, #0
	bne _a03D700
	ldr	r0, [r4]
	add	r1, r0, #1
	mov	r0, r5
	bl _a048184
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_03D750 @ 0x03D750 (404 B) ---- */
	.section .t03D750,"ax",%progbits
	.global _f03D750
_f03D750:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r0, [r1, #4]
	mov	r5, r1
	ldr	r0, [r0, #36]	@ 0x24
	blx	r0
	cmp	r0, #0
	moveq	r6, #0
	bne _a03D8A4
	ldr	r0, [r5, #4]
	ldr	r1, [r0, #32]
	mov	r0, #2
	blx	r1
	movs	r4, r0
	bne _a03D894
	mov	r0, r5
	bl _a03D234
	movs	r4, r0
	bne _a03D894
	mov	r0, r5
	bl _a03D368
	movs	r4, r0
	bne _a03D894
	ldr	r0, [r5]
	mov	r3, r5
	mov	r2, #1
	mov	r1, #512	@ 0x200
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #170]	@ 0xaa
	bl _a03D3D4
	movs	r4, r0
	bne _a03D894
	ldr	r0, [r5]
	mov	r1, r5
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #170]	@ 0xaa
	bl _a03C678
	movs	r4, r0
	bne _a03D894
	ldr	r0, [r5]
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #198]	@ 0xc6
	cmp	r0, #1
	beq _a03D840
	mov	r0, r5
	bl _a03D428
	movs	r4, r0
	bne _a03D894
	mov	r0, r5
	bl _a03C988
	movs	r4, r0
	bne _a03D894
	mov	r0, r5
	bl _a03D1CC
	movs	r4, r0
	bne _a03D894
	mov	r0, r5
	bl _a03CA5C
	movs	r4, r0
	bne _a03D894
	mov	r1, r5
	mov	r0, #1
	bl _a03BB6C
	movs	r4, r0
	bne _a03D894
	ldr	r0, [r5]
	movw	r1, #706	@ 0x2c2
	ldrh	r1, [r1, r0]
	cmp	r1, #2
	cmpne	r1, #3
	bne _a03D880
	ldr	r1, [r5, #4]
	ldr	r1, [r1, #64]	@ 0x40
	blx	r1
	movs	r4, r0
	bne _a03D894
	mov	r1, r5
	mov	r0, r7
	bl _a03D680
	movs	r4, r0
	beq _a03D8A8
	add	r6, r6, #1
	cmp	r6, #3
	blt _a03D774
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	bl _a03EC38
	ldrb	r0, [r7, #104]	@ 0x68
	orr	r0, r0, #128	@ 0x80
	strb	r0, [r7, #104]	@ 0x68
	ldr	r0, [r5, #4]
	ldr	r0, [r0, #12]
	blx	r0
	cmp	r0, #0
	ldrb	r0, [r7, #104]	@ 0x68
	orrne	r0, r0, #32
	biceq	r0, r0, #32
	strb	r0, [r7, #104]	@ 0x68
	bl _a03EC3C
	b _a03D8A0
	/* 3D8E0: ldrshteq	pc, [pc], #15	@ <UNPREDICTABLE> */
	.word 0x00FFF0FF

/* ---- f_03D8E4 @ 0x03D8E4 (48 B) ---- */
	.section .t03D8E4,"ax",%progbits
	.global _f03D8E4
_f03D8E4:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r1, #4]
	ldr	r0, [r0, #40]	@ 0x28
	blx	r0
	bl _a03EC38
	ldrb	r0, [r4, #104]	@ 0x68
	and	r0, r0, #127	@ 0x7f
	strb	r0, [r4, #104]	@ 0x68
	bl _a03EC3C
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_03D914 @ 0x03D914 (76 B) ---- */
	.section .t03D914,"ax",%progbits
	.global _f03D914
_f03D914:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r1, #4]
	mov	r4, r1
	ldr	r0, [r0, #100]	@ 0x64
	blx	r0
	cmp	r0, #0
	bne _a03D94C
	ldr	r0, [r4]
	ldrb	r1, [r0]
	mov	r0, r5
	bl _a03EC40
	cmp	r0, #0
	beq _a03D954
	mvn	r0, #7
	pop	{r4, r5, r6, pc}
	mov	r0, #0
	str	r4, [r5, #36]	@ 0x24
	pop	{r4, r5, r6, pc}

/* ---- f_03D960 @ 0x03D960 (204 B) ---- */
	.section .t03D960,"ax",%progbits
	.global _f03D960
_f03D960:
	push	{r3, r4, r5, lr}
	mov	r4, r2
	mov	ip, r3
	mov	r2, r1
	ldr	r1, [sp, #20]
	cmp	r2, #10
	ldr	r3, [sp, #16]
	ldrcc	pc, [pc, r2, lsl #2]
	b _a03DA24
	andscs	sp, r3, r4, lsr #20
	andscs	sp, r3, ip, lsr #19
	andscs	sp, r3, ip, asr #19
	andscs	sp, r3, r4, lsr #20
	andscs	sp, r3, r4, lsr #20
	andscs	sp, r3, r0, lsl sl
	andscs	sp, r3, r4, lsr #20
	andscs	sp, r3, ip, ror #19
	andscs	sp, r3, r8, lsl #20
	andscs	sp, r3, r8, lsl sl
	ldrb	r2, [r0, #104]	@ 0x68
	tst	r2, #64	@ 0x40
	beq _a03DA00
	str	r1, [sp]
	mov	r2, ip
	mov	r1, r4
	bl _a03D5A0
	pop	{r3, r4, r5, pc}
	ldrb	r2, [r0, #104]	@ 0x68
	tst	r2, #64	@ 0x40
	beq _a03DA00
	str	r1, [sp]
	mov	r2, ip
	mov	r1, r4
	bl _a03D610
	pop	{r3, r4, r5, pc}
	ldrb	r2, [r0, #104]	@ 0x68
	tst	r2, #64	@ 0x40
	beq _a03DA00
	pop	{r3, r4, r5, lr}
	b _a03D750
	mvn	r0, #5
	pop	{r3, r4, r5, pc}
	pop	{r3, r4, r5, lr}
	b _a03D8E4
	pop	{r3, r4, r5, lr}
	b _a03D914
	pop	{r3, r4, r5, lr}
	mov	r0, r1
	b _a03D594
	mvn	r0, #2
	pop	{r3, r4, r5, pc}

/* ---- f_03DA2C @ 0x03DA2C (24 B) ---- */
	.section .t03DA2C,"ax",%progbits
	.global _f03DA2C
_f03DA2C:
	ldr	r1, [r0, #756]	@ 0x2f4
	cmp	r1, #0
	beq _a03DA40
	sub	r1, r1, #1
	str	r1, [r0, #756]	@ 0x2f4
	bx	lr

/* ---- f_03DA44 @ 0x03DA44 (12 B) ---- */
	.section .t03DA44,"ax",%progbits
	.global _f03DA44
_f03DA44:
	str	r0, [r1, #756]	@ 0x2f4
	str	r0, [r1, #760]	@ 0x2f8
	bx	lr

/* ---- f_03DA50 @ 0x03DA50 (196 B) ---- */
	.section .t03DA50,"ax",%progbits
	.global _f03DA50
_f03DA50:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	ldr	r0, [r0]
	mov	r8, #0
	mov	r3, r8
	mov	r2, #512	@ 0x200
	mov	r1, r8
	add	r4, r0, #712	@ 0x2c8
	add	r0, r0, #1
	bl _a04C38C
	ldrsb	r0, [r4, #20]
	cmp	r0, #12
	cmpne	r0, #16
	beq _a03DAF8
	cmp	r0, #32
	mvnne	r0, #1
	bne _a03DAF4
	ldrh	r1, [r4, #28]
	ldr	r0, [r4, #8]
	ldrh	r7, [r4, #16]
	add	r0, r0, r1
	ldr	r1, [r4, #24]
	add	r5, r0, r1, lsl #1
	cmp	r7, #0
	mov	r4, #0
	bls _a03DAF0
	ldr	r0, [r6]
	mov	r3, r6
	mov	r2, #1
	add	r1, r0, #1
	mov	r0, r5
	bl _a03D4F8
	movs	r8, r0
	bne _a03DAF4
	ldr	r0, [r6]
	bl _a03DA2C
	add	r4, r4, #1
	add	r5, r5, #1
	cmp	r4, r7
	bcc _a03DAB8
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, pc}
	ldrh	r1, [r4, #28]
	mov	r7, #32
	ldr	r0, [r4, #8]
	add	r0, r0, r1
	ldr	r1, [r4, #24]
	add	r5, r0, r1, lsl #1
	b _a03DAAC

/* ---- f_03DB14 @ 0x03DB14 (420 B) ---- */
	.section .t03DB14,"ax",%progbits
	.global _f03DB14
_f03DB14:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r7, #0
	mov	r3, r7
	mov	r2, #512	@ 0x200
	mov	r1, r7
	add	r5, r0, #712	@ 0x2c8
	add	r0, r0, #1
	bl _a04C38C
	ldrsb	r0, [r5, #20]
	cmp	r0, #12
	beq _a03DC88
	cmp	r0, #16
	beq _a03DCA0
	cmp	r0, #32
	mvnne	r0, #1
	bne _a03DC84
	ldr	r0, [r4]
	mov	r2, #12
	ldr	r1, [pc, #2072]	@ 0x3e384
	add	r0, r0, #1
	bl _a04C36C
	ldrh	r1, [r5, #28]
	mov	r3, r4
	ldr	r0, [r5, #8]
	mov	r2, #1
	add	r6, r0, r1
	ldr	r0, [r4]
	add	r1, r0, #1
	mov	r0, r6
	bl _a03D4F8
	movs	r8, r0
	bne _a03DC84
	ldrb	r0, [r5, #20]
	cmp	r0, #64	@ 0x40
	beq _a03DBDC
	ldr	r0, [r5, #8]
	ldrh	r1, [r5, #28]
	mov	r3, r4
	mov	r2, #1
	add	r0, r0, r1
	ldr	r1, [r5, #24]
	add	r7, r0, r1
	ldr	r0, [r4]
	add	r1, r0, #1
	mov	r0, r7
	bl _a03D4F8
	movs	r8, r0
	bne _a03DC84
	ldr	r0, [r4]
	bl _a03DA2C
	ldr	r0, [r4]
	mov	r3, #0
	mov	r2, #512	@ 0x200
	mov	r1, r3
	add	r0, r0, #1
	bl _a04C38C
	ldr	r0, [r5, #24]
	sub	r9, r0, #1
	ldrb	r0, [r5, #20]
	cmp	r0, #64	@ 0x40
	beq _a03DC80
	cmp	r9, #0
	mov	r5, #0
	add	r6, r6, #1
	add	r7, r7, #1
	bls _a03DC80
	ldr	r0, [r4]
	mov	r3, r4
	mov	r2, #1
	add	r1, r0, #1
	mov	r0, r6
	bl _a03D4F8
	cmp	r0, #0
	bne _a03DC84
	ldr	r0, [r4]
	mov	r3, r4
	mov	r2, #1
	add	r1, r0, #1
	mov	r0, r7
	bl _a03D4F8
	movs	r8, r0
	bne _a03DC84
	ldr	r0, [r4]
	bl _a03DA2C
	add	r5, r5, #1
	add	r6, r6, #1
	cmp	r5, r9
	add	r7, r7, #1
	bcc _a03DC24
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [r4]
	mov	r2, #3
	ldr	r1, [pc, #1776]	@ 0x3e388
	add	r0, r0, #1
	bl _a04C36C
	b _a03DB70
	ldr	r0, [r4]
	mov	r2, #4
	ldr	r1, [pc, #1756]	@ 0x3e38c
	add	r0, r0, #1
	bl _a04C36C
	b _a03DB70

/* ---- f_03DCB8 @ 0x03DCB8 (332 B) ---- */
	.section .t03DCB8,"ax",%progbits
	.global _f03DCB8
_f03DCB8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r3, #0
	mov	r2, #512	@ 0x200
	mov	r1, r3
	add	r5, r0, #712	@ 0x2c8
	add	r0, r0, #1
	bl _a04C38C
	ldr	r6, [pc, #1708]	@ 0x3e390
	mov	r2, #4
	ldr	r0, [r4]
	ldr	r1, [r6]
	add	r0, r0, #1
	bl _a04C36C
	ldr	r0, [r4]
	movw	r2, #485	@ 0x1e5
	ldr	r1, [r6, #4]
	add	r0, r0, r2
	mov	r2, #4
	bl _a04C36C
	ldr	r0, [r4]
	movw	r1, #489	@ 0x1e9
	add	r0, r0, r1
	mvn	r1, #0
	bl _a04CB5C
	ldr	r0, [r4]
	movw	r1, #493	@ 0x1ed
	add	r0, r0, r1
	mvn	r1, #0
	bl _a04CB5C
	ldr	r0, [r4]
	mov	r7, #85	@ 0x55
	mov	r8, #170	@ 0xaa
	mov	r3, r4
	mov	r2, #1
	strb	r7, [r0, #511]	@ 0x1ff
	ldr	r0, [r4]
	strb	r8, [r0, #512]	@ 0x200
	ldr	r0, [r5, #8]
	add	r6, r0, #1
	ldr	r0, [r4]
	add	r1, r0, #1
	mov	r0, r6
	bl _a03D4F8
	cmp	r0, #0
	bne _a03DE00
	ldr	r1, [r4]
	add	r0, r6, #6
	mov	r3, r4
	mov	r2, #1
	add	r1, r1, #1
	bl _a03D4F8
	cmp	r0, #0
	bne _a03DE00
	ldr	r0, [r4]
	mov	r3, #0
	mov	r2, #512	@ 0x200
	mov	r1, r3
	add	r0, r0, #1
	bl _a04C38C
	ldr	r0, [r4]
	mov	r3, r4
	mov	r2, #1
	strb	r7, [r0, #511]	@ 0x1ff
	ldr	r0, [r4]
	strb	r8, [r0, #512]	@ 0x200
	ldr	r0, [r5, #8]
	add	r5, r0, #2
	ldr	r0, [r4]
	add	r1, r0, #1
	mov	r0, r5
	bl _a03D4F8
	cmp	r0, #0
	bne _a03DE00
	ldr	r1, [r4]
	add	r0, r5, #6
	mov	r3, r4
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r2, #1
	add	r1, r1, #1
	b _a03D4F8
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03DE04 @ 0x03DE04 (112 B) ---- */
	.section .t03DE04,"ax",%progbits
	.global _f03DE04
_f03DE04:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #36	@ 0x24
	mov	r0, sp
	bl _a04D420
	ldr	r0, [sp, #16]
	mov	r2, #65280	@ 0xff00
	ldr	r1, [sp, #12]
	movw	r3, #1900	@ 0x76c
	add	r0, r0, #1
	and	r0, r2, r0, lsl #8
	orr	r1, r1, r0
	ldr	r0, [sp]
	and	r0, r2, r0, lsl #8
	add	r0, r0, r1
	lsl	r1, r0, #16
	ldr	r0, [sp, #8]
	uxth	r0, r0
	and	r0, r2, r0, lsl #8
	ldr	r2, [sp, #4]
	uxth	r2, r2
	orr	r2, r2, r0
	ldr	r0, [sp, #20]
	add	sp, sp, #36	@ 0x24
	add	r0, r0, r3
	uxth	r0, r0
	orr	r0, r0, r2
	orr	r0, r0, r1
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_03DE74 @ 0x03DE74 (564 B) ---- */
	.section .t03DE74,"ax",%progbits
	.global _f03DE74
_f03DE74:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r3, #0
	mov	r2, #512	@ 0x200
	mov	r1, r3
	add	r5, r0, #712	@ 0x2c8
	add	r0, r0, #1
	bl _a04C38C
	ldrb	r0, [r5, #20]
	mov	r6, #85	@ 0x55
	mov	r7, #170	@ 0xaa
	cmp	r0, #32
	ldr	r0, [r4]
	beq _a03DFB4
	mov	r2, #62	@ 0x3e
	ldr	r1, [pc, #1240]	@ 0x3e394
	add	r0, r0, #1
	bl _a04C36C
	ldrh	r1, [r5, #18]
	ldr	r0, [r4]
	add	r0, r0, #12
	bl _a04CB30
	ldrb	r0, [r5, #16]
	ldr	r1, [r4]
	strb	r0, [r1, #14]
	ldrh	r1, [r5, #28]
	ldr	r0, [r4]
	add	r0, r0, #15
	bl _a04CB30
	ldrh	r0, [r5, #24]
	uxth	r1, r0
	ldr	r0, [r4]
	add	r0, r0, #23
	bl _a04CB30
	ldrh	r1, [r5]
	ldr	r0, [r4]
	add	r0, r0, #25
	bl _a04CB30
	ldrh	r1, [r5, #2]
	ldr	r0, [r4]
	add	r0, r0, #27
	bl _a04CB30
	ldr	r0, [r4]
	ldr	r1, [r5, #8]
	add	r0, r0, #29
	bl _a04CB5C
	ldr	r1, [r5, #12]
	cmp	r1, #65536	@ 0x10000
	bcs _a03DF50
	ldr	r0, [r4]
	uxth	r1, r1
	add	r0, r0, #20
	bl _a04CB30
	b _a03DF5C
	ldr	r0, [r4]
	add	r0, r0, #33	@ 0x21
	bl _a04CB5C
	bl _a03DE04
	ldr	r2, [r4]
	mov	r1, r0
	add	r0, r2, #40	@ 0x28
	bl _a04CB5C
	ldrb	r0, [r5, #20]
	cmp	r0, #12
	bne _a03DF88
	ldr	r1, [r4]
	mov	r0, #50	@ 0x32
	strb	r0, [r1, #59]	@ 0x3b
	mov	r3, r4
	ldr	r0, [r4]
	mov	r2, #1
	strb	r6, [r0, #511]	@ 0x1ff
	ldr	r0, [r4]
	strb	r7, [r0, #512]	@ 0x200
	ldr	r0, [r5, #8]
	ldr	r1, [r4]
	pop	{r4, r5, r6, r7, r8, lr}
	add	r1, r1, #1
	b _a03D4F8
	ldr	r1, [pc, #988]	@ 0x3e398
	mov	r2, #90	@ 0x5a
	add	r0, r0, #1
	bl _a04C36C
	ldrh	r1, [r5, #18]
	ldr	r0, [r4]
	add	r0, r0, #12
	bl _a04CB30
	ldrb	r0, [r5, #16]
	ldr	r1, [r4]
	strb	r0, [r1, #14]
	ldrh	r1, [r5, #28]
	ldr	r0, [r4]
	add	r0, r0, #15
	bl _a04CB30
	ldrh	r1, [r5]
	ldr	r0, [r4]
	add	r0, r0, #25
	bl _a04CB30
	ldrh	r1, [r5, #2]
	ldr	r0, [r4]
	add	r0, r0, #27
	bl _a04CB30
	ldr	r0, [r4]
	ldr	r1, [r5, #8]
	add	r0, r0, #29
	bl _a04CB5C
	ldr	r0, [r4]
	ldr	r1, [r5, #12]
	add	r0, r0, #33	@ 0x21
	bl _a04CB5C
	ldr	r0, [r4]
	ldr	r1, [r5, #24]
	add	r0, r0, #37	@ 0x25
	bl _a04CB5C
	bl _a03DE04
	ldr	r2, [r4]
	mov	r1, r0
	add	r0, r2, #68	@ 0x44
	bl _a04CB5C
	ldr	r0, [r4]
	mov	r3, r4
	mov	r2, #1
	strb	r6, [r0, #511]	@ 0x1ff
	ldr	r0, [r4]
	strb	r7, [r0, #512]	@ 0x200
	ldr	r0, [r4]
	ldr	r5, [r5, #8]
	add	r1, r0, #1
	mov	r0, r5
	bl _a03D4F8
	cmp	r0, #0
	bne _a03E0A4
	ldr	r1, [r4]
	add	r0, r5, #6
	mov	r3, r4
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r2, #1
	add	r1, r1, #1
	b _a03D4F8
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03E0A8 @ 0x03E0A8 (88 B) ---- */
	.section .t03E0A8,"ax",%progbits
	.global _f03E0A8
_f03E0A8:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r1, #0
	strb	r1, [r4]
	ldrh	r5, [r0]
	cmp	r5, #0
	beq _a03E0FC
	ldrh	r1, [r0, #2]
	cmp	r1, #0
	beq _a03E0FC
	ldr	r0, [r0, #8]
	ldr	r2, [pc, #704]	@ 0x3e39c
	cmp	r0, r2
	movcs	r0, #254	@ 0xfe
	bcs _a03E0F8
	mul	r1, r1, r5
	bl _a055148
	mov	r0, r1
	mov	r1, r5
	bl _a055148
	strb	r0, [r4]
	pop	{r4, r5, r6, pc}

/* ---- f_03E100 @ 0x03E100 (128 B) ---- */
	.section .t03E100,"ax",%progbits
	.global _f03E100
_f03E100:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r1, #0
	strb	r1, [r4]
	strb	r1, [r4, #1]
	ldrh	r5, [r0]
	cmp	r5, #0
	beq _a03E17C
	ldrh	r6, [r0, #2]
	cmp	r6, #0
	beq _a03E17C
	ldr	r7, [r0, #8]
	ldr	r0, [pc, #612]	@ 0x3e39c
	cmp	r7, r0
	bcc _a03E148
	mov	r0, #255	@ 0xff
	strb	r0, [r4]
	b _a03E178
	mov	r1, r5
	mov	r0, r7
	bl _a055148
	add	r8, r1, #1
	mov	r0, r7
	mul	r1, r6, r5
	bl _a055148
	lsr	r1, r0, #8
	mov	r2, #192	@ 0xc0
	and	r1, r2, r1, lsl #6
	orr	r1, r1, r8
	strb	r1, [r4]
	strb	r0, [r4, #1]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03E180 @ 0x03E180 (96 B) ---- */
	.section .t03E180,"ax",%progbits
	.global _f03E180
_f03E180:
	ldrsb	r2, [r0, #20]
	cmp	r2, #12
	cmpne	r2, #16
	beq _a03E1BC
	cmp	r2, #32
	bne _a03E1B8
	ldr	r0, [r0, #12]
	ldr	r2, [pc, #504]	@ 0x3e39c
	cmp	r0, r2
	movcc	r0, #11
	strbcc	r0, [r1]
	movcs	r0, #12
	bcc _a03E1B8
	strb	r0, [r1]
	bx	lr
	ldr	r0, [r0, #12]
	movw	r2, #32680	@ 0x7fa8
	cmp	r0, r2
	movcc	r0, #1
	bcc _a03E1B4
	cmp	r0, #65536	@ 0x10000
	movcc	r0, #4
	movcs	r0, #6
	b _a03E1B4

/* ---- f_03E1E0 @ 0x03E1E0 (100 B) ---- */
	.section .t03E1E0,"ax",%progbits
	.global _f03E1E0
_f03E1E0:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r1, #0
	strb	r1, [r4]
	ldrh	r5, [r0]
	cmp	r5, #0
	beq _a03E240
	ldrh	r1, [r0, #2]
	cmp	r1, #0
	beq _a03E240
	ldr	r2, [r0, #12]
	ldr	r3, [pc, #392]	@ 0x3e39c
	cmp	r2, r3
	movcs	r0, #254	@ 0xfe
	bcs _a03E23C
	mul	r1, r1, r5
	ldr	r0, [r0, #8]
	add	r0, r0, r2
	sub	r0, r0, #1
	bl _a055148
	mov	r0, r1
	mov	r1, r5
	bl _a055148
	strb	r0, [r4]
	pop	{r4, r5, r6, pc}

/* ---- f_03E244 @ 0x03E244 (136 B) ---- */
	.section .t03E244,"ax",%progbits
	.global _f03E244
_f03E244:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r1, #0
	strb	r1, [r4]
	strb	r1, [r4, #1]
	ldrh	r5, [r0]
	cmp	r5, #0
	beq _a03E2C8
	ldrh	r6, [r0, #2]
	cmp	r6, #0
	beq _a03E2C8
	ldr	r1, [r0, #12]
	ldr	r2, [pc, #288]	@ 0x3e39c
	cmp	r1, r2
	bcc _a03E28C
	mov	r0, #255	@ 0xff
	strb	r0, [r4]
	b _a03E2C4
	ldr	r0, [r0, #8]
	add	r7, r0, r1
	mov	r1, r5
	sub	r0, r7, #1
	bl _a055148
	add	r8, r1, #1
	sub	r0, r7, #1
	mul	r1, r6, r5
	bl _a055148
	lsr	r1, r0, #8
	mov	r2, #192	@ 0xc0
	and	r1, r2, r1, lsl #6
	orr	r1, r1, r8
	strb	r1, [r4]
	strb	r0, [r4, #1]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03E2CC @ 0x03E2CC (212 B) ---- */
	.section .t03E2CC,"ax",%progbits
	.global _f03E2CC
_f03E2CC:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r3, #0
	mov	r2, #512	@ 0x200
	mov	r1, r3
	add	r6, r0, #712	@ 0x2c8
	add	r0, r0, #1
	bl _a04C38C
	ldr	r0, [r5]
	movw	r1, #447	@ 0x1bf
	add	r4, r0, r1
	mov	r0, r6
	add	r1, r4, #1
	bl _a03E0A8
	add	r1, r4, #2
	mov	r0, r6
	bl _a03E100
	add	r1, r4, #4
	mov	r0, r6
	bl _a03E180
	add	r1, r4, #5
	mov	r0, r6
	bl _a03E1E0
	add	r1, r4, #6
	mov	r0, r6
	bl _a03E244
	ldr	r1, [r6, #8]
	add	r0, r4, #8
	bl _a04CB5C
	ldr	r1, [r6, #12]
	add	r0, r4, #12
	bl _a04CB5C
	ldr	r1, [r5]
	mov	r0, #85	@ 0x55
	mov	r3, r5
	mov	r2, #1
	strb	r0, [r1, #511]	@ 0x1ff
	mov	r0, #170	@ 0xaa
	ldr	r1, [r5]
	strb	r0, [r1, #512]	@ 0x200
	ldr	r0, [r5]
	pop	{r4, r5, r6, lr}
	add	r1, r0, #1
	mov	r0, #0
	b _a03D4F8
	subcs	r4, r2, fp, lsl #28
	subcs	r4, r2, ip, ror #26
	subcs	r4, r2, pc, ror #26
	addcs	r5, r3, r8, lsr #3
	subcs	r4, r2, r3, ror sp
	strhcs	r4, [r2], #-209	@ 0xffffff2f
	rscseq	r0, fp, r0, lsl #8

/* ---- f_03E3A0 @ 0x03E3A0 (36 B) ---- */
	.section .t03E3A0,"ax",%progbits
	.global _f03E3A0
_f03E3A0:
	ldrb	r0, [r0, #5]
	and	r0, r0, #15
	cmp	r0, #10
	moveq	r0, #1024	@ 0x400
	beq _a03E3C0
	cmp	r0, #11
	moveq	r0, #2048	@ 0x800
	movne	r0, #512	@ 0x200
	bx	lr

/* ---- f_03E3C4 @ 0x03E3C4 (36 B) ---- */
	.section .t03E3C4,"ax",%progbits
	.global _f03E3C4
_f03E3C4:
	ldrb	r1, [r0, #6]
	ldrb	r2, [r0, #7]
	ldrb	r0, [r0, #8]
	and	r1, r1, #3
	orr	r1, r2, r1, lsl #8
	and	r0, r0, #192	@ 0xc0
	orr	r0, r0, r1, lsl #8
	lsr	r0, r0, #6
	bx	lr

/* ---- f_03E3E8 @ 0x03E3E8 (108 B) ---- */
	.section .t03E3E8,"ax",%progbits
	.global _f03E3E8
_f03E3E8:
	ldrb	r1, [r0, #9]
	ldrb	r0, [r0, #10]
	and	r1, r1, #3
	and	r0, r0, #128	@ 0x80
	orr	r0, r0, r1, lsl #8
	lsrs	r0, r0, #7
	moveq	r0, #4
	beq _a03E450
	cmp	r0, #1
	moveq	r0, #8
	beq _a03E450
	cmp	r0, #2
	moveq	r0, #16
	beq _a03E450
	cmp	r0, #3
	moveq	r0, #32
	beq _a03E450
	cmp	r0, #4
	moveq	r0, #64	@ 0x40
	beq _a03E450
	cmp	r0, #5
	moveq	r0, #128	@ 0x80
	beq _a03E450
	cmp	r0, #6
	moveq	r0, #256	@ 0x100
	movne	r0, #512	@ 0x200
	bx	lr

/* ---- f_03E454 @ 0x03E454 (40 B) ---- */
	.section .t03E454,"ax",%progbits
	.global _f03E454
_f03E454:
	cmp	r0, #8257536	@ 0x7e0000
	mov	r3, r1
	mov	r2, #44	@ 0x2c
	bcs _a03E470
	ldr	r1, [pc, #1980]	@ 0x3ec28
	mov	r0, r3
	b _a04C36C
	ldr	r1, [pc, #1972]	@ 0x3ec2c
	mov	r0, r3
	b _a04C36C

/* ---- f_03E47C @ 0x03E47C (264 B) ---- */
	.section .t03E47C,"ax",%progbits
	.global _f03E47C
_f03E47C:
	lsr	r2, r0, #9
	mov	ip, r1
	cmp	r2, #4096	@ 0x1000
	bcs _a03E49C
	mov	r2, #44	@ 0x2c
	ldr	r1, [pc, #1944]	@ 0x3ec30
	mov	r0, ip
	b _a04C36C
	ldr	r3, [pc, #1932]	@ 0x3ec30
	cmp	r2, #16384	@ 0x4000
	bcs _a03E4B8
	mov	r2, #44	@ 0x2c
	mov	r0, ip
	add	r1, r3, #44	@ 0x2c
	b _a04C36C
	cmp	r2, #32768	@ 0x8000
	bcs _a03E4D0
	mov	r2, #44	@ 0x2c
	add	r1, r3, #88	@ 0x58
	mov	r0, ip
	b _a04C36C
	cmp	r2, #65536	@ 0x10000
	bcs _a03E4E8
	mov	r2, #44	@ 0x2c
	add	r1, r3, #132	@ 0x84
	mov	r0, ip
	b _a04C36C
	cmp	r2, #131072	@ 0x20000
	bcs _a03E500
	mov	r2, #44	@ 0x2c
	add	r1, r3, #176	@ 0xb0
	mov	r0, ip
	b _a04C36C
	cmp	r2, #262144	@ 0x40000
	bcs _a03E518
	mov	r2, #44	@ 0x2c
	add	r1, r3, #220	@ 0xdc
	mov	r0, ip
	b _a04C36C
	cmp	r2, #524288	@ 0x80000
	bcs _a03E530
	mov	r2, #44	@ 0x2c
	add	r1, r3, #264	@ 0x108
	mov	r0, ip
	b _a04C36C
	cmp	r2, #1032192	@ 0xfc000
	bcs _a03E548
	mov	r2, #44	@ 0x2c
	add	r1, r3, #308	@ 0x134
	mov	r0, ip
	b _a04C36C
	cmp	r2, #2064384	@ 0x1f8000
	bcs _a03E560
	mov	r2, #44	@ 0x2c
	add	r1, r3, #352	@ 0x160
	mov	r0, ip
	b _a04C36C
	cmp	r2, #4128768	@ 0x3f0000
	mov	r2, #44	@ 0x2c
	bcs _a03E578
	add	r1, r3, #396	@ 0x18c
	mov	r0, ip
	b _a04C36C
	add	r1, r3, #440	@ 0x1b8
	mov	r0, ip
	b _a04C36C

/* ---- f_03E584 @ 0x03E584 (1116 B) ---- */
	.section .t03E584,"ax",%progbits
	.global _f03E584
_f03E584:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	sub	sp, sp, #12
	mov	r0, #0
	movw	r1, #513	@ 0x201
	str	r0, [sp, #8]
	ldr	r0, [r7]
	add	r5, r0, r1
	add	r4, r0, #712	@ 0x2c8
	ldrb	r0, [r5]
	lsr	r0, r0, #6
	cmp	r0, #1
	beq _a03E5D4
	cmp	r0, #0
	beq _a03E7D4
	mvn	r0, #0
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r0, [r5, #7]
	ldrb	r1, [r5, #8]
	orr	r0, r1, r0, lsl #8
	ldrb	r1, [r5, #9]
	orr	r0, r1, r0, lsl #8
	mov	r1, r4
	lsl	r0, r0, #10
	add	r8, r0, #1024	@ 0x400
	mov	r0, r8
	bl _a03E454
	cmp	r8, #67108864	@ 0x4000000
	mvncs	r0, #4
	bcs _a03E5CC
	str	r8, [r4, #12]
	ldrsb	r6, [r4, #20]
	cmp	r6, #64	@ 0x40
	beq _a03E7C0
	mov	r0, r8
	ldrh	r9, [r4, #16]
	mov	r1, r9
	bl _a055148
	ldrh	r1, [r4, #18]
	mul	r0, r0, r6
	lsl	sl, r1, #3
	mov	r1, sl
	bl _a055148
	cmp	r1, #0
	str	r0, [r4, #24]
	movne	r1, #1
	add	fp, r1, r0
	mov	r0, #1
	str	fp, [r4, #24]
	ldr	r5, [r4, #4]
	cmp	r5, fp, lsl #1
	bhi _a03E670
	add	r0, r0, #1
	mul	r1, r5, r0
	cmp	r1, fp, lsl #1
	bls _a03E660
	rsb	r1, fp, #0
	mul	r0, r5, r0
	add	r0, r0, r1, lsl #1
	uxth	r0, r0
	cmp	r0, #9
	strh	r0, [r4, #28]
	bcs _a03E694
	add	r0, r0, r5
	strh	r0, [r4, #28]
	uxth	r0, r0
	add	r0, r0, fp, lsl #1
	str	r0, [r4, #32]
	ldr	r1, [r4, #8]
	sub	r8, r8, r1
	mov	r1, r9
	sub	r0, r8, r0
	bl _a055148
	add	r0, r0, #1
	mov	r1, sl
	str	r0, [r4, #36]	@ 0x24
	add	r0, r0, #1
	mul	r0, r0, r6
	bl _a055148
	cmp	r1, #0
	str	r0, [r4, #40]	@ 0x28
	movne	r1, #1
	add	r0, r0, r1
	cmp	fp, r0
	str	r0, [r4, #40]	@ 0x28
	beq _a03E7B0
	ldr	r0, [r4, #24]
	ldr	r1, [r4, #40]	@ 0x28
	cmp	r1, r0
	bls _a03E718
	ldr	r0, [r4, #32]
	add	r0, r0, r5
	str	r0, [r4, #32]
	ldrh	r0, [r4, #28]
	add	r0, r0, r5
	strh	r0, [r4, #28]
	ldr	r0, [r4, #32]
	b _a03E76C
	sub	r0, r0, #1
	mov	r1, #1
	str	r0, [r4, #24]
	cmp	r5, r0, lsl #1
	bhi _a03E73C
	add	r1, r1, #1
	mul	r2, r5, r1
	cmp	r2, r0, lsl #1
	bls _a03E72C
	rsb	r2, r0, #0
	mul	r1, r5, r1
	add	r1, r1, r2, lsl #1
	uxth	r1, r1
	cmp	r1, #9
	strh	r1, [r4, #28]
	bcs _a03E760
	add	r1, r1, r5
	strh	r1, [r4, #28]
	uxth	r1, r1
	add	r0, r1, r0, lsl #1
	str	r0, [r4, #32]
	sub	r0, r8, r0
	mov	r1, r9
	bl _a055148
	add	r0, r0, #1
	mov	r1, sl
	str	r0, [r4, #36]	@ 0x24
	add	r0, r0, #1
	mul	r0, r0, r6
	bl _a055148
	cmp	r1, #0
	str	r0, [r4, #40]	@ 0x28
	movne	r1, #1
	add	r0, r0, r1
	str	r0, [r4, #40]	@ 0x28
	ldr	r1, [r4, #24]
	cmp	r1, r0
	bne _a03E6E8
	ldr	r0, [r4, #24]
	ldr	r1, [r7]
	add	r0, r0, r9
	bl _a03DA44
	ldr	r0, [r4, #12]
	ldr	r1, [r4, #4]
	sub	r0, r0, r1
	str	r0, [r4, #12]
	b _a03E5C8
	mov	r0, r5
	bl _a03E3A0
	mov	r8, r0
	mov	r0, r5
	bl _a03E3C4
	mov	r6, r0
	mov	r0, r5
	bl _a03E3E8
	add	r1, r6, #1
	mul	r0, r1, r0
	mov	r1, r4
	mul	r5, r0, r8
	mov	r0, r5
	bl _a03E47C
	lsr	r8, r5, #9
	str	r8, [r4, #12]
	mov	r0, r8
	ldrh	r1, [r4, #16]
	str	r1, [sp, #4]
	bl _a055148
	ldrsb	r9, [r4, #20]
	ldrh	r1, [r4, #18]
	mul	r0, r0, r9
	lsl	r1, r1, #3
	str	r1, [sp]
	bl _a055148
	uxth	r0, r0
	cmp	r1, #0
	movne	r1, #1
	add	fp, r1, r0
	str	r0, [r4, #24]
	str	fp, [r4, #24]
	mov	r0, #32
	ldrh	sl, [r4, #28]
	add	r0, r0, fp, lsl #1
	add	r6, sl, r0
	str	r6, [r4, #32]
	ldr	r5, [r4, #4]
	cmp	r5, r6
	subcs	r0, r5, r6
	bcs _a03E8A0
	mov	r1, r5
	mov	r0, r6
	bl _a055148
	cmp	r1, #0
	mov	r2, r0
	movne	r0, #1
	moveq	r0, #0
	add	r0, r0, r2
	mul	r0, r5, r0
	sub	r0, r0, r6
	cmp	r0, r5
	str	r0, [r4, #8]
	beq _a03E8B4
	add	r0, r0, r5
	str	r0, [r4, #8]
	sub	r0, r8, r0
	ldr	r1, [sp, #4]
	sub	r0, r0, r6
	bl _a055148
	add	r0, r0, #1
	str	r0, [r4, #36]	@ 0x24
	add	r0, r0, #1
	ldr	r1, [sp]
	mul	r0, r0, r9
	bl _a055148
	cmp	r1, #0
	str	r0, [r4, #40]	@ 0x28
	movne	r1, #1
	add	r0, r0, r1
	cmp	fp, r0
	str	r0, [r4, #40]	@ 0x28
	movne	fp, #32
	beq _a03E9BC
	ldr	r1, [r4, #24]
	cmp	r1, r0
	bcs _a03E918
	ldr	r0, [r4, #8]
	add	r0, r0, r5
	str	r0, [r4, #8]
	b _a03E970
	str	r0, [r4, #24]
	add	r0, fp, r0, lsl #1
	add	r6, sl, r0
	cmp	r5, r6
	str	r6, [r4, #32]
	subcs	r0, r5, r6
	bcs _a03E95C
	mov	r1, r5
	mov	r0, r6
	bl _a055148
	cmp	r1, #0
	mov	r2, r0
	movne	r0, #1
	moveq	r0, #0
	add	r0, r0, r2
	mul	r0, r5, r0
	sub	r0, r0, r6
	cmp	r0, r5
	str	r0, [r4, #8]
	beq _a03E970
	add	r0, r0, r5
	str	r0, [r4, #8]
	sub	r0, r8, r0
	ldr	r1, [r4, #32]
	sub	r0, r0, r1
	ldr	r1, [sp, #4]
	bl _a055148
	add	r0, r0, #1
	str	r0, [r4, #36]	@ 0x24
	add	r0, r0, #1
	ldr	r1, [sp]
	mul	r0, r0, r9
	bl _a055148
	cmp	r1, #0
	str	r0, [r4, #40]	@ 0x28
	movne	r1, #1
	add	r0, r0, r1
	str	r0, [r4, #40]	@ 0x28
	ldr	r1, [r4, #24]
	cmp	r1, r0
	bne _a03E8FC
	ldr	r0, [r4, #24]
	ldr	r1, [r7]
	add	r0, r0, #32
	bl _a03DA44
	ldr	r0, [r4, #12]
	ldr	r1, [r4, #8]
	sub	r0, r0, r1
	str	r0, [r4, #12]
	b _a03E5C8

/* ---- f_03E9E0 @ 0x03E9E0 (160 B) ---- */
	.section .t03E9E0,"ax",%progbits
	.global _f03E9E0
_f03E9E0:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r3, #0
	mov	r2, #44	@ 0x2c
	mov	r1, r3
	add	r0, r0, #712	@ 0x2c8
	bl _a04C38C
	mov	r0, r4
	bl _a03E584
	cmp	r0, #0
	bne _a03EA7C
	mov	r0, r4
	bl _a03E2CC
	cmp	r0, #0
	bne _a03EA7C
	ldr	r0, [r4]
	ldrb	r0, [r0, #732]	@ 0x2dc
	cmp	r0, #64	@ 0x40
	beq _a03EA60
	mov	r0, r4
	bl _a03DE74
	cmp	r0, #0
	bne _a03EA7C
	ldr	r0, [r4]
	ldrb	r0, [r0, #732]	@ 0x2dc
	cmp	r0, #32
	bne _a03EA60
	mov	r0, r4
	bl _a03DCB8
	cmp	r0, #0
	bne _a03EA7C
	mov	r0, r4
	bl _a03DB14
	cmp	r0, #0
	bne _a03EA7C
	mov	r0, r4
	pop	{r4, lr}
	b _a03DA50
	pop	{r4, pc}

/* ---- f_03EA80 @ 0x03EA80 (328 B) ---- */
	.section .t03EA80,"ax",%progbits
	.global _f03EA80
_f03EA80:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	ldr	r0, [r0, #36]	@ 0x24
	blx	r0
	cmp	r0, #0
	moveq	r5, #0
	bne _a03EAF4
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #32]
	mov	r0, #2
	blx	r1
	cmp	r0, #0
	bne _a03EBB8
	mov	r0, r4
	bl _a03D234
	cmp	r0, #0
	bne _a03EBB8
	ldr	r0, [r4]
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #198]	@ 0xc6
	cmp	r0, #1
	beq _a03EAF0
	mov	r0, r4
	bl _a03D368
	cmp	r0, #0
	beq _a03EAF8
	b _a03EBB8
	mvn	r0, #4
	pop	{r4, r5, r6, pc}
	ldr	r0, [r4]
	mov	r3, r4
	mov	r2, #1
	mov	r1, #512	@ 0x200
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #170]	@ 0xaa
	bl _a03D3D4
	cmp	r0, #0
	bne _a03EBB8
	ldr	r0, [r4]
	mov	r1, r4
	add	r0, r0, #512	@ 0x200
	ldrh	r0, [r0, #170]	@ 0xaa
	bl _a03C678
	cmp	r0, #0
	bne _a03EBB8
	mov	r0, r4
	bl _a03D428
	cmp	r0, #0
	bne _a03EBB8
	mov	r0, r4
	bl _a03C988
	cmp	r0, #0
	bne _a03EBB8
	mov	r0, r4
	bl _a03D1CC
	cmp	r0, #0
	bne _a03EBB8
	mov	r1, r4
	mov	r0, #1
	bl _a03BB6C
	cmp	r0, #0
	bne _a03EBB8
	ldr	r0, [r4]
	movw	r1, #706	@ 0x2c2
	ldrh	r1, [r1, r0]
	cmp	r1, #2
	cmpne	r1, #3
	bne _a03EBA8
	ldr	r1, [r4, #4]
	ldr	r1, [r1, #64]	@ 0x40
	blx	r1
	cmp	r0, #0
	bne _a03EBB8
	mov	r0, r4
	bl _a03E9E0
	cmp	r0, #0
	beq _a03EAF4
	add	r5, r5, #1
	cmp	r5, #3
	blt _a03EAA0
	pop	{r4, r5, r6, pc}

/* ---- f_03EBC8 @ 0x03EBC8 (112 B) ---- */
	.section .t03EBC8,"ax",%progbits
	.global _f03EBC8
_f03EBC8:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [pc, #92]	@ 0x3ec34
	ldr	r0, [r0]
	str	r0, [sp]
	bl _a0496E8
	cmp	r0, #0
	bne _a03EC20
	sxtb	r0, r4
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	mov	r1, sp
	bl _a043B5C
	cmp	r0, #0
	mvnne	r0, #1
	bne _a03EC1C
	ldr	r0, [sp]
	ldr	r0, [r0, #36]	@ 0x24
	cmp	r0, #0
	beq _a03EC20
	bl _a03EA80
	pop	{r3, r4, r5, pc}
	mvn	r0, #7
	pop	{r3, r4, r5, pc}
	subcs	r4, r2, r8, lsl lr
	subcs	r4, r2, r4, asr #28
	subcs	r4, r2, r0, ror lr
	/* 3EC34: strdcs	r5, [r3], ip */
	.word 0x208351FC

/* ---- f_03EC38 @ 0x03EC38 (4 B) ---- */
	.section .t03EC38,"ax",%progbits
	.global _f03EC38
_f03EC38:
	b _a04FCBC

/* ---- f_03EC3C @ 0x03EC3C (4 B) ---- */
	.section .t03EC3C,"ax",%progbits
	.global _f03EC3C
_f03EC3C:
	b _a051C04

/* ---- f_03EC40 @ 0x03EC40 (4 B) ---- */
	.section .t03EC40,"ax",%progbits
	.global _f03EC40
_f03EC40:
	ldr	r2, [pc, #72]	@ 0x3ec90

/* ---- f_03EC44 @ 0x03EC44 (244 B) ---- */
	.section .t03EC44,"ax",%progbits
	.global _f03EC44
_f03EC44:
	push	{r4, lr}
	str	r0, [r2, r1, lsl #2]
	sub	r2, r2, #4
	mov	r0, #0
	sub	r4, r2, #4
	str	r0, [r2, r1, lsl #2]
	ldr	r0, [r4]
	cmp	r0, #0
	bne _a03EC88
	ldr	r0, [pc, #48]	@ 0x3eca0
	add	r1, pc, #32
	bl _a04D7F4
	cmp	r0, #0
	mvnle	r0, #0
	ble _a03EC8C
	str	r0, [r4]
	bl _a04D980
	mov	r0, #0
	pop	{r4, pc}
	/* 3EC90: @ <UNDEFINED> instruction: 0x208351bc */
	.word 0x208351BC
	/* 3EC94: mcrvs	4, 2, r4, cr9, cr3, {2} */
	.word 0x6E494453
	strbvs	r4, [r8, #-883]!	@ 0xfffffc8d
	andeq	r6, r0, r3, ror #22
	subcs	r5, r2, r4, asr r0
	ldr	r6, [pc, #-28]	@ 0x3ec90
	mov	r7, #1
	mov	r8, #0
	sub	r5, r6, #4
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	mov	r4, #0
	ldr	r0, [r6, r4, lsl #2]
	ldr	r0, [r0, #36]	@ 0x24
	cmp	r0, #0
	beq _a03ED24
	ldr	r0, [r0, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	ldr	r0, [r5, r4, lsl #2]
	beq _a03ECF4
	cmp	r0, #1
	beq _a03ED10
	b _a03ED24
	cmp	r0, #1
	beq _a03ED24
	str	r7, [r5, r4, lsl #2]
	ldr	r0, [r6, r4, lsl #2]
	ldrb	r1, [r0, #104]	@ 0x68
	orr	r1, r1, #64	@ 0x40
	b _a03ED20
	str	r8, [r5, r4, lsl #2]
	ldr	r0, [r6, r4, lsl #2]
	ldrb	r1, [r0, #104]	@ 0x68
	bic	r1, r1, #64	@ 0x40
	strb	r1, [r0, #104]	@ 0x68
	add	r0, r4, #1
	sxtb	r4, r0
	cmp	r4, #1
	blt _a03ECC0
	b _a03ECB4

/* ---- f_03ED38 @ 0x03ED38 (152 B) ---- */
	.section .t03ED38,"ax",%progbits
	.global _f03ED38
_f03ED38:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r6, [pc, #-184]	@ 0x3ec90
	ldr	r0, [r6, r4, lsl #2]
	ldr	r0, [r0, #36]	@ 0x24
	cmp	r0, #0
	mvneq	r0, #0
	beq _a03EDCC
	ldr	r0, [r0, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03EDA4
	ldr	r1, [r6, r4, lsl #2]
	ldrsb	r0, [r1, #104]	@ 0x68
	tst	r0, #64	@ 0x40
	beq _a03EDA4
	tst	r0, #128	@ 0x80
	mov	r5, #1
	bne _a03EDC8
	mov	r0, r1
	bl _a043914
	ldr	r0, [r6, r4, lsl #2]
	bl _a049C18
	cmp	r0, #0
	bne _a03EDC4
	b _a03EDC8
	ldr	r0, [r6, r4, lsl #2]
	mov	r5, #0
	ldrb	r1, [r0, #104]	@ 0x68
	tst	r1, #128	@ 0x80
	beq _a03EDC8
	bl _a049D34
	cmp	r0, #0
	beq _a03EDC8
	mov	r5, r0
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_03EDD0 @ 0x03EDD0 (20 B) ---- */
	.section .t03EDD0,"ax",%progbits
	.global _f03EDD0
_f03EDD0:
	ldr	r1, [pc, #508]	@ 0x3efd4
	str	r0, [r1, #12]
	mov	r0, #0
	str	r0, [r1, #16]
	bx	lr

/* ---- f_03EDE4 @ 0x03EDE4 (112 B) ---- */
	.section .t03EDE4,"ax",%progbits
	.global _f03EDE4
_f03EDE4:
	push	{r4, r5, r6, lr}
	ldr	r5, [pc, #484]	@ 0x3efd4
	ldr	r0, [r5, #12]
	cmp	r0, #0
	beq _a03EE04
	ldr	r0, [r5, #16]
	cmp	r0, #0
	beq _a03EE0C
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	mov	r1, #6
	mov	r0, #0
	bl _a04DAC8
	bl _a032614
	mov	r1, r0
	mov	r2, #131072	@ 0x20000
	mov	r0, #73	@ 0x49
	bl _a049548
	mov	r4, r0
	mov	r1, #0
	mov	r0, r1
	bl _a04DAC8
	cmp	r4, #0
	bne _a03EE4C
	mov	r0, #1
	str	r0, [r5, #16]
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_03EE54 @ 0x03EE54 (4 B) ---- */
	.section .t03EE54,"ax",%progbits
	.global _f03EE54
_f03EE54:
	ldr	r2, [pc, #-444]	@ 0x3eca0

/* ---- f_03EE58 @ 0x03EE58 (56 B) ---- */
	.section .t03EE58,"ax",%progbits
	.global _f03EE58
_f03EE58:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	ldr	r0, [r2, #28]
	ldr	r1, [r2, #32]
	ldr	r2, [r2, #36]	@ 0x24
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04EDA4
	ldr	r1, [pc, #332]	@ 0x3efd4
	str	r0, [r1, #20]
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_03EE90 @ 0x03EE90 (28 B) ---- */
	.section .t03EE90,"ax",%progbits
	.global _f03EE90
_f03EE90:
	movs	r1, r0
	ldr	r0, [pc, #312]	@ 0x3efd4
	ldr	r0, [r0, #20]
	beq _a03EEA8
	mvn	r1, #0
	b _a050B18
	b _a051CD0

/* ---- f_03EEAC @ 0x03EEAC (212 B) ---- */
	.section .t03EEAC,"ax",%progbits
	.global _f03EEAC
_f03EEAC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r6, [pc, #-556]	@ 0x3ec90
	mov	r5, r1
	ldr	r0, [r6, r4, lsl #2]
	ldr	r0, [r0, #36]	@ 0x24
	cmp	r0, #0
	mvneq	r0, #0
	beq _a03EF7C
	ldr	r0, [r0, #4]
	ldr	r0, [r0, #8]
	blx	r0
	cmp	r0, #0
	bne _a03EF4C
	ldr	r0, [r6, r4, lsl #2]
	ldrsb	r0, [r0, #104]	@ 0x68
	tst	r0, #64	@ 0x40
	beq _a03EF4C
	tst	r5, #64	@ 0x40
	bne _a03EF78
	tst	r0, #128	@ 0x80
	mov	r5, #64	@ 0x40
	bne _a03EF44
	ldr	r7, [pc, #196]	@ 0x3efd4
	mvn	r1, #0
	ldr	r0, [r7, #20]
	bl _a050B18
	ldr	r0, [r6, r4, lsl #2]
	bl _a043914
	ldr	r0, [r6, r4, lsl #2]
	bl _a049C18
	mov	r4, r0
	ldr	r0, [r7, #20]
	bl _a051CD0
	cmp	r4, #0
	bne _a03EF78
	mov	r0, #1
	bl _a03EDD0
	mov	r5, #192	@ 0xc0
	b _a03EF78
	ldr	r0, [r6, r4, lsl #2]
	ldrsb	r0, [r0, #104]	@ 0x68
	tst	r0, #128	@ 0x80
	bic	r5, r0, #192	@ 0xc0
	beq _a03EF78
	mov	r0, #0
	bl _a03EDD0
	ldr	r0, [r6, r4, lsl #2]
	bl _a049D34
	cmp	r0, #0
	moveq	r5, #0
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03EF80 @ 0x03EF80 (20 B) ---- */
	.section .t03EF80,"ax",%progbits
	.global _f03EF80
_f03EF80:
	ldr	r1, [pc, #80]	@ 0x3efd8
	smull	r1, r0, r1, r0
	asr	r1, r0, #2
	sub	r0, r1, r0, asr #31
	b _a04F7C0

/* ---- f_03EF94 @ 0x03EF94 (72 B) ---- */
	.section .t03EF94,"ax",%progbits
	.global _f03EF94
_f03EF94:
	ldr	r1, [pc, #-780]	@ 0x3ec90
	ldr	r0, [r1, r0, lsl #2]
	ldr	r1, [r0, #36]	@ 0x24
	cmp	r1, #0
	mvneq	r0, #0
	beq _a03EFB0
	b _a049D34
	bx	lr
	ldr	r1, [pc, #-812]	@ 0x3ec90
	ldr	r0, [r1, r0, lsl #2]
	ldr	r1, [r0, #36]	@ 0x24
	cmp	r1, #0
	ldrbne	r0, [r0, #104]	@ 0x68
	moveq	r0, #0
	ubfxne	r0, r0, #5, #1
	bx	lr
	/* 3EFD4: @ <UNDEFINED> instruction: 0x208351b4 */
	.word 0x208351B4
	strbtvs	r6, [r6], -r7, ror #12

/* ---- f_03EFDC @ 0x03EFDC (80 B) ---- */
	.section .t03EFDC,"ax",%progbits
	.global _f03EFDC
_f03EFDC:
	push	{r4, r5, lr}
	mov	r4, #0
	ldr	r5, [pc, #44]	@ 0x3f018
	sub	sp, sp, #12
	ldr	ip, [sp, #24]
	strb	r4, [r5]
	ldr	r4, [pc, #32]	@ 0x3f01c
	str	r5, [r4]
	ldr	r5, [pc, #28]	@ 0x3f020
	str	r5, [r4, #4]
	str	r4, [sp, #4]
	str	ip, [sp]
	bl _a03D960
	add	sp, sp, #12
	pop	{r4, r5, pc}
	addscs	r3, r7, r0, lsl fp
	addcs	r5, r3, r0, lsr #3
	subcs	r5, r2, ip, ror r0
	b _a03FDE0
	bx	lr

/* ---- f_03F02C @ 0x03F02C (104 B) ---- */
	.section .t03F02C,"ax",%progbits
	.global _f03F02C
_f03F02C:
	push	{r4, r5, r6, lr}
	ldr	r6, [pc, #796]	@ 0x3f354
	ldr	r0, [r6]
	ldr	r5, [pc, #792]	@ 0x3f358
	bic	r4, r0, #-16777216	@ 0xff000000
	ldr	r0, [r5]
	cmn	r0, #1
	beq _a03F070
	orr	r0, r4, #939524096	@ 0x38000000
	str	r0, [r6]
	bl _a055754
	ldr	r2, [pc, #764]	@ 0x3f35c
	mov	r1, #32768	@ 0x8000
	str	r1, [r2, #292]	@ 0x124
	bl _a055774
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	ldr	r1, [pc, #744]	@ 0x3f360
	movw	r0, #303	@ 0x12f
	bl _a016224
	cmp	r0, #0
	movge	r0, #1
	mvnlt	r0, #0
	strge	r0, [r5]
	bge _a03F04C
	pop	{r4, r5, r6, pc}

/* ---- f_03F094 @ 0x03F094 (24 B) ---- */
	.section .t03F094,"ax",%progbits
	.global _f03F094
_f03F094:
	ldr	r0, [pc, #712]	@ 0x3f364
	ldrb	r1, [r0]
	bic	r1, r1, #12
	strb	r1, [r0]
	bx	lr
	b _a03F550

/* ---- f_03F0AC @ 0x03F0AC (376 B) ---- */
	.section .t03F0AC,"ax",%progbits
	.global _f03F0AC
_f03F0AC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r0, #0
	ldr	r5, [pc, #684]	@ 0x3f368
	strh	r0, [r5, #10]
	strh	r0, [r5, #22]
	ldr	r0, [pc, #676]	@ 0x3f36c
	ldr	r1, [r0]
	bic	r1, r1, #255	@ 0xff
	str	r1, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #194	@ 0xc2
	str	r1, [r0]
	ldr	r1, [r0]
	bic	r1, r1, #16711680	@ 0xff0000
	str	r1, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #12648448	@ 0xc10000
	str	r1, [r0]
	ldr	r0, [r5, #4]
	ldr	r7, [pc, #604]	@ 0x3f35c
	bic	r1, r0, #3
	add	r1, r1, r7
	ldr	r1, [r1, #1024]	@ 0x400
	lsl	r2, r0, #30
	mov	r8, #255	@ 0xff
	mov	r6, #1
	lsr	r2, r2, #27
	bic	r4, r1, r8, lsl r2
	ldrsb	r1, [r5, #8]
	cmn	r1, #1
	beq _a03F1EC
	ldr	r0, [r5, #4]
	mov	r9, #3
	mov	sl, #7
	and	r1, r0, #3
	bic	r0, r0, #3
	add	r0, r0, r7
	add	r1, r9, r1, lsl #3
	orr	r1, r4, sl, lsl r1
	str	r1, [r0, #1024]	@ 0x400
	ldr	r0, [r5, #16]
	bic	r1, r0, #3
	add	r1, r1, r7
	ldr	r1, [r1, #1024]	@ 0x400
	lsl	r2, r0, #30
	lsr	r2, r2, #27
	bic	r4, r1, r8, lsl r2
	ldrsb	r1, [r5, #20]
	cmn	r1, #1
	beq _a03F204
	ldr	r0, [r5, #16]
	and	r1, r0, #3
	bic	r0, r0, #3
	add	r0, r0, r7
	add	r1, r9, r1, lsl #3
	orr	r1, r4, sl, lsl r1
	str	r1, [r0, #1024]	@ 0x400
	ldr	r0, [pc, #472]	@ 0x3f370
	ldr	r1, [r0, #40]	@ 0x28
	orr	r1, r1, #8
	str	r1, [r0, #40]	@ 0x28
	ldr	r1, [r0, #104]	@ 0x68
	orr	r1, r1, #8
	str	r1, [r0, #104]	@ 0x68
	bl _a055754
	ldr	r1, [r5, #4]
	and	r2, r1, #31
	lsr	r1, r1, #5
	lsl	r2, r6, r2
	add	r1, r7, r1, lsl #2
	str	r2, [r1, #256]	@ 0x100
	ldr	r1, [r5, #16]
	and	r2, r1, #31
	lsr	r1, r1, #5
	lsl	r2, r6, r2
	add	r1, r7, r1, lsl #2
	str	r2, [r1, #256]	@ 0x100
	bl _a055774
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r1, [r5]
	bl _a016224
	cmp	r0, #0
	strbge	r6, [r5, #8]
	bge _a03F128
	b _a03F218
	ldr	r1, [r5, #12]
	bl _a016224
	cmp	r0, #0
	strbge	r6, [r5, #20]
	bge _a03F174
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	bx	lr

/* ---- f_03F224 @ 0x03F224 (8 B) ---- */
	.section .t03F224,"ax",%progbits
	.global _f03F224
_f03F224:
	dmb	sy
	b _a001090

/* ---- f_03F22C @ 0x03F22C (4 B) ---- */
	.section .t03F22C,"ax",%progbits
	.global _f03F22C
_f03F22C:
	b _a0010E8

/* ---- f_03F230 @ 0x03F230 (68 B) ---- */
	.section .t03F230,"ax",%progbits
	.global _f03F230
_f03F230:
	ldr	r2, [pc, #312]	@ 0x3f370
	str	r1, [r2]
	str	r0, [r2, #4]
	mov	r0, #512	@ 0x200
	str	r0, [r2, #8]
	ldr	r0, [pc, #296]	@ 0x3f374
	str	r0, [r2, #44]	@ 0x2c
	mov	r0, #0
	str	r0, [r2, #48]	@ 0x30
	str	r0, [r2, #52]	@ 0x34
	ldr	r0, [r2, #40]	@ 0x28
	orr	r0, r0, #8
	str	r0, [r2, #40]	@ 0x28
	ldr	r0, [r2, #40]	@ 0x28
	orr	r0, r0, #1
	str	r0, [r2, #40]	@ 0x28
	bx	lr

/* ---- f_03F274 @ 0x03F274 (48 B) ---- */
	.section .t03F274,"ax",%progbits
	.global _f03F274
_f03F274:
	ldr	r2, [pc, #244]	@ 0x3f370
	mov	r0, #0
	ldr	r1, [r2, #36]	@ 0x24
	tst	r1, #5
	beq _a03F294
	add	r0, r0, #1
	cmp	r0, #9437184	@ 0x900000
	bcc _a03F27C
	ldr	r0, [r2, #40]	@ 0x28
	orr	r0, r0, #8
	str	r0, [r2, #40]	@ 0x28
	bx	lr

/* ---- f_03F2A4 @ 0x03F2A4 (68 B) ---- */
	.section .t03F2A4,"ax",%progbits
	.global _f03F2A4
_f03F2A4:
	ldr	r2, [pc, #196]	@ 0x3f370
	str	r1, [r2, #64]	@ 0x40
	str	r0, [r2, #68]	@ 0x44
	mov	r0, #512	@ 0x200
	str	r0, [r2, #72]	@ 0x48
	ldr	r0, [pc, #184]	@ 0x3f378
	str	r0, [r2, #108]	@ 0x6c
	mov	r0, #0
	str	r0, [r2, #112]	@ 0x70
	str	r0, [r2, #116]	@ 0x74
	ldr	r0, [r2, #104]	@ 0x68
	orr	r0, r0, #8
	str	r0, [r2, #104]	@ 0x68
	ldr	r0, [r2, #104]	@ 0x68
	orr	r0, r0, #1
	str	r0, [r2, #104]	@ 0x68
	bx	lr

/* ---- f_03F2E8 @ 0x03F2E8 (48 B) ---- */
	.section .t03F2E8,"ax",%progbits
	.global _f03F2E8
_f03F2E8:
	ldr	r2, [pc, #128]	@ 0x3f370
	mov	r0, #0
	ldr	r1, [r2, #100]	@ 0x64
	tst	r1, #5
	beq _a03F308
	add	r0, r0, #1
	cmp	r0, #9437184	@ 0x900000
	bcc _a03F2F0
	ldr	r0, [r2, #104]	@ 0x68
	orr	r0, r0, #8
	str	r0, [r2, #104]	@ 0x68
	bx	lr

/* ---- f_03F318 @ 0x03F318 (132 B) ---- */
	.section .t03F318,"ax",%progbits
	.global _f03F318
_f03F318:
	push	{r4, lr}
	ldr	r4, [pc, #52]	@ 0x3f358
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq _a03F334
	mov	r0, #0
	pop	{r4, pc}
	ldr	r0, [pc, #76]	@ 0x3f388
	add	r1, pc, #60	@ 0x3c
	bl _a04D828
	cmp	r0, #0
	strgt	r0, [r4, #4]
	mvnle	r0, #0
	bgt _a03F32C
	pop	{r4, pc}
	stmda	r0!, {r2, r3, r5, r8, sl, ip}
	addcs	r5, r3, ip, asr #3
	stmda	r0!, {ip}
	subcs	r5, r2, r4, ror #1
	ldc2l	4, cr0, [lr], #272	@ 0x110
	/* 3F368: ldrdcs	r5, [r3], r4 */
	.word 0x208351D4
	/* 3F36C: ldc2l	0, cr1, [lr] */
	.word 0xFCFE1000
	/* 3F370: stmda	r0!, {}	@ <UNPREDICTABLE> */
	.word 0xE8200000
	andseq	r6, r2, r0, ror #4
	eoreq	r2, r6, r9, ror #4
	/* 3F37C: mcrmi	4, 2, r4, cr9, cr3, {2} */
	.word 0x4E494453
	/* 3F380: mcrmi	15, 2, r5, cr9, cr4, {2} */
	.word 0x4E495F54
	andeq	r0, r0, r9, asr #32
	/* 3F388: strdcs	r5, [r2], #-0 */
	.word 0x204250F0
	mov	r1, r0
	ldr	r0, [pc, #-64]	@ 0x3f358
	ldr	r0, [r0, #4]
	b _a04FF80

/* ---- f_03F39C @ 0x03F39C (84 B) ---- */
	.section .t03F39C,"ax",%progbits
	.global _f03F39C
_f03F39C:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [pc, #160]	@ 0x3f44c
	sub	sp, sp, #8
	ldr	r4, [pc, #-92]	@ 0x3f358
	add	r3, sp, #4
	mov	r2, #0
	smull	r1, r0, r0, r1
	asr	r1, r0, #2
	sub	r0, r1, r0, asr #31
	mov	r1, r5
	str	r0, [sp]
	ldr	r0, [r4, #4]
	bl _a051864
	mov	r6, r0
	ldr	r0, [r4, #4]
	mvn	r1, r5
	bl _a04DDD8
	add	sp, sp, #8
	mov	r0, r6
	pop	{r4, r5, r6, pc}

/* ---- f_03F3F0 @ 0x03F3F0 (48 B) ---- */
	.section .t03F3F0,"ax",%progbits
	.global _f03F3F0
_f03F3F0:
	push	{r4, r5, r6, lr}
	mov	r4, #0
	mov	r0, r4
	lsl	r5, r0, #1
	bl _a001D54
	add	r4, r4, #1
	orr	r0, r0, r5
	cmp	r4, #32
	bcc _a03F3FC
	cmp	r0, #0
	movne	r0, #1
	pop	{r4, r5, r6, pc}

/* ---- f_03F420 @ 0x03F420 (52 B) ---- */
	.section .t03F420,"ax",%progbits
	.global _f03F420
_f03F420:
	ldr	r0, [pc, #40]	@ 0x3f450
	sub	sp, sp, #4
	ldrh	r0, [r0, #28]
	and	r0, r0, #128	@ 0x80
	strh	r0, [sp]
	ldrh	r0, [sp]
	add	sp, sp, #4
	cmp	r0, #0
	moveq	r0, #1
	movne	r0, #0
	bx	lr
	strbtvs	r6, [r6], -r7, ror #12
	stmda	r4, {sp, lr, pc}

/* ---- f_03F454 @ 0x03F454 (136 B) ---- */
	.section .t03F454,"ax",%progbits
	.global _f03F454
_f03F454:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r6, [pc, #2312]	@ 0x3fd6c
	mov	r0, #256	@ 0x100
	strh	r0, [r6, #240]	@ 0xf0
	tst	r4, #31
	ldrne	r5, [pc, #2300]	@ 0x3fd70
	moveq	r5, r4
	mov	r1, #512	@ 0x200
	mov	r0, r5
	bl _a03F22C
	mov	r1, r6
	mov	r0, r5
	bl _a03F230
	mov	r1, #500	@ 0x1f4
	mov	r0, #4
	bl _a03F39C
	mov	r6, r0
	bl _a03F274
	mov	r1, #512	@ 0x200
	mov	r0, r5
	bl _a03F22C
	cmp	r6, #0
	mvnne	r0, #14
	bne _a03F4D8
	tst	r4, #31
	movwne	r0, #511	@ 0x1ff
	beq _a03F4D4
	ldrb	r1, [r5], #1
	subs	r0, r0, #1
	strb	r1, [r4], #1
	bcs _a03F4C4
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_03F4DC @ 0x03F4DC (116 B) ---- */
	.section .t03F4DC,"ax",%progbits
	.global _f03F4DC
_f03F4DC:
	push	{r4, r5, r6, lr}
	mov	r1, #256	@ 0x100
	ldr	r4, [pc, #2176]	@ 0x3fd6c
	strh	r1, [r4, #240]	@ 0xf0
	tst	r0, #31
	moveq	r5, r0
	beq _a03F514
	ldr	r1, [pc, #2160]	@ 0x3fd70
	movw	r2, #511	@ 0x1ff
	ldrb	r3, [r0], #1
	subs	r2, r2, #1
	strb	r3, [r1], #1
	bcs _a03F500
	ldr	r5, [pc, #2136]	@ 0x3fd70
	mov	r1, #512	@ 0x200
	mov	r0, r5
	bl _a03F224
	mov	r1, r5
	mov	r0, r4
	bl _a03F2A4
	mov	r1, #500	@ 0x1f4
	mov	r0, #4
	bl _a03F39C
	mov	r4, r0
	bl _a03F2E8
	cmp	r4, #0
	mvnne	r4, #15
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_03F550 @ 0x03F550 (20 B) ---- */
	.section .t03F550,"ax",%progbits
	.global _f03F550
_f03F550:
	push	{r4, lr}
	/* 3F554: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	pop	{r4, lr}
	mov	r0, #4
	b _a03F38C

/* ---- f_03F564 @ 0x03F564 (20 B) ---- */
	.section .t03F564,"ax",%progbits
	.global _f03F564
_f03F564:
	push	{r4, lr}
	bl _a03F3F0
	cmp	r0, #0
	mvnne	r0, #5
	pop	{r4, pc}

/* ---- f_03F578 @ 0x03F578 (180 B) ---- */
	.section .t03F578,"ax",%progbits
	.global _f03F578
_f03F578:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r6, [pc, #2020]	@ 0x3fd6c
	mov	r4, #0
	ldrh	r1, [r6, #30]
	tst	r1, #16384	@ 0x4000
	bne _a03F5AC
	tst	r1, #8192	@ 0x2000
	beq _a03F5AC
	cmp	r4, #9437184	@ 0x900000
	bcc _a03F5DC
	mvn	r0, #0
	pop	{r4, r5, r6, pc}
	bfc	r1, #7, #8
	cmp	r1, #0
	beq _a03F5C0
	mvn	r0, #8
	pop	{r4, r5, r6, pc}
	bl _a03F564
	cmp	r0, #0
	bne _a03F5A8
	add	r4, r4, #1
	cmp	r4, #9437184	@ 0x900000
	bcc _a03F588
	b _a03F5A4
	cmn	r5, #1
	beq _a03F60C
	cmp	r5, #0
	moveq	r0, #320	@ 0x140
	beq _a03F610
	cmp	r5, #1
	beq _a03F60C
	cmp	r5, #2
	moveq	r0, #256	@ 0x100
	mvnne	r0, #7
	beq _a03F610
	pop	{r4, r5, r6, pc}
	movw	r0, #257	@ 0x101
	strh	r0, [r6, #36]	@ 0x24
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	ldr	r1, [pc, #1864]	@ 0x3fd6c
	mov	r0, #512	@ 0x200
	strh	r0, [r1, #36]	@ 0x24
	bx	lr

/* ---- f_03F62C @ 0x03F62C (12 B) ---- */
	.section .t03F62C,"ax",%progbits
	.global _f03F62C
_f03F62C:
	ldr	r1, [pc, #1848]	@ 0x3fd6c
	strh	r0, [r1, #38]	@ 0x26
	bx	lr

/* ---- f_03F638 @ 0x03F638 (12 B) ---- */
	.section .t03F638,"ax",%progbits
	.global _f03F638
_f03F638:
	ldr	r1, [pc, #1836]	@ 0x3fd6c
	strh	r0, [r1, #10]
	bx	lr

/* ---- f_03F644 @ 0x03F644 (12 B) ---- */
	.section .t03F644,"ax",%progbits
	.global _f03F644
_f03F644:
	ldr	r1, [pc, #1824]	@ 0x3fd6c
	strh	r0, [r1, #8]
	bx	lr

/* ---- f_03F650 @ 0x03F650 (52 B) ---- */
	.section .t03F650,"ax",%progbits
	.global _f03F650
_f03F650:
	push	{r4, lr}
	bl _a03F420
	cmp	r0, #0
	mvnne	r0, #6
	pop	{r4, pc}
	mvn	r0, #8
	bx	lr
	mvn	r0, #9
	bx	lr
	mov	r0, #4
	bx	lr
	mov	r0, #5
	bx	lr

/* ---- f_03F684 @ 0x03F684 (28 B) ---- */
	.section .t03F684,"ax",%progbits
	.global _f03F684
_f03F684:
	ldr	r0, [pc, #1760]	@ 0x3fd6c
	mov	r1, #0
	strh	r1, [r0, #224]	@ 0xe0
	mov	r1, #1
	strh	r1, [r0, #224]	@ 0xe0
	mov	r0, #0
	bx	lr

/* ---- f_03F6A0 @ 0x03F6A0 (72 B) ---- */
	.section .t03F6A0,"ax",%progbits
	.global _f03F6A0
_f03F6A0:
	push	{r4, lr}
	mov	r0, #1
	bl _a001D3C
	mov	r0, #0
	pop	{r4, pc}
	b _a03F61C
	ldr	r1, [pc, #1708]	@ 0x3fd6c
	cmp	r0, #2
	movweq	r0, #16622	@ 0x40ee
	movwne	r0, #49390	@ 0xc0ee
	strh	r0, [r1, #40]	@ 0x28
	bx	lr
	bx	lr
	bx	lr
	bx	lr
	bx	lr
	mvn	r0, #8
	bx	lr

/* ---- f_03F6E8 @ 0x03F6E8 (148 B) ---- */
	.section .t03F6E8,"ax",%progbits
	.global _f03F6E8
_f03F6E8:
	push	{r4, r5, r6, r7, r8, lr}
	cmp	r0, #1
	ldr	r4, [pc, #1660]	@ 0x3fd74
	moveq	r5, #1
	beq _a03F728
	cmp	r0, #2
	moveq	r5, #4
	beq _a03F728
	ldr	r4, [pc, #1640]	@ 0x3fd78
	cmp	r0, #3
	moveq	r5, #512	@ 0x200
	beq _a03F728
	cmp	r0, #4
	mvnne	r0, #1
	moveq	r5, #256	@ 0x100
	bne _a03F758
	mov	r6, #0
	ldr	r7, [pc, #1592]	@ 0x3fd6c
	ldrh	r0, [r4]
	bics	r0, r5, r0
	beq _a03F74C
	ldrh	r0, [r7, #30]
	tst	r0, #72	@ 0x48
	beq _a03F75C
	b _a03F774
	mvn	r0, r5
	strh	r0, [r4]
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	bl _a03F564
	cmp	r0, #0
	bne _a03F758
	add	r6, r6, #1
	cmp	r6, #9437184	@ 0x900000
	bcc _a03F730
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_03F77C @ 0x03F77C (136 B) ---- */
	.section .t03F77C,"ax",%progbits
	.global _f03F77C
_f03F77C:
	ldr	r3, [pc, #1512]	@ 0x3fd6c
	ldrh	ip, [r3, #28]
	bic	ip, ip, #7
	strh	ip, [r3, #28]
	ldrh	ip, [r3, #30]
	and	ip, ip, #2048	@ 0x800
	strh	ip, [r3, #30]
	asr	ip, r2, #16
	strh	ip, [r3, #6]
	strh	r2, [r3, #4]
	ldrh	ip, [r3, #30]
	tst	ip, #16384	@ 0x4000
	mvnne	r0, #8
	bne _a03F7E8
	cmp	r1, #0
	beq _a03F7CC
	ldr	r1, [pc, #1464]	@ 0x3fd7c
	add	r0, r1, r0, lsl #1
	ldrh	r0, [r0]
	b _a03F7E0
	cmp	r0, #7
	beq _a03F7EC
	ldr	r1, [pc, #1444]	@ 0x3fd80
	add	r0, r1, r0, lsl #1
	ldrh	r0, [r0]
	strh	r0, [r3]
	mov	r0, #0
	bx	lr
	ldr	r0, [pc, #1420]	@ 0x3fd80
	cmp	r2, #0
	ldrh	r0, [r0, #14]
	orrne	r0, r0, #1280	@ 0x500
	orreq	r0, r0, #768	@ 0x300
	b _a03F7E0

/* ---- f_03F804 @ 0x03F804 (36 B) ---- */
	.section .t03F804,"ax",%progbits
	.global _f03F804
_f03F804:
	push	{r4, lr}
	mov	r0, #1
	bl _a03F6E8
	cmp	r0, #0
	ldreq	r0, [pc, #1360]	@ 0x3fd6c
	mvnne	r0, #0
	ldrheq	r0, [r0, #30]
	bfceq	r0, #7, #8
	pop	{r4, pc}

/* ---- f_03F828 @ 0x03F828 (16 B) ---- */
	.section .t03F828,"ax",%progbits
	.global _f03F828
_f03F828:
	push	{r4, lr}
	bl _a03F77C
	pop	{r4, lr}
	b _a03F804

/* ---- f_03F838 @ 0x03F838 (192 B) ---- */
	.section .t03F838,"ax",%progbits
	.global _f03F838
_f03F838:
	ldr	r2, [pc, #1324]	@ 0x3fd6c
	cmp	r0, #1
	cmpne	r0, #6
	mov	r3, #0
	add	r1, r1, #688	@ 0x2b0
	beq _a03F8D8
	cmp	r0, #7
	cmpne	r0, #3
	beq _a03F8D8
	ldrh	r0, [r2, #26]
	strb	r0, [r1]
	ldrh	r0, [r2, #24]
	lsr	r3, r0, #8
	strb	r3, [r1, #1]
	strb	r0, [r1, #2]
	ldrh	r0, [r2, #22]
	lsr	r3, r0, #8
	strb	r3, [r1, #3]
	strb	r0, [r1, #4]
	ldrh	r0, [r2, #20]
	lsr	r3, r0, #8
	strb	r3, [r1, #5]
	strb	r0, [r1, #6]
	ldrh	r0, [r2, #18]
	lsr	r3, r0, #8
	strb	r3, [r1, #7]
	strb	r0, [r1, #8]
	ldrh	r0, [r2, #16]
	lsr	r3, r0, #8
	strb	r3, [r1, #9]
	strb	r0, [r1, #10]
	ldrh	r0, [r2, #14]
	lsr	r3, r0, #8
	strb	r3, [r1, #11]
	strb	r0, [r1, #12]
	ldrh	r0, [r2, #12]
	lsr	r2, r0, #8
	strb	r2, [r1, #13]
	strb	r0, [r1, #14]
	bx	lr
	str	r3, [r1]
	ldrh	r0, [r2, #14]
	orr	r0, r3, r0, lsl #16
	str	r0, [r1]
	ldrh	r2, [r2, #12]
	orr	r0, r0, r2
	str	r0, [r1]
	bx	lr

/* ---- f_03F8F8 @ 0x03F8F8 (152 B) ---- */
	.section .t03F8F8,"ax",%progbits
	.global _f03F8F8
_f03F8F8:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r4, r1
	mov	r6, r0
	bl _a03F62C
	mov	r0, r4
	bl _a03F638
	cmp	r4, #1
	moveq	r0, #0
	movne	r0, #256	@ 0x100
	bl _a03F644
	mov	r4, #0
	mov	r3, r5
	mov	r2, r6
	mov	r1, #0
	mov	r0, #16
	bl _a03F828
	cmp	r0, #0
	beq _a03F954
	add	r4, r4, #1
	cmp	r4, #3
	blt _a03F928
	b _a03F95C
	cmp	r4, #3
	blt _a03F964
	mvn	r0, #8
	pop	{r4, r5, r6, pc}
	mov	r1, r5
	mov	r0, #1
	bl _a03F838
	movw	r1, #710	@ 0x2c6
	ldr	r2, [pc, #1032]	@ 0x3fd84
	ldr	r0, [r5, #688]	@ 0x2b0
	ldrh	r1, [r1, r5]
	ldr	r1, [r2, r1, lsl #2]
	ands	r0, r0, r1
	mvnne	r0, #22
	pop	{r4, r5, r6, pc}

/* ---- f_03F990 @ 0x03F990 (112 B) ---- */
	.section .t03F990,"ax",%progbits
	.global _f03F990
_f03F990:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, #0
	mov	r2, #0
	mov	r3, r5
	mov	r1, r2
	mov	r0, #12
	bl _a03F828
	cmp	r0, #0
	beq _a03F9C8
	add	r4, r4, #1
	cmp	r4, #3
	blt _a03F99C
	b _a03F9F8
	cmp	r4, #3
	bge _a03F9F8
	mov	r1, r5
	mov	r0, #1
	bl _a03F838
	movw	r1, #710	@ 0x2c6
	ldr	r2, [pc, #928]	@ 0x3fd88
	ldr	r0, [r5, #688]	@ 0x2b0
	ldrh	r1, [r1, r5]
	ldr	r1, [r2, r1, lsl #2]
	ands	r0, r0, r1
	beq _a03F9FC
	mvn	r0, #8
	pop	{r4, r5, r6, pc}

/* ---- f_03FA00 @ 0x03FA00 (4 B) ---- */
	.section .t03FA00,"ax",%progbits
	.global _f03FA00
_f03FA00:
	ldr	r2, [pc, #868]	@ 0x3fd6c

/* ---- f_03FA04 @ 0x03FA04 (32 B) ---- */
	.section .t03FA04,"ax",%progbits
	.global _f03FA04
_f03FA04:
	push	{lr}		@ (str lr, [sp, #-4]!)
	ldrh	r3, [r2, #36]	@ 0x24
	ldrh	ip, [r2, #40]	@ 0x28
	mov	r0, #2
	bl _a03F684
	strh	r3, [r2, #36]	@ 0x24
	strh	ip, [r2, #40]	@ 0x28
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_03FA24 @ 0x03FA24 (316 B) ---- */
	.section .t03FA24,"ax",%progbits
	.global _f03FA24
_f03FA24:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r2
	mov	r5, r1
	mov	r9, r0
	mov	r7, r3
	mov	r2, r3
	mov	r1, r6
	mov	r0, #512	@ 0x200
	bl _a03F8F8
	cmp	r0, #0
	bne _a03FAD0
	ldr	r8, [pc, #788]	@ 0x3fd6c
	ldrh	r0, [r8, #216]	@ 0xd8
	orr	r0, r0, #2
	strh	r0, [r8, #216]	@ 0xd8
	cmp	r6, #1
	mov	r4, #0
	bne _a03FA98
	mov	r3, r7
	mov	r2, r9
	mov	r1, #0
	mov	r0, #17
	bl _a03F828
	cmp	r0, #0
	beq _a03FAC4
	add	r4, r4, #1
	cmp	r4, #3
	blt _a03FA6C
	b _a03FACC
	mov	r3, r7
	mov	r2, r9
	mov	r1, #0
	mov	r0, #18
	bl _a03F828
	cmp	r0, #0
	beq _a03FAC4
	add	r4, r4, #1
	cmp	r4, #3
	blt _a03FA98
	b _a03FACC
	cmp	r4, #3
	blt _a03FAD4
	mvn	r0, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r1, r7
	mov	r0, #1
	bl _a03F838
	movw	r1, #710	@ 0x2c6
	ldr	r2, [pc, #672]	@ 0x3fd8c
	ldr	r0, [r7, #688]	@ 0x2b0
	ldrh	r1, [r1, r7]
	ldr	r1, [r2, r1, lsl #2]
	tst	r0, r1
	mvnne	r0, #21
	bne _a03FAD0
	cmp	r6, #0
	mov	r4, #0
	bls _a03FB40
	mov	r0, r5
	bl _a03F454
	cmp	r0, #0
	beq _a03FB2C
	ldrh	r1, [r8, #216]	@ 0xd8
	bic	r1, r1, #2
	strh	r1, [r8, #216]	@ 0xd8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r0, r4, #1
	add	r5, r5, #512	@ 0x200
	uxth	r4, r0
	cmp	r4, r6
	bcc _a03FB0C
	ldrh	r0, [r8, #216]	@ 0xd8
	bic	r0, r0, #2
	strh	r0, [r8, #216]	@ 0xd8
	mov	r0, #2
	bl _a03F6E8
	cmp	r0, #0
	mvnne	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_03FB60 @ 0x03FB60 (208 B) ---- */
	.section .t03FB60,"ax",%progbits
	.global _f03FB60
_f03FB60:
	push	{r4, r5, r6, r7, r8, lr}
	cmp	r2, #2
	mov	r6, r3
	mov	r5, r1
	mov	r4, r0
	beq _a03FB90
	bl _a03FA24
	movs	r4, r0
	beq _a03FB88
	bl _a03FA00
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r2, #1
	bl _a03FA24
	movs	r7, r0
	beq _a03FBAC
	bl _a03FA00
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #704	@ 0x2c0
	mov	r3, r6
	mov	r2, #1
	add	r1, r5, #512	@ 0x200
	ldrh	r0, [r0, r6]
	cmp	r0, #2
	addne	r0, r4, #512	@ 0x200
	addeq	r0, r4, #1
	bl _a03FA24
	movs	r4, r0
	beq _a03FB88
	b _a03FB84
	push	{r4, r5}
	mov	r4, #0
	cmp	r4, r1, lsr #2
	mov	r3, r4
	ldrlt	ip, [pc, #376]	@ 0x3fd6c
	bge _a03FC24
	ldr	r2, [ip, #48]	@ 0x30
	add	r3, r3, #1
	cmp	r3, r1, lsr #2
	strb	r2, [r0]
	lsr	r5, r2, #8
	strb	r5, [r0, #1]
	lsr	r5, r2, #16
	strb	r5, [r0, #2]
	lsr	r2, r2, #24
	strb	r2, [r0, #3]
	add	r0, r0, #4
	blt _a03FBF4
	mov	r0, r4
	pop	{r4, r5}
	bx	lr

/* ---- f_03FC30 @ 0x03FC30 (356 B) ---- */
	.section .t03FC30,"ax",%progbits
	.global _f03FC30
_f03FC30:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r2
	mov	r5, r1
	mov	r9, r0
	mov	r7, r3
	mov	r2, r3
	mov	r1, r6
	mov	r0, #512	@ 0x200
	bl _a03F8F8
	cmp	r0, #0
	bne _a03FCDC
	ldr	r8, [pc, #264]	@ 0x3fd6c
	ldrh	r0, [r8, #216]	@ 0xd8
	orr	r0, r0, #2
	strh	r0, [r8, #216]	@ 0xd8
	cmp	r6, #1
	mov	r4, #0
	bne _a03FCA4
	mov	r3, r7
	mov	r2, r9
	mov	r1, #0
	mov	r0, #24
	bl _a03F828
	cmp	r0, #0
	beq _a03FCD0
	add	r4, r4, #1
	cmp	r4, #3
	blt _a03FC78
	b _a03FCD8
	mov	r3, r7
	mov	r2, r9
	mov	r1, #0
	mov	r0, #25
	bl _a03F828
	cmp	r0, #0
	beq _a03FCD0
	add	r4, r4, #1
	cmp	r4, #3
	blt _a03FCA4
	b _a03FCD8
	cmp	r4, #3
	blt _a03FCE0
	mvn	r0, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r1, r7
	mov	r0, #1
	bl _a03F838
	movw	r1, #710	@ 0x2c6
	ldr	r2, [pc, #152]	@ 0x3fd90
	ldr	r0, [r7, #688]	@ 0x2b0
	ldrh	r1, [r1, r7]
	ldr	r1, [r2, r1, lsl #2]
	tst	r0, r1
	mvnne	r0, #20
	bne _a03FCDC
	cmp	r6, #0
	mov	r4, #0
	bls _a03FD4C
	mov	r0, r5
	bl _a03F4DC
	cmp	r0, #0
	beq _a03FD38
	ldrh	r1, [r8, #216]	@ 0xd8
	bic	r1, r1, #2
	strh	r1, [r8, #216]	@ 0xd8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r0, r4, #1
	add	r5, r5, #512	@ 0x200
	uxth	r4, r0
	cmp	r4, r6
	bcc _a03FD18
	ldrh	r0, [r8, #216]	@ 0xd8
	bic	r0, r0, #2
	strh	r0, [r8, #216]	@ 0xd8
	mov	r0, #2
	bl _a03F6E8
	cmp	r0, #0
	mvnne	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	stmda	r4, {sp, lr, pc}
	addscs	r3, r7, r0, lsr #28
	stmda	r4, {r2, r3, r4, sp, lr, pc}
	stmda	r4, {r1, r2, r3, r4, sp, lr, pc}
	umaalcs	r5, r2, r4, r1
	subcs	r5, r2, r4, lsl r1
	subcs	r4, r2, r4, asr sp
	subcs	r4, r2, ip, asr #26
	subcs	r4, r2, ip, asr sp
	subcs	r4, r2, r4, ror #26

/* ---- f_03FD94 @ 0x03FD94 (24 B) ---- */
	.section .t03FD94,"ax",%progbits
	.global _f03FD94
_f03FD94:
	push	{r4, lr}
	bl _a03FC30
	movs	r4, r0
	/* 3FDA0: blne	0x3fa00 */
	.word 0x1BFFFF16
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_03FDAC @ 0x03FDAC (52 B) ---- */
	.section .t03FDAC,"ax",%progbits
	.global _f03FDAC
_f03FDAC:
	push	{r4, lr}
	bl _a03F094
	mov	r0, #2
	bl _a03F684
	bl _a03F02C
	cmp	r0, #0
	bne _a03FDDC
	bl _a03F318
	cmp	r0, #0
	bne _a03FDDC
	pop	{r4, lr}
	b _a03F0AC
	pop	{r4, pc}

/* ---- f_03FDE0 @ 0x03FDE0 (76 B) ---- */
	.section .t03FDE0,"ax",%progbits
	.global _f03FDE0
_f03FDE0:
	push	{r4, lr}
	/* 3FDE4: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r1, [pc, #-132]	@ 0x3fd6c
	ldrh	r0, [r1, #30]
	tst	r0, #256	@ 0x100
	beq _a03FE0C
	mvn	r0, #256	@ 0x100
	strh	r0, [r1, #30]
	mov	r0, #1
	pop	{r4, lr}
	b _a03F38C
	tst	r0, #512	@ 0x200
	beq _a03FE28
	mvn	r0, #512	@ 0x200
	strh	r0, [r1, #30]
	mov	r0, #2
	pop	{r4, lr}
	b _a03F38C
	pop	{r4, pc}

/* ---- f_03FE2C @ 0x03FE2C (940 B) ---- */
	.section .t03FE2C,"ax",%progbits
	.global _f03FE2C
_f03FE2C:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	cmp	r2, #0
	sub	sp, sp, #12
	mov	r4, r0
	mov	r9, #0
	mov	sl, #1
	beq _a03FE60
	cmp	r2, #1
	rsb	r0, r1, #0
	beq _a03FE7C
	cmp	r2, #2
	beq _a03FEB4
	b _a0401A4
	cmp	r1, #0
	blt _a03FECC
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, r1
	movcs	r6, r1
	bcc _a03FECC
	b _a03FEE0
	cmp	r1, #0
	ble _a03FE9C
	ldr	r0, [r4, #44]	@ 0x2c
	ldr	r2, [r4, #40]	@ 0x28
	sub	r0, r0, r2
	cmp	r0, r1
	bcc _a03FECC
	b _a03FEAC
	bge _a03FEAC
	ldr	r2, [r4, #40]	@ 0x28
	cmp	r2, r0
	bcc _a03FECC
	ldr	r0, [r4, #40]	@ 0x28
	b _a03FEDC
	cmp	r1, #0
	bgt _a03FECC
	bge _a03FED8
	ldr	r2, [r4, #44]	@ 0x2c
	cmp	r2, r0
	bcs _a03FED8
	mvn	r0, #12
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r4, #44]	@ 0x2c
	add	r6, r0, r1
	ldrb	r0, [r4, #1090]	@ 0x442
	cmp	r0, #0
	mvneq	r0, #5
	beq _a03FED0
	ldr	r0, [r4, #40]	@ 0x28
	cmp	r0, r6
	beq _a0401CC
	ldr	r8, [r4]
	ldr	fp, [r4, #568]	@ 0x238
	ldr	r1, [r8, #108]	@ 0x6c
	mov	r0, fp
	bl _a055148
	mov	r7, r0
	ldr	r0, [r4, #20]
	mov	r5, #0
	cmp	r0, fp
	bcc _a03FFDC
	ldr	r1, [r4, #32]
	mov	r0, r8
	bl _a043AFC
	cmp	r0, #0
	bne _a03FF48
	ldr	r0, [r4, #32]
	sub	r0, r0, r7
	add	r0, r0, #1
	str	r0, [r4, #32]
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq _a03FF7C
	ldr	r0, [r4]
	uxth	r3, r7
	ldr	r2, [r4, #4]
	ldr	r1, [r4, #32]
	bl _a043D04
	cmp	r0, #0
	bne _a03FED0
	mov	r0, #1
	str	r5, [r4, #8]
	strb	r0, [r4, #1100]	@ 0x44c
	ldrd	r0, [r4, #40]	@ 0x28
	cmp	r0, r1
	bcs _a03FFDC
	ldr	r0, [r4, #32]
	sub	r1, r7, #1
	ldr	r3, [sp, #24]
	mov	r2, sp
	add	r1, r1, r0
	ldr	r0, [r4]
	bl _a0491AC
	cmp	r0, #0
	bne _a03FED0
	ldr	r1, [sp]
	cmp	r1, #0
	beq _a03FFD0
	ldr	r0, [r4]
	uxth	r3, r7
	ldr	r2, [r4, #4]
	bl _a043C54
	cmp	r0, #0
	bne _a03FED0
	ldr	r0, [sp]
	str	r0, [r4, #32]
	str	r5, [r4, #20]
	ldr	r0, [r4]
	str	r0, [sp, #8]
	ldr	r0, [r0, #108]	@ 0x6c
	mov	r1, r0
	str	r0, [sp, #4]
	mov	r0, r6
	bl _a055148
	ldr	r8, [r4, #40]	@ 0x28
	mov	fp, r0
	ldr	r1, [sp, #4]
	mov	r0, r8
	bl _a055148
	subs	fp, fp, r0
	bne _a04001C
	cmp	r8, r6
	bne _a04015C
	ldr	r1, [r4, #32]
	str	r1, [sp, #4]
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq _a040054
	ldr	r2, [r4, #4]
	uxth	r3, r7
	ldr	r0, [sp, #8]
	bl _a043D04
	cmp	r0, #0
	bne _a03FED0
	mov	r0, #1
	str	r5, [r4, #8]
	strb	r0, [r4, #1100]	@ 0x44c
	cmp	fp, #0
	ble _a040078
	ldr	r0, [r4]
	ldr	r1, [r0, #108]	@ 0x6c
	ldr	r0, [r4, #20]
	bl _a055148
	ldr	r1, [r4, #32]
	add	r5, r0, r1
	b _a0400A0
	ldr	r5, [r4]
	mov	r0, r6
	ldr	r1, [r5, #108]	@ 0x6c
	bl _a055148
	ldr	r1, [r4, #28]
	mov	fp, r0
	mov	r0, r5
	bl _a043BC4
	mov	r5, r0
	str	r0, [r4, #32]
	cmp	fp, #0
	mov	r8, #0
	ble _a0400E8
	ldr	r0, [r4]
	ldr	r3, [sp, #24]
	mov	r2, sp
	mov	r1, r5
	bl _a0491AC
	cmp	r0, #0
	bne _a03FED0
	ldr	r5, [sp]
	cmp	r5, #0
	beq _a040180
	add	r8, r8, #1
	cmp	r8, fp
	mov	r9, #1
	str	r5, [r4, #32]
	blt _a0400AC
	cmp	r7, #1
	ble _a040134
	ldr	r0, [r4]
	mov	r1, r5
	bl _a043C10
	ldr	r2, [r4]
	mov	r1, r0
	mov	r0, r2
	bl _a043BC4
	ldr	r1, [sp, #4]
	mov	r5, r0
	ldr	r0, [r4]
	bl _a043C10
	mov	r8, r0
	ldr	r0, [r4]
	mov	r1, r5
	bl _a043C10
	cmp	r8, r0
	beq _a040158
	cmp	sl, #0
	beq _a040158
	ldr	r0, [r4]
	uxth	r3, r7
	ldr	r2, [r4, #4]
	mov	r1, r5
	bl _a043C54
	cmp	r0, #0
	bne _a03FED0
	str	r5, [r4, #32]
	str	r6, [r4, #40]	@ 0x28
	mov	r0, r6
	ldr	r1, [r4, #568]	@ 0x238
	mov	r5, r1
	bl _a055148
	cmp	r1, #0
	str	r1, [r4, #20]
	bne _a0401CC
	b _a0401B0
	ldr	r0, [r4, #44]	@ 0x2c
	str	r0, [r4, #40]	@ 0x28
	cmp	r0, r6
	ldr	r1, [r4, #568]	@ 0x238
	str	r1, [r4, #20]
	bne _a0401A4
	ldr	r5, [r4, #32]
	mov	r9, #0
	b _a0400E8
	add	sp, sp, #28
	mvn	r0, #13
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, r6
	bne _a0401CC
	cmp	r6, #0
	beq _a0401CC
	cmp	r9, #0
	streq	r5, [r4, #20]
	add	sp, sp, #28
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

