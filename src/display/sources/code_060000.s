/*
 * DISPLAY 固件代码区 0x060000-0x06FFFF
 * 每段一个 .tXXXXXX section, 链接时放回原始地址。
 * 分支用绝对符号 _aXXXXXX; 无法由汇编器精确复现的指令用 .word + 注释。
 */
	.syntax unified
	.arm

/* ---- f_060244 @ 0x060244 (424 B) ---- */
	.section .t060244,"ax",%progbits
	.global _f060244
_f060244:
	push	{r4, r5, r6, r7, r8, sl, fp, lr}
	mov	r7, r1
	ldr	r6, [pc, #380]	@ 0x603d0
	sub	sp, sp, #8
	ldr	r0, [r6]
	bl _a031DAC
	ldrb	r4, [r7, #1]
	mov	r8, r0
	mov	r0, #480	@ 0x1e0
	mov	r2, #0
	str	r0, [sp]
	mov	r3, #800	@ 0x320
	mov	r1, r2
	mov	r0, r8
	bl _a034A8C
	mov	r0, #24
	movw	r5, #794	@ 0x31a
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r8
	str	r5, [sp]
	bl _a034B28
	ldr	r3, [pc, #296]	@ 0x603d4
	mov	r2, #3
	mov	r1, r2
	mov	r0, r8
	bl _a034DA0
	ldr	r0, [pc, #284]	@ 0x603dc
	mov	sl, #15
	ldr	fp, [pc, #272]	@ 0x603d8
	mov	r3, #400	@ 0x190
	str	sl, [sp]
	mov	r2, #4
	add	r0, r0, r4, lsl #2
	str	fp, [sp, #4]
	ldr	r1, [r0, #-256]	@ 0xffffff00
	mov	r0, r8
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, #30
	movw	r1, #19049	@ 0x4a69
	mov	r0, r8
	str	r5, [sp]
	bl _a034B28
	ldr	r3, [pc, #212]	@ 0x603e0
	mov	r2, #3
	mov	r1, #30
	mov	r0, r8
	bl _a034E8C
	ldr	r1, [pc, #196]	@ 0x603e4
	mov	r3, #400	@ 0x190
	mov	r2, #220	@ 0xdc
	mov	r0, r8
	strd	sl, [sp]
	bl _a0354C0
	mov	r1, #0
	mov	r0, r9
	bl _a00F888
	mov	r5, r0
	bl _a0040A4
	cmp	r0, #0
	beq _a0603BC
	mov	r1, #1
	mov	r0, r9
	bl _a00F888
	mov	r4, r0
	mov	r0, #100	@ 0x64
	mov	r1, r5
	mul	r0, r4, r0
	bl _a05435C
	uxth	r3, r0
	movw	r2, #297	@ 0x129
	mov	r1, #240	@ 0xf0
	mov	r0, r8
	bl _a02198C
	cmp	r4, r5
	bge _a0603C8
	mov	r0, r7
	bl _a0152D8
	cmp	r0, #0
	bne _a0603C8
	mov	r0, #1
	bl _a032738
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	ldr	r0, [r6]
	bl _a031DAC
	mov	r8, r0
	b _a060340
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, sl, fp, lr}
	b _a05FAB4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
	addcs	r4, r3, ip, lsr #24
	/* 603D4: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9
	subcs	ip, r2, r1, ror #27
	ldr	r0, [pc, #328]	@ 0x60538

/* ---- f_0603EC @ 0x0603EC (348 B) ---- */
	.section .t0603EC,"ax",%progbits
	.global _f0603EC
_f0603EC:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	ldr	r0, [r0]
	sub	sp, sp, #80	@ 0x50
	bl _a031DAC
	ldrb	r5, [r4, #1]
	mov	r2, #480	@ 0x1e0
	mov	r1, #800	@ 0x320
	mov	r3, #0
	str	r1, [sp]
	mov	r6, r0
	str	r2, [sp, #4]
	mov	r2, r3
	movw	r1, #2081	@ 0x821
	bl _a034B28
	mov	r1, #24
	movw	r0, #794	@ 0x31a
	mov	r3, #3
	strd	r0, [sp]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r6
	bl _a034B28
	ldr	r3, [pc, #236]	@ 0x6053c
	mov	r2, #3
	mov	r1, r2
	mov	r0, r6
	bl _a034DA0
	ldr	r1, [pc, #220]	@ 0x60540
	mov	r0, #15
	mov	r3, #400	@ 0x190
	mov	r2, #4
	strd	r0, [sp]
	ldr	r0, [pc, #204]	@ 0x60544
	ldr	r1, [r0, r5, lsl #2]
	mov	r0, r6
	bl _a0354C0
	mov	r4, #0
	str	r4, [sp, #8]
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	str	r4, [sp, #40]	@ 0x28
	bl _a00F91C
	cmp	r0, #0
	mov	r1, #195	@ 0xc3
	beq _a060518
	str	r4, [sp, #44]	@ 0x2c
	add	r0, r5, #64	@ 0x40
	str	r4, [sp, #64]	@ 0x40
	strb	r0, [sp, #44]	@ 0x2c
	mov	r0, #1
	str	r4, [sp, #48]	@ 0x30
	mov	r2, #33	@ 0x21
	strb	r4, [sp, #45]	@ 0x2d
	str	r4, [sp, #68]	@ 0x44
	strb	r0, [sp, #46]	@ 0x2e
	add	r0, sp, #9
	strb	r1, [sp, #8]
	add	r1, sp, #44	@ 0x2c
	str	r4, [sp, #52]	@ 0x34
	str	r4, [sp, #56]	@ 0x38
	str	r4, [sp, #60]	@ 0x3c
	str	r4, [sp, #72]	@ 0x48
	str	r4, [sp, #76]	@ 0x4c
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #8
	bl _a015308
	add	sp, sp, #80	@ 0x50
	pop	{r4, r5, r6, pc}
	strb	r1, [sp, #8]
	add	r0, r5, #64	@ 0x40
	strb	r0, [sp, #9]
	mov	r1, #34	@ 0x22
	add	r0, sp, #8
	bl _a015308
	add	sp, sp, #80	@ 0x50
	pop	{r4, r5, r6, pc}
	addcs	r4, r3, ip, lsr #24
	/* 6053C: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24

/* ---- f_060548 @ 0x060548 (588 B) ---- */
	.section .t060548,"ax",%progbits
	.global _f060548
_f060548:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r1
	ldr	r0, [pc, #532]	@ 0x6076c
	sub	sp, sp, #12
	ldr	r0, [r0]
	bl _a031DAC
	ldrb	r5, [r4, #1]
	mov	r1, #480	@ 0x1e0
	ldrb	r4, [r4, #4]
	mov	r6, r0
	mov	r0, #800	@ 0x320
	mov	r3, #0
	strd	r0, [sp]
	mov	r2, r3
	movw	r1, #2081	@ 0x821
	mov	r0, r6
	bl _a034B28
	mov	r0, #24
	movw	r8, #794	@ 0x31a
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r6
	str	r8, [sp]
	bl _a034B28
	ldr	r3, [pc, #440]	@ 0x60770
	mov	r2, #3
	mov	r1, r2
	mov	r0, r6
	bl _a034DA0
	ldr	r0, [pc, #428]	@ 0x60778
	mov	r7, #15
	ldr	r9, [pc, #416]	@ 0x60774
	mov	r3, #400	@ 0x190
	str	r7, [sp]
	mov	r2, #4
	add	r0, r0, r5, lsl #2
	str	r9, [sp, #4]
	ldr	r1, [r0, #-256]	@ 0xffffff00
	mov	r0, r6
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, #30
	movw	r1, #19049	@ 0x4a69
	mov	r0, r6
	str	r8, [sp]
	bl _a034B28
	ldr	r3, [pc, #356]	@ 0x6077c
	mov	r2, #3
	mov	r1, #30
	mov	r0, r6
	bl _a034E8C
	ldr	r1, [pc, #340]	@ 0x60780
	mov	r3, #400	@ 0x190
	mov	r2, #213	@ 0xd5
	mov	r0, r6
	str	r7, [sp]
	str	r9, [sp, #4]
	bl _a0354C0
	ldr	r7, [pc, #316]	@ 0x60784
	mov	r3, #468	@ 0x1d4
	ldr	r1, [r7, #4]
	ldrh	r2, [r1, #2]
	ldrh	r0, [r1]
	movw	r1, #2081	@ 0x821
	str	r2, [sp, #4]
	mov	r2, #416	@ 0x1a0
	str	r0, [sp]
	mov	r0, r6
	bl _a034B28
	ldr	r3, [r7, #4]
	mov	r2, #468	@ 0x1d4
	mov	r1, #416	@ 0x1a0
	mov	r0, r6
	bl _a034DA0
	ldr	r8, [pc, #256]	@ 0x60788
	ldr	r3, [pc, #256]	@ 0x6078c
	ldrh	r0, [r8, #4]
	add	r0, r0, #468	@ 0x1d4
	uxth	r2, r0
	ldrh	r0, [r8, #6]
	add	r5, r0, #416	@ 0x1a0
	mov	r0, r6
	uxth	r1, r5
	bl _a034DA0
	ldr	r0, [r7, #4]
	movw	r3, #583	@ 0x247
	mov	r2, #416	@ 0x1a0
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	mov	r0, r6
	bl _a034B28
	ldr	r3, [r7, #4]
	movw	r2, #583	@ 0x247
	mov	r1, #416	@ 0x1a0
	mov	r0, r6
	bl _a034DA0
	ldrh	r0, [r8, #4]
	movw	r1, #583	@ 0x247
	ldr	r3, [pc, #160]	@ 0x60790
	add	r0, r0, r1
	uxth	r1, r5
	uxth	r2, r0
	mov	r0, r6
	bl _a034DA0
	cmp	r4, #254	@ 0xfe
	mov	r0, #3
	beq _a060740
	cmp	r4, #255	@ 0xff
	bne _a060738
	ldr	r1, [r7, #4]
	ldrh	r2, [r1, #2]
	str	r0, [sp, #4]
	mov	r0, r6
	str	r2, [sp]
	movw	r2, #583	@ 0x247
	ldrh	r3, [r1]
	mov	r1, #416	@ 0x1a0
	bl _a035868
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	ldr	r1, [r7, #4]
	ldrh	r2, [r1, #2]
	str	r0, [sp, #4]
	mov	r0, r6
	str	r2, [sp]
	mov	r2, #468	@ 0x1d4
	ldrh	r3, [r1]
	mov	r1, #416	@ 0x1a0
	bl _a035868
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	addcs	r4, r3, ip, lsr #24
	/* 60770: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9
	subcs	ip, r2, ip, ror #27
	addcs	r2, r0, ip, asr r6
	eorcs	r6, r6, r8, lsl #18
	/* 6078C: ldrsbtcs	r1, [pc], -r0 */
	.word 0x203F14D0
	eorscs	r1, pc, r0, ror #9

/* ---- f_060794 @ 0x060794 (52 B) ---- */
	.section .t060794,"ax",%progbits
	.global _f060794
_f060794:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	bl _a002184
	bl _a0021FC
	mov	r2, #0
	mov	r1, #255	@ 0xff
	mov	r0, r2
	bl _a02146C
	mov	r1, #1
	mov	r0, sp
	bl _a001FA8
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_0607C8 @ 0x0607C8 (972 B) ---- */
	.section .t0607C8,"ax",%progbits
	.global _f0607C8
_f0607C8:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r0
	ldr	r0, [pc, #908]	@ 0x60b64
	sub	sp, sp, #28
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #20]
	mov	r1, #480	@ 0x1e0
	ldrb	r6, [r4, #1]
	mov	r0, #800	@ 0x320
	ldrb	sl, [r4, #3]
	mov	r3, #0
	ldrb	r8, [r4, #4]
	mov	r5, #5
	strd	r0, [sp]
	mov	r2, r3
	ldr	r0, [sp, #20]
	movw	r1, #2081	@ 0x821
	bl _a034B28
	mov	r0, #24
	movw	r4, #794	@ 0x31a
	str	r0, [sp, #4]
	mov	r3, #3
	str	r4, [sp]
	mov	r2, r3
	ldr	r0, [sp, #20]
	movw	r1, #12678	@ 0x3186
	bl _a034B28
	ldr	r3, [pc, #804]	@ 0x60b68
	mov	r2, #3
	ldr	r0, [sp, #20]
	mov	r1, r2
	bl _a034DA0
	ldr	r0, [pc, #792]	@ 0x60b70
	mov	fp, #15
	ldr	r7, [pc, #780]	@ 0x60b6c
	mov	r3, #400	@ 0x190
	str	fp, [sp]
	mov	r2, #4
	add	r0, r0, r6, lsl #2
	str	r7, [sp, #4]
	ldr	r1, [r0, #-256]	@ 0xffffff00
	ldr	r0, [sp, #20]
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	str	r4, [sp]
	str	r0, [sp, #4]
	mov	r3, #3
	ldr	r0, [sp, #20]
	mov	r2, #30
	movw	r1, #19049	@ 0x4a69
	bl _a034B28
	ldr	r3, [pc, #720]	@ 0x60b74
	mov	r2, #3
	ldr	r0, [sp, #20]
	mov	r1, #30
	bl _a034E8C
	ldr	r0, [r9, #1600]	@ 0x640
	mov	r4, #0
	cmp	r0, #5
	movlt	r5, r0
	cmp	r5, #0
	ble _a060928
	str	fp, [sp]
	ldr	r0, [pc, #664]	@ 0x60b6c
	movw	r3, #295	@ 0x127
	str	r0, [sp, #4]
	rsb	r0, r4, r4, lsl #4
	add	r7, r0, r0, lsl #2
	add	r0, r7, #56	@ 0x38
	uxth	r2, r0
	add	r0, sl, r4
	add	r1, r9, r0, lsl #4
	ldr	r0, [sp, #20]
	bl _a0352A4
	movw	r1, #2081	@ 0x821
	mov	r0, #1
	movw	r3, #686	@ 0x2ae
	mov	r2, #7
	strd	r0, [sp]
	add	r0, r7, #103	@ 0x67
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034F74
	add	r4, r4, #1
	cmp	r5, r4
	bgt _a0608C8
	cmp	r6, #66	@ 0x42
	ldr	r7, [pc, #580]	@ 0x60b78
	cmpne	r6, #68	@ 0x44
	ldr	fp, [pc, #576]	@ 0x60b7c
	ldrh	r0, [r7, #6]
	add	r4, r0, #416	@ 0x1a0
	bne _a060998
	ldr	r0, [fp, #4]
	mov	r3, #468	@ 0x1d4
	mov	r2, #416	@ 0x1a0
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #20]
	bl _a034B28
	ldr	r3, [fp, #4]
	mov	r2, #468	@ 0x1d4
	ldr	r0, [sp, #20]
	mov	r1, #416	@ 0x1a0
	bl _a034DA0
	ldrh	r0, [r7, #4]
	uxth	r1, r4
	add	r0, r0, #468	@ 0x1d4
	ldr	r3, [pc, #496]	@ 0x60b80
	uxth	r2, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	ldr	r0, [fp, #4]
	movw	r3, #583	@ 0x247
	mov	r2, #416	@ 0x1a0
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #20]
	bl _a034B28
	ldr	r3, [fp, #4]
	movw	r2, #583	@ 0x247
	ldr	r0, [sp, #20]
	mov	r1, #416	@ 0x1a0
	bl _a034DA0
	ldrh	r0, [r7, #4]
	movw	r1, #583	@ 0x247
	ldr	r3, [pc, #420]	@ 0x60b84
	add	r0, r0, r1
	uxth	r1, r4
	uxth	r2, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	cmp	r8, #254	@ 0xfe
	mov	r4, #3
	beq _a060A08
	cmp	r8, #255	@ 0xff
	beq _a060B3C
	b _a060A38
	cmp	r6, #66	@ 0x42
	cmpne	r6, #68	@ 0x44
	bne _a060A38
	ldr	r0, [fp, #4]
	mov	r2, #468	@ 0x1d4
	ldrh	r1, [r0, #2]
	str	r4, [sp, #4]
	str	r1, [sp]
	mov	r1, #416	@ 0x1a0
	ldrh	r3, [r0]
	ldr	r0, [sp, #20]
	bl _a035868
	cmp	r8, r5
	bge _a060A68
	mov	r0, #79	@ 0x4f
	str	r0, [sp]
	rsb	r0, r8, r8, lsl #4
	movw	r3, #690	@ 0x2b2
	mov	r2, #3
	add	r0, r0, r0, lsl #2
	str	r4, [sp, #4]
	add	r1, r0, #30
	ldr	r0, [sp, #20]
	bl _a035868
	ldr	r1, [r9, #1600]	@ 0x640
	movw	r0, #2081	@ 0x821
	str	r0, [sp, #16]
	movw	r0, #315	@ 0x13b
	str	r0, [sp]
	mov	r2, #5
	ldr	r0, [sp, #20]
	mov	r3, #94	@ 0x5e
	str	r1, [sp, #8]
	mov	r1, #96	@ 0x60
	str	r2, [sp, #12]
	mov	r2, #700	@ 0x2bc
	str	sl, [sp, #4]
	bl _a035890
	ldr	r4, [pc, #224]	@ 0x60b88
	movw	r3, #698	@ 0x2ba
	mov	r2, #31
	ldrh	r1, [r4, #2]
	ldrh	r0, [r4]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #20]
	bl _a034B28
	ldr	r0, [sp, #20]
	add	r3, r4, #0
	movw	r2, #698	@ 0x2ba
	mov	r1, #31
	bl _a034DA0
	ldr	r3, [pc, #172]	@ 0x60b8c
	movw	r2, #733	@ 0x2dd
	ldr	r0, [sp, #20]
	mov	r1, #55	@ 0x37
	bl _a034DA0
	ldrh	r1, [r4, #2]
	movw	r3, #698	@ 0x2ba
	ldrh	r0, [r4]
	mov	r2, #416	@ 0x1a0
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #20]
	bl _a034B28
	ldr	r0, [sp, #20]
	add	r3, r4, #0
	movw	r2, #698	@ 0x2ba
	mov	r1, #416	@ 0x1a0
	bl _a034DA0
	ldr	r0, [sp, #20]
	add	sp, sp, #28
	ldr	r3, [pc, #96]	@ 0x60b90
	movw	r2, #733	@ 0x2dd
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movw	r1, #438	@ 0x1b6
	b _a034DA0
	ldr	r0, [fp, #4]
	movw	r2, #583	@ 0x247
	ldrh	r1, [r0, #2]
	str	r4, [sp, #4]
	str	r1, [sp]
	mov	r1, #416	@ 0x1a0
	ldrh	r3, [r0]
	ldr	r0, [sp, #20]
	bl _a035868
	b _a060A68
	addcs	r4, r3, ip, lsr #24
	/* 60B68: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9
	eorcs	r6, r6, r8, lsl #18
	addcs	r2, r0, ip, asr r6
	eorscs	r1, pc, r0, asr #9
	/* 60B84: ldrhtcs	r1, [pc], -r0 */
	.word 0x203F14B0
	andscs	sp, r6, r8, lsr #32
	andscs	sp, r6, r8, lsr r0
	andscs	sp, r6, r8, asr #32

/* ---- f_060B94 @ 0x060B94 (888 B) ---- */
	.section .t060B94,"ax",%progbits
	.global _f060B94
_f060B94:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	ldr	r0, [pc, #832]	@ 0x60ee4
	sub	sp, sp, #96	@ 0x60
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	ldrb	r5, [r4, #1]
	mov	r1, #480	@ 0x1e0
	mov	r8, r0
	mov	r0, #800	@ 0x320
	mov	r3, #0
	strd	r0, [sp]
	mov	r2, r3
	movw	r1, #2081	@ 0x821
	mov	r0, r8
	bl _a034B28
	mov	r0, #24
	movw	r4, #794	@ 0x31a
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r8
	str	r4, [sp]
	bl _a034B28
	ldr	r3, [pc, #740]	@ 0x60ee8
	mov	r2, #3
	mov	r1, r2
	mov	r0, r8
	bl _a034DA0
	ldr	r1, [pc, #724]	@ 0x60eec
	mov	r0, #15
	mov	r3, #400	@ 0x190
	mov	r2, #4
	strd	r0, [sp]
	ldr	r0, [pc, #708]	@ 0x60ef0
	ldr	r1, [r0, r5, lsl #2]
	mov	r0, r8
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, #30
	movw	r1, #19049	@ 0x4a69
	mov	r0, r8
	str	r4, [sp]
	bl _a034B28
	ldr	r3, [pc, #664]	@ 0x60ef4
	mov	r2, #3
	mov	r1, #30
	mov	r0, r8
	bl _a034E8C
	ldr	r1, [pc, #648]	@ 0x60ef8
	mov	r0, #12
	mov	r3, #400	@ 0x190
	mov	r2, #220	@ 0xdc
	strd	r0, [sp]
	mov	r0, r8
	ldr	r1, [pc, #628]	@ 0x60efc
	bl _a0354C0
	movw	r0, #2081	@ 0x821
	mov	r1, #5
	mov	r4, #0
	str	r0, [sp, #16]
	movw	r0, #315	@ 0x13b
	str	r1, [sp, #12]
	str	r0, [sp]
	mov	r3, #94	@ 0x5e
	mov	r2, #700	@ 0x2bc
	mov	r1, #96	@ 0x60
	mov	r0, r8
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	bl _a035890
	ldr	r7, [pc, #568]	@ 0x60f00
	movw	r3, #698	@ 0x2ba
	mov	r2, #31
	ldrh	r1, [r7, #2]
	ldrh	r0, [r7]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	mov	r0, r8
	bl _a034B28
	add	r3, r7, #0
	movw	r2, #698	@ 0x2ba
	mov	r1, #31
	mov	r0, r8
	bl _a034DA0
	ldr	r3, [pc, #516]	@ 0x60f04
	movw	r2, #733	@ 0x2dd
	mov	r1, #55	@ 0x37
	mov	r0, r8
	bl _a034DA0
	ldrh	r1, [r7, #2]
	movw	r3, #698	@ 0x2ba
	ldrh	r0, [r7]
	mov	r2, #416	@ 0x1a0
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	mov	r0, r8
	bl _a034B28
	add	r3, r7, #0
	movw	r2, #698	@ 0x2ba
	mov	r1, #416	@ 0x1a0
	mov	r0, r8
	bl _a034DA0
	ldr	r3, [pc, #448]	@ 0x60f08
	movw	r2, #733	@ 0x2dd
	movw	r1, #438	@ 0x1b6
	mov	r0, r8
	bl _a034DA0
	bl _a0040A4
	cmp	r0, #0
	add	r7, sp, #20
	mov	r8, #195	@ 0xc3
	beq _a060D78
	cmp	r5, #2
	cmpne	r5, #4
	beq _a060DD8
	b _a060E44
	str	r4, [sp, #56]	@ 0x38
	add	r0, r5, #64	@ 0x40
	str	r4, [sp, #76]	@ 0x4c
	mov	r2, #33	@ 0x21
	strb	r0, [sp, #56]	@ 0x38
	mov	r0, #4
	strb	r4, [sp, #57]	@ 0x39
	add	r1, sp, #56	@ 0x38
	str	r4, [sp, #60]	@ 0x3c
	str	r4, [sp, #80]	@ 0x50
	strb	r0, [sp, #58]	@ 0x3a
	add	r0, r7, #1
	str	r4, [sp, #64]	@ 0x40
	str	r4, [sp, #68]	@ 0x44
	strb	r8, [sp, #20]
	str	r4, [sp, #72]	@ 0x48
	str	r4, [sp, #84]	@ 0x54
	str	r4, [sp, #88]	@ 0x58
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #20
	bl _a015308
	add	sp, sp, #96	@ 0x60
	pop	{r4, r5, r6, r7, r8, pc}
	bl _a00F91C
	cmp	r0, #0
	beq _a060E44
	str	r4, [sp, #56]	@ 0x38
	add	r0, r5, #64	@ 0x40
	str	r4, [sp, #76]	@ 0x4c
	strb	r0, [sp, #56]	@ 0x38
	mov	r0, #1
	strb	r4, [sp, #57]	@ 0x39
	mov	r2, #33	@ 0x21
	str	r4, [sp, #60]	@ 0x3c
	add	r1, sp, #56	@ 0x38
	str	r4, [sp, #80]	@ 0x50
	strb	r0, [sp, #58]	@ 0x3a
	add	r0, r7, #1
	str	r4, [sp, #64]	@ 0x40
	str	r4, [sp, #68]	@ 0x44
	strb	r8, [sp, #20]
	str	r4, [sp, #72]	@ 0x48
	str	r4, [sp, #84]	@ 0x54
	str	r4, [sp, #88]	@ 0x58
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #20
	bl _a015308
	add	sp, sp, #96	@ 0x60
	pop	{r4, r5, r6, r7, r8, pc}
	cmp	r5, #1
	mov	r2, #100	@ 0x64
	cmpne	r5, #2
	mov	r1, r6
	moveq	r0, #0
	movne	r0, #1
	bl _a00F548
	str	r0, [r6, #1600]	@ 0x640
	bl _a0040A4
	cmp	r0, #0
	beq _a060ED8
	str	r4, [sp, #56]	@ 0x38
	add	r0, r5, #64	@ 0x40
	str	r4, [sp, #76]	@ 0x4c
	strb	r0, [sp, #56]	@ 0x38
	mov	r2, #33	@ 0x21
	strb	r4, [sp, #57]	@ 0x39
	add	r1, sp, #56	@ 0x38
	str	r4, [sp, #60]	@ 0x3c
	str	r4, [sp, #64]	@ 0x40
	str	r4, [sp, #68]	@ 0x44
	strb	r4, [sp, #58]	@ 0x3a
	str	r4, [sp, #72]	@ 0x48
	str	r4, [sp, #80]	@ 0x50
	str	r4, [sp, #84]	@ 0x54
	str	r4, [sp, #88]	@ 0x58
	ldrb	r0, [r6, #1600]	@ 0x640
	strb	r8, [sp, #20]
	strb	r0, [sp, #59]	@ 0x3b
	add	r0, r7, #1
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #20
	bl _a015308
	bl _a060794
	add	sp, sp, #96	@ 0x60
	pop	{r4, r5, r6, r7, r8, pc}
	bl _a05FAB4
	add	sp, sp, #96	@ 0x60
	pop	{r4, r5, r6, r7, r8, pc}
	addcs	r4, r3, ip, lsr #24
	/* 60EE8: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9
	addcs	r3, r0, r8, lsl lr
	strdcs	ip, [r2], #-219	@ 0xffffff25
	andscs	sp, r6, r8, lsr #32
	andscs	sp, r6, r8, lsr r0
	andscs	sp, r6, r8, asr #32

/* ---- f_060F0C @ 0x060F0C (596 B) ---- */
	.section .t060F0C,"ax",%progbits
	.global _f060F0C
_f060F0C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r1
	ldr	r7, [pc, #556]	@ 0x61148
	sub	sp, sp, #84	@ 0x54
	ldr	r0, [r7]
	bl _a031DAC
	ldrb	r4, [r5, #1]
	mov	r8, r0
	add	r0, r5, #3
	bl _a034940
	mov	sl, r0
	mov	r0, #480	@ 0x1e0
	mov	r2, #0
	str	r0, [sp]
	mov	r3, #800	@ 0x320
	mov	r1, r2
	mov	r0, r8
	bl _a034A8C
	mov	r0, #24
	movw	r6, #794	@ 0x31a
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r8
	str	r6, [sp]
	bl _a034B28
	ldr	r3, [pc, #460]	@ 0x6114c
	mov	r2, #3
	mov	r1, r2
	mov	r0, r8
	bl _a034DA0
	ldr	r0, [pc, #448]	@ 0x61154
	mov	r9, #15
	ldr	fp, [pc, #436]	@ 0x61150
	mov	r3, #400	@ 0x190
	str	r9, [sp]
	mov	r2, #4
	add	r0, r0, r4, lsl #2
	str	fp, [sp, #4]
	ldr	r1, [r0, #-256]	@ 0xffffff00
	mov	r0, r8
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, #30
	movw	r1, #19049	@ 0x4a69
	mov	r0, r8
	str	r6, [sp]
	bl _a034B28
	ldr	r3, [pc, #376]	@ 0x61158
	mov	r2, #3
	mov	r1, #30
	mov	r0, r8
	bl _a034E8C
	ldr	r1, [pc, #360]	@ 0x6115c
	mov	r3, #400	@ 0x190
	mov	r2, #220	@ 0xdc
	mov	r0, r8
	str	r9, [sp]
	str	fp, [sp, #4]
	bl _a0354C0
	cmp	r4, #66	@ 0x42
	mov	r1, sl
	moveq	r6, #0
	movne	r6, #1
	mov	r0, r6
	bl _a00F844
	mov	r0, #0
	mov	r2, #33	@ 0x21
	str	r0, [sp, #8]
	add	r1, sp, #8
	str	r0, [sp, #28]
	str	r0, [sp, #12]
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	strb	r4, [sp, #8]
	str	r0, [sp, #24]
	str	r0, [sp, #32]
	str	r0, [sp, #36]	@ 0x24
	str	r0, [sp, #40]	@ 0x28
	mov	r0, #3
	strb	r0, [sp, #9]
	mov	r0, #195	@ 0xc3
	strb	r0, [sp, #44]	@ 0x2c
	add	r0, sp, #45	@ 0x2d
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #44	@ 0x2c
	bl _a015308
	mov	r1, #0
	mov	r0, r6
	bl _a00F888
	mov	r9, r0
	bl _a0040A4
	cmp	r0, #0
	beq _a061124
	mov	r1, #1
	mov	r0, r6
	bl _a00F888
	mov	r4, r0
	mov	r0, #100	@ 0x64
	mov	r1, r9
	mul	r0, r4, r0
	bl _a05435C
	uxth	r3, r0
	movw	r2, #297	@ 0x129
	mov	r1, #240	@ 0xf0
	mov	r0, r8
	bl _a02198C
	mov	r0, #1
	bl _a032738
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	ldr	r0, [r7]
	bl _a031DAC
	cmp	r4, r9
	mov	r8, r0
	blt _a061130
	mov	r3, #100	@ 0x64
	movw	r2, #297	@ 0x129
	mov	r1, #240	@ 0xf0
	bl _a02198C
	mov	r0, #1
	bl _a032738
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	ldr	r0, [r7]
	bl _a031DAC
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	bl _a05FAB4
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, r5
	bl _a0152D8
	cmp	r0, #0
	beq _a061088
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r4, r3, ip, lsr #24
	/* 6114C: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9
	subcs	ip, r2, lr, lsl #28

/* ---- f_061160 @ 0x061160 (432 B) ---- */
	.section .t061160,"ax",%progbits
	.global _f061160
_f061160:
	push	{r4, r5, r6, r7, lr}
	mov	r6, r0
	ldr	r0, [pc, #396]	@ 0x612fc
	sub	sp, sp, #84	@ 0x54
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	ldrb	r5, [r4, #1]
	mov	r1, #480	@ 0x1e0
	mov	r7, r0
	mov	r0, #800	@ 0x320
	mov	r3, #0
	strd	r0, [sp]
	mov	r2, r3
	movw	r1, #2081	@ 0x821
	mov	r0, r7
	bl _a034B28
	mov	r0, #24
	movw	r4, #794	@ 0x31a
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r7
	str	r4, [sp]
	bl _a034B28
	ldr	r3, [pc, #304]	@ 0x61300
	mov	r2, #3
	mov	r1, r2
	mov	r0, r7
	bl _a034DA0
	ldr	r1, [pc, #288]	@ 0x61304
	mov	r0, #15
	mov	r3, #400	@ 0x190
	mov	r2, #4
	strd	r0, [sp]
	ldr	r0, [pc, #272]	@ 0x61308
	ldr	r1, [r0, r5, lsl #2]
	mov	r0, r7
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, #30
	movw	r1, #19049	@ 0x4a69
	mov	r0, r7
	str	r4, [sp]
	bl _a034B28
	ldr	r3, [pc, #228]	@ 0x6130c
	mov	r2, #3
	mov	r1, #30
	mov	r0, r7
	bl _a034E8C
	movw	r0, #1604	@ 0x644
	add	r0, r0, r6
	bl _a01060C
	mov	r4, #0
	str	r4, [sp, #8]
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	str	r4, [sp, #40]	@ 0x28
	bl _a0040A4
	cmp	r0, #0
	mov	r1, #195	@ 0xc3
	beq _a06129C
	add	r0, r5, #64	@ 0x40
	strb	r1, [sp, #8]
	mov	r1, #34	@ 0x22
	strb	r0, [sp, #9]
	add	r0, sp, #8
	bl _a015308
	bl _a060794
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, pc}
	str	r4, [sp, #44]	@ 0x2c
	add	r0, r5, #64	@ 0x40
	str	r4, [sp, #64]	@ 0x40
	mov	r2, #33	@ 0x21
	strb	r0, [sp, #44]	@ 0x2c
	mov	r0, #4
	str	r4, [sp, #48]	@ 0x30
	strb	r4, [sp, #45]	@ 0x2d
	str	r4, [sp, #68]	@ 0x44
	strb	r0, [sp, #46]	@ 0x2e
	add	r0, sp, #9
	strb	r1, [sp, #8]
	add	r1, sp, #44	@ 0x2c
	str	r4, [sp, #52]	@ 0x34
	str	r4, [sp, #56]	@ 0x38
	str	r4, [sp, #60]	@ 0x3c
	str	r4, [sp, #72]	@ 0x48
	str	r4, [sp, #76]	@ 0x4c
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #8
	bl _a015308
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, pc}
	addcs	r4, r3, ip, lsr #24
	/* 61300: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9

/* ---- f_061310 @ 0x061310 (544 B) ---- */
	.section .t061310,"ax",%progbits
	.global _f061310
_f061310:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldr	r0, [pc, #496]	@ 0x61510
	sub	sp, sp, #8
	mov	r5, r1
	ldr	r0, [r0]
	bl _a031DAC
	ldrb	r6, [r5, #1]
	mov	r1, #480	@ 0x1e0
	ldrb	r5, [r5, #4]
	mov	r8, r0
	mov	r0, #800	@ 0x320
	mov	r3, #0
	strd	r0, [sp]
	mov	r2, r3
	movw	r1, #2081	@ 0x821
	mov	r0, r8
	bl _a034B28
	mov	r0, #24
	movw	sl, #794	@ 0x31a
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r8
	str	sl, [sp]
	bl _a034B28
	ldr	r3, [pc, #400]	@ 0x61514
	mov	r2, #3
	mov	r1, r2
	mov	r0, r8
	bl _a034DA0
	ldr	r0, [pc, #388]	@ 0x6151c
	mov	r9, #15
	ldr	r7, [pc, #376]	@ 0x61518
	mov	r3, #400	@ 0x190
	str	r9, [sp]
	mov	r2, #4
	add	r0, r0, r6, lsl #2
	str	r7, [sp, #4]
	ldr	r1, [r0, #-256]	@ 0xffffff00
	mov	r0, r8
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, #30
	movw	r1, #19049	@ 0x4a69
	mov	r0, r8
	str	sl, [sp]
	bl _a034B28
	ldr	r3, [pc, #316]	@ 0x61520
	mov	r2, #3
	mov	r1, #30
	mov	r0, r8
	bl _a034E8C
	ldr	r6, [pc, #300]	@ 0x61524
	movw	r3, #583	@ 0x247
	mov	r2, #416	@ 0x1a0
	ldr	r0, [r6, #4]
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	mov	r0, r8
	bl _a034B28
	ldr	r3, [r6, #4]
	movw	r2, #583	@ 0x247
	mov	r1, #416	@ 0x1a0
	mov	r0, r8
	bl _a034DA0
	ldr	r0, [pc, #244]	@ 0x61528
	movw	r2, #583	@ 0x247
	ldr	r3, [pc, #240]	@ 0x6152c
	ldrh	r1, [r0, #4]
	ldrh	r0, [r0, #6]
	add	r1, r1, r2
	uxth	r2, r1
	add	r0, r0, #416	@ 0x1a0
	uxth	r1, r0
	mov	r0, r8
	bl _a034DA0
	cmp	r5, #255	@ 0xff
	bne _a061488
	ldr	r1, [r6, #4]
	mov	r2, #3
	ldrh	r0, [r1, #2]
	str	r2, [sp, #4]
	movw	r2, #583	@ 0x247
	str	r0, [sp]
	mov	r0, r8
	ldrh	r3, [r1]
	mov	r1, #416	@ 0x1a0
	bl _a035868
	movw	r0, #1604	@ 0x644
	mov	r3, #400	@ 0x190
	add	r1, r4, r0
	mov	r2, #56	@ 0x38
	mov	r0, r8
	str	r7, [sp, #4]
	str	r9, [sp]
	bl _a0354C0
	movw	r6, #2081	@ 0x821
	mov	r5, #1
	movw	r3, #786	@ 0x312
	mov	r2, #7
	mov	r1, #103	@ 0x67
	mov	r0, r8
	str	r5, [sp]
	str	r6, [sp, #4]
	bl _a034F74
	movw	r0, #1668	@ 0x684
	mov	r3, #400	@ 0x190
	add	r1, r4, r0
	mov	r2, #131	@ 0x83
	mov	r0, r8
	str	r7, [sp, #4]
	str	r9, [sp]
	bl _a0354C0
	movw	r3, #786	@ 0x312
	mov	r2, #7
	mov	r1, #178	@ 0xb2
	mov	r0, r8
	str	r5, [sp]
	str	r6, [sp, #4]
	bl _a034F74
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	addcs	r4, r3, ip, lsr #24
	/* 61514: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9
	addcs	r2, r0, ip, asr r6
	eorcs	r6, r6, r8, lsl #18
	/* 6152C: ldrhtcs	r1, [pc], -r0 */
	.word 0x203F14B0

/* ---- f_061530 @ 0x061530 (508 B) ---- */
	.section .t061530,"ax",%progbits
	.global _f061530
_f061530:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r1
	ldr	r6, [pc, #468]	@ 0x61714
	sub	sp, sp, #92	@ 0x5c
	ldr	r0, [r6]
	bl _a031DAC
	ldrb	r7, [r4, #1]
	mov	r1, #480	@ 0x1e0
	mov	r8, r0
	mov	r0, #800	@ 0x320
	mov	r3, #0
	strd	r0, [sp]
	mov	r2, r3
	movw	r1, #2081	@ 0x821
	mov	r0, r8
	bl _a034B28
	mov	r0, #24
	movw	r5, #794	@ 0x31a
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r8
	str	r5, [sp]
	bl _a034B28
	ldr	r3, [pc, #380]	@ 0x61718
	mov	r2, #3
	mov	r1, r2
	mov	r0, r8
	bl _a034DA0
	ldr	r0, [pc, #368]	@ 0x61720
	mov	r4, #15
	ldr	r9, [pc, #356]	@ 0x6171c
	mov	r3, #400	@ 0x190
	str	r4, [sp]
	mov	r2, #4
	add	r0, r0, r7, lsl #2
	str	r9, [sp, #4]
	ldr	r1, [r0, #-256]	@ 0xffffff00
	mov	r0, r8
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, #30
	movw	r1, #19049	@ 0x4a69
	mov	r0, r8
	str	r5, [sp]
	bl _a034B28
	ldr	r3, [pc, #296]	@ 0x61724
	mov	r2, #3
	mov	r1, #30
	mov	r0, r8
	bl _a034E8C
	ldr	r1, [pc, #280]	@ 0x61728
	mov	r3, #400	@ 0x190
	mov	r2, #220	@ 0xdc
	mov	r0, r8
	str	r4, [sp]
	str	r9, [sp, #4]
	bl _a0354C0
	mov	r4, #0
	str	r4, [sp, #84]	@ 0x54
	str	r4, [sp, #80]	@ 0x50
	add	r1, sp, #80	@ 0x50
	add	r0, sp, #84	@ 0x54
	bl _a010850
	movs	r5, r0
	beq _a0616CC
	bl _a010940
	cmp	r5, #1
	beq _a06165C
	ldr	r0, [sp, #80]	@ 0x50
	cmp	r0, #5
	beq _a061708
	str	r4, [sp, #8]
	str	r4, [sp, #28]
	mov	r0, #16
	strb	r7, [sp, #8]
	cmp	r5, #1
	strb	r0, [sp, #9]
	movne	r0, #255	@ 0xff
	strbeq	r4, [sp, #10]
	mov	r2, #33	@ 0x21
	strbne	r0, [sp, #10]
	mov	r0, #195	@ 0xc3
	str	r4, [sp, #24]
	add	r1, sp, #8
	strb	r0, [sp, #44]	@ 0x2c
	add	r0, sp, #45	@ 0x2d
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	str	r4, [sp, #40]	@ 0x28
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #44	@ 0x2c
	bl _a015308
	bl _a060794
	add	sp, sp, #92	@ 0x5c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	ldr	r0, [sp, #84]	@ 0x54
	movw	r2, #297	@ 0x129
	mov	r1, #240	@ 0xf0
	uxth	r3, r0
	mov	r0, r8
	bl _a02198C
	mov	r0, #1
	bl _a032738
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	ldr	r0, [r6]
	bl _a031DAC
	mov	r8, r0
	b _a061630
	bl _a05FAB4
	add	sp, sp, #92	@ 0x5c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	addcs	r4, r3, ip, lsr #24
	/* 61718: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9
	subcs	ip, r2, r9, lsl lr

/* ---- f_06172C @ 0x06172C (192 B) ---- */
	.section .t06172C,"ax",%progbits
	.global _f06172C
_f06172C:
	push	{r4, r5, r6, r7}
	mov	r1, #0
	ldr	ip, [pc, #160]	@ 0x617dc
	mov	r3, #15
	add	r2, r0, r1, lsl #1
	add	r1, r1, #1
	cmp	r1, #256	@ 0x100
	strh	r3, [r2]
	blt _a06173C
	ldr	r2, [pc, #136]	@ 0x617e0
	mov	r1, #129	@ 0x81
	ldr	r5, [pc, #132]	@ 0x617e4
	movw	r4, #9900	@ 0x26ac
	ldr	r6, [pc, #128]	@ 0x617e8
	smull	ip, r2, r2, ip
	asr	ip, r2, #1
	sub	ip, ip, r2, asr #31
	sub	r2, r1, #129	@ 0x81
	cmp	r2, #0
	ble _a0617A4
	mla	r2, r2, ip, r4
	smull	r7, r2, r5, r2
	asr	r7, r2, #12
	sub	r2, r7, r2, asr #31
	add	r7, r0, r1, lsl #1
	rsb	r2, r2, #32
	add	r2, r6, r2, lsl #1
	ldrh	r2, [r2]
	strh	r2, [r7]
	b _a0617AC
	add	r2, r0, r1, lsl #1
	strh	r3, [r2]
	add	r1, r1, #1
	cmp	r1, #251	@ 0xfb
	blt _a061770
	mov	r1, #251	@ 0xfb
	movw	r2, #65535	@ 0xffff
	add	r3, r0, r1, lsl #1
	add	r1, r1, #1
	cmp	r1, #256	@ 0x100
	strh	r2, [r3]
	blt _a0617C0
	pop	{r4, r5, r6, r7}
	bx	lr
	andeq	lr, r4, r0, lsl #4
	ldrteq	r3, [fp], #-3419	@ 0xfffff2a5
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^
	andscs	r5, r6, r8, lsl #30

/* ---- f_0617EC @ 0x0617EC (8 B) ---- */
	.section .t0617EC,"ax",%progbits
	.global _f0617EC
_f0617EC:
	mov	r1, #0
	b _a06308C

/* ---- f_0617F4 @ 0x0617F4 (8 B) ---- */
	.section .t0617F4,"ax",%progbits
	.global _f0617F4
_f0617F4:
	mov	r1, #0
	b _a0630B0

/* ---- f_0617FC @ 0x0617FC (8 B) ---- */
	.section .t0617FC,"ax",%progbits
	.global _f0617FC
_f0617FC:
	mov	r1, #0
	b _a0630D4

/* ---- f_061804 @ 0x061804 (8 B) ---- */
	.section .t061804,"ax",%progbits
	.global _f061804
_f061804:
	mov	r1, #0
	b _a0630B0

/* ---- f_06180C @ 0x06180C (232 B) ---- */
	.section .t06180C,"ax",%progbits
	.global _f06180C
_f06180C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r4, r0
	mov	r0, #0
	mov	r7, r1
	mov	r1, r0
	add	r2, r4, r0, lsl #1
	add	r0, r0, #1
	cmp	r0, #256	@ 0x100
	strh	r1, [r2]
	blt _a061820
	ldrb	r5, [r4, #512]	@ 0x200
	ldrb	r0, [r4, #513]	@ 0x201
	ldr	fp, [pc, #156]	@ 0x618e0
	ldr	r8, [r7, #4]
	cmp	r5, r0
	bgt _a0618AC
	movw	r9, #9900	@ 0x26ac
	ldr	sl, [pc, #140]	@ 0x618e4
	and	r0, r0, #255	@ 0xff
	ldrb	r6, [r4, #512]	@ 0x200
	sub	r0, r0, r6
	add	r1, r0, #1
	mov	r0, fp
	bl _a05435C
	sub	r1, r5, r6
	add	r1, r1, #1
	mla	r0, r0, r1, r9
	smull	r1, r0, sl, r0
	asr	r1, r0, #12
	sub	r0, r1, r0, asr #31
	ldrh	r1, [r7, #2]
	sub	r0, r1, r0
	add	r1, r4, r5, lsl #1
	add	r5, r5, #1
	add	r0, r8, r0, lsl #1
	ldrh	r0, [r0]
	strh	r0, [r1]
	ldrb	r0, [r4, #513]	@ 0x201
	cmp	r0, r5
	bge _a061854
	and	r0, r0, #255	@ 0xff
	add	r0, r0, #1
	cmp	r0, #256	@ 0x100
	bge _a0618DC
	add	r2, r4, r0, lsl #1
	ldrh	r1, [r7, #2]
	add	r0, r0, #1
	cmp	r0, #256	@ 0x100
	add	r1, r8, r1, lsl #1
	ldrh	r1, [r1, #-128]	@ 0xffffff80
	strh	r1, [r2]
	blt _a0618BC
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	andeq	ip, r9, r0, lsl #8
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^
	ldr	r1, [r0]
	ldr	r1, [r1]
	bx	r1

/* ---- f_0618F4 @ 0x0618F4 (4 B) ---- */
	.section .t0618F4,"ax",%progbits
	.global _f0618F4
_f0618F4:
	ldr	r0, [pc, #32]	@ 0x6191c

/* ---- f_0618F8 @ 0x0618F8 (84 B) ---- */
	.section .t0618F8,"ax",%progbits
	.global _f0618F8
_f0618F8:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #20
	ldm	r0, {r0, r1, r2, r3}
	stm	sp, {r0, r1, r2, r3}
	mov	r1, sp
	mov	r0, #0
	bl _a04E6FC
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)
	subcs	ip, r2, r4, lsr #30
	mov	r0, r1
	mov	r1, r2
	b _a0505A0
	add	r0, r0, #8192	@ 0x2000
	strb	r1, [r0, #3588]	@ 0xe04
	bx	lr
	movw	r1, #11780	@ 0x2e04
	add	r2, r0, #11776	@ 0x2e00
	ldrb	r1, [r1, r0]
	add	r0, r0, #11520	@ 0x2d00
	b _a056940

/* ---- f_06194C @ 0x06194C (112 B) ---- */
	.section .t06194C,"ax",%progbits
	.global _f06194C
_f06194C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r7, [pc, #92]	@ 0x619b8
	movw	r0, #11778	@ 0x2e02
	mov	r4, #0
	add	r6, r5, r0
	mov	r2, r6
	ldr	r0, [r7]
	add	r0, r0, r4, lsl #1
	ldrh	r1, [r0]
	add	r0, r5, r4, lsl #8
	bl _a056940
	add	r4, r4, #1
	cmp	r4, #30
	blt _a061964
	mov	r4, #0
	ldr	r0, [r7, #4]
	mov	r2, r6
	add	r0, r0, r4, lsl #1
	ldrh	r1, [r0]
	add	r0, r5, r4, lsl #8
	add	r0, r0, #7680	@ 0x1e00
	bl _a056940
	add	r4, r4, #1
	cmp	r4, #15
	blt _a06198C
	pop	{r4, r5, r6, r7, r8, pc}
	strdcs	r0, [r5], #-24	@ 0xffffffe8

/* ---- f_0619BC @ 0x0619BC (452 B) ---- */
	.section .t0619BC,"ax",%progbits
	.global _f0619BC
_f0619BC:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #2076]	@ 0x81c
	add	r0, r0, #1
	str	r0, [r4, #2076]	@ 0x81c
	ldr	r0, [r4, #4]
	ldrh	r1, [r0, #16]
	bics	r1, r1, #98	@ 0x62
	beq _a0619EC
	ldr	r1, [r4, #2088]	@ 0x828
	add	r1, r1, #1
	str	r1, [r4, #2088]	@ 0x828
	ldrh	r1, [r0, #16]
	tst	r1, #2
	beq _a061AD4
	ldrh	r1, [r4, #10]
	ldrh	r2, [r4, #8]
	cmp	r2, r1
	bhi _a061A20
	ldrh	r1, [r4, #10]
	ldrh	r2, [r4, #8]
	sub	r1, r1, r2
	movw	r2, #1023	@ 0x3ff
	cmp	r1, r2
	blt _a061A44
	ldrh	r1, [r4, #8]
	ldrh	r2, [r4, #10]
	cmp	r1, r2
	bls _a061AA4
	ldrh	r1, [r4, #8]
	ldrh	r2, [r4, #10]
	sub	r1, r1, r2
	cmp	r1, #1
	ble _a061AA4
	ldrb	r0, [r0, #20]
	ldrh	r1, [r4, #10]
	add	r2, r4, #12
	strb	r0, [r1, r2]
	dmb	oshst
	ldrh	r0, [r4, #10]
	add	r0, r0, #1
	bic	r0, r0, #130048	@ 0x1fc00
	strh	r0, [r4, #10]
	ldr	r0, [r4, #4]
	ldrh	r1, [r0, #16]
	bic	r1, r1, #2
	strh	r1, [r0, #16]
	ldr	r0, [r4, #2072]	@ 0x818
	cmp	r0, #0
	beq _a061A8C
	mov	r1, #1
	bl _a04FF80
	ldr	r0, [r4, #2080]	@ 0x820
	add	r0, r0, #1
	str	r0, [r4, #2080]	@ 0x820
	add	r0, r4, #2112	@ 0x840
	pop	{r3, r4, r5, lr}
	b _a014A44
	ldrb	r1, [r0, #20]
	strb	r1, [sp]
	ldrh	r1, [r0, #16]
	bic	r1, r1, #2
	strh	r1, [r0, #16]
	ldr	r0, [r4, #2080]	@ 0x820
	add	r0, r0, #1
	str	r0, [r4, #2080]	@ 0x820
	ldr	r0, [r4, #2084]	@ 0x824
	add	r0, r0, #1
	str	r0, [r4, #2084]	@ 0x824
	pop	{r3, r4, r5, pc}
	ldr	r0, [r4, #2092]	@ 0x82c
	add	r0, r0, #1
	str	r0, [r4, #2092]	@ 0x82c
	pop	{r3, r4, r5, pc}
	ldr	r1, [r0, #2096]	@ 0x830
	add	r1, r1, #1
	str	r1, [r0, #2096]	@ 0x830
	ldr	r2, [r0, #4]
	ldrh	r1, [r2, #16]
	tst	r1, #32
	beq _a061B70
	add	r1, r0, #1024	@ 0x400
	ldrh	r3, [r1, #12]
	ldrh	ip, [r1, #14]
	cmp	r3, ip
	beq _a061B60
	ldrh	r3, [r1, #12]
	add	ip, r0, #1040	@ 0x410
	ldrb	r3, [r3, ip]
	strb	r3, [r2, #12]
	dmb	oshst
	ldrh	r2, [r1, #12]
	add	r2, r2, #1
	bic	r2, r2, #130048	@ 0x1fc00
	strh	r2, [r1, #12]
	ldr	r1, [r0, #4]
	ldrh	r2, [r1, #16]
	bic	r2, r2, #96	@ 0x60
	strh	r2, [r1, #16]
	ldr	r1, [r0, #2100]	@ 0x834
	add	r1, r1, #1
	str	r1, [r0, #2100]	@ 0x834
	movw	r1, #2120	@ 0x848
	add	r0, r0, r1
	b _a014A44
	ldrh	r0, [r2, #8]
	bic	r0, r0, #128	@ 0x80
	strh	r0, [r2, #8]
	bx	lr
	ldr	r1, [r0, #2104]	@ 0x838
	add	r1, r1, #1
	str	r1, [r0, #2104]	@ 0x838
	bx	lr

/* ---- f_061B80 @ 0x061B80 (124 B) ---- */
	.section .t061B80,"ax",%progbits
	.global _f061B80
_f061B80:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	movw	r0, #6000	@ 0x1770
	sub	sp, sp, #8
	mov	r5, r2
	mov	r6, r1
	mul	r7, r3, r0
	mov	r4, #0
	/* 61BA0: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	str	r0, [sp, #4]
	sub	r2, r5, r4
	ldr	r0, [r8]
	add	r1, r6, r4
	ldr	r3, [r0, #16]
	mov	r0, r8
	blx	r3
	add	r4, r4, r0
	cmp	r4, r5
	bne _a061BD8
	add	sp, sp, #8
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
	/* 61BD8: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	ldr	r1, [sp, #4]
	str	r0, [sp]
	sub	r0, r0, r1
	cmp	r0, r7
	bls _a061BA8
	add	sp, sp, #8
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_061BFC @ 0x061BFC (104 B) ---- */
	.section .t061BFC,"ax",%progbits
	.global _f061BFC
_f061BFC:
	push	{r4, lr}
	mov	r4, r0
	ldr	ip, [r4, #4]
	ldr	r0, [sp, #8]
	cmp	ip, #0
	beq _a061C20
	str	r0, [r4, #2072]	@ 0x818
	mov	r0, #0
	pop	{r4, pc}
	str	r1, [r4, #4]
	mov	r1, r3
	str	r0, [r4, #2072]	@ 0x818
	mov	r0, #0
	str	r2, [r4, #2064]	@ 0x810
	str	r3, [r4, #2068]	@ 0x814
	bl _a04E228
	cmp	r0, #0
	ble _a061C5C
	ldr	r1, [r4, #2064]	@ 0x810
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	movgt	r0, #0
	bgt _a061C1C
	mvn	r0, #0
	pop	{r4, pc}

/* ---- f_061C64 @ 0x061C64 (36 B) ---- */
	.section .t061C64,"ax",%progbits
	.global _f061C64
_f061C64:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #2068]	@ 0x814
	ldr	r0, [r0, #8]
	bl _a016398
	ldr	r0, [r4, #2064]	@ 0x810
	ldr	r0, [r0, #8]
	pop	{r4, lr}
	b _a016398

/* ---- f_061C88 @ 0x061C88 (244 B) ---- */
	.section .t061C88,"ax",%progbits
	.global _f061C88
_f061C88:
	add	r2, r0, #1024	@ 0x400
	push	{r4}		@ (str r4, [sp, #-4]!)
	mvn	r3, #0
	ldrh	ip, [r2, #14]
	ldrh	r4, [r2, #12]
	cmp	ip, r4
	bcc _a061CBC
	ldrh	ip, [r2, #14]
	ldrh	r4, [r2, #12]
	sub	ip, ip, r4
	movw	r4, #1023	@ 0x3ff
	cmp	ip, r4
	blt _a061CE0
	ldrh	ip, [r2, #12]
	ldrh	r4, [r2, #14]
	cmp	ip, r4
	bls _a061D18
	ldrh	ip, [r2, #12]
	ldrh	r4, [r2, #14]
	sub	ip, ip, r4
	cmp	ip, #1
	ble _a061D18
	ldrh	r3, [r2, #14]
	add	ip, r0, #1040	@ 0x410
	strb	r1, [r3, ip]
	dmb	oshst
	ldrh	r1, [r2, #14]
	add	r1, r1, #1
	bic	r1, r1, #130048	@ 0x1fc00
	strh	r1, [r2, #14]
	dmb	oshst
	ldr	r0, [r0, #4]
	ldrh	r1, [r0, #8]
	orr	r1, r1, #128	@ 0x80
	strh	r1, [r0, #8]
	mov	r3, #0
	pop	{r4}		@ (ldr r4, [sp], #4)
	mov	r0, r3
	bx	lr
	push	{r4, r5}
	mov	r3, #0
	add	ip, r0, #12
	b _a061D58
	ldrh	r4, [r0, #8]
	ldrb	r4, [r4, ip]
	strb	r4, [r1], #1
	dmb	oshst
	ldrh	r4, [r0, #8]
	add	r4, r4, #1
	bic	r4, r4, #130048	@ 0x1fc00
	strh	r4, [r0, #8]
	add	r3, r3, #1
	subs	r2, r2, #1
	bcc _a061D70
	ldrh	r4, [r0, #10]
	ldrh	r5, [r0, #8]
	cmp	r4, r5
	bne _a061D34
	mov	r0, r3
	pop	{r4, r5}
	bx	lr

/* ---- f_061D7C @ 0x061D7C (52 B) ---- */
	.section .t061D7C,"ax",%progbits
	.global _f061D7C
_f061D7C:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [sp, #16]
	str	r0, [sp]
	mov	r0, r4
	bl _a061DB0
	ldr	r0, [r4, #2068]	@ 0x814
	ldr	r0, [r0, #8]
	bl _a016354
	ldr	r0, [r4, #2064]	@ 0x810
	ldr	r0, [r0, #8]
	pop	{r3, r4, r5, lr}
	b _a016354

/* ---- f_061DB0 @ 0x061DB0 (268 B) ---- */
	.section .t061DB0,"ax",%progbits
	.global _f061DB0
_f061DB0:
	push	{r4, r5, r6, lr}
	cmp	r2, #7
	mov	r5, #0
	mov	r4, r0
	ldr	r6, [sp, #16]
	moveq	r5, #64	@ 0x40
	cmp	r3, #0
	beq _a061DE4
	cmp	r3, #1
	orreq	r5, r5, #32
	beq _a061DE4
	cmp	r3, #2
	orreq	r5, r5, #48	@ 0x30
	ldr	r0, [pc, #204]	@ 0x61eb8
	cmp	r6, #1
	lsl	r1, r1, #5
	orrne	r5, r5, #8
	bl _a055148
	sub	r2, r0, #1
	mov	r0, #0
	strh	r0, [r4, #10]
	strh	r0, [r4, #8]
	add	r1, r4, #1024	@ 0x400
	strh	r0, [r1, #14]
	strh	r0, [r1, #12]
	str	r0, [r4, #2076]	@ 0x81c
	str	r0, [r4, #2080]	@ 0x820
	str	r0, [r4, #2088]	@ 0x828
	str	r0, [r4, #2092]	@ 0x82c
	str	r0, [r4, #2096]	@ 0x830
	str	r0, [r4, #2100]	@ 0x834
	str	r0, [r4, #2104]	@ 0x838
	ldr	r1, [r4, #4]
	strh	r0, [r1, #8]
	ldr	r1, [r4, #4]
	ldrh	r3, [r1, #24]
	orr	r3, r3, #6
	strh	r3, [r1, #24]
	ldr	r1, [r4, #4]
	ldrh	r3, [r1, #16]
	bic	r3, r3, #145	@ 0x91
	strh	r3, [r1, #16]
	ldr	r1, [r4, #4]
	ldrh	r3, [r1, #36]	@ 0x24
	strh	r0, [r1, #36]	@ 0x24
	ldr	r1, [r4, #4]
	strh	r0, [r1, #8]
	ldr	r0, [r4, #4]
	strh	r5, [r0]
	ldr	r0, [r4, #4]
	strb	r2, [r0, #4]
	tst	r6, #128	@ 0x80
	beq _a061E94
	ldr	r0, [r4, #4]
	ldrh	r1, [r0, #24]
	orr	r1, r1, #1
	strh	r1, [r0, #24]
	ldr	r0, [r4, #4]
	ldrh	r1, [r0, #24]
	bic	r1, r1, #6
	strh	r1, [r0, #24]
	ldr	r0, [r4, #4]
	ldrh	r1, [r0, #8]
	orr	r1, r1, #248	@ 0xf8
	strh	r1, [r0, #8]
	pop	{r4, r5, r6, pc}
	bicseq	r9, r0, #0

/* ---- f_061EBC @ 0x061EBC (64 B) ---- */
	.section .t061EBC,"ax",%progbits
	.global _f061EBC
_f061EBC:
	push	{r4, r5, r6, r7, r8, lr}
	subs	r5, r2, #1
	mov	r4, r1
	mov	r7, r0
	mov	r6, #0
	bcc _a061EF4
	ldrb	r1, [r4], #1
	mov	r0, r7
	bl _a061C88
	cmn	r0, #1
	beq _a061EF4
	subs	r5, r5, #1
	add	r6, r6, #1
	bcs _a061ED4
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_061EFC @ 0x061EFC (64 B) ---- */
	.section .t061EFC,"ax",%progbits
	.global _f061EFC
_f061EFC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	mov	r6, r1
	mov	r7, r0
	mov	r4, #0
	ldr	r0, [r7]
	sub	r2, r5, r4
	add	r1, r6, r4
	ldr	r3, [r0, #16]
	mov	r0, r7
	blx	r3
	add	r4, r4, r0
	cmp	r4, r5
	blt _a061F10
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_061F3C @ 0x061F3C (104 B) ---- */
	.section .t061F3C,"ax",%progbits
	.global _f061F3C
_f061F3C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, #0
	mov	r8, r3
	mov	r6, r2
	mov	r7, r1
	mov	r9, r0
	mov	r5, r4
	sub	r2, r6, r4
	ldr	r0, [r9]
	add	r1, r7, r4
	add	r5, r5, #1
	ldr	ip, [r0, #16]
	mov	r0, r9
	blx	ip
	add	r4, r4, r0
	cmp	r4, r6
	bne _a061F88
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	cmp	r5, r8
	ble _a061F98
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #1
	bl _a04F7C0
	b _a061F58

/* ---- f_061FA4 @ 0x061FA4 (224 B) ---- */
	.section .t061FA4,"ax",%progbits
	.global _f061FA4
_f061FA4:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #2068]	@ 0x814
	ldr	r0, [r0, #8]
	bl _a016398
	ldr	r0, [r4, #2064]	@ 0x810
	ldr	r0, [r0, #8]
	bl _a016398
	mov	r1, #0
	strh	r1, [r4, #10]
	strh	r1, [r4, #8]
	add	r0, r4, #1024	@ 0x400
	strh	r1, [r0, #14]
	strh	r1, [r0, #12]
	ldr	r0, [r4, #2068]	@ 0x814
	ldr	r0, [r0, #8]
	bl _a016354
	ldr	r0, [r4, #2064]	@ 0x810
	ldr	r0, [r0, #8]
	bl _a016354
	mov	r0, #0
	pop	{r4, pc}
	push	{r4, r5, r6}
	add	r4, r0, #1024	@ 0x400
	mov	ip, r0
	ldrh	r0, [r4, #14]
	ldrh	r3, [r4, #12]
	cmp	r0, r3
	bcc _a062028
	sub	r3, r0, r3
	movw	r5, #1023	@ 0x3ff
	sub	r3, r5, r3
	b _a062030
	sub	r3, r3, r0
	sub	r3, r3, #1
	cmp	r3, r2
	movcc	r0, #0
	bcc _a06207C
	subs	r3, r2, #1
	bcc _a062060
	add	r6, ip, r0
	ldrb	r5, [r1], #1
	strb	r5, [r6, #1040]	@ 0x410
	add	r0, r0, #1
	subs	r3, r3, #1
	bfc	r0, #10, #22
	bcs _a062044
	strh	r0, [r4, #14]
	dmb	oshst
	ldr	r0, [ip, #4]
	ldrh	r1, [r0, #8]
	orr	r1, r1, #128	@ 0x80
	strh	r1, [r0, #8]
	mov	r0, r2
	pop	{r4, r5, r6}
	bx	lr

/* ---- f_062084 @ 0x062084 (16 B) ---- */
	.section .t062084,"ax",%progbits
	.global _f062084
_f062084:
	ldr	r1, [pc, #4]	@ 0x62090
	str	r1, [r0]
	bx	lr
	subcs	ip, r2, ip, ror #22

/* ---- f_062094 @ 0x062094 (48 B) ---- */
	.section .t062094,"ax",%progbits
	.global _f062094
_f062094:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [pc, #28]	@ 0x620c0
	mvn	r1, r1
	add	r0, r0, r4
	bl _a0634A4
	movw	r1, #391	@ 0x187
	mul	r0, r0, r1
	add	r0, r4, r0, lsl #1
	add	r0, r0, #2912	@ 0xb60
	pop	{r4, pc}
	/* 620C0: ldrdeq	r3, [r1], -r8 */
	.word 0x00013CD8

/* ---- f_0620C4 @ 0x0620C4 (132 B) ---- */
	.section .t0620C4,"ax",%progbits
	.global _f0620C4
_f0620C4:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	movs	r9, r3
	mov	r7, r2
	mov	r8, r1
	ldr	r6, [sp, #32]
	mov	r5, r0
	movne	r4, #0
	moveq	r1, #0
	beq _a062110
	mov	r1, r9
	ldrb	r0, [r7, r4]
	eor	r0, r0, r6
	bl _a033688
	ldrb	r0, [r5, r0]
	strb	r0, [r8, r4]
	add	r4, r4, #1
	cmp	r4, #800	@ 0x320
	blt _a0620E8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r0, [r7, r1]
	eor	r0, r0, r6
	ldrb	r0, [r5, r0]
	strb	r0, [r8, r1]
	add	r1, r1, #1
	cmp	r1, #800	@ 0x320
	blt _a062110
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	rsb	r1, r1, r1, lsl #3
	add	r1, r1, r1, lsl #1
	add	r0, r0, r1, lsl #2
	movw	r1, #64916	@ 0xfd94
	add	r0, r0, r1
	bx	lr

/* ---- f_062148 @ 0x062148 (200 B) ---- */
	.section .t062148,"ax",%progbits
	.global _f062148
_f062148:
	push	{r3, r4, r5, r6, r7, lr}
	mov	ip, r2
	add	r2, r1, r1, lsl #3
	mov	r4, r3
	add	r2, r2, r1, lsl #4
	ldr	r3, [sp, #24]
	movw	r6, #40913	@ 0x9fd1
	cmp	ip, #8
	add	r2, r0, r2, lsl #5
	mov	r5, #0
	add	r2, r2, r6
	add	r0, r0, r1, lsl #8
	beq _a06219C
	cmp	ip, #9
	movne	r0, #0
	beq _a0621B4
	add	r0, r0, #1
	cmp	r0, #800	@ 0x320
	blt _a062188
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r1, r4
	str	r5, [sp]
	bl _a0620C4
	pop	{r3, r4, r5, r6, r7, lr}
	ldr	r0, [pc, #28]	@ 0x621d0
	b _a0633C0
	mov	r1, r4
	add	r0, r0, #7680	@ 0x1e00
	str	r5, [sp]
	bl _a0620C4
	pop	{r3, r4, r5, r6, r7, lr}
	ldr	r0, [pc, #4]	@ 0x621d4
	b _a0633A0
	subcs	r1, r7, ip, lsl r3
	subcs	r4, r7, r8, ror #22
	ldr	r0, [pc, #44]	@ 0x6220c
	cmp	r2, #8
	beq _a0621FC
	cmp	r2, #9
	ldreq	r0, [r0, #4]
	addeq	r0, r0, r1, lsl #1
	ldrheq	r0, [r0]
	movne	r0, #0
	bx	lr
	ldr	r0, [r0]
	add	r0, r0, r1, lsl #1
	ldrh	r0, [r0]
	bx	lr
	strdcs	r0, [r5], #-24	@ 0xffffffe8

/* ---- f_062210 @ 0x062210 (200 B) ---- */
	.section .t062210,"ax",%progbits
	.global _f062210
_f062210:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [pc, #84]	@ 0x62274
	mvn	r1, r1
	mov	r5, r1
	add	r0, r0, r4
	bl _a0634E8
	ldr	r6, [pc, #68]	@ 0x62278
	ldr	r1, [r6, #8]
	cmp	r1, #1
	bne _a06224C
	mov	r1, r5
	ldr	r0, [pc, #52]	@ 0x6227c
	add	r0, r0, r4
	bl _a0634E8
	ldr	r1, [r6, #8]
	movw	r2, #3325	@ 0xcfd
	mul	r1, r1, r2
	add	r2, r0, r0, lsl #3
	add	r0, r2, r0, lsl #4
	add	r1, r4, r1, lsl #6
	add	r0, r1, r0, lsl #6
	ldr	r1, [pc, #16]	@ 0x62280
	add	r0, r0, r1
	pop	{r4, r5, r6, pc}
	andeq	r2, r8, r4, ror #24
	strdcs	r0, [r5], #-24	@ 0xffffffe8
	andeq	r2, r8, r0, ror #24
	andeq	sl, r1, r0, ror #27
	cmp	r2, #8
	beq _a0622B0
	cmp	r2, #9
	movne	r0, #0
	bne _a0622AC
	cmp	r3, #0
	ldrne	r0, [pc, #36]	@ 0x622c8
	ldreq	r0, [pc, #36]	@ 0x622cc
	add	r0, r0, r1, lsl #1
	ldrh	r0, [r0]
	bx	lr
	cmp	r3, #0
	ldrne	r0, [pc, #20]	@ 0x622d0
	ldreq	r0, [pc, #20]	@ 0x622d4
	add	r0, r0, r1, lsl #1
	ldrh	r0, [r0]
	bx	lr
	eorscs	r5, lr, r2, lsl r1
	ldrshtcs	r5, [lr], -r4
	eorscs	r5, lr, ip, lsl #1
	eorscs	r5, lr, r0, asr r0

/* ---- f_0622D8 @ 0x0622D8 (44 B) ---- */
	.section .t0622D8,"ax",%progbits
	.global _f0622D8
_f0622D8:
	ldrb	r2, [r0, #14]
	strb	r2, [r1]
	ldrb	r2, [r0, #15]
	strb	r2, [r1, #1]
	ldrb	r2, [r0, #17]
	strb	r2, [r1, #2]
	ldrb	r0, [r0, #18]
	strb	r0, [r1, #3]
	mov	r0, #0
	strb	r0, [r1, #4]
	bx	lr

/* ---- f_062304 @ 0x062304 (28 B) ---- */
	.section .t062304,"ax",%progbits
	.global _f062304
_f062304:
	mov	ip, r1
	ldr	r1, [pc, #12]	@ 0x6231c
	add	r3, r0, #14
	add	r2, r0, #4
	mov	r0, ip
	b _a0538DC
	subcs	ip, r2, r3, lsr lr

/* ---- f_062320 @ 0x062320 (100 B) ---- */
	.section .t062320,"ax",%progbits
	.global _f062320
_f062320:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	cmp	r0, r2
	bne _a06236C
	ldr	r0, [r4, #4]
	ldr	r2, [r4, #12]
	bl _a04D494
	cmp	r0, #0
	bne _a06236C
	ldr	r0, [r4, #16]
	ldr	r2, [r4, #20]
	add	r1, r0, r5
	ldr	r0, [r4, #8]
	bl _a04D494
	cmp	r0, #0
	moveq	r0, #1
	beq _a062370
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	ldr	r0, [r0, #2072]	@ 0x818
	cmp	r0, #0
	movne	r0, #1
	bx	lr

/* ---- f_062384 @ 0x062384 (4 B) ---- */
	.section .t062384,"ax",%progbits
	.global _f062384
_f062384:
	b _a053F2C

/* ---- f_062388 @ 0x062388 (44 B) ---- */
	.section .t062388,"ax",%progbits
	.global _f062388
_f062388:
	ldrb	r2, [r1]
	strb	r2, [r0]
	ldrb	r3, [r1, #1]
	strb	r3, [r0, #1]
	ldrb	ip, [r1, #2]
	strb	ip, [r0, #2]
	ldrb	r2, [r1, #3]
	strb	r2, [r0, #3]
	ldrb	r3, [r1, #4]
	strb	r3, [r0, #4]
	bx	lr

/* ---- f_0623B4 @ 0x0623B4 (68 B) ---- */
	.section .t0623B4,"ax",%progbits
	.global _f0623B4
_f0623B4:
	ldrb	r2, [r1]
	strb	r2, [r0]
	ldrb	r3, [r1, #1]
	strb	r3, [r0, #1]
	ldrb	ip, [r1, #2]
	strb	ip, [r0, #2]
	ldrb	r2, [r1, #3]
	strb	r2, [r0, #3]
	ldrb	r3, [r1, #4]
	strb	r3, [r0, #4]
	ldrb	ip, [r1, #5]
	strb	ip, [r0, #5]
	ldrb	r2, [r1, #6]
	strb	r2, [r0, #6]
	ldrb	r3, [r1, #7]
	strb	r3, [r0, #7]
	bx	lr

/* ---- f_0623F8 @ 0x0623F8 (36 B) ---- */
	.section .t0623F8,"ax",%progbits
	.global _f0623F8
_f0623F8:
	ldrh	r2, [r1]
	strh	r2, [r0]
	ldrh	ip, [r1, #2]
	strh	ip, [r0, #2]
	ldrh	r3, [r1, #4]
	strh	r3, [r0, #4]
	ldrh	r2, [r1, #6]
	strh	r2, [r0, #6]
	bx	lr

/* ---- f_06241C @ 0x06241C (28 B) ---- */
	.section .t06241C,"ax",%progbits
	.global _f06241C
_f06241C:
	ldr	r2, [r1]
	ldr	r3, [r1, #4]
	str	r2, [r0]
	str	r3, [r0, #4]
	ldrh	ip, [r1, #8]
	strh	ip, [r0, #8]
	bx	lr

/* ---- f_062438 @ 0x062438 (20 B) ---- */
	.section .t062438,"ax",%progbits
	.global _f062438
_f062438:
	ldr	r2, [r1]
	str	r2, [r0]
	ldrb	r3, [r1, #4]
	strb	r3, [r0, #4]
	bx	lr

/* ---- f_06244C @ 0x06244C (28 B) ---- */
	.section .t06244C,"ax",%progbits
	.global _f06244C
_f06244C:
	ldr	r2, [r1]
	str	r2, [r0]
	ldrh	r3, [r1, #4]
	strh	r3, [r0, #4]
	ldrb	ip, [r1, #6]
	strb	ip, [r0, #6]
	bx	lr

/* ---- f_062468 @ 0x062468 (28 B) ---- */
	.section .t062468,"ax",%progbits
	.global _f062468
_f062468:
	ldr	r2, [r1]
	ldr	r3, [r1, #4]
	str	r2, [r0]
	str	r3, [r0, #4]
	ldrb	ip, [r1, #8]
	strb	ip, [r0, #8]
	bx	lr

/* ---- f_062484 @ 0x062484 (236 B) ---- */
	.section .t062484,"ax",%progbits
	.global _f062484
_f062484:
	and	r1, r1, #255	@ 0xff
	orr	r1, r1, r1, lsl #8
	orr	r1, r1, r1, lsl #16
	str	r1, [r0]
	str	r1, [r0, #4]
	bx	lr
	/* 6249C: b	0x14625c8 */
	.word 0xEA500049
	svclt	0x001820c1
	stcleq	0, cr2, [sl, #-16]
	/* 624A8: @ <UNDEFINED> instruction: 0xf040bf18 */
	.word 0xF040BF18
	/* 624AC: vhadd.s8	d16, d0, d1 */
	.word 0xF2400001
	/* 624B0: bl	0xfecff0b4 */
	.word 0xEBB272FF
	svclt	0x00085f51
	andeq	pc, r2, r0, asr #32
	svclt	0x00082801
	ldrbmi	r2, [r0, -r5]!
	add	ip, pc, #1
	bx	ip
	/* 624CC: strdlt	fp, [r1], pc	@ <UNPREDICTABLE> */
	.word 0xB081B5FF
	andseq	r0, r7, ip, lsl r0
	andle	r0, r7, lr
	and	r9, r2, r1, lsl #26
	ldrmi	r0, [r0, r8, lsr #32]!
	eoreq	r1, r0, sp, ror #19
	rscsle	r1, r9, #100, 28	@ 0x640
	andlt	r9, r5, r1, lsl #16
	stmdavs	r1, {r4, r5, r6, r7, r8, sl, fp, ip, sp, pc}
	andle	r2, r1, r0, lsl #18
	ldrbmi	r2, [r0, -r0]!
	andvs	r2, r1, r1, lsl #2
	ldrbmi	r0, [r0, -r8]!
	ldrlt	r2, [r0, #-0]
	ldc2l	7, cr15, [fp], {242}	@ 0xf2
	ldmdacc	r0!, {r4, r8, sl, fp, ip, sp, pc}
	andle	r2, r1, #655360	@ 0xa0000
	ldrbmi	r2, [r0, -r1]!
	ldrbmi	r2, [r0, -r0]!
	stmdbcs	r0, {r4, r8, sl, ip, sp, pc}
	stmdavc	r8, {r1, r3, ip, lr, pc}
	andle	r2, r7, r0, lsl #16
	ldrbtmi	r4, [r8], #-2053	@ 0xfffff7fb
	/* 62528: mrc	7, 4, APSR_nzcv, cr14, cr1, {7} */
	.word 0xEE9EF7F1
	andle	r2, r1, r0, lsl #16
	ldclt	0, cr2, [r0, #-0]
	ldrbtmi	r4, [r8], #-2050	@ 0xfffff7fe
	andeq	fp, r0, r0, lsl sp
	/* 6253C: strhteq	sl, [ip], -lr */
	.word 0x002CADBE
	/* 62540: strhteq	sl, [ip], -r6 */
	.word 0x002CADB6
	stmdbcs	r0, {r4, r8, sl, ip, sp, pc}
	stmdavc	r8, {r1, r3, ip, lr, pc}
	andle	r2, r7, r0, lsl #16
	ldrbtmi	r4, [r8], #-2053	@ 0xfffff7fb
	/* 62554: mcr	7, 4, pc, cr8, cr1, {7}	@ <UNPREDICTABLE> */
	.word 0xEE88F7F1
	andle	r2, r1, r0, lsl #16
	ldclt	0, cr2, [r0, #-0]
	ldrbtmi	r4, [r8], #-2050	@ 0xfffff7fe
	andeq	fp, r0, r0, lsl sp
	eoreq	sl, ip, r2, lsr #29
	mlaeq	ip, sl, lr, sl

/* ---- f_062570 @ 0x062570 (12 B) ---- */
	.section .t062570,"ax",%progbits
	.global _f062570
_f062570:
	strh	r1, [r0]
	strh	r2, [r0, #2]
	bx	lr

/* ---- f_06257C @ 0x06257C (40 B) ---- */
	.section .t06257C,"ax",%progbits
	.global _f06257C
_f06257C:
	mov	r2, #0
	add	r3, r0, r2, lsl #1
	add	r2, r2, #1
	cmp	r2, #1200	@ 0x4b0
	strh	r1, [r3, #8]
	blt _a062580
	add	r1, r0, #8
	str	r1, [r0, #4]
	str	r0, [r0, #2408]	@ 0x968
	bx	lr

/* ---- f_0625A4 @ 0x0625A4 (56 B) ---- */
	.section .t0625A4,"ax",%progbits
	.global _f0625A4
_f0625A4:
	mov	r2, #0
	add	r3, r1, r2, lsl #1
	add	ip, r0, r2, lsl #1
	add	r2, r2, #1
	ldrh	r3, [r3, #8]
	cmp	r2, #1200	@ 0x4b0
	strh	r3, [ip, #8]
	blt _a0625A8
	ldr	r1, [r1]
	str	r1, [r0]
	add	r1, r0, #8
	str	r1, [r0, #4]
	str	r0, [r0, #2408]	@ 0x968
	bx	lr

/* ---- f_0625DC @ 0x0625DC (264 B) ---- */
	.section .t0625DC,"ax",%progbits
	.global _f0625DC
_f0625DC:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r0
	mov	sl, r2
	mov	fp, r3
	ldr	r4, [sp, #44]	@ 0x2c
	ldr	r6, [sp, #48]	@ 0x30
	ldr	r7, [sp, #40]	@ 0x28
	mov	r0, r4
	/* 625FC: blx	0x63aae */
	.word 0xFB00052A
	mov	r2, sl
	mov	r3, fp
	/* 62608: blx	0x63b04 */
	.word 0xFA00053D
	/* 6260C: blx	0x639f4 */
	.word 0xFA0004F8
	str	r0, [sp]
	cmp	r4, #0
	ldr	r0, [r7]
	ldrh	r5, [r7]
	str	r0, [r8]
	ldrh	r0, [r7, #2]
	ldr	r1, [r7, #4]
	sub	r0, r0, #1
	mul	r0, r0, r5
	add	r9, r1, r0, lsl #1
	add	r0, r8, r0, lsl #1
	add	r8, r0, #8
	mov	r0, #0
	movgt	r1, #0
	ble _a062664
	mls	r2, r0, r5, r6
	add	r0, r0, #1
	cmp	r4, r0
	add	r2, r8, r2, lsl #1
	strh	r1, [r2]
	bgt _a06264C
	cmp	r4, #0
	mov	r7, #0
	ble _a0626AC
	mov	r0, r7
	/* 62674: blx	0x63aae */
	.word 0xFB00050C
	mov	r2, sl
	mov	r3, fp
	/* 62680: blx	0x63b04 */
	.word 0xFA00051F
	/* 62684: blx	0x639f4 */
	.word 0xFA0004DA
	mls	r1, r7, r5, r6
	mls	r0, r0, r5, r6
	add	r7, r7, #1
	cmp	r4, r7
	add	r1, r9, r1, lsl #1
	ldrh	r1, [r1]
	add	r0, r8, r0, lsl #1
	strh	r1, [r0]
	bgt _a062670
	ldr	r0, [sp]
	cmp	r0, r4
	bge _a0626E0
	sub	r1, r4, #1
	mls	r1, r1, r5, r6
	add	r1, r9, r1, lsl #1
	mls	r3, r0, r5, r6
	ldrh	r2, [r1]
	add	r0, r0, #1
	cmp	r0, r4
	add	r3, r8, r3, lsl #1
	strh	r2, [r3]
	blt _a0626C4
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0626E4 @ 0x0626E4 (160 B) ---- */
	.section .t0626E4,"ax",%progbits
	.global _f0626E4
_f0626E4:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r0
	sub	sp, sp, #12
	mov	r7, r2
	mov	r8, r3
	mov	r5, #0
	ldr	r4, [sp, #40]	@ 0x28
	ldrh	r0, [r4]
	cmp	r0, #0
	ble _a06277C
	ldr	r0, [r4, #4]
	ldrh	ip, [r4, #2]
	mov	r1, #0
	add	r0, r0, r5, lsl #1
	cmp	ip, #0
	ldrhgt	r6, [r4]
	ble _a06276C
	mul	r2, r6, r1
	add	r2, r0, r2, lsl #1
	ldrh	r2, [r2]
	cmp	r2, #0
	beq _a062760
	sub	r0, ip, r1
	str	r0, [sp, #4]
	mov	r2, r7
	mov	r3, r8
	mov	r0, r9
	str	r5, [sp, #8]
	str	r4, [sp]
	bl _a0625DC
	b _a06276C
	add	r1, r1, #1
	cmp	ip, r1
	bgt _a062728
	add	r5, r5, #1
	ldrh	r0, [r4]
	cmp	r0, r5
	bgt _a06270C
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_062784 @ 0x062784 (44 B) ---- */
	.section .t062784,"ax",%progbits
	.global _f062784
_f062784:
	mov	r2, #0
	add	r3, r0, r2, lsl #1
	add	r2, r2, #1
	cmp	r2, #2160	@ 0x870
	strh	r1, [r3, #8]
	blt _a062788
	add	r1, r0, #8
	str	r1, [r0, #4]
	movw	r1, #4328	@ 0x10e8
	str	r0, [r1, r0]
	bx	lr

/* ---- f_0627B0 @ 0x0627B0 (12 B) ---- */
	.section .t0627B0,"ax",%progbits
	.global _f0627B0
_f0627B0:
	strh	r1, [r0]
	strh	r2, [r0, #2]
	bx	lr

/* ---- f_0627BC @ 0x0627BC (48 B) ---- */
	.section .t0627BC,"ax",%progbits
	.global _f0627BC
_f0627BC:
	mov	r2, #0
	movw	r3, #5580	@ 0x15cc
	add	ip, r0, r2, lsl #1
	add	r2, r2, #1
	cmp	r2, r3
	strh	r1, [ip, #8]
	blt _a0627C4
	add	r1, r0, #8
	str	r1, [r0, #4]
	movw	r1, #11168	@ 0x2ba0
	str	r0, [r1, r0]
	bx	lr

/* ---- f_0627EC @ 0x0627EC (12 B) ---- */
	.section .t0627EC,"ax",%progbits
	.global _f0627EC
_f0627EC:
	add	r0, r0, #8192	@ 0x2000
	ldr	r0, [r0, #2976]	@ 0xba0
	bx	lr

/* ---- f_0627F8 @ 0x0627F8 (72 B) ---- */
	.section .t0627F8,"ax",%progbits
	.global _f0627F8
_f0627F8:
	mov	r2, #0
	movw	r3, #5580	@ 0x15cc
	push	{r4}		@ (str r4, [sp, #-4]!)
	add	ip, r1, r2, lsl #1
	add	r4, r0, r2, lsl #1
	add	r2, r2, #1
	ldrh	ip, [ip, #8]
	cmp	r2, r3
	strh	ip, [r4, #8]
	blt _a062804
	ldr	r1, [r1]
	str	r1, [r0]
	add	r1, r0, #8
	str	r1, [r0, #4]
	movw	r1, #11168	@ 0x2ba0
	str	r0, [r1, r0]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_062840 @ 0x062840 (264 B) ---- */
	.section .t062840,"ax",%progbits
	.global _f062840
_f062840:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r0
	mov	sl, r2
	mov	fp, r3
	ldr	r4, [sp, #44]	@ 0x2c
	ldr	r6, [sp, #48]	@ 0x30
	ldr	r7, [sp, #40]	@ 0x28
	mov	r0, r4
	/* 62860: blx	0x63aae */
	.word 0xFB000491
	mov	r2, sl
	mov	r3, fp
	/* 6286C: blx	0x63b04 */
	.word 0xFA0004A4
	/* 62870: blx	0x639f4 */
	.word 0xFA00045F
	str	r0, [sp]
	cmp	r4, #0
	ldr	r0, [r7]
	ldrh	r5, [r7]
	str	r0, [r8]
	ldrh	r0, [r7, #2]
	ldr	r1, [r7, #4]
	sub	r0, r0, #1
	mul	r0, r0, r5
	add	r9, r1, r0, lsl #1
	add	r0, r8, r0, lsl #1
	add	r8, r0, #8
	mov	r0, #0
	movgt	r1, #0
	ble _a0628C8
	mls	r2, r0, r5, r6
	add	r0, r0, #1
	cmp	r4, r0
	add	r2, r8, r2, lsl #1
	strh	r1, [r2]
	bgt _a0628B0
	cmp	r4, #0
	mov	r7, #0
	ble _a062910
	mov	r0, r7
	/* 628D8: blx	0x63aae */
	.word 0xFB000473
	mov	r2, sl
	mov	r3, fp
	/* 628E4: blx	0x63b04 */
	.word 0xFA000486
	/* 628E8: blx	0x639f4 */
	.word 0xFA000441
	mls	r1, r7, r5, r6
	mls	r0, r0, r5, r6
	add	r7, r7, #1
	cmp	r4, r7
	add	r1, r9, r1, lsl #1
	ldrh	r1, [r1]
	add	r0, r8, r0, lsl #1
	strh	r1, [r0]
	bgt _a0628D4
	ldr	r0, [sp]
	cmp	r0, r4
	bge _a062944
	sub	r1, r4, #1
	mls	r1, r1, r5, r6
	add	r1, r9, r1, lsl #1
	mls	r3, r0, r5, r6
	ldrh	r2, [r1]
	add	r0, r0, #1
	cmp	r0, r4
	add	r3, r8, r3, lsl #1
	strh	r2, [r3]
	blt _a062928
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_062948 @ 0x062948 (160 B) ---- */
	.section .t062948,"ax",%progbits
	.global _f062948
_f062948:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r0
	sub	sp, sp, #12
	mov	r7, r2
	mov	r8, r3
	mov	r5, #0
	ldr	r4, [sp, #40]	@ 0x28
	ldrh	r0, [r4]
	cmp	r0, #0
	ble _a0629E0
	ldr	r0, [r4, #4]
	ldrh	ip, [r4, #2]
	mov	r1, #0
	add	r0, r0, r5, lsl #1
	cmp	ip, #0
	ldrhgt	r6, [r4]
	ble _a0629D0
	mul	r2, r6, r1
	add	r2, r0, r2, lsl #1
	ldrh	r2, [r2]
	cmp	r2, #0
	beq _a0629C4
	sub	r0, ip, r1
	str	r0, [sp, #4]
	mov	r2, r7
	mov	r3, r8
	mov	r0, r9
	str	r5, [sp, #8]
	str	r4, [sp]
	bl _a062840
	b _a0629D0
	add	r1, r1, #1
	cmp	ip, r1
	bgt _a06298C
	add	r5, r5, #1
	ldrh	r0, [r4]
	cmp	r0, r5
	bgt _a062970
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_0629E8 @ 0x0629E8 (40 B) ---- */
	.section .t0629E8,"ax",%progbits
	.global _f0629E8
_f0629E8:
	mov	r2, #0
	add	r3, r0, r2, lsl #1
	add	r2, r2, #1
	cmp	r2, #64	@ 0x40
	strh	r1, [r3, #8]
	blt _a0629EC
	add	r1, r0, #8
	str	r1, [r0, #4]
	str	r0, [r0, #136]	@ 0x88
	bx	lr

/* ---- f_062A10 @ 0x062A10 (264 B) ---- */
	.section .t062A10,"ax",%progbits
	.global _f062A10
_f062A10:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r0
	mov	sl, r2
	mov	fp, r3
	ldr	r4, [sp, #44]	@ 0x2c
	ldr	r6, [sp, #48]	@ 0x30
	ldr	r7, [sp, #40]	@ 0x28
	mov	r0, r4
	/* 62A30: blx	0x63aae */
	.word 0xFB00041D
	mov	r2, sl
	mov	r3, fp
	/* 62A3C: blx	0x63b04 */
	.word 0xFA000430
	/* 62A40: blx	0x639f4 */
	.word 0xFA0003EB
	str	r0, [sp]
	cmp	r4, #0
	ldr	r0, [r7]
	ldrh	r5, [r7]
	str	r0, [r8]
	ldrh	r0, [r7, #2]
	ldr	r1, [r7, #4]
	sub	r0, r0, #1
	mul	r0, r0, r5
	add	r9, r1, r0, lsl #1
	add	r0, r8, r0, lsl #1
	add	r8, r0, #8
	mov	r0, #0
	movgt	r1, #0
	ble _a062A98
	mls	r2, r0, r5, r6
	add	r0, r0, #1
	cmp	r4, r0
	add	r2, r8, r2, lsl #1
	strh	r1, [r2]
	bgt _a062A80
	cmp	r4, #0
	mov	r7, #0
	ble _a062AE0
	mov	r0, r7
	/* 62AA8: blx	0x63aae */
	.word 0xFB0003FF
	mov	r2, sl
	mov	r3, fp
	/* 62AB4: blx	0x63b04 */
	.word 0xFA000412
	/* 62AB8: blx	0x639f4 */
	.word 0xFA0003CD
	mls	r1, r7, r5, r6
	mls	r0, r0, r5, r6
	add	r7, r7, #1
	cmp	r4, r7
	add	r1, r9, r1, lsl #1
	ldrh	r1, [r1]
	add	r0, r8, r0, lsl #1
	strh	r1, [r0]
	bgt _a062AA4
	ldr	r0, [sp]
	cmp	r0, r4
	bge _a062B14
	sub	r1, r4, #1
	mls	r1, r1, r5, r6
	add	r1, r9, r1, lsl #1
	mls	r3, r0, r5, r6
	ldrh	r2, [r1]
	add	r0, r0, #1
	cmp	r0, r4
	add	r3, r8, r3, lsl #1
	strh	r2, [r3]
	blt _a062AF8
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_062B18 @ 0x062B18 (160 B) ---- */
	.section .t062B18,"ax",%progbits
	.global _f062B18
_f062B18:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r0
	sub	sp, sp, #12
	mov	r7, r2
	mov	r8, r3
	mov	r5, #0
	ldr	r4, [sp, #40]	@ 0x28
	ldrh	r0, [r4]
	cmp	r0, #0
	ble _a062BB0
	ldr	r0, [r4, #4]
	ldrh	ip, [r4, #2]
	mov	r1, #0
	add	r0, r0, r5, lsl #1
	cmp	ip, #0
	ldrhgt	r6, [r4]
	ble _a062BA0
	mul	r2, r6, r1
	add	r2, r0, r2, lsl #1
	ldrh	r2, [r2]
	cmp	r2, #0
	beq _a062B94
	sub	r0, ip, r1
	str	r0, [sp, #4]
	mov	r2, r7
	mov	r3, r8
	mov	r0, r9
	str	r5, [sp, #8]
	str	r4, [sp]
	bl _a062A10
	b _a062BA0
	add	r1, r1, #1
	cmp	ip, r1
	bgt _a062B5C
	add	r5, r5, #1
	ldrh	r0, [r4]
	cmp	r0, r5
	bgt _a062B40
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_062BB8 @ 0x062BB8 (48 B) ---- */
	.section .t062BB8,"ax",%progbits
	.global _f062BB8
_f062BB8:
	mov	r2, #0
	movw	r3, #7200	@ 0x1c20
	add	ip, r0, r2, lsl #1
	add	r2, r2, #1
	cmp	r2, r3
	strh	r1, [ip, #8]
	blt _a062BC0
	add	r1, r0, #8
	str	r1, [r0, #4]
	movw	r1, #14408	@ 0x3848
	str	r0, [r1, r0]
	bx	lr

/* ---- f_062BE8 @ 0x062BE8 (60 B) ---- */
	.section .t062BE8,"ax",%progbits
	.global _f062BE8
_f062BE8:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	str	r1, [r0, #4]!
	add	r0, r0, #16
	ldr	r0, [r0, #2408]	@ 0x968
	mov	r3, r0
	ldr	r0, [r4, #16]
	str	r0, [sp]
	ldrb	r0, [r4, #8]
	ldr	r1, [r4, #4]
	ldr	r2, [r4, #12]
	bl _a0335E0
	pop	{r3, r4, r5, pc}
	strb	r1, [r0]
	bx	lr

/* ---- f_062C24 @ 0x062C24 (80 B) ---- */
	.section .t062C24,"ax",%progbits
	.global _f062C24
_f062C24:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	mov	r4, r0
	mov	r5, r3
	ldr	r7, [sp, #24]
	mov	r6, r2
	strh	r2, [r0, #8]
	mov	r1, #0
	add	r0, r0, #20
	bl _a06257C
	ldrh	r2, [r7]
	mov	r1, r6
	add	r0, r4, #20
	bl _a062570
	str	r5, [r4, #12]
	mov	r1, r8
	mov	r0, r4
	str	r7, [r4, #16]
	pop	{r4, r5, r6, r7, r8, lr}
	b _a062C1C

/* ---- f_062C74 @ 0x062C74 (72 B) ---- */
	.section .t062C74,"ax",%progbits
	.global _f062C74
_f062C74:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldrh	r0, [r1, #8]
	mov	r4, r1
	add	r1, r1, #20
	strh	r0, [r5, #8]
	add	r0, r5, #20
	bl _a0625A4
	ldr	r0, [r4, #12]
	str	r0, [r5, #12]
	ldr	r0, [r4, #16]
	str	r0, [r5, #16]
	ldrb	r0, [r4]
	strb	r0, [r5]
	ldr	r0, [r4, #4]
	str	r0, [r5, #4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_062CBC @ 0x062CBC (60 B) ---- */
	.section .t062CBC,"ax",%progbits
	.global _f062CBC
_f062CBC:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	str	r1, [r0, #4]!
	add	r0, r0, #16
	bl _a0627EC
	mov	r3, r0
	ldr	r0, [r4, #16]
	str	r0, [sp]
	ldrb	r0, [r4, #8]
	ldr	r1, [r4, #4]
	ldr	r2, [r4, #12]
	bl _a0335E0
	pop	{r3, r4, r5, pc}
	strb	r1, [r0]
	bx	lr

/* ---- f_062CF8 @ 0x062CF8 (80 B) ---- */
	.section .t062CF8,"ax",%progbits
	.global _f062CF8
_f062CF8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	mov	r4, r0
	mov	r5, r3
	ldr	r7, [sp, #24]
	mov	r6, r2
	strh	r2, [r0, #8]
	mov	r1, #0
	add	r0, r0, #20
	bl _a0627BC
	ldrh	r2, [r7]
	mov	r1, r6
	add	r0, r4, #20
	bl _a0627B0
	str	r5, [r4, #12]
	mov	r1, r8
	mov	r0, r4
	str	r7, [r4, #16]
	pop	{r4, r5, r6, r7, r8, lr}
	b _a062CF0

/* ---- f_062D48 @ 0x062D48 (72 B) ---- */
	.section .t062D48,"ax",%progbits
	.global _f062D48
_f062D48:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldrh	r0, [r1, #8]
	mov	r4, r1
	add	r1, r1, #20
	strh	r0, [r5, #8]
	add	r0, r5, #20
	bl _a0627F8
	ldr	r0, [r4, #12]
	str	r0, [r5, #12]
	ldr	r0, [r4, #16]
	str	r0, [r5, #16]
	ldrb	r0, [r4]
	strb	r0, [r5]
	ldr	r0, [r4, #4]
	str	r0, [r5, #4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_062D90 @ 0x062D90 (24 B) ---- */
	.section .t062D90,"ax",%progbits
	.global _f062D90
_f062D90:
	push	{r4, lr}
	mov	r4, r0
	mov	r2, #10
	bl _a05405C
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_062DA8 @ 0x062DA8 (24 B) ---- */
	.section .t062DA8,"ax",%progbits
	.global _f062DA8
_f062DA8:
	push	{r4, lr}
	mov	r4, r0
	mov	r2, #32
	bl _a05405C
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_062DC0 @ 0x062DC0 (204 B) ---- */
	.section .t062DC0,"ax",%progbits
	.global _f062DC0
_f062DC0:
	push	{r4, lr}
	mov	r4, r0
	mov	r2, #48	@ 0x30
	bl _a05405C
	mov	r0, r4
	pop	{r4, pc}
	push	{r4, r5, r6}
	mov	r6, #200	@ 0xc8
	ldr	r3, [r0, #800]	@ 0x320
	mvn	r4, #0
	ldrsh	r3, [r3]
	sub	r5, r3, #1
	mov	r3, #0
	ldr	ip, [r0, #800]	@ 0x320
	add	ip, ip, r3, lsl #1
	ldrsh	ip, [ip]
	cmp	ip, r5
	ldrbne	r4, [r2, r3]
	bne _a062E1C
	ldrb	r5, [r2, r3]
	cmp	r5, r4
	movgt	r4, r5
	ble _a062E20
	strb	r4, [r1, ip]
	add	r3, r3, #1
	cmp	r6, r3
	mov	r5, ip
	bgt _a062DF4
	pop	{r4, r5, r6}
	bx	lr
	push	{r4, r5}
	mov	ip, #0
	add	r4, r1, ip, lsl #1
	add	r5, r0, ip, lsl #1
	add	ip, ip, #1
	ldrh	r4, [r4]
	cmp	ip, #200	@ 0xc8
	strh	r4, [r5]
	blt _a062E40
	mov	r1, #0
	add	ip, r2, r1, lsl #1
	add	r4, r0, r1, lsl #1
	add	r4, r4, #256	@ 0x100
	add	r1, r1, #1
	ldrh	ip, [ip]
	cmp	r1, #200	@ 0xc8
	strh	ip, [r4, #144]	@ 0x90
	blt _a062E60
	str	r3, [r0, #800]	@ 0x320
	pop	{r4, r5}
	bx	lr

/* ---- f_062E8C @ 0x062E8C (96 B) ---- */
	.section .t062E8C,"ax",%progbits
	.global _f062E8C
_f062E8C:
	push	{r4, lr}
	mov	ip, r2
	mov	r4, r1
	mov	r1, #0
	add	r1, r1, #1
	cmp	r1, #200	@ 0xc8
	blt _a062E9C
	mov	r1, #0
	add	r1, r1, #1
	cmp	r1, #200	@ 0xc8
	blt _a062EAC
	add	r2, r0, #400	@ 0x190
	mov	r3, #200	@ 0xc8
	mov	r1, ip
	mov	r0, r4
	bl _a033428
	mov	r0, #0
	movw	r1, #391	@ 0x187
	add	r0, r0, #1
	cmp	r0, r1
	blt _a062ED4
	pop	{r4, pc}
	mov	ip, r2
	mov	r2, r0

/* ---- f_062EEC @ 0x062EEC (236 B) ---- */
	.section .t062EEC,"ax",%progbits
	.global _f062EEC
_f062EEC:
	push	{r4, lr}
	mov	r4, r1
	mov	r0, #0
	add	r0, r0, #1
	cmp	r0, #200	@ 0xc8
	blt _a062EF8
	mov	r0, #0
	add	r0, r0, #1
	cmp	r0, #200	@ 0xc8
	blt _a062F08
	mov	r3, #200	@ 0xc8
	mov	r1, ip
	mov	r0, r4
	bl _a03348C
	mov	r0, #0
	movw	r1, #391	@ 0x187
	add	r0, r0, #1
	cmp	r0, r1
	blt _a062F2C
	pop	{r4, pc}
	push	{r4, r5}
	ldrh	ip, [r2]
	cmp	ip, #4
	bcs _a062F60
	mov	r0, #0
	strh	r0, [r3]
	strh	r0, [r3, #2]
	pop	{r4, r5}
	bx	lr
	ldrh	r4, [r2, #2]
	cmp	r4, #0
	beq _a062FCC
	movw	r4, #791	@ 0x317
	ldr	r5, [r0, #60]	@ 0x3c
	mul	r4, r1, r4
	add	r1, r5, r4, lsl #1
	mvn	r5, #7
	add	ip, r5, ip, lsl #1
	ldrh	r1, [r1, ip]
	movw	ip, #399	@ 0x18f
	add	r1, r1, ip
	strh	r1, [r3]
	ldr	r0, [r0, #60]	@ 0x3c
	add	r0, r0, r4, lsl #1
	ldrh	r4, [r2]
	ldrh	r2, [r2, #2]
	add	r2, r2, r4
	mvn	r4, #9
	add	r2, r4, r2, lsl #1
	ldrh	r0, [r0, r2]
	add	r0, r0, ip
	sub	r0, r0, r1
	add	r0, r0, #1
	strh	r0, [r3, #2]
	pop	{r4, r5}
	bx	lr
	strh	ip, [r3]
	ldrh	r0, [r2, #2]
	b _a062FC0

/* ---- f_062FD8 @ 0x062FD8 (44 B) ---- */
	.section .t062FD8,"ax",%progbits
	.global _f062FD8
_f062FD8:
	movw	r3, #791	@ 0x317
	mov	r2, #0
	add	ip, r0, r2, lsl #1
	add	r2, r2, #1
	cmp	r2, #30
	strh	r3, [ip]
	sub	r3, r3, #10
	uxth	r3, r3
	blt _a062FE0
	str	r1, [r0, #60]	@ 0x3c
	bx	lr

/* ---- f_063004 @ 0x063004 (40 B) ---- */
	.section .t063004,"ax",%progbits
	.global _f063004
_f063004:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, [r0]
	bl _a0634D4
	str	r0, [r4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	mov	r1, #0
	str	r1, [r0]
	bx	lr

/* ---- f_06302C @ 0x06302C (28 B) ---- */
	.section .t06302C,"ax",%progbits
	.global _f06302C
_f06302C:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, [r0]
	bl _a06351C
	str	r0, [r4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_063048 @ 0x063048 (12 B) ---- */
	.section .t063048,"ax",%progbits
	.global _f063048
_f063048:
	mov	r1, #0
	str	r1, [r0]
	bx	lr

/* ---- f_063054 @ 0x063054 (28 B) ---- */
	.section .t063054,"ax",%progbits
	.global _f063054
_f063054:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, [r0]
	bl _a063560
	str	r0, [r4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_063070 @ 0x063070 (36 B) ---- */
	.section .t063070,"ax",%progbits
	.global _f063070
_f063070:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, [r0]
	bl _a0635A8
	str	r0, [r4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	strh	r1, [r0]
	bx	lr

/* ---- f_063094 @ 0x063094 (36 B) ---- */
	.section .t063094,"ax",%progbits
	.global _f063094
_f063094:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldrh	r5, [r0]
	bl _a0635BC
	strh	r0, [r4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	strh	r1, [r0]
	bx	lr

/* ---- f_0630B8 @ 0x0630B8 (36 B) ---- */
	.section .t0630B8,"ax",%progbits
	.global _f0630B8
_f0630B8:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldrh	r5, [r0]
	bl _a0635D4
	strh	r0, [r4]
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	strh	r1, [r0]
	bx	lr

/* ---- f_0630DC @ 0x0630DC (4 B) ---- */
	.section .t0630DC,"ax",%progbits
	.global _f0630DC
_f0630DC:
	ldr	r2, [pc, #52]	@ 0x63118

/* ---- f_0630E0 @ 0x0630E0 (60 B) ---- */
	.section .t0630E0,"ax",%progbits
	.global _f0630E0
_f0630E0:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #16
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	ldr	r2, [r2, #8]
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04EDA4
	str	r0, [r4, #68]	@ 0x44
	add	sp, sp, #16
	pop	{r4, pc}
	strdcs	ip, [r2], #-228	@ 0xffffff1c

/* ---- f_06311C @ 0x06311C (12 B) ---- */
	.section .t06311C,"ax",%progbits
	.global _f06311C
_f06311C:
	add	r0, r0, r1, lsl #2
	str	r2, [r0, #4]
	bx	lr

/* ---- f_063128 @ 0x063128 (4 B) ---- */
	.section .t063128,"ax",%progbits
	.global _f063128
_f063128:
	ldr	r2, [pc, #52]	@ 0x63164

/* ---- f_06312C @ 0x06312C (60 B) ---- */
	.section .t06312C,"ax",%progbits
	.global _f06312C
_f06312C:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #16
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	ldr	r2, [r2, #8]
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04EDA4
	str	r0, [r4, #132]	@ 0x84
	add	sp, sp, #16
	pop	{r4, pc}
	subcs	ip, r2, r0, lsl #30

/* ---- f_063168 @ 0x063168 (12 B) ---- */
	.section .t063168,"ax",%progbits
	.global _f063168
_f063168:
	add	r0, r0, r1, lsl #2
	str	r2, [r0, #4]
	bx	lr

/* ---- f_063174 @ 0x063174 (56 B) ---- */
	.section .t063174,"ax",%progbits
	.global _f063174
_f063174:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r1, [r0, #132]	@ 0x84
	mov	r2, #1
	mov	r0, sp
	bl _a0562B8
	mov	r0, r4
	bl _a063094
	add	r0, r4, r0, lsl #2
	ldr	r4, [r0, #4]
	mov	r0, sp
	bl _a0562D4
	mov	r0, r4
	pop	{r3, r4, r5, pc}

/* ---- f_0631AC @ 0x0631AC (4 B) ---- */
	.section .t0631AC,"ax",%progbits
	.global _f0631AC
_f0631AC:
	ldr	r2, [pc, #52]	@ 0x631e8

/* ---- f_0631B0 @ 0x0631B0 (60 B) ---- */
	.section .t0631B0,"ax",%progbits
	.global _f0631B0
_f0631B0:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #16
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	ldr	r2, [r2, #8]
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04EDA4
	str	r0, [r4, #36]	@ 0x24
	add	sp, sp, #16
	pop	{r4, pc}
	subcs	ip, r2, ip, lsl #30

/* ---- f_0631EC @ 0x0631EC (12 B) ---- */
	.section .t0631EC,"ax",%progbits
	.global _f0631EC
_f0631EC:
	add	r0, r0, r1, lsl #2
	str	r2, [r0, #4]
	bx	lr

/* ---- f_0631F8 @ 0x0631F8 (56 B) ---- */
	.section .t0631F8,"ax",%progbits
	.global _f0631F8
_f0631F8:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r1, [r0, #36]	@ 0x24
	mov	r2, #1
	mov	r0, sp
	bl _a0562B8
	mov	r0, r4
	bl _a0630B8
	add	r0, r4, r0, lsl #2
	ldr	r4, [r0, #4]
	mov	r0, sp
	bl _a0562D4
	mov	r0, r4
	pop	{r3, r4, r5, pc}

/* ---- f_063230 @ 0x063230 (4 B) ---- */
	.section .t063230,"ax",%progbits
	.global _f063230
_f063230:
	ldr	r2, [pc, #52]	@ 0x6326c

/* ---- f_063234 @ 0x063234 (60 B) ---- */
	.section .t063234,"ax",%progbits
	.global _f063234
_f063234:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #16
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	ldr	r2, [r2, #8]
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04EDA4
	str	r0, [r4, #132]	@ 0x84
	add	sp, sp, #16
	pop	{r4, pc}
	subcs	ip, r2, r8, lsl pc

/* ---- f_063270 @ 0x063270 (12 B) ---- */
	.section .t063270,"ax",%progbits
	.global _f063270
_f063270:
	add	r0, r0, r1, lsl #2
	str	r2, [r0, #4]
	bx	lr

/* ---- f_06327C @ 0x06327C (56 B) ---- */
	.section .t06327C,"ax",%progbits
	.global _f06327C
_f06327C:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r1, [r0, #132]	@ 0x84
	mov	r2, #1
	mov	r0, sp
	bl _a0562B8
	mov	r0, r4
	bl _a063094
	add	r0, r4, r0, lsl #2
	ldr	r4, [r0, #4]
	mov	r0, sp
	bl _a0562D4
	mov	r0, r4
	pop	{r3, r4, r5, pc}

/* ---- f_0632B4 @ 0x0632B4 (56 B) ---- */
	.section .t0632B4,"ax",%progbits
	.global _f0632B4
_f0632B4:
	ldrsb	ip, [r0]
	mov	r3, #0
	cmp	ip, r2
	beq _a0632D0
	sub	r3, r2, ip
	strb	r2, [r0]
	sxtb	r3, r3
	adds	r0, r1, r3
	movmi	r0, #0
	bmi _a0632E8
	cmp	r0, #256	@ 0x100
	movge	r0, #255	@ 0xff
	andlt	r0, r0, #255	@ 0xff
	bx	lr

/* ---- f_0632EC @ 0x0632EC (68 B) ---- */
	.section .t0632EC,"ax",%progbits
	.global _f0632EC
_f0632EC:
	ldrh	r2, [r0]
	cmp	r2, #16
	bcs _a06332C
	ldr	ip, [r1, #4]
	ldrh	r2, [r0, #4]
	ldr	r1, [r1]
	add	r3, r0, r2, lsl #2
	ldr	r3, [r3, #8]
	str	r1, [r3]
	add	r1, r2, #1
	and	r1, r1, #15
	str	ip, [r3, #4]
	strh	r1, [r0, #4]
	ldrh	r1, [r0]
	add	r1, r1, #1
	strh	r1, [r0]
	bx	lr

/* ---- f_063330 @ 0x063330 (20 B) ---- */
	.section .t063330,"ax",%progbits
	.global _f063330
_f063330:
	mov	r1, #0
	strh	r1, [r0]
	strh	r1, [r0, #2]
	strh	r1, [r0, #4]
	bx	lr

/* ---- f_063344 @ 0x063344 (12 B) ---- */
	.section .t063344,"ax",%progbits
	.global _f063344
_f063344:
	add	r0, r0, r1, lsl #2
	str	r2, [r0, #8]
	bx	lr

/* ---- f_063350 @ 0x063350 (52 B) ---- */
	.section .t063350,"ax",%progbits
	.global _f063350
_f063350:
	ldrh	r1, [r0]
	cmp	r1, #0
	moveq	r0, #0
	beq _a063380
	sub	r1, r1, #1
	strh	r1, [r0]
	ldrh	r1, [r0, #2]
	add	r2, r1, #1
	and	r2, r2, #15
	strh	r2, [r0, #2]
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0, #8]
	bx	lr

/* ---- f_063384 @ 0x063384 (72 B) ---- */
	.section .t063384,"ax",%progbits
	.global _f063384
_f063384:
	push	{r4, lr}
	mov	r4, r0
	bl _a063330
	mov	r0, r4
	pop	{r4, pc}
	ldr	r0, [r0, #2408]	@ 0x968
	bx	lr
	add	r0, r0, #4096	@ 0x1000
	ldr	r0, [r0, #232]	@ 0xe8
	bx	lr
	add	r0, r0, #8192	@ 0x2000
	ldr	r0, [r0, #2976]	@ 0xba0
	bx	lr
	ldr	r0, [r0, #136]	@ 0x88
	bx	lr
	add	r0, r0, #12288	@ 0x3000
	ldr	r0, [r0, #2120]	@ 0x848
	bx	lr

/* ---- f_0633CC @ 0x0633CC (28 B) ---- */
	.section .t0633CC,"ax",%progbits
	.global _f0633CC
_f0633CC:
	ldrb	r1, [r0]
	cmp	r1, #0
	ldrne	r0, [r0, #4]
	bne _a0633E4
	add	r0, r0, #20
	b _a063398
	bx	lr

/* ---- f_0633E8 @ 0x0633E8 (28 B) ---- */
	.section .t0633E8,"ax",%progbits
	.global _f0633E8
_f0633E8:
	ldrb	r1, [r0]
	cmp	r1, #0
	ldrne	r0, [r0, #4]
	bne _a063400
	add	r0, r0, #20
	b _a0633AC
	bx	lr

/* ---- f_063404 @ 0x063404 (4 B) ---- */
	.section .t063404,"ax",%progbits
	.global _f063404
_f063404:
	b _a04D44C

/* ---- f_063408 @ 0x063408 (96 B) ---- */
	.section .t063408,"ax",%progbits
	.global _f063408
_f063408:
	push	{r3, r4, r5, lr}
	mov	r4, r2
	mov	ip, #0
	add	ip, ip, #1
	cmp	ip, #800	@ 0x320
	blt _a063414
	movw	r2, #791	@ 0x317
	ldr	ip, [pc, #48]	@ 0x6345c
	mul	r1, r1, r2
	str	ip, [sp]
	ldr	r0, [r0, #60]	@ 0x3c
	add	r1, r0, r1, lsl #1
	movw	r0, #399	@ 0x18f
	add	r3, r3, r0
	add	r0, r0, r4
	bl _a033310
	mov	r0, #0
	add	r0, r0, #1
	cmp	r0, #800	@ 0x320
	blt _a06344C
	pop	{r3, r4, r5, pc}
	/* 6345C: @ <UNDEFINED> instruction: 0xfffffe75 */
	.word 0xFFFFFE75
	mov	ip, r2
	movw	r2, #791	@ 0x317

/* ---- f_063468 @ 0x063468 (60 B) ---- */
	.section .t063468,"ax",%progbits
	.global _f063468
_f063468:
	push	{r4, lr}
	mov	r4, r3
	mul	r1, r1, r2
	ldr	r0, [r0, #60]	@ 0x3c
	movw	r3, #791	@ 0x317
	add	r2, r0, r1, lsl #1
	movw	r0, #399	@ 0x18f
	add	r1, r4, #4
	add	r0, r0, ip
	bl _a0332D4
	mov	r0, #0
	add	r0, r0, #1
	cmp	r0, #800	@ 0x320
	blt _a063494
	pop	{r4, pc}

/* ---- f_0634A4 @ 0x0634A4 (48 B) ---- */
	.section .t0634A4,"ax",%progbits
	.global _f0634A4
_f0634A4:
	ldr	r0, [r0]
	add	r1, r1, #100	@ 0x64
	add	r0, r0, r1
	ldr	r1, [pc, #24]	@ 0x634d0
	smull	r2, r1, r1, r0
	asr	r2, r1, #5
	sub	r1, r2, r1, asr #31
	mvn	r2, #24
	mul	r1, r1, r2
	add	r0, r0, r1, lsl #2
	bx	lr
	/* 634D0: mvnpl	r8, pc, lsl r5 */
	.word 0x51EB851F

/* ---- f_0634D4 @ 0x0634D4 (20 B) ---- */
	.section .t0634D4,"ax",%progbits
	.global _f0634D4
_f0634D4:
	ldr	r0, [r0]
	add	r0, r0, #1
	cmp	r0, #100	@ 0x64
	moveq	r0, #0
	bx	lr

/* ---- f_0634E8 @ 0x0634E8 (52 B) ---- */
	.section .t0634E8,"ax",%progbits
	.global _f0634E8
_f0634E8:
	ldr	r0, [r0]
	add	r1, r1, #133	@ 0x85
	ldr	r3, [pc, #32]	@ 0x63518
	mov	r2, #0
	add	r1, r1, r0
	mov	r0, r1
	smlal	r2, r0, r3, r1
	asr	r2, r0, #7
	sub	r0, r2, r0, asr #31
	mvn	r2, #132	@ 0x84
	mla	r0, r0, r2, r1
	bx	lr
	/* 63518: @ <UNDEFINED> instruction: 0xf6603d99 */
	.word 0xF6603D99

/* ---- f_06351C @ 0x06351C (20 B) ---- */
	.section .t06351C,"ax",%progbits
	.global _f06351C
_f06351C:
	ldr	r0, [r0]
	add	r0, r0, #1
	cmp	r0, #133	@ 0x85
	moveq	r0, #0
	bx	lr

/* ---- f_063530 @ 0x063530 (48 B) ---- */
	.section .t063530,"ax",%progbits
	.global _f063530
_f063530:
	ldr	r0, [r0]
	add	r1, r1, #20
	add	r0, r0, r1
	ldr	r1, [pc, #24]	@ 0x6355c
	smull	r2, r1, r1, r0
	asr	r2, r1, #3
	sub	r1, r2, r1, asr #31
	rsb	r1, r1, #0
	add	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #2
	bx	lr
	strbtvs	r6, [r6], -r7, ror #12

/* ---- f_063560 @ 0x063560 (20 B) ---- */
	.section .t063560,"ax",%progbits
	.global _f063560
_f063560:
	ldr	r0, [r0]
	add	r0, r0, #1
	cmp	r0, #20
	moveq	r0, #0
	bx	lr

/* ---- f_063574 @ 0x063574 (52 B) ---- */
	.section .t063574,"ax",%progbits
	.global _f063574
_f063574:
	ldr	r0, [r0]
	add	r1, r1, #30
	ldr	r3, [pc, #32]	@ 0x635a4
	mov	r2, #0
	add	r1, r1, r0
	mov	r0, r1
	smlal	r2, r0, r3, r1
	asr	r2, r0, #4
	sub	r0, r2, r0, asr #31
	sub	r0, r0, r0, lsl #4
	add	r0, r1, r0, lsl #1
	bx	lr
	stmhi	r8, {r0, r3, r7, fp, pc}

/* ---- f_0635A8 @ 0x0635A8 (20 B) ---- */
	.section .t0635A8,"ax",%progbits
	.global _f0635A8
_f0635A8:
	ldr	r0, [r0]
	add	r0, r0, #1
	cmp	r0, #30
	moveq	r0, #0
	bx	lr

/* ---- f_0635BC @ 0x0635BC (24 B) ---- */
	.section .t0635BC,"ax",%progbits
	.global _f0635BC
_f0635BC:
	ldrh	r0, [r0]
	add	r0, r0, #1
	uxth	r0, r0
	cmp	r0, #32
	moveq	r0, #0
	bx	lr

/* ---- f_0635D4 @ 0x0635D4 (24 B) ---- */
	.section .t0635D4,"ax",%progbits
	.global _f0635D4
_f0635D4:
	ldrh	r0, [r0]
	add	r0, r0, #1
	uxth	r0, r0
	cmp	r0, #8
	moveq	r0, #0
	bx	lr

/* ---- f_0635EC @ 0x0635EC (336 B) ---- */
	.section .t0635EC,"ax",%progbits
	.global _f0635EC
_f0635EC:
	/* 635EC: b	0xfe4d0a34 */
	.word 0xEA91B510
	svclt	0x00480f03
	/* 635F4: movwmi	pc, #131	@ 0x83	@ <UNPREDICTABLE> */
	.word 0x4300F083
	orrhi	pc, sl, #0, 2
	/* 635FC: bl	0x1caa014 */
	.word 0xEB711A84
	andle	r0, r5, #768	@ 0x300
	/* 63604: bl	0x1129a54 */
	.word 0xEB431912
	/* 63608: blne	0x64240 */
	.word 0x1B00030C
	/* 6360C: tsteq	ip, r1, ror #22 */
	.word 0x010CEB61
	/* 63610: ldrd	pc, [r4, -pc]!	@ <UNPREDICTABLE> */
	.word 0xE124F8DF
	ldrpl	lr, [r1], #-2639	@ 0xfffff5b1
	/* 63618: @ <UNDEFINED> instruction: 0x5c13eba4 */
	.word 0x5C13EBA4
	svceq	0x0043ea1e
	/* 63620: b	0xfe813288 */
	.word 0xEA9EBF18
	rsbsle	r5, r3, r4, asr #30
	movweq	lr, #59939	@ 0xea23
	/* 6362C: mcreq	1, 1, pc, cr0, cr12, {6}	@ <UNPREDICTABLE> */
	.word 0x0E20F1DC
	/* 63630: tstpl	r4, r1, lsr #20 */
	.word 0x5104EA21
	orrne	pc, r0, #1124073472	@ 0x43000000
	/* 63638: blx	0x918308 */
	.word 0xFA22D332
	/* 6363C: bl	0x4a2e74 */
	.word 0xEB10FE0C
	/* 63640: blx	0x923680 */
	.word 0xFA23000E
	/* 63644: bl	0x10e2e7c */
	.word 0xEB41FE0C
	/* 63648: @ <UNDEFINED> instruction: 0xf1cc010e */
	.word 0xF1CC010E
	/* 6364C: blx	0x126ed4 */
	.word 0xFA030E20
	/* 63650: bl	0x4a2e90 */
	.word 0xEB10FE0E
	/* 63654: @ <UNDEFINED> instruction: 0xf151000e */
	.word 0xF151000E
	/* 63658: @ <UNDEFINED> instruction: 0xf5b10100 */
	.word 0xF5B10100
	/* 6365C: @ <UNDEFINED> instruction: 0xf1cc1f80 */
	.word 0xF1CC1F80
	eorsle	r0, r2, #32, 28	@ 0x200
	/* 63664: tstpl	r4, r1, lsl #22 */
	.word 0x5104EB01
	/* 63668: vpmin.s8	d15, d14, d2 */
	.word 0xF20EFA12
	/* 6366C: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	/* 63670: @ <UNDEFINED> instruction: 0x4770bf58 */
	.word 0x4770BF58
	svclt	0x00381c40
	subeq	lr, r2, #389120	@ 0x5f000
	/* 6367C: @ <UNDEFINED> instruction: 0x4770bf18 */
	.word 0x4770BF18
	svclt	0x00142800
	andeq	pc, r1, r0, lsr #32
	/* 63688: tsteq	r0, r1, asr #2	@ <UNPREDICTABLE> */
	.word 0x0100F141
	movteq	lr, #6735	@ 0x1a4f
	svcne	0x0000f513
	/* 63694: @ <UNDEFINED> instruction: 0x4770bf38 */
	.word 0x4770BF38
	bicmi	pc, r0, r1, lsr #3
	/* 6369C: bllt	0xb1f6a4 */
	.word 0xBB2AF000
	/* 636A0: bl	0x112deac */
	.word 0xEB432A01
	/* 636A4: @ <UNDEFINED> instruction: 0xf1ac0203 */
	.word 0xF1AC0203
	/* 636A8: @ <UNDEFINED> instruction: 0xf1dc0c20 */
	.word 0xF1DC0C20
	svclt	0x00320e1f
	/* 636B0: cdpeq	0, 0, cr15, cr0, cr15, {2} */
	.word 0x0E00F04F
	/* 636B4: vpmax.u8	d15, d12, d19 */
	.word 0xF30CFA23
	andeq	lr, r3, r0, lsl fp
	/* 636BC: tstpl	r4, r1, asr #22 */
	.word 0x5104EB41
	svcpl	0x0011ebb4
	/* 636C4: bl	0xfe8d7a0c */
	.word 0xEBA1D0D0
	/* 636C8: @ <UNDEFINED> instruction: 0xf5015104 */
	.word 0xF5015104
	stmdaeq	r9, {r7, r8, ip}^
	eorseq	lr, r0, pc, asr sl
	/* 636D4: tstpl	r4, r1, lsl #22 */
	.word 0x5104EB01
	/* 636D8: @ <UNDEFINED> instruction: 0xf150d30e */
	.word 0xF150D30E
	svclt	0x00380000
	/* 636E0: mcr2	10, 0, pc, cr14, cr2, {0}	@ <UNPREDICTABLE> */
	.word 0xFE0EFA12
	pop	{r3, r8, ip, lr, pc}
	bfi	r4, r0, #0, #10
	svclt	0x00381c40
	subeq	lr, r2, #389120	@ 0x5f000
	strb	sp, [r3, sl, asr #3]
	/* 636F8: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	movteq	lr, #6735	@ 0x1a4f
	svcne	0x0000f513
	/* 63704: @ <UNDEFINED> instruction: 0x4770bf38 */
	.word 0x4770BF38
	bicmi	pc, r0, r1, lsr #3
	/* 6370C: blt	0xffd1f714 */
	.word 0xBAF2F000
	svcpl	0x0044ea9e
	/* 63714: b	0x4d773c */
	.word 0xEA11D008
	pop	{r1, r2, r3, r4, r6, r8, r9, sl, fp}
	svclt	0x00044010
	/* 63720: tstmi	r0, r1	@ <UNPREDICTABLE> */
	.word 0x4100F001
	ldrbmi	r2, [r0, -r0]!
	/* 63728: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	/* 6372C: @ <UNDEFINED> instruction: 0xf000b570 */
	.word 0xF000B570
	svclt	0x0000fa93
	/* 63734: vcvtcc.s16.f64	d15, d15, #7 */
	.word 0x3EBEFB64
	/* 63738: @ <UNDEFINED> instruction: 0xffe00000 */
	.word 0xFFE00000

/* ---- f_06373C @ 0x06373C (696 B) ---- */
	.section .t06373C,"ax",%progbits
	.global _f06373C
_f06373C:
	bicmi	lr, r0, sp, lsr #18
	/* 63740: @ <UNDEFINED> instruction: 0xf8dfb430 */
	.word 0xF8DFB430
	/* 63744: b	0xf941cc */
	.word 0xEA3CC2A0
	svclt	0x00181411
	ldrne	lr, [r3], #-2620	@ 0xfffff5c4
	rschi	pc, ip, r0
	streq	lr, [r3, #-2689]	@ 0xfffff57f
	ldrne	lr, [r1], #-2588	@ 0xfffff5e4
	ldrbvc	lr, [r5], #2628	@ 0xa44
	/* 63760: b	0x7933c8 */
	.word 0xEA1CBF18
	/* 63764: @ <UNDEFINED> instruction: 0xf0001513 */
	.word 0xF0001513
	/* 63768: bl	0xfe983a8c */
	.word 0xEBA480C7
	/* 6376C: @ <UNDEFINED> instruction: 0xf04f0405 */
	.word 0xF04F0405
	/* 63770: b	0x11b4b78 */
	.word 0xEA454500
	/* 63774: b	0x11abe80 */
	.word 0xEA4521C1
	/* 63778: b	0x10ac68c */
	.word 0xEA4123C3
	/* 6377C: b	0x1137cc4 */
	.word 0xEA435150
	/* 63780: @ <UNDEFINED> instruction: 0xf1045352 */
	.word 0xF1045352
	addsmi	r7, r9, #2130706432	@ 0x7f000000
	strcc	pc, [r0], #-1284	@ 0xfffffafc
	sbccs	lr, r0, pc, asr #20
	sbccs	lr, r2, #323584	@ 0x4f000
	addsmi	fp, r0, #8, 30
	addshi	pc, ip, r0
	ldrvs	lr, [r3, #-2639]	@ 0xfffff5b1
	/* 637A0: strbne	pc, [r0], -pc, lsl #4	@ <UNPREDICTABLE> */
	.word 0x1640F20F
	/* 637A4: b	0x143ad84 */
	.word 0xEA4F5D76
	/* 637A8: blx	0x1f4bfe */
	.word 0xFB064513
	/* 637AC: @ <UNDEFINED> instruction: 0xf1c7f705 */
	.word 0xF1C7F705
	/* 637B0: blx	0x2015ba */
	.word 0xFB067780
	/* 637B4: b	0x14613d8 */
	.word 0xEA4FF707
	/* 637B8: blx	0xfea3171e */
	.word 0xFBA737D7
	rsbsmi	r6, r6, #196608	@ 0x30000
	stmcc	r0, {r3, r6, r7, r8, sl, ip, sp, lr, pc}
	/* 637C4: vmlagt.f64	d15, d22, d23 */
	.word 0xCE06FBA7
	/* 637C8: @ <UNDEFINED> instruction: 0xf1a8bf38 */
	.word 0xF1A8BF38
	/* 637CC: blx	0x2257da */
	.word 0xFB070801
	/* 637D0: @ <UNDEFINED> instruction: 0xf04fe608 */
	.word 0xF04FE608
	/* 637D4: blx	0xfe9e6fde */
	.word 0xFBA60E00
	/* 637D8: blx	0xffa067ea */
	.word 0xFBE68C02
	/* 637DC: @ <UNDEFINED> instruction: 0xf1dcce03 */
	.word 0xF1DCCE03
	/* 637E0: @ <UNDEFINED> instruction: 0xf1ce0c00 */
	.word 0xF1CE0C00
	svclt	0x00384e00
	/* 637E8: mvfeqdp	f7, #0.5 */
	.word 0x0E01F1AE
	stmdapl	ip, {r1, r2, r5, r7, r8, r9, fp, ip, sp, lr, pc}
	/* 637F0: streq	pc, [r0, -pc, asr #32] */
	.word 0x0700F04F
	streq	pc, [r0, #-79]	@ 0xffffffb1
	strhi	pc, [lr, -r6, ror #23]
	strgt	pc, [r8], -r1, lsr #23
	/* 63800: vmlagt.f64	d15, d23, d16 */
	.word 0xCE07FBA0
	/* 63804: @ <UNDEFINED> instruction: 0x060eeb16 */
	.word 0x060EEB16
	streq	pc, [r0, #-325]	@ 0xfffffebb
	strvs	pc, [r7, #-3041]	@ 0xfffff41f
	/* 63810: mcrmi	1, 7, pc, cr0, cr5, {0}	@ <UNPREDICTABLE> */
	.word 0x4EE0F115
	/* 63814: @ <UNDEFINED> instruction: 0xf5a4bf7e */
	.word 0xF5A4BF7E
	/* 63818: b	0x1830a20 */
	.word 0xEA5F3480
	/* 6381C: cmnmi	sp, r6, asr #12 */
	.word 0x416D0646
	usad8eq	r0, r6, r1
	streq	pc, [r0, #-325]	@ 0xfffffebb
	/* 63828: ldrcs	lr, [r7, -pc, asr #20] */
	.word 0x2717EA4F
	/* 6382C: strvs	lr, [r6], -pc, asr #20 */
	.word 0x6606EA4F
	strvs	lr, [r5, -r7, asr #20]
	/* 63834: ldrbmi	pc, [lr], r6, lsr #3	@ <UNPREDICTABLE> */
	.word 0x46DEF1A6
	svcpl	0x0080f1b6
	ldrcs	lr, [r5, #-2639]	@ 0xfffff5b1
	/* 63840: @ <UNDEFINED> instruction: 0x4638d91f */
	.word 0x4638D91F
	/* 63844: stceq	0, cr15, [r1], {36}	@ 0x24 */
	.word 0x0C01F024
	bicvc	lr, r4, r5, lsl #22
	svcvs	0x00fef1bc
	/* 63850: tstne	ip, r1, lsl #22 */
	.word 0x110CEB01
	ldcllt	8, cr13, [r0], #8
	/* 63858: @ <UNDEFINED> instruction: 0x8100e8bd */
	.word 0x8100E8BD
	svclt	0x005c4224
	/* 63860: cdpne	5, 8, cr15, cr0, cr1, {0} */
	.word 0x1E80F501
	svcvc	0x00c4ea9e
	/* 63868: cfldrdlt	mvd13, [r0], #8 */
	.word 0xBCF0D402
	/* 6386C: @ <UNDEFINED> instruction: 0x8100e8bd */
	.word 0x8100E8BD
	ldrtle	r4, [r8], #-548	@ 0xfffffddc
	/* 63874: @ <UNDEFINED> instruction: 0xf1a1bcf0 */
	.word 0xF1A1BCF0
	pop	{r6, r7, r8, lr}
	/* 6387C: @ <UNDEFINED> instruction: 0xf0004100 */
	.word 0xF0004100
	/* 63880: b	0x145216c */
	.word 0xEA4FBA39
	/* 63884: b	0x10ec3d4 */
	.word 0xEA4222D2
	/* 63888: b	0x143819c */
	.word 0xEA4F5243
	/* 6388C: blx	0xfea2c7e2 */
	.word 0xFBA723D3
	/* 63890: b	0x14450a0 */
	.word 0xEA4F8602
	/* 63894: b	0x106bbdc */
	.word 0xEA4020D0
	/* 63898: blx	0x2379a6 */
	.word 0xFB075041
	/* 6389C: b	0x7fd0b0 */
	.word 0xEA1E6603
	/* 638A0: b	0x14274e0 */
	.word 0xEA4F0F0E
	/* 638A4: blx	0x1abff2 */
	.word 0xFB0521D1
	svclt	0x00586602
	strpl	lr, [r0], -r6, lsr #23
	/* 638B0: @ <UNDEFINED> instruction: 0x5600ebb6 */
	.word 0x5600EBB6
	/* 638B4: vnmlaeq.f32	s29, s4, s30 */
	.word 0x0E52EA4F
	/* 638B8: @ <UNDEFINED> instruction: 0x7ec3ea4e */
	.word 0x7EC3EA4E
	/* 638BC: vmoveq.32	d14[0], lr */
	.word 0x0E0EEB18
	/* 638C0: vmoveq.s8	lr, d3[2] */
	.word 0x0E53EB56
	/* 638C4: bl	0x698fc0 */
	.word 0xEB18D5BD
	cmpmi	lr, r2, lsl #16
	/* 638CC: @ <UNDEFINED> instruction: 0xf1551c7f */
	.word 0xF1551C7F
	ldr	r0, [r6, r0, lsl #10]!
	strne	pc, [r0, #1103]	@ 0x44f
	/* 638D8: streq	pc, [r0, -pc, asr #32] */
	.word 0x0700F04F
	/* 638DC: streq	pc, [r0], -pc, asr #32 */
	.word 0x0600F04F
	stmdaeq	r0, {r0, r1, r2, r3, r6, ip, sp, lr, pc}
	ldcllt	7, cr14, [r0], #692	@ 0x2b4
	andeq	pc, r0, pc, asr #32
	bicmi	pc, r0, r1, lsl #2
	/* 638F0: tstmi	r0, r1	@ <UNPREDICTABLE> */
	.word 0x4100F001
	/* 638F4: @ <UNDEFINED> instruction: 0x8100e8bd */
	.word 0x8100E8BD
	svcne	0x000cea11
	ldrne	lr, [r3, #-2572]	@ 0xfffff5f4
	and	sp, ip, r0
	svcne	0x000cea13
	eorhi	pc, r5, r0
	andeq	pc, r0, pc, asr #32
	/* 63910: b	0xfe0d2cd8 */
	.word 0xEA81BCF0
	/* 63914: @ <UNDEFINED> instruction: 0xf0010103 */
	.word 0xF0010103
	pop	{r8, lr}
	/* 6391C: ldfltp	f0, [r0] */
	.word 0xBCF08100
	/* 63920: @ <UNDEFINED> instruction: 0x4100e8bd */
	.word 0x4100E8BD
	smlabbeq	r3, r1, sl, lr
	stmiblt	r4!, {ip, sp, lr, pc}^
	pop	{r4, r5, r6, r7, sl, fp, ip, sp, pc}
	ldrblt	r4, [r0, #-256]!	@ 0xffffff00
	/* 63934: @ <UNDEFINED> instruction: 0xf990f000 */
	.word 0xF990F000
	/* 63938: cdpcc	14, 15, cr7, cr12, cr9, {0} */
	.word 0x3EFC7E09
	stmdalt	r7, {ip, sp, lr, pc}
	smlabbeq	r3, r1, sl, lr
	andeq	pc, r0, pc, asr #32
	/* 63948: tstmi	r0, r1	@ <UNPREDICTABLE> */
	.word 0x4100F001
	/* 6394C: b	0xfe0b5714 */
	.word 0xEA814770
	/* 63950: @ <UNDEFINED> instruction: 0xf0000103 */
	.word 0xF0000103
	/* 63954: @ <UNDEFINED> instruction: 0xbcf0b9cf */
	.word 0xBCF0B9CF
	/* 63958: @ <UNDEFINED> instruction: 0x4100e8bd */
	.word 0x4100E8BD
	andeq	pc, r0, pc, asr #32
	ldrbmi	r4, [r0, -r1, lsr #18]!
	/* 63964: @ <UNDEFINED> instruction: 0xf9fbfdff */
	.word 0xF9FBFDFF
	/* 63968: vshl.s64	<illegal reg q15.5>, <illegal reg q11.5>, #52	@ 0x34 */
	.word 0xF2F4F5F7
	/* 6396C: bl	0xffbdf534 */
	.word 0xEBEDEEF0
	strbt	lr, [r6], #2281	@ 0x8e9
	/* 63974: urdledz	f6, f3 */
	.word 0xDEE0E1E3
	ldmle	sl, {r0, r2, r3, r4, r6, r7, r8, r9, fp, ip, lr, pc}^
	bicsle	sp, r4, #901775360	@ 0x35c00000
	stclgt	0, cr13, [pc, #836]	@ 0x63ccc
	stmiagt	sl, {r2, r3, r6, r7, r8, r9, fp, lr, pc}^
	strbgt	ip, [r5], #1735	@ 0x6c7
	svclt	0x00c0c1c2
	/* 63990: bllt	0xfef93090 */
	.word 0xBBBCBDBE
	/* 63994: @ <UNDEFINED> instruction: 0xb7b8b9ba */
	.word 0xB7B8B9BA
	/* 63998: @ <UNDEFINED> instruction: 0xb3b4b5b6 */
	.word 0xB3B4B5B6
	svcge	0x00b0b1b2
	/* 639A0: blge	0xfeb8f060 */
	.word 0xABACADAE
	stmiage	r8!, {r1, r3, r5, r7, r8, fp, sp, pc}
	strtge	sl, [r5], #1703	@ 0x6a7
	/* 639AC: @ <UNDEFINED> instruction: 0xa1a2a3a3 */
	.word 0xA1A2A3A3
	/* 639B0: cdpls	15, 9, cr9, cr15, cr0, {5} */
	.word 0x9E9F9FA0
	/* 639B4: blls	0xfe78ac30 */
	.word 0x9B9C9C9D
	ldmls	r9, {r1, r3, r4, r7, r8, fp, ip, pc}
	ldrls	r9, [r6, #1943]	@ 0x797
	orrsls	r9, r3, #-1795162112	@ 0x95000000
	umullsls	r9, r1, r2, r1
	/* 639C8: cdphi	15, 8, cr8, cr14, cr15, {4} */
	.word 0x8E8E8F8F
	/* 639CC: blhi	0xfe386c08 */
	.word 0x8B8C8C8D
	stmibhi	r9, {r0, r1, r3, r7, r9, fp, pc}
	strhi	r8, [r7, r8, lsl #17]
	strhi	r8, [r5], #1414	@ 0x586
	addhi	r8, r3, #132, 6	@ 0x10000002
	addhi	r8, r1, r2, lsl #3
	/* 639E4: ldrbeq	r0, [pc, r0]! */
	.word 0x07FF0000
	svcvc	0x00f80000
	add	ip, pc, #1
	bx	ip

/* ---- f_0639F4 @ 0x0639F4 (96 B) ---- */
	.section .t0639F4,"ax",%progbits
	.global _f0639F4
_f0639F4:
	movteq	lr, #6735	@ 0x1a4f
	/* 639F8: cmppl	r3, #323584	@ 0x4f000 */
	.word 0x5353EA4F
	orrvs	pc, r0, #683671552	@ 0x28c00000
	/* 63A00: tsteq	lr, #-1073741772	@ 0xc0000034	@ <UNPREDICTABLE> */
	.word 0x031EF1D3
	/* 63A04: @ <UNDEFINED> instruction: 0xf1d3bfc8 */
	.word 0xF1D3BFC8
	stcle	12, cr0, [ip, #-132]	@ 0xffffff7c
	andmi	pc, r0, #79	@ 0x4f
	sbccs	lr, r1, #270336	@ 0x42000
	subspl	lr, r0, #270336	@ 0x42000
	/* 63A18: stc2	10, cr15, [r3], {50}	@ 0x32	@ <UNPREDICTABLE> */
	.word 0xFC03FA32
	/* 63A1C: vstmiavc	r1!, {s29-s168} */
	.word 0x7CE1EA8C
	rscvc	lr, r1, ip, lsr #23
	/* 63A24: blcs	0x4757ec */
	.word 0x2B104770
	andcs	fp, r0, r4, asr #31
	/* 63A2C: @ <UNDEFINED> instruction: 0xf5034770 */
	.word 0xF5034770
	/* 63A30: @ <UNDEFINED> instruction: 0xf1bc7c78 */
	.word 0xF1BC7C78
	/* 63A34: strdle	r3, [r4], -pc	@ <UNPREDICTABLE> */
	.word 0xD0043FFF
	andmi	pc, r0, #111	@ 0x6f
	eoreq	lr, r1, r2, lsl #21
	ldrblt	r4, [r0, #-1904]!	@ 0xfffff890
	/* 63A44: @ <UNDEFINED> instruction: 0xf908f000 */
	.word 0xF908F000
	eorhi	r9, r4, r9, asr #4
	ldrbmi	r2, [r0, -r0]!
	/* 63A50: strdeq	lr, [r0], -r2 */
	.word 0x0000E7F2

/* ---- f_063A54 @ 0x063A54 (136 B) ---- */
	.section .t063A54,"ax",%progbits
	.global _f063A54
_f063A54:
	/* 63A54: tstpl	r1, #323584	@ 0x4f000 */
	.word 0x5311EA4F
	orrvs	pc, r0, #683671552	@ 0x28c00000
	/* 63A5C: tsteq	lr, #-1073741772	@ 0xc0000034	@ <UNPREDICTABLE> */
	.word 0x031EF1D3
	/* 63A60: @ <UNDEFINED> instruction: 0xf1d3bfa8 */
	.word 0xF1D3BFA8
	/* 63A64: blle	0x266aec */
	.word 0xDB080C20
	andmi	pc, r0, #79	@ 0x4f
	sbccs	lr, r1, #270336	@ 0x42000
	subspl	lr, r0, #335872	@ 0x52000
	/* 63A74: @ <UNDEFINED> instruction: 0xf003fa32 */
	.word 0xF003FA32
	andmi	r4, r9, #112, 14	@ 0x1c00000
	/* 63A7C: blcs	0x498ab0 */
	.word 0x2B10D40B
	andcs	fp, r0, r4, asr #31
	/* 63A84: @ <UNDEFINED> instruction: 0xf5034770 */
	.word 0xF5034770
	/* 63A88: @ <UNDEFINED> instruction: 0xf1bc7c78 */
	.word 0xF1BC7C78
	/* 63A8C: strdle	r3, [r5], -pc	@ <UNPREDICTABLE> */
	.word 0xD0053FFF
	rscscc	pc, pc, pc, asr #32
	/* 63A94: @ <UNDEFINED> instruction: 0xf04f4770 */
	.word 0xF04F4770
	ldrbmi	r0, [r0, -r0]!
	/* 63A9C: @ <UNDEFINED> instruction: 0xf000b570 */
	.word 0xF000B570
	svclt	0x0000f8db
	eorhi	r9, r4, r9, asr #4
	ldrbmi	r2, [r0, -r0]!
	/* 63AAC: @ <UNDEFINED> instruction: 0xf010e7f0 */
	.word 0xF010E7F0
	svclt	0x00484200
	/* 63AB4: blx	0xfec743bc */
	.word 0xFAB04240
	/* 63AB8: blx	0x4a08c0 */
	.word 0xFA10F380
	andle	pc, sl, r3, lsl #2
	/* 63AC0: tsteq	sp, #-1073741776	@ 0xc0000030	@ <UNPREDICTABLE> */
	.word 0x031DF1C3
	orrvs	pc, r0, #12582912	@ 0xc00000
	subpl	lr, r1, pc, asr #20
	andpl	lr, r3, #2048	@ 0x800
	bicscs	lr, r1, r2, lsl #22
	/* 63AD4: @ <UNDEFINED> instruction: 0xf04f4770 */
	.word 0xF04F4770
	ldrbmi	r0, [r0, -r0]!

/* ---- f_063ADC @ 0x063ADC (40 B) ---- */
	.section .t063ADC,"ax",%progbits
	.global _f063ADC
_f063ADC:
	/* 63ADC: @ <UNDEFINED> instruction: 0xf380fab0 */
	.word 0xF380FAB0
	/* 63AE0: @ <UNDEFINED> instruction: 0xf103fa10 */
	.word 0xF103FA10
	/* 63AE4: @ <UNDEFINED> instruction: 0xf1c3d00a */
	.word 0xF1C3D00A
	/* 63AE8: @ <UNDEFINED> instruction: 0xf503031d */
	.word 0xF503031D
	/* 63AEC: b	0x143c8f4 */
	.word 0xEA4F6380
	/* 63AF0: b	0x1437bfc */
	.word 0xEA4F5041
	bl _a0F8308
	/* 63AF8: @ <UNDEFINED> instruction: 0x477021d1 */
	.word 0x477021D1
	andeq	pc, r0, pc, asr #32
	andeq	r4, r0, r0, ror r7

/* ---- f_063B04 @ 0x063B04 (508 B) ---- */
	.section .t063B04,"ax",%progbits
	.global _f063B04
_f063B04:
	/* 63B04: ldrdgt	pc, [r8, #-143]	@ 0xffffff71 */
	.word 0xC148F8DF
	/* 63B08: b	0x7910d0 */
	.word 0xEA1CB570
	svclt	0x001e1e11
	ldrne	lr, [r3, #-2588]	@ 0xfffff5e4
	svceq	0x000cea9e
	svceq	0x000cea95
	rsbhi	pc, pc, r0
	streq	lr, [r3], #-2689	@ 0xfffff57f
	movtne	lr, #51747	@ 0xca23
	/* 63B28: vfnmavc.f32	s29, s8, s28 */
	.word 0x7ED4EA4E
	/* 63B2C: cmpne	ip, r1, lsr #20 */
	.word 0x114CEA21
	orrne	pc, r0, r1, asr #8
	orrne	pc, r0, #1124073472	@ 0x43000000
	/* 63B38: blx	0xfe8b4dfa */
	.word 0xFBA144AE
	/* 63B3C: blx	0xfe876b4e */
	.word 0xFBA04C02
	/* 63B40: @ <UNDEFINED> instruction: 0xf1ae6503 */
	.word 0xF1AE6503
	ldmdbne	r6!, {r0, r1, r2, r3, r4, r5, r6, r9, sl, fp, ip, sp, lr}
	streq	lr, [ip, #-2901]	@ 0xfffff4ab
	/* 63B4C: @ <UNDEFINED> instruction: 0x4c03fba1 */
	.word 0x4C03FBA1
	/* 63B50: movweq	pc, #332	@ 0x14c	@ <UNPREDICTABLE> */
	.word 0x0300F14C
	/* 63B54: @ <UNDEFINED> instruction: 0x1c02fba0 */
	.word 0x1C02FBA0
	/* 63B58: @ <UNDEFINED> instruction: 0x060ceb16 */
	.word 0x060CEB16
	/* 63B5C: @ <UNDEFINED> instruction: 0xf1534165 */
	.word 0xF1534165
	andmi	r0, r9, #0, 6
	/* 63B64: @ <UNDEFINED> instruction: 0xf046bf18 */
	.word 0xF046BF18
	/* 63B68: @ <UNDEFINED> instruction: 0xf4130601 */
	.word 0xF4130601
	/* 63B6C: tstle	fp, r0, lsl #30 */
	.word 0xD10B7F00
	/* 63B70: tstcc	r3, pc, asr #20 */
	.word 0x3103EA4F
	andcc	lr, r5, pc, asr #20
	/* 63B78: b	0x10a4850 */
	.word 0xEA410334
	/* 63B7C: b	0x1077fd8 */
	.word 0xEA405115
	/* 63B80: @ <UNDEFINED> instruction: 0xf06f5016 */
	.word 0xF06F5016
	and	r0, sl, r3, lsl #4
	biccs	lr, r3, pc, asr #20
	sbccs	lr, r5, pc, asr #20
	/* 63B90: b	0x10a4768 */
	.word 0xEA4102F4
	/* 63B94: b	0x10780f0 */
	.word 0xEA405155
	/* 63B98: @ <UNDEFINED> instruction: 0xf06f5056 */
	.word 0xF06F5056
	bl _a0E43AC
	bl _a0B4460
	/* 63BA4: b	0xfe1b8fb4 */
	.word 0xEA855502
	andle	r7, sl, lr, asr #3
	mcrreq	10, 5, lr, r4, cr15
	/* 63BB0: @ <UNDEFINED> instruction: 0xf024bf18 */
	.word 0xF024BF18
	/* 63BB4: @ <UNDEFINED> instruction: 0xf1504400 */
	.word 0xF1504400
	/* 63BB8: @ <UNDEFINED> instruction: 0xf1410000 */
	.word 0xF1410000
	/* 63BBC: b	0x863fc4 */
	.word 0xEA200100
	/* 63BC0: vqadd.s8	<illegal reg q11.5>, q8, q2 */
	.word 0xF24070D4
	strbmi	r7, [r2, #-3326]!	@ 0xfffff302
	/* 63BC8: lfmlt	f5, 3, [r0, #-0] */
	.word 0xBD70D200
	svclt	0x001442a8
	strmi	pc, [r0], #79	@ 0x4f
	/* 63BD4: strbmi	pc, [r0], #-79	@ 0xffffffb1	@ <UNPREDICTABLE> */
	.word 0x4440F04F
	svclt	0x00082e00
	/* 63BDC: @ <UNDEFINED> instruction: 0xf1be2400 */
	.word 0xF1BE2400
	svclt	0x00a86f80
	bicmi	pc, r0, r1, lsr #3
	ldrhtmi	lr, [r0], #-141	@ 0xffffff73
	addhi	pc, r2, r0, lsl #5
	andeq	pc, r0, pc, asr #32
	bicmi	pc, r0, r1, lsl #2
	/* 63BF8: tstmi	r0, r1	@ <UNPREDICTABLE> */
	.word 0x4100F001
	/* 63BFC: b	0xfe7f59c4 */
	.word 0xEA9E4770
	/* 63C00: b	0x367838 */
	.word 0xEA0C0F0C
	svclt	0x00181513
	svceq	0x000cea95
	/* 63C0C: @ <UNDEFINED> instruction: 0xf04fd006 */
	.word 0xF04FD006
	/* 63C10: b	0xfe0a3c18 */
	.word 0xEA810000
	/* 63C14: @ <UNDEFINED> instruction: 0xf00e0e03 */
	.word 0xF00E0E03
	/* 63C18: ldflte	f4, [r0, #-0] */
	.word 0xBD704100
	/* 63C1C: @ <UNDEFINED> instruction: 0xf81cf000 */
	.word 0xF81CF000
	/* 63C20: cdpcc	0, 0, cr0, cr1, cr9, {4} */
	.word 0x3E010089
	stmdalt	r7, {ip, sp, lr, pc}
	stmdalt	r9, {ip, sp, lr, pc}
	mcrreq	10, 4, lr, r3, cr15
	mrrcpl	10, 5, lr, ip, cr15
	/* 63C34: b	0xfe0d7c5c */
	.word 0xEA81D008
	/* 63C38: @ <UNDEFINED> instruction: 0xf0000103 */
	.word 0xF0000103
	/* 63C3C: b	0x1451db0 */
	.word 0xEA4FB85B
	/* 63C40: b	0x1826d4c */
	.word 0xEA5F0C41
	/* 63C44: mvnsle	r5, ip, asr ip */
	.word 0xD1F65C5C
	andeq	pc, r0, pc, asr #32
	ldrbmi	r4, [r0, -r1, lsl #18]!
	/* 63C50: ldrbeq	r0, [pc, r0]! */
	.word 0x07FF0000
	svcvc	0x00f80000
	/* 63C58: mvfeqs	f7, #0.5 */
	.word 0x0E02F10E
	/* 63C5C: cdpeq	0, 0, cr15, cr3, cr14, {1} */
	.word 0x0E03F02E
	/* 63C60: blvs	0x1a1de0 */
	.word 0x6B04F85E
	strle	r4, [r5], #-566	@ 0xfffffdca
	/* 63C68: bl	0x112e474 */
	.word 0xEB432A01
	/* 63C6C: @ <UNDEFINED> instruction: 0xf5150503 */
	.word 0xF5150503
	ldmdale	r2, {r8, r9, sl, fp, ip}
	/* 63C74: bl	0x10adc80 */
	.word 0xEB412801
	/* 63C78: @ <UNDEFINED> instruction: 0xf51c0c01 */
	.word 0xF51C0C01
	stmdale	ip, {r8, r9, sl, fp, ip}
	/* 63C80: b	0x14580c0 */
	.word 0xEA4FD10E
	/* 63C84: @ <UNDEFINED> instruction: 0xf5157cd1 */
	.word 0xF5157CD1
	/* 63C88: bl	0x36b890 */
	.word 0xEB0C1F00
	/* 63C8C: @ <UNDEFINED> instruction: 0xf10c0c4c */
	.word 0xF10C0C4C
	svclt	0x00080c02
	/* 63C94: vldmiavc	r3, {d30-<overflow reg d67>} */
	.word 0x7CD3EB4C
	/* 63C98: @ <UNDEFINED> instruction: 0xf04fe004 */
	.word 0xF04FE004
	and	r0, r1, r8, lsl #24
	/* 63CA0: vldmiavc	r3, {s29-s107} */
	.word 0x7CD3EA4F
	strbeq	lr, [ip, #-2828]	@ 0xfffff4f4
	/* 63CA8: @ <UNDEFINED> instruction: 0xf605fa26 */
	.word 0xF605FA26
	streq	pc, [r7], -r6
	/* 63CB0: stfeqd	f7, [r4], {182}	@ 0xb6 */
	.word 0x0C04F1B6
	/* 63CB4: bl	0x4184d4 */
	.word 0xEB0ED206
	pop	{r1, r2, r7, sl, fp}
	/* 63CBC: @ <UNDEFINED> instruction: 0xf04c4070 */
	.word 0xF04C4070
	strbmi	r0, [r0, -r1, lsl #24]!
	/* 63CC4: @ <UNDEFINED> instruction: 0xf00ce8df */
	.word 0xF00CE8DF
	andeq	r0, r2, #9216	@ 0x2400
	/* 63CCC: tstmi	r0, pc, asr #32	@ <UNPREDICTABLE> */
	.word 0x4100F04F
	andeq	pc, r0, pc, asr #32
	/* 63CD4: smlatbcs	r0, r1, r5, pc	@ <UNPREDICTABLE> */
	.word 0x2100F5A1
	/* 63CD8: @ <UNDEFINED> instruction: 0x4619bd70 */
	.word 0x4619BD70
	stmdacs	r1, {r4, r9, sl, lr}
	streq	lr, [r1], #-2897	@ 0xfffff4af
	/* 63CE4: @ <UNDEFINED> instruction: 0xf5d4bf18 */
	.word 0xF5D4BF18
	svclt	0x00841400
	/* 63CEC: @ <UNDEFINED> instruction: 0xf0012000 */
	.word 0xF0012000
	/* 63CF0: ldflte	f4, [r0, #-0] */
	.word 0xBD704100
	/* 63CF4: @ <UNDEFINED> instruction: 0xf5a00808 */
	.word 0xF5A00808
	/* 63CF8: b	0x1428100 */
	.word 0xEA4F1100
	/* 63CFC: @ <UNDEFINED> instruction: 0x47700131 */
	.word 0x47700131

/* ---- f_063D00 @ 0x063D00 (768 B) ---- */
	.section .t063D00,"ax",%progbits
	.global _f063D00
_f063D00:
	/* 63D00: b	0xfe4d1148 */
	.word 0xEA91B510
	svclt	0x00480f03
	/* 63D08: movwmi	pc, #131	@ 0x83	@ <UNPREDICTABLE> */
	.word 0x4300F083
	/* 63D0C: cfldr64ge	mvdx15, [r6], #-252	@ 0xffffff04 */
	.word 0xAC76F53F
	/* 63D10: bl	0x1caa728 */
	.word 0xEB711A84
	andle	r0, r7, #768	@ 0x300
	/* 63D18: @ <UNDEFINED> instruction: 0xf08c1912 */
	.word 0xF08C1912
	/* 63D1C: bl	0x1136d24 */
	.word 0xEB434C00
	/* 63D20: blne	0x64958 */
	.word 0x1B00030C
	/* 63D24: tsteq	ip, r1, ror #22 */
	.word 0x010CEB61
	/* 63D28: ldrd	pc, [r4, pc]!	@ <UNPREDICTABLE> */
	.word 0xE1A4F8DF
	ldrpl	lr, [r1], #-2639	@ 0xfffff5b1
	/* 63D30: @ <UNDEFINED> instruction: 0x5c13eba4 */
	.word 0x5C13EBA4
	svceq	0x0043ea1e
	/* 63D38: b	0xfe8139a0 */
	.word 0xEA9EBF18
	/* 63D3C: @ <UNDEFINED> instruction: 0xf0005f44 */
	.word 0xF0005F44
	/* 63D40: b	0x944008 */
	.word 0xEA2380B0
	subsmi	r0, r2, #-1207959551	@ 0xb8000001
	/* 63D48: tstpl	r4, r1, lsr #20 */
	.word 0x5104EA21
	/* 63D4C: cmneq	lr, #199680	@ 0x30c00 */
	.word 0x036EEBC3
	/* 63D50: mrcne	15, 2, fp, cr11, cr8, {1} */
	.word 0x1E5BBF38
	/* 63D54: mcreq	1, 1, pc, cr0, cr12, {6}	@ <UNPREDICTABLE> */
	.word 0x0E20F1DC
	/* 63D58: blx	0x9189f4 */
	.word 0xFA22D325
	/* 63D5C: bl	0x4a3594 */
	.word 0xEB10FE0C
	/* 63D60: blx	0x1123da0 */
	.word 0xFA43000E
	/* 63D64: bl	0x10e359c */
	.word 0xEB41FE0C
	/* 63D68: @ <UNDEFINED> instruction: 0xf1cc010e */
	.word 0xF1CC010E
	/* 63D6C: blx	0x1275f4 */
	.word 0xFA030E20
	/* 63D70: bl	0x4a35b0 */
	.word 0xEB10FE0E
	/* 63D74: @ <UNDEFINED> instruction: 0xf151000e */
	.word 0xF151000E
	/* 63D78: @ <UNDEFINED> instruction: 0xf1cc0100 */
	.word 0xF1CC0100
	strtle	r0, [r9], #-3616	@ 0xfffff1e0
	/* 63D80: vpmin.s8	d15, d14, d2 */
	.word 0xF20EFA12
	/* 63D84: tstpl	r4, r1, lsl #22 */
	.word 0x5104EB01
	/* 63D88: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	/* 63D8C: @ <UNDEFINED> instruction: 0x4770bf58 */
	.word 0x4770BF58
	svclt	0x001c1c40
	svcmi	0x0000f1b2
	stmdacs	r0, {r4, r5, r6, r8, r9, sl, lr}
	mcrrne	15, 0, fp, r9, cr12
	andeq	pc, r1, r0, lsr #32
	/* 63DA4: bl	0x4f5b6c */
	.word 0xEB124770
	/* 63DA8: bl	0x11275b8 */
	.word 0xEB430E02
	svclt	0x00180203
	/* 63DB0: cdpeq	0, 0, cr15, cr1, cr15, {2} */
	.word 0x0E01F04F
	subeq	lr, r2, #319488	@ 0x4e000
	/* 63DB8: stfeqd	f7, [r0], #-688	@ 0xfffffd50 */
	.word 0x0C20F1AC
	/* 63DBC: mrceq	1, 0, APSR_nzcv, cr14, cr12, {6} */
	.word 0x0E1EF1DC
	/* 63DC0: blx	0x115a318 */
	.word 0xFA43D954
	/* 63DC4: bl	0x4a35fc */
	.word 0xEB10FE0C
	/* 63DC8: @ <UNDEFINED> instruction: 0xf151000e */
	.word 0xF151000E
	/* 63DCC: @ <UNDEFINED> instruction: 0xf1cc31ff */
	.word 0xF1CC31FF
	ldrble	r0, [r5, #3614]	@ 0xe1e
	/* 63DD4: mvfeqs	f7, #0.5 */
	.word 0x0E01F10E
	/* 63DD8: mcr2	10, 0, pc, cr14, cr2, {0}	@ <UNPREDICTABLE> */
	.word 0xFE0EFA12
	/* 63DDC: bl	0x10b42e4 */
	.word 0xEB414140
	bl _a0A41EC
	/* 63DE4: b	0x183aefc */
	.word 0xEA5F5C44
	ldmdble	r0, {r2, r3, r4, r6, sl, fp, ip, lr}
	sbcsvc	lr, lr, r0, lsl fp
	/* 63DF0: tstpl	r4, r1, lsl #22 */
	.word 0x5104EB01
	/* 63DF4: @ <UNDEFINED> instruction: 0xf1bebf38 */
	.word 0xF1BEBF38
	pop	{r8, r9, sl, fp, lr}
	svclt	0x00184010
	stmdacs	r0, {r4, r5, r6, r8, r9, sl, lr}
	mcrrne	15, 0, fp, r9, cr12
	andeq	pc, r1, r0, lsr #32
	eorsle	r4, r0, #112, 14	@ 0x1c00000
	/* 63E10: vldmiacs	r4, {s29-s107} */
	.word 0x2CD4EA4F
	/* 63E14: tstne	r0, r1, lsl r5	@ <UNPREDICTABLE> */
	.word 0x1100F511
	strvs	pc, [r0], #-1060	@ 0xfffffbdc
	/* 63E1C: blx	0xfecd7e90 */
	.word 0xFAB1D01B
	/* 63E20: bcc	0x36082c */
	.word 0x3A0BF281
	/* 63E24: vfmane.f32	s2, s9, s9 */
	.word 0x1EA41AA4
	/* 63E28: msreq	CPSR_, #-2147483596	@ 0x80000034 */
	.word 0x0320F1D2
	/* 63E2C: blx	0xc74078 */
	.word 0xFA304091
	/* 63E30: tstmi	r9, #201326592	@ 0xc000000	@ <UNPREDICTABLE> */
	.word 0x4319F303
	bl _a0B407C
	/* 63E38: stfcss	f7, [r0], {204}	@ 0xcc */
	.word 0x2C0071CC
	/* 63E3C: tstpl	r4, r1, lsl #22 */
	.word 0x5104EB01
	/* 63E40: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	ldrbmi	fp, [r0, -r8, lsr #31]!
	bicmi	pc, r0, r1, lsl #2
	andeq	pc, r0, pc, asr #32
	/* 63E50: tstmi	r0, r1	@ <UNPREDICTABLE> */
	.word 0x4100F001
	/* 63E54: blx	0xfec75c1c */
	.word 0xFAB04770
	/* 63E58: blx	0x4a0c60 */
	.word 0xFA10F380
	/* 63E5C: tstle	r0, r3, lsl #2	@ <UNPREDICTABLE> */
	.word 0xD100F103
	/* 63E60: bne	0xff9932a8 */
	.word 0x1AE4BD10
	strbeq	r3, [r8, #-3095]	@ 0xfffff3e9
	strb	r0, [r4, r9, asr #21]!
	/* 63E6C: tstpl	r4, r1, lsl #22 */
	.word 0x5104EB01
	subne	fp, r9, r0, lsl sp
	/* 63E74: tstpl	r4, r1, lsl #22 */
	.word 0x5104EB01
	/* 63E78: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	eorseq	lr, r0, pc, asr #20
	/* 63E80: @ <UNDEFINED> instruction: 0xf04fe002 */
	.word 0xF04FE002
	ldrbmi	r0, [r0, -r0, lsl #2]!
	svclt	0x0008004a
	rscsle	r4, r8, r0, lsl #4
	svcne	0x0000f5b2
	ldrbmi	fp, [r0, -r8, lsr #30]!
	/* 63E98: tstmi	r0, r1	@ <UNPREDICTABLE> */
	.word 0x4100F001
	andeq	pc, r0, pc, asr #32
	/* 63EA0: b	0xfe7f5c68 */
	.word 0xEA9E4770
	andle	r5, r7, r4, asr #30
	svceq	0x005eea11
	/* 63EAC: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	/* 63EB0: tstcs	r0, r4, lsl #30 */
	.word 0x2100BF04
	ldrbmi	r2, [r0, -r0]!
	/* 63EB8: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	/* 63EBC: @ <UNDEFINED> instruction: 0xf7ffb570 */
	.word 0xF7FFB570
	svclt	0x0000fecb
	/* 63EC4: cdpcc	15, 15, cr13, cr6, cr0, {2} */
	.word 0x3EF6DF40
	/* 63EC8: smlabbmi	r0, r3, r0, pc	@ <UNPREDICTABLE> */
	.word 0x4100F083
	/* 63ECC: @ <UNDEFINED> instruction: 0x47704610 */
	.word 0x47704610
	/* 63ED0: @ <UNDEFINED> instruction: 0xffe00000 */
	.word 0xFFE00000
	/* 63ED4: mcrlt	7, 4, pc, cr9, cr0, {7}	@ <UNPREDICTABLE> */
	.word 0xBE89F7F0
	andeq	r0, r0, r4, lsl r0
	andeq	r0, r0, r8, lsl r0
	andeq	r0, r0, ip, lsl r0
	andeq	r0, r0, r0, lsr #32
	andeq	r0, r0, r4, lsr #32
	andeq	r0, r0, r8, lsr #32
	andeq	r0, r0, ip, lsr #32
	andeq	r0, r0, r0, lsr r0
	andeq	r0, r0, r4, lsr r0
	andeq	r0, r0, r8, lsr r0
	andeq	r0, r0, ip, lsr r0
	andeq	r0, r0, r0, asr #32
	andeq	r0, r0, r4, asr #32
	andeq	r0, r0, r8, asr #32
	andeq	r0, r0, ip, asr #32
	andeq	r0, r0, r0, asr r0
	andeq	r0, r0, r4, asr r0
	andeq	r0, r0, r8, asr r0
	andeq	r0, r0, ip, asr r0
	andeq	r0, r0, r0, rrx
	andeq	r0, r0, r4, rrx
	/* 63F2C: (zero/跳过区域) */
	.word 0x00000000
	/* 63F30: (zero/跳过区域) */
	.word 0x00000000
	muleq	r0, r2, r0
	andscs	r2, r0, r8, lsr lr
	andeq	r0, r0, r5
	/* 63F40: (zero/跳过区域) */
	.word 0x00000000
	/* 63F44: (zero/跳过区域) */
	.word 0x00000000
	andeq	r0, r0, r3, lsr #32
	andscs	r3, r0, r4, lsr #18
	andeq	r0, r0, r5
	/* 63F54: (zero/跳过区域) */
	.word 0x00000000
	/* 63F58: (zero/跳过区域) */
	.word 0x00000000
	andscs	r3, r0, r0, lsr #19
	andeq	r0, r0, r5
	andeq	r0, r0, r0, lsl #2
	andeq	r0, r0, r0
	subcs	ip, r2, r4, lsr pc
	/* 63F70: (zero/跳过区域) */
	.word 0x00000000
	/* 63F74: (zero/跳过区域) */
	.word 0x00000000
	andscs	r3, r0, r8, lsl #26
	andeq	r0, r0, r4
	andeq	r0, r0, r0, lsl #2
	andeq	r0, r0, r0
	subcs	ip, r2, r4, lsr pc
	/* 63F8C: (zero/跳过区域) */
	.word 0x00000000
	/* 63F90: (zero/跳过区域) */
	.word 0x00000000
	andscs	r4, r0, r0, asr #32
	andeq	r0, r0, r6
	andeq	r2, r0, r0
	/* 63FA0: (zero/跳过区域) */
	.word 0x00000000
	/* 63FA4: (zero/跳过区域) */
	.word 0x00000000
	andeq	r0, r0, r8, lsl #1
	addeq	r0, r0, r0
	andeq	r0, r0, r0
	andeq	r2, r0, r0
	andeq	r0, r0, r1
	andeq	r2, r0, r0
	andeq	r0, r0, r2
	andeq	r2, r0, r0
	andeq	r0, r0, r3
	andeq	r2, r0, r0
	andeq	r0, r0, r4
	andeq	r8, r0, r0
	andeq	r0, r0, r3, lsl #1
	andeq	r8, r0, r0
	andeq	r0, r0, r4, lsl #1
	andeq	r2, r0, r0
	andeq	r0, r0, r5, lsl #1
	andeq	r2, r0, r0
	andeq	r0, r0, r6, lsl #1
	andeq	r2, r0, r0
	andeq	r0, r0, r7, lsl #1
	andeq	r2, r0, r0

