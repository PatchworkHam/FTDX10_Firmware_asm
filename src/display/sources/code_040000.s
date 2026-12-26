/*
 * DISPLAY 固件代码区 0x040000-0x04FFFF
 * 每段一个 .tXXXXXX section, 链接时放回原始地址。
 * 分支用绝对符号 _aXXXXXX; 无法由汇编器精确复现的指令用 .word + 注释。
 */
	.syntax unified
	.arm

/* ---- f_0401D8 @ 0x0401D8 (2192 B) ---- */
	.section .t0401D8,"ax",%progbits
	.global _f0401D8
_f0401D8:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, #0
	sub	sp, sp, #80	@ 0x50
	ldr	r0, [pc, #2160]	@ 0x40a5c
	mov	r7, r2
	mov	r5, r1
	str	r8, [sp, #68]	@ 0x44
	mov	sl, r8
	str	r8, [sp, #72]	@ 0x48
	mov	r9, r8
	str	r8, [sp, #64]	@ 0x40
	mov	fp, r8
	str	r8, [sp, #60]	@ 0x3c
	ldr	r0, [r0]
	str	r0, [sp, #56]	@ 0x38
	ldr	r0, [pc, #2116]	@ 0x40a60
	ldr	r4, [r0]
	bl _a04D074
	cmp	r0, #0
	beq _a040234
	mov	r1, #0
	mvn	r0, #39	@ 0x27
	b _a0402B4
	ldr	r0, [pc, #2088]	@ 0x40a64
	mov	r6, #0
	ldrsh	r1, [r0]
	cmp	r1, #0
	ble _a040318
	add	r0, r4, #1024	@ 0x400
	str	r0, [sp]
	ldrsb	r0, [r0, #66]	@ 0x42
	orrs	r0, r0, r8
	beq _a040274
	ldr	r1, [sp, #80]	@ 0x50
	add	r0, r4, #572	@ 0x23c
	bl _a0469B8
	cmp	r0, #0
	beq _a040280
	b _a0402C0
	mov	r8, #1
	mov	fp, r4
	b _a0402C0
	ldrb	r0, [r5]
	cmp	r0, #114	@ 0x72
	bne _a0402A8
	ldrb	r0, [r5, #1]
	cmp	r0, #43	@ 0x2b
	bne _a0402C0
	ldr	r0, [sp]
	ldrb	r0, [r0, #66]	@ 0x42
	cmp	r0, #1
	beq _a0402C0
	bl _a04D0A0
	mov	r1, #0
	mvn	r0, #6
	bl _a043AA0
	add	sp, sp, #92	@ 0x5c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #1948]	@ 0x40a64
	add	r6, r6, #1
	add	r4, r4, #1104	@ 0x450
	ldrsh	r0, [r0]
	cmp	r6, r0
	blt _a040248
	cmp	r8, #0
	beq _a040318
	cmp	fp, #0
	beq _a040328
	ldr	r0, [sp, #80]	@ 0x50
	ldrsb	r0, [r0]
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	add	r1, sp, #56	@ 0x38
	bl _a043B5C
	movs	r4, r0
	beq _a040338
	bl _a04D0A0
	mov	r1, #0
	mov	r0, r4
	b _a0402B4
	bl _a04D0A0
	mov	r1, #0
	mvn	r0, #9
	b _a0402B4
	bl _a04D0A0
	mov	r1, #0
	mvn	r0, #12
	b _a0402B4
	ldr	r0, [sp, #56]	@ 0x38
	mov	r4, fp
	mov	r2, #1104	@ 0x450
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	mov	r0, fp
	bl _a04C38C
	mov	r0, #255	@ 0xff
	strb	r0, [r4, #1090]	@ 0x442
	bl _a04D0A0
	ldr	r0, [sp, #56]	@ 0x38
	bl _a043B94
	movs	r6, r0
	bne _a040398
	ldrb	r0, [r5]
	cmp	r0, #114	@ 0x72
	bne _a040388
	ldrb	r0, [r5, #1]
	cmp	r0, #43	@ 0x2b
	bne _a0403A4
	ldr	r0, [sp, #56]	@ 0x38
	bl _a043BB4
	movs	r6, r0
	beq _a0403A4
	mov	r1, #0
	strb	sl, [r4, #1090]	@ 0x442
	b _a0402B4
	ldr	r0, [sp, #56]	@ 0x38
	mov	r2, #32
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, sp, #24
	bl _a04C38C
	ldr	r0, [sp, #56]	@ 0x38
	add	fp, sp, #64	@ 0x40
	str	r0, [r4]
	ldr	r0, [sp, #80]	@ 0x50
	add	r8, r0, #2
	ldr	r0, [sp, #56]	@ 0x38
	ldr	r1, [r0, #52]	@ 0x34
	str	r1, [sp, #20]
	ldrb	r0, [r0, #16]
	cmp	r0, #32
	beq _a0404E4
	mov	r1, r7
	mov	r0, r8
	bl _a04648C
	movs	r8, r0
	beq _a04044C
	ldrb	r0, [r7]
	cmp	r0, #0
	beq _a04044C
	ldr	r0, [sp, #56]	@ 0x38
	mov	r3, #0
	add	r2, sp, #24
	mov	r1, r7
	strd	sl, [sp]
	str	r7, [sp, #8]
	bl _a045034
	mov	r6, r0
	ldrb	r0, [r8]
	cmp	r0, #0
	beq _a04045C
	cmp	r6, #0
	beq _a0404B0
	mov	r1, #0
	strb	sl, [r4, #1090]	@ 0x442
	mvn	r0, #3
	b _a0402B4
	strb	sl, [r4, #1090]	@ 0x442
	mov	r1, #0
	mvn	r0, #0
	b _a0402B4
	cmp	r6, #0
	bne _a040478
	mov	r1, #16
	ldrsb	r0, [sp, #35]	@ 0x23
	bl _a046934
	cmp	r0, #0
	beq _a040488
	ldrb	r0, [r5]
	cmp	r0, #114	@ 0x72
	bne _a0404C4
	b _a040498
	ldrb	r0, [r5]
	cmp	r0, #114	@ 0x72
	bne _a040590
	b _a0404A0
	cmp	r6, #0
	beq _a0404C4
	mov	r1, #0
	strb	sl, [r4, #1090]	@ 0x442
	mvn	r0, #2
	b _a0402B4
	ldrsb	r0, [sp, #35]	@ 0x23
	mov	r1, #16
	bl _a046934
	cmp	r0, #0
	bne _a04043C
	ldrb	r0, [r8]
	cmp	r0, #0
	beq _a0405E0
	ldr	r0, [sp, #56]	@ 0x38
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	str	r0, [sp, #20]
	ldrb	r0, [r8]
	cmp	r0, #0
	beq _a0405E0
	mov	r1, r7
	mov	r0, r8
	bl _a04648C
	movs	r8, r0
	beq _a04044C
	ldrb	r0, [r7]
	cmp	r0, #0
	beq _a04044C
	add	r0, sp, #60	@ 0x3c
	ldr	r9, [sp, #20]
	add	r3, sp, #24
	str	r0, [sp, #12]
	mov	r2, r7
	str	r7, [sp, #16]
	strd	sl, [sp, #4]
	mov	r1, r9
	ldr	r0, [sp, #56]	@ 0x38
	str	sl, [sp]
	bl _a045B04
	mov	r6, r0
	ldrb	r0, [r8]
	cmp	r0, #0
	beq _a040558
	cmp	r6, #0
	beq _a0405AC
	b _a0406B0
	cmp	r6, #0
	bne _a040574
	mov	r1, #16
	ldrsb	r0, [sp, #35]	@ 0x23
	bl _a046934
	cmp	r0, #0
	beq _a040584
	ldrb	r0, [r5]
	cmp	r0, #114	@ 0x72
	bne _a0405C0
	b _a0405A0
	ldrb	r0, [r5]
	cmp	r0, #114	@ 0x72
	beq _a0404A0
	mov	r1, #0
	strb	sl, [r4, #1090]	@ 0x442
	mvn	r0, #1
	b _a0402B4
	cmp	r6, #0
	bne _a0404A0
	b _a0405C0
	ldrsb	r0, [sp, #35]	@ 0x23
	mov	r1, #16
	bl _a046934
	cmp	r0, #0
	bne _a04043C
	ldr	r0, [sp, #56]	@ 0x38
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	str	r0, [sp, #20]
	ldrb	r0, [r8]
	cmp	r0, #0
	bne _a0404F0
	mov	r8, #1
	ldrsb	r0, [r5]
	cmp	r0, #97	@ 0x61
	beq _a040604
	cmp	r0, #114	@ 0x72
	beq _a040774
	cmp	r0, #119	@ 0x77
	beq _a040840
	b _a0407A8
	cmp	r6, #0
	beq _a0406C0
	ldr	r0, [sp, #56]	@ 0x38
	mov	r2, #32
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, sp, #24
	bl _a04C38C
	mov	r0, #32
	mov	r2, #7
	strb	r0, [sp, #35]	@ 0x23
	mov	r1, r4
	add	r0, sp, #24
	bl _a0466E8
	cmp	r9, #0
	beq _a040678
	add	r0, sp, #60	@ 0x3c
	str	r0, [sp, #12]
	add	r3, sp, #24
	str	r7, [sp, #16]
	mov	r2, r7
	str	r8, [sp]
	mov	r1, r9
	strd	sl, [sp, #4]
	ldr	r0, [sp, #56]	@ 0x38
	bl _a045B04
	mov	r6, r0
	ldr	r0, [sp, #60]	@ 0x3c
	b _a0406A4
	ldr	r0, [sp, #56]	@ 0x38
	mov	r3, #1
	add	r2, sp, #24
	mov	r1, r7
	strd	sl, [sp]
	str	r7, [sp, #8]
	bl _a045034
	mov	r6, r0
	ldr	r0, [sp, #56]	@ 0x38
	mov	r1, #0
	bl _a043BC4
	cmp	r6, #0
	str	r0, [r4, #36]	@ 0x24
	beq _a0406C0
	mov	r1, #0
	strb	sl, [r4, #1090]	@ 0x442
	mov	r0, r6
	b _a0402B4
	ldrb	r0, [sp, #35]	@ 0x23
	tst	r0, #1
	bne _a0407A8
	mov	r0, #32
	strb	r0, [r4, #1090]	@ 0x442
	ldrb	r0, [r5, #1]
	cmp	r0, #43	@ 0x2b
	bne _a0406E8
	mov	r0, #33	@ 0x21
	strb	r0, [r4, #1090]	@ 0x442
	add	r6, sp, #24
	ldrb	r0, [sp, #35]	@ 0x23
	strb	r0, [r4, #1091]	@ 0x443
	add	r0, sp, #46	@ 0x2e
	bl _a04CB44
	add	r5, r4, #512	@ 0x200
	strh	r0, [r5, #52]	@ 0x34
	add	r0, r6, #24
	bl _a04CB44
	strh	r0, [r5, #54]	@ 0x36
	add	r0, r6, #28
	bl _a04CB80
	str	r0, [r4, #44]	@ 0x2c
	str	r0, [r4, #48]	@ 0x30
	ldr	r0, [sp, #56]	@ 0x38
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	str	r0, [r4, #28]
	mov	r1, r0
	ldr	r0, [sp, #56]	@ 0x38
	bl _a043BC4
	str	r0, [r4, #32]
	cmp	r9, #0
	ldr	r0, [sp, #64]	@ 0x40
	str	r0, [r4, #24]
	beq _a040760
	strb	r8, [r4, #1092]	@ 0x444
	ldr	r0, [sp, #60]	@ 0x3c
	b _a04076C
	ldr	r0, [sp, #56]	@ 0x38
	mov	r1, #0
	bl _a043BC4
	str	r0, [r4, #36]	@ 0x24
	b _a040A40
	ldrb	r0, [sp, #35]	@ 0x23
	tst	r0, #1
	beq _a04078C
	ldrb	r0, [r5, #1]
	cmp	r0, #43	@ 0x2b
	beq _a0407A8
	ldr	r0, [sp, #64]	@ 0x40
	cmp	r9, #0
	str	r0, [r4, #24]
	beq _a0407B8
	strb	r8, [r4, #1092]	@ 0x444
	ldr	r0, [sp, #60]	@ 0x3c
	b _a0407C4
	strb	sl, [r4, #1090]	@ 0x442
	mov	r1, #0
	mvn	r0, #4
	b _a0402B4
	ldr	r0, [sp, #56]	@ 0x38
	mov	r1, #0
	bl _a043BC4
	str	r0, [r4, #36]	@ 0x24
	strb	r8, [r4, #1090]	@ 0x442
	ldrb	r0, [r5, #1]
	cmp	r0, #43	@ 0x2b
	bne _a0407E0
	mov	r0, #17
	strb	r0, [r4, #1090]	@ 0x442
	add	r6, sp, #24
	add	r0, sp, #52	@ 0x34
	bl _a04CB80
	str	r0, [r4, #44]	@ 0x2c
	str	r0, [r4, #48]	@ 0x30
	ldr	r0, [sp, #56]	@ 0x38
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	str	r0, [r4, #28]
	mov	r1, r0
	ldr	r0, [sp, #56]	@ 0x38
	bl _a043BC4
	str	r0, [r4, #32]
	ldrb	r0, [sp, #35]	@ 0x23
	strb	r0, [r4, #1091]	@ 0x443
	add	r0, r6, #22
	bl _a04CB44
	add	r5, r4, #512	@ 0x200
	strh	r0, [r5, #52]	@ 0x34
	add	r0, r6, #24
	bl _a04CB44
	strh	r0, [r5, #54]	@ 0x36
	b _a040A40
	cmp	r6, #0
	bne _a040944
	ldrb	r0, [sp, #35]	@ 0x23
	tst	r0, #1
	bne _a0407A8
	cmp	r9, #0
	add	r0, sp, #68	@ 0x44
	beq _a040890
	add	r1, sp, #72	@ 0x48
	str	r7, [sp, #16]
	add	r3, sp, #24
	mov	r2, r7
	strd	r0, [sp, #8]
	mov	r0, #3
	str	r0, [sp]
	mov	r1, r9
	ldr	r0, [sp, #56]	@ 0x38
	str	sl, [sp, #4]
	bl _a045B04
	b _a0408B0
	str	r0, [sp, #4]
	mov	r3, #3
	ldr	r0, [sp, #56]	@ 0x38
	add	r2, sp, #24
	mov	r1, r7
	str	r7, [sp, #8]
	str	sl, [sp]
	bl _a045034
	cmp	r0, #0
	bne _a040398
	cmp	r9, #0
	beq _a0408F0
	add	r0, sp, #60	@ 0x3c
	str	r0, [sp, #12]
	mov	r0, #2
	str	r7, [sp, #16]
	add	r3, sp, #24
	str	r0, [sp]
	mov	r2, r7
	strd	sl, [sp, #4]
	mov	r1, r9
	ldr	r0, [sp, #56]	@ 0x38
	bl _a045B04
	b _a04090C
	ldr	r0, [sp, #56]	@ 0x38
	mov	r3, #2
	add	r2, sp, #24
	mov	r1, r7
	strd	sl, [sp]
	str	r7, [sp, #8]
	bl _a045034
	cmp	r0, #0
	bne _a040398
	ldr	r0, [sp, #56]	@ 0x38
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	cmp	r0, #0
	beq _a040944
	mov	r1, r0
	ldr	r0, [sp, #56]	@ 0x38
	mov	r2, r7
	bl _a0489CC
	cmp	r0, #0
	bne _a040398
	ldr	r0, [sp, #56]	@ 0x38
	mov	r2, #32
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, sp, #24
	bl _a04C38C
	mov	r0, #32
	mov	r2, #7
	strb	r0, [sp, #35]	@ 0x23
	mov	r1, r4
	add	r0, sp, #24
	bl _a0466E8
	cmp	r9, #0
	beq _a0409B0
	add	r0, sp, #60	@ 0x3c
	str	r0, [sp, #12]
	add	r3, sp, #24
	str	r7, [sp, #16]
	mov	r2, r7
	str	r8, [sp]
	mov	r1, r9
	strd	sl, [sp, #4]
	ldr	r0, [sp, #56]	@ 0x38
	bl _a045B04
	mov	r6, r0
	ldr	r0, [sp, #60]	@ 0x3c
	b _a0409DC
	ldr	r0, [sp, #56]	@ 0x38
	mov	r3, #1
	add	r2, sp, #24
	mov	r1, r7
	strd	sl, [sp]
	str	r7, [sp, #8]
	bl _a045034
	mov	r6, r0
	ldr	r0, [sp, #56]	@ 0x38
	mov	r1, #0
	bl _a043BC4
	cmp	r6, #0
	str	r0, [r4, #36]	@ 0x24
	bne _a0406B0
	mov	r0, #16
	strb	r0, [r4, #1090]	@ 0x442
	ldrb	r0, [r5, #1]
	cmp	r0, #43	@ 0x2b
	bne _a040A04
	mov	r0, #17
	strb	r0, [r4, #1090]	@ 0x442
	add	r6, sp, #24
	ldr	r0, [sp, #64]	@ 0x40
	str	r0, [r4, #24]
	ldrb	r0, [sp, #35]	@ 0x23
	strb	r0, [r4, #1091]	@ 0x443
	add	r0, sp, #46	@ 0x2e
	bl _a04CB44
	add	r5, r4, #512	@ 0x200
	strh	r0, [r5, #52]	@ 0x34
	add	r0, r6, #24
	bl _a04CB44
	strh	r0, [r5, #54]	@ 0x36
	cmp	r9, #0
	str	sl, [r4, #28]
	strbne	r8, [r4, #1092]	@ 0x444
	movw	r2, #258	@ 0x102
	ldr	r1, [sp, #80]	@ 0x50
	add	r0, r4, #572	@ 0x23c
	bl _a04C4CC
	mov	r1, r4
	mov	r0, #0
	b _a0402B4
	/* 40A5C: strdcs	r5, [r3], ip */
	.word 0x208351FC
	addcs	r5, r3, ip, ror #3
	/* 40A64: strdcs	r5, [r3], r0 */
	.word 0x208351F0

/* ---- f_040A68 @ 0x040A68 (148 B) ---- */
	.section .t040A68,"ax",%progbits
	.global _f040A68
_f040A68:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #-28]	@ 0x40a5c
	mov	r5, r2
	mov	r6, r1
	ldr	r0, [r0]
	str	r0, [sp]
	ldrsb	r0, [r4]
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	mov	r1, sp
	bl _a043B5C
	cmp	r0, #0
	beq _a040AAC
	mov	r1, #0
	bl _a043AA0
	pop	{r3, r4, r5, r6, r7, pc}
	ldr	r0, [sp]
	bl _a04CC04
	cmp	r0, #0
	beq _a040AC8
	mov	r1, #0
	mvn	r0, #36	@ 0x24
	b _a040AF4
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a0401D8
	mov	r4, r0
	bl _a04CBA0
	mov	r5, r0
	ldr	r0, [sp]
	bl _a04CCA8
	mov	r1, r4
	mov	r0, r5
	bl _a043AA0
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_040AFC @ 0x040AFC (516 B) ---- */
	.section .t040AFC,"ax",%progbits
	.global _f040AFC
_f040AFC:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [pc, #-176]	@ 0x40a5c
	mov	r7, r2
	mov	r6, r1
	ldr	r0, [r0]
	str	r0, [sp]
	bl _a0496E8
	cmp	r0, #0
	beq _a040B30
	mov	r1, #0
	bl _a043AA0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	cmp	r4, #0
	cmpne	r6, #0
	beq _a040B50
	mov	r0, r4
	bl _a046608
	cmp	r0, #0
	beq _a040B60
	b _a040B7C
	mov	r1, #0
	mvn	r0, #0
	bl _a043AA0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	ldrsb	r0, [r4]
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	mov	r1, sp
	bl _a043B5C
	cmp	r0, #0
	beq _a040B84
	mov	r1, #0
	b _a040B58
	mov	r0, r4
	bl _a04C464
	add	r2, r0, #1
	movw	r0, #4108	@ 0x100c
	mov	r1, r4
	add	r0, r0, r7
	mov	r4, r0
	bl _a04C4CC
	mov	r0, r4
	bl _a04BFAC
	mov	r2, r7
	mov	r1, r6
	mov	r0, r4
	bl _a040A68
	mov	r4, r0
	bl _a04CBA0
	cmp	r4, #0
	mov	r8, r0
	beq _a040CF4
	ldr	r0, [r4]
	ldrh	r1, [r0, #4]
	ldr	r0, [r0, #108]	@ 0x6c
	mul	r0, r1, r0
	bl _a04D2B0
	str	r0, [r4, #4]
	cmp	r0, #0
	ldr	r5, [r4]
	ldrh	r1, [r5, #4]
	ldr	r2, [r5, #108]	@ 0x6c
	mul	r1, r1, r2
	str	r1, [r4, #568]	@ 0x238
	bne _a040C14
	add	r0, r4, #52	@ 0x34
	str	r0, [r4, #4]
	ldr	r0, [r5, #108]	@ 0x6c
	str	r0, [r4, #568]	@ 0x238
	ldrsb	r0, [r6]
	cmp	r0, #114	@ 0x72
	cmpne	r0, #97	@ 0x61
	bne _a040CF4
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, #0
	beq _a040CF4
	ldr	r1, [r5, #108]	@ 0x6c
	ldr	r0, [r4, #568]	@ 0x238
	bl _a055148
	uxth	r3, r0
	ldr	r1, [r4, #32]
	mov	r0, r5
	ldr	r2, [r4, #4]
	bl _a043C54
	movs	r5, r0
	mov	r9, #0
	beq _a040C90
	ldr	r0, [r4, #4]
	add	r1, r4, #52	@ 0x34
	cmp	r0, r1
	/* 40C68: blne	0x4d2f0 */
	.word 0x1B0031A0
	ldr	r0, [r4]
	movw	r2, #518	@ 0x206
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, r4, #572	@ 0x23c
	bl _a04C38C
	strb	r9, [r4, #1090]	@ 0x442
	mov	r8, r5
	mov	r4, #0
	ldrb	r0, [r6]
	cmp	r0, #97	@ 0x61
	bne _a040CF4
	cmp	r4, #0
	beq _a040CF4
	mov	r3, r7
	mov	r2, #2
	mov	r1, #0
	mov	r0, r4
	bl _a03FE2C
	movs	r5, r0
	beq _a040CF4
	ldr	r0, [r4, #4]
	add	r1, r4, #52	@ 0x34
	cmp	r0, r1
	/* 40CCC: blne	0x4d2f0 */
	.word 0x1B003187
	ldr	r0, [r4]
	movw	r2, #518	@ 0x206
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, r4, #572	@ 0x23c
	bl _a04C38C
	strb	r9, [r4, #1090]	@ 0x442
	mov	r8, r5
	mov	r4, #0
	mov	r0, r8
	mov	r1, r4
	b _a040B58

/* ---- f_040D00 @ 0x040D00 (76 B) ---- */
	.section .t040D00,"ax",%progbits
	.global _f040D00
_f040D00:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	bl _a04D35C
	movs	r4, r0
	beq _a040D3C
	mov	r2, r0
	mov	r1, r5
	mov	r0, r6
	bl _a040AFC
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043AA0

/* ---- f_040D4C @ 0x040D4C (356 B) ---- */
	.section .t040D4C,"ax",%progbits
	.global _f040D4C
_f040D4C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r0
	ldr	r0, [pc, #-764]	@ 0x40a60
	add	r6, r5, #1024	@ 0x400
	ldr	r4, [r0]
	ldrb	r0, [r5, #1090]	@ 0x442
	cmp	r0, #1
	moveq	r0, #0
	beq _a040E54
	ldr	sl, [pc, #-788]	@ 0x40a64
	mov	r8, #0
	ldrsh	r0, [sl]
	cmp	r0, #0
	movgt	r9, #1
	ble _a040E4C
	ldrb	r0, [r6, #77]	@ 0x4d
	cmp	r0, #1
	add	r0, r4, #512	@ 0x200
	beq _a040DBC
	ldrb	r0, [r0, #60]	@ 0x3c
	cmp	r0, #0
	beq _a040E38
	add	r1, r4, #572	@ 0x23c
	add	r0, r5, #572	@ 0x23c
	bl _a0469B8
	cmp	r0, #0
	beq _a040E58
	b _a040E38
	ldrh	r0, [r0, #60]	@ 0x3c
	cmp	r0, #0
	beq _a040E38
	add	r1, r4, #572	@ 0x23c
	add	r0, r5, #572	@ 0x23c
	bl _a047FB8
	cmp	r0, #0
	bne _a040E38
	cmp	r5, r4
	beq _a040E38
	add	r7, r4, #1024	@ 0x400
	ldrb	r0, [r4, #1090]	@ 0x442
	cmp	r0, #1
	bne _a040E38
	ldr	r0, [r4, #28]
	ldr	r1, [r5, #28]
	cmp	r0, r1
	beq _a040E18
	str	r1, [r4, #28]
	ldr	r0, [r4]
	bl _a043BC4
	str	r0, [r4, #32]
	strh	r9, [r7, #78]	@ 0x4e
	ldrh	r0, [r6, #78]	@ 0x4e
	cmp	r0, #0
	strhne	r9, [r7, #78]	@ 0x4e
	ldrh	r0, [r7, #78]	@ 0x4e
	cmp	r0, #0
	beq _a040E38
	ldr	r0, [r5, #44]	@ 0x2c
	str	r0, [r4, #44]	@ 0x2c
	add	r8, r8, #1
	ldrsh	r0, [sl]
	add	r4, r4, #1104	@ 0x450
	cmp	r8, r0
	blt _a040D88
	mov	r0, #0
	strh	r0, [r6, #78]	@ 0x4e
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	cmp	r5, r4
	beq _a040E38
	add	r7, r4, #1024	@ 0x400
	ldrb	r0, [r4, #1090]	@ 0x442
	cmp	r0, #1
	bne _a040E38
	ldr	r0, [r4, #28]
	ldr	r1, [r5, #28]
	cmp	r0, r1
	beq _a040E94
	str	r1, [r4, #28]
	ldr	r0, [r4]
	bl _a043BC4
	str	r0, [r4, #32]
	strh	r9, [r7, #78]	@ 0x4e
	ldrh	r0, [r6, #78]	@ 0x4e
	cmp	r0, #0
	strhne	r9, [r7, #78]	@ 0x4e
	ldrh	r0, [r7, #78]	@ 0x4e
	cmp	r0, #0
	beq _a040E38
	b _a040E30

/* ---- f_040EB0 @ 0x040EB0 (396 B) ---- */
	.section .t040EB0,"ax",%progbits
	.global _f040EB0
_f040EB0:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	movw	r0, #3596	@ 0xe0c
	add	r7, r4, #1024	@ 0x400
	add	r0, r0, r1
	add	r6, r4, #512	@ 0x200
	str	r0, [sp]
	ldrb	r0, [r4, #1092]	@ 0x444
	cmp	r0, #0
	beq _a040F30
	ldr	r0, [r4]
	ldr	r1, [r4, #36]	@ 0x24
	mov	r2, sp
	bl _a043EA0
	cmp	r0, #0
	bne _a040FE8
	ldr	r0, [r4]
	ldr	r0, [r0, #108]	@ 0x6c
	lsr	r1, r0, #5
	ldr	r0, [r4, #24]
	bl _a055148
	ldr	r0, [sp]
	add	r5, r0, r1, lsl #5
	ldr	r1, [r4, #44]	@ 0x2c
	add	r0, r5, #28
	bl _a04CB5C
	ldrb	r0, [r7, #67]	@ 0x43
	strb	r0, [r5, #11]
	ldrb	r0, [r7, #76]	@ 0x4c
	cmp	r0, #1
	bne _a040FFC
	b _a040FEC
	ldr	r5, [r4]
	ldr	r0, [r5, #108]	@ 0x6c
	lsr	r1, r0, #5
	ldr	r0, [r4, #24]
	bl _a055148
	mov	r8, r0
	mov	r1, r0
	mov	r2, sp
	mov	r0, r5
	bl _a043F48
	cmp	r0, #0
	bne _a040FE8
	ldr	r0, [r4]
	ldr	r0, [r0, #108]	@ 0x6c
	lsr	r1, r0, #5
	ldr	r0, [r4, #24]
	bl _a055148
	ldr	r0, [sp]
	add	r5, r0, r1, lsl #5
	ldr	r1, [r4, #44]	@ 0x2c
	add	r0, r5, #28
	bl _a04CB5C
	ldrb	r0, [r7, #67]	@ 0x43
	strb	r0, [r5, #11]
	ldrb	r0, [r7, #76]	@ 0x4c
	cmp	r0, #1
	bne _a040FAC
	mov	r2, #6
	mov	r1, r4
	mov	r0, r5
	bl _a0466E8
	ldrh	r1, [r6, #52]	@ 0x34
	add	r0, r5, #22
	bl _a04CB30
	ldrh	r1, [r6, #54]	@ 0x36
	add	r0, r5, #24
	bl _a04CB30
	ldr	r0, [r4]
	ldr	r1, [r4, #28]
	ldrsb	r2, [r0, #16]
	mov	r0, r5
	bl _a0467CC
	ldr	r0, [r4]
	mov	r1, r8
	ldr	r2, [sp]
	bl _a043E48
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r2, #6
	mov	r1, r4
	mov	r0, r5
	bl _a0466E8
	ldrh	r1, [r6, #52]	@ 0x34
	add	r0, r5, #22
	bl _a04CB30
	ldrh	r1, [r6, #54]	@ 0x36
	add	r0, r5, #24
	bl _a04CB30
	ldr	r0, [r4]
	ldr	r1, [r4, #28]
	ldrsb	r2, [r0, #16]
	mov	r0, r5
	bl _a0467CC
	ldr	r0, [r4], #36	@ 0x24
	ldr	r2, [sp]
	ldr	r1, [r4]
	bl _a043DB8
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_04103C @ 0x04103C (64 B) ---- */
	.section .t04103C,"ax",%progbits
	.global _f04103C
_f04103C:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl _a04CC04
	cmp	r0, #0
	mvnne	r0, #36	@ 0x24
	bne _a041078
	mov	r1, r5
	mov	r0, r4
	bl _a040EB0
	mov	r5, r0
	ldr	r0, [r4]
	bl _a04CCA8
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_04107C @ 0x04107C (268 B) ---- */
	.section .t04107C,"ax",%progbits
	.global _f04107C
_f04107C:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r6, r1
	bl _a043B94
	cmp	r0, #0
	bne _a0410F4
	ldr	r5, [r4]
	ldr	r0, [r4, #568]	@ 0x238
	ldr	r1, [r5, #108]	@ 0x6c
	bl _a055148
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq _a041100
	ldr	r1, [r4, #32]
	cmp	r1, #0
	beq _a041100
	ldr	r2, [r4, #4]
	uxth	r3, r0
	mov	r0, r5
	bl _a043D04
	movs	r5, r0
	beq _a0410F8
	ldr	r0, [r4]
	movw	r2, #518	@ 0x206
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, r4, #572	@ 0x23c
	bl _a04C38C
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	mov	r0, #1
	strb	r0, [r4, #1100]	@ 0x44c
	movw	r0, #1090	@ 0x442
	mov	r5, #0
	ldrsb	r0, [r0, r4]
	cmp	r0, #16
	cmpne	r0, #17
	beq _a041150
	cmp	r0, #32
	cmpne	r0, #33	@ 0x21
	beq _a041150
	mov	r0, r4
	bl _a040D4C
	str	r5, [r4, #8]
	movw	r2, #518	@ 0x206
	ldr	r0, [r4]
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, r4, #572	@ 0x23c
	bl _a04C38C
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	mov	r1, r6
	mov	r0, r4
	bl _a04103C
	movs	r6, r0
	strbeq	r5, [r4, #1100]	@ 0x44c
	beq _a041124
	ldr	r0, [r4]
	movw	r2, #518	@ 0x206
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, r4, #572	@ 0x23c
	bl _a04C38C
	mov	r0, r6
	pop	{r4, r5, r6, pc}

/* ---- f_041188 @ 0x041188 (172 B) ---- */
	.section .t041188,"ax",%progbits
	.global _f041188
_f041188:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a0411B0
	mov	r0, r4
	bl _a043ABC
	cmp	r0, #0
	beq _a0411BC
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043A44
	movw	r0, #1090	@ 0x442
	mov	r1, r7
	ldrsb	r5, [r0, r4]
	mov	r0, r4
	bl _a04107C
	movs	r6, r0
	bne _a0411F0
	cmp	r5, #1
	beq _a0411F0
	ldr	r0, [r4]
	mov	r1, r7
	bl _a0492E8
	mov	r6, r0
	ldr	r0, [r4, #4]
	add	r1, r4, #52	@ 0x34
	cmp	r0, r1
	/* 411FC: blne	0x4d2f0 */
	.word 0x1B00303B
	cmp	r6, #0
	mov	r7, #0
	bne _a041220
	cmp	r5, #1
	beq _a041220
	ldr	r0, [r4]
	bl _a0438CC
	mov	r6, r0
	mov	r1, #0
	strb	r7, [r4, #1090]	@ 0x442
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043A44

/* ---- f_041234 @ 0x041234 (68 B) ---- */
	.section .t041234,"ax",%progbits
	.global _f041234
_f041234:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl _a04D35C
	movs	r4, r0
	beq _a041268
	mov	r1, r0
	mov	r0, r5
	bl _a041188
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043A44

/* ---- f_041278 @ 0x041278 (396 B) ---- */
	.section .t041278,"ax",%progbits
	.global _f041278
_f041278:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r1
	ldr	r6, [r0]
	mov	r4, r0
	ldr	r0, [r0, #568]	@ 0x238
	ldr	r1, [r6, #108]	@ 0x6c
	bl _a055148
	mov	r5, r0
	mov	r0, r6
	bl _a043B94
	cmp	r0, #0
	bne _a041318
	ldr	r1, [r4, #32]
	mov	r7, #0
	cmp	r1, #0
	beq _a0412D4
	add	r6, r4, #1024	@ 0x400
	ldrh	r0, [r6, #78]	@ 0x4e
	cmp	r0, #0
	beq _a0412D4
	ldrb	r0, [r6, #66]	@ 0x42
	cmp	r0, #1
	beq _a041324
	ldr	r0, [r4, #20]
	ldr	r1, [r4, #568]	@ 0x238
	cmp	r0, r1
	bcc _a0413BC
	ldr	r0, [r4, #28]
	cmp	r0, #0
	beq _a0413B8
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq _a041350
	ldr	r0, [r4]
	uxth	r3, r5
	ldr	r2, [r4, #4]
	ldr	r1, [r4, #32]
	bl _a043D04
	cmp	r0, #0
	beq _a041344
	mov	r1, r4
	bl _a043A44
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	uxth	r3, r5
	ldr	r0, [r4]
	ldr	r2, [r4, #4]
	bl _a043C54
	cmp	r0, #0
	strheq	r7, [r6, #78]	@ 0x4e
	bne _a041318
	b _a0412D4
	mov	r0, #1
	str	r7, [r4, #8]
	strb	r0, [r4, #1100]	@ 0x44c
	sub	r1, r5, #1
	ldr	r0, [r4, #32]
	mov	r3, r8
	mov	r2, sp
	add	r1, r1, r0
	ldr	r0, [r4]
	bl _a0491AC
	cmp	r0, #0
	bne _a041398
	ldr	r1, [sp]
	cmp	r1, #0
	beq _a0413A0
	ldr	r0, [r4]
	uxth	r3, r5
	ldr	r2, [r4, #4]
	bl _a043C54
	cmp	r0, #0
	beq _a0413B0
	mov	r1, r4
	b _a0413A8
	mov	r1, r4
	mvn	r0, #60	@ 0x3c
	bl _a043A44
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	ldr	r0, [sp]
	str	r0, [r4, #32]
	str	r7, [r4, #20]
	ldrd	r0, [r4, #40]	@ 0x28
	cmp	r0, r1
	bcc _a0413D4
	mov	r1, r4
	mvn	r0, #13
	b _a0413A8
	add	r0, r0, #1
	str	r0, [r4, #40]	@ 0x28
	ldr	r0, [r4, #20]
	ldr	r1, [r4, #4]
	add	r2, r0, #1
	str	r2, [r4, #20]
	ldrb	r5, [r1, r0]
	mov	r1, r4
	mov	r0, #0
	bl _a043A44
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_041404 @ 0x041404 (104 B) ---- */
	.section .t041404,"ax",%progbits
	.global _f041404
_f041404:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a04142C
	mov	r0, r4
	bl _a043ABC
	cmp	r0, #0
	beq _a041438
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	b _a043A44
	movw	r0, #1090	@ 0x442
	ldrsb	r0, [r0, r4]
	cmp	r0, #16
	cmpne	r0, #32
	beq _a04145C
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a041278
	mov	r1, r4
	mvn	r0, #4
	pop	{r4, r5, r6, lr}
	b _a043A44

/* ---- f_04146C @ 0x04146C (68 B) ---- */
	.section .t04146C,"ax",%progbits
	.global _f04146C
_f04146C:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl _a04D35C
	movs	r4, r0
	beq _a0414A0
	mov	r1, r0
	mov	r0, r5
	bl _a041404
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043A44

/* ---- f_0414B0 @ 0x0414B0 (148 B) ---- */
	.section .t0414B0,"ax",%progbits
	.global _f0414B0
_f0414B0:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	cmp	r1, #1
	mov	r8, r3
	mov	r9, r2
	mov	r5, r1
	mov	r6, r0
	bge _a0414DC
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r0, r1
	b _a043AA0
	sub	r7, r5, #1
	mov	r4, #0
	cmp	r7, #0
	ble _a041514
	mov	r1, r8
	mov	r0, r9
	bl _a041278
	cmn	r0, #1
	beq _a041514
	cmp	r0, #10
	strb	r0, [r6, r4]
	add	r4, r4, #1
	cmpne	r4, r7
	blt _a0414EC
	mov	r0, #0
	strb	r0, [r6, r4]
	cmp	r4, #0
	bne _a04153C
	cmp	r5, #1
	ble _a04153C
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	mvn	r0, #13
	b _a043AA0
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_041544 @ 0x041544 (144 B) ---- */
	.section .t041544,"ax",%progbits
	.global _f041544
_f041544:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r3
	mov	r4, r2
	mov	r7, r1
	mov	r5, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a041574
	mov	r0, r4
	bl _a043ABC
	cmp	r0, #0
	beq _a041580
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043AA0
	cmp	r5, #0
	beq _a0415B4
	movw	r0, #1090	@ 0x442
	ldrsb	ip, [r0, r4]
	cmp	ip, #16
	cmpne	ip, #32
	beq _a0415C4
	mov	r3, r6
	mov	r2, r4
	mov	r1, r7
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b _a0414B0
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r1, #0
	mvn	r0, #12
	b _a043AA0
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r1, #0
	mvn	r0, #4
	b _a043AA0

/* ---- f_0415D4 @ 0x0415D4 (84 B) ---- */
	.section .t0415D4,"ax",%progbits
	.global _f0415D4
_f0415D4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	mov	r6, r1
	mov	r7, r0
	bl _a04D35C
	movs	r4, r0
	beq _a041618
	mov	r3, r0
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl _a041544
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043AA0

/* ---- f_041628 @ 0x041628 (480 B) ---- */
	.section .t041628,"ax",%progbits
	.global _f041628
_f041628:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	ldr	r0, [r2, #40]	@ 0x28
	sub	sp, sp, #12
	mov	r8, r1
	mov	r4, r2
	str	r0, [sp, #4]
	ldr	r0, [r2]
	ldr	r1, [r0, #108]	@ 0x6c
	ldr	r0, [r2, #568]	@ 0x238
	bl _a055148
	mov	r7, r0
	sub	r9, r0, #1
	mov	sl, #0
	mov	fp, #1
	cmp	r6, #0
	beq _a041744
	ldr	r0, [r4, #20]
	ldr	r1, [r4, #568]	@ 0x238
	cmp	r0, r1
	bcc _a04172C
	ldr	r0, [r4, #28]
	cmp	r0, #0
	beq _a041728
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq _a0416C0
	ldr	r0, [r4]
	uxth	r3, r7
	ldr	r2, [r4, #4]
	ldr	r1, [r4, #32]
	bl _a043D04
	cmp	r0, #0
	beq _a0416B8
	mov	r1, r4
	b _a041740
	str	sl, [r4, #8]
	strb	fp, [r4, #1100]	@ 0x44c
	ldr	r0, [r4]
	ldr	r1, [r4, #32]
	bl _a043AFC
	cmp	r0, #0
	beq _a0416E0
	ldr	r0, [r4, #32]
	add	r0, r0, r9
	str	r0, [r4, #32]
	mov	r2, sp
	ldr	r0, [r4]
	ldr	r1, [r4, #32]
	ldr	r3, [sp, #24]
	bl _a0491AC
	cmp	r0, #0
	bne _a0416B0
	ldr	r1, [sp]
	cmp	r1, #0
	beq _a041744
	ldr	r0, [r4]
	uxth	r3, r7
	ldr	r2, [r4, #4]
	bl _a043C54
	cmp	r0, #0
	bne _a0416B0
	ldr	r0, [sp]
	str	r0, [r4, #32]
	str	sl, [r4, #20]
	ldrd	r0, [r4, #40]	@ 0x28
	cmp	r0, r1
	bcc _a041770
	mov	r1, r4
	mvn	r0, #13
	bl _a043A44
	ldrd	r0, [r4, #40]	@ 0x28
	cmp	r0, r1
	bcc _a04175C
	mov	r1, r4
	mvn	r0, #13
	bl _a043A44
	ldr	r1, [r4, #40]	@ 0x28
	ldr	r0, [sp, #4]
	add	sp, sp, #28
	sub	r0, r1, r0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r4, #20]
	mov	r5, r6
	ldr	r1, [r4, #568]	@ 0x238
	sub	r1, r1, r0
	cmp	r1, r5
	movcc	r5, r1
	ldr	r1, [r4, #4]
	mov	r2, r5
	add	r1, r1, r0
	mov	r0, r8
	bl _a04C36C
	ldr	r0, [r4, #20]
	sub	r6, r6, r5
	add	r8, r8, r5
	add	r0, r0, r5
	str	r0, [r4, #20]
	ldr	r1, [r4, #40]	@ 0x28
	add	r1, r1, r5
	str	r1, [r4, #40]	@ 0x28
	ldr	r1, [r4, #568]	@ 0x238
	cmp	r0, r1
	bcc _a0417F8
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq _a0417F8
	ldr	r0, [r4]
	uxth	r3, r7
	ldr	r2, [r4, #4]
	ldr	r1, [r4, #32]
	bl _a043D04
	cmp	r0, #0
	bne _a0416B0
	str	sl, [r4, #8]
	strb	fp, [r4, #1100]	@ 0x44c
	ldrd	r0, [r4, #40]	@ 0x28
	cmp	r0, r1
	bcc _a041664
	b _a041738

/* ---- f_041808 @ 0x041808 (956 B) ---- */
	.section .t041808,"ax",%progbits
	.global _f041808
_f041808:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r0
	sub	sp, sp, #28
	mov	r4, r3
	ldr	r0, [sp, #32]
	mul	r8, r0, r2
	mov	r0, #0
	str	r0, [sp, #4]
	ldr	r5, [r3]
	ldr	r0, [r3, #568]	@ 0x238
	ldr	r6, [r5, #108]	@ 0x6c
	mov	r1, r6
	bl _a055148
	str	r0, [sp, #12]
	mov	r1, r4
	ldrh	r0, [r5, #4]
	mul	r6, r0, r6
	mov	r0, #0
	bl _a043A44
	ldr	r1, [r4, #44]	@ 0x2c
	ldr	r2, [r4, #40]	@ 0x28
	sub	r0, r1, r2
	cmp	r0, r8
	movcc	r8, r0
	cmp	r8, #0
	beq _a041884
	ldr	r0, [r4]
	bl _a043B94
	cmp	r0, #0
	beq _a0418A4
	b _a0418E8
	cmp	r2, r1
	bcc _a041898
	mov	r1, r4
	mvn	r0, #13
	bl _a043A44
	add	sp, sp, #44	@ 0x2c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [r4, #32]
	cmp	r1, #0
	beq _a041904
	add	r5, r4, #1024	@ 0x400
	ldrh	r0, [r5, #78]	@ 0x4e
	cmp	r0, #0
	beq _a041904
	ldrb	r0, [r5, #66]	@ 0x42
	cmp	r0, #1
	bne _a041904
	ldr	r0, [sp, #12]
	ldr	r2, [r4, #4]
	uxth	r3, r0
	ldr	r0, [r4]
	bl _a043C54
	cmp	r0, #0
	beq _a0418FC
	mov	r1, r4
	bl _a043A44
	add	sp, sp, #44	@ 0x2c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #0
	strh	r0, [r5, #78]	@ 0x4e
	mov	r1, r6
	ldr	r0, [r4, #40]	@ 0x28
	mov	r7, r0
	bl _a055148
	add	r0, r1, r8
	cmp	r0, r6
	bcs _a041944
	ldr	r3, [sp, #80]	@ 0x50
	mov	r2, r4
	mov	r1, r9
	mov	r0, r8
	bl _a041628
	ldr	r1, [sp, #32]
	bl _a055148
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	sub	r5, r6, r1
	add	r0, r7, r8
	mov	r1, r6
	bl _a055148
	sub	r0, r8, r5
	str	r1, [sp]
	subs	r7, r0, r1
	beq _a041974
	cmp	r1, #0
	bne _a041974
	sub	r7, r0, r6
	str	r6, [sp]
	mov	r2, r4
	ldr	r3, [sp, #80]	@ 0x50
	mov	r1, r9
	mov	r0, r5
	bl _a041628
	cmp	r5, r0
	ldrhi	r1, [sp, #32]
	bhi _a041BB8
	add	sl, r9, r0
	ldr	r0, [sp, #12]
	ldr	r1, [r4, #32]
	sub	r0, r0, #1
	add	r0, r0, r1
	str	r0, [r4, #32]
	mov	r0, r5
	ldr	r1, [sp, #32]
	bl _a055148
	mov	r9, r0
	mov	r5, #0
	mov	r1, r6
	mov	r0, r7
	bl _a055148
	cmp	r0, #0
	mov	fp, #0
	str	r0, [sp, #8]
	bls _a041B50
	ldr	r0, [r4]
	add	r2, sp, #16
	ldr	r1, [r4, #32]
	ldr	r3, [sp, #80]	@ 0x50
	bl _a0491AC
	cmp	r0, #0
	bne _a041B10
	ldr	r7, [sp, #16]
	cmp	r7, #0
	beq _a041A50
	cmp	r5, #0
	beq _a041A5C
	ldr	r0, [r4, #32]
	add	r0, r0, #1
	cmp	r0, r7
	bne _a041A7C
	ldr	r0, [r4]
	ldrh	r1, [r0, #4]
	mov	r0, #256	@ 0x100
	str	r1, [sp, #20]
	bl _a055148
	cmp	r0, r5
	bls _a041A7C
	ldr	r0, [sp, #20]
	sub	r1, r7, #1
	add	r5, r5, #1
	add	r0, r0, r1
	str	r0, [r4, #32]
	b _a041AD4
	add	sp, sp, #44	@ 0x2c
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	str	r7, [sp, #4]
	sub	r1, r7, #1
	ldr	r0, [r4]
	mov	r5, #1
	ldrh	r0, [r0, #4]
	add	r0, r0, r1
	str	r0, [r4, #32]
	b _a041AD4
	ldr	r0, [r4]
	mov	r2, sl
	ldrh	r1, [r0, #4]
	mul	r1, r1, r5
	uxth	r3, r1
	ldr	r1, [sp, #4]
	bl _a043C54
	ldr	r7, [sp, #16]
	cmp	r0, #0
	str	r7, [sp, #4]
	bne _a041B10
	mla	sl, r6, r5, sl
	mul	r0, r6, r5
	ldr	r1, [sp, #32]
	bl _a055148
	add	r9, r9, r0
	ldr	r0, [r4]
	sub	r1, r7, #1
	mov	r5, #1
	ldrh	r0, [r0, #4]
	add	r0, r0, r1
	str	r0, [r4, #32]
	add	fp, fp, #1
	ldr	r0, [sp, #8]
	cmp	fp, r0
	bcc _a0419DC
	cmp	r5, #0
	beq _a041B50
	ldr	r0, [r4]
	mov	r2, sl
	ldrh	r1, [r0, #4]
	mul	r1, r1, r5
	uxth	r3, r1
	ldr	r1, [sp, #4]
	bl _a043C54
	cmp	r0, #0
	beq _a041B24
	mov	r1, r4
	bl _a043A44
	add	sp, sp, #44	@ 0x2c
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r4]
	mla	sl, r6, r5, sl
	ldrh	r1, [r0, #4]
	ldr	r0, [sp, #4]
	sub	r0, r0, #1
	mla	r0, r1, r5, r0
	str	r0, [r4, #32]
	mul	r0, r6, r5
	ldr	r1, [sp, #32]
	bl _a055148
	add	r9, r9, r0
	ldr	r0, [sp, #8]
	ldr	r1, [r4, #40]	@ 0x28
	mla	r0, r6, r0, r1
	str	r0, [r4, #40]	@ 0x28
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq _a041B80
	ldr	r1, [r4, #32]
	ldr	r0, [sp, #12]
	sub	r0, r1, r0
	add	r0, r0, #1
	str	r0, [r4, #32]
	mov	r2, r4
	ldr	r0, [sp]
	mov	r1, sl
	ldr	r3, [sp, #80]	@ 0x50
	bl _a041628
	ldr	r1, [sp]
	cmp	r0, r1
	ldr	r1, [sp, #32]
	movcs	r0, r8
	bcs _a041BB8
	bl _a055148
	add	sp, sp, #44	@ 0x2c
	add	r0, r0, r9
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	bl _a055148
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_041BC4 @ 0x041BC4 (216 B) ---- */
	.section .t041BC4,"ax",%progbits
	.global _f041BC4
_f041BC4:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r3
	mov	r4, r2
	mov	r7, r1
	ldr	r6, [sp, #32]
	mov	r8, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a041BF8
	mov	r0, r5
	bl _a043ABC
	cmp	r0, #0
	beq _a041C08
	mov	r1, #0
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	cmp	r8, #0
	beq _a041C44
	movw	r0, #1090	@ 0x442
	ldrsb	ip, [r0, r5]
	cmp	ip, #16
	cmpne	ip, #32
	beq _a041C58
	cmp	r7, #0
	cmpne	r4, #0
	beq _a041C6C
	mov	r1, r7
	mvn	r0, #0
	bl _a055148
	cmp	r0, r4
	bcs _a041C80
	mov	r1, r5
	mvn	r0, #12
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r1, r5
	mvn	r0, #4
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r1, r5
	mov	r0, #0
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r3, r5
	mov	r2, r4
	mov	r1, r7
	mov	r0, r8
	str	r6, [sp]
	bl _a041808
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_041C9C @ 0x041C9C (96 B) ---- */
	.section .t041C9C,"ax",%progbits
	.global _f041C9C
_f041C9C:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r3
	mov	r6, r2
	mov	r7, r1
	mov	r8, r0
	bl _a04D35C
	movs	r4, r0
	beq _a041CE8
	mov	r3, r5
	mov	r2, r6
	mov	r1, r7
	mov	r0, r8
	str	r4, [sp]
	bl _a041BC4
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r1, #0
	mvn	r0, #30
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_041CFC @ 0x041CFC (2496 B) ---- */
	.section .t041CFC,"ax",%progbits
	.global _f041CFC
_f041CFC:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	sub	sp, sp, #44	@ 0x2c
	mov	fp, #0
	mov	r4, r3
	mov	sl, fp
	ldrd	r0, [sp, #48]	@ 0x30
	mov	r8, fp
	mov	r9, fp
	mul	r5, r0, r1
	ldr	r0, [r3]
	str	r0, [sp, #4]
	ldr	r7, [r0, #108]	@ 0x6c
	ldr	r0, [r3, #568]	@ 0x238
	mov	r1, r7
	bl _a055148
	str	r0, [sp, #8]
	mov	r1, r4
	ldr	r0, [sp, #4]
	ldrh	r0, [r0, #4]
	mul	r7, r0, r7
	mov	r0, #0
	bl _a043A44
	cmp	r5, #0
	moveq	r0, #0
	beq _a041DB0
	ldr	r0, [r4, #40]	@ 0x28
	cmn	r0, #1
	beq _a041DA0
	mvn	r0, r0
	cmp	r0, r5
	bcs _a041D8C
	ldr	r1, [sp, #48]	@ 0x30
	mov	r5, r0
	bl _a055148
	str	r0, [sp, #52]	@ 0x34
	ldr	r0, [r4]
	bl _a043B94
	cmp	r0, #0
	bne _a041FA4
	b _a041DB8
	mov	r1, r4
	mvn	r0, #58	@ 0x3a
	bl _a043A44
	mov	r0, #0
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r4, #40]	@ 0x28
	mov	r1, r7
	bl _a055148
	add	r1, r1, r5
	add	r0, r4, #1024	@ 0x400
	cmp	r1, r7
	str	r0, [sp, #32]
	bcs _a041F78
	ldr	r0, [sp, #8]
	mov	sl, #0
	mov	r9, #1
	sub	r8, r0, #1
	ldr	r0, [r4, #568]	@ 0x238
	ldr	r1, [r4, #20]
	cmp	r1, r0
	bcc _a041EBC
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq _a041E3C
	ldr	r7, [r4]
	ldr	r1, [r7, #108]	@ 0x6c
	bl _a055148
	uxth	r3, r0
	ldr	r1, [r4, #32]
	mov	r0, r7
	ldr	r2, [r4, #4]
	bl _a043D04
	cmp	r0, #0
	beq _a041E34
	mov	r1, r4
	b _a041F30
	str	sl, [r4, #8]
	strb	r9, [r4, #1100]	@ 0x44c
	ldr	r0, [r4]
	ldr	r1, [r4, #32]
	bl _a043AFC
	cmp	r0, #0
	beq _a041E5C
	ldr	r0, [r4, #32]
	add	r0, r0, r8
	str	r0, [r4, #32]
	mov	r2, sp
	ldr	r0, [r4]
	ldr	r1, [r4, #32]
	ldr	r3, [sp, #96]	@ 0x60
	bl _a0491AC
	cmp	r0, #0
	bne _a041E2C
	ldr	r7, [sp]
	cmp	r7, #0
	beq _a041F44
	ldr	fp, [r4]
	ldr	r0, [r4, #568]	@ 0x238
	ldr	r1, [fp, #108]	@ 0x6c
	bl _a055148
	uxth	r3, r0
	ldr	r2, [r4, #4]
	mov	r1, r7
	mov	r0, fp
	bl _a043C54
	cmp	r0, #0
	bne _a041E2C
	ldr	r0, [sp]
	str	r0, [r4, #32]
	str	sl, [r4, #20]
	mov	r7, r5
	ldr	r0, [r4, #568]	@ 0x238
	ldr	r1, [r4, #20]
	sub	r0, r0, r1
	cmp	r0, r7
	movcc	r7, r0
	ldr	r0, [r4, #4]
	mov	r2, r7
	add	r0, r0, r1
	mov	r1, r6
	bl _a04C36C
	ldr	r0, [r4, #20]
	sub	r5, r5, r7
	add	r6, r6, r7
	add	r0, r0, r7
	str	r0, [r4, #20]
	ldr	r0, [r4, #40]	@ 0x28
	add	r0, r0, r7
	str	r0, [r4, #40]	@ 0x28
	ldr	r1, [r4, #44]	@ 0x2c
	cmp	r0, r1
	strcs	r0, [r4, #44]	@ 0x2c
	cmp	r5, #0
	str	r9, [r4, #8]
	ldr	r0, [sp, #32]
	strh	r9, [r0, #78]	@ 0x4e
	bne _a041DE8
	mov	r1, r4
	mov	r0, #0
	bl _a043A44
	ldrd	r0, [sp, #48]	@ 0x30
	mul	r0, r0, r1
	sub	r0, r0, r5
	b _a0426B4
	ldr	r0, [r4]
	mov	r2, sp
	ldr	r1, [r4, #32]
	ldr	r3, [sp, #96]	@ 0x60
	bl _a0490F4
	cmp	r0, #0
	bne _a041E2C
	ldr	r0, [sp]
	cmp	r0, #0
	bne _a041EB0
	mov	r1, r4
	mvn	r0, #10
	b _a041F30
	ldrsb	r0, [r0, #66]	@ 0x42
	cmp	r0, #32
	cmpne	r0, #33	@ 0x21
	bne _a041FB8
	ldr	r3, [sp, #96]	@ 0x60
	mov	r2, #2
	mov	r1, #0
	mov	r0, r4
	bl _a03FE2C
	cmp	r0, #0
	beq _a041FB8
	mov	r1, r4
	bl _a043A44
	add	sp, sp, #60	@ 0x3c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r4, #40]	@ 0x28
	mov	r1, r7
	str	r0, [sp, #16]
	bl _a055148
	sub	r0, r7, r1
	mov	r1, r7
	str	r0, [sp, #4]
	ldr	r0, [sp, #16]
	add	r0, r0, r5
	bl _a055148
	ldr	r0, [sp, #4]
	str	r1, [sp, #16]
	sub	r0, r5, r0
	subs	r1, r0, r1
	str	r1, [sp, #36]	@ 0x24
	beq _a042010
	ldr	r1, [sp, #16]
	cmp	r1, #0
	bne _a042010
	sub	r0, r0, r7
	str	r7, [sp, #16]
	str	r0, [sp, #36]	@ 0x24
	mov	r0, #1
	str	r0, [r4, #12]
	ldr	r1, [sp, #8]
	ldr	r5, [sp, #4]
	sub	r1, r1, #1
	str	r1, [sp, #28]
	cmp	r5, #0
	beq _a04207C
	ldr	r0, [r4, #568]	@ 0x238
	ldr	r1, [r4, #20]
	cmp	r1, r0
	bcc _a0421CC
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq _a0420E4
	ldr	r1, [r4]
	str	r1, [sp, #20]
	ldr	r1, [r1, #108]	@ 0x6c
	bl _a055148
	uxth	r3, r0
	ldr	r1, [r4, #32]
	ldr	r2, [r4, #4]
	ldr	r0, [sp, #20]
	bl _a043D04
	cmp	r0, #0
	beq _a0420D4
	b _a042194
	mov	r1, r4
	mov	r0, #0
	bl _a043A44
	ldr	r0, [sp, #4]
	cmp	r0, #0
	movne	sl, r0
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq _a04228C
	ldr	r0, [sp, #8]
	ldr	r2, [r4, #4]
	ldr	r1, [r4, #32]
	uxth	r3, r0
	ldr	r0, [r4]
	bl _a043D04
	cmp	r0, #0
	beq _a042258
	mov	r1, r4
	bl _a043A44
	ldr	r1, [sp, #48]	@ 0x30
	mov	r0, sl
	b _a04224C
	mov	r0, #0
	str	r0, [r4, #8]
	mov	r0, #1
	strb	r0, [r4, #1100]	@ 0x44c
	ldr	r0, [r4]
	ldr	r1, [r4, #32]
	bl _a043AFC
	cmp	r0, #0
	beq _a042108
	ldr	r1, [r4, #32]
	ldr	r0, [sp, #28]
	add	r0, r0, r1
	str	r0, [r4, #32]
	mov	r2, sp
	ldr	r0, [r4]
	ldr	r1, [r4, #32]
	ldr	r3, [sp, #96]	@ 0x60
	bl _a0491AC
	cmp	r0, #0
	bne _a042194
	ldr	r0, [sp]
	cmp	r0, #0
	str	r0, [sp, #20]
	beq _a042178
	ldr	r0, [r4]
	str	r0, [sp, #24]
	ldr	r1, [r0, #108]	@ 0x6c
	ldr	r0, [r4, #568]	@ 0x238
	bl _a055148
	uxth	r3, r0
	ldr	r2, [r4, #4]
	ldr	r0, [sp, #24]
	ldr	r1, [sp, #20]
	bl _a043C54
	cmp	r0, #0
	beq _a0421BC
	mov	r1, r4
	bl _a043A44
	ldr	r1, [sp, #48]	@ 0x30
	mov	r0, fp
	b _a04224C
	ldr	r0, [r4]
	mov	r2, sp
	ldr	r1, [r4, #32]
	ldr	r3, [sp, #96]	@ 0x60
	bl _a0490F4
	cmp	r0, #0
	beq _a0421B0
	mov	r1, r4
	bl _a043A44
	ldr	r1, [sp, #48]	@ 0x30
	mov	r0, fp
	bl _a055148
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp]
	cmp	r0, #0
	beq _a042238
	ldr	r0, [sp]
	str	r0, [r4, #32]
	mov	r0, #0
	str	r0, [r4, #20]
	mov	fp, r5
	ldr	r0, [r4, #568]	@ 0x238
	ldr	r1, [r4, #20]
	sub	r0, r0, r1
	cmp	r0, fp
	movcc	fp, r0
	ldr	r0, [r4, #4]
	mov	r2, fp
	add	r0, r0, r1
	mov	r1, r6
	bl _a04C36C
	ldr	r0, [r4, #20]
	sub	r5, r5, fp
	add	r6, r6, fp
	add	r0, r0, fp
	str	r0, [r4, #20]
	ldr	r0, [r4, #40]	@ 0x28
	add	r0, r0, fp
	str	r0, [r4, #40]	@ 0x28
	ldr	r1, [r4, #44]	@ 0x2c
	cmp	r0, r1
	strcs	r0, [r4, #44]	@ 0x2c
	mov	r0, #1
	str	r0, [r4, #8]
	ldr	r1, [sp, #32]
	strh	r0, [r1, #78]	@ 0x4e
	b _a042028
	mov	r1, r4
	mvn	r0, #10
	bl _a043A44
	ldr	r1, [sp, #48]	@ 0x30
	mov	r0, fp
	bl _a055148
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r4]
	ldr	r1, [r4, #32]
	bl _a043AFC
	cmp	r0, #0
	beq _a04227C
	ldr	r1, [r4, #32]
	ldr	r0, [sp, #28]
	add	r0, r0, r1
	str	r0, [r4, #32]
	mov	r0, #0
	str	r0, [r4, #8]
	mov	r0, #1
	strb	r0, [r4, #1100]	@ 0x44c
	mov	r5, #0
	ldr	r0, [sp, #36]	@ 0x24
	mov	r1, r7
	bl _a055148
	cmp	r0, #0
	mov	fp, #0
	str	r0, [sp, #4]
	bls _a0424F8
	ldr	r0, [r4]
	add	r2, sp, #12
	ldr	r1, [r4, #32]
	ldr	r3, [sp, #96]	@ 0x60
	bl _a0491AC
	cmp	r0, #0
	bne _a0420C0
	ldr	r0, [sp, #12]
	cmp	r0, #0
	bne _a04232C
	ldr	r0, [r4]
	ldr	r1, [r4, #32]
	add	r2, sp, #12
	ldr	r3, [sp, #96]	@ 0x60
	bl _a0490F4
	cmp	r0, #0
	str	r0, [sp, #8]
	beq _a0422FC
	mov	r1, r4
	bl _a043A44
	ldr	r0, [sp, #12]
	cmp	r0, #0
	bne _a042314
	mov	r1, r4
	mvn	r0, #10
	bl _a043A44
	ldr	r0, [sp, #8]
	cmp	r0, #0
	bne _a042380
	ldr	r0, [sp, #12]
	cmp	r0, #0
	beq _a042380
	cmp	r5, #0
	beq _a042410
	ldr	r0, [r4, #32]
	add	r1, r0, #1
	ldr	r0, [sp, #12]
	cmp	r1, r0
	str	r0, [sp, #24]
	bne _a042430
	ldr	r0, [r4]
	ldrh	r1, [r0, #4]
	mov	r0, #256	@ 0x100
	str	r1, [sp, #20]
	bl _a055148
	cmp	r0, r5
	bls _a042430
	add	r5, r5, #1
	ldrd	r0, [sp, #20]
	sub	r1, r1, #1
	add	r0, r0, r1
	str	r0, [r4, #32]
	b _a04249C
	cmp	r5, #0
	addeq	r0, sl, r8
	beq _a0426B4
	ldr	r0, [r4]
	mov	r2, r6
	ldrh	r1, [r0, #4]
	mul	r1, r1, r5
	uxth	r3, r1
	mov	r1, r9
	bl _a043D04
	mov	r2, r0
	add	r0, sl, r8
	mla	r6, r7, r5, r0
	ldr	r0, [r4, #40]	@ 0x28
	mla	r0, r7, r5, r0
	add	r0, r0, r8
	str	r0, [r4, #40]	@ 0x28
	ldr	r1, [r4, #44]	@ 0x2c
	cmp	r0, r1
	strhi	r0, [r4, #44]	@ 0x2c
	cmp	r2, #0
	beq _a0423F0
	mov	r1, r4
	mov	r0, r2
	bl _a043A44
	ldr	r1, [sp, #48]	@ 0x30
	mov	r0, r6
	b _a04224C
	mov	r0, #1
	mov	r1, r4
	strb	r0, [r4, #1100]	@ 0x44c
	mvn	r0, #10
	bl _a043A44
	ldr	r1, [sp, #48]	@ 0x30
	mov	r0, r6
	b _a04224C
	mov	r9, r0
	ldr	r0, [r4]
	sub	r1, r9, #1
	mov	r5, #1
	ldrh	r0, [r0, #4]
	add	r0, r0, r1
	str	r0, [r4, #32]
	b _a04249C
	ldr	r0, [r4]
	mov	r2, r6
	ldrh	r1, [r0, #4]
	mul	r1, r1, r5
	uxth	r3, r1
	mov	r1, r9
	bl _a043D04
	ldr	r9, [sp, #12]
	movs	r2, r0
	mov	r0, r9
	beq _a042478
	add	r5, sl, r8
	mov	r1, r4
	mov	r0, r2
	bl _a043A44
	ldr	r1, [sp, #48]	@ 0x30
	mov	r0, r5
	b _a04224C
	ldr	r1, [r4]
	sub	r0, r0, #1
	mla	r6, r7, r5, r6
	mla	r8, r7, r5, r8
	ldrh	r1, [r1, #4]
	mov	r5, #1
	add	r0, r0, r1
	str	r0, [r4, #32]
	strb	r5, [r4, #1100]	@ 0x44c
	add	fp, fp, #1
	ldr	r0, [sp, #4]
	cmp	fp, r0
	bcc _a0422AC
	cmp	r5, #0
	beq _a0424F8
	ldr	r0, [r4]
	mov	r2, r6
	ldrh	r1, [r0, #4]
	mul	r1, r1, r5
	uxth	r3, r1
	mov	r1, r9
	bl _a043D04
	cmp	r0, #0
	bne _a0420C0
	ldr	r0, [r4]
	sub	r1, r9, #1
	mla	r6, r7, r5, r6
	ldrh	r0, [r0, #4]
	mla	r0, r0, r5, r1
	str	r0, [r4, #32]
	mov	r0, #1
	strb	r0, [r4, #1100]	@ 0x44c
	mov	r5, #0
	ldr	r0, [sp, #4]
	mov	r9, r5
	ldr	r1, [r4, #40]	@ 0x28
	mla	r8, r7, r0, sl
	mla	r0, r7, r0, r1
	mov	sl, #1
	str	r0, [r4, #40]	@ 0x28
	ldr	r1, [r4, #44]	@ 0x2c
	cmp	r0, r1
	strhi	r0, [r4, #44]	@ 0x2c
	ldr	r7, [sp, #16]
	cmp	r7, #0
	beq _a042578
	ldr	r0, [r4, #568]	@ 0x238
	ldr	r1, [r4, #20]
	cmp	r1, r0
	bcc _a042644
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq _a0425A8
	ldr	fp, [r4]
	ldr	r1, [fp, #108]	@ 0x6c
	bl _a055148
	uxth	r3, r0
	ldr	r1, [r4, #32]
	mov	r0, fp
	ldr	r2, [r4, #4]
	bl _a043D04
	cmp	r0, #0
	beq _a042590
	b _a042600
	mov	r1, r4
	mov	r0, #0
	bl _a043A44
	ldr	r0, [sp, #52]	@ 0x34
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [r4, #32]
	ldr	r0, [sp, #28]
	add	r0, r0, r1
	str	r0, [r4, #32]
	str	r9, [r4, #8]
	strb	sl, [r4, #1100]	@ 0x44c
	mov	r2, sp
	ldr	r0, [r4]
	ldr	r1, [r4, #32]
	ldr	r3, [sp, #96]	@ 0x60
	bl _a0491AC
	cmp	r0, #0
	bne _a042600
	ldr	r0, [sp]
	cmp	r0, #0
	str	r0, [sp, #4]
	beq _a042610
	ldr	fp, [r4]
	ldr	r0, [r4, #568]	@ 0x238
	ldr	r1, [fp, #108]	@ 0x6c
	bl _a055148
	uxth	r3, r0
	ldr	r2, [r4, #4]
	mov	r0, fp
	ldr	r1, [sp, #4]
	bl _a043C54
	cmp	r0, #0
	beq _a042638
	mov	r1, r4
	bl _a043A44
	add	r0, r5, r8
	b _a0426B4
	ldr	r0, [r4]
	mov	r2, sp
	ldr	r1, [r4, #32]
	ldr	r3, [sp, #96]	@ 0x60
	bl _a0490F4
	cmp	r0, #0
	bne _a042600
	ldr	r0, [sp]
	cmp	r0, #0
	beq _a0426A4
	ldr	r0, [sp]
	str	r0, [r4, #32]
	str	r9, [r4, #20]
	mov	r5, r7
	ldr	r0, [r4, #568]	@ 0x238
	ldr	r1, [r4, #20]
	sub	r0, r0, r1
	cmp	r0, r5
	movcc	r5, r0
	ldr	r0, [r4, #4]
	mov	r2, r5
	add	r0, r0, r1
	mov	r1, r6
	bl _a04C36C
	ldr	r0, [r4, #20]
	sub	r7, r7, r5
	add	r6, r6, r5
	add	r0, r0, r5
	str	r0, [r4, #20]
	ldr	r0, [r4, #40]	@ 0x28
	add	r0, r0, r5
	str	r0, [r4, #40]	@ 0x28
	ldr	r1, [r4, #44]	@ 0x2c
	cmp	r0, r1
	strcs	r0, [r4, #44]	@ 0x2c
	str	sl, [r4, #8]
	b _a042528
	mov	r1, r4
	mvn	r0, #10
	bl _a043A44
	add	r0, r5, r8
	ldr	r1, [sp, #48]	@ 0x30
	b _a04224C

/* ---- f_0426BC @ 0x0426BC (276 B) ---- */
	.section .t0426BC,"ax",%progbits
	.global _f0426BC
_f0426BC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	movw	r0, #1090	@ 0x442
	sub	sp, sp, #8
	mov	r4, r3
	mov	r6, r2
	ldrsb	r0, [r0, r3]
	mov	r7, r1
	ldr	r5, [sp, #32]
	cmp	r0, #32
	cmpne	r0, #33	@ 0x21
	bne _a042714
	ldrd	r0, [r4, #40]	@ 0x28
	cmp	r0, r1
	beq _a042714
	mov	r3, r5
	mov	r2, #2
	mov	r1, #0
	mov	r0, r4
	bl _a03FE2C
	cmp	r0, #0
	bne _a04273C
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, #0
	bne _a042784
	ldr	r0, [r4]
	mov	r3, r5
	add	r2, sp, #4
	mov	r1, #0
	bl _a049030
	cmp	r0, #0
	beq _a042750
	mov	r1, r4
	bl _a043A44
	add	sp, sp, #8
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r1, [sp, #4]
	cmp	r1, #0
	str	r1, [r4, #28]
	beq _a0427B8
	ldr	r0, [r4]
	bl _a043BC4
	str	r0, [r4, #32]
	mov	r1, #0
	ldr	r0, [r4]
	ldr	r2, [r4, #568]	@ 0x238
	ldr	r3, [r0, #108]	@ 0x6c
	ldr	r0, [r4, #4]
	bl _a04C38C
	mov	r3, r4
	mov	r2, r6
	mov	r1, r7
	mov	r0, r8
	str	r5, [sp]
	bl _a041CFC
	mov	r5, r0
	bl _a04CBA0
	mov	r1, r4
	bl _a043A44
	add	sp, sp, #8
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r1, r4
	mvn	r0, #10
	bl _a043A44
	add	sp, sp, #8
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_0427D0 @ 0x0427D0 (240 B) ---- */
	.section .t0427D0,"ax",%progbits
	.global _f0427D0
_f0427D0:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r3
	mov	r5, r2
	mov	r7, r1
	ldr	r6, [sp, #32]
	mov	r8, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a042804
	mov	r0, r4
	bl _a043ABC
	cmp	r0, #0
	beq _a042814
	mov	r1, #0
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	cmp	r8, #0
	beq _a042848
	ldrb	r0, [r4, #1090]	@ 0x442
	cmp	r0, #1
	beq _a04285C
	cmp	r7, #0
	cmpne	r5, #0
	beq _a042870
	mov	r1, r7
	mvn	r0, #0
	bl _a055148
	cmp	r0, r5
	bcs _a042884
	mov	r1, r4
	mvn	r0, #12
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r1, r4
	mvn	r0, #4
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r1, r4
	mov	r0, #0
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	ldr	r0, [r4]
	bl _a043BB4
	cmp	r0, #0
	beq _a0428A4
	mov	r1, r4
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r3, r4
	mov	r2, r5
	mov	r1, r7
	mov	r0, r8
	str	r6, [sp]
	bl _a0426BC
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_0428C0 @ 0x0428C0 (96 B) ---- */
	.section .t0428C0,"ax",%progbits
	.global _f0428C0
_f0428C0:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r2
	mov	r7, r1
	mov	r8, r0
	mov	r5, r3
	bl _a04D35C
	movs	r4, r0
	beq _a04290C
	mov	r3, r5
	mov	r2, r6
	mov	r1, r7
	mov	r0, r8
	str	r4, [sp]
	bl _a0427D0
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r1, #0
	mvn	r0, #30
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_042920 @ 0x042920 (116 B) ---- */
	.section .t042920,"ax",%progbits
	.global _f042920
_f042920:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r3
	mov	r5, r2
	mov	r7, r1
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a042950
	mov	r0, r4
	bl _a043ABC
	cmp	r0, #0
	beq _a04295C
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043A44
	cmp	r5, #3
	bcc _a042974
	mov	r1, r4
	pop	{r4, r5, r6, r7, r8, lr}
	mvn	r0, #12
	b _a043A44
	mov	r3, r6
	mov	r2, r5
	mov	r1, r7
	mov	r0, r4
	bl _a03FE2C
	mov	r1, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043A44

/* ---- f_042994 @ 0x042994 (84 B) ---- */
	.section .t042994,"ax",%progbits
	.global _f042994
_f042994:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	mov	r6, r1
	mov	r7, r0
	bl _a04D35C
	movs	r4, r0
	beq _a0429D8
	mov	r3, r0
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl _a042920
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043A44

/* ---- f_0429E8 @ 0x0429E8 (692 B) ---- */
	.section .t0429E8,"ax",%progbits
	.global _f0429E8
_f0429E8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r8, r0
	ldr	r0, [pc, #944]	@ 0x42da8
	sub	sp, sp, #64	@ 0x40
	ldr	r9, [pc, #944]	@ 0x42db0
	mov	r6, #0
	mov	r5, r1
	mov	r7, r6
	ldr	r0, [r0]
	str	r0, [sp, #20]
	ldr	r0, [pc, #916]	@ 0x42dac
	ldr	r4, [r0]
	ldrsh	r0, [r9]
	cmp	r0, #0
	ble _a042A4C
	mov	r1, r8
	add	r0, r4, #572	@ 0x23c
	bl _a0469B8
	cmp	r0, #0
	beq _a042B20
	add	r7, r7, #1
	ldrsh	r0, [r9]
	add	r4, r4, #1104	@ 0x450
	cmp	r7, r0
	blt _a042A24
	ldrsb	r0, [r8]
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	add	r1, sp, #20
	bl _a043B5C
	cmp	r0, #0
	bne _a042B18
	ldr	r0, [sp, #20]
	bl _a043B94
	cmp	r0, #0
	bne _a042B18
	ldr	r0, [sp, #20]
	bl _a043BB4
	cmp	r0, #0
	bne _a042B18
	ldr	r0, [sp, #20]
	mov	r2, #32
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, sp, #24
	bl _a04C38C
	ldr	r0, [sp, #20]
	add	r4, r8, #2
	mov	r9, #0
	add	r8, sp, #56	@ 0x38
	ldr	r7, [r0, #52]	@ 0x34
	ldrb	r0, [r0, #16]
	cmp	r0, #32
	beq _a042B40
	mov	r1, r5
	mov	r0, r4
	bl _a04648C
	movs	r4, r0
	beq _a042BC0
	ldrb	r0, [r5]
	cmp	r0, #0
	beq _a042BC0
	str	r9, [sp]
	ldr	r0, [sp, #20]
	mov	r3, #0
	add	r2, sp, #24
	mov	r1, r5
	str	r5, [sp, #8]
	str	r8, [sp, #4]
	bl _a04557C
	cmp	r0, #0
	beq _a042B2C
	ldrb	r0, [r4]
	cmp	r0, #0
	mvnne	r0, #3
	beq _a042BB4
	add	sp, sp, #64	@ 0x40
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	sp, sp, #64	@ 0x40
	mvn	r0, #6
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	mov	r7, r0
	add	sl, sp, #60	@ 0x3c
	ldrb	r0, [r4]
	cmp	r0, #0
	beq _a042BEC
	mov	r1, r5
	mov	r0, r4
	bl _a04648C
	movs	r4, r0
	beq _a042BC0
	ldrb	r0, [r5]
	cmp	r0, #0
	beq _a042BC0
	str	r9, [sp]
	ldr	r0, [sp, #20]
	mov	r6, r7
	add	r3, sp, #24
	mov	r2, r5
	mov	r1, r6
	str	r5, [sp, #16]
	str	r8, [sp, #8]
	str	sl, [sp, #12]
	str	r9, [sp, #4]
	bl _a046410
	cmp	r0, #0
	beq _a042BCC
	ldrb	r1, [r4]
	cmp	r1, #0
	cmneq	r0, #4
	bne _a042B18
	add	sp, sp, #64	@ 0x40
	mvn	r0, #2
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	sp, sp, #64	@ 0x40
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	mov	r7, r0
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a042B50
	ldrb	r0, [sp, #35]	@ 0x23
	tst	r0, #16
	bne _a042BB4
	cmp	r6, #0
	beq _a042C30
	mov	r0, #2
	str	r0, [sp]
	add	r3, sp, #24
	ldr	r0, [sp, #20]
	mov	r2, r5
	mov	r1, r6
	str	r9, [sp, #4]
	str	r5, [sp, #16]
	str	r8, [sp, #8]
	str	sl, [sp, #12]
	bl _a046410
	b _a042C50
	str	r9, [sp]
	mov	r3, #2
	ldr	r0, [sp, #20]
	add	r2, sp, #24
	mov	r1, r5
	str	r5, [sp, #8]
	str	r8, [sp, #4]
	bl _a04557C
	cmp	r0, #0
	bne _a042B18
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	cmp	r0, #0
	beq _a042C88
	mov	r1, r0
	ldr	r0, [sp, #20]
	mov	r2, r5
	bl _a0489CC
	cmp	r0, #0
	bne _a042B18
	ldr	r0, [sp, #20]
	mov	r1, r5
	bl _a0492E8
	add	sp, sp, #64	@ 0x40
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_042C9C @ 0x042C9C (200 B) ---- */
	.section .t042C9C,"ax",%progbits
	.global _f042C9C
_f042C9C:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [pc, #252]	@ 0x42da8
	mov	r5, r1
	ldr	r0, [r0]
	str	r0, [sp]
	bl _a0496E8
	cmp	r0, #0
	bne _a042D44
	cmp	r4, #0
	beq _a042CDC
	mov	r0, r4
	bl _a046608
	cmp	r0, #0
	beq _a042CE8
	b _a042D44
	mov	r1, #0
	mvn	r0, #0
	b _a042D5C
	mov	r0, r4
	bl _a04C464
	add	r2, r0, #1
	movw	r0, #4108	@ 0x100c
	mov	r1, r4
	add	r0, r0, r5
	mov	r4, r0
	bl _a04C4CC
	mov	r0, r4
	bl _a04BFAC
	movw	r0, #4108	@ 0x100c
	ldrsb	r0, [r0, r5]
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	mov	r1, sp
	bl _a043B5C
	cmp	r0, #0
	bne _a042D44
	mov	r1, r5
	mov	r0, r4
	bl _a0429E8
	cmp	r0, #0
	beq _a042D50
	mov	r1, #0
	bl _a043A44
	pop	{r3, r4, r5, pc}
	ldr	r0, [sp]
	bl _a0438CC
	mov	r1, #0
	bl _a043A44
	pop	{r3, r4, r5, pc}

/* ---- f_042D64 @ 0x042D64 (80 B) ---- */
	.section .t042D64,"ax",%progbits
	.global _f042D64
_f042D64:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl _a04D35C
	movs	r4, r0
	beq _a042D98
	mov	r1, r0
	mov	r0, r5
	bl _a042C9C
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043A44
	/* 42DA8: strdcs	r5, [r3], ip */
	.word 0x208351FC
	addcs	r5, r3, ip, ror #3
	/* 42DB0: strdcs	r5, [r3], r0 */
	.word 0x208351F0

/* ---- f_042DB4 @ 0x042DB4 (172 B) ---- */
	.section .t042DB4,"ax",%progbits
	.global _f042DB4
_f042DB4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	mov	r5, r2
	mov	r4, r1
	mov	r6, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a042E54
	add	r0, r7, r7, lsl #1
	add	r0, r0, r7, lsl #8
	cmp	r5, r0, lsl #1
	bcc _a042E58
	tst	r4, #1
	beq _a042DF4
	add	r4, r4, #1
	sub	r5, r5, #1
	tst	r4, #2
	beq _a042E04
	add	r4, r4, #2
	sub	r5, r5, #2
	movw	r0, #518	@ 0x206
	mul	r1, r7, r0
	mov	r0, r5
	bl _a055148
	cmp	r0, #65536	@ 0x10000
	movwcs	r0, #65535	@ 0xffff
	bcs _a042E28
	cmp	r0, #0
	beq _a042E58
	strh	r0, [r6, #72]	@ 0x48
	mul	r0, r0, r7
	movw	r1, #518	@ 0x206
	str	r4, [r6, #68]	@ 0x44
	strh	r7, [r6, #74]	@ 0x4a
	ldr	r3, [r6, #108]	@ 0x6c
	mul	r2, r0, r1
	mov	r1, #0
	mov	r0, r4
	bl _a04C38C
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	mvn	r0, #23
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_042E60 @ 0x042E60 (24 B) ---- */
	.section .t042E60,"ax",%progbits
	.global _f042E60
_f042E60:
	push	{r4, lr}
	mov	r3, #1
	bl _a042DB4
	pop	{r4, lr}
	mov	r1, #0
	b _a043A44

/* ---- f_042E78 @ 0x042E78 (20 B) ---- */
	.section .t042E78,"ax",%progbits
	.global _f042E78
_f042E78:
	push	{r4, lr}
	bl _a042DB4
	pop	{r4, lr}
	mov	r1, #0
	b _a043A44

/* ---- f_042E8C @ 0x042E8C (116 B) ---- */
	.section .t042E8C,"ax",%progbits
	.global _f042E8C
_f042E8C:
	push	{r4, r5}
	mov	r3, #0
	ldrh	r4, [r0, #72]	@ 0x48
	ldr	ip, [r0, #68]	@ 0x44
	cmp	r4, #0
	bls _a042EF4
	ldr	r2, [ip]
	bics	r2, r2, #-2147483648	@ 0x80000000
	beq _a042EE4
	cmp	r2, r1
	bhi _a042EE4
	ldrh	r5, [r0, #74]	@ 0x4a
	add	r5, r5, r2
	cmp	r5, r1
	bls _a042EE4
	sub	r1, r1, r2
	ldrh	r0, [r0, #74]	@ 0x4a
	add	r1, r1, #1
	pop	{r4, r5}
	mla	r0, r3, r0, r1
	uxth	r0, r0
	bx	lr
	add	r3, r3, #1
	add	ip, ip, #4
	cmp	r4, r3
	bhi _a042EA4
	mov	r0, #0
	pop	{r4, r5}
	bx	lr

/* ---- f_042F00 @ 0x042F00 (340 B) ---- */
	.section .t042F00,"ax",%progbits
	.global _f042F00
_f042F00:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r4, r0
	ldrh	r6, [r0, #6]
	mov	sl, r1
	ldrh	r5, [r4, #74]	@ 0x4a
	mov	r9, r2
	ldr	r7, [r0, #68]	@ 0x44
	sub	r0, r1, r6
	mov	r1, r5
	bl _a055148
	ldr	ip, [r4, #108]	@ 0x6c
	mla	r8, r5, r0, r6
	ldrh	r1, [r4, #72]	@ 0x48
	mul	r0, ip, r5
	cmp	r1, #0
	add	r0, r0, #4
	mla	r2, r0, r1, r7
	mov	r0, #0
	bls _a042F70
	ldrh	r3, [r2]
	cmp	r3, r1
	cmpne	r3, #0
	beq _a042F70
	add	r0, r0, #1
	add	r2, r2, #2
	uxth	r0, r0
	cmp	r1, r0
	bhi _a042F4C
	mul	r3, r5, ip
	mla	r2, r0, r3, r7
	ldr	r0, [r7, r0, lsl #2]!
	tst	r0, #-2147483648	@ 0x80000000
	add	fp, r2, r1, lsl #2
	beq _a04301C
	bic	r1, r0, #-2147483648	@ 0x80000000
	mov	r0, #0
	cmp	r5, #0
	mov	r3, r0
	bls _a042FC8
	ldr	r2, [r4, #12]
	add	r2, r2, r6
	add	ip, r1, r0
	cmp	r2, ip
	bls _a042FB8
	add	r3, r3, #1
	uxth	r3, r3
	add	r0, r0, #1
	uxth	r0, r0
	cmp	r5, r0
	bhi _a042FA4
	mov	r2, fp
	mov	r0, r4
	bl _a043D04
	cmp	r0, #0
	bne _a043050
	ldrh	r0, [r4, #8]
	cmp	r0, #2
	bne _a04301C
	ldrh	r0, [r4, #74]	@ 0x4a
	cmp	r0, #1
	bne _a04301C
	ldr	r0, [r7]
	ldr	r1, [r4, #12]
	mov	r3, #1
	mov	r2, fp
	bic	r0, r0, #-2147483648	@ 0x80000000
	add	r1, r1, r0
	mov	r0, r4
	bl _a043D04
	cmp	r0, #0
	bne _a043050
	mov	r2, fp
	ldrh	r3, [r4, #74]	@ 0x4a
	mov	r1, r8
	mov	r0, r4
	bl _a043C54
	cmp	r0, #0
	bne _a043050
	mov	r1, sl
	mov	r0, r4
	str	r8, [r7]
	bl _a042E8C
	strh	r0, [r9]
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_043054 @ 0x043054 (156 B) ---- */
	.section .t043054,"ax",%progbits
	.global _f043054
_f043054:
	push	{r4, r5}
	ldrh	r3, [r0, #74]	@ 0x4a
	ldr	r2, [r0, #108]	@ 0x6c
	ldrh	ip, [r0, #72]	@ 0x48
	mul	r2, r2, r3
	ldr	r3, [r0, #68]	@ 0x44
	cmp	ip, #1
	movcs	r5, #1
	add	r2, r2, #4
	mla	r2, r2, ip, r3
	add	r3, r2, r1, lsl #1
	ldrh	r4, [r3, #-2]
	mov	r3, #1
	bcc _a0430E8
	ldrh	ip, [r2]
	cmp	ip, #0
	cmpne	r3, r1
	beq _a0430AC
	cmp	ip, r4
	bcc _a0430BC
	cmp	r4, #0
	beq _a0430BC
	cmp	r3, r1
	strheq	r5, [r2]
	beq _a0430D0
	b _a0430C4
	add	ip, ip, #1
	strh	ip, [r2]
	lsl	ip, ip, #16
	lsrs	ip, ip, #16
	beq _a0430E8
	add	r3, r3, #1
	ldrh	ip, [r0, #72]	@ 0x48
	add	r2, r2, #2
	uxth	r3, r3
	cmp	ip, r3
	bcs _a04308C
	pop	{r4, r5}
	bx	lr

/* ---- f_0430F0 @ 0x0430F0 (204 B) ---- */
	.section .t0430F0,"ax",%progbits
	.global _f0430F0
_f0430F0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r3
	mov	r5, r2
	mov	r4, r1
	mov	r7, r0
	bl _a0496E8
	cmp	r0, #0
	beq _a04311C
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043A44
	cmp	r4, #0
	cmpne	r6, #0
	beq _a043174
	add	r0, r6, r6, lsl #6
	cmp	r5, r0, lsl #3
	bcc _a043174
	tst	r4, #1
	beq _a043144
	add	r4, r4, #1
	sub	r5, r5, #1
	tst	r4, #2
	beq _a043154
	add	r4, r4, #2
	sub	r5, r5, #2
	add	r0, r6, r6, lsl #6
	lsl	r1, r0, #3
	mov	r0, r5
	bl _a055148
	cmp	r0, #32768	@ 0x8000
	movwcs	r0, #32767	@ 0x7fff
	cmpcc	r0, #3
	bcs _a043184
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	mvn	r0, #27
	b _a043A44
	strh	r0, [r7, #80]	@ 0x50
	mov	r1, #0
	mul	r0, r0, r6
	str	r4, [r7, #76]	@ 0x4c
	strh	r6, [r7, #82]	@ 0x52
	ldr	r3, [r7, #108]	@ 0x6c
	add	r0, r0, r0, lsl #6
	lsl	r2, r0, #3
	mov	r0, r4
	bl _a04C38C
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r1, #0
	mov	r0, r1
	b _a043A44

/* ---- f_0431BC @ 0x0431BC (136 B) ---- */
	.section .t0431BC,"ax",%progbits
	.global _f0431BC
_f0431BC:
	push	{r4, r5, r6}
	ldrh	r5, [r0, #82]	@ 0x52
	ldr	r2, [r0, #108]	@ 0x6c
	ldrh	r4, [r0, #80]	@ 0x50
	ldr	r3, [r0, #76]	@ 0x4c
	mul	r2, r2, r5
	cmp	r4, #0
	add	r2, r2, #4
	mla	ip, r2, r4, r3
	mov	r2, #0
	bls _a043238
	ldr	r0, [r3]
	cmp	r0, #0
	beq _a043224
	cmp	r0, r1
	bhi _a043224
	ldrh	r6, [ip]
	add	r6, r6, r0
	cmp	r6, r1
	bls _a043224
	sub	r0, r1, r0
	add	r0, r0, #1
	mla	r0, r2, r5, r0
	pop	{r4, r5, r6}
	uxth	r0, r0
	bx	lr
	add	r2, r2, #1
	add	r3, r3, #4
	cmp	r4, r2
	add	ip, ip, #2
	bhi _a0431E8
	mov	r0, #0
	pop	{r4, r5, r6}
	bx	lr

/* ---- f_043244 @ 0x043244 (616 B) ---- */
	.section .t043244,"ax",%progbits
	.global _f043244
_f043244:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldrh	r6, [r0, #82]	@ 0x52
	mov	r7, r1
	ldr	r9, [r0, #108]	@ 0x6c
	mov	r8, r2
	ldrh	r1, [r4, #80]	@ 0x50
	ldr	ip, [r0, #76]	@ 0x4c
	mul	r5, r9, r6
	cmp	r1, #0
	add	r0, r5, #6
	mla	r3, r0, r1, ip
	mov	r0, #0
	bls _a0432A4
	ldrh	r2, [r3]
	bic	r2, r2, #32768	@ 0x8000
	cmp	r1, r2
	cmpne	r2, #0
	beq _a0432A4
	add	r0, r0, #1
	add	r3, r3, #2
	uxth	r0, r0
	cmp	r1, r0
	bhi _a04327C
	mul	r6, r6, r9
	mla	r2, r0, r6, ip
	add	r6, ip, r0, lsl #2
	add	r2, r2, r1, lsl #2
	str	r2, [sp]
	add	r2, r5, #4
	mla	r1, r2, r1, ip
	add	r5, r1, r0, lsl #1
	ldrh	r0, [r3]
	tst	r0, #32768	@ 0x8000
	beq _a0432EC
	ldr	r1, [r6]
	ldrh	r3, [r5]
	mov	r0, r4
	ldr	r2, [sp]
	bl _a043D04
	cmp	r0, #0
	bne _a04337C
	ldrb	r0, [r4, #16]
	cmp	r0, #32
	beq _a0433C4
	ldr	r1, [r4, #108]	@ 0x6c
	ldrh	r0, [r4, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r1, [r4, #6]
	mla	fp, r2, r3, r1
	add	r1, r0, fp
	cmp	r1, r7
	bls _a0433C4
	uxth	r9, r0
	ldrh	sl, [r4, #82]	@ 0x52
	cmp	r9, sl
	bhi _a043380
	strh	r9, [r5]
	ldrh	r2, [r4, #8]
	mov	r3, r9
	ldr	r1, [r4, #12]
	ldrh	r0, [r4, #6]
	mla	r5, r1, r2, r0
	ldr	r2, [sp]
	mov	r0, r4
	mov	r1, r5
	bl _a043C54
	cmp	r0, #0
	bne _a04337C
	mov	r1, r5
	mov	r0, r4
	str	r5, [r6]
	bl _a0431BC
	strh	r0, [r8]
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	sub	r0, r7, fp
	mov	r1, sl
	bl _a055148
	mul	r1, sl, r0
	sub	r0, r9, r1
	add	r9, fp, r1
	cmp	sl, r0
	mov	r1, r9
	strhls	sl, [r5]
	strhhi	r0, [r5]
	mov	r0, r4
	ldrh	r3, [r5]
	ldr	r2, [sp]
	bl _a043C54
	cmp	r0, #0
	bne _a04337C
	b _a043410
	ldrh	r0, [r4, #4]
	ldrh	r1, [r4, #82]	@ 0x52
	cmp	r0, r1
	bhi _a04342C
	strh	r0, [r5]
	mov	r1, r7
	mov	r0, r4
	bl _a043C10
	mov	r1, r0
	mov	r0, r4
	bl _a043BC4
	ldrh	r3, [r5]
	mov	r9, r0
	ldr	r2, [sp]
	mov	r1, r0
	mov	r0, r4
	bl _a043C54
	cmp	r0, #0
	bne _a04337C
	mov	r1, r7
	mov	r0, r4
	str	r9, [r6]
	bl _a0431BC
	strh	r0, [r8]
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r1, r7
	mov	r0, r4
	bl _a043C10
	mov	r1, r0
	mov	r0, r4
	bl _a043BC4
	ldrh	r9, [r4, #82]	@ 0x52
	mov	sl, r0
	sub	r0, r7, sl
	mov	r1, r9
	bl _a055148
	mul	r1, r9, r0
	ldrh	r0, [r4, #4]
	add	sl, sl, r1
	sub	r0, r0, r1
	mov	r1, sl
	cmp	r9, r0
	strhls	r9, [r5]
	strhhi	r0, [r5]
	mov	r0, r4
	ldrh	r3, [r5]
	ldr	r2, [sp]
	bl _a043C54
	cmp	r0, #0
	bne _a04337C
	mov	r1, r7
	mov	r0, r4
	str	sl, [r6]
	bl _a0431BC
	strh	r0, [r8]
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0434AC @ 0x0434AC (420 B) ---- */
	.section .t0434AC,"ax",%progbits
	.global _f0434AC
_f0434AC:
	push	{r4, r5}
	ldrh	r3, [r0, #82]	@ 0x52
	ldr	r2, [r0, #108]	@ 0x6c
	ldrh	ip, [r0, #80]	@ 0x50
	ldr	r5, [r0, #108]	@ 0x6c
	mul	r2, r2, r3
	ldr	r3, [r0, #76]	@ 0x4c
	ldrb	r4, [r0, #16]
	add	r2, r2, #6
	mla	r2, r2, ip, r3
	ldrh	r3, [r0, #82]	@ 0x52
	cmp	r4, #64	@ 0x40
	mul	r3, r5, r3
	ldr	r5, [r0, #76]	@ 0x4c
	add	r3, r3, #6
	mla	r3, r3, ip, r5
	add	r3, r3, r1, lsl #1
	ldrh	r3, [r3, #-2]
	bic	r5, r3, #32768	@ 0x8000
	mov	r3, #1
	beq _a043564
	cmp	ip, #1
	bcc _a04355C
	ldrh	ip, [r2]
	bics	r4, ip, #32768	@ 0x8000
	cmpne	r3, r1
	beq _a043528
	cmp	r5, r4
	bgt _a04360C
	cmp	r5, #0
	beq _a04360C
	cmp	r3, r1
	bne _a04353C
	and	ip, ip, #32768	@ 0x8000
	orr	ip, ip, #1
	strh	ip, [r2]
	cmp	r4, #0
	beq _a04355C
	add	r3, r3, #1
	ldrh	ip, [r0, #80]	@ 0x50
	add	r2, r2, #2
	uxth	r3, r3
	cmp	ip, r3
	bcs _a043508
	pop	{r4, r5}
	bx	lr
	cmp	ip, #1
	bcc _a04355C
	ldrh	ip, [r2]
	bics	r4, ip, #32768	@ 0x8000
	cmpne	r3, r1
	beq _a04358C
	cmp	r5, r4
	bgt _a0435C8
	cmp	r5, #0
	beq _a0435C8
	cmp	r3, r1
	bne _a0435A0
	and	ip, ip, #32768	@ 0x8000
	orr	ip, ip, #1
	strh	ip, [r2]
	cmp	r4, #0
	beq _a04355C
	add	r3, r3, #1
	ldrh	ip, [r0, #80]	@ 0x50
	add	r2, r2, #2
	uxth	r3, r3
	cmp	ip, r3
	bcs _a04356C
	pop	{r4, r5}
	bx	lr
	tst	ip, #32768	@ 0x8000
	add	ip, ip, #1
	uxth	ip, ip
	strh	ip, [r2]
	beq _a0435FC
	cmp	ip, #32768	@ 0x8000
	bcc _a0435EC
	bic	ip, ip, #32768	@ 0x8000
	strh	ip, [r2]
	uxth	ip, ip
	orr	ip, ip, #32768	@ 0x8000
	strh	ip, [r2]
	b _a0435A8
	cmp	ip, #32768	@ 0x8000
	biccs	ip, ip, #32768	@ 0x8000
	bcc _a0435A8
	b _a0435F4
	tst	ip, #32768	@ 0x8000
	add	ip, ip, #1
	uxth	ip, ip
	strh	ip, [r2]
	beq _a043640
	cmp	ip, #32768	@ 0x8000
	bcc _a043630
	bic	ip, ip, #32768	@ 0x8000
	strh	ip, [r2]
	uxth	ip, ip
	orr	ip, ip, #32768	@ 0x8000
	strh	ip, [r2]
	b _a043544
	cmp	ip, #32768	@ 0x8000
	biccs	ip, ip, #32768	@ 0x8000
	bcc _a043544
	b _a043638

/* ---- f_043650 @ 0x043650 (284 B) ---- */
	.section .t043650,"ax",%progbits
	.global _f043650
_f043650:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldr	r6, [r0, #76]	@ 0x4c
	cmp	r6, #0
	beq _a0436FC
	mov	r8, #0
	ldrb	r0, [r4, #16]
	ldrh	r1, [r4, #82]	@ 0x52
	cmp	r0, #64	@ 0x40
	ldr	r0, [r4, #108]	@ 0x6c
	mul	r1, r0, r1
	ldrh	r0, [r4, #80]	@ 0x50
	add	r2, r1, #6
	add	r1, r1, #4
	mla	r5, r2, r0, r6
	mla	r7, r1, r0, r6
	add	r9, r6, r0, lsl #2
	beq _a043704
	cmp	r0, #0
	ble _a0436FC
	ldrh	r0, [r5]
	tst	r0, #32768	@ 0x8000
	beq _a0436D4
	ldr	r1, [r6]
	ldrh	r3, [r7]
	mov	r2, r9
	mov	r0, r4
	bl _a043D04
	cmp	r0, #0
	bne _a043700
	ldrh	r0, [r5]
	bic	r0, r0, #32768	@ 0x8000
	strh	r0, [r5]
	add	r8, r8, #1
	ldrh	r1, [r4, #82]	@ 0x52
	add	r5, r5, #2
	ldr	r0, [r4, #108]	@ 0x6c
	add	r6, r6, #4
	add	r7, r7, #2
	mla	r9, r0, r1, r9
	ldrh	r0, [r4, #80]	@ 0x50
	cmp	r0, r8
	bgt _a0436A0
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	cmp	r0, #0
	ble _a0436FC
	ldrh	r0, [r5]
	tst	r0, #32768	@ 0x8000
	beq _a043740
	ldr	r1, [r6]
	ldrh	r3, [r7]
	mov	r2, r9
	mov	r0, r4
	bl _a043D04
	cmp	r0, #0
	bne _a043700
	ldrh	r0, [r5]
	bic	r0, r0, #32768	@ 0x8000
	strh	r0, [r5]
	add	r8, r8, #1
	ldrh	r1, [r4, #82]	@ 0x52
	add	r5, r5, #2
	ldr	r0, [r4, #108]	@ 0x6c
	add	r6, r6, #4
	add	r7, r7, #2
	mla	r9, r0, r1, r9
	ldrh	r0, [r4, #80]	@ 0x50
	cmp	r0, r8
	bgt _a04370C
	b _a0436FC

/* ---- f_04376C @ 0x04376C (52 B) ---- */
	.section .t04376C,"ax",%progbits
	.global _f04376C
_f04376C:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bl _a04CC04
	cmp	r0, #0
	mvnne	r0, #36	@ 0x24
	bne _a04379C
	mov	r0, r4
	bl _a043650
	mov	r5, r0
	mov	r0, r4
	bl _a04CCA8
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_0437A0 @ 0x0437A0 (248 B) ---- */
	.section .t0437A0,"ax",%progbits
	.global _f0437A0
_f0437A0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r5, [r0, #68]	@ 0x44
	cmp	r5, #0
	beq _a043890
	ldrh	r0, [r4, #72]	@ 0x48
	add	r7, r5, r0, lsl #2
	mov	r8, r7
	cmp	r5, r8
	beq _a043890
	ldr	r0, [r5]
	tst	r0, #-2147483648	@ 0x80000000
	beq _a043878
	bic	r6, r0, #-2147483648	@ 0x80000000
	ldrh	r2, [r4, #74]	@ 0x4a
	mov	r0, #0
	mov	r3, r0
	cmp	r2, #0
	bls _a04381C
	ldr	ip, [r4, #12]
	ldrh	r1, [r4, #6]
	add	r1, r1, ip
	add	ip, r6, r0
	cmp	r1, ip
	bls _a04380C
	add	r3, r3, #1
	uxth	r3, r3
	add	r0, r0, #1
	uxth	r0, r0
	cmp	r2, r0
	bhi _a0437F8
	mov	r2, r7
	mov	r1, r6
	mov	r0, r4
	bl _a043D04
	cmp	r0, #0
	bne _a043894
	ldrh	r0, [r4, #8]
	cmp	r0, #2
	bne _a04386C
	ldrh	r0, [r4, #74]	@ 0x4a
	cmp	r0, #1
	bne _a04386C
	ldr	r0, [r4, #12]
	mov	r3, #1
	mov	r2, r7
	add	r1, r0, r6
	mov	r0, r4
	bl _a043D04
	cmp	r0, #0
	bne _a043894
	ldr	r0, [r5]
	bic	r0, r0, #-2147483648	@ 0x80000000
	str	r0, [r5]
	add	r5, r5, #4
	ldrh	r1, [r4, #74]	@ 0x4a
	cmp	r5, r8
	ldr	r0, [r4, #108]	@ 0x6c
	mla	r7, r0, r1, r7
	bne _a0437C8
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_043898 @ 0x043898 (52 B) ---- */
	.section .t043898,"ax",%progbits
	.global _f043898
_f043898:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl _a04CDB0
	cmp	r0, #0
	mvnne	r0, #33	@ 0x21
	bne _a0438C8
	mov	r0, r5
	bl _a0437A0
	mov	r4, r0
	mov	r0, r5
	bl _a04CE54
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_0438CC @ 0x0438CC (52 B) ---- */
	.section .t0438CC,"ax",%progbits
	.global _f0438CC
_f0438CC:
	push	{r4, lr}
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a0438FC
	mov	r0, r4
	bl _a043898
	cmp	r0, #0
	bne _a0438FC
	mov	r0, r4
	pop	{r4, lr}
	b _a04376C
	pop	{r4, pc}

/* ---- f_043900 @ 0x043900 (20 B) ---- */
	.section .t043900,"ax",%progbits
	.global _f043900
_f043900:
	push	{r4, lr}
	bl _a0438CC
	pop	{r4, lr}
	mov	r1, #0
	b _a043A44

/* ---- f_043914 @ 0x043914 (304 B) ---- */
	.section .t043914,"ax",%progbits
	.global _f043914
_f043914:
	push	{r4, lr}
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	beq _a043934
	mov	r1, #0
	pop	{r4, lr}
	b _a043A44
	mov	r0, r4
	bl _a04CDB0
	cmp	r0, #0
	beq _a043954
	mov	r1, #0
	pop	{r4, lr}
	mvn	r0, #33	@ 0x21
	b _a043A44
	ldr	r0, [r4, #68]	@ 0x44
	cmp	r0, #0
	beq _a043980
	ldr	r3, [r4, #108]	@ 0x6c
	ldrh	r1, [r4, #72]	@ 0x48
	ldrh	r2, [r4, #74]	@ 0x4a
	mul	r1, r1, r2
	movw	r2, #518	@ 0x206
	mul	r2, r1, r2
	mov	r1, #0
	bl _a04C38C
	ldr	r0, [r4, #88]	@ 0x58
	cmp	r0, #0
	beq _a0439CC
	ldr	r2, [r4, #92]	@ 0x5c
	ldr	r3, [r4, #108]	@ 0x6c
	mov	r1, #0
	bl _a04C38C
	mov	r1, #0
	mov	r0, r4
	bl _a048A68
	mov	r1, #1
	mov	r0, r4
	bl _a048A68
	ldrb	r0, [r4, #16]
	cmp	r0, #32
	bne _a0439CC
	ldr	r1, [r4, #52]	@ 0x34
	mov	r0, r4
	bl _a048A68
	mov	r0, r4
	bl _a04CE54
	mov	r0, r4
	bl _a04CC04
	cmp	r0, #0
	beq _a0439F4
	mov	r1, #0
	pop	{r4, lr}
	mvn	r0, #36	@ 0x24
	b _a043A44
	ldr	r0, [r4, #76]	@ 0x4c
	cmp	r0, #0
	beq _a043A20
	ldr	r3, [r4, #108]	@ 0x6c
	ldrh	r1, [r4, #80]	@ 0x50
	ldrh	r2, [r4, #82]	@ 0x52
	mul	r1, r1, r2
	add	r1, r1, r1, lsl #6
	lsl	r2, r1, #3
	mov	r1, #0
	bl _a04C38C
	mov	r0, r4
	bl _a04CCA8
	pop	{r4, lr}
	mov	r1, #0
	mov	r0, r1
	b _a043A44
	ldr	r0, [pc, #884]	@ 0x43db4
	ldr	r0, [r0, #4]
	bx	lr

/* ---- f_043A44 @ 0x043A44 (52 B) ---- */
	.section .t043A44,"ax",%progbits
	.global _f043A44
_f043A44:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [pc, #864]	@ 0x43db4
	mov	r5, r1
	str	r4, [r0, #4]
	mov	r0, r4
	bl _a04CBD0
	cmp	r5, #0
	strne	r4, [r5, #16]
	cmp	r4, #0
	mvnlt	r0, #0
	movge	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_043A78 @ 0x043A78 (40 B) ---- */
	.section .t043A78,"ax",%progbits
	.global _f043A78
_f043A78:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [pc, #812]	@ 0x43db4
	str	r4, [r0, #4]
	mov	r0, r4
	bl _a04CBD0
	cmp	r4, #0
	mvnlt	r0, #1
	movge	r0, #0
	pop	{r4, pc}

/* ---- f_043AA0 @ 0x043AA0 (4 B) ---- */
	.section .t043AA0,"ax",%progbits
	.global _f043AA0
_f043AA0:
	ldr	r2, [pc, #780]	@ 0x43db4

/* ---- f_043AA4 @ 0x043AA4 (24 B) ---- */
	.section .t043AA4,"ax",%progbits
	.global _f043AA4
_f043AA4:
	push	{r4, lr}
	mov	r4, r1
	str	r0, [r2, #4]
	bl _a04CBD0
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_043ABC @ 0x043ABC (32 B) ---- */
	.section .t043ABC,"ax",%progbits
	.global _f043ABC
_f043ABC:
	cmp	r0, #0
	mvneq	r0, #12
	beq _a043AD8
	ldrb	r0, [r0, #1090]	@ 0x442
	cmp	r0, #0
	mvneq	r0, #5
	movne	r0, #0
	bx	lr

/* ---- f_043ADC @ 0x043ADC (32 B) ---- */
	.section .t043ADC,"ax",%progbits
	.global _f043ADC
_f043ADC:
	cmp	r0, #0
	mvneq	r0, #12
	beq _a043AF8
	ldrb	r0, [r0, #4]
	cmp	r0, #0
	mvneq	r0, #5
	movne	r0, #0
	bx	lr

/* ---- f_043AFC @ 0x043AFC (96 B) ---- */
	.section .t043AFC,"ax",%progbits
	.global _f043AFC
_f043AFC:
	push	{r4, r5, r6, lr}
	mov	r6, r1
	ldrh	r5, [r0, #4]
	mov	r4, r0
	cmp	r5, #1
	bls _a043B54
	ldr	r1, [r4, #108]	@ 0x6c
	ldrh	r0, [r4, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r1, [r4, #6]
	mla	r1, r2, r3, r1
	add	r0, r0, r1
	mov	r1, r5
	sub	r0, r6, r0
	add	r0, r0, #1
	bl _a055148
	cmp	r1, #1
	moveq	r0, #1
	beq _a043B58
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_043B5C @ 0x043B5C (56 B) ---- */
	.section .t043B5C,"ax",%progbits
	.global _f043B5C
_f043B5C:
	ldr	r2, [pc, #592]	@ 0x43db4
	ldr	r2, [r2]
	ldrsb	r3, [r2, #17]
	cmp	r3, r0
	bne _a043B80
	cmp	r1, #0
	mov	r0, #0
	strne	r2, [r1]
	bx	lr
	ldr	r2, [r2]
	cmp	r2, #0
	bne _a043B64
	mvn	r0, #11
	bx	lr

/* ---- f_043B94 @ 0x043B94 (32 B) ---- */
	.section .t043B94,"ax",%progbits
	.global _f043B94
_f043B94:
	ldrsb	r0, [r0, #104]	@ 0x68
	tst	r0, #1
	beq _a043BAC
	tst	r0, #128	@ 0x80
	mvneq	r0, #18
	beq _a043BB0
	mov	r0, #0
	bx	lr

/* ---- f_043BB4 @ 0x043BB4 (16 B) ---- */
	.section .t043BB4,"ax",%progbits
	.global _f043BB4
_f043BB4:
	ldrb	r0, [r0, #104]	@ 0x68
	ands	r0, r0, #32
	mvnne	r0, #57	@ 0x39
	bx	lr

/* ---- f_043BC4 @ 0x043BC4 (12 B) ---- */
	.section .t043BC4,"ax",%progbits
	.global _f043BC4
_f043BC4:
	cmp	r1, #2
	movcc	r0, #0
	bxcc	lr

/* ---- f_043BD0 @ 0x043BD0 (64 B) ---- */
	.section .t043BD0,"ax",%progbits
	.global _f043BD0
_f043BD0:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	ldr	r1, [r0, #108]	@ 0x6c
	mov	r4, r0
	ldrh	r0, [r0, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r2, [r4, #8]
	sub	r3, r5, #2
	ldr	r1, [r4, #12]
	mla	r0, r1, r2, r0
	ldrh	r2, [r4, #4]
	ldrh	r1, [r4, #6]
	mla	r1, r3, r2, r1
	add	r0, r0, r1
	pop	{r4, r5, r6, pc}

/* ---- f_043C10 @ 0x043C10 (68 B) ---- */
	.section .t043C10,"ax",%progbits
	.global _f043C10
_f043C10:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	ldr	r1, [r0, #108]	@ 0x6c
	mov	r4, r0
	ldrh	r0, [r0, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r1, [r4, #6]
	mla	r1, r2, r3, r1
	add	r0, r0, r1
	ldrh	r1, [r4, #4]
	sub	r0, r5, r0
	bl _a055148
	add	r0, r0, #2
	pop	{r4, r5, r6, pc}

/* ---- f_043C54 @ 0x043C54 (176 B) ---- */
	.section .t043C54,"ax",%progbits
	.global _f043C54
_f043C54:
	push	{r3, r4, r5, r6, r7, lr}
	movs	r4, r0
	mov	r7, r3
	mov	r5, r2
	mov	r6, r1
	beq _a043CDC
	ldr	r0, [r4, #112]	@ 0x70
	bl _a04CF5C
	cmp	r0, #0
	beq _a043C90
	mov	r1, #0
	mvn	r0, #45	@ 0x2d
	bl _a043A44
	mvn	r0, #45	@ 0x2d
	pop	{r3, r4, r5, r6, r7, pc}
	str	r7, [sp]
	mov	r3, r5
	ldr	ip, [r4, #24]
	mov	r2, r6
	mov	r1, #1
	mov	r0, r4
	blx	ip
	mov	r5, r0
	ldr	r0, [r4, #112]	@ 0x70
	bl _a04CF78
	cmp	r0, #0
	beq _a043CD4
	mov	r1, #0
	mvn	r0, #46	@ 0x2e
	bl _a043A44
	mvn	r0, #46	@ 0x2e
	pop	{r3, r4, r5, r6, r7, pc}
	cmp	r5, #0
	beq _a043CF0
	mov	r1, #0
	mvn	r0, #7
	bl _a043A44
	mvn	r0, #7
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r1, #0
	mov	r0, r1
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_043D04 @ 0x043D04 (180 B) ---- */
	.section .t043D04,"ax",%progbits
	.global _f043D04
_f043D04:
	push	{r3, r4, r5, r6, r7, lr}
	movs	r4, r0
	mov	r7, r3
	mov	r5, r2
	mov	r6, r1
	beq _a043D8C
	ldr	r0, [r4, #112]	@ 0x70
	bl _a04CF5C
	cmp	r0, #0
	beq _a043D40
	mov	r1, #0
	mvn	r0, #45	@ 0x2d
	bl _a043A44
	mvn	r0, #45	@ 0x2d
	pop	{r3, r4, r5, r6, r7, pc}
	str	r7, [sp]
	mov	r3, r5
	ldr	ip, [r4, #24]
	mov	r2, r6
	mov	r1, #2
	mov	r0, r4
	blx	ip
	mov	r5, r0
	ldr	r0, [r4, #112]	@ 0x70
	bl _a04CF78
	cmp	r0, #0
	beq _a043D84
	mov	r1, #0
	mvn	r0, #46	@ 0x2e
	bl _a043A44
	mvn	r0, #46	@ 0x2e
	pop	{r3, r4, r5, r6, r7, pc}
	cmp	r5, #0
	beq _a043DA0
	mov	r1, #0
	mvn	r0, #8
	bl _a043A44
	mvn	r0, #8
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r1, #0
	mov	r0, r1
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
	/* 43DB4: strdcs	r5, [r3], ip */
	.word 0x208351FC

/* ---- f_043DB8 @ 0x043DB8 (144 B) ---- */
	.section .t043DB8,"ax",%progbits
	.global _f043DB8
_f043DB8:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #76]	@ 0x4c
	cmp	r0, #0
	beq _a043E38
	mov	r0, r4
	bl _a0431BC
	cmp	r0, #0
	mvneq	r0, #68	@ 0x44
	beq _a043E34
	ldrh	r1, [r4, #82]	@ 0x52
	sub	r0, r0, #1
	bl _a05435C
	add	r0, r0, #1
	uxth	r5, r0
	mov	r0, r4
	mov	r1, r5
	bl _a0434AC
	ldrb	r0, [r4, #16]
	ldrh	r1, [r4, #82]	@ 0x52
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r2, [r4, #76]	@ 0x4c
	mul	r0, r0, r1
	ldrh	r1, [r4, #80]	@ 0x50
	add	r0, r0, #6
	mla	r0, r0, r1, r2
	add	r0, r0, r5, lsl #1
	ldrh	r1, [r0, #-2]
	orr	r1, r1, #32768	@ 0x8000
	strh	r1, [r0, #-2]
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	mov	r0, r4
	mov	r3, #1
	pop	{r4, r5, r6, lr}
	b _a043D04

/* ---- f_043E48 @ 0x043E48 (88 B) ---- */
	.section .t043E48,"ax",%progbits
	.global _f043E48
_f043E48:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r7, r2
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r0, [r0, #6]
	mla	r5, r2, r3, r0
	ldrh	r0, [r4, #10]
	add	r6, r5, r1
	ldr	r1, [r4, #108]	@ 0x6c
	lsl	r0, r0, #5
	bl _a055148
	add	r0, r0, r5
	cmp	r0, r6
	mvnls	r0, #10
	bls _a043E9C
	mov	r2, r7
	mov	r1, r6
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043DB8
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_043EA0 @ 0x043EA0 (168 B) ---- */
	.section .t043EA0,"ax",%progbits
	.global _f043EA0
_f043EA0:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #76]	@ 0x4c
	mov	r5, r2
	mov	r6, r1
	cmp	r0, #0
	beq _a043F18
	mov	r0, r4
	bl _a0431BC
	cmp	r0, #0
	strhne	r0, [sp]
	beq _a043F2C
	ldrh	r0, [sp]
	ldr	r2, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #76]	@ 0x4c
	sub	r3, r0, #1
	sub	r0, r0, #1
	mla	r1, r3, r2, r1
	ldrh	r2, [r4, #80]	@ 0x50
	add	r1, r1, r2, lsl #2
	str	r1, [r5]
	ldrh	r1, [r4, #82]	@ 0x52
	bl _a05435C
	add	r0, r0, #1
	uxth	r1, r0
	mov	r0, r4
	strh	r1, [sp]
	bl _a0434AC
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
	ldr	r2, [r2]
	mov	r3, #1
	mov	r0, r4
	bl _a043C54
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r2, sp
	mov	r1, r6
	mov	r0, r4
	bl _a043244
	cmp	r0, #0
	beq _a043ED0
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_043F48 @ 0x043F48 (88 B) ---- */
	.section .t043F48,"ax",%progbits
	.global _f043F48
_f043F48:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r7, r2
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r0, [r0, #6]
	mla	r5, r2, r3, r0
	ldrh	r0, [r4, #10]
	add	r6, r5, r1
	ldr	r1, [r4, #108]	@ 0x6c
	lsl	r0, r0, #5
	bl _a055148
	add	r0, r0, r5
	cmp	r0, r6
	mvnls	r0, #10
	bls _a043F9C
	mov	r2, r7
	mov	r1, r6
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043EA0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_043FA0 @ 0x043FA0 (348 B) ---- */
	.section .t043FA0,"ax",%progbits
	.global _f043FA0
_f043FA0:
	push	{r4, r5, r6, lr}
	mov	r6, r2
	ldr	r3, [r2, #108]	@ 0x6c
	mov	r4, r1
	mov	r5, r0
	mov	r2, #32
	mov	r1, #0
	bl _a04C38C
	ldr	r3, [r6, #108]	@ 0x6c
	mov	r2, #10
	mvn	r1, #0
	add	r0, r5, #1
	bl _a04C38C
	ldr	r3, [r6, #108]	@ 0x6c
	mov	r2, #12
	mvn	r1, #0
	add	r0, r5, #14
	bl _a04C38C
	ldr	r3, [r6, #108]	@ 0x6c
	mov	r2, #4
	mvn	r1, #0
	add	r0, r5, #28
	bl _a04C38C
	mov	r1, #0
	add	r2, r5, #1
	mov	r0, r1
	mov	ip, r1
	ldrb	r3, [r4]
	cmp	r3, #0
	bne _a044024
	ldrb	r6, [r4, #1]
	cmp	r6, #0
	beq _a044064
	add	r1, r1, #1
	strb	r3, [r2]
	add	r3, r4, #1
	ldrb	r4, [r4, #1]
	cmp	r1, #5
	add	r0, r0, #1
	strb	r4, [r2, #1]
	add	r4, r3, #1
	add	r2, r2, #2
	blt _a04400C
	add	r1, r5, #14
	mov	r2, #0
	ldrb	r3, [r4]
	cmp	r3, #0
	bne _a04407C
	b _a044070
	strb	ip, [r2]
	strb	ip, [r2, #1]
	pop	{r4, r5, r6, pc}
	ldrb	r6, [r4, #1]
	cmp	r6, #0
	beq _a0440F0
	add	r2, r2, #1
	strb	r3, [r1]
	add	r3, r4, #1
	ldrb	r4, [r4, #1]
	cmp	r2, #6
	add	r0, r0, #1
	strb	r4, [r1, #1]
	add	r4, r3, #1
	add	r1, r1, #2
	blt _a044054
	add	r1, r5, #28
	mov	r2, #0
	ldrb	r3, [r4]
	cmp	r3, #0
	bne _a0440C4
	ldrb	r5, [r4, #1]
	cmp	r5, #0
	beq _a0440F0
	add	r2, r2, #1
	strb	r3, [r1]
	add	r3, r4, #1
	ldrb	r4, [r4, #1]
	cmp	r2, #2
	add	r0, r0, #1
	strb	r4, [r1, #1]
	add	r4, r3, #1
	add	r1, r1, #2
	blt _a0440AC
	pop	{r4, r5, r6, pc}
	strb	ip, [r1]
	strb	ip, [r1, #1]
	pop	{r4, r5, r6, pc}

/* ---- f_0440FC @ 0x0440FC (60 B) ---- */
	.section .t0440FC,"ax",%progbits
	.global _f0440FC
_f0440FC:
	mov	r2, #0
	mov	r1, r2
	ldrb	r3, [r0, r1]
	add	r1, r1, #1
	cmp	r1, #10
	add	r2, r2, r3
	and	r2, r2, #255	@ 0xff
	lsl	r3, r2, #31
	lsr	r3, r3, #24
	orr	r2, r3, r2, lsr #1
	blt _a044104
	ldrb	r0, [r0, r1]
	add	r0, r0, r2
	and	r0, r0, #255	@ 0xff
	bx	lr

/* ---- f_044138 @ 0x044138 (432 B) ---- */
	.section .t044138,"ax",%progbits
	.global _f044138
_f044138:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r1
	mov	r8, r0
	mov	r1, #0
	ldr	r0, [sp, #44]	@ 0x2c
	mov	r9, r3
	ldr	r7, [sp, #40]	@ 0x28
	mov	r5, r2
	strb	r1, [r2, #12]
	movw	r1, #3596	@ 0xe0c
	add	r0, r0, r1
	str	r0, [sp]
	ldr	r0, [r8, #108]	@ 0x6c
	lsr	r1, r0, #5
	mov	r0, r4
	bl _a055148
	mov	r6, r0
	mov	r1, r0
	mov	r2, sp
	mov	r0, r8
	bl _a043F48
	cmp	r0, #0
	bne _a0442E4
	mov	r0, r5
	bl _a0440FC
	mov	fp, r0
	ldr	r0, [r8, #108]	@ 0x6c
	lsr	r1, r0, #5
	mov	r0, r4
	bl _a055148
	ldr	r0, [sp]
	mov	r2, #32
	add	r4, r0, r1, lsl #5
	mov	r1, r5
	mov	r0, r4
	bl _a04C36C
	ldr	r2, [sp]
	cmp	r4, r2
	bne _a044224
	mov	r1, r6
	mov	r0, r8
	bl _a043E48
	cmp	r0, #0
	bne _a0442E4
	cmp	r6, #0
	cmpne	r7, #1
	moveq	r0, #0
	beq _a0442E4
	sub	r6, r6, #1
	mov	r2, sp
	mov	r1, r6
	mov	r0, r8
	bl _a043F48
	cmp	r0, #0
	bne _a0442E4
	ldr	r0, [r8, #108]	@ 0x6c
	ldr	r1, [sp]
	bic	r0, r0, #31
	add	r4, r0, r1
	cmp	r7, #1
	mov	r5, #1
	subhi	sl, r7, #1
	bls _a0442D4
	sub	r4, r4, #32
	mov	r2, r8
	mov	r1, r9
	mov	r0, r4
	bl _a043FA0
	strb	r5, [r4]
	add	r9, r9, r0, lsl #1
	mov	r0, #15
	strb	r0, [r4, #11]
	strb	fp, [r4, #13]
	ldr	r2, [sp]
	cmp	r4, r2
	bne _a0442B0
	cmp	r5, sl
	beq _a0442B0
	mov	r1, r6
	sub	r6, r6, #1
	mov	r0, r8
	bl _a043E48
	cmp	r0, #0
	bne _a0442E4
	mov	r2, sp
	mov	r1, r6
	mov	r0, r8
	bl _a043F48
	cmp	r0, #0
	bne _a0442E4
	ldr	r0, [r8, #108]	@ 0x6c
	ldr	r1, [sp]
	bic	r0, r0, #31
	add	r4, r0, r1
	add	r0, r5, #1
	and	r5, r0, #255	@ 0xff
	cmp	r5, r7
	bcc _a044234
	cmp	r7, #1
	bls _a0442D4
	ldrb	r0, [r4]
	orr	r0, r0, #64	@ 0x40
	strb	r0, [r4]
	mov	r1, r6
	ldr	r2, [sp]
	mov	r0, r8
	bl _a043E48
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0442E8 @ 0x0442E8 (124 B) ---- */
	.section .t0442E8,"ax",%progbits
	.global _f0442E8
_f0442E8:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	ldr	r3, [r2, #108]	@ 0x6c
	mov	r4, r0
	mov	r2, #11
	mov	r1, #32
	bl _a04C38C
	mov	r0, #0
	mov	r2, r0
	strb	r0, [r4, #11]
	mov	r3, r2
	ldrsb	ip, [r5, r3]
	cmp	ip, #0
	beq _a044348
	cmp	ip, #46	@ 0x2e
	strbne	ip, [r4, r2]
	beq _a044350
	add	r0, r3, #1
	and	r3, r0, #255	@ 0xff
	add	r0, r2, #1
	cmp	r3, #12
	and	r2, r0, #255	@ 0xff
	cmpcc	r2, #12
	bcc _a044314
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	cmp	r3, #8
	movls	r2, #7
	bls _a04432C
	mvn	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_044364 @ 0x044364 (108 B) ---- */
	.section .t044364,"ax",%progbits
	.global _f044364
_f044364:
	add	r2, pc, #92	@ 0x5c
	sub	sp, sp, #8
	ldr	r1, [r2]
	ldr	r2, [r2, #4]
	str	r1, [sp]
	mov	r1, #0
	ldrb	r3, [sp]
	str	r2, [sp, #4]
	mov	r2, sp
	cmp	r3, #0
	ldrsbne	r0, [r0]
	beq _a0443BC
	ldrsb	r3, [r2, r1]
	cmp	r0, r3
	bne _a0443AC
	mov	r0, #1
	add	sp, sp, #8
	bx	lr
	add	r1, r1, #1
	ldrb	r3, [r2, r1]
	cmp	r3, #0
	bne _a044394
	mov	r0, #0
	add	sp, sp, #8
	bx	lr
	ldccc	12, cr2, [fp, #-172]!	@ 0xffffff54
	andeq	r5, r0, fp, asr sp

/* ---- f_0443D0 @ 0x0443D0 (200 B) ---- */
	.section .t0443D0,"ax",%progbits
	.global _f0443D0
_f0443D0:
	ldrsb	r3, [r0]
	mov	r2, #65280	@ 0xff00
	ldrb	ip, [r0, #1]
	and	r2, r2, r3, lsl #8
	orr	r2, r2, ip
	movw	ip, #33409	@ 0x8281
	sub	ip, r2, ip
	cmp	ip, #25
	bhi _a044404
	strb	r3, [r1]
	ldrb	r0, [r0, #1]
	sub	r0, r0, #33	@ 0x21
	b _a044490
	movw	ip, #33727	@ 0x83bf
	sub	ip, r2, ip
	cmp	ip, #23
	bhi _a044424
	strb	r3, [r1]
	ldrb	r0, [r0, #1]
	sub	r0, r0, #32
	b _a044490
	movw	ip, #33904	@ 0x8470
	sub	ip, r2, ip
	cmp	ip, #14
	bhi _a044444
	strb	r3, [r1]
	ldrb	r0, [r0, #1]
	sub	r0, r0, #48	@ 0x30
	b _a044490
	movw	ip, #33920	@ 0x8480
	sub	ip, r2, ip
	cmp	ip, #17
	bhi _a044464
	strb	r3, [r1]
	ldrb	r0, [r0, #1]
	sub	r0, r0, #49	@ 0x31
	b _a044490
	movw	ip, #64064	@ 0xfa40
	sub	ip, r2, ip
	cmp	ip, #9
	bhi _a044488
	movw	r0, #29420	@ 0x72ec
	sub	r0, r2, r0
	asr	r2, r0, #8
	strb	r2, [r1]
	b _a044490
	strb	r3, [r1]
	ldrb	r0, [r0, #1]
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_044498 @ 0x044498 (804 B) ---- */
	.section .t044498,"ax",%progbits
	.global _f044498
_f044498:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r7, r0
	mov	r5, r0
	mov	fp, #0
	ldrsb	r0, [r0]
	mov	r9, r2
	mov	r4, r1
	mov	r8, fp
	mov	r6, fp
	cmp	r0, #0
	beq _a0444D4
	add	r6, r6, #1
	ldrb	r1, [r5, #1]!
	cmp	r1, #0
	bne _a0444C4
	cmp	r0, #0
	mov	sl, r7
	beq _a044504
	mov	r0, sl
	bl _a044364
	cmp	r0, #0
	beq _a0444F8
	mov	r8, #1
	mov	fp, r8
	ldrb	r0, [sl, #1]!
	cmp	r0, #0
	bne _a0444E0
	mov	r1, #32
	mov	r0, r7
	bl _a04C57C
	cmp	r0, #0
	beq _a044520
	mov	r8, #1
	mov	fp, r8
	mov	r1, #46	@ 0x2e
	mov	r0, r7
	bl _a04C57C
	movs	r1, r0
	beq _a044578
	mov	r0, #0
	ldrb	r2, [r5]
	cmp	r2, #46	@ 0x2e
	beq _a044554
	add	r0, r0, #1
	ldrb	r2, [r5, #-1]!
	cmp	r2, #46	@ 0x2e
	bne _a044544
	cmp	r5, r1
	bne _a044564
	cmp	r0, #4
	ble _a04456C
	mov	r8, #1
	mov	fp, r8
	mov	r0, r5
	bl _a04C464
	sub	r6, r6, r0
	mov	sl, #95	@ 0x5f
	cmp	r6, #8
	movgt	r8, #1
	cmple	fp, #0
	beq _a0445A4
	mov	r0, r9
	bl _a04C464
	mov	r6, r7
	rsb	fp, r0, #7
	mov	r7, #0
	b _a0446BC
	ldrb	r0, [r7]
	mov	r5, r7
	cmp	r0, #0
	beq _a0447A0
	ldrsb	r0, [r5]
	sub	r1, r0, #97	@ 0x61
	cmp	r1, #25
	bhi _a0445D8
	sub	r0, r0, #32
	strb	r0, [r4], #1
	mov	r8, #1
	add	r5, r5, #1
	b _a04462C
	ldrb	r0, [r5]
	bl _a04BCD4
	cmp	r0, #0
	beq _a044604
	mov	r1, r4
	mov	r0, r5
	bl _a0443D0
	mov	r8, #1
	add	r4, r4, #2
	add	r5, r5, #2
	b _a04462C
	mov	r0, r5
	bl _a044364
	cmp	r0, #0
	beq _a044624
	mov	r8, #1
	strb	sl, [r4], #1
	add	r5, r5, #1
	b _a04462C
	ldrb	r0, [r5], #1
	strb	r0, [r4], #1
	ldrb	r0, [r5]
	cmp	r0, #0
	bne _a0445B4
	b _a0447A0
	ldrsb	r0, [r6]
	sub	r1, r0, #97	@ 0x61
	cmp	r1, #25
	bhi _a04465C
	sub	r0, r0, #32
	strb	r0, [r4], #1
	add	r6, r6, #1
	b _a0446B8
	ldrb	r0, [r6]
	bl _a04BCD4
	cmp	r0, #0
	beq _a044688
	mov	r1, r4
	mov	r0, r6
	bl _a0443D0
	add	r4, r4, #2
	add	r6, r6, #2
	add	r7, r7, #1
	b _a0446B8
	mov	r0, r6
	bl _a044364
	cmp	r0, #0
	beq _a0446A0
	strb	sl, [r4], #1
	b _a0446B4
	ldrsb	r0, [r6]
	cmp	r0, #46	@ 0x2e
	cmpne	r0, #32
	beq _a044700
	strb	r0, [r4], #1
	add	r6, r6, #1
	add	r7, r7, #1
	cmp	r7, fp
	bge _a0446CC
	cmp	r6, r5
	bne _a04463C
	cmp	r7, fp
	subgt	r4, r4, #2
	mov	r0, #126	@ 0x7e
	strb	r0, [r4], #1
	ldrb	r0, [r9]
	cmp	r0, #0
	beq _a0446F8
	strb	r0, [r4], #1
	ldrb	r0, [r9, #1]!
	cmp	r0, #0
	bne _a0446E8
	mov	r6, #0
	b _a04478C
	add	r6, r6, #1
	sub	r7, r7, #1
	b _a0446B8
	sub	r1, r0, #97	@ 0x61
	cmp	r1, #25
	bhi _a044728
	sub	r0, r0, #32
	strb	r0, [r4], #1
	add	r5, r5, #1
	b _a044780
	ldrb	r0, [r5]
	bl _a04BCD4
	cmp	r0, #0
	beq _a044754
	mov	r1, r4
	mov	r0, r5
	bl _a0443D0
	add	r4, r4, #2
	add	r5, r5, #2
	add	r6, r6, #1
	b _a044780
	mov	r0, r5
	bl _a044364
	cmp	r0, #0
	beq _a04476C
	strb	sl, [r4], #1
	b _a04477C
	ldrsb	r0, [r5]
	cmp	r0, #32
	beq _a0447B0
	strb	r0, [r4], #1
	add	r5, r5, #1
	add	r6, r6, #1
	cmp	r6, #4
	bge _a044798
	ldrsb	r0, [r5]
	cmp	r0, #0
	bne _a04470C
	cmp	r6, #4
	subgt	r4, r4, #2
	mov	r0, #0
	strb	r0, [r4]
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r5, r5, #1
	sub	r6, r6, #1
	b _a044780

/* ---- f_0447BC @ 0x0447BC (128 B) ---- */
	.section .t0447BC,"ax",%progbits
	.global _f0447BC
_f0447BC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r8, #0
	strb	r8, [r0]
	mov	r4, r0
	mov	r7, r0
	ldr	r0, [pc, #2132]	@ 0x4502c
	ldr	r5, [pc, #2124]	@ 0x45028
	mov	r6, r1
	ldr	sl, [pc, #2124]	@ 0x45030
	mov	r9, #48	@ 0x30
	cmp	r1, r0
	movhi	r6, r0
	mov	r1, r5
	mov	r0, r6
	bl _a055148
	sxtb	r0, r0
	cmp	r0, #0
	ble _a044814
	add	r1, r0, #48	@ 0x30
	mls	r6, r0, r5, r6
	strb	r1, [r4], #1
	b _a044828
	bne _a044828
	ldrb	r0, [r7]
	cmp	r0, #0
	beq _a044828
	strb	r9, [r4], #1
	umull	r1, r0, sl, r5
	lsrs	r5, r0, #3
	bne _a0447EC
	strb	r8, [r4]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_04483C @ 0x04483C (276 B) ---- */
	.section .t04483C,"ax",%progbits
	.global _f04483C
_f04483C:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r0
	movw	r0, #3596	@ 0xe0c
	mov	r4, r1
	add	r0, r0, r3
	mov	r6, r2
	str	r0, [sp]
	ldr	r0, [r7, #108]	@ 0x6c
	lsr	r1, r0, #5
	mov	r0, r4
	bl _a055148
	mov	r5, r0
	mov	r1, r0
	mov	r2, sp
	mov	r0, r7
	bl _a043F48
	cmp	r0, #0
	bne _a04492C
	ldr	r0, [r7, #108]	@ 0x6c
	lsr	r1, r0, #5
	mov	r0, r4
	bl _a055148
	ldr	r0, [sp]
	cmp	r6, #1
	moveq	r6, #2
	mov	r4, #0
	mov	r9, #229	@ 0xe5
	add	r0, r0, r1, lsl #5
	ldrb	r1, [r0]
	strb	r9, [r0]
	ldr	r2, [sp]
	and	r8, r1, #64	@ 0x40
	cmp	r0, r2
	bne _a04490C
	mov	r1, r5
	mov	r0, r7
	bl _a043E48
	cmp	r0, #0
	bne _a04492C
	cmp	r5, #0
	beq _a044930
	sub	r5, r5, #1
	mov	r2, sp
	mov	r1, r5
	mov	r0, r7
	bl _a043F48
	cmp	r0, #0
	bne _a04492C
	ldr	r0, [r7, #108]	@ 0x6c
	ldr	r1, [sp]
	bic	r0, r0, #31
	add	r0, r0, r1
	ldrb	r1, [r0, #-21]	@ 0xffffffeb
	sub	r0, r0, #32
	cmp	r1, #15
	beq _a044938
	ldr	r2, [sp]
	mov	r1, r5
	mov	r0, r7
	bl _a043E48
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	add	r1, r4, #1
	and	r4, r1, #255	@ 0xff
	cmp	r4, r6
	cmpcs	r8, #64	@ 0x40
	bne _a0448AC
	b _a04491C

/* ---- f_044950 @ 0x044950 (88 B) ---- */
	.section .t044950,"ax",%progbits
	.global _f044950
_f044950:
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #12
	mov	r4, sp
	mov	r0, r4
	bl _a0442E8
	ldrb	r0, [sp]
	cmp	r0, #0
	beq _a04499C
	ldrb	r0, [r4], #1
	ldrb	r1, [r5], #1
	cmp	r0, r1
	beq _a044990
	add	sp, sp, #12
	mvn	r0, #98	@ 0x62
	pop	{r4, r5, pc}
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a044974
	add	sp, sp, #12
	mov	r0, #0
	pop	{r4, r5, pc}

/* ---- f_0449A8 @ 0x0449A8 (384 B) ---- */
	.section .t0449A8,"ax",%progbits
	.global _f0449A8
_f0449A8:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r9, #0
	sub	sp, sp, #12
	mov	r6, r1
	mov	r4, r0
	mov	r8, r9
	mov	r0, r9
	add	r1, r4, r0
	add	r2, r6, r0
	ldrsb	r1, [r1, #8]
	ldrsb	r2, [r2, #8]
	cmp	r1, r2
	bne _a044AC0
	add	r0, r0, #1
	cmp	r0, #3
	blt _a0449C4
	mov	ip, #0
	strb	ip, [sp, #8]
	mov	r0, #7
	mov	r2, ip
	mov	r3, sp
	ldrsb	r1, [r4, r0]
	cmp	r1, #32
	strbeq	ip, [r3, r0]
	strbne	r1, [r3, r0]
	cmp	r1, #126	@ 0x7e
	cmpeq	r2, #0
	bne _a044A20
	mov	r2, #1
	strb	ip, [r3, r0]
	cmp	r1, #32
	addeq	r8, r8, #1
	subs	r0, r0, #1
	bpl _a0449FC
	mov	r0, #0
	mov	r5, r0
	ldrsb	r1, [r3, r0]
	cmp	r1, #0
	beq _a044A64
	cmp	r1, #126	@ 0x7e
	ldrsb	r2, [r6, r0]
	addeq	r5, r5, #1
	cmp	r1, r2
	bne _a044AC0
	add	r0, r0, #1
	cmp	r0, #9
	blt _a044A38
	mov	r7, #7
	ldrsb	r0, [r4]
	cmp	r8, #0
	beq _a044AAC
	ldrsb	r1, [r6]
	cmp	r0, r1
	beq _a044A90
	ldrb	r0, [r6]
	bl _a04BCD4
	cmp	r0, #0
	beq _a044AC4
	ldrb	r0, [r4]
	cmp	r0, #126	@ 0x7e
	bne _a044ADC
	cmp	r5, #0
	subne	r5, r5, #1
	bne _a044ADC
	b _a044AF0
	cmp	r0, #126	@ 0x7e
	beq _a044ACC
	ldrsb	r1, [r6]
	cmp	r0, r1
	beq _a044ADC
	mov	r0, #0
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	cmp	r5, #0
	subne	r5, r5, #1
	bne _a044AB4
	b _a044AF0
	sub	r7, r7, #1
	add	r4, r4, #1
	cmp	r7, #0
	add	r6, r6, #1
	bgt _a044A68
	cmp	r7, r8
	subge	r7, r7, r8
	subs	r0, r7, #1
	bcc _a044B1C
	add	r1, r9, r9, lsl #2
	ldrsb	r2, [r4, #1]!
	lsl	r1, r1, #1
	sub	r1, r1, #48	@ 0x30
	subs	r0, r0, #1
	add	r9, r2, r1
	bcs _a044B00
	add	sp, sp, #12
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_044B28 @ 0x044B28 (536 B) ---- */
	.section .t044B28,"ax",%progbits
	.global _f044B28
_f044B28:
	ldrb	r2, [r0, #1]
	cmp	r2, #0
	beq _a044B58
	cmp	r2, #255	@ 0xff
	beq _a044BA4
	cmp	r2, #3
	beq _a044BF0
	cmp	r2, #4
	beq _a044C74
	cmp	r2, #33	@ 0x21
	beq _a044CE8
	b _a044D38
	ldrb	r2, [r1, #1]
	cmp	r2, #0
	bne _a044D38
	ldrb	r0, [r0]
	sub	r2, r0, #65	@ 0x41
	cmp	r2, #25
	bhi _a044B84
	add	r2, r0, #32
	ldrb	r3, [r1]
	cmp	r2, r3
	beq _a044D30
	sub	r2, r0, #97	@ 0x61
	cmp	r2, #25
	bhi _a044D38
	sub	r0, r0, #32
	ldrb	r1, [r1]
	cmp	r0, r1
	bne _a044D38
	b _a044D30
	ldrb	r2, [r1, #1]
	cmp	r2, #255	@ 0xff
	bne _a044D38
	ldrb	r0, [r0]
	sub	r2, r0, #33	@ 0x21
	cmp	r2, #25
	bhi _a044BD0
	add	r2, r0, #32
	ldrb	r3, [r1]
	cmp	r2, r3
	beq _a044D30
	sub	r2, r0, #65	@ 0x41
	cmp	r2, #25
	bhi _a044D38
	sub	r0, r0, #32
	ldrb	r1, [r1]
	cmp	r0, r1
	bne _a044D38
	b _a044D30
	ldrb	r2, [r1, #1]
	cmp	r2, #3
	bne _a044D38
	ldrb	r0, [r0]
	sub	r2, r0, #145	@ 0x91
	cmp	r2, #16
	bhi _a044C1C
	add	r2, r0, #32
	ldrb	r3, [r1]
	cmp	r2, r3
	beq _a044D30
	sub	r2, r0, #163	@ 0xa3
	cmp	r2, #6
	bhi _a044C38
	add	r2, r0, #32
	ldrb	r3, [r1]
	cmp	r2, r3
	beq _a044D30
	sub	r2, r0, #177	@ 0xb1
	cmp	r2, #16
	bhi _a044C54
	sub	r2, r0, #32
	ldrb	r3, [r1]
	cmp	r2, r3
	beq _a044D30
	sub	r2, r0, #195	@ 0xc3
	cmp	r2, #6
	bhi _a044D38
	sub	r0, r0, #32
	ldrb	r1, [r1]
	cmp	r0, r1
	bne _a044D38
	b _a044D30
	ldrb	r2, [r1, #1]
	cmp	r2, #4
	bne _a044D38
	ldrb	r0, [r0]
	sub	r2, r0, #16
	cmp	r2, #31
	bhi _a044CA0
	add	r2, r0, #32
	ldrb	r3, [r1]
	cmp	r2, r3
	beq _a044D30
	cmp	r0, #1
	bne _a044CB4
	ldrb	r2, [r1]
	cmp	r2, #81	@ 0x51
	beq _a044D30
	sub	r2, r0, #48	@ 0x30
	cmp	r2, #31
	bhi _a044CD0
	sub	r2, r0, #32
	ldrb	r3, [r1]
	cmp	r2, r3
	beq _a044D30
	cmp	r0, #81	@ 0x51
	bne _a044D38
	ldrb	r0, [r1]
	cmp	r0, #1
	bne _a044D38
	bx	lr
	ldrb	r2, [r1, #1]
	cmp	r2, #33	@ 0x21
	bne _a044D38
	ldrb	r0, [r0]
	sub	r2, r0, #96	@ 0x60
	cmp	r2, #9
	bhi _a044D14
	add	r2, r0, #16
	ldrb	r3, [r1]
	cmp	r2, r3
	beq _a044D30
	sub	r2, r0, #112	@ 0x70
	cmp	r2, #9
	bhi _a044D38
	sub	r0, r0, #16
	ldrb	r1, [r1]
	cmp	r0, r1
	bne _a044D38
	mov	r0, #1
	bx	lr
	mov	r0, #0
	bx	lr

/* ---- f_044D40 @ 0x044D40 (232 B) ---- */
	.section .t044D40,"ax",%progbits
	.global _f044D40
_f044D40:
	push	{r4, r5, r6}
	mov	r3, #0
	mov	r5, r0
	add	r2, r0, #1
	mov	r0, r3
	mov	ip, r3
	ldrb	r4, [r2]
	cmp	r4, #0
	bne _a044D70
	ldrb	r6, [r2, #1]
	cmp	r6, #0
	beq _a044E1C
	add	r3, r3, #1
	strb	r4, [r1]
	cmp	r3, #5
	ldrb	r4, [r2, #1]
	add	r0, r0, #1
	add	r2, r2, #2
	strb	r4, [r1, #1]
	add	r1, r1, #2
	blt _a044D58
	add	r2, r5, #14
	mov	r3, #0
	ldrb	r4, [r2]
	cmp	r4, #0
	bne _a044DB4
	ldrb	r6, [r2, #1]
	cmp	r6, #0
	beq _a044E1C
	add	r3, r3, #1
	strb	r4, [r1]
	cmp	r3, #6
	ldrb	r4, [r2, #1]
	add	r0, r0, #1
	add	r2, r2, #2
	strb	r4, [r1, #1]
	add	r1, r1, #2
	blt _a044D9C
	add	r2, r5, #28
	mov	r3, #0
	ldrb	r4, [r2]
	cmp	r4, #0
	bne _a044DF8
	ldrb	r5, [r2, #1]
	cmp	r5, #0
	beq _a044E1C
	add	r3, r3, #1
	strb	r4, [r1]
	cmp	r3, #2
	ldrb	r4, [r2, #1]
	add	r0, r0, #1
	add	r2, r2, #2
	strb	r4, [r1, #1]
	add	r1, r1, #2
	blt _a044DE0
	strb	ip, [r1]
	pop	{r4, r5, r6}
	bx	lr

/* ---- f_044E28 @ 0x044E28 (524 B) ---- */
	.section .t044E28,"ax",%progbits
	.global _f044E28
_f044E28:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	fp, r0
	sub	sp, sp, #44	@ 0x2c
	mov	r5, r1
	mvn	r1, #0
	mov	sl, r3
	ldr	r0, [sp, #84]	@ 0x54
	mov	r4, r2
	str	r1, [sp, #32]
	movw	r1, #3596	@ 0xe0c
	add	r0, r0, r1
	str	r0, [sp]
	ldr	r0, [fp, #108]	@ 0x6c
	lsr	r1, r0, #5
	mov	r0, r5
	mov	r6, r1
	bl _a055148
	cmp	r5, #0
	beq _a044E7C
	cmp	r1, #0
	beq _a044EC4
	mov	r9, r0
	mov	r1, r0
	mov	r2, sp
	mov	r0, fp
	bl _a043F48
	cmp	r0, #0
	bne _a044FF4
	ldr	r6, [fp, #108]	@ 0x6c
	mov	r0, r5
	lsr	r1, r6, #5
	bl _a055148
	cmp	r1, #0
	beq _a044ED8
	ldr	r0, [sp]
	add	r6, r0, r1, lsl #5
	cmp	r5, #0
	bne _a044EF0
	b _a044EE8
	mov	r1, r6
	sub	r0, r5, #1
	bl _a055148
	mov	r9, r0
	b _a044E80
	ldr	r1, [sp]
	bic	r0, r6, #31
	add	r6, r0, r1
	b _a044EB8
	ldr	r0, [sp]
	add	r6, r0, #32
	cmp	sl, #1
	mov	r8, #1
	bls _a044FA8
	sub	r0, sl, #1
	str	r0, [sp, #36]	@ 0x24
	sub	r6, r6, #32
	add	r1, sp, #4
	mov	r0, r6
	bl _a044D40
	subs	r7, r0, #1
	add	r5, sp, #4
	bcc _a044F54
	ldrh	r0, [r4]
	ldrh	r1, [r5]
	cmp	r0, r1
	beq _a044F44
	mov	r1, r5
	mov	r0, r4
	bl _a044B28
	cmp	r0, #0
	beq _a044FFC
	subs	r7, r7, #1
	add	r4, r4, #2
	add	r5, r5, #2
	bcs _a044F20
	ldr	r0, [sp]
	cmp	r6, r0
	bne _a044F98
	ldr	r0, [sp, #36]	@ 0x24
	cmp	r8, r0
	beq _a044F98
	sub	r9, r9, #1
	mov	r2, sp
	mov	r1, r9
	mov	r0, fp
	bl _a043F48
	cmp	r0, #0
	bne _a044FF4
	ldr	r0, [fp, #108]	@ 0x6c
	ldr	r1, [sp]
	bic	r0, r0, #31
	add	r6, r0, r1
	add	r0, r8, #1
	and	r8, r0, #255	@ 0xff
	cmp	r8, sl
	bcc _a044F04
	ldrb	r0, [r6]
	tst	r0, #64	@ 0x40
	beq _a044FBC
	mov	r0, #0
	str	r0, [sp, #32]
	ldr	r0, [sp, #80]	@ 0x50
	cmp	r9, r0
	beq _a044FE0
	mov	r1, r0
	mov	r2, sp
	mov	r0, fp
	bl _a043F48
	cmp	r0, #0
	bne _a044FF4
	ldrb	r0, [r4]
	cmp	r0, #0
	ldreq	r0, [sp, #32]
	beq _a044FF4
	mvn	r0, #98	@ 0x62
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #80]	@ 0x50
	cmp	r9, r0
	beq _a044FF0
	mov	r1, r0
	mov	r2, sp
	mov	r0, fp
	bl _a043F48
	cmp	r0, #0
	beq _a044FF0
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	andeq	r8, r1, r0, lsr #13
	andeq	r4, pc, pc, lsr r2	@ <UNPREDICTABLE>
	stclgt	12, cr12, [ip], {205}	@ 0xcd

/* ---- f_045034 @ 0x045034 (1352 B) ---- */
	.section .t045034,"ax",%progbits
	.global _f045034
_f045034:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mvn	r8, #0
	sub	sp, sp, #84	@ 0x54
	add	r1, pc, #952	@ 0x3b8
	mov	sl, #0
	mov	r4, r3
	str	r8, [sp, #80]	@ 0x50
	mov	r6, sl
	ldr	r0, [r1]
	mov	r9, sl
	ldr	r1, [r1, #4]
	mov	r5, sl
	ldr	fp, [sp, #144]	@ 0x90
	add	r2, sp, #72	@ 0x48
	strb	sl, [sp, #72]	@ 0x48
	strd	r0, [sp, #40]	@ 0x28
	movw	r0, #3596	@ 0xe0c
	add	r0, r0, fp
	str	r0, [sp, #76]	@ 0x4c
	movw	r0, #1036	@ 0x40c
	add	r1, fp, r0
	str	r1, [sp, #68]	@ 0x44
	ldr	r0, [sp, #88]	@ 0x58
	bl _a04BDC8
	cmn	r0, #99	@ 0x63
	mov	r7, r0
	mvneq	r0, #69	@ 0x45
	beq _a0452EC
	ldr	r0, [sp, #88]	@ 0x58
	add	r2, sp, #40	@ 0x28
	add	r1, sp, #24
	bl _a044498
	sxtb	r0, r0
	cmp	r0, #1
	beq _a0450D8
	cmp	r0, #0
	beq _a045120
	ldrb	r0, [sp, #72]	@ 0x48
	cmp	r0, #0
	bne _a045120
	b _a0450F8
	ldr	r1, [pc, #808]	@ 0x45408
	sub	r0, r7, #1
	smull	r1, r0, r1, r0
	asr	r1, r0, #2
	sub	r0, r1, r0, asr #31
	add	r0, r0, #1
	uxth	r6, r0
	b _a0450C8
	cmp	r4, #0
	cmpne	r4, #2
	bne _a045120
	ldr	r1, [sp, #88]	@ 0x58
	mov	r2, #13
	add	r0, sp, #52	@ 0x34
	bl _a04C36C
	add	r1, sp, #52	@ 0x34
	add	r0, sp, #24
	bl _a04C5D0
	add	r0, r6, #1
	mov	r7, #0
	uxth	r6, r0
	ldr	r0, [sp, #84]	@ 0x54
	ldrh	r1, [r0, #10]
	add	r0, fp, #5632	@ 0x1600
	str	r0, [sp, #48]	@ 0x30
	cmp	r1, #0
	bls _a045440
	ldr	r0, [sp, #84]	@ 0x54
	ldr	r0, [r0, #108]	@ 0x6c
	lsr	r1, r0, #5
	mov	r0, r7
	bl _a055148
	cmp	r1, #0
	str	r0, [sp]
	bne _a045188
	mov	r1, r0
	ldr	r0, [sp, #84]	@ 0x54
	add	r2, sp, #76	@ 0x4c
	bl _a043F48
	cmp	r0, #0
	bne _a0452EC
	ldr	r0, [sp]
	ldr	r5, [sp, #76]	@ 0x4c
	str	r0, [sp, #80]	@ 0x50
	cmp	r5, #0
	beq _a045450
	ldrb	r0, [r5]
	cmp	r0, #229	@ 0xe5
	beq _a0451B8
	cmp	r0, #0
	beq _a0451E0
	mov	sl, #0
	ldrb	r0, [r5, #11]
	tst	r0, #8
	beq _a04530C
	b _a045424
	cmp	r4, #0
	add	r5, r5, #32
	cmpne	r4, #2
	beq _a045428
	add	r0, sl, #1
	uxth	sl, r0
	cmp	sl, r6
	cmncs	r8, #1
	sxtheq	r8, r7
	b _a045428
	cmp	r4, #0
	cmpne	r4, #2
	beq _a045570
	ldr	r0, [pc, #-456]	@ 0x4502c
	cmp	r9, r0
	bhi _a0454B0
	cmp	r9, #0
	beq _a04520C
	mov	r1, r9
	add	r0, sp, #40	@ 0x28
	bl _a0447BC
	ldr	r0, [sp, #88]	@ 0x58
	add	r2, sp, #40	@ 0x28
	add	r1, sp, #24
	bl _a044498
	sxtb	r5, r0
	ldr	r2, [sp, #84]	@ 0x54
	add	r1, sp, #24
	add	r0, sp, #8
	bl _a0442E8
	ldrb	r0, [sp, #8]
	cmp	r0, #229	@ 0xe5
	bne _a045244
	mov	r0, #5
	strb	r0, [sp, #8]
	mov	r2, #11
	ldr	r0, [sp, #92]	@ 0x5c
	add	r1, sp, #8
	bl _a04C36C
	cmp	r8, #0
	blt _a045280
	ldr	r0, [sp, #140]	@ 0x8c
	cmp	r4, #3
	str	r8, [r0]
	ldr	r0, [sp, #48]	@ 0x30
	strh	r8, [r0, #32]
	ldr	r0, [sp, #48]	@ 0x30
	strh	r6, [r0, #34]	@ 0x22
	bne _a045534
	b _a045558
	ldr	r0, [sp, #84]	@ 0x54
	ldrh	r0, [r0, #10]
	sub	r0, r0, r7
	add	r0, r0, sl
	uxth	r0, r0
	cmp	r6, r0
	bhi _a0454B0
	ldr	r1, [sp, #140]	@ 0x8c
	add	r0, r7, r6
	cmp	r4, #3
	sub	r0, r0, sl
	sub	r0, r0, #1
	str	r0, [r1]
	ldr	r1, [sp, #48]	@ 0x30
	strh	r0, [r1, #32]
	ldr	r1, [sp, #48]	@ 0x30
	strh	r6, [r1, #34]	@ 0x22
	beq _a045558
	uxth	r1, r0
	cmp	r5, #1
	str	r6, [sp]
	str	fp, [sp, #4]
	beq _a0452F4
	ldr	r0, [sp, #84]	@ 0x54
	mov	r3, #0
	ldr	r2, [sp, #92]	@ 0x5c
	bl _a044138
	add	sp, sp, #100	@ 0x64
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #84]	@ 0x54
	ldr	r2, [sp, #92]	@ 0x5c
	ldr	r3, [sp, #68]	@ 0x44
	bl _a044138
	add	sp, sp, #100	@ 0x64
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r4, #3
	beq _a045424
	ldr	r0, [sp, #80]	@ 0x50
	str	fp, [sp, #4]
	mov	r3, r6
	ldr	r2, [sp, #68]	@ 0x44
	mov	r1, r7
	str	r0, [sp]
	ldr	r0, [sp, #84]	@ 0x54
	bl _a044E28
	ldr	r2, [sp, #84]	@ 0x54
	add	r1, sp, #24
	str	r0, [sp]
	add	r0, sp, #8
	bl _a0442E8
	ldrb	r0, [sp, #8]
	cmp	r0, #229	@ 0xe5
	bne _a04535C
	mov	r0, #5
	strb	r0, [sp, #8]
	add	r1, sp, #8
	mov	r0, r5
	bl _a0449A8
	cmp	r0, r9
	addcs	r9, r0, #1
	ldr	r0, [sp]
	cmp	r0, #0
	beq _a0453EC
	ldr	r0, [sp, #88]	@ 0x58
	bl _a04C464
	cmp	r0, #12
	bhi _a045424
	cmp	r9, #0
	beq _a0453A0
	mov	r1, r9
	add	r0, sp, #40	@ 0x28
	bl _a0447BC
	ldr	r0, [sp, #88]	@ 0x58
	add	r2, sp, #40	@ 0x28
	add	r1, sp, #24
	bl _a044498
	ldr	r2, [sp, #84]	@ 0x54
	add	r1, sp, #24
	add	r0, sp, #8
	bl _a0442E8
	ldrb	r0, [sp, #8]
	cmp	r0, #229	@ 0xe5
	bne _a0453D4
	mov	r0, #5
	strb	r0, [sp, #8]
	add	r1, sp, #8
	ldr	r2, [sp, #84]	@ 0x54
	mov	r0, r5
	bl _a044950
	cmp	r0, #0
	bne _a045424
	cmp	r4, #1
	beq _a045450
	mov	r2, #32
	mov	r1, r5
	b _a04540C
	andeq	r0, r0, r1, lsr r0
	andeq	r0, r0, r0
	/* 45408: cdpmi	12, 12, cr14, cr4, cr15, {2} */
	.word 0x4EC4EC4F
	ldr	r0, [sp, #92]	@ 0x5c
	bl _a04C36C
	cmp	r4, #2
	beq _a04545C
	cmp	r4, #0
	beq _a045478
	add	r5, r5, #32
	add	r0, r7, #1
	uxth	r7, r0
	ldr	r0, [sp, #84]	@ 0x54
	ldrh	r0, [r0, #10]
	cmp	r0, r7
	bhi _a045144
	cmp	r4, #1
	cmpne	r4, #3
	beq _a04549C
	b _a045570
	add	sp, sp, #100	@ 0x64
	mvn	r0, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #84]	@ 0x54
	mov	r3, fp
	mov	r2, r6
	mov	r1, r7
	bl _a04483C
	add	sp, sp, #100	@ 0x64
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #140]	@ 0x8c
	str	r7, [r0]
	ldr	r0, [sp, #48]	@ 0x30
	strh	r7, [r0, #32]
	ldr	r0, [sp, #48]	@ 0x30
	strh	r6, [r0, #34]	@ 0x22
	add	sp, sp, #100	@ 0x64
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r8, #0
	blt _a045564
	ldr	r0, [pc, #-1152]	@ 0x4502c
	cmp	r9, r0
	bls _a0454BC
	add	sp, sp, #100	@ 0x64
	mvn	r0, #65	@ 0x41
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r9, #0
	beq _a0454D0
	mov	r1, r9
	add	r0, sp, #40	@ 0x28
	bl _a0447BC
	ldr	r0, [sp, #88]	@ 0x58
	add	r2, sp, #40	@ 0x28
	add	r1, sp, #24
	bl _a044498
	ldr	r2, [sp, #84]	@ 0x54
	add	r1, sp, #24
	add	r0, sp, #8
	bl _a0442E8
	ldrb	r0, [sp, #8]
	cmp	r0, #229	@ 0xe5
	bne _a045504
	mov	r0, #5
	strb	r0, [sp, #8]
	mov	r2, #11
	ldr	r0, [sp, #92]	@ 0x5c
	add	r1, sp, #8
	bl _a04C36C
	ldr	r0, [sp, #140]	@ 0x8c
	cmp	r4, #3
	str	r8, [r0]
	ldr	r0, [sp, #48]	@ 0x30
	strh	r8, [r0, #32]
	ldr	r0, [sp, #48]	@ 0x30
	strh	r6, [r0, #34]	@ 0x22
	beq _a045558
	uxth	r1, r8
	str	fp, [sp, #4]
	ldr	r0, [sp, #84]	@ 0x54
	ldr	r2, [sp, #92]	@ 0x5c
	ldr	r3, [sp, #68]	@ 0x44
	str	r6, [sp]
	bl _a044138
	add	sp, sp, #100	@ 0x64
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	sp, sp, #100	@ 0x64
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r4, #3
	mvneq	r0, #10
	beq _a0452EC
	add	sp, sp, #100	@ 0x64
	mvn	r0, #70	@ 0x46
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_04557C @ 0x04557C (108 B) ---- */
	.section .t04557C,"ax",%progbits
	.global _f04557C
_f04557C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r7, r3
	sub	sp, sp, #16
	mov	r8, r2
	mov	r9, r1
	mov	sl, r0
	ldr	r4, [sp, #56]	@ 0x38
	ldr	r5, [sp, #52]	@ 0x34
	ldr	r6, [sp, #48]	@ 0x30
	bl _a04CC04
	cmp	r0, #0
	mvnne	r0, #36	@ 0x24
	bne _a0455E0
	mov	r3, r7
	mov	r2, r8
	mov	r1, r9
	mov	r0, sl
	str	r4, [sp, #8]
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a045034
	mov	r4, r0
	mov	r0, sl
	bl _a04CCA8
	mov	r0, r4
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_0455E8 @ 0x0455E8 (204 B) ---- */
	.section .t0455E8,"ax",%progbits
	.global _f0455E8
_f0455E8:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r2
	mov	r3, r2
	mov	r6, r0
	mov	r2, sp
	bl _a049030
	cmp	r0, #0
	bne _a045668
	ldr	r1, [sp]
	cmp	r1, #0
	beq _a045678
	mov	r0, r6
	bl _a043BC4
	mov	r5, r0
	movw	r0, #1548	@ 0x60c
	mov	r3, #512	@ 0x200
	add	r0, r0, r4
	mov	r2, r3
	mov	r1, #0
	mov	r7, r0
	bl _a04C38C
	ldrh	r0, [r6, #4]
	mov	r4, #0
	cmp	r0, #0
	ble _a0456A0
	mov	r3, #1
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl _a043D04
	cmp	r0, #0
	beq _a04568C
	mov	r1, #0
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r1, #0
	mvn	r0, #10
	bl _a043A44
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
	ldrh	r0, [r6, #4]
	add	r4, r4, #1
	add	r5, r5, #1
	cmp	r0, r4
	bgt _a04564C
	mov	r1, #0
	mov	r0, r1
	bl _a043A44
	ldr	r0, [sp]
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_0456B4 @ 0x0456B4 (176 B) ---- */
	.section .t0456B4,"ax",%progbits
	.global _f0456B4
_f0456B4:
	push	{r4, r5, r6}
	mov	r4, r2
	mov	ip, #0
	mov	r5, #229	@ 0xe5
	cmp	r2, #0
	beq _a045758
	cmp	r4, r2
	beq _a0456E0
	ldrb	r6, [r0, #11]
	cmp	r6, #15
	bne _a0456E4
	strb	r5, [r0]
	ldr	r6, [r1, ip, lsl #2]
	cmp	r6, r0
	bne _a045730
	sub	r0, r2, #1
	lsl	r2, r0, #16
	lsrs	r2, r2, #16
	beq _a045758
	add	r0, r1, ip, lsl #2
	ldr	r6, [r3, #108]	@ 0x6c
	add	ip, ip, #1
	ldr	r0, [r0, #4]
	cmp	ip, #3
	bic	r6, r6, #31
	add	r0, r0, r6
	sub	r0, r0, #32
	blt _a0456C4
	pop	{r4, r5, r6}
	mvn	r0, #67	@ 0x43
	bx	lr
	cmp	r2, #0
	sub	r0, r0, #32
	beq _a045748
	ldrb	r6, [r0, #11]
	cmp	r6, #15
	bne _a045758
	sub	r2, r2, #1
	lsl	r2, r2, #16
	lsrs	r2, r2, #16
	bne _a0456CC
	mov	r0, #0
	pop	{r4, r5, r6}
	bx	lr

/* ---- f_045764 @ 0x045764 (140 B) ---- */
	.section .t045764,"ax",%progbits
	.global _f045764
_f045764:
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #12
	mov	r4, sp
	mov	r0, r4
	bl _a0442E8
	ldrb	r0, [sp]
	cmp	r0, #229	@ 0xe5
	beq _a0457CC
	cmp	r0, #0
	beq _a0457E4
	ldrb	r0, [r4]
	bl _a04BCD4
	cmp	r0, #0
	beq _a0457B0
	ldrb	r0, [r4], #1
	ldrb	r1, [r5], #1
	cmp	r0, r1
	bne _a0457C0
	ldrb	r0, [r4], #1
	ldrb	r1, [r5], #1
	cmp	r0, r1
	beq _a0457D8
	add	sp, sp, #12
	mvn	r0, #98	@ 0x62
	pop	{r4, r5, pc}
	mov	r0, #5
	strb	r0, [sp]
	b _a045790
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a045790
	add	sp, sp, #12
	mov	r0, #0
	pop	{r4, r5, pc}

/* ---- f_0457F0 @ 0x0457F0 (92 B) ---- */
	.section .t0457F0,"ax",%progbits
	.global _f0457F0
_f0457F0:
	push	{r4, r5, lr}
	mov	r5, r2
	sub	sp, sp, #12
	bl _a0449A8
	mov	r4, r0
	mov	r0, r5
	bl _a04CA78
	cmp	r4, r0
	blt _a045840
	ldr	r0, [pc, #2032]	@ 0x4600c
	cmp	r0, r4
	mvnle	r0, #65	@ 0x41
	ble _a045844
	mov	r2, #10
	mov	r1, sp
	add	r0, r4, #1
	bl _a04CAA8
	mov	r1, sp
	mov	r0, r5
	bl _a04C4B4
	mov	r0, #0
	add	sp, sp, #12
	pop	{r4, r5, pc}

/* ---- f_04584C @ 0x04584C (228 B) ---- */
	.section .t04584C,"ax",%progbits
	.global _f04584C
_f04584C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r0
	sub	sp, sp, #28
	mov	sl, r3
	mov	r4, r2
	mov	r6, r1
	mov	r8, #0
	mov	r0, r1
	bl _a0440FC
	mov	fp, r0
	ldr	r0, [r9, r8, lsl #2]
	cmp	r0, r6
	subne	r6, r6, #32
	bne _a0458A4
	add	r8, r8, #1
	ldr	r0, [r9, r8, lsl #2]
	cmp	r0, #0
	beq _a045924
	ldr	r1, [sl, #108]	@ 0x6c
	bic	r1, r1, #31
	add	r0, r0, r1
	sub	r6, r0, #32
	ldrb	r0, [r6, #11]
	cmp	r0, #15
	bne _a045924
	ldrb	r0, [r6, #13]
	cmp	r0, fp
	bne _a045924
	mov	r1, sp
	mov	r0, r6
	bl _a044D40
	subs	r7, r0, #0
	mov	r5, sp
	ble _a04590C
	ldrh	r0, [r4]
	ldrh	r1, [r5]
	cmp	r0, r1
	beq _a0458F8
	mov	r1, r5
	mov	r0, r4
	bl _a044B28
	cmp	r0, #0
	beq _a045924
	sub	r7, r7, #1
	cmp	r7, #0
	add	r4, r4, #2
	add	r5, r5, #2
	bgt _a0458D4
	ldrb	r0, [r6]
	tst	r0, #64	@ 0x40
	beq _a045874
	ldrh	r0, [r4]
	cmp	r0, #0
	beq _a045928
	mvn	r0, #98	@ 0x62
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_045930 @ 0x045930 (408 B) ---- */
	.section .t045930,"ax",%progbits
	.global _f045930
_f045930:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	sl, r0
	mov	r5, #0
	mov	r7, r1
	ldr	r0, [sp, #48]	@ 0x30
	movw	r1, #1548	@ 0x60c
	ldr	r6, [sp, #44]	@ 0x2c
	mov	r4, r2
	ldr	r9, [sp, #40]	@ 0x28
	mov	r8, r3
	strb	r5, [r3, #12]
	add	r0, r0, r1
	str	r0, [sp]
	mov	r2, sp
	ldr	r1, [r7]
	mov	r0, sl
	bl _a043EA0
	cmp	r0, #0
	bne _a045AB0
	ldr	r0, [sp]
	add	r4, r0, r4, lsl #5
	ldrb	r0, [r8]
	cmp	r0, #229	@ 0xe5
	bne _a045998
	mov	r0, #5
	strb	r0, [r8]
	mov	r2, #32
	mov	r1, r8
	mov	r0, r4
	bl _a04C36C
	subs	r6, r6, #1
	beq _a045AB4
	ldr	r2, [sp]
	cmp	r4, r2
	bne _a0459FC
	ldr	r1, [r7]
	mov	r0, sl
	bl _a043DB8
	cmp	r0, #0
	bne _a045AB0
	ldr	r1, [r7, #4]
	mov	r5, #1
	mov	r2, sp
	mov	r0, sl
	bl _a043EA0
	cmp	r0, #0
	bne _a045AB0
	ldr	r1, [sl, #108]	@ 0x6c
	ldr	r0, [sp]
	bic	r1, r1, #31
	add	r4, r1, r0
	mov	r0, r8
	bl _a0440FC
	mov	fp, r0
	mov	r8, #1
	sub	r4, r4, #32
	mov	r2, sl
	mov	r1, r9
	mov	r0, r4
	bl _a043FA0
	strb	r8, [r4]
	add	r9, r9, r0, lsl #1
	mov	r0, #15
	strb	r0, [r4, #11]
	strb	fp, [r4, #13]
	ldr	r2, [sp]
	cmp	r4, r2
	bne _a045A88
	cmp	r6, #1
	beq _a045A88
	ldr	r1, [r7, r5, lsl #2]
	mov	r0, sl
	bl _a043DB8
	cmp	r0, #0
	bne _a045AB0
	add	r5, r5, #1
	mov	r2, sp
	mov	r0, sl
	ldr	r1, [r7, r5, lsl #2]
	bl _a043EA0
	cmp	r0, #0
	bne _a045AB0
	ldr	r1, [sl, #108]	@ 0x6c
	ldr	r0, [sp]
	bic	r1, r1, #31
	add	r4, r1, r0
	subs	r6, r6, #1
	add	r8, r8, #1
	bne _a045A0C
	ldrb	r0, [r4]
	orr	r0, r0, #64	@ 0x40
	strb	r0, [r4]
	mov	r0, sl
	ldr	r1, [r7, r5, lsl #2]
	ldr	r2, [sp]
	bl _a043DB8
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [r7]
	mov	r0, sl
	ldr	r2, [sp]
	bl _a043DB8
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_045AC8 @ 0x045AC8 (60 B) ---- */
	.section .t045AC8,"ax",%progbits
	.global _f045AC8
_f045AC8:
	push	{r4, r5, r6, lr}
	cmp	r1, #12
	cmpne	r1, #16
	mov	r4, r0
	beq _a045AF8
	add	r0, r4, #26
	bl _a04CB44
	mov	r5, r0
	add	r0, r4, #20
	bl _a04CB44
	add	r0, r5, r0, lsl #16
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	add	r0, r0, #26
	b _a04CB44

/* ---- f_045B04 @ 0x045B04 (2316 B) ---- */
	.section .t045B04,"ax",%progbits
	.global _f045B04
_f045B04:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r0
	sub	sp, sp, #172	@ 0xac
	mov	r0, #1
	mov	r2, #11
	mov	r1, #32
	str	r0, [sp, #156]	@ 0x9c
	add	r0, sp, #116	@ 0x74
	ldr	r6, [sp, #224]	@ 0xe0
	ldr	r3, [r9, #108]	@ 0x6c
	bl _a04C38C
	mov	r0, #46	@ 0x2e
	movw	r1, #1548	@ 0x60c
	strb	r0, [sp, #116]	@ 0x74
	movw	r2, #2572	@ 0xa0c
	ldr	r0, [sp, #240]	@ 0xf0
	mov	r8, #0
	add	r0, r0, r1
	movw	r1, #2060	@ 0x80c
	str	r0, [sp, #40]	@ 0x28
	ldr	r0, [sp, #240]	@ 0xf0
	add	r0, r0, r1
	ldr	r1, [sp, #240]	@ 0xf0
	str	r0, [sp, #44]	@ 0x2c
	strb	r8, [sp, #64]	@ 0x40
	add	r4, r1, r2
	str	r4, [sp, #48]	@ 0x30
	mov	r2, #512	@ 0x200
	ldr	r3, [r9, #108]	@ 0x6c
	mov	r1, r8
	bl _a04C38C
	ldr	r3, [r9, #108]	@ 0x6c
	mov	r2, #512	@ 0x200
	mov	r1, #0
	mov	r0, r4
	bl _a04C38C
	ldr	r3, [r9, #108]	@ 0x6c
	mov	r2, #12
	mov	r1, #0
	add	r0, sp, #12
	bl _a04C38C
	ldr	r3, [r9, #108]	@ 0x6c
	mov	r2, #12
	mov	r1, #0
	add	r0, sp, #96	@ 0x60
	bl _a04C38C
	strb	r8, [sp, #160]	@ 0xa0
	mov	r0, #49	@ 0x31
	ldr	r1, [sp, #240]	@ 0xf0
	mov	sl, #0
	strb	r0, [sp, #88]	@ 0x58
	mov	r0, #114	@ 0x72
	ldr	r2, [sp, #176]	@ 0xb0
	mvn	fp, #0
	strd	r0, [sp]
	mov	r7, sl
	strb	r8, [sp, #89]	@ 0x59
	mov	r4, sl
	mov	r5, sl
	mov	r3, sl
	add	r1, sp, #164	@ 0xa4
	mov	r0, r9
	bl _a048A10
	cmp	r0, #0
	bne _a045DDC
	ldr	r0, [sp, #164]	@ 0xa4
	cmp	r0, #0
	beq _a045DD8
	ldr	r0, [sp, #240]	@ 0xf0
	movw	r1, #1036	@ 0x40c
	add	r2, sp, #160	@ 0xa0
	add	r1, r1, r0
	ldr	r0, [sp, #180]	@ 0xb4
	str	r1, [sp, #144]	@ 0x90
	bl _a04BDC8
	cmn	r0, #99	@ 0x63
	mov	r8, r0
	mvneq	r0, #69	@ 0x45
	beq _a045DDC
	cmp	r6, #0
	cmpne	r6, #2
	bne _a045C70
	ldr	r0, [sp, #180]	@ 0xb4
	bl _a04C464
	cmp	r0, #12
	bhi _a045C70
	ldr	r1, [sp, #180]	@ 0xb4
	add	r0, sp, #64	@ 0x40
	bl _a04C4B4
	add	r0, sp, #64	@ 0x40
	bl _a04C7F8
	ldrb	r0, [sp, #64]	@ 0x40
	add	r2, pc, #916	@ 0x394
	add	r1, sp, #24
	cmp	r0, #0
	beq _a045C9C
	add	r0, sp, #64	@ 0x40
	bl _a044498
	str	r0, [sp, #112]	@ 0x70
	cmp	r0, #1
	bne _a045CC8
	b _a045CAC
	ldr	r0, [sp, #180]	@ 0xb4
	bl _a044498
	str	r0, [sp, #112]	@ 0x70
	b _a045C90
	ldr	r1, [pc, #-2220]	@ 0x45408
	sub	r0, r8, #1
	smull	r1, r0, r1, r0
	asr	r1, r0, #2
	sub	r0, r1, r0, asr #31
	add	r0, r0, #1
	uxth	r7, r0
	add	r0, r7, #1
	uxth	r0, r0
	str	r0, [sp, #80]	@ 0x50
	ldr	r0, [sp, #112]	@ 0x70
	cmp	r0, #0
	beq _a045D24
	ldrb	r0, [sp, #160]	@ 0xa0
	cmp	r0, #0
	bne _a045D24
	cmp	r6, #0
	cmpne	r6, #2
	bne _a045D24
	mov	r2, #13
	add	r1, sp, #64	@ 0x40
	add	r0, sp, #128	@ 0x80
	bl _a04C36C
	add	r1, sp, #128	@ 0x80
	add	r0, sp, #24
	bl _a04C5D0
	cmp	r0, #0
	bne _a045D24
	mov	r0, #0
	str	r0, [sp, #112]	@ 0x70
	movw	r1, #5668	@ 0x1624
	ldr	r0, [sp, #240]	@ 0xf0
	mov	r7, #0
	add	r0, r0, r1
	str	r0, [sp, #152]	@ 0x98
	ldr	r0, [sp, #240]	@ 0xf0
	add	r0, r0, #5632	@ 0x1600
	str	r0, [sp, #108]	@ 0x6c
	mov	r0, r9
	ldr	r1, [sp, #176]	@ 0xb0
	bl _a043BC4
	str	r0, [sp, #8]
	mov	r0, #0
	str	r0, [sp, #84]	@ 0x54
	ldrh	r0, [r9, #4]
	cmp	r0, #0
	ble _a046288
	ldr	r1, [sp, #8]
	add	r2, sp, #40	@ 0x28
	mov	r0, r9
	bl _a043EA0
	cmp	r0, #0
	bne _a045DDC
	ldr	r0, [sp, #8]
	ldr	r8, [sp, #40]	@ 0x28
	str	r0, [sp, #12]
	ldr	r0, [sp, #156]	@ 0x9c
	cmp	r0, #1
	bne _a045DEC
	ldr	r1, [r9, #52]	@ 0x34
	ldr	r0, [sp, #176]	@ 0xb0
	cmp	r1, r0
	beq _a045DE4
	mov	r2, #11
	add	r1, sp, #116	@ 0x74
	mov	r0, r8
	bl _a04C6D0
	cmp	r0, #0
	bne _a045DD8
	mov	r0, r8
	ldrsb	r1, [r9, #16]
	bl _a045AC8
	ldr	r1, [sp, #176]	@ 0xb0
	cmp	r0, r1
	beq _a045DE4
	mvn	r0, #70	@ 0x46
	add	sp, sp, #188	@ 0xbc
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #0
	str	r0, [sp, #156]	@ 0x9c
	mov	r7, #0
	ldr	r0, [r9, #108]	@ 0x6c
	cmp	r7, r0, lsr #5
	bcs _a046240
	ldrb	r0, [r8]
	cmp	r0, #0
	beq _a045E2C
	cmp	r0, #229	@ 0xe5
	beq _a0460A4
	mov	sl, #0
	ldrsb	r0, [r8, #11]
	tst	r0, #48	@ 0x30
	beq _a0460F8
	cmp	r5, #0
	beq _a04613C
	b _a04610C
	cmp	r6, #0
	cmpne	r6, #2
	beq _a046404
	ldr	r0, [sp, #180]	@ 0xb4
	add	r2, sp, #88	@ 0x58
	add	r1, sp, #24
	bl _a044498
	mov	r2, r9
	add	r1, sp, #24
	add	r0, sp, #52	@ 0x34
	bl _a0442E8
	ldr	r0, [sp, #184]	@ 0xb8
	mov	r2, #11
	add	r1, sp, #52	@ 0x34
	bl _a04C36C
	cmp	fp, #0
	blt _a045ECC
	ldr	r0, [sp, #108]	@ 0x6c
	mov	r2, #12
	strh	fp, [r0, #32]
	ldr	r1, [sp, #108]	@ 0x6c
	ldr	r0, [sp, #80]	@ 0x50
	strh	r0, [r1, #34]	@ 0x22
	add	r1, sp, #96	@ 0x60
	ldr	r0, [sp, #152]	@ 0x98
	bl _a04C36C
	cmp	r6, #3
	beq _a0463A8
	ldr	r2, [sp, #240]	@ 0xf0
	ldr	r1, [sp, #80]	@ 0x50
	ldr	r0, [sp, #144]	@ 0x90
	str	r2, [sp, #8]
	uxth	r2, fp
	strd	r0, [sp]
	add	r1, sp, #96	@ 0x60
	ldr	r3, [sp, #184]	@ 0xb8
	mov	r0, r9
	bl _a045930
	add	sp, sp, #188	@ 0xbc
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r9, #108]	@ 0x6c
	lsr	r1, r0, #5
	ldr	r0, [sp, #80]	@ 0x50
	add	r0, r0, r7
	sub	r0, r0, sl
	sub	r0, r0, #1
	bl _a055148
	sxth	r5, r1
	subs	r7, r0, #0
	mov	r4, #0
	ble _a045F90
	ldr	r0, [sp, #8]
	add	r0, r0, #1
	str	r0, [sp, #8]
	ldrh	r0, [r9, #4]
	cmp	r0, #1
	beq _a046014
	cmp	r0, #2
	beq _a04603C
	sub	r1, r0, #1
	ldr	r0, [sp, #84]	@ 0x54
	cmp	r1, r0
	bne _a045F60
	ldr	r1, [sp, #176]	@ 0xb0
	ldr	r2, [sp, #240]	@ 0xf0
	mov	r0, r9
	bl _a0455E8
	mov	r8, r0
	bl _a04CBA0
	cmp	r0, #0
	bne _a045DDC
	mov	r1, r8
	mov	r0, r9
	bl _a043BC4
	str	r0, [sp, #8]
	mov	r0, #0
	str	r0, [sp, #84]	@ 0x54
	add	r4, r4, #1
	ldr	r0, [sp, #16]
	cmp	r4, r7
	str	r0, [sp, #20]
	ldr	r0, [sp, #12]
	str	r0, [sp, #16]
	ldr	r0, [sp, #8]
	str	r0, [sp, #12]
	ldr	r0, [sp, #84]	@ 0x54
	add	r0, r0, #1
	str	r0, [sp, #84]	@ 0x54
	blt _a045EF8
	ldr	r1, [sp, #236]	@ 0xec
	mov	r2, #12
	ldr	r0, [sp, #8]
	str	r0, [r1]
	ldr	r0, [sp, #232]	@ 0xe8
	str	r5, [r0]
	ldr	r0, [sp, #108]	@ 0x6c
	strh	r5, [r0, #32]
	ldr	r0, [sp, #108]	@ 0x6c
	ldr	r1, [sp, #80]	@ 0x50
	strh	r1, [r0, #34]	@ 0x22
	add	r1, sp, #12
	ldr	r0, [sp, #152]	@ 0x98
	bl _a04C36C
	cmp	r6, #3
	beq _a0463A8
	ldr	r0, [sp, #112]	@ 0x70
	ldr	r1, [sp, #80]	@ 0x50
	ldr	r2, [sp, #240]	@ 0xf0
	cmp	r0, #1
	beq _a04607C
	mov	r0, #0
	str	r2, [sp, #8]
	uxth	r2, r5
	strd	r0, [sp]
	add	r1, sp, #12
	ldr	r3, [sp, #184]	@ 0xb8
	mov	r0, r9
	bl _a045930
	add	sp, sp, #188	@ 0xbc
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addseq	r9, r8, pc, ror r6
	andeq	r0, r0, r1, lsr r0
	ldr	r1, [sp, #176]	@ 0xb0
	mov	r0, r9
	ldr	r2, [sp, #240]	@ 0xf0
	bl _a0455E8
	mov	r8, r0
	str	r0, [sp, #176]	@ 0xb0
	bl _a04CBA0
	cmp	r0, #0
	bne _a045DDC
	b _a046068
	ldr	r0, [sp, #84]	@ 0x54
	cmp	r0, #1
	bne _a045F60
	ldr	r1, [sp, #176]	@ 0xb0
	ldr	r2, [sp, #240]	@ 0xf0
	mov	r0, r9
	bl _a0455E8
	mov	r8, r0
	bl _a04CBA0
	cmp	r0, #0
	bne _a045DDC
	mov	r1, r8
	mov	r0, r9
	bl _a043BC4
	str	r0, [sp, #8]
	b _a045F60
	ldr	r0, [sp, #144]	@ 0x90
	str	r2, [sp, #8]
	uxth	r2, r5
	strd	r0, [sp]
	add	r1, sp, #12
	ldr	r3, [sp, #184]	@ 0xb8
	mov	r0, r9
	bl _a045930
	add	sp, sp, #188	@ 0xbc
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r6, #1
	cmpne	r6, #3
	bne _a045E10
	ldr	r0, [sp, #80]	@ 0x50
	add	r1, sl, #1
	cmp	r0, r1
	bne _a0460F0
	cmp	fp, #0
	bge _a0460F0
	mov	r2, #12
	sxth	fp, r7
	add	r1, sp, #12
	add	r0, sp, #96	@ 0x60
	bl _a04C36C
	ldr	r1, [sp, #236]	@ 0xec
	ldr	r0, [sp, #8]
	str	r0, [r1]
	ldr	r0, [sp, #232]	@ 0xe8
	str	fp, [r0]
	add	sl, sl, #1
	b _a04622C
	mov	r1, #15
	bics	r1, r1, r0
	beq _a046124
	cmp	r5, #0
	beq _a04613C
	add	r1, r4, #1
	mov	r5, #0
	uxth	r4, r1
	tst	r0, #8
	bne _a04622C
	b _a046144
	cmp	r5, #0
	addne	r1, r4, #1
	moveq	r4, #1
	moveq	r5, r4
	uxthne	r4, r1
	b _a046118
	mov	r4, #1
	b _a046118
	cmp	r6, #3
	beq _a04622C
	cmp	r6, #1
	bne _a04619C
	ldr	r0, [sp, #112]	@ 0x70
	cmp	r0, #1
	bne _a04619C
	mov	r2, r9
	add	r1, sp, #24
	add	r0, sp, #52	@ 0x34
	bl _a0442E8
	ldrsb	r0, [sp, #52]	@ 0x34
	cmn	r0, #27
	bne _a046184
	mov	r0, #5
	strb	r0, [sp, #52]	@ 0x34
	add	r2, sp, #88	@ 0x58
	add	r1, sp, #52	@ 0x34
	mov	r0, r8
	bl _a0457F0
	cmp	r0, #0
	bne _a045DDC
	ldr	r2, [sp, #144]	@ 0x90
	mov	r3, r9
	mov	r1, r8
	add	r0, sp, #40	@ 0x28
	bl _a04584C
	cmp	r0, #0
	beq _a046300
	ldr	r0, [sp, #180]	@ 0xb4
	bl _a04C464
	cmp	r0, #12
	bhi _a04622C
	mov	r2, r9
	add	r1, sp, #24
	add	r0, sp, #52	@ 0x34
	bl _a0442E8
	ldrsb	r0, [sp, #52]	@ 0x34
	cmn	r0, #27
	bne _a0461EC
	mov	r0, #5
	strb	r0, [sp, #52]	@ 0x34
	add	r2, sp, #88	@ 0x58
	add	r1, sp, #52	@ 0x34
	mov	r0, r8
	bl _a0457F0
	cmp	r0, #0
	bne _a045DDC
	ldr	r0, [sp, #180]	@ 0xb4
	add	r2, sp, #88	@ 0x58
	add	r1, sp, #24
	bl _a044498
	mov	r2, r9
	add	r1, sp, #24
	mov	r0, r8
	bl _a045764
	cmp	r0, #0
	beq _a046300
	ldr	r0, [r9, #108]	@ 0x6c
	add	r7, r7, #1
	add	r8, r8, #32
	cmp	r7, r0, lsr #5
	bcc _a045DFC
	ldr	r0, [sp, #8]
	add	r0, r0, #1
	str	r0, [sp, #8]
	ldr	r1, [sp, #48]	@ 0x30
	ldr	r0, [sp, #40]	@ 0x28
	str	r1, [sp, #40]	@ 0x28
	ldr	r1, [sp, #44]	@ 0x2c
	strd	r0, [sp, #44]	@ 0x2c
	ldr	r0, [sp, #16]
	str	r0, [sp, #20]
	ldr	r0, [sp, #12]
	str	r0, [sp, #16]
	ldr	r0, [sp, #84]	@ 0x54
	add	r0, r0, #1
	str	r0, [sp, #84]	@ 0x54
	ldrh	r1, [r9, #4]
	cmp	r1, r0
	bgt _a045D68
	ldr	r1, [sp, #240]	@ 0xf0
	ldr	r2, [sp, #176]	@ 0xb0
	mov	r0, #114	@ 0x72
	mov	r3, #0
	strd	r0, [sp]
	add	r1, sp, #148	@ 0x94
	mov	r0, r9
	bl _a048A10
	ldr	r0, [sp, #148]	@ 0x94
	cmn	r0, #-268435447	@ 0xf0000009
	beq _a0463F8
	add	r0, r0, #-268435448	@ 0xf0000008
	cmp	r0, #7
	bhi _a0462F4
	cmp	r6, #0
	cmpne	r6, #2
	beq _a046404
	cmp	fp, #0
	bge _a045E38
	ldr	r1, [sp, #176]	@ 0xb0
	ldr	r2, [sp, #240]	@ 0xf0
	mov	r0, r9
	bl _a0455E8
	str	r0, [sp, #148]	@ 0x94
	bl _a04CBA0
	cmp	r0, #0
	bne _a045DDC
	ldr	r0, [sp, #148]	@ 0x94
	str	r0, [sp, #176]	@ 0xb0
	b _a045D44
	ldr	r0, [sp, #184]	@ 0xb8
	mov	r2, #32
	mov	r1, r8
	bl _a04C36C
	cmp	r6, #0
	beq _a0463B4
	cmp	r6, #2
	mvnne	r0, #12
	bne _a045DDC
	mov	r3, r9
	mov	r2, r4
	add	r1, sp, #40	@ 0x28
	mov	r0, r8
	bl _a0456B4
	cmp	r0, #0
	bne _a045DDC
	sub	r0, r4, r7
	sub	r0, r0, #1
	mov	r5, #1
	cmp	r0, #0
	ldrgt	r1, [r9, #108]	@ 0x6c
	ble _a046368
	add	r5, r5, #1
	sub	r0, r0, r1, lsr #5
	cmp	r0, #0
	bgt _a046358
	cmp	r5, #0
	mov	r4, #0
	ble _a0463A8
	add	r7, sp, #40	@ 0x28
	add	r6, sp, #12
	ldr	r1, [r6, r4, lsl #2]
	cmp	r1, #0
	beq _a0463A8
	ldr	r2, [r7, r4, lsl #2]
	mov	r0, r9
	bl _a043DB8
	cmp	r0, #0
	bne _a045DDC
	add	r4, r4, #1
	cmp	r4, r5
	blt _a04637C
	add	sp, sp, #188	@ 0xbc
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [sp, #236]	@ 0xec
	mov	r2, #12
	ldr	r0, [sp, #8]
	str	r0, [r1]
	ldr	r0, [sp, #232]	@ 0xe8
	str	r7, [r0]
	ldr	r0, [sp, #108]	@ 0x6c
	strh	r7, [r0, #32]
	ldr	r0, [sp, #108]	@ 0x6c
	ldr	r1, [sp, #80]	@ 0x50
	strh	r1, [r0, #34]	@ 0x22
	add	r1, sp, #12
	ldr	r0, [sp, #152]	@ 0x98
	bl _a04C36C
	add	sp, sp, #188	@ 0xbc
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	sp, sp, #188	@ 0xbc
	mvn	r0, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	sp, sp, #188	@ 0xbc
	mvn	r0, #3
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_046410 @ 0x046410 (124 B) ---- */
	.section .t046410,"ax",%progbits
	.global _f046410
_f046410:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r3
	sub	sp, sp, #20
	mov	sl, r2
	mov	fp, r1
	ldr	r0, [sp, #20]
	ldr	r4, [sp, #88]	@ 0x58
	ldr	r5, [sp, #84]	@ 0x54
	ldr	r6, [sp, #80]	@ 0x50
	ldr	r7, [sp, #76]	@ 0x4c
	ldr	r8, [sp, #72]	@ 0x48
	bl _a04CC04
	cmp	r0, #0
	mvnne	r0, #36	@ 0x24
	bne _a046484
	str	r8, [sp]
	mov	r3, r9
	ldr	r0, [sp, #20]
	mov	r2, sl
	mov	r1, fp
	str	r4, [sp, #16]
	str	r5, [sp, #12]
	str	r6, [sp, #8]
	str	r7, [sp, #4]
	bl _a045B04
	mov	r4, r0
	ldr	r0, [sp, #20]
	bl _a04CCA8
	mov	r0, r4
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_04648C @ 0x04648C (96 B) ---- */
	.section .t04648C,"ax",%progbits
	.global _f04648C
_f04648C:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	ldrb	r1, [r0]
	add	r4, r0, #1
	cmp	r1, #92	@ 0x5c
	movne	r0, #0
	bne _a0464E8
	b _a0464CC
	ldrb	r0, [r4]
	bl _a04BCD4
	cmp	r0, #0
	beq _a0464C4
	ldrb	r0, [r4], #1
	strb	r0, [r5], #1
	ldrb	r0, [r4], #1
	strb	r0, [r5], #1
	ldrsb	r0, [r4]
	cmp	r0, #0
	cmpne	r0, #92	@ 0x5c
	bne _a0464AC
	mov	r0, #0
	strb	r0, [r5]
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_0464EC @ 0x0464EC (108 B) ---- */
	.section .t0464EC,"ax",%progbits
	.global _f0464EC
_f0464EC:
	push	{r4, r5, lr}
	add	r4, r0, #2
	ldrb	r0, [r0, #2]
	sub	sp, sp, #524	@ 0x20c
	mov	r5, #0
	cmp	r0, #0
	beq _a04654C
	mov	r1, sp
	mov	r0, r4
	bl _a04648C
	mov	r4, r0
	ldrb	r0, [sp]
	cmp	r0, #0
	beq _a04654C
	ldrb	r0, [r4]
	cmp	r0, #0
	beq _a04654C
	mov	r0, sp
	bl _a04C464
	add	r0, r0, r5
	add	r5, r0, #1
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a046508
	add	sp, sp, #524	@ 0x20c
	add	r0, r5, #3
	pop	{r4, r5, pc}

/* ---- f_046558 @ 0x046558 (176 B) ---- */
	.section .t046558,"ax",%progbits
	.global _f046558
_f046558:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldrb	r0, [r0]
	mov	r5, #0
	mov	r6, #1
	cmp	r0, #0
	ldrne	r7, [pc, #1556]	@ 0x46b8c
	beq _a046600
	ldrb	r0, [r4]
	cmp	r0, #32
	movne	r6, #0
	cmp	r5, #0
	subne	r5, r5, #1
	beq _a0465A8
	ldrb	r0, [r4, #1]!
	cmp	r0, #0
	bne _a046578
	cmp	r6, #0
	bne _a046600
	b _a0465EC
	and	r0, r0, #255	@ 0xff
	bl _a04BCD4
	cmp	r0, #0
	movne	r5, #1
	bne _a046590
	ldr	r1, [r7]
	ldrb	r0, [r1]
	cmp	r0, #0
	ldrsbne	r0, [r4]
	beq _a046590
	ldrsb	r2, [r1]
	cmp	r2, r0
	beq _a046600
	ldrb	r2, [r1, #1]!
	cmp	r2, #0
	bne _a0465D0
	b _a046590
	ldrsb	r0, [r4, #-1]
	cmp	r0, #46	@ 0x2e
	cmpne	r0, #32
	movne	r0, #0
	bne _a046604
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_046608 @ 0x046608 (224 B) ---- */
	.section .t046608,"ax",%progbits
	.global _f046608
_f046608:
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldrsb	r0, [r0]
	sub	sp, sp, #520	@ 0x208
	sub	r1, r0, #65	@ 0x41
	cmp	r1, #26
	bcc _a046634
	sub	r1, r0, #97	@ 0x61
	cmp	r1, #26
	mvncs	r0, #11
	bcs _a04668C
	ldrb	r1, [r6, #1]
	cmp	r1, #58	@ 0x3a
	bne _a046688
	ldrb	r1, [r6, #2]
	cmp	r1, #92	@ 0x5c
	bne _a046688
	cmp	r0, #0
	mov	r4, r6
	mov	r5, #0
	beq _a046694
	ldrb	r0, [r4]
	bl _a04BCD4
	cmp	r0, #0
	add	r5, r5, #1
	addne	r4, r4, #1
	ldrb	r0, [r4, #1]!
	cmp	r0, #0
	bne _a04665C
	movw	r0, #258	@ 0x102
	cmp	r5, r0
	ble _a046694
	mvn	r0, #0
	add	sp, sp, #520	@ 0x208
	pop	{r4, r5, r6, pc}
	ldrb	r0, [r6, #2]
	add	r4, r6, #2
	cmp	r0, #0
	beq _a0466DC
	mov	r1, sp
	mov	r0, r4
	bl _a04648C
	mov	r4, r0
	ldrb	r0, [sp]
	cmp	r0, #0
	beq _a0466DC
	mov	r0, sp
	bl _a046558
	cmp	r0, #0
	bne _a04668C
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a0466A4
	add	sp, sp, #520	@ 0x208
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_0466E8 @ 0x0466E8 (228 B) ---- */
	.section .t0466E8,"ax",%progbits
	.global _f0466E8
_f0466E8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #40	@ 0x28
	mov	r7, r2
	mov	r8, r1
	mov	r0, sp
	bl _a04D420
	cmp	r0, #0
	beq _a046754
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	mov	r2, #32
	add	r0, r0, r0, lsr #31
	asr	r0, r0, #1
	orr	r0, r0, r1, lsl #5
	ldr	r1, [sp, #8]
	orr	r6, r0, r1, lsl #11
	ldrd	r0, [sp, #12]
	add	r1, r2, r1, lsl #5
	orr	r4, r1, r0
	ldr	r0, [sp, #20]
	cmp	r0, #80	@ 0x50
	blt _a04675C
	ldr	r1, [pc, #1092]	@ 0x46b90
	add	r0, r1, r0, lsl #9
	orr	r4, r4, r0
	b _a04675C
	mov	r4, #0
	mov	r6, r4
	tst	r7, #1
	beq _a04677C
	add	r0, r5, #14
	uxth	r1, r6
	bl _a04CB30
	uxth	r1, r4
	add	r0, r5, #16
	bl _a04CB30
	tst	r7, #2
	beq _a0467B0
	add	r0, r5, #22
	uxth	r1, r6
	bl _a04CB30
	uxth	r1, r4
	add	r0, r5, #24
	bl _a04CB30
	cmp	r8, #0
	beq _a0467B0
	add	r0, r8, #512	@ 0x200
	strh	r6, [r0, #52]	@ 0x34
	strh	r4, [r0, #54]	@ 0x36
	tst	r7, #4
	beq _a0467C4
	add	r0, r5, #18
	uxth	r1, r4
	bl _a04CB30
	add	sp, sp, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_0467CC @ 0x0467CC (72 B) ---- */
	.section .t0467CC,"ax",%progbits
	.global _f0467CC
_f0467CC:
	push	{r4, r5, r6, lr}
	cmp	r2, #12
	cmpne	r2, #16
	mov	r4, r0
	beq _a046804
	lsr	r5, r1, #16
	uxth	r0, r1
	mov	r1, r0
	add	r0, r4, #26
	bl _a04CB30
	mov	r1, r5
	add	r0, r4, #20
	pop	{r4, r5, r6, lr}
	b _a04CB30
	pop	{r4, r5, r6, lr}
	add	r0, r0, #26
	uxth	r1, r1
	b _a04CB30

/* ---- f_046814 @ 0x046814 (112 B) ---- */
	.section .t046814,"ax",%progbits
	.global _f046814
_f046814:
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	add	r0, sp, #4
	bl _a04CB44
	mov	r5, r0
	add	r0, sp, #8
	bl _a04CB44
	lsl	r1, r5, #27
	lsr	r1, r1, #26
	str	r1, [r4]
	ubfx	r1, r5, #5, #6
	str	r1, [r4, #4]
	lsr	r1, r5, #11
	str	r1, [r4, #8]
	and	r1, r0, #31
	str	r1, [r4, #12]
	ubfx	r1, r0, #5, #4
	sub	r1, r1, #1
	str	r1, [r4, #16]
	mov	r1, #80	@ 0x50
	add	r0, r1, r0, lsr #9
	str	r0, [r4, #20]
	mov	r0, #0
	str	r0, [r4, #24]
	str	r0, [r4, #28]
	str	r0, [r4, #32]
	add	sp, sp, #12
	pop	{r4, r5, pc}

/* ---- f_046884 @ 0x046884 (176 B) ---- */
	.section .t046884,"ax",%progbits
	.global _f046884
_f046884:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r7, r2
	mov	r6, r1
	mov	r4, r0
	mov	r5, #0
	ldrb	r0, [r6, r5]
	cmp	r0, #32
	beq _a0468CC
	tst	r7, #8
	beq _a0468BC
	ldrsb	r0, [r6, r5]
	bl _a04C5B8
	strb	r0, [r4], #1
	b _a0468C0
	strb	r0, [r4], #1
	add	r5, r5, #1
	cmp	r5, #8
	blt _a046898
	mov	r5, #8
	mov	r8, #0
	mov	r9, #46	@ 0x2e
	ldrb	r0, [r6, r5]
	cmp	r0, #32
	beq _a0468F0
	cmp	r5, #8
	beq _a046900
	b _a046904
	cmp	r5, #8
	bne _a046928
	strb	r8, [r4], #1
	b _a046928
	strb	r9, [r4], #1
	tst	r7, #16
	ldrbeq	r0, [r6, r5]
	beq _a046918
	ldrsb	r0, [r6, r5]
	bl _a04C5B8
	add	r5, r5, #1
	strb	r0, [r4], #1
	cmp	r5, #11
	blt _a0468D8
	mov	r0, #0
	strb	r8, [r4]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_046934 @ 0x046934 (12 B) ---- */
	.section .t046934,"ax",%progbits
	.global _f046934
_f046934:
	bics	r0, r1, r0
	mvnne	r0, #98	@ 0x62
	bx	lr

/* ---- f_046940 @ 0x046940 (120 B) ---- */
	.section .t046940,"ax",%progbits
	.global _f046940
_f046940:
	movw	r1, #33409	@ 0x8281
	sub	r1, r0, r1
	cmp	r1, #25
	subls	r0, r0, #33	@ 0x21
	bls _a046990
	movw	r1, #33727	@ 0x83bf
	sub	r1, r0, r1
	cmp	r1, #23
	subls	r0, r0, #32
	bls _a046990
	movw	r1, #33904	@ 0x8470
	sub	r1, r0, r1
	cmp	r1, #14
	subls	r0, r0, #48	@ 0x30
	bls _a046990
	movw	r1, #33920	@ 0x8480
	sub	r1, r0, r1
	cmp	r1, #17
	subls	r0, r0, #49	@ 0x31
	bhi _a046998
	uxth	r0, r0
	bx	lr
	movw	r1, #64064	@ 0xfa40
	sub	r1, r0, r1
	cmp	r1, #9
	bhi _a046994
	movw	r1, #29420	@ 0x72ec
	sub	r0, r0, r1
	uxth	r0, r0
	bx	lr

/* ---- f_0469B8 @ 0x0469B8 (220 B) ---- */
	.section .t0469B8,"ax",%progbits
	.global _f0469B8
_f0469B8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r1
	mov	r5, r0
	mov	r8, #0
	mov	r9, #65280	@ 0xff00
	ldrsb	r7, [r5]
	ldrsb	r6, [r4]
	orrs	r0, r7, r6
	beq _a046A80
	cmp	r7, #0
	beq _a046A3C
	cmp	r6, #0
	beq _a046A44
	and	r0, r6, #255	@ 0xff
	bl _a04BCD4
	cmp	r0, #0
	beq _a046A58
	ldrsb	r0, [r5]
	ldrb	r1, [r5, #1]
	ldrb	r2, [r4, #1]
	and	r0, r9, r0, lsl #8
	orr	r0, r0, r1
	ldrsb	r1, [r4]
	and	r1, r9, r1, lsl #8
	orr	r6, r1, r2
	bl _a046940
	mov	r7, r0
	mov	r0, r6
	bl _a046940
	sub	r0, r7, r0
	sxth	r0, r0
	cmp	r0, #0
	beq _a046A4C
	mvn	r8, #0
	b _a046A80
	mov	r8, #1
	b _a046A80
	add	r4, r4, #1
	add	r5, r5, #1
	b _a046A88
	mov	r0, r7
	bl _a04C5A0
	mov	r7, r0
	mov	r0, r6
	bl _a04C5A0
	sub	r0, r7, r0
	sxtb	r0, r0
	cmp	r0, #0
	beq _a046A88
	mov	r8, r0
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r4, r4, #1
	add	r5, r5, #1
	b _a0469CC

/* ---- f_046A94 @ 0x046A94 (256 B) ---- */
	.section .t046A94,"ax",%progbits
	.global _f046A94
_f046A94:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	sl, r2
	mov	r9, #0
	mov	r4, r1
	mov	r5, r0
	mov	r6, r9
	movne	fp, #65280	@ 0xff00
	beq _a046B84
	ldrsb	r8, [r5]
	ldrsb	r7, [r4]
	orrs	r0, r8, r7
	beq _a046B84
	cmp	r8, #0
	beq _a046B24
	cmp	r7, #0
	beq _a046B2C
	and	r0, r7, #255	@ 0xff
	bl _a04BCD4
	cmp	r0, #0
	beq _a046B44
	ldrsb	r0, [r5]
	ldrb	r1, [r5, #1]
	ldrb	r2, [r4, #1]
	and	r0, fp, r0, lsl #8
	orr	r0, r0, r1
	ldrsb	r1, [r4]
	and	r1, fp, r1, lsl #8
	orr	r7, r1, r2
	bl _a046940
	mov	r8, r0
	mov	r0, r7
	bl _a046940
	sub	r0, r8, r0
	sxth	r0, r0
	cmp	r0, #0
	beq _a046B34
	mvn	r9, #0
	b _a046B84
	mov	r9, #1
	b _a046B84
	add	r4, r4, #1
	add	r5, r5, #1
	add	r6, r6, #1
	b _a046B70
	mov	r0, r8
	bl _a04C5A0
	mov	r8, r0
	mov	r0, r7
	bl _a04C5A0
	sub	r0, r8, r0
	sxtb	r0, r0
	cmp	r0, #0
	beq _a046B70
	mov	r9, r0
	b _a046B84
	add	r6, r6, #1
	add	r4, r4, #1
	cmp	r6, sl
	add	r5, r5, #1
	bcc _a046AB4
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	addcs	r5, r3, r4, lsl #4
	/* 46B90: @ <UNDEFINED> instruction: 0xffff6000 */
	.word 0xFFFF6000

/* ---- f_046B94 @ 0x046B94 (452 B) ---- */
	.section .t046B94,"ax",%progbits
	.global _f046B94
_f046B94:
	push	{r4, r5, r6, lr}
	sub	r6, r2, #10
	cmp	r6, #0
	mov	r4, r1
	mov	r5, r0
	ble _a046BC4
	mov	r3, #512	@ 0x200
	mov	r1, #48	@ 0x30
	mov	r0, r4
	bl _a04C38C
	add	r4, r4, r6
	mov	r2, #10
	cmp	r2, #11
	ldrcc	pc, [pc, r2, lsl #2]
	pop	{r4, r5, r6, pc}
	andscs	r6, r4, ip, asr #23
	andscs	r6, r4, ip, asr #26
	andscs	r6, r4, ip, lsr #26
	andscs	r6, r4, ip, lsl #26
	andscs	r6, r4, ip, ror #25
	andscs	r6, r4, ip, asr #25
	/* 46BE8: mulscs	r4, r4, ip */
	.word 0x20146C94
	andscs	r6, r4, r4, ror ip
	andscs	r6, r4, r4, asr ip
	andscs	r6, r4, r4, lsr ip
	/* 46BF8: @ <UNDEFINED> instruction: 0x20146bfc */
	.word 0x20146BFC
	ldr	r1, [pc, #3892]	@ 0x47b38
	mov	r0, #0
	mov	r2, r1
	umlal	r2, r0, r5, r1
	mov	r2, r1
	lsr	r0, r0, #29
	add	r0, r0, #48	@ 0x30
	strb	r0, [r4], #1
	mov	r0, #0
	umlal	r2, r0, r5, r1
	ldr	r1, [pc, #3856]	@ 0x47b3c
	lsr	r0, r0, #29
	mul	r0, r0, r1
	add	r5, r5, r0, lsl #9
	ldr	r0, [pc, #3844]	@ 0x47b40
	umull	r1, r0, r0, r5
	lsr	r0, r0, #25
	add	r1, r0, #48	@ 0x30
	strb	r1, [r4], #1
	ldr	r1, [pc, #3828]	@ 0x47b44
	mul	r0, r0, r1
	add	r5, r5, r0, lsl #8
	ldr	r0, [pc, #3820]	@ 0x47b48
	umull	r1, r0, r0, r5
	lsr	r0, r0, #22
	add	r1, r0, #48	@ 0x30
	strb	r1, [r4], #1
	ldr	r1, [pc, #3804]	@ 0x47b4c
	mul	r0, r0, r1
	add	r5, r5, r0, lsl #7
	ldr	r0, [pc, #3796]	@ 0x47b50
	umull	r1, r0, r0, r5
	lsr	r0, r0, #18
	add	r1, r0, #48	@ 0x30
	strb	r1, [r4], #1
	movw	r1, #49911	@ 0xc2f7
	smulbb	r0, r0, r1
	add	r5, r5, r0, lsl #6
	ldr	r1, [pc, #3768]	@ 0x47b54
	mov	r0, #0
	mov	r2, r1
	umlal	r2, r0, r5, r1
	mov	r2, r1
	lsr	r0, r0, #16
	add	r0, r0, #48	@ 0x30
	strb	r0, [r4], #1
	mov	r0, #0
	umlal	r2, r0, r5, r1
	ldr	r1, [pc, #3732]	@ 0x47b58
	lsr	r0, r0, #16
	mul	r0, r0, r1
	add	r5, r5, r0, lsl #5
	ldr	r0, [pc, #3720]	@ 0x47b5c
	umull	r1, r0, r0, r5
	lsr	r0, r0, #13
	add	r1, r0, #48	@ 0x30
	strb	r1, [r4], #1
	mvn	r1, #624	@ 0x270
	mul	r0, r0, r1
	add	r5, r5, r0, lsl #4
	ldr	r0, [pc, #3692]	@ 0x47b60
	umull	r1, r0, r0, r5
	lsr	r0, r0, #6
	add	r1, r0, #48	@ 0x30
	strb	r1, [r4], #1
	mvn	r1, #124	@ 0x7c
	mul	r0, r0, r1
	add	r5, r5, r0, lsl #3
	ldr	r0, [pc, #3664]	@ 0x47b64
	umull	r1, r0, r0, r5
	lsr	r0, r0, #5
	add	r1, r0, #48	@ 0x30
	strb	r1, [r4], #1
	mvn	r1, #24
	mul	r0, r0, r1
	add	r5, r5, r0, lsl #2
	ldr	r0, [pc, #3636]	@ 0x47b68
	umull	r1, r0, r0, r5
	lsr	r0, r0, #3
	add	r1, r0, #48	@ 0x30
	rsb	r0, r0, #0
	strb	r1, [r4], #1
	add	r0, r0, r0, lsl #2
	add	r5, r5, r0, lsl #1
	add	r0, r5, #48	@ 0x30
	strb	r0, [r4]
	pop	{r4, r5, r6, pc}

/* ---- f_046D58 @ 0x046D58 (268 B) ---- */
	.section .t046D58,"ax",%progbits
	.global _f046D58
_f046D58:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, #0
	mov	r7, r1
	mov	r6, r0
	mov	r3, r5
	mov	ip, r5
	ldrsb	r4, [r7, r3]
	cmp	r4, #0
	beq _a046DB8
	cmp	r4, #32
	beq _a046DB0
	cmp	r4, #46	@ 0x2e
	beq _a046DC4
	add	r0, r3, #1
	and	r3, r0, #255	@ 0xff
	cmp	r3, #12
	bcc _a046D70
	cmp	ip, #0
	beq _a046DE4
	sub	r0, r3, ip
	cmp	r0, #4
	ble _a046DE4
	mvn	r0, #98	@ 0x62
	pop	{r4, r5, r6, r7, r8, pc}
	cmp	r3, #0
	bne _a046D9C
	b _a046DB0
	cmp	r3, #8
	bhi _a046DB0
	cmp	r3, #0
	beq _a046DB0
	cmp	ip, #0
	moveq	ip, r3
	beq _a046D8C
	b _a046DB0
	ldr	r3, [r2, #108]	@ 0x6c
	mov	r2, #11
	mov	r1, #32
	mov	r0, r6
	bl _a04C38C
	mov	r1, #0
	mov	r2, r1
	strb	r1, [r6, #11]
	mov	r3, r2
	ldrsb	r0, [r7, r2]
	cmp	r0, #0
	beq _a046E48
	cmp	r0, #46	@ 0x2e
	strbne	r0, [r6, r3]
	beq _a046E50
	cmp	r2, #8
	cmpeq	r5, #0
	beq _a046E5C
	add	r0, r2, #1
	and	r2, r0, #255	@ 0xff
	add	r0, r3, #1
	cmp	r2, #12
	and	r3, r0, #255	@ 0xff
	cmpcc	r3, #12
	bcc _a046E08
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r5, #1
	mov	r3, #7
	b _a046E20
	strb	r1, [r6]
	b _a046E48

/* ---- f_046E64 @ 0x046E64 (92 B) ---- */
	.section .t046E64,"ax",%progbits
	.global _f046E64
_f046E64:
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #12
	mov	r4, sp
	mov	r0, r4
	bl _a046D58
	cmp	r0, #0
	bne _a046EA4
	ldrb	r0, [sp]
	cmp	r0, #0
	beq _a046EA0
	ldrb	r0, [r4], #1
	ldrb	r1, [r5], #1
	cmp	r0, r1
	beq _a046EAC
	mvn	r0, #98	@ 0x62
	add	sp, sp, #12
	pop	{r4, r5, pc}
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a046E90
	add	sp, sp, #12
	pop	{r4, r5, pc}

/* ---- f_046EC0 @ 0x046EC0 (972 B) ---- */
	.section .t046EC0,"ax",%progbits
	.global _f046EC0
_f046EC0:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r3
	ldr	r0, [pc, #3228]	@ 0x47b6c
	mov	r3, r1
	sub	sp, sp, #60	@ 0x3c
	mov	r9, #0
	add	r5, sp, #8
	mvn	r8, #0
	ldr	fp, [sp, #120]	@ 0x78
	ldm	r0, {r0, r1, r2, ip}
	stm	r5, {r0, r1, r2, ip}
	movw	r0, #3596	@ 0xe0c
	add	r0, r0, fp
	mov	r5, r9
	str	r0, [sp, #44]	@ 0x2c
	movw	r0, #1036	@ 0x40c
	add	r1, fp, r0
	add	r2, sp, #52	@ 0x34
	strb	r9, [sp, #52]	@ 0x34
	mov	sl, r1
	mov	r0, r3
	str	r8, [sp, #48]	@ 0x30
	bl _a04C238
	cmn	r0, #99	@ 0x63
	mvneq	r0, #69	@ 0x45
	beq _a0470D4
	mov	r1, #1
	sub	r0, r0, #1
	str	r1, [sp, #56]	@ 0x38
	mov	r7, #0
	ldr	r1, [pc, #3120]	@ 0x47b70
	smull	r1, r0, r1, r0
	asr	r1, r0, #2
	sub	r0, r1, r0, asr #31
	add	r0, r0, #2
	uxth	r6, r0
	ldr	r0, [sp, #60]	@ 0x3c
	ldrh	r1, [r0, #10]
	add	r0, fp, #5632	@ 0x1600
	str	r0, [sp, #24]
	cmp	r1, #0
	bls _a04719C
	ldr	r0, [sp, #60]	@ 0x3c
	ldr	r0, [r0, #108]	@ 0x6c
	lsr	r1, r0, #5
	mov	r0, r7
	bl _a055148
	cmp	r1, #0
	str	r0, [sp]
	bne _a046FAC
	mov	r1, r0
	ldr	r0, [sp, #60]	@ 0x3c
	add	r2, sp, #44	@ 0x2c
	bl _a043F48
	cmp	r0, #0
	bne _a0470D4
	ldr	r0, [sp]
	ldr	r5, [sp, #44]	@ 0x2c
	str	r0, [sp, #48]	@ 0x30
	cmp	r5, #0
	beq _a0471AC
	ldrb	r0, [r5]
	cmp	r0, #229	@ 0xe5
	beq _a046FDC
	cmp	r0, #0
	beq _a047004
	mov	r9, #0
	ldrb	r0, [r5, #11]
	tst	r0, #8
	beq _a0470F4
	b _a047180
	cmp	r4, #0
	add	r5, r5, #32
	cmpne	r4, #2
	beq _a047184
	add	r0, r9, #1
	uxth	r9, r0
	cmp	r9, r6
	cmncs	r8, #1
	sxtheq	r8, r7
	b _a047184
	cmp	r4, #0
	cmpne	r4, #2
	beq _a047280
	cmp	r8, #0
	blt _a04703C
	ldr	r0, [sp, #116]	@ 0x74
	cmp	r4, #3
	str	r8, [r0]
	ldr	r0, [sp, #24]
	strh	r8, [r0, #32]
	ldr	r0, [sp, #24]
	strh	r6, [r0, #34]	@ 0x22
	bne _a047220
	b _a047268
	ldr	r0, [sp, #60]	@ 0x3c
	ldrh	r0, [r0, #10]
	sub	r0, r0, r7
	add	r0, r0, r9
	uxth	r0, r0
	cmp	r6, r0
	mvnhi	r0, #65	@ 0x41
	bhi _a0470D4
	add	r0, r7, r6
	cmp	r4, #3
	sub	r0, r0, r9
	sub	r5, r0, #1
	ldr	r0, [sp, #116]	@ 0x74
	str	r5, [r0]
	ldr	r0, [sp, #24]
	strh	r5, [r0, #32]
	ldr	r0, [sp, #24]
	strh	r6, [r0, #34]	@ 0x22
	beq _a047268
	ldr	r0, [sp, #116]	@ 0x74
	mov	r2, #8
	add	r1, sp, #8
	ldr	r0, [r0]
	bl _a046B94
	ldr	r0, [sp, #68]	@ 0x44
	mov	r2, #11
	add	r1, sp, #8
	bl _a04C36C
	uxth	r1, r5
	ldr	r0, [sp, #56]	@ 0x38
	str	r6, [sp]
	str	fp, [sp, #4]
	cmp	r0, #0
	beq _a0470DC
	ldr	r0, [sp, #60]	@ 0x3c
	ldr	r2, [sp, #68]	@ 0x44
	mov	r3, sl
	bl _a044138
	add	sp, sp, #76	@ 0x4c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #60]	@ 0x3c
	mov	r3, #0
	ldr	r2, [sp, #68]	@ 0x44
	bl _a044138
	add	sp, sp, #76	@ 0x4c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r4, #3
	beq _a047180
	ldr	r0, [sp, #48]	@ 0x30
	mov	r3, r6
	mov	r2, sl
	mov	r1, r7
	str	fp, [sp, #4]
	str	r0, [sp]
	ldr	r0, [sp, #60]	@ 0x3c
	bl _a044E28
	cmp	r0, #0
	beq _a047158
	mov	r0, sl
	bl _a04C48C
	cmp	r0, #24
	bhi _a047180
	mov	r1, sl
	add	r0, sp, #28
	bl _a04C294
	ldr	r2, [sp, #60]	@ 0x3c
	add	r1, sp, #28
	mov	r0, r5
	bl _a046E64
	cmp	r0, #0
	bne _a047180
	cmp	r4, #1
	beq _a0471AC
	ldr	r0, [sp, #68]	@ 0x44
	mov	r2, #32
	mov	r1, r5
	bl _a04C36C
	cmp	r4, #2
	beq _a0471B8
	cmp	r4, #0
	beq _a0471D4
	add	r5, r5, #32
	add	r0, r7, #1
	uxth	r7, r0
	ldr	r0, [sp, #60]	@ 0x3c
	ldrh	r0, [r0, #10]
	cmp	r0, r7
	bhi _a046F68
	cmp	r4, #1
	cmpne	r4, #3
	beq _a0471F8
	b _a047280
	add	sp, sp, #76	@ 0x4c
	mvn	r0, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #60]	@ 0x3c
	mov	r3, fp
	mov	r2, r6
	mov	r1, r7
	bl _a04483C
	add	sp, sp, #76	@ 0x4c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #116]	@ 0x74
	str	r7, [r0]
	ldr	r0, [sp, #24]
	strh	r7, [r0, #32]
	ldr	r0, [sp, #24]
	strh	r6, [r0, #34]	@ 0x22
	add	sp, sp, #76	@ 0x4c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r8, #0
	blt _a047274
	ldr	r0, [sp, #116]	@ 0x74
	cmp	r4, #3
	str	r8, [r0]
	ldr	r0, [sp, #24]
	strh	r8, [r0, #32]
	ldr	r0, [sp, #24]
	strh	r6, [r0, #34]	@ 0x22
	beq _a047268
	ldr	r0, [sp, #116]	@ 0x74
	mov	r2, #8
	add	r1, sp, #8
	ldr	r0, [r0]
	bl _a046B94
	ldr	r0, [sp, #68]	@ 0x44
	mov	r2, #11
	add	r1, sp, #8
	bl _a04C36C
	uxth	r1, r8
	str	r6, [sp]
	mov	r3, sl
	ldr	r0, [sp, #60]	@ 0x3c
	ldr	r2, [sp, #68]	@ 0x44
	str	fp, [sp, #4]
	bl _a044138
	add	sp, sp, #76	@ 0x4c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	sp, sp, #76	@ 0x4c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r4, #3
	mvneq	r0, #10
	beq _a0470D4
	add	sp, sp, #76	@ 0x4c
	mvn	r0, #70	@ 0x46
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_04728C @ 0x04728C (108 B) ---- */
	.section .t04728C,"ax",%progbits
	.global _f04728C
_f04728C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r7, r3
	sub	sp, sp, #16
	mov	r8, r2
	mov	r9, r1
	mov	sl, r0
	ldr	r4, [sp, #56]	@ 0x38
	ldr	r5, [sp, #52]	@ 0x34
	ldr	r6, [sp, #48]	@ 0x30
	bl _a04CC04
	cmp	r0, #0
	mvnne	r0, #36	@ 0x24
	bne _a0472F0
	mov	r3, r7
	mov	r2, r8
	mov	r1, r9
	mov	r0, sl
	str	r4, [sp, #8]
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a046EC0
	mov	r4, r0
	mov	r0, sl
	bl _a04CCA8
	mov	r0, r4
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_0472F8 @ 0x0472F8 (156 B) ---- */
	.section .t0472F8,"ax",%progbits
	.global _f0472F8
_f0472F8:
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #12
	mov	r4, sp
	mov	r0, r4
	bl _a046D58
	cmp	r0, #0
	bne _a047368
	ldrb	r0, [sp]
	cmp	r0, #0
	beq _a047364
	cmp	r0, #229	@ 0xe5
	beq _a047370
	cmp	r0, #0
	beq _a047388
	ldrb	r0, [r4]
	bl _a04BCD4
	cmp	r0, #0
	beq _a047354
	ldrb	r0, [r4], #1
	ldrb	r1, [r5], #1
	cmp	r0, r1
	bne _a047364
	ldrb	r0, [r4], #1
	ldrb	r1, [r5], #1
	cmp	r0, r1
	beq _a04737C
	mvn	r0, #98	@ 0x62
	add	sp, sp, #12
	pop	{r4, r5, pc}
	mov	r0, #5
	strb	r0, [sp]
	b _a047334
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a047334
	add	sp, sp, #12
	mov	r0, #0
	pop	{r4, r5, pc}

/* ---- f_047394 @ 0x047394 (2112 B) ---- */
	.section .t047394,"ax",%progbits
	.global _f047394
_f047394:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	ldr	r0, [pc, #2000]	@ 0x47b74
	mov	r6, r2
	sub	sp, sp, #140	@ 0x8c
	add	r4, sp, #44	@ 0x2c
	ldr	r9, [sp, #192]	@ 0xc0
	ldm	r0, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	mov	r0, #1
	str	r0, [sp, #28]
	mov	r2, #11
	ldr	r3, [r7, #108]	@ 0x6c
	mov	r1, #32
	add	r0, sp, #84	@ 0x54
	bl _a04C38C
	mov	r0, #46	@ 0x2e
	movw	r1, #1548	@ 0x60c
	strb	r0, [sp, #84]	@ 0x54
	movw	r2, #2572	@ 0xa0c
	ldr	r0, [sp, #208]	@ 0xd0
	add	r0, r0, r1
	movw	r1, #2060	@ 0x80c
	str	r0, [sp, #32]
	ldr	r0, [sp, #208]	@ 0xd0
	add	r0, r0, r1
	ldr	r1, [sp, #208]	@ 0xd0
	str	r0, [sp, #36]	@ 0x24
	add	r4, r1, r2
	mov	r2, #512	@ 0x200
	str	r4, [sp, #40]	@ 0x28
	mov	r1, #0
	ldr	r3, [r7, #108]	@ 0x6c
	bl _a04C38C
	ldr	r3, [r7, #108]	@ 0x6c
	mov	r2, #512	@ 0x200
	mov	r1, #0
	mov	r0, r4
	bl _a04C38C
	ldr	r3, [r7, #108]	@ 0x6c
	mov	r2, #12
	mov	r1, #0
	add	r0, sp, #12
	bl _a04C38C
	ldr	r3, [r7, #108]	@ 0x6c
	mov	r2, #12
	mov	r1, #0
	add	r0, sp, #64	@ 0x40
	bl _a04C38C
	mov	sl, #0
	ldr	r8, [sp, #208]	@ 0xd0
	str	sl, [sp, #124]	@ 0x7c
	mov	r0, #114	@ 0x72
	strb	sl, [sp, #132]	@ 0x84
	mvn	fp, #0
	str	r8, [sp, #4]
	mov	r4, sl
	ldr	r2, [sp, #144]	@ 0x90
	mov	r5, sl
	str	r0, [sp]
	mov	r3, sl
	add	r1, sp, #128	@ 0x80
	mov	r0, r7
	str	sl, [sp, #112]	@ 0x70
	bl _a048A10
	cmp	r0, #0
	bne _a0475B4
	ldr	r0, [sp, #128]	@ 0x80
	cmp	r0, #0
	beq _a0475B0
	ldr	r0, [sp, #208]	@ 0xd0
	movw	r1, #1036	@ 0x40c
	add	r2, sp, #132	@ 0x84
	add	r1, r1, r0
	mov	r0, r6
	str	r1, [sp, #80]	@ 0x50
	bl _a04C238
	cmn	r0, #99	@ 0x63
	mvneq	r0, #69	@ 0x45
	beq _a0475B4
	mov	r1, #1
	sub	r0, r0, #1
	str	r1, [sp, #136]	@ 0x88
	mov	r6, #0
	ldr	r1, [pc, #1668]	@ 0x47b70
	smull	r1, r0, r1, r0
	asr	r1, r0, #2
	sub	r0, r1, r0, asr #31
	movw	r1, #5668	@ 0x1624
	add	r0, r0, #2
	uxth	r0, r0
	str	r0, [sp, #24]
	ldr	r0, [sp, #208]	@ 0xd0
	add	r0, r0, r1
	str	r0, [sp, #120]	@ 0x78
	ldr	r0, [sp, #208]	@ 0xd0
	add	r0, r0, #5632	@ 0x1600
	str	r0, [sp, #76]	@ 0x4c
	mov	r0, r7
	ldr	r1, [sp, #144]	@ 0x90
	bl _a043BC4
	str	r0, [sp, #8]
	mov	r0, #0
	str	r0, [sp, #60]	@ 0x3c
	ldrh	r0, [r7, #4]
	cmp	r0, #0
	ble _a047A0C
	ldr	r1, [sp, #8]
	add	r2, sp, #32
	mov	r0, r7
	bl _a043EA0
	cmp	r0, #0
	bne _a0475B4
	ldr	r0, [sp, #8]
	str	r0, [sp, #12]
	ldr	r0, [sp, #28]
	ldr	r8, [sp, #32]
	cmp	r0, #1
	bne _a0475C4
	ldr	r1, [r7, #52]	@ 0x34
	ldr	r0, [sp, #144]	@ 0x90
	cmp	r1, r0
	beq _a0475BC
	mov	r2, #11
	add	r1, sp, #84	@ 0x54
	mov	r0, r8
	bl _a04C6D0
	cmp	r0, #0
	bne _a0475B0
	mov	r0, r8
	ldrsb	r1, [r7, #16]
	bl _a045AC8
	ldr	r1, [sp, #144]	@ 0x90
	cmp	r0, r1
	beq _a0475BC
	mvn	r0, #70	@ 0x46
	add	sp, sp, #156	@ 0x9c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #0
	str	r0, [sp, #28]
	mov	r6, #0
	ldr	r0, [r7, #108]	@ 0x6c
	cmp	r6, r0, lsr #5
	bcs _a0479B4
	ldrb	r0, [r8]
	cmp	r0, #0
	beq _a047604
	cmp	r0, #229	@ 0xe5
	beq _a0478A0
	mov	sl, #0
	ldrsb	r0, [r8, #11]
	tst	r0, #48	@ 0x30
	beq _a0478FC
	cmp	r5, #0
	beq _a047940
	b _a047910
	cmp	r9, #0
	cmpne	r9, #2
	beq _a047BC8
	cmp	fp, #0
	blt _a0476A0
	ldr	r0, [sp, #76]	@ 0x4c
	mov	r2, #12
	strh	fp, [r0, #32]
	ldr	r1, [sp, #76]	@ 0x4c
	ldr	r0, [sp, #24]
	strh	r0, [r1, #34]	@ 0x22
	add	r1, sp, #64	@ 0x40
	ldr	r0, [sp, #120]	@ 0x78
	bl _a04C36C
	cmp	r9, #3
	beq _a047B2C
	ldr	r0, [r7, #108]	@ 0x6c
	mov	r2, #8
	lsr	r1, r0, #5
	ldr	r0, [sp, #124]	@ 0x7c
	mla	r0, r0, r1, fp
	add	r1, sp, #44	@ 0x2c
	bl _a046B94
	ldr	r0, [sp, #152]	@ 0x98
	mov	r2, #11
	add	r1, sp, #44	@ 0x2c
	bl _a04C36C
	ldr	r2, [sp, #208]	@ 0xd0
	ldr	r1, [sp, #24]
	ldr	r0, [sp, #80]	@ 0x50
	str	r2, [sp, #8]
	uxth	r2, fp
	ldr	r3, [sp, #152]	@ 0x98
	strd	r0, [sp]
	add	r1, sp, #64	@ 0x40
	mov	r0, r7
	bl _a045930
	add	sp, sp, #156	@ 0x9c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r7, #108]	@ 0x6c
	lsr	r1, r0, #5
	ldr	r0, [sp, #24]
	add	r0, r0, r6
	sub	r8, r0, sl
	sub	r0, r8, #1
	bl _a055148
	sxth	r5, r1
	subs	r6, r0, #0
	mov	r4, #0
	ble _a047764
	ldr	r0, [sp, #8]
	add	r0, r0, #1
	str	r0, [sp, #8]
	ldrh	r0, [r7, #4]
	cmp	r0, #1
	beq _a047810
	cmp	r0, #2
	beq _a047838
	sub	r1, r0, #1
	ldr	r0, [sp, #60]	@ 0x3c
	cmp	r1, r0
	bne _a047734
	ldr	r1, [sp, #144]	@ 0x90
	ldr	r2, [sp, #208]	@ 0xd0
	mov	r0, r7
	bl _a0455E8
	mov	sl, r0
	bl _a04CBA0
	cmp	r0, #0
	bne _a0475B4
	mov	r1, sl
	mov	r0, r7
	bl _a043BC4
	str	r0, [sp, #8]
	mov	r0, #0
	str	r0, [sp, #60]	@ 0x3c
	add	r4, r4, #1
	ldr	r0, [sp, #16]
	cmp	r4, r6
	str	r0, [sp, #20]
	ldr	r0, [sp, #12]
	str	r0, [sp, #16]
	ldr	r0, [sp, #8]
	str	r0, [sp, #12]
	ldr	r0, [sp, #60]	@ 0x3c
	add	r0, r0, #1
	str	r0, [sp, #60]	@ 0x3c
	blt _a0476CC
	ldr	r1, [sp, #204]	@ 0xcc
	mov	r2, #12
	ldr	r0, [sp, #8]
	str	r0, [r1]
	ldr	r0, [sp, #200]	@ 0xc8
	str	r5, [r0]
	ldr	r0, [sp, #76]	@ 0x4c
	strh	r5, [r0, #32]
	ldr	r1, [sp, #76]	@ 0x4c
	ldr	r0, [sp, #24]
	strh	r0, [r1, #34]	@ 0x22
	add	r1, sp, #12
	ldr	r0, [sp, #120]	@ 0x78
	bl _a04C36C
	cmp	r9, #3
	beq _a047B2C
	ldr	r0, [r7, #108]	@ 0x6c
	mov	r2, #8
	lsr	r1, r0, #5
	ldr	r0, [sp, #112]	@ 0x70
	mla	r0, r0, r1, r8
	add	r1, sp, #44	@ 0x2c
	sub	r0, r0, #1
	bl _a046B94
	ldr	r0, [sp, #152]	@ 0x98
	mov	r2, #11
	add	r1, sp, #44	@ 0x2c
	bl _a04C36C
	ldr	r0, [sp, #136]	@ 0x88
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #208]	@ 0xd0
	cmp	r0, #0
	beq _a047878
	ldr	r0, [sp, #80]	@ 0x50
	str	r2, [sp, #8]
	uxth	r2, r5
	ldr	r3, [sp, #152]	@ 0x98
	strd	r0, [sp]
	add	r1, sp, #12
	mov	r0, r7
	bl _a045930
	add	sp, sp, #156	@ 0x9c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [sp, #144]	@ 0x90
	mov	r0, r7
	ldr	r2, [sp, #208]	@ 0xd0
	bl _a0455E8
	mov	sl, r0
	str	r0, [sp, #144]	@ 0x90
	bl _a04CBA0
	cmp	r0, #0
	bne _a0475B4
	b _a047864
	ldr	r0, [sp, #60]	@ 0x3c
	cmp	r0, #1
	bne _a047734
	ldr	r1, [sp, #144]	@ 0x90
	ldr	r2, [sp, #208]	@ 0xd0
	mov	r0, r7
	bl _a0455E8
	mov	sl, r0
	bl _a04CBA0
	cmp	r0, #0
	bne _a0475B4
	mov	r1, sl
	mov	r0, r7
	bl _a043BC4
	str	r0, [sp, #8]
	b _a047734
	str	r2, [sp, #8]
	mov	r0, #0
	uxth	r2, r5
	ldr	r3, [sp, #152]	@ 0x98
	strd	r0, [sp]
	add	r1, sp, #12
	mov	r0, r7
	bl _a045930
	add	sp, sp, #156	@ 0x9c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r9, #1
	cmpne	r9, #3
	bne _a0475E8
	ldr	r0, [sp, #24]
	add	r1, sl, #1
	cmp	r0, r1
	bne _a0478F4
	cmp	fp, #0
	bge _a0478F4
	mov	r2, #12
	sxth	fp, r6
	add	r1, sp, #12
	add	r0, sp, #64	@ 0x40
	bl _a04C36C
	ldr	r1, [sp, #204]	@ 0xcc
	ldr	r0, [sp, #8]
	str	r0, [r1]
	ldr	r0, [sp, #200]	@ 0xc8
	str	fp, [r0]
	ldr	r0, [sp, #112]	@ 0x70
	str	r0, [sp, #124]	@ 0x7c
	add	sl, sl, #1
	b _a0479A0
	mov	r1, #15
	bics	r1, r1, r0
	beq _a047928
	cmp	r5, #0
	beq _a047940
	add	r1, r4, #1
	mov	r5, #0
	uxth	r4, r1
	tst	r0, #8
	bne _a0479A0
	b _a047948
	cmp	r5, #0
	addne	r1, r4, #1
	moveq	r4, #1
	moveq	r5, r4
	uxthne	r4, r1
	b _a04791C
	mov	r4, #1
	b _a04791C
	cmp	r9, #3
	beq _a0479A0
	ldr	r2, [sp, #80]	@ 0x50
	mov	r3, r7
	mov	r1, r8
	add	r0, sp, #32
	bl _a04584C
	cmp	r0, #0
	beq _a047A84
	ldr	r0, [sp, #80]	@ 0x50
	bl _a04C48C
	cmp	r0, #24
	bhi _a0479A0
	ldr	r1, [sp, #80]	@ 0x50
	add	r0, sp, #96	@ 0x60
	bl _a04C294
	mov	r2, r7
	add	r1, sp, #96	@ 0x60
	mov	r0, r8
	bl _a0472F8
	cmp	r0, #0
	beq _a047A84
	ldr	r0, [r7, #108]	@ 0x6c
	add	r6, r6, #1
	add	r8, r8, #32
	cmp	r6, r0, lsr #5
	bcc _a0475D4
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #40]	@ 0x28
	add	r0, r0, #1
	str	r0, [sp, #8]
	ldr	r0, [sp, #32]
	str	r1, [sp, #32]
	ldr	r1, [sp, #36]	@ 0x24
	strd	r0, [sp, #36]	@ 0x24
	ldr	r0, [sp, #16]
	str	r0, [sp, #20]
	ldr	r0, [sp, #12]
	str	r0, [sp, #16]
	ldr	r0, [sp, #60]	@ 0x3c
	add	r0, r0, #1
	str	r0, [sp, #60]	@ 0x3c
	ldr	r0, [sp, #112]	@ 0x70
	add	r0, r0, #1
	str	r0, [sp, #112]	@ 0x70
	ldrh	r1, [r7, #4]
	ldr	r0, [sp, #60]	@ 0x3c
	cmp	r1, r0
	bgt _a047540
	ldr	r1, [sp, #208]	@ 0xd0
	mov	r0, #114	@ 0x72
	mov	r3, #0
	strd	r0, [sp]
	add	r1, sp, #116	@ 0x74
	ldr	r2, [sp, #144]	@ 0x90
	mov	r0, r7
	bl _a048A10
	ldr	r0, [sp, #116]	@ 0x74
	cmn	r0, #-268435447	@ 0xf0000009
	beq _a047BBC
	add	r0, r0, #-268435448	@ 0xf0000008
	cmp	r0, #7
	bhi _a047A78
	cmp	r9, #0
	cmpne	r9, #2
	beq _a047BC8
	cmp	fp, #0
	bge _a047610
	ldr	r1, [sp, #144]	@ 0x90
	ldr	r2, [sp, #208]	@ 0xd0
	mov	r0, r7
	bl _a0455E8
	str	r0, [sp, #116]	@ 0x74
	bl _a04CBA0
	cmp	r0, #0
	bne _a0475B4
	ldr	r0, [sp, #116]	@ 0x74
	str	r0, [sp, #144]	@ 0x90
	b _a04751C
	ldr	r0, [sp, #152]	@ 0x98
	mov	r2, #32
	mov	r1, r8
	bl _a04C36C
	cmp	r9, #0
	beq _a047B78
	cmp	r9, #2
	mvnne	r0, #12
	bne _a0475B4
	mov	r3, r7
	mov	r2, r4
	add	r1, sp, #32
	mov	r0, r8
	bl _a0456B4
	cmp	r0, #0
	bne _a0475B4
	sub	r0, r4, r6
	sub	r0, r0, #1
	mov	r5, #1
	cmp	r0, #0
	ldrgt	r1, [r7, #108]	@ 0x6c
	ble _a047AEC
	add	r5, r5, #1
	sub	r0, r0, r1, lsr #5
	cmp	r0, #0
	bgt _a047ADC
	cmp	r5, #0
	mov	r4, #0
	ble _a047B2C
	add	r8, sp, #32
	add	r6, sp, #12
	ldr	r1, [r6, r4, lsl #2]
	cmp	r1, #0
	beq _a047B2C
	ldr	r2, [r8, r4, lsl #2]
	mov	r0, r7
	bl _a043DB8
	cmp	r0, #0
	bne _a0475B4
	add	r4, r4, #1
	cmp	r4, r5
	blt _a047B00
	add	sp, sp, #156	@ 0x9c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldmdbhi	r0!, {r0, r6, r8, r9, sl, fp, ip, lr}^
	/* 47B3C: @ <UNDEFINED> instruction: 0xffe2329b */
	.word 0xFFE2329B
	strbpl	r3, [r6, #2953]!	@ 0xb89
	/* 47B44: @ <UNDEFINED> instruction: 0xfffa0a1f */
	.word 0xFFFA0A1F
	/* 47B48: blvs	0x183a4fc */
	.word 0x6B5FCA6B
	/* 47B4C: @ <UNDEFINED> instruction: 0xfffeced3 */
	.word 0xFFFECED3
	/* 47B50: tstmi	fp, #2096	@ 0x830 */
	.word 0x431BDE83
	strbge	sl, [r5, r7, asr #24]
	/* 47B58: @ <UNDEFINED> instruction: 0xfffff3cb */
	.word 0xFFFFF3CB
	/* 47B5C: @ <UNDEFINED> instruction: 0xd1b71759 */
	.word 0xD1B71759
	/* 47B60: ldrdne	r4, [r2], #-211	@ 0xffffff2d	@ <UNPREDICTABLE> */
	.word 0x10624DD3
	/* 47B64: mvnpl	r8, pc, lsl r5 */
	.word 0x51EB851F
	stclgt	12, cr12, [ip], {205}	@ 0xcd
	/* 47B6C: strdcs	r5, [r2], #-28	@ 0xffffffe4 */
	.word 0x204251FC
	/* 47B70: cdpmi	12, 12, cr14, cr4, cr15, {2} */
	.word 0x4EC4EC4F
	subcs	r5, r2, ip, lsl #4
	ldr	r1, [sp, #204]	@ 0xcc
	mov	r2, #12
	ldr	r0, [sp, #8]
	str	r0, [r1]
	ldr	r0, [sp, #200]	@ 0xc8
	str	r6, [r0]
	ldr	r0, [sp, #76]	@ 0x4c
	strh	r6, [r0, #32]
	ldr	r1, [sp, #76]	@ 0x4c
	ldr	r0, [sp, #24]
	strh	r0, [r1, #34]	@ 0x22
	add	r1, sp, #12
	ldr	r0, [sp, #120]	@ 0x78
	bl _a04C36C
	add	sp, sp, #156	@ 0x9c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	sp, sp, #156	@ 0x9c
	mvn	r0, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	sp, sp, #156	@ 0x9c
	mvn	r0, #3
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_047BD4 @ 0x047BD4 (124 B) ---- */
	.section .t047BD4,"ax",%progbits
	.global _f047BD4
_f047BD4:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r3
	sub	sp, sp, #20
	mov	sl, r2
	mov	fp, r1
	ldr	r0, [sp, #20]
	ldr	r4, [sp, #88]	@ 0x58
	ldr	r5, [sp, #84]	@ 0x54
	ldr	r6, [sp, #80]	@ 0x50
	ldr	r7, [sp, #76]	@ 0x4c
	ldr	r8, [sp, #72]	@ 0x48
	bl _a04CC04
	cmp	r0, #0
	mvnne	r0, #36	@ 0x24
	bne _a047C48
	str	r8, [sp]
	mov	r3, r9
	ldr	r0, [sp, #20]
	mov	r2, sl
	mov	r1, fp
	str	r4, [sp, #16]
	str	r5, [sp, #12]
	str	r6, [sp, #8]
	str	r7, [sp, #4]
	bl _a047394
	mov	r4, r0
	ldr	r0, [sp, #20]
	bl _a04CCA8
	mov	r0, r4
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_047C50 @ 0x047C50 (124 B) ---- */
	.section .t047C50,"ax",%progbits
	.global _f047C50
_f047C50:
	ldrb	r2, [r0]
	cmp	r2, #92	@ 0x5c
	beq _a047C6C
	ldrb	r2, [r0, #1]
	cmp	r2, #0
	movne	r0, #0
	bne _a047CC8
	add	r0, r0, #2
	ldrsb	r2, [r0]
	cmp	r2, #0
	beq _a047C88
	cmp	r2, #92	@ 0x5c
	beq _a047C98
	b _a047CA4
	ldrb	r3, [r0, #1]
	cmp	r3, #0
	bne _a047CA4
	b _a047CBC
	ldrb	r3, [r0, #1]
	cmp	r3, #0
	beq _a047CBC
	strb	r2, [r1]
	ldrb	r2, [r0, #1]
	add	r0, r0, #2
	strb	r2, [r1, #1]
	add	r1, r1, #2
	b _a047C70
	mov	r2, #0
	strb	r2, [r1]
	strb	r2, [r1, #1]
	bx	lr

/* ---- f_047CCC @ 0x047CCC (136 B) ---- */
	.section .t047CCC,"ax",%progbits
	.global _f047CCC
_f047CCC:
	push	{r4, r5, lr}
	mov	r5, #0
	sub	sp, sp, #524	@ 0x20c
	add	r4, r0, #4
	b _a047D30
	mov	r1, sp
	mov	r0, r4
	bl _a047C50
	mov	r4, r0
	ldrb	r0, [sp]
	cmp	r0, #0
	bne _a047D08
	ldrb	r0, [sp, #1]
	cmp	r0, #0
	beq _a047D48
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a047D20
	ldrb	r0, [r4, #1]
	cmp	r0, #0
	beq _a047D48
	mov	r0, sp
	bl _a04C48C
	add	r0, r0, r5
	add	r5, r0, #2
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a047CE0
	ldrb	r0, [r4, #1]
	cmp	r0, #0
	bne _a047CE0
	add	sp, sp, #524	@ 0x20c
	add	r0, r5, #6
	pop	{r4, r5, pc}

/* ---- f_047D54 @ 0x047D54 (224 B) ---- */
	.section .t047D54,"ax",%progbits
	.global _f047D54
_f047D54:
	ldr	r1, [pc, #868]	@ 0x480c0
	ldr	ip, [r1]
	b _a047D98
	ldrb	r3, [ip]
	mov	r1, ip
	cmp	r3, #0
	beq _a047D94
	ldrsb	r3, [r1]
	cmp	r3, r2
	bne _a047D88
	ldrb	r3, [r0, #1]
	cmp	r3, #0
	beq _a047DEC
	ldrb	r3, [r1, #1]!
	cmp	r3, #0
	bne _a047D70
	add	r0, r0, #2
	ldrsb	r2, [r0]
	cmp	r2, #0
	bne _a047D60
	ldrb	r1, [r0, #1]
	cmp	r1, #0
	bne _a047D60
	ldrsb	r1, [r0, #-2]!
	cmp	r1, #46	@ 0x2e
	beq _a047DC8
	cmp	r1, #32
	beq _a047DD8
	b _a047DE4
	ldrb	r0, [r0, #1]
	cmp	r0, #0
	bne _a047DE4
	b _a047DEC
	ldrb	r0, [r0, #1]
	cmp	r0, #0
	beq _a047DEC
	mov	r0, #0
	bx	lr
	mvn	r0, #0
	bx	lr
	ldrsb	r1, [r0]
	sub	r2, r1, #65	@ 0x41
	cmp	r2, #26
	bcc _a047E14
	sub	r1, r1, #97	@ 0x61
	cmp	r1, #26
	mvncs	r0, #11
	bxcs	lr
	ldrb	r1, [r0, #2]
	cmp	r1, #58	@ 0x3a
	bne _a047E2C
	ldrb	r1, [r0, #4]
	cmp	r1, #92	@ 0x5c
	beq _a047E34
	mvn	r0, #0
	bx	lr

/* ---- f_047E34 @ 0x047E34 (164 B) ---- */
	.section .t047E34,"ax",%progbits
	.global _f047E34
_f047E34:
	push	{r4, lr}
	add	r4, r0, #4
	sub	sp, sp, #520	@ 0x208
	b _a047E7C
	mov	r1, sp
	mov	r0, r4
	bl _a047C50
	mov	r4, r0
	ldrb	r0, [sp]
	cmp	r0, #0
	bne _a047E6C
	ldrb	r0, [sp, #1]
	cmp	r0, #0
	beq _a047E94
	mov	r0, sp
	bl _a047D54
	cmp	r0, #0
	bne _a047E98
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a047E44
	ldrb	r0, [r4, #1]
	cmp	r0, #0
	bne _a047E44
	mov	r0, #0
	add	sp, sp, #520	@ 0x208
	pop	{r4, pc}
	ldrh	r2, [r0]
	mov	r1, #0
	cmp	r2, #0
	beq _a047ED0
	add	r1, r1, #2
	cmp	r1, #516	@ 0x204
	ble _a047EC4
	mvn	r0, #0
	bx	lr
	ldrh	r2, [r0, #2]!
	cmp	r2, #0
	bne _a047EB0
	mov	r0, #0
	bx	lr

/* ---- f_047ED8 @ 0x047ED8 (224 B) ---- */
	.section .t047ED8,"ax",%progbits
	.global _f047ED8
_f047ED8:
	tst	r0, #255	@ 0xff
	sub	r1, r0, #8192	@ 0x2000
	beq _a047F28
	mvn	r2, r0
	tst	r2, #255	@ 0xff
	beq _a047F3C
	and	r2, r0, #255	@ 0xff
	cmp	r2, #3
	beq _a047F50
	cmp	r2, #4
	beq _a047F74
	cmp	r2, #33	@ 0x21
	bne _a047F24
	movw	r1, #28705	@ 0x7021
	sub	r1, r0, r1
	cmp	r1, #2304	@ 0x900
	subls	r0, r0, #4096	@ 0x1000
	bhi _a047F24
	uxth	r0, r0
	bx	lr
	sub	r2, r0, #24832	@ 0x6100
	cmp	r2, #6400	@ 0x1900
	bhi _a047F24
	uxth	r0, r1
	bx	lr
	movw	r2, #16895	@ 0x41ff
	sub	r2, r0, r2
	cmp	r2, #6400	@ 0x1900
	bhi _a047F24
	b _a047F34
	movw	r2, #45315	@ 0xb103
	sub	r2, r0, r2
	cmp	r2, #4096	@ 0x1000
	bls _a047F34
	movw	r2, #49923	@ 0xc303
	sub	r2, r0, r2
	cmp	r2, #1536	@ 0x600
	bls _a047F34
	bx	lr
	movw	r2, #12292	@ 0x3004
	sub	r2, r0, r2
	cmp	r2, #1280	@ 0x500
	bls _a047F34
	movw	r2, #20740	@ 0x5104
	cmp	r0, r2
	subeq	r0, r0, #20480	@ 0x5000
	beq _a047F20
	movw	r2, #13828	@ 0x3604
	sub	r2, r0, r2
	cmp	r2, #1792	@ 0x700
	bls _a047F34
	movw	r2, #15876	@ 0x3e04
	sub	r2, r0, r2
	cmp	r2, #4352	@ 0x1100
	bls _a047F34
	bx	lr

/* ---- f_047FB8 @ 0x047FB8 (120 B) ---- */
	.section .t047FB8,"ax",%progbits
	.global _f047FB8
_f047FB8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r5, r0
	mov	r8, #0
	ldrh	r6, [r4]
	ldrh	r0, [r5]
	orrs	r1, r0, r6
	beq _a04801C
	cmp	r0, #0
	beq _a048010
	cmp	r6, #0
	beq _a048018
	bl _a047ED8
	mov	r7, r0
	mov	r0, r6
	bl _a047ED8
	sub	r0, r7, r0
	lsl	r7, r0, #16
	lsrs	r7, r7, #16
	beq _a048024
	mov	r8, r7
	b _a04801C
	mvn	r8, #0
	b _a04801C
	mov	r8, #1
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, pc}
	add	r4, r4, #2
	add	r5, r5, #2
	b _a047FC8

/* ---- f_048030 @ 0x048030 (148 B) ---- */
	.section .t048030,"ax",%progbits
	.global _f048030
_f048030:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r9, #0
	movs	sl, r2
	mov	r5, r1
	mov	r6, r0
	mov	r4, r9
	beq _a0480B8
	ldrh	r0, [r6]
	ldrh	r7, [r5]
	orrs	r1, r0, r7
	beq _a0480B8
	cmp	r0, #0
	beq _a048094
	cmp	r7, #0
	beq _a04809C
	bl _a047ED8
	mov	r8, r0
	mov	r0, r7
	bl _a047ED8
	sub	r0, r8, r0
	lsl	r8, r0, #16
	lsrs	r8, r8, #16
	beq _a0480A4
	mov	r9, r8
	b _a0480B8
	mvn	r9, #0
	b _a0480B8
	mov	r9, #1
	b _a0480B8
	add	r4, r4, #1
	add	r5, r5, #2
	cmp	r4, sl
	add	r6, r6, #2
	bcc _a04804C
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	addcs	r5, r3, r4, lsl #4

/* ---- f_0480C4 @ 0x0480C4 (192 B) ---- */
	.section .t0480C4,"ax",%progbits
	.global _f0480C4
_f0480C4:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, #0
	mov	r5, r1
	str	r0, [r4, #48]	@ 0x30
	mov	r2, #5
	add	r1, pc, #128	@ 0x80
	add	r0, r5, #3
	/* 480E4: blx	0x53f58 */
	.word 0xFA002F9B
	cmp	r0, #0
	moveq	r0, #64	@ 0x40
	beq _a048148
	mov	r2, #5
	add	r1, pc, #108	@ 0x6c
	add	r0, r5, #82	@ 0x52
	/* 48100: blx	0x53f58 */
	.word 0xFA002F94
	cmp	r0, #0
	moveq	r0, #32
	beq _a048148
	mov	r2, #5
	add	r1, pc, #88	@ 0x58
	add	r0, r5, #54	@ 0x36
	/* 4811C: blx	0x53f58 */
	.word 0xFA002F8D
	cmp	r0, #0
	moveq	r0, #12
	beq _a048148
	mov	r2, #5
	add	r1, pc, #68	@ 0x44
	add	r0, r5, #54	@ 0x36
	/* 48138: blx	0x53f58 */
	.word 0xFA002F86
	cmp	r0, #0
	moveq	r0, #16
	bne _a04815C
	strb	r0, [r4, #16]
	and	r0, r0, #255	@ 0xff
	cmp	r0, #64	@ 0x40
	movne	r0, #0
	bne _a048160
	mvn	r0, #0
	pop	{r4, r5, r6, pc}
	/* 48164: cmpmi	r6, r5, asr #16 */
	.word 0x41465845
	andeq	r0, r0, r4, asr r0
	/* 4816C: cmpcc	r4, #-2147483631	@ 0x80000011 */
	.word 0x33544146
	andeq	r0, r0, r2, lsr r0
	/* 48174: cmpcc	r4, r6, asr #2 */
	.word 0x31544146
	andeq	r0, r0, r2, lsr r0
	/* 4817C: cmpcc	r4, r6, asr #2 */
	.word 0x31544146
	andeq	r0, r0, r6, lsr r0

/* ---- f_048184 @ 0x048184 (140 B) ---- */
	.section .t048184,"ax",%progbits
	.global _f048184
_f048184:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	mov	r2, #4
	add	r1, pc, #100	@ 0x64
	mov	r0, r4
	/* 4819C: blx	0x53f58 */
	.word 0xFA002F6D
	cmp	r0, #0
	bne _a0481D8
	mov	r2, #4
	add	r1, pc, #84	@ 0x54
	add	r0, r4, #484	@ 0x1e4
	/* 481B4: blx	0x53f58 */
	.word 0xFA002F67
	cmp	r0, #0
	bne _a0481D8
	ldrb	r0, [r4, #510]	@ 0x1fe
	cmp	r0, #85	@ 0x55
	bne _a0481D8
	ldrb	r0, [r4, #511]	@ 0x1ff
	cmp	r0, #170	@ 0xaa
	beq _a0481E0
	mvn	r0, #0
	pop	{r4, r5, r6, pc}
	add	r0, r4, #488	@ 0x1e8
	bl _a04CB80
	str	r0, [r5, #60]	@ 0x3c
	add	r0, r4, #492	@ 0x1ec
	bl _a04CB80
	str	r0, [r5, #64]	@ 0x40
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	/* 48200: cmnmi	r1, r2, asr r2 */
	.word 0x41615252
	andeq	r0, r0, r0
	/* 48208: hvcvs	5922	@ 0x1722 */
	.word 0x61417272
	andeq	r0, r0, r0

/* ---- f_048210 @ 0x048210 (300 B) ---- */
	.section .t048210,"ax",%progbits
	.global _f048210
_f048210:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	mov	r2, #5
	sub	r1, pc, #196	@ 0xc4
	add	r0, r5, #3
	/* 48228: blx	0x53f58 */
	.word 0xFA002F4A
	cmp	r0, #0
	moveq	r0, #64	@ 0x40
	beq _a04828C
	mov	r2, #5
	sub	r1, pc, #216	@ 0xd8
	add	r0, r5, #82	@ 0x52
	/* 48244: blx	0x53f58 */
	.word 0xFA002F43
	cmp	r0, #0
	moveq	r0, #32
	beq _a04828C
	mov	r2, #5
	sub	r1, pc, #236	@ 0xec
	add	r0, r5, #54	@ 0x36
	/* 48260: blx	0x53f58 */
	.word 0xFA002F3C
	cmp	r0, #0
	moveq	r0, #12
	beq _a04828C
	mov	r2, #5
	sub	r1, pc, #256	@ 0x100
	add	r0, r5, #54	@ 0x36
	/* 4827C: blx	0x53f58 */
	.word 0xFA002F35
	cmp	r0, #0
	moveq	r0, #16
	bne _a0482DC
	strb	r0, [r4, #16]
	and	r0, r0, #255	@ 0xff
	cmp	r0, #64	@ 0x40
	beq _a0482DC
	ldrb	r0, [r5, #13]
	strh	r0, [r4, #4]
	add	r0, r5, #14
	bl _a04CB44
	strh	r0, [r4, #6]
	ldrb	r0, [r5, #16]
	strh	r0, [r4, #8]
	add	r0, r5, #17
	bl _a04CB44
	strh	r0, [r4, #10]
	add	r0, r5, #19
	bl _a04CB44
	cmp	r0, #0
	str	r0, [r4, #20]
	beq _a0482E4
	b _a0482F0
	mvn	r0, #0
	pop	{r4, r5, r6, pc}
	add	r0, r5, #32
	bl _a04CB80
	str	r0, [r4, #20]
	add	r0, r5, #22
	bl _a04CB44
	str	r0, [r4, #12]
	ldrb	r1, [r4, #16]
	cmp	r1, #32
	bne _a048334
	cmp	r0, #0
	bne _a04831C
	add	r0, r5, #36	@ 0x24
	bl _a04CB80
	str	r0, [r4, #12]
	add	r0, r5, #44	@ 0x2c
	bl _a04CB80
	str	r0, [r4, #52]	@ 0x34
	add	r0, r5, #48	@ 0x30
	bl _a04CB44
	strh	r0, [r4, #58]	@ 0x3a
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_04833C @ 0x04833C (164 B) ---- */
	.section .t04833C,"ax",%progbits
	.global _f04833C
_f04833C:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r0, [r1, #510]	@ 0x1fe
	mov	r5, r1
	cmp	r0, #85	@ 0x55
	bne _a048360
	ldrb	r0, [r5, #511]	@ 0x1ff
	cmp	r0, #170	@ 0xaa
	beq _a048368
	mvn	r0, #0
	pop	{r4, r5, r6, pc}
	movw	r0, #446	@ 0x1be
	add	r6, r5, r0
	add	r0, r6, #8
	bl _a04CB80
	cmp	r0, #0
	str	r0, [r4, #48]	@ 0x30
	beq _a0483C4
	ldrsb	r2, [r6, #4]
	cmp	r2, #7
	moveq	r0, #64	@ 0x40
	beq _a0483D4
	cmp	r2, #1
	moveq	r0, #12
	beq _a0483D4
	cmp	r2, #4
	cmpne	r2, #6
	cmpne	r2, #14
	moveq	r0, #16
	beq _a0483D4
	cmp	r2, #11
	cmpne	r2, #12
	moveq	r0, #32
	beq _a0483D4
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a0480C4
	strb	r0, [r4, #16]
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_0483E0 @ 0x0483E0 (220 B) ---- */
	.section .t0483E0,"ax",%progbits
	.global _f0483E0
_f0483E0:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	mov	ip, r3
	mov	r5, r2
	cmp	r0, r1
	mvnls	r0, #10
	bls _a048470
	ldrh	r0, [r4, #6]
	add	r7, r0, r1
	ldr	r0, [r4, #68]	@ 0x44
	cmp	r0, #0
	beq _a048474
	mov	r1, r7
	mov	r0, r4
	bl _a042E8C
	cmp	r0, #0
	strhne	r0, [sp]
	beq _a0484A0
	ldrh	r0, [sp]
	ldr	r2, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #68]	@ 0x44
	sub	r3, r0, #1
	sub	r0, r0, #1
	mla	r1, r3, r2, r1
	ldrh	r2, [r4, #72]	@ 0x48
	add	r1, r1, r2, lsl #2
	str	r1, [r5]
	ldrh	r1, [r4, #74]	@ 0x4a
	bl _a05435C
	add	r0, r0, #1
	uxth	r1, r0
	mov	r0, r4
	strh	r1, [sp]
	bl _a043054
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
	movw	r0, #3084	@ 0xc0c
	mov	r3, #1
	add	r2, ip, r0
	mov	r1, r7
	mov	r6, r2
	mov	r0, r4
	bl _a043C54
	cmp	r0, #0
	streq	r6, [r5]
	bne _a048470
	b _a04846C
	mov	r2, sp
	mov	r1, r7
	mov	r0, r4
	bl _a042F00
	cmp	r0, #0
	beq _a04842C
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_0484BC @ 0x0484BC (196 B) ---- */
	.section .t0484BC,"ax",%progbits
	.global _f0484BC
_f0484BC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r5, [r0, #68]	@ 0x44
	mov	r7, r2
	ldr	r0, [r0, #12]
	cmp	r0, r1
	mvnls	r0, #10
	bls _a048538
	ldrh	r0, [r4, #6]
	cmp	r5, #0
	add	r6, r0, r1
	beq _a04853C
	mov	r1, r6
	mov	r0, r4
	bl _a042E8C
	cmp	r0, #0
	mvneq	r0, #68	@ 0x44
	beq _a048538
	ldrh	r1, [r4, #74]	@ 0x4a
	sub	r0, r0, #1
	bl _a05435C
	add	r0, r0, #1
	uxth	r6, r0
	mov	r0, r4
	mov	r1, r6
	bl _a043054
	add	r0, r5, r6, lsl #2
	ldr	r1, [r0, #-4]
	orr	r1, r1, #-2147483648	@ 0x80000000
	str	r1, [r0, #-4]
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r3, #1
	mov	r1, r6
	mov	r0, r4
	bl _a043D04
	cmp	r0, #0
	bne _a048538
	ldrh	r0, [r4, #8]
	cmp	r0, #1
	moveq	r0, #0
	beq _a048538
	ldr	r0, [r4, #12]
	mov	r2, r7
	mov	r3, #1
	add	r1, r0, r6
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043D04

/* ---- f_048580 @ 0x048580 (120 B) ---- */
	.section .t048580,"ax",%progbits
	.global _f048580
_f048580:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #108]	@ 0x6c
	mov	r6, r2
	mov	r2, r1
	sub	sp, sp, #8
	lsr	r1, r0, #2
	mov	r0, r2
	bl _a055148
	mov	r5, r1
	mov	r1, r0
	mov	r3, r6
	add	r2, sp, #4
	mov	r0, r4
	bl _a0483E0
	cmp	r0, #0
	beq _a0485DC
	ldrb	r0, [r4, #16]
	add	sp, sp, #8
	cmp	r0, #64	@ 0x40
	mvneq	r0, #8
	mvnne	r0, #-268435448	@ 0xf0000008
	pop	{r4, r5, r6, pc}
	ldr	r0, [sp, #4]
	ldr	r0, [r0, r5, lsl #2]
	str	r0, [sp]
	mov	r0, sp
	bl _a04CB80
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}

/* ---- f_0485F8 @ 0x0485F8 (108 B) ---- */
	.section .t0485F8,"ax",%progbits
	.global _f0485F8
_f0485F8:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #108]	@ 0x6c
	mov	r2, r1
	sub	sp, sp, #4
	mov	r7, r3
	lsr	r1, r0, #2
	mov	r0, r2
	bl _a055148
	mov	r5, r0
	mov	r6, r1
	mov	r1, r0
	mov	r3, r7
	mov	r2, sp
	mov	r0, r4
	bl _a0483E0
	cmp	r0, #0
	bne _a04865C
	add	r0, sp, #12
	bl _a04CB80
	ldr	r2, [sp]
	mov	r1, r5
	str	r0, [r2, r6, lsl #2]
	mov	r0, r4
	bl _a0484BC
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, pc}

/* ---- f_048664 @ 0x048664 (636 B) ---- */
	.section .t048664,"ax",%progbits
	.global _f048664
_f048664:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldrsb	r0, [r0, #16]
	sub	sp, sp, #12
	mov	r7, r3
	mov	r9, r2
	ldr	fp, [sp, #48]	@ 0x30
	mov	sl, r1
	cmp	r0, #32
	beq _a0486D4
	cmp	r0, #16
	beq _a04870C
	ldr	r4, [r5, #108]	@ 0x6c
	add	r0, sl, sl, lsl #1
	mov	r8, r0
	lsl	r1, r4, #1
	bl _a055148
	mov	r6, r0
	mul	r0, r4, r6
	rsb	r4, r0, r8, lsr #1
	mov	r3, fp
	add	r2, sp, #4
	mov	r1, r6
	mov	r0, r5
	bl _a0483E0
	cmp	r0, #0
	bne _a0488AC
	b _a048728
	cmp	r3, #119	@ 0x77
	beq _a0486F0
	mov	r2, fp
	mov	r0, r5
	bl _a048580
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r3, fp
	mov	r0, r5
	bl _a0485F8
	cmp	r0, #0
	bne _a0488AC
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r5, #108]	@ 0x6c
	lsr	r1, r0, #1
	mov	r0, sl
	bl _a055148
	mov	r6, r0
	lsl	r4, r1, #1
	b _a0486B4
	ldrb	r0, [r5, #16]
	cmp	r0, #16
	ldr	r0, [sp, #4]
	beq _a048778
	ldrb	r0, [r0, r4]
	strb	r0, [sp]
	ldr	r0, [r5, #108]	@ 0x6c
	sub	r0, r0, #1
	cmp	r0, r4
	bne _a0487B8
	add	r6, r6, #1
	mvn	r4, #0
	mov	r3, fp
	add	r2, sp, #4
	mov	r1, r6
	mov	r0, r5
	bl _a0483E0
	cmp	r0, #0
	bne _a0488AC
	b _a0487B8
	add	r0, r0, r4
	bl _a04CB44
	cmp	r7, #119	@ 0x77
	mov	r8, r0
	bne _a0488C8
	ldr	r0, [sp, #4]
	uxth	r1, r9
	add	r0, r0, r4
	bl _a04CB30
	ldr	r2, [sp, #4]
	mov	r1, r6
	mov	r0, r5
	bl _a0484BC
	cmp	r0, #0
	bne _a0488AC
	b _a0488C8
	ldr	r0, [sp, #4]
	add	r0, r0, r4
	ldrb	r0, [r0, #1]
	strb	r0, [sp, #1]
	mov	r0, sp
	bl _a04CB44
	tst	sl, #1
	mov	r8, r0
	beq _a0487E8
	cmp	r7, #119	@ 0x77
	beq _a048808
	b _a04881C
	cmp	r7, #119	@ 0x77
	bne _a0488B8
	and	r0, r8, #61440	@ 0xf000
	bfc	r9, #12, #20
	orr	r1, r0, r9
	mov	r0, sp
	bl _a04CB30
	b _a048828
	mov	r0, r8
	bfi	r0, r9, #4, #28
	uxth	r1, r0
	mov	r0, sp
	bl _a04CB30
	cmp	r7, #119	@ 0x77
	lsr	r8, r8, #4
	bne _a0488B8
	ldr	r2, [sp, #4]
	ldrb	r0, [sp, #1]
	cmn	r4, #1
	add	r1, r2, r4
	strb	r0, [r1, #1]
	beq _a04884C
	ldrb	r0, [sp]
	strb	r0, [r2, r4]
	b _a048894
	mov	r1, r6
	mov	r0, r5
	bl _a0484BC
	cmp	r0, #0
	bne _a0488AC
	sub	r6, r6, #1
	mov	r3, fp
	add	r2, sp, #4
	mov	r1, r6
	mov	r0, r5
	bl _a0483E0
	cmp	r0, #0
	bne _a0488AC
	ldr	r2, [sp, #4]
	ldrb	r0, [sp]
	ldr	r1, [r5, #108]	@ 0x6c
	sub	r2, r2, #1
	strb	r0, [r1, r2]
	mov	r1, r6
	ldr	r2, [sp, #4]
	mov	r0, r5
	bl _a0484BC
	cmp	r0, #0
	beq _a0488B8
	add	sp, sp, #12
	mvn	r0, #-268435448	@ 0xf0000008
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	bic	r8, r8, #61440	@ 0xf000
	movw	r0, #4087	@ 0xff7
	cmp	r8, r0
	orrcs	r8, r8, #61440	@ 0xf000
	movw	r0, #65528	@ 0xfff8
	cmp	r8, r0
	add	sp, sp, #12
	mvncs	r0, #-268435456	@ 0xf0000000
	movcc	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0488E0 @ 0x0488E0 (32 B) ---- */
	.section .t0488E0,"ax",%progbits
	.global _f0488E0
_f0488E0:
	ldr	r0, [r0, #88]	@ 0x58
	and	r3, r1, #7
	ldr	ip, [pc, #2044]	@ 0x490ec
	ldrb	r2, [r0, r1, lsr #3]
	ldrb	r3, [ip, r3]
	bic	r2, r2, r3
	strb	r2, [r0, r1, lsr #3]
	bx	lr

/* ---- f_048900 @ 0x048900 (204 B) ---- */
	.section .t048900,"ax",%progbits
	.global _f048900
_f048900:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r2
	mov	r4, r0
	mov	r8, r1
	mov	r6, r1
	mov	r3, #114	@ 0x72
	mov	r2, #0
	mov	r1, r6
	mov	r0, r4
	str	r7, [sp]
	bl _a048664
	cmn	r0, #-268435447	@ 0xf0000009
	mov	r5, r0
	beq _a048994
	cmp	r6, #2
	bcc _a048994
	ldr	r0, [r4, #88]	@ 0x58
	cmp	r0, #0
	beq _a048964
	ldr	r0, [r4, #96]	@ 0x60
	cmp	r0, r6
	bls _a048964
	mov	r1, r6
	mov	r0, r4
	bl _a0488E0
	mov	r3, #119	@ 0x77
	mov	r2, #0
	mov	r1, r6
	mov	r0, r4
	str	r7, [sp]
	bl _a048664
	cmn	r0, #-268435447	@ 0xf0000009
	beq _a048994
	ldrb	r0, [r4, #16]
	cmp	r0, #32
	beq _a04899C
	b _a0489A8
	mvn	r0, #60	@ 0x3c
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	ldr	r0, [r4, #60]	@ 0x3c
	add	r0, r0, #1
	str	r0, [r4, #60]	@ 0x3c
	add	r0, r5, #-268435448	@ 0xf0000008
	cmp	r0, #7
	movhi	r6, r5
	bhi _a048914
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, #0
	mov	r0, #0
	streq	r8, [r4, #44]	@ 0x2c
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_0489CC @ 0x0489CC (68 B) ---- */
	.section .t0489CC,"ax",%progbits
	.global _f0489CC
_f0489CC:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r6, r1
	mov	r4, r0
	bl _a04CDB0
	cmp	r0, #0
	mvnne	r0, #33	@ 0x21
	bne _a048A0C
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a048900
	mov	r5, r0
	mov	r0, r4
	bl _a04CE54
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_048A10 @ 0x048A10 (88 B) ---- */
	.section .t048A10,"ax",%progbits
	.global _f048A10
_f048A10:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r3
	mov	r8, r2
	mov	r5, r1
	ldr	r4, [sp, #44]	@ 0x2c
	mov	r9, r0
	ldr	r6, [sp, #40]	@ 0x28
	bl _a04CDB0
	movs	sl, r0
	mvnne	r0, #33	@ 0x21
	bne _a048A64
	mov	r3, r6
	mov	r2, r7
	mov	r1, r8
	mov	r0, r9
	str	r4, [sp]
	bl _a048664
	str	r0, [r5]
	mov	r0, r9
	bl _a04CE54
	mov	r0, sl
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_048A68 @ 0x048A68 (32 B) ---- */
	.section .t048A68,"ax",%progbits
	.global _f048A68
_f048A68:
	ldr	r0, [r0, #88]	@ 0x58
	and	r3, r1, #7
	ldr	ip, [pc, #1652]	@ 0x490ec
	ldrb	r2, [r0, r1, lsr #3]
	ldrb	r3, [ip, r3]
	orr	r2, r2, r3
	strb	r2, [r0, r1, lsr #3]
	bx	lr

/* ---- f_048A88 @ 0x048A88 (28 B) ---- */
	.section .t048A88,"ax",%progbits
	.global _f048A88
_f048A88:
	ldr	r0, [r0, #88]	@ 0x58
	ldr	r2, [pc, #1624]	@ 0x490ec
	ldrb	r0, [r0, r1, lsr #3]
	and	r1, r1, #7
	ldrb	r1, [r2, r1]
	and	r0, r0, r1
	bx	lr

/* ---- f_048AA4 @ 0x048AA4 (224 B) ---- */
	.section .t048AA4,"ax",%progbits
	.global _f048AA4
_f048AA4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r4, r0
	mov	r7, #0
	ldr	r0, [r4, #96]	@ 0x60
	ldr	r5, [r4, #40]	@ 0x28
	cmp	r0, r5
	bls _a048B04
	bls _a048AF4
	mov	r1, r5
	mov	r0, r4
	bl _a048A88
	cmp	r0, #0
	beq _a048B4C
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, #0
	beq _a048AF4
	str	r0, [r4, #40]	@ 0x28
	str	r7, [r4, #44]	@ 0x2c
	b _a048AB4
	ldr	r0, [r4, #96]	@ 0x60
	add	r5, r5, #1
	cmp	r0, r5
	bhi _a048AC4
	ldr	r0, [r4, #40]	@ 0x28
	mov	r5, #2
	cmp	r0, #2
	bls _a048B7C
	ldr	r0, [r4, #96]	@ 0x60
	cmp	r0, r5
	bls _a048B6C
	mov	r1, r5
	mov	r0, r4
	bl _a048A88
	cmp	r0, #0
	beq _a048B4C
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, #0
	beq _a048B6C
	str	r0, [r4, #40]	@ 0x28
	str	r7, [r4, #44]	@ 0x2c
	b _a048B04
	add	r0, r5, #1
	str	r5, [r6]
	str	r0, [r4, #40]	@ 0x28
	mov	r1, r5
	mov	r0, r4
	bl _a048A68
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #40]	@ 0x28
	add	r5, r5, #1
	cmp	r0, r5
	bhi _a048B14
	mvn	r0, #98	@ 0x62
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_048B84 @ 0x048B84 (320 B) ---- */
	.section .t048B84,"ax",%progbits
	.global _f048B84
_f048B84:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	fp, #0
	sub	sp, sp, #8
	mov	r4, r0
	mov	sl, fp
	str	fp, [sp]
	ldr	r1, [r0, #108]	@ 0x6c
	ldr	r5, [r4, #12]
	lsr	r0, r1, #2
	mul	r6, r0, r5
	ldrh	r0, [r4, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r2, [r4, #8]
	ldrh	r1, [r4, #6]
	mla	r1, r5, r2, r1
	add	r0, r0, r1
	ldr	r1, [r4, #20]
	sub	r0, r1, r0
	ldrh	r1, [r4, #4]
	bl _a055148
	add	r1, r0, #2
	cmp	r1, r6
	movcc	r6, r1
	ldr	r5, [r4, #40]	@ 0x28
	mvn	r8, #0
	cmp	r5, r6
	bcs _a048C98
	ldr	r0, [r4, #108]	@ 0x6c
	lsr	r1, r0, #2
	mov	r0, r5
	bl _a055148
	mov	r7, r0
	lsl	r9, r1, #2
	cmp	r8, r7
	beq _a048C34
	ldr	r3, [sp, #16]
	mov	r1, r0
	mov	r2, sp
	mov	r0, r4
	bl _a0483E0
	cmp	r0, #0
	moveq	r8, r7
	bne _a048C84
	ldr	r0, [sp]
	cmp	r0, #0
	beq _a048C4C
	add	r0, r0, r9
	bl _a04CB80
	mov	sl, r0
	cmp	sl, #0
	beq _a048C70
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, #0
	beq _a048C8C
	str	r0, [r4, #40]	@ 0x28
	mov	r0, #0
	str	r0, [r4, #44]	@ 0x2c
	b _a048BE4
	ldr	r0, [sp, #12]
	str	r5, [r0]
	add	r0, r5, #1
	str	r0, [r4, #40]	@ 0x28
	mov	r0, #0
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r5, r5, #1
	cmp	r5, r6
	bcc _a048BF4
	bne _a048CA8
	add	fp, fp, #1
	cmp	fp, #1
	beq _a048CB4
	add	sp, sp, #20
	mvn	r0, #98	@ 0x62
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r6, [r4, #40]	@ 0x28
	mov	r0, #2
	str	r0, [r4, #40]	@ 0x28
	b _a048BE4

/* ---- f_048CC4 @ 0x048CC4 (268 B) ---- */
	.section .t048CC4,"ax",%progbits
	.global _f048CC4
_f048CC4:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #88]	@ 0x58
	mov	r5, r1
	mov	r6, r2
	cmp	r0, #0
	beq _a048D28
	ldrb	r0, [r4, #84]	@ 0x54
	cmp	r0, #0
	beq _a048D28
	mov	r1, sp
	mov	r0, r4
	bl _a048AA4
	cmp	r0, #0
	beq _a048D3C
	ldrd	r0, [r4, #96]	@ 0x60
	cmp	r0, r1
	beq _a048DC8
	mov	r2, r6
	mov	r1, sp
	mov	r0, r4
	bl _a048B84
	cmp	r0, #0
	beq _a048D3C
	b _a048DC8
	mov	r1, sp
	mov	r0, r4
	bl _a048B84
	cmp	r0, #0
	bne _a048DC8
	ldr	r1, [sp]
	mov	r3, r6
	mvn	r2, #-268435456	@ 0xf0000000
	mov	r0, r4
	bl _a0485F8
	cmp	r0, #0
	bne _a048DC8
	ldr	r0, [r4, #88]	@ 0x58
	cmp	r0, #0
	beq _a048D7C
	ldr	r0, [r4, #96]	@ 0x60
	ldr	r1, [sp]
	cmp	r0, r1
	bls _a048D7C
	mov	r0, r4
	bl _a048A68
	ldr	r1, [r4, #44]	@ 0x2c
	ldr	r0, [sp]
	cmp	r1, r0
	bne _a048D94
	mov	r1, #0
	str	r1, [r4, #44]	@ 0x2c
	cmp	r5, #0
	ldr	r1, [r4, #60]	@ 0x3c
	sub	r1, r1, #1
	str	r1, [r4, #60]	@ 0x3c
	beq _a048DCC
	mov	r2, r0
	mov	r3, r6
	mov	r1, r5
	mov	r0, r4
	bl _a0485F8
	cmp	r0, #0
	ldreq	r0, [sp]
	beq _a048DCC
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_048DD0 @ 0x048DD0 (608 B) ---- */
	.section .t048DD0,"ax",%progbits
	.global _f048DD0
_f048DD0:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldrsb	r0, [r0, #16]
	sub	sp, sp, #8
	mov	r6, r2
	mov	r8, r1
	mov	r7, #0
	cmp	r0, #32
	beq _a048EEC
	cmp	r0, #16
	ldr	r0, [r4, #108]	@ 0x6c
	beq _a048EFC
	ldr	r1, [r4, #12]
	mul	r0, r0, r1
	ldr	r1, [pc, #736]	@ 0x490f0
	lsl	r0, r0, #1
	umull	r1, r0, r1, r0
	lsr	r5, r0, #1
	ldr	r1, [r4, #108]	@ 0x6c
	ldrh	r0, [r4, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r1, [r4, #6]
	mla	r1, r2, r3, r1
	add	r0, r0, r1
	ldr	r1, [r4, #20]
	sub	r0, r1, r0
	ldrh	r1, [r4, #4]
	bl _a055148
	add	r0, r0, #2
	mov	r9, #0
	uxth	r1, r0
	cmp	r1, r5
	uxthcc	r5, r0
	ldr	r0, [r4, #88]	@ 0x58
	cmp	r0, #0
	beq _a048E98
	ldrb	r0, [r4, #84]	@ 0x54
	cmp	r0, #0
	beq _a048E98
	add	r1, sp, #4
	mov	r0, r4
	bl _a048AA4
	cmp	r0, #0
	beq _a048F0C
	ldrd	r0, [r4, #96]	@ 0x60
	cmp	r0, r1
	beq _a049018
	mov	sl, #2
	ldr	r0, [r4, #40]	@ 0x28
	cmp	r0, r5
	str	r0, [sp, #4]
	bcs _a049004
	mov	r1, r0
	mov	r3, #114	@ 0x72
	mov	r2, #0
	mov	r0, r4
	str	r6, [sp]
	bl _a048664
	cmp	r0, #0
	beq _a048F64
	cmn	r0, #-268435447	@ 0xf0000009
	beq _a049018
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, #0
	beq _a048FF0
	str	r0, [r4, #40]	@ 0x28
	str	r9, [r4, #44]	@ 0x2c
	b _a048E9C
	mov	r0, r4
	bl _a048CC4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r1, [r4, #12]
	lsr	r0, r0, #1
	mul	r5, r0, r1
	b _a048E18
	ldr	r1, [sp, #4]
	mov	r3, #119	@ 0x77
	movw	r2, #65535	@ 0xffff
	mov	r0, r4
	str	r6, [sp]
	bl _a048664
	cmp	r0, #0
	bne _a049018
	ldr	r0, [r4, #44]	@ 0x2c
	ldr	r2, [sp, #4]
	cmp	r0, r2
	streq	r9, [r4, #44]	@ 0x2c
	cmp	r8, #0
	beq _a048FE4
	mov	r3, #119	@ 0x77
	mov	r1, r8
	mov	r0, r4
	str	r6, [sp]
	bl _a048664
	cmn	r0, #-268435447	@ 0xf0000009
	beq _a049018
	b _a048FE4
	ldr	r1, [sp, #4]
	mov	r3, #119	@ 0x77
	movw	r2, #65535	@ 0xffff
	add	r0, r1, #1
	str	r0, [r4, #40]	@ 0x28
	mov	r0, r4
	str	r6, [sp]
	bl _a048664
	cmp	r0, #0
	bne _a049018
	ldr	r0, [r4, #44]	@ 0x2c
	ldr	r1, [sp, #4]
	cmp	r0, r1
	streq	r9, [r4, #44]	@ 0x2c
	ldr	r0, [r4, #88]	@ 0x58
	cmp	r0, #0
	beq _a048FBC
	ldr	r0, [r4, #96]	@ 0x60
	cmp	r0, r1
	bls _a048FBC
	mov	r0, r4
	bl _a048A68
	cmp	r8, #0
	beq _a048FE4
	ldr	r2, [sp, #4]
	mov	r3, #119	@ 0x77
	mov	r1, r8
	mov	r0, r4
	str	r6, [sp]
	bl _a048664
	cmn	r0, #-268435447	@ 0xf0000009
	beq _a049018
	ldr	r0, [sp, #4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [sp, #4]
	add	r0, r0, #1
	cmp	r0, r5
	str	r0, [sp, #4]
	bcc _a048EAC
	bne _a049018
	movs	r0, r7
	add	r1, r0, #1
	and	r7, r1, #255	@ 0xff
	beq _a049024
	add	sp, sp, #8
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r5, [r4, #40]	@ 0x28
	str	sl, [r4, #40]	@ 0x28
	b _a048E9C

/* ---- f_049030 @ 0x049030 (92 B) ---- */
	.section .t049030,"ax",%progbits
	.global _f049030
_f049030:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r6, r0
	mov	r1, #0
	mov	r5, r3
	mov	r4, r2
	mov	r0, r1
	bl _a043A44
	mov	r0, r6
	bl _a04CDB0
	cmp	r0, #0
	mvnne	r0, #33	@ 0x21
	bne _a049088
	mov	r2, r5
	mov	r1, r7
	mov	r0, r6
	bl _a048DD0
	str	r0, [r4]
	mov	r0, r6
	bl _a04CE54
	pop	{r4, r5, r6, r7, r8, lr}
	b _a04CBA0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_04908C @ 0x04908C (104 B) ---- */
	.section .t04908C,"ax",%progbits
	.global _f04908C
_f04908C:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r3
	mov	r4, r2
	mov	r7, r1
	mov	r6, r0
	bl _a04CDB0
	cmp	r0, #0
	mvnne	r0, #33	@ 0x21
	bne _a0490E8
	mov	r3, #114	@ 0x72
	mov	r2, #0
	mov	r1, r7
	mov	r0, r6
	str	r5, [sp]
	bl _a048664
	cmn	r0, #-268435447	@ 0xf0000009
	str	r0, [r4]
	bcc _a0490DC
	mov	r0, #0
	str	r0, [r4]
	mov	r0, r6
	bl _a04CE54
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
	addcs	r5, r3, r8, lsl #4
	/* 490F0: bge	0xfeaf3ba4 */
	.word 0xAAAAAAAB

/* ---- f_0490F4 @ 0x0490F4 (184 B) ---- */
	.section .t0490F4,"ax",%progbits
	.global _f0490F4
_f0490F4:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r3
	ldrh	r6, [r0, #4]
	mov	r5, r2
	mov	r7, r1
	mov	r4, r0
	cmp	r6, #1
	bls _a049160
	ldr	r1, [r4, #108]	@ 0x6c
	ldrh	r0, [r4, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r1, [r4, #6]
	mla	r1, r2, r3, r1
	add	r0, r0, r1
	mov	r1, r6
	sub	r0, r7, r0
	add	r0, r0, #1
	bl _a055148
	cmp	r1, #0
	beq _a049160
	add	r0, r7, #1
	str	r0, [r5]
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r1, r7
	mov	r0, r4
	bl _a043C10
	mov	r1, r0
	mov	r3, r8
	mov	r2, sp
	mov	r0, r4
	bl _a049030
	cmp	r0, #0
	bne _a04915C
	ldr	r1, [sp]
	cmp	r1, #0
	moveq	r0, #0
	beq _a0491A0
	mov	r0, r4
	bl _a043BC4
	str	r0, [r5]
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_0491AC @ 0x0491AC (184 B) ---- */
	.section .t0491AC,"ax",%progbits
	.global _f0491AC
_f0491AC:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r3
	ldrh	r6, [r0, #4]
	mov	r5, r2
	mov	r7, r1
	mov	r4, r0
	cmp	r6, #1
	bls _a049218
	ldr	r1, [r4, #108]	@ 0x6c
	ldrh	r0, [r4, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r1, [r4, #6]
	mla	r1, r2, r3, r1
	add	r0, r0, r1
	mov	r1, r6
	sub	r0, r7, r0
	add	r0, r0, #1
	bl _a055148
	cmp	r1, #0
	beq _a049218
	add	r0, r7, #1
	str	r0, [r5]
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	mov	r1, r7
	mov	r0, r4
	bl _a043C10
	mov	r1, r0
	mov	r3, r8
	mov	r2, sp
	mov	r0, r4
	bl _a04908C
	cmp	r0, #0
	bne _a049214
	ldr	r1, [sp]
	cmp	r1, #0
	moveq	r0, #0
	beq _a049258
	mov	r0, r4
	bl _a043BC4
	str	r0, [r5]
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_049264 @ 0x049264 (132 B) ---- */
	.section .t049264,"ax",%progbits
	.global _f049264
_f049264:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldrh	r7, [r0, #58]	@ 0x3a
	movw	r0, #3572	@ 0xdf4
	add	r5, r1, r0
	ldrb	r0, [r4, #16]
	cmp	r0, #32
	movne	r0, #0
	bne _a0492E4
	movw	r0, #3084	@ 0xc0c
	mov	r3, #1
	add	r2, r1, r0
	mov	r1, r7
	mov	r6, r2
	mov	r0, r4
	bl _a043C54
	cmp	r0, #0
	bne _a0492E4
	ldr	r1, [r4, #60]	@ 0x3c
	add	r8, r5, #4
	mov	r0, r5
	bl _a04CB5C
	ldr	r1, [r4, #40]	@ 0x28
	mov	r0, r8
	str	r1, [r4, #64]	@ 0x40
	bl _a04CB5C
	mov	r2, r6
	mov	r1, r7
	mov	r0, r4
	mov	r3, #1
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043D04
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_0492E8 @ 0x0492E8 (60 B) ---- */
	.section .t0492E8,"ax",%progbits
	.global _f0492E8
_f0492E8:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	bl _a04CDB0
	cmp	r0, #0
	mvnne	r0, #33	@ 0x21
	bne _a049320
	mov	r1, r5
	mov	r0, r4
	bl _a049264
	mov	r5, r0
	mov	r0, r4
	bl _a04CE54
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_049324 @ 0x049324 (548 B) ---- */
	.section .t049324,"ax",%progbits
	.global _f049324
_f049324:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [pc, #944]	@ 0x496e4
	sub	sp, sp, #20
	mov	r6, r3
	mov	r5, r2
	ldr	r8, [sp, #48]	@ 0x30
	mov	r7, r1
	ldr	r0, [r0]
	str	r0, [sp, #8]
	bl _a0496E8
	cmp	r0, #0
	bne _a049380
	cmp	r7, #0
	cmpne	r5, #0
	beq _a049388
	mov	r0, r4
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	add	r1, sp, #8
	bl _a043B5C
	cmp	r0, #0
	beq _a04939C
	mov	r1, #0
	b _a049390
	mov	r1, #0
	mvn	r0, #12
	bl _a043A44
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, pc}
	ldr	r4, [sp, #8]
	ldrsb	r0, [r4, #16]
	cmp	r0, #12
	beq _a0493E0
	cmp	r0, #16
	beq _a0493C8
	cmp	r0, #32
	beq _a049400
	mov	r1, #0
	mvn	r0, #15
	b _a049390
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #12]
	lsr	r0, r0, #1
	mul	r0, r0, r1
	str	r0, [r4, #100]	@ 0x64
	b _a049414
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #12]
	mul	r0, r0, r1
	ldr	r1, [pc, #-772]	@ 0x490f0
	lsl	r0, r0, #1
	umull	r1, r0, r1, r0
	lsr	r0, r0, #1
	b _a049410
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #12]
	lsr	r0, r0, #2
	mul	r0, r0, r1
	str	r0, [r4, #100]	@ 0x64
	ldrh	r0, [r4, #10]
	ldr	r1, [r4, #108]	@ 0x6c
	mov	r9, r1
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r1, [r4, #6]
	mla	r1, r2, r3, r1
	add	r0, r0, r1
	ldr	r1, [r4, #20]
	sub	r0, r1, r0
	ldrh	r1, [r4, #4]
	bl _a055148
	ldr	r1, [r4, #100]	@ 0x64
	add	r0, r0, #2
	mov	r3, r9
	cmp	r0, r1
	strcc	r0, [r4, #100]	@ 0x64
	ldr	r1, [r4, #100]	@ 0x64
	ands	r0, r1, #7
	lsr	r2, r1, #3
	movne	r0, #1
	add	r0, r0, r2
	mov	r2, r5
	cmp	r5, r0
	lslcc	r0, r5, #3
	strcs	r1, [r4, #96]	@ 0x60
	strcc	r0, [r4, #96]	@ 0x60
	mov	r1, #0
	str	r7, [r4, #88]!	@ 0x58
	mov	r0, r7
	str	r5, [r4, #4]
	bl _a04C38C
	cmp	r8, #0
	beq _a049530
	ldr	r0, [sp, #8]
	mov	r4, #0
	ldr	r0, [r0, #96]	@ 0x60
	cmp	r0, #0
	movhi	r5, #114	@ 0x72
	bls _a049518
	ldr	r0, [sp, #8]
	ldrb	r1, [r0, #104]	@ 0x68
	tst	r1, #64	@ 0x40
	beq _a04953C
	mov	r3, #0
	mov	r2, r4
	add	r1, sp, #12
	str	r5, [sp]
	str	r6, [sp, #4]
	bl _a048A10
	cmp	r0, #0
	bne _a049380
	ldr	r0, [sp, #12]
	cmp	r0, #0
	beq _a049504
	ldr	r0, [sp, #8]
	mov	r1, r4
	bl _a048A68
	ldr	r0, [sp, #8]
	add	r4, r4, #1
	ldr	r0, [r0, #96]	@ 0x60
	cmp	r0, r4
	bhi _a0494BC
	ldr	r1, [sp, #8]
	mov	r0, #1
	strb	r0, [r1, #84]	@ 0x54
	mov	r1, #0
	mov	r0, r1
	b _a049390
	mov	r1, #0
	mov	r0, r1
	b _a049390
	mov	r1, #0
	mvn	r0, #18
	b _a049390

/* ---- f_049548 @ 0x049548 (92 B) ---- */
	.section .t049548,"ax",%progbits
	.global _f049548
_f049548:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r2
	mov	r6, r1
	mov	r7, r0
	bl _a04D35C
	movs	r4, r0
	beq _a049594
	mov	r0, #1
	str	r0, [sp]
	mov	r3, r4
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl _a049324
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
	pop	{r3, r4, r5, r6, r7, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043A44

/* ---- f_0495A4 @ 0x0495A4 (324 B) ---- */
	.section .t0495A4,"ax",%progbits
	.global _f0495A4
_f0495A4:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #304]	@ 0x496e4
	mov	r6, r1
	ldr	r0, [r0]
	str	r0, [sp]
	bl _a0496E8
	cmp	r0, #0
	beq _a0495D4
	mov	r1, #0
	bl _a043A44
	pop	{r3, r4, r5, r6, r7, pc}
	cmp	r6, #0
	beq _a049604
	mov	r0, r4
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	mov	r1, sp
	bl _a043B5C
	cmp	r0, #0
	movne	r1, #0
	beq _a049610
	bl _a043A44
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r1, #0
	mvn	r0, #12
	b _a0495FC
	ldr	r4, [sp]
	ldrsb	r0, [r4, #16]
	cmp	r0, #12
	beq _a049650
	cmp	r0, #16
	beq _a04963C
	cmp	r0, #32
	beq _a049670
	mov	r1, #0
	mvn	r0, #15
	b _a0495FC
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #12]
	lsr	r0, r0, #1
	mul	r5, r0, r1
	b _a049680
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #12]
	mul	r0, r0, r1
	ldr	r1, [pc, #-1396]	@ 0x490f0
	lsl	r0, r0, #1
	umull	r1, r0, r1, r0
	lsr	r5, r0, #1
	b _a049680
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #12]
	lsr	r0, r0, #2
	mul	r5, r0, r1
	ldrh	r0, [r4, #10]
	ldr	r1, [r4, #108]	@ 0x6c
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r1, [r4, #6]
	mla	r1, r2, r3, r1
	add	r0, r0, r1
	ldr	r1, [r4, #20]
	sub	r0, r1, r0
	ldrh	r1, [r4, #4]
	bl _a055148
	add	r1, r0, #2
	cmp	r1, r5
	movcc	r5, r1
	ands	r1, r5, #7
	lsr	r0, r5, #3
	movne	r1, #1
	str	r0, [r6]
	add	r0, r0, r1
	mov	r1, #0
	str	r0, [r6]
	mov	r0, r1
	b _a0495FC
	/* 496E4: strdcs	r5, [r3], ip */
	.word 0x208351FC

/* ---- f_0496E8 @ 0x0496E8 (44 B) ---- */
	.section .t0496E8,"ax",%progbits
	.global _f0496E8
_f0496E8:
	ldr	r0, [pc, #1904]	@ 0x49e60
	ldr	r0, [r0]
	cmp	r0, #0
	mvneq	r0, #17
	beq _a049710
	ldr	r0, [pc, #1888]	@ 0x49e64
	ldr	r0, [r0]
	cmp	r0, #0
	mvneq	r0, #16
	movne	r0, #0
	bx	lr

/* ---- f_049714 @ 0x049714 (268 B) ---- */
	.section .t049714,"ax",%progbits
	.global _f049714
_f049714:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r0, #1104	@ 0x450
	mov	r7, r2
	mov	r4, r3
	mov	r5, r1
	smulbb	r2, r1, r0
	mov	r3, #0
	mov	r0, r6
	mov	r1, r3
	bl _a04C38C
	mov	r0, #588	@ 0x24c
	mov	r3, #0
	mov	r1, r3
	smulbb	r2, r4, r0
	mov	r0, r7
	bl _a04C38C
	ldr	r0, [pc, #1792]	@ 0x49e60
	ldr	r1, [pc, #1792]	@ 0x49e64
	str	r6, [r0]
	ldr	r0, [pc, #1788]	@ 0x49e68
	strh	r5, [r0]
	ldr	r0, [pc, #1784]	@ 0x49e6c
	str	r7, [r0]
	ldr	r0, [pc, #1780]	@ 0x49e70
	strh	r4, [r0]
	mov	r0, #0
	str	r0, [r1]
	bl _a04D30C
	bl _a04D3BC
	cmp	r0, #0
	bge _a0497A4
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	mvn	r0, #29
	b _a043A44
	bl _a04CD14
	cmp	r0, #0
	beq _a0497C0
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	mvn	r0, #35	@ 0x23
	b _a043A44
	bl _a04CEC0
	cmp	r0, #0
	beq _a0497DC
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	mvn	r0, #32
	b _a043A44
	bl _a04D0C8
	cmp	r0, #0
	beq _a0497F8
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	mvn	r0, #38	@ 0x26
	b _a043A44
	bl _a04D18C
	cmp	r0, #0
	mov	r1, #0
	beq _a049814
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, lr}
	b _a043A44
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r0, #0
	b _a043A44

/* ---- f_049820 @ 0x049820 (572 B) ---- */
	.section .t049820,"ax",%progbits
	.global _f049820
_f049820:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r3
	sub	sp, sp, #12
	mov	r8, r2
	mov	r9, r1
	mov	r4, r0
	ldr	r5, [sp, #40]	@ 0x28
	ldr	r6, [sp, #44]	@ 0x2c
	bl _a0496E8
	cmn	r0, #18
	beq _a049920
	mov	r3, r6
	mov	r2, #116	@ 0x74
	mov	r1, #0
	mov	r0, r4
	bl _a04C38C
	mov	r0, r9
	bl _a04C5A0
	strb	r0, [r4, #17]
	mov	r1, #0
	str	r6, [r4, #108]	@ 0x6c
	cmp	r5, #0
	str	r7, [r4, #28]
	mov	r2, r1
	str	r8, [r4, #24]
	strb	r1, [r4, #104]	@ 0x68
	beq _a049894
	orr	r0, r2, #1
	strb	r0, [r4, #104]	@ 0x68
	mov	r2, r1
	str	r1, [r4, #52]	@ 0x34
	mov	r6, #2
	ldr	r1, [pc, #1468]	@ 0x49e64
	str	r6, [r4, #40]	@ 0x28
	ldr	r0, [r1]
	cmp	r0, #0
	streq	r4, [r1]
	beq _a0498D8
	ldr	r1, [r0]
	cmp	r1, #0
	beq _a0498D4
	mov	r0, r1
	ldr	r1, [r1]
	cmp	r1, #0
	bne _a0498C4
	str	r4, [r0]
	str	r2, [r4]
	mov	r8, #1
	strh	r2, [r4, #72]	@ 0x48
	mov	r3, #0
	strh	r2, [r4, #74]	@ 0x4a
	mov	r1, #5
	str	r2, [r4, #68]	@ 0x44
	mov	r0, r4
	strh	r2, [r4, #80]	@ 0x50
	strh	r2, [r4, #82]	@ 0x52
	str	r2, [r4, #76]	@ 0x4c
	mov	r2, r3
	str	r8, [sp]
	ldr	ip, [r4, #24]
	blx	ip
	cmp	r0, #0
	bne _a049978
	b _a049930
	mov	r1, #0
	bl _a043A44
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mov	r0, r4
	bl _a04CF90
	movs	r7, r0
	bpl _a04994C
	mov	r1, #0
	mvn	r0, #44	@ 0x2c
	b _a0499B8
	cmp	r5, #0
	bne _a0499D8
	str	r8, [sp]
	ldr	ip, [r4, #24]
	mov	r3, #0
	mov	r2, r3
	mov	r1, #7
	mov	r0, r4
	blx	ip
	movs	r7, r0
	beq _a049984
	bl _a043A78
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	ldrsb	r0, [r4, #16]
	cmp	r0, #64	@ 0x40
	beq _a0499D8
	ldr	r1, [r4, #108]	@ 0x6c
	ldrh	r2, [r4, #4]
	mul	r1, r1, r2
	cmp	r1, #131072	@ 0x20000
	bls _a0499D0
	mov	r0, r4
	bl _a04D014
	cmp	r0, #0
	bne _a049A44
	b _a0499C4
	bl _a043A44
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mov	r1, #0
	mvn	r0, #15
	b _a0499B8
	cmp	r0, #32
	beq _a0499E4
	mov	r1, #0
	mov	r0, r7
	b _a0499B8
	ldr	r0, [r4, #60]	@ 0x3c
	cmn	r0, #1
	bne _a049A1C
	bl _a04D35C
	movs	r5, r0
	beq _a049A34
	add	r2, sp, #4
	ldrsb	r0, [r4, #17]
	mov	r3, r5
	mov	r1, r2
	bl _a04A974
	mov	r7, r0
	mov	r0, r5
	bl _a04D390
	ldr	r0, [r4, #64]	@ 0x40
	cmn	r0, #1
	streq	r6, [r4, #64]	@ 0x40
	ldr	r0, [r4, #64]	@ 0x40
	str	r0, [r4, #40]	@ 0x28
	b _a0499D8
	mov	r0, r4
	bl _a04D014
	cmp	r0, #0
	beq _a049A50
	mov	r1, #0
	mvn	r0, #52	@ 0x34
	b _a0499B8
	mov	r1, #0
	mvn	r0, #30
	b _a0499B8

/* ---- f_049A5C @ 0x049A5C (36 B) ---- */
	.section .t049A5C,"ax",%progbits
	.global _f049A5C
_f049A5C:
	push	{r4, lr}
	mov	ip, #512	@ 0x200
	sub	sp, sp, #8
	ldr	r4, [sp, #16]
	str	ip, [sp, #4]
	str	r4, [sp]
	bl _a049820
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_049A80 @ 0x049A80 (352 B) ---- */
	.section .t049A80,"ax",%progbits
	.global _f049A80
_f049A80:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	ldr	r6, [pc, #984]	@ 0x49e64
	ldr	r4, [r6]
	bl _a0496E8
	cmn	r0, #18
	beq _a049BD0
	mov	r1, #1104	@ 0x450
	ldr	r7, [pc, #964]	@ 0x49e68
	mov	r3, #0
	ldr	r8, [pc, #948]	@ 0x49e60
	ldrh	r0, [r7]
	smulbb	r2, r0, r1
	ldr	r0, [r8]
	mov	r1, r3
	bl _a04C38C
	ldr	r9, [pc, #940]	@ 0x49e70
	mov	r1, #588	@ 0x24c
	ldr	sl, [pc, #928]	@ 0x49e6c
	mov	r3, #0
	ldrh	r0, [r9]
	smulbb	r2, r0, r1
	ldr	r0, [sl]
	mov	r1, r3
	bl _a04C38C
	mov	r5, #0
	cmp	r4, #0
	str	r5, [r8]
	strh	r5, [r7]
	str	r5, [sl]
	strh	r5, [r9]
	beq _a049B3C
	ldr	r0, [r4, #112]	@ 0x70
	cmp	r0, #0
	ble _a049B28
	mov	r0, r4
	bl _a04D014
	cmp	r0, #0
	beq _a049B28
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	mvn	r0, #52	@ 0x34
	b _a043A44
	mov	r0, r4
	ldr	r4, [r4]
	ldr	r0, [r0]
	cmp	r0, #0
	bne _a049AFC
	str	r5, [r6]
	bl _a04D344
	bl _a04D3F8
	cmp	r0, #0
	beq _a049B60
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	mvn	r0, #47	@ 0x2f
	b _a043A44
	bl _a04CD70
	cmp	r0, #0
	beq _a049B7C
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	mvn	r0, #49	@ 0x31
	b _a043A44
	bl _a04CF1C
	cmp	r0, #0
	beq _a049B98
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	mvn	r0, #48	@ 0x30
	b _a043A44
	bl _a04D110
	cmp	r0, #0
	beq _a049BB4
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	mvn	r0, #50	@ 0x32
	b _a043A44
	bl _a04D1D0
	cmp	r0, #0
	beq _a049BD0
	mov	r1, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	mvn	r0, #51	@ 0x33
	b _a043A44
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r1, #0
	mov	r0, r1
	b _a043A44

/* ---- f_049BE0 @ 0x049BE0 (56 B) ---- */
	.section .t049BE0,"ax",%progbits
	.global _f049BE0
_f049BE0:
	mov	r1, #0
	str	r1, [r0, #48]	@ 0x30
	strb	r1, [r0, #16]
	strh	r1, [r0, #4]
	strh	r1, [r0, #6]
	strh	r1, [r0, #8]
	strh	r1, [r0, #10]
	str	r1, [r0, #20]
	str	r1, [r0, #12]
	str	r1, [r0, #52]	@ 0x34
	strh	r1, [r0, #58]	@ 0x3a
	str	r1, [r0, #60]	@ 0x3c
	str	r1, [r0, #64]	@ 0x40
	bx	lr

/* ---- f_049C18 @ 0x049C18 (284 B) ---- */
	.section .t049C18,"ax",%progbits
	.global _f049C18
_f049C18:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #12
	bl _a0496E8
	cmp	r0, #0
	movne	r1, #0
	bne _a049CAC
	mov	r6, #2
	mov	r0, r4
	str	r6, [r4, #40]	@ 0x28
	bl _a049BE0
	mov	r0, #1
	mov	r3, #0
	str	r0, [sp]
	mov	r2, r3
	ldr	ip, [r4, #24]
	mov	r1, #7
	mov	r0, r4
	blx	ip
	movs	r5, r0
	beq _a049C78
	bl _a043A78
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}
	ldrsb	r0, [r4, #16]
	cmp	r0, #64	@ 0x40
	beq _a049CC0
	ldr	r1, [r4, #108]	@ 0x6c
	ldrh	r2, [r4, #4]
	mul	r1, r1, r2
	cmp	r1, #131072	@ 0x20000
	bls _a049CB8
	mov	r1, #0
	ldrb	r0, [r4, #104]	@ 0x68
	bic	r0, r0, #128	@ 0x80
	strb	r0, [r4, #104]	@ 0x68
	mvn	r0, #15
	bl _a043A44
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}
	cmp	r0, #32
	beq _a049CD8
	mov	r1, #0
	ldrb	r0, [r4, #104]	@ 0x68
	orr	r0, r0, #128	@ 0x80
	strb	r0, [r4, #104]	@ 0x68
	mov	r0, r5
	b _a049CAC
	ldr	r0, [r4, #60]	@ 0x3c
	cmn	r0, #1
	bne _a049D10
	bl _a04D35C
	movs	r7, r0
	beq _a049D28
	add	r2, sp, #4
	ldrsb	r0, [r4, #17]
	mov	r3, r7
	mov	r1, r2
	bl _a04A974
	mov	r5, r0
	mov	r0, r7
	bl _a04D390
	ldr	r0, [r4, #64]	@ 0x40
	cmn	r0, #1
	streq	r6, [r4, #64]	@ 0x40
	ldr	r0, [r4, #64]	@ 0x40
	str	r0, [r4, #40]	@ 0x28
	b _a049CC0
	mov	r1, #0
	mvn	r0, #30
	b _a049CAC

/* ---- f_049D34 @ 0x049D34 (132 B) ---- */
	.section .t049D34,"ax",%progbits
	.global _f049D34
_f049D34:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	beq _a049D54
	mov	r1, #0
	pop	{r3, r4, r5, lr}
	b _a043A44
	ldrb	r0, [r4, #104]	@ 0x68
	tst	r0, #1
	beq _a049D90
	mov	r0, #1
	str	r0, [sp]
	mov	r3, #0
	ldr	ip, [r4, #24]
	mov	r2, r3
	mov	r1, #8
	mov	r0, r4
	blx	ip
	cmp	r0, #0
	beq _a049DA0
	pop	{r3, r4, r5, lr}
	b _a043A78
	pop	{r3, r4, r5, lr}
	mov	r1, #0
	mvn	r0, #15
	b _a043A44
	ldrb	r1, [r4, #104]	@ 0x68
	bic	r1, r1, #128	@ 0x80
	strb	r1, [r4, #104]	@ 0x68
	mov	r1, #0
	pop	{r3, r4, r5, lr}
	b _a043A44

/* ---- f_049DB8 @ 0x049DB8 (188 B) ---- */
	.section .t049DB8,"ax",%progbits
	.global _f049DB8
_f049DB8:
	push	{r4, lr}
	movs	r4, r0
	beq _a049DF0
	ldrb	r0, [r4, #104]	@ 0x68
	tst	r0, #1
	beq _a049E00
	mov	r0, r4
	bl _a04D014
	cmp	r0, #0
	beq _a049E10
	mov	r1, #0
	pop	{r4, lr}
	mvn	r0, #52	@ 0x34
	b _a043A44
	pop	{r4, lr}
	mov	r1, #0
	mvn	r0, #12
	b _a043A44
	pop	{r4, lr}
	mov	r1, #0
	mvn	r0, #15
	b _a043A44
	ldr	r0, [pc, #76]	@ 0x49e64
	ldr	r2, [r0]
	cmp	r2, r4
	ldrne	r1, [r2]
	ldreq	r1, [r4]
	streq	r1, [r0]
	beq _a049E44
	cmp	r1, #0
	beq _a049E44
	cmp	r4, r1
	bne _a049E54
	ldr	r0, [r1]
	str	r0, [r2]
	mov	r1, #0
	pop	{r4, lr}
	mov	r0, r1
	b _a043A44
	mov	r2, r1
	ldr	r1, [r1]
	b _a049E2C
	addcs	r5, r3, ip, ror #3
	/* 49E64: strdcs	r5, [r3], ip */
	.word 0x208351FC
	/* 49E68: strdcs	r5, [r3], r0 */
	.word 0x208351F0
	/* 49E6C: strdcs	r5, [r3], r4 */
	.word 0x208351F4
	/* 49E70: strdcs	r5, [r3], r8 */
	.word 0x208351F8

/* ---- f_049E74 @ 0x049E74 (492 B) ---- */
	.section .t049E74,"ax",%progbits
	.global _f049E74
_f049E74:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldr	r0, [pc, #2232]	@ 0x4a73c
	sub	sp, sp, #64	@ 0x40
	mov	r6, r2
	mov	r5, r1
	ldr	r0, [r0]
	str	r0, [sp, #20]
	ldrsb	r0, [r4]
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	add	r1, sp, #20
	bl _a043B5C
	cmp	r0, #0
	bne _a049F3C
	ldr	r0, [sp, #20]
	bl _a043B94
	cmp	r0, #0
	bne _a049F3C
	ldr	r0, [sp, #20]
	mov	r7, #0
	add	r8, sp, #56	@ 0x38
	add	r4, r4, #2
	ldr	sl, [r0, #52]	@ 0x34
	ldrb	r0, [r0, #16]
	cmp	r0, #32
	beq _a049F58
	mov	r1, r6
	mov	r0, r4
	bl _a04648C
	movs	r4, r0
	beq _a049FCC
	ldrb	r0, [r6]
	cmp	r0, #0
	beq _a049FCC
	str	r7, [sp]
	ldr	r0, [sp, #20]
	mov	r3, #0
	add	r2, sp, #24
	mov	r1, r6
	str	r6, [sp, #8]
	str	r8, [sp, #4]
	bl _a04557C
	cmp	r0, #0
	beq _a049F44
	ldrb	r0, [r4]
	cmp	r0, #0
	mvnne	r0, #3
	bne _a049F3C
	mvn	r0, #2
	add	sp, sp, #64	@ 0x40
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	mov	sl, r0
	ldrb	r0, [r4]
	cmp	r0, #0
	addne	r9, sp, #60	@ 0x3c
	beq _a049FF8
	mov	r1, r6
	mov	r0, r4
	bl _a04648C
	movs	r4, r0
	beq _a049FCC
	ldrb	r0, [r6]
	cmp	r0, #0
	beq _a049FCC
	str	r7, [sp]
	ldr	r0, [sp, #20]
	add	r3, sp, #24
	mov	r2, r6
	mov	r1, sl
	strd	r8, [sp, #8]
	str	r6, [sp, #16]
	str	r7, [sp, #4]
	bl _a046410
	cmp	r0, #0
	beq _a049FD8
	ldrb	r1, [r4]
	cmp	r1, #0
	cmneq	r0, #4
	beq _a049F38
	add	sp, sp, #64	@ 0x40
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	sp, sp, #64	@ 0x40
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	mov	sl, r0
	ldrb	r0, [r4]
	cmp	r0, #0
	bne _a049F68
	mov	r2, #11
	add	r1, sp, #24
	mov	r0, r5
	bl _a04C36C
	ldrb	r0, [r5]
	cmp	r0, #5
	bne _a04A01C
	mov	r0, #229	@ 0xe5
	strb	r0, [r5]
	ldrb	r0, [sp, #35]	@ 0x23
	strb	r0, [r5, #11]
	add	r0, r5, #12
	ldrh	r2, [sp, #48]	@ 0x30
	ldrh	r1, [sp, #46]	@ 0x2e
	bl _a046814
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	str	r0, [r5, #48]	@ 0x30
	add	r0, sp, #52	@ 0x34
	bl _a04CB80
	str	r0, [r5, #52]	@ 0x34
	add	sp, sp, #64	@ 0x40
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_04A060 @ 0x04A060 (172 B) ---- */
	.section .t04A060,"ax",%progbits
	.global _f04A060
_f04A060:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r6, r1
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a04A09C
	cmp	r4, #0
	beq _a04A0A8
	cmp	r6, #0
	beq _a04A0B8
	mov	r0, r4
	bl _a046608
	cmp	r0, #0
	beq _a04A0C8
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	b _a043A44
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #0
	b _a043A44
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #12
	b _a043A44
	mov	r0, r4
	bl _a04C464
	add	r2, r0, #1
	movw	r0, #4108	@ 0x100c
	mov	r1, r4
	add	r0, r0, r5
	mov	r4, r0
	bl _a04C4CC
	mov	r0, r4
	bl _a04BFAC
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a049E74
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	b _a043A44

/* ---- f_04A10C @ 0x04A10C (76 B) ---- */
	.section .t04A10C,"ax",%progbits
	.global _f04A10C
_f04A10C:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	bl _a04D35C
	movs	r4, r0
	beq _a04A148
	mov	r2, r0
	mov	r1, r5
	mov	r0, r6
	bl _a04A060
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043A44

/* ---- f_04A158 @ 0x04A158 (48 B) ---- */
	.section .t04A158,"ax",%progbits
	.global _f04A158
_f04A158:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #60	@ 0x3c
	mov	r1, sp
	bl _a04A10C
	cmp	r0, #0
	bne _a04A180
	mov	r1, #0
	mov	r0, r1
	bl _a043A44
	ldrsb	r0, [sp, #11]
	add	sp, sp, #60	@ 0x3c
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04A188 @ 0x04A188 (8 B) ---- */
	.section .t04A188,"ax",%progbits
	.global _f04A188
_f04A188:
	mov	r3, r1
	add	r1, r0, #44	@ 0x2c

/* ---- f_04A190 @ 0x04A190 (24 B) ---- */
	.section .t04A190,"ax",%progbits
	.global _f04A190
_f04A190:
	push	{r4, lr}
	mov	r2, #4
	mov	r0, r3
	bl _a04C36C
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_04A1A8 @ 0x04A1A8 (100 B) ---- */
	.section .t04A1A8,"ax",%progbits
	.global _f04A1A8
_f04A1A8:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a04A1D0
	mov	r0, r4
	bl _a043ABC
	cmp	r0, #0
	beq _a04A1DC
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	b _a043A44
	cmp	r5, #0
	beq _a04A1FC
	mov	r1, r5
	mov	r0, r4
	bl _a04A188
	mov	r1, r4
	pop	{r4, r5, r6, lr}
	b _a043A44
	mov	r1, r4
	mvn	r0, #12
	pop	{r4, r5, r6, lr}
	b _a043A44

/* ---- f_04A20C @ 0x04A20C (4 B) ---- */
	.section .t04A20C,"ax",%progbits
	.global _f04A20C
_f04A20C:
	b _a04A1A8

/* ---- f_04A210 @ 0x04A210 (84 B) ---- */
	.section .t04A210,"ax",%progbits
	.global _f04A210
_f04A210:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r7, r0
	mov	r4, r3
	mov	r5, r2
	lsr	r1, r3, #9
	mov	r0, #8388608	@ 0x800000
	bl _a055148
	cmp	r7, r0
	bcc _a04A250
	mov	r1, r0
	mov	r0, r7
	bl _a055148
	str	r0, [r6]
	mul	r0, r1, r4
	b _a04A25C
	mov	r0, #0
	str	r0, [r6]
	mul	r0, r7, r4
	str	r0, [r5]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_04A264 @ 0x04A264 (288 B) ---- */
	.section .t04A264,"ax",%progbits
	.global _f04A264
_f04A264:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [pc, #1224]	@ 0x4a73c
	mov	r6, r2
	mov	r7, r1
	ldr	r4, [r0]
	mov	r0, r5
	bl _a04C5A0
	ldrsb	r1, [r4, #17]
	cmp	r0, r1
	beq _a04A2B0
	ldr	r4, [r4]
	cmp	r4, #0
	beq _a04A348
	mov	r0, r5
	bl _a04C5A0
	ldrsb	r1, [r4, #17]
	cmp	r0, r1
	bne _a04A290
	ldrsb	r0, [r4, #16]
	cmp	r0, #12
	beq _a04A350
	cmp	r0, #16
	beq _a04A370
	cmp	r0, #32
	mvnne	r0, #12
	bne _a04A344
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #12]
	lsr	r0, r0, #2
	mul	r5, r0, r1
	ldrh	r0, [r4, #10]
	ldr	r1, [r4, #108]	@ 0x6c
	mov	r8, r1
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r4, #8]
	ldr	r2, [r4, #12]
	ldrh	r1, [r4, #6]
	mla	r1, r2, r3, r1
	add	r0, r0, r1
	ldr	r1, [r4, #20]
	sub	r0, r1, r0
	ldrh	r1, [r4, #4]
	mov	r4, r1
	bl _a055148
	add	r1, r0, #2
	mov	r3, r8
	cmp	r1, r5
	mov	r2, r6
	movcc	r5, r1
	mov	r1, r7
	sub	r0, r5, #2
	mul	r0, r4, r0
	bl _a04A210
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	mvn	r0, #16
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #12]
	mul	r0, r0, r1
	ldr	r1, [pc, #988]	@ 0x4a740
	lsl	r0, r0, #1
	umull	r1, r0, r1, r0
	lsr	r5, r0, #1
	b _a04A2E0
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r4, #12]
	lsr	r0, r0, #1
	mul	r5, r0, r1
	b _a04A2E0

/* ---- f_04A384 @ 0x04A384 (156 B) ---- */
	.section .t04A384,"ax",%progbits
	.global _f04A384
_f04A384:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	ldr	r0, [pc, #936]	@ 0x4a73c
	mov	r4, r2
	mov	r5, r1
	ldr	r0, [r0]
	str	r0, [sp]
	bl _a0496E8
	cmp	r0, #0
	bne _a04A3F4
	cmp	r5, #0
	cmpne	r4, #0
	beq _a04A3D8
	mov	r0, r6
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	mov	r1, sp
	bl _a043B5C
	cmp	r0, #0
	beq _a04A3E4
	b _a04A3F4
	mov	r1, #0
	mvn	r0, #12
	b _a04A418
	ldr	r0, [sp]
	bl _a043B94
	cmp	r0, #0
	beq _a04A400
	mov	r1, #0
	bl _a043A44
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r0, r6
	bl _a04C5A0
	mov	r2, r4
	mov	r1, r5
	bl _a04A264
	mov	r1, #0
	bl _a043A44
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_04A420 @ 0x04A420 (4 B) ---- */
	.section .t04A420,"ax",%progbits
	.global _f04A420
_f04A420:
	b _a04A384

/* ---- f_04A424 @ 0x04A424 (436 B) ---- */
	.section .t04A424,"ax",%progbits
	.global _f04A424
_f04A424:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	sub	sp, sp, #20
	mov	r8, #0
	mov	r5, r8
	mov	fp, r8
	str	r8, [sp]
	mov	r7, r8
	str	r8, [sp, #4]
	ldrh	r9, [r4, #4]
	ldr	r0, [sp, #72]	@ 0x48
	ldr	r1, [r4, #108]	@ 0x6c
	cmp	r0, #0
	beq _a04A488
	ldr	r0, [r4, #60]	@ 0x3c
	cmn	r0, #1
	beq _a04A488
	ldr	r2, [sp, #28]
	mul	r0, r0, r9
	mov	r3, r1
	ldr	r1, [sp, #24]
	bl _a04A210
	mov	r0, #0
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r6, [r4, #12]
	lsr	r0, r1, #2
	mul	sl, r0, r6
	ldrh	r0, [r4, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r2, [r4, #8]
	ldrh	r1, [r4, #6]
	mla	r1, r6, r2, r1
	add	r0, r0, r1
	ldr	r1, [r4, #20]
	sub	r0, r1, r0
	mov	r1, r9
	bl _a055148
	add	r1, r0, #2
	mvn	r0, #0
	cmp	r1, sl
	mov	r6, #2
	movcc	sl, r1
	str	r0, [sp, #8]
	cmp	sl, #2
	bls _a04A5A8
	ldr	r0, [r4, #108]	@ 0x6c
	lsr	r1, r0, #2
	mov	r0, r6
	bl _a055148
	mov	r9, r0
	lsl	r0, r1, #2
	ldr	r1, [sp, #8]
	str	r0, [sp, #12]
	mov	r0, r9
	cmp	r1, r9
	beq _a04A52C
	ldr	r3, [sp, #32]
	mov	r1, r0
	add	r2, sp, #4
	mov	r0, r4
	bl _a0483E0
	cmp	r0, #0
	streq	r9, [sp, #8]
	bne _a04A480
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq _a04A588
	ldr	r1, [sp, #12]
	add	r0, r0, r1
	bl _a04CB80
	cmp	r0, #0
	beq _a04A594
	cmp	r5, fp
	bls _a04A55C
	mov	fp, r5
	str	r7, [sp]
	mov	r5, #0
	add	r6, r6, #1
	cmp	r6, sl
	bcc _a04A4E0
	cmp	r5, fp
	bcs _a04A5A8
	ldr	r0, [sp]
	str	r0, [r4, #64]	@ 0x40
	ldr	r0, [sp]
	str	r0, [r4, #40]	@ 0x28
	b _a04A5B0
	add	sp, sp, #36	@ 0x24
	mvn	r0, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r5, #0
	add	r5, r5, #1
	moveq	r7, r6
	add	r8, r8, #1
	b _a04A560
	str	r7, [r4, #64]	@ 0x40
	str	r7, [r4, #40]	@ 0x28
	str	r8, [r4, #60]	@ 0x3c
	ldrh	r0, [r4, #4]
	ldr	r3, [r4, #108]	@ 0x6c
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #28]
	mul	r0, r0, r8
	bl _a04A210
	add	sp, sp, #36	@ 0x24
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_04A5D8 @ 0x04A5D8 (84 B) ---- */
	.section .t04A5D8,"ax",%progbits
	.global _f04A5D8
_f04A5D8:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r3
	mov	r7, r2
	mov	r8, r1
	ldr	r4, [sp, #32]
	mov	r5, r0
	bl _a04CDB0
	cmp	r0, #0
	mvnne	r0, #33	@ 0x21
	bne _a04A628
	mov	r3, r6
	mov	r2, r7
	mov	r1, r8
	mov	r0, r5
	str	r4, [sp]
	bl _a04A424
	mov	r4, r0
	mov	r0, r5
	bl _a04CE54
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_04A62C @ 0x04A62C (280 B) ---- */
	.section .t04A62C,"ax",%progbits
	.global _f04A62C
_f04A62C:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, #0
	sub	sp, sp, #4
	mov	r4, r0
	mov	fp, r8
	str	r8, [sp]
	ldr	r1, [r0, #108]	@ 0x6c
	ldr	r5, [r4, #12]
	lsr	r0, r1, #1
	mul	r7, r0, r5
	ldrh	r0, [r4, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r2, [r4, #8]
	ldrh	r1, [r4, #6]
	mla	r1, r5, r2, r1
	add	r0, r0, r1
	ldr	r1, [r4, #20]
	sub	r0, r1, r0
	ldrh	r1, [r4, #4]
	bl _a055148
	add	r1, r0, #2
	mov	r5, #2
	cmp	r1, r7
	mvn	r9, #0
	movcc	r7, r1
	cmp	r7, #2
	bls _a04A704
	ldr	r0, [r4, #108]	@ 0x6c
	lsr	r1, r0, #1
	mov	r0, r5
	bl _a055148
	mov	r6, r0
	lsl	sl, r1, #1
	cmp	r9, r6
	beq _a04A6DC
	ldr	r3, [sp, #16]
	mov	r1, r0
	mov	r2, sp
	mov	r0, r4
	bl _a0483E0
	cmp	r0, #0
	moveq	r9, r6
	bne _a04A728
	ldr	r0, [sp]
	cmp	r0, #0
	beq _a04A730
	add	r0, r0, sl
	bl _a04CB44
	cmp	r0, #0
	add	r5, r5, #1
	addeq	r8, r8, #1
	cmp	r5, r7
	bcc _a04A69C
	ldr	r0, [sp, #8]
	str	fp, [r0]
	ldrh	r0, [r4, #4]
	ldr	r1, [r4, #108]	@ 0x6c
	mul	r0, r0, r1
	mul	r1, r0, r8
	ldr	r0, [sp, #12]
	str	r1, [r0]
	mov	r0, #0
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	sp, sp, #20
	mvn	r0, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 4A73C: strdcs	r5, [r3], ip */
	.word 0x208351FC
	/* 4A740: bge	0xfeaf51f4 */
	.word 0xAAAAAAAB

/* ---- f_04A744 @ 0x04A744 (76 B) ---- */
	.section .t04A744,"ax",%progbits
	.global _f04A744
_f04A744:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r3
	mov	r6, r2
	mov	r7, r1
	mov	r4, r0
	bl _a04CDB0
	cmp	r0, #0
	mvnne	r0, #33	@ 0x21
	bne _a04A78C
	mov	r3, r5
	mov	r2, r6
	mov	r1, r7
	mov	r0, r4
	bl _a04A62C
	mov	r5, r0
	mov	r0, r4
	bl _a04CE54
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_04A790 @ 0x04A790 (408 B) ---- */
	.section .t04A790,"ax",%progbits
	.global _f04A790
_f04A790:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	sub	sp, sp, #12
	mov	r0, #0
	mov	sl, r0
	ldr	r2, [pc, #-108]	@ 0x4a740
	str	r0, [sp]
	ldr	r1, [r4, #108]	@ 0x6c
	ldr	r5, [r4, #12]
	mul	r0, r1, r5
	lsl	r0, r0, #1
	umull	r2, r0, r2, r0
	ubfx	r9, r0, #1, #16
	ldrh	r0, [r4, #10]
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r2, [r4, #8]
	ldrh	r1, [r4, #6]
	mla	r1, r5, r2, r1
	add	r0, r0, r1
	ldr	r1, [r4, #20]
	sub	r0, r1, r0
	ldrh	r1, [r4, #4]
	bl _a055148
	add	r0, r0, #2
	mov	r5, #2
	mvn	r8, #0
	uxth	r1, r0
	cmp	r1, r9
	uxthcc	r9, r0
	cmp	r9, #2
	bls _a04A8EC
	ldr	r6, [r4, #108]	@ 0x6c
	add	r0, r5, r5, lsl #1
	mov	fp, r0
	lsl	r1, r6, #1
	bl _a055148
	mov	r7, r0
	cmp	r8, r7
	mul	r0, r6, r7
	rsb	r6, r0, fp, lsr #1
	mov	r0, r7
	beq _a04A85C
	ldr	r3, [sp, #24]
	mov	r1, r0
	mov	r2, sp
	mov	r0, r4
	bl _a0483E0
	cmp	r0, #0
	moveq	r8, r7
	bne _a04A914
	ldr	r0, [sp]
	cmp	r0, #0
	beq _a04A91C
	ldrb	r0, [r0, r6]
	strb	r0, [sp, #4]
	ldr	r0, [r4, #108]	@ 0x6c
	sub	r0, r0, #1
	cmp	r0, r6
	bne _a04A8A4
	ldr	r3, [sp, #24]
	add	r1, r7, #1
	mvn	r6, #0
	mov	r8, r1
	mov	r2, sp
	mov	r0, r4
	bl _a0483E0
	cmp	r0, #0
	bne _a04A914
	ldr	r0, [sp]
	add	r0, r0, r6
	ldrb	r0, [r0, #1]
	strb	r0, [sp, #5]
	add	r0, sp, #4
	bl _a04CB44
	tst	r5, #1
	movw	r1, #4087	@ 0xff7
	lsrne	r0, r0, #4
	bic	r0, r0, #61440	@ 0xf000
	cmp	r0, r1
	orrcs	r0, r0, #61440	@ 0xf000
	cmp	r0, #0
	add	r0, r5, #1
	addeq	sl, sl, #1
	uxth	r5, r0
	cmp	r5, r9
	bcc _a04A810
	ldr	r1, [sp, #16]
	mov	r0, #0
	str	r0, [r1]
	ldrh	r0, [r4, #4]
	ldr	r1, [r4, #108]	@ 0x6c
	mul	r0, r0, r1
	mul	r1, r0, sl
	ldr	r0, [sp, #20]
	str	r1, [r0]
	mov	r0, #0
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	sp, sp, #28
	mvn	r0, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_04A928 @ 0x04A928 (76 B) ---- */
	.section .t04A928,"ax",%progbits
	.global _f04A928
_f04A928:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r3
	mov	r6, r2
	mov	r7, r1
	mov	r4, r0
	bl _a04CDB0
	cmp	r0, #0
	mvnne	r0, #33	@ 0x21
	bne _a04A970
	mov	r3, r5
	mov	r2, r6
	mov	r1, r7
	mov	r0, r4
	bl _a04A790
	mov	r5, r0
	mov	r0, r4
	bl _a04CE54
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_04A974 @ 0x04A974 (172 B) ---- */
	.section .t04A974,"ax",%progbits
	.global _f04A974
_f04A974:
	push	{r4, r5, r6, lr}
	mov	r6, r1
	ldr	r1, [pc, #-584]	@ 0x4a73c
	sub	sp, sp, #8
	mov	r4, r3
	mov	r5, r2
	ldr	r1, [r1]
	str	r1, [sp, #4]
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	add	r1, sp, #4
	bl _a043B5C
	cmp	r0, #0
	bne _a04A9E8
	ldr	r0, [sp, #4]
	ldrsb	ip, [r0, #16]
	cmp	ip, #12
	beq _a04A9F0
	cmp	ip, #16
	beq _a04AA08
	cmp	ip, #32
	mvnne	r0, #12
	bne _a04A9E8
	mov	r1, #1
	mov	r3, r4
	str	r1, [sp]
	mov	r2, r5
	mov	r1, r6
	bl _a04A5D8
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
	mov	r3, r4
	mov	r2, r5
	mov	r1, r6
	bl _a04A928
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
	mov	r3, r4
	mov	r2, r5
	mov	r1, r6
	bl _a04A744
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}

/* ---- f_04AA20 @ 0x04AA20 (164 B) ---- */
	.section .t04AA20,"ax",%progbits
	.global _f04AA20
_f04AA20:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	ldr	r0, [pc, #-756]	@ 0x4a73c
	mov	r6, r3
	mov	r4, r2
	mov	r5, r1
	ldr	r0, [r0]
	str	r0, [sp]
	bl _a0496E8
	cmp	r0, #0
	bne _a04AA94
	cmp	r5, #0
	cmpne	r4, #0
	beq _a04AA78
	mov	r0, r7
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	mov	r1, sp
	bl _a043B5C
	cmp	r0, #0
	beq _a04AA84
	b _a04AA94
	mov	r1, #0
	mvn	r0, #12
	b _a04AABC
	ldr	r0, [sp]
	bl _a043B94
	cmp	r0, #0
	beq _a04AAA0
	mov	r1, #0
	bl _a043A44
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r0, r7
	bl _a04C5A0
	mov	r3, r6
	mov	r2, r4
	mov	r1, r5
	bl _a04A974
	mov	r1, #0
	bl _a043A44
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_04AAC4 @ 0x04AAC4 (84 B) ---- */
	.section .t04AAC4,"ax",%progbits
	.global _f04AAC4
_f04AAC4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	mov	r6, r1
	mov	r7, r0
	bl _a04D35C
	movs	r4, r0
	beq _a04AB08
	mov	r3, r0
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl _a04AA20
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043A44

/* ---- f_04AB18 @ 0x04AB18 (104 B) ---- */
	.section .t04AB18,"ax",%progbits
	.global _f04AB18
_f04AB18:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	mov	r6, r2
	mov	r8, r1
	ldr	r4, [sp, #24]
	mov	r5, r0
	mov	r2, #32
	mov	r1, #0
	ldr	r3, [r4, #108]	@ 0x6c
	bl _a04C38C
	mov	r2, #11
	mov	r1, r8
	mov	r0, r5
	bl _a04C36C
	strb	r6, [r5, #11]
	mov	r2, #7
	mov	r1, #0
	mov	r0, r5
	bl _a0466E8
	ldrsb	r2, [r4, #16]
	mov	r1, r7
	mov	r0, r5
	bl _a0467CC
	mov	r0, #0
	str	r0, [r5, #28]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_04AB80 @ 0x04AB80 (300 B) ---- */
	.section .t04AB80,"ax",%progbits
	.global _f04AB80
_f04AB80:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r3
	sub	sp, sp, #52	@ 0x34
	mov	r9, r2
	mov	r8, r1
	mov	r5, r0
	bl _a043BC4
	mov	r7, r0
	movw	r0, #3084	@ 0xc0c
	mov	r3, #512	@ 0x200
	add	r6, r4, r0
	mov	r2, r3
	mov	r1, #0
	mov	r0, r6
	bl _a04C38C
	ldr	r3, [r5, #108]	@ 0x6c
	mov	r2, #11
	mov	r1, #32
	add	r0, sp, #40	@ 0x28
	bl _a04C38C
	mov	r4, #46	@ 0x2e
	mov	r3, r8
	strb	r4, [sp, #40]	@ 0x28
	mov	r2, #16
	add	r1, sp, #40	@ 0x28
	add	r0, sp, #8
	str	r5, [sp]
	bl _a04AB18
	add	r8, r6, #32
	mov	r2, #32
	add	r1, sp, #8
	mov	r0, r6
	bl _a04C408
	strb	r4, [sp, #41]	@ 0x29
	mov	r3, r9
	mov	r2, #16
	add	r1, sp, #40	@ 0x28
	add	r0, sp, #8
	str	r5, [sp]
	bl _a04AB18
	mov	r2, #32
	add	r1, sp, #8
	mov	r0, r8
	bl _a04C408
	mov	r3, #1
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl _a043D04
	cmp	r0, #0
	bne _a04ACA4
	mov	r3, #512	@ 0x200
	mov	r2, r3
	mov	r1, #0
	mov	r0, r6
	bl _a04C38C
	ldrh	r0, [r5, #4]
	mov	r4, #1
	cmp	r0, #1
	bls _a04ACA0
	add	r1, r7, r4
	mov	r3, #1
	mov	r2, r6
	mov	r0, r5
	bl _a043D04
	cmp	r0, #0
	bne _a04ACA4
	add	r0, r4, #1
	uxth	r4, r0
	ldrh	r0, [r5, #4]
	cmp	r0, r4
	bhi _a04AC70
	mov	r0, #0
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_04ACAC @ 0x04ACAC (956 B) ---- */
	.section .t04ACAC,"ax",%progbits
	.global _f04ACAC
_f04ACAC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r0
	ldr	r0, [pc, #2020]	@ 0x4b4a0
	sub	sp, sp, #72	@ 0x48
	mov	r4, r1
	mov	r6, #0
	ldr	r0, [r0]
	str	r0, [sp, #20]
	ldrsb	r0, [r5]
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	add	r1, sp, #20
	bl _a043B5C
	cmp	r0, #0
	bne _a04AE3C
	ldr	r0, [sp, #20]
	bl _a043B94
	cmp	r0, #0
	bne _a04AE3C
	ldr	r0, [sp, #20]
	bl _a043BB4
	cmp	r0, #0
	bne _a04AE3C
	ldr	r0, [sp, #20]
	mov	r9, #0
	add	r8, sp, #64	@ 0x40
	add	r5, r5, #2
	ldr	r7, [r0, #52]	@ 0x34
	ldrb	r0, [r0, #16]
	cmp	r0, #32
	beq _a04ADB4
	mov	r1, r4
	mov	r0, r5
	bl _a04648C
	movs	r5, r0
	beq _a04AE44
	ldrb	r0, [r4]
	cmp	r0, #0
	beq _a04AE44
	str	r9, [sp]
	ldr	r0, [sp, #20]
	mov	r3, #0
	add	r2, sp, #24
	mov	r1, r4
	str	r4, [sp, #8]
	str	r8, [sp, #4]
	bl _a04557C
	ldrb	r1, [r5]
	cmp	r1, #0
	beq _a04AD80
	cmp	r0, #0
	beq _a04AD8C
	b _a04AE38
	cmp	r0, #0
	bne _a04ADA0
	b _a04AED4
	ldrsb	r0, [sp, #35]	@ 0x23
	mov	r1, #16
	bl _a046934
	cmp	r0, #0
	bne _a04AE38
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	mov	r7, r0
	add	sl, sp, #68	@ 0x44
	ldrb	r0, [r5]
	cmp	r0, #0
	beq _a04AE78
	mov	r1, r4
	mov	r0, r5
	bl _a04648C
	movs	r5, r0
	beq _a04AE44
	ldrb	r0, [r4]
	cmp	r0, #0
	beq _a04AE44
	str	r9, [sp]
	ldr	r0, [sp, #20]
	mov	r6, r7
	add	r3, sp, #24
	mov	r2, r4
	mov	r1, r6
	str	r4, [sp, #16]
	str	r8, [sp, #8]
	str	sl, [sp, #12]
	str	r9, [sp, #4]
	bl _a046410
	ldrb	r1, [r5]
	cmp	r1, #0
	beq _a04AE50
	cmp	r0, #0
	bne _a04AE3C
	mov	r1, #16
	ldrsb	r0, [sp, #35]	@ 0x23
	bl _a046934
	cmp	r0, #0
	beq _a04AE58
	mvn	r0, #3
	add	sp, sp, #72	@ 0x48
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	sp, sp, #72	@ 0x48
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	cmp	r0, #0
	beq _a04AED4
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	mov	r7, r0
	ldrb	r0, [r5]
	cmp	r0, #0
	bne _a04ADC4
	ldr	r0, [sp, #20]
	mov	r2, #32
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, sp, #24
	bl _a04C38C
	ldr	r0, [sp, #20]
	mov	r3, r4
	add	r2, sp, #56	@ 0x38
	mov	r1, #0
	bl _a049030
	cmp	r0, #0
	bne _a04AE3C
	ldr	r1, [sp, #56]	@ 0x38
	cmp	r1, #0
	mvneq	r0, #10
	beq _a04AE3C
	ldr	r0, [sp, #20]
	mov	r7, r6
	ldrb	r2, [r0, #16]
	cmp	r2, #32
	beq _a04AEE0
	b _a04AEEC
	add	sp, sp, #72	@ 0x48
	mvn	r0, #1
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r2, [r0, #52]	@ 0x34
	cmp	r2, r6
	moveq	r6, #0
	mov	r3, r4
	mov	r2, r6
	bl _a04AB80
	movs	r5, r0
	mov	r6, #119	@ 0x77
	beq _a04AF68
	str	r6, [sp]
	ldr	r2, [sp, #56]	@ 0x38
	mov	r3, #0
	ldr	r0, [sp, #20]
	add	r1, sp, #60	@ 0x3c
	str	r4, [sp, #4]
	bl _a048A10
	cmp	r0, #0
	bne _a04AE3C
	ldr	r0, [sp, #20]
	ldr	r1, [r0, #88]	@ 0x58
	cmp	r1, #0
	beq _a04AF48
	ldr	r2, [r0, #96]	@ 0x60
	ldr	r1, [sp, #56]	@ 0x38
	cmp	r2, r1
	/* 4AF44: blhi	0x488e0 */
	.word 0x8BFFF665
	ldr	r0, [sp, #20]
	ldrb	r1, [r0, #16]
	cmp	r1, #32
	bne _a04B048
	ldr	r1, [r0, #60]	@ 0x3c
	add	r1, r1, #1
	str	r1, [r0, #60]	@ 0x3c
	b _a04B048
	ldr	r0, [sp, #20]
	ldr	r1, [sp, #56]	@ 0x38
	ldrsb	r2, [r0, #16]
	add	r0, sp, #24
	bl _a0467CC
	mov	r0, #16
	mov	r2, #7
	strb	r0, [sp, #35]	@ 0x23
	mov	r1, #0
	add	r0, sp, #24
	bl _a0466E8
	cmp	r7, #0
	beq _a04AFCC
	mov	r0, #1
	str	r0, [sp]
	add	r3, sp, #24
	ldr	r0, [sp, #20]
	mov	r2, r4
	mov	r1, r7
	str	r9, [sp, #4]
	str	r4, [sp, #16]
	str	r8, [sp, #8]
	str	sl, [sp, #12]
	bl _a046410
	b _a04AFEC
	str	r9, [sp]
	mov	r3, #1
	ldr	r0, [sp, #20]
	add	r2, sp, #24
	mov	r1, r4
	str	r4, [sp, #8]
	str	r8, [sp, #4]
	bl _a04557C
	movs	r5, r0
	beq _a04B054
	str	r6, [sp]
	ldr	r2, [sp, #56]	@ 0x38
	mov	r3, #0
	ldr	r0, [sp, #20]
	add	r1, sp, #60	@ 0x3c
	str	r4, [sp, #4]
	bl _a048A10
	cmp	r0, #0
	bne _a04AE3C
	ldr	r0, [sp, #20]
	ldr	r1, [r0, #88]	@ 0x58
	cmp	r1, #0
	beq _a04B038
	ldr	r2, [r0, #96]	@ 0x60
	ldr	r1, [sp, #56]	@ 0x38
	cmp	r2, r1
	/* 4B034: blhi	0x488e0 */
	.word 0x8BFFF629
	ldr	r0, [sp, #20]
	ldrb	r1, [r0, #16]
	cmp	r1, #32
	beq _a04AF58
	add	sp, sp, #72	@ 0x48
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [sp, #20]
	mov	r1, r4
	bl _a0492E8
	add	sp, sp, #72	@ 0x48
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_04B068 @ 0x04B068 (200 B) ---- */
	.section .t04B068,"ax",%progbits
	.global _f04B068
_f04B068:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [pc, #1064]	@ 0x4b4a0
	mov	r5, r1
	ldr	r0, [r0]
	str	r0, [sp]
	bl _a0496E8
	cmp	r0, #0
	bne _a04B110
	cmp	r4, #0
	beq _a04B0A8
	mov	r0, r4
	bl _a046608
	cmp	r0, #0
	beq _a04B0B4
	b _a04B110
	mov	r1, #0
	mvn	r0, #0
	b _a04B128
	mov	r0, r4
	bl _a04C464
	add	r2, r0, #1
	movw	r0, #4108	@ 0x100c
	mov	r1, r4
	add	r0, r0, r5
	mov	r4, r0
	bl _a04C4CC
	mov	r0, r4
	bl _a04BFAC
	movw	r0, #4108	@ 0x100c
	ldrsb	r0, [r0, r5]
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	mov	r1, sp
	bl _a043B5C
	cmp	r0, #0
	bne _a04B110
	mov	r1, r5
	mov	r0, r4
	bl _a04ACAC
	cmp	r0, #0
	beq _a04B11C
	mov	r1, #0
	bl _a043A44
	pop	{r3, r4, r5, pc}
	ldr	r0, [sp]
	bl _a0438CC
	mov	r1, #0
	bl _a043A44
	pop	{r3, r4, r5, pc}

/* ---- f_04B130 @ 0x04B130 (68 B) ---- */
	.section .t04B130,"ax",%progbits
	.global _f04B130
_f04B130:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl _a04D35C
	movs	r4, r0
	beq _a04B164
	mov	r1, r0
	mov	r0, r5
	bl _a04B068
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043A44

/* ---- f_04B174 @ 0x04B174 (824 B) ---- */
	.section .t04B174,"ax",%progbits
	.global _f04B174
_f04B174:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldr	r0, [pc, #796]	@ 0x4b4a0
	sub	sp, sp, #68	@ 0x44
	mov	r4, r1
	mov	r1, #0
	mov	r6, r2
	ldr	r0, [r0]
	str	r0, [sp, #20]
	mov	r0, r1
	bl _a043AA0
	bl _a04D138
	cmp	r0, #0
	beq _a04B1C0
	mov	r1, #0
	mvn	r0, #42	@ 0x2a
	bl _a043AA0
	add	sp, sp, #68	@ 0x44
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r4, #0
	bne _a04B218
	mov	r0, #0
	ldr	r1, [pc, #720]	@ 0x4b4a4
	ldr	r4, [r1]
	ldr	r1, [pc, #716]	@ 0x4b4a8
	ldrsh	r1, [r1]
	cmp	r1, #0
	ble _a04B200
	ldrb	r2, [r4, #4]
	cmp	r2, #0
	beq _a04B200
	add	r0, r0, #1
	cmp	r0, r1
	add	r4, r4, #588	@ 0x24c
	blt _a04B1E4
	cmp	r0, r1
	bne _a04B218
	bl _a04D164
	mov	r1, #0
	mvn	r0, #14
	b _a04B290
	mov	r0, #255	@ 0xff
	strb	r0, [r4, #4]
	bl _a04D164
	ldr	r0, [sp, #20]
	mov	r2, #32
	mov	r1, #0
	ldr	r3, [r0, #108]	@ 0x6c
	add	r0, sp, #24
	bl _a04C38C
	ldr	r1, [sp, #20]
	mov	r7, #0
	cmp	r1, #0
	beq _a04B284
	mov	r8, #1
	ldrsb	r0, [r5]
	cmp	r0, #47	@ 0x2f
	cmpne	r0, #92	@ 0x5c
	beq _a04B29C
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	add	r1, sp, #20
	bl _a043B5C
	cmp	r0, #0
	beq _a04B2B4
	mov	r1, #0
	strb	r7, [r4, #4]
	b _a04B290
	strb	r7, [r4, #4]
	mov	r1, #0
	mvn	r0, #16
	bl _a043AA0
	add	sp, sp, #68	@ 0x44
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	strb	r8, [r4, #4]
	mov	r0, #0
	strb	r7, [r4, #5]
	str	r1, [r4]
	mov	r1, r4
	b _a04B290
	ldr	r0, [sp, #20]
	bl _a043B94
	cmp	r0, #0
	bne _a04B278
	mov	r0, r5
	bl _a04C464
	cmp	r0, #3
	bhi _a04B334
	strb	r8, [r4, #4]
	strh	r7, [r4, #6]
	ldr	r0, [sp, #20]
	str	r0, [r4]
	ldr	r0, [sp, #20]
	ldr	r1, [r0, #52]	@ 0x34
	str	r1, [r4, #8]
	strb	r8, [r4, #5]
	ldrb	r2, [r0, #16]
	cmp	r2, #32
	beq _a04B320
	ldr	r2, [r0, #12]
	ldrh	r1, [r0, #6]
	ldrh	r0, [r0, #8]
	mla	r0, r2, r0, r1
	mov	r1, r4
	str	r0, [r4, #12]
	mov	r0, #0
	b _a04B290
	bl _a043BC4
	str	r0, [r4, #12]
	mov	r1, r4
	mov	r0, #0
	b _a04B290
	ldr	r0, [sp, #20]
	add	r9, sp, #60	@ 0x3c
	add	r5, r5, #2
	ldr	fp, [r0, #52]	@ 0x34
	ldrb	r0, [r0, #16]
	cmp	r0, #32
	beq _a04B3C0
	mov	r1, r6
	mov	r0, r5
	bl _a04648C
	movs	r5, r0
	beq _a04B39C
	ldrb	r0, [r6]
	cmp	r0, #0
	beq _a04B39C
	str	r7, [sp]
	ldr	r0, [sp, #20]
	mov	r3, #0
	add	r2, sp, #24
	mov	r1, r6
	str	r6, [sp, #8]
	str	r9, [sp, #4]
	bl _a045034
	cmp	r0, #0
	beq _a04B3AC
	b _a04B490
	strb	r7, [r4, #4]
	mov	r1, #0
	mvn	r0, #0
	b _a04B290
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	mov	fp, r0
	ldrb	r0, [r5]
	cmp	r0, #0
	addne	sl, sp, #56	@ 0x38
	beq _a04B440
	mov	r1, r6
	mov	r0, r5
	bl _a04648C
	movs	r5, r0
	beq _a04B39C
	ldrb	r0, [r6]
	cmp	r0, #0
	beq _a04B39C
	str	r7, [sp]
	ldr	r0, [sp, #20]
	add	r3, sp, #24
	mov	r2, r6
	mov	r1, fp
	str	r6, [sp, #16]
	str	r7, [sp, #4]
	str	r9, [sp, #8]
	str	sl, [sp, #12]
	bl _a045B04
	cmp	r0, #0
	bne _a04B490
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	mov	fp, r0
	ldrb	r0, [r5]
	cmp	r0, #0
	bne _a04B3D0
	ldr	r0, [sp, #20]
	ldrsb	r1, [r0, #16]
	add	r0, sp, #24
	bl _a045AC8
	ldrb	r1, [sp, #35]	@ 0x23
	tst	r1, #16
	beq _a04B490
	mov	r1, r0
	strb	r8, [r4, #5]
	strb	r8, [r4, #4]
	str	r0, [r4, #8]
	ldr	r0, [sp, #20]
	bl _a043BC4
	str	r0, [r4, #12]
	strh	r7, [r4, #6]
	ldr	r0, [sp, #20]
	str	r0, [r4]
	add	sp, sp, #68	@ 0x44
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	strb	r7, [r4, #4]
	mov	r1, #0
	mvn	r0, #3
	b _a04B290
	/* 4B4A0: strdcs	r5, [r3], ip */
	.word 0x208351FC
	/* 4B4A4: strdcs	r5, [r3], r4 */
	.word 0x208351F4
	/* 4B4A8: strdcs	r5, [r3], r8 */
	.word 0x208351F8

/* ---- f_04B4AC @ 0x04B4AC (180 B) ---- */
	.section .t04B4AC,"ax",%progbits
	.global _f04B4AC
_f04B4AC:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #-28]	@ 0x4b4a0
	mov	r5, r2
	mov	r6, r1
	ldr	r0, [r0]
	str	r0, [sp]
	ldrsb	r0, [r4]
	cmp	r0, #47	@ 0x2f
	cmpne	r0, #92	@ 0x5c
	beq _a04B4FC
	bl _a04C5A0
	and	r0, r0, #255	@ 0xff
	mov	r1, sp
	bl _a043B5C
	cmp	r0, #0
	movne	r1, #0
	beq _a04B514
	bl _a043AA0
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r0, r4
	bl _a04B174
	mov	r4, r0
	bl _a04CBA0
	mov	r1, r4
	b _a04B4F4
	ldr	r0, [sp]
	bl _a04CC04
	cmp	r0, #0
	beq _a04B530
	mov	r1, #0
	mvn	r0, #36	@ 0x24
	b _a04B4F4
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a04B174
	mov	r4, r0
	bl _a04CBA0
	mov	r5, r0
	ldr	r0, [sp]
	bl _a04CCA8
	mov	r1, r4
	mov	r0, r5
	b _a04B4F4

/* ---- f_04B560 @ 0x04B560 (244 B) ---- */
	.section .t04B560,"ax",%progbits
	.global _f04B560
_f04B560:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a04B5D8
	cmp	r4, #0
	beq _a04B630
	mov	r0, r4
	bl _a04C464
	add	r2, r0, #1
	movw	r0, #4108	@ 0x100c
	mov	r1, r4
	add	r0, r0, r5
	mov	r4, r0
	bl _a04C4CC
	mov	r0, r4
	bl _a04BFAC
	mov	r0, r4
	bl _a04C464
	mov	r1, r0
	add	r0, r5, #4096	@ 0x1000
	cmp	r1, #1
	beq _a04B5E4
	cmp	r1, #2
	beq _a04B5F8
	mov	r0, r4
	bl _a046608
	cmp	r0, #0
	beq _a04B640
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	b _a043AA0
	ldrsb	r0, [r0, #12]
	cmp	r0, #47	@ 0x2f
	cmpne	r0, #92	@ 0x5c
	bne _a04B614
	b _a04B640
	ldrsb	r1, [r0, #12]
	sub	r2, r1, #65	@ 0x41
	cmp	r2, #26
	bcc _a04B624
	sub	r1, r1, #97	@ 0x61
	cmp	r1, #26
	bcc _a04B624
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	mvn	r0, #11
	b _a043AA0
	ldrb	r0, [r0, #13]
	cmp	r0, #58	@ 0x3a
	beq _a04B640
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	mvn	r0, #0
	b _a043AA0
	mov	r2, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	b _a04B4AC

/* ---- f_04B654 @ 0x04B654 (68 B) ---- */
	.section .t04B654,"ax",%progbits
	.global _f04B654
_f04B654:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl _a04D35C
	movs	r4, r0
	beq _a04B688
	mov	r1, r0
	mov	r0, r5
	bl _a04B560
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043AA0

/* ---- f_04B698 @ 0x04B698 (32 B) ---- */
	.section .t04B698,"ax",%progbits
	.global _f04B698
_f04B698:
	ldrb	r1, [r0, #4]
	cmp	r1, #0
	mvneq	r0, #12
	beq _a04B6B4
	mov	r1, #0
	strb	r1, [r0, #4]
	mov	r0, r1
	bx	lr

/* ---- f_04B6B8 @ 0x04B6B8 (68 B) ---- */
	.section .t04B6B8,"ax",%progbits
	.global _f04B6B8
_f04B6B8:
	push	{r4, lr}
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a04B6DC
	mov	r0, r4
	bl _a043ADC
	cmp	r0, #0
	beq _a04B6E8
	mov	r1, #0
	pop	{r4, lr}
	b _a043A44
	mov	r0, r4
	bl _a04B698
	pop	{r4, lr}
	mov	r1, #0
	b _a043A44

/* ---- f_04B6FC @ 0x04B6FC (4 B) ---- */
	.section .t04B6FC,"ax",%progbits
	.global _f04B6FC
_f04B6FC:
	b _a04B6B8

/* ---- f_04B700 @ 0x04B700 (80 B) ---- */
	.section .t04B700,"ax",%progbits
	.global _f04B700
_f04B700:
	push	{r3, r4, r5, lr}
	mov	r5, r3
	mov	r3, r0
	movw	ip, #3596	@ 0xe0c
	ldr	r0, [sp, #16]
	mov	r4, r2
	mov	r2, sp
	add	r0, r0, ip
	str	r0, [sp]
	mov	r0, r3
	bl _a043EA0
	cmp	r0, #0
	bne _a04B74C
	ldr	r0, [sp]
	mov	r2, #32
	add	r1, r0, r4, lsl #5
	mov	r0, r5
	bl _a04C36C
	mov	r0, #0
	pop	{r3, r4, r5, pc}

/* ---- f_04B750 @ 0x04B750 (380 B) ---- */
	.section .t04B750,"ax",%progbits
	.global _f04B750
_f04B750:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r5, [r0]
	sub	sp, sp, #12
	ldr	r6, [r0, #12]
	mov	r8, r1
	ldrsb	r0, [r0, #4]
	mvn	r9, #0
	cmn	r0, #2
	beq _a04B78C
	cmp	r0, #1
	beq _a04B7A4
	mov	r1, #0
	mvn	r0, #12
	b _a04B7B8
	mov	r1, #0
	strb	r9, [r4, #4]
	mov	r0, r1
	bl _a043AA0
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mov	r0, r5
	bl _a043B94
	cmp	r0, #0
	bne _a04B7E4
	b _a04B7C4
	bl _a043AA0
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	str	r8, [sp]
	add	r3, r4, #24
	ldrh	r2, [r4, #6]
	mov	r1, r6
	ldr	r0, [r4]
	bl _a04B700
	cmp	r0, #0
	beq _a04B7EC
	mov	r1, #0
	b _a04B7B8
	ldrb	r0, [r4, #24]
	add	r7, r4, #24
	cmp	r0, #0
	beq _a04B830
	ldrh	r0, [r4, #6]
	strh	r0, [r4, #16]
	add	r0, r0, #1
	ldr	r9, [r4, #12]
	uxth	r0, r0
	str	r9, [r4, #20]
	ldr	r1, [r5, #108]	@ 0x6c
	strh	r0, [r4, #6]
	lsr	r1, r1, #5
	bl _a055148
	cmp	r1, #0
	beq _a04B83C
	b _a04B8B8
	strb	r9, [r4, #4]
	mov	r1, #0
	b _a04B8BC
	mov	r0, #0
	strh	r0, [r4, #6]
	ldrh	r0, [r5, #10]
	ldr	r1, [r5, #108]	@ 0x6c
	lsl	r0, r0, #5
	bl _a055148
	ldrh	r3, [r5, #8]
	sub	r0, r0, #1
	ldr	r2, [r5, #12]
	ldrh	r1, [r5, #6]
	mla	r1, r2, r3, r1
	add	r0, r0, r1
	cmp	r0, r6
	bls _a04B880
	add	r0, r9, #1
	str	r0, [r4, #12]
	b _a04B8B8
	cmp	r0, r6
	mvn	r5, #1
	beq _a04B8C4
	ldr	r0, [r4]
	mov	r3, r8
	add	r2, sp, #4
	mov	r1, r6
	bl _a0491AC
	cmp	r0, #0
	bne _a04B7E4
	ldr	r0, [sp, #4]
	cmp	r0, #0
	strne	r0, [r4, #12]
	beq _a04B8C4
	mov	r1, r7
	mov	r0, #0
	b _a04B7B8
	strb	r5, [r4, #4]
	b _a04B8B8

/* ---- f_04B8CC @ 0x04B8CC (816 B) ---- */
	.section .t04B8CC,"ax",%progbits
	.global _f04B8CC
_f04B8CC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r6, #0
	ldr	r5, [r0]
	mov	r9, r1
	strb	r6, [r0, #66]	@ 0x42
	mov	r4, r0
	mov	r7, r6
	mov	r8, r6
	mov	r1, r6
	mov	r0, r6
	bl _a043AA0
	ldrb	r0, [r4, #5]
	cmp	r0, #0
	bne _a04B95C
	ldr	r0, [r4]
	cmp	r0, #0
	beq _a04B958
	add	r1, r4, #24
	str	r1, [r4, #56]	@ 0x38
	ldrb	r0, [r0, #17]
	strb	r0, [r4, #24]
	ldr	r0, [r4]
	ldrb	r0, [r0, #17]
	strb	r0, [r4, #66]	@ 0x42
	mov	r0, r1
	add	r1, pc, #704	@ 0x2c0
	add	r0, r0, #1
	bl _a04C4B4
	add	r1, pc, #692	@ 0x2b4
	add	r0, r4, #67	@ 0x43
	bl _a04C4B4
	ldr	r0, [r4]
	ldr	r0, [r0]
	str	r0, [r4]
	add	r0, r4, #56	@ 0x38
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r1, r9
	mov	r0, r4
	bl _a04B750
	subs	sl, r0, #0
	beq _a04B958
	ldrb	r0, [sl]
	cmp	r0, #46	@ 0x2e
	cmpne	r0, #229	@ 0xe5
	beq _a04B99C
	ldrb	r1, [sl, #11]
	cmp	r1, #15
	beq _a04B9A8
	cmp	r6, #0
	str	sl, [r4, #56]	@ 0x38
	beq _a04BAD4
	b _a04BB78
	mov	r7, #0
	mov	r6, r7
	b _a04B95C
	cmp	r7, #0
	beq _a04B9D0
	bic	r2, r0, #64	@ 0x40
	sub	r1, r7, #1
	cmp	r2, r1
	andeq	r7, r1, #255	@ 0xff
	beq _a04B9D0
	mov	r7, #0
	mov	r6, r7
	b _a04B9E0
	cmp	r6, #20
	bge _a04B9C4
	cmp	r6, #0
	bne _a04BA80
	tst	r0, #64	@ 0x40
	beq _a04B95C
	ldr	r1, [r5, #52]	@ 0x34
	bic	r7, r0, #64	@ 0x40
	ldr	r0, [r4, #8]
	cmp	r0, r1
	bne _a04BA3C
	ldrb	r0, [r5, #16]
	cmp	r0, #32
	beq _a04BA3C
	ldr	r1, [r5, #12]
	ldrh	r2, [r5, #8]
	ldrh	r0, [r5, #6]
	mla	r0, r1, r2, r0
	ldr	r1, [r4, #20]
	ldr	r2, [r5, #108]	@ 0x6c
	sub	r0, r1, r0
	ldrh	r1, [r4, #16]
	lsr	r2, r2, #5
	mla	r0, r0, r2, r1
	strh	r0, [r4, #64]	@ 0x40
	mov	r0, #0
	b _a04BA7C
	ldr	r0, [r4]
	ldr	r1, [r4, #20]
	bl _a043C10
	ldr	r2, [r4]
	mov	r1, r0
	mov	r0, r2
	bl _a043BC4
	ldr	r3, [r5, #108]	@ 0x6c
	ldr	r1, [r4, #20]
	ldrh	r2, [r4, #16]
	sub	r0, r1, r0
	lsr	r3, r3, #5
	mla	r0, r0, r3, r2
	strh	r0, [r4, #64]	@ 0x40
	ldr	r0, [r4]
	bl _a043C10
	str	r0, [r4, #60]	@ 0x3c
	add	r0, r6, r6, lsl #2
	add	r0, r0, r6, lsl #3
	mov	r2, #10
	add	r1, sl, #1
	add	fp, r9, r0, lsl #1
	movw	r0, #5144	@ 0x1418
	add	r0, r0, fp
	bl _a04C36C
	movw	r0, #5154	@ 0x1422
	mov	r2, #12
	add	r0, r0, fp
	add	r1, sl, #14
	bl _a04C36C
	movw	r0, #5166	@ 0x142e
	mov	r2, #4
	add	r0, r0, fp
	add	r1, sl, #28
	bl _a04C36C
	add	r0, r6, #1
	sxtb	r6, r0
	b _a04B95C
	ldrsb	r2, [sl, #12]
	mov	r1, sl
	add	r0, r4, #66	@ 0x42
	bl _a046884
	ldr	r0, [r4, #8]
	ldr	r1, [r5, #52]	@ 0x34
	cmp	r0, r1
	bne _a04BB34
	ldrb	r0, [r5, #16]
	cmp	r0, #32
	beq _a04BB34
	ldr	r1, [r5, #12]
	ldrh	r2, [r5, #8]
	ldrh	r0, [r5, #6]
	mla	r0, r1, r2, r0
	ldr	r1, [r4, #20]
	ldr	r2, [r5, #108]	@ 0x6c
	sub	r0, r1, r0
	ldrh	r1, [r4, #16]
	lsr	r2, r2, #5
	mla	r0, r0, r2, r1
	strh	r0, [r4, #64]	@ 0x40
	mov	r0, #0
	b _a04BB74
	ldr	r0, [r4]
	ldr	r1, [r4, #20]
	bl _a043C10
	ldr	r2, [r4]
	mov	r1, r0
	mov	r0, r2
	bl _a043BC4
	ldr	r3, [r5, #108]	@ 0x6c
	ldr	r1, [r4, #20]
	ldrh	r2, [r4, #16]
	sub	r0, r1, r0
	lsr	r3, r3, #5
	mla	r0, r0, r3, r2
	strh	r0, [r4, #64]	@ 0x40
	ldr	r0, [r4]
	bl _a043C10
	str	r0, [r4, #60]	@ 0x3c
	subs	r0, r6, #1
	movwcs	fp, #5144	@ 0x1418
	sxtb	r7, r0
	bcc _a04BBF0
	mov	r5, #0
	add	r0, r7, r7, lsl #2
	add	r0, r0, r7, lsl #3
	add	sl, r9, r0, lsl #1
	add	r6, r4, r8
	add	r0, sl, r5
	add	r1, r0, fp
	add	r0, r6, #66	@ 0x42
	bl _a04BE60
	cmp	r0, #0
	beq _a04BBD8
	ldrb	r1, [r6, #66]	@ 0x42
	cmp	r1, #0
	beq _a04BBD8
	add	r0, r0, r8
	uxth	r8, r0
	add	r0, r5, #2
	and	r5, r0, #255	@ 0xff
	cmp	r5, #25
	bcc _a04BB98
	add	r1, r4, r8
	mov	r0, #0
	strb	r0, [r1, #66]	@ 0x42
	subs	r1, r7, #1
	sxtb	r7, r1
	bcs _a04BB88
	add	r0, r4, #56	@ 0x38
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	andeq	r0, r0, sl, lsr r0

/* ---- f_04BBFC @ 0x04BBFC (80 B) ---- */
	.section .t04BBFC,"ax",%progbits
	.global _f04BBFC
_f04BBFC:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r4, [r0]
	mov	r6, r1
	mov	r0, r4
	bl _a04CC04
	cmp	r0, #0
	beq _a04BC2C
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	mvn	r0, #36	@ 0x24
	b _a043AA0
	mov	r1, r6
	mov	r0, r5
	bl _a04B8CC
	mov	r5, r0
	mov	r0, r4
	bl _a04CCA8
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_04BC4C @ 0x04BC4C (68 B) ---- */
	.section .t04BC4C,"ax",%progbits
	.global _f04BC4C
_f04BC4C:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	bl _a0496E8
	cmp	r0, #0
	bne _a04BC74
	mov	r0, r4
	bl _a043ADC
	cmp	r0, #0
	beq _a04BC80
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	b _a043AA0
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a04BBFC

/* ---- f_04BC90 @ 0x04BC90 (68 B) ---- */
	.section .t04BC90,"ax",%progbits
	.global _f04BC90
_f04BC90:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl _a04D35C
	movs	r4, r0
	beq _a04BCC4
	mov	r1, r0
	mov	r0, r5
	bl _a04BC4C
	mov	r5, r0
	mov	r0, r4
	bl _a04D390
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	mvn	r0, #30
	b _a043AA0

/* ---- f_04BCD4 @ 0x04BCD4 (40 B) ---- */
	.section .t04BCD4,"ax",%progbits
	.global _f04BCD4
_f04BCD4:
	sub	r2, r0, #129	@ 0x81
	mov	r1, #0
	cmp	r2, #30
	bls _a04BCF0
	sub	r0, r0, #224	@ 0xe0
	cmp	r0, #28
	bhi _a04BCF4
	mov	r1, #1
	mov	r0, r1
	bx	lr

/* ---- f_04BCFC @ 0x04BCFC (204 B) ---- */
	.section .t04BCFC,"ax",%progbits
	.global _f04BCFC
_f04BCFC:
	ldrb	r1, [r0]
	mov	r2, #65280	@ 0xff00
	sub	r3, r1, #32
	cmp	r3, #94	@ 0x5e
	bhi _a04BD24
	mov	r0, r1
	cmp	r1, #92	@ 0x5c
	andne	r0, r2, r0, lsl #8
	moveq	r0, #42240	@ 0xa500
	bx	lr
	sub	r3, r1, #129	@ 0x81
	cmp	r3, #30
	bhi _a04BD60
	ldrb	r0, [r0, #1]
	add	r0, r0, r1, lsl #8
	movw	r1, #33088	@ 0x8140
	sub	r0, r0, r1
	ldr	r1, [pc, #1552]	@ 0x4c358
	uxth	r0, r0
	add	r0, r1, r0, lsl #1
	ldrh	r0, [r0]
	lsl	r1, r0, #8
	add	r0, r1, r0, lsr #8
	uxth	r0, r0
	bx	lr
	sub	r3, r1, #161	@ 0xa1
	cmp	r3, #62	@ 0x3e
	bhi _a04BD88
	movw	r0, #65216	@ 0xfec0
	add	r0, r0, r1
	uxth	r0, r0
	and	r1, r2, r0, lsl #8
	add	r0, r1, r0, lsr #8
	uxth	r0, r0
	bx	lr
	sub	r2, r1, #224	@ 0xe0
	cmp	r2, #28
	movwhi	r0, #65535	@ 0xffff
	bhi _a04BD20
	ldrb	r0, [r0, #1]
	add	r0, r0, r1, lsl #8
	movw	r1, #57408	@ 0xe040
	sub	r0, r0, r1
	ldr	r1, [pc, #1452]	@ 0x4c35c
	uxth	r0, r0
	add	r0, r1, r0, lsl #1
	ldrh	r0, [r0]
	lsl	r1, r0, #8
	add	r0, r1, r0, lsr #8
	uxth	r0, r0
	bx	lr

/* ---- f_04BDC8 @ 0x04BDC8 (152 B) ---- */
	.section .t04BDC8,"ax",%progbits
	.global _f04BDC8
_f04BDC8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldrb	r0, [r0]
	mov	r7, r2
	mov	r5, r1
	mov	r6, #0
	cmp	r0, #0
	beq _a04BE4C
	mov	r8, #1
	movw	r9, #65535	@ 0xffff
	ldrb	r0, [r4]
	bl _a04BCD4
	cmp	r0, #0
	mov	r0, r4
	beq _a04BE14
	bl _a04BCFC
	strb	r8, [r7]
	add	r4, r4, #2
	b _a04BE1C
	bl _a04BCFC
	add	r4, r4, #1
	lsr	r1, r0, #8
	strb	r1, [r5]
	cmp	r0, r9
	strb	r0, [r5, #1]
	add	r5, r5, #2
	bne _a04BE3C
	mvn	r0, #98	@ 0x62
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r0, [r4]
	add	r6, r6, #1
	cmp	r0, #0
	bne _a04BDF0
	mov	r1, #0
	strb	r1, [r5]
	mov	r0, r6
	strb	r1, [r5, #1]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_04BE60 @ 0x04BE60 (332 B) ---- */
	.section .t04BE60,"ax",%progbits
	.global _f04BE60
_f04BE60:
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldrb	r3, [r1]
	ldrb	r1, [r1, #1]
	add	r2, r3, r1, lsl #8
	lsl	r2, r2, #16
	lsrs	r2, r2, #16
	beq _a04BEA4
	cmp	r2, #165	@ 0xa5
	beq _a04BEB8
	movw	ip, #8254	@ 0x203e
	cmp	r2, ip
	bne _a04BECC
	mov	r1, #126	@ 0x7e
	strb	r1, [r0]
	mov	r0, #1
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	mov	r1, #0
	strb	r1, [r0]
	mov	r0, #1
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	mov	r1, #92	@ 0x5c
	strb	r1, [r0]
	mov	r0, #1
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	cmp	r1, #255	@ 0xff
	bne _a04BEF8
	cmp	r3, #97	@ 0x61
	bcc _a04BEF8
	cmp	r3, #159	@ 0x9f
	bhi _a04BEF8
	add	r1, r3, #64	@ 0x40
	strb	r1, [r0]
	mov	r0, #1
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	sub	r1, r2, #32
	cmp	r1, #94	@ 0x5e
	strbls	r3, [r0]
	bls _a04BEEC
	ldr	r3, [pc, #1096]	@ 0x4c358
	mov	r1, #0
	movw	ip, #7869	@ 0x1ebd
	add	r4, r3, r1, lsl #1
	ldrh	r4, [r4]
	cmp	r4, r2
	bne _a04BF44
	movw	r2, #33088	@ 0x8140
	add	r1, r1, r2
	lsr	r2, r1, #8
	strb	r2, [r0]
	strb	r1, [r0, #1]
	mov	r0, #2
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	add	r1, r1, #1
	uxth	r1, r1
	cmp	r1, ip
	bcc _a04BF14
	mov	r1, #0
	ldr	r3, [pc, #1020]	@ 0x4c35c
	movw	ip, #7357	@ 0x1cbd
	add	r4, r3, r1, lsl #1
	ldrh	r4, [r4]
	cmp	r4, r2
	bne _a04BF90
	movw	r2, #57408	@ 0xe040
	add	r1, r1, r2
	lsr	r2, r1, #8
	strb	r2, [r0]
	strb	r1, [r0, #1]
	mov	r0, #2
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	add	r1, r1, #1
	uxth	r1, r1
	cmp	r1, ip
	bcc _a04BF60
	pop	{r4}		@ (ldr r4, [sp], #4)
	mov	r0, #0
	bx	lr

/* ---- f_04BFAC @ 0x04BFAC (652 B) ---- */
	.section .t04BFAC,"ax",%progbits
	.global _f04BFAC
_f04BFAC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r3, r0
	ldrb	r0, [r0]
	cmp	r0, #0
	beq _a04C234
	movw	r9, #34704	@ 0x8790
	ldr	r6, [pc, #916]	@ 0x4c360
	movw	r7, #60736	@ 0xed40
	movw	sl, #60800	@ 0xed80
	movw	r8, #60992	@ 0xee40
	movw	ip, #3356	@ 0xd1c
	movw	r4, #3357	@ 0xd1d
	movw	r5, #3423	@ 0xd5f
	ldrb	r0, [r3]
	bl _a04BCD4
	cmp	r0, #0
	beq _a04C228
	ldrb	r0, [r3]
	ldrb	r1, [r3, #1]
	add	r0, r1, r0, lsl #8
	uxth	r0, r0
	sub	r1, r0, r9
	cmp	r1, #12
	bhi _a04C05C
	mov	r1, #0
	ldrh	r2, [r6]
	cmp	r2, #0
	beq _a04C224
	add	r2, r6, r1, lsl #2
	ldrh	r2, [r2]
	cmp	r2, r0
	bne _a04C044
	add	r0, r6, r1, lsl #2
	ldrh	r1, [r0, #2]
	lsr	r1, r1, #8
	strb	r1, [r3]
	ldrb	r0, [r0, #2]
	b _a04C0F4
	add	r1, r1, #1
	add	r2, r6, r1, lsl #2
	ldrh	r2, [r2]
	cmp	r2, #0
	bne _a04C01C
	b _a04C224
	sub	r1, r0, r7
	cmp	r1, #188	@ 0xbc
	bhi _a04C0A4
	cmp	r1, #34	@ 0x22
	bls _a04C07C
	sub	r1, r0, sl
	cmp	r1, #96	@ 0x60
	bhi _a04C090
	add	r0, r0, ip
	lsr	r1, r0, #8
	strb	r1, [r3]
	strb	r0, [r3, #1]
	b _a04C224
	movw	r1, #60897	@ 0xede1
	sub	r1, r0, r1
	cmp	r1, #129	@ 0x81
	bls _a04C10C
	b _a04C0E8
	sub	r1, r0, r8
	cmp	r1, #188	@ 0xbc
	bhi _a04C1C0
	cmp	r1, #34	@ 0x22
	bls _a04C0C8
	movw	r1, #61056	@ 0xee80
	sub	r1, r0, r1
	cmp	r1, #96	@ 0x60
	bhi _a04C0D8
	add	r0, r0, ip
	lsr	r1, r0, #8
	strb	r1, [r3]
	b _a04C0F4
	movw	r1, #61027	@ 0xee63
	sub	r1, r0, r1
	cmp	r1, #27
	bhi _a04C0FC
	add	r0, r0, r4
	lsr	r1, r0, #8
	strb	r1, [r3]
	strb	r0, [r3, #1]
	b _a04C224
	movw	r1, #61153	@ 0xeee1
	sub	r1, r0, r1
	cmp	r1, #11
	bhi _a04C120
	add	r0, r0, r5
	lsr	r1, r0, #8
	strb	r1, [r3]
	strb	r0, [r3, #1]
	b _a04C224
	movw	r1, #61167	@ 0xeeef
	sub	r1, r0, r1
	cmp	r1, #9
	bhi _a04C148
	movw	r1, #2897	@ 0xb51
	add	r0, r0, r1
	lsr	r1, r0, #8
	strb	r1, [r3]
	strb	r0, [r3, #1]
	b _a04C224
	movw	r1, #61055	@ 0xee7f
	cmp	r0, r1
	beq _a04C224
	movw	r1, #61165	@ 0xeeed
	cmp	r0, r1
	beq _a04C224
	movw	r1, #61166	@ 0xeeee
	cmp	r0, r1
	beq _a04C224
	mov	r1, #0
	ldr	fp, [pc, #492]	@ 0x4c364
	ldrh	r2, [fp]
	cmp	r2, #0
	beq _a04C224
	add	r2, fp, r1, lsl #2
	ldrh	r2, [r2]
	cmp	r2, r0
	bne _a04C1A8
	add	r0, fp, r1, lsl #2
	ldrh	r1, [r0, #2]
	lsr	r1, r1, #8
	strb	r1, [r3]
	ldrb	r0, [r0, #2]
	b _a04C0F4
	add	r1, r1, #1
	add	r2, fp, r1, lsl #2
	ldrh	r2, [r2]
	cmp	r2, #0
	bne _a04C180
	b _a04C224
	movw	r1, #64074	@ 0xfa4a
	sub	r1, r0, r1
	cmp	r1, #17
	bhi _a04C224
	cmp	r1, #9
	bhi _a04C1EC
	movw	r1, #29430	@ 0x72f6
	sub	r0, r0, r1
	lsr	r1, r0, #8
	strb	r1, [r3]
	b _a04C0F4
	ldr	fp, [pc, #372]	@ 0x4c368
	mov	r1, #0
	ldrh	r2, [fp]
	cmp	r2, #0
	beq _a04C224
	add	r2, fp, r1, lsl #2
	ldrh	r2, [r2]
	cmp	r2, r0
	beq _a04C190
	add	r1, r1, #1
	add	r2, fp, r1, lsl #2
	ldrh	r2, [r2]
	cmp	r2, #0
	bne _a04C200
	add	r3, r3, #1
	ldrb	r0, [r3, #1]!
	cmp	r0, #0
	bne _a04BFE0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_04C238 @ 0x04C238 (92 B) ---- */
	.section .t04C238,"ax",%progbits
	.global _f04C238
_f04C238:
	mov	ip, #0
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldrb	r3, [r0]
	cmp	r3, #0
	bne _a04C258
	ldrb	r4, [r0, #1]
	cmp	r4, #0
	beq _a04C274
	add	ip, ip, #1
	strb	r3, [r1]
	ldrb	r3, [r0, #1]
	add	r0, r0, #2
	strb	r3, [r1, #1]
	add	r1, r1, #2
	b _a04C240
	mov	r3, #0
	mov	r0, #1
	strb	r3, [r1]
	strb	r3, [r1, #1]
	strb	r0, [r2]
	mov	r0, ip
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_04C294 @ 0x04C294 (216 B) ---- */
	.section .t04C294,"ax",%progbits
	.global _f04C294
_f04C294:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r6, #0
	mov	r5, r1
	mov	r8, r0
	mov	r4, r0
	mov	r7, r6
	mov	r9, r6
	mov	sl, #92	@ 0x5c
	movw	fp, #8254	@ 0x203e
	ldrb	r2, [r5, #1]
	ldrb	r1, [r5]
	add	r0, r1, r2, lsl #8
	lsl	r0, r0, #16
	lsrs	r0, r0, #16
	beq _a04C2F0
	cmp	r0, #165	@ 0xa5
	strbeq	sl, [r4]
	beq _a04C32C
	cmp	r0, fp
	bne _a04C2F8
	mov	r0, #126	@ 0x7e
	strb	r0, [r4]
	b _a04C32C
	strb	r9, [r4]
	b _a04C344
	cmp	r2, #255	@ 0xff
	bne _a04C314
	cmp	r1, #97	@ 0x61
	bcc _a04C314
	cmp	r1, #159	@ 0x9f
	addls	r0, r1, #64	@ 0x40
	bls _a04C328
	sub	r0, r0, #32
	cmp	r0, #94	@ 0x5e
	bhi _a04C34C
	ldrsb	r0, [r5]
	bl _a04C5A0
	strb	r0, [r4]
	add	r6, r6, #1
	cmp	r6, #12
	add	r4, r4, #1
	add	r5, r5, #2
	add	r7, r7, #1
	blt _a04C2B8
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	strb	r9, [r8]
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	subcs	r5, r2, lr, ror #4
	subcs	r8, r2, r8, ror #31
	subcs	r5, r2, sl, lsl r2
	subcs	r5, r2, r2, asr #4
	subcs	r5, r2, r6, asr r2

/* ---- f_04C36C @ 0x04C36C (32 B) ---- */
	.section .t04C36C,"ax",%progbits
	.global _f04C36C
_f04C36C:
	subs	r2, r2, #1
	mov	r3, r0
	bcc _a04C388
	subs	r2, r2, #1
	ldrb	ip, [r1], #1
	strb	ip, [r3], #1
	bcs _a04C378
	bx	lr

/* ---- f_04C38C @ 0x04C38C (124 B) ---- */
	.section .t04C38C,"ax",%progbits
	.global _f04C38C
_f04C38C:
	tst	r0, #3
	mov	ip, r0
	cmpeq	r2, r3
	push	{r4}		@ (str r4, [sp, #-4]!)
	beq _a04C3BC
	subs	r2, r2, #1
	bcc _a04C3B4
	subs	r2, r2, #1
	strb	r1, [ip], #1
	bcs _a04C3A8
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	and	r1, r1, #255	@ 0xff
	lsr	r2, r3, #5
	subs	r3, r2, #1
	orr	r1, r1, r1, lsl #8
	orr	r1, r1, r1, lsl #16
	bcc _a04C3B4
	str	r1, [ip]
	subs	r3, r3, #1
	str	r1, [ip, #4]
	str	r1, [ip, #8]
	str	r1, [ip, #12]
	str	r1, [ip, #16]
	str	r1, [ip, #20]
	str	r1, [ip, #24]
	str	r1, [ip, #28]!
	add	ip, ip, #4
	bcs _a04C3D4
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_04C408 @ 0x04C408 (92 B) ---- */
	.section .t04C408,"ax",%progbits
	.global _f04C408
_f04C408:
	cmp	r1, r0
	mov	r3, r0
	add	ip, r1, r2
	push	{r4}		@ (str r4, [sp, #-4]!)
	cmpcc	r3, ip
	add	r4, r0, r2
	bcs _a04C444
	subs	r1, r2, #1
	bcc _a04C43C
	subs	r1, r1, #1
	ldrb	r2, [ip], #-1
	strb	r2, [r4], #-1
	bcs _a04C42C
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	subs	r2, r2, #1
	bcc _a04C43C
	subs	r2, r2, #1
	ldrb	ip, [r1], #1
	strb	ip, [r3], #1
	bcs _a04C44C
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_04C464 @ 0x04C464 (40 B) ---- */
	.section .t04C464,"ax",%progbits
	.global _f04C464
_f04C464:
	mov	r1, r0
	mov	r0, #0
	ldrb	r2, [r1], #1
	cmp	r2, #0
	beq _a04C488
	add	r0, r0, #1
	ldrb	r2, [r1], #1
	cmp	r2, #0
	bne _a04C478
	bx	lr

/* ---- f_04C48C @ 0x04C48C (40 B) ---- */
	.section .t04C48C,"ax",%progbits
	.global _f04C48C
_f04C48C:
	ldrh	r2, [r0], #2
	mov	r1, #0
	cmp	r2, #0
	beq _a04C4AC
	add	r1, r1, #1
	ldrh	r2, [r0], #2
	cmp	r2, #0
	bne _a04C49C
	lsl	r0, r1, #1
	bx	lr

/* ---- f_04C4B4 @ 0x04C4B4 (24 B) ---- */
	.section .t04C4B4,"ax",%progbits
	.global _f04C4B4
_f04C4B4:
	mov	r2, r0
	ldrsb	r3, [r1], #1
	strb	r3, [r2], #1
	cmp	r3, #0
	bne _a04C4B8
	bx	lr

/* ---- f_04C4CC @ 0x04C4CC (176 B) ---- */
	.section .t04C4CC,"ax",%progbits
	.global _f04C4CC
_f04C4CC:
	cmp	r2, #0
	mov	r3, r0
	mov	ip, #0
	bxls	lr
	push	{r4, r5}
	mov	r5, #0
	ldrsb	r4, [r1]
	add	ip, ip, #1
	cmp	r4, #0
	strbne	r4, [r3]
	addne	r1, r1, #1
	strbeq	r5, [r3]
	cmp	ip, r2
	add	r3, r3, #1
	bcc _a04C4E4
	pop	{r4, r5}
	bx	lr
	cmp	r2, #0
	mov	r3, r0
	mov	ip, #0
	bxls	lr
	push	{r4, r5, r6}
	mov	r5, #0
	ldrsb	r4, [r1]
	cmp	r4, #0
	bne _a04C540
	ldrb	r6, [r1, #1]
	cmp	r6, #0
	beq _a04C56C
	strb	r4, [r3]
	add	r4, r3, #1
	ldrb	r3, [r1, #1]
	add	r1, r1, #2
	strb	r3, [r4]
	add	r3, r4, #1
	add	ip, ip, #1
	cmp	ip, r2
	bcc _a04C528
	pop	{r4, r5, r6}
	bx	lr
	strb	r5, [r3]
	strb	r5, [r3, #1]
	add	r3, r3, #2
	b _a04C558

/* ---- f_04C57C @ 0x04C57C (36 B) ---- */
	.section .t04C57C,"ax",%progbits
	.global _f04C57C
_f04C57C:
	sxtb	r2, r1
	ldrsb	r1, [r0]
	cmp	r1, r2
	beq _a04C59C
	cmp	r1, #0
	addne	r0, r0, #1
	bne _a04C580
	mov	r0, #0
	bx	lr

/* ---- f_04C5A0 @ 0x04C5A0 (24 B) ---- */
	.section .t04C5A0,"ax",%progbits
	.global _f04C5A0
_f04C5A0:
	sub	r1, r0, #97	@ 0x61
	cmp	r1, #25
	bhi _a04C5B4
	sub	r0, r0, #32
	sxtb	r0, r0
	bx	lr

/* ---- f_04C5B8 @ 0x04C5B8 (24 B) ---- */
	.section .t04C5B8,"ax",%progbits
	.global _f04C5B8
_f04C5B8:
	sub	r1, r0, #65	@ 0x41
	cmp	r1, #25
	bhi _a04C5CC
	add	r0, r0, #32
	sxtb	r0, r0
	bx	lr

/* ---- f_04C5D0 @ 0x04C5D0 (108 B) ---- */
	.section .t04C5D0,"ax",%progbits
	.global _f04C5D0
_f04C5D0:
	push	{r4, r5, lr}
	mov	r2, r1
	mov	r3, r0
	mov	r5, #0
	ldrsb	ip, [r2], #1
	ldrsb	r0, [r3], #1
	orrs	r1, r0, ip
	beq _a04C624
	cmp	r0, #0
	beq _a04C62C
	cmp	ip, #0
	beq _a04C634
	bl _a04C5A0
	mov	r4, r0
	mov	r0, ip
	bl _a04C5A0
	sub	r0, r4, r0
	sxtb	r4, r0
	cmp	r4, #0
	beq _a04C5E0
	mov	r5, r4
	mov	r0, r5
	pop	{r4, r5, pc}
	mvn	r5, #0
	b _a04C624
	mov	r5, #1
	b _a04C624

/* ---- f_04C63C @ 0x04C63C (148 B) ---- */
	.section .t04C63C,"ax",%progbits
	.global _f04C63C
_f04C63C:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	ip, r1
	mov	r0, #0
	mov	r5, r4
	mov	r6, r1
	ldrh	r3, [r4], #2
	ldrh	r2, [ip], #2
	orrs	r1, r3, r2
	beq _a04C6A0
	cmp	r3, #0
	beq _a04C6A4
	cmp	r2, #0
	beq _a04C6AC
	ldrsb	r1, [r5, #1]
	ldrsb	r7, [r6, #1]
	ldrsb	r9, [r5]
	add	r5, r5, #2
	ldrsb	r8, [r6]
	orrs	r0, r1, r7
	add	r6, r6, #2
	subne	r0, r3, r2
	beq _a04C6B4
	cmp	r0, #0
	beq _a04C654
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mov	r0, #1
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mov	r0, r9
	bl _a04C5A0
	mov	r2, r0
	mov	r0, r8
	bl _a04C5A0
	sub	r0, r2, r0
	b _a04C698

/* ---- f_04C6D0 @ 0x04C6D0 (124 B) ---- */
	.section .t04C6D0,"ax",%progbits
	.global _f04C6D0
_f04C6D0:
	push	{r4, r5, r6, lr}
	cmp	r2, #0
	mov	ip, r1
	mov	r4, r0
	mov	r3, #0
	bls _a04C734
	ldrsb	r0, [r4], #1
	ldrsb	r5, [ip], #1
	orrs	r1, r0, r5
	beq _a04C734
	cmp	r0, #0
	beq _a04C73C
	cmp	r5, #0
	beq _a04C744
	bl _a04C5A0
	mov	r6, r0
	mov	r0, r5
	bl _a04C5A0
	sub	r0, r6, r0
	sxtb	r0, r0
	cmp	r0, #0
	bne _a04C738
	add	r3, r3, #1
	cmp	r3, r2
	bcc _a04C6E8
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	mvn	r0, #0
	pop	{r4, r5, r6, pc}
	mov	r0, #1
	pop	{r4, r5, r6, pc}

/* ---- f_04C74C @ 0x04C74C (172 B) ---- */
	.section .t04C74C,"ax",%progbits
	.global _f04C74C
_f04C74C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	mov	r0, #0
	cmp	r2, #0
	mov	r4, r1
	mov	r6, r5
	mov	r7, r1
	mov	r8, r0
	bls _a04C7C8
	ldrh	ip, [r5], #2
	ldrh	r3, [r4], #2
	orrs	r1, ip, r3
	beq _a04C7C8
	cmp	ip, #0
	beq _a04C7CC
	cmp	r3, #0
	beq _a04C7D4
	ldrsb	r1, [r6, #1]
	ldrsb	sl, [r7, #1]
	ldrsb	fp, [r6]
	add	r6, r6, #2
	ldrsb	r9, [r7]
	orrs	r0, r1, sl
	add	r7, r7, #2
	subne	r0, ip, r3
	beq _a04C7DC
	cmp	r0, #0
	bne _a04C7C8
	add	r8, r8, #1
	cmp	r8, r2
	bcc _a04C770
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #1
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, fp
	bl _a04C5A0
	mov	r3, r0
	mov	r0, r9
	bl _a04C5A0
	sub	r0, r3, r0
	b _a04C7B4

/* ---- f_04C7F8 @ 0x04C7F8 (124 B) ---- */
	.section .t04C7F8,"ax",%progbits
	.global _f04C7F8
_f04C7F8:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r0
	ldrb	r0, [r4]
	bl _a04BCD4
	cmp	r0, #0
	addne	r4, r4, #1
	bne _a04C830
	ldrb	r0, [r4]
	sub	r1, r0, #65	@ 0x41
	cmp	r1, #25
	bhi _a04C830
	add	r0, r0, #32
	strb	r0, [r4]
	ldrb	r0, [r4, #1]!
	cmp	r0, #0
	bne _a04C804
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	mov	r1, r0
	mov	r0, #0
	ldrsb	r2, [r1], #1
	cmp	r2, #0
	beq _a04C870
	add	r0, r0, r0, lsl #2
	add	r0, r2, r0, lsl #1
	ldrsb	r2, [r1], #1
	sub	r0, r0, #48	@ 0x30
	cmp	r2, #0
	bne _a04C858
	bx	lr

/* ---- f_04C874 @ 0x04C874 (72 B) ---- */
	.section .t04C874,"ax",%progbits
	.global _f04C874
_f04C874:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r1, r2
	bl _a055148
	sxtb	r4, r1
	cmp	r0, #0
	beq _a04C8A4
	mov	r2, r6
	mov	r1, r5
	bl _a04C874
	mov	r5, r0
	cmp	r4, #10
	addlt	r0, r4, #48	@ 0x30
	addge	r0, r4, #87	@ 0x57
	strb	r0, [r5]
	add	r0, r5, #1
	pop	{r4, r5, r6, pc}

/* ---- f_04C8BC @ 0x04C8BC (80 B) ---- */
	.section .t04C8BC,"ax",%progbits
	.global _f04C8BC
_f04C8BC:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	sub	r1, r2, #2
	mov	r5, #0
	cmp	r1, #35	@ 0x23
	strbcs	r5, [r4]
	bcs _a04C904
	cmp	r2, #10
	mov	r1, r4
	bne _a04C8FC
	cmp	r0, #0
	bge _a04C8FC
	mov	r3, #45	@ 0x2d
	strb	r3, [r1]
	add	r1, r4, #1
	rsb	r0, r0, #0
	bl _a04C874
	strb	r5, [r0]
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_04C90C @ 0x04C90C (168 B) ---- */
	.section .t04C90C,"ax",%progbits
	.global _f04C90C
_f04C90C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, #0
	mov	r7, r1
	mov	r8, r0
	mov	r9, r6
	ldrsb	r5, [r8], #1
	ldrsb	r4, [r7], #1
	orrs	r0, r5, r4
	beq _a04C9AC
	cmp	r5, #0
	beq _a04C954
	cmp	r4, #0
	beq _a04C95C
	cmp	r6, #0
	beq _a04C964
	cmp	r5, r4
	mov	r6, #0
	beq _a04C920
	mvn	r9, #0
	b _a04C9AC
	mov	r9, #1
	b _a04C9AC
	and	r0, r4, #255	@ 0xff
	bl _a04BCD4
	cmp	r0, #0
	beq _a04C984
	cmp	r5, r4
	mov	r6, #1
	beq _a04C920
	b _a04C954
	mov	r0, r5
	bl _a04C5A0
	mov	r2, r0
	mov	r0, r4
	bl _a04C5A0
	sub	r0, r2, r0
	sxtb	r0, r0
	cmp	r0, #0
	beq _a04C920
	mov	r9, r0
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_04C9B4 @ 0x04C9B4 (196 B) ---- */
	.section .t04C9B4,"ax",%progbits
	.global _f04C9B4
_f04C9B4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r7, #0
	movs	fp, r2
	mov	r8, r1
	mov	r9, r0
	mov	sl, r7
	mov	r6, r7
	beq _a04CA70
	ldrsb	r5, [r9], #1
	ldrsb	r4, [r8], #1
	orrs	r0, r5, r4
	beq _a04CA70
	cmp	r5, #0
	beq _a04CA08
	cmp	r4, #0
	beq _a04CA10
	cmp	r7, #0
	beq _a04CA18
	cmp	r5, r4
	mov	r7, #0
	beq _a04CA64
	mvn	sl, #0
	b _a04CA70
	mov	sl, #1
	b _a04CA70
	and	r0, r4, #255	@ 0xff
	bl _a04BCD4
	cmp	r0, #0
	beq _a04CA38
	cmp	r5, r4
	mov	r7, #1
	beq _a04CA64
	b _a04CA08
	mov	r0, r5
	bl _a04C5A0
	mov	r2, r0
	mov	r0, r4
	bl _a04C5A0
	sub	r0, r2, r0
	sxtb	r0, r0
	cmp	r0, #0
	beq _a04CA64
	mov	sl, r0
	b _a04CA70
	add	r6, r6, #1
	cmp	r6, fp
	bcc _a04C9D4
	mov	r0, sl
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_04CA78 @ 0x04CA78 (48 B) ---- */
	.section .t04CA78,"ax",%progbits
	.global _f04CA78
_f04CA78:
	mov	r1, r0
	mov	r0, #0
	ldrsb	r2, [r1], #1
	cmp	r2, #0
	beq _a04CAA4
	add	r0, r0, r0, lsl #2
	add	r0, r2, r0, lsl #1
	ldrsb	r2, [r1], #1
	sub	r0, r0, #48	@ 0x30
	cmp	r2, #0
	bne _a04CA8C
	bx	lr

/* ---- f_04CAA8 @ 0x04CAA8 (136 B) ---- */
	.section .t04CAA8,"ax",%progbits
	.global _f04CAA8
_f04CAA8:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	sub	r1, r2, #2
	mov	r5, #0
	cmp	r1, #35	@ 0x23
	strbcs	r5, [r4]
	bcs _a04CAF0
	cmp	r2, #10
	mov	r1, r4
	bne _a04CAE8
	cmp	r0, #0
	bge _a04CAE8
	mov	r3, #45	@ 0x2d
	strb	r3, [r1]
	add	r1, r4, #1
	rsb	r0, r0, #0
	bl _a04C874
	strb	r5, [r0]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	sbfx	r1, r0, #8, #8
	and	r0, r0, #255	@ 0xff
	sxtab	r0, r1, r0
	sxtb	r0, r0
	bx	lr
	ldrh	r2, [r1]
	strb	r2, [r0]
	lsr	r2, r2, #8
	strb	r2, [r0, #1]
	add	r0, r0, #2
	ldrh	r2, [r1], #2
	cmp	r2, #0
	bne _a04CB0C
	bx	lr

/* ---- f_04CB30 @ 0x04CB30 (20 B) ---- */
	.section .t04CB30,"ax",%progbits
	.global _f04CB30
_f04CB30:
	add	r2, r0, #1
	strb	r1, [r0]
	lsr	r0, r1, #8
	strb	r0, [r2]
	bx	lr

/* ---- f_04CB44 @ 0x04CB44 (24 B) ---- */
	.section .t04CB44,"ax",%progbits
	.global _f04CB44
_f04CB44:
	ldrb	r1, [r0, #1]
	movw	r2, #65535	@ 0xffff
	ldrb	r0, [r0]
	and	r1, r2, r1, lsl #8
	orr	r0, r0, r1
	bx	lr

/* ---- f_04CB5C @ 0x04CB5C (36 B) ---- */
	.section .t04CB5C,"ax",%progbits
	.global _f04CB5C
_f04CB5C:
	add	r2, r0, #1
	strb	r1, [r0]
	lsr	r0, r1, #8
	strb	r0, [r2]
	lsr	r0, r0, #8
	strb	r0, [r2, #1]
	lsr	r0, r0, #8
	strb	r0, [r2, #2]
	bx	lr

/* ---- f_04CB80 @ 0x04CB80 (32 B) ---- */
	.section .t04CB80,"ax",%progbits
	.global _f04CB80
_f04CB80:
	ldrb	r1, [r0, #3]
	ldrb	r2, [r0, #2]
	orr	r1, r2, r1, lsl #8
	ldrb	r2, [r0, #1]
	ldrb	r0, [r0]
	orr	r1, r2, r1, lsl #8
	orr	r0, r0, r1, lsl #8
	bx	lr

/* ---- f_04CBA0 @ 0x04CBA0 (48 B) ---- */
	.section .t04CBA0,"ax",%progbits
	.global _f04CBA0
_f04CBA0:
	push	{r3, lr}
	mov	r0, sp
	bl _a04FC20
	ldr	r0, [sp]
	sub	r1, r0, #1
	cmp	r1, #255	@ 0xff
	mvnhi	r0, #71	@ 0x47
	bhi _a04CBCC
	ldr	r1, [pc, #56]	@ 0x4cc00
	add	r0, r1, r0, lsl #2
	ldr	r0, [r0, #-4]
	pop	{r3, pc}

/* ---- f_04CBD0 @ 0x04CBD0 (52 B) ---- */
	.section .t04CBD0,"ax",%progbits
	.global _f04CBD0
_f04CBD0:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, sp
	bl _a04FC20
	ldr	r1, [sp]
	sub	r2, r1, #1
	cmp	r2, #255	@ 0xff
	bhi _a04CBFC
	ldr	r0, [pc, #8]	@ 0x4cc00
	add	r0, r0, r1, lsl #2
	str	r4, [r0, #-4]
	pop	{r3, r4, r5, pc}
	addscs	r4, r7, r0, lsr #32

/* ---- f_04CC04 @ 0x04CC04 (164 B) ---- */
	.section .t04CC04,"ax",%progbits
	.global _f04CC04
_f04CC04:
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldrsb	r1, [r0, #17]
	mov	r4, #0
	ldr	r5, [pc, #324]	@ 0x4cd60
	add	r0, r5, r4, lsl #3
	ldrsb	r0, [r0, #4]
	cmp	r0, r1
	bne _a04CC48
	ldr	r0, [r5, r4, lsl #3]
	cmp	r0, #0
	beq _a04CC74
	mov	r1, #300	@ 0x12c
	bl _a051A8C
	cmp	r0, #0
	beq _a04CC98
	pop	{r4, r5, r6, pc}
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CC18
	mov	r4, #0
	add	r0, r5, r4, lsl #3
	ldrb	r0, [r0, #4]
	cmp	r0, #0
	beq _a04CC7C
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CC58
	mvn	r0, #36	@ 0x24
	pop	{r4, r5, r6, pc}
	ldr	r0, [r5, r4, lsl #3]
	cmp	r0, #0
	beq _a04CC74
	mov	r1, #300	@ 0x12c
	bl _a051A8C
	cmp	r0, #0
	bne _a04CC44
	add	r2, r5, r4, lsl #3
	ldrb	r1, [r6, #17]
	strb	r1, [r2, #4]
	pop	{r4, r5, r6, pc}

/* ---- f_04CCA8 @ 0x04CCA8 (108 B) ---- */
	.section .t04CCA8,"ax",%progbits
	.global _f04CCA8
_f04CCA8:
	push	{r4, r5, r6, lr}
	mov	r4, #0
	ldrsb	r0, [r0, #17]
	ldr	r5, [pc, #164]	@ 0x4cd60
	add	r1, r5, r4, lsl #3
	ldrsb	r1, [r1, #4]
	cmp	r1, r0
	bne _a04CD00
	ldr	r0, [r5, r4, lsl #3]
	cmp	r0, #0
	beq _a04CD0C
	bl _a04F6F8
	ldr	r0, [r5, r4, lsl #3]
	bl _a050268
	movs	r6, r0
	bne _a04CCF4
	add	r2, r5, r4, lsl #3
	mov	r1, #0
	strb	r1, [r2, #4]
	bl _a04F88C
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CCB8
	mvn	r0, #37	@ 0x25
	pop	{r4, r5, r6, pc}

/* ---- f_04CD14 @ 0x04CD14 (92 B) ---- */
	.section .t04CD14,"ax",%progbits
	.global _f04CD14
_f04CD14:
	push	{r4, r5, r6, lr}
	mov	r3, #512	@ 0x200
	ldr	r0, [pc, #60]	@ 0x4cd60
	mov	r2, #40	@ 0x28
	mov	r1, #0
	bl _a04C38C
	ldr	r5, [pc, #44]	@ 0x4cd60
	mov	r4, #0
	ldr	r0, [pc, #48]	@ 0x4cd6c
	add	r1, pc, #36	@ 0x24
	bl _a04D7C8
	cmp	r0, #0
	ble _a04CD5C
	str	r0, [r5, r4, lsl #3]
	bl _a050268
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CD34
	pop	{r4, r5, r6, pc}
	addscs	r4, r7, r0, lsr #8
	svcpl	0x00726964
	rsbeq	r6, sp, r3, ror r5
	subcs	ip, r2, r4, ror #18

/* ---- f_04CD70 @ 0x04CD70 (64 B) ---- */
	.section .t04CD70,"ax",%progbits
	.global _f04CD70
_f04CD70:
	push	{r4, r5, r6, lr}
	mov	r1, #0
	ldr	r5, [pc, #-32]	@ 0x4cd60
	mov	r4, r1
	mov	r6, r1
	ldr	r0, [r5, r4, lsl #3]
	cmp	r0, #0
	beq _a04CD9C
	bl _a04F550
	str	r6, [r5, r4, lsl #3]
	mov	r1, r0
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CD84
	mov	r0, r1
	pop	{r4, r5, r6, pc}

/* ---- f_04CDB0 @ 0x04CDB0 (164 B) ---- */
	.section .t04CDB0,"ax",%progbits
	.global _f04CDB0
_f04CDB0:
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldrsb	r1, [r0, #17]
	mov	r4, #0
	ldr	r5, [pc, #324]	@ 0x4cf0c
	add	r0, r5, r4, lsl #3
	ldrsb	r0, [r0, #4]
	cmp	r0, r1
	bne _a04CDF4
	ldr	r0, [r5, r4, lsl #3]
	cmp	r0, #0
	beq _a04CE20
	mov	r1, #300	@ 0x12c
	bl _a051A8C
	cmp	r0, #0
	beq _a04CE44
	pop	{r4, r5, r6, pc}
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CDC4
	mov	r4, #0
	add	r0, r5, r4, lsl #3
	ldrb	r0, [r0, #4]
	cmp	r0, #0
	beq _a04CE28
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CE04
	mvn	r0, #33	@ 0x21
	pop	{r4, r5, r6, pc}
	ldr	r0, [r5, r4, lsl #3]
	cmp	r0, #0
	beq _a04CE20
	mov	r1, #300	@ 0x12c
	bl _a051A8C
	cmp	r0, #0
	bne _a04CDF0
	add	r2, r5, r4, lsl #3
	ldrb	r1, [r6, #17]
	strb	r1, [r2, #4]
	pop	{r4, r5, r6, pc}

/* ---- f_04CE54 @ 0x04CE54 (108 B) ---- */
	.section .t04CE54,"ax",%progbits
	.global _f04CE54
_f04CE54:
	push	{r4, r5, r6, lr}
	mov	r4, #0
	ldrsb	r0, [r0, #17]
	ldr	r5, [pc, #164]	@ 0x4cf0c
	add	r1, r5, r4, lsl #3
	ldrsb	r1, [r1, #4]
	cmp	r1, r0
	bne _a04CEAC
	ldr	r0, [r5, r4, lsl #3]
	cmp	r0, #0
	beq _a04CEB8
	bl _a04F6F8
	ldr	r0, [r5, r4, lsl #3]
	bl _a050268
	movs	r6, r0
	bne _a04CEA0
	add	r2, r5, r4, lsl #3
	mov	r1, #0
	strb	r1, [r2, #4]
	bl _a04F88C
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CE64
	mvn	r0, #34	@ 0x22
	pop	{r4, r5, r6, pc}

/* ---- f_04CEC0 @ 0x04CEC0 (92 B) ---- */
	.section .t04CEC0,"ax",%progbits
	.global _f04CEC0
_f04CEC0:
	push	{r4, r5, r6, lr}
	mov	r3, #512	@ 0x200
	ldr	r0, [pc, #60]	@ 0x4cf0c
	mov	r2, #40	@ 0x28
	mov	r1, #0
	bl _a04C38C
	ldr	r5, [pc, #44]	@ 0x4cf0c
	mov	r4, #0
	ldr	r0, [pc, #48]	@ 0x4cf18
	add	r1, pc, #36	@ 0x24
	bl _a04D7C8
	cmp	r0, #0
	ble _a04CF08
	str	r0, [r5, r4, lsl #3]
	bl _a050268
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CEE0
	pop	{r4, r5, r6, pc}
	addscs	r4, r7, r8, asr #8
	svcpl	0x00746166
	rsbeq	r6, sp, r3, ror r5
	subcs	ip, r2, r4, ror r9

/* ---- f_04CF1C @ 0x04CF1C (64 B) ---- */
	.section .t04CF1C,"ax",%progbits
	.global _f04CF1C
_f04CF1C:
	push	{r4, r5, r6, lr}
	mov	r1, #0
	ldr	r5, [pc, #-32]	@ 0x4cf0c
	mov	r4, r1
	mov	r6, r1
	ldr	r0, [r5, r4, lsl #3]
	cmp	r0, #0
	beq _a04CF48
	bl _a04F550
	str	r6, [r5, r4, lsl #3]
	mov	r1, r0
	add	r4, r4, #1
	cmp	r4, #5
	blt _a04CF30
	mov	r0, r1
	pop	{r4, r5, r6, pc}

/* ---- f_04CF5C @ 0x04CF5C (28 B) ---- */
	.section .t04CF5C,"ax",%progbits
	.global _f04CF5C
_f04CF5C:
	subs	r2, r0, #0
	mvn	r0, #41	@ 0x29
	ble _a04CF74
	mov	r1, #1000	@ 0x3e8
	mov	r0, r2
	b _a051A8C
	bx	lr

/* ---- f_04CF78 @ 0x04CF78 (24 B) ---- */
	.section .t04CF78,"ax",%progbits
	.global _f04CF78
_f04CF78:
	subs	r1, r0, #0
	mvn	r0, #41	@ 0x29
	ble _a04CF8C
	mov	r0, r1
	b _a050268
	bx	lr

/* ---- f_04CF90 @ 0x04CF90 (132 B) ---- */
	.section .t04CF90,"ax",%progbits
	.global _f04CF90
_f04CF90:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [pc, #96]	@ 0x4d000
	mov	r3, #0
	ldr	r2, [r4, #24]
	ldr	r1, [r0]
	ldr	r0, [r1, #24]
	cmp	r0, r2
	bne _a04CFCC
	cmp	r1, r4
	beq _a04CFCC
	ldr	r0, [r1, #112]	@ 0x70
	str	r0, [r4, #112]	@ 0x70
	mov	r0, r3
	pop	{r4, pc}
	mov	r0, r1
	ldr	r1, [r1]
	ldr	r0, [r0]
	cmp	r0, #0
	bne _a04CFA8
	ldr	r0, [pc, #40]	@ 0x4d010
	add	r1, pc, #24
	bl _a04D7C8
	cmp	r0, #0
	ble _a04CFC8
	str	r0, [r4, #112]	@ 0x70
	pop	{r4, lr}
	b _a050268
	/* 4D000: strdcs	r5, [r3], ip */
	.word 0x208351FC
	/* 4D004: blvs	0x1d2759c */
	.word 0x6B736964
	stclvs	3, cr7, [r5, #-380]!	@ 0xfffffe84
	andeq	r0, r0, r0
	subcs	ip, r2, r4, lsl #19

/* ---- f_04D014 @ 0x04D014 (96 B) ---- */
	.section .t04D014,"ax",%progbits
	.global _f04D014
_f04D014:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [pc, #-36]	@ 0x4d000
	ldr	r2, [r4, #112]	@ 0x70
	ldr	r1, [r0]
	cmp	r2, #0
	mov	r0, #0
	movgt	r5, #0
	ble _a04D070
	ldr	r2, [r4, #24]
	ldr	r0, [r1, #24]
	cmp	r0, r2
	bne _a04D050
	cmp	r1, r4
	strne	r5, [r1, #112]	@ 0x70
	mov	r0, r1
	ldr	r1, [r1]
	ldr	r0, [r0]
	cmp	r0, #0
	bne _a04D038
	ldr	r0, [r4, #112]	@ 0x70
	bl _a04F550
	str	r5, [r4, #112]	@ 0x70
	pop	{r4, r5, r6, pc}

/* ---- f_04D074 @ 0x04D074 (8 B) ---- */
	.section .t04D074,"ax",%progbits
	.global _f04D074
_f04D074:
	ldr	r0, [pc, #128]	@ 0x4d0fc
	mov	r1, #0

/* ---- f_04D07C @ 0x04D07C (36 B) ---- */
	.section .t04D07C,"ax",%progbits
	.global _f04D07C
_f04D07C:
	push	{r4, lr}
	ldr	r0, [r0]
	cmp	r0, #0
	ble _a04D098
	mov	r1, #300	@ 0x12c
	bl _a051A8C
	mov	r1, r0
	mov	r0, r1
	pop	{r4, pc}

/* ---- f_04D0A0 @ 0x04D0A0 (8 B) ---- */
	.section .t04D0A0,"ax",%progbits
	.global _f04D0A0
_f04D0A0:
	ldr	r0, [pc, #84]	@ 0x4d0fc
	mov	r1, #0

/* ---- f_04D0A8 @ 0x04D0A8 (32 B) ---- */
	.section .t04D0A8,"ax",%progbits
	.global _f04D0A8
_f04D0A8:
	push	{r4, lr}
	ldr	r0, [r0]
	cmp	r0, #0
	ble _a04D0C0
	bl _a050268
	mov	r1, r0
	mov	r0, r1
	pop	{r4, pc}

/* ---- f_04D0C8 @ 0x04D0C8 (72 B) ---- */
	.section .t04D0C8,"ax",%progbits
	.global _f04D0C8
_f04D0C8:
	push	{r4, lr}
	mov	r0, #0
	ldr	r4, [pc, #36]	@ 0x4d0fc
	add	r1, pc, #36	@ 0x24
	str	r0, [r4]
	ldr	r0, [pc, #40]	@ 0x4d10c
	bl _a04D7C8
	cmp	r0, #0
	ble _a04D0F8
	str	r0, [r4]
	pop	{r4, lr}
	b _a050268
	pop	{r4, pc}
	addcs	r5, r3, r0, lsl r2
	strbvs	r6, [ip, #-2406]!	@ 0xfffff69a
	svcpl	0x00727473
	rsbeq	r6, sp, r3, ror r5
	umaalcs	ip, r2, r4, r9

/* ---- f_04D110 @ 0x04D110 (8 B) ---- */
	.section .t04D110,"ax",%progbits
	.global _f04D110
_f04D110:
	ldr	r0, [pc, #-28]	@ 0x4d0fc
	mov	r1, #0

/* ---- f_04D118 @ 0x04D118 (32 B) ---- */
	.section .t04D118,"ax",%progbits
	.global _f04D118
_f04D118:
	push	{r4, lr}
	ldr	r0, [r0]
	cmp	r0, #0
	ble _a04D130
	bl _a04F550
	mov	r1, r0
	mov	r0, r1
	pop	{r4, pc}

/* ---- f_04D138 @ 0x04D138 (8 B) ---- */
	.section .t04D138,"ax",%progbits
	.global _f04D138
_f04D138:
	ldr	r0, [pc, #-68]	@ 0x4d0fc
	mov	r1, #0

/* ---- f_04D140 @ 0x04D140 (36 B) ---- */
	.section .t04D140,"ax",%progbits
	.global _f04D140
_f04D140:
	push	{r4, lr}
	ldr	r0, [r0, #4]
	cmp	r0, #0
	ble _a04D15C
	mov	r1, #300	@ 0x12c
	bl _a051A8C
	mov	r1, r0
	mov	r0, r1
	pop	{r4, pc}

/* ---- f_04D164 @ 0x04D164 (8 B) ---- */
	.section .t04D164,"ax",%progbits
	.global _f04D164
_f04D164:
	ldr	r0, [pc, #-112]	@ 0x4d0fc
	mov	r1, #0

/* ---- f_04D16C @ 0x04D16C (32 B) ---- */
	.section .t04D16C,"ax",%progbits
	.global _f04D16C
_f04D16C:
	push	{r4, lr}
	ldr	r0, [r0, #4]
	cmp	r0, #0
	ble _a04D184
	bl _a050268
	mov	r1, r0
	mov	r0, r1
	pop	{r4, pc}

/* ---- f_04D18C @ 0x04D18C (68 B) ---- */
	.section .t04D18C,"ax",%progbits
	.global _f04D18C
_f04D18C:
	push	{r4, lr}
	mov	r0, #0
	ldr	r4, [pc, #-160]	@ 0x4d0fc
	add	r1, pc, #32
	str	r0, [r4, #4]
	ldr	r0, [pc, #36]	@ 0x4d1cc
	bl _a04D7C8
	cmp	r0, #0
	ble _a04D1BC
	str	r0, [r4, #4]
	pop	{r4, lr}
	b _a050268
	pop	{r4, pc}
	/* 4D1C0: cmnvc	r2, #100, 18	@ 0x190000 */
	.word 0x73726964
	/* 4D1C4: cmpvc	pc, #116, 4	@ 0x40000007 */
	.word 0x735F7274
	andeq	r6, r0, r5, ror #26
	subcs	ip, r2, r4, lsr #19

/* ---- f_04D1D0 @ 0x04D1D0 (8 B) ---- */
	.section .t04D1D0,"ax",%progbits
	.global _f04D1D0
_f04D1D0:
	ldr	r0, [pc, #-220]	@ 0x4d0fc
	mov	r1, #0

/* ---- f_04D1D8 @ 0x04D1D8 (32 B) ---- */
	.section .t04D1D8,"ax",%progbits
	.global _f04D1D8
_f04D1D8:
	push	{r4, lr}
	ldr	r0, [r0, #4]
	cmp	r0, #0
	ble _a04D1F0
	bl _a04F550
	mov	r1, r0
	mov	r0, r1
	pop	{r4, pc}

/* ---- f_04D1F8 @ 0x04D1F8 (40 B) ---- */
	.section .t04D1F8,"ax",%progbits
	.global _f04D1F8
_f04D1F8:
	push	{r4, lr}
	ldr	r4, [pc, #-264]	@ 0x4d0fc
	ldr	r0, [r4, #8]
	cmp	r0, #0
	ldrle	r0, [r4, #12]
	ble _a04D21C
	mov	r1, #300	@ 0x12c
	bl _a051A8C
	str	r0, [r4, #12]
	pop	{r4, pc}

/* ---- f_04D220 @ 0x04D220 (36 B) ---- */
	.section .t04D220,"ax",%progbits
	.global _f04D220
_f04D220:
	push	{r4, lr}
	ldr	r4, [pc, #-304]	@ 0x4d0fc
	ldr	r0, [r4, #8]
	cmp	r0, #0
	ldrle	r0, [r4, #12]
	ble _a04D240
	bl _a050268
	str	r0, [r4, #12]
	pop	{r4, pc}

/* ---- f_04D244 @ 0x04D244 (76 B) ---- */
	.section .t04D244,"ax",%progbits
	.global _f04D244
_f04D244:
	push	{r4, lr}
	mov	r0, #0
	ldr	r4, [pc, #-344]	@ 0x4d0fc
	add	r1, pc, #32
	str	r0, [r4, #8]
	ldr	r0, [pc, #36]	@ 0x4d284
	bl _a04D7C8
	cmp	r0, #0
	ble _a04D274
	str	r0, [r4, #8]
	pop	{r4, lr}
	b _a050268
	pop	{r4, pc}
	/* 4D278: cmnvc	r9, #-1744830463	@ 0x98000001 */
	.word 0x73797366
	stclvs	3, cr7, [r5, #-380]!	@ 0xfffffe84
	andeq	r0, r0, r0
	strhcs	ip, [r2], #-148	@ 0xffffff6c
	ldr	r0, [pc, #-404]	@ 0x4d0fc
	mov	r1, #0

/* ---- f_04D290 @ 0x04D290 (32 B) ---- */
	.section .t04D290,"ax",%progbits
	.global _f04D290
_f04D290:
	push	{r4, lr}
	ldr	r0, [r0, #8]
	cmp	r0, #0
	ble _a04D2A8
	bl _a04F550
	mov	r1, r0
	mov	r0, r1
	pop	{r4, pc}

/* ---- f_04D2B0 @ 0x04D2B0 (12 B) ---- */
	.section .t04D2B0,"ax",%progbits
	.global _f04D2B0
_f04D2B0:
	cmp	r0, #65536	@ 0x10000
	movhi	r0, #0
	bxhi	lr

/* ---- f_04D2BC @ 0x04D2BC (80 B) ---- */
	.section .t04D2BC,"ax",%progbits
	.global _f04D2BC
_f04D2BC:
	push	{r3, lr}
	ldr	r0, [pc, #104]	@ 0x4d330
	ldr	r0, [r0]
	cmp	r0, #0
	ble _a04D2E8
	mov	r2, #0
	mov	r1, sp
	bl _a050980
	cmp	r0, #0
	ldreq	r0, [sp]
	beq _a04D2EC
	mov	r0, #0
	pop	{r3, pc}
	mov	r1, r0
	ldr	r0, [pc, #52]	@ 0x4d330
	ldr	r0, [r0]
	cmp	r0, #0
	ble _a04D308
	b _a04FCF0
	bx	lr

/* ---- f_04D30C @ 0x04D30C (8 B) ---- */
	.section .t04D30C,"ax",%progbits
	.global _f04D30C
_f04D30C:
	ldr	r0, [pc, #44]	@ 0x4d340
	add	r1, pc, #28

/* ---- f_04D314 @ 0x04D314 (48 B) ---- */
	.section .t04D314,"ax",%progbits
	.global _f04D314
_f04D314:
	push	{r4, lr}
	bl _a04D8D4
	ldr	r1, [pc, #12]	@ 0x4d330
	cmp	r0, #0
	movle	r0, #0
	str	r0, [r1]
	pop	{r4, pc}
	addcs	r5, r3, r0, lsr #4
	/* 4D334: cmnvc	r9, #-1744830463	@ 0x98000001 */
	.word 0x73797366
	/* 4D338: @ <UNDEFINED> instruction: 0x66706d5f */
	.word 0x66706D5F
	andeq	r0, r0, r0
	subcs	ip, r2, r4, asr #19

/* ---- f_04D344 @ 0x04D344 (24 B) ---- */
	.section .t04D344,"ax",%progbits
	.global _f04D344
_f04D344:
	ldr	r0, [pc, #-28]	@ 0x4d330
	ldr	r0, [r0]
	cmp	r0, #0
	ble _a04D358
	b _a04F374
	bx	lr

/* ---- f_04D35C @ 0x04D35C (4 B) ---- */
	.section .t04D35C,"ax",%progbits
	.global _f04D35C
_f04D35C:
	ldr	r0, [pc, #-52]	@ 0x4d330

/* ---- f_04D360 @ 0x04D360 (48 B) ---- */
	.section .t04D360,"ax",%progbits
	.global _f04D360
_f04D360:
	push	{r3, lr}
	ldr	r0, [r0, #4]
	cmp	r0, #0
	ble _a04D388
	mov	r2, #0
	mov	r1, sp
	bl _a050980
	cmp	r0, #0
	ldreq	r0, [sp]
	beq _a04D38C
	mov	r0, #0
	pop	{r3, pc}

/* ---- f_04D390 @ 0x04D390 (8 B) ---- */
	.section .t04D390,"ax",%progbits
	.global _f04D390
_f04D390:
	mov	r1, r0
	ldr	r0, [pc, #-108]	@ 0x4d330

/* ---- f_04D398 @ 0x04D398 (36 B) ---- */
	.section .t04D398,"ax",%progbits
	.global _f04D398
_f04D398:
	push	{r4, lr}
	mov	r2, #0
	ldr	r0, [r0, #4]
	cmp	r0, #0
	ble _a04D3B4
	bl _a04FCF0
	mov	r2, r0
	mov	r0, r2
	pop	{r4, pc}

/* ---- f_04D3BC @ 0x04D3BC (8 B) ---- */
	.section .t04D3BC,"ax",%progbits
	.global _f04D3BC
_f04D3BC:
	ldr	r0, [pc, #48]	@ 0x4d3f4
	add	r1, pc, #32

/* ---- f_04D3C4 @ 0x04D3C4 (52 B) ---- */
	.section .t04D3C4,"ax",%progbits
	.global _f04D3C4
_f04D3C4:
	push	{r4, lr}
	bl _a04D8D4
	ldr	r1, [pc, #-164]	@ 0x4d330
	cmp	r0, #0
	movle	r2, #0
	strgt	r0, [r1, #4]
	movgt	r0, #0
	strle	r2, [r1, #4]
	pop	{r4, pc}
	/* 4D3E8: cmppl	r9, #402653185	@ 0x18000001 */
	.word 0x53595346
	rsbvc	r5, pc, #32, 14	@ 0x800000
	andeq	r0, r0, fp, rrx
	ldrdcs	ip, [r2], #-152	@ 0xffffff68

/* ---- f_04D3F8 @ 0x04D3F8 (8 B) ---- */
	.section .t04D3F8,"ax",%progbits
	.global _f04D3F8
_f04D3F8:
	ldr	r0, [pc, #-208]	@ 0x4d330
	mov	r1, #0

/* ---- f_04D400 @ 0x04D400 (32 B) ---- */
	.section .t04D400,"ax",%progbits
	.global _f04D400
_f04D400:
	push	{r4, lr}
	ldr	r0, [r0, #4]
	cmp	r0, #0
	ble _a04D418
	bl _a04F374
	mov	r1, r0
	mov	r0, r1
	pop	{r4, pc}

/* ---- f_04D420 @ 0x04D420 (16 B) ---- */
	.section .t04D420,"ax",%progbits
	.global _f04D420
_f04D420:
	push	{r4, lr}
	bl _a014878
	mov	r0, #1
	pop	{r4, pc}

/* ---- f_04D430 @ 0x04D430 (28 B) ---- */
	.section .t04D430,"ax",%progbits
	.global _f04D430
_f04D430:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	mov	r0, sp
	bl _a04FC54
	ldr	r0, [sp, #4]
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04D44C @ 0x04D44C (72 B) ---- */
	.section .t04D44C,"ax",%progbits
	.global _f04D44C
_f04D44C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r6, r0
	ldrb	r7, [r5], #1
	ldrb	r0, [r6], #1
	/* 4D460: blx	0x538c0 */
	.word 0xFA001916
	and	r4, r0, #255	@ 0xff
	mov	r0, r7
	/* 4D46C: blx	0x538c0 */
	.word 0xFA001913
	and	r0, r0, #255	@ 0xff
	cmp	r4, r0
	beq _a04D484
	sub	r0, r4, r0
	pop	{r4, r5, r6, r7, r8, pc}
	cmp	r4, #0
	bne _a04D458
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_04D494 @ 0x04D494 (84 B) ---- */
	.section .t04D494,"ax",%progbits
	.global _f04D494
_f04D494:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r2
	mov	r5, r1
	mov	r6, r0
	subs	r7, r7, #1
	bcc _a04D4E0
	ldrb	r0, [r6], #1
	ldrb	r8, [r5], #1
	/* 4D4B4: blx	0x538c0 */
	.word 0xFA001901
	and	r4, r0, #255	@ 0xff
	mov	r0, r8
	/* 4D4C0: blx	0x538c0 */
	.word 0xFA0018FE
	and	r0, r0, #255	@ 0xff
	cmp	r4, r0
	beq _a04D4D8
	sub	r0, r4, r0
	pop	{r4, r5, r6, r7, r8, pc}
	cmp	r4, #0
	bne _a04D4A4
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_04D4E8 @ 0x04D4E8 (64 B) ---- */
	.section .t04D4E8,"ax",%progbits
	.global _f04D4E8
_f04D4E8:
	subs	r2, r2, #1
	bcc _a04D520
	ldrb	r3, [r0]
	ldrb	ip, [r1]
	cmp	ip, r3
	beq _a04D50C
	and	r0, ip, #255	@ 0xff
	sub	r0, r3, r0
	bx	lr
	cmp	r3, #0
	beq _a04D520
	add	r0, r0, #1
	add	r1, r1, #1
	b _a04D4E8
	mov	r0, #0
	bx	lr

/* ---- f_04D528 @ 0x04D528 (60 B) ---- */
	.section .t04D528,"ax",%progbits
	.global _f04D528
_f04D528:
	mov	ip, r0
	subs	r2, r2, #1
	bcc _a04D55C
	ldrb	r3, [r1], #1
	strb	r3, [r0], #1
	cmp	r3, #0
	bne _a04D52C
	subs	r1, r2, #1
	movcs	r2, #0
	bcc _a04D55C
	strb	r2, [r0], #1
	subs	r1, r1, #1
	bcs _a04D550
	mov	r0, ip
	bx	lr

/* ---- f_04D564 @ 0x04D564 (164 B) ---- */
	.section .t04D564,"ax",%progbits
	.global _f04D564
_f04D564:
	push	{r4, r5, r6}
	cmp	r0, #0
	bne _a04D57C
	ldr	r0, [r2]
	cmp	r0, #0
	beq _a04D5B4
	mov	r6, #0
	ldrb	ip, [r0]
	cmp	ip, #0
	beq _a04D5AC
	mov	r5, r1
	ldrb	r3, [r1]
	cmp	r3, #0
	beq _a04D5C8
	cmp	ip, r3
	bne _a04D5BC
	add	r0, r0, #1
	b _a04D580
	mov	r0, #0
	str	r6, [r2]
	pop	{r4, r5, r6}
	bx	lr
	ldrb	r3, [r5, #1]!
	cmp	r3, #0
	bne _a04D59C
	mov	r5, r0
	mov	r4, r1
	ldrb	r3, [r4], #1
	cmp	ip, r3
	bne _a04D5F8
	cmp	ip, #0
	strbne	r6, [r0], #1
	strne	r0, [r2]
	mov	r0, r5
	streq	r6, [r2]
	pop	{r4, r5, r6}
	bx	lr
	cmp	r3, #0
	bne _a04D5D0
	ldrb	ip, [r0, #1]!
	b _a04D5CC

/* ---- f_04D608 @ 0x04D608 (448 B) ---- */
	.section .t04D608,"ax",%progbits
	.global _f04D608
_f04D608:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movs	r7, r2
	mov	sl, #0
	ldr	r5, [sp]
	bmi _a04D784
	cmp	r7, #1
	beq _a04D784
	cmp	r7, #36	@ 0x24
	bgt _a04D784
	ldrb	r4, [r5], #1
	/* 4D630: blx	0x53850 */
	.word 0xFA001886
	ldr	fp, [r0]
	ldrb	r0, [fp, r4]
	tst	r0, #1
	beq _a04D654
	ldrb	r4, [r5], #1
	ldrb	r0, [fp, r4]
	tst	r0, #1
	bne _a04D644
	cmp	r4, #43	@ 0x2b
	mov	r8, #0
	beq _a04D66C
	cmp	r4, #45	@ 0x2d
	moveq	r8, #1
	bne _a04D670
	ldrb	r4, [r5], #1
	cmp	r4, #0
	beq _a04D784
	cmp	r7, #0
	cmpne	r7, #16
	bne _a04D6B4
	cmp	r4, #48	@ 0x30
	beq _a04D698
	cmp	r7, #0
	bne _a04D6B4
	b _a04D6DC
	ldrb	r0, [r5]
	cmp	r0, #120	@ 0x78
	cmpne	r0, #88	@ 0x58
	bne _a04D68C
	mov	r7, #16
	ldrb	r4, [r5, #1]
	add	r5, r5, #2
	mov	r6, #0
	cmp	r8, #0
	mov	r9, r6
	mov	r1, r7
	beq _a04D6EC
	mov	r0, #-2147483648	@ 0x80000000
	bl _a055148
	mov	r2, r0
	mov	r3, r1
	b _a04D6FC
	cmp	r4, #48	@ 0x30
	movne	r7, #10
	moveq	r7, #8
	b _a04D6B4
	mvn	r0, #-2147483648	@ 0x80000000
	bl _a05435C
	mov	r2, r0
	mov	r3, r1
	ldrb	r0, [fp, r4]
	cmp	r0, #32
	beq _a04D724
	tst	r0, #152	@ 0x98
	beq _a04D770
	cmp	r4, #97	@ 0x61
	subcs	r0, r4, #87	@ 0x57
	subcc	r0, r4, #55	@ 0x37
	and	r0, r0, #255	@ 0xff
	b _a04D72C
	sub	r0, r4, #48	@ 0x30
	and	r0, r0, #255	@ 0xff
	cmp	r0, r7
	bge _a04D770
	cmp	r9, #0
	bne _a04D768
	cmp	r6, r2
	cmpeq	r0, r3
	mov	sl, #1
	bls _a04D764
	cmp	r8, #0
	movne	r6, #-2147483648	@ 0x80000000
	mvneq	r6, #-2147483648	@ 0x80000000
	mov	r9, #1
	mov	r8, #0
	b _a04D768
	mla	r6, r6, r7, r0
	ldrb	r4, [r5], #1
	b _a04D6FC
	cmp	sl, #0
	beq _a04D784
	cmp	sl, #1
	beq _a04D78C
	b _a04D79C
	mov	r6, #0
	b _a04D79C
	cmp	r8, #0
	beq _a04D79C
	cmp	r9, #0
	rsbeq	r6, r6, #0
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq _a04D7BC
	cmp	sl, #0
	ldrdeq	r0, [sp]
	streq	r0, [r1]
	subne	r1, r5, #1
	strne	r1, [r0]
	add	sp, sp, #12
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_04D7C8 @ 0x04D7C8 (44 B) ---- */
	.section .t04D7C8,"ax",%progbits
	.global _f04D7C8
_f04D7C8:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #20
	ldrd	r2, [r0]
	ldr	r0, [r0, #8]
	strd	r0, [sp, #8]
	mov	r1, sp
	mov	r0, #0
	strd	r2, [sp]
	bl _a04EFAC
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04D7F4 @ 0x04D7F4 (52 B) ---- */
	.section .t04D7F4,"ax",%progbits
	.global _f04D7F4
_f04D7F4:
	push	{r4, lr}
	ldm	r0, {r2, r3, r4, ip}
	sub	sp, sp, #32
	stm	sp, {r2, r3, r4, ip}
	ldr	r2, [r0, #16]
	ldr	r0, [r0, #20]
	str	r2, [sp, #16]
	strd	r0, [sp, #20]
	mov	r1, sp
	mov	r0, #0
	bl _a04F174
	add	sp, sp, #32
	pop	{r4, pc}

/* ---- f_04D828 @ 0x04D828 (44 B) ---- */
	.section .t04D828,"ax",%progbits
	.global _f04D828
_f04D828:
	push	{lr}		@ (str lr, [sp, #-4]!)
	ldr	r2, [r0]
	sub	sp, sp, #12
	ldr	r0, [r0, #4]
	str	r2, [sp]
	strd	r0, [sp, #4]
	mov	r1, sp
	mov	r0, #0
	bl _a04E07C
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04D854 @ 0x04D854 (40 B) ---- */
	.section .t04D854,"ax",%progbits
	.global _f04D854
_f04D854:
	push	{lr}		@ (str lr, [sp, #-4]!)
	ldm	r0, {r0, r2, r3, ip}
	sub	sp, sp, #20
	str	r1, [sp, #16]
	mov	r1, sp
	stm	sp, {r0, r2, r3, ip}
	mov	r0, #0
	bl _a04E464
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04D87C @ 0x04D87C (44 B) ---- */
	.section .t04D87C,"ax",%progbits
	.global _f04D87C
_f04D87C:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #20
	ldrd	r2, [r0]
	ldr	r0, [r0, #8]
	strd	r0, [sp, #8]
	mov	r1, sp
	mov	r0, #0
	strd	r2, [sp]
	bl _a04E6FC
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04D8A8 @ 0x04D8A8 (44 B) ---- */
	.section .t04D8A8,"ax",%progbits
	.global _f04D8A8
_f04D8A8:
	push	{lr}		@ (str lr, [sp, #-4]!)
	ldr	r2, [r0]
	sub	sp, sp, #12
	ldr	r0, [r0, #4]
	str	r2, [sp]
	strd	r0, [sp, #4]
	mov	r1, sp
	mov	r0, #0
	bl _a04EDA4
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04D8D4 @ 0x04D8D4 (40 B) ---- */
	.section .t04D8D4,"ax",%progbits
	.global _f04D8D4
_f04D8D4:
	push	{lr}		@ (str lr, [sp, #-4]!)
	ldm	r0, {r0, r2, r3, ip}
	sub	sp, sp, #20
	str	r1, [sp, #16]
	mov	r1, sp
	stm	sp, {r0, r2, r3, ip}
	mov	r0, #0
	bl _a04E938
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04D8FC @ 0x04D8FC (44 B) ---- */
	.section .t04D8FC,"ax",%progbits
	.global _f04D8FC
_f04D8FC:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #20
	ldrd	r2, [r0]
	ldr	r0, [r0, #8]
	strd	r0, [sp, #8]
	mov	r1, sp
	mov	r0, #0
	strd	r2, [sp]
	bl _a04EB84
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04D928 @ 0x04D928 (44 B) ---- */
	.section .t04D928,"ax",%progbits
	.global _f04D928
_f04D928:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #20
	ldrd	r2, [r0]
	ldr	r0, [r0, #8]
	strd	r0, [sp, #8]
	mov	r1, sp
	mov	r0, #0
	strd	r2, [sp]
	bl _a04DE74
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_04D954 @ 0x04D954 (44 B) ---- */
	.section .t04D954,"ax",%progbits
	.global _f04D954
_f04D954:
	ldr	r1, [pc, #32]	@ 0x4d97c
	ldr	r0, [pc, #24]	@ 0x4d978
	ldrb	r1, [r1]
	ldrb	r0, [r0]
	add	r1, r1, #1
	and	r1, r1, #255	@ 0xff
	cmp	r0, r1
	moveq	r0, #0
	bx	lr
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10

/* ---- f_04D980 @ 0x04D980 (328 B) ---- */
	.section .t04D980,"ax",%progbits
	.global _f04D980
_f04D980:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r6, r0
	ldreq	r0, [pc, #276]	@ 0x4daa4
	ldrbeq	r6, [r0]
	ldr	r0, [pc, #272]	@ 0x4daa8
	ldr	r0, [r0]
	cmp	r0, r6
	bcs _a04D9B0
	mvn	r0, #17
	ldr	r1, [pc, #256]	@ 0x4daac
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [pc, #248]	@ 0x4dab0
	svc	0x00000000
	ldr	r0, [pc, #244]	@ 0x4dab4
	add	r0, r0, r6, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a04D9FC
	ldrb	r0, [r4, #5]
	cmp	r0, #0
	beq _a04DA0C
	ldrb	r0, [r4, #38]	@ 0x26
	add	r0, r0, #1
	sxtb	r0, r0
	cmp	r0, #0
	strb	r0, [r4, #38]	@ 0x26
	beq _a04DA8C
	ldr	r0, [pc, #192]	@ 0x4dab8
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [pc, #184]	@ 0x4dabc
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r4, #24]
	ldr	r1, [r4, #20]
	ldr	r2, [r0, #16]
	ldr	r7, [r0, #8]
	add	r1, r1, r2
	ldr	r2, [r0, #4]
	ldr	r0, [pc, #148]	@ 0x4dac0
	tst	r7, #1
	str	r1, [r1, #-24]	@ 0xffffffe8
	sub	r5, r1, #72	@ 0x48
	str	r2, [r1, #-72]	@ 0xffffffb8
	ldr	r0, [r0]
	orrne	r0, r0, #32
	str	r0, [r5, #60]	@ 0x3c
	bl _a0557A0
	ldr	r1, [r5, #60]	@ 0x3c
	orr	r0, r0, r1
	mov	r1, r6
	str	r0, [r5, #60]	@ 0x3c
	ldr	r0, [pc, #100]	@ 0x4dac4
	str	r0, [r5, #52]	@ 0x34
	mov	r0, #0
	str	r7, [r5, #68]	@ 0x44
	str	r5, [r4]
	strb	r0, [r4, #8]
	strb	r0, [r4, #9]
	str	r0, [r4, #32]
	mov	r0, #16
	strb	r0, [r4, #5]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b _a053414
	mov	r0, #255	@ 0xff
	strb	r0, [r4, #38]	@ 0x26
	ldr	r0, [pc, #32]	@ 0x4dabc
	svc	0x00000000
	mvn	r0, #42	@ 0x2a
	pop	{r4, r5, r6, r7, r8, pc}
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 4DAAC: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4DAB0: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r4, ror #22
	/* 4DAB8: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 4DABC: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 4DAC0: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208002D0
	andscs	pc, r4, ip, ror #18

/* ---- f_04DAC8 @ 0x04DAC8 (784 B) ---- */
	.section .t04DAC8,"ax",%progbits
	.global _f04DAC8
_f04DAC8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	movs	r6, r0
	ldr	r9, [pc, #724]	@ 0x4ddac
	mov	r5, r1
	ldr	r7, [pc, #712]	@ 0x4dda8
	moveq	r0, #1
	movne	r0, #0
	ldr	r1, [r9, #40]	@ 0x28
	cmp	r0, #0
	ldrbne	r6, [r7]
	cmp	r1, r5
	mvncc	r0, #16
	bcc _a04DB20
	ldr	r1, [r9]
	cmp	r1, r6
	bcc _a04DB1C
	ldr	r1, [pc, #672]	@ 0x4ddb0
	ldrb	r1, [r1]
	cmp	r1, #0
	cmpne	r0, #0
	beq _a04DB2C
	mvn	r0, #17
	ldr	r1, [pc, #652]	@ 0x4ddb4
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #644]	@ 0x4ddb8
	svc	0x00000000
	ldr	r0, [pc, #640]	@ 0x4ddbc
	add	r0, r0, r6, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a04DB70
	ldrb	r2, [r4, #5]
	cmp	r2, #0
	beq _a04DB80
	cmp	r5, #0
	ldreq	r0, [r4, #24]
	ldrsh	r3, [r4, #36]	@ 0x24
	ldreq	r5, [r0, #12]
	cmp	r3, #0
	bne _a04DBA0
	b _a04DB90
	ldr	r0, [pc, #584]	@ 0x4ddc0
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #568]	@ 0x4ddc0
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	and	r0, r2, #252	@ 0xfc
	cmp	r0, #148	@ 0x94
	movne	r0, #1
	bne _a04DBA4
	mov	r0, #0
	ldr	r8, [pc, #536]	@ 0x4ddc4
	cmp	r0, #0
	bne _a04DC28
	ldrsb	r0, [r4, #4]
	cmp	r0, r5
	ble _a04DC18
	ldr	r0, [r9, #40]	@ 0x28
	cmp	r3, #0
	beq _a04DC10
	add	r1, r8, r3, lsl #2
	ldr	r3, [r1, #-4]
	ldr	ip, [r3, #4]
	ldrsb	r1, [r3, #11]
	cmp	ip, #3
	bne _a04DBF8
	cmp	r5, r1
	bge _a04DBF8
	ldr	r0, [pc, #464]	@ 0x4ddc0
	svc	0x00000000
	mvn	r0, #27
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrsh	r3, [r3, #8]
	cmp	r1, #0
	cmpne	r0, r1
	movgt	r0, r1
	cmp	r3, #0
	bne _a04DBC8
	cmp	r0, r5
	bge _a04DC28
	strb	r5, [r4, #39]	@ 0x27
	ldr	r0, [pc, #420]	@ 0x4ddc8
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	sxtb	r9, r5
	strb	r9, [r4, #39]	@ 0x27
	cmp	r2, #16
	ldrsb	r1, [r4, #4]
	strb	r9, [r4, #4]
	beq _a04DC94
	cmp	r2, #80	@ 0x50
	bcc _a04DD9C
	ldr	r0, [r4, #16]
	ldrb	r2, [r0, #1]
	cmp	r2, #254	@ 0xfe
	beq _a04DC6C
	sub	r1, r1, r9
	sub	r0, r0, r1
	mov	r2, r6
	mov	r1, r4
	bl _a052914
	ldrb	r1, [r4, #5]
	and	r0, r1, #252	@ 0xfc
	cmp	r0, #148	@ 0x94
	beq _a04DD10
	cmp	r0, #96	@ 0x60
	beq _a04DD5C
	and	r0, r1, #240	@ 0xf0
	cmp	r0, #192	@ 0xc0
	beq _a04DD7C
	b _a04DD9C
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	bne _a04DD9C
	add	r0, r7, r5
	mov	r2, r6
	mov	r1, r4
	bl _a052914
	ldrb	r0, [r7]
	ldr	r1, [pc, #272]	@ 0x4ddcc
	cmp	r0, r6
	bne _a04DCCC
	ldrsb	r2, [r1]
	cmp	r5, r2
	bge _a04DCE0
	cmp	r0, r6
	beq _a04DCEC
	ldrsb	r2, [r1]
	cmp	r5, r2
	bgt _a04DCEC
	ldr	r0, [pc, #232]	@ 0x4ddd0
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	cmp	r0, r6
	bne _a04DD04
	ldr	r0, [pc, #216]	@ 0x4ddd4
	strb	r9, [r0]
	cmp	r9, #0
	strbne	r9, [r1]
	ldr	r0, [pc, #188]	@ 0x4ddc8
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	add	r0, r8, r0, lsl #2
	ldr	r2, [r0, #-4]
	ldr	r0, [r2, #4]
	cmp	r0, #2
	addeq	r0, r2, #12
	moveq	r1, #1
	bne _a04DD9C
	ldrb	r3, [r0]
	cmp	r3, #0
	addeq	r0, r0, #1
	addeq	r1, r1, #1
	beq _a04DD34
	ldrsb	r0, [r2, #11]
	cmp	r0, r1
	ldrbne	r0, [r2, #10]
	/* 4DD54: blne	0x52e04 */
	.word 0x1B00142A
	b _a04DD9C
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	bl _a052CC8
	cmp	r0, #0
	beq _a04DD9C
	ldr	r0, [pc, #88]	@ 0x4ddd0
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	bl _a052A68
	cmp	r0, #0
	beq _a04DD9C
	ldr	r0, [pc, #56]	@ 0x4ddd0
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #36]	@ 0x4ddc8
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 4DDB0: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4DDB4: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4DDB8: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r4, ror #22
	/* 4DDC0: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	addscs	r6, r4, r8, lsl #31
	/* 4DDC8: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	addcs	r0, r0, r3, lsl #6
	andscs	r5, r5, r4, asr #8
	/* 4DDD4: strdcs	r0, [r0], ip */
	.word 0x208002FC

/* ---- f_04DDD8 @ 0x04DDD8 (156 B) ---- */
	.section .t04DDD8,"ax",%progbits
	.global _f04DDD8
_f04DDD8:
	push	{r4, r5, r6, lr}
	cmn	r1, #1
	mov	r5, r1
	mov	r4, r0
	moveq	r0, #0
	beq _a04DE0C
	cmp	r4, #0
	beq _a04DE08
	ldr	r0, [pc, #92]	@ 0x4de5c
	ldr	r0, [r0, #8]
	cmp	r0, r4
	bcs _a04DE18
	mvn	r0, #17
	ldr	r1, [pc, #76]	@ 0x4de60
	str	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #68]	@ 0x4de64
	svc	0x00000000
	ldr	r0, [pc, #64]	@ 0x4de68
	add	r0, r0, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	beq _a04DE4C
	ldr	r1, [r0, #4]
	and	r1, r1, r5
	str	r1, [r0, #4]
	ldr	r0, [pc, #36]	@ 0x4de6c
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #28]	@ 0x4de70
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, pc}
	andscs	r4, r6, r4, asr #10
	/* 4DE60: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4DE64: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #26
	/* 4DE6C: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 4DE70: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04DE74 @ 0x04DE74 (520 B) ---- */
	.section .t04DE74,"ax",%progbits
	.global _f04DE74
_f04DE74:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movs	r5, r0
	ldr	r0, [pc, #480]	@ 0x4e064
	mov	r9, r1
	moveq	r6, #1
	movne	r6, #0
	mov	r8, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	mvnne	r0, #24
	beq _a04DEAC
	ldr	r1, [pc, #448]	@ 0x4e068
	str	r0, [r1]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r4, [pc, #440]	@ 0x4e06c
	ldr	r0, [r4, #76]	@ 0x4c
	cmp	r0, r5
	mvncc	r0, #17
	bcc _a04DEA0
	ldr	r0, [pc, #424]	@ 0x4e070
	svc	0x00000000
	cmp	r6, #0
	ldrne	r0, [pc, #416]	@ 0x4e074
	ldrne	r5, [r4, #76]	@ 0x4c
	beq _a04DF3C
	add	r1, r0, r5, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	beq _a04DF00
	subs	r5, r5, #1
	bne _a04DED8
	ldr	r0, [pc, #384]	@ 0x4e078
	svc	0x00000000
	mvn	r0, #33	@ 0x21
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	str	r5, [sp]
	ldrb	r0, [r9]
	ldr	fp, [r9, #4]
	tst	r0, #1
	ldrne	r0, [r4, #40]	@ 0x28
	moveq	r7, #0
	subne	r7, r0, #1
	cmp	fp, #0
	add	r4, r7, #28
	moveq	r6, #0
	beq _a04DF70
	ldr	r6, [r9, #8]
	cmp	r6, #0
	beq _a04DF64
	b _a04DF70
	ldr	r0, [pc, #304]	@ 0x4e074
	add	r0, r0, r5, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	streq	r0, [sp]
	beq _a04DF04
	ldr	r0, [pc, #284]	@ 0x4e078
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, r4, #3
	bic	r8, r0, #3
	add	r4, r8, fp, lsl #2
	mov	r0, r9
	bl _a016184
	cmp	r0, #0
	movne	sl, #0
	beq _a04E03C
	mov	r0, r4
	bl _a053648
	movs	r4, r0
	beq _a04E04C
	cmp	sl, #0
	ldr	r0, [pc, #212]	@ 0x4e074
	add	r0, r0, r5, lsl #2
	str	r4, [r0, #-4]
	streq	r9, [r4]
	beq _a04DFC0
	add	r0, r4, sl
	mov	r2, #16
	str	r0, [r4]
	mov	r1, r9
	bl _a0534CC
	cmp	r8, #0
	mov	r1, #0
	addne	r6, r4, r8
	cmp	r7, #0
	str	r6, [r4, #4]
	add	r0, r6, fp, lsl #2
	str	r6, [r4, #8]
	str	r6, [r4, #12]
	str	r0, [r4, #16]
	mov	r0, #254	@ 0xfe
	strh	fp, [r4, #20]
	strh	r1, [r4, #22]
	strb	r1, [r4, #24]
	strb	r0, [r4, #25]
	mov	r0, r1
	blt _a04E020
	add	r2, r4, r0
	add	r0, r0, #1
	cmp	r0, r7
	strb	r1, [r2, #26]
	ble _a04E000
	cmp	r7, #0
	moveq	r1, #254	@ 0xfe
	beq _a04E024
	mov	r1, #255	@ 0xff
	add	r0, r0, r4
	strb	r1, [r0, #26]
	ldr	r0, [pc, #68]	@ 0x4e078
	svc	0x00000000
	ldr	r0, [sp]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, r4, #3
	bic	sl, r0, #3
	add	r4, sl, #16
	b _a04DF84
	ldr	r0, [pc, #36]	@ 0x4e078
	svc	0x00000000
	ldr	r1, [pc, #12]	@ 0x4e068
	mvn	r0, #4
	str	r0, [r1]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 4E064: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4E068: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 4E070: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #30
	/* 4E078: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04E07C @ 0x04E07C (428 B) ---- */
	.section .t04E07C,"ax",%progbits
	.global _f04E07C
_f04E07C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r4, r0
	ldr	r0, [pc, #388]	@ 0x4e210
	mov	r7, r1
	moveq	r6, #1
	movne	r6, #0
	ldrb	r0, [r0]
	ldr	sl, [pc, #372]	@ 0x4e214
	cmp	r0, #0
	mvnne	r0, #24
	beq _a04E0B0
	str	r0, [sl]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r5, [pc, #352]	@ 0x4e218
	ldr	r0, [r5, #8]
	cmp	r0, r4
	mvncc	r0, #17
	bcc _a04E0A8
	ldr	r0, [pc, #336]	@ 0x4e21c
	svc	0x00000000
	cmp	r6, #0
	ldr	r9, [pc, #328]	@ 0x4e220
	ldrne	r4, [r5, #8]
	beq _a04E1C8
	add	r0, r9, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	beq _a04E104
	subs	r4, r4, #1
	bne _a04E0DC
	ldr	r0, [pc, #296]	@ 0x4e224
	svc	0x00000000
	mvn	r0, #33	@ 0x21
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r8, r4
	ldrb	r0, [r7]
	tst	r0, #1
	ldrne	r0, [r5, #40]	@ 0x28
	moveq	r6, #0
	subne	r6, r0, #1
	mov	r0, r7
	add	r5, r6, #12
	bl _a016184
	cmp	r0, #0
	movne	fp, #0
	beq _a04E1EC
	mov	r0, r5
	bl _a053648
	movs	r5, r0
	beq _a04E1FC
	add	r0, r9, r4, lsl #2
	cmp	fp, #0
	str	r5, [r0, #-4]
	streq	r7, [r5]
	beq _a04E16C
	add	r0, r5, fp
	mov	r2, #12
	str	r0, [r5]
	mov	r1, r7
	bl _a0534CC
	ldr	r0, [r7, #4]
	cmp	r6, #0
	movge	r1, #0
	str	r0, [r5, #4]
	ldrb	r0, [r7]
	strb	r0, [r5, #8]
	mov	r0, #0
	blt _a04E1AC
	add	r2, r5, r0
	add	r0, r0, #1
	cmp	r0, r6
	strb	r1, [r2, #9]
	ble _a04E18C
	cmp	r6, #0
	moveq	r1, #254	@ 0xfe
	beq _a04E1B0
	mov	r1, #255	@ 0xff
	add	r0, r0, r5
	strb	r1, [r0, #9]
	ldr	r0, [pc, #100]	@ 0x4e224
	svc	0x00000000
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r0, r9, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	moveq	r8, #0
	beq _a04E108
	ldr	r0, [pc, #64]	@ 0x4e224
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r0, r5, #3
	bic	fp, r0, #3
	add	r5, fp, #12
	b _a04E134
	ldr	r0, [pc, #32]	@ 0x4e224
	svc	0x00000000
	mvn	r0, #4
	str	r0, [sl]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* 4E210: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4E214: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 4E21C: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #26
	/* 4E224: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04E228 @ 0x04E228 (572 B) ---- */
	.section .t04E228,"ax",%progbits
	.global _f04E228
_f04E228:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r4, r0
	ldr	r0, [pc, #520]	@ 0x4e440
	mov	r6, r1
	moveq	r9, #1
	movne	r9, #0
	ldrb	r0, [r0]
	ldr	r7, [pc, #504]	@ 0x4e444
	cmp	r0, #0
	mvnne	r0, #24
	bne _a04E3E8
	ldr	r5, [pc, #492]	@ 0x4e448
	ldr	r0, [r5, #84]	@ 0x54
	cmp	r0, r4
	mvncc	r0, #17
	bcc _a04E3E8
	mov	r0, r1
	bl _a0161AC
	cmp	r0, #0
	bne _a04E3E8
	ldr	r0, [pc, #460]	@ 0x4e44c
	svc	0x00000000
	cmp	r9, #0
	ldr	r8, [pc, #452]	@ 0x4e450
	ldrne	r4, [r5, #84]	@ 0x54
	beq _a04E2C0
	add	r0, r8, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	beq _a04E2B8
	subs	r4, r4, #1
	bne _a04E290
	ldr	r0, [pc, #420]	@ 0x4e454
	svc	0x00000000
	mvn	r0, #33	@ 0x21
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r9, r4
	b _a04E2E0
	add	r0, r8, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	beq _a04E2E0
	ldr	r0, [pc, #380]	@ 0x4e454
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r0, #20
	bl _a053648
	movs	r5, r0
	mvn	fp, #4
	beq _a04E358
	mov	r0, r6
	bl _a016214
	ldr	r1, [pc, #340]	@ 0x4e458
	cmp	r0, r1
	bne _a04E388
	ldr	r0, [pc, #332]	@ 0x4e45c
	ldrb	r0, [r0]
	bl _a053648
	movs	sl, r0
	beq _a04E36C
	ldr	r0, [pc, #312]	@ 0x4e45c
	ldr	r1, [pc, #304]	@ 0x4e458
	ldrb	r2, [r0]
	mov	r0, sl
	bl _a0534CC
	ldr	r0, [pc, #296]	@ 0x4e460
	ldrb	r1, [r0]
	str	r5, [sl, r1]
	mov	r1, r6
	ldrb	r0, [r0]
	add	r0, r0, sl
	str	r0, [r5, #12]
	mov	r0, sl
	bl _a0161D4
	b _a04E408
	ldr	r0, [pc, #244]	@ 0x4e454
	svc	0x00000000
	mov	r0, fp
	str	fp, [r7]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r1, #20
	mov	r0, r5
	bl _a05366C
	ldr	r0, [pc, #212]	@ 0x4e454
	svc	0x00000000
	mov	r0, fp
	b _a04E3E8
	mov	r0, r6
	bl _a016214
	ldr	r1, [pc, #200]	@ 0x4e460
	ldrb	r1, [r1]
	add	r1, r1, r0
	ldr	r0, [r1]
	cmp	r0, #0
	streq	r5, [r1]
	streq	r1, [r5, #12]
	beq _a04E408
	ldr	r1, [r0, #8]
	cmp	r1, #0
	beq _a04E400
	mov	r2, r1
	ldr	r1, [r1, #12]
	add	r0, r0, #8
	cmp	r1, r0
	beq _a04E3F0
	mov	r1, #20
	mov	r0, r5
	bl _a05366C
	ldr	r0, [pc, #112]	@ 0x4e454
	svc	0x00000000
	mvn	r0, #27
	str	r0, [r7]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r1, [r2, #8]
	mov	r0, r2
	cmp	r1, #0
	bne _a04E3BC
	str	r5, [r0, #8]!
	str	r0, [r5, #12]
	ldr	r0, [r6, #12]
	str	r0, [r5]
	ldr	r0, [r6, #4]
	str	r0, [r5, #4]
	mov	r0, #0
	str	r0, [r5, #8]
	ldr	r0, [r6, #8]
	str	r0, [r5, #16]
	add	r0, r8, r4, lsl #2
	str	r5, [r0, #-4]
	ldr	r0, [pc, #28]	@ 0x4e454
	svc	0x00000000
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* 4E440: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4E444: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 4E44C: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r7, r4, r8
	/* 4E454: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	andscs	r5, r5, r8, asr #15
	andscs	r5, r5, r1, lsr #16
	andscs	r5, r5, r0, lsr #16

/* ---- f_04E464 @ 0x04E464 (664 B) ---- */
	.section .t04E464,"ax",%progbits
	.global _f04E464
_f04E464:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movs	r5, r0
	ldr	r0, [pc, #624]	@ 0x4e6e4
	sub	sp, sp, #12
	mov	r6, r1
	moveq	r7, #1
	movne	r7, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	mvnne	r0, #24
	beq _a04E4A0
	ldr	r1, [pc, #592]	@ 0x4e6e8
	str	r0, [r1]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r6, #4]
	cmp	r0, #0
	ldrne	r0, [r6, #8]
	cmpne	r0, #65536	@ 0x10000
	mvncs	r0, #16
	bcs _a04E490
	ldr	r4, [pc, #556]	@ 0x4e6ec
	ldr	r0, [r4, #16]
	cmp	r0, r5
	mvncc	r0, #17
	bcc _a04E490
	ldr	r0, [pc, #540]	@ 0x4e6f0
	svc	0x00000000
	cmp	r7, #0
	ldrne	r0, [pc, #532]	@ 0x4e6f4
	ldrne	r5, [r4, #16]
	beq _a04E568
	add	r1, r0, r5, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	beq _a04E510
	subs	r5, r5, #1
	bne _a04E4E4
	ldr	r0, [pc, #500]	@ 0x4e6f8
	svc	0x00000000
	add	sp, sp, #12
	mvn	r0, #33	@ 0x21
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	str	r5, [sp, #4]
	ldr	r0, [r6]
	tst	r0, #1
	ldrne	r1, [r4, #40]	@ 0x28
	moveq	r8, #0
	subne	r8, r1, #1
	tst	r0, #4
	ldrne	r7, [r4, #40]	@ 0x28
	add	sl, r8, #24
	moveq	r7, #1
	add	r0, sl, r7
	add	r4, r0, #1
	mov	r0, r6
	bl _a016184
	cmp	r0, #0
	movne	fp, #0
	beq _a04E594
	ldr	r0, [r6, #12]
	ldr	r9, [r6, #8]
	cmp	r0, #0
	bne _a04E5DC
	b _a04E5A4
	ldr	r0, [pc, #388]	@ 0x4e6f4
	add	r0, r0, r5, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	streq	r0, [sp, #4]
	beq _a04E514
	ldr	r0, [pc, #368]	@ 0x4e6f8
	svc	0x00000000
	add	sp, sp, #12
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, r4, #3
	bic	fp, r0, #3
	add	r4, fp, #20
	b _a04E554
	cmp	r9, #0
	beq _a04E5DC
	mov	r0, r9
	bl _a0535FC
	cmp	r0, #0
	str	r0, [sp]
	bne _a04E5E0
	ldr	r0, [pc, #304]	@ 0x4e6f8
	svc	0x00000000
	ldr	r1, [pc, #280]	@ 0x4e6e8
	mvn	r0, #32
	str	r0, [r1]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	str	r0, [sp]
	mov	r0, r4
	bl _a053648
	movs	r4, r0
	beq _a04E6C8
	cmp	fp, #0
	ldr	r0, [pc, #248]	@ 0x4e6f4
	add	r0, r0, r5, lsl #2
	str	r4, [r0, #-4]
	streq	r6, [r4]
	beq _a04E61C
	add	r0, r4, fp
	mov	r2, #20
	str	r0, [r4]
	mov	r1, r6
	bl _a0534CC
	cmp	r9, #0
	mov	r2, #0
	ldrne	r0, [sp]
	moveq	r0, #0
	cmp	r8, #0
	str	r0, [r4, #4]
	strh	r2, [r4, #8]
	strh	r2, [r4, #10]
	strh	r9, [r4, #12]
	strh	r9, [r4, #14]
	ldrh	r0, [r6, #4]
	strh	r0, [r4, #16]
	mov	r0, r2
	blt _a04E674
	add	r1, r4, r0
	add	r0, r0, #1
	cmp	r0, r8
	strb	r2, [r1, #19]
	ble _a04E654
	cmp	r8, #0
	moveq	r1, #254	@ 0xfe
	beq _a04E678
	mov	r1, #255	@ 0xff
	add	r0, r0, r4
	cmp	r7, #0
	strb	r1, [r0, #19]
	add	r0, r4, sl
	mov	r1, #0
	strb	sl, [r4, #18]
	ble _a04E6A4
	add	r1, r1, #1
	cmp	r7, r1
	strb	r2, [r0], #1
	bgt _a04E694
	cmp	r7, #1
	moveq	r1, #254	@ 0xfe
	movne	r1, #255	@ 0xff
	strb	r1, [r0]
	ldr	r0, [pc, #60]	@ 0x4e6f8
	svc	0x00000000
	ldr	r0, [sp, #4]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #40]	@ 0x4e6f8
	svc	0x00000000
	ldr	r1, [pc, #16]	@ 0x4e6e8
	mvn	r0, #4
	str	r0, [r1]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 4E6E4: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4E6E8: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 4E6F0: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, lsl #29
	/* 4E6F8: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04E6FC @ 0x04E6FC (572 B) ---- */
	.section .t04E6FC,"ax",%progbits
	.global _f04E6FC
_f04E6FC:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r0, [pc, #528]	@ 0x4e91c
	mov	r9, r1
	ldrb	r0, [r0]
	cmp	r0, #0
	mvnne	r0, #24
	beq _a04E728
	ldr	r1, [pc, #508]	@ 0x4e920
	str	r0, [r1]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r5, [pc, #500]	@ 0x4e924
	ldr	r0, [r5, #12]
	cmp	r0, r4
	mvncc	r0, #17
	bcc _a04E71C
	ldr	r0, [pc, #484]	@ 0x4e928
	svc	0x00000000
	cmp	r4, #0
	beq _a04E774
	ldr	r0, [pc, #472]	@ 0x4e92c
	add	r0, r0, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	streq	r0, [sp]
	beq _a04E7BC
	ldr	r0, [pc, #452]	@ 0x4e930
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r2, [pc, #440]	@ 0x4e934
	ldr	r4, [r2]
	cmp	r4, #0
	beq _a04E8C8
	ldr	r0, [pc, #416]	@ 0x4e92c
	add	r1, r0, r4, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	beq _a04E7B0
	subs	r4, r4, #1
	beq _a04E8D4
	add	r1, r0, r4, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	bne _a04E798
	sub	r0, r4, #1
	str	r4, [sp]
	str	r0, [r2]
	ldr	r0, [r9]
	tst	r0, #1
	ldrne	r1, [r5, #40]	@ 0x28
	moveq	r7, #0
	subne	r7, r1, #1
	tst	r0, #2
	ldr	r0, [r9, #8]
	moveq	r6, #1
	ldrne	r6, [r9, #4]
	add	fp, r7, #12
	cmp	r0, #0
	movne	r8, #0
	beq _a04E8E4
	mov	r0, r9
	bl _a016184
	cmp	r0, #0
	movne	sl, #0
	beq _a04E8F4
	mov	r0, fp
	bl _a053648
	movs	r5, r0
	beq _a04E904
	cmp	r8, #0
	ldr	r0, [pc, #268]	@ 0x4e92c
	add	r0, r0, r4, lsl #2
	addne	r4, r5, r8
	str	r5, [r0, #-4]
	strb	r6, [r5, #4]
	strb	fp, [r5, #5]
	strb	r8, [r5, #6]
	ldreq	r4, [r9, #8]
	cmp	sl, #0
	streq	r9, [r5]
	beq _a04E858
	add	r0, r5, sl
	mov	r2, #16
	str	r0, [r5]
	mov	r1, r9
	bl _a0534CC
	mov	r0, #0
	cmp	r6, #0
	mov	r1, r0
	ble _a04E880
	str	r1, [r4]
	add	r0, r0, #1
	str	r1, [r4, #4]!
	cmp	r6, r0
	add	r4, r4, #4
	bgt _a04E868
	cmp	r7, #0
	mov	r0, #0
	blt _a04E8AC
	add	r2, r5, r0
	add	r0, r0, #1
	cmp	r0, r7
	strb	r1, [r2, #7]
	ble _a04E88C
	cmp	r7, #0
	moveq	r1, #254	@ 0xfe
	beq _a04E8B0
	mov	r1, #255	@ 0xff
	add	r0, r0, r5
	strb	r1, [r0, #7]
	ldr	r0, [pc, #112]	@ 0x4e930
	svc	0x00000000
	ldr	r0, [sp]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #96]	@ 0x4e930
	svc	0x00000000
	b _a04E8DC
	ldr	r0, [pc, #84]	@ 0x4e930
	svc	0x00000000
	mvn	r0, #33	@ 0x21
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, fp, #3
	bic	r8, r0, #3
	add	fp, r8, r6, lsl #3
	b _a04E7F0
	add	r0, fp, #3
	bic	sl, r0, #3
	add	fp, sl, #16
	b _a04E804
	ldr	r0, [pc, #36]	@ 0x4e930
	svc	0x00000000
	ldr	r1, [pc, #12]	@ 0x4e920
	mvn	r0, #4
	str	r0, [r1]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 4E91C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4E920: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 4E928: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #28
	/* 4E930: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 4E934: ldrdcs	r0, [r0], r8 */
	.word 0x208002D8

/* ---- f_04E938 @ 0x04E938 (588 B) ---- */
	.section .t04E938,"ax",%progbits
	.global _f04E938
_f04E938:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movs	r4, r0
	ldr	r0, [pc, #548]	@ 0x4eb6c
	mov	r7, r1
	moveq	r6, #1
	movne	r6, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	mvnne	r0, #24
	beq _a04E96C
	ldr	r1, [pc, #520]	@ 0x4eb70
	str	r0, [r1]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r5, [pc, #512]	@ 0x4eb74
	ldr	r0, [r5, #28]
	cmp	r0, r4
	mvncc	r0, #17
	bcc _a04E960
	ldr	r1, [r7, #8]
	cmp	r1, #0
	ldrne	r0, [r7, #4]
	cmpne	r0, #0
	mvneq	r0, #16
	beq _a04E960
	add	r1, r1, #3
	bic	r9, r1, #3
	cmp	r9, #4
	movcc	r9, #4
	mul	r0, r0, r9
	str	r0, [sp]
	ldr	r0, [pc, #448]	@ 0x4eb78
	svc	0x00000000
	cmp	r6, #0
	ldrne	r0, [pc, #440]	@ 0x4eb7c
	ldrne	r4, [r5, #28]
	beq _a04EA04
	add	r1, r0, r4, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	beq _a04E9F0
	subs	r4, r4, #1
	bne _a04E9C8
	ldr	r0, [pc, #408]	@ 0x4eb80
	svc	0x00000000
	mvn	r0, #33	@ 0x21
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	sl, r4
	ldr	r6, [r7, #12]
	cmp	r6, #0
	bne _a04EA3C
	b _a04EA2C
	ldr	r0, [pc, #368]	@ 0x4eb7c
	add	r0, r0, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	moveq	sl, #0
	beq _a04E9F4
	ldr	r0, [pc, #348]	@ 0x4eb80
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp]
	bl _a0535FC
	movs	r6, r0
	beq _a04EA6C
	ldrb	r0, [r7]
	tst	r0, #1
	ldrne	r0, [r5, #40]	@ 0x28
	moveq	r8, #0
	subne	r8, r0, #1
	mov	r0, r7
	add	r5, r8, #20
	bl _a016184
	cmp	r0, #0
	movne	fp, #0
	bne _a04EA84
	b _a04EB44
	ldr	r0, [pc, #268]	@ 0x4eb80
	svc	0x00000000
	ldr	r1, [pc, #244]	@ 0x4eb70
	mvn	r0, #32
	str	r0, [r1]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, r5
	bl _a053648
	movs	r5, r0
	beq _a04EB54
	cmp	fp, #0
	ldr	r0, [pc, #220]	@ 0x4eb7c
	add	r0, r0, r4, lsl #2
	str	r5, [r0, #-4]
	streq	r7, [r5]
	beq _a04EAC0
	add	r0, r5, fp
	mov	r2, #20
	str	r0, [r5]
	mov	r1, r7
	bl _a0534CC
	str	r6, [r5, #4]
	str	r6, [r5, #8]
	ldr	r0, [sp]
	str	r0, [r5, #12]
	ldrh	r0, [r7, #4]
	strh	r0, [r5, #16]
	ldr	r0, [r7, #4]
	subs	r0, r0, #1
	beq _a04EAF8
	add	r1, r6, r9
	subs	r0, r0, #1
	str	r1, [r6]
	mov	r6, r1
	bne _a04EAE4
	mov	r1, #0
	cmp	r8, #0
	str	r1, [r6]
	blt _a04EB28
	add	r2, r5, r0
	add	r0, r0, #1
	cmp	r0, r8
	strb	r1, [r2, #18]
	ble _a04EB08
	cmp	r8, #0
	moveq	r1, #254	@ 0xfe
	beq _a04EB2C
	mov	r1, #255	@ 0xff
	add	r0, r0, r5
	strb	r1, [r0, #18]
	ldr	r0, [pc, #68]	@ 0x4eb80
	svc	0x00000000
	mov	r0, sl
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, r5, #3
	bic	fp, r0, #3
	add	r5, fp, #20
	b _a04EA84
	ldr	r0, [pc, #36]	@ 0x4eb80
	svc	0x00000000
	ldr	r1, [pc, #12]	@ 0x4eb70
	mvn	r0, #4
	str	r0, [r1]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 4EB6C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4EB70: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 4EB78: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #29
	/* 4EB80: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04EB84 @ 0x04EB84 (544 B) ---- */
	.section .t04EB84,"ax",%progbits
	.global _f04EB84
_f04EB84:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r4, r0
	ldr	r0, [pc, #504]	@ 0x4ed8c
	mov	r7, r1
	moveq	r6, #1
	movne	r6, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	mvnne	r0, #24
	bne _a04EBD0
	ldr	r5, [pc, #476]	@ 0x4ed90
	cmp	r6, #0
	bne _a04EBDC
	cmp	r4, #0
	beq _a04EBCC
	ldr	r0, [r5, #24]
	cmp	r0, r4
	bcs _a04EBDC
	mvn	r0, #17
	ldr	r1, [pc, #444]	@ 0x4ed94
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #436]	@ 0x4ed98
	svc	0x00000000
	cmp	r6, #0
	beq _a04EC44
	ldr	r4, [r5, #24]
	ldr	r0, [pc, #420]	@ 0x4ed9c
	add	r1, r0, r4, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	beq _a04EC1C
	subs	r4, r4, #1
	beq _a04EC34
	add	r1, r0, r4, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	bne _a04EC04
	mov	sl, r4
	ldr	r9, [r7, #8]
	ldr	fp, [r7, #4]
	cmp	r9, #0
	bne _a04EC7C
	b _a04EC6C
	ldr	r0, [pc, #356]	@ 0x4eda0
	svc	0x00000000
	mvn	r0, #33	@ 0x21
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #336]	@ 0x4ed9c
	add	r0, r0, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	moveq	sl, #0
	beq _a04EC20
	ldr	r0, [pc, #316]	@ 0x4eda0
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r0, fp
	bl _a0535FC
	movs	r9, r0
	beq _a04ECAC
	ldrb	r0, [r7]
	tst	r0, #1
	ldrne	r0, [r5, #40]	@ 0x28
	moveq	r6, #0
	subne	r6, r0, #1
	mov	r0, r7
	add	r5, r6, #20
	bl _a016184
	cmp	r0, #0
	movne	r8, #0
	bne _a04ECC4
	b _a04ED64
	ldr	r0, [pc, #236]	@ 0x4eda0
	svc	0x00000000
	ldr	r1, [pc, #216]	@ 0x4ed94
	mvn	r0, #32
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r0, r5
	bl _a053648
	movs	r5, r0
	beq _a04ED74
	mov	r1, fp
	mov	r0, r9
	bl _a051FC0
	ldr	r0, [pc, #180]	@ 0x4ed9c
	cmp	r8, #0
	add	r0, r0, r4, lsl #2
	str	r5, [r0, #-4]
	streq	r7, [r5]
	beq _a04ED0C
	add	r0, r5, r8
	mov	r2, #16
	str	r0, [r5]
	mov	r1, r7
	bl _a0534CC
	str	r9, [r5, #4]
	cmp	r6, #0
	str	r9, [r5, #8]
	mov	r0, #0
	movge	r1, #0
	str	fp, [r5, #12]
	blt _a04ED48
	add	r2, r5, r0
	add	r0, r0, #1
	cmp	r0, r6
	strb	r1, [r2, #16]
	ble _a04ED28
	cmp	r6, #0
	moveq	r1, #254	@ 0xfe
	beq _a04ED4C
	mov	r1, #255	@ 0xff
	add	r0, r0, r5
	strb	r1, [r0, #16]
	ldr	r0, [pc, #68]	@ 0x4eda0
	svc	0x00000000
	mov	r0, sl
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r0, r5, #3
	bic	r8, r0, #3
	add	r5, r8, #16
	b _a04ECC4
	ldr	r0, [pc, #36]	@ 0x4eda0
	svc	0x00000000
	ldr	r1, [pc, #16]	@ 0x4ed94
	mvn	r0, #4
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* 4ED8C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	andscs	r4, r6, r4, asr #10
	/* 4ED94: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4ED98: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, asr #29
	/* 4EDA0: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04EDA4 @ 0x04EDA4 (520 B) ---- */
	.section .t04EDA4,"ax",%progbits
	.global _f04EDA4
_f04EDA4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r9, r1
	movs	r4, r0
	ldr	r5, [pc, #476]	@ 0x4ef94
	ldr	r7, [r9]
	moveq	r6, #1
	ldr	r0, [pc, #468]	@ 0x4ef98
	movne	r6, #0
	cmp	r7, #3
	ldreq	r8, [r9, #4]
	ldrne	r8, [r5, #40]	@ 0x28
	ldrb	r0, [r0]
	cmp	r0, #0
	mvnne	r0, #24
	bne _a04EE18
	ldr	r0, [r5, #80]	@ 0x50
	cmp	r0, r4
	mvncc	r0, #17
	bcc _a04EE18
	cmp	r7, #3
	mvngt	r0, #10
	bgt _a04EE18
	bne _a04EE24
	cmp	r8, #0
	beq _a04EE14
	ldr	r0, [r5, #40]	@ 0x28
	cmp	r0, r8
	bcs _a04EE24
	mvn	r0, #16
	ldr	r1, [pc, #380]	@ 0x4ef9c
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #372]	@ 0x4efa0
	svc	0x00000000
	cmp	r6, #0
	beq _a04EF44
	ldr	r4, [r5, #80]	@ 0x50
	ldr	r0, [pc, #356]	@ 0x4efa4
	add	r1, r0, r4, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	beq _a04EE64
	subs	r4, r4, #1
	beq _a04EF34
	add	r1, r0, r4, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	bne _a04EE4C
	mov	sl, r4
	cmp	r7, #0
	ldrne	r0, [r5, #40]	@ 0x28
	moveq	r6, #0
	subne	r6, r0, #1
	mov	r0, r9
	add	r5, r6, #16
	bl _a016184
	cmp	r0, #0
	movne	fp, #0
	beq _a04EF6C
	mov	r0, r5
	bl _a053648
	movs	r5, r0
	beq _a04EF7C
	cmp	fp, #0
	ldr	r0, [pc, #248]	@ 0x4efa4
	add	r0, r0, r4, lsl #2
	str	r5, [r0, #-4]
	streq	r9, [r5]
	beq _a04EECC
	add	r0, r5, fp
	mov	r2, #12
	str	r0, [r5]
	mov	r1, r9
	bl _a0534CC
	cmp	r7, #2
	mov	r1, #0
	movlt	r0, #0
	sxtbge	r0, r8
	strb	r0, [r5, #11]
	cmp	r6, #0
	strb	r1, [r5, #10]
	mov	r0, r1
	strh	r1, [r5, #8]
	str	r7, [r5, #4]
	blt _a04EF18
	add	r2, r5, r0
	add	r0, r0, #1
	cmp	r0, r6
	strb	r1, [r2, #12]
	ble _a04EEF8
	cmp	r6, #0
	moveq	r1, #254	@ 0xfe
	beq _a04EF1C
	mov	r1, #255	@ 0xff
	add	r0, r0, r5
	strb	r1, [r0, #12]
	ldr	r0, [pc, #124]	@ 0x4efa8
	svc	0x00000000
	mov	r0, sl
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #108]	@ 0x4efa8
	svc	0x00000000
	mvn	r0, #33	@ 0x21
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #88]	@ 0x4efa4
	add	r0, r0, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	moveq	sl, #0
	beq _a04EE68
	ldr	r0, [pc, #68]	@ 0x4efa8
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r0, r5, #3
	bic	fp, r0, #3
	add	r5, fp, #12
	b _a04EE90
	ldr	r0, [pc, #36]	@ 0x4efa8
	svc	0x00000000
	ldr	r1, [pc, #16]	@ 0x4ef9c
	mvn	r0, #4
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	andscs	r4, r6, r4, asr #10
	/* 4EF98: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4EF9C: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4EFA0: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, lsl #31
	/* 4EFA8: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04EFAC @ 0x04EFAC (456 B) ---- */
	.section .t04EFAC,"ax",%progbits
	.global _f04EFAC
_f04EFAC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r4, r0
	ldr	r0, [pc, #416]	@ 0x4f15c
	mov	r7, r1
	moveq	r6, #1
	movne	r6, #0
	ldrb	r0, [r0]
	ldr	sl, [pc, #400]	@ 0x4f160
	cmp	r0, #0
	mvnne	r0, #24
	bne _a04F008
	ldr	r5, [pc, #388]	@ 0x4f164
	ldr	r0, [r5, #4]
	cmp	r4, r0
	mvnhi	r0, #17
	bhi _a04F008
	ldr	r0, [r7, #8]
	cmp	r0, #65536	@ 0x10000
	bcs _a04F004
	ldr	r1, [r7, #4]
	cmp	r0, r1
	bcs _a04F010
	mvn	r0, #16
	str	r0, [sl]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #336]	@ 0x4f168
	svc	0x00000000
	cmp	r6, #0
	ldr	r9, [pc, #328]	@ 0x4f16c
	ldrne	r4, [r5, #4]
	beq _a04F114
	add	r0, r9, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	beq _a04F050
	subs	r4, r4, #1
	bne _a04F028
	ldr	r0, [pc, #296]	@ 0x4f170
	svc	0x00000000
	mvn	r0, #33	@ 0x21
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r8, r4
	ldrb	r0, [r7]
	tst	r0, #1
	ldrne	r0, [r5, #40]	@ 0x28
	moveq	r6, #0
	subne	r6, r0, #1
	mov	r0, r7
	add	r5, r6, #12
	bl _a016184
	cmp	r0, #0
	movne	fp, #0
	beq _a04F138
	mov	r0, r5
	bl _a053648
	movs	r5, r0
	beq _a04F148
	add	r0, r9, r4, lsl #2
	cmp	fp, #0
	str	r5, [r0, #-4]
	streq	r7, [r5]
	beq _a04F0B8
	add	r0, r5, fp
	mov	r2, #16
	str	r0, [r5]
	mov	r1, r7
	bl _a0534CC
	ldrh	r0, [r7, #4]
	cmp	r6, #0
	movge	r1, #0
	strh	r0, [r5, #4]
	ldrh	r0, [r7, #8]
	strh	r0, [r5, #6]
	mov	r0, #0
	blt _a04F0F8
	add	r2, r5, r0
	add	r0, r0, #1
	cmp	r0, r6
	strb	r1, [r2, #8]
	ble _a04F0D8
	cmp	r6, #0
	moveq	r1, #254	@ 0xfe
	beq _a04F0FC
	mov	r1, #255	@ 0xff
	add	r0, r0, r5
	strb	r1, [r0, #8]
	ldr	r0, [pc, #100]	@ 0x4f170
	svc	0x00000000
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r0, r9, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	moveq	r8, #0
	beq _a04F054
	ldr	r0, [pc, #64]	@ 0x4f170
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r0, r5, #3
	bic	fp, r0, #3
	add	r5, fp, #16
	b _a04F080
	ldr	r0, [pc, #32]	@ 0x4f170
	svc	0x00000000
	mvn	r0, #4
	str	r0, [sl]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* 4F15C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4F160: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 4F168: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #24
	/* 4F170: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04F174 @ 0x04F174 (512 B) ---- */
	.section .t04F174,"ax",%progbits
	.global _f04F174
_f04F174:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r4, r0
	ldr	r0, [pc, #472]	@ 0x4f35c
	mov	r7, r1
	moveq	r5, #1
	movne	r5, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	mvnne	r0, #24
	beq _a04F1A8
	ldr	r1, [pc, #444]	@ 0x4f360
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r6, [pc, #436]	@ 0x4f364
	ldr	r0, [r6]
	cmp	r0, r4
	mvncc	r0, #17
	bcc _a04F19C
	ldr	r0, [r7, #12]
	ldr	r1, [r6, #40]	@ 0x28
	cmp	r0, r1
	mvngt	r0, #16
	bgt _a04F19C
	ldr	r0, [pc, #400]	@ 0x4f368
	svc	0x00000000
	cmp	r5, #0
	ldrne	r0, [pc, #392]	@ 0x4f36c
	ldrne	r4, [r6]
	beq _a04F254
	add	r1, r0, r4, lsl #2
	ldr	r1, [r1, #-4]
	cmp	r1, #0
	beq _a04F210
	subs	r4, r4, #1
	bne _a04F1E8
	ldr	r0, [pc, #360]	@ 0x4f370
	svc	0x00000000
	mvn	r0, #33	@ 0x21
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r8, r4
	mov	r0, r7
	bl _a016184
	cmp	r0, #0
	moveq	sl, #68	@ 0x44
	movne	sl, #40	@ 0x28
	moveq	r9, #40	@ 0x28
	movne	r9, #0
	mov	r0, sl
	bl _a053648
	movs	r5, r0
	beq _a04F27C
	ldr	r6, [r7, #20]
	ldr	fp, [r7, #16]
	cmp	r6, #0
	beq _a04F294
	b _a04F2A4
	ldr	r0, [pc, #272]	@ 0x4f36c
	add	r0, r0, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	moveq	r8, #0
	beq _a04F214
	ldr	r0, [pc, #252]	@ 0x4f370
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #236]	@ 0x4f370
	svc	0x00000000
	ldr	r1, [pc, #212]	@ 0x4f360
	mvn	r0, #4
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r0, fp
	bl _a0535E0
	movs	r6, r0
	beq _a04F338
	mov	sl, #0
	ldr	r0, [pc, #188]	@ 0x4f36c
	cmp	r9, #0
	add	r0, r0, r4, lsl #2
	str	r5, [r0, #-4]
	strb	sl, [r5, #5]
	strb	sl, [r5, #38]	@ 0x26
	strh	sl, [r5, #36]	@ 0x24
	streq	r7, [r5, #24]
	beq _a04F2E0
	add	r0, r5, r9
	mov	r2, #28
	str	r0, [r5, #24]
	mov	r1, r7
	bl _a0534CC
	ldrb	r0, [r7, #12]
	lsl	r1, r4, #24
	orr	r1, r1, r4, lsl #16
	strb	r0, [r5, #4]
	orr	r1, r1, r4, lsl #8
	strb	r0, [r5, #39]	@ 0x27
	sub	r0, fp, #72	@ 0x48
	str	r6, [r5, #20]!
	orr	r1, r1, r4
	lsr	r0, r0, #2
	str	sl, [r5, #8]
	subs	r0, r0, #1
	str	r1, [r6], #4
	bne _a04F30C
	ldr	r0, [pc, #80]	@ 0x4f370
	svc	0x00000000
	ldrb	r0, [r7]
	tst	r0, #2
	movne	r0, r4
	/* 4F32C: blne	0x4d980 */
	.word 0x1BFFF993
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r1, sl
	mov	r0, r5
	bl _a05366C
	ldr	r0, [pc, #36]	@ 0x4f370
	svc	0x00000000
	ldr	r1, [pc, #12]	@ 0x4f360
	mvn	r0, #32
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* 4F35C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4F360: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 4F368: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r4, ror #22
	/* 4F370: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04F374 @ 0x04F374 (476 B) ---- */
	.section .t04F374,"ax",%progbits
	.global _f04F374
_f04F374:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r0, [pc, #420]	@ 0x4f528
	mov	r6, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	mvnne	r0, #24
	bne _a04F3B0
	cmp	r4, #0
	beq _a04F3AC
	ldr	r0, [pc, #392]	@ 0x4f52c
	ldr	r0, [r0, #28]
	cmp	r0, r4
	bcs _a04F3BC
	mvn	r0, #17
	ldr	r1, [pc, #376]	@ 0x4f530
	str	r0, [r1]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #368]	@ 0x4f534
	svc	0x00000000
	ldr	r0, [pc, #364]	@ 0x4f538
	add	r0, r0, r4, lsl #2
	str	r0, [sp]
	ldr	r8, [r0, #-4]
	cmp	r8, #0
	beq _a04F3EC
	ldr	r0, [r8, #4]
	cmp	r0, #0
	beq _a04F3FC
	b _a04F47C
	ldr	r0, [pc, #328]	@ 0x4f53c
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r0, [r8, #18]
	add	r5, r8, #18
	cmp	r0, #254	@ 0xfe
	bcs _a04F47C
	mvn	sl, #50	@ 0x32
	ldr	r9, [pc, #296]	@ 0x4f540
	mov	fp, #16
	ands	r7, r0, #255	@ 0xff
	beq _a04F470
	add	r0, r9, r7, lsl #2
	ldr	r4, [r0, #-4]
	ldr	r0, [r4]
	str	sl, [r0]
	ldrb	r0, [r4, #5]
	tst	r0, #2
	beq _a04F448
	mov	r1, r7
	mov	r0, r4
	bl _a0529B0
	strb	fp, [r4, #5]
	mov	r1, r7
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	mov	r0, r4
	beq _a04F4C0
	bl _a0528C8
	ldrb	r7, [r5]
	cmp	r7, #0
	bne _a04F420
	ldrb	r0, [r5, #1]!
	cmp	r0, #254	@ 0xfe
	bcc _a04F418
	ldr	r0, [r8]
	ldr	r0, [r0, #12]
	cmp	r0, #0
	ldrdeq	r0, [r8, #8]
	/* 4F48C: bleq	0x53620 */
	.word 0x0B001063
	mov	r4, #20
	ldrb	r0, [r8, #19]
	cmp	r0, #254	@ 0xfe
	bcs _a04F4AC
	ldr	r0, [pc, #132]	@ 0x4f52c
	ldr	r0, [r0, #40]	@ 0x28
	add	r4, r0, #19
	ldr	r0, [r8]
	bl _a016184
	cmp	r0, #0
	bne _a04F4F0
	b _a04F4E4
	bl _a0533E4
	ldr	r0, [pc, #120]	@ 0x4f544
	ldrsb	r1, [r4, #4]
	ldrsb	r0, [r0]
	cmp	r1, r0
	movlt	r0, #1
	movge	r0, #0
	orr	r6, r6, r0
	b _a04F464
	add	r0, r4, #3
	bic	r0, r0, #3
	add	r4, r0, #20
	mov	r0, r8
	mov	r1, r4
	bl _a05366C
	ldr	r0, [sp]
	mov	r1, #0
	cmp	r6, #0
	str	r1, [r0, #-4]
	beq _a04F51C
	ldr	r0, [pc, #48]	@ 0x4f548
	svc	0x00000000
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #40]	@ 0x4f54c
	svc	0x00000000
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 4F528: strdcs	r0, [r0], lr */
	.word 0x208002FE
	andscs	r4, r6, r4, asr #10
	/* 4F530: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4F534: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #29
	/* 4F53C: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, r3, lsl #6
	andscs	r5, r5, r4, asr #8
	/* 4F54C: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_04F550 @ 0x04F550 (424 B) ---- */
	.section .t04F550,"ax",%progbits
	.global _f04F550
_f04F550:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r4, r0
	ldr	r0, [pc, #368]	@ 0x4f6d0
	mov	r8, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	mvnne	r0, #24
	bne _a04F58C
	cmp	r4, #0
	beq _a04F588
	ldr	sl, [pc, #340]	@ 0x4f6d4
	ldr	r0, [sl, #4]
	cmp	r0, r4
	bcs _a04F598
	mvn	r0, #17
	ldr	r1, [pc, #324]	@ 0x4f6d8
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #316]	@ 0x4f6dc
	svc	0x00000000
	ldr	r0, [pc, #312]	@ 0x4f6e0
	add	r9, r0, r4, lsl #2
	ldr	r7, [r9, #-4]
	cmp	r7, #0
	beq _a04F5C4
	ldrh	r0, [r7, #4]
	cmp	r0, #0
	beq _a04F5D4
	b _a04F66C
	ldr	r0, [pc, #280]	@ 0x4f6e4
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldrb	r5, [r7, #8]
	add	r6, r7, #8
	ldr	fp, [pc, #260]	@ 0x4f6e8
	cmp	r5, #0
	beq _a04F660
	add	r0, fp, r5, lsl #2
	ldr	r4, [r0, #-4]
	mvn	r0, #50	@ 0x32
	ldr	r1, [r4]
	str	r0, [r1]
	ldrb	r0, [r4, #5]
	tst	r0, #2
	beq _a04F614
	mov	r1, r5
	mov	r0, r4
	bl _a0529B0
	mov	r0, #16
	mov	r1, r5
	strb	r0, [r4, #5]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	mov	r0, r4
	beq _a04F63C
	bl _a0528C8
	ldrb	r5, [r6]
	b _a04F5E0
	bl _a0533E4
	ldr	r0, [pc, #164]	@ 0x4f6ec
	ldrsb	r1, [r4, #4]
	ldrsb	r0, [r0]
	cmp	r1, r0
	movlt	r0, #1
	movge	r0, #0
	orr	r8, r8, r0
	b _a04F634
	ldrb	r5, [r6, #1]!
	cmp	r5, #254	@ 0xfe
	blt _a04F5E0
	ldrb	r0, [r7, #9]
	mov	r4, #12
	cmp	r0, #254	@ 0xfe
	ldrcc	r0, [sl, #40]	@ 0x28
	addcc	r4, r0, #11
	ldr	r0, [r7]
	bl _a016184
	cmp	r0, #0
	bne _a04F69C
	add	r0, r4, #3
	bic	r0, r0, #3
	add	r4, r0, #16
	mov	r0, r7
	mov	r1, r4
	bl _a05366C
	mov	r0, #0
	cmp	r8, #0
	str	r0, [r9, #-4]
	beq _a04F6C4
	ldr	r0, [pc, #48]	@ 0x4f6f0
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #40]	@ 0x4f6f4
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* 4F6D0: strdcs	r0, [r0], lr */
	.word 0x208002FE
	andscs	r4, r6, r4, asr #10
	/* 4F6D8: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4F6DC: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #24
	/* 4F6E4: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, r3, lsl #6
	andscs	r5, r5, r4, asr #8
	/* 4F6F4: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_04F6F8 @ 0x04F6F8 (200 B) ---- */
	.section .t04F6F8,"ax",%progbits
	.global _f04F6F8
_f04F6F8:
	push	{r4, r5, r6, lr}
	ldr	r0, [pc, #152]	@ 0x4f79c
	svc	0x00000000
	ldr	r0, [pc, #148]	@ 0x4f7a0
	ldrb	r1, [r0]
	mvn	r5, #24
	ldr	r4, [pc, #140]	@ 0x4f7a4
	tst	r1, #1
	beq _a04F740
	ldr	r0, [pc, #132]	@ 0x4f7a8
	ldrb	r0, [r0]
	tst	r0, #128	@ 0x80
	beq _a04F790
	ldr	r0, [pc, #120]	@ 0x4f7ac
	svc	0x00000000
	mov	r0, r5
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r1, [pc, #104]	@ 0x4f7b0
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a04F770
	ldr	r2, [pc, #96]	@ 0x4f7b8
	ldr	r1, [pc, #88]	@ 0x4f7b4
	ldrb	r2, [r2]
	ldrb	r1, [r1]
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	cmp	r1, r2
	bne _a04F784
	ldr	r0, [pc, #52]	@ 0x4f7ac
	svc	0x00000000
	mov	r0, r5
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldrb	r1, [r0]
	orr	r1, r1, #9
	strb	r1, [r0]
	ldr	r0, [pc, #36]	@ 0x4f7bc
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	/* 4F79C: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	/* 4F7A0: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	/* 4F7A4: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4F7A8: strdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208002F0
	/* 4F7AC: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 4F7B0: strdcs	r0, [r0], lr */
	.word 0x208002FE
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 4F7BC: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_04F7C0 @ 0x04F7C0 (204 B) ---- */
	.section .t04F7C0,"ax",%progbits
	.global _f04F7C0
_f04F7C0:
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldr	r0, [pc, #156]	@ 0x4f86c
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a04F808
	ldr	r0, [pc, #144]	@ 0x4f870
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a04F808
	ldr	r0, [pc, #132]	@ 0x4f874
	ldrb	r4, [r0]
	ldr	r0, [pc, #128]	@ 0x4f878
	ldrb	r0, [r0]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r4, r0
	bne _a04F818
	mvn	r0, #24
	ldr	r1, [pc, #104]	@ 0x4f87c
	str	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #96]	@ 0x4f880
	add	r0, r0, r4, lsl #2
	ldr	r5, [r0, #-4]
	ldr	r0, [pc, #88]	@ 0x4f884
	svc	0x00000000
	cmp	r6, #0
	beq _a04F85C
	mov	r2, r4
	mov	r1, r5
	mov	r0, r6
	bl _a053374
	mov	r0, #50	@ 0x32
	mov	r1, r4
	strb	r0, [r5, #5]
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a0534A4
	ldr	r0, [pc, #36]	@ 0x4f888
	svc	0x00000000
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	/* 4F86C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4F870: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 4F87C: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	addscs	r6, r4, r4, ror #22
	/* 4F884: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	/* 4F888: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04F88C @ 0x04F88C (4 B) ---- */
	.section .t04F88C,"ax",%progbits
	.global _f04F88C
_f04F88C:
	ldr	r0, [pc, #176]	@ 0x4f944

/* ---- f_04F890 @ 0x04F890 (220 B) ---- */
	.section .t04F890,"ax",%progbits
	.global _f04F890
_f04F890:
	push	{r4, lr}
	svc	0x00000000
	ldr	r0, [pc, #168]	@ 0x4f948
	ldrb	r1, [r0]
	tst	r1, #1
	beq _a04F938
	ldr	r1, [pc, #156]	@ 0x4f94c
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a04F8D8
	ldr	r2, [pc, #148]	@ 0x4f954
	ldr	r1, [pc, #140]	@ 0x4f950
	ldrb	r2, [r2]
	ldrb	r1, [r1]
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	cmp	r1, r2
	bne _a04F8F0
	ldr	r0, [pc, #120]	@ 0x4f958
	svc	0x00000000
	ldr	r1, [pc, #116]	@ 0x4f95c
	mvn	r0, #24
	str	r0, [r1]
	pop	{r4, pc}
	ldrb	r1, [r0]
	tst	r1, #16
	ldrb	r1, [r0]
	bicne	r1, r1, #8
	strbne	r1, [r0]
	bne _a04F938
	bic	r1, r1, #9
	strb	r1, [r0]
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a04F938
	ldr	r0, [pc, #60]	@ 0x4f960
	ldrb	r0, [r0]
	cmp	r0, #0
	beq _a04F938
	ldr	r0, [pc, #48]	@ 0x4f964
	svc	0x00000000
	pop	{r4, pc}
	ldr	r0, [pc, #40]	@ 0x4f968
	svc	0x00000000
	pop	{r4, pc}
	/* 4F944: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	/* 4F948: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	/* 4F94C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 4F958: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 4F95C: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4F960: strdcs	r0, [r0], sp */
	.word 0x208002FD
	andscs	r5, r5, r0, lsr r6
	/* 4F968: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_04F96C @ 0x04F96C (4 B) ---- */
	.section .t04F96C,"ax",%progbits
	.global _f04F96C
_f04F96C:
	ldr	r0, [pc, #404]	@ 0x4fb08

/* ---- f_04F970 @ 0x04F970 (260 B) ---- */
	.section .t04F970,"ax",%progbits
	.global _f04F970
_f04F970:
	push	{r4, r5, r6, lr}
	ldrb	r1, [r0]
	mov	r6, #0
	ldr	r0, [pc, #392]	@ 0x4fb0c
	cmp	r1, #0
	ldrbeq	r1, [r0]
	cmpeq	r1, #0
	bne _a04F9B0
	ldr	r2, [pc, #380]	@ 0x4fb14
	ldr	r4, [pc, #372]	@ 0x4fb10
	ldrb	r2, [r2]
	ldrb	r1, [r4]
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	cmp	r1, r2
	bne _a04F9C4
	mvn	r1, #24
	ldr	r2, [pc, #348]	@ 0x4fb18
	str	r1, [r2]
	strb	r6, [r0]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #336]	@ 0x4fb1c
	svc	0x00000000
	ldrb	r5, [r4]
	ldr	r0, [pc, #328]	@ 0x4fb20
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	ldr	r0, [r4, #24]
	ldrb	r0, [r0, #12]
	strb	r0, [r4, #4]
	strb	r0, [r4, #39]	@ 0x27
	ldr	r0, [r4, #28]
	cmp	r0, #0
	beq _a04FA08
	mov	r1, #1
	str	r6, [r0]
	strh	r1, [r0, #8]
	str	r6, [r0, #4]
	mov	r1, r5
	mov	r0, r4
	bl _a0528C8
	ldrsh	r0, [r4, #36]	@ 0x24
	cmp	r0, #0
	beq _a04FA28
	bl _a05380C
	strh	r6, [r4, #36]	@ 0x24
	ldrsb	r0, [r4, #38]	@ 0x26
	cmp	r0, #0
	strble	r6, [r4, #5]
	ble _a04FA68
	sub	r0, r0, #1
	mov	r3, r5
	strb	r0, [r4, #38]	@ 0x26
	ldr	r0, [r4, #24]
	ldr	r1, [r4, #20]
	ldr	r2, [r0, #16]
	add	r1, r1, r2
	mov	r2, r4
	sub	ip, r1, #72	@ 0x48
	ldr	r1, [r0, #4]
	mov	r0, ip
	bl _a055748
	ldr	r0, [pc, #180]	@ 0x4fb24
	svc	0x00000000
	pop	{r4, r5, r6, pc}

/* ---- f_04FA74 @ 0x04FA74 (184 B) ---- */
	.section .t04FA74,"ax",%progbits
	.global _f04FA74
_f04FA74:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, [r2, #24]
	mov	r7, r3
	mov	r5, r2
	ldr	r6, [r0, #8]
	add	r0, r4, #72	@ 0x48
	str	r0, [r4, #48]	@ 0x30
	ldr	r0, [pc, #140]	@ 0x4fb28
	tst	r6, #1
	str	r1, [r4]
	ldr	r0, [r0]
	orrne	r0, r0, #32
	str	r0, [r4, #60]	@ 0x3c
	bl _a0557A0
	ldr	r1, [r4, #60]	@ 0x3c
	mov	r2, r7
	orr	r0, r0, r1
	ldr	r1, [pc, #76]	@ 0x4fb10
	str	r0, [r4, #60]	@ 0x3c
	sub	r0, pc, #352	@ 0x160
	str	r0, [r4, #52]	@ 0x34
	mov	r0, #0
	str	r6, [r4, #68]	@ 0x44
	str	r4, [r5]
	strb	r0, [r5, #8]
	strb	r0, [r5, #9]
	str	r0, [r5, #32]
	mov	r0, #16
	strb	r0, [r5, #5]
	ldrsb	r0, [r5, #39]	@ 0x27
	add	r0, r0, r1
	mov	r1, r5
	bl _a0527B0
	ldr	r0, [pc, #32]	@ 0x4fb24
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, pc}
	/* 4FB08: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4FB0C: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 4FB18: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4FB1C: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r4, ror #22
	andscs	r5, r5, r4, ror #12
	/* 4FB28: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208002D0

/* ---- f_04FB2C @ 0x04FB2C (244 B) ---- */
	.section .t04FB2C,"ax",%progbits
	.global _f04FB2C
_f04FB2C:
	push	{r4, r5, r6, lr}
	movs	r4, r0
	ldr	r2, [pc, #200]	@ 0x4fc04
	mov	r5, r1
	ldr	r1, [pc, #188]	@ 0x4fc00
	moveq	r0, #1
	movne	r0, #0
	cmp	r0, #0
	ldr	r2, [r2]
	ldrbne	r4, [r1]
	cmp	r2, r4
	bcc _a04FB70
	ldr	r2, [pc, #164]	@ 0x4fc08
	ldrb	r2, [r2]
	cmp	r2, #0
	cmpne	r0, #0
	beq _a04FB80
	mvn	r0, #17
	ldr	r1, [pc, #144]	@ 0x4fc0c
	str	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldrb	r0, [r1]
	ldr	r6, [pc, #132]	@ 0x4fc10
	cmp	r0, r4
	bne _a04FBA8
	add	r0, r6, r0, lsl #2
	ldr	r0, [r0, #-4]
	ldrsb	r0, [r0, #4]
	str	r0, [r5]
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #100]	@ 0x4fc14
	svc	0x00000000
	add	r0, r6, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	beq _a04FBE0
	ldrb	r1, [r0, #5]
	cmp	r1, #0
	beq _a04FBF0
	ldrsb	r0, [r0, #4]
	str	r0, [r5]
	ldr	r0, [pc, #60]	@ 0x4fc18
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #52]	@ 0x4fc1c
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #36]	@ 0x4fc1c
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, pc}
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 4FC08: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 4FC0C: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	addscs	r6, r4, r4, ror #22
	/* 4FC14: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	/* 4FC18: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 4FC1C: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_04FC20 @ 0x04FC20 (52 B) ---- */
	.section .t04FC20,"ax",%progbits
	.global _f04FC20
_f04FC20:
	ldr	r2, [pc, #40]	@ 0x4fc50
	ldr	r1, [pc, #32]	@ 0x4fc4c
	ldrb	r2, [r2]
	ldrb	r1, [r1]
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	cmp	r1, r2
	moveq	r1, #0
	str	r1, [r0]
	mov	r0, #0
	bx	lr
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10

/* ---- f_04FC54 @ 0x04FC54 (104 B) ---- */
	.section .t04FC54,"ax",%progbits
	.global _f04FC54
_f04FC54:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [pc, #72]	@ 0x4fcac
	svc	0x00000000
	ldr	r2, [pc, #68]	@ 0x4fcb0
	ldr	r0, [pc, #68]	@ 0x4fcb4
	ldr	r1, [r2, #4]
	ldr	r3, [r0, #4]
	add	r1, r1, r3
	str	r1, [r4, #4]
	ldrh	r3, [r2]
	ldrh	r0, [r0]
	add	r0, r0, r3
	sxth	r0, r0
	strh	r0, [r4]
	ldr	r2, [r2, #4]
	cmp	r1, r2
	addcc	r0, r0, #1
	strhcc	r0, [r4]
	ldr	r0, [pc, #16]	@ 0x4fcb8
	svc	0x00000000
	pop	{r4, pc}
	/* 4FCAC: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addcs	r0, r0, r8, ror #5
	addcs	r0, r0, r0, ror #5
	/* 4FCB8: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_04FCBC @ 0x04FCBC (4 B) ---- */
	.section .t04FCBC,"ax",%progbits
	.global _f04FCBC
_f04FCBC:
	ldr	r0, [pc, #36]	@ 0x4fce8

/* ---- f_04FCC0 @ 0x04FCC0 (48 B) ---- */
	.section .t04FCC0,"ax",%progbits
	.global _f04FCC0
_f04FCC0:
	push	{r4, lr}
	svc	0x00000000
	ldr	r0, [pc, #28]	@ 0x4fcec
	ldrb	r1, [r0]
	tst	r1, #8
	movne	r1, #27
	moveq	r1, #19
	strb	r1, [r0]
	mov	r0, #0
	pop	{r4, pc}
	/* 4FCE8: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	/* 4FCEC: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF

/* ---- f_04FCF0 @ 0x04FCF0 (348 B) ---- */
	.section .t04FCF0,"ax",%progbits
	.global _f04FCF0
_f04FCF0:
	push	{r4, r5, r6, lr}
	movs	r5, r0
	mov	r4, r1
	beq _a04FD10
	ldr	r0, [pc, #296]	@ 0x4fe30
	ldr	r0, [r0, #28]
	cmp	r5, r0
	bls _a04FD20
	mvn	r0, #17
	ldr	r1, [pc, #280]	@ 0x4fe34
	str	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #272]	@ 0x4fe38
	svc	0x00000000
	ldr	r0, [pc, #268]	@ 0x4fe3c
	add	r0, r0, r5, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	beq _a04FD48
	tst	r4, #3
	beq _a04FD58
	b _a04FD74
	ldr	r0, [pc, #240]	@ 0x4fe40
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, pc}
	ldr	r1, [r0, #8]
	cmp	r1, r4
	bhi _a04FD74
	ldr	r2, [r0, #12]
	add	r1, r1, r2
	cmp	r4, r1
	bcc _a04FD84
	ldr	r0, [pc, #196]	@ 0x4fe40
	svc	0x00000000
	mvn	r0, #16
	pop	{r4, r5, r6, pc}
	ldr	r1, [r0, #4]
	cmp	r1, #0
	bne _a04FE10
	ldrb	r5, [r0, #18]
	add	r2, r0, #18
	cmp	r5, #254	@ 0xfe
	bcs _a04FE10
	cmp	r5, #0
	beq _a04FE04
	ldr	r0, [pc, #148]	@ 0x4fe44
	add	r0, r0, r5, lsl #2
	ldr	r6, [r0, #-4]
	ldr	r0, [r6]
	ldr	r0, [r0, #12]
	str	r4, [r0]
	ldrb	r0, [r6, #5]
	tst	r0, #2
	beq _a04FDD8
	mov	r1, r5
	mov	r0, r6
	bl _a0529B0
	mov	r0, #16
	mov	r1, r5
	strb	r0, [r6, #5]
	ldrb	r0, [r6, #9]
	cmp	r0, #0
	mov	r0, r6
	beq _a04FDFC
	pop	{r4, r5, r6, lr}
	b _a053400
	pop	{r4, r5, r6, lr}
	b _a05345C
	ldrb	r5, [r2, #1]!
	cmp	r5, #254	@ 0xfe
	bcc _a04FDA0
	str	r1, [r4]
	str	r4, [r0, #4]
	ldrh	r1, [r0, #16]
	add	r1, r1, #1
	strh	r1, [r0, #16]
	ldr	r0, [pc, #28]	@ 0x4fe48
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	andscs	r4, r6, r4, asr #10
	/* 4FE34: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 4FE38: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #29
	/* 4FE40: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	addscs	r6, r4, r4, ror #22
	/* 4FE48: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_04FE4C @ 0x04FE4C (308 B) ---- */
	.section .t04FE4C,"ax",%progbits
	.global _f04FE4C
_f04FE4C:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r4, r0
	ldr	r1, [pc, #260]	@ 0x4ff60
	mvn	r0, #16
	ldr	r7, [pc, #256]	@ 0x4ff64
	ldr	r2, [pc, #256]	@ 0x4ff68
	ldr	r5, [pc, #256]	@ 0x4ff6c
	ldr	r6, [pc, #256]	@ 0x4ff70
	beq _a04FE84
	ldr	r2, [r2, #40]	@ 0x28
	cmp	r4, r2
	bls _a04FF0C
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, pc}
	ldrb	r2, [r2]
	ldrb	r3, [r5]
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	cmp	r3, r2
	beq _a04FE7C
	ldr	r0, [pc, #208]	@ 0x4ff74
	svc	0x00000000
	ldrb	r1, [r5]
	ldrsb	r3, [r7]
	add	r0, r6, r1, lsl #2
	ldr	r0, [r0, #-4]
	ldrsb	r2, [r0, #39]	@ 0x27
	cmp	r2, r3
	ldreq	r2, [r0, #16]
	beq _a04FED8
	ldrb	r1, [r2, r5]!
	cmp	r1, #0
	addne	r0, r6, r1, lsl #2
	ldrne	r0, [r0, #-4]
	beq _a04FEF4
	ldrb	r0, [r0, #6]
	cmp	r0, r1
	beq _a04FF00
	strb	r0, [r2]
	ldr	r0, [pc, #136]	@ 0x4ff78
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [pc, #128]	@ 0x4ff7c
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [pc, #116]	@ 0x4ff7c
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [pc, #96]	@ 0x4ff74
	add	r5, r5, r4
	svc	0x00000000
	ldrb	r0, [r5]
	cmp	r0, #0
	beq _a04FF54
	add	r1, r6, r0, lsl #2
	ldr	r1, [r1, #-4]
	ldrb	r1, [r1, #6]
	cmp	r1, r0
	beq _a04FF54
	strb	r1, [r5]
	ldrsb	r0, [r7]
	cmp	r4, r0
	bgt _a04FF54
	ldr	r0, [pc, #40]	@ 0x4ff78
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [pc, #32]	@ 0x4ff7c
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, pc}
	/* 4FF60: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	addcs	r0, r0, r3, lsl #6
	andscs	r4, r6, r4, asr #10
	addscs	r7, r4, ip, asr #2
	addscs	r6, r4, r4, ror #22
	/* 4FF74: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	andscs	r5, r5, r4, asr #8
	/* 4FF7C: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_04FF80 @ 0x04FF80 (744 B) ---- */
	.section .t04FF80,"ax",%progbits
	.global _f04FF80
_f04FF80:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movs	r7, r1
	mov	r4, r0
	moveq	r0, #0
	beq _a04FFB0
	cmp	r4, #0
	beq _a04FFAC
	ldr	r0, [pc, #668]	@ 0x50240
	ldr	r0, [r0, #8]
	cmp	r0, r4
	bcs _a04FFBC
	mvn	r0, #17
	ldr	r1, [pc, #652]	@ 0x50244
	str	r0, [r1]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #644]	@ 0x50248
	svc	0x00000000
	ldr	r0, [pc, #640]	@ 0x5024c
	add	r0, r0, r4, lsl #2
	ldr	r8, [r0, #-4]
	cmp	r8, #0
	addne	r9, r8, #9
	beq _a050060
	ldrb	r6, [r9]
	cmp	r6, #0
	addeq	r9, r9, #1
	beq _a04FFDC
	cmp	r6, #254	@ 0xfe
	bge _a050228
	mov	r5, #16
	ldr	r0, [pc, #592]	@ 0x50250
	add	r1, r0, r6, lsl #2
	ldr	r4, [r1, #-4]
	ldrb	r1, [r4, #7]
	cmp	r1, r6
	ldrbeq	r1, [r8, #8]
	tsteq	r1, #2
	beq _a050070
	ldr	r1, [r8, #4]
	mov	sl, #0
	orr	r7, r7, r1
	ldrb	r5, [r9]
	ldr	r0, [pc, #544]	@ 0x50250
	add	r1, r0, r5, lsl #2
	ldr	r4, [r1, #-4]
	ldrb	r1, [r4, #7]
	str	r1, [sp]
	ldr	r0, [r4]
	ldrb	r6, [r4, #5]
	ldrb	fp, [r4, #6]
	ldr	r0, [r0, #8]
	tst	r6, #1
	beq _a050114
	tst	r0, r7
	beq _a0501CC
	b _a05011C
	ldr	r0, [pc, #492]	@ 0x50254
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r1, [r4, #5]
	tst	r1, #1
	beq _a050098
	ldr	r2, [r4]
	ldr	r0, [r8, #4]
	ldr	r2, [r2, #8]
	orr	r0, r0, r7
	tst	r2, r0
	beq _a0500B0
	b _a0500C0
	ldr	r0, [r4]
	ldr	r2, [r0, #8]
	ldr	r0, [r8, #4]
	orr	r0, r0, r7
	bics	r2, r2, r0
	beq _a0500C0
	str	r0, [r8, #4]
	ldr	r0, [pc, #412]	@ 0x50258
	svc	0x00000000
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r2, [r4]
	tst	r1, #4
	ldr	r2, [r2, #12]
	str	r0, [r2]
	movne	r0, #0
	tst	r1, #2
	str	r0, [r8, #4]
	beq _a0500EC
	mov	r1, r6
	mov	r0, r4
	bl _a0529B0
	strb	r5, [r4, #5]
	mov	r1, r6
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	mov	r0, r4
	beq _a05010C
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a053400
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a05345C
	bics	r0, r0, r7
	bne _a0501CC
	ldr	r0, [r4]
	tst	r6, #2
	ldr	r0, [r0, #12]
	str	r7, [r0]
	beq _a05013C
	mov	r1, r5
	mov	r0, r4
	bl _a0529B0
	mov	r0, #16
	strb	r0, [r4, #5]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	beq _a050180
	mov	r1, r5
	mov	r0, r4
	bl _a0528C8
	tst	r6, #4
	beq _a0501CC
	mov	r0, #0
	cmp	sl, #0
	str	r0, [r8, #4]
	beq _a0501C0
	ldr	r0, [pc, #224]	@ 0x5025c
	svc	0x00000000
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [pc, #216]	@ 0x50260
	ldrsb	r0, [r4, #4]
	ldrsb	r2, [r1]
	cmp	r0, r2
	bge _a0501A8
	ldrsb	r1, [r1]
	cmp	r0, r1
	movge	r1, #0
	movlt	r1, #1
	orr	sl, sl, r1
	ldr	r1, [pc, #180]	@ 0x50264
	mov	r2, r5
	add	r0, r0, r1
	mov	r1, r4
	bl _a052914
	b _a05015C
	ldr	r0, [pc, #144]	@ 0x50258
	svc	0x00000000
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp]
	cmp	r0, r5
	beq _a0501EC
	mov	r5, fp
	ldr	r0, [pc, #108]	@ 0x50250
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	b _a05003C
	ldrb	r0, [r9, #1]!
	cmp	r0, #0
	beq _a0501EC
	and	r0, r0, #255	@ 0xff
	cmp	r0, #254	@ 0xfe
	bcc _a050024
	cmp	sl, #0
	str	r7, [r8, #4]
	beq _a05021C
	ldr	r0, [pc, #68]	@ 0x5025c
	svc	0x00000000
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #52]	@ 0x50258
	svc	0x00000000
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r8, #4]
	orr	r0, r0, r7
	str	r0, [r8, #4]
	ldr	r0, [pc, #28]	@ 0x50258
	svc	0x00000000
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	andscs	r4, r6, r4, asr #10
	/* 50244: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 50248: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #26
	addscs	r6, r4, r4, ror #22
	/* 50254: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 50258: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	andscs	r5, r5, r4, asr #8
	addcs	r0, r0, r3, lsl #6
	addscs	r7, r4, ip, asr #2

