/*
 * DISPLAY 固件代码区 0x000000-0x00FFFF
 * 每段一个 .tXXXXXX section, 链接时放回原始地址。
 * 分支用绝对符号 _aXXXXXX; 无法由汇编器精确复现的指令用 .word + 注释。
 */
	.syntax unified
	.arm

/* ---- vector_table @ 0x000000 (44 B) ---- */
	.section .t000000,"ax",%progbits
	.global _f000000
_f000000:
	b _a00002C
	b _a000220
	b _a000194
	b _a000224
	b _a000228
	nop	{0}
	b _a0001D8
	b _a00021C
	nop	{0}
	nop	{0}
	subcs	ip, r4, r0

/* ---- reset_handler @ 0x00002C (360 B) ---- */
	.section .t00002C,"ax",%progbits
	.global _f00002C
_f00002C:
	mov	r0, #211	@ 0xd3
	msr	CPSR_c, r0
	ldr	sp, [pc, #-20]	@ 0x28
	mov	r0, #0
	bl _a0010E8
	bl _a000D6C
	bl _a015C50
	mov	r4, pc
	nop	{0}
	ldr	r0, [pc, #472]	@ 0x230
	subs	r0, r0, r4
	beq _a0000E4
	ldr	r2, [pc, #464]	@ 0x234
	ldr	r3, [pc, #464]	@ 0x238
	sub	r1, r2, r0
	ldm	r1!, {r4, r5, r6, r7, r8, r9, sl, fp}
	stmia	r2!, {r4, r5, r6, r7, r8, r9, sl, fp}
	cmp	r2, r3
	blt _a000068
	ldr	lr, [pc, #444]	@ 0x23c
	bx	lr
	push	{r0, r1, r2, r3}
	bl _a00086C
	pop	{r0, r1, r2, r3}
	push	{r0, r1, r2, r3}
	bl _a000ADC
	pop	{r0, r1, r2, r3}
	ldr	r3, [pc, #416]	@ 0x240
	ldm	r1!, {r4, r5, r6, r7, r8, r9, sl, fp}
	stmia	r2!, {r4, r5, r6, r7, r8, r9, sl, fp}
	cmp	r2, r3
	blt _a00009C
	ldr	r2, [pc, #400]	@ 0x244
	ldr	r3, [pc, #400]	@ 0x248
	sub	r1, r2, r0
	ldm	r1!, {r4, r5, r6, r7, r8, r9, sl, fp}
	stmia	r2!, {r4, r5, r6, r7, r8, r9, sl, fp}
	cmp	r2, r3
	blt _a0000B8
	b _a0000E0
	/* 00CC: (zero/跳过区域) */
	.word 0x00000000
	/* 00D0: (zero/跳过区域) */
	.word 0x00000000
	/* 00D4: (zero/跳过区域) */
	.word 0x00000000
	/* 00D8: (zero/跳过区域) */
	.word 0x00000000
	/* 00DC: (zero/跳过区域) */
	.word 0x00000000
	nop	{0}
	bl _a000DA8
	ldr	r0, [pc, #348]	@ 0x24c
	mov	r1, #4194304	@ 0x400000
	bl _a000E84
	mov	r0, #545259520	@ 0x20800000
	mov	r1, #2097152	@ 0x200000
	bl _a000E84
	b _a000128
	mov	r0, #1610612736	@ 0x60000000
	mov	r1, #3145728	@ 0x300000
	bl _a000E84
	ldr	r0, [pc, #312]	@ 0x250
	mov	r1, #1048576	@ 0x100000
	bl _a000E84
	ldr	r0, [pc, #304]	@ 0x254
	mov	r1, #1048576	@ 0x100000
	bl _a000E84
	bl _a000DCC
	ldr	r0, [pc, #292]	@ 0x258
	/* 0130: mcr	15, 0, r0, cr12, cr0, {0} */
	.word 0xEE0C0F10
	/* 0134: mrc	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE110F10
	bic	r0, r0, #8192	@ 0x2000
	/* 013C: mcr	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE010F10
	mov	r0, #209	@ 0xd1
	msr	CPSR_c, r0
	ldr	sp, [pc, #-296]	@ 0x28
	mov	r0, #215	@ 0xd7
	msr	CPSR_c, r0
	ldr	sp, [pc, #-308]	@ 0x28
	mov	r0, #219	@ 0xdb
	msr	CPSR_c, r0
	ldr	sp, [pc, #-320]	@ 0x28
	mov	r3, #64	@ 0x40
	sub	r2, sp, r3
	mov	r0, #210	@ 0xd2
	msr	CPSR_c, r0
	mov	sp, r2
	mov	r3, #576	@ 0x240
	sub	r2, sp, r3
	mov	r0, #223	@ 0xdf
	msr	CPSR_c, r0
	mov	sp, r2
	b _a000C20
	b _a000190

/* ---- f_000194 @ 0x000194 (8 B) ---- */
	.section .t000194,"ax",%progbits
	.global _f000194
_f000194:
	push	{ip, lr}
	mrs	lr, SPSR

/* ---- f_00019C @ 0x00019C (64 B) ---- */
	.section .t00019C,"ax",%progbits
	.global _f00019C
_f00019C:
	push	{ip, lr}
	tst	lr, #32
	ldr	lr, [sp, #12]
	ldrhne	lr, [lr, #-2]
	bicne	lr, lr, #65280	@ 0xff00
	ldreq	lr, [lr, #-4]
	biceq	lr, lr, #-16777216	@ 0xff000000
	teq	lr, #0
	bne _a0001C4
	bx	r0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip}
	pop	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip}
	pop	{ip, lr}
	msr	SPSR_fsxc, lr
	ldm	sp!, {ip, pc}^
	sub	lr, lr, #4

/* ---- f_0001DC @ 0x0001DC (16 B) ---- */
	.section .t0001DC,"ax",%progbits
	.global _f0001DC
_f0001DC:
	push	{ip, lr}
	mrs	lr, SPSR
	tst	lr, #128	@ 0x80
	ldmne	sp!, {ip, pc}^

/* ---- f_0001EC @ 0x0001EC (124 B) ---- */
	.section .t0001EC,"ax",%progbits
	.global _f0001EC
_f0001EC:
	push	{r0, r1, r2, r3, ip, lr}
	ldr	ip, [pc, #100]	@ 0x25c
	blx	ip
	cmp	r0, #0
	popeq	{r0, r1, r2, r3, ip, lr}
	msreq	SPSR_fsxc, lr
	ldmeq	sp!, {ip, pc}^
	ldr	ip, [pc, #80]	@ 0x260
	blx	ip
	blx	r0
	ldr	r0, [pc, #72]	@ 0x264
	svc	0x00000000
	b _a00021C
	b _a000220
	b _a000224
	b _a000228
	addscs	r0, r8, r0
	andscs	r0, r0, r0, asr r0
	andscs	r0, r0, r0
	andscs	r0, r0, r0, lsr #24
	andscs	r0, r0, r0, lsl #1
	subcs	sp, r2, pc, lsl r4
	subcs	sp, r2, r0, lsr #8
	/* 0248: strdcs	pc, [r3], #-255	@ 0xffffff01 */
	.word 0x2043FFFF
	andscs	r0, r0, r0
	subsvs	r0, r0, r0
	rsbvs	r0, r0, r0
	andscs	r0, r0, r0
	andscs	r6, r1, ip, lsr #5
	andscs	r5, r5, r4, lsl r2
	/* 0264: @ <UNDEFINED> instruction: 0x201552dc */
	.word 0x201552DC

/* ---- f_000268 @ 0x000268 (68 B) ---- */
	.section .t000268,"ax",%progbits
	.global _f000268
_f000268:
	ldr	r0, [pc, #1808]	@ 0x980
	sub	sp, sp, #4
	ldrh	r1, [r0, #4]
	ldrb	r1, [r1]
	strb	r1, [sp]
	mov	r1, #42240	@ 0xa500
	strh	r1, [r0, #4]
	dmb	oshst
	movw	r1, #23135	@ 0x5a5f
	strh	r1, [r0, #4]
	movw	r1, #23295	@ 0x5aff
	strh	r1, [r0, #2]
	dmb	oshst
	movw	r1, #42360	@ 0xa578
	strh	r1, [r0]
	add	sp, sp, #4
	bx	lr

/* ---- f_0002AC @ 0x0002AC (156 B) ---- */
	.section .t0002AC,"ax",%progbits
	.global _f0002AC
_f0002AC:
	cmp	r0, #0
	bxeq	lr
	add	r3, r0, #16384	@ 0x4000
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldrh	ip, [r3]
	bic	ip, ip, r1
	strh	ip, [r3]
	add	r3, r0, #16640	@ 0x4100
	ldrh	ip, [r3]
	bic	ip, ip, r1
	strh	ip, [r3]
	add	r3, r0, #768	@ 0x300
	ldrh	ip, [r3]
	orr	ip, ip, r1
	strh	ip, [r3]
	add	ip, r0, #1024	@ 0x400
	ldrh	r4, [ip]
	bic	r4, r4, r1
	strh	r4, [ip]
	add	ip, r0, #16896	@ 0x4200
	ldrh	r4, [ip]
	bic	r4, r4, r1
	strh	r4, [ip]
	lsrs	ip, r1, #16
	beq _a000320
	nop	{0}
	ldrh	ip, [r0]
	orr	ip, ip, r1
	strh	ip, [r0]
	nop	{0}
	ldrh	ip, [r3]
	bic	ip, ip, r1
	strh	ip, [r3]
	cmp	r2, #0
	uxthne	r2, r1
	orr	r1, r2, r1, lsl #16
	str	r1, [r0, #256]	@ 0x100
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_000348 @ 0x000348 (4 B) ---- */
	.section .t000348,"ax",%progbits
	.global _f000348
_f000348:
	cmp	r0, #1

/* ---- f_00034C @ 0x00034C (84 B) ---- */
	.section .t00034C,"ax",%progbits
	.global _f00034C
_f00034C:
	push	{lr}		@ (str lr, [sp, #-4]!)
	beq _a000394
	cmp	r0, #2
	bne _a00039C
	mov	r2, #1
	mov	r1, #16384	@ 0x4000
	mov	r0, #0
	bl _a0002AC
	mov	r2, #1
	mov	r1, #16
	mov	r0, #0
	bl _a0002AC
	ldr	r1, [pc, #1536]	@ 0x984
	mov	r2, #1
	ldr	r0, [pc, #1532]	@ 0x988
	bl _a0002AC
	pop	{lr}		@ (ldr lr, [sp], #4)
	b _a000268
	pop	{lr}		@ (ldr lr, [sp], #4)
	b _a000268
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_0003A0 @ 0x0003A0 (116 B) ---- */
	.section .t0003A0,"ax",%progbits
	.global _f0003A0
_f0003A0:
	ldr	r3, [pc, #1508]	@ 0x98c
	mov	r2, #1
	lsl	r1, r2, r1
	ldr	r2, [r3, r0, lsl #2]
	add	r2, r2, #16384	@ 0x4000
	ldrh	ip, [r2]
	bic	ip, ip, r1
	strh	ip, [r2]
	ldr	r2, [r3, r0, lsl #2]
	add	r2, r2, #16640	@ 0x4100
	ldrh	ip, [r2]
	bic	ip, ip, r1
	strh	ip, [r2]
	ldr	r2, [r3, r0, lsl #2]
	add	r2, r2, #768	@ 0x300
	ldrh	ip, [r2]
	orr	ip, ip, r1
	strh	ip, [r2]
	ldr	r2, [r3, r0, lsl #2]
	add	r2, r2, #1024	@ 0x400
	ldrh	ip, [r2]
	bic	ip, ip, r1
	strh	ip, [r2]
	ldr	r0, [r3, r0, lsl #2]
	add	r0, r0, #16896	@ 0x4200
	ldrh	r2, [r0]
	bic	r1, r2, r1
	strh	r1, [r0]
	bx	lr

/* ---- f_000414 @ 0x000414 (48 B) ---- */
	.section .t000414,"ax",%progbits
	.global _f000414
_f000414:
	push	{r4, r5, lr}
	mov	r2, #1
	mov	r5, r0
	lsl	r4, r2, r1
	bl _a0003A0
	ldr	r1, [pc, #1372]	@ 0x98c
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #16384	@ 0x4000
	ldrh	r1, [r0]
	orr	r1, r1, r4
	strh	r1, [r0]
	pop	{r4, r5, pc}

/* ---- f_000444 @ 0x000444 (48 B) ---- */
	.section .t000444,"ax",%progbits
	.global _f000444
_f000444:
	push	{r4, r5, lr}
	mov	r2, #1
	mov	r5, r0
	lsl	r4, r2, r1
	bl _a0003A0
	ldr	r1, [pc, #1324]	@ 0x98c
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #768	@ 0x300
	ldrh	r1, [r0]
	bic	r1, r1, r4
	strh	r1, [r0]
	pop	{r4, r5, pc}

/* ---- f_000474 @ 0x000474 (92 B) ---- */
	.section .t000474,"ax",%progbits
	.global _f000474
_f000474:
	push	{r4, lr}
	mov	r0, #0
	bl _a000348
	ldr	r4, [pc, #1284]	@ 0x98c
	mov	r1, #11
	ldr	r0, [pc, #1280]	@ 0x990
	str	r0, [r4, #28]
	mov	r0, #7
	bl _a000444
	ldr	r0, [pc, #1268]	@ 0x994
	mov	r1, #2
	str	r0, [r4, #16]
	add	r0, r0, #16
	str	r0, [r4, #32]
	mov	r0, #4
	bl _a000414
	mov	r1, #3
	mov	r0, #4
	bl _a000414
	pop	{r4, lr}
	mov	r1, #3
	mov	r0, #8
	b _a000414

/* ---- f_0004D0 @ 0x0004D0 (168 B) ---- */
	.section .t0004D0,"ax",%progbits
	.global _f0004D0
_f0004D0:
	ldr	r1, [pc, #1220]	@ 0x99c
	cmp	r0, #0
	ldrne	r0, [pc, #1208]	@ 0x998
	moveq	r0, #134217728	@ 0x8000000
	str	r0, [r1, #284]	@ 0x11c
	bx	lr
	ldr	r1, [pc, #1200]	@ 0x9a0
	ldr	r2, [r1, #72]	@ 0x48
	tst	r2, #1
	beq _a0004EC
	ldr	r2, [r1]
	orr	r2, r2, #-2147483648	@ 0x80000000
	str	r2, [r1]
	lsl	r0, r0, #16
	str	r0, [r1, #36]	@ 0x24
	mov	r0, #0
	str	r0, [r1, #40]	@ 0x28
	mov	r0, #16384	@ 0x4000
	str	r0, [r1, #48]	@ 0x30
	ldr	r0, [r1, #32]
	orr	r0, r0, #1
	str	r0, [r1, #32]
	ldr	r0, [r1, #72]	@ 0x48
	tst	r0, #1
	beq _a000528
	ldr	r0, [r1]
	bic	r0, r0, #-2147483648	@ 0x80000000
	str	r0, [r1]
	bx	lr
	ldr	r0, [pc, #1108]	@ 0x9a0
	mov	r1, #1
	str	r1, [r0, #8]
	mov	r1, #15400960	@ 0xeb0000
	str	r1, [r0, #16]
	ldr	r1, [pc, #1092]	@ 0x9a4
	str	r1, [r0, #28]
	mov	r1, #-16777216	@ 0xff000000
	str	r1, [r0, #24]
	ldr	r1, [r0, #88]	@ 0x58
	orr	r1, r1, #3
	str	r1, [r0, #88]	@ 0x58
	bx	lr

/* ---- f_000578 @ 0x000578 (4 B) ---- */
	.section .t000578,"ax",%progbits
	.global _f000578
_f000578:
	mov	r3, #1

/* ---- f_00057C @ 0x00057C (288 B) ---- */
	.section .t00057C,"ax",%progbits
	.global _f00057C
_f00057C:
	push	{r4, r5, lr}
	lsl	r1, r3, r1
	ldr	r3, [pc, #1024]	@ 0x98c
	cmp	r2, #9
	uxth	r1, r1
	addcc	pc, pc, r2, lsl #2
	b _a0005E4
	b _a0005E4
	b _a0005BC
	b _a0005BC
	b _a0005BC
	b _a0005BC
	b _a0005D0
	b _a0005D0
	b _a0005D0
	b _a0005D0
	ldr	r4, [r3, r0, lsl #2]
	add	r4, r4, #2560	@ 0xa00
	ldrh	r5, [r4]
	bic	r5, r5, r1
	b _a0005E0
	ldr	r4, [r3, r0, lsl #2]
	add	r4, r4, #2560	@ 0xa00
	ldrh	r5, [r4]
	orr	r5, r5, r1
	strh	r5, [r4]
	cmp	r2, #9
	addcc	pc, pc, r2, lsl #2
	b _a000618
	b _a000618
	b _a000648
	b _a000648
	b _a00065C
	b _a00065C
	b _a000648
	b _a000648
	b _a00065C
	b _a00065C
	strh	r5, [r4]
	cmp	r2, #9
	addcc	pc, pc, r2, lsl #2
	pop	{r4, r5, pc}
	pop	{r4, r5, pc}
	b _a000670
	b _a000684
	b _a000670
	b _a000684
	b _a000670
	b _a000684
	b _a000670
	b _a000684
	ldr	r4, [r3, r0, lsl #2]
	add	r4, r4, #1536	@ 0x600
	ldrh	r5, [r4]
	bic	r5, r5, r1
	b _a000614
	ldr	r4, [r3, r0, lsl #2]
	add	r4, r4, #1536	@ 0x600
	ldrh	r5, [r4]
	orr	r5, r5, r1
	b _a000614
	ldr	r0, [r3, r0, lsl #2]
	add	r0, r0, #1280	@ 0x500
	ldrh	r2, [r0]
	bic	r1, r2, r1
	b _a000694
	ldr	r0, [r3, r0, lsl #2]
	add	r0, r0, #1280	@ 0x500
	ldrh	r2, [r0]
	orr	r1, r1, r2
	strh	r1, [r0]
	pop	{r4, r5, pc}

/* ---- f_00069C @ 0x00069C (324 B) ---- */
	.section .t00069C,"ax",%progbits
	.global _f00069C
_f00069C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r7, r1
	mov	r0, #1
	mov	r6, r3
	mov	r8, r2
	lsl	r0, r0, r7
	uxth	r4, r0
	mov	r0, r5
	bl _a0003A0
	mov	r2, r8
	mov	r1, r7
	mov	r0, r5
	bl _a000578
	ldr	r1, [pc, #688]	@ 0x98c
	cmp	r6, #0
	beq _a000738
	cmp	r6, #1
	beq _a000764
	cmp	r6, #2
	beq _a0007A4
	cmp	r6, #3
	bne _a000734
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #16640	@ 0x4100
	ldrh	r2, [r0]
	orr	r2, r2, r4
	strh	r2, [r0]
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #16896	@ 0x4200
	ldrh	r2, [r0]
	orr	r2, r2, r4
	strh	r2, [r0]
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #1024	@ 0x400
	ldrh	r1, [r0]
	orr	r1, r1, r4
	strh	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #16896	@ 0x4200
	ldrh	r2, [r0]
	orr	r2, r2, r4
	strh	r2, [r0]
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #1024	@ 0x400
	ldrh	r1, [r0]
	orr	r1, r1, r4
	strh	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #16896	@ 0x4200
	ldrh	r2, [r0]
	bic	r2, r2, r4
	strh	r2, [r0]
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #1024	@ 0x400
	ldrh	r2, [r0]
	orr	r2, r2, r4
	strh	r2, [r0]
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #768	@ 0x300
	ldrh	r1, [r0]
	orr	r1, r1, r4
	strh	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #16896	@ 0x4200
	ldrh	r2, [r0]
	bic	r2, r2, r4
	strh	r2, [r0]
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #1024	@ 0x400
	ldrh	r2, [r0]
	orr	r2, r2, r4
	strh	r2, [r0]
	ldr	r0, [r1, r5, lsl #2]
	add	r0, r0, #768	@ 0x300
	ldrh	r1, [r0]
	bic	r1, r1, r4
	b _a000730

/* ---- f_0007E0 @ 0x0007E0 (16 B) ---- */
	.section .t0007E0,"ax",%progbits
	.global _f0007E0
_f0007E0:
	ldr	r1, [pc, #420]	@ 0x98c
	mov	r2, #2
	ldr	r0, [pc, #440]	@ 0x9a8
	mov	r3, #0

/* ---- f_0007F0 @ 0x0007F0 (124 B) ---- */
	.section .t0007F0,"ax",%progbits
	.global _f0007F0
_f0007F0:
	push	{r4, lr}
	str	r0, [r1, #36]	@ 0x24
	mov	r1, r2
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #3
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #4
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #5
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #6
	mov	r0, #9
	bl _a00069C
	pop	{r4, lr}
	mov	r3, #0
	mov	r2, #2
	mov	r1, #7
	mov	r0, #9
	b _a00069C

/* ---- f_00086C @ 0x00086C (8 B) ---- */
	.section .t00086C,"ax",%progbits
	.global _f00086C
_f00086C:
	ldr	r1, [pc, #300]	@ 0x9a0
	mov	r0, #2

/* ---- f_000874 @ 0x000874 (20 B) ---- */
	.section .t000874,"ax",%progbits
	.global _f000874
_f000874:
	push	{r4, lr}
	str	r0, [r1, #8]
	bl _a0007E0
	pop	{r4, lr}
	b _a000544

/* ---- f_000888 @ 0x000888 (68 B) ---- */
	.section .t000888,"ax",%progbits
	.global _f000888
_f000888:
	push	{r4, r5, lr}
	mov	r5, r0
	mov	r0, #1
	lsl	r4, r0, r1
	mov	r0, r5
	bl _a0003A0
	ldr	r0, [pc, #228]	@ 0x98c
	ldr	r1, [r0, r5, lsl #2]
	ldrh	r2, [r1]
	orr	r2, r2, r4
	strh	r2, [r1]
	ldr	r0, [r0, r5, lsl #2]
	add	r0, r0, #768	@ 0x300
	ldrh	r1, [r0]
	bic	r1, r1, r4
	strh	r1, [r0]
	pop	{r4, r5, pc}

/* ---- f_0008CC @ 0x0008CC (228 B) ---- */
	.section .t0008CC,"ax",%progbits
	.global _f0008CC
_f0008CC:
	ldr	r2, [pc, #216]	@ 0x9ac
	mov	r3, #1
	lsl	r1, r3, r1
	cmp	r0, #12
	addcc	pc, pc, r0, lsl #2
	b _a000978
	b _a000914
	b _a00091C
	b _a000924
	b _a00092C
	b _a000934
	b _a00093C
	b _a000944
	b _a00094C
	b _a000954
	b _a00095C
	b _a000964
	b _a00096C
	ldrh	r0, [r2]
	b _a000970
	ldrh	r0, [r2, #4]
	b _a000970
	ldrh	r0, [r2, #8]
	b _a000970
	ldrh	r0, [r2, #12]
	b _a000970
	ldrh	r0, [r2, #16]
	b _a000970
	ldrh	r0, [r2, #20]
	b _a000970
	ldrh	r0, [r2, #24]
	b _a000970
	ldrh	r0, [r2, #28]
	b _a000970
	ldrh	r0, [r2, #32]
	b _a000970
	ldrh	r0, [r2, #36]	@ 0x24
	b _a000970
	ldrh	r0, [r2, #40]	@ 0x28
	b _a000970
	ldrh	r0, [r2, #44]	@ 0x2c
	and	r0, r0, r1
	bx	lr
	mvn	r0, #0
	bx	lr
	/* 0980: ldc2l	0, cr0, [lr] */
	.word 0xFCFE0000
	andeq	r0, r1, r4
	ldc2l	0, cr3, [lr], #176	@ 0xb0
	addcs	r0, r0, r0
	ldc2l	0, cr3, [lr], #112	@ 0x70
	ldc2l	0, cr3, [lr], #64	@ 0x40
	stmdaeq	r0, {fp}
	/* 099C: ldc2l	0, cr3, [lr] */
	.word 0xFCFE3000
	svccc	0x00efa000
	eoreq	ip, r2, #128, 14	@ 0x2000000
	ldc2l	0, cr3, [lr], #144	@ 0x90
	/* 09AC: ldc2l	2, cr3, [lr] */
	.word 0xFCFE3200

/* ---- f_0009B0 @ 0x0009B0 (76 B) ---- */
	.section .t0009B0,"ax",%progbits
	.global _f0009B0
_f0009B0:
	push	{r4}		@ (str r4, [sp, #-4]!)
	mov	r2, #0
	ldr	r4, [pc, #240]	@ 0xab0
	movw	r3, #40961	@ 0xa001
	mov	r0, r2
	mov	r1, #0
	tst	r0, #1
	add	r1, r1, #1
	eorne	r0, r3, r0, lsr #1
	lsreq	r0, r0, #1
	cmp	r1, #8
	bcc _a0009C8
	uxth	r0, r0
	str	r0, [r4, r2, lsl #2]
	add	r2, r2, #1
	cmp	r2, #255	@ 0xff
	bls _a0009C0
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_0009FC @ 0x0009FC (56 B) ---- */
	.section .t0009FC,"ax",%progbits
	.global _f0009FC
_f0009FC:
	subs	r1, r1, #1
	ldrpl	r3, [pc, #168]	@ 0xab0
	bmi _a000A28
	ldrb	ip, [r2], #1
	subs	r1, r1, #1
	eor	ip, ip, r0
	and	ip, ip, #255	@ 0xff
	ldr	ip, [r3, ip, lsl #2]
	eor	r0, ip, r0, lsr #8
	uxth	r0, r0
	bpl _a000A08
	movw	r1, #65535	@ 0xffff
	eor	r0, r0, r1
	bx	lr

/* ---- f_000A34 @ 0x000A34 (72 B) ---- */
	.section .t000A34,"ax",%progbits
	.global _f000A34
_f000A34:
	push	{r4}		@ (str r4, [sp, #-4]!)
	mov	r2, #0
	ldr	r3, [pc, #112]	@ 0xab4
	ldr	r4, [pc, #104]	@ 0xab0
	mov	r0, r2
	mov	r1, #0
	tst	r0, #1
	eorne	r0, r3, r0, lsr #1
	add	r1, r1, #1
	lsreq	r0, r0, #1
	cmp	r1, #8
	bcc _a000A4C
	str	r0, [r4, r2, lsl #2]
	add	r2, r2, #1
	cmp	r2, #255	@ 0xff
	bls _a000A44
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_000A7C @ 0x000A7C (60 B) ---- */
	.section .t000A7C,"ax",%progbits
	.global _f000A7C
_f000A7C:
	subs	r1, r1, #1
	ldrpl	r3, [pc, #40]	@ 0xab0
	bmi _a000AA4
	ldrb	ip, [r2], #1
	subs	r1, r1, #1
	eor	ip, ip, r0
	and	ip, ip, #255	@ 0xff
	ldr	ip, [r3, ip, lsl #2]
	eor	r0, ip, r0, lsr #8
	bpl _a000A88
	bx	lr
	mvn	r0, r0
	bx	lr
	addscs	r4, r4, r0, ror #15
	ldc	3, cr8, [r8, #128]!	@ 0x80

/* ---- f_000AB8 @ 0x000AB8 (36 B) ---- */
	.section .t000AB8,"ax",%progbits
	.global _f000AB8
_f000AB8:
	push	{r4, lr}
	mov	r4, r0
	mov	r3, #0
	and	r1, r1, #255	@ 0xff
	cmp	r3, r2
	strbcc	r1, [r4, r3]
	addcc	r3, r3, #1
	bcc _a000AC8
	pop	{r4, pc}

/* ---- f_000ADC @ 0x000ADC (332 B) ---- */
	.section .t000ADC,"ax",%progbits
	.global _f000ADC
_f000ADC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, #0
	ldr	r0, [pc, #292]	@ 0xc10
	mov	r4, #536870912	@ 0x20000000
	mov	r5, r6
	ldr	r1, [r0, #24]
	cmp	r1, #0
	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
	str	r4, [r0, #24]
	mov	r2, #96	@ 0x60
	mov	r1, #0
	mov	r0, r4
	bl _a000AB8
	movw	r0, #48059	@ 0xbbbb
	mov	r9, #1
	str	r0, [r4]
	mov	r0, #256	@ 0x100
	stmib	r4, {r0, r9}
	mov	r0, #4063232	@ 0x3e0000
	str	r0, [r4, #32]
	mov	r0, #4194304	@ 0x400000
	str	r0, [r4, #36]	@ 0x24
	mov	r0, #4128768	@ 0x3f0000
	str	r0, [r4, #64]	@ 0x40
	mov	r0, #10485760	@ 0xa00000
	str	r0, [r4, #68]	@ 0x44
	mov	r1, #2
	mov	r0, #4
	bl _a0008CC
	uxth	r8, r0
	mov	r1, #3
	mov	r0, #4
	bl _a0008CC
	uxth	r7, r0
	mov	r1, #3
	mov	r0, #8
	bl _a0008CC
	uxth	r0, r0
	cmp	r8, #0
	mov	r1, #2
	cmpeq	r7, #0
	bne _a000B90
	cmp	r0, #0
	streq	r1, [r4, #8]
	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #124]	@ 0xc14
	ldr	r2, [pc, #124]	@ 0xc18
	add	r3, r0, #6422528	@ 0x620000
	ldr	r7, [r0]
	cmp	r7, r2
	bne _a000BBC
	ldr	r0, [r0, #4]
	cmp	r0, #0
	movne	r6, #1
	moveq	r6, #0
	b _a000BDC
	ldr	r0, [pc, #88]	@ 0xc1c
	ldr	r7, [r0]
	cmp	r7, r2
	bne _a000BDC
	ldr	r0, [r0, #4]
	cmp	r0, #0
	movne	r5, #1
	moveq	r5, #0
	cmp	r6, #0
	beq _a000BF8
	cmp	r5, #0
	moveq	r0, #406847488	@ 0x18400000
	streq	r9, [r4]
	blxeq	r0
	b _a000C04
	cmp	r5, #0
	strne	r1, [r4]
	blxne	r3
	mov	r0, #3
	str	r0, [r4, #8]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	svccc	0x00efb000
	/* 0C14: ldmdane	lr!, {}	@ <UNPREDICTABLE> */
	.word 0x183E0000
	/* 0C18: tstne	r1, r1, lsl r1 */
	.word 0x11111111
	/* 0C1C: ldmdane	pc!, {}	@ <UNPREDICTABLE> */
	.word 0x183F0000
	/* 0C20: blx	0xc28 */
	.word 0xFA000000
	/* 0C24: blx	0xd3c */
	.word 0xFA000044

/* ---- f_000C28 @ 0x000C28 (276 B) ---- */
	.section .t000C28,"ax",%progbits
	.global _f000C28
_f000C28:
	ldm	r0, {r1, r3, sp, pc}
	strmi	r0, [r2], #3072	@ 0xc00
	/* 0C30: @ <UNDEFINED> instruction: 0xf1aa4483 */
	.word 0xF1AA4483
	ldrbmi	r0, [sl, #1793]	@ 0x701
	/* 0C38: @ <UNDEFINED> instruction: 0xf000d101 */
	.word 0xF000D101
	/* 0C3C: vrshrn.i64	d15, <illegal reg q15.5>, #17 */
	.word 0xF2AFF87F
	ldm	sl!, {r0, r3, r9, sl, fp}
	/* 0C44: @ <UNDEFINED> instruction: 0xf013000f */
	.word 0xF013000F
	svclt	0x00180f01
	/* 0C4C: @ <UNDEFINED> instruction: 0xf0431afb */
	.word 0xF0431AFB
	ldrmi	r0, [r8, -r1, lsl #6]
	eorseq	ip, r2, r0, asr #12
	mlaseq	r2, r0, r6, ip
	/* 0C5C: blcc	0x7eca4 */
	.word 0x3B01F810
	/* 0C60: @ <UNDEFINED> instruction: 0xf013440a */
	.word 0xF013440A
	svclt	0x00080403
	/* 0C68: blmi	0x7ecb0 */
	.word 0x4B01F810
	svclt	0x0008111d
	/* 0C70: blpl	0x7ecb8 */
	.word 0x5B01F810
	andle	r1, r5, r4, ror #28
	/* 0C78: blvs	0x7ecc0 */
	.word 0x6B01F810
	/* 0C7C: @ <UNDEFINED> instruction: 0xf8011e64 */
	.word 0xF8011E64
	/* 0C80: mvnsle	r6, r1, lsl #22 */
	.word 0xD1F96B01
	andsle	r2, r5, r0, lsl #26
	/* 0C88: blmi	0x7ecd0 */
	.word 0x4B01F810
	/* 0C8C: movweq	pc, #49155	@ 0xc003	@ <UNPREDICTABLE> */
	.word 0x030CF003
	/* 0C90: bl	0xfe84b8c8 */
	.word 0xEBA12B0C
	svclt	0x000a0404
	/* 0C98: blcc	0x7ece0 */
	.word 0x3B01F810
	strne	lr, [r3], #2980	@ 0xba4
	strcs	lr, [r3], #-2980	@ 0xfffff45c
	/* 0CA4: movweq	pc, #4357	@ 0x1105	@ <UNPREDICTABLE> */
	.word 0x0301F105
	/* 0CA8: blvs	0x7ed00 */
	.word 0x6B01F814
	/* 0CAC: @ <UNDEFINED> instruction: 0xf8011e5b */
	.word 0xF8011E5B
	ldrble	r6, [r9, #2817]!	@ 0xb01
	svclt	0x00384291
	/* 0CB8: blcc	0x7ed00 */
	.word 0x3B01F810
	/* 0CBC: @ <UNDEFINED> instruction: 0x4770d3d1 */
	.word 0x4770D3D1
	strcs	r2, [r0], #-768	@ 0xfffffd00
	strcs	r2, [r0], -r0, lsl #10
	svclt	0x00283a10
	ldmle	fp!, {r3, r4, r5, r6, r8, lr, pc}^
	svclt	0x00280752
	svclt	0x0048c130
	ldrbmi	r6, [r0, -fp]!
	/* 0CDC: @ <UNDEFINED> instruction: 0xf0232966 */
	.word 0xF0232966
	stmdavs	r3, {r0, r3, r4, r5, r6, r7, sp, pc}
	svclt	0x00280a1b
	orreq	pc, r0, r1, asr #32
	/* 0CEC: @ <UNDEFINED> instruction: 0xf0122964 */
	.word 0xF0122964
	ldmdbcs	r5!, {r0, r1, r2, r4, r5, r6, r9, sl, sp, pc}^
	/* 0CF4: @ <UNDEFINED> instruction: 0xa674f012 */
	.word 0xA674F012
	/* 0CF8: @ <UNDEFINED> instruction: 0xf0122978 */
	.word 0xF0122978
	ldmibcs	r5!, {r0, r1, r2, r5, r6, r7, r9, sl, sp, pc}^
	/* 0D00: ssatge	pc, #7, r2	@ <UNPREDICTABLE> */
	.word 0xA6A6F012
	/* 0D04: @ <UNDEFINED> instruction: 0xf0142963 */
	.word 0xF0142963
	ldmdbcs	r3!, {r1, r2, r3, r6, r7, sp, pc}^
	sbcsge	pc, r3, r4, lsl r0	@ <UNPREDICTABLE>
	ldrbmi	r2, [r0, -r0]!
	/* 0D14: @ <UNDEFINED> instruction: 0xf053b51f */
	.word 0xF053B51F
	andeq	pc, r4, r9, asr #24
	/* 0D1C: mrscs	r2, (UNDEF: 0) */
	.word 0x21002000
	/* 0D20: blx	0xffebceae */
	.word 0xFBFAF061
	rsbvs	r1, r0, r0, asr #24
	/* 0D28: mrscs	r2, (UNDEF: 0) */
	.word 0x21002000
	/* 0D2C: stc2	0, cr15, [sl], {97}	@ 0x61 */
	.word 0xFC0AF061
	/* 0D30: @ <UNDEFINED> instruction: 0xf05360e0 */
	.word 0xF05360E0
	ldclt	12, cr15, [pc, #-164]	@ 0xc98
	/* 0D38: cfldr32lt	mvfx11, [r0, #-64]	@ 0xffffffc0 */
	.word 0xBD10B510

/* ---- f_000D3C @ 0x000D3C (48 B) ---- */
	.section .t000D3C,"ax",%progbits
	.global _f000D3C
_f000D3C:
	/* 0D3C: @ <UNDEFINED> instruction: 0xf9b4f054 */
	.word 0xF9B4F054
	/* 0D40: @ <UNDEFINED> instruction: 0xf7ff4611 */
	.word 0xF7FF4611
	/* 0D44: @ <UNDEFINED> instruction: 0xf015ffe7 */
	.word 0xF015FFE7
	/* 0D48: @ <UNDEFINED> instruction: 0xf054e8a0 */
	.word 0xF054E8A0
	strlt	pc, [r3], #-2514	@ 0xfffff62e
	/* 0D50: @ <UNDEFINED> instruction: 0xfff2f7ff */
	.word 0xFFF2F7FF
	/* 0D54: @ <UNDEFINED> instruction: 0xf054bc03 */
	.word 0xF054BC03
	andeq	pc, r0, r1, lsr #19
	/* 0D5C: strdeq	r0, [r0], -pc	@ <UNPREDICTABLE> */
	.word 0x000003FF
	/* 0D60: strdeq	r7, [r0], -pc	@ <UNPREDICTABLE> */
	.word 0x00007FFF
	ldrhi	r8, [r8], #-896	@ 0xfffffc80
	sbceq	r0, r5, r8, ror r0

/* ---- f_000D6C @ 0x000D6C (60 B) ---- */
	.section .t000D6C,"ax",%progbits
	.global _f000D6C
_f000D6C:
	mov	r1, #0
	/* 0D70: mcr	15, 0, r1, cr8, cr7, {0} */
	.word 0xEE081F17
	dsb	sy
	/* 0D78: mcr	15, 0, r1, cr7, cr5, {0} */
	.word 0xEE071F15
	/* 0D7C: mcr	15, 0, r1, cr7, cr5, {6} */
	.word 0xEE071FD5
	isb	sy
	/* 0D84: mrc	15, 0, r0, cr1, cr0, {1} */
	.word 0xEE110F30
	bic	r0, r0, #2
	/* 0D8C: mcr	15, 0, r0, cr1, cr0, {1} */
	.word 0xEE010F30
	/* 0D90: mrc	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE110F10
	bic	r0, r0, #4096	@ 0x1000
	bic	r0, r0, #4
	bic	r0, r0, #1
	/* 0DA0: mcr	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE010F10
	bx	lr

/* ---- f_000DA8 @ 0x000DA8 (36 B) ---- */
	.section .t000DA8,"ax",%progbits
	.global _f000DA8
_f000DA8:
	ldr	r1, [pc, #1076]	@ 0x11e4
	mov	r2, #4096	@ 0x1000
	ldr	r0, [pc, #1072]	@ 0x11e8
	cmp	r2, #0
	strne	r0, [r1], #4
	subne	r2, r2, #1
	addne	r0, r0, #1048576	@ 0x100000
	bne _a000DB4
	bx	lr

/* ---- f_000DCC @ 0x000DCC (184 B) ---- */
	.section .t000DCC,"ax",%progbits
	.global _f000DCC
_f000DCC:
	ldr	r0, [pc, #1040]	@ 0x11e4
	orr	r0, r0, #1
	/* 0DD4: mcr	15, 0, r0, cr2, cr0, {0} */
	.word 0xEE020F10
	mov	r0, #0
	/* 0DDC: mcr	15, 0, r0, cr2, cr0, {2} */
	.word 0xEE020F50
	ldr	r2, [pc, #1028]	@ 0x11ec
	/* 0DE4: mcr	15, 0, r2, cr3, cr0, {0} */
	.word 0xEE032F10
	/* 0DE8: mrc	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE110F10
	ldr	r1, [pc, #-144]	@ 0xd64
	bic	r0, r0, r1
	ldr	r1, [pc, #-148]	@ 0xd68
	orr	r0, r0, r1
	orr	r0, r0, #1
	orr	r0, r0, #2048	@ 0x800
	orr	r0, r0, #4096	@ 0x1000
	orr	r0, r0, #4
	/* 0E0C: mcr	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE010F10
	/* 0E10: mrc	15, 0, r0, cr1, cr0, {1} */
	.word 0xEE110F30
	orr	r0, r0, #2
	/* 0E18: mcr	15, 0, r0, cr1, cr0, {1} */
	.word 0xEE010F30
	bx	lr
	add	r1, r1, r0
	mov	r2, #1048576	@ 0x100000
	sub	r2, r2, #1
	add	r1, r1, r2
	lsr	r0, r0, #20
	lsr	r1, r1, #20
	ldr	r2, [pc, #932]	@ 0x11e4
	add	r2, r2, r0, lsl #2
	cmp	r0, r1
	beq _a000E68
	ldr	r3, [r2]
	bic	r3, r3, #65536	@ 0x10000
	orr	r3, r3, #35840	@ 0x8c00
	bic	r3, r3, #12
	orr	r3, r3, #12
	str	r3, [r2], #4
	add	r0, r0, #1
	b _a000E40
	mov	r1, #0
	/* 0E6C: mcr	15, 0, r1, cr8, cr7, {0} */
	.word 0xEE081F17
	dsb	sy
	/* 0E74: mcr	15, 0, r1, cr7, cr5, {6} */
	.word 0xEE071FD5
	dsb	sy
	isb	sy
	bx	lr

/* ---- f_000E84 @ 0x000E84 (352 B) ---- */
	.section .t000E84,"ax",%progbits
	.global _f000E84
_f000E84:
	add	r1, r1, r0
	mov	r2, #1048576	@ 0x100000
	sub	r2, r2, #1
	add	r1, r1, r2
	lsr	r0, r0, #20
	lsr	r1, r1, #20
	ldr	r2, [pc, #832]	@ 0x11e4
	add	r2, r2, r0, lsl #2
	cmp	r0, r1
	beq _a000ED0
	ldr	r3, [r2]
	bic	r3, r3, #65536	@ 0x10000
	bic	r3, r3, #35840	@ 0x8c00
	orr	r3, r3, #3072	@ 0xc00
	bic	r3, r3, #12
	orr	r3, r3, #12
	str	r3, [r2], #4
	add	r0, r0, #1
	b _a000EA4
	mov	r1, #0
	/* 0ED4: mcr	15, 0, r1, cr8, cr7, {0} */
	.word 0xEE081F17
	dsb	sy
	/* 0EDC: mcr	15, 0, r1, cr7, cr5, {6} */
	.word 0xEE071FD5
	dsb	sy
	isb	sy
	bx	lr
	stmfd	sp!, {r4}
	add	r2, r2, r0
	mov	r3, #1048576	@ 0x100000
	sub	r3, r3, #1
	add	r2, r2, r3
	lsr	r0, r0, #20
	lsr	r2, r2, #20
	bic	r1, r1, r3
	ldr	r3, [pc, #720]	@ 0x11e4
	add	r3, r3, r0, lsl #2
	cmp	r0, r2
	beq _a000F3C
	ldr	r4, [r3]
	lsl	r4, r4, #12
	ror	r4, r4, #12
	add	r4, r4, r1
	str	r4, [r3], #4
	add	r0, r0, #1
	add	r1, r1, #1048576	@ 0x100000
	b _a000F14
	mov	r1, #0
	/* 0F40: mcr	15, 0, r1, cr8, cr7, {0} */
	.word 0xEE081F17
	dsb	sy
	/* 0F48: mcr	15, 0, r1, cr7, cr5, {6} */
	.word 0xEE071FD5
	dsb	sy
	isb	sy
	ldmfd	sp!, {r4}
	bx	lr
	/* 0F5C: mrc	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE110F10
	tst	r0, #4096	@ 0x1000
	ldrne	r1, [pc, #-520]	@ 0xd64
	bicne	r0, r0, r1
	ldrne	r1, [pc, #-524]	@ 0xd68
	orrne	r0, r0, r1
	bicne	r0, r0, #4096	@ 0x1000
	/* 0F78: mcrne	15, 0, r0, cr1, cr0, {0} */
	.word 0x1E010F10
	bx	lr
	/* 0F80: mrc	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE110F10
	tst	r0, #4
	ldrne	r1, [pc, #-556]	@ 0xd64
	bicne	r0, r0, r1
	ldrne	r1, [pc, #-560]	@ 0xd68
	orrne	r0, r0, r1
	bicne	r0, r0, #4
	/* 0F9C: mcrne	15, 0, r0, cr1, cr0, {0} */
	.word 0x1E010F10
	bx	lr
	/* 0FA4: mrc	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE110F10
	ldr	r1, [pc, #-588]	@ 0xd64
	bic	r0, r0, r1
	ldr	r1, [pc, #-592]	@ 0xd68
	orr	r0, r0, r1
	orr	r0, r0, #4096	@ 0x1000
	/* 0FBC: mcr	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE010F10
	bx	lr
	/* 0FC4: mrc	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE110F10
	ldr	r1, [pc, #-620]	@ 0xd64
	bic	r0, r0, r1
	ldr	r1, [pc, #-624]	@ 0xd68
	orr	r0, r0, r1
	orr	r0, r0, #4
	/* 0FDC: mcr	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE010F10
	bx	lr

/* ---- f_000FE4 @ 0x000FE4 (152 B) ---- */
	.section .t000FE4,"ax",%progbits
	.global _f000FE4
_f000FE4:
	cmp	r0, #0
	beq _a001024
	cmp	r1, #0
	beq _a001024
	/* 0FF4: mrc	15, 1, r2, cr0, cr0, {0} */
	.word 0xEE302F10
	and	r2, r2, #7
	mov	r3, #16
	lsl	r3, r3, r2
	sub	r2, r3, #1
	add	r1, r1, r0
	bic	r0, r0, r2
	/* 1010: mcr	15, 0, r0, cr7, cr5, {1} */
	.word 0xEE070F35
	add	r0, r0, r3
	cmp	r0, r1
	bcc _a001010
	b _a001028
	/* 1024: mcr	15, 0, r0, cr7, cr5, {0} */
	.word 0xEE070F15
	/* 1028: mcr	15, 0, r0, cr7, cr5, {6} */
	.word 0xEE070FD5
	dsb	sy
	isb	sy
	bx	lr
	cmp	r0, #0
	beq _a00107C
	cmp	r1, #0
	beq _a00107C
	/* 1048: mrc	15, 1, r2, cr0, cr0, {0} */
	.word 0xEE302F10
	and	r2, r2, #7
	mov	r3, #16
	lsl	r3, r3, r2
	sub	r2, r3, #1
	add	r1, r1, r0
	bic	r0, r0, r2
	/* 1064: mcr	15, 0, r0, cr7, cr14, {1} */
	.word 0xEE070F3E
	add	r0, r0, r3
	cmp	r0, r1
	bcc _a001064
	dsb	sy
	bx	lr

/* ---- f_00107C @ 0x00107C (20 B) ---- */
	.section .t00107C,"ax",%progbits
	.global _f00107C
_f00107C:
	push	{r0, lr}
	mov	r0, #2
	bl _a001140
	pop	{r0, lr}
	bx	lr

/* ---- f_001090 @ 0x001090 (68 B) ---- */
	.section .t001090,"ax",%progbits
	.global _f001090
_f001090:
	cmp	r0, #0
	beq _a0010D4
	cmp	r1, #0
	beq _a0010D4
	/* 10A0: mrc	15, 1, r2, cr0, cr0, {0} */
	.word 0xEE302F10
	and	r2, r2, #7
	mov	r3, #16
	lsl	r3, r3, r2
	sub	r2, r3, #1
	add	r1, r1, r0
	bic	r0, r0, r2
	/* 10BC: mcr	15, 0, r0, cr7, cr10, {1} */
	.word 0xEE070F3A
	add	r0, r0, r3
	cmp	r0, r1
	bcc _a0010BC
	dsb	sy
	bx	lr

/* ---- f_0010D4 @ 0x0010D4 (20 B) ---- */
	.section .t0010D4,"ax",%progbits
	.global _f0010D4
_f0010D4:
	push	{r0, lr}
	mov	r0, #1
	bl _a001140
	pop	{r0, lr}
	bx	lr

/* ---- f_0010E8 @ 0x0010E8 (68 B) ---- */
	.section .t0010E8,"ax",%progbits
	.global _f0010E8
_f0010E8:
	cmp	r0, #0
	beq _a00112C
	cmp	r1, #0
	beq _a00112C
	/* 10F8: mrc	15, 1, r2, cr0, cr0, {0} */
	.word 0xEE302F10
	and	r2, r2, #7
	mov	r3, #16
	lsl	r3, r3, r2
	sub	r2, r3, #1
	add	r1, r1, r0
	bic	r0, r0, r2
	/* 1114: mcr	15, 0, r0, cr7, cr6, {1} */
	.word 0xEE070F36
	add	r0, r0, r3
	cmp	r0, r1
	bcc _a001114
	dsb	sy
	bx	lr

/* ---- f_00112C @ 0x00112C (20 B) ---- */
	.section .t00112C,"ax",%progbits
	.global _f00112C
_f00112C:
	push	{r0, lr}
	mov	r0, #0
	bl _a001140
	pop	{r0, lr}
	bx	lr

/* ---- f_001140 @ 0x001140 (176 B) ---- */
	.section .t001140,"ax",%progbits
	.global _f001140
_f001140:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r0
	/* 1148: mrc	15, 1, r0, cr0, cr0, {1} */
	.word 0xEE300F30
	ands	r3, r0, #117440512	@ 0x7000000
	beq _a0011D8
	lsr	r3, r3, #23
	mov	r9, #0
	add	r2, r9, r9, lsr #1
	lsr	r1, r0, r2
	and	r1, r1, #7
	cmp	r1, #1
	beq _a0011C8
	blt _a0011D8
	/* 1174: mcr	15, 2, r9, cr0, cr0, {0} */
	.word 0xEE409F10
	isb	sy
	/* 117C: mrc	15, 1, r1, cr0, cr0, {0} */
	.word 0xEE301F10
	and	r2, r1, #7
	add	r2, r2, #4
	ldr	r4, [pc, #-1076]	@ 0xd5c
	and	r4, r4, r1, lsr #3
	clz	r5, r4
	ldr	r7, [pc, #-1084]	@ 0xd60
	and	r7, r7, r1, lsr #13
	mov	r8, r4
	orr	sl, r9, r7, lsl r2
	orr	r1, sl, r8, lsl r5
	cmp	r6, #1
	/* 11AC: mcrlt	15, 0, r1, cr7, cr6, {2} */
	.word 0xBE071F56
	/* 11B0: mcreq	15, 0, r1, cr7, cr10, {2} */
	.word 0x0E071F5A
	/* 11B4: mcrgt	15, 0, r1, cr7, cr14, {2} */
	.word 0xCE071F5E
	subs	r8, r8, #1
	bge _a0011A4
	subs	r7, r7, #1
	bge _a00119C
	add	r9, r9, #2
	cmp	r3, r9
	bgt _a00115C
	dsb	sy
	mov	r0, #0
	/* 11DC: mcr	15, 2, r0, cr0, cr0, {0} */
	.word 0xEE400F10
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	subcs	ip, r4, r0
	andeq	r0, r1, r2, lsl #24
	ldrbpl	r5, [r5, #-1365]	@ 0xfffffaab

/* ---- f_0011F0 @ 0x0011F0 (4 B) ---- */
	.section .t0011F0,"ax",%progbits
	.global _f0011F0
_f0011F0:
	mov	r1, #0

/* ---- f_0011F4 @ 0x0011F4 (2500 B) ---- */
	.section .t0011F4,"ax",%progbits
	.global _f0011F4
_f0011F4:
	push	{r4, lr}
	mov	r0, r1
	bl _a000414
	mov	r1, #1
	mov	r0, #0
	bl _a000414
	mov	r1, #2
	mov	r0, #0
	bl _a000444
	mov	r1, #3
	mov	r0, #0
	bl _a000444
	mov	r1, #4
	mov	r0, #0
	bl _a000414
	mov	r1, #5
	mov	r0, #0
	bl _a000414
	mov	r1, #0
	mov	r0, #1
	bl _a000444
	mov	r1, #1
	mov	r0, r1
	bl _a000444
	mov	r1, #2
	mov	r0, #1
	bl _a000444
	mov	r3, #0
	mov	r2, #4
	mov	r1, #3
	mov	r0, #1
	bl _a00069C
	mov	r2, #1
	mov	r3, #3
	mov	r1, #4
	mov	r0, r2
	bl _a00069C
	mov	r2, #1
	mov	r3, #3
	mov	r1, #5
	mov	r0, r2
	bl _a00069C
	mov	r2, #1
	mov	r3, #3
	mov	r1, #6
	mov	r0, r2
	bl _a00069C
	mov	r2, #1
	mov	r3, #3
	mov	r1, #7
	mov	r0, r2
	bl _a00069C
	mov	r2, #1
	mov	r3, #0
	mov	r1, #8
	mov	r0, r2
	bl _a00069C
	mov	r2, #1
	mov	r3, #0
	mov	r1, #9
	mov	r0, r2
	bl _a00069C
	mov	r2, #1
	mov	r3, #0
	mov	r1, #10
	mov	r0, r2
	bl _a00069C
	mov	r1, #11
	mov	r0, #1
	bl _a000414
	mov	r1, #12
	mov	r0, #1
	bl _a000414
	mov	r2, #1
	mov	r3, #0
	mov	r1, #13
	mov	r0, r2
	bl _a00069C
	mov	r1, #14
	mov	r0, #1
	bl _a000414
	mov	r1, #15
	mov	r0, #1
	bl _a000414
	mov	r1, #0
	mov	r0, #2
	bl _a000414
	mov	r1, #1
	mov	r0, #2
	bl _a000414
	mov	r1, #2
	mov	r0, r1
	bl _a000444
	mov	r1, #3
	mov	r0, #2
	bl _a000444
	mov	r1, #4
	mov	r0, #2
	bl _a000444
	mov	r1, #5
	mov	r0, #2
	bl _a000444
	mov	r1, #6
	mov	r0, #2
	bl _a000444
	mov	r1, #7
	mov	r0, #2
	bl _a000444
	mov	r2, #8
	mov	r3, #0
	mov	r1, r2
	mov	r0, #2
	bl _a00069C
	mov	r3, #0
	mov	r2, #8
	mov	r1, #9
	mov	r0, #2
	bl _a00069C
	mov	r3, #0
	mov	r2, #8
	mov	r1, #10
	mov	r0, #2
	bl _a00069C
	mov	r3, #0
	mov	r2, #8
	mov	r1, #11
	mov	r0, #2
	bl _a00069C
	mov	r1, #12
	mov	r0, #2
	bl _a000888
	mov	r1, #13
	mov	r0, #2
	bl _a000888
	mov	r1, #14
	mov	r0, #2
	bl _a000888
	mov	r1, #15
	mov	r0, #2
	bl _a000444
	mov	r3, #0
	mov	r2, #8
	mov	r1, r3
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #8
	mov	r1, #1
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #8
	mov	r1, #2
	mov	r0, #3
	bl _a00069C
	mov	r1, #3
	mov	r0, r1
	bl _a000444
	mov	r3, #0
	mov	r2, #1
	mov	r1, #4
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #7
	mov	r1, #5
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #7
	mov	r1, #6
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #7
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #8
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #9
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #10
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #11
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #12
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #13
	mov	r0, #3
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #14
	mov	r0, #3
	bl _a00069C
	mov	r1, #15
	mov	r0, #3
	bl _a000414
	mov	r3, #0
	mov	r2, #1
	mov	r1, r3
	mov	r0, #4
	bl _a00069C
	mov	r2, #1
	mov	r3, #0
	mov	r1, r2
	mov	r0, #4
	bl _a00069C
	mov	r1, #2
	mov	r0, #4
	bl _a000414
	mov	r1, #3
	mov	r0, #4
	bl _a000414
	mov	r1, #4
	mov	r3, #3
	mov	r2, #5
	mov	r0, r1
	bl _a00069C
	mov	r2, #5
	mov	r3, #3
	mov	r1, r2
	mov	r0, #4
	bl _a00069C
	mov	r3, #0
	mov	r2, #5
	mov	r1, #6
	mov	r0, #4
	bl _a00069C
	mov	r3, #2
	mov	r2, #5
	mov	r1, #7
	mov	r0, #4
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #8
	mov	r0, #4
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #9
	mov	r0, #4
	bl _a00069C
	mov	r1, #10
	mov	r0, #4
	bl _a000414
	mov	r3, #0
	mov	r2, #1
	mov	r1, #11
	mov	r0, #4
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #12
	mov	r0, #4
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #13
	mov	r0, #4
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #14
	mov	r0, #4
	bl _a00069C
	mov	r3, #0
	mov	r2, #1
	mov	r1, #15
	mov	r0, #4
	bl _a00069C
	mov	r1, #8
	mov	r0, #5
	bl _a000444
	mov	r1, #9
	mov	r0, #5
	bl _a000444
	mov	r1, #10
	mov	r0, #5
	bl _a000414
	mov	r1, #0
	mov	r0, #6
	bl _a000414
	mov	r1, #1
	mov	r0, #6
	bl _a000414
	mov	r1, #2
	mov	r0, #6
	bl _a000414
	mov	r1, #3
	mov	r0, #6
	bl _a000414
	mov	r1, #4
	mov	r0, #6
	bl _a000414
	mov	r1, #5
	mov	r0, #6
	bl _a000414
	mov	r1, #6
	mov	r3, #0
	mov	r2, #5
	mov	r0, r1
	bl _a00069C
	mov	r3, #0
	mov	r2, #5
	mov	r1, #7
	mov	r0, #6
	bl _a00069C
	mov	r1, #8
	mov	r0, #6
	bl _a000414
	mov	r1, #9
	mov	r0, #6
	bl _a000414
	mov	r1, #10
	mov	r0, #6
	bl _a000414
	mov	r1, #11
	mov	r0, #6
	bl _a000414
	mov	r1, #12
	mov	r0, #6
	bl _a000414
	mov	r1, #13
	mov	r0, #6
	bl _a000414
	mov	r1, #14
	mov	r0, #6
	bl _a000414
	mov	r2, #6
	mov	r3, #0
	mov	r1, #15
	mov	r0, r2
	bl _a00069C
	mov	r1, #0
	mov	r0, #7
	bl _a000414
	mov	r3, #0
	mov	r2, #4
	mov	r1, #1
	mov	r0, #7
	bl _a00069C
	mov	r3, #0
	mov	r2, #4
	mov	r1, #2
	mov	r0, #7
	bl _a00069C
	mov	r1, #3
	mov	r0, #7
	bl _a000414
	mov	r1, #4
	mov	r0, #7
	bl _a000414
	mov	r1, #5
	mov	r0, #7
	bl _a000414
	mov	r1, #6
	mov	r0, #7
	bl _a000414
	mov	r1, #7
	mov	r0, r1
	bl _a000414
	mov	r1, #8
	mov	r0, #7
	bl _a000414
	mov	r1, #9
	mov	r0, #7
	bl _a000414
	mov	r1, #10
	mov	r0, #7
	bl _a000444
	mov	r1, #12
	mov	r0, #7
	bl _a000444
	mov	r1, #13
	mov	r0, #7
	bl _a000414
	mov	r2, #7
	mov	r3, #2
	mov	r1, #14
	mov	r0, r2
	bl _a00069C
	mov	r1, #15
	mov	r0, #7
	bl _a000414
	mov	r1, #0
	mov	r0, #8
	bl _a000414
	mov	r1, #1
	mov	r0, #8
	bl _a000414
	mov	r1, #2
	mov	r0, #8
	bl _a000414
	mov	r1, #3
	mov	r0, #8
	bl _a000414
	mov	r1, #4
	mov	r0, #8
	bl _a000414
	mov	r1, #5
	mov	r0, #8
	bl _a000444
	mov	r1, #6
	mov	r0, #8
	bl _a000444
	mov	r1, #7
	mov	r0, #8
	bl _a000444
	mov	r1, #8
	mov	r0, r1
	bl _a000444
	mov	r1, #9
	mov	r0, #8
	bl _a000444
	mov	r1, #10
	mov	r0, #8
	bl _a000444
	mov	r1, #11
	mov	r0, #8
	bl _a000414
	mov	r1, #12
	mov	r0, #8
	bl _a000444
	mov	r1, #13
	mov	r0, #8
	bl _a000414
	mov	r3, #0
	mov	r2, #5
	mov	r1, #14
	mov	r0, #8
	bl _a00069C
	mov	r3, #0
	mov	r2, #5
	mov	r1, #15
	mov	r0, #8
	bl _a00069C
	mov	r3, #0
	mov	r2, #5
	mov	r1, r3
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #5
	mov	r1, #1
	mov	r0, #9
	bl _a00069C
	mov	r2, #2
	mov	r3, #0
	mov	r1, r2
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #3
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #4
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #5
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #6
	mov	r0, #9
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #7
	mov	r0, #9
	bl _a00069C
	mov	r1, #0
	mov	r0, #10
	bl _a000444
	mov	r1, #1
	mov	r0, #10
	bl _a000444
	mov	r1, #2
	mov	r0, #10
	bl _a000414
	mov	r1, #3
	mov	r0, #10
	bl _a000444
	mov	r1, #4
	mov	r0, #10
	bl _a000444
	mov	r2, #5
	mov	r3, #0
	mov	r1, r2
	mov	r0, #10
	bl _a00069C
	mov	r1, #6
	mov	r0, #10
	bl _a000444
	mov	r1, #7
	mov	r0, #10
	bl _a000444
	mov	r3, #0
	mov	r2, #5
	mov	r1, #8
	mov	r0, #10
	bl _a00069C
	mov	r3, #0
	mov	r2, #5
	mov	r1, #9
	mov	r0, #10
	bl _a00069C
	mov	r1, #10
	mov	r3, #0
	mov	r2, #5
	mov	r0, r1
	bl _a00069C
	mov	r3, #0
	mov	r2, #5
	mov	r1, #11
	mov	r0, #10
	bl _a00069C
	mov	r3, #0
	mov	r2, #5
	mov	r1, #12
	mov	r0, #10
	bl _a00069C
	mov	r3, #0
	mov	r2, #5
	mov	r1, #13
	mov	r0, #10
	bl _a00069C
	mov	r1, #14
	mov	r0, #10
	bl _a000414
	mov	r1, #15
	mov	r0, #10
	bl _a000888
	mov	r1, #0
	mov	r0, #11
	bl _a000444
	mov	r1, #1
	mov	r0, #11
	bl _a000444
	mov	r1, #2
	mov	r0, #11
	bl _a000888
	mov	r1, #3
	mov	r0, #11
	bl _a000414
	mov	r3, #0
	mov	r2, #2
	mov	r1, #4
	mov	r0, #11
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #5
	mov	r0, #11
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #6
	mov	r0, #11
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #7
	mov	r0, #11
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #8
	mov	r0, #11
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #9
	mov	r0, #11
	bl _a00069C
	mov	r3, #0
	mov	r2, #2
	mov	r1, #10
	mov	r0, #11
	bl _a00069C
	mov	r1, #11
	mov	r3, #0
	mov	r2, #2
	mov	r0, r1
	bl _a00069C
	mov	r1, #12
	mov	r0, #11
	bl _a000888
	mov	r1, #13
	mov	r0, #11
	bl _a000414
	mov	r1, #14
	mov	r0, #11
	bl _a000414
	pop	{r4, lr}
	mov	r3, #0
	mov	r2, #5
	mov	r1, #15
	mov	r0, #11
	b _a00069C

/* ---- f_001BB8 @ 0x001BB8 (24 B) ---- */
	.section .t001BB8,"ax",%progbits
	.global _f001BB8
_f001BB8:
	ldr	r1, [pc, #936]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #924]	@ 0x1f64
	moveq	r0, #1048576	@ 0x100000
	str	r0, [r1, #272]	@ 0x110
	bx	lr

/* ---- f_001BD0 @ 0x001BD0 (24 B) ---- */
	.section .t001BD0,"ax",%progbits
	.global _f001BD0
_f001BD0:
	ldr	r1, [pc, #912]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #908]	@ 0x1f6c
	moveq	r0, #524288	@ 0x80000
	str	r0, [r1, #268]	@ 0x10c
	bx	lr

/* ---- f_001BE8 @ 0x001BE8 (24 B) ---- */
	.section .t001BE8,"ax",%progbits
	.global _f001BE8
_f001BE8:
	ldr	r1, [pc, #888]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #888]	@ 0x1f70
	moveq	r0, #8388608	@ 0x800000
	str	r0, [r1, #296]	@ 0x128
	bx	lr

/* ---- f_001C00 @ 0x001C00 (24 B) ---- */
	.section .t001C00,"ax",%progbits
	.global _f001C00
_f001C00:
	ldr	r1, [pc, #864]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #868]	@ 0x1f74
	moveq	r0, #67108864	@ 0x4000000
	str	r0, [r1, #284]	@ 0x11c
	bx	lr

/* ---- f_001C18 @ 0x001C18 (24 B) ---- */
	.section .t001C18,"ax",%progbits
	.global _f001C18
_f001C18:
	ldr	r1, [pc, #840]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #828]	@ 0x1f64
	moveq	r0, #1048576	@ 0x100000
	str	r0, [r1, #296]	@ 0x128
	bx	lr

/* ---- f_001C30 @ 0x001C30 (24 B) ---- */
	.section .t001C30,"ax",%progbits
	.global _f001C30
_f001C30:
	ldr	r1, [pc, #816]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #824]	@ 0x1f78
	moveq	r0, #2097152	@ 0x200000
	str	r0, [r1, #288]	@ 0x120
	bx	lr

/* ---- f_001C48 @ 0x001C48 (24 B) ---- */
	.section .t001C48,"ax",%progbits
	.global _f001C48
_f001C48:
	ldr	r1, [pc, #792]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #804]	@ 0x1f7c
	moveq	r0, #4194304	@ 0x400000
	str	r0, [r1, #296]	@ 0x128
	bx	lr

/* ---- f_001C60 @ 0x001C60 (24 B) ---- */
	.section .t001C60,"ax",%progbits
	.global _f001C60
_f001C60:
	ldr	r1, [pc, #768]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #784]	@ 0x1f80
	moveq	r0, #262144	@ 0x40000
	str	r0, [r1, #300]	@ 0x12c
	bx	lr

/* ---- f_001C78 @ 0x001C78 (64 B) ---- */
	.section .t001C78,"ax",%progbits
	.global _f001C78
_f001C78:
	cmp	r0, #0
	mov	r1, #0
	mov	r2, r1
	moveq	r2, #2
	beq _a001CA0
	cmp	r0, #1
	moveq	r1, #32
	beq _a001CA0
	cmp	r0, #2
	moveq	r1, #16
	ldr	r0, [pc, #704]	@ 0x1f68
	orr	r1, r1, #3145728	@ 0x300000
	str	r1, [r0, #264]	@ 0x108
	orr	r1, r2, #131072	@ 0x20000
	str	r1, [r0, #296]	@ 0x128
	bx	lr

/* ---- f_001CB8 @ 0x001CB8 (24 B) ---- */
	.section .t001CB8,"ax",%progbits
	.global _f001CB8
_f001CB8:
	ldr	r0, [pc, #680]	@ 0x1f68
	mov	r1, #3145728	@ 0x300000
	str	r1, [r0, #264]	@ 0x108
	mov	r1, #131072	@ 0x20000
	str	r1, [r0, #296]	@ 0x128
	bx	lr

/* ---- f_001CD0 @ 0x001CD0 (24 B) ---- */
	.section .t001CD0,"ax",%progbits
	.global _f001CD0
_f001CD0:
	ldr	r1, [pc, #656]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #676]	@ 0x1f84
	moveq	r0, #65536	@ 0x10000
	str	r0, [r1, #300]	@ 0x12c
	bx	lr

/* ---- f_001CE8 @ 0x001CE8 (52 B) ---- */
	.section .t001CE8,"ax",%progbits
	.global _f001CE8
_f001CE8:
	ldr	r1, [pc, #632]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #644]	@ 0x1f7c
	moveq	r0, #4194304	@ 0x400000
	str	r0, [r1, #264]	@ 0x108
	beq _a001D08
	mov	r0, #0
	b _a001C48
	bx	lr
	ldr	r1, [pc, #596]	@ 0x1f68
	ldr	r0, [pc, #624]	@ 0x1f88
	str	r0, [r1, #288]	@ 0x120
	bx	lr

/* ---- f_001D1C @ 0x001D1C (16 B) ---- */
	.section .t001D1C,"ax",%progbits
	.global _f001D1C
_f001D1C:
	ldr	r1, [pc, #580]	@ 0x1f68
	ldr	r0, [pc, #612]	@ 0x1f8c
	str	r0, [r1, #288]	@ 0x120
	bx	lr

/* ---- f_001D2C @ 0x001D2C (16 B) ---- */
	.section .t001D2C,"ax",%progbits
	.global _f001D2C
_f001D2C:
	ldr	r1, [pc, #564]	@ 0x1f68
	ldr	r0, [pc, #600]	@ 0x1f90
	str	r0, [r1, #288]	@ 0x120
	bx	lr

/* ---- f_001D3C @ 0x001D3C (24 B) ---- */
	.section .t001D3C,"ax",%progbits
	.global _f001D3C
_f001D3C:
	ldr	r1, [pc, #548]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #584]	@ 0x1f94
	moveq	r0, #268435456	@ 0x10000000
	str	r0, [r1, #284]	@ 0x11c
	bx	lr

/* ---- f_001D54 @ 0x001D54 (72 B) ---- */
	.section .t001D54,"ax",%progbits
	.global _f001D54
_f001D54:
	ldr	r0, [pc, #572]	@ 0x1f98
	ldrh	r0, [r0, #44]	@ 0x2c
	ubfx	r0, r0, #4, #1
	bx	lr
	ldr	r2, [pc, #508]	@ 0x1f68
	cmp	r0, #0
	beq _a001D8C
	cmp	r0, #1
	bne _a001D88
	cmp	r1, #0
	ldrne	r0, [pc, #528]	@ 0x1f94
	moveq	r0, #268435456	@ 0x10000000
	str	r0, [r2, #288]	@ 0x120
	bx	lr
	cmp	r1, #0
	ldrne	r0, [pc, #476]	@ 0x1f74
	moveq	r0, #67108864	@ 0x4000000
	b _a001D84

/* ---- f_001D9C @ 0x001D9C (40 B) ---- */
	.section .t001D9C,"ax",%progbits
	.global _f001D9C
_f001D9C:
	cmp	r1, #0
	ldrne	r1, [pc, #500]	@ 0x1f9c
	moveq	r1, #16777216	@ 0x1000000
	cmp	r0, #0
	ldrne	r0, [pc, #492]	@ 0x1fa0
	moveq	r0, #33554432	@ 0x2000000
	orr	r0, r0, r1
	ldr	r1, [pc, #424]	@ 0x1f68
	str	r0, [r1, #276]	@ 0x114
	bx	lr

/* ---- f_001DC4 @ 0x001DC4 (276 B) ---- */
	.section .t001DC4,"ax",%progbits
	.global _f001DC4
_f001DC4:
	push	{r4, lr}
	cmp	r0, #0
	beq _a001E74
	mov	r3, #1
	mov	r2, r3
	mov	r1, #0
	mov	r0, #5
	bl _a00069C
	mov	r3, #1
	mov	r0, #5
	mov	r2, r3
	mov	r1, r3
	bl _a00069C
	mov	r3, #1
	mov	r1, #2
	mov	r2, r3
	mov	r0, #5
	bl _a00069C
	mov	r3, #1
	mov	r1, #3
	mov	r2, r3
	mov	r0, #5
	bl _a00069C
	mov	r3, #1
	mov	r1, #4
	mov	r2, r3
	mov	r0, #5
	bl _a00069C
	mov	r3, #1
	mov	r1, #5
	mov	r2, r3
	mov	r0, r1
	bl _a00069C
	mov	r3, #1
	mov	r1, #6
	mov	r2, r3
	mov	r0, #5
	bl _a00069C
	pop	{r4, lr}
	mov	r3, #1
	mov	r2, r3
	mov	r1, #7
	mov	r0, #5
	b _a00069C
	mov	r1, #0
	mov	r0, #5
	bl _a000444
	mov	r1, #1
	mov	r0, #5
	bl _a000444
	mov	r1, #2
	mov	r0, #5
	bl _a000444
	mov	r1, #3
	mov	r0, #5
	bl _a000444
	mov	r1, #4
	mov	r0, #5
	bl _a000444
	mov	r1, #5
	mov	r0, r1
	bl _a000444
	mov	r1, #6
	mov	r0, #5
	bl _a000444
	pop	{r4, lr}
	mov	r1, #7
	mov	r0, #5
	b _a000444

/* ---- f_001ED8 @ 0x001ED8 (68 B) ---- */
	.section .t001ED8,"ax",%progbits
	.global _f001ED8
_f001ED8:
	ldr	r2, [pc, #184]	@ 0x1f98
	mov	r3, #1
	lsl	r1, r3, r1
	cmp	r0, #6
	beq _a001F0C
	cmp	r0, #7
	movne	r0, #0
	bne _a001F08
	ldrh	r0, [r2, #28]
	ands	r0, r0, r1
	beq _a001F08
	mov	r0, #1
	bx	lr
	ldrh	r0, [r2, #24]
	ands	r0, r0, r1
	bne _a001F04
	bx	lr

/* ---- f_001F1C @ 0x001F1C (12 B) ---- */
	.section .t001F1C,"ax",%progbits
	.global _f001F1C
_f001F1C:
	mov	r1, #0
	mov	r0, #1
	b _a000444

/* ---- f_001F28 @ 0x001F28 (12 B) ---- */
	.section .t001F28,"ax",%progbits
	.global _f001F28
_f001F28:
	mov	r1, #0
	mov	r0, #1
	b _a000414

/* ---- f_001F34 @ 0x001F34 (116 B) ---- */
	.section .t001F34,"ax",%progbits
	.global _f001F34
_f001F34:
	ldr	r1, [pc, #44]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #96]	@ 0x1fa4
	moveq	r0, #-2147483648	@ 0x80000000
	str	r0, [r1, #264]	@ 0x108
	bx	lr
	ldr	r1, [pc, #20]	@ 0x1f68
	cmp	r0, #0
	ldrne	r0, [pc, #20]	@ 0x1f70
	moveq	r0, #8388608	@ 0x800000
	str	r0, [r1, #264]	@ 0x108
	bx	lr
	andseq	r0, r0, r0, lsl r0
	/* 1F68: ldc2l	0, cr3, [lr] */
	.word 0xFCFE3000
	andeq	r0, r8, r8
	addeq	r0, r0, r0, lsl #1
	streq	r0, [r0], #-1024	@ 0xfffffc00
	eoreq	r0, r0, r0, lsr #32
	subeq	r0, r0, r0, asr #32
	andeq	r0, r4, r4
	andeq	r0, r1, r1
	biceq	r0, r0, #192	@ 0xc0
	biceq	r0, r0, #0, 4
	biceq	r0, r0, #128, 2
	andne	r1, r0, r0
	/* 1F98: ldc2l	2, cr3, [lr] */
	.word 0xFCFE3200
	/* 1F9C: mrseq	r0, (UNDEF: 16) */
	.word 0x01000100
	andeq	r0, r0, #0, 4
	andhi	r8, r0, r0

/* ---- f_001FA8 @ 0x001FA8 (400 B) ---- */
	.section .t001FA8,"ax",%progbits
	.global _f001FA8
_f001FA8:
	push	{r4, r5, r6, r7}
	cmp	r1, #0
	beq _a001FC8
	ldr	r2, [pc, #608]	@ 0x221c
	ldr	r1, [pc, #608]	@ 0x2220
	add	ip, r2, #4
	add	r3, ip, #4
	b _a001FD8
	ldr	r2, [pc, #596]	@ 0x2224
	ldr	r1, [pc, #596]	@ 0x2228
	add	ip, r2, #4
	add	r3, ip, #4
	ldr	r7, [r2]
	ldr	r4, [pc, #584]	@ 0x222c
	mov	r6, #1
	ldr	ip, [ip]
	mov	r5, #0
	cmp	r7, #0
	beq _a0020AC
	cmp	ip, #0
	ldr	ip, [r3]
	beq _a002060
	cmp	ip, #0
	beq _a002034
	ldrb	ip, [r4]
	add	ip, ip, #1
	strb	ip, [r4]
	ldr	ip, [r1, #4]
	str	ip, [r0, #4]
	ldr	r1, [r1, #8]
	str	r1, [r0, #8]
	mov	r1, #4
	strb	r1, [r0]
	str	r6, [r2]
	b _a0020DC
	ldrb	ip, [r4, #1]
	add	ip, ip, #1
	strb	ip, [r4, #1]
	ldr	ip, [r1, #4]
	str	ip, [r0, #4]
	ldr	r1, [r1, #8]
	str	r1, [r0, #8]
	mov	r1, #3
	strb	r1, [r0]
	str	r6, [r2]
	b _a0020DC
	cmp	ip, #0
	beq _a00208C
	ldrb	ip, [r4, #2]
	add	ip, ip, #1
	strb	ip, [r4, #2]
	ldr	ip, [r1, #4]
	str	ip, [r0, #4]
	ldr	r1, [r1, #8]
	str	r1, [r0, #8]
	mov	r1, #6
	b _a002114
	ldrb	r1, [r4, #3]
	add	r1, r1, #1
	strb	r1, [r4, #3]
	str	r5, [r0, #4]
	str	r5, [r0, #8]
	strb	r6, [r0]
	str	r5, [r2]
	b _a0020DC
	cmp	ip, #0
	beq _a0020E8
	ldrb	ip, [r4, #4]
	add	ip, ip, #1
	strb	ip, [r4, #4]
	ldr	ip, [r1, #4]
	str	ip, [r0, #4]
	ldr	r1, [r1, #8]
	str	r1, [r0, #8]
	mov	r1, #2
	strb	r1, [r0]
	str	r6, [r2]
	str	r5, [r3]
	pop	{r4, r5, r6, r7}
	bx	lr
	ldr	ip, [r3]
	cmp	ip, #0
	beq _a00211C
	ldrb	ip, [r4, #5]
	add	ip, ip, #1
	strb	ip, [r4, #5]
	ldr	ip, [r1, #4]
	str	ip, [r0, #4]
	ldr	r1, [r1, #8]
	str	r1, [r0, #8]
	mov	r1, #5
	strb	r1, [r0]
	b _a0020A4
	ldrb	r1, [r4, #6]
	add	r1, r1, #1
	strb	r1, [r4, #6]
	str	r5, [r0, #4]
	str	r5, [r0, #8]
	strb	r5, [r0]
	b _a0020A4

/* ---- f_002138 @ 0x002138 (76 B) ---- */
	.section .t002138,"ax",%progbits
	.global _f002138
_f002138:
	ldr	r2, [pc, #236]	@ 0x222c
	ldrb	r3, [r2, #7]
	add	r3, r3, #1
	strb	r3, [r2, #7]
	ldr	r2, [pc, #204]	@ 0x221c
	ldr	r3, [r2, #12]
	ldr	ip, [r2, #16]
	orr	r3, r3, ip
	ldr	ip, [r2, #20]
	orrs	r3, r3, ip
	bne _a002180
	ldr	ip, [r2, #4]
	mov	r3, #1
	cmp	ip, #0
	streq	r3, [r2, #8]
	str	r3, [r2, #4]
	ldr	r2, [pc, #160]	@ 0x2220
	strd	r0, [r2, #4]
	bx	lr

/* ---- f_002184 @ 0x002184 (32 B) ---- */
	.section .t002184,"ax",%progbits
	.global _f002184
_f002184:
	ldr	r0, [pc, #160]	@ 0x222c
	ldrb	r1, [r0, #8]
	add	r1, r1, #1
	strb	r1, [r0, #8]
	mov	r0, #0
	ldr	r1, [pc, #124]	@ 0x221c
	str	r0, [r1, #4]
	bx	lr

/* ---- f_0021A4 @ 0x0021A4 (12 B) ---- */
	.section .t0021A4,"ax",%progbits
	.global _f0021A4
_f0021A4:
	ldr	r0, [pc, #112]	@ 0x221c
	ldr	r0, [r0, #4]
	bx	lr

/* ---- f_0021B0 @ 0x0021B0 (76 B) ---- */
	.section .t0021B0,"ax",%progbits
	.global _f0021B0
_f0021B0:
	ldr	r2, [pc, #116]	@ 0x222c
	ldrb	r3, [r2, #9]
	add	r3, r3, #1
	strb	r3, [r2, #9]
	ldr	r2, [pc, #84]	@ 0x221c
	ldr	r3, [r2]
	ldr	ip, [r2, #4]
	orr	r3, r3, ip
	ldr	ip, [r2, #8]
	orrs	r3, r3, ip
	bne _a0021F8
	ldr	ip, [r2, #16]
	mov	r3, #1
	cmp	ip, #0
	streq	r3, [r2, #20]
	str	r3, [r2, #16]
	ldr	r2, [pc, #48]	@ 0x2228
	strd	r0, [r2, #4]
	bx	lr

/* ---- f_0021FC @ 0x0021FC (52 B) ---- */
	.section .t0021FC,"ax",%progbits
	.global _f0021FC
_f0021FC:
	ldr	r0, [pc, #40]	@ 0x222c
	ldrb	r1, [r0, #10]
	add	r1, r1, #1
	strb	r1, [r0, #10]
	mov	r0, #0
	ldr	r1, [pc, #4]	@ 0x221c
	str	r0, [r1, #16]
	bx	lr
	addcs	r0, r0, r0, lsr r0
	addcs	r5, r3, ip, lsr #4
	addcs	r0, r0, ip, lsr r0
	addcs	r5, r3, r8, lsr r2
	addcs	r5, r3, r4, asr #4

/* ---- f_002230 @ 0x002230 (128 B) ---- */
	.section .t002230,"ax",%progbits
	.global _f002230
_f002230:
	ldr	r1, [pc, #292]	@ 0x235c
	mov	r0, #36	@ 0x24
	strb	r0, [r1, #512]	@ 0x200
	add	r0, r1, #512	@ 0x200
	mov	r2, #0
	strh	r2, [r0, #16]
	strh	r2, [r0, #18]
	movw	r3, #1249	@ 0x4e1
	strh	r3, [r0, #24]
	strh	r2, [r0, #26]
	strh	r3, [r0, #36]	@ 0x24
	strh	r2, [r0, #38]	@ 0x26
	strh	r2, [r0, #28]
	strh	r2, [r0, #30]
	strh	r2, [r0, #40]	@ 0x28
	strh	r2, [r0, #42]	@ 0x2a
	mov	r0, #71	@ 0x47
	strb	r0, [r1, #526]	@ 0x20e
	mov	r0, #127	@ 0x7f
	strb	r0, [r1, #527]	@ 0x20f
	mov	r0, #63	@ 0x3f
	strb	r0, [r1, #566]	@ 0x236
	mov	r0, #56	@ 0x38
	strb	r0, [r1, #514]	@ 0x202
	ldrb	r0, [r1, #522]	@ 0x20a
	orr	r0, r0, #16
	strb	r0, [r1, #522]	@ 0x20a
	ldrb	r0, [r1, #640]	@ 0x280
	orr	r0, r0, #64	@ 0x40
	strb	r0, [r1, #640]	@ 0x280
	bx	lr
	cmp	r0, #0

/* ---- f_0022B0 @ 0x0022B0 (72 B) ---- */
	.section .t0022B0,"ax",%progbits
	.global _f0022B0
_f0022B0:
	push	{r4, lr}
	movlt	r0, #0
	blt _a0022C4
	cmp	r0, #100	@ 0x64
	movge	r0, #100	@ 0x64
	movw	r1, #1250	@ 0x4e2
	mul	r0, r0, r1
	asr	r1, r0, #31
	bl _a0348C8
	asr	r1, r0, #31
	bl _a0348C8
	movw	r1, #1250	@ 0x4e2
	cmp	r0, r1
	ldr	r1, [pc, #116]	@ 0x2360
	subeq	r0, r0, #1
	sub	r0, r0, #1
	strh	r0, [r1, #40]	@ 0x28
	pop	{r4, pc}

/* ---- f_0022F8 @ 0x0022F8 (24 B) ---- */
	.section .t0022F8,"ax",%progbits
	.global _f0022F8
_f0022F8:
	ldr	r1, [pc, #100]	@ 0x2364
	cmp	r0, #21
	movcs	r0, #20
	ldr	r0, [r1, r0, lsl #2]
	mov	r1, #1
	b _a0022AC

/* ---- f_002310 @ 0x002310 (92 B) ---- */
	.section .t002310,"ax",%progbits
	.global _f002310
_f002310:
	push	{r4, lr}
	mov	r0, #1
	bl _a001BE8
	bl _a002230
	ldr	r1, [pc, #60]	@ 0x2364
	mov	r0, #0
	ldr	r2, [r1, r0, lsl #2]
	cmp	r2, #60	@ 0x3c
	beq _a002344
	add	r0, r0, #1
	cmp	r0, #21
	blt _a002328
	pop	{r4, pc}
	ldr	r2, [pc, #28]	@ 0x2368
	str	r0, [r2]
	ldr	r0, [r1, r0, lsl #2]
	mov	r1, #1
	pop	{r4, lr}
	b _a0022AC
	/* 235C: ldc2l	0, cr0, [pc]	@ 0x2364 */
	.word 0xFCFF0000
	/* 2360: ldc2l	2, cr0, [pc]	@ 0x2368 */
	.word 0xFCFF0200
	/* 2364: @ <UNDEFINED> instruction: 0x20163ed8 */
	.word 0x20163ED8
	addcs	r0, r0, r8, asr #32

/* ---- f_00236C @ 0x00236C (108 B) ---- */
	.section .t00236C,"ax",%progbits
	.global _f00236C
_f00236C:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r4, r1
	mvn	r6, #0
	cmn	r0, #1
	beq _a0023D4
	ldr	r1, [pc, #2040]	@ 0x2b88
	cmp	r0, r1
	bne _a0023D4
	bl _a000A34
	add	r2, r5, #8
	mov	r1, #48	@ 0x30
	mov	r0, r6
	bl _a000A7C
	mvn	r0, r0
	ldr	r1, [r5, #56]	@ 0x38
	cmp	r1, r0
	bne _a0023D4
	add	r5, r5, #8
	ldm	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	pop	{r4, r5, r6, pc}

/* ---- f_0023D8 @ 0x0023D8 (132 B) ---- */
	.section .t0023D8,"ax",%progbits
	.global _f0023D8
_f0023D8:
	push	{r4, r5, lr}
	mvn	r4, #0
	ldr	r1, [pc, #1952]	@ 0x2b88
	sub	sp, sp, #68	@ 0x44
	add	r5, sp, #8
	str	r1, [sp]
	ldm	r0!, {r1, r2, r3, ip}
	stm	r5, {r1, r2, r3, ip}
	add	r5, sp, #24
	ldm	r0!, {r1, r2, r3, ip}
	stm	r5, {r1, r2, r3, ip}
	add	r5, sp, #40	@ 0x28
	ldm	r0, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	bl _a000A34
	add	r2, sp, #8
	mov	r1, #48	@ 0x30
	mov	r0, r4
	bl _a000A7C
	mvn	r0, r0
	mov	r4, #3997696	@ 0x3d0000
	mov	r5, #64	@ 0x40
	str	r0, [sp, #56]	@ 0x38
	mov	r2, r5
	mov	r1, r4
	mov	r0, #0
	bl _a004368
	mov	r2, r5
	mov	r1, sp
	mov	r0, r4
	bl _a0042C4
	add	sp, sp, #68	@ 0x44
	pop	{r4, r5, pc}

/* ---- f_00245C @ 0x00245C (1852 B) ---- */
	.section .t00245C,"ax",%progbits
	.global _f00245C
_f00245C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	sub	sp, sp, #204	@ 0xcc
	mov	r0, #0
	add	r3, sp, #16
	add	r5, sp, #152	@ 0x98
	add	r6, sp, #176	@ 0xb0
	add	r7, sp, #128	@ 0x80
	add	r1, r3, r0, lsl #3
	mov	r2, #0
	str	r2, [r1]
	str	r2, [r1, #4]
	add	r1, r5, r0, lsl #3
	str	r2, [r1]
	str	r2, [r1, #4]
	add	r1, r6, r0, lsl #3
	str	r2, [r1]
	str	r2, [r1, #4]
	add	r1, r7, r0, lsl #3
	add	r0, r0, #1
	str	r2, [r1]
	cmp	r0, #3
	str	r2, [r1, #4]
	blt _a00247C
	ldr	sl, [pc, #1736]	@ 0x2b8c
	mov	r5, #0
	ldr	fp, [pc, #1732]	@ 0x2b90
	add	r6, sl, r5, lsl #2
	ldrsh	r0, [r6]
	/* 24D0: blx	0x63aae */
	.word 0xFB018575
	ldrd	r2, [sp, #32]
	mov	r7, r0
	str	r1, [sp, #4]
	/* 24E0: blx	0x635ec */
	.word 0xFA018441
	strd	r0, [sp, #32]
	ldrsh	r0, [r6, #2]
	/* 24EC: blx	0x63aae */
	.word 0xFB01856E
	ldrd	r2, [sp, #168]	@ 0xa8
	mov	r6, r0
	str	r1, [sp]
	/* 24FC: blx	0x635ec */
	.word 0xFA01843A
	add	r8, fp, r5, lsl #2
	strd	r0, [sp, #168]	@ 0xa8
	ldrsh	r0, [r8]
	/* 250C: blx	0x63aae */
	.word 0xFB018566
	str	r1, [sp, #12]
	mov	r9, r0
	ldrd	r2, [sp, #192]	@ 0xc0
	/* 251C: blx	0x635ec */
	.word 0xFA018432
	strd	r0, [sp, #192]	@ 0xc0
	ldrsh	r0, [r8, #2]
	/* 2528: blx	0x63aae */
	.word 0xFB01855F
	str	r1, [sp, #8]
	mov	r8, r0
	ldrd	r2, [sp, #144]	@ 0x90
	/* 2538: blx	0x635ec */
	.word 0xFA01842B
	strd	r0, [sp, #144]	@ 0x90
	mov	r0, r7
	ldr	r1, [sp, #4]
	mov	r2, r7
	mov	r3, r1
	/* 2550: blx	0x63b04 */
	.word 0xFA01856B
	ldrd	r2, [sp, #16]
	/* 2558: blx	0x635ec */
	.word 0xFA018423
	strd	r0, [sp, #16]
	mov	r2, r6
	ldr	r1, [sp, #4]
	mov	r0, r7
	ldr	r3, [sp]
	/* 2570: blx	0x63b04 */
	.word 0xFA018563
	ldrd	r2, [sp, #24]
	/* 2578: blx	0x635ec */
	.word 0xFA01841B
	strd	r0, [sp, #24]
	mov	r2, r6
	strd	r0, [sp, #152]	@ 0x98
	mov	r0, r6
	ldr	r1, [sp]
	mov	r3, r1
	/* 2594: blx	0x63b04 */
	.word 0xFA01855A
	ldrd	r2, [sp, #160]	@ 0xa0
	/* 259C: blx	0x635ec */
	.word 0xFA018412
	strd	r0, [sp, #160]	@ 0xa0
	mov	r2, r9
	ldr	r1, [sp, #4]
	mov	r0, r7
	ldr	r3, [sp, #12]
	/* 25B4: blx	0x63b04 */
	.word 0xFA018552
	ldrd	r2, [sp, #176]	@ 0xb0
	/* 25BC: blx	0x635ec */
	.word 0xFA01840A
	strd	r0, [sp, #176]	@ 0xb0
	mov	r0, r6
	ldr	r1, [sp]
	mov	r2, r9
	ldr	r3, [sp, #12]
	/* 25D4: blx	0x63b04 */
	.word 0xFA01854A
	ldrd	r2, [sp, #184]	@ 0xb8
	/* 25DC: blx	0x635ec */
	.word 0xFA018402
	strd	r0, [sp, #184]	@ 0xb8
	mov	r2, r8
	ldr	r1, [sp, #4]
	mov	r0, r7
	ldr	r3, [sp, #8]
	/* 25F4: blx	0x63b04 */
	.word 0xFA018542
	ldrd	r2, [sp, #128]	@ 0x80
	/* 25FC: blx	0x635ec */
	.word 0xFA0183FA
	strd	r0, [sp, #128]	@ 0x80
	mov	r2, r8
	ldr	r1, [sp]
	mov	r0, r6
	ldr	r3, [sp, #8]
	/* 2614: blx	0x63b04 */
	.word 0xFA01853A
	ldrd	r2, [sp, #136]	@ 0x88
	/* 261C: blx	0x635ec */
	.word 0xFA0183F2
	add	r5, r5, #1
	strd	r0, [sp, #136]	@ 0x88
	cmp	r5, #5
	blt _a0024C8
	ldrd	r2, [sp, #32]
	ldrd	r0, [sp, #16]
	mov	r7, r2
	mov	r8, r3
	/* 2640: blx	0x6373c */
	.word 0xFA01843D
	ldr	r5, [sp, #168]	@ 0xa8
	mov	r9, r0
	strd	r0, [sp, #16]
	mov	sl, r1
	ldr	r6, [sp, #172]	@ 0xac
	ldrd	r0, [sp, #24]
	mov	r2, r5
	mov	r3, r6
	/* 2664: blx	0x6373c */
	.word 0xFA018434
	strd	r0, [sp, #24]
	mov	r2, r7
	strd	r0, [sp, #8]
	mov	r3, r8
	ldrd	r0, [sp, #152]	@ 0x98
	/* 267C: blx	0x6373c */
	.word 0xFA01842E
	strd	r0, [sp, #152]	@ 0x98
	mov	r2, r5
	strd	r0, [sp, #120]	@ 0x78
	mov	r3, r6
	ldrd	r0, [sp, #160]	@ 0xa0
	/* 2694: blx	0x6373c */
	.word 0xFA018428
	strd	r0, [sp, #160]	@ 0xa0
	mov	r2, r7
	strd	r0, [sp, #104]	@ 0x68
	mov	r3, r8
	ldrd	r0, [sp, #176]	@ 0xb0
	/* 26AC: blx	0x6373c */
	.word 0xFA018422
	strd	r0, [sp, #176]	@ 0xb0
	mov	r2, r5
	strd	r0, [sp, #88]	@ 0x58
	mov	r3, r6
	ldrd	r0, [sp, #184]	@ 0xb8
	/* 26C4: blx	0x6373c */
	.word 0xFA01841C
	strd	r0, [sp, #184]	@ 0xb8
	mov	fp, r0
	str	r1, [sp, #48]	@ 0x30
	mov	r2, r7
	str	r1, [sp, #40]	@ 0x28
	mov	r3, r8
	ldrd	r0, [sp, #128]	@ 0x80
	/* 26E4: blx	0x6373c */
	.word 0xFA018414
	strd	r0, [sp, #128]	@ 0x80
	mov	r2, r5
	ldrd	r0, [sp, #136]	@ 0x88
	mov	r3, r6
	/* 26F8: blx	0x6373c */
	.word 0xFA01840F
	ldr	r3, [pc, #1168]	@ 0x2b94
	mov	r2, #0
	strd	r0, [sp, #136]	@ 0x88
	mov	r0, r7
	mov	r1, r8
	/* 2710: blx	0x6373c */
	.word 0xFA018409
	ldr	r3, [pc, #1144]	@ 0x2b94
	mov	r2, #0
	strd	r0, [sp, #32]
	strd	r0, [sp]
	mov	r0, r5
	mov	r1, r6
	/* 272C: blx	0x6373c */
	.word 0xFA018402
	strd	r0, [sp, #168]	@ 0xa8
	mov	r7, r0
	mov	r8, r1
	ldr	r3, [pc, #1104]	@ 0x2b94
	ldrd	r0, [sp, #192]	@ 0xc0
	mov	r2, #0
	/* 2748: blx	0x6373c */
	.word 0xFA0183FB
	strd	r0, [sp, #192]	@ 0xc0
	mov	r5, r0
	mov	r6, r1
	ldr	r3, [pc, #1076]	@ 0x2b94
	ldrd	r0, [sp, #144]	@ 0x90
	mov	r2, #0
	/* 2764: blx	0x6373c */
	.word 0xFA0183F4
	strd	r0, [sp, #144]	@ 0x90
	mov	r2, r7
	ldrd	r0, [sp, #120]	@ 0x78
	mov	r3, r8
	/* 2778: blx	0x63d00 */
	.word 0xFA018560
	strd	r0, [sp, #120]	@ 0x78
	str	r0, [sp, #116]	@ 0x74
	str	r1, [sp, #112]	@ 0x70
	ldrd	r0, [sp, #8]
	ldrd	r2, [sp]
	/* 2790: blx	0x63d00 */
	.word 0xFA01855A
	strd	r0, [sp, #64]	@ 0x40
	ldrd	r2, [sp, #120]	@ 0x78
	/* 279C: blx	0x63b04 */
	.word 0xFA0184D8
	strd	r0, [sp, #8]
	mov	r2, r7
	ldrd	r0, [sp, #104]	@ 0x68
	mov	r3, r8
	/* 27B0: blx	0x63d00 */
	.word 0xFA018552
	ldrd	r2, [sp]
	mov	r7, r0
	strd	r0, [sp, #72]	@ 0x48
	mov	r8, r1
	mov	r0, r9
	mov	r1, sl
	/* 27CC: blx	0x63d00 */
	.word 0xFA01854B
	mov	r2, r7
	mov	r3, r8
	strd	r0, [sp]
	/* 27DC: blx	0x63b04 */
	.word 0xFA0184C8
	ldrd	r2, [sp, #8]
	/* 27E4: blx	0x63d00 */
	.word 0xFA018545
	mov	r7, r0
	mov	r8, r1
	ldrd	r0, [sp, #112]	@ 0x70
	mov	r2, r5
	str	r0, [sp, #100]	@ 0x64
	mov	r3, r6
	mov	r0, fp
	str	r1, [sp, #96]	@ 0x60
	ldr	r1, [sp, #40]	@ 0x28
	/* 280C: blx	0x63d00 */
	.word 0xFA01853B
	ldrd	r2, [sp, #96]	@ 0x60
	str	r0, [sp, #12]
	str	r1, [sp, #8]
	/* 281C: blx	0x63b04 */
	.word 0xFA0184B8
	strd	r0, [sp, #96]	@ 0x60
	mov	r2, r5
	ldrd	r0, [sp, #72]	@ 0x48
	mov	r3, r6
	strd	r0, [sp, #40]	@ 0x28
	ldrd	r0, [sp, #88]	@ 0x58
	/* 2838: blx	0x63d00 */
	.word 0xFA018530
	ldrd	r2, [sp, #40]	@ 0x28
	mov	r6, r1
	mov	r5, r0
	/* 2848: blx	0x63b04 */
	.word 0xFA0184AD
	ldrd	r2, [sp, #96]	@ 0x60
	/* 2850: blx	0x63d00 */
	.word 0xFA01852A
	mov	r2, r7
	mov	r3, r8
	/* 285C: blx	0x6373c */
	.word 0xFA0183B6
	strd	r0, [r4]
	mov	r2, r5
	ldrd	r0, [sp, #64]	@ 0x40
	mov	r3, r6
	/* 2870: blx	0x63b04 */
	.word 0xFA0184A3
	mov	r5, r0
	mov	r6, r1
	ldrd	r0, [sp]
	ldr	r2, [sp, #12]
	ldr	r3, [sp, #8]
	/* 2888: blx	0x63b04 */
	.word 0xFA01849D
	mov	r2, r5
	mov	r3, r6
	/* 2894: blx	0x63d00 */
	.word 0xFA018519
	mov	r2, r7
	mov	r3, r8
	/* 28A0: blx	0x6373c */
	.word 0xFA0183A5
	strd	r0, [r4, #8]
	mov	r2, fp
	ldr	r3, [sp, #48]	@ 0x30
	mov	r1, sl
	str	sl, [sp, #88]	@ 0x58
	mov	r0, r9
	str	fp, [sp, #64]	@ 0x40
	str	r3, [sp, #68]	@ 0x44
	/* 28C4: blx	0x63b04 */
	.word 0xFA01848E
	ldrd	r2, [sp, #176]	@ 0xb0
	mov	r5, r0
	mov	r6, r1
	strd	r2, [sp, #40]	@ 0x28
	ldrd	sl, [sp, #24]
	mov	r0, sl
	mov	r1, fp
	/* 28E4: blx	0x63b04 */
	.word 0xFA018486
	mov	r2, r5
	mov	r3, r6
	/* 28F0: blx	0x63d00 */
	.word 0xFA018502
	ldrd	r2, [sp, #168]	@ 0xa8
	strd	r2, [sp, #48]	@ 0x30
	/* 28FC: blx	0x63b04 */
	.word 0xFA018480
	strd	r0, [sp]
	ldr	r5, [sp, #32]
	ldr	r6, [sp, #36]	@ 0x24
	ldrd	r2, [sp, #40]	@ 0x28
	mov	r0, r5
	mov	r1, r6
	/* 2918: blx	0x63b04 */
	.word 0xFA018479
	strd	r0, [sp, #8]
	mov	r0, r9
	ldrd	r2, [sp, #192]	@ 0xc0
	ldr	r1, [sp, #88]	@ 0x58
	strd	r2, [sp, #96]	@ 0x60
	/* 2930: blx	0x63b04 */
	.word 0xFA018473
	ldrd	r2, [sp, #8]
	/* 2938: blx	0x63d00 */
	.word 0xFA0184F0
	ldr	ip, [sp, #164]	@ 0xa4
	ldr	r2, [sp, #160]	@ 0xa0
	mov	r3, ip
	str	ip, [sp, #60]	@ 0x3c
	str	r2, [sp, #56]	@ 0x38
	/* 2950: blx	0x63b04 */
	.word 0xFA01846B
	ldrd	r2, [sp, #96]	@ 0x60
	strd	r0, [sp, #8]
	mov	r0, sl
	mov	r1, fp
	/* 2964: blx	0x63b04 */
	.word 0xFA018466
	strd	r0, [sp, #40]	@ 0x28
	mov	r1, r6
	ldrd	r2, [sp, #64]	@ 0x40
	mov	r0, r5
	/* 2978: blx	0x63b04 */
	.word 0xFA018461
	ldrd	r2, [sp, #40]	@ 0x28
	/* 2980: blx	0x63d00 */
	.word 0xFA0184DE
	ldrd	r2, [sp, #152]	@ 0x98
	strd	r2, [sp, #40]	@ 0x28
	/* 298C: blx	0x63b04 */
	.word 0xFA01845C
	ldrd	r2, [sp, #8]
	/* 2994: blx	0x635ec */
	.word 0xFA018314
	ldrd	r2, [sp]
	/* 299C: blx	0x635ec */
	.word 0xFA018312
	mov	r2, r7
	mov	r3, r8
	/* 29A8: blx	0x6373c */
	.word 0xFA018363
	add	ip, sp, #40	@ 0x28
	strd	r0, [r4, #16]
	ldm	ip, {r0, r1, r2, r3}
	/* 29B8: blx	0x63d00 */
	.word 0xFA0184D0
	strd	r0, [sp, #8]
	ldrd	r2, [sp, #144]	@ 0x90
	strd	r2, [sp]
	ldrd	r0, [sp, #136]	@ 0x88
	strd	r0, [sp, #96]	@ 0x60
	/* 29D0: blx	0x63d00 */
	.word 0xFA0184CA
	str	r1, [sp, #92]	@ 0x5c
	ldrd	r2, [sp, #8]
	str	r0, [sp, #84]	@ 0x54
	/* 29E0: blx	0x63b04 */
	.word 0xFA018447
	strd	r0, [sp, #64]	@ 0x40
	ldrd	r0, [sp, #56]	@ 0x38
	ldrd	r2, [sp, #48]	@ 0x30
	/* 29F0: blx	0x63d00 */
	.word 0xFA0184C2
	str	r0, [sp, #80]	@ 0x50
	str	r1, [sp, #104]	@ 0x68
	ldrd	r0, [sp, #128]	@ 0x80
	ldrd	r2, [sp]
	strd	r0, [sp, #8]
	/* 2A08: blx	0x63d00 */
	.word 0xFA0184BC
	ldr	r2, [sp, #80]	@ 0x50
	ldr	r3, [sp, #104]	@ 0x68
	strd	r0, [sp, #72]	@ 0x48
	/* 2A18: blx	0x63b04 */
	.word 0xFA018439
	ldrd	r2, [sp, #64]	@ 0x40
	/* 2A20: blx	0x63d00 */
	.word 0xFA0184B6
	mov	r2, r7
	mov	r3, r8
	/* 2A2C: blx	0x6373c */
	.word 0xFA018342
	strd	r0, [r4, #24]
	mov	r2, r5
	mov	r3, r6
	mov	r0, sl
	mov	r1, fp
	/* 2A44: blx	0x63d00 */
	.word 0xFA0184AD
	mov	r2, r0
	mov	r3, r1
	ldrd	r0, [sp, #72]	@ 0x48
	/* 2A54: blx	0x63b04 */
	.word 0xFA01842A
	strd	r0, [sp, #64]	@ 0x40
	mov	r2, r5
	ldr	r1, [sp, #88]	@ 0x58
	mov	r3, r6
	mov	r0, r9
	/* 2A6C: blx	0x63d00 */
	.word 0xFA0184A3
	ldr	r2, [sp, #84]	@ 0x54
	ldr	r3, [sp, #92]	@ 0x5c
	/* 2A78: blx	0x63b04 */
	.word 0xFA018421
	ldrd	r2, [sp, #64]	@ 0x40
	/* 2A80: blx	0x63d00 */
	.word 0xFA01849E
	mov	r2, r7
	mov	r3, r8
	/* 2A8C: blx	0x6373c */
	.word 0xFA01832A
	strd	r0, [r4, #32]
	mov	r0, r9
	ldr	r1, [sp, #88]	@ 0x58
	ldr	r2, [sp, #96]	@ 0x60
	ldr	r3, [sp, #100]	@ 0x64
	/* 2AA4: blx	0x63b04 */
	.word 0xFA018416
	strd	r0, [sp, #64]	@ 0x40
	mov	r0, sl
	ldr	r2, [sp, #8]
	mov	r1, fp
	ldr	r3, [sp, #12]
	/* 2ABC: blx	0x63b04 */
	.word 0xFA018410
	ldrd	r2, [sp, #64]	@ 0x40
	/* 2AC4: blx	0x63d00 */
	.word 0xFA01848D
	ldrd	r2, [sp, #48]	@ 0x30
	/* 2ACC: blx	0x63b04 */
	.word 0xFA01840C
	str	r1, [sp, #48]	@ 0x30
	mov	r1, r6
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #12]
	str	r0, [sp, #64]	@ 0x40
	mov	r0, r5
	/* 2AE8: blx	0x63b04 */
	.word 0xFA018405
	strd	r0, [sp, #8]
	mov	r0, r9
	ldrd	r2, [sp]
	ldr	r1, [sp, #88]	@ 0x58
	/* 2AFC: blx	0x63b04 */
	.word 0xFA018400
	ldrd	r2, [sp, #8]
	/* 2B04: blx	0x63d00 */
	.word 0xFA01847D
	ldrd	r2, [sp, #56]	@ 0x38
	/* 2B0C: blx	0x63b04 */
	.word 0xFA0183FC
	ldrd	r2, [sp]
	mov	r9, r1
	str	r0, [sp, #8]
	mov	r0, sl
	mov	r1, fp
	/* 2B24: blx	0x63b04 */
	.word 0xFA0183F6
	ldr	r2, [sp, #96]	@ 0x60
	mov	sl, r0
	ldr	r3, [sp, #100]	@ 0x64
	mov	fp, r1
	mov	r1, r6
	mov	r0, r5
	/* 2B40: blx	0x63b04 */
	.word 0xFA0183EF
	mov	r2, sl
	mov	r3, fp
	/* 2B4C: blx	0x63d00 */
	.word 0xFA01846B
	ldrd	r2, [sp, #40]	@ 0x28
	/* 2B54: blx	0x63b04 */
	.word 0xFA0183EA
	ldr	r2, [sp, #8]
	mov	r3, r9
	/* 2B60: blx	0x635ec */
	.word 0xFA0182A1
	ldr	r2, [sp, #64]	@ 0x40
	ldr	r3, [sp, #48]	@ 0x30
	/* 2B6C: blx	0x635ec */
	.word 0xFA01829E
	mov	r2, r7
	mov	r3, r8
	/* 2B78: blx	0x6373c */
	.word 0xFA0182EF
	strd	r0, [r4, #40]	@ 0x28
	add	sp, sp, #204	@ 0xcc
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	strbge	r0, [r3, #1]
	addcs	r5, r3, r8, asr r2
	addcs	r0, r0, ip, asr #32
	andsmi	r0, r4, r0

/* ---- f_002B98 @ 0x002B98 (12 B) ---- */
	.section .t002B98,"ax",%progbits
	.global _f002B98
_f002B98:
	ldr	r1, [pc, #-16]	@ 0x2b90
	mov	r2, #20
	ldr	r0, [pc, #-28]	@ 0x2b8c

/* ---- f_002BA4 @ 0x002BA4 (76 B) ---- */
	.section .t002BA4,"ax",%progbits
	.global _f002BA4
_f002BA4:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #52	@ 0x34
	bl _a05405C
	mov	r0, sp
	bl _a00245C
	ldr	r0, [pc, #560]	@ 0x2df0
	mov	r1, sp
	bl _a00236C
	ldr	r0, [pc, #552]	@ 0x2df4
	add	lr, sp, #16
	ldm	sp, {r1, r2, r3, ip}
	stmia	r0!, {r1, r2, r3, ip}
	ldm	lr, {r1, r2, r3, ip}
	add	lr, sp, #32
	stmia	r0!, {r1, r2, r3, ip}
	ldm	lr, {r1, r2, r3, ip}
	stm	r0, {r1, r2, r3, ip}
	add	sp, sp, #52	@ 0x34
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_002BF0 @ 0x002BF0 (68 B) ---- */
	.section .t002BF0,"ax",%progbits
	.global _f002BF0
_f002BF0:
	cmp	r1, #4
	bhi _a002C18
	cmp	r0, #0
	ldrh	r3, [r2]
	beq _a002C1C
	ldr	r0, [pc, #-128]	@ 0x2b8c
	add	r0, r0, r1, lsl #2
	strh	r3, [r0]
	ldrh	r1, [r2, #2]
	strh	r1, [r0, #2]
	bx	lr
	ldr	r0, [pc, #-148]	@ 0x2b90
	add	r0, r0, r1, lsl #2
	strh	r3, [r0]
	ldrh	r1, [r2, #2]
	strh	r1, [r0, #2]
	bx	lr

/* ---- f_002C34 @ 0x002C34 (144 B) ---- */
	.section .t002C34,"ax",%progbits
	.global _f002C34
_f002C34:
	push	{r4, r5, lr}
	mov	r4, r1
	mov	r2, r1
	sub	sp, sp, #52	@ 0x34
	mov	r5, r0
	mov	r1, #2
	bl _a002BF0
	add	r2, r4, #4
	mov	r1, #3
	mov	r0, r5
	bl _a002BF0
	add	r2, r4, #8
	mov	r1, #0
	mov	r0, r5
	bl _a002BF0
	add	r2, r4, #12
	mov	r1, #1
	mov	r0, r5
	bl _a002BF0
	cmp	r5, #0
	beq _a002CBC
	mov	r0, sp
	bl _a00245C
	mov	r0, sp
	bl _a0023D8
	ldr	r0, [pc, #340]	@ 0x2df4
	add	r4, sp, #16
	ldm	sp, {r1, r2, r3, ip}
	stmia	r0!, {r1, r2, r3, ip}
	ldm	r4, {r1, r2, r3, ip}
	add	r4, sp, #32
	stmia	r0!, {r1, r2, r3, ip}
	ldm	r4, {r1, r2, r3, ip}
	stm	r0, {r1, r2, r3, ip}
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, pc}

/* ---- f_002CC4 @ 0x002CC4 (260 B) ---- */
	.section .t002CC4,"ax",%progbits
	.global _f002CC4
_f002CC4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	sl, r0
	sub	sp, sp, #12
	mov	r8, r3
	mov	r9, r2
	mov	r0, r1
	/* 2CDC: blx	0x63aae */
	.word 0xFB018372
	ldr	r5, [pc, #268]	@ 0x2df4
	mov	r6, r0
	str	r1, [sp, #4]
	ldrd	r2, [r5, #8]
	/* 2CF0: blx	0x63b04 */
	.word 0xFA018383
	mov	r4, r0
	mov	r7, r1
	mov	r0, sl
	/* 2D00: blx	0x63aae */
	.word 0xFB018369
	str	r1, [sp]
	mov	sl, r0
	ldrd	r2, [r5]
	/* 2D10: blx	0x63b04 */
	.word 0xFA01837B
	mov	r2, r4
	mov	r3, r7
	/* 2D1C: blx	0x635ec */
	.word 0xFA018232
	ldrd	r2, [r5, #16]
	/* 2D24: blx	0x635ec */
	.word 0xFA018230
	ldr	fp, [pc, #200]	@ 0x2df8
	mov	r2, #0
	mov	r3, fp
	/* 2D34: blx	0x635ec */
	.word 0xFA01822C
	/* 2D38: blx	0x639f4 */
	.word 0xFA01832D
	sxth	r4, r0
	ldr	r1, [sp, #4]
	mov	r0, r6
	ldrd	r2, [r5, #32]
	/* 2D4C: blx	0x63b04 */
	.word 0xFA01836C
	mov	r7, r1
	ldr	r1, [sp]
	ldrd	r2, [r5, #24]
	mov	r6, r0
	mov	r0, sl
	/* 2D64: blx	0x63b04 */
	.word 0xFA018366
	mov	r2, r6
	mov	r3, r7
	/* 2D70: blx	0x635ec */
	.word 0xFA01821D
	ldrd	r2, [r5, #40]	@ 0x28
	/* 2D78: blx	0x635ec */
	.word 0xFA01821B
	mov	r2, #0
	mov	r3, fp
	/* 2D84: blx	0x635ec */
	.word 0xFA018218
	/* 2D88: blx	0x639f4 */
	.word 0xFA018319
	sxth	r0, r0
	cmp	r4, #0
	movlt	r4, #0
	blt _a002DA4
	cmp	r4, #800	@ 0x320
	movwge	r4, #799	@ 0x31f
	cmp	r0, #0
	movlt	r0, #0
	blt _a002DB8
	cmp	r0, #480	@ 0x1e0
	movwge	r0, #479	@ 0x1df
	strh	r4, [r9]
	strh	r0, [r8]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_002DC8 @ 0x002DC8 (60 B) ---- */
	.section .t002DC8,"ax",%progbits
	.global _f002DC8
_f002DC8:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	bl _a002B98
	mov	r0, #100	@ 0x64
	add	r3, sp, #4
	mov	r1, r0
	mov	r2, sp
	bl _a002CC4
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)
	/* 2DF0: ldmdane	sp!, {}	@ <UNPREDICTABLE> */
	.word 0x183D0000
	addcs	r5, r3, r0, ror r2
	svccc	0x00e00000
	/* 2DFC: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_002E04 @ 0x002E04 (56 B) ---- */
	.section .t002E04,"ax",%progbits
	.global _f002E04
_f002E04:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	/* 2E0C: mrc	15, 0, r0, cr9, cr13, {0} */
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
	b _a002E04
	ldr	r0, [pc, #192]	@ 0x2f00

/* ---- f_002E3C @ 0x002E3C (52 B) ---- */
	.section .t002E3C,"ax",%progbits
	.global _f002E3C
_f002E3C:
	push	{r4, lr}
	ldrb	r1, [r0, #901]	@ 0x385
	bic	r1, r1, #1
	strb	r1, [r0, #901]	@ 0x385
	ldr	r0, [pc, #176]	@ 0x2f04
	ldr	r0, [r0]
	cmp	r0, #0
	/* 2E58: blne	0x32d8 */
	.word 0x1B00011E
	bl _a033F3C
	bl _a012974
	pop	{r4, lr}
	ldr	r0, [pc, #152]	@ 0x2f08
	b _a002E34

/* ---- f_002E70 @ 0x002E70 (8 B) ---- */
	.section .t002E70,"ax",%progbits
	.global _f002E70
_f002E70:
	ldr	r1, [pc, #136]	@ 0x2f00
	mov	r0, #1

/* ---- f_002E78 @ 0x002E78 (104 B) ---- */
	.section .t002E78,"ax",%progbits
	.global _f002E78
_f002E78:
	push	{r4, lr}
	strb	r0, [r1, #900]	@ 0x384
	mov	r0, #0
	ldr	r1, [pc, #128]	@ 0x2f0c
	bl _a04E228
	cmp	r0, #0
	ble _a002EA0
	mov	r0, #146	@ 0x92
	pop	{r4, lr}
	b _a016354
	pop	{r4, pc}
	ldr	r0, [pc, #84]	@ 0x2f00
	ldrb	r1, [r0, #640]	@ 0x280
	bic	r1, r1, #2
	strb	r1, [r0, #640]	@ 0x280
	mov	r1, #38	@ 0x26
	strb	r1, [r0, #896]	@ 0x380
	add	r2, r0, #768	@ 0x300
	mov	r1, #124	@ 0x7c
	strh	r1, [r2, #136]	@ 0x88
	mov	r1, #2
	strb	r1, [r0, #897]	@ 0x381
	ldrb	r1, [r0, #640]	@ 0x280
	orr	r1, r1, #2
	strb	r1, [r0, #640]	@ 0x280
	bx	lr

/* ---- f_002EE0 @ 0x002EE0 (8 B) ---- */
	.section .t002EE0,"ax",%progbits
	.global _f002EE0
_f002EE0:
	ldr	r1, [pc, #28]	@ 0x2f04
	cmp	r0, #0

/* ---- f_002EE8 @ 0x002EE8 (60 B) ---- */
	.section .t002EE8,"ax",%progbits
	.global _f002EE8
_f002EE8:
	push	{r4, lr}
	str	r0, [r1]
	/* 2EF0: blne	0x2f78 */
	.word 0x1B000020
	bl _a002E70
	pop	{r4, lr}
	b _a002EA4
	/* 2F00: ldc2l	0, cr0, [pc]	@ 0x2f08 */
	.word 0xFCFF0000
	addcs	r0, r0, r0, rrx
	addcs	r0, r0, r8, rrx
	andscs	r3, r6, ip, lsr #30
	mov	r2, #0
	str	r2, [r1]
	str	r2, [r0]
	mov	r0, r2
	bx	lr

/* ---- f_002F24 @ 0x002F24 (28 B) ---- */
	.section .t002F24,"ax",%progbits
	.global _f002F24
_f002F24:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #36	@ 0x24
	mov	r0, sp
	bl _a012648
	ldr	r0, [sp, #8]
	add	sp, sp, #36	@ 0x24
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_002F40 @ 0x002F40 (28 B) ---- */
	.section .t002F40,"ax",%progbits
	.global _f002F40
_f002F40:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #36	@ 0x24
	mov	r0, sp
	bl _a012648
	ldr	r0, [sp, #20]
	add	sp, sp, #36	@ 0x24
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_002F5C @ 0x002F5C (52 B) ---- */
	.section .t002F5C,"ax",%progbits
	.global _f002F5C
_f002F5C:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #36	@ 0x24
	mov	r0, sp
	bl _a012648
	ldr	r0, [sp, #8]
	add	sp, sp, #36	@ 0x24
	pop	{pc}		@ (ldr pc, [sp], #4)
	ldr	r0, [pc, #1832]	@ 0x36a8
	mov	r1, #0
	strh	r1, [r0]
	strh	r1, [r0, #2]
	strh	r1, [r0, #4]
	b _a001D0C

/* ---- f_002F90 @ 0x002F90 (184 B) ---- */
	.section .t002F90,"ax",%progbits
	.global _f002F90
_f002F90:
	push	{r4, r5, r6, lr}
	cmp	r0, #1
	ldr	r1, [pc, #1800]	@ 0x36a8
	mov	r2, r0
	mov	r0, #0
	beq _a002FB4
	cmp	r2, #2
	beq _a002FFC
	b _a003040
	ldr	r4, [r1, #44]	@ 0x2c
	cmp	r4, #0
	ble _a003040
	ldr	r2, [r1, #36]	@ 0x24
	ldr	ip, [pc, #1760]	@ 0x36ac
	mov	r1, r4
	mov	r3, #0
	sub	r2, r2, #1
	add	r3, r3, #1
	add	r5, ip, r2, lsl #1
	subs	r2, r2, #1
	movmi	r2, #255	@ 0xff
	cmp	r3, r1
	ldrh	r5, [r5]
	add	r0, r0, r5
	blt _a002FD4
	bl _a055148
	b _a003040
	ldr	r4, [r1, #48]	@ 0x30
	cmp	r4, #0
	ble _a003040
	ldr	r2, [r1, #40]	@ 0x28
	ldr	ip, [pc, #1692]	@ 0x36b0
	mov	r1, r4
	mov	r3, #0
	sub	r2, r2, #1
	add	r3, r3, #1
	add	r5, ip, r2, lsl #1
	subs	r2, r2, #1
	movmi	r2, #255	@ 0xff
	cmp	r3, r1
	ldrh	r5, [r5]
	add	r0, r0, r5
	blt _a00301C
	b _a002FF4
	uxth	r0, r0
	pop	{r4, r5, r6, pc}

/* ---- f_003048 @ 0x003048 (8 B) ---- */
	.section .t003048,"ax",%progbits
	.global _f003048
_f003048:
	ldr	r2, [pc, #1624]	@ 0x36a8
	cmp	r0, #0

/* ---- f_003050 @ 0x003050 (184 B) ---- */
	.section .t003050,"ax",%progbits
	.global _f003050
_f003050:
	push	{r4, lr}
	mov	r3, #0
	beq _a0030D4
	cmp	r0, #1
	beq _a0030A0
	cmp	r0, #2
	bne _a00309C
	ldr	r0, [r2, #40]	@ 0x28
	ldr	ip, [pc, #1592]	@ 0x36b0
	add	ip, ip, r0, lsl #1
	add	r0, r0, #1
	cmp	r0, #256	@ 0x100
	strh	r1, [ip]
	str	r0, [r2, #40]	@ 0x28
	strge	r3, [r2, #40]	@ 0x28
	bge _a00309C
	ldr	r0, [r2, #48]	@ 0x30
	add	r0, r0, #1
	str	r0, [r2, #48]	@ 0x30
	pop	{r4, pc}
	ldr	r0, [r2, #36]	@ 0x24
	ldr	ip, [pc, #1536]	@ 0x36ac
	add	ip, ip, r0, lsl #1
	add	r0, r0, #1
	cmp	r0, #256	@ 0x100
	strh	r1, [ip]
	str	r0, [r2, #36]	@ 0x24
	strge	r3, [r2, #36]	@ 0x24
	bge _a00309C
	ldr	r0, [r2, #44]	@ 0x2c
	add	r0, r0, #1
	str	r0, [r2, #44]	@ 0x2c
	pop	{r4, pc}
	str	r3, [r2, #36]	@ 0x24
	mov	r1, #512	@ 0x200
	str	r3, [r2, #40]	@ 0x28
	ldr	r0, [pc, #1476]	@ 0x36ac
	str	r3, [r2, #44]	@ 0x2c
	str	r3, [r2, #48]	@ 0x30
	mov	r2, #255	@ 0xff
	/* 30F0: blx	0x54138 */
	.word 0xFA014410
	pop	{r4, lr}
	mov	r2, #255	@ 0xff
	ldr	r0, [pc, #1452]	@ 0x36b0
	mov	r1, #512	@ 0x200
	b _a054130

/* ---- f_003108 @ 0x003108 (464 B) ---- */
	.section .t003108,"ax",%progbits
	.global _f003108
_f003108:
	push	{r4, r5, r6, lr}
	movw	r2, #3977	@ 0xf89
	ldr	r5, [pc, #1436]	@ 0x36b4
	sub	r3, r0, #120	@ 0x78
	cmp	r3, r2
	bcc _a003134
	ldrb	r0, [r5]
	add	r0, r0, #1
	strb	r0, [r5]
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	sub	r3, r1, #120	@ 0x78
	cmp	r3, r2
	bcc _a003150
	ldrb	r0, [r5, #1]
	add	r0, r0, #1
	strb	r0, [r5, #1]
	b _a003220
	movw	r3, #10000	@ 0x2710
	sub	r1, r1, #280	@ 0x118
	ldr	r2, [pc, #1368]	@ 0x36b8
	sub	r0, r0, #80	@ 0x50
	mul	r1, r1, r3
	mul	r0, r0, r3
	ldr	r3, [pc, #1356]	@ 0x36bc
	mov	r6, #0
	smull	r2, r1, r2, r1
	mov	r2, r6
	smlal	r2, r0, r3, r0
	ldr	r2, [pc, #1340]	@ 0x36c0
	asr	r3, r1, #10
	sub	r3, r3, r1, asr #31
	ldr	r1, [pc, #1332]	@ 0x36c4
	sub	ip, r3, r3, lsl #4
	mov	r3, #800	@ 0x320
	asr	r4, r0, #11
	sub	r0, r4, r0, asr #31
	add	r1, r1, ip, lsl #5
	ldr	r4, [pc, #1280]	@ 0x36a8
	mul	r0, r0, r3
	smull	r1, r3, r2, r1
	smull	r1, r0, r2, r0
	asr	r2, r3, #12
	asr	r1, r0, #12
	sub	r1, r1, r0, asr #31
	sub	r0, r2, r3, asr #31
	strh	r1, [r4, #12]
	strh	r0, [r4, #14]
	mov	r0, #2
	bl _a002F90
	cmp	r0, #0
	beq _a003228
	ldrh	r1, [r4, #14]
	cmp	r0, r1
	subcs	r0, r0, r1
	subcc	r0, r1, r0
	cmp	r0, #30
	strle	r6, [r4, #56]	@ 0x38
	ble _a003228
	ldr	r0, [r4, #56]	@ 0x38
	add	r0, r0, #1
	cmp	r0, #0
	str	r0, [r4, #56]	@ 0x38
	ble _a003214
	mov	r1, #0
	mov	r0, r1
	bl _a003048
	ldrb	r0, [r5, #2]
	add	r0, r0, #1
	strb	r0, [r5, #2]
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	ldrh	r1, [r4, #14]
	mov	r0, #2
	bl _a003048
	mov	r0, #1
	bl _a002F90
	cmp	r0, #0
	beq _a003290
	ldrh	r1, [r4, #12]
	cmp	r0, r1
	subcs	r0, r0, r1
	subcc	r0, r1, r0
	cmp	r0, #20
	strle	r6, [r4, #52]	@ 0x34
	ble _a003290
	ldr	r0, [r4, #52]	@ 0x34
	add	r0, r0, #1
	cmp	r0, #0
	str	r0, [r4, #52]	@ 0x34
	ble _a003280
	mov	r1, #0
	mov	r0, r1
	bl _a003048
	ldrb	r0, [r5, #3]
	add	r0, r0, #1
	strb	r0, [r5, #3]
	b _a003220
	ldrh	r1, [r4, #12]
	mov	r0, #1
	bl _a003048
	ldr	r0, [r4, #36]	@ 0x24
	cmp	r0, #1
	blt _a0032C8
	ldr	r0, [r4, #40]	@ 0x28
	cmp	r0, #1
	blt _a0032C8
	ldrb	r0, [r5, #4]
	add	r0, r0, #1
	strb	r0, [r5, #4]
	mov	r0, #1
	pop	{r4, r5, r6, pc}
	ldrb	r0, [r5, #5]
	add	r0, r0, #1
	strb	r0, [r5, #5]
	b _a003220

/* ---- f_0032D8 @ 0x0032D8 (1020 B) ---- */
	.section .t0032D8,"ax",%progbits
	.global _f0032D8
_f0032D8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r7, #0
	ldr	r4, [pc, #960]	@ 0x36a8
	mov	sl, #6
	mov	r0, r7
	movw	r1, #65535	@ 0xffff
	mov	r9, r7
	add	r6, r4, #84	@ 0x54
	ldr	r2, [r4, #16]
	cmp	r2, #7
	ldrcc	pc, [pc, r2, lsl #2]
	b _a003698
	/* 3308: mulscs	r0, r8, r6 */
	.word 0x20103698
	andscs	r3, r0, r4, lsr #6
	andscs	r3, r0, r8, lsl r6
	/* 3314: @ <UNDEFINED> instruction: 0x201034d0 */
	.word 0x201034D0
	andscs	r3, r0, r8, asr #7
	/* 331C: mulscs	r0, r8, r6 */
	.word 0x20103698
	andscs	r3, r0, r4, ror r6
	ldrb	r0, [r6]
	ldr	r5, [pc, #920]	@ 0x36c8
	add	r0, r0, #1
	strb	r0, [r6]
	ldrh	r0, [r4]
	cmp	r0, #4
	bcs _a00335C
	bl _a002F24
	ldrh	r1, [r4]
	add	r2, r5, r1, lsl #1
	add	r1, r1, #1
	strh	r0, [r2]
	strh	r1, [r4]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #0
	strh	r7, [r4, #6]
	ldrh	r2, [r4, #6]
	add	r1, r5, r0, lsl #1
	add	r0, r0, #1
	ldrh	r1, [r1]
	cmp	r0, #4
	add	r1, r1, r2
	strh	r1, [r4, #6]
	blt _a003364
	ubfx	r0, r1, #2, #14
	cmp	r0, #2800	@ 0xaf0
	strh	r0, [r4, #6]
	bls _a0033BC
	bl _a0021A4
	cmp	r0, #0
	strhne	r7, [r4]
	bne _a003358
	bl _a001D2C
	bl _a001D1C
	mov	r0, #4
	strh	r7, [r4, #2]
	str	r0, [r4, #16]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	bl _a002184
	str	r7, [r4, #16]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r2, [r6, #1]
	add	r2, r2, #1
	strb	r2, [r6, #1]
	ldr	r2, [r4, #24]
	add	r2, r2, #1
	cmp	r2, #8
	str	r2, [r4, #24]
	blt _a003358
	str	r7, [r4, #24]
	ldrh	r2, [r4, #2]
	ldr	sl, [pc, #724]	@ 0x36cc
	cmp	r2, #4
	movcs	r2, #0
	bcs _a00341C
	bl _a002F40
	ldrh	r1, [r4, #2]
	add	r2, sl, r1, lsl #1
	add	r1, r1, #1
	strh	r0, [r2]
	strh	r1, [r4, #2]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r3, sl, r2, lsl #1
	ldrh	r3, [r3]
	cmp	r0, r3
	bcs _a003438
	mov	r0, r3
	mov	r5, r2
	b _a003448
	cmp	r1, r3
	bls _a003448
	mov	r1, r3
	mov	r8, r2
	add	r2, r2, #1
	cmp	r2, #4
	blt _a00341C
	sub	r0, r0, r1
	cmp	r0, #160	@ 0xa0
	ble _a003474
	strh	r7, [r4, #2]
	ldrb	r0, [r6, #2]
	add	r0, r0, #1
	strb	r0, [r6, #2]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	bl _a001D2C
	mov	r1, #3
	strh	r7, [r4, #4]
	str	r1, [r4, #16]
	mov	r0, #0
	strh	r7, [r4, #8]
	cmp	r0, r5
	cmpne	r0, r8
	beq _a0034B0
	add	r1, sl, r0, lsl #1
	ldrh	r2, [r4, #8]
	add	r9, r9, #1
	ldrh	r1, [r1]
	add	r1, r1, r2
	strh	r1, [r4, #8]
	add	r0, r0, #1
	cmp	r0, #4
	blt _a00348C
	mov	r1, r9
	ldrh	r0, [r4, #8]
	bl _a05435C
	strh	r0, [r4, #8]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r2, [r6, #3]
	add	r2, r2, #1
	strb	r2, [r6, #3]
	ldr	r2, [r4, #28]
	add	r2, r2, #1
	cmp	r2, #4
	str	r2, [r4, #28]
	blt _a003358
	str	r7, [r4, #28]
	ldrh	r2, [r4, #4]
	ldr	r5, [pc, #464]	@ 0x36d0
	cmp	r2, #4
	movcs	r2, #0
	bcs _a003524
	bl _a002F5C
	ldrh	r1, [r4, #4]
	add	r2, r5, r1, lsl #1
	add	r1, r1, #1
	strh	r0, [r2]
	strh	r1, [r4, #4]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r8, r5, r2, lsl #1
	ldrh	r8, [r8]
	cmp	r0, r8
	bhi _a003540
	mov	r0, r8
	mov	r3, r2
	b _a003550
	cmp	r1, r8
	bls _a003550
	mov	r1, r8
	mov	ip, r2
	add	r2, r2, #1
	cmp	r2, #4
	blt _a003524
	sub	r0, r0, r1
	cmp	r0, #60	@ 0x3c
	ble _a00357C
	strh	r7, [r4, #4]
	ldrb	r0, [r6, #4]
	add	r0, r0, #1
	strb	r0, [r6, #4]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #0
	strh	r7, [r4, #10]
	cmp	r0, r3
	cmpne	r0, ip
	beq _a0035A8
	add	r1, r5, r0, lsl #1
	ldrh	r2, [r4, #10]
	add	r9, r9, #1
	ldrh	r1, [r1]
	add	r1, r1, r2
	strh	r1, [r4, #10]
	add	r0, r0, #1
	cmp	r0, #4
	blt _a003584
	mov	r1, r9
	ldrh	r0, [r4, #10]
	bl _a05435C
	uxth	r1, r0
	strh	r1, [r4, #10]
	ldrh	r0, [r4, #8]
	bl _a003108
	cmp	r0, #0
	beq _a0035F8
	mov	r1, #2
	ldrb	r0, [r6, #5]
	add	r0, r0, #1
	strb	r0, [r6, #5]
	str	r1, [r4, #16]
	str	r7, [r4, #20]
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a001D0C
	ldrb	r0, [r6, #6]
	add	r0, r0, #1
	strb	r0, [r6, #6]
	bl _a002184
	str	sl, [r4, #16]!
	str	r7, [r4, #4]
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a001D0C
	ldr	r0, [r4, #32]
	add	r0, r0, #1
	cmp	r0, #10
	str	r0, [r4, #32]
	ble _a003358
	str	r7, [r4, #32]
	str	sl, [r4, #16]
	bl _a002F24
	uxth	r0, r0
	cmp	r0, #2800	@ 0xaf0
	bhi _a00364C
	bl _a002184
	b _a003668
	mov	r0, #2
	bl _a002F90
	mov	r5, r0
	mov	r0, #1
	bl _a002F90
	mov	r1, r5
	bl _a002138
	str	sl, [r4, #16]!
	str	r7, [r4, #4]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r0, [r6, #7]
	add	r0, r0, #1
	strb	r0, [r6, #7]
	ldr	r0, [r4, #20]
	add	r0, r0, #1
	cmp	r0, #10
	str	r0, [r4, #20]
	strgt	r7, [r4, #16]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #1
	str	r0, [r4, #16]
	strh	r7, [r4]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	addcs	r0, r0, r0, ror r0
	addcs	r5, r3, r0, lsr #5
	addcs	r5, r3, r0, lsr #9
	addcs	r0, r0, ip, asr #1
	/* 36B8: blmi	0x150d6d4 */
	.word 0x4B542805
	/* 36BC: ldmdbhi	pc!, {r0, r3, r5, r6, r7, r8, r9, sl, pc}	@ <UNPREDICTABLE> */
	.word 0x893F87E9
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^
	subeq	r3, r9, r0, lsl #28
	addcs	r0, r0, ip, lsr #1
	strhcs	r0, [r0], r4
	strhcs	r0, [r0], ip

/* ---- f_0036D4 @ 0x0036D4 (96 B) ---- */
	.section .t0036D4,"ax",%progbits
	.global _f0036D4
_f0036D4:
	push	{r0, r4, r5, lr}
	mov	r1, #0
	mov	r0, #2
	bl _a020C78
	mov	r3, #0
	mov	r2, r3
	mov	r1, #144	@ 0x90
	mov	r0, #2
	bl _a020D54
	mov	r4, r0
	cmp	r4, #0
	bne _a003718
	mov	r2, #1
	mov	r1, sp
	mov	r0, #2
	bl _a020E20
	mov	r4, r0
	mov	r1, #2
	mov	r0, r1
	bl _a020C78
	mov	r0, #2
	bl _a0211CC
	mov	r0, #0
	pop	{r3, r4, r5, pc}

/* ---- f_003734 @ 0x003734 (248 B) ---- */
	.section .t003734,"ax",%progbits
	.global _f003734
_f003734:
	push	{r0, r4, r5, lr}
	sub	sp, sp, #8
	mov	r1, #0
	mov	r0, #2
	bl _a020C78
	mov	r4, r0
	cmp	r4, #0
	beq _a003760
	mvn	r0, #0
	add	sp, sp, #12
	pop	{r4, r5, pc}
	mov	r3, #0
	mov	r2, r3
	mov	r1, #144	@ 0x90
	mov	r0, #2
	bl _a020D54
	mov	r4, r0
	cmp	r4, #0
	bne _a0037E4
	mov	r2, #1
	add	r1, sp, #8
	mov	r0, #2
	bl _a020E20
	mov	r4, r0
	cmp	r4, #0
	bne _a0037E4
	mov	r0, #1
	bl _a04F7C0
	mov	r1, #1
	mov	r0, #2
	bl _a020C78
	mov	r3, #0
	mov	r2, #1
	mov	r1, #145	@ 0x91
	mov	r0, #2
	bl _a020D54
	mov	r4, r0
	cmp	r4, #0
	bne _a0037E4
	mov	r2, #2
	add	r1, sp, #4
	mov	r0, r2
	bl _a0210A0
	mov	r4, r0
	cmn	r4, #2
	bne _a003810
	mov	r1, #2
	mov	r0, r1
	bl _a020C78
	mov	r0, #2
	bl _a0211B0
	mov	r0, #2
	bl _a0211CC
	mov	r0, r4
	b _a003758
	ldrb	r5, [sp, #4]
	movw	r0, #65535	@ 0xffff
	and	r5, r0, r5, lsl #4
	ldrb	r0, [sp, #5]
	orr	r5, r5, r0, asr #4
	mov	r0, r5
	b _a003758

/* ---- f_00382C @ 0x00382C (248 B) ---- */
	.section .t00382C,"ax",%progbits
	.global _f00382C
_f00382C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	sub	sp, sp, #28
	mov	sl, r0
	mov	fp, #0
	ldrh	r0, [sl]
	movw	r1, #4095	@ 0xfff
	cmp	r0, r1
	bne _a003854
	mov	r0, #0
	strh	r0, [sl]
	ldrh	r0, [sl]
	cmp	r0, #0
	beq _a003918
	ldrh	r0, [sl, #4]
	cmp	r0, #0
	beq _a003918
	ldrh	r1, [sl, #4]
	mov	r0, r1
	/* 3874: blx	0x63adc */
	.word 0xFA018098
	mov	r6, r0
	mov	r7, r1
	ldrh	r1, [sl, #6]
	mov	r0, r1
	/* 3888: blx	0x63adc */
	.word 0xFA018093
	mov	r8, r0
	mov	r2, r6
	mov	r3, r7
	/* 3898: blx	0x6373c */
	.word 0xFA017FA7
	mov	r4, r0
	mov	r2, #0
	ldr	r3, [pc, #1324]	@ 0x3dd8
	/* 38A8: blx	0x63d00 */
	.word 0xFA018114
	str	r0, [sp, #16]
	str	r1, [sp, #20]
	ldrh	r1, [sl]
	mov	r0, r1
	/* 38BC: blx	0x63adc */
	.word 0xFA018086
	mov	r4, r0
	mov	r2, #0
	ldr	r3, [pc, #1292]	@ 0x3ddc
	/* 38CC: blx	0x6373c */
	.word 0xFA017F9A
	str	r0, [sp, #8]
	str	r1, [sp, #12]
	mov	r0, #0
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #12]
	ldr	r1, [pc, #1268]	@ 0x3de0
	/* 38E8: blx	0x63b04 */
	.word 0xFA018085
	str	r0, [sp]
	str	r1, [sp, #4]
	ldr	r0, [sp]
	ldr	r1, [sp, #4]
	ldr	r2, [sp, #16]
	ldr	r3, [sp, #20]
	/* 3904: blx	0x63b04 */
	.word 0xFA01807E
	mov	r4, r0
	/* 390C: blx	0x63a54 */
	.word 0xFA018050
	mov	fp, r0
	nop	{0}
	mov	r0, fp
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_003924 @ 0x003924 (124 B) ---- */
	.section .t003924,"ax",%progbits
	.global _f003924
_f003924:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, #35	@ 0x23
	bl _a016398
	ldr	r0, [pc, #1192]	@ 0x3de4
	ldr	r0, [r0]
	add	r0, r0, #1
	ldr	r1, [pc, #1180]	@ 0x3de4
	str	r0, [r1]
	ldr	r0, [pc, #1176]	@ 0x3de8
	ldrh	r0, [r0]
	add	r0, r0, #1
	ldr	r1, [pc, #1164]	@ 0x3de8
	strh	r0, [r1]
	ldr	r0, [pc, #1160]	@ 0x3dec
	ldr	r0, [r0]
	bl _a051E88
	ldr	r0, [pc, #1152]	@ 0x3df0
	ldrh	r0, [r0, #4]
	and	r0, r0, #8
	cmp	r0, #0
	beq _a003990
	ldr	r0, [pc, #1132]	@ 0x3df0
	ldrh	r0, [r0, #4]
	bic	r0, r0, #8
	ldr	r1, [pc, #1120]	@ 0x3df0
	strh	r0, [r1, #4]
	ldr	r0, [pc, #1112]	@ 0x3df0
	ldrh	r0, [r0, #4]
	str	r0, [sp]
	pop	{r3, r4, r5, pc}

/* ---- f_0039A0 @ 0x0039A0 (848 B) ---- */
	.section .t0039A0,"ax",%progbits
	.global _f0039A0
_f0039A0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	sub	sp, sp, #12
	mov	r0, #2
	bl _a020A58
	mov	r4, r0
	cmp	r4, #0
	beq _a0039C4
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #1060]	@ 0x3df0
	ldrh	r0, [r0, #2]
	bic	r0, r0, #192	@ 0xc0
	ldr	r1, [pc, #1048]	@ 0x3df0
	strh	r0, [r1, #2]
	mov	r0, r1
	ldrh	r0, [r0, #2]
	str	r0, [sp, #8]
	mov	r0, r1
	ldrh	r0, [r0, #2]
	orr	r0, r0, #64	@ 0x40
	strh	r0, [r1, #2]
	ldr	r1, [pc, #1016]	@ 0x3df4
	mov	r0, #0
	bl _a04E228
	mov	r9, r0
	cmp	r9, #0
	bgt _a003A10
	b _a0039BC
	ldr	r0, [pc, #980]	@ 0x3dec
	bl _a04FC20
	ldr	r0, [pc, #984]	@ 0x3df8
	ldr	r0, [r0]
	bl _a051E88
	mov	r8, #0
	orr	r1, r8, #176	@ 0xb0
	mov	r0, r1
	bl _a0036D4
	mov	r4, r0
	mov	r0, #10
	bl _a04F7C0
	b _a003CEC
	mov	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	bl _a0036D4
	mov	r4, r0
	cmp	r4, #0
	bge _a003A6C
	mov	r0, #10
	bl _a04F7C0
	b _a003CEC
	b _a003AC0
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [pc, #892]	@ 0x3dfc
	ldrh	r0, [r0, #4]
	and	fp, r0, #8
	cmp	fp, #0
	bne _a003AA4
	ldr	r0, [pc, #848]	@ 0x3de4
	ldr	r0, [r0, #8]
	add	r0, r0, #1
	ldr	r1, [pc, #836]	@ 0x3de4
	str	r0, [r1, #8]
	b _a003ABC
	ldr	r0, [pc, #824]	@ 0x3de4
	ldr	r0, [r0, #4]
	add	r0, r0, #1
	ldr	r1, [pc, #812]	@ 0x3de4
	str	r0, [r1, #4]
	b _a003AC4
	nop	{0}
	b _a003A70
	nop	{0}
	bl _a002184
	ldr	r0, [pc, #796]	@ 0x3df0
	ldrh	r0, [r0, #4]
	and	r0, r0, #8
	cmp	r0, #0
	beq _a003AF4
	ldr	r0, [pc, #776]	@ 0x3df0
	ldrh	r0, [r0, #4]
	bic	r0, r0, #8
	ldr	r1, [pc, #764]	@ 0x3df0
	strh	r0, [r1, #4]
	ldr	r0, [pc, #756]	@ 0x3df0
	ldrh	r0, [r0, #4]
	str	r0, [sp, #8]
	mov	r0, #35	@ 0x23
	bl _a016354
	mvn	r0, #0
	bl _a0514D4
	mov	r7, #2
	nop	{0}
	sub	r7, r7, #1
	mov	r0, #212	@ 0xd4
	bl _a003734
	mov	r4, r0
	cmp	r4, #0
	bge _a003B3C
	mov	r0, #10
	bl _a04F7C0
	b _a003CEC
	uxth	r0, r4
	strh	r0, [sp, #2]
	ldrh	r0, [sp, #2]
	ldr	r1, [pc, #688]	@ 0x3e00
	strh	r0, [r1]
	mov	r0, #196	@ 0xc4
	bl _a003734
	mov	r4, r0
	cmp	r4, #0
	bge _a003B70
	mov	r0, #10
	bl _a04F7C0
	b _a003CEC
	uxth	r0, r4
	strh	r0, [sp]
	ldrh	r0, [sp]
	ldr	r1, [pc, #640]	@ 0x3e04
	strh	r0, [r1]
	mov	r0, #228	@ 0xe4
	bl _a003734
	mov	r4, r0
	cmp	r4, #0
	bge _a003BA4
	mov	r0, #10
	bl _a04F7C0
	b _a003CEC
	uxth	r0, r4
	strh	r0, [sp, #4]
	mov	r0, #244	@ 0xf4
	bl _a003734
	mov	r4, r0
	cmp	r4, #0
	bge _a003BCC
	mov	r0, #10
	bl _a04F7C0
	b _a003CEC
	uxth	r0, r4
	strh	r0, [sp, #6]
	ldrh	r0, [sp]
	sub	r0, r0, #180	@ 0xb4
	movw	r1, #10000	@ 0x2710
	mul	r2, r0, r1
	movw	r1, #3720	@ 0xe88
	mov	r0, r2
	bl _a05435C
	mov	r1, #800	@ 0x320
	mul	r6, r0, r1
	movw	r1, #10000	@ 0x2710
	mov	r0, r6
	bl _a05435C
	mov	r6, r0
	ldrh	r0, [sp, #2]
	movw	r1, #350	@ 0x15e
	sub	r0, r0, r1
	movw	r1, #10000	@ 0x2710
	mul	r2, r0, r1
	movw	r1, #3250	@ 0xcb2
	mov	r0, r2
	bl _a05435C
	rsb	r0, r0, r0, lsl #4
	ldr	r1, [pc, #468]	@ 0x3e08
	sub	r5, r1, r0, lsl #5
	movw	r1, #10000	@ 0x2710
	mov	r0, r5
	bl _a05435C
	mov	r5, r0
	cmp	r6, #0
	blt _a003C54
	cmp	r6, #800	@ 0x320
	blt _a003C58
	b _a003CEC
	cmp	r5, #0
	blt _a003C68
	cmp	r5, #480	@ 0x1e0
	blt _a003C6C
	b _a003CEC
	mov	r0, sp
	bl _a00382C
	mov	sl, r0
	ldr	r1, [pc, #396]	@ 0x3e0c
	str	sl, [r1]
	add	r0, r1, #0
	ldr	r0, [r0]
	cmp	r0, #0
	bne _a003C94
	b _a003CEC
	ldr	r0, [pc, #368]	@ 0x3e0c
	ldr	r0, [r0]
	movw	r1, #1300	@ 0x514
	cmp	r0, r1
	bcc _a003CB8
	cmp	r7, #0
	ble _a003CB4
	b _a003B18
	b _a003CEC
	mov	r1, r5
	mov	r0, r6
	bl _a002138
	ldr	r1, [pc, #324]	@ 0x3e10
	strh	r6, [r1]
	ldr	r1, [pc, #320]	@ 0x3e14
	strh	r5, [r1]
	ldr	r0, [pc, #316]	@ 0x3e18
	ldrh	r0, [r0]
	add	r0, r0, #1
	ldr	r1, [pc, #304]	@ 0x3e18
	strh	r0, [r1]
	nop	{0}
	b _a003A44

/* ---- f_003CF0 @ 0x003CF0 (108 B) ---- */
	.section .t003CF0,"ax",%progbits
	.global _f003CF0
_f003CF0:
	push	{r4, lr}
	mov	r0, #20
	bl _a04F7C0
	ldr	r0, [pc, #280]	@ 0x3e1c
	ldr	r0, [r0]
	pop	{r4, pc}
	ldr	r0, [pc, #232]	@ 0x3df8
	bl _a04FC20
	b _a003D58
	mvn	r0, #0
	bl _a0514D4
	bl _a020620
	mov	r4, r0
	mov	r0, #100	@ 0x64
	bl _a04F7C0
	bl _a020620
	mov	r5, r0
	cmp	r4, r5
	bne _a003D54
	mov	r0, #1
	ldr	r1, [pc, #212]	@ 0x3e1c
	str	r0, [r1]
	ldr	r0, [pc, #156]	@ 0x3dec
	ldr	r0, [r0]
	bl _a050810
	nop	{0}
	b _a003D14

/* ---- f_003D5C @ 0x003D5C (204 B) ---- */
	.section .t003D5C,"ax",%progbits
	.global _f003D5C
_f003D5C:
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r1, [pc, #184]	@ 0x3e20
	mov	r0, #0
	bl _a04F174
	mov	r7, r0
	cmp	r7, #0
	bgt _a003D7C
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r1, #0
	mov	r0, r7
	bl _a050700
	mov	r6, r0
	cmp	r6, #0
	beq _a003D98
	b _a003D78
	ldr	r1, [pc, #132]	@ 0x3e24
	mov	r0, #0
	bl _a04F174
	mov	r4, r0
	cmp	r4, #0
	bgt _a003DB4
	b _a003D78
	mov	r1, #0
	mov	r0, r4
	bl _a050700
	mov	r5, r0
	cmp	r5, #0
	beq _a003DD0
	b _a003D78
	nop	{0}
	b _a003D78
	svccc	0x00f00000	@ IMB
	adcsmi	r0, r0, r0
	rsbsmi	r0, r9, r0
	addcs	r5, r3, r0, lsr #13
	ldrdcs	r0, [r0], r4
	addcs	r0, r0, r8, ror #1
	/* 3DF0: vcmla.f32	d31, d14, d0, #90 */
	.word 0xFCFEF800
	andscs	r3, r6, r0, asr #30
	addcs	r0, r0, ip, ror #1
	/* 3DFC: ldc2l	2, cr3, [lr] */
	.word 0xFCFE3200
	ldrdcs	r0, [r0], ip
	ldrdcs	r0, [r0], sl
	subeq	r3, r9, r0, lsl #28
	addcs	r0, r0, r0, ror #1
	ldrdcs	r0, [r0], r6
	ldrdcs	r0, [r0], r8
	addcs	r0, r0, r4, ror #1
	strdcs	r0, [r0], r0	@ <UNPREDICTABLE>
	andscs	r3, r6, r0, ror pc
	andscs	r3, r6, r4, asr pc

/* ---- f_003E28 @ 0x003E28 (124 B) ---- */
	.section .t003E28,"ax",%progbits
	.global _f003E28
_f003E28:
	push	{r4, r5, r6, lr}
	mov	ip, r1
	sub	sp, sp, #8
	mov	r1, #512	@ 0x200
	mov	r5, r0
	mov	r0, #1
	ldr	r4, [sp, #24]
	mov	r6, r3
	strd	r0, [sp]
	mov	r3, #0
	mov	r1, ip
	mov	r0, r5
	bl _a049820
	cmp	r0, #0
	bne _a003E9C
	mov	r3, #5
	movw	r2, #12950	@ 0x3296
	mov	r1, r6
	mov	r0, r5
	bl _a042E78
	cmp	r0, #0
	bne _a003E9C
	add	sp, sp, #8
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	mov	r3, #8
	mov	r2, #16640	@ 0x4100
	b _a0430F0
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}

/* ---- f_003EA4 @ 0x003EA4 (168 B) ---- */
	.section .t003EA4,"ax",%progbits
	.global _f003EA4
_f003EA4:
	push	{r4, r5, r6, lr}
	mov	r3, #2
	ldr	r2, [pc, #192]	@ 0x3f74
	sub	sp, sp, #24
	mov	r1, r3
	sub	r0, r2, #2208	@ 0x8a0
	bl _a049714
	cmp	r0, #0
	bne _a003F38
	mov	r0, #0
	ldr	r4, [pc, #164]	@ 0x3f78
	mov	r1, r0
	ldr	r5, [pc, #160]	@ 0x3f7c
	add	r3, sp, #16
	add	ip, sp, #12
	add	r2, sp, #8
	movw	r6, #6475	@ 0x194b
	mul	r6, r0, r6
	add	r6, r4, r6, lsl #1
	str	r6, [r3, r0, lsl #2]
	add	r6, r0, r0, lsl #6
	add	r6, r5, r6, lsl #8
	str	r6, [ip, r0, lsl #2]
	str	r1, [r2, r0, lsl #2]
	add	r0, r0, #1
	ands	r0, r0, #255	@ 0xff
	beq _a003EE4
	ldr	r3, [sp, #16]
	ldrd	r0, [sp, #8]
	str	r0, [sp, #4]
	ldr	r2, [pc, #92]	@ 0x3f80
	ldr	r0, [pc, #92]	@ 0x3f84
	str	r1, [sp]
	mov	r1, #73	@ 0x49
	bl _a003E28
	cmp	r0, #0
	/* 3F34: bleq	0x405c */
	.word 0x0B000048
	add	sp, sp, #24
	pop	{r4, r5, r6, pc}
	add	r1, r0, r0, lsl #1
	rsb	r1, r1, r0, lsl #5
	ldr	r0, [pc, #52]	@ 0x3f84

/* ---- f_003F4C @ 0x003F4C (60 B) ---- */
	.section .t003F4C,"ax",%progbits
	.global _f003F4C
_f003F4C:
	push	{r4, lr}
	add	r0, r0, r1, lsl #2
	mov	r4, r0
	bl _a043900
	cmp	r0, #0
	bne _a003F70
	mov	r0, r4
	pop	{r4, lr}
	b _a043914
	pop	{r4, pc}
	addcs	r5, r3, ip, asr #30
	addcs	r6, r3, r8, asr r4
	addcs	r9, r3, lr, ror #13
	/* 3F80: @ <UNDEFINED> instruction: 0x2013efdc */
	.word 0x2013EFDC
	addcs	r6, r3, r4, ror #7

/* ---- f_003F88 @ 0x003F88 (72 B) ---- */
	.section .t003F88,"ax",%progbits
	.global _f003F88
_f003F88:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r4, r0
	mov	r0, r6
	bl _a03ED38
	mov	r5, r0
	bl _a04CBA0
	cmp	r4, #0
	str	r0, [sp]
	beq _a003FB8
	cmp	r5, #1
	beq _a003FCC
	orrs	r0, r4, r5
	beq _a003FCC
	mov	r0, #10
	bl _a0514D4
	b _a003F94
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_003FD0 @ 0x003FD0 (148 B) ---- */
	.section .t003FD0,"ax",%progbits
	.global _f003FD0
_f003FD0:
	ldr	r4, [pc, #172]	@ 0x4084
	mov	r6, r1
	mov	r5, #0
	mov	r0, r6
	mov	r1, r5
	bl _a03EEAC
	movs	r5, r0
	mov	r0, #10
	strpl	r5, [r4]
	bl _a0514D4
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq _a003FDC
	ldr	r0, [r4]
	mov	r5, #0
	bic	r0, r0, #128	@ 0x80
	str	r0, [r4]
	mov	r0, r6
	bl _a03EF94
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq _a003FDC
	mov	r0, #10
	bl _a0514D4
	ldr	r0, [r4, #4]
	cmp	r0, #0
	bne _a004028
	b _a003FDC
	ldr	r1, [pc, #60]	@ 0x4084
	mov	r0, #0
	str	r0, [r1]
	bl _a03EE54
	mov	r1, #0
	mov	r0, #1
	bl _a003FD0
	ldr	r0, [pc, #44]	@ 0x4090
	add	r1, pc, #32

/* ---- f_004064 @ 0x004064 (48 B) ---- */
	.section .t004064,"ax",%progbits
	.global _f004064
_f004064:
	push	{r4, lr}
	bl _a04D7F4
	cmp	r0, #0
	mvnle	r0, #0
	ble _a004080
	bl _a04D980
	mov	r0, #0
	pop	{r4, pc}
	strdcs	r0, [r0], r4
	/* 4088: cmpvs	r4, r3, ror r4 */
	.word 0x61546473
	andeq	r6, r0, r3, ror fp
	andscs	r3, r6, ip, lsl #31

/* ---- f_004094 @ 0x004094 (16 B) ---- */
	.section .t004094,"ax",%progbits
	.global _f004094
_f004094:
	ldr	r0, [pc, #-24]	@ 0x4084
	ldrb	r0, [r0]
	ubfx	r0, r0, #6, #1
	bx	lr

/* ---- f_0040A4 @ 0x0040A4 (16 B) ---- */
	.section .t0040A4,"ax",%progbits
	.global _f0040A4
_f0040A4:
	ldr	r0, [pc, #-40]	@ 0x4084
	ldrb	r0, [r0]
	ubfx	r0, r0, #7, #1
	bx	lr

/* ---- f_0040B4 @ 0x0040B4 (8 B) ---- */
	.section .t0040B4,"ax",%progbits
	.global _f0040B4
_f0040B4:
	mov	r0, #0
	b _a03EFB4

/* ---- f_0040BC @ 0x0040BC (20 B) ---- */
	.section .t0040BC,"ax",%progbits
	.global _f0040BC
_f0040BC:
	ldr	r1, [pc, #-64]	@ 0x4084
	str	r0, [r1, #4]
	bx	lr
	mov	r0, #136	@ 0x88
	bx	lr

/* ---- f_0040D0 @ 0x0040D0 (56 B) ---- */
	.section .t0040D0,"ax",%progbits
	.global _f0040D0
_f0040D0:
	mov	r1, #1
	ldr	r2, [pc, #128]	@ 0x415c
	add	r3, r2, r1, lsl #3
	ldrsh	r3, [r3]
	cmp	r3, r0
	bne _a0040F4
	add	r0, r2, r1, lsl #3
	ldr	r0, [r0, #4]
	bx	lr
	add	r1, r1, #1
	cmp	r1, #11
	blt _a0040D8
	mov	r0, #65536	@ 0x10000
	bx	lr

/* ---- f_004108 @ 0x004108 (92 B) ---- */
	.section .t004108,"ax",%progbits
	.global _f004108
_f004108:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #28
	add	r0, pc, #72	@ 0x48
	ldr	r0, [r0]
	str	r0, [sp, #20]
	mov	r0, #98	@ 0x62
	strb	r0, [sp]
	mov	r0, #112	@ 0x70
	strb	r0, [sp, #1]
	mov	r1, #6
	mov	r0, sp
	bl _a005428
	cmp	r0, #0
	movlt	r0, #1
	blt _a004154
	mov	r1, #1
	add	r0, sp, #20
	bl _a005314
	ldrb	r0, [sp, #20]
	add	sp, sp, #28
	pop	{pc}		@ (ldr pc, [sp], #4)
	andscs	r3, r6, r8, lsr #31
	/* 4160: strdeq	r0, [r0], -pc	@ <UNPREDICTABLE> */
	.word 0x000000FF

/* ---- f_004164 @ 0x004164 (88 B) ---- */
	.section .t004164,"ax",%progbits
	.global _f004164
_f004164:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #28
	sub	r1, pc, #20
	ldr	r1, [r1]
	str	r1, [sp, #20]
	mov	r1, #101	@ 0x65
	strb	r1, [sp]
	mov	r1, #114	@ 0x72
	strb	r1, [sp, #1]
	str	r0, [sp, #2]
	mov	r1, #6
	mov	r0, sp
	bl _a005428
	cmp	r0, #0
	movlt	r0, #1
	blt _a0041B4
	mov	r1, #1
	add	r0, sp, #20
	bl _a005314
	ldrb	r0, [sp, #20]
	add	sp, sp, #28
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_0041BC @ 0x0041BC (52 B) ---- */
	.section .t0041BC,"ax",%progbits
	.global _f0041BC
_f0041BC:
	mov	ip, r0
	mov	r0, #0
	mov	r2, r0
	cmp	r1, #0
	ble _a0041EC
	ldrb	r3, [ip, r2]
	add	r3, r3, #1
	and	r3, r3, #255	@ 0xff
	add	r0, r0, r3
	add	r2, r2, #1
	cmp	r1, r2
	bgt _a0041D0
	bx	lr

/* ---- f_0041F0 @ 0x0041F0 (212 B) ---- */
	.section .t0041F0,"ax",%progbits
	.global _f0041F0
_f0041F0:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r8, r0
	mov	r5, #0
	mov	r0, #136	@ 0x88
	mov	r9, r0
	cmp	r8, #0
	beq _a004220
	mov	r2, #0
	mov	r3, r2
	mov	r0, r8
	bl _a0142B8
	bl _a014294
	bl _a005554
	bl _a004108
	cmp	r0, #0
	blt _a00424C
	mov	r4, #0
	cmp	r9, #0
	ble _a0042BC
	mov	r0, r5
	bl _a004164
	cmp	r0, #0
	bge _a004254
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, r4
	bl _a0040D0
	add	r5, r5, r0
	cmp	r8, #0
	beq _a0042B0
	mov	r0, r9
	/* 426C: blx	0x63aae */
	.word 0xFB017E0E
	mov	r6, r0
	mov	r7, r1
	mov	r0, r4
	/* 427C: blx	0x63aae */
	.word 0xFB017E0A
	mov	r2, r6
	mov	r3, r7
	/* 4288: blx	0x6373c */
	.word 0xFA017D2B
	mov	r2, r0
	mov	r3, r1
	mov	r0, r8
	bl _a0142B8
	bl _a014294
	tst	r4, #7
	bne _a0042B0
	mov	r0, #0
	bl _a04FE4C
	add	r4, r4, #1
	cmp	r4, r9
	blt _a00423C
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_0042C4 @ 0x0042C4 (164 B) ---- */
	.section .t0042C4,"ax",%progbits
	.global _f0042C4
_f0042C4:
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #28
	mov	r7, r1
	mov	r4, r0
	mov	r6, r2
	mov	r1, r2
	mov	r0, r7
	bl _a0041BC
	mov	r5, r0
	sub	r0, pc, #400	@ 0x190
	ldr	r0, [r0]
	str	r0, [sp, #20]
	mov	r0, #112	@ 0x70
	strb	r0, [sp]
	mov	r0, #114	@ 0x72
	strb	r0, [sp, #1]
	str	r4, [sp, #2]
	mov	r1, #6
	mov	r0, sp
	bl _a005428
	cmp	r0, #0
	blt _a004330
	mov	r1, r6
	mov	r0, r7
	bl _a005428
	cmp	r0, #0
	bge _a00433C
	mov	r0, #1
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, pc}
	mov	r1, #1
	add	r0, sp, #20
	bl _a005314
	add	r0, r4, #402653184	@ 0x18000000
	mov	r1, r6
	bl _a0041BC
	cmp	r0, r5
	movne	r0, #22
	ldrbeq	r0, [sp, #20]
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, pc}

/* ---- f_004368 @ 0x004368 (208 B) ---- */
	.section .t004368,"ax",%progbits
	.global _f004368
_f004368:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r1
	movs	r9, r0
	mov	sl, #65536	@ 0x10000
	movw	r0, #65535	@ 0xffff
	add	r0, r0, r2
	lsr	r6, r0, #16
	beq _a00439C
	mov	r2, #0
	mov	r3, r2
	mov	r0, r9
	bl _a0142B8
	bl _a014294
	bl _a005554
	bl _a004108
	cmp	r0, #0
	blt _a0043C8
	mov	r4, #0
	cmp	r6, #0
	bls _a004430
	mov	r0, r5
	bl _a004164
	cmp	r0, #0
	bge _a0043D0
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r5, r5, sl
	cmp	r9, #0
	beq _a004424
	mov	r0, r6
	/* 43E0: blx	0x63adc */
	.word 0xFA017DBD
	mov	r7, r0
	mov	r8, r1
	mov	r0, r4
	/* 43F0: blx	0x63aae */
	.word 0xFB017DAD
	mov	r2, r7
	mov	r3, r8
	/* 43FC: blx	0x6373c */
	.word 0xFA017CCE
	mov	r2, r0
	mov	r3, r1
	mov	r0, r9
	bl _a0142B8
	bl _a014294
	tst	r4, #15
	bne _a004424
	mov	r0, #0
	bl _a04FE4C
	add	r4, r4, #1
	cmp	r4, r6
	bcc _a0043B8
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_004438 @ 0x004438 (188 B) ---- */
	.section .t004438,"ax",%progbits
	.global _f004438
_f004438:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	movs	r8, r0
	mov	r5, #0
	mov	r9, #256	@ 0x100
	mov	sl, #65536	@ 0x10000
	beq _a004460
	mov	r2, #0
	mov	r3, r2
	bl _a0142B8
	bl _a014294
	bl _a005554
	bl _a004108
	cmp	r0, #0
	movge	r4, #0
	blt _a004484
	mov	r0, r5
	bl _a004164
	cmp	r0, #0
	bge _a00448C
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r5, r5, sl
	cmp	r8, #0
	beq _a0044E0
	mov	r0, r9
	/* 449C: blx	0x63aae */
	.word 0xFB017D82
	mov	r6, r0
	mov	r7, r1
	mov	r0, r4
	/* 44AC: blx	0x63aae */
	.word 0xFB017D7E
	mov	r2, r6
	mov	r3, r7
	/* 44B8: blx	0x6373c */
	.word 0xFA017C9F
	mov	r2, r0
	mov	r3, r1
	mov	r0, r8
	bl _a0142B8
	bl _a014294
	tst	r4, #15
	bne _a0044E0
	mov	r0, #0
	bl _a04FE4C
	add	r4, r4, #1
	cmp	r4, r9
	blt _a004474
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_0044F4 @ 0x0044F4 (80 B) ---- */
	.section .t0044F4,"ax",%progbits
	.global _f0044F4
_f0044F4:
	sub	sp, sp, #12
	mov	r1, #402653184	@ 0x18000000
	ldr	r0, [pc, #208]	@ 0x45d4
	ldr	r2, [r0, #16]
	str	r2, [sp, #4]
	ldr	r2, [r0, #28]
	str	r2, [sp, #8]
	mov	r2, #10420224	@ 0x9f0000
	str	r2, [r0, #16]
	mov	r2, #16384	@ 0x4000
	str	r2, [r0, #28]
	ldrb	r1, [r1]
	strb	r1, [sp]
	ldr	r1, [sp, #4]
	str	r1, [r0, #16]
	ldr	r1, [sp, #8]
	str	r1, [r0, #28]
	ldrb	r0, [sp]
	add	sp, sp, #12
	bx	lr

/* ---- f_004544 @ 0x004544 (40 B) ---- */
	.section .t004544,"ax",%progbits
	.global _f004544
_f004544:
	push	{r4, lr}
	mov	r4, r0
	bl _a0044F4
	cmp	r0, #191	@ 0xbf
	mov	r0, r4
	beq _a004564
	pop	{r4, lr}
	b _a004438
	pop	{r4, lr}
	b _a0041F0

/* ---- f_00456C @ 0x00456C (140 B) ---- */
	.section .t00456C,"ax",%progbits
	.global _f00456C
_f00456C:
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	bl _a005554
	mov	r0, #114	@ 0x72
	strb	r0, [sp]
	mov	r0, #100	@ 0x64
	strb	r0, [sp, #1]
	str	r4, [sp, #2]
	mov	r1, #6
	mov	r0, sp
	bl _a005428
	mov	r7, r0
	cmp	r7, #0
	bge _a0045BC
	mov	r0, #1
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, pc}
	mov	r1, r6
	mov	r0, r5
	bl _a005314
	mov	r7, r0
	mov	r0, r7
	b _a0045B4
	svccc	0x00efa000
	ldr	r0, [r0]
	bx	lr
	str	r0, [r1]
	bx	lr
	strh	r0, [r1]
	bx	lr
	strb	r0, [r1]
	bx	lr

/* ---- f_0045F8 @ 0x0045F8 (12 B) ---- */
	.section .t0045F8,"ax",%progbits
	.global _f0045F8
_f0045F8:
	ldr	r0, [r0]
	add	r0, r0, r1
	b _a0045D8

/* ---- f_004604 @ 0x004604 (20 B) ---- */
	.section .t004604,"ax",%progbits
	.global _f004604
_f004604:
	ldr	r0, [r0]
	mov	r3, r1
	add	r1, r0, r2
	mov	r0, r3
	b _a0045E0

/* ---- f_004618 @ 0x004618 (20 B) ---- */
	.section .t004618,"ax",%progbits
	.global _f004618
_f004618:
	ldr	r0, [r0]
	mov	r3, r1
	add	r1, r0, r2
	mov	r0, r3
	b _a0045E8

/* ---- f_00462C @ 0x00462C (28 B) ---- */
	.section .t00462C,"ax",%progbits
	.global _f00462C
_f00462C:
	ldr	r0, [r0]
	mov	r3, r1
	add	r1, r0, r2
	mov	r0, r3
	b _a0045F0
	/* 4640: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_004648 @ 0x004648 (48 B) ---- */
	.section .t004648,"ax",%progbits
	.global _f004648
_f004648:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	/* 4650: mrc	15, 0, r0, cr9, cr13, {0} */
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

/* ---- f_004678 @ 0x004678 (4 B) ---- */
	.section .t004678,"ax",%progbits
	.global _f004678
_f004678:
	b _a004648

/* ---- f_00467C @ 0x00467C (24 B) ---- */
	.section .t00467C,"ax",%progbits
	.global _f00467C
_f00467C:
	push	{r4, lr}
	mov	r1, #72	@ 0x48
	bl _a0045F8
	mov	r1, #1
	bic	r0, r1, r0, lsr #1
	pop	{r4, pc}

/* ---- f_004694 @ 0x004694 (84 B) ---- */
	.section .t004694,"ax",%progbits
	.global _f004694
_f004694:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [pc, #2116]	@ 0x4ee8
	str	r0, [sp]
	mov	r1, #72	@ 0x48
	mov	r0, r4
	bl _a0045F8
	tst	r0, #1
	beq _a0046C0
	mov	r0, #0
	pop	{r3, r4, r5, pc}
	nop	{0}
	nop	{0}
	nop	{0}
	nop	{0}
	ldr	r0, [sp]
	subs	r0, r0, #1
	str	r0, [sp]
	bne _a0046A4
	mvn	r0, #0
	pop	{r3, r4, r5, pc}

/* ---- f_0046E8 @ 0x0046E8 (136 B) ---- */
	.section .t0046E8,"ax",%progbits
	.global _f0046E8
_f0046E8:
	push	{r4, lr}
	mov	r4, r0
	mov	r1, #72	@ 0x48
	bl _a0045F8
	cmp	r0, #1
	beq _a004768
	mov	r0, r4
	bl _a004694
	cmp	r0, #0
	bne _a004760
	mov	r1, #72	@ 0x48
	mov	r0, r4
	bl _a0045F8
	cmp	r0, #1
	beq _a004768
	mov	r2, #1
	mov	r1, #32
	mov	r0, r4
	bl _a004604
	mov	r2, #0
	mov	r1, #32
	mov	r0, r4
	bl _a004604
	mov	r0, r4
	bl _a004694
	mov	r1, #72	@ 0x48
	mov	r0, r4
	bl _a0045F8
	cmp	r0, #1
	beq _a004768
	mvn	r0, #0
	pop	{r4, pc}
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_004770 @ 0x004770 (528 B) ---- */
	.section .t004770,"ax",%progbits
	.global _f004770
_f004770:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r7, #0
	mov	sl, r3
	mov	r6, r2
	mov	r4, r1
	mov	fp, r0
	mov	r9, r7
	mov	r8, #1
	bl _a004694
	cmp	r0, #0
	blt _a0047C8
	cmp	r6, #0
	beq _a004978
	ldr	r0, [fp, #4]
	cmp	r0, #0
	beq _a0047F0
	cmp	r6, #8
	movcs	r5, #8
	movcc	r5, r6
	tst	r5, #1
	beq _a0047CC
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r1, [pc, #1816]	@ 0x4eec
	cmp	r5, #6
	moveq	r5, #4
	bic	r0, r7, #15
	cmp	r5, #8
	ldrb	r1, [r1, r5]
	orr	r7, r1, r0
	bne _a004870
	b _a004850
	cmp	r6, #4
	movcs	r5, #4
	bcs _a004808
	cmp	r6, #3
	mov	r5, r6
	moveq	r5, #2
	ldr	r1, [pc, #1760]	@ 0x4ef0
	bic	r0, r7, #15
	cmp	r5, #2
	ldrb	r1, [r1, r5]
	orr	r7, r1, r0
	ldrb	r1, [r4], #1
	blt _a00483C
	cmp	r5, #3
	ldrb	r0, [r4], #1
	orr	r1, r1, r0, lsl #8
	blt _a00483C
	ldrb	r0, [r4], #1
	orr	r1, r1, r0, lsl #16
	cmp	r5, #4
	blt _a0048A0
	ldrb	r0, [r4], #1
	orr	r1, r1, r0, lsl #24
	b _a0048A8
	ldrb	r2, [r4, #1]
	ldrb	r1, [r4]
	orr	r1, r1, r2, lsl #8
	ldrb	r2, [r4, #2]
	orr	r1, r1, r2, lsl #16
	ldrb	r2, [r4, #3]
	add	r4, r4, #4
	orr	r9, r1, r2, lsl #24
	cmp	r5, #4
	ldrb	r2, [r4, #1]
	ldrb	r1, [r4]
	add	r4, r4, #2
	orr	r1, r1, r2, lsl #8
	blt _a0048A0
	ldrb	r0, [r4]
	ldrb	r2, [r4, #1]
	add	r4, r4, #2
	orr	r1, r1, r0, lsl #16
	orr	r1, r1, r2, lsl #24
	b _a0048A8
	cmp	r5, #2
	beq _a0048C8
	cmp	r5, #1
	beq _a0048DC
	mov	r2, #64	@ 0x40
	mov	r0, fp
	bl _a004604
	cmp	r5, #8
	beq _a0048F0
	b _a004900
	uxth	r1, r1
	mov	r2, #64	@ 0x40
	mov	r0, fp
	bl _a004618
	b _a004900
	and	r1, r1, #255	@ 0xff
	mov	r2, #64	@ 0x40
	mov	r0, fp
	bl _a00462C
	b _a004900
	mov	r2, #68	@ 0x44
	mov	r1, r9
	mov	r0, fp
	bl _a004604
	subs	r6, r6, r5
	mov	r2, #36	@ 0x24
	moveq	r8, #0
	mov	r1, #0
	mov	r0, fp
	bl _a004604
	mov	r2, #40	@ 0x28
	mov	r1, #0
	mov	r0, fp
	bl _a004604
	mov	r2, #44	@ 0x2c
	mov	r1, #0
	mov	r0, fp
	bl _a004604
	mov	r2, #48	@ 0x30
	mov	r1, r7
	mov	r0, fp
	bl _a004604
	orrs	r0, r8, sl
	mov	r1, #3
	movwne	r1, #259	@ 0x103
	mov	r2, #32
	mov	r0, fp
	bl _a004604
	mov	r0, fp
	bl _a004694
	cmp	r0, #0
	blt _a0047C8
	cmp	r6, #0
	bne _a0047A4
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_004980 @ 0x004980 (704 B) ---- */
	.section .t004980,"ax",%progbits
	.global _f004980
_f004980:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	fp, r3
	mov	r7, r2
	mov	r4, r1
	mov	r8, r0
	mov	r9, #1
	mov	sl, #0
	bl _a004694
	cmp	r0, #0
	blt _a004A20
	ldr	r0, [r8, #4]
	cmp	r0, #0
	beq _a0049D8
	ldr	r0, [r8, #20]
	cmp	r0, #0
	bne _a0049D8
	ldrb	r0, [r8, #40]	@ 0x28
	cmp	r0, #5
	cmpne	r0, #159	@ 0x9f
	bne _a0049D8
	mov	sl, #1
	lsl	r7, r7, #1
	mov	r0, #0
	ldrb	r1, [r8, #40]	@ 0x28
	cmp	r1, #112	@ 0x70
	moveq	r1, #1
	streq	r1, [r8, #24]
	strne	r0, [r8, #24]
	cmp	r7, #0
	str	r0, [r8, #20]
	beq _a004C38
	ldr	r0, [r8, #4]
	cmp	r0, #0
	beq _a004A34
	cmp	r7, #8
	movcs	r6, #8
	movcc	r6, r7
	tst	r6, #1
	beq _a004A24
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #1216]	@ 0x4eec
	cmp	r6, #6
	moveq	r6, #4
	b _a004A50
	cmp	r7, #4
	movcs	r6, #4
	bcs _a004A4C
	cmp	r7, #3
	mov	r6, r7
	moveq	r6, #2
	ldr	r0, [pc, #1180]	@ 0x4ef0
	subs	r7, r7, r6
	mov	r2, #36	@ 0x24
	moveq	r9, #0
	mov	r1, #0
	ldrb	r5, [r0, r6]
	mov	r0, r8
	bl _a004604
	mov	r2, #40	@ 0x28
	mov	r1, #0
	mov	r0, r8
	bl _a004604
	mov	r2, #44	@ 0x2c
	mov	r1, #0
	mov	r0, r8
	bl _a004604
	mov	r2, #48	@ 0x30
	mov	r1, r5
	mov	r0, r8
	bl _a004604
	orrs	r0, r9, fp
	mov	r1, #7
	movwne	r1, #263	@ 0x107
	mov	r2, #32
	mov	r0, r8
	bl _a004604
	mov	r0, r8
	bl _a004694
	cmp	r0, #0
	blt _a004A20
	mov	r1, #56	@ 0x38
	mov	r0, r8
	bl _a0045F8
	mov	r5, r0
	mov	r1, #60	@ 0x3c
	mov	r0, r8
	bl _a0045F8
	cmp	sl, #0
	beq _a004B04
	cmp	r6, #8
	beq _a004B60
	cmp	r6, #2
	beq _a004BD0
	cmp	r6, #4
	beq _a004BEC
	b _a004C30
	cmp	r6, #8
	bne _a004B2C
	lsr	r2, r0, #8
	strb	r0, [r4]
	strb	r2, [r4, #1]
	lsr	r2, r0, #16
	strb	r2, [r4, #2]
	lsr	r0, r0, #24
	strb	r0, [r4, #3]
	add	r4, r4, #4
	cmp	r6, #2
	strb	r5, [r4], #1
	blt _a004B40
	lsr	r0, r5, #8
	strb	r0, [r4], #1
	cmp	r6, #4
	blt _a004C30
	lsr	r0, r5, #16
	strb	r0, [r4]
	lsr	r1, r5, #24
	strb	r1, [r4, #1]
	add	r4, r4, #2
	b _a004C30
	ldr	r1, [r8, #24]
	cmp	r1, #0
	lsr	r1, r0, #8
	beq _a004BA0
	and	r1, r1, r0
	lsr	r2, r0, #16
	strb	r1, [r4]
	and	r0, r2, r0, lsr #24
	strb	r0, [r4, #1]
	and	r1, r5, r5, lsr #8
	strb	r1, [r4, #2]
	lsr	r1, r5, #16
	and	r1, r1, r5, lsr #24
	strb	r1, [r4, #3]
	add	r4, r4, #4
	b _a004C30
	orr	r1, r1, r0
	lsr	r2, r0, #16
	strb	r1, [r4]
	orr	r0, r2, r0, lsr #24
	strb	r0, [r4, #1]
	orr	r1, r5, r5, lsr #8
	strb	r1, [r4, #2]
	lsr	r1, r5, #16
	orr	r1, r1, r5, lsr #24
	strb	r1, [r4, #3]
	add	r4, r4, #4
	b _a004C30
	ldr	r0, [r8, #24]
	cmp	r0, #0
	lsr	r0, r5, #8
	andne	r0, r0, r5
	orreq	r0, r0, r5
	strb	r0, [r4], #1
	b _a004C30
	ldr	r0, [r8, #24]
	cmp	r0, #0
	lsr	r0, r5, #8
	beq _a004C18
	and	r0, r0, r5
	lsr	r1, r5, #16
	strb	r0, [r4]
	and	r1, r1, r5, lsr #24
	strb	r1, [r4, #1]
	add	r4, r4, #2
	b _a004C30
	orr	r0, r0, r5
	lsr	r1, r5, #16
	strb	r0, [r4]
	orr	r1, r1, r5, lsr #24
	strb	r1, [r4, #1]
	add	r4, r4, #2
	cmp	r7, #0
	bne _a0049FC
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_004C40 @ 0x004C40 (104 B) ---- */
	.section .t004C40,"ax",%progbits
	.global _f004C40
_f004C40:
	push	{r4, r5, r6, lr}
	ldrb	ip, [r1]
	sub	sp, sp, #16
	strb	ip, [r0, #40]	@ 0x28
	ldr	ip, [r0, #4]
	cmp	ip, #0
	beq _a004C9C
	cmp	r2, #0
	mov	ip, #0
	movhi	r5, sp
	mov	r4, ip
	bls _a004C94
	ldrb	r6, [r1, ip]
	strb	r6, [r5, r4]
	add	r4, r4, #1
	ldrb	r6, [r1, ip]
	add	ip, ip, #1
	cmp	r2, ip
	strb	r6, [r5, r4]
	add	r4, r4, #1
	bhi _a004C70
	lsl	r2, r2, #1
	mov	r1, sp
	bl _a004770
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}

/* ---- f_004CA8 @ 0x004CA8 (148 B) ---- */
	.section .t004CA8,"ax",%progbits
	.global _f004CA8
_f004CA8:
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #12
	mov	r0, #5
	ldr	r4, [pc, #564]	@ 0x4ef4
	mov	r3, #1
	strb	r0, [sp, #4]
	mov	r0, #0
	str	r0, [sp]
	mov	r2, r3
	add	r1, sp, #4
	mov	r0, r5
	bl _a004C40
	mov	r3, #1
	mov	r1, sp
	mov	r2, r3
	mov	r0, r5
	bl _a004980
	ldrb	r1, [sp]
	tst	r1, #129	@ 0x81
	beq _a004D14
	nop	{0}
	nop	{0}
	nop	{0}
	nop	{0}
	subs	r4, r4, #1
	bne _a004CDC
	mov	r3, #0
	mov	r2, #1
	mov	r1, sp
	mov	r0, r5
	bl _a004980
	cmp	r4, #0
	add	sp, sp, #12
	mvneq	r0, #0
	movne	r0, #0
	pop	{r4, r5, pc}

/* ---- f_004D3C @ 0x004D3C (156 B) ---- */
	.section .t004D3C,"ax",%progbits
	.global _f004D3C
_f004D3C:
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #12
	mov	r0, #5
	ldr	r4, [pc, #416]	@ 0x4ef4
	mov	r3, #1
	strb	r0, [sp, #4]
	mov	r0, #0
	str	r0, [sp]
	mov	r2, r3
	add	r1, sp, #4
	mov	r0, r5
	bl _a004C40
	mov	r3, #1
	mov	r1, sp
	mov	r2, r3
	mov	r0, r5
	bl _a004980
	ldrb	r1, [sp]
	tst	r1, #2
	beq _a004D98
	tst	r1, #129	@ 0x81
	beq _a004DB0
	nop	{0}
	nop	{0}
	nop	{0}
	nop	{0}
	subs	r4, r4, #1
	bne _a004D70
	mov	r3, #0
	mov	r2, #1
	mov	r1, sp
	mov	r0, r5
	bl _a004980
	cmp	r4, #0
	add	sp, sp, #12
	mvneq	r0, #0
	movne	r0, #0
	pop	{r4, r5, pc}

/* ---- f_004DD8 @ 0x004DD8 (96 B) ---- */
	.section .t004DD8,"ax",%progbits
	.global _f004DD8
_f004DD8:
	push	{r4, lr}
	mov	r1, #53	@ 0x35
	sub	sp, sp, #8
	mov	r3, #1
	mov	r4, r0
	mov	r2, r3
	strb	r1, [sp, #4]
	mov	r1, #0
	str	r1, [sp]
	add	r1, sp, #4
	bl _a004C40
	mov	r3, #1
	mov	r1, sp
	mov	r2, r3
	mov	r0, r4
	bl _a004980
	mov	r3, #0
	mov	r2, #1
	mov	r1, sp
	mov	r0, r4
	bl _a004980
	ldrb	r0, [sp]
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_004E38 @ 0x004E38 (36 B) ---- */
	.section .t004E38,"ax",%progbits
	.global _f004E38
_f004E38:
	push	{r4, lr}
	ldr	r1, [pc, #180]	@ 0x4ef8
	ldr	r2, [r0, #4]
	cmp	r2, #0
	mov	r2, #0
	orrne	r1, r1, r1, lsr #31
	bl _a004604
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_004E5C @ 0x004E5C (160 B) ---- */
	.section .t004E5C,"ax",%progbits
	.global _f004E5C
_f004E5C:
	push	{r4, lr}
	mov	r4, r0
	mov	r1, #12
	bl _a0045F8
	str	r0, [r4, #36]	@ 0x24
	mov	r2, #12
	mov	r1, #16777216	@ 0x1000000
	mov	r0, r4
	bl _a004604
	mov	r2, #32
	mov	r1, #0
	mov	r0, r4
	bl _a004604
	mov	r0, r4
	bl _a004694
	mov	r0, r4
	bl _a00467C
	cmp	r0, #0
	mvneq	r0, #0
	beq _a004EE4
	mov	r1, #0
	mov	r0, r4
	bl _a0045F8
	str	r0, [r4, #32]
	mov	r1, #0
	mov	r0, r4
	bl _a0045F8
	orr	r1, r0, #-2147483648	@ 0x80000000
	mov	r2, #0
	mov	r0, r4
	bl _a004604
	mov	r0, r4
	bl _a004E38
	mov	r0, #0
	pop	{r4, pc}
	andeq	r8, r1, r0, lsr #13
	andscs	r4, r6, r5, lsl r0
	andscs	r4, r6, r8
	andeq	r4, pc, r0, asr #4
	/* 4EF8: mvnshi	pc, r0, lsr #6 */
	.word 0x81FFF320

/* ---- f_004EFC @ 0x004EFC (92 B) ---- */
	.section .t004EFC,"ax",%progbits
	.global _f004EFC
_f004EFC:
	push	{r4, lr}
	mov	r4, r0
	bl _a0046E8
	ldr	r1, [r4, #36]	@ 0x24
	mov	r2, #12
	mov	r0, r4
	bl _a004604
	ldr	r1, [r4, #32]
	mov	r2, #0
	mov	r0, r4
	bl _a004604
	mov	r1, #12
	mov	r0, r4
	bl _a0045F8
	orr	r1, r0, #512	@ 0x200
	mov	r2, #12
	mov	r0, r4
	bl _a004604
	mov	r1, #12
	mov	r0, r4
	bl _a0045F8
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_004F58 @ 0x004F58 (188 B) ---- */
	.section .t004F58,"ax",%progbits
	.global _f004F58
_f004F58:
	push	{r4, r5, r6, lr}
	mov	r6, r1
	ldr	r1, [pc, #1536]	@ 0x5568
	mov	r4, r0
	sub	sp, sp, #8
	mov	r5, r2
	ldr	r0, [r1, #16]
	ldr	r1, [r1, #20]
	strd	r0, [sp]
	ldr	r0, [r4, #12]
	lsr	r0, r0, #16
	strb	r0, [sp, #1]
	ldrh	r0, [r4, #12]
	lsr	r0, r0, #8
	strb	r0, [sp, #2]
	ldrb	r0, [r4, #12]
	strb	r0, [sp, #3]
	mov	r0, #255	@ 0xff
	strb	r0, [sp, #4]
	mov	r0, r4
	bl _a004E5C
	cmp	r0, #0
	bne _a00500C
	mov	r0, r4
	bl _a004DD8
	mov	r3, #1
	mov	r2, #5
	mov	r1, sp
	mov	r0, r4
	bl _a004C40
	mov	r3, #0
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a004980
	ldr	r0, [r4, #4]
	cmp	r0, #0
	ldr	r0, [r4, #12]
	addne	r1, r5, r5, lsr #31
	addne	r0, r0, r1, asr #1
	addeq	r0, r0, r5
	str	r0, [r4, #12]
	ldr	r0, [pc, #1380]	@ 0x556c
	bl _a004EFC
	mov	r0, #0
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}

/* ---- f_005014 @ 0x005014 (184 B) ---- */
	.section .t005014,"ax",%progbits
	.global _f005014
_f005014:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [pc, #1348]	@ 0x5568
	sub	sp, sp, #8
	ldr	r0, [r0]
	str	r0, [sp]
	mov	r0, #6
	strb	r0, [sp, #4]
	ldr	r0, [r4, #12]
	lsr	r0, r0, #16
	strb	r0, [sp, #1]
	ldrh	r0, [r4, #12]
	lsr	r0, r0, #8
	strb	r0, [sp, #2]
	ldrb	r0, [r4, #12]
	strb	r0, [sp, #3]
	mov	r0, r4
	bl _a004E5C
	cmp	r0, #0
	bne _a0050C4
	mov	r3, #0
	mov	r2, #1
	add	r1, sp, #4
	mov	r0, r4
	bl _a004C40
	mov	r0, r4
	bl _a004D3C
	cmp	r0, #0
	bne _a0050C4
	ldr	r0, [pc, #1248]	@ 0x5570
	bl _a004678
	mov	r3, #0
	mov	r2, #4
	mov	r1, sp
	mov	r0, r4
	bl _a004C40
	mov	r0, r4
	bl _a004CA8
	mov	r4, r0
	ldr	r0, [pc, #1208]	@ 0x5570
	bl _a004678
	ldr	r0, [pc, #1196]	@ 0x556c
	bl _a004EFC
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_0050CC @ 0x0050CC (452 B) ---- */
	.section .t0050CC,"ax",%progbits
	.global _f0050CC
_f0050CC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	ldr	r0, [pc, #1164]	@ 0x5568
	sub	sp, sp, #12
	mov	r4, r2
	mov	r5, r1
	ldr	r0, [r0, #4]
	str	r0, [sp]
	mov	r0, #6
	strb	r0, [sp, #4]
	ldr	r0, [r6, #4]
	lsl	r0, r0, #8
	add	r7, r0, #256	@ 0x100
	mov	r0, r6
	bl _a004E5C
	movs	r9, r0
	bne _a005288
	cmp	r4, #0
	beq _a00527C
	mov	fp, #0
	ldr	r8, [pc, #1104]	@ 0x5574
	ldr	sl, [pc, #1104]	@ 0x5578
	mov	r3, #0
	ldr	r0, [r6, #12]
	mov	r2, #1
	add	r1, sp, #4
	lsr	r0, r0, #16
	strb	r0, [sp, #1]
	ldrh	r0, [r6, #12]
	lsr	r0, r0, #8
	strb	r0, [sp, #2]
	ldrb	r0, [r6, #12]
	strb	r0, [sp, #3]
	mov	r0, r6
	bl _a004C40
	mov	r0, r6
	bl _a004D3C
	cmp	r0, #0
	bne _a005288
	ldr	r0, [r8]
	cmp	r0, #0
	beq _a0051E4
	add	r0, r0, r4
	cmp	r0, r7
	blt _a005228
	mov	r3, #1
	mov	r2, #4
	mov	r1, sp
	mov	r0, r6
	bl _a004C40
	ldr	r1, [pc, #988]	@ 0x5578
	mov	r3, #1
	ldr	r2, [r8]
	mov	r0, r6
	bl _a004770
	ldr	r0, [r8]
	mov	r3, #0
	mov	r1, r5
	sub	r2, r7, r0
	mov	r0, r6
	bl _a004770
	ldr	r0, [r8]
	str	fp, [r8]
	sub	r0, r7, r0
	sub	r4, r4, r0
	add	r5, r5, r0
	ldr	r0, [r6, #12]
	add	r0, r0, #256	@ 0x100
	str	r0, [r6, #12]
	b _a005228
	cmp	r4, r7
	blt _a005228
	mov	r3, #1
	mov	r2, #4
	mov	r1, sp
	mov	r0, r6
	bl _a004C40
	mov	r3, #0
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl _a004770
	ldr	r0, [r6, #12]
	sub	r4, r4, r7
	add	r5, r5, r7
	add	r0, r0, #256	@ 0x100
	str	r0, [r6, #12]
	mov	r0, r6
	bl _a004CA8
	mov	r9, r0
	ldr	r0, [r6, #16]
	cmp	r0, #0
	bne _a00527C
	cmp	r4, r7
	bge _a00526C
	cmp	r4, #0
	beq _a00526C
	ldr	r0, [r8]
	ldrb	r1, [r5], #1
	subs	r4, r4, #1
	strb	r1, [sl, r0]
	add	r0, r0, #1
	str	r0, [r8]
	bne _a005250
	cmp	r9, #0
	bne _a00527C
	cmp	r4, #0
	bne _a005124
	ldr	r0, [pc, #744]	@ 0x556c
	bl _a004EFC
	mov	r0, r9
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_005290 @ 0x005290 (132 B) ---- */
	.section .t005290,"ax",%progbits
	.global _f005290
_f005290:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #8
	mov	r0, #152	@ 0x98
	strb	r0, [sp]
	mov	r0, #6
	strb	r0, [sp, #4]
	mov	r0, r4
	bl _a004E5C
	cmp	r0, #0
	bne _a00530C
	mov	r3, #0
	mov	r2, #1
	add	r1, sp, #4
	mov	r0, r4
	bl _a004C40
	mov	r0, r4
	bl _a004D3C
	cmp	r0, #0
	bne _a00530C
	mov	r3, #0
	mov	r2, #1
	mov	r1, sp
	mov	r0, r4
	bl _a004C40
	mov	r0, r4
	bl _a004CA8
	mov	r4, r0
	ldr	r0, [pc, #612]	@ 0x556c
	bl _a004EFC
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_005314 @ 0x005314 (276 B) ---- */
	.section .t005314,"ax",%progbits
	.global _f005314
_f005314:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	ldr	r7, [pc, #584]	@ 0x556c
	mov	r5, r0
	mov	r8, #0
	mov	r6, r8
	add	r0, r7, #0
	ldrh	r1, [r7, #8]
	ldr	r0, [r0, #4]
	cmp	r1, #1
	beq _a005360
	cmp	r1, #3
	beq _a0053C0
	cmp	r1, #2
	beq _a005410
	strh	r6, [r7, #8]
	mov	r0, #0
	str	r6, [r7, #16]
	pop	{r4, r5, r6, r7, r8, pc}
	cmp	r0, #0
	tstne	r4, #1
	beq _a005374
	mov	r8, #1
	add	r4, r4, #1
	ldr	r0, [pc, #496]	@ 0x556c
	mov	r2, r4
	mov	r1, r5
	bl _a004F58
	ldr	r1, [r7, #16]
	cmp	r1, #0
	beq _a00539C
	mvn	r0, #0
	strh	r6, [r7, #8]
	pop	{r4, r5, r6, r7, r8, pc}
	cmp	r8, #0
	beq _a0053AC
	sub	r4, r4, #1
	strh	r6, [r7, #8]
	cmp	r0, #0
	mvnne	r0, #2
	moveq	r0, r4
	strhne	r6, [r7, #8]
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r1, [pc, #428]	@ 0x5574
	ldr	r3, [r1]
	cmp	r3, #0
	beq _a005410
	lsl	r0, r0, #8
	add	r2, r0, #256	@ 0x100
	cmp	r3, r2
	bge _a005400
	mov	r3, #255	@ 0xff
	ldr	ip, [pc, #396]	@ 0x5578
	ldr	r0, [r1]
	strb	r3, [ip, r0]
	add	r0, r0, #1
	cmp	r0, r2
	str	r0, [r1]
	blt _a0053E8
	str	r6, [r1]
	ldr	r1, [pc, #364]	@ 0x5578
	sub	r0, r1, #44	@ 0x2c
	bl _a0050CC
	strh	r6, [r7, #8]
	ldrb	r0, [r7, #16]
	str	r6, [r7, #16]
	strb	r0, [r5]
	mov	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_005428 @ 0x005428 (4 B) ---- */
	.section .t005428,"ax",%progbits
	.global _f005428
_f005428:
	ldr	r2, [pc, #316]	@ 0x556c

/* ---- f_00542C @ 0x00542C (296 B) ---- */
	.section .t00542C,"ax",%progbits
	.global _f00542C
_f00542C:
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	ldr	r0, [r2, #16]
	cmp	r0, #0
	mvnne	r0, #0
	bne _a005548
	ldrh	r0, [r2, #8]
	cmp	r0, #1
	beq _a005468
	cmp	r0, #3
	beq _a0054A4
	cmp	r0, #0
	beq _a005474
	b _a00554C
	mov	r0, #0
	strh	r0, [r2, #8]
	str	r0, [r2, #12]
	ldrb	r0, [r1]
	cmp	r0, #114	@ 0x72
	beq _a0054B0
	cmp	r0, #101	@ 0x65
	beq _a0054CC
	cmp	r0, #112	@ 0x70
	beq _a0054F4
	cmp	r0, #100	@ 0x64
	beq _a005524
	cmp	r0, #98	@ 0x62
	beq _a00553C
	b _a00554C
	ldr	r0, [pc, #192]	@ 0x556c
	mov	r2, r4
	b _a00551C
	cmp	r4, #6
	bcc _a00554C
	mov	r0, #1
	strh	r0, [r2, #8]
	ldr	r0, [r1, #2]
	str	r0, [r2, #12]
	b _a005544
	cmp	r4, #6
	bcc _a00554C
	mov	r0, #2
	strh	r0, [r2, #8]
	ldr	r0, [r1, #2]
	str	r0, [r2, #12]
	ldr	r0, [pc, #128]	@ 0x556c
	bl _a005014
	mov	r4, r0
	b _a005544
	cmp	r4, #6
	bcc _a00554C
	mov	r0, #3
	strh	r0, [r2, #8]
	ldr	r0, [r1, #2]
	str	r0, [r2, #12]
	bls _a005544
	ldr	r0, [pc, #84]	@ 0x556c
	sub	r2, r4, #6
	add	r1, r1, #6
	bl _a0050CC
	b _a005544
	cmp	r4, #2
	bcc _a00554C
	ldrb	r0, [r1, #1]
	sub	r0, r0, #48	@ 0x30
	str	r0, [r2, #4]
	b _a005544
	ldr	r0, [pc, #40]	@ 0x556c
	bl _a005290
	mov	r0, r4
	pop	{r4, pc}
	mvn	r0, #3
	pop	{r4, pc}

/* ---- f_005554 @ 0x005554 (44 B) ---- */
	.section .t005554,"ax",%progbits
	.global _f005554
_f005554:
	ldr	r1, [pc, #16]	@ 0x556c
	ldr	r0, [pc, #28]	@ 0x557c
	str	r0, [r1]
	mov	r0, #0
	bx	lr
	andscs	r4, r6, r0
	/* 556C: strdcs	sp, [r3], r0 */
	.word 0x2083D7F0
	addcs	r0, r0, r8, lsl #2
	addcs	r0, r0, r0, lsl #2
	addcs	sp, r3, ip, lsl r8
	svccc	0x00efa000

/* ---- f_005580 @ 0x005580 (32 B) ---- */
	.section .t005580,"ax",%progbits
	.global _f005580
_f005580:
	push	{r4, lr}
	ldr	r4, [pc, #484]	@ 0x5770
	ldr	r0, [r4, #48]	@ 0x30
	cmp	r0, #0
	/* 5590: blne	0x41234 */
	.word 0x1B00EF27
	mov	r0, #0
	str	r0, [r4, #48]	@ 0x30
	pop	{r4, pc}

/* ---- f_0055A0 @ 0x0055A0 (96 B) ---- */
	.section .t0055A0,"ax",%progbits
	.global _f0055A0
_f0055A0:
	push	{r4, r5, r6, lr}
	bl _a004094
	ldr	r4, [pc, #448]	@ 0x5770
	cmp	r0, #0
	beq _a0055E4
	ldr	r0, [r4, #48]	@ 0x30
	cmp	r0, #0
	beq _a0055DC
	bl _a041234
	cmp	r0, #0
	mov	r5, #0
	beq _a0055F4
	bl _a04CBA0
	str	r0, [r4, #8]
	str	r5, [r4, #48]	@ 0x30
	mvn	r0, #1
	pop	{r4, r5, r6, pc}
	mvn	r0, #0
	str	r0, [r4, #40]	@ 0x28
	bl _a005580
	b _a0055DC
	mov	r0, #0
	str	r5, [r4, #48]	@ 0x30
	pop	{r4, r5, r6, pc}

/* ---- f_005600 @ 0x005600 (76 B) ---- */
	.section .t005600,"ax",%progbits
	.global _f005600
_f005600:
	push	{r4, r5}
	ldrb	r4, [r1]
	ldrb	ip, [r0]
	cmp	ip, r4
	moveq	r2, #0
	bne _a005634
	add	r2, r2, #1
	ldrb	r3, [r1, r2]
	cmp	r3, #0
	beq _a005644
	ldrb	r5, [r0, r2]
	cmp	r5, r3
	beq _a005618
	cmp	ip, #0
	add	r0, r0, #1
	bne _a005608
	mov	r0, #0
	pop	{r4, r5}
	bx	lr

/* ---- f_00564C @ 0x00564C (12 B) ---- */
	.section .t00564C,"ax",%progbits
	.global _f00564C
_f00564C:
	cmp	r0, #0
	mvneq	r0, #0
	bxeq	lr

/* ---- f_005658 @ 0x005658 (332 B) ---- */
	.section .t005658,"ax",%progbits
	.global _f005658
_f005658:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r6, r1
	mov	r4, r0
	mov	r2, #4
	add	r1, pc, #256	@ 0x100
	/* 5670: blx	0x53f58 */
	.word 0xFA013A38
	cmp	r0, #0
	bne _a005768
	mov	r2, #4
	add	r1, pc, #244	@ 0xf4
	add	r0, r4, #8
	/* 5688: blx	0x53f58 */
	.word 0xFA013A32
	cmp	r0, #0
	bne _a005768
	mov	r2, #4
	add	r1, pc, #228	@ 0xe4
	add	r0, r4, #36	@ 0x24
	/* 56A0: blx	0x53f58 */
	.word 0xFA013A2C
	cmp	r0, #0
	bne _a005768
	mov	r2, #4
	add	r1, pc, #212	@ 0xd4
	add	r0, r4, #44	@ 0x2c
	/* 56B8: blx	0x53f58 */
	.word 0xFA013A26
	cmp	r0, #0
	bne _a005768
	mov	r2, #4
	add	r1, pc, #196	@ 0xc4
	add	r0, r4, #12
	/* 56D0: blx	0x53f58 */
	.word 0xFA013A20
	cmp	r0, #0
	bne _a005768
	mov	r2, #4
	add	r1, pc, #180	@ 0xb4
	add	r0, r4, #84	@ 0x54
	/* 56E8: blx	0x53f58 */
	.word 0xFA013A1A
	cmp	r0, #0
	bne _a005768
	cmp	r5, #2
	bne _a005714
	mov	r2, #7
	add	r1, r4, #52	@ 0x34
	mov	r0, r6
	/* 5708: blx	0x53f58 */
	.word 0xFA013A12
	cmp	r0, #0
	bne _a005768
	ldrb	r2, [r4, #48]	@ 0x30
	ldrb	r1, [r4, #51]	@ 0x33
	mov	r0, r2
	ldrb	r2, [r4, #49]	@ 0x31
	orr	r0, r0, r2, lsl #8
	ldrb	r2, [r4, #50]	@ 0x32
	orr	r0, r0, r2, lsl #16
	orr	r0, r0, r1, lsl #24
	cmp	r0, #32
	bne _a005768
	ldrb	r2, [r4, #16]
	ldrb	r1, [r4, #19]
	mov	r0, r2
	ldrb	r2, [r4, #17]
	orr	r0, r0, r2, lsl #8
	ldrb	r2, [r4, #18]
	orr	r0, r0, r2, lsl #16
	orr	r0, r0, r1, lsl #24
	cmp	r0, #16
	moveq	r0, #0
	beq _a00576C
	mvn	r0, #2
	pop	{r4, r5, r6, pc}
	addcs	r0, r0, r0, lsl r1
	/* 5774: @ <UNDEFINED> instruction: 0x46464952 */
	.word 0x46464952
	andeq	r0, r0, r0
	ldrbmi	r4, [r6, #-343]	@ 0xfffffea9
	andeq	r0, r0, r0
	ldrbpl	r4, [r3], #-2380	@ 0xfffff6b4
	andeq	r0, r0, r0
	strbpl	r4, [sp], #-841	@ 0xfffffcb7
	andeq	r0, r0, r0
	rsbscs	r6, r4, r6, ror #26
	andeq	r0, r0, r0
	/* 579C: cmnvs	r4, r4, ror #2 */
	.word 0x61746164
	andeq	r0, r0, r0

/* ---- f_0057A4 @ 0x0057A4 (12 B) ---- */
	.section .t0057A4,"ax",%progbits
	.global _f0057A4
_f0057A4:
	cmp	r0, #0
	mvneq	r0, #0
	bxeq	lr

/* ---- f_0057B0 @ 0x0057B0 (588 B) ---- */
	.section .t0057B0,"ax",%progbits
	.global _f0057B0
_f0057B0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r0]
	sub	sp, sp, #168	@ 0xa8
	mov	r6, r1
	cmp	r0, #0
	mvneq	r0, #0
	beq _a0058CC
	ldr	r8, [pc, #-104]	@ 0x5770
	ldr	r0, [r8, #48]	@ 0x30
	cmp	r0, #0
	bne _a0058E4
	cmp	r6, #1
	addeq	r7, pc, #516	@ 0x204
	beq _a0057F8
	cmp	r6, #2
	addeq	r7, pc, #524	@ 0x20c
	bne _a0058E4
	bl _a004094
	cmp	r0, #0
	beq _a0058D4
	mov	r4, #0
	str	r4, [sp, #8]
	mov	r1, r7
	str	r4, [sp, #12]
	add	r0, sp, #8
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	str	r4, [sp, #40]	@ 0x28
	str	r4, [sp, #44]	@ 0x2c
	str	r4, [sp, #48]	@ 0x30
	str	r4, [sp, #52]	@ 0x34
	str	r4, [sp, #56]	@ 0x38
	str	r4, [sp, #60]	@ 0x3c
	str	r4, [sp, #64]	@ 0x40
	str	r4, [sp, #68]	@ 0x44
	/* 5850: blx	0x53fb8 */
	.word 0xFA0139D8
	add	r1, pc, #444	@ 0x1bc
	add	r0, sp, #8
	bl _a054038
	ldr	r1, [r5]
	add	r0, sp, #8
	bl _a054038
	add	r1, pc, #424	@ 0x1a8
	add	r0, sp, #8
	bl _a054038
	add	r1, pc, #420	@ 0x1a4
	add	r0, sp, #8
	bl _a040D00
	cmp	r0, #0
	str	r0, [r8, #48]	@ 0x30
	beq _a0058E4
	mov	r3, r0
	mov	r2, #1
	mov	r1, #92	@ 0x5c
	add	r0, sp, #72	@ 0x48
	bl _a041C9C
	cmp	r0, #0
	beq _a0058E0
	ldr	r1, [r5]
	mov	r2, r6
	add	r0, sp, #72	@ 0x48
	bl _a00564C
	cmp	r0, #0
	beq _a0058F0
	bl _a005580
	mvn	r0, #2
	add	sp, sp, #168	@ 0xa8
	pop	{r4, r5, r6, r7, r8, pc}
	mvn	r0, #0
	str	r0, [r8, #40]	@ 0x28
	b _a0058E4
	bl _a005580
	add	sp, sp, #168	@ 0xa8
	mvn	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}
	ldrh	r0, [sp, #92]	@ 0x5c
	add	r1, pc, #300	@ 0x12c
	add	r7, sp, #72	@ 0x48
	str	r0, [r5, #12]
	ldrh	r0, [sp, #94]	@ 0x5e
	str	r0, [r5, #16]
	ldr	r0, [sp, #96]	@ 0x60
	str	r0, [r5, #20]
	ldrh	r0, [sp, #106]	@ 0x6a
	str	r0, [r5, #24]
	ldr	r0, [sp, #160]	@ 0xa0
	str	r0, [r5, #28]
	add	r0, sp, #124	@ 0x7c
	bl _a005600
	movs	r6, r0
	beq _a0059DC
	strb	r4, [r6]
	ldr	r0, [r5, #4]
	cmp	r0, #0
	beq _a005948
	add	r1, r7, #52	@ 0x34
	/* 5944: blx	0x53fb8 */
	.word 0xFA01399B
	ldr	r0, [r5, #8]
	cmp	r0, #0
	addne	r1, r6, #1
	beq _a00595C
	/* 5958: blx	0x53fb8 */
	.word 0xFA013996
	ldr	r4, [r5, #32]
	cmp	r4, #0
	beq _a0059D0
	ldr	r0, [sp, #160]	@ 0xa0
	ldr	r1, [sp, #100]	@ 0x64
	bl _a055148
	ldr	r1, [pc, #176]	@ 0x5a2c
	umull	r2, r1, r1, r0
	ubfx	r3, r1, #11, #8
	mvn	r1, #224	@ 0xe0
	cmp	r3, #99	@ 0x63
	smulbb	r1, r3, r1
	movhi	r3, #99	@ 0x63
	add	r1, r0, r1, lsl #4
	ldr	r0, [pc, #148]	@ 0x5a30
	umull	r2, r0, r0, r1
	ubfx	r0, r0, #5, #8
	sub	r2, r0, r0, lsl #4
	cmp	r0, #59	@ 0x3b
	movhi	r0, #59	@ 0x3b
	add	r1, r1, r2, lsl #2
	add	r2, pc, #124	@ 0x7c
	and	r1, r1, #255	@ 0xff
	cmp	r1, #59	@ 0x3b
	movhi	r1, #59	@ 0x3b
	strd	r0, [sp]
	mov	r1, #10
	mov	r0, r4
	/* 59CC: blx	0x5390c */
	.word 0xFA0137CE
	add	sp, sp, #168	@ 0xa8
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [r5, #4]
	cmp	r0, #0
	addne	r1, r7, #52	@ 0x34
	bne _a005958
	b _a00595C
	ldrbmi	r3, [ip], -r9, asr #20
	/* 59F4: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	mrrcvs	12, 3, r5, r0, cr0

/* ---- f_0059FC @ 0x0059FC (72 B) ---- */
	.section .t0059FC,"ax",%progbits
	.global _f0059FC
_f0059FC:
	stmdbvs	ip, {r0, r5, r6, r8, fp, ip, sp, lr}^
	andeq	r7, r0, r3, ror r4
	ldrbmi	r3, [ip], -r9, asr #20
	/* 5A08: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	strbmi	r5, [sp, #-3120]	@ 0xfffff3d0
	smlsldmi	r5, r1, r3, r3
	andeq	r0, r0, r5, asr #32
	andeq	r0, r0, ip, asr r0
	strbtvc	r7, [r1], -lr, lsr #14
	andeq	r0, r0, r0
	andeq	r6, r0, r2, ror r2
	andeq	r0, r0, ip, lsr #32
	/* 5A2C: @ <UNDEFINED> instruction: 0x91a2b3c5 */
	.word 0x91A2B3C5
	stmhi	r8, {r0, r3, r7, fp, pc}
	ldrtvs	r3, [r2], #-37	@ 0xffffffdb
	eorscc	r2, r0, #243269632	@ 0xe800000
	eorcc	r3, r5, r4, ror #20
	andeq	r6, r0, r2, lsr r4

/* ---- f_005A44 @ 0x005A44 (544 B) ---- */
	.section .t005A44,"ax",%progbits
	.global _f005A44
_f005A44:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r2
	sub	sp, sp, #40	@ 0x28
	mov	r9, r1
	bl _a004094
	cmp	r0, #0
	mvneq	r0, #0
	beq _a005C5C
	cmp	r8, #1
	subeq	r0, pc, #128	@ 0x80
	beq _a005A80
	cmp	r8, #2
	subeq	r0, pc, #120	@ 0x78
	mvnne	r0, #2
	bne _a005C5C
	bl _a04B654
	cmp	r0, #0
	str	r0, [sp, #36]	@ 0x24
	mvneq	r0, #3
	beq _a005C5C
	mov	r0, #1
	bl _a025CF4
	movw	r0, #5200	@ 0x1450
	bl _a0126F0
	mov	r7, r0
	mov	r5, #0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a04BC90
	movs	r4, r0
	beq _a005BB4
	mov	r1, #0
	ldr	r0, [r4]
	ldrsb	r0, [r0, #11]
	bl _a046934
	cmp	r0, #0
	bne _a005AAC
	cmn	r4, #10
	add	r6, r4, #10
	beq _a005BB4
	mov	r0, r6
	/* 5AE4: blx	0x53ffe */
	.word 0xFB013944
	cmp	r0, #20
	mov	sl, r0
	bhi _a005AAC
	sub	r4, sl, #1
	cmp	r4, #0
	mov	fp, #0
	ble _a005AAC
	ldrb	r0, [r6, r4]
	cmp	r0, #46	@ 0x2e
	bne _a005B24
	add	r0, r6, r4
	sub	r1, pc, #256	@ 0x100
	bl _a04D44C
	cmp	r0, #0
	beq _a005B38
	sub	r4, r4, #1
	cmp	r4, #0
	bgt _a005B04
	cmp	fp, #0
	beq _a005AAC
	add	r0, r5, r5, lsl #2
	add	r0, r0, r5, lsl #3
	sub	r2, sl, #4
	mov	r1, r6
	add	r4, r7, r0, lsl #2
	mov	r0, r4
	bl _a04D528
	mov	r0, #0
	mov	r1, r8
	str	r0, [sp, #20]
	str	r0, [sp, #12]
	str	r0, [sp, #16]
	str	r0, [sp, #24]
	str	r0, [sp, #28]
	add	r0, r4, #16
	str	r0, [sp, #4]
	add	r0, r4, #27
	str	r0, [sp, #8]
	add	r0, r4, #38	@ 0x26
	str	r0, [sp, #32]
	mov	r0, sp
	str	r4, [sp]
	bl _a0057A4
	cmp	r0, #0
	str	r0, [r4, #48]	@ 0x30
	/* 5B9C: bleq	0x55a0 */
	.word 0x0BFFFE7F
	add	r0, r5, #1
	sxth	r5, r0
	cmp	r5, #100	@ 0x64
	cmplt	r5, r9
	blt _a005AAC
	ldr	r0, [sp, #36]	@ 0x24
	bl _a04B6FC
	cmp	r5, #0
	mvnle	r5, #3
	ble _a005C4C
	ldr	r3, [pc, #804]	@ 0x5ef4
	mov	r2, #52	@ 0x34
	mov	r1, r5
	mov	r0, r7
	/* 5BD8: blx	0x53ea6 */
	.word 0xFB0138B1
	ldr	r0, [sp, #40]	@ 0x28
	movw	r1, #5200	@ 0x1450
	/* 5BE4: blx	0x5419c */
	.word 0xFA01396C
	mov	r8, #0
	ldr	r1, [sp, #40]	@ 0x28
	add	r0, r8, r8, lsl #2
	add	r0, r0, r8, lsl #3
	add	r6, r7, r0, lsl #2
	add	r4, r1, r0, lsl #2
	ldm	r6, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	add	r1, r6, #16
	add	r0, r4, #16
	mov	r2, #11
	bl _a0541EC
	add	r1, r6, #27
	add	r0, r4, #27
	mov	r2, #11
	bl _a05405C
	add	r1, r6, #38	@ 0x26
	add	r0, r4, #38	@ 0x26
	mov	r2, #9
	bl _a05405C
	ldr	r0, [r6, #48]	@ 0x30
	add	r8, r8, #1
	cmp	r8, r5
	str	r0, [r4, #48]	@ 0x30
	blt _a005BEC
	bl _a032ADC
	mov	r0, #0
	bl _a025CF4
	mov	r0, r5
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_005C64 @ 0x005C64 (12 B) ---- */
	.section .t005C64,"ax",%progbits
	.global _f005C64
_f005C64:
	ldr	r0, [pc, #-1276]	@ 0x5770
	ldr	r0, [r0, #28]
	bx	lr

/* ---- f_005C70 @ 0x005C70 (60 B) ---- */
	.section .t005C70,"ax",%progbits
	.global _f005C70
_f005C70:
	push	{r4, lr}
	mov	r0, #0
	ldr	r4, [pc, #-1296]	@ 0x5770
	str	r0, [r4, #36]	@ 0x24
	str	r0, [r4, #60]	@ 0x3c
	str	r0, [r4, #64]	@ 0x40
	mov	r0, #10
	bl _a0514D4
	bl _a005C64
	cmp	r0, #0
	bne _a005C88
	ldr	r0, [r4, #4]
	add	r0, r0, #1
	str	r0, [r4, #4]
	pop	{r4, pc}

/* ---- f_005CAC @ 0x005CAC (232 B) ---- */
	.section .t005CAC,"ax",%progbits
	.global _f005CAC
_f005CAC:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r1
	sub	sp, sp, #132	@ 0x84
	mov	r8, r0
	mov	r5, r3
	mov	r9, r2
	mov	r1, #128	@ 0x80
	mov	r0, sp
	/* 5CCC: blx	0x5419c */
	.word 0xFA013932
	cmp	r8, #0
	cmpne	r7, #0
	beq _a005CF4
	cmp	r5, #1
	subeq	r6, pc, #760	@ 0x2f8
	beq _a005D00
	cmp	r5, #2
	subeq	r6, pc, #752	@ 0x2f0
	beq _a005D00
	mvn	r0, #3
	add	sp, sp, #132	@ 0x84
	pop	{r4, r5, r6, r7, r8, r9, pc}
	bl _a004094
	cmp	r0, #0
	mvneq	r0, #0
	beq _a005CF8
	bl _a005C64
	cmp	r0, #8
	bne _a005D44
	bl _a005C70
	mov	r4, #0
	bl _a005C64
	cmp	r0, #0
	beq _a005D44
	mov	r0, #10
	bl _a0514D4
	add	r4, r4, #1
	cmp	r4, #10
	blt _a005D24
	mov	r1, r6
	mov	r0, sp
	/* 5D4C: blx	0x53fb8 */
	.word 0xFA013899
	sub	r1, pc, #832	@ 0x340
	mov	r0, sp
	bl _a054038
	mov	r1, r8
	mov	r0, sp
	bl _a054038
	mov	r0, sp
	bl _a042D64
	cmp	r0, #0
	mvnne	r0, #5
	bne _a005CF8
	mov	r2, r5
	mov	r1, r9
	mov	r0, r7
	bl _a005A44
	add	sp, sp, #132	@ 0x84
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_005D94 @ 0x005D94 (36 B) ---- */
	.section .t005D94,"ax",%progbits
	.global _f005D94
_f005D94:
	and	r2, r0, #63	@ 0x3f
	ldr	r0, [pc, #344]	@ 0x5ef8
	and	r1, r1, #127	@ 0x7f
	strb	r2, [r0, #1]
	strb	r1, [r0]
	sub	r0, r0, #2
	mov	r1, #1
	ldr	r0, [r0, #24]
	b _a04FF80

/* ---- f_005DB8 @ 0x005DB8 (12 B) ---- */
	.section .t005DB8,"ax",%progbits
	.global _f005DB8
_f005DB8:
	ldr	r0, [pc, #-1616]	@ 0x5770
	ldr	r0, [r0, #40]	@ 0x28
	bx	lr

/* ---- f_005DC4 @ 0x005DC4 (16 B) ---- */
	.section .t005DC4,"ax",%progbits
	.global _f005DC4
_f005DC4:
	ldr	r1, [pc, #-1628]	@ 0x5770
	mov	r0, #0
	str	r0, [r1, #40]	@ 0x28
	bx	lr

/* ---- f_005DD4 @ 0x005DD4 (328 B) ---- */
	.section .t005DD4,"ax",%progbits
	.global _f005DD4
_f005DD4:
	push	{r4, r5, r6, r7, lr}
	cmp	r0, #0
	ldr	r5, [pc, #-1652]	@ 0x5770
	mov	r4, r1
	cmpne	r4, #0
	mov	r6, r2
	cmpne	r6, #16
	sub	sp, sp, #28
	mov	r7, r3
	bcs _a005EE0
	ldr	r1, [pc, #248]	@ 0x5efc
	mov	ip, #0
	mov	r2, #16
	str	ip, [r1, #160]	@ 0xa0
	str	ip, [r1, #164]	@ 0xa4
	str	ip, [r1, #168]	@ 0xa8
	str	ip, [r1, #172]	@ 0xac
	str	ip, [r1, #176]	@ 0xb0
	str	ip, [r1, #180]	@ 0xb4
	str	ip, [r1, #184]	@ 0xb8
	str	ip, [r1, #188]	@ 0xbc
	str	ip, [r1, #192]	@ 0xc0
	str	ip, [r1, #196]	@ 0xc4
	str	ip, [r1, #200]	@ 0xc8
	str	ip, [r1, #204]	@ 0xcc
	str	ip, [r1, #208]	@ 0xd0
	mov	r1, r0
	ldr	r0, [pc, #184]	@ 0x5f00
	bl _a05405C
	ldrb	r0, [r4, #4]
	add	ip, sp, #8
	ldrb	r1, [r4, #5]
	ldrb	r2, [r4, #6]
	ldrb	r3, [r4, #7]
	stm	ip, {r0, r1, r2, r3}
	ldrb	r1, [r4, #3]
	ldrb	r0, [r4, #2]
	strd	r0, [sp]
	add	r1, pc, #144	@ 0x90
	ldrb	r3, [r4, #1]
	ldrb	r2, [r4]
	ldr	r4, [pc, #128]	@ 0x5f00
	add	r0, r4, #16
	/* 5E80: blx	0x538e4 */
	.word 0xFA013697
	ldr	r1, [pc, #140]	@ 0x5f18
	add	r0, r6, r6, lsl #2
	mov	r2, #10
	add	r1, r1, r0, lsl #1
	add	r0, r4, #27
	bl _a04D528
	strb	r7, [r5, #1]
	mov	r0, #1
	str	r0, [r5, #32]
	bl _a005DC4
	ldr	r0, [r5, #24]
	mov	r1, #2
	bl _a04FF80
	cmp	r0, #0
	bne _a005EE0
	mov	r0, #10
	bl _a0514D4
	bl _a005C64
	cmp	r0, #2
	beq _a005EE0
	ldr	r0, [r5, #40]	@ 0x28
	cmp	r0, #0
	beq _a005EC0
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, pc}
	andscs	sp, r4, ip, asr #8
	addcs	r0, r0, r2, lsl r1
	addcs	ip, r7, r0, lsr #4
	addcs	ip, r7, r0, asr #5
	/* 5F04: @ <UNDEFINED> instruction: 0x63256325 */
	.word 0x63256325
	strbcs	r2, [r3, #-1326]!	@ 0xfffffad2
	/* 5F0C: cdpcs	5, 6, cr2, cr3, cr3, {3} */
	.word 0x2E632563
	/* 5F10: @ <UNDEFINED> instruction: 0x63256325 */
	.word 0x63256325
	andeq	r6, r0, r5, lsr #6
	andscs	r4, r6, r0, lsr #32

/* ---- f_005F1C @ 0x005F1C (52 B) ---- */
	.section .t005F1C,"ax",%progbits
	.global _f005F1C
_f005F1C:
	push	{r4, lr}
	mov	r0, #0
	ldr	r4, [pc, #-1980]	@ 0x5770
	str	r0, [r4, #32]
	mov	r0, #10
	bl _a0514D4
	bl _a005C64
	cmp	r0, #0
	bne _a005F2C
	ldr	r0, [r4, #4]
	add	r0, r0, #1
	str	r0, [r4, #4]
	pop	{r4, pc}

/* ---- f_005F50 @ 0x005F50 (112 B) ---- */
	.section .t005F50,"ax",%progbits
	.global _f005F50
_f005F50:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r1, r0
	ldr	r0, [pc, #1748]	@ 0x6638
	mov	r2, #16
	bl _a05405C
	ldr	r4, [pc, #-2048]	@ 0x5770
	mov	r0, #1
	strb	r5, [r4, #1]
	str	r0, [r4, #36]	@ 0x24
	bl _a005DC4
	ldr	r0, [r4, #24]
	mov	r1, #4
	bl _a04FF80
	cmp	r0, #0
	bne _a005FB0
	mov	r0, #10
	bl _a0514D4
	bl _a005C64
	cmp	r0, #4
	beq _a005FB0
	ldr	r0, [r4, #40]	@ 0x28
	cmp	r0, #0
	beq _a005F90
	ldr	r0, [r4, #4]
	add	r0, r0, #1
	str	r0, [r4, #4]
	pop	{r4, r5, r6, pc}

/* ---- f_005FC0 @ 0x005FC0 (64 B) ---- */
	.section .t005FC0,"ax",%progbits
	.global _f005FC0
_f005FC0:
	push	{r4, lr}
	mov	r0, #1
	ldr	r4, [pc, #-2144]	@ 0x5770
	str	r0, [r4, #36]	@ 0x24
	mov	r0, #10
	bl _a0514D4
	bl _a005C64
	cmp	r0, #4
	beq _a005FF0
	bl _a005C64
	cmp	r0, #0
	bne _a005FD0
	ldr	r0, [r4, #4]
	add	r0, r0, #1
	str	r0, [r4, #4]
	pop	{r4, pc}

/* ---- f_006000 @ 0x006000 (64 B) ---- */
	.section .t006000,"ax",%progbits
	.global _f006000
_f006000:
	push	{r4, lr}
	mov	r0, #2
	ldr	r4, [pc, #-2208]	@ 0x5770
	str	r0, [r4, #36]	@ 0x24
	mov	r0, #10
	bl _a0514D4
	bl _a005C64
	cmp	r0, #8
	beq _a006030
	bl _a005C64
	cmp	r0, #0
	bne _a006010
	ldr	r0, [r4, #4]
	add	r0, r0, #1
	str	r0, [r4, #4]
	pop	{r4, pc}

/* ---- f_006040 @ 0x006040 (64 B) ---- */
	.section .t006040,"ax",%progbits
	.global _f006040
_f006040:
	push	{r4, lr}
	mov	r0, #3
	ldr	r4, [pc, #-2272]	@ 0x5770
	str	r0, [r4, #36]	@ 0x24
	mov	r0, #10
	bl _a0514D4
	bl _a005C64
	cmp	r0, #4
	beq _a006070
	bl _a005C64
	cmp	r0, #0
	bne _a006050
	ldr	r0, [r4, #4]
	add	r0, r0, #1
	str	r0, [r4, #4]
	pop	{r4, pc}

/* ---- f_006080 @ 0x006080 (64 B) ---- */
	.section .t006080,"ax",%progbits
	.global _f006080
_f006080:
	push	{r4, lr}
	mov	r0, #4
	ldr	r4, [pc, #-2336]	@ 0x5770
	str	r0, [r4, #36]	@ 0x24
	mov	r0, #10
	bl _a0514D4
	bl _a005C64
	cmp	r0, #4
	beq _a0060B0
	bl _a005C64
	cmp	r0, #0
	bne _a006090
	ldr	r0, [r4, #4]
	add	r0, r0, #1
	str	r0, [r4, #4]
	pop	{r4, pc}

/* ---- f_0060C0 @ 0x0060C0 (144 B) ---- */
	.section .t0060C0,"ax",%progbits
	.global _f0060C0
_f0060C0:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r6, [pc, #-2400]	@ 0x5770
	mov	ip, r1
	ldr	r0, [r6, #52]	@ 0x34
	ldr	r4, [r6, #64]	@ 0x40
	cmp	r4, r0
	movhi	r4, r0
	ldr	r0, [pc, #1364]	@ 0x663c
	umull	r1, r0, r0, r4
	ldr	r1, [pc, #-1732]	@ 0x5a2c
	lsr	r0, r0, #12
	umull	r2, r1, r1, r0
	lsr	r2, r1, #11
	mvn	r1, #224	@ 0xe0
	mul	r1, r2, r1
	add	r0, r0, r1, lsl #4
	ldr	r1, [pc, #-1756]	@ 0x5a30
	umull	r3, r1, r1, r0
	lsr	r3, r1, #5
	sub	r1, r3, r3, lsl #4
	add	r0, r0, r1, lsl #2
	ldr	r1, [pc, #1312]	@ 0x6640
	str	r0, [sp]
	mov	r0, ip
	/* 6124: blx	0x538e4 */
	.word 0xFA0135EE
	ldr	r0, [r6, #52]	@ 0x34
	ldr	r1, [pc, #1296]	@ 0x6644
	umull	r1, r0, r1, r0
	lsr	r1, r0, #5
	mov	r0, r4
	bl _a055148
	cmp	r0, #100	@ 0x64
	movhi	r0, #100	@ 0x64
	strh	r0, [r5]
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_006150 @ 0x006150 (4 B) ---- */
	.section .t006150,"ax",%progbits
	.global _f006150
_f006150:
	ldr	r2, [pc, #-576]	@ 0x5f18

/* ---- f_006154 @ 0x006154 (156 B) ---- */
	.section .t006154,"ax",%progbits
	.global _f006154
_f006154:
	push	{r4, lr}
	sub	sp, sp, #16
	ldr	r0, [r2, #188]	@ 0xbc
	ldr	r1, [r2, #192]	@ 0xc0
	ldr	r2, [r2, #196]	@ 0xc4
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04E07C
	cmp	r0, #0
	ble _a0061E8
	mov	r1, #0
	ldr	r4, [pc, #-2592]	@ 0x5770
	str	r0, [r4, #24]
	ldr	r0, [pc, #-668]	@ 0x5efc
	str	r1, [r0, #160]	@ 0xa0
	str	r1, [r0, #164]	@ 0xa4
	str	r1, [r0, #168]	@ 0xa8
	str	r1, [r0, #172]	@ 0xac
	str	r1, [r0, #176]	@ 0xb0
	str	r1, [r0, #180]	@ 0xb4
	str	r1, [r0, #184]	@ 0xb8
	str	r1, [r0, #188]	@ 0xbc
	str	r1, [r0, #192]	@ 0xc0
	str	r1, [r0, #196]	@ 0xc4
	str	r1, [r0, #200]	@ 0xc8
	str	r1, [r0, #204]	@ 0xcc
	str	r1, [r0, #208]	@ 0xd0
	mov	r0, #0
	ldr	r1, [pc, #1140]	@ 0x6648
	bl _a04F174
	cmp	r0, #0
	ble _a0061E8
	mov	r1, #0
	str	r0, [r4, #16]
	bl _a050700
	add	sp, sp, #16
	pop	{r4, pc}

/* ---- f_0061F0 @ 0x0061F0 (76 B) ---- */
	.section .t0061F0,"ax",%progbits
	.global _f0061F0
_f0061F0:
	push	{r4, r5, r6, lr}
	mov	r4, #0
	ldr	r6, [pc, #1100]	@ 0x664c
	mov	r1, #16000	@ 0x3e80
	add	r0, r4, r4, lsl #1
	rsb	r0, r0, r4, lsl #7
	add	r5, r6, r0, lsl #7
	mov	r0, r5
	/* 6210: blx	0x5419c */
	.word 0xFA0137E1
	mov	r1, #16000	@ 0x3e80
	mov	r0, r5
	bl _a0010E8
	mov	r1, #16000	@ 0x3e80
	mov	r0, r5
	/* 6228: blx	0x5419c */
	.word 0xFA0137DB
	add	r4, r4, #1
	cmp	r4, #16
	bcc _a0061FC
	pop	{r4, r5, r6, pc}

/* ---- f_00623C @ 0x00623C (168 B) ---- */
	.section .t00623C,"ax",%progbits
	.global _f00623C
_f00623C:
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r0
	bl _a004094
	ldr	r4, [pc, #-2788]	@ 0x5770
	cmp	r0, #0
	beq _a0062BC
	cmp	r5, #0
	beq _a0062DC
	cmp	r6, #0
	beq _a0062D0
	ldr	r0, [r4, #48]	@ 0x30
	cmp	r0, #0
	beq _a0062B0
	mov	r1, #16000	@ 0x3e80
	mov	r0, r6
	/* 627C: blx	0x54150 */
	.word 0xFA0137B3
	ldr	r3, [r4, #48]	@ 0x30
	mov	r2, r5
	mov	r1, #1
	mov	r0, r6
	bl _a041C9C
	cmp	r0, #0
	movne	r0, #0
	bne _a0062B8
	bl _a04CBA0
	str	r0, [r4, #8]
	cmn	r0, #14
	beq _a0062DC
	bl _a005580
	mvn	r0, #1
	pop	{r4, r5, r6, pc}
	mvn	r0, #0
	str	r0, [r4, #40]	@ 0x28
	bl _a005580
	mvn	r0, #1
	pop	{r4, r5, r6, pc}
	bl _a005580
	mvn	r0, #0
	pop	{r4, r5, r6, pc}
	mvn	r0, #4
	pop	{r4, r5, r6, pc}

/* ---- f_0062E4 @ 0x0062E4 (76 B) ---- */
	.section .t0062E4,"ax",%progbits
	.global _f0062E4
_f0062E4:
	ldr	r3, [pc, #-2940]	@ 0x5770
	mov	r1, #0
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldr	r0, [r3, #52]	@ 0x34
	ldr	r2, [r3, #60]	@ 0x3c
	sub	r0, r0, r2
	subs	ip, r0, #16000	@ 0x3e80
	sbcs	ip, r1, #0
	movge	r0, #16000	@ 0x3e80
	bge _a006320
	mov	r4, #0
	mov	ip, r4
	subs	r4, r4, r0
	sbcs	r1, ip, r1
	movge	r0, #0
	add	r1, r2, r0
	str	r1, [r3, #60]	@ 0x3c
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_006330 @ 0x006330 (116 B) ---- */
	.section .t006330,"ax",%progbits
	.global _f006330
_f006330:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, [pc, #-3024]	@ 0x5770
	str	r0, [r5, #12]
	ldr	r0, [r5, #48]	@ 0x30
	cmp	r0, #0
	beq _a006384
	bl _a004094
	cmp	r0, #0
	beq _a006390
	ldr	r0, [r5, #48]	@ 0x30
	mov	r2, #0
	add	r1, r4, #92	@ 0x5c
	bl _a042994
	cmp	r0, #0
	beq _a006380
	bl _a04CBA0
	str	r0, [r5, #8]
	bl _a005580
	mvn	r0, #1
	pop	{r4, r5, r6, pc}
	bl _a005580
	mvn	r0, #1
	pop	{r4, r5, r6, pc}
	mvn	r0, #0
	str	r0, [r5, #40]	@ 0x28
	bl _a005580
	mvn	r0, #1
	pop	{r4, r5, r6, pc}

/* ---- f_0063A4 @ 0x0063A4 (44 B) ---- */
	.section .t0063A4,"ax",%progbits
	.global _f0063A4
_f0063A4:
	push	{lr}		@ (str lr, [sp, #-4]!)
	mov	r3, #0
	sub	sp, sp, #12
	mov	r2, #8
	strd	r0, [sp]
	mov	r1, sp
	ldr	r0, [pc, #-3156]	@ 0x5770
	ldr	r0, [r0, #20]
	bl _a0515D0
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_0063D0 @ 0x0063D0 (212 B) ---- */
	.section .t0063D0,"ax",%progbits
	.global _f0063D0
_f0063D0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	ldr	r5, [pc, #-3184]	@ 0x5770
	mov	r0, #0
	ldr	r7, [pc, #612]	@ 0x664c
	mov	r4, r0
	strb	r0, [r5]
	cmp	r6, #2
	bne _a006440
	bl _a0062E4
	mov	r8, r0
	ldrb	r0, [r5]
	add	r1, r0, r0, lsl #1
	rsb	r0, r1, r0, lsl #7
	add	r1, r7, r0, lsl #7
	mov	r0, r8
	bl _a00623C
	cmn	r0, #5
	mov	r1, r0
	beq _a006438
	cmp	r1, #0
	beq _a006440
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	b _a00649C
	mov	r1, #0
	b _a00649C
	ldrb	r0, [r5]
	add	r1, r0, r0, lsl #1
	rsb	r0, r1, r0, lsl #7
	mov	r1, r8
	add	r0, r7, r0, lsl #7
	bl _a001090
	ldrb	r0, [r5]
	add	r1, r0, r0, lsl #1
	rsb	r0, r1, r0, lsl #7
	add	r1, r7, r0, lsl #7
	mov	r0, r6
	bl _a0124E4
	mov	r1, r0
	add	r4, r4, #1
	ldrb	r0, [r5]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r0, #16
	strb	r0, [r5]
	movcs	r0, #0
	strb	r0, [r5]
	cmp	r4, #16
	bcc _a0063EC
	mov	r0, r1
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_0064A4 @ 0x0064A4 (72 B) ---- */
	.section .t0064A4,"ax",%progbits
	.global _f0064A4
_f0064A4:
	push	{r4, lr}
	ldr	r4, [pc, #-3392]	@ 0x5770
	ldr	r0, [r4, #44]	@ 0x2c
	cmp	r0, #0
	/* 64B4: blne	0x41234 */
	.word 0x1B00EB5E
	mov	r0, #0
	str	r0, [r4, #44]	@ 0x2c
	str	r0, [r4, #56]	@ 0x38
	ldr	r0, [pc, #388]	@ 0x6650
	ldrb	r0, [r0]
	cmp	r0, #0
	beq _a0064DC
	ldr	r0, [pc, #372]	@ 0x6650
	bl _a042D64
	pop	{r4, lr}
	mov	r1, #128	@ 0x80
	ldr	r0, [pc, #356]	@ 0x6650
	b _a054194

/* ---- f_0064EC @ 0x0064EC (364 B) ---- */
	.section .t0064EC,"ax",%progbits
	.global _f0064EC
_f0064EC:
	push	{r4, r5, r6, r7, lr}
	mov	r5, #0
	sub	sp, sp, #100	@ 0x64
	mov	r7, r5
	str	r5, [sp, #92]	@ 0x5c
	bl _a004094
	ldr	r6, [pc, #-3484]	@ 0x5770
	cmp	r0, #0
	beq _a006558
	ldr	r0, [r6, #56]	@ 0x38
	bic	r4, r0, #3
	cmp	r4, r0
	addne	r4, r4, #4
	cmp	r4, r0
	bls _a006544
	ldr	r3, [r6, #44]	@ 0x2c
	sub	r1, r4, r0
	mov	r2, #1
	add	r0, sp, #92	@ 0x5c
	bl _a0428C0
	cmp	r0, #0
	mvneq	r5, #1
	ldr	r0, [r6, #44]	@ 0x2c
	bl _a041234
	cmp	r0, #0
	bne _a006628
	b _a006570
	mvn	r0, #0
	str	r0, [r6, #40]	@ 0x28
	bl _a0064A4
	add	sp, sp, #100	@ 0x64
	mvn	r0, #1
	pop	{r4, r5, r6, r7, pc}
	ldr	r0, [pc, #216]	@ 0x6650
	add	r1, pc, #216	@ 0xd8
	bl _a040D00
	cmp	r0, #0
	str	r0, [r6, #44]	@ 0x2c
	beq _a006628
	mov	r2, #0
	mov	r1, r2
	bl _a042994
	cmp	r0, #0
	bne _a006628
	ldr	r3, [r6, #44]	@ 0x2c
	mov	r2, #1
	mov	r1, #92	@ 0x5c
	mov	r0, sp
	bl _a041C9C
	cmp	r0, #0
	beq _a006628
	add	r0, r4, #84	@ 0x54
	str	r0, [sp, #4]
	mov	r2, #0
	str	r4, [sp, #88]	@ 0x58
	mov	r1, r2
	ldr	r0, [r6, #44]	@ 0x2c
	bl _a042994
	cmp	r0, #0
	bne _a006628
	ldr	r3, [r6, #44]	@ 0x2c
	mov	r2, #1
	mov	r1, #92	@ 0x5c
	mov	r0, sp
	bl _a0428C0
	cmp	r0, #0
	beq _a006628
	ldr	r0, [r6, #44]	@ 0x2c
	bl _a041234
	cmp	r0, #0
	ldr	r0, [pc, #68]	@ 0x6650
	str	r7, [r6, #44]	@ 0x2c
	mvnne	r5, #1
	mov	r1, #128	@ 0x80
	str	r7, [r6, #56]	@ 0x38
	/* 6618: blx	0x5419c */
	.word 0xFA0136DF
	add	sp, sp, #100	@ 0x64
	mov	r0, r5
	pop	{r4, r5, r6, r7, pc}
	bl _a0064A4
	add	sp, sp, #100	@ 0x64
	mvn	r0, #1
	pop	{r4, r5, r6, r7, pc}
	addcs	sp, r3, r0, lsr #20
	/* 663C: ldrdne	r4, [r2], #-211	@ 0xffffff2d	@ <UNPREDICTABLE> */
	.word 0x10624DD3
	andscs	r5, r0, r4, lsr sl
	/* 6644: mvnpl	r8, pc, lsl r5 */
	.word 0x51EB851F
	andscs	r4, r6, r0, asr #1
	addcs	sp, r3, r0, asr #21
	addcs	sp, r3, r0, lsr sl
	rsbeq	r2, r2, r2, ror fp

/* ---- f_006658 @ 0x006658 (16 B) ---- */
	.section .t006658,"ax",%progbits
	.global _f006658
_f006658:
	cmp	r0, #0
	cmpne	r1, #0
	mvneq	r0, #0
	bxeq	lr

/* ---- f_006668 @ 0x006668 (112 B) ---- */
	.section .t006668,"ax",%progbits
	.global _f006668
_f006668:
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	bl _a004094
	ldr	r5, [pc, #-3856]	@ 0x5770
	cmp	r0, #0
	beq _a0066C8
	mov	r2, #1
	mov	r1, r4
	mov	r0, r6
	ldr	r3, [r5, #44]	@ 0x2c
	bl _a0428C0
	cmp	r0, #0
	mvneq	r0, #1
	beq _a0066C4
	ldr	r0, [r5, #56]	@ 0x38
	add	r0, r0, r4
	cmp	r0, #-536870912	@ 0xe0000000
	str	r0, [r5, #56]	@ 0x38
	bls _a0066C0
	mov	r0, #0
	str	r0, [r5, #32]
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	mvn	r0, #0
	str	r0, [r5, #40]	@ 0x28
	mvn	r0, #1
	pop	{r4, r5, r6, pc}

/* ---- f_0066D8 @ 0x0066D8 (12 B) ---- */
	.section .t0066D8,"ax",%progbits
	.global _f0066D8
_f0066D8:
	cmp	r0, #0
	mvneq	r0, #0
	bxeq	lr

/* ---- f_0066E4 @ 0x0066E4 (816 B) ---- */
	.section .t0066E4,"ax",%progbits
	.global _f0066E4
_f0066E4:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [r0]
	sub	sp, sp, #92	@ 0x5c
	mov	r5, r1
	cmp	r0, #0
	beq _a006750
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq _a006750
	ldr	r2, [r4, #8]
	cmp	r2, #0
	beq _a006750
	ldrb	r0, [r0]
	cmp	r0, #0
	beq _a006750
	ldrb	r0, [r1]
	cmp	r0, #0
	beq _a006750
	ldrb	r0, [r2]
	cmp	r0, #0
	beq _a006750
	ldr	r7, [pc, #-4052]	@ 0x5770
	ldr	r0, [r7, #44]	@ 0x2c
	cmp	r0, #0
	beq _a00675C
	b _a006964
	mvn	r0, #0
	add	sp, sp, #92	@ 0x5c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	bl _a004094
	cmp	r0, #0
	beq _a00682C
	mov	r6, #0
	mov	r1, #92	@ 0x5c
	mov	r0, sp
	str	r6, [r7, #56]	@ 0x38
	/* 6778: blx	0x5419c */
	.word 0xFA013687
	add	r0, pc, #568	@ 0x238
	cmp	r5, #1
	mov	r8, sp
	ldr	r0, [r0]
	str	r6, [sp, #4]
	str	r0, [sp]
	add	r0, pc, #552	@ 0x228
	ldr	r0, [r0]
	str	r0, [sp, #8]
	add	r0, pc, #548	@ 0x224
	ldr	r0, [r0]
	str	r0, [sp, #12]
	mov	r0, #16
	str	r0, [sp, #16]
	ldrh	r0, [r4, #12]
	strh	r0, [sp, #20]
	ldrh	r0, [r4, #16]
	strh	r0, [sp, #22]
	ldr	r0, [r4, #20]
	str	r0, [sp, #24]
	ldrh	r0, [r4, #24]
	strh	r0, [sp, #34]	@ 0x22
	ldr	r0, [r4, #24]
	ldr	r1, [r4, #16]
	mul	r0, r1, r0
	ubfx	r0, r0, #3, #16
	strh	r0, [sp, #32]
	ldr	r1, [r4, #20]
	mul	r0, r1, r0
	str	r0, [sp, #28]
	add	r0, pc, #472	@ 0x1d8
	ldr	r0, [r0]
	str	r0, [sp, #36]	@ 0x24
	mov	r0, #40	@ 0x28
	str	r0, [sp, #40]	@ 0x28
	add	r0, pc, #460	@ 0x1cc
	ldr	r0, [r0]
	str	r0, [sp, #44]	@ 0x2c
	mov	r0, #32
	str	r0, [sp, #48]	@ 0x30
	beq _a006838
	cmp	r5, #2
	beq _a006880
	b _a00688C
	mvn	r0, #0
	str	r0, [r7, #40]	@ 0x28
	b _a006964
	ldr	r0, [r4, #4]
	/* 683C: blx	0x53ffe */
	.word 0xFB0135EE
	mov	r9, r0
	ldr	r0, [r4, #8]
	/* 6848: blx	0x53ffe */
	.word 0xFB0135EB
	add	r0, r0, r9
	cmp	r0, #31
	bcs _a00688C
	ldr	r1, [r4, #4]
	add	r0, r8, #52	@ 0x34
	/* 6860: blx	0x53fb8 */
	.word 0xFA0135D4
	add	r1, pc, #376	@ 0x178
	add	r0, r8, #52	@ 0x34
	bl _a054038
	ldr	r1, [r4, #8]
	add	r0, r8, #52	@ 0x34
	bl _a054038
	b _a00688C
	ldr	r1, [r4]
	add	r0, r8, #52	@ 0x34
	/* 6888: blx	0x53fb8 */
	.word 0xFA0135CA
	add	r0, pc, #340	@ 0x154
	cmp	r5, #1
	ldr	r0, [r0]
	str	r6, [sp, #88]	@ 0x58
	ldreq	r6, [pc, #332]	@ 0x69f0
	str	r0, [sp, #84]	@ 0x54
	beq _a0068B4
	cmp	r5, #2
	ldreq	r6, [pc, #320]	@ 0x69f4
	bne _a006964
	ldr	r0, [pc, #-620]	@ 0x6650
	mov	r1, #128	@ 0x80
	/* 68BC: blx	0x5419c */
	.word 0xFA013636
	ldr	r0, [pc, #-632]	@ 0x6650
	mov	r1, r6
	/* 68C8: blx	0x53fb8 */
	.word 0xFA0135BA
	ldr	r0, [pc, #-644]	@ 0x6650
	add	r1, pc, #288	@ 0x120
	bl _a054038
	ldr	r0, [pc, #-656]	@ 0x6650
	ldr	r1, [r4]
	bl _a054038
	ldr	r0, [pc, #-668]	@ 0x6650
	add	r1, pc, #268	@ 0x10c
	bl _a054038
	cmp	r5, #2
	bne _a006900
	ldr	r0, [pc, #-688]	@ 0x6650
	bl _a042D64
	ldr	r0, [pc, #-696]	@ 0x6650
	add	r1, pc, #248	@ 0xf8
	bl _a040D00
	cmp	r0, #0
	str	r0, [r7, #44]	@ 0x2c
	bne _a006988
	mov	r0, r6
	bl _a04B130
	str	r0, [r7, #8]
	ldr	r0, [r7, #8]
	cmp	r0, #0
	beq _a006970
	add	r0, pc, #208	@ 0xd0
	bl _a04B130
	str	r0, [r7, #8]
	ldr	r0, [r7, #8]
	cmp	r0, #0
	bne _a0069B0
	mov	r0, r6
	bl _a04B130
	str	r0, [r7, #8]
	ldr	r0, [r7, #8]
	cmp	r0, #0
	bne _a0069B0
	b _a006970
	add	sp, sp, #92	@ 0x5c
	mvn	r0, #1
	pop	{r4, r5, r6, r7, r8, r9, pc}
	ldr	r0, [pc, #-808]	@ 0x6650
	add	r1, pc, #136	@ 0x88
	bl _a040D00
	cmp	r0, #0
	str	r0, [r7, #44]	@ 0x2c
	beq _a0069B0
	mov	r3, r0
	mov	r2, #1
	mov	r1, #92	@ 0x5c
	mov	r0, sp
	bl _a0428C0
	cmp	r0, #0
	movne	r0, #0
	bne _a006754
	bl _a0064A4
	b _a006964
	bl _a04CBA0
	str	r0, [r7, #8]
	b _a006964
	/* 69BC: @ <UNDEFINED> instruction: 0x46464952 */
	.word 0x46464952
	andeq	r0, r0, r0
	ldrbmi	r4, [r6, #-343]	@ 0xfffffea9
	andeq	r0, r0, r0
	rsbscs	r6, r4, r6, ror #26
	andeq	r0, r0, r0
	ldrbpl	r4, [r3], #-2380	@ 0xfffff6b4
	andeq	r0, r0, r0
	strbpl	r4, [sp], #-841	@ 0xfffffcb7
	andeq	r0, r0, r0
	andeq	r0, r0, ip, lsr #32
	/* 69E8: cmnvs	r4, r4, ror #2 */
	.word 0x61746164
	andeq	r0, r0, r0
	/* 69F0: @ <UNDEFINED> instruction: 0x201059f0 */
	.word 0x201059F0
	andscs	r5, r0, r4, lsl #20
	andeq	r0, r0, ip, asr r0
	strbtvc	r7, [r1], -lr, lsr #14
	andeq	r0, r0, r0
	andeq	r6, r0, r7, ror r2
	ldrbmi	r3, [ip], -r9, asr #20
	/* 6A0C: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	andeq	r0, r0, r0, lsr r0

/* ---- f_006A14 @ 0x006A14 (4 B) ---- */
	.section .t006A14,"ax",%progbits
	.global _f006A14
_f006A14:
	sxtb	r0, r0

/* ---- f_006A18 @ 0x006A18 (56 B) ---- */
	.section .t006A18,"ax",%progbits
	.global _f006A18
_f006A18:
	push	{r4, lr}
	mov	r4, #0
	sub	sp, sp, #8
	add	r2, sp, #4
	mov	r1, sp
	bl _a04AAC4
	cmp	r0, #0
	bne _a006A44
	ldrd	r0, [sp]
	orrs	r0, r0, r1
	moveq	r4, #1
	add	sp, sp, #8
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_006A50 @ 0x006A50 (1776 B) ---- */
	.section .t006A50,"ax",%progbits
	.global _f006A50
_f006A50:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, #0
	ldr	r5, [pc, #1736]	@ 0x7128
	sub	sp, sp, #60	@ 0x3c
	str	r4, [r5, #32]
	str	r4, [r5, #36]	@ 0x24
	str	r4, [r5, #28]
	bl _a005DC4
	add	r1, r5, #68	@ 0x44
	mov	r0, #0
	bl _a04E464
	cmp	r0, #0
	str	r0, [r5, #20]
	ble _a006AF8
	mvn	r6, #0
	str	r6, [sp]
	add	r3, sp, #48	@ 0x30
	ldr	r0, [r5, #24]
	mov	r2, #5
	mov	r1, #1
	bl _a051864
	cmp	r0, #0
	bne _a006AF8
	add	r0, r5, #2
	bl _a01246C
	cmp	r0, #0
	bne _a006AF8
	mvn	r9, #6
	ldr	r0, [pc, #1636]	@ 0x712c
	mov	r8, r4
	str	r0, [sp, #56]	@ 0x38
	add	r0, r0, #11
	str	r0, [sp, #52]	@ 0x34
	mvn	r0, #0
	str	r0, [sp]
	add	r3, sp, #48	@ 0x30
	ldr	r0, [r5, #24]
	mov	r2, #5
	movw	r1, #65535	@ 0xffff
	bl _a051864
	cmp	r0, #0
	beq _a006B0C
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #48]	@ 0x30
	cmp	r0, #2
	bne _a006D54
	mov	r6, #2
	str	r6, [r5, #28]
	mov	r4, r8
	str	r8, [r5, #52]	@ 0x34
	bl _a0061F0
	str	r4, [sp, #4]
	mov	r0, #73	@ 0x49
	str	r4, [sp, #8]
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	bl _a006A14
	cmp	r0, #0
	beq _a006B70
	mvn	r0, #1
	str	r0, [r5, #40]	@ 0x28
	str	r4, [r5, #32]
	b _a006FE4
	ldr	r0, [pc, #-3192]	@ 0x5f00
	str	r6, [sp, #20]
	str	r0, [sp, #4]
	ldr	r0, [sp, #56]	@ 0x38
	str	r0, [sp, #8]
	ldr	r0, [sp, #52]	@ 0x34
	str	r0, [sp, #12]
	mov	r0, #1
	str	r0, [sp, #16]
	mov	r0, #16000	@ 0x3e80
	str	r0, [sp, #24]
	mov	r0, #16
	str	r0, [sp, #28]
	add	r0, sp, #4
	ldrb	r1, [r5, #1]
	bl _a0066D8
	cmp	r0, #0
	beq _a006BC8
	mvn	r0, #2
	str	r4, [r5, #32]
	str	r0, [r5, #40]	@ 0x28
	b _a006FE4
	mov	r0, #1
	bl _a0063D0
	cmp	r0, #0
	bne _a006BEC
	mov	r0, #1
	ldr	r1, [pc, #1356]	@ 0x7130
	bl _a012578
	cmp	r0, #0
	beq _a006BF8
	str	r4, [r5, #32]
	str	r9, [r5, #40]	@ 0x28
	b _a006FE4
	ldr	r0, [r5, #32]
	cmp	r0, #0
	beq _a006D04
	ldr	r6, [pc, #-1472]	@ 0x664c
	ldr	r7, [pc, #1316]	@ 0x7134
	mov	r2, #30
	ldr	r0, [r5, #20]
	add	r1, sp, #40	@ 0x28
	bl _a051084
	cmn	r0, #50	@ 0x32
	beq _a006C3C
	cmp	r0, #0
	blt _a006C50
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r0, #1
	bne _a006C50
	b _a006C64
	bl _a004094
	cmp	r0, #0
	bne _a006CF8
	mvn	r0, #0
	b _a006C88
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	str	r9, [r5, #40]	@ 0x28
	b _a006D04
	ldr	r1, [sp, #44]	@ 0x2c
	mov	r0, #16000	@ 0x3e80
	bl _a006658
	cmp	r0, #0
	beq _a006C90
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	mvn	r0, #1
	str	r0, [r5, #40]	@ 0x28
	b _a006D04
	ldr	r0, [sp, #44]	@ 0x2c
	mov	r1, #16000	@ 0x3e80
	bl _a0010E8
	ldrb	r0, [r5]
	add	r1, r0, r0, lsl #1
	rsb	r0, r1, r0, lsl #7
	add	r1, r6, r0, lsl #7
	mov	r0, #1
	bl _a0124E4
	cmp	r0, #0
	bne _a006C50
	ldrb	r0, [r5]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r0, #16
	strb	r0, [r5]
	movcs	r0, #0
	strb	r0, [r5]
	ldr	r0, [r5, #52]	@ 0x34
	add	r0, r0, #16000	@ 0x3e80
	str	r0, [r5, #52]	@ 0x34
	ldrb	r1, [r5, #1]
	cmp	r1, #2
	bne _a006CF8
	cmp	r0, r7
	bcs _a006D04
	ldr	r0, [r5, #32]
	cmp	r0, #0
	bne _a006C0C
	bl _a0125D8
	cmp	r0, #0
	beq _a006D1C
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	bl _a0064EC
	cmp	r0, #0
	beq _a006D34
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	mov	r2, #0
	ldr	r0, [r5, #20]
	add	r1, sp, #40	@ 0x28
	bl _a051084
	cmp	r0, #0
	bge _a006D34
	bl _a0061F0
	str	r4, [r5, #32]
	ldr	r0, [sp, #48]	@ 0x30
	cmp	r0, #4
	bne _a006FE4
	mov	r6, #4
	str	r6, [r5, #28]
	mov	r4, #0
	str	r8, [r5, #60]	@ 0x3c
	str	r8, [r5, #64]	@ 0x40
	ldr	r0, [pc, #-1860]	@ 0x6638
	str	r8, [sp, #8]
	str	r8, [sp, #12]
	str	r8, [sp, #16]
	str	r8, [sp, #24]
	str	r8, [sp, #20]
	str	r8, [sp, #28]
	str	r8, [sp, #32]
	str	r0, [sp, #4]
	add	r0, sp, #4
	str	r8, [sp, #36]	@ 0x24
	ldrb	r1, [r5, #1]
	bl _a0057A4
	cmp	r0, #0
	mvnne	r0, #3
	bne _a006BC0
	ldr	r0, [sp, #32]
	str	r0, [r5, #52]	@ 0x34
	ldr	r0, [r5, #36]	@ 0x24
	cmp	r0, #0
	beq _a006FA8
	mov	sl, #8
	ldr	r7, [pc, #-1928]	@ 0x664c
	ldr	fp, [pc, #860]	@ 0x7134
	mov	r0, #2
	bl _a0063D0
	cmp	r0, #0
	beq _a006DF8
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	str	r9, [r5, #40]	@ 0x28
	b _a006FA8
	ldr	r1, [pc, #816]	@ 0x7130
	mov	r0, #2
	bl _a012578
	cmp	r0, #0
	bne _a006DE4
	mov	r0, #1
	str	r0, [r5, #36]	@ 0x24
	mov	r0, #4
	str	r0, [r5, #28]
	b _a006E44
	cmp	r0, #2
	beq _a006E74
	ldr	r1, [r6, #28]
	cmp	r1, #8
	beq _a006E88
	cmp	r0, #3
	beq _a006ED0
	cmp	r0, #4
	beq _a006F30
	ldr	r0, [r5, #20]
	mov	r2, #30
	add	r1, sp, #40	@ 0x28
	bl _a051084
	movs	r6, r0
	bpl _a007024
	bl _a004094
	cmp	r0, #0
	beq _a006FEC
	cmn	r6, #50	@ 0x32
	beq _a006FFC
	b _a00701C
	bl _a0125D8
	mov	r0, #1
	str	sl, [r6, #28]
	bl _a0514D4
	b _a007118
	ldr	r0, [r6, #20]
	mov	r2, #0
	add	r1, sp, #40	@ 0x28
	bl _a051084
	cmp	r0, #0
	bge _a006E88
	bl _a0061F0
	ldr	r0, [r6, #64]	@ 0x40
	bl _a006330
	cmp	r0, #0
	beq _a006EC4
	mvn	r0, #2
	str	r0, [r5, #40]	@ 0x28
	str	r8, [r5, #36]	@ 0x24
	b _a006FA8
	ldr	r0, [r6, #64]	@ 0x40
	str	r0, [r6, #60]	@ 0x3c
	b _a006F28
	bl _a0125D8
	mov	r0, #32
	str	r0, [r5, #28]
	mov	r2, #0
	ldr	r0, [r5, #20]
	add	r1, sp, #40	@ 0x28
	bl _a051084
	cmp	r0, #0
	bge _a006EDC
	bl _a0061F0
	ldr	r1, [r5, #64]	@ 0x40
	ldr	r0, [pc, #564]	@ 0x7138
	add	r0, r0, r1
	ldr	r1, [r5, #52]	@ 0x34
	cmp	r1, r0
	subls	r0, r1, #16000	@ 0x3e80
	str	r0, [r5, #64]	@ 0x40
	bl _a006330
	cmp	r0, #0
	bne _a006EB4
	ldr	r0, [r5, #64]	@ 0x40
	str	r0, [r5, #60]	@ 0x3c
	mov	r4, #0
	b _a006F9C
	bl _a0125D8
	mov	r0, #16
	str	r0, [r5, #28]
	mov	r2, #0
	ldr	r0, [r5, #20]
	add	r1, sp, #40	@ 0x28
	bl _a051084
	cmp	r0, #0
	bge _a006F3C
	bl _a0061F0
	ldr	r0, [r5, #64]	@ 0x40
	mov	r2, #0
	ldr	r1, [pc, #468]	@ 0x713c
	mov	r3, r2
	adds	r0, r0, r1
	sbc	r1, r8, #0
	subs	r2, r2, r0
	sbcs	r1, r3, r1
	strge	r8, [r5, #64]	@ 0x40
	movge	r0, r8
	strlt	r0, [r5, #64]	@ 0x40
	bl _a006330
	cmp	r0, #0
	bne _a006EB4
	ldr	r0, [r5, #64]	@ 0x40
	mov	r4, #0
	str	r0, [r5, #60]	@ 0x3c
	ldr	r0, [r5, #36]	@ 0x24
	cmp	r0, #0
	bne _a006DD4
	bl _a0125D8
	cmp	r0, #0
	beq _a006FC0
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	bl _a0055A0
	bl _a0061F0
	str	r8, [r5, #36]	@ 0x24
	mov	r2, #0
	ldr	r0, [r5, #20]
	add	r1, sp, #40	@ 0x28
	bl _a051084
	cmp	r0, #0
	bge _a006FCC
	str	r8, [r5, #28]
	b _a006AD4
	mvn	r0, #0
	str	r0, [r5, #40]	@ 0x28
	str	r8, [r5, #36]	@ 0x24
	b _a006FA8
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #8
	bhi _a00701C
	ldr	r0, [r5, #4]
	add	r0, r0, #1
	str	r0, [r5, #4]
	b _a007114
	str	r8, [r5, #36]	@ 0x24
	b _a006FA8
	ldr	r0, [r5, #64]	@ 0x40
	mov	r4, #0
	add	r0, r0, #16000	@ 0x3e80
	str	r0, [r5, #64]	@ 0x40
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r0, #2
	bne _a00701C
	bl _a0062E4
	mov	r6, r0
	ldrb	r0, [r5]
	add	r1, r0, r0, lsl #1
	rsb	r0, r1, r0, lsl #7
	add	r1, r7, r0, lsl #7
	mov	r0, r6
	bl _a00623C
	cmn	r0, #5
	beq _a007078
	cmp	r0, #0
	beq _a00708C
	strd	r8, [r5, #36]	@ 0x24
	b _a006FA8
	ldr	r0, [r5, #64]	@ 0x40
	ldr	r1, [r5, #52]	@ 0x34
	cmp	r0, r1
	bcc _a007114
	b _a00701C
	ldrb	r0, [r5]
	add	r1, r0, r0, lsl #1
	rsb	r0, r1, r0, lsl #7
	mov	r1, r6
	add	r0, r7, r0, lsl #7
	bl _a001090
	ldrb	r0, [r5]
	add	r1, r0, r0, lsl #1
	rsb	r0, r1, r0, lsl #7
	add	r1, r7, r0, lsl #7
	mov	r0, #2
	bl _a0124E4
	cmp	r0, #0
	bne _a007070
	ldrb	r0, [r5]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r0, #16
	strb	r0, [r5]
	movcs	r0, #0
	strb	r0, [r5]
	ldrb	r0, [r5, #1]
	cmp	r0, #2
	bne _a0070F8
	ldr	r0, [r5, #64]	@ 0x40
	cmp	r0, fp
	bcs _a00701C
	ldr	r0, [r5, #52]	@ 0x34
	ldr	r1, [r5, #60]	@ 0x3c
	cmp	r0, r1
	bne _a007114
	ldr	r1, [r5, #64]	@ 0x40
	cmp	r1, r0
	bcs _a00701C
	mov	r6, r5
	ldr	r0, [r6, #36]	@ 0x24
	cmp	r0, #0
	bne _a006E20
	b _a006FA8
	addcs	r0, r0, r0, lsl r1
	/* 712C: ldrdcs	ip, [r7], r0 */
	.word 0x2087C2D0
	andscs	r6, r0, r4, lsr #7
	subseq	lr, r7, r0, lsl #8
	andeq	lr, r4, r0, lsl #4
	/* 713C: @ <UNDEFINED> instruction: 0xfffb1e00 */
	.word 0xFFFB1E00

/* ---- f_007140 @ 0x007140 (168 B) ---- */
	.section .t007140,"ax",%progbits
	.global _f007140
_f007140:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r0
	ldr	r0, [pc, #3584]	@ 0x7f50
	mov	r5, #0
	mov	r2, #1
	ldr	r1, [r0, #12]
	mov	r0, sp
	bl _a0562B8
	ldr	r6, [pc, #3564]	@ 0x7f54
	add	r0, r8, r8, lsl #2
	add	r0, r0, r8, lsl #3
	mov	r2, #1
	mov	r1, r8
	add	r7, r6, r0, lsl #4
	mov	r0, r7
	bl _a05DDEC
	mov	r4, #0
	add	r0, r4, r4, lsl #2
	add	r0, r0, r4, lsl #3
	add	r0, r6, r0, lsl #4
	ldrb	r0, [r0, #128]	@ 0x80
	cmp	r0, #0
	beq _a0071A4
	mov	r5, #1
	b _a0071C0
	add	r4, r4, #1
	cmp	r4, #2
	blt _a007184
	cmp	r5, #0
	bne _a0071C0
	mov	r0, r7
	bl _a05DE08
	mov	r0, sp
	bl _a0562D4
	cmp	r5, #0
	bne _a0071E4
	mov	r0, r8
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r1, #0
	ldr	r2, [pc, #3436]	@ 0x7f50
	b _a03ACF0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_0071E8 @ 0x0071E8 (164 B) ---- */
	.section .t0071E8,"ax",%progbits
	.global _f0071E8
_f0071E8:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #3416]	@ 0x7f50
	mvn	r6, #0
	mov	r2, #1
	ldr	r1, [r0, #12]
	mov	r0, sp
	bl _a0562B8
	ldr	r5, [pc, #3396]	@ 0x7f54
	add	r0, r4, r4, lsl #2
	add	r0, r0, r4, lsl #3
	mov	r2, #0
	mov	r1, r4
	add	r0, r5, r0, lsl #4
	bl _a05DDEC
	mov	r4, #0
	add	r0, r4, r4, lsl #2
	add	r0, r0, r4, lsl #3
	add	r0, r5, r0, lsl #4
	ldrb	r0, [r0, #129]	@ 0x81
	cmp	r0, #0
	beq _a007258
	add	r0, r4, r4, lsl #2
	add	r0, r0, r4, lsl #3
	add	r0, r5, r0, lsl #4
	bl _a05DE08
	mov	r6, r4
	b _a007264
	add	r4, r4, #1
	cmp	r4, #2
	blt _a007228
	mov	r0, sp
	bl _a0562D4
	cmn	r6, #1
	beq _a007288
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, lr}
	mov	r1, #0
	ldr	r2, [pc, #3272]	@ 0x7f50
	b _a03ACF0
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_00728C @ 0x00728C (12 B) ---- */
	.section .t00728C,"ax",%progbits
	.global _f00728C
_f00728C:
	ldrb	r2, [r1, #13]
	cmp	r2, #0
	bxne	lr

/* ---- f_007298 @ 0x007298 (92 B) ---- */
	.section .t007298,"ax",%progbits
	.global _f007298
_f007298:
	push	{r4, lr}
	mov	r4, r0
	ldrb	r2, [r1, #12]
	sub	sp, sp, #16
	strb	r2, [sp, #1]
	mov	r2, #1
	ldrb	r0, [r1, #5]
	ldr	r1, [pc, #3220]	@ 0x7f50
	strb	r0, [sp]
	add	r0, sp, #8
	ldr	r1, [r1, #12]
	bl _a0562B8
	ldr	r1, [pc, #3204]	@ 0x7f54
	add	r0, r4, r4, lsl #2
	add	r0, r0, r4, lsl #3
	add	r0, r1, r0, lsl #4
	mov	r1, sp
	add	r0, r0, #136	@ 0x88
	bl _a0632EC
	add	r0, sp, #8
	bl _a0562D4
	add	sp, sp, #16
	pop	{r4, pc}

/* ---- f_0072F4 @ 0x0072F4 (220 B) ---- */
	.section .t0072F4,"ax",%progbits
	.global _f0072F4
_f0072F4:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	ldr	r2, [pc, #3152]	@ 0x7f58
	ldm	r4!, {r0, r1, r3, ip}
	stmia	r2!, {r0, r1, r3, ip}
	ldm	r4, {r0, r1, r3, ip}
	sub	r4, r4, #16
	stm	r2, {r0, r1, r3, ip}
	mov	r1, r4
	mov	r0, r5
	bl _a00728C
	ldrb	r1, [r4, #12]
	ldr	r6, [pc, #3104]	@ 0x7f50
	strb	r1, [r6, #1]
	ldrb	r0, [r4, #13]
	cmp	r0, #0
	bne _a00738C
	cmp	r1, #83	@ 0x53
	beq _a007350
	cmp	r1, #71	@ 0x47
	beq _a007370
	b _a00738C
	ldrb	r0, [r6]
	mov	r1, #0
	ldr	r2, [pc, #3056]	@ 0x7f50
	eor	r0, r0, #1
	strb	r0, [r6]
	mov	r0, r5
	bl _a03ACF0
	b _a00738C
	ldrb	r0, [r6]
	mov	r1, #0
	ldr	r2, [pc, #3024]	@ 0x7f50
	eor	r0, r0, #4
	strb	r0, [r6]
	mov	r0, r5
	bl _a03ACF0
	ldr	r2, [r6, #4]
	cmp	r2, #0
	beq _a0073A4
	mov	r1, r4
	mov	r0, r5
	blx	r2
	bl _a012614
	cmp	r0, #0
	beq _a0073CC
	ldr	r2, [r6, #8]
	cmp	r2, #0
	beq _a0073CC
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	bx	r2
	pop	{r4, r5, r6, pc}

/* ---- f_0073D0 @ 0x0073D0 (68 B) ---- */
	.section .t0073D0,"ax",%progbits
	.global _f0073D0
_f0073D0:
	push	{r4, r5, r6, lr}
	mov	r4, #0
	ldr	r6, [pc, #2932]	@ 0x7f54
	add	r0, r4, r4, lsl #2
	add	r0, r0, r4, lsl #3
	add	r5, r6, r0, lsl #4
	mov	r0, r5
	ldrb	r0, [r0, #128]	@ 0x80
	cmp	r0, #0
	beq _a007400
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	add	r4, r4, #1
	cmp	r4, #2
	blt _a0073DC
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_007414 @ 0x007414 (92 B) ---- */
	.section .t007414,"ax",%progbits
	.global _f007414
_f007414:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [pc, #2860]	@ 0x7f50
	mov	r2, #1
	ldr	r1, [r0, #12]
	mov	r0, sp
	bl _a0562B8
	bl _a0073D0
	cmp	r0, #0
	beq _a007460
	add	r0, r0, #128	@ 0x80
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [r4]
	mov	r0, sp
	str	r1, [r4, #4]
	bl _a0562D4
	ldrb	r0, [r4]
	pop	{r3, r4, r5, pc}
	mov	r0, sp
	bl _a0562D4
	mov	r0, #0
	pop	{r3, r4, r5, pc}

/* ---- f_007470 @ 0x007470 (140 B) ---- */
	.section .t007470,"ax",%progbits
	.global _f007470
_f007470:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [pc, #2768]	@ 0x7f50
	mov	r2, #1
	ldr	r1, [r0, #12]
	mov	r0, sp
	bl _a0562B8
	bl _a0073D0
	cmp	r0, #0
	beq _a0074EC
	add	r0, r0, #128	@ 0x80
	ldr	r1, [r0]
	ldr	r0, [r0, #4]
	str	r0, [r4, #4]
	str	r1, [r4]
	add	r1, r0, r0, lsl #2
	add	r0, r1, r0, lsl #3
	ldr	r1, [pc, #2712]	@ 0x7f54
	add	r0, r1, r0, lsl #4
	add	r0, r0, #136	@ 0x88
	bl _a063350
	cmp	r0, #0
	beq _a0074EC
	ldr	r1, [r0, #4]
	ldr	r0, [r0]
	str	r0, [r4, #8]
	mov	r0, sp
	str	r1, [r4, #12]
	bl _a0562D4
	mov	r0, #1
	pop	{r3, r4, r5, pc}
	mov	r0, sp
	bl _a0562D4
	mov	r0, #0
	pop	{r3, r4, r5, pc}

/* ---- f_0074FC @ 0x0074FC (8 B) ---- */
	.section .t0074FC,"ax",%progbits
	.global _f0074FC
_f0074FC:
	ldr	r0, [pc, #2636]	@ 0x7f50
	mov	r2, #1

/* ---- f_007504 @ 0x007504 (64 B) ---- */
	.section .t007504,"ax",%progbits
	.global _f007504
_f007504:
	push	{r3, r4, r5, lr}
	ldr	r1, [r0, #12]
	mov	r0, sp
	bl _a0562B8
	ldr	r5, [pc, #2616]	@ 0x7f54
	mov	r4, #0
	add	r0, r4, r4, lsl #2
	add	r0, r0, r4, lsl #3
	add	r0, r5, r0, lsl #4
	bl _a05DE18
	add	r4, r4, #1
	cmp	r4, #2
	blt _a00751C
	mov	r0, sp
	bl _a0562D4
	pop	{r3, r4, r5, pc}

/* ---- f_007544 @ 0x007544 (108 B) ---- */
	.section .t007544,"ax",%progbits
	.global _f007544
_f007544:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #16
	mov	r0, sp
	bl _a007470
	cmp	r0, #0
	beq _a007594
	ldrd	r0, [sp, #8]
	strd	r0, [r4]
	mov	r1, #0
	ldrb	r0, [r4]
	bics	r2, r0, #98	@ 0x62
	movne	r1, #255	@ 0xff
	beq _a00759C
	ldr	r2, [pc, #2508]	@ 0x7f50
	ldrb	r0, [r4, #1]
	ldrb	r2, [r2, #2]
	bl _a00A860
	str	r0, [r4, #4]
	mov	r0, #1
	add	sp, sp, #16
	pop	{r4, pc}
	tst	r0, #34	@ 0x22
	movne	r1, #1
	tst	r0, #64	@ 0x40
	orrne	r1, r1, #2
	b _a00757C

/* ---- f_0075B0 @ 0x0075B0 (92 B) ---- */
	.section .t0075B0,"ax",%progbits
	.global _f0075B0
_f0075B0:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #16
	mov	r0, sp
	bl _a007414
	ldr	r2, [pc, #2436]	@ 0x7f50
	mov	r3, r0
	cmp	r4, #0
	strb	r4, [r2, #3]
	ldrb	r0, [r2]
	ubfx	r1, r0, #1, #1
	orrne	r0, r0, #2
	biceq	r0, r0, #2
	cmp	r1, r4
	strb	r0, [r2]
	cmpne	r3, #0
	beq _a007604
	ldr	r0, [sp, #4]
	ldr	r2, [pc, #2384]	@ 0x7f50
	mov	r1, #0
	bl _a03ACF0
	add	sp, sp, #16
	pop	{r4, pc}

/* ---- f_00760C @ 0x00760C (36 B) ---- */
	.section .t00760C,"ax",%progbits
	.global _f00760C
_f00760C:
	ldr	r2, [pc, #2364]	@ 0x7f50
	ldr	r1, [r2, #16]
	cmp	r1, #64	@ 0x40
	bcs _a00762C
	ldr	r3, [pc, #2360]	@ 0x7f5c
	strb	r0, [r3, r1]
	add	r0, r1, #1
	str	r0, [r2, #16]
	bx	lr

/* ---- f_007630 @ 0x007630 (40 B) ---- */
	.section .t007630,"ax",%progbits
	.global _f007630
_f007630:
	ldr	r1, [pc, #2328]	@ 0x7f50
	ldr	r0, [r1, #16]
	cmp	r0, #0
	ble _a007654
	sub	r0, r0, #1
	ldr	r2, [pc, #2320]	@ 0x7f5c
	str	r0, [r1, #16]
	mov	r1, #0
	strb	r1, [r2, r0]
	bx	lr

/* ---- f_007658 @ 0x007658 (84 B) ---- */
	.section .t007658,"ax",%progbits
	.global _f007658
_f007658:
	ldr	r1, [pc, #2292]	@ 0x7f54
	mov	r0, #0
	str	r0, [r1, #448]	@ 0x1c0
	str	r0, [r1, #452]	@ 0x1c4
	str	r0, [r1, #456]	@ 0x1c8
	str	r0, [r1, #460]	@ 0x1cc
	str	r0, [r1, #464]	@ 0x1d0
	str	r0, [r1, #468]	@ 0x1d4
	str	r0, [r1, #472]	@ 0x1d8
	str	r0, [r1, #476]	@ 0x1dc
	str	r0, [r1, #480]	@ 0x1e0
	str	r0, [r1, #484]	@ 0x1e4
	str	r0, [r1, #488]	@ 0x1e8
	str	r0, [r1, #492]	@ 0x1ec
	str	r0, [r1, #496]	@ 0x1f0
	str	r0, [r1, #500]	@ 0x1f4
	str	r0, [r1, #504]	@ 0x1f8
	str	r0, [r1, #508]	@ 0x1fc
	ldr	r1, [pc, #2216]	@ 0x7f50
	str	r0, [r1, #16]
	bx	lr

/* ---- f_0076AC @ 0x0076AC (20 B) ---- */
	.section .t0076AC,"ax",%progbits
	.global _f0076AC
_f0076AC:
	ldr	r1, [pc, #2204]	@ 0x7f50
	cmp	r0, #11
	movcs	r0, #0
	strb	r0, [r1, #2]
	bx	lr

/* ---- f_0076C0 @ 0x0076C0 (24 B) ---- */
	.section .t0076C0,"ax",%progbits
	.global _f0076C0
_f0076C0:
	push	{r4, lr}
	bl _a0074FC
	ldr	r1, [pc, #2192]	@ 0x7f60
	mov	r0, #0
	strb	r0, [r1, #1]
	pop	{r4, pc}

/* ---- f_0076D8 @ 0x0076D8 (2192 B) ---- */
	.section .t0076D8,"ax",%progbits
	.global _f0076D8
_f0076D8:
	push	{r4, r5, r6, r7, lr}
	mov	r5, r0
	sub	sp, sp, #12
	mov	r0, sp
	bl _a007544
	cmp	r0, #0
	beq _a007F38
	ldrb	r0, [sp, #1]
	ldr	r7, [pc, #2128]	@ 0x7f50
	cmp	r0, #0
	beq _a007F30
	add	r0, r7, #28
	ldrb	r0, [r0, #1]
	cmp	r0, #0
	bne _a007F30
	ldr	r4, [sp, #4]
	mov	r6, #0
	mov	r1, #255	@ 0xff
	mov	r0, r6
	sub	r2, r4, #48	@ 0x30
	cmp	r2, #9
	bhi _a0077B8
	cmp	r2, #10
	and	r6, r4, #255	@ 0xff
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	/* 7740: @ <UNDEFINED> instruction: 0x201077b0 */
	.word 0x201077B0
	andscs	r7, r0, r8, ror #14
	andscs	r7, r0, r0, ror r7
	andscs	r7, r0, r8, ror r7
	andscs	r7, r0, r0, lsl #15
	andscs	r7, r0, r8, lsl #15
	/* 7758: mulscs	r0, r0, r7 */
	.word 0x20107790
	/* 775C: mulscs	r0, r8, r7 */
	.word 0x20107798
	andscs	r7, r0, r0, lsr #15
	andscs	r7, r0, r8, lsr #15
	mov	r1, #0
	b _a007EC8
	mov	r1, #1
	b _a007EC8
	mov	r1, #2
	b _a007EC8
	mov	r1, #3
	b _a007EC8
	mov	r1, #4
	b _a007EC8
	mov	r1, #5
	b _a007EC8
	mov	r1, #6
	b _a007EC8
	mov	r1, #7
	b _a007EC8
	mov	r1, #8
	b _a007EC8
	mov	r1, #9
	b _a007EC8
	sub	r3, r4, #96	@ 0x60
	cmp	r3, #9
	bhi _a0077FC
	cmp	r3, #10
	and	r6, r2, #255	@ 0xff
	ldrcc	pc, [pc, r3, lsl #2]
	b _a007EC0
	/* 77D4: @ <UNDEFINED> instruction: 0x201077b0 */
	.word 0x201077B0
	andscs	r7, r0, r8, ror #14
	andscs	r7, r0, r0, ror r7
	andscs	r7, r0, r8, ror r7
	andscs	r7, r0, r0, lsl #15
	andscs	r7, r0, r8, lsl #15
	/* 77EC: mulscs	r0, r0, r7 */
	.word 0x20107790
	/* 77F0: mulscs	r0, r8, r7 */
	.word 0x20107798
	andscs	r7, r0, r0, lsr #15
	andscs	r7, r0, r8, lsr #15
	sub	r3, r4, #65	@ 0x41
	cmp	r3, #25
	bhi _a007988
	ldrb	ip, [sp]
	bics	r2, ip, #34	@ 0x22
	bne _a007F10
	tst	ip, #34	@ 0x22
	ldrb	ip, [r7, #3]
	mov	r2, #32
	beq _a007830
	cmp	ip, #0
	beq _a007838
	b _a00783C
	cmp	ip, #0
	beq _a00783C
	mov	r2, #0
	add	r2, r2, r4
	cmp	r3, #26
	and	r6, r2, #255	@ 0xff
	ldrcc	pc, [pc, r3, lsl #2]
	b _a007EC0
	andscs	r7, r0, r8, lsl #18
	andscs	r7, r0, r0, ror r9
	andscs	r7, r0, r0, ror #18
	andscs	r7, r0, r8, lsl r9
	andscs	r7, r0, r8, asr #17
	andscs	r7, r0, r0, lsr #18
	andscs	r7, r0, r8, lsr #18
	andscs	r7, r0, r0, lsr r9
	/* 7870: @ <UNDEFINED> instruction: 0x201078f0 */
	.word 0x201078F0
	andscs	r7, r0, r8, lsr r9
	andscs	r7, r0, r0, asr #18
	andscs	r7, r0, r8, asr #18
	andscs	r7, r0, r0, lsl #19
	andscs	r7, r0, r8, ror r9
	/* 7888: @ <UNDEFINED> instruction: 0x201078f8 */
	.word 0x201078F8
	andscs	r7, r0, r0, lsl #18
	/* 7890: @ <UNDEFINED> instruction: 0x201078b8 */
	.word 0x201078B8
	/* 7894: @ <UNDEFINED> instruction: 0x201078d0 */
	.word 0x201078D0
	andscs	r7, r0, r0, lsl r9
	/* 789C: @ <UNDEFINED> instruction: 0x201078d8 */
	.word 0x201078D8
	andscs	r7, r0, r8, ror #17
	andscs	r7, r0, r8, ror #18
	andscs	r7, r0, r0, asr #17
	andscs	r7, r0, r8, asr r9
	andscs	r7, r0, r0, ror #17
	andscs	r7, r0, r0, asr r9
	mov	r1, #11
	b _a007EC8
	mov	r1, #12
	b _a007EC8
	mov	r1, #13
	b _a007EC8
	mov	r1, #14
	b _a007EC8
	mov	r1, #15
	b _a007EC8
	mov	r1, #16
	b _a007EC8
	mov	r1, #17
	b _a007EC8
	mov	r1, #18
	b _a007EC8
	mov	r1, #19
	b _a007EC8
	mov	r1, #20
	b _a007EC8
	mov	r1, #22
	b _a007EC8
	mov	r1, #23
	b _a007EC8
	mov	r1, #24
	b _a007EC8
	mov	r1, #25
	b _a007EC8
	mov	r1, #26
	b _a007EC8
	mov	r1, #27
	b _a007EC8
	mov	r1, #28
	b _a007EC8
	mov	r1, #29
	b _a007EC8
	mov	r1, #30
	b _a007EC8
	mov	r1, #33	@ 0x21
	b _a007EC8
	mov	r1, #34	@ 0x22
	b _a007EC8
	mov	r1, #35	@ 0x23
	b _a007EC8
	mov	r1, #36	@ 0x24
	b _a007EC8
	mov	r1, #37	@ 0x25
	b _a007EC8
	mov	r1, #38	@ 0x26
	b _a007EC8
	mov	r1, #39	@ 0x27
	b _a007EC8
	cmp	r4, #27
	moveq	r1, #42	@ 0x2a
	beq _a007EC8
	cmp	r4, #37	@ 0x25
	moveq	r1, #43	@ 0x2b
	beq _a007EC8
	cmp	r4, #32
	moveq	r1, #44	@ 0x2c
	beq _a007EC8
	cmp	r4, #39	@ 0x27
	moveq	r1, #45	@ 0x2d
	beq _a007EC8
	cmp	r4, #13
	cmpne	r4, #216	@ 0xd8
	moveq	r1, #46	@ 0x2e
	beq _a007EC8
	cmp	r4, #8
	moveq	r1, #10
	beq _a007EC8
	cmp	r5, #0
	cmpne	r5, #1
	cmpne	r5, #2
	moveq	r0, #1
	beq _a007A34
	cmp	r5, #3
	cmpne	r5, #4
	moveq	r0, #1
	beq _a007B48
	cmp	r5, #5
	cmpne	r5, #6
	cmpne	r5, #7
	moveq	r0, #1
	beq _a007C30
	cmp	r5, #8
	cmpne	r5, #9
	moveq	r0, #1
	beq _a007D2C
	cmp	r5, #10
	cmpne	r5, #11
	cmpne	r5, #12
	moveq	r0, #1
	beq _a007DF4
	b _a007F30
	cmp	r4, #188	@ 0xbc
	beq _a007970
	bgt _a007AC8
	cmp	r4, #179	@ 0xb3
	beq _a0078C8
	bgt _a007A98
	cmp	r4, #110	@ 0x6e
	beq _a007978
	bgt _a007A7C
	cmp	r4, #20
	beq _a007B38
	cmp	r4, #106	@ 0x6a
	beq _a007920
	cmp	r4, #107	@ 0x6b
	beq _a007B28
	cmp	r4, #109	@ 0x6d
	beq _a007908
	b _a007F30
	cmp	r4, #111	@ 0x6f
	beq _a007918
	cmp	r4, #177	@ 0xb1
	beq _a0078B8
	cmp	r4, #178	@ 0xb2
	beq _a0078C0
	b _a007F30
	sub	r2, r4, #180	@ 0xb4
	cmp	r2, #8
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	/* 7AA8: @ <UNDEFINED> instruction: 0x201078d0 */
	.word 0x201078D0
	/* 7AAC: @ <UNDEFINED> instruction: 0x201078d8 */
	.word 0x201078D8
	andscs	r7, r0, r0, ror #17
	andscs	r7, r0, r8, ror #17
	/* 7AB8: @ <UNDEFINED> instruction: 0x201078f0 */
	.word 0x201078F0
	/* 7ABC: @ <UNDEFINED> instruction: 0x201078f8 */
	.word 0x201078F8
	andscs	r7, r0, r0, asr #22
	andscs	r7, r0, r8, lsr #22
	sub	r2, r4, #189	@ 0xbd
	cmp	r2, #20
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	andscs	r7, r0, r8, lsl #18
	andscs	r7, r0, r8, ror r9
	andscs	r7, r0, r8, lsl r9
	andscs	r7, r0, r0, lsr fp
	andscs	r7, r0, r0, lsr #18
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r8, lsr #18
	andscs	r7, r0, r0, lsl r9
	andscs	r7, r0, r0, lsr r9
	andscs	r7, r0, r8, lsr r9
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r8, asr r9
	andscs	r7, r0, r0, ror #18
	andscs	r7, r0, r0, asr r9
	andscs	r7, r0, r8, asr #18
	andscs	r7, r0, r0, lsr fp
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #18
	andscs	r7, r0, r8, ror #18
	andscs	r7, r0, r8, lsr fp
	mov	r1, #21
	b _a007EC8
	mov	r1, #31
	b _a007EC8
	mov	r1, #32
	b _a007EC8
	mov	r1, #40	@ 0x28
	b _a007EC8
	cmp	r4, #188	@ 0xbc
	beq _a007970
	bgt _a007BD0
	cmp	r4, #180	@ 0xb4
	beq _a0078D0
	bgt _a007BA4
	cmp	r4, #111	@ 0x6f
	beq _a007918
	bgt _a007B88
	cmp	r4, #107	@ 0x6b
	beq _a007B28
	cmp	r4, #109	@ 0x6d
	beq _a007908
	cmp	r4, #110	@ 0x6e
	beq _a007978
	b _a007F30
	cmp	r4, #177	@ 0xb1
	beq _a0078B8
	cmp	r4, #178	@ 0xb2
	beq _a0078C0
	cmp	r4, #179	@ 0xb3
	beq _a0078C8
	b _a007F30
	sub	r2, r4, #181	@ 0xb5
	cmp	r2, #7
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	/* 7BB4: @ <UNDEFINED> instruction: 0x201078d8 */
	.word 0x201078D8
	andscs	r7, r0, r0, ror #17
	andscs	r7, r0, r8, ror #17
	/* 7BC0: @ <UNDEFINED> instruction: 0x201078f0 */
	.word 0x201078F0
	/* 7BC4: @ <UNDEFINED> instruction: 0x201078f8 */
	.word 0x201078F8
	andscs	r7, r0, r0, asr #22
	andscs	r7, r0, r8, lsr #22
	sub	r2, r4, #189	@ 0xbd
	cmp	r2, #20
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	andscs	r7, r0, r8, lsl #18
	andscs	r7, r0, r8, ror r9
	andscs	r7, r0, r8, lsl r9
	andscs	r7, r0, r0, lsr fp
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, lsl #19
	andscs	r7, r0, r8, lsr #18
	andscs	r7, r0, r0, lsl r9
	andscs	r7, r0, r0, lsr r9
	andscs	r7, r0, r8, lsr r9
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r8, asr r9
	andscs	r7, r0, r0, ror #18
	andscs	r7, r0, r0, asr r9
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, lsr fp
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #18
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r8, lsr fp
	cmp	r4, #188	@ 0xbc
	beq _a007970
	bgt _a007CCC
	cmp	r4, #179	@ 0xb3
	beq _a0078C8
	bgt _a007C9C
	cmp	r4, #110	@ 0x6e
	beq _a007978
	bgt _a007C78
	cmp	r4, #20
	beq _a007B38
	cmp	r4, #106	@ 0x6a
	beq _a007920
	cmp	r4, #107	@ 0x6b
	beq _a007B28
	cmp	r4, #109	@ 0x6d
	beq _a007908
	b _a007F30
	cmp	r4, #111	@ 0x6f
	beq _a007918
	cmp	r4, #121	@ 0x79
	beq _a007900
	cmp	r4, #177	@ 0xb1
	beq _a0078B8
	cmp	r4, #178	@ 0xb2
	beq _a0078C0
	b _a007F30
	sub	r2, r4, #180	@ 0xb4
	cmp	r2, #8
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	/* 7CAC: @ <UNDEFINED> instruction: 0x201078d0 */
	.word 0x201078D0
	/* 7CB0: @ <UNDEFINED> instruction: 0x201078d8 */
	.word 0x201078D8
	andscs	r7, r0, r0, ror #17
	andscs	r7, r0, r8, ror #17
	/* 7CBC: @ <UNDEFINED> instruction: 0x201078f0 */
	.word 0x201078F0
	/* 7CC0: @ <UNDEFINED> instruction: 0x201078f8 */
	.word 0x201078F8
	andscs	r7, r0, r0, asr #22
	andscs	r7, r0, r8, lsr #22
	sub	r2, r4, #189	@ 0xbd
	cmp	r2, #20
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	andscs	r7, r0, r8, lsl #18
	andscs	r7, r0, r8, ror r9
	andscs	r7, r0, r8, lsl r9
	andscs	r7, r0, r0, lsr fp
	andscs	r7, r0, r0, lsr #18
	andscs	r7, r0, r0, lsl #19
	andscs	r7, r0, r8, lsr #18
	andscs	r7, r0, r0, lsl r9
	andscs	r7, r0, r0, lsr r9
	andscs	r7, r0, r8, lsr r9
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r8, asr r9
	andscs	r7, r0, r0, ror #18
	andscs	r7, r0, r0, asr r9
	andscs	r7, r0, r8, asr #18
	andscs	r7, r0, r0, lsr fp
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #18
	andscs	r7, r0, r8, ror #18
	andscs	r7, r0, r8, lsr fp
	cmp	r4, #182	@ 0xb6
	beq _a0078E0
	bgt _a007DA4
	cmp	r4, #114	@ 0x72
	beq _a007958
	bgt _a007D70
	sub	r2, r4, #107	@ 0x6b
	cmp	r2, #7
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	andscs	r7, r0, r8, lsr #22
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r8, lsl #18
	andscs	r7, r0, r8, ror r9
	andscs	r7, r0, r8, lsl r9
	andscs	r7, r0, r8, lsr fp
	andscs	r7, r0, r0, asr r9
	cmp	r4, #178	@ 0xb2
	beq _a0078C0
	bgt _a007D90
	cmp	r4, #121	@ 0x79
	beq _a007900
	cmp	r4, #177	@ 0xb1
	beq _a0078B8
	b _a007F30
	cmp	r4, #179	@ 0xb3
	beq _a0078C8
	cmp	r4, #180	@ 0xb4
	beq _a0078D0
	b _a007F30
	sub	r2, r4, #183	@ 0xb7
	cmp	r2, #16
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	andscs	r7, r0, r8, ror #17
	/* 7DB8: @ <UNDEFINED> instruction: 0x201078f0 */
	.word 0x201078F0
	/* 7DBC: @ <UNDEFINED> instruction: 0x201078f8 */
	.word 0x201078F8
	andscs	r7, r0, r0, asr #22
	andscs	r7, r0, r8, lsr #22
	andscs	r7, r0, r0, ror r9
	andscs	r7, r0, r8, lsl #18
	andscs	r7, r0, r8, ror r9
	andscs	r7, r0, r8, lsl r9
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, lsl #19
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, lsl r9
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r8, lsr r9
	cmp	r4, #187	@ 0xbb
	beq _a007B28
	bgt _a007E64
	cmp	r4, #180	@ 0xb4
	beq _a0078D0
	bgt _a007E40
	cmp	r4, #109	@ 0x6d
	beq _a007908
	bgt _a007E2C
	cmp	r4, #20
	beq _a007B38
	cmp	r4, #107	@ 0x6b
	beq _a007B28
	b _a007F30
	cmp	r4, #177	@ 0xb1
	beq _a0078B8
	cmp	r4, #179	@ 0xb3
	beq _a0078C8
	b _a007F30
	sub	r2, r4, #181	@ 0xb5
	cmp	r2, #5
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	/* 7E50: @ <UNDEFINED> instruction: 0x201078d8 */
	.word 0x201078D8
	andscs	r7, r0, r0, ror #17
	andscs	r7, r0, r8, ror #17
	/* 7E5C: @ <UNDEFINED> instruction: 0x201078f0 */
	.word 0x201078F0
	/* 7E60: @ <UNDEFINED> instruction: 0x201078f8 */
	.word 0x201078F8
	sub	r2, r4, #188	@ 0xbc
	cmp	r2, #19
	ldrcc	pc, [pc, r2, lsl #2]
	b _a007EC0
	andscs	r7, r0, r0, ror r9
	andscs	r7, r0, r8, lsl #18
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, lsr fp
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, lsl r9
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r8, asr r9
	andscs	r7, r0, r0, ror #18
	andscs	r7, r0, r0, asr r9
	andscs	r7, r0, r8, asr #18
	andscs	r7, r0, r0, lsr fp
	andscs	r7, r0, r0, asr #29
	andscs	r7, r0, r0, asr #18
	cmp	r1, #255	@ 0xff
	beq _a007F10
	add	r1, r1, r1, lsl #2
	ldr	r2, [pc, #144]	@ 0x7f64
	mov	r5, #16
	add	r1, r2, r1, lsl #1
	sub	r2, r6, #65	@ 0x41
	cmp	r2, #25
	ldrh	r1, [r1, #8]
	movls	r5, #32
	cmp	r0, #0
	cmpne	r4, #192	@ 0xc0
	beq _a007EFC
	cmp	r4, #20
	movne	r5, #48	@ 0x30
	orr	r0, r5, #1
	bl _a021840
	mov	r1, #0
	mov	r0, r5
	bl _a021840
	cmp	r4, #27
	beq _a007F40
	cmp	r4, #8
	beq _a007F48
	cmp	r6, #0
	beq _a007F30
	mov	r0, r6
	bl _a00760C
	ldrd	r0, [sp]
	strd	r0, [r7, #28]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}
	bl _a007658
	b _a007F30
	bl _a007630
	b _a007F30
	addcs	r0, r0, r8, ror #2
	/* 7F54: strdcs	ip, [r7], r4 */
	.word 0x2087C2F4
	umullcs	ip, r7, r4, r4
	/* 7F5C: @ <UNDEFINED> instruction: 0x2087c4b4 */
	.word 0x2087C4B4
	addcs	r0, r0, r4, lsl #3
	/* 7F64: @ <UNDEFINED> instruction: 0x2016cbfc */
	.word 0x2016CBFC

/* ---- f_007F68 @ 0x007F68 (52 B) ---- */
	.section .t007F68,"ax",%progbits
	.global _f007F68
_f007F68:
	cmp	r0, #5
	beq _a007F94
	bgt _a007F88
	cmp	r0, #0
	cmpne	r0, #3
	beq _a007F94
	mov	r0, #0
	b _a0075B0
	cmp	r0, #8
	cmpne	r0, #10
	bne _a007F80
	mov	r0, #1
	b _a0075B0

/* ---- f_007F9C @ 0x007F9C (168 B) ---- */
	.section .t007F9C,"ax",%progbits
	.global _f007F9C
_f007F9C:
	push	{r4, r5, r6, lr}
	mov	r1, #2
	mov	r0, #4
	bl _a0008CC
	cmp	r0, #0
	mov	r1, #3
	moveq	r4, #1
	movne	r4, #0
	mov	r0, #4
	bl _a0008CC
	cmp	r0, #0
	mov	r1, #3
	moveq	r5, #1
	movne	r5, #0
	mov	r0, #8
	bl _a0008CC
	cmp	r0, #0
	ldr	r6, [pc, #-152]	@ 0x7f50
	moveq	r0, #1
	movne	r0, #0
	orr	r1, r4, r5, lsl #1
	mov	r2, #0
	orr	r1, r1, r0, lsl #2
	orr	r4, r2, r1, lsl #24
	str	r4, [r6, #24]
	cmp	r5, #0
	cmpne	r0, #0
	beq _a00803C
	mov	r0, #30
	bl _a04F7C0
	ldr	r0, [pc, #-196]	@ 0x7f58
	ldrb	r2, [r0, #5]
	ldrb	r1, [r0, #12]
	orr	r0, r4, r2, lsl #16
	orr	r0, r0, r1
	str	r0, [r6, #24]
	tst	r2, #17
	beq _a00803C
	cmp	r1, #42	@ 0x2a
	beq _a008040
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_008044 @ 0x008044 (40 B) ---- */
	.section .t008044,"ax",%progbits
	.global _f008044
_f008044:
	push	{r4, lr}
	bl _a007F9C
	ldr	r1, [pc, #-260]	@ 0x7f50
	str	r0, [r1, #20]
	ldr	r0, [r1, #20]
	cmp	r0, #0
	beq _a008068
	pop	{r4, lr}
	b _a012630
	pop	{r4, pc}

/* ---- f_00806C @ 0x00806C (12 B) ---- */
	.section .t00806C,"ax",%progbits
	.global _f00806C
_f00806C:
	ldr	r0, [pc, #-292]	@ 0x7f50
	ldrb	r0, [r0, #1]
	bx	lr

/* ---- f_008078 @ 0x008078 (96 B) ---- */
	.section .t008078,"ax",%progbits
	.global _f008078
_f008078:
	push	{r4, r5, r6, lr}
	mov	r0, #0
	ldr	r1, [pc, #72]	@ 0x80d0
	bl _a04EDA4
	ldr	r1, [pc, #-320]	@ 0x7f50
	mov	r4, #0
	ldr	r5, [pc, #-324]	@ 0x7f54
	str	r0, [r1, #12]
	add	r0, r4, r4, lsl #2
	add	r0, r0, r4, lsl #3
	add	r0, r5, r0, lsl #4
	bl _a05DDB0
	add	r4, r4, #1
	cmp	r4, #2
	blt _a008098
	pop	{r4, r5, r6, lr}
	b _a00A80C
	ldr	r1, [pc, #16]	@ 0x80d4
	mov	r3, #2
	ldr	r0, [pc, #-376]	@ 0x7f54
	mov	r2, #208	@ 0xd0
	b _a0624C4
	andscs	r4, r6, r8, ror #1
	andscs	sp, r5, r0, lsr #28

/* ---- f_0080D8 @ 0x0080D8 (3276 B) ---- */
	.section .t0080D8,"ax",%progbits
	.global _f0080D8
_f0080D8:
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, [pc, #992]	@ 0x84c4
	mov	r0, #8
	add	r1, pc, #988	@ 0x3dc
	sub	sp, sp, #36	@ 0x24
	mov	r5, #0
	str	r0, [r4]
	ldr	r0, [r1]
	ldr	r1, [r1, #4]
	strd	r0, [r4, #4]
	mov	r0, #13
	str	r0, [r4, #36]	@ 0x24
	add	r0, r4, #40	@ 0x28
	add	r1, pc, #956	@ 0x3bc
	bl _a06241C
	mov	r0, #20
	mov	r2, #11
	str	r0, [r4, #72]	@ 0x48
	add	r0, r4, #76	@ 0x4c
	add	r1, pc, #944	@ 0x3b0
	bl _a0541EC
	mov	r0, #32
	mov	r8, #27
	str	r0, [r4, #108]	@ 0x6c
	add	r0, r4, #112	@ 0x70
	add	r1, pc, #932	@ 0x3a4
	bl _a062468
	mov	r0, #37	@ 0x25
	add	r2, pc, #932	@ 0x3a4
	str	r0, [r4, #144]	@ 0x90
	add	r0, r4, #0
	ldr	r1, [r2]
	ldr	r2, [r2, #4]
	str	r1, [r0, #148]	@ 0x94
	add	r1, pc, #916	@ 0x394
	str	r2, [r0, #152]	@ 0x98
	mov	r0, #38	@ 0x26
	str	r0, [r4, #180]	@ 0xb4
	add	r0, r4, #0
	ldrh	r2, [r1]
	strh	r2, [r0, #184]	@ 0xb8
	ldrh	r2, [r1, #2]
	strh	r2, [r0, #186]	@ 0xba
	ldrh	r1, [r1, #4]
	strh	r1, [r0, #188]	@ 0xbc
	mov	r0, #39	@ 0x27
	str	r0, [r4, #216]	@ 0xd8
	add	r0, r4, #220	@ 0xdc
	add	r1, pc, #868	@ 0x364
	bl _a062468
	mov	r0, #40	@ 0x28
	add	r2, pc, #868	@ 0x364
	str	r0, [r4, #252]	@ 0xfc
	add	r0, r4, #0
	ldr	r1, [r2]
	mov	r6, #8
	ldr	r2, [r2, #4]
	str	r1, [r0, #256]	@ 0x100
	add	r1, pc, #848	@ 0x350
	str	r2, [r0, #260]	@ 0x104
	mov	r0, #48	@ 0x30
	str	r0, [r4, #288]	@ 0x120
	add	r0, r4, #292	@ 0x124
	bl _a062438
	mov	r7, #1
	add	r6, r6, #1
	add	r0, r7, #48	@ 0x30
	mov	r3, r7
	add	r9, r6, r6, lsl #3
	add	r2, pc, #812	@ 0x32c
	mov	r1, #32
	str	r0, [r4, r9, lsl #2]
	mov	r0, sp
	str	r5, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #8]
	str	r5, [sp, #12]
	str	r5, [sp, #16]
	str	r5, [sp, #20]
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	/* 821C: blx	0x5390c */
	.word 0xFA012DBA
	ldm	sp, {r1, r2, r3, ip}
	add	r0, r4, r9, lsl #2
	add	r0, r0, #4
	add	r9, sp, #16
	add	r7, r7, #1
	stmia	r0!, {r1, r2, r3, ip}
	cmp	r7, #9
	ldm	r9, {r1, r2, r3, ip}
	stm	r0, {r1, r2, r3, ip}
	ble _a0081DC
	mov	r7, #0
	add	r6, r6, #1
	add	r0, r7, #65	@ 0x41
	add	r3, r7, #65	@ 0x41
	add	r9, r6, r6, lsl #3
	add	r2, pc, #708	@ 0x2c4
	mov	r1, #32
	str	r0, [r4, r9, lsl #2]
	mov	r0, sp
	str	r5, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #8]
	str	r5, [sp, #12]
	str	r5, [sp, #16]
	str	r5, [sp, #20]
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	/* 828C: blx	0x5390c */
	.word 0xFA012D9E
	ldm	sp, {r1, r2, r3, ip}
	add	r0, r4, r9, lsl #2
	add	r0, r0, #4
	add	r9, sp, #16
	add	r7, r7, #1
	stmia	r0!, {r1, r2, r3, ip}
	cmp	r7, #26
	ldm	r9, {r1, r2, r3, ip}
	stm	r0, {r1, r2, r3, ip}
	blt _a00824C
	add	r6, r6, #1
	mov	r1, #96	@ 0x60
	mov	r2, #11
	add	r0, r6, r6, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #600	@ 0x258
	add	r0, r0, #4
	bl _a0541EC
	mov	r7, #1
	add	r6, r6, #1
	add	r0, r7, #96	@ 0x60
	mov	r3, r7
	add	r9, r6, r6, lsl #3
	add	r2, pc, #580	@ 0x244
	mov	r1, #32
	str	r0, [r4, r9, lsl #2]
	mov	r0, sp
	str	r5, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #8]
	str	r5, [sp, #12]
	str	r5, [sp, #16]
	str	r5, [sp, #20]
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	/* 8320: blx	0x5390c */
	.word 0xFA012D79
	ldm	sp, {r1, r2, r3, ip}
	add	r0, r4, r9, lsl #2
	add	r0, r0, #4
	add	r9, sp, #16
	add	r7, r7, #1
	stmia	r0!, {r1, r2, r3, ip}
	cmp	r7, #9
	ldm	r9, {r1, r2, r3, ip}
	stm	r0, {r1, r2, r3, ip}
	ble _a0082E0
	add	r2, r6, #1
	mov	r1, #106	@ 0x6a
	add	ip, pc, #492	@ 0x1ec
	add	r6, r6, #2
	add	r0, r2, r2, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	ldr	r1, [ip]
	ldr	r3, [ip, #4]
	ldr	ip, [ip, #8]
	str	r1, [r0, #4]
	mov	r1, #107	@ 0x6b
	str	r3, [r0, #8]
	str	ip, [r0, #12]
	add	r0, r6, r6, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #444	@ 0x1bc
	add	r0, r0, #4
	bl _a06244C
	add	r2, r6, #1
	mov	r1, #109	@ 0x6d
	add	ip, pc, #432	@ 0x1b0
	add	r6, r6, #2
	add	r0, r2, r2, lsl #3
	mov	r2, #11
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	ldr	r1, [ip]
	ldr	r3, [ip, #4]
	ldr	ip, [ip, #8]
	str	r1, [r0, #4]
	mov	r1, #110	@ 0x6e
	str	r3, [r0, #8]
	str	ip, [r0, #12]
	add	r0, r6, r6, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #380	@ 0x17c
	add	r0, r0, #4
	bl _a0541EC
	add	r7, r6, #1
	mov	r1, #111	@ 0x6f
	add	r0, r7, r7, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #360	@ 0x168
	add	r0, r0, #4
	bl _a06241C
	mov	r6, #0
	add	r7, r7, #1
	add	r0, r6, #112	@ 0x70
	add	r3, r6, #1
	add	r9, r7, r7, lsl #3
	add	r2, pc, #340	@ 0x154
	mov	r1, #32
	str	r0, [r4, r9, lsl #2]
	mov	r0, sp
	str	r5, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #8]
	str	r5, [sp, #12]
	str	r5, [sp, #16]
	str	r5, [sp, #20]
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	/* 8454: blx	0x5390c */
	.word 0xFA012D2C
	ldm	sp, {r1, r2, r3, ip}
	add	r0, r4, r9, lsl #2
	add	r0, r0, #4
	add	r9, sp, #16
	add	r6, r6, #1
	stmia	r0!, {r1, r2, r3, ip}
	cmp	r6, #12
	ldm	r9, {r1, r2, r3, ip}
	stm	r0, {r1, r2, r3, ip}
	blt _a008414
	add	r5, r7, #1
	mov	r1, #160	@ 0xa0
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #236	@ 0xec
	add	r0, r0, #4
	bl _a06241C
	add	r5, r5, #1
	mov	r1, #161	@ 0xa1
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #216	@ 0xd8
	add	r0, r0, #4
	bl _a06241C
	b _a0085A0
	subcs	ip, r5, r8, lsl #4
	subsmi	r4, pc, #88064	@ 0x15800
	subeq	r4, fp, r1, asr #6
	subspl	r4, pc, #88064	@ 0x15800
	subspl	r5, r5, #1157627904	@ 0x45000000
	andeq	r0, r0, lr, asr #32
	/* 84DC: cmpmi	pc, #88064	@ 0x15800 */
	.word 0x435F4B56
	strbpl	r5, [r9], #-65	@ 0xffffffbf
	andeq	r4, r0, r1, asr #24
	/* 84E8: cmppl	pc, #88064	@ 0x15800 */
	.word 0x535F4B56
	strbmi	r4, [r3, #-336]	@ 0xfffffeb0
	andeq	r0, r0, r0
	/* 84F4: mrrcmi	11, 5, r4, pc, cr6	@ <UNPREDICTABLE> */
	.word 0x4C5F4B56
	subseq	r4, r4, r5, asr #12
	ldrbpl	r4, [pc, #-2902]	@ 0x79ae
	andeq	r0, r0, r0, asr r0
	subspl	r4, pc, #88064	@ 0x15800
	strbpl	r4, [r8], #-1865	@ 0xfffff8b7
	andeq	r0, r0, r0
	/* 8510: ldrbmi	r4, [pc], #-2902	@ 0x8518 */
	.word 0x445F4B56
	subeq	r5, lr, pc, asr #14
	subscc	r4, pc, r6, asr fp	@ <UNPREDICTABLE>
	andeq	r0, r0, r0
	ldrbcs	r4, [pc, #-2902]	@ 0x79d2
	andeq	r0, r0, r4, rrx
	ldrbcs	r4, [pc, #-2902]	@ 0x79da
	andeq	r0, r0, r3, rrx
	/* 8530: vmovmi.s8	r4, d15[2] */
	.word 0x4E5F4B56
	/* 8534: cmpmi	r0, r5, asr sp */
	.word 0x41504D55
	andeq	r3, r0, r4, asr #32
	/* 853C: vmovmi.s8	r4, d15[2] */
	.word 0x4E5F4B56
	/* 8540: cmpmi	r0, r5, asr sp */
	.word 0x41504D55
	rsbeq	r2, r4, r4, asr #10
	/* 8548: vldrmi	d20, [pc, #-344]	@ 0x83f8 */
	.word 0x4D5F4B56
	ldmdbmi	r4, {r0, r2, r4, r6, sl, fp, lr}^
	subseq	r4, r9, r0, asr ip
	/* 8554: cmpmi	pc, r6, asr fp	@ <UNPREDICTABLE> */
	.word 0x415F4B56
	andeq	r4, r0, r4, asr #8
	/* 855C: cmppl	pc, #88064	@ 0x15800 */
	.word 0x535F4B56
	subspl	r4, r4, #1342177285	@ 0x50000005
	subseq	r4, r4, r1, asr #6
	/* 8568: ldrbmi	r4, [pc], #-2902	@ 0x8570 */
	.word 0x445F4B56
	stclmi	3, cr4, [r9, #-276]	@ 0xfffffeec
	andeq	r4, r0, r1, asr #24
	/* 8574: ldrbmi	r4, [pc], #-2902	@ 0x857c */
	.word 0x445F4B56
	strbmi	r5, [r9], #-1609	@ 0xfffff9b7
	andeq	r0, r0, r5, asr #32
	/* 8580: @ <UNDEFINED> instruction: 0x465f4b56 */
	.word 0x465F4B56
	andeq	r6, r0, r5, lsr #8
	/* 8588: mrrcmi	11, 5, r4, pc, cr6	@ <UNPREDICTABLE> */
	.word 0x4C5F4B56
	/* 858C: @ <UNDEFINED> instruction: 0x46494853 */
	.word 0x46494853
	andeq	r0, r0, r4, asr r0
	subspl	r4, pc, #88064	@ 0x15800
	/* 8598: @ <UNDEFINED> instruction: 0x46494853 */
	.word 0x46494853
	andeq	r0, r0, r4, asr r0
	add	r2, r5, #1
	mov	r1, #162	@ 0xa2
	add	ip, pc, #992	@ 0x3e0
	add	r0, r2, r2, lsl #3
	add	r2, r5, #2
	add	r5, r5, #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	ldr	r1, [ip]
	ldr	r3, [ip, #4]
	ldr	ip, [ip, #8]
	str	r1, [r0, #4]
	mov	r1, #163	@ 0xa3
	str	r3, [r0, #8]
	str	ip, [r0, #12]
	add	r0, r2, r2, lsl #3
	add	ip, pc, #948	@ 0x3b4
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	ldr	r1, [ip]
	ldr	r3, [ip, #4]
	ldr	ip, [ip, #8]
	str	r1, [r0, #4]
	mov	r1, #164	@ 0xa4
	str	r3, [r0, #8]
	str	ip, [r0, #12]
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #908	@ 0x38c
	add	r0, r0, #4
	bl _a062468
	add	r5, r5, #1
	mov	r1, #165	@ 0xa5
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #888	@ 0x378
	add	r0, r0, #4
	bl _a062468
	add	r5, r5, #1
	mov	r1, #177	@ 0xb1
	mov	r2, #19
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #864	@ 0x360
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #178	@ 0xb2
	mov	r2, #19
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #848	@ 0x350
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #179	@ 0xb3
	mov	r2, #13
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #832	@ 0x340
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #180	@ 0xb4
	mov	r2, #14
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #812	@ 0x32c
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #181	@ 0xb5
	mov	r2, #15
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #792	@ 0x318
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #182	@ 0xb6
	mov	r2, #17
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #772	@ 0x304
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #183	@ 0xb7
	mov	r2, #19
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #756	@ 0x2f4
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #184	@ 0xb8
	mov	r2, #21
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #740	@ 0x2e4
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #185	@ 0xb9
	mov	r2, #21
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #728	@ 0x2d8
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #186	@ 0xba
	mov	r2, #13
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #716	@ 0x2cc
	add	r0, r0, #4
	bl _a0541EC
	add	r2, r5, #1
	mov	r1, #187	@ 0xbb
	add	ip, pc, #712	@ 0x2c8
	add	r5, r5, #2
	add	r0, r2, r2, lsl #3
	mov	r2, #13
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	ldr	r1, [ip]
	ldr	r3, [ip, #4]
	ldr	ip, [ip, #8]
	str	r1, [r0, #4]
	mov	r1, #188	@ 0xbc
	str	r3, [r0, #8]
	str	ip, [r0, #12]
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #660	@ 0x294
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #189	@ 0xbd
	mov	r2, #13
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #160, 30	@ 0x280
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #190	@ 0xbe
	mov	r2, #14
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #620	@ 0x26c
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #191	@ 0xbf
	mov	r2, #13
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #600	@ 0x258
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #192	@ 0xc0
	mov	r2, #14
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #580	@ 0x244
	add	r0, r0, #4
	bl _a0541EC
	add	r2, r5, #1
	mov	r1, #193	@ 0xc1
	add	r0, r2, r2, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r1, pc, #568	@ 0x238
	add	r0, r4, r0, lsl #2
	ldm	r1, {r1, r3, r5, ip}
	add	r0, r0, #4
	stm	r0, {r1, r3, r5, ip}
	add	r5, r2, #1
	mov	r1, #194	@ 0xc2
	mov	r2, #17
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #540	@ 0x21c
	add	r0, r0, #4
	bl _a0541EC
	add	r2, r5, #1
	mov	r1, #195	@ 0xc3
	add	r0, r2, r2, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r1, pc, #532	@ 0x214
	add	r0, r4, r0, lsl #2
	ldm	r1, {r1, r3, r5, ip}
	add	r0, r0, #4
	stm	r0, {r1, r3, r5, ip}
	add	r5, r2, #1
	mov	r1, #196	@ 0xc4
	mov	r2, #13
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #504	@ 0x1f8
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #197	@ 0xc5
	mov	r2, #19
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #484	@ 0x1e4
	add	r0, r0, #4
	bl _a0541EC
	add	r2, r5, #1
	mov	r1, #198	@ 0xc6
	add	r0, r2, r2, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r1, pc, #476	@ 0x1dc
	add	r0, r4, r0, lsl #2
	ldm	r1, {r1, r3, r5, ip}
	add	r0, r0, #4
	stm	r0, {r1, r3, r5, ip}
	add	r5, r2, #1
	mov	r1, #199	@ 0xc7
	mov	r2, #17
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #112, 30	@ 0x1c0
	add	r0, r0, #4
	bl _a0541EC
	mov	r1, #200	@ 0xc8
	b _a008B58
	/* 8990: mrrcmi	11, 5, r4, pc, cr6	@ <UNPREDICTABLE> */
	.word 0x4C5F4B56
	strbpl	r4, [lr], #-3907	@ 0xfffff0bd
	subeq	r4, ip, r2, asr pc
	subspl	r4, pc, #88064	@ 0x15800
	strbpl	r4, [lr], #-3907	@ 0xfffff0bd
	subeq	r4, ip, r2, asr pc
	/* 89A8: mrrcmi	11, 5, r4, pc, cr6	@ <UNPREDICTABLE> */
	.word 0x4C5F4B56
	strbpl	r4, [lr, #-1357]	@ 0xfffffab3
	andeq	r0, r0, r0
	subspl	r4, pc, #88064	@ 0x15800
	strbpl	r4, [lr, #-1357]	@ 0xfffffab3
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	ldrbmi	r4, [pc, #-3397]	@ 0x7c87
	/* 89C8: cmpmi	ip, r8, asr r3 */
	.word 0x414C4358
	ldmdbmi	r4, {r0, r2, r3, r6, r8, lr}^
	andeq	r4, r0, pc, asr #28
	svcmi	0x005f4b56
	/* 89D8: ldrbmi	r4, [pc], #-3397	@ 0x89e0 */
	.word 0x445F4D45
	/* 89DC: cfstr64mi	mvdx5, [r2], {79}	@ 0x4f */
	.word 0x4C42554F
	svcmi	0x00555145
	andeq	r4, r0, r4, asr r5
	svcmi	0x005f4b56
	/* 89EC: cmppl	pc, #4416	@ 0x1140 */
	.word 0x535F4D45
	subspl	r4, r2, r8, asr #2
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	/* 89FC: ldrbmi	r4, [pc], #-3397	@ 0x8a04 */
	.word 0x445F4D45
	/* 8A00: cmpmi	ip, pc, asr #24 */
	.word 0x414C4C4F
	andeq	r0, r0, r2, asr r0
	svcmi	0x005f4b56
	subspl	r4, pc, r5, asr #26
	strbmi	r5, [r3, #-581]	@ 0xfffffdbb
	andeq	r5, r0, lr, asr #8
	svcmi	0x005f4b56
	/* 8A1C: cmpmi	pc, r5, asr #26 */
	.word 0x415F4D45
	subpl	r5, r5, #77	@ 0x4d
	strbmi	r4, [lr], #-339	@ 0xfffffead
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	/* 8A30: cmppl	pc, #4416	@ 0x1140 */
	.word 0x535F4D45
	mcrrmi	14, 4, r4, r7, cr9
	svcmi	0x00555145
	andeq	r4, r0, r4, asr r5
	svcmi	0x005f4b56
	subspl	r4, pc, r5, asr #26
	/* 8A48: cdpmi	2, 4, cr5, cr5, cr1, {2} */
	.word 0x4E455241
	movtpl	r4, #22612	@ 0x5854
	/* 8A50: cmpcc	pc, r9, asr #6 */
	.word 0x315F5349
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	subspl	r4, pc, r5, asr #26
	/* 8A60: cdpmi	2, 4, cr5, cr5, cr1, {2} */
	.word 0x4E455241
	movtpl	r4, #22612	@ 0x5854
	subscc	r5, pc, #603979777	@ 0x24000001
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	/* 8A74: cmpmi	pc, #4416	@ 0x1140 */
	.word 0x435F4D45
	/* 8A78: cdpmi	12, 4, cr4, cr15, cr15, {2} */
	.word 0x4E4F4C4F
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	subspl	r4, pc, r5, asr #26
	subseq	r5, r3, ip, asr #10
	svcmi	0x005f4b56
	/* 8A90: cmpmi	pc, #4416	@ 0x1140 */
	.word 0x435F4D45
	/* 8A94: cmpmi	sp, pc, asr #26 */
	.word 0x414D4D4F
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	ldclmi	13, cr4, [pc, #-276]	@ 0x8994
	/* 8AA4: cmppl	r5, #1168	@ 0x490 */
	.word 0x53554E49
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	subspl	r4, pc, r5, asr #26
	svcmi	0x00495245
	andeq	r0, r0, r4, asr #32
	svcmi	0x005f4b56
	/* 8AC0: cmppl	pc, #4416	@ 0x1140 */
	.word 0x535F4D45
	ldmdami	r3, {r2, r3, r6, r8, lr}^
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	/* 8AD0: cmpmi	pc, r5, asr #26 */
	.word 0x415F4D45
	subpl	r4, r1, #84, 26	@ 0x1500
	andeq	r0, r0, fp, asr #32
	svcmi	0x005f4b56
	/* 8AE0: cmpmi	pc, r5, asr #26 */
	.word 0x415F4D45
	subpl	r5, r5, #1392508928	@ 0x53000000
	subeq	r5, fp, r9, asr #6
	svcmi	0x005f4b56
	/* 8AF0: cmppl	pc, #4416	@ 0x1140 */
	.word 0x535F4D45
	movtmi	r4, #40261	@ 0x9d45
	/* 8AF8: cdpmi	12, 4, cr4, cr15, cr15, {2} */
	.word 0x4E4F4C4F
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	/* 8B04: mrrcmi	13, 4, r4, pc, cr5	@ <UNPREDICTABLE> */
	.word 0x4C5F4D45
	ldrbpl	r5, [r3], #-837	@ 0xfffffcbb
	subeq	r4, lr, r8, asr #2
	svcmi	0x005f4b56
	ldrbmi	r4, [pc, #-3397]	@ 0x7dd7
	/* 8B18: cfstr64mi	mvdx5, [r1], {81}	@ 0x51 */
	.word 0x4C415551
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	ldrbmi	r4, [pc, -r5, asr #26]
	strbpl	r4, [r1], #-1362	@ 0xfffffaae
	ldmdami	r4, {r0, r2, r6, r9, ip, lr}^
	andeq	r4, r0, r1, asr #28
	svcmi	0x005f4b56
	/* 8B38: cmppl	pc, r5, asr #26 */
	.word 0x515F4D45
	ldrbpl	r4, [r3], #-1365	@ 0xfffffaab
	subeq	r4, lr, r9, asr #30
	svcmi	0x005f4b56
	subsmi	r4, pc, #4416	@ 0x1140
	/* 8B4C: cmppl	fp, r1, asr #6 */
	.word 0x514B4341
	ldrbmi	r4, [r4, #-3925]	@ 0xfffff0ab
	andeq	r0, r0, r0
	add	r5, r5, #1
	mov	r2, #17
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #380	@ 0x17c
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #201	@ 0xc9
	mov	r2, #17
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #364	@ 0x16c
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #202	@ 0xca
	mov	r2, #11
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #348	@ 0x15c
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #203	@ 0xcb
	mov	r2, #17
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #324	@ 0x144
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #204	@ 0xcc
	mov	r2, #17
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #308	@ 0x134
	add	r0, r0, #4
	bl _a0541EC
	add	r5, r5, #1
	mov	r1, #205	@ 0xcd
	mov	r2, #13
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #292	@ 0x124
	add	r0, r0, #4
	bl _a0541EC
	add	r2, r5, #1
	mov	r1, #206	@ 0xce
	add	ip, pc, #288	@ 0x120
	add	r5, r5, #2
	add	r0, r2, r2, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	ldr	r1, [ip]
	ldr	r3, [ip, #4]
	ldr	ip, [ip, #8]
	str	r1, [r0, #4]
	add	r1, pc, #264	@ 0x108
	str	r3, [r0, #8]
	str	ip, [r0, #12]
	add	r0, r5, r5, lsl #3
	str	r8, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r0, r0, #4
	bl _a06241C
	add	r2, r5, #1
	mov	r1, #207	@ 0xcf
	add	r0, r2, r2, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r1, pc, #228	@ 0xe4
	add	r0, r4, r0, lsl #2
	ldm	r1, {r1, r3, r5, ip}
	add	r0, r0, #4
	stm	r0, {r1, r3, r5, ip}
	add	r5, r2, #1
	mov	r1, #208	@ 0xd0
	mov	r2, #17
	add	r0, r5, r5, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r0, r4, r0, lsl #2
	add	r1, pc, #200	@ 0xc8
	add	r0, r0, #4
	bl _a0541EC
	add	r0, r5, #1
	mov	r1, #216	@ 0xd8
	add	r0, r0, r0, lsl #3
	str	r1, [r4, r0, lsl #2]
	add	r1, pc, #192	@ 0xc0
	add	r0, r4, r0, lsl #2
	ldrd	r2, [r1]
	ldr	r1, [r1, #8]
	str	r1, [r0, #12]
	strd	r2, [r0, #4]
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, pc}
	svcmi	0x005f4b56
	subsmi	r4, pc, #4416	@ 0x1140
	/* 8CF8: blmi	0x10d9248 */
	.word 0x4B434152
	/* 8CFC: cmpcc	pc, r5, asr #8 */
	.word 0x315F5445
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	subsmi	r4, pc, #4416	@ 0x1140
	/* 8D0C: blmi	0x10d925c */
	.word 0x4B434152
	subscc	r5, pc, #1157627904	@ 0x45000000
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	/* 8D1C: ldmdami	pc, {r0, r2, r6, r8, sl, fp, lr}^	@ <UNPREDICTABLE> */
	.word 0x485F4D45
	andeq	r5, r0, r1, asr #8
	svcmi	0x005f4b56
	subsmi	r4, pc, #4416	@ 0x1140
	/* 8D2C: blmi	0x10d927c */
	.word 0x4B434152
	/* 8D30: cmpcc	pc, #1157627904	@ 0x45000000 */
	.word 0x335F5445
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	subsmi	r4, pc, #4416	@ 0x1140
	/* 8D40: blmi	0x10d9290 */
	.word 0x4B434152
	/* 8D44: ldrbcc	r5, [pc], #-1093	@ 0x8d4c */
	.word 0x345F5445
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	/* 8D50: ldrbpl	r4, [pc], #-3397	@ 0x8d58 */
	.word 0x545F4D45
	strbmi	r4, [r4, #-3145]	@ 0xfffff3b7
	andeq	r0, r0, r0
	svcmi	0x005f4b56
	ldrbpl	r4, [pc, #-3397]	@ 0x8023
	subseq	r4, r2, r2, asr #2
	ldrbmi	r4, [pc, #-2902]	@ 0x821a
	subpl	r4, r1, r3, asr r3
	andeq	r0, r0, r5, asr #32
	svcmi	0x005f4b56
	/* 8D78: ldrbpl	r4, [pc], -r5, asr #26 */
	.word 0x565F4D45
	ldmdbmi	r4, {r0, r2, r6, r9, ip, lr}^
	subeq	r4, ip, r3, asr #2
	svcmi	0x005f4b56
	subsmi	r4, pc, #4416	@ 0x1140
	movtpl	r4, #45889	@ 0xb341
	ldmdami	r3, {r2, r3, r6, r8, lr}^
	andeq	r0, r0, r0
	/* 8D98: vmovmi.s8	r4, d15[2] */
	.word 0x4E5F4B56
	/* 8D9C: mcrmi	13, 2, r4, cr5, cr5, {2} */
	.word 0x4E454D55
	subseq	r4, r2, r4, asr r5

/* ---- f_008DA4 @ 0x008DA4 (1240 B) ---- */
	.section .t008DA4,"ax",%progbits
	.global _f008DA4
_f008DA4:
	push	{r4, r5, r6, r7, r8, r9, sl}
	add	r0, r0, r0, lsl #1
	ldr	r1, [pc, #2096]	@ 0x95e4
	mov	r2, #42	@ 0x2a
	mov	r3, #0
	mov	ip, #20
	mov	r5, #32
	mov	r6, #37	@ 0x25
	mov	r7, #38	@ 0x26
	mov	r4, #81	@ 0x51
	str	r2, [r1, r0, lsl #9]
	add	r0, r1, r0, lsl #9
	mov	r1, #8
	mov	r2, #13
	str	r1, [r0, #8]
	mov	r1, #40	@ 0x28
	str	r1, [r0, #12]
	str	r3, [r0, #4]
	str	r2, [r0, #20]
	mov	r2, #57	@ 0x39
	str	r2, [r0, #24]
	mov	r2, #1
	str	r2, [r0, #28]
	str	ip, [r0, #32]
	mov	ip, #44	@ 0x2c
	str	r3, [r0, #16]
	str	ip, [r0, #36]	@ 0x24
	mov	ip, #80	@ 0x50
	str	r3, [r0, #40]	@ 0x28
	str	r5, [r0, #44]	@ 0x2c
	str	ip, [r0, #48]	@ 0x30
	mov	ip, #82	@ 0x52
	str	r3, [r0, #52]	@ 0x34
	str	r6, [r0, #56]	@ 0x38
	str	ip, [r0, #60]	@ 0x3c
	mov	ip, #79	@ 0x4f
	str	r3, [r0, #64]	@ 0x40
	str	r7, [r0, #68]	@ 0x44
	str	ip, [r0, #72]	@ 0x48
	mov	ip, #39	@ 0x27
	str	r3, [r0, #76]	@ 0x4c
	str	ip, [r0, #80]	@ 0x50
	str	r4, [r0, #84]	@ 0x54
	mov	r4, #48	@ 0x30
	str	r1, [r0, #92]	@ 0x5c
	mov	r1, #1
	str	ip, [r0, #96]	@ 0x60
	str	r3, [r0, #88]	@ 0x58
	str	r3, [r0, #100]	@ 0x64
	str	r4, [r0, #104]	@ 0x68
	add	ip, r1, r1, lsl #1
	add	r8, r1, #29
	add	ip, r0, ip, lsl #2
	str	r8, [ip, #96]	@ 0x60
	add	r8, r1, #48	@ 0x30
	add	r1, r1, #1
	str	r3, [ip, #100]	@ 0x64
	cmp	r1, #9
	str	r8, [ip, #104]	@ 0x68
	ble _a008E6C
	mov	r1, #0
	add	r8, r1, #4
	add	ip, r1, r1, lsl #1
	add	ip, r0, ip, lsl #2
	str	r8, [ip, #216]	@ 0xd8
	add	r8, r1, #65	@ 0x41
	add	r1, r1, #1
	str	r3, [ip, #220]	@ 0xdc
	cmp	r1, #26
	str	r8, [ip, #224]	@ 0xe0
	blt _a008E98
	mov	r1, #98	@ 0x62
	str	r1, [r0, #552]	@ 0x228
	mov	r1, #96	@ 0x60
	str	r3, [r0, #556]	@ 0x22c
	str	r1, [r0, #560]	@ 0x230
	mov	r1, #1
	add	r8, r1, #88	@ 0x58
	add	ip, r1, r1, lsl #1
	add	ip, r0, ip, lsl #2
	str	r8, [ip, #552]	@ 0x228
	add	r8, r1, #96	@ 0x60
	add	r1, r1, #1
	str	r3, [ip, #556]	@ 0x22c
	cmp	r1, #9
	str	r8, [ip, #560]	@ 0x230
	ble _a008ED8
	mov	r1, #85	@ 0x55
	str	r1, [r0, #672]	@ 0x2a0
	mov	r1, #106	@ 0x6a
	str	r3, [r0, #676]	@ 0x2a4
	str	r1, [r0, #680]	@ 0x2a8
	mov	r1, #87	@ 0x57
	str	r1, [r0, #684]	@ 0x2ac
	mov	r1, #107	@ 0x6b
	str	r3, [r0, #688]	@ 0x2b0
	str	r1, [r0, #692]	@ 0x2b4
	mov	r1, #86	@ 0x56
	str	r1, [r0, #696]	@ 0x2b8
	mov	r1, #109	@ 0x6d
	str	r3, [r0, #700]	@ 0x2bc
	str	r1, [r0, #704]	@ 0x2c0
	mov	r1, #99	@ 0x63
	str	r1, [r0, #708]	@ 0x2c4
	mov	r1, #110	@ 0x6e
	str	r3, [r0, #712]	@ 0x2c8
	str	r1, [r0, #716]	@ 0x2cc
	mov	r1, #84	@ 0x54
	str	r1, [r0, #720]	@ 0x2d0
	mov	r1, #111	@ 0x6f
	str	r3, [r0, #724]	@ 0x2d4
	str	r1, [r0, #728]	@ 0x2d8
	mov	r1, #0
	add	r8, r1, #58	@ 0x3a
	add	ip, r1, r1, lsl #1
	add	ip, r0, ip, lsl #2
	str	r8, [ip, #732]	@ 0x2dc
	add	r8, r1, #112	@ 0x70
	add	r1, r1, #1
	str	r3, [ip, #736]	@ 0x2e0
	cmp	r1, #12
	str	r8, [ip, #740]	@ 0x2e4
	blt _a008F68
	mov	r1, #225	@ 0xe1
	str	r1, [r0, #876]	@ 0x36c
	mov	r1, #160	@ 0xa0
	str	r3, [r0, #880]	@ 0x370
	mov	ip, #52	@ 0x34
	str	r1, [r0, #884]	@ 0x374
	mov	r1, #229	@ 0xe5
	str	r1, [r0, #888]	@ 0x378
	mov	r1, #161	@ 0xa1
	str	r3, [r0, #892]	@ 0x37c
	str	r1, [r0, #896]	@ 0x380
	mov	r1, #224	@ 0xe0
	str	r1, [r0, #900]	@ 0x384
	mov	r1, #162	@ 0xa2
	str	r3, [r0, #904]	@ 0x388
	str	r1, [r0, #908]	@ 0x38c
	mov	r1, #228	@ 0xe4
	str	r1, [r0, #912]	@ 0x390
	mov	r1, #163	@ 0xa3
	str	r3, [r0, #916]	@ 0x394
	str	r1, [r0, #920]	@ 0x398
	mov	r1, #226	@ 0xe2
	str	r1, [r0, #924]	@ 0x39c
	mov	r1, #164	@ 0xa4
	str	r3, [r0, #928]	@ 0x3a0
	str	r1, [r0, #932]	@ 0x3a4
	mov	r1, #230	@ 0xe6
	str	r1, [r0, #936]	@ 0x3a8
	mov	r1, #165	@ 0xa5
	str	r3, [r0, #940]	@ 0x3ac
	str	r1, [r0, #944]	@ 0x3b0
	mov	r1, #30
	str	r1, [r0, #948]	@ 0x3b4
	mov	r1, #177	@ 0xb1
	str	r2, [r0, #952]	@ 0x3b8
	str	r1, [r0, #956]	@ 0x3bc
	mov	r1, #31
	str	r1, [r0, #960]	@ 0x3c0
	mov	r1, #178	@ 0xb2
	str	r2, [r0, #964]	@ 0x3c4
	str	r1, [r0, #968]	@ 0x3c8
	mov	r1, #179	@ 0xb3
	str	r5, [r0, #972]	@ 0x3cc
	mov	r5, #51	@ 0x33
	str	r1, [r0, #980]	@ 0x3d4
	mov	r1, #33	@ 0x21
	str	r1, [r0, #984]	@ 0x3d8
	mov	r1, #180	@ 0xb4
	str	r2, [r0, #976]	@ 0x3d0
	str	r1, [r0, #992]	@ 0x3e0
	mov	r1, #34	@ 0x22
	str	r1, [r0, #996]	@ 0x3e4
	mov	r1, #181	@ 0xb5
	str	r2, [r0, #988]	@ 0x3dc
	str	r1, [r0, #1004]	@ 0x3ec
	mov	r1, #35	@ 0x23
	str	r1, [r0, #1008]	@ 0x3f0
	mov	r1, #182	@ 0xb6
	str	r2, [r0, #1000]	@ 0x3e8
	str	r1, [r0, #1016]	@ 0x3f8
	mov	r1, #36	@ 0x24
	str	r1, [r0, #1020]	@ 0x3fc
	mov	r1, #183	@ 0xb7
	str	r2, [r0, #1012]	@ 0x3f4
	str	r1, [r0, #1028]	@ 0x404
	mov	r1, #184	@ 0xb8
	str	r6, [r0, #1032]	@ 0x408
	str	r2, [r0, #1024]	@ 0x400
	str	r1, [r0, #1040]	@ 0x410
	mov	r1, #185	@ 0xb9
	str	r7, [r0, #1044]	@ 0x414
	str	r2, [r0, #1036]	@ 0x40c
	str	r1, [r0, #1052]	@ 0x41c
	mov	r1, #186	@ 0xba
	str	ip, [r0, #1056]	@ 0x420
	mov	r6, #54	@ 0x36
	str	r1, [r0, #1064]	@ 0x428
	mov	r1, #187	@ 0xbb
	str	r5, [r0, #1068]	@ 0x42c
	mov	r7, #45	@ 0x2d
	str	r2, [r0, #1048]	@ 0x418
	mov	r8, #55	@ 0x37
	str	r3, [r0, #1060]	@ 0x424
	mov	r9, #56	@ 0x38
	str	r1, [r0, #1076]	@ 0x434
	mov	r1, #188	@ 0xbc
	str	r6, [r0, #1080]	@ 0x438
	mov	sl, #192	@ 0xc0
	str	r1, [r0, #1088]	@ 0x440
	mov	r1, #189	@ 0xbd
	str	r7, [r0, #1092]	@ 0x444
	str	r2, [r0, #1072]	@ 0x430
	str	r3, [r0, #1084]	@ 0x43c
	str	r1, [r0, #1100]	@ 0x44c
	mov	r1, #190	@ 0xbe
	str	r8, [r0, #1104]	@ 0x450
	str	r3, [r0, #1096]	@ 0x448
	str	r1, [r0, #1112]	@ 0x458
	mov	r1, #191	@ 0xbf
	str	r9, [r0, #1116]	@ 0x45c
	str	r3, [r0, #1108]	@ 0x454
	str	r1, [r0, #1124]	@ 0x464
	mov	r1, #47	@ 0x2f
	str	r1, [r0, #1128]	@ 0x468
	str	r3, [r0, #1120]	@ 0x460
	str	r3, [r0, #1132]	@ 0x46c
	str	sl, [r0, #1136]	@ 0x470
	str	ip, [r0, #1140]	@ 0x474
	mov	ip, #193	@ 0xc1
	str	r2, [r0, #1144]	@ 0x478
	str	ip, [r0, #1148]	@ 0x47c
	mov	ip, #194	@ 0xc2
	str	r3, [r0, #1156]	@ 0x484
	str	ip, [r0, #1160]	@ 0x488
	mov	ip, #195	@ 0xc3
	str	r2, [r0, #1168]	@ 0x490
	str	ip, [r0, #1172]	@ 0x494
	mov	ip, #196	@ 0xc4
	str	r5, [r0, #1152]	@ 0x480
	mov	r5, #202	@ 0xca
	str	r6, [r0, #1164]	@ 0x48c
	str	r7, [r0, #1176]	@ 0x498
	str	r2, [r0, #1180]	@ 0x49c
	str	ip, [r0, #1184]	@ 0x4a0
	mov	ip, #197	@ 0xc5
	str	r8, [r0, #1188]	@ 0x4a4
	str	r2, [r0, #1192]	@ 0x4a8
	str	ip, [r0, #1196]	@ 0x4ac
	mov	ip, #198	@ 0xc6
	str	r9, [r0, #1200]	@ 0x4b0
	str	r1, [r0, #1212]	@ 0x4bc
	mov	r1, #199	@ 0xc7
	str	r2, [r0, #1204]	@ 0x4b4
	str	ip, [r0, #1208]	@ 0x4b8
	mov	ip, #201	@ 0xc9
	str	r1, [r0, #1220]	@ 0x4c4
	mov	r1, #200	@ 0xc8
	str	r4, [r0, #1224]	@ 0x4c8
	str	r1, [r0, #1232]	@ 0x4d0
	mov	r1, #50	@ 0x32
	str	r1, [r0, #1236]	@ 0x4d4
	str	r2, [r0, #1216]	@ 0x4c0
	str	r3, [r0, #1228]	@ 0x4cc
	str	r3, [r0, #1240]	@ 0x4d8
	str	ip, [r0, #1244]	@ 0x4dc
	mov	ip, #46	@ 0x2e
	str	r4, [r0, #1260]	@ 0x4ec
	mov	r4, #203	@ 0xcb
	str	r1, [r0, #1272]	@ 0x4f8
	str	r2, [r0, #1264]	@ 0x4f0
	mov	r1, #204	@ 0xcc
	str	r4, [r0, #1268]	@ 0x4f4
	str	r3, [r0, #1252]	@ 0x4e4
	str	r5, [r0, #1256]	@ 0x4e8
	str	ip, [r0, #1248]	@ 0x4e0
	str	r1, [r0, #1280]	@ 0x500
	mov	r1, #205	@ 0xcd
	str	ip, [r0, #1284]	@ 0x504
	mov	ip, #206	@ 0xce
	str	r2, [r0, #1276]	@ 0x4fc
	str	r1, [r0, #1292]	@ 0x50c
	mov	r1, #135	@ 0x87
	str	r1, [r0, #1296]	@ 0x510
	str	r2, [r0, #1288]	@ 0x508
	str	r2, [r0, #1300]	@ 0x514
	str	ip, [r0, #1304]	@ 0x518
	mov	ip, #41	@ 0x29
	str	ip, [r0, #1308]	@ 0x51c
	mov	ip, #27
	str	r3, [r0, #1312]	@ 0x520
	str	ip, [r0, #1316]	@ 0x524
	mov	ip, #137	@ 0x89
	str	r2, [r0, #1324]	@ 0x52c
	mov	r2, #207	@ 0xcf
	str	r1, [r0, #1332]	@ 0x534
	mov	r1, #208	@ 0xd0
	str	r3, [r0, #1336]	@ 0x538
	str	r1, [r0, #1340]	@ 0x53c
	mov	r1, #88	@ 0x58
	str	r1, [r0, #1344]	@ 0x540
	mov	r1, #216	@ 0xd8
	str	r3, [r0, #1348]	@ 0x544
	str	ip, [r0, #1320]!	@ 0x528
	str	r2, [r0, #8]
	str	r1, [r0, #32]
	pop	{r4, r5, r6, r7, r8, r9, sl}
	bx	lr

/* ---- f_00927C @ 0x00927C (8 B) ---- */
	.section .t00927C,"ax",%progbits
	.global _f00927C
_f00927C:
	mov	r0, #0
	b _a008DA4

/* ---- f_009284 @ 0x009284 (432 B) ---- */
	.section .t009284,"ax",%progbits
	.global _f009284
_f009284:
	push	{r4, lr}
	mov	r0, #1
	bl _a008DA4
	ldr	r1, [pc, #844]	@ 0x95e4
	mov	r2, #57	@ 0x39
	mov	r3, #178	@ 0xb2
	mov	ip, #187	@ 0xbb
	mov	lr, #200	@ 0xc8
	mov	r4, #201	@ 0xc9
	add	r0, r1, #1536	@ 0x600
	str	r2, [r1, #1560]	@ 0x618
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #20
	str	r1, [r0, #32]
	mov	r1, #1
	str	r1, [r0, #964]	@ 0x3c4
	mov	r2, #52	@ 0x34
	str	r3, [r0, #968]	@ 0x3c8
	mov	r3, #36	@ 0x24
	str	r3, [r0, #1008]	@ 0x3f0
	mov	r3, #182	@ 0xb6
	str	r1, [r0, #1012]	@ 0x3f4
	str	r3, [r0, #1016]	@ 0x3f8
	mov	r3, #183	@ 0xb7
	str	r2, [r0, #960]	@ 0x3c0
	str	r2, [r0, #1020]	@ 0x3fc
	mov	r2, #0
	str	r2, [r0, #1024]	@ 0x400
	str	r3, [r0, #1028]	@ 0x404
	mov	r3, #38	@ 0x26
	str	r3, [r0, #1032]	@ 0x408
	mov	r3, #184	@ 0xb8
	str	r1, [r0, #1036]	@ 0x40c
	str	r3, [r0, #1040]	@ 0x410
	mov	r3, #39	@ 0x27
	str	r3, [r0, #1044]	@ 0x414
	mov	r3, #185	@ 0xb9
	str	r1, [r0, #1048]	@ 0x418
	str	r3, [r0, #1052]	@ 0x41c
	mov	r3, #51	@ 0x33
	str	r3, [r0, #1056]	@ 0x420
	mov	r3, #186	@ 0xba
	str	r1, [r0, #1060]	@ 0x424
	str	r3, [r0, #1064]	@ 0x428
	mov	r3, #46	@ 0x2e
	str	r1, [r0, #1072]	@ 0x430
	str	ip, [r0, #1076]	@ 0x434
	mov	ip, #31
	str	ip, [r0, #1128]	@ 0x468
	mov	ip, #192	@ 0xc0
	str	r1, [r0, #1132]	@ 0x46c
	str	ip, [r0, #1136]	@ 0x470
	mov	ip, #37	@ 0x25
	str	ip, [r0, #1140]	@ 0x474
	mov	ip, #193	@ 0xc1
	str	r1, [r0, #1144]	@ 0x478
	str	ip, [r0, #1148]	@ 0x47c
	mov	ip, #199	@ 0xc7
	str	r3, [r0, #1068]	@ 0x42c
	str	r3, [r0, #1176]	@ 0x498
	mov	r3, #196	@ 0xc4
	str	r2, [r0, #1180]	@ 0x49c
	str	r3, [r0, #1184]	@ 0x4a0
	mov	r3, #53	@ 0x35
	str	r2, [r0, #1216]	@ 0x4c0
	str	ip, [r0, #1220]	@ 0x4c4
	mov	ip, #47	@ 0x2f
	str	r2, [r0, #1228]	@ 0x4cc
	str	lr, [r0, #1232]	@ 0x4d0
	mov	lr, #48	@ 0x30
	str	r2, [r0, #1240]	@ 0x4d8
	str	r4, [r0, #1244]	@ 0x4dc
	mov	r4, #35	@ 0x23
	str	r4, [r0, #1248]	@ 0x4e0
	mov	r4, #202	@ 0xca
	str	r1, [r0, #1252]	@ 0x4e4
	str	r4, [r0, #1256]	@ 0x4e8
	str	r3, [r0, #1212]	@ 0x4bc
	str	ip, [r0, #1224]	@ 0x4c8
	str	lr, [r0, #1236]	@ 0x4d4
	str	ip, [r0, #1260]	@ 0x4ec
	mov	ip, #203	@ 0xcb
	str	r1, [r0, #1264]	@ 0x4f0
	str	ip, [r0, #1268]	@ 0x4f4
	mov	ip, #204	@ 0xcc
	str	lr, [r0, #1272]	@ 0x4f8
	str	r1, [r0, #1276]	@ 0x4fc
	str	ip, [r0, #1280]	@ 0x500
	str	r3, [r0, #1284]	@ 0x504
	mov	r3, #205	@ 0xcd
	str	r1, [r0, #1288]	@ 0x508
	str	r3, [r0, #1292]	@ 0x50c
	mov	r3, #45	@ 0x2d
	str	r3, [r0, #1296]	@ 0x510
	mov	r3, #206	@ 0xce
	str	r1, [r0, #1300]	@ 0x514
	str	r3, [r0, #1304]	@ 0x518
	mov	r3, #49	@ 0x31
	str	r1, [r0, #1324]	@ 0x52c
	mov	r1, #207	@ 0xcf
	str	r1, [r0, #1328]	@ 0x530
	mov	r1, #208	@ 0xd0
	str	r3, [r0, #1320]	@ 0x528
	str	r3, [r0, #1332]!	@ 0x534
	str	r2, [r0, #4]
	str	r1, [r0, #8]
	pop	{r4, pc}

/* ---- f_009434 @ 0x009434 (436 B) ---- */
	.section .t009434,"ax",%progbits
	.global _f009434
_f009434:
	push	{r4, lr}
	mov	r0, #2
	bl _a008DA4
	ldr	r1, [pc, #412]	@ 0x95e4
	mov	r2, #57	@ 0x39
	mov	ip, #182	@ 0xb6
	mov	r3, #49	@ 0x31
	mov	lr, #183	@ 0xb7
	mov	r4, #187	@ 0xbb
	add	r0, r1, #3072	@ 0xc00
	str	r2, [r1, #3096]	@ 0xc18
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #20
	str	r1, [r0, #32]
	mov	r1, #179	@ 0xb3
	str	r1, [r0, #980]	@ 0x3d4
	mov	r1, #36	@ 0x24
	str	r1, [r0, #1008]	@ 0x3f0
	mov	r1, #1
	str	r1, [r0, #1012]	@ 0x3f4
	mov	r2, #0
	str	ip, [r0, #1016]	@ 0x3f8
	mov	ip, #52	@ 0x34
	str	r2, [r0, #976]	@ 0x3d0
	str	r3, [r0, #972]	@ 0x3cc
	str	ip, [r0, #1020]	@ 0x3fc
	str	r2, [r0, #1024]	@ 0x400
	str	lr, [r0, #1028]	@ 0x404
	mov	lr, #38	@ 0x26
	str	lr, [r0, #1032]	@ 0x408
	mov	lr, #184	@ 0xb8
	str	r1, [r0, #1036]	@ 0x40c
	str	lr, [r0, #1040]	@ 0x410
	mov	lr, #39	@ 0x27
	str	lr, [r0, #1044]	@ 0x414
	mov	lr, #185	@ 0xb9
	str	r1, [r0, #1048]	@ 0x418
	str	lr, [r0, #1052]	@ 0x41c
	mov	lr, #51	@ 0x33
	str	lr, [r0, #1056]	@ 0x420
	mov	lr, #186	@ 0xba
	str	r1, [r0, #1060]	@ 0x424
	str	lr, [r0, #1064]	@ 0x428
	mov	lr, #46	@ 0x2e
	str	r1, [r0, #1072]	@ 0x430
	str	r4, [r0, #1076]	@ 0x434
	mov	r4, #201	@ 0xc9
	str	ip, [r0, #1128]	@ 0x468
	mov	ip, #192	@ 0xc0
	str	lr, [r0, #1068]	@ 0x42c
	str	r1, [r0, #1132]	@ 0x46c
	str	ip, [r0, #1136]	@ 0x470
	mov	ip, #37	@ 0x25
	str	ip, [r0, #1140]	@ 0x474
	mov	ip, #193	@ 0xc1
	str	r1, [r0, #1144]	@ 0x478
	str	ip, [r0, #1148]	@ 0x47c
	mov	ip, #196	@ 0xc4
	str	r2, [r0, #1180]	@ 0x49c
	str	ip, [r0, #1184]	@ 0x4a0
	mov	ip, #53	@ 0x35
	str	ip, [r0, #1212]	@ 0x4bc
	mov	ip, #199	@ 0xc7
	str	r2, [r0, #1216]	@ 0x4c0
	str	ip, [r0, #1220]	@ 0x4c4
	mov	ip, #47	@ 0x2f
	str	lr, [r0, #1176]	@ 0x498
	mov	lr, #200	@ 0xc8
	str	r2, [r0, #1228]	@ 0x4cc
	str	lr, [r0, #1232]	@ 0x4d0
	mov	lr, #48	@ 0x30
	str	r2, [r0, #1240]	@ 0x4d8
	str	r4, [r0, #1244]	@ 0x4dc
	mov	r4, #35	@ 0x23
	str	r4, [r0, #1248]	@ 0x4e0
	mov	r4, #202	@ 0xca
	str	r1, [r0, #1252]	@ 0x4e4
	str	r4, [r0, #1256]	@ 0x4e8
	str	ip, [r0, #1224]	@ 0x4c8
	str	lr, [r0, #1236]	@ 0x4d4
	str	ip, [r0, #1260]	@ 0x4ec
	mov	ip, #203	@ 0xcb
	str	r1, [r0, #1264]	@ 0x4f0
	str	ip, [r0, #1268]	@ 0x4f4
	mov	ip, #204	@ 0xcc
	str	lr, [r0, #1272]	@ 0x4f8
	str	r1, [r0, #1276]	@ 0x4fc
	str	ip, [r0, #1280]	@ 0x500
	str	r3, [r0, #1284]	@ 0x504
	mov	r3, #205	@ 0xcd
	str	r1, [r0, #1288]	@ 0x508
	str	r3, [r0, #1292]	@ 0x50c
	mov	r3, #45	@ 0x2d
	str	r3, [r0, #1296]	@ 0x510
	mov	r3, #206	@ 0xce
	str	r1, [r0, #1300]	@ 0x514
	str	r3, [r0, #1304]	@ 0x518
	mov	r3, #100	@ 0x64
	str	r1, [r0, #1324]	@ 0x52c
	mov	r1, #207	@ 0xcf
	str	r1, [r0, #1328]	@ 0x530
	mov	r1, #208	@ 0xd0
	str	r3, [r0, #1320]	@ 0x528
	str	r3, [r0, #1332]!	@ 0x534
	str	r2, [r0, #4]
	str	r1, [r0, #8]
	pop	{r4, pc}
	subcs	r0, r5, r8, lsl #4

/* ---- f_0095E8 @ 0x0095E8 (816 B) ---- */
	.section .t0095E8,"ax",%progbits
	.global _f0095E8
_f0095E8:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, #3
	mov	r0, r4
	bl _a008DA4
	ldr	r1, [pc, #2292]	@ 0x9ef4
	mov	ip, #39	@ 0x27
	ldr	r0, [pc, #-36]	@ 0x95e4
	mov	r3, #1
	add	r2, r4, r4, lsl #1
	mov	lr, #48	@ 0x30
	str	ip, [r1, #96]!	@ 0x60
	add	r0, r0, r2, lsl #9
	str	r3, [r1, #4]
	str	lr, [r1, #8]
	mov	r1, r3
	add	r4, r1, #29
	add	r2, r1, r1, lsl #1
	add	r2, r0, r2, lsl #2
	str	r4, [r2, #96]	@ 0x60
	add	r4, r1, #48	@ 0x30
	add	r1, r1, #1
	str	r3, [r2, #100]	@ 0x64
	cmp	r1, #9
	str	r4, [r2, #104]	@ 0x68
	ble _a009624
	mov	r1, #57	@ 0x39
	str	r1, [r0, #24]
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #20
	str	r1, [r0, #32]
	mov	r2, #65	@ 0x41
	str	r1, [r0, #216]	@ 0xd8
	mov	r1, #0
	str	r1, [r0, #220]	@ 0xdc
	mov	r4, #178	@ 0xb2
	str	r2, [r0, #224]	@ 0xe0
	mov	r2, #51	@ 0x33
	str	r2, [r0, #360]	@ 0x168
	mov	r2, #77	@ 0x4d
	str	r1, [r0, #364]	@ 0x16c
	mov	r5, #34	@ 0x22
	str	r2, [r0, #368]	@ 0x170
	mov	r2, #4
	str	r2, [r0, #408]	@ 0x198
	mov	r2, #81	@ 0x51
	str	r1, [r0, #412]	@ 0x19c
	mov	r6, #45	@ 0x2d
	str	r2, [r0, #416]	@ 0x1a0
	mov	r2, #29
	str	r2, [r0, #480]	@ 0x1e0
	mov	r2, #87	@ 0x57
	str	r1, [r0, #484]	@ 0x1e4
	mov	sl, #55	@ 0x37
	str	r2, [r0, #488]	@ 0x1e8
	mov	r2, #26
	str	r2, [r0, #516]	@ 0x204
	mov	r2, #90	@ 0x5a
	str	r1, [r0, #520]	@ 0x208
	str	r2, [r0, #524]	@ 0x20c
	mov	r2, #56	@ 0x38
	str	r2, [r0, #948]	@ 0x3b4
	mov	r2, #177	@ 0xb1
	str	r1, [r0, #952]	@ 0x3b8
	str	r2, [r0, #956]	@ 0x3bc
	mov	r2, #32
	str	r1, [r0, #964]	@ 0x3c4
	str	r4, [r0, #968]	@ 0x3c8
	mov	r4, #179	@ 0xb3
	str	r2, [r0, #960]	@ 0x3c0
	str	r2, [r0, #972]	@ 0x3cc
	mov	r2, #2
	str	r2, [r0, #976]	@ 0x3d0
	str	r4, [r0, #980]	@ 0x3d4
	mov	r4, #33	@ 0x21
	str	lr, [r0, #984]	@ 0x3d8
	mov	lr, #180	@ 0xb4
	str	r1, [r0, #988]	@ 0x3dc
	str	lr, [r0, #992]	@ 0x3e0
	mov	lr, #52	@ 0x34
	str	lr, [r0, #996]	@ 0x3e4
	mov	lr, #181	@ 0xb5
	str	r3, [r0, #1000]	@ 0x3e8
	str	lr, [r0, #1004]	@ 0x3ec
	mov	lr, #30
	str	lr, [r0, #1008]	@ 0x3f0
	mov	lr, #182	@ 0xb6
	str	r1, [r0, #1012]	@ 0x3f4
	str	lr, [r0, #1016]	@ 0x3f8
	mov	lr, #183	@ 0xb7
	str	r4, [r0, #1020]	@ 0x3fc
	str	r1, [r0, #1024]	@ 0x400
	str	lr, [r0, #1028]	@ 0x404
	mov	lr, #184	@ 0xb8
	str	r5, [r0, #1032]	@ 0x408
	str	r1, [r0, #1036]	@ 0x40c
	str	lr, [r0, #1040]	@ 0x410
	mov	lr, #185	@ 0xb9
	str	r6, [r0, #1044]	@ 0x414
	str	r1, [r0, #1048]	@ 0x418
	mov	r7, #187	@ 0xbb
	str	lr, [r0, #1052]	@ 0x41c
	mov	lr, #186	@ 0xba
	str	sl, [r0, #1056]	@ 0x420
	mov	r8, #188	@ 0xbc
	str	r1, [r0, #1060]	@ 0x424
	mov	r9, #189	@ 0xbd
	str	lr, [r0, #1064]	@ 0x428
	mov	fp, #190	@ 0xbe
	str	r3, [r0, #1072]	@ 0x430
	mov	lr, #46	@ 0x2e
	str	r7, [r0, #1076]	@ 0x434
	mov	r7, #16
	str	r1, [r0, #1084]	@ 0x43c
	str	r8, [r0, #1088]	@ 0x440
	mov	r8, #35	@ 0x23
	str	r1, [r0, #1096]	@ 0x448
	str	r9, [r0, #1100]	@ 0x44c
	mov	r9, #54	@ 0x36
	str	r3, [r0, #1108]	@ 0x454
	str	fp, [r0, #1112]	@ 0x458
	str	r7, [r0, #1080]	@ 0x438
	str	r8, [r0, #1092]	@ 0x444
	str	r9, [r0, #1104]	@ 0x450
	str	sl, [r0, #1116]	@ 0x45c
	mov	sl, #191	@ 0xbf
	str	lr, [r0, #1068]	@ 0x42c
	str	r3, [r0, #1120]	@ 0x460
	str	sl, [r0, #1124]	@ 0x464
	str	ip, [r0, #1128]	@ 0x468
	mov	ip, #192	@ 0xc0
	str	r2, [r0, #1132]	@ 0x46c
	str	ip, [r0, #1136]	@ 0x470
	mov	ip, #50	@ 0x32
	str	ip, [r0, #1140]	@ 0x474
	mov	ip, #193	@ 0xc1
	str	r1, [r0, #1144]	@ 0x478
	str	ip, [r0, #1148]	@ 0x47c
	mov	ip, #194	@ 0xc2
	str	r9, [r0, #1152]	@ 0x480
	mov	r9, #195	@ 0xc3
	str	r1, [r0, #1156]	@ 0x484
	str	ip, [r0, #1160]	@ 0x488
	mov	ip, #100	@ 0x64
	str	r1, [r0, #1168]	@ 0x490
	str	r9, [r0, #1172]	@ 0x494
	mov	r9, #196	@ 0xc4
	str	lr, [r0, #1176]	@ 0x498
	str	ip, [r0, #1164]	@ 0x48c
	str	r1, [r0, #1180]	@ 0x49c
	str	r9, [r0, #1184]	@ 0x4a0
	str	ip, [r0, #1188]	@ 0x4a4
	mov	ip, #197	@ 0xc5
	str	r3, [r0, #1192]	@ 0x4a8
	str	ip, [r0, #1196]	@ 0x4ac
	str	r7, [r0, #1200]	@ 0x4b0
	str	r3, [r0, #1204]	@ 0x4b4
	mov	r3, #198	@ 0xc6
	str	r3, [r0, #1208]	@ 0x4b8
	mov	r3, #36	@ 0x24
	str	r3, [r0, #1212]	@ 0x4bc
	mov	r3, #199	@ 0xc7
	str	r2, [r0, #1216]	@ 0x4c0
	str	r3, [r0, #1220]	@ 0x4c4
	mov	r3, #200	@ 0xc8
	str	r5, [r0, #1224]	@ 0x4c8
	str	r2, [r0, #1228]	@ 0x4cc
	str	r3, [r0, #1232]	@ 0x4d0
	mov	r3, #201	@ 0xc9
	str	r6, [r0, #1236]	@ 0x4d4
	str	r2, [r0, #1240]	@ 0x4d8
	str	r3, [r0, #1244]	@ 0x4dc
	mov	r3, #38	@ 0x26
	str	r3, [r0, #1248]	@ 0x4e0
	mov	r3, #202	@ 0xca
	str	r2, [r0, #1252]	@ 0x4e4
	str	r3, [r0, #1256]	@ 0x4e8
	mov	r3, #203	@ 0xcb
	str	r4, [r0, #1260]	@ 0x4ec
	str	r2, [r0, #1264]	@ 0x4f0
	str	r3, [r0, #1268]	@ 0x4f4
	mov	r3, #204	@ 0xcc
	str	lr, [r0, #1272]	@ 0x4f8
	str	r2, [r0, #1276]	@ 0x4fc
	str	r3, [r0, #1280]	@ 0x500
	mov	r3, #31
	str	r3, [r0, #1284]	@ 0x504
	mov	r3, #205	@ 0xcd
	str	r2, [r0, #1288]	@ 0x508
	str	r3, [r0, #1292]	@ 0x50c
	mov	r3, #37	@ 0x25
	str	r1, [r0, #1300]	@ 0x514
	mov	r1, #206	@ 0xce
	str	r1, [r0, #1304]	@ 0x518
	mov	r1, #207	@ 0xcf
	str	r1, [r0, #1328]	@ 0x530
	mov	r1, #208	@ 0xd0
	str	r2, [r0, #1324]	@ 0x52c
	str	r3, [r0, #1296]	@ 0x510
	str	r8, [r0, #1320]	@ 0x528
	str	r3, [r0, #1332]!	@ 0x534
	str	r2, [r0, #4]
	str	r1, [r0, #8]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_009918 @ 0x009918 (520 B) ---- */
	.section .t009918,"ax",%progbits
	.global _f009918
_f009918:
	push	{r4, r5, r6, r7, lr}
	mov	r0, #4
	bl _a008DA4
	ldr	r0, [pc, #1484]	@ 0x9ef8
	mov	r1, #57	@ 0x39
	mov	r3, #178	@ 0xb2
	mov	ip, #53	@ 0x35
	mov	lr, #179	@ 0xb3
	mov	r2, #31
	mov	r4, #51	@ 0x33
	mov	r5, #46	@ 0x2e
	str	r1, [r0, #24]
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #20
	str	r1, [r0, #32]
	mov	r1, #1
	str	r1, [r0, #964]	@ 0x3c4
	mov	r6, #195	@ 0xc3
	str	r3, [r0, #968]	@ 0x3c8
	mov	r3, #0
	str	ip, [r0, #972]	@ 0x3cc
	str	r3, [r0, #976]	@ 0x3d0
	str	lr, [r0, #980]	@ 0x3d4
	mov	lr, #36	@ 0x24
	str	lr, [r0, #1008]	@ 0x3f0
	mov	lr, #182	@ 0xb6
	str	r1, [r0, #1012]	@ 0x3f4
	str	lr, [r0, #1016]	@ 0x3f8
	mov	lr, #54	@ 0x36
	str	lr, [r0, #1020]	@ 0x3fc
	mov	lr, #183	@ 0xb7
	str	r1, [r0, #1024]	@ 0x400
	str	lr, [r0, #1028]	@ 0x404
	mov	lr, #38	@ 0x26
	str	lr, [r0, #1032]	@ 0x408
	mov	lr, #184	@ 0xb8
	str	r1, [r0, #1036]	@ 0x40c
	str	lr, [r0, #1040]	@ 0x410
	mov	lr, #39	@ 0x27
	str	lr, [r0, #1044]	@ 0x414
	mov	lr, #185	@ 0xb9
	str	r1, [r0, #1048]	@ 0x418
	str	lr, [r0, #1052]	@ 0x41c
	mov	lr, #186	@ 0xba
	str	r2, [r0, #960]	@ 0x3c0
	str	r4, [r0, #1056]	@ 0x420
	str	r1, [r0, #1060]	@ 0x424
	str	lr, [r0, #1064]	@ 0x428
	mov	lr, #187	@ 0xbb
	str	r5, [r0, #1068]	@ 0x42c
	str	r1, [r0, #1072]	@ 0x430
	str	lr, [r0, #1076]	@ 0x434
	mov	lr, #32
	str	lr, [r0, #1116]	@ 0x45c
	mov	lr, #191	@ 0xbf
	str	r2, [r0, #1128]	@ 0x468
	mov	r2, #2
	str	r1, [r0, #1120]	@ 0x460
	str	lr, [r0, #1124]	@ 0x464
	mov	lr, #192	@ 0xc0
	str	r2, [r0, #1132]	@ 0x46c
	str	lr, [r0, #1136]	@ 0x470
	mov	lr, #37	@ 0x25
	str	lr, [r0, #1140]	@ 0x474
	mov	lr, #193	@ 0xc1
	str	r1, [r0, #1144]	@ 0x478
	str	lr, [r0, #1148]	@ 0x47c
	mov	lr, #50	@ 0x32
	str	r3, [r0, #1168]	@ 0x490
	str	r6, [r0, #1172]	@ 0x494
	str	r5, [r0, #1176]	@ 0x498
	mov	r5, #196	@ 0xc4
	str	lr, [r0, #1164]	@ 0x48c
	str	r3, [r0, #1180]	@ 0x49c
	str	r5, [r0, #1184]	@ 0x4a0
	mov	r5, #197	@ 0xc5
	str	lr, [r0, #1188]	@ 0x4a4
	mov	r6, #199	@ 0xc7
	str	r1, [r0, #1192]	@ 0x4a8
	mov	r7, #200	@ 0xc8
	str	r5, [r0, #1196]	@ 0x4ac
	mov	r5, #35	@ 0x23
	str	r5, [r0, #1200]	@ 0x4b0
	mov	r5, #198	@ 0xc6
	str	r1, [r0, #1204]	@ 0x4b4
	str	r5, [r0, #1208]	@ 0x4b8
	mov	r5, #52	@ 0x34
	str	r3, [r0, #1216]	@ 0x4c0
	str	r6, [r0, #1220]	@ 0x4c4
	mov	r6, #47	@ 0x2f
	str	r2, [r0, #1228]	@ 0x4cc
	str	r7, [r0, #1232]	@ 0x4d0
	mov	r7, #48	@ 0x30
	str	r7, [r0, #1236]	@ 0x4d4
	mov	r7, #201	@ 0xc9
	str	r2, [r0, #1240]	@ 0x4d8
	str	r7, [r0, #1244]	@ 0x4dc
	str	r5, [r0, #1212]	@ 0x4bc
	str	r6, [r0, #1224]	@ 0x4c8
	str	r3, [r0, #1252]	@ 0x4e4
	mov	r3, #202	@ 0xca
	str	r3, [r0, #1256]	@ 0x4e8
	mov	r3, #203	@ 0xcb
	str	r5, [r0, #1260]	@ 0x4ec
	str	r2, [r0, #1264]	@ 0x4f0
	str	r3, [r0, #1268]	@ 0x4f4
	mov	r3, #204	@ 0xcc
	str	lr, [r0, #1272]	@ 0x4f8
	str	r6, [r0, #1248]	@ 0x4e0
	str	r2, [r0, #1276]	@ 0x4fc
	str	r3, [r0, #1280]	@ 0x500
	mov	r3, #205	@ 0xcd
	str	r4, [r0, #1284]	@ 0x504
	str	r2, [r0, #1288]	@ 0x508
	str	r3, [r0, #1292]	@ 0x50c
	mov	r3, #45	@ 0x2d
	str	r3, [r0, #1296]	@ 0x510
	mov	r3, #206	@ 0xce
	str	r1, [r0, #1300]	@ 0x514
	str	r3, [r0, #1304]	@ 0x518
	str	ip, [r0, #1320]	@ 0x528
	str	r1, [r0, #1324]	@ 0x52c
	mov	r1, #207	@ 0xcf
	str	r1, [r0, #1328]	@ 0x530
	mov	r1, #208	@ 0xd0
	str	ip, [r0, #1332]	@ 0x534
	str	r2, [r0, #1336]!	@ 0x538
	str	r1, [r0, #4]
	pop	{r4, r5, r6, r7, pc}

/* ---- f_009B20 @ 0x009B20 (464 B) ---- */
	.section .t009B20,"ax",%progbits
	.global _f009B20
_f009B20:
	push	{r4, r5, r6, r7, lr}
	mov	r0, #4
	bl _a008DA4
	ldr	r0, [pc, #964]	@ 0x9ef8
	mov	r1, #57	@ 0x39
	mov	r2, #178	@ 0xb2
	mov	r3, #55	@ 0x37
	mov	ip, #36	@ 0x24
	mov	lr, #38	@ 0x26
	mov	r4, #184	@ 0xb8
	mov	r5, #185	@ 0xb9
	str	r1, [r0, #24]
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #20
	str	r1, [r0, #32]
	mov	r1, #1
	str	r1, [r0, #964]	@ 0x3c4
	mov	r6, #187	@ 0xbb
	str	r2, [r0, #968]	@ 0x3c8
	mov	r2, #182	@ 0xb6
	str	r3, [r0, #960]	@ 0x3c0
	mov	r7, #193	@ 0xc1
	str	ip, [r0, #1008]	@ 0x3f0
	str	r1, [r0, #1012]	@ 0x3f4
	str	r2, [r0, #1016]	@ 0x3f8
	mov	r2, #183	@ 0xb7
	str	lr, [r0, #1020]	@ 0x3fc
	str	r1, [r0, #1024]	@ 0x400
	str	r2, [r0, #1028]	@ 0x404
	mov	r2, #54	@ 0x36
	str	r1, [r0, #1036]	@ 0x40c
	str	r4, [r0, #1040]	@ 0x410
	mov	r4, #39	@ 0x27
	str	r1, [r0, #1048]	@ 0x418
	str	r5, [r0, #1052]	@ 0x41c
	mov	r5, #51	@ 0x33
	str	r5, [r0, #1056]	@ 0x420
	mov	r5, #186	@ 0xba
	str	r1, [r0, #1060]	@ 0x424
	str	r5, [r0, #1064]	@ 0x428
	mov	r5, #46	@ 0x2e
	str	r1, [r0, #1072]	@ 0x430
	str	r6, [r0, #1076]	@ 0x434
	mov	r6, #53	@ 0x35
	str	r6, [r0, #1116]	@ 0x45c
	mov	r6, #191	@ 0xbf
	str	r1, [r0, #1120]	@ 0x460
	str	r6, [r0, #1124]	@ 0x464
	mov	r6, #31
	str	r6, [r0, #1128]	@ 0x468
	mov	r6, #192	@ 0xc0
	str	r1, [r0, #1132]	@ 0x46c
	str	r6, [r0, #1136]	@ 0x470
	mov	r6, #37	@ 0x25
	str	r1, [r0, #1144]	@ 0x478
	str	r7, [r0, #1148]	@ 0x47c
	mov	r7, #195	@ 0xc3
	str	r2, [r0, #1032]	@ 0x408
	str	r4, [r0, #1044]	@ 0x414
	str	r5, [r0, #1068]	@ 0x42c
	str	r6, [r0, #1140]	@ 0x474
	str	r2, [r0, #1164]	@ 0x48c
	mov	r2, #2
	str	r5, [r0, #1176]	@ 0x498
	mov	r5, #0
	str	r2, [r0, #1168]	@ 0x490
	str	r7, [r0, #1172]	@ 0x494
	mov	r7, #196	@ 0xc4
	str	r3, [r0, #1188]	@ 0x4a4
	mov	r3, #197	@ 0xc5
	str	r2, [r0, #1192]	@ 0x4a8
	str	r3, [r0, #1196]	@ 0x4ac
	mov	r3, #35	@ 0x23
	str	r3, [r0, #1200]	@ 0x4b0
	mov	r3, #198	@ 0xc6
	str	r1, [r0, #1204]	@ 0x4b4
	str	r3, [r0, #1208]	@ 0x4b8
	mov	r3, #47	@ 0x2f
	str	r5, [r0, #1180]	@ 0x49c
	str	r7, [r0, #1184]	@ 0x4a0
	mov	r7, #199	@ 0xc7
	str	r2, [r0, #1216]	@ 0x4c0
	str	r7, [r0, #1220]	@ 0x4c4
	str	lr, [r0, #1224]	@ 0x4c8
	mov	lr, #200	@ 0xc8
	str	r3, [r0, #1212]	@ 0x4bc
	str	r2, [r0, #1228]	@ 0x4cc
	str	lr, [r0, #1232]	@ 0x4d0
	mov	lr, #201	@ 0xc9
	str	r4, [r0, #1236]	@ 0x4d4
	str	r3, [r0, #1248]	@ 0x4e0
	mov	r3, #202	@ 0xca
	str	r5, [r0, #1252]	@ 0x4e4
	str	r2, [r0, #1240]	@ 0x4d8
	str	lr, [r0, #1244]	@ 0x4dc
	str	r3, [r0, #1256]	@ 0x4e8
	mov	r3, #203	@ 0xcb
	str	ip, [r0, #1260]	@ 0x4ec
	str	r2, [r0, #1264]	@ 0x4f0
	str	r3, [r0, #1268]	@ 0x4f4
	mov	r3, #204	@ 0xcc
	str	r6, [r0, #1272]	@ 0x4f8
	str	r2, [r0, #1276]	@ 0x4fc
	str	r3, [r0, #1280]	@ 0x500
	mov	r3, #48	@ 0x30
	str	r2, [r0, #1288]	@ 0x508
	mov	r2, #205	@ 0xcd
	str	r2, [r0, #1292]	@ 0x50c
	mov	r2, #45	@ 0x2d
	str	r1, [r0, #1300]	@ 0x514
	mov	r1, #206	@ 0xce
	str	r3, [r0, #1284]!	@ 0x504
	str	r2, [r0, #12]
	str	r1, [r0, #20]
	pop	{r4, r5, r6, r7, pc}

/* ---- f_009CF0 @ 0x009CF0 (528 B) ---- */
	.section .t009CF0,"ax",%progbits
	.global _f009CF0
_f009CF0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r0, #5
	bl _a008DA4
	ldr	r0, [pc, #504]	@ 0x9efc
	mov	r1, #57	@ 0x39
	mov	r2, #20
	mov	r3, #0
	mov	ip, #179	@ 0xb3
	mov	lr, #187	@ 0xbb
	mov	r4, #56	@ 0x38
	mov	r6, #195	@ 0xc3
	str	r1, [r0, #24]
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #29
	str	r2, [r0, #32]
	mov	r7, #196	@ 0xc4
	str	r1, [r0, #504]	@ 0x1f8
	mov	r1, #89	@ 0x59
	str	r3, [r0, #508]	@ 0x1fc
	mov	r5, #36	@ 0x24
	str	r1, [r0, #512]	@ 0x200
	mov	r1, #28
	str	r1, [r0, #516]	@ 0x204
	mov	r1, #90	@ 0x5a
	str	r3, [r0, #520]	@ 0x208
	str	r1, [r0, #524]	@ 0x20c
	mov	r1, #50	@ 0x32
	str	r1, [r0, #972]	@ 0x3cc
	str	r3, [r0, #976]	@ 0x3d0
	str	ip, [r0, #980]	@ 0x3d4
	mov	ip, #183	@ 0xb7
	str	r1, [r0, #1020]	@ 0x3fc
	mov	r1, #1
	str	r1, [r0, #1024]	@ 0x400
	str	ip, [r0, #1028]	@ 0x404
	mov	ip, #55	@ 0x37
	str	ip, [r0, #1056]	@ 0x420
	mov	ip, #186	@ 0xba
	str	r1, [r0, #1060]	@ 0x424
	str	ip, [r0, #1064]	@ 0x428
	mov	ip, #48	@ 0x30
	str	r3, [r0, #1072]	@ 0x430
	str	lr, [r0, #1076]	@ 0x434
	mov	lr, #189	@ 0xbd
	str	r4, [r0, #1092]	@ 0x444
	str	ip, [r0, #1068]	@ 0x42c
	str	r3, [r0, #1096]	@ 0x448
	str	lr, [r0, #1100]	@ 0x44c
	mov	lr, #191	@ 0xbf
	str	r2, [r0, #1128]	@ 0x468
	mov	r2, #2
	str	r1, [r0, #1120]	@ 0x460
	str	lr, [r0, #1124]	@ 0x464
	mov	lr, #192	@ 0xc0
	str	r2, [r0, #1132]	@ 0x46c
	str	lr, [r0, #1136]	@ 0x470
	mov	lr, #193	@ 0xc1
	str	r1, [r0, #1144]	@ 0x478
	str	lr, [r0, #1148]	@ 0x47c
	mov	lr, #54	@ 0x36
	str	lr, [r0, #1152]	@ 0x480
	mov	lr, #194	@ 0xc2
	str	r1, [r0, #1156]	@ 0x484
	str	lr, [r0, #1160]	@ 0x488
	mov	lr, #100	@ 0x64
	str	r3, [r0, #1168]	@ 0x490
	str	r6, [r0, #1172]	@ 0x494
	mov	r6, #39	@ 0x27
	str	r1, [r0, #1180]	@ 0x49c
	str	r7, [r0, #1184]	@ 0x4a0
	mov	r7, #197	@ 0xc5
	str	r5, [r0, #1116]	@ 0x45c
	str	r6, [r0, #1176]	@ 0x498
	str	ip, [r0, #1140]	@ 0x474
	str	lr, [r0, #1164]	@ 0x48c
	str	r1, [r0, #1192]	@ 0x4a8
	str	r7, [r0, #1196]	@ 0x4ac
	mov	r8, #198	@ 0xc6
	str	r1, [r0, #1204]	@ 0x4b4
	mov	r7, #45	@ 0x2d
	str	r8, [r0, #1208]	@ 0x4b8
	mov	r8, #46	@ 0x2e
	str	r8, [r0, #1212]	@ 0x4bc
	mov	r8, #199	@ 0xc7
	str	r1, [r0, #1216]	@ 0x4c0
	str	r8, [r0, #1220]	@ 0x4c4
	mov	r8, #37	@ 0x25
	str	r8, [r0, #1224]	@ 0x4c8
	mov	r8, #200	@ 0xc8
	str	r2, [r0, #1228]	@ 0x4cc
	str	r8, [r0, #1232]	@ 0x4d0
	mov	r8, #38	@ 0x26
	str	r8, [r0, #1236]	@ 0x4d4
	mov	r8, #201	@ 0xc9
	str	r2, [r0, #1240]	@ 0x4d8
	str	r8, [r0, #1244]	@ 0x4dc
	mov	r8, #53	@ 0x35
	str	r3, [r0, #1252]	@ 0x4e4
	mov	r3, #202	@ 0xca
	str	r3, [r0, #1256]	@ 0x4e8
	mov	r3, #203	@ 0xcb
	str	r5, [r0, #1260]	@ 0x4ec
	str	r2, [r0, #1264]	@ 0x4f0
	str	r3, [r0, #1268]	@ 0x4f4
	mov	r3, #204	@ 0xcc
	str	r6, [r0, #1272]	@ 0x4f8
	str	r7, [r0, #1200]	@ 0x4b0
	str	r8, [r0, #1248]	@ 0x4e0
	str	lr, [r0, #1188]	@ 0x4a4
	str	r2, [r0, #1276]	@ 0x4fc
	str	r3, [r0, #1280]	@ 0x500
	mov	r3, #205	@ 0xcd
	str	ip, [r0, #1284]	@ 0x504
	str	r1, [r0, #1300]	@ 0x514
	mov	r1, #206	@ 0xce
	str	r1, [r0, #1304]	@ 0x518
	mov	r1, #207	@ 0xcf
	str	r2, [r0, #1288]	@ 0x508
	str	r3, [r0, #1292]	@ 0x50c
	str	r4, [r0, #1296]	@ 0x510
	str	lr, [r0, #1320]	@ 0x528
	str	r1, [r0, #1328]	@ 0x530
	mov	r1, #208	@ 0xd0
	str	r7, [r0, #1332]	@ 0x534
	str	r2, [r0, #1324]	@ 0x52c
	str	r2, [r0, #1336]!	@ 0x538
	str	r1, [r0, #4]
	pop	{r4, r5, r6, r7, r8, pc}
	subcs	r1, r5, r8, lsl #8
	subcs	r1, r5, r8, lsl #20
	subcs	r2, r5, r8

/* ---- f_009F00 @ 0x009F00 (464 B) ---- */
	.section .t009F00,"ax",%progbits
	.global _f009F00
_f009F00:
	push	{r4, r5, r6, r7, lr}
	mov	r0, #6
	bl _a008DA4
	ldr	r0, [pc, #2276]	@ 0xa7f8
	mov	r1, #57	@ 0x39
	mov	r3, #186	@ 0xba
	mov	r5, #47	@ 0x2f
	mov	r2, #0
	mov	ip, #45	@ 0x2d
	mov	lr, #56	@ 0x38
	mov	r6, #192	@ 0xc0
	str	r1, [r0, #24]
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #20
	str	r1, [r0, #32]
	mov	r1, #183	@ 0xb7
	str	r1, [r0, #1028]	@ 0x404
	mov	r1, #55	@ 0x37
	str	r1, [r0, #1056]	@ 0x420
	mov	r1, #1
	str	r1, [r0, #1060]	@ 0x424
	mov	r7, #196	@ 0xc4
	str	r3, [r0, #1064]	@ 0x428
	mov	r3, #187	@ 0xbb
	str	r5, [r0, #1068]	@ 0x42c
	mov	r4, #36	@ 0x24
	str	r2, [r0, #1024]	@ 0x400
	str	ip, [r0, #1020]	@ 0x3fc
	str	r2, [r0, #1072]	@ 0x430
	str	r3, [r0, #1076]	@ 0x434
	mov	r3, #189	@ 0xbd
	str	lr, [r0, #1092]	@ 0x444
	str	r2, [r0, #1096]	@ 0x448
	str	r3, [r0, #1100]	@ 0x44c
	mov	r3, #191	@ 0xbf
	str	r1, [r0, #1120]	@ 0x460
	str	r3, [r0, #1124]	@ 0x464
	mov	r3, #31
	str	r3, [r0, #1128]	@ 0x468
	mov	r3, #2
	str	r5, [r0, #1140]	@ 0x474
	mov	r5, #193	@ 0xc1
	str	r1, [r0, #1144]	@ 0x478
	str	r5, [r0, #1148]	@ 0x47c
	mov	r5, #54	@ 0x36
	str	r5, [r0, #1152]	@ 0x480
	mov	r5, #194	@ 0xc2
	str	r1, [r0, #1156]	@ 0x484
	str	r5, [r0, #1160]	@ 0x488
	mov	r5, #100	@ 0x64
	str	r3, [r0, #1132]	@ 0x46c
	str	r6, [r0, #1136]	@ 0x470
	mov	r6, #195	@ 0xc3
	str	r2, [r0, #1168]	@ 0x490
	str	r6, [r0, #1172]	@ 0x494
	mov	r6, #39	@ 0x27
	str	r1, [r0, #1180]	@ 0x49c
	str	r7, [r0, #1184]	@ 0x4a0
	str	r4, [r0, #1116]	@ 0x45c
	str	r5, [r0, #1164]	@ 0x48c
	str	r6, [r0, #1176]	@ 0x498
	str	r5, [r0, #1188]	@ 0x4a4
	mov	r5, #197	@ 0xc5
	str	r1, [r0, #1192]	@ 0x4a8
	str	r5, [r0, #1196]	@ 0x4ac
	str	ip, [r0, #1200]	@ 0x4b0
	mov	ip, #198	@ 0xc6
	str	r1, [r0, #1204]	@ 0x4b4
	str	ip, [r0, #1208]	@ 0x4b8
	mov	ip, #48	@ 0x30
	str	ip, [r0, #1212]	@ 0x4bc
	mov	ip, #199	@ 0xc7
	str	r1, [r0, #1216]	@ 0x4c0
	str	ip, [r0, #1220]	@ 0x4c4
	mov	ip, #37	@ 0x25
	str	ip, [r0, #1224]	@ 0x4c8
	mov	ip, #200	@ 0xc8
	str	r3, [r0, #1228]	@ 0x4cc
	mov	r5, #202	@ 0xca
	str	ip, [r0, #1232]	@ 0x4d0
	mov	ip, #38	@ 0x26
	str	ip, [r0, #1236]	@ 0x4d4
	mov	ip, #201	@ 0xc9
	str	r3, [r0, #1240]	@ 0x4d8
	str	ip, [r0, #1244]	@ 0x4dc
	mov	ip, #50	@ 0x32
	str	r4, [r0, #1260]	@ 0x4ec
	mov	r4, #203	@ 0xcb
	str	r1, [r0, #1252]	@ 0x4e4
	str	r5, [r0, #1256]	@ 0x4e8
	str	r3, [r0, #1264]	@ 0x4f0
	str	r4, [r0, #1268]	@ 0x4f4
	str	r6, [r0, #1272]	@ 0x4f8
	str	ip, [r0, #1248]	@ 0x4e0
	str	r3, [r0, #1276]	@ 0x4fc
	mov	r3, #204	@ 0xcc
	str	r3, [r0, #1280]	@ 0x500
	mov	r3, #205	@ 0xcd
	str	ip, [r0, #1284]	@ 0x504
	str	r2, [r0, #1288]	@ 0x508
	str	r3, [r0, #1292]	@ 0x50c
	mov	r3, #206	@ 0xce
	str	lr, [r0, #1296]	@ 0x510
	str	r1, [r0, #1300]	@ 0x514
	str	r3, [r0, #1304]	@ 0x518
	mov	r3, #53	@ 0x35
	str	r1, [r0, #1324]	@ 0x52c
	mov	r1, #207	@ 0xcf
	str	r1, [r0, #1328]	@ 0x530
	mov	r1, #208	@ 0xd0
	str	r3, [r0, #1320]	@ 0x528
	str	r3, [r0, #1332]!	@ 0x534
	str	r2, [r0, #4]
	str	r1, [r0, #8]
	pop	{r4, r5, r6, r7, pc}

/* ---- f_00A0D0 @ 0x00A0D0 (408 B) ---- */
	.section .t00A0D0,"ax",%progbits
	.global _f00A0D0
_f00A0D0:
	push	{r4, lr}
	mov	r0, #7
	bl _a008DA4
	ldr	r0, [pc, #1816]	@ 0xa7fc
	mov	r1, #57	@ 0x39
	mov	r3, #178	@ 0xb2
	mov	r2, #53	@ 0x35
	mov	ip, #186	@ 0xba
	mov	lr, #187	@ 0xbb
	mov	r4, #191	@ 0xbf
	str	r1, [r0, #24]
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #20
	str	r1, [r0, #32]
	mov	r1, #1
	str	r1, [r0, #964]	@ 0x3c4
	str	r3, [r0, #968]	@ 0x3c8
	mov	r3, #36	@ 0x24
	str	r3, [r0, #1008]	@ 0x3f0
	mov	r3, #182	@ 0xb6
	str	r1, [r0, #1012]	@ 0x3f4
	str	r3, [r0, #1016]	@ 0x3f8
	mov	r3, #183	@ 0xb7
	str	r2, [r0, #960]	@ 0x3c0
	str	r2, [r0, #1020]	@ 0x3fc
	mov	r2, #0
	str	r2, [r0, #1024]	@ 0x400
	str	r3, [r0, #1028]	@ 0x404
	mov	r3, #38	@ 0x26
	str	r3, [r0, #1032]	@ 0x408
	mov	r3, #184	@ 0xb8
	str	r1, [r0, #1036]	@ 0x40c
	str	r3, [r0, #1040]	@ 0x410
	mov	r3, #39	@ 0x27
	str	r3, [r0, #1044]	@ 0x414
	mov	r3, #185	@ 0xb9
	str	r1, [r0, #1048]	@ 0x418
	str	r3, [r0, #1052]	@ 0x41c
	mov	r3, #56	@ 0x38
	str	r1, [r0, #1060]	@ 0x424
	str	ip, [r0, #1064]	@ 0x428
	mov	ip, #46	@ 0x2e
	str	r1, [r0, #1072]	@ 0x430
	str	lr, [r0, #1076]	@ 0x434
	mov	lr, #135	@ 0x87
	str	r2, [r0, #1120]	@ 0x460
	str	r4, [r0, #1124]	@ 0x464
	mov	r4, #31
	str	r4, [r0, #1128]	@ 0x468
	mov	r4, #192	@ 0xc0
	str	r1, [r0, #1132]	@ 0x46c
	str	r4, [r0, #1136]	@ 0x470
	mov	r4, #37	@ 0x25
	str	r4, [r0, #1140]	@ 0x474
	mov	r4, #193	@ 0xc1
	str	r1, [r0, #1144]	@ 0x478
	str	r4, [r0, #1148]	@ 0x47c
	str	r3, [r0, #1056]	@ 0x420
	str	ip, [r0, #1068]	@ 0x42c
	str	lr, [r0, #1116]	@ 0x45c
	str	r3, [r0, #1152]	@ 0x480
	mov	r3, #194	@ 0xc2
	str	r2, [r0, #1156]	@ 0x484
	str	r3, [r0, #1160]	@ 0x488
	mov	r3, #196	@ 0xc4
	str	ip, [r0, #1176]	@ 0x498
	str	r2, [r0, #1180]	@ 0x49c
	str	r3, [r0, #1184]	@ 0x4a0
	mov	r3, #198	@ 0xc6
	str	r1, [r0, #1204]	@ 0x4b4
	str	r3, [r0, #1208]	@ 0x4b8
	mov	r3, #47	@ 0x2f
	str	r3, [r0, #1212]	@ 0x4bc
	mov	r3, #199	@ 0xc7
	str	r2, [r0, #1216]	@ 0x4c0
	str	r3, [r0, #1220]	@ 0x4c4
	mov	r3, #52	@ 0x34
	mov	ip, #202	@ 0xca
	str	r1, [r0, #1252]	@ 0x4e4
	str	ip, [r0, #1256]	@ 0x4e8
	str	r3, [r0, #1248]	@ 0x4e0
	str	lr, [r0, #1200]	@ 0x4b0
	str	r3, [r0, #1284]	@ 0x504
	mov	r3, #205	@ 0xcd
	str	r2, [r0, #1288]	@ 0x508
	str	r3, [r0, #1292]	@ 0x50c
	mov	r3, #45	@ 0x2d
	str	r3, [r0, #1296]	@ 0x510
	mov	r3, #206	@ 0xce
	str	r1, [r0, #1300]	@ 0x514
	str	r3, [r0, #1304]	@ 0x518
	mov	r3, #100	@ 0x64
	str	r1, [r0, #1324]	@ 0x52c
	mov	r1, #207	@ 0xcf
	str	r1, [r0, #1328]	@ 0x530
	mov	r1, #208	@ 0xd0
	str	r3, [r0, #1320]	@ 0x528
	str	r3, [r0, #1332]!	@ 0x534
	str	r2, [r0, #4]
	str	r1, [r0, #8]
	pop	{r4, pc}

/* ---- f_00A268 @ 0x00A268 (488 B) ---- */
	.section .t00A268,"ax",%progbits
	.global _f00A268
_f00A268:
	push	{r4, r5, r6, lr}
	mov	r0, #8
	bl _a008DA4
	ldr	r0, [pc, #1412]	@ 0xa800
	mov	r1, #57	@ 0x39
	mov	r2, #179	@ 0xb3
	mov	ip, #186	@ 0xba
	mov	r3, #0
	mov	lr, #45	@ 0x2d
	mov	r4, #187	@ 0xbb
	mov	r5, #189	@ 0xbd
	str	r1, [r0, #24]
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #20
	str	r1, [r0, #32]
	mov	r1, #32
	str	r1, [r0, #972]	@ 0x3cc
	mov	r1, #2
	str	r1, [r0, #976]	@ 0x3d0
	mov	r6, #195	@ 0xc3
	str	r2, [r0, #980]	@ 0x3d4
	mov	r2, #183	@ 0xb7
	str	r2, [r0, #1028]	@ 0x404
	mov	r2, #55	@ 0x37
	str	r2, [r0, #1056]	@ 0x420
	mov	r2, #1
	str	r2, [r0, #1060]	@ 0x424
	str	ip, [r0, #1064]	@ 0x428
	mov	ip, #48	@ 0x30
	str	r3, [r0, #1024]	@ 0x400
	str	ip, [r0, #1068]	@ 0x42c
	str	lr, [r0, #1020]	@ 0x3fc
	str	r3, [r0, #1072]	@ 0x430
	str	r4, [r0, #1076]	@ 0x434
	mov	r4, #56	@ 0x38
	str	r3, [r0, #1096]	@ 0x448
	str	r5, [r0, #1100]	@ 0x44c
	mov	r5, #36	@ 0x24
	str	r5, [r0, #1116]	@ 0x45c
	mov	r5, #191	@ 0xbf
	str	r2, [r0, #1120]	@ 0x460
	str	r5, [r0, #1124]	@ 0x464
	mov	r5, #31
	str	r5, [r0, #1128]	@ 0x468
	mov	r5, #192	@ 0xc0
	str	r1, [r0, #1132]	@ 0x46c
	str	r5, [r0, #1136]	@ 0x470
	mov	r5, #193	@ 0xc1
	str	ip, [r0, #1140]	@ 0x474
	str	r2, [r0, #1144]	@ 0x478
	str	r5, [r0, #1148]	@ 0x47c
	mov	r5, #54	@ 0x36
	str	r5, [r0, #1152]	@ 0x480
	mov	r5, #194	@ 0xc2
	str	r2, [r0, #1156]	@ 0x484
	str	r5, [r0, #1160]	@ 0x488
	mov	r5, #100	@ 0x64
	str	r3, [r0, #1168]	@ 0x490
	str	r6, [r0, #1172]	@ 0x494
	mov	r6, #39	@ 0x27
	str	r6, [r0, #1176]	@ 0x498
	mov	r6, #196	@ 0xc4
	str	r2, [r0, #1180]	@ 0x49c
	str	r6, [r0, #1184]	@ 0x4a0
	str	r4, [r0, #1092]	@ 0x444
	str	r5, [r0, #1164]	@ 0x48c
	str	r5, [r0, #1188]	@ 0x4a4
	mov	r5, #197	@ 0xc5
	str	r2, [r0, #1192]	@ 0x4a8
	str	r5, [r0, #1196]	@ 0x4ac
	str	lr, [r0, #1200]	@ 0x4b0
	mov	lr, #198	@ 0xc6
	str	r2, [r0, #1204]	@ 0x4b4
	str	lr, [r0, #1208]	@ 0x4b8
	mov	lr, #47	@ 0x2f
	str	r3, [r0, #1216]	@ 0x4c0
	mov	r3, #199	@ 0xc7
	str	r3, [r0, #1220]	@ 0x4c4
	mov	r3, #200	@ 0xc8
	str	lr, [r0, #1212]	@ 0x4bc
	str	r1, [r0, #1228]	@ 0x4cc
	str	r3, [r0, #1232]	@ 0x4d0
	mov	r3, #201	@ 0xc9
	str	ip, [r0, #1236]	@ 0x4d4
	str	lr, [r0, #1224]	@ 0x4c8
	str	r1, [r0, #1240]	@ 0x4d8
	str	r3, [r0, #1244]	@ 0x4dc
	mov	r3, #202	@ 0xca
	str	lr, [r0, #1248]	@ 0x4e0
	str	r2, [r0, #1252]	@ 0x4e4
	str	r3, [r0, #1256]	@ 0x4e8
	mov	r3, #52	@ 0x34
	str	r3, [r0, #1260]	@ 0x4ec
	mov	r3, #203	@ 0xcb
	str	r1, [r0, #1264]	@ 0x4f0
	str	r3, [r0, #1268]	@ 0x4f4
	mov	r3, #50	@ 0x32
	str	r3, [r0, #1272]	@ 0x4f8
	mov	r3, #204	@ 0xcc
	str	r1, [r0, #1276]	@ 0x4fc
	str	r3, [r0, #1280]	@ 0x500
	mov	r3, #33	@ 0x21
	str	r3, [r0, #1284]	@ 0x504
	mov	r3, #205	@ 0xcd
	str	r2, [r0, #1300]	@ 0x514
	mov	r2, #206	@ 0xce
	str	r2, [r0, #1304]	@ 0x518
	mov	r2, #30
	str	r1, [r0, #1288]	@ 0x508
	str	r3, [r0, #1292]	@ 0x50c
	str	r4, [r0, #1296]	@ 0x510
	str	r2, [r0, #1320]	@ 0x528
	mov	r2, #207	@ 0xcf
	str	r1, [r0, #1324]	@ 0x52c
	str	r2, [r0, #1328]	@ 0x530
	mov	r2, #53	@ 0x35
	str	r1, [r0, #1336]	@ 0x538
	mov	r1, #208	@ 0xd0
	str	r2, [r0, #1332]!	@ 0x534
	str	r1, [r0, #8]
	pop	{r4, r5, r6, pc}

/* ---- f_00A450 @ 0x00A450 (452 B) ---- */
	.section .t00A450,"ax",%progbits
	.global _f00A450
_f00A450:
	push	{r4, r5, r6, r7, lr}
	mov	r0, #9
	bl _a008DA4
	ldr	r0, [pc, #928]	@ 0xa804
	mov	r1, #57	@ 0x39
	mov	r3, #20
	mov	lr, #186	@ 0xba
	mov	r2, #0
	mov	ip, #45	@ 0x2d
	mov	r4, #187	@ 0xbb
	mov	r6, #56	@ 0x38
	str	r1, [r0, #24]
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #183	@ 0xb7
	str	r3, [r0, #32]
	mov	r5, #195	@ 0xc3
	str	r1, [r0, #1028]	@ 0x404
	mov	r1, #55	@ 0x37
	str	r1, [r0, #1056]	@ 0x420
	mov	r1, #1
	str	r1, [r0, #1060]	@ 0x424
	mov	r7, #200	@ 0xc8
	str	lr, [r0, #1064]	@ 0x428
	mov	lr, #48	@ 0x30
	str	r2, [r0, #1024]	@ 0x400
	str	ip, [r0, #1020]	@ 0x3fc
	str	lr, [r0, #1068]	@ 0x42c
	str	r2, [r0, #1072]	@ 0x430
	str	r4, [r0, #1076]	@ 0x434
	mov	r4, #189	@ 0xbd
	str	r6, [r0, #1092]	@ 0x444
	str	r2, [r0, #1096]	@ 0x448
	str	r4, [r0, #1100]	@ 0x44c
	mov	r4, #36	@ 0x24
	str	r4, [r0, #1116]	@ 0x45c
	mov	r4, #191	@ 0xbf
	str	r3, [r0, #1128]	@ 0x468
	mov	r3, #2
	str	r1, [r0, #1120]	@ 0x460
	str	r4, [r0, #1124]	@ 0x464
	mov	r4, #192	@ 0xc0
	str	r3, [r0, #1132]	@ 0x46c
	str	r4, [r0, #1136]	@ 0x470
	mov	r4, #193	@ 0xc1
	str	lr, [r0, #1140]	@ 0x474
	str	r1, [r0, #1144]	@ 0x478
	str	r4, [r0, #1148]	@ 0x47c
	mov	r4, #54	@ 0x36
	str	r4, [r0, #1152]	@ 0x480
	mov	r4, #194	@ 0xc2
	str	r1, [r0, #1156]	@ 0x484
	str	r4, [r0, #1160]	@ 0x488
	mov	r4, #100	@ 0x64
	str	r2, [r0, #1168]	@ 0x490
	str	r5, [r0, #1172]	@ 0x494
	mov	r5, #39	@ 0x27
	str	r5, [r0, #1176]	@ 0x498
	mov	r5, #196	@ 0xc4
	str	r1, [r0, #1180]	@ 0x49c
	str	r5, [r0, #1184]	@ 0x4a0
	mov	r5, #199	@ 0xc7
	str	r4, [r0, #1164]	@ 0x48c
	str	r4, [r0, #1188]	@ 0x4a4
	mov	r4, #197	@ 0xc5
	str	r1, [r0, #1192]	@ 0x4a8
	str	r4, [r0, #1196]	@ 0x4ac
	mov	r4, #198	@ 0xc6
	str	ip, [r0, #1200]	@ 0x4b0
	str	r1, [r0, #1204]	@ 0x4b4
	str	r4, [r0, #1208]	@ 0x4b8
	mov	r4, #50	@ 0x32
	str	r3, [r0, #1216]	@ 0x4c0
	str	r5, [r0, #1220]	@ 0x4c4
	mov	r5, #52	@ 0x34
	str	r1, [r0, #1228]	@ 0x4cc
	str	r7, [r0, #1232]	@ 0x4d0
	str	r4, [r0, #1212]	@ 0x4bc
	mov	r7, #201	@ 0xc9
	str	r5, [r0, #1224]	@ 0x4c8
	str	r1, [r0, #1240]	@ 0x4d8
	str	r7, [r0, #1244]	@ 0x4dc
	mov	r7, #202	@ 0xca
	str	r3, [r0, #1252]	@ 0x4e4
	str	r7, [r0, #1256]	@ 0x4e8
	str	r4, [r0, #1236]	@ 0x4d4
	str	r5, [r0, #1248]	@ 0x4e0
	str	r5, [r0, #1260]	@ 0x4ec
	mov	r5, #203	@ 0xcb
	str	r2, [r0, #1264]	@ 0x4f0
	str	r5, [r0, #1268]	@ 0x4f4
	str	r4, [r0, #1272]	@ 0x4f8
	mov	r4, #204	@ 0xcc
	str	r2, [r0, #1276]	@ 0x4fc
	str	r4, [r0, #1280]	@ 0x500
	str	lr, [r0, #1284]	@ 0x504
	mov	lr, #205	@ 0xcd
	str	r1, [r0, #1300]	@ 0x514
	mov	r1, #206	@ 0xce
	str	r1, [r0, #1304]	@ 0x518
	mov	r1, #53	@ 0x35
	str	r1, [r0, #1320]	@ 0x528
	mov	r1, #207	@ 0xcf
	str	r2, [r0, #1324]	@ 0x52c
	str	r1, [r0, #1328]	@ 0x530
	mov	r1, #208	@ 0xd0
	str	ip, [r0, #1332]	@ 0x534
	str	r3, [r0, #1288]	@ 0x508
	str	lr, [r0, #1292]	@ 0x50c
	str	r6, [r0, #1296]	@ 0x510
	str	r3, [r0, #1336]!	@ 0x538
	str	r1, [r0, #4]
	pop	{r4, r5, r6, r7, pc}

/* ---- f_00A614 @ 0x00A614 (504 B) ---- */
	.section .t00A614,"ax",%progbits
	.global _f00A614
_f00A614:
	push	{r4, r5, r6, lr}
	mov	r0, #10
	bl _a008DA4
	ldr	r0, [pc, #480]	@ 0xa808
	mov	r1, #57	@ 0x39
	mov	r2, #2
	mov	ip, #186	@ 0xba
	mov	r3, #0
	mov	lr, #45	@ 0x2d
	mov	r4, #187	@ 0xbb
	mov	r5, #189	@ 0xbd
	str	r1, [r0, #24]
	mov	r1, #254	@ 0xfe
	str	r1, [r0, #28]
	mov	r1, #20
	str	r1, [r0, #32]
	mov	r1, #52	@ 0x34
	str	r1, [r0, #972]	@ 0x3cc
	mov	r1, #179	@ 0xb3
	str	r2, [r0, #976]	@ 0x3d0
	mov	r6, #195	@ 0xc3
	str	r1, [r0, #980]	@ 0x3d4
	mov	r1, #183	@ 0xb7
	str	r1, [r0, #1028]	@ 0x404
	mov	r1, #55	@ 0x37
	str	r1, [r0, #1056]	@ 0x420
	mov	r1, #1
	str	r1, [r0, #1060]	@ 0x424
	str	ip, [r0, #1064]	@ 0x428
	mov	ip, #48	@ 0x30
	str	r3, [r0, #1024]	@ 0x400
	str	ip, [r0, #1068]	@ 0x42c
	str	lr, [r0, #1020]	@ 0x3fc
	str	r3, [r0, #1072]	@ 0x430
	str	r4, [r0, #1076]	@ 0x434
	mov	r4, #56	@ 0x38
	str	r3, [r0, #1096]	@ 0x448
	str	r5, [r0, #1100]	@ 0x44c
	mov	r5, #36	@ 0x24
	str	r5, [r0, #1116]	@ 0x45c
	mov	r5, #191	@ 0xbf
	str	r1, [r0, #1120]	@ 0x460
	str	r5, [r0, #1124]	@ 0x464
	mov	r5, #51	@ 0x33
	str	r5, [r0, #1128]	@ 0x468
	mov	r5, #192	@ 0xc0
	str	r2, [r0, #1132]	@ 0x46c
	str	r5, [r0, #1136]	@ 0x470
	mov	r5, #193	@ 0xc1
	str	ip, [r0, #1140]	@ 0x474
	str	r1, [r0, #1144]	@ 0x478
	str	r5, [r0, #1148]	@ 0x47c
	mov	r5, #54	@ 0x36
	str	r5, [r0, #1152]	@ 0x480
	mov	r5, #194	@ 0xc2
	str	r1, [r0, #1156]	@ 0x484
	str	r5, [r0, #1160]	@ 0x488
	mov	r5, #100	@ 0x64
	str	r3, [r0, #1168]	@ 0x490
	str	r6, [r0, #1172]	@ 0x494
	mov	r6, #39	@ 0x27
	str	r6, [r0, #1176]	@ 0x498
	mov	r6, #196	@ 0xc4
	str	r1, [r0, #1180]	@ 0x49c
	str	r6, [r0, #1184]	@ 0x4a0
	str	r4, [r0, #1092]	@ 0x444
	str	r5, [r0, #1164]	@ 0x48c
	str	r5, [r0, #1188]	@ 0x4a4
	mov	r5, #197	@ 0xc5
	str	r1, [r0, #1192]	@ 0x4a8
	str	r5, [r0, #1196]	@ 0x4ac
	mov	r5, #198	@ 0xc6
	str	lr, [r0, #1200]	@ 0x4b0
	str	r1, [r0, #1204]	@ 0x4b4
	str	r5, [r0, #1208]	@ 0x4b8
	str	lr, [r0, #1212]	@ 0x4bc
	mov	lr, #199	@ 0xc7
	str	r2, [r0, #1216]	@ 0x4c0
	mov	r5, #200	@ 0xc8
	str	lr, [r0, #1220]	@ 0x4c4
	mov	lr, #47	@ 0x2f
	str	r2, [r0, #1228]	@ 0x4cc
	str	r5, [r0, #1232]	@ 0x4d0
	mov	r5, #201	@ 0xc9
	str	ip, [r0, #1236]	@ 0x4d4
	str	lr, [r0, #1224]	@ 0x4c8
	str	r2, [r0, #1240]	@ 0x4d8
	str	r5, [r0, #1244]	@ 0x4dc
	mov	r5, #46	@ 0x2e
	str	r5, [r0, #1248]	@ 0x4e0
	mov	r5, #202	@ 0xca
	str	r1, [r0, #1252]	@ 0x4e4
	str	r5, [r0, #1256]	@ 0x4e8
	mov	r5, #203	@ 0xcb
	str	lr, [r0, #1260]	@ 0x4ec
	mov	lr, #3
	str	r5, [r0, #1268]	@ 0x4f4
	str	ip, [r0, #1272]	@ 0x4f8
	mov	ip, #204	@ 0xcc
	str	lr, [r0, #1264]	@ 0x4f0
	str	ip, [r0, #1280]	@ 0x500
	mov	ip, #50	@ 0x32
	str	r2, [r0, #1288]	@ 0x508
	mov	r2, #205	@ 0xcd
	str	r2, [r0, #1292]	@ 0x50c
	mov	r2, #206	@ 0xce
	str	r4, [r0, #1296]	@ 0x510
	str	r1, [r0, #1300]	@ 0x514
	str	r2, [r0, #1304]	@ 0x518
	mov	r2, #53	@ 0x35
	str	r1, [r0, #1324]	@ 0x52c
	mov	r1, #207	@ 0xcf
	str	r1, [r0, #1328]	@ 0x530
	mov	r1, #208	@ 0xd0
	str	r2, [r0, #1320]	@ 0x528
	str	ip, [r0, #1284]	@ 0x504
	str	lr, [r0, #1276]	@ 0x4fc
	str	r2, [r0, #1332]!	@ 0x534
	str	r3, [r0, #4]!
	str	r1, [r0, #4]
	pop	{r4, r5, r6, pc}
	subcs	r2, r5, r8, lsl #12
	subcs	r2, r5, r8, lsl #24
	subcs	r3, r5, r8, lsl #4
	subcs	r3, r5, r8, lsl #16
	subcs	r3, r5, r8, lsl #28

/* ---- f_00A80C @ 0x00A80C (8 B) ---- */
	.section .t00A80C,"ax",%progbits
	.global _f00A80C
_f00A80C:
	ldr	r0, [pc, #348]	@ 0xa970
	mov	r1, #49152	@ 0xc000

/* ---- f_00A814 @ 0x00A814 (76 B) ---- */
	.section .t00A814,"ax",%progbits
	.global _f00A814
_f00A814:
	push	{r4, lr}
	/* A818: blx	0x5419c */
	.word 0xFA01265F
	ldr	r0, [pc, #336]	@ 0xa974
	mov	r1, #4608	@ 0x1200
	/* A824: blx	0x5419c */
	.word 0xFA01265C
	bl _a0080D8
	bl _a00927C
	bl _a009284
	bl _a009434
	bl _a009CF0
	bl _a0095E8
	bl _a009918
	bl _a00A0D0
	bl _a009F00
	bl _a00A268
	bl _a00A450
	bl _a00A614
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_00A860 @ 0x00A860 (212 B) ---- */
	.section .t00A860,"ax",%progbits
	.global _f00A860
_f00A860:
	ldr	ip, [pc, #264]	@ 0xa970
	add	r2, r2, r2, lsl #1
	push	{r4, r5}
	mov	r3, #0
	add	r2, ip, r2, lsl #9
	cmp	r1, #0
	add	ip, r3, r3, lsl #1
	ldr	r4, [r2, ip, lsl #2]
	beq _a00A8D8
	cmp	r4, r0
	bne _a00A8A4
	add	r5, r2, ip, lsl #2
	ldr	r5, [r5, #8]
	sub	r5, r5, #65	@ 0x41
	cmp	r5, #25
	cmpls	r1, #1
	beq _a00A920
	cmp	r4, r0
	bne _a00A8BC
	add	r5, r2, ip, lsl #2
	ldr	r5, [r5, #4]
	cmp	r5, r1
	beq _a00A920
	cmp	r4, r0
	bne _a00A908
	add	ip, r2, ip, lsl #2
	ldr	ip, [ip, #4]
	cmp	ip, #254	@ 0xfe
	bne _a00A908
	b _a00A920
	cmp	r4, r0
	bne _a00A8F0
	add	r5, r2, ip, lsl #2
	ldr	r5, [r5, #4]
	cmp	r5, #0
	beq _a00A920
	cmp	r4, r0
	bne _a00A908
	add	ip, r2, ip, lsl #2
	ldr	ip, [ip, #4]
	cmp	ip, #254	@ 0xfe
	beq _a00A920
	add	r3, r3, #1
	cmp	r3, #128	@ 0x80
	blt _a00A874
	mvn	r0, #0
	pop	{r4, r5}
	bx	lr
	add	r0, r3, r3, lsl #1
	add	r0, r2, r0, lsl #2
	ldr	r0, [r0, #8]
	pop	{r4, r5}
	bx	lr

/* ---- f_00A934 @ 0x00A934 (68 B) ---- */
	.section .t00A934,"ax",%progbits
	.global _f00A934
_f00A934:
	ldr	r2, [pc, #56]	@ 0xa974
	mov	r1, #0
	add	r3, r1, r1, lsl #3
	ldr	r3, [r2, r3, lsl #2]
	cmp	r3, r0
	bne _a00A95C
	add	r0, r1, r1, lsl #3
	add	r0, r2, r0, lsl #2
	add	r0, r0, #4
	bx	lr
	add	r1, r1, #1
	cmp	r1, #128	@ 0x80
	blt _a00A93C
	mov	r0, #0
	bx	lr
	subcs	r0, r5, r8, lsl #4
	subcs	ip, r5, r8, lsl #4

/* ---- f_00A978 @ 0x00A978 (200 B) ---- */
	.section .t00A978,"ax",%progbits
	.global _f00A978
_f00A978:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [pc, #164]	@ 0xaa2c
	sub	sp, sp, #72	@ 0x48
	ldrh	r0, [r0]
	tst	r0, #2048	@ 0x800
	beq _a00AA24
	mov	r0, #0
	ldr	r4, [pc, #144]	@ 0xaa30
	mov	r1, #100	@ 0x64
	mov	r2, #40	@ 0x28
	mov	r3, #10
	strb	r0, [r4]
	mov	r0, #400	@ 0x190
	strd	r0, [sp]
	mov	r1, #63488	@ 0xf800
	mov	r0, r5
	bl _a034B28
	ldrb	r1, [r4]
	add	r0, r4, #4
	mov	r3, #50	@ 0x32
	mov	r2, r3
	ldr	r1, [r0, r1, lsl #2]
	mov	r0, r5
	bl _a03555C
	ldr	r4, [pc, #80]	@ 0xaa34
	mov	r6, #80	@ 0x50
	add	r1, pc, #76	@ 0x4c
	add	r0, sp, #8
	ldrb	r2, [r4, #2]
	/* A9F0: blx	0x538e4 */
	.word 0xFA0123BB
	mov	r3, #50	@ 0x32
	mov	r2, r6
	add	r1, sp, #8
	mov	r0, r5
	bl _a03555C
	ldr	r1, [r4, #8]
	cmp	r1, #0
	beq _a00AA24
	mov	r3, #50	@ 0x32
	mov	r2, #110	@ 0x6e
	mov	r0, r5
	bl _a03555C
	add	sp, sp, #72	@ 0x48
	pop	{r4, r5, r6, pc}
	addcs	r5, r3, r8, ror #1
	addcs	r0, r0, ip, lsl #3
	/* AA34: strdcs	ip, [r7], r4 */
	.word 0x2087C4F4
	ldmdapl	r2!, {r0, r2, r5, ip, sp}
	andeq	r0, r0, r0

/* ---- f_00AA40 @ 0x00AA40 (148 B) ---- */
	.section .t00AA40,"ax",%progbits
	.global _f00AA40
_f00AA40:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl _a00A860
	mov	r4, r0
	bl _a00A934
	ldr	r1, [pc, #-40]	@ 0xaa34
	strb	r5, [r1, #2]
	str	r0, [r1, #8]
	str	r4, [r1, #4]
	ldrb	r0, [r1]
	add	r0, r0, #1
	strb	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldrb	r0, [r1, #12]
	ldrb	r2, [r1, #5]
	orrs	r1, r0, r2
	beq _a00AAD0
	tst	r2, #34	@ 0x22
	mov	r1, #0
	beq _a00AAA0
	bics	r1, r2, #34	@ 0x22
	moveq	r1, #1
	beq _a00AAC4
	b _a00AAB4
	tst	r2, #64	@ 0x40
	beq _a00AABC
	bics	r1, r2, #64	@ 0x40
	moveq	r1, #2
	beq _a00AAC4
	mov	r1, #255	@ 0xff
	b _a00AAC4
	cmp	r2, #0
	bne _a00AAB4
	ldr	r2, [pc, #-156]	@ 0xaa30
	ldrb	r2, [r2]
	b _a00AA40
	bx	lr

/* ---- f_00AAD4 @ 0x00AAD4 (8 B) ---- */
	.section .t00AAD4,"ax",%progbits
	.global _f00AAD4
_f00AAD4:
	ldr	r1, [pc, #-172]	@ 0xaa30
	mov	r0, #0

/* ---- f_00AADC @ 0x00AADC (32 B) ---- */
	.section .t00AADC,"ax",%progbits
	.global _f00AADC
_f00AADC:
	push	{r4, lr}
	strb	r0, [r1]
	bl _a00A80C
	ldr	r0, [pc]	@ 0xaaf0
	pop	{r4, pc}
	andscs	sl, r0, r4, ror sl
	/* AAF4: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_00AAFC @ 0x00AAFC (48 B) ---- */
	.section .t00AAFC,"ax",%progbits
	.global _f00AAFC
_f00AAFC:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	/* AB04: mrc	15, 0, r0, cr9, cr13, {0} */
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

/* ---- f_00AB2C @ 0x00AB2C (4 B) ---- */
	.section .t00AB2C,"ax",%progbits
	.global _f00AB2C
_f00AB2C:
	b _a00AAFC

/* ---- f_00AB30 @ 0x00AB30 (8 B) ---- */
	.section .t00AB30,"ax",%progbits
	.global _f00AB30
_f00AB30:
	mov	r3, r0
	mov	r0, #0

/* ---- f_00AB38 @ 0x00AB38 (32 B) ---- */
	.section .t00AB38,"ax",%progbits
	.global _f00AB38
_f00AB38:
	push	{r4, lr}
	mov	r2, r0
	cmp	r2, r1
	ldrblt	r4, [r3, r2]
	addlt	r2, r2, #1
	addlt	r0, r4, r0, lsl #8
	blt _a00AB40
	pop	{r4, pc}

/* ---- f_00AB58 @ 0x00AB58 (4 B) ---- */
	.section .t00AB58,"ax",%progbits
	.global _f00AB58
_f00AB58:
	mov	r3, #0

/* ---- f_00AB5C @ 0x00AB5C (48 B) ---- */
	.section .t00AB5C,"ax",%progbits
	.global _f00AB5C
_f00AB5C:
	push	{r4, lr}
	mov	r2, r3
	b _a00AB78
	ldrb	r4, [r0, r2]
	add	r2, r2, #1
	add	r3, r3, r4
	and	r3, r3, #255	@ 0xff
	cmp	r2, r1
	rsbge	r2, r3, #256	@ 0x100
	strbge	r2, [r0, r1]
	blt _a00AB68
	pop	{r4, pc}

/* ---- f_00AB8C @ 0x00AB8C (1004 B) ---- */
	.section .t00AB8C,"ax",%progbits
	.global _f00AB8C
_f00AB8C:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r9, r1
	sub	sp, sp, #1104	@ 0x450
	mov	r7, r2
	moveq	r1, #7
	moveq	r0, #2
	ldr	r5, [sp, #1160]	@ 0x488
	ldr	sl, [sp, #1164]	@ 0x48c
	ldr	r8, [sp, #1168]	@ 0x490
	/* ABB0: bleq	0x127a0 */
	.word 0x0B001EFA
	add	r6, sp, #1024	@ 0x400
	mov	r2, #10
	add	r6, r6, #52	@ 0x34
	mov	r1, #5
	mov	r0, r6
	bl _a0142AC
	ldr	fp, [pc, #888]	@ 0xaf4c
	mov	r0, #189	@ 0xbd
	str	r0, [fp, #12]
	mov	r0, #1
	bl _a04F7C0
	mov	r2, #0
	mov	r0, r6
	mov	r3, r2
	bl _a0142B8
	bl _a014294
	orrs	r0, r5, sl
	mov	r4, #0
	beq _a00AC28
	mov	r0, #1
	bl _a0155B4
	mov	r0, #0
	bl _a014A78
	cmp	r5, #0
	mov	r4, r0
	moveq	r0, #2
	movne	r0, #1
	bl _a001C78
	b _a00AC3C
	cmp	r8, #0
	beq _a00AC3C
	mov	r0, #0
	add	sp, sp, #1120	@ 0x460
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r0, #1
	bl _a001CE8
	mov	r0, #5
	bl _a04F7C0
	mov	r0, #0
	bl _a001CE8
	ldr	r2, [pc, #756]	@ 0xaf50
	add	r8, sp, #1024	@ 0x400
	ldr	r3, [pc, #752]	@ 0xaf54
	add	r8, r8, #52	@ 0x34
	mov	r0, r8
	bl _a0142B8
	bl _a014294
	mov	r0, #215	@ 0xd7
	str	r0, [fp, #12]
	mov	r0, #150	@ 0x96
	bl _a04F7C0
	mov	r0, #218	@ 0xda
	mov	r3, #0
	str	r0, [fp, #12]
	mov	r0, #1
	str	r0, [sp]
	mov	r2, #8
	ldr	r0, [r4]
	mov	r1, #38400	@ 0x9600
	ldr	r5, [r0, #4]
	mov	r0, r4
	blx	r5
	mov	r0, #0
	ldr	r3, [pc, #672]	@ 0xaf58
	mov	r2, r0
	str	r0, [sp, #1036]	@ 0x40c
	str	r0, [sp, #1040]	@ 0x410
	mov	r6, #5
	str	r0, [sp, #1044]	@ 0x414
	str	r0, [sp, #1048]	@ 0x418
	mov	r0, r8
	bl _a0142B8
	bl _a014294
	cmp	r9, #0
	moveq	r1, #7
	moveq	r0, #4
	/* ACE4: bleq	0x127a0 */
	.word 0x0B001EAD
	mov	r8, #0
	mov	r5, r8
	ldr	r0, [r4]
	cmp	r7, #0
	mov	r2, #1
	addne	r1, pc, #600	@ 0x258
	addeq	r1, pc, #600	@ 0x258
	ldr	r3, [r0, #32]
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	add	r1, sp, #1024	@ 0x400
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, r1, #12
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00AD44
	ldrb	r0, [sp, #1036]	@ 0x40c
	cmp	r0, #6
	beq _a00AD58
	add	r5, r5, #1
	cmp	r5, r6
	blt _a00ACF0
	cmp	r8, #0
	beq _a00AE1C
	ldr	r0, [pc, #516]	@ 0xaf64
	bl _a00AB2C
	ldr	r0, [sp, #1116]	@ 0x45c
	mov	r8, #0
	mov	r6, #0
	add	r1, sp, #1024	@ 0x400
	mov	sl, r6
	add	r1, r1, #60	@ 0x3c
	cmp	r0, #0
	ldr	r0, [sp, #1104]	@ 0x450
	movne	r8, #8
	bl _a04A20C
	ldr	r0, [sp, #1084]	@ 0x43c
	cmp	r0, #0
	beq _a00AC34
	add	r0, sp, #1024	@ 0x400
	ldr	r3, [pc, #456]	@ 0xaf68
	mov	r2, #0
	add	r0, r0, #52	@ 0x34
	bl _a0142B8
	bl _a014294
	ldr	r1, [sp, #1080]	@ 0x438
	mov	r2, #99	@ 0x63
	add	r0, sp, #1088	@ 0x440
	bl _a0142AC
	ldr	r1, [sp, #1104]	@ 0x450
	add	r0, sp, #1024	@ 0x400
	mov	r3, r9
	mov	r2, #0
	add	r0, r0, #28
	bl _a014C08
	add	r3, sp, #1024	@ 0x400
	add	r2, r8, #1024	@ 0x400
	add	r3, r3, #28
	mov	r1, #1
	add	r0, sp, #4
	bl _a014DC0
	cmp	r0, #0
	str	r0, [sp]
	movne	r8, #0
	moveq	r4, #1
	movne	r5, r8
	beq _a00AEB4
	ldr	r0, [sp]
	cmp	r5, r0
	addcc	r0, sp, #4
	addcc	r7, r0, r5
	bcc _a00AE38
	b _a00AE74
	cmp	r9, #0
	moveq	r1, #7
	moveq	r0, #5
	/* AE28: bleq	0x127a0 */
	.word 0x0B001E5C
	ldr	r0, [pc, #312]	@ 0xaf6c
	str	r0, [fp, #12]
	b _a00AC30
	ldr	r0, [r4]
	mov	r1, r7
	mov	r2, #1
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #1
	str	r0, [sp, #1096]	@ 0x448
	addeq	r6, r6, #1
	addeq	r5, r5, #1
	streq	r6, [fp, #12]
	beq _a00AE04
	mov	r0, #1
	bl _a04F7C0
	b _a00AE38
	mov	r0, #0
	add	r1, sp, #1024	@ 0x400
	strb	r0, [sp, #1036]	@ 0x40c
	mov	r3, #1000	@ 0x3e8
	ldr	r0, [r4]
	mov	r2, #1
	add	r1, r1, #12
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	cmn	r0, #1
	beq _a00AEB0
	ldrb	r0, [sp, #1036]	@ 0x40c
	cmp	r0, #6
	beq _a00AEF0
	mov	r4, #0
	ldr	r0, [pc, #168]	@ 0xaf64
	bl _a00AB2C
	cmp	r4, #0
	beq _a00AF34
	cmp	r9, #0
	moveq	r1, #7
	moveq	r0, r1
	/* AED0: bleq	0x127a0 */
	.word 0x0B001E32
	ldr	r0, [pc, #148]	@ 0xaf70
	add	r0, r0, r6
	str	r0, [fp, #12]
	mov	r0, #100	@ 0x64
	bl _a014294
	mov	r0, #1
	b _a00AC34
	ldr	r0, [sp]
	add	sl, sl, r0
	ldr	r0, [sp, #1084]	@ 0x43c
	/* AEFC: blx	0x63adc */
	.word 0xFA0162F6
	mov	r5, r0
	mov	r7, r1
	mov	r0, sl
	/* AF0C: blx	0x63adc */
	.word 0xFA0162F2
	mov	r2, r5
	mov	r3, r7
	/* AF18: blx	0x6373c */
	.word 0xFA016207
	mov	r2, r0
	mov	r3, r1
	add	r0, sp, #1088	@ 0x440
	bl _a0142B8
	bl _a014294
	b _a00ADD4
	cmp	r9, #0
	moveq	r1, #7
	moveq	r0, #5
	/* AF40: bleq	0x127a0 */
	.word 0x0B001E16
	ldr	r0, [pc, #40]	@ 0xaf74
	b _a00AE30
	addcs	r0, r0, r0, asr #3
	ldmibls	r9, {r1, r3, r4, r7, r8, fp, ip, pc}
	svccc	0x00c99999
	svccc	0x00e00000
	andeq	r0, r0, r9
	andeq	r0, r0, r7
	/* AF64: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208001D0
	svccc	0x00f00000	@ IMB
	ldrbeq	r4, [sp, #-2942]	@ 0xfffff482
	strteq	r9, [r1], #2976	@ 0xba0
	ldrbeq	r4, [sp, #-3022]	@ 0xfffff432

/* ---- f_00AF78 @ 0x00AF78 (380 B) ---- */
	.section .t00AF78,"ax",%progbits
	.global _f00AF78
_f00AF78:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	sub	sp, sp, #532	@ 0x214
	mov	fp, r3
	mov	sl, r2
	mov	r1, #520	@ 0x208
	ldr	r6, [sp, #572]	@ 0x23c
	mov	r0, sp
	/* AF98: blx	0x5419c */
	.word 0xFA01247F
	mov	r8, #0
	mov	r7, #1
	mov	r5, r8
	add	r9, sp, #520	@ 0x208
	add	r0, pc, #736	@ 0x2e0
	ldm	r0, {r0, r1}
	str	r0, [sp, #520]	@ 0x208
	add	r0, r9, #1
	strb	r6, [sp, #523]	@ 0x20b
	str	r1, [sp, #524]	@ 0x20c
	mov	r1, #3
	bl _a00AB58
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #1
	mov	r1, sp
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	bne _a00AFD4
	ldr	r0, [r4]
	ldr	r1, [r0, #40]	@ 0x28
	mov	r0, r4
	blx	r1
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #520	@ 0x208
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #6
	bne _a00B0E0
	mov	r0, #5
	bl _a04F7C0
	mov	r1, #520	@ 0x208
	mov	r0, sp
	/* B034: blx	0x5419c */
	.word 0xFA012458
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00B088
	mov	r7, sp
	ldrb	r0, [sp, #3]
	cmp	r0, r6
	ldr	r0, [r4]
	beq _a00B0A0
	mov	r2, #1
	add	r1, r7, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	b _a00B0E0
	add	r5, r5, #1
	cmp	r5, r7
	blt _a00AFAC
	cmp	r8, #0
	bne _a00B0EC
	b _a00B0E0
	ldr	r5, [r0, #24]
	mov	r3, #100	@ 0x64
	add	r2, sl, #2
	add	r1, r7, #4
	mov	r0, r4
	blx	r5
	cmn	r0, #1
	beq _a00B0E0
	cmp	r6, #82	@ 0x52
	beq _a00B0EC
	mov	r2, sl
	mov	r1, fp
	add	r0, r7, #4
	/* B0D4: blx	0x53f58 */
	.word 0xFA01239F
	cmp	r0, #0
	beq _a00B0EC
	mov	r0, #0
	add	sp, sp, #532	@ 0x214
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #1
	b _a00B0E4

/* ---- f_00B0F4 @ 0x00B0F4 (440 B) ---- */
	.section .t00B0F4,"ax",%progbits
	.global _f00B0F4
_f00B0F4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r1
	sub	sp, sp, #100	@ 0x64
	mov	r4, r0
	mov	r6, r3
	mov	r7, r2
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* B114: blx	0x5419c */
	.word 0xFA012420
	mov	r0, #1
	and	fp, r8, #255	@ 0xff
	str	r0, [sp, #96]	@ 0x60
	mov	r0, #0
	mov	r5, r0
	str	r0, [sp, #92]	@ 0x5c
	lsr	r0, r8, #24
	lsr	sl, r7, #24
	str	r0, [sp, #88]	@ 0x58
	ubfx	r0, r8, #16, #8
	str	r0, [sp, #84]	@ 0x54
	ubfx	r0, r8, #8, #8
	ubfx	r9, r7, #16, #8
	ubfx	r8, r7, #8, #8
	and	r7, r7, #255	@ 0xff
	str	r0, [sp, #80]	@ 0x50
	add	r0, pc, #316	@ 0x13c
	add	ip, sp, #64	@ 0x40
	ldm	r0, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	mov	r1, #11
	ldr	r0, [sp, #88]	@ 0x58
	strb	r6, [sp, #67]	@ 0x43
	strb	r0, [sp, #68]	@ 0x44
	ldr	r0, [sp, #84]	@ 0x54
	strb	sl, [sp, #72]	@ 0x48
	strb	r0, [sp, #69]	@ 0x45
	ldr	r0, [sp, #80]	@ 0x50
	strb	r9, [sp, #73]	@ 0x49
	strb	r0, [sp, #70]	@ 0x46
	add	r0, sp, #65	@ 0x41
	strb	r8, [sp, #74]	@ 0x4a
	strb	fp, [sp, #71]	@ 0x47
	strb	r7, [sp, #75]	@ 0x4b
	bl _a00AB58
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #1
	mov	r1, sp
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	bne _a00B1AC
	ldr	r0, [r4]
	ldr	r1, [r0, #40]	@ 0x28
	mov	r0, r4
	blx	r1
	ldr	r0, [r4]
	mov	r2, #14
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #14
	beq _a00B208
	mov	r0, #0
	add	sp, sp, #100	@ 0x64
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00B254
	ldrb	r0, [sp, #3]
	cmp	r0, r6
	beq _a00B270
	ldr	r0, [r4]
	mov	r2, #1
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	b _a00B1FC
	ldr	r0, [sp, #96]	@ 0x60
	add	r5, r5, #1
	cmp	r5, r0
	blt _a00B158
	ldr	r0, [sp, #92]	@ 0x5c
	cmp	r0, #0
	beq _a00B200
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	mov	r0, #1
	b _a00B200
	andeq	r0, r1, r1, lsl #1
	andeq	r0, r0, r0, lsl #6
	andeq	r0, r9, r1
	/* B2A0: (zero/跳过区域) */
	.word 0x00000000
	/* B2A4: (zero/跳过区域) */
	.word 0x00000000
	andeq	r0, r0, r0, lsl #6

/* ---- f_00B2AC @ 0x00B2AC (752 B) ---- */
	.section .t00B2AC,"ax",%progbits
	.global _f00B2AC
_f00B2AC:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, #0
	sub	sp, sp, #44	@ 0x2c
	mov	r0, r7
	bl _a0126F0
	mov	r9, #0
	str	r0, [sp, #8]
	b _a00B4E8
	mov	r0, #0
	mov	r5, #32
	mov	r1, r0
	mov	fp, r0
	strd	r0, [sp, #16]
	strd	r0, [sp, #24]
	mov	r0, #30
	str	r0, [sp, #36]	@ 0x24
	rsb	r0, r9, r9, lsl #3
	str	r0, [sp, #32]
	ldr	r1, [sp, #52]	@ 0x34
	add	r0, r1, r0, lsl #2
	str	r0, [sp, #12]
	ldr	r0, [r0, #20]
	cmp	r0, #0
	ldrne	r1, [sp, #12]
	ldrne	r1, [r1, #24]
	cmpne	r1, #0
	beq _a00B4E4
	ldr	r1, [sp, #32]
	ldr	r2, [sp, #52]	@ 0x34
	ldrb	r1, [r2, r1, lsl #2]
	cmp	r1, #32
	beq _a00B4E4
	cmp	r1, #48	@ 0x30
	mov	r1, #0
	moveq	sl, #82	@ 0x52
	movne	sl, #21
	movne	r5, #512	@ 0x200
	strd	r0, [sp, #16]
	b _a00B4C8
	ldr	r2, [sp, #16]
	ldr	r4, [pc, #2920]	@ 0xbebc
	adds	r4, r4, r2
	adc	r2, r3, #0
	str	r4, [sp, #24]
	str	r2, [sp, #28]
	subs	r2, r0, r4
	ldr	r3, [sp, #28]
	sbcs	r2, r1, r3
	mov	r2, #255	@ 0xff
	strdcc	r0, [sp, #24]
	mov	r1, #524288	@ 0x80000
	ldr	r0, [sp, #8]
	/* B37C: blx	0x54138 */
	.word 0xFA01236D
	ldr	r0, [sp, #56]	@ 0x38
	mov	r2, #0
	mov	r1, r2
	bl _a042994
	cmp	r0, #0
	bne _a00B500
	ldr	r0, [sp, #96]	@ 0x60
	ldr	r1, [sp, #16]
	ldr	r2, [sp, #24]
	str	r0, [sp]
	ldr	r0, [sp, #56]	@ 0x38
	ldr	r3, [sp, #8]
	bl _a00DC80
	cmp	r0, #0
	blt _a00B500
	beq _a00B4B0
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #52]	@ 0x34
	ldrb	r0, [r1, r0, lsl #2]
	cmp	r0, #48	@ 0x30
	ldrne	r4, [sp, #16]
	ldrne	r6, [sp, #20]
	beq _a00B508
	b _a00B4A0
	ldr	r0, [sp, #36]	@ 0x24
	mov	r8, #0
	cmp	r0, #0
	ble _a00B470
	ldr	r0, [sp, #24]
	ldr	r2, [sp, #28]
	adds	r1, r4, r5
	adc	r3, r6, r5, asr #31
	subs	r0, r1, r0
	sbcs	r0, r3, r2
	bcc _a00B41C
	ldr	r0, [sp, #24]
	mov	r8, #1
	subs	r0, r0, r4
	adds	r5, r0, #1
	mov	r3, sl
	adds	r0, r4, r5
	mov	r1, r4
	subs	r2, r0, #1
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a00B0F4
	cmp	r0, #0
	beq _a00B4F8
	mov	r2, r5
	stm	sp, {r8, sl}
	ldr	r0, [sp, #16]
	ldr	r1, [sp, #8]
	subs	r0, r4, r0
	add	r3, r0, r1
	ldr	r0, [sp, #44]	@ 0x2c
	mov	r1, r4
	bl _a00AF78
	cmp	r0, #0
	movne	fp, #1
	beq _a00B4F8
	b _a00B478
	cmp	fp, #0
	beq _a00B500
	mov	r0, #70	@ 0x46
	add	r7, r7, #1
	ldr	r1, [pc, #-1340]	@ 0xaf4c
	mul	r0, r7, r0
	ldr	r1, [r1, #4]
	bl _a055148
	add	r0, r0, #30
	bl _a014294
	adds	r4, r4, r5
	adc	r6, r6, r5, asr #31
	ldrd	r0, [sp, #24]
	subs	r0, r4, r0
	sbcs	r0, r6, r1
	bcc _a00B3E0
	ldr	r1, [sp, #16]
	ldr	r0, [sp, #20]
	adds	r1, r1, #524288	@ 0x80000
	adc	r0, r0, #0
	str	r1, [sp, #16]
	str	r0, [sp, #20]
	mov	r1, #0
	ldr	r0, [sp, #12]
	ldr	r0, [r0, #24]
	ldrd	r2, [sp, #16]
	subs	r2, r2, r0
	sbcs	r2, r3, r1
	bcc _a00B348
	add	r9, r9, #1
	ldr	r0, [sp, #48]	@ 0x30
	cmp	r9, r0
	bcc _a00B2CC
	mov	r0, #1
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #0
	b _a00B4F8
	mov	r0, #100	@ 0x64
	bl _a014294
	ldr	r0, [sp, #16]
	mov	r3, #82	@ 0x52
	adds	r2, r0, #47	@ 0x2f
	mov	r1, r0
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a00B0F4
	cmp	r0, #0
	beq _a00B4F8
	mov	r4, #82	@ 0x52
	str	r4, [sp, #4]
	mov	r5, #1
	ldr	r0, [sp, #44]	@ 0x2c
	mov	r2, #48	@ 0x30
	ldr	r1, [sp, #16]
	ldr	r3, [sp, #8]
	str	r5, [sp]
	bl _a00AF78
	ldr	r0, [sp, #16]
	mov	r3, #82	@ 0x52
	adds	r2, r0, #127	@ 0x7f
	adds	r1, r0, #64	@ 0x40
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a00B0F4
	cmp	r0, #0
	beq _a00B4F8
	ldr	r0, [sp, #16]
	str	r4, [sp, #4]
	mov	r2, #64	@ 0x40
	str	r5, [sp]
	adds	r1, r0, #64	@ 0x40
	ldr	r0, [sp, #8]
	add	r3, r0, #64	@ 0x40
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a00AF78
	b _a00B4F4

/* ---- f_00B59C @ 0x00B59C (432 B) ---- */
	.section .t00B59C,"ax",%progbits
	.global _f00B59C
_f00B59C:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r4, r0
	sub	sp, sp, #1104	@ 0x450
	mov	r5, r2
	add	r0, sp, #1024	@ 0x400
	mov	r1, #64	@ 0x40
	add	r0, r0, #8
	/* B5B8: blx	0x5419c */
	.word 0xFA0122F7
	mov	r0, #0
	mov	sl, #1
	mov	r6, r0
	str	r0, [sp, #1096]	@ 0x448
	add	r0, r5, #1
	mov	fp, sp
	ubfx	r9, r0, #8, #8
	and	r8, r0, #255	@ 0xff
	add	r7, sp, r5
	movw	r1, #1026	@ 0x402
	add	r0, fp, #4
	/* B5E8: blx	0x5419c */
	.word 0xFA0122EB
	ldr	r0, [pc, #2252]	@ 0xbec0
	mov	r2, r5
	ldr	r1, [sp, #1116]	@ 0x45c
	ldr	r0, [r0, #4]
	str	r0, [sp]
	strb	r9, [sp, #1]
	ldr	r0, [sp, #1164]	@ 0x48c
	strb	r8, [sp, #2]
	strb	r0, [sp, #3]
	add	r0, fp, #4
	bl _a05405C
	add	r1, r5, #3
	add	r0, fp, #1
	bl _a00AB58
	ldr	r0, [sp, #1160]	@ 0x488
	cmp	r0, #0
	movne	r0, #3
	moveq	r0, #23
	strb	r0, [r7, #5]
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [r4]
	add	r1, sp, #1024	@ 0x400
	mov	r2, #1
	add	r1, r1, #8
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	bne _a00B640
	ldr	r0, [r4]
	ldr	r1, [r0, #40]	@ 0x28
	mov	r0, r4
	blx	r1
	ldr	r0, [r4]
	add	r2, r5, #6
	mov	r1, fp
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	add	r1, r5, #6
	cmp	r0, r1
	beq _a00B6A4
	mov	r0, #0
	add	sp, sp, #1120	@ 0x460
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [r4]
	add	r1, sp, #1024	@ 0x400
	mov	r3, #100	@ 0x64
	mov	r2, #4
	add	r1, r1, #8
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00B704
	ldr	r0, [sp, #1164]	@ 0x48c
	ldrb	r1, [sp, #1035]	@ 0x40b
	cmp	r1, r0
	beq _a00B71C
	ldr	r0, [r4]
	add	r1, sp, #1024	@ 0x400
	mov	r2, #1
	add	r1, r1, #12
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	b _a00B698
	add	r6, r6, #1
	cmp	r6, sl
	blt _a00B5E0
	ldr	r0, [sp, #1096]	@ 0x448
	cmp	r0, #0
	beq _a00B69C
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [r4]
	add	r1, sp, #1024	@ 0x400
	mov	r3, #100	@ 0x64
	mov	r2, #2
	add	r1, r1, #8
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	mov	r0, #1
	b _a00B69C

/* ---- f_00B74C @ 0x00B74C (424 B) ---- */
	.section .t00B74C,"ax",%progbits
	.global _f00B74C
_f00B74C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r1
	sub	sp, sp, #100	@ 0x64
	mov	r4, r0
	mov	r6, r3
	mov	r7, r2
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* B76C: blx	0x5419c */
	.word 0xFA01228A
	mov	r0, #1
	and	fp, r8, #255	@ 0xff
	str	r0, [sp, #96]	@ 0x60
	mov	r0, #0
	mov	r5, r0
	str	r0, [sp, #92]	@ 0x5c
	lsr	r0, r8, #24
	lsr	sl, r7, #24
	str	r0, [sp, #88]	@ 0x58
	ubfx	r0, r8, #16, #8
	str	r0, [sp, #84]	@ 0x54
	ubfx	r0, r8, #8, #8
	ubfx	r9, r7, #16, #8
	ubfx	r8, r7, #8, #8
	and	r7, r7, #255	@ 0xff
	str	r0, [sp, #80]	@ 0x50
	ldr	r0, [pc, #1804]	@ 0xbec4
	add	ip, sp, #64	@ 0x40
	ldm	r0, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	mov	r1, #11
	ldr	r0, [sp, #88]	@ 0x58
	strb	r6, [sp, #67]	@ 0x43
	strb	r0, [sp, #68]	@ 0x44
	ldr	r0, [sp, #84]	@ 0x54
	strb	sl, [sp, #72]	@ 0x48
	strb	r0, [sp, #69]	@ 0x45
	ldr	r0, [sp, #80]	@ 0x50
	strb	r9, [sp, #73]	@ 0x49
	strb	r0, [sp, #70]	@ 0x46
	add	r0, sp, #65	@ 0x41
	strb	r8, [sp, #74]	@ 0x4a
	strb	fp, [sp, #71]	@ 0x47
	strb	r7, [sp, #75]	@ 0x4b
	bl _a00AB58
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #1
	mov	r1, sp
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	bne _a00B804
	ldr	r0, [r4]
	ldr	r1, [r0, #40]	@ 0x28
	mov	r0, r4
	blx	r1
	ldr	r0, [r4]
	mov	r2, #14
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #14
	beq _a00B860
	mov	r0, #0
	add	sp, sp, #100	@ 0x64
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00B8B4
	ldrb	r0, [sp, #3]
	cmp	r0, r6
	beq _a00B8D0
	ldr	r0, [r4]
	mov	r2, #1
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	b _a00B854
	ldr	r0, [sp, #96]	@ 0x60
	add	r5, r5, #1
	cmp	r5, r0
	blt _a00B7B0
	ldr	r0, [sp, #92]	@ 0x5c
	cmp	r0, #0
	beq _a00B858
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	mov	r0, #1
	b _a00B858

/* ---- f_00B8F4 @ 0x00B8F4 (624 B) ---- */
	.section .t00B8F4,"ax",%progbits
	.global _f00B8F4
_f00B8F4:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	fp, #0
	sub	sp, sp, #28
	mov	r0, fp
	bl _a0126F0
	str	r0, [sp, #8]
	mov	r0, #0
	b _a00BB4C
	ldr	r1, [sp, #36]	@ 0x24
	rsb	r0, r0, r0, lsl #3
	str	r0, [sp, #20]
	add	r0, r1, r0, lsl #2
	str	r0, [sp, #16]
	ldr	r4, [r0, #20]
	cmp	r4, #0
	ldrne	r0, [r0, #24]
	cmpne	r0, #0
	beq _a00BB44
	ldr	r0, [sp, #20]
	ldrb	r0, [r1, r0, lsl #2]
	cmp	r0, #32
	movne	r8, #0
	beq _a00BB44
	b _a00BB30
	ldr	r2, [pc, #1376]	@ 0xbebc
	adds	r6, r4, r2
	adc	r9, r8, #0
	subs	r2, r0, r6
	rscs	r1, r9, #0
	mov	r2, #255	@ 0xff
	movcc	r6, r0
	ldr	r0, [sp, #8]
	movcc	r9, #0
	mov	r1, #524288	@ 0x80000
	/* B97C: blx	0x54138 */
	.word 0xFA0121ED
	ldr	r0, [sp, #40]	@ 0x28
	mov	r2, #0
	mov	r1, r2
	bl _a042994
	cmp	r0, #0
	bne _a00B9BC
	ldr	r0, [sp, #80]	@ 0x50
	ldr	r3, [sp, #8]
	mov	r2, r6
	mov	r1, r4
	str	r0, [sp]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a00DC80
	cmp	r0, #0
	bge _a00B9C8
	mov	r0, #0
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	beq _a00BB28
	ldr	r0, [sp, #20]
	ldr	r1, [sp, #36]	@ 0x24
	ldrb	r0, [r1, r0, lsl #2]
	cmp	r0, #48	@ 0x30
	beq _a00BA98
	ldr	r0, [sp, #28]
	mov	sl, #512	@ 0x200
	mov	r3, #19
	mov	r2, r6
	mov	r1, r4
	bl _a00B74C
	cmp	r0, #0
	movne	r5, r4
	movne	r7, r8
	beq _a00B9C0
	b _a00BA88
	adds	r2, r5, sl
	mov	r0, #0
	adc	r1, r7, r0
	subs	r2, r2, r6
	sbcs	r1, r1, r9
	bcc _a00BA30
	subs	r1, r6, r5
	adds	sl, r1, #1
	mov	r0, #1
	mov	r1, #19
	mov	r2, sl
	strd	r0, [sp]
	subs	r0, r5, r4
	ldr	r1, [sp, #8]
	add	r3, r0, r1
	ldr	r0, [sp, #28]
	mov	r1, r5
	bl _a00B59C
	cmp	r0, #0
	beq _a00B9C0
	add	fp, fp, #1
	ldr	r1, [pc, #-2844]	@ 0xaf4c
	add	r0, fp, fp, lsl #2
	lsl	r0, r0, #2
	ldr	r1, [r1, #4]
	bl _a055148
	cmp	r0, #20
	addcc	r0, r0, #10
	/* BA7C: blcc	0x14294 */
	.word 0x3B002204
	adds	r5, r5, sl
	adc	r7, r7, #0
	subs	r0, r5, r6
	sbcs	r0, r7, r9
	bcc _a00BA0C
	b _a00BB28
	ldr	r0, [sp, #28]
	adds	r2, r4, #47	@ 0x2f
	mov	r3, #81	@ 0x51
	mov	r1, r4
	bl _a00B74C
	cmp	r0, #0
	beq _a00B9C0
	ldr	r0, [sp, #28]
	ldr	r3, [sp, #8]
	mov	r6, #81	@ 0x51
	mov	r7, #1
	mov	r2, #48	@ 0x30
	mov	r1, r4
	str	r6, [sp, #4]
	str	r7, [sp]
	bl _a00B59C
	cmp	r0, #0
	beq _a00B9C0
	ldr	r0, [sp, #28]
	adds	r1, r4, #64	@ 0x40
	adds	r2, r4, #127	@ 0x7f
	mov	r5, r1
	mov	r3, #81	@ 0x51
	bl _a00B74C
	cmp	r0, #0
	beq _a00B9C0
	ldr	r0, [sp, #8]
	mov	r1, r5
	mov	r2, #64	@ 0x40
	str	r6, [sp, #4]
	add	r3, r0, #64	@ 0x40
	ldr	r0, [sp, #28]
	str	r7, [sp]
	bl _a00B59C
	cmp	r0, #0
	beq _a00B9C0
	adds	r4, r4, #524288	@ 0x80000
	adc	r8, r8, #0
	ldr	r0, [sp, #16]
	ldr	r0, [r0, #24]
	subs	r2, r4, r0
	sbcs	r2, r8, #0
	bcc _a00B954
	ldr	r0, [sp, #12]
	add	r0, r0, #1
	str	r0, [sp, #12]
	ldr	r1, [sp, #32]
	cmp	r0, r1
	movcs	r0, #1
	bcc _a00B914
	b _a00B9C0

/* ---- f_00BB64 @ 0x00BB64 (328 B) ---- */
	.section .t00BB64,"ax",%progbits
	.global _f00BB64
_f00BB64:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	sub	sp, sp, #88	@ 0x58
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* BB78: blx	0x5419c */
	.word 0xFA012187
	add	r0, pc, #836	@ 0x344
	ldr	r1, [pc, #824]	@ 0xbec0
	mov	r8, #1
	ldr	r0, [r0]
	mov	r4, r8
	str	r0, [sp, #80]	@ 0x50
	ldrd	r0, [r1, #8]
	strd	r0, [sp, #72]	@ 0x48
	mov	r7, #0
	mov	r5, r7
	cmp	r5, r8
	bge _a00BC60
	add	r0, pc, #792	@ 0x318
	ldm	r0, {r0, r1}
	strd	r0, [sp, #64]	@ 0x40
	add	r0, sp, #80	@ 0x50
	mov	r1, #4
	ldrb	r0, [r0, r4]
	strb	r0, [sp, #68]	@ 0x44
	add	r0, sp, #65	@ 0x41
	bl _a00AB58
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r6]
	mov	r2, #7
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r6
	blx	r3
	cmp	r0, #7
	bne _a00BCA4
	mov	r0, #2
	bl _a04F7C0
	add	r0, sp, #72	@ 0x48
	mov	r1, #10
	ldr	r0, [r0, r4, lsl #2]
	bl _a055148
	mov	r3, r0
	ldr	r0, [r6]
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r6
	blx	ip
	cmn	r0, #1
	addeq	r5, r5, #1
	beq _a00BBA4
	ldrb	r0, [sp, #3]
	cmp	r0, #80	@ 0x50
	beq _a00BC68
	ldr	r0, [r6]
	mov	r2, #1
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r6
	blx	r3
	b _a00BCA4
	cmp	r7, #0
	beq _a00BCA4
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r6]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r6
	blx	r5
	add	r4, r4, #1
	cmp	r4, #2
	movge	r0, #1
	blt _a00BB9C
	add	sp, sp, #88	@ 0x58
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	b _a00BC9C

/* ---- f_00BCAC @ 0x00BCAC (628 B) ---- */
	.section .t00BCAC,"ax",%progbits
	.global _f00BCAC
_f00BCAC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	fp, r1
	sub	sp, sp, #84	@ 0x54
	mov	r4, r0
	mov	r7, r2
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* BCC8: blx	0x5419c */
	.word 0xFA012133
	mov	r9, #1
	mov	r5, #0
	mov	sl, sp
	b _a00BEFC
	add	r0, pc, #496	@ 0x1f0
	ldm	r0, {r0, r1}
	strd	r0, [sp, #64]	@ 0x40
	add	r0, pc, #492	@ 0x1ec
	ldm	r0, {r0, r1}
	strb	r5, [sp, #68]	@ 0x44
	strd	r0, [sp, #72]	@ 0x48
	mov	r1, #4
	add	r0, sp, #65	@ 0x41
	bl _a00AB58
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #7
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #7
	bne _a00BF18
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00BEE4
	ldrb	r0, [sp, #3]
	cmp	r0, #84	@ 0x54
	bne _a00BF18
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	add	r1, sl, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00BEE4
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #72	@ 0x48
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #6
	bne _a00BF18
	mov	r0, #2
	bl _a04F7C0
	mov	r2, #170	@ 0xaa
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* BDC4: blx	0x54138 */
	.word 0xFA0120DB
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00BEE4
	ldrb	r0, [sp, #3]
	cmp	r0, #84	@ 0x54
	beq _a00BE18
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, sl, #4
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	b _a00BF18
	mov	r0, #10
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #200	@ 0xc8
	mov	r2, #17
	add	r1, sl, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00BEE4
	rsb	r6, r5, r5, lsl #3
	ldrb	r0, [sp, #4]
	mov	r1, #4
	strb	r0, [r7, r6, lsl #2]
	add	r0, sl, #5
	bl _a00AB30
	add	r6, r7, r6, lsl #2
	mov	r1, #4
	str	r0, [r6, #4]
	add	r0, sl, #9
	bl _a00AB30
	str	r0, [r6, #8]
	mov	r1, #4
	add	r0, sl, #13
	bl _a00AB30
	str	r0, [r6, #12]
	mov	r1, #4
	add	r0, sl, #17
	bl _a00AB30
	str	r0, [r6, #16]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	add	r1, sl, #21
	ldr	r6, [r0, #24]
	mov	r0, r4
	blx	r6
	b _a00BEF8
	/* BEBC: strdeq	pc, [r7], -pc	@ <UNPREDICTABLE> */
	.word 0x0007FFFF
	ldrshcs	r4, [r6], -r4	@ <UNPREDICTABLE>
	/* BEC4: mulscs	r0, ip, r2 */
	.word 0x2010B29C
	andeq	r0, r0, r0, lsr #32
	andpl	r0, r2, r1
	andeq	r0, r3, r0
	strpl	r0, [r2], #-1
	andeq	r0, r3, r0
	strpl	r0, [r1], #-129	@ 0xffffff7f
	andeq	r0, r0, fp, lsr #7
	add	r6, r6, #1
	cmp	r6, r9
	blt _a00BCDC
	cmp	r8, #0
	beq _a00BF18
	add	r5, r5, #1
	cmp	r5, fp
	movcc	r8, #0
	movcs	r0, #1
	movcc	r6, r8
	bcc _a00BEE8
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #0
	b _a00BF10

/* ---- f_00BF20 @ 0x00BF20 (412 B) ---- */
	.section .t00BF20,"ax",%progbits
	.global _f00BF20
_f00BF20:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r1
	sub	sp, sp, #76	@ 0x4c
	mov	r4, r0
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* BF38: blx	0x5419c */
	.word 0xFA012097
	mov	r7, #0
	mov	r6, #1
	mov	r5, r7
	mov	r8, sp
	add	r0, pc, #616	@ 0x268
	ldm	r0, {r0, r1}
	strd	r0, [sp, #64]	@ 0x40
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #6
	bne _a00C0B4
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C070
	ldrb	r0, [sp, #3]
	cmp	r0, #83	@ 0x53
	bne _a00C0B4
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	add	r1, r8, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C070
	mov	r0, #129	@ 0x81
	strb	r0, [sp, #64]	@ 0x40
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #6
	bne _a00C0B4
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C070
	ldrb	r0, [sp, #3]
	cmp	r0, #83	@ 0x53
	bne _a00C0B4
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, r8, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	ldrbne	r0, [sp, #4]
	strne	r0, [r9]
	bne _a00C084
	add	r5, r5, #1
	cmp	r5, r6
	blt _a00BF4C
	cmp	r7, #0
	beq _a00C0B4
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	mov	r0, #1
	add	sp, sp, #76	@ 0x4c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mov	r0, #0
	b _a00C0AC

/* ---- f_00C0BC @ 0x00C0BC (288 B) ---- */
	.section .t00C0BC,"ax",%progbits
	.global _f00C0BC
_f00C0BC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #88	@ 0x58
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C0D0: blx	0x5419c */
	.word 0xFA012031
	mov	r8, #0
	mov	r7, #1
	mov	r4, r8
	mov	r2, #24
	add	r1, pc, #216	@ 0xd8
	add	r0, sp, #64	@ 0x40
	bl _a0541EC
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r2, #22
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r5
	blx	r3
	cmp	r0, #22
	bne _a00C1B4
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	r6, [r0, #24]
	mov	r0, r5
	blx	r6
	cmn	r0, #1
	beq _a00C170
	ldrb	r0, [sp, #3]
	cmp	r0, #48	@ 0x30
	beq _a00C184
	ldr	r0, [r5]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	add	r1, sp, #4
	ldr	r4, [r0, #24]
	mov	r0, r5
	blx	r4
	b _a00C1B4
	add	r4, r4, #1
	cmp	r4, r7
	blt _a00C0E0
	cmp	r8, #0
	beq _a00C1B4
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r4, [r0, #24]
	mov	r0, r5
	blx	r4
	mov	r0, #1
	add	sp, sp, #88	@ 0x58
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	b _a00C1AC
	movwpl	r0, #4097	@ 0x1001
	andeq	r0, r0, ip, lsr #7
	andscc	r0, r1, r1
	/* C1C8: @ <UNDEFINED> instruction: 0xffffffff */
	.word 0xFFFFFFFF
	/* C1CC: @ <UNDEFINED> instruction: 0xffffffff */
	.word 0xFFFFFFFF
	/* C1D0: @ <UNDEFINED> instruction: 0xffffffff */
	.word 0xFFFFFFFF
	/* C1D4: @ <UNDEFINED> instruction: 0xffffffff */
	.word 0xFFFFFFFF
	andeq	r0, r0, pc, asr #7

/* ---- f_00C1DC @ 0x00C1DC (400 B) ---- */
	.section .t00C1DC,"ax",%progbits
	.global _f00C1DC
_f00C1DC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #72	@ 0x48
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C1F0: blx	0x5419c */
	.word 0xFA011FE9
	mov	r7, #0
	mov	r6, #1
	mov	r5, r7
	mov	r8, sp
	add	r0, pc, #576	@ 0x240
	ldm	r0, {r0, r1}
	strd	r0, [sp, #64]	@ 0x40
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #6
	bne _a00C364
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C320
	ldrb	r0, [sp, #3]
	cmp	r0, #44	@ 0x2c
	bne _a00C364
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	add	r1, r8, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C320
	mov	r0, #129	@ 0x81
	strb	r0, [sp, #64]	@ 0x40
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #6
	bne _a00C364
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C320
	ldrb	r0, [sp, #3]
	cmp	r0, #44	@ 0x2c
	bne _a00C364
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, r8, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	bne _a00C334
	add	r5, r5, #1
	cmp	r5, r6
	blt _a00C204
	cmp	r7, #0
	beq _a00C364
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	mov	r0, #1
	add	sp, sp, #72	@ 0x48
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	b _a00C35C

/* ---- f_00C36C @ 0x00C36C (240 B) ---- */
	.section .t00C36C,"ax",%progbits
	.global _f00C36C
_f00C36C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #72	@ 0x48
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C380: blx	0x5419c */
	.word 0xFA011F85
	mov	r8, #0
	mov	r7, #1
	mov	r4, r8
	add	r1, pc, #188	@ 0xbc
	ldrd	r0, [r1]
	strd	r0, [sp, #64]	@ 0x40
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r2, #6
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r5
	blx	r3
	cmp	r0, #6
	bne _a00C444
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	r6, [r0, #24]
	mov	r0, r5
	blx	r6
	cmn	r0, #1
	beq _a00C400
	ldrb	r0, [sp, #3]
	cmp	r0, #0
	beq _a00C414
	b _a00C444
	add	r4, r4, #1
	cmp	r4, r7
	blt _a00C390
	cmp	r8, #0
	beq _a00C444
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r4, [r0, #24]
	mov	r0, r5
	blx	r4
	mov	r0, #1
	add	sp, sp, #72	@ 0x48
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	b _a00C43C
	/* C44C: stccs	0, cr0, [r1], {1} */
	.word 0x2C010001
	/* C450: ldrdeq	r0, [r0], -r3 */
	.word 0x000003D3
	andeq	r0, r1, r1
	/* C458: strdeq	r0, [r0], -pc	@ <UNPREDICTABLE> */
	.word 0x000003FF

/* ---- f_00C45C @ 0x00C45C (244 B) ---- */
	.section .t00C45C,"ax",%progbits
	.global _f00C45C
_f00C45C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #80	@ 0x50
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C470: blx	0x5419c */
	.word 0xFA011F49
	mov	r7, #0
	mov	r6, #1
	mov	r4, r7
	add	r8, sp, #64	@ 0x40
	add	r1, pc, #660	@ 0x294
	add	r3, sp, #64	@ 0x40
	ldm	r1, {r0, r1, r2}
	stm	r3, {r0, r1, r2}
	mov	r1, #7
	add	r0, r8, #1
	bl _a00AB58
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r2, #10
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r5
	blx	r3
	cmp	r0, #10
	bne _a00C548
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r5
	blx	ip
	cmn	r0, #1
	beq _a00C504
	ldrb	r0, [sp, #3]
	cmp	r0, #52	@ 0x34
	beq _a00C518
	b _a00C548
	add	r4, r4, #1
	cmp	r4, r6
	blt _a00C484
	cmp	r7, #0
	beq _a00C548
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r4, [r0, #24]
	mov	r0, r5
	blx	r4
	mov	r0, #1
	add	sp, sp, #80	@ 0x50
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	b _a00C540

/* ---- f_00C550 @ 0x00C550 (492 B) ---- */
	.section .t00C550,"ax",%progbits
	.global _f00C550
_f00C550:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #80	@ 0x50
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C564: blx	0x5419c */
	.word 0xFA011F0C
	mov	r7, #0
	mov	r6, #1
	mov	r5, r7
	mov	r8, sp
	add	r0, pc, #428	@ 0x1ac
	add	ip, sp, #64	@ 0x40
	ldm	r0, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #14
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #14
	bne _a00C718
	mov	r0, #2
	bl _a04F7C0
	mov	r2, #255	@ 0xff
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C5C4: blx	0x54138 */
	.word 0xFA011EDB
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C6D4
	ldrb	r0, [sp, #3]
	cmp	r0, #50	@ 0x32
	bne _a00C718
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	add	r1, r8, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C6D4
	mov	r0, #129	@ 0x81
	strb	r0, [sp, #64]	@ 0x40
	mov	r0, #1
	strb	r0, [sp, #66]	@ 0x42
	mov	r1, #3
	add	r0, sp, #65	@ 0x41
	bl _a00AB58
	mov	r0, #3
	strb	r0, [sp, #69]	@ 0x45
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #6
	bne _a00C718
	mov	r0, #2
	bl _a04F7C0
	mov	r2, #255	@ 0xff
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C67C: blx	0x54138 */
	.word 0xFA011EAD
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C6D4
	ldrb	r0, [sp, #3]
	cmp	r0, #50	@ 0x32
	bne _a00C718
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #8
	add	r1, r8, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	bne _a00C6E8
	add	r5, r5, #1
	cmp	r5, r6
	blt _a00C578
	cmp	r7, #0
	beq _a00C718
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	mov	r0, #1
	add	sp, sp, #80	@ 0x50
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	b _a00C710
	strcc	r0, [r5], #-1
	sbceq	r0, r2, r0, lsl #2
	andeq	r0, r0, r4, lsl #6
	andcc	r0, r9, #1
	eoreq	pc, r4, r0, lsl #8
	andeq	r2, lr, r7, lsl #14
	andeq	r0, r0, r1, ror r3

/* ---- f_00C73C @ 0x00C73C (240 B) ---- */
	.section .t00C73C,"ax",%progbits
	.global _f00C73C
_f00C73C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #72	@ 0x48
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C750: blx	0x5419c */
	.word 0xFA011E91
	mov	r8, #0
	mov	r7, #1
	mov	r4, r8
	add	r1, pc, #628	@ 0x274
	ldrd	r0, [r1]
	strd	r0, [sp, #64]	@ 0x40
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r2, #7
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r5
	blx	r3
	cmp	r0, #7
	bne _a00C824
	mov	r0, #2
	bl _a04F7C0
	mov	r2, #255	@ 0xff
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C7A8: blx	0x54138 */
	.word 0xFA011E62
	ldr	r0, [r5]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	r6, [r0, #24]
	mov	r0, r5
	blx	r6
	cmn	r0, #1
	beq _a00C7E0
	ldrb	r0, [sp, #3]
	cmp	r0, #54	@ 0x36
	beq _a00C7F4
	b _a00C824
	add	r4, r4, #1
	cmp	r4, r7
	blt _a00C760
	cmp	r8, #0
	beq _a00C824
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r5]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r4, [r0, #24]
	mov	r0, r5
	blx	r4
	mov	r0, #1
	add	sp, sp, #72	@ 0x48
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	b _a00C81C

/* ---- f_00C82C @ 0x00C82C (448 B) ---- */
	.section .t00C82C,"ax",%progbits
	.global _f00C82C
_f00C82C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #72	@ 0x48
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C840: blx	0x5419c */
	.word 0xFA011E55
	mov	r7, #0
	mov	r6, #1
	mov	r5, r7
	mov	r8, sp
	add	r0, pc, #392	@ 0x188
	ldm	r0, {r0, r1}
	strd	r0, [sp, #64]	@ 0x40
	mov	r0, #5
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #6
	bne _a00C9D4
	mov	r0, #2
	bl _a04F7C0
	mov	r2, #255	@ 0xff
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C89C: blx	0x54138 */
	.word 0xFA011E25
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C990
	ldrb	r0, [sp, #3]
	cmp	r0, #56	@ 0x38
	bne _a00C9D4
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	add	r1, r8, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C990
	mov	r0, #129	@ 0x81
	strb	r0, [sp, #64]	@ 0x40
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #64	@ 0x40
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	cmp	r0, #6
	bne _a00C9D4
	mov	r0, #10
	bl _a04F7C0
	mov	r2, #255	@ 0xff
	mov	r1, #64	@ 0x40
	mov	r0, sp
	/* C938: blx	0x54138 */
	.word 0xFA011DFE
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00C990
	ldrb	r0, [sp, #3]
	cmp	r0, #56	@ 0x38
	bne _a00C9D4
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #24
	add	r1, r8, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	bne _a00C9A4
	add	r5, r5, #1
	cmp	r5, r6
	blt _a00C854
	cmp	r7, #0
	beq _a00C9D4
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	mov	r0, #1
	add	sp, sp, #72	@ 0x48
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	b _a00C9CC
	strcc	r0, [r2], -r1
	andeq	ip, r3, r1, lsl #14
	stmdacc	r1, {r0}
	andeq	r0, r0, r7, asr #7

/* ---- f_00C9EC @ 0x00C9EC (296 B) ---- */
	.section .t00C9EC,"ax",%progbits
	.global _f00C9EC
_f00C9EC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r0
	sub	sp, sp, #80	@ 0x50
	mov	r1, #60	@ 0x3c
	add	r0, sp, #4
	/* CA00: blx	0x5419c */
	.word 0xFA011DE5
	ldr	r0, [pc, #-2892]	@ 0xbec0
	add	r1, pc, #964	@ 0x3c4
	mov	r9, #30
	ldr	r0, [r0]
	str	r0, [sp]
	mov	r0, #0
	str	r0, [sp, #64]	@ 0x40
	mov	r8, r0
	ldr	r1, [r1]
	mov	r4, r0
	str	r1, [sp, #72]	@ 0x48
	add	r1, pc, #928	@ 0x3a0
	ldr	r1, [r1]
	str	r1, [sp, #68]	@ 0x44
	add	r0, sp, #72	@ 0x48
	mov	r5, #0
	add	sl, r0, r4
	cmp	r5, r9
	bge _a00CAC8
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [r6]
	mov	r1, sl
	mov	r2, #1
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r6
	blx	r3
	cmp	r0, #1
	str	r0, [sp, #64]	@ 0x40
	bne _a00CB0C
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r6]
	mov	r3, #2
	mov	r2, #1
	mov	r1, sp
	ldr	r7, [r0, #24]
	mov	r0, r6
	blx	r7
	cmn	r0, #1
	str	r0, [sp, #64]	@ 0x40
	addeq	r5, r5, #1
	beq _a00CA48
	add	r1, sp, #68	@ 0x44
	ldrb	r0, [sp]
	ldrb	r1, [r1, r4]
	cmp	r0, r1
	moveq	r8, #1
	beq _a00CAD0
	cmp	r8, #0
	beq _a00CB0C
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r6]
	mov	r3, #100	@ 0x64
	mov	r2, #4
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r6
	blx	r5
	add	r4, r4, #1
	cmp	r4, #2
	movge	r0, #1
	blt _a00CA3C
	add	sp, sp, #80	@ 0x50
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #0
	b _a00CB04

/* ---- f_00CB14 @ 0x00CB14 (720 B) ---- */
	.section .t00CB14,"ax",%progbits
	.global _f00CB14
_f00CB14:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movs	r7, r1
	sub	sp, sp, #252	@ 0xfc
	mov	r4, #0
	moveq	r1, #7
	moveq	r0, #2
	/* CB2C: bleq	0x127a0 */
	.word 0x0B00171B
	mov	r2, #100	@ 0x64
	mov	r1, #0
	add	r0, sp, #244	@ 0xf4
	bl _a0142AC
	mov	r0, #1
	bl _a04F7C0
	mov	r0, #0
	bl _a014A9C
	mov	r5, #1
	mov	r8, r0
	str	r5, [sp]
	mov	r3, #0
	ldr	r0, [r0]
	mov	r2, #8
	mov	r1, #9600	@ 0x2580
	ldr	r6, [r0, #4]
	mov	r0, r8
	blx	r6
	mov	r0, r8
	bl _a00C9EC
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, r8
	bl _a00C82C
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, r8
	bl _a00C73C
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, r8
	bl _a00C550
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, #5
	bl _a014294
	mov	r0, r8
	bl _a00C45C
	cmp	r0, #0
	beq _a00CDCC
	ldr	r0, [r8]
	ldr	r1, [r0, #8]
	mov	r0, r8
	blx	r1
	str	r5, [sp]
	mov	r3, #0
	ldr	r0, [r8]
	mov	r2, #8
	ldr	r1, [pc, #484]	@ 0xcddc
	ldr	r5, [r0, #4]
	mov	r0, r8
	blx	r5
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	mov	r0, #6
	bl _a014294
	mov	r0, r8
	bl _a00C36C
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, #7
	bl _a014294
	mov	r0, r8
	bl _a00C1DC
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, r8
	bl _a00C0BC
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, #8
	bl _a014294
	mov	r5, #0
	add	r1, sp, #232	@ 0xe8
	mov	r0, r8
	str	r5, [sp, #232]	@ 0xe8
	bl _a00BF20
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, #9
	bl _a014294
	mov	r1, #224	@ 0xe0
	add	r0, sp, #8
	/* CC7C: blx	0x5419c */
	.word 0xFA011D46
	ldr	r1, [sp, #232]	@ 0xe8
	add	r2, sp, #8
	mov	r0, r8
	bl _a00BCAC
	cmp	r0, #0
	ldrne	r9, [pc, #324]	@ 0xcde0
	movne	r0, #0
	strne	r0, [r9, #4]
	beq _a00CDCC
	b _a00CD5C
	mov	r0, #0
	str	r0, [sp, #236]	@ 0xec
	mov	r2, r0
	str	r0, [sp, #240]	@ 0xf0
	mov	r1, r0
	ldr	r0, [sp, #252]	@ 0xfc
	bl _a042994
	cmp	r0, #0
	movne	r0, #0
	bne _a00CDCC
	add	r0, sp, #240	@ 0xf0
	rsb	r1, r4, r4, lsl #3
	stm	sp, {r0, r7}
	add	r0, sp, #8
	add	r5, r0, r1, lsl #2
	ldr	r0, [sp, #252]	@ 0xfc
	add	r3, sp, #236	@ 0xec
	ldmib	r5, {r1, r2}
	bl _a00DD88
	ldr	r0, [sp, #236]	@ 0xec
	ldr	sl, [sp, #240]	@ 0xf0
	cmp	r0, sl
	bhi _a00CD58
	ldr	r6, [r5, #16]
	mov	r1, r6
	bl _a055148
	mul	fp, r0, r6
	mov	r1, r6
	mov	r0, sl
	str	fp, [r5, #20]
	bl _a055148
	mla	r0, r0, r6, r6
	sub	r0, r0, #1
	str	r0, [r5, #24]
	sub	r0, r0, fp
	add	r1, r0, #1
	ldr	r2, [r9, #4]
	asr	r0, r1, #31
	add	r0, r1, r0, lsr #23
	lsls	r1, r1, #23
	add	r0, r2, r0, asr #9
	str	r0, [r9, #4]
	addne	r0, r0, #1
	strne	r0, [r9, #4]
	add	r4, r4, #1
	ldr	r0, [sp, #232]	@ 0xe8
	cmp	r4, r0
	bcc _a00CCA8
	mov	r0, r8
	bl _a00BB64
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, #10
	bl _a014294
	ldr	r3, [sp, #252]	@ 0xfc
	add	r2, sp, #8
	ldr	r1, [sp, #232]	@ 0xe8
	mov	r0, r8
	str	r7, [sp]
	bl _a00B8F4
	cmp	r0, #0
	beq _a00CDCC
	ldr	r3, [sp, #252]	@ 0xfc
	ldr	r1, [sp, #232]	@ 0xe8
	add	r2, sp, #8
	mov	r0, r8
	str	r7, [sp]
	bl _a00B2AC
	cmp	r0, #0
	beq _a00CDCC
	mov	r0, #100	@ 0x64
	bl _a014294
	mov	r0, #1
	add	sp, sp, #260	@ 0x104
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	andeq	r5, r0, r0, lsl #10
	andeq	ip, r0, r0, lsl #4
	andeq	ip, r1, r0, lsl #4
	addcs	r0, r0, r0, asr #3

/* ---- f_00CDE4 @ 0x00CDE4 (316 B) ---- */
	.section .t00CDE4,"ax",%progbits
	.global _f00CDE4
_f00CDE4:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mvn	r0, #0
	add	r3, sp, #12
	mov	r2, #5
	str	r0, [sp]
	movw	r1, #65535	@ 0xffff
	ldr	r0, [pc, #-36]	@ 0xcde0
	ldr	r0, [r0, #8]
	bl _a051864
	cmp	r0, #0
	bne _a00CF1C
	ldr	r0, [sp, #12]
	tst	r0, #7
	beq _a00CDE8
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	ldr	r0, [sp, #12]
	add	r4, pc, #596	@ 0x254
	ubfx	r6, r0, #1, #1
	and	r7, r0, #1
	ubfx	r8, r0, #15, #1
	ubfx	r9, r0, #4, #1
	ubfx	r5, r0, #2, #1
	orr	fp, r7, r6
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	mov	r0, #100	@ 0x64
	bl _a04F7C0
	mov	r1, #7
	mov	r0, #1
	bl _a0127A0
	cmp	r8, #0
	addne	r4, pc, #536	@ 0x218
	bne _a00CE88
	cmp	fp, #0
	addne	r4, pc, #544	@ 0x220
	bne _a00CE88
	cmp	r5, #0
	addne	r4, pc, #552	@ 0x228
	add	r1, pc, #576	@ 0x240
	mov	r0, r4
	bl _a040D00
	movs	sl, r0
	beq _a00CEC8
	cmp	r5, #0
	beq _a00CEF0
	mov	r0, #1
	ldr	fp, [pc, #548]	@ 0xd0d4
	strb	r0, [fp]
	ldr	r0, [pc, #544]	@ 0xd0d8
	ldrb	r0, [r0]
	cmp	r0, #0
	moveq	r4, #30
	beq _a00CEE8
	b _a00CEF0
	mov	r0, #5
	bl _a04F7C0
	b _a00CE48
	mov	r0, #10
	bl _a04F7C0
	ldrb	r0, [fp]
	cmp	r0, #1
	bne _a00CEF0
	subs	r4, r4, #1
	bcs _a00CED4
	mov	r3, r9
	mov	r2, r8
	mov	r1, #0
	mov	r0, sl
	str	r5, [sp, #8]
	str	r6, [sp, #4]
	str	r7, [sp]
	bl _a00AB8C
	mov	r0, sl
	bl _a041234
	b _a00CDE8
	pop	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_00CF20 @ 0x00CF20 (16 B) ---- */
	.section .t00CF20,"ax",%progbits
	.global _f00CF20
_f00CF20:
	ldr	r1, [pc, #-328]	@ 0xcde0
	mov	r0, #1
	strb	r0, [r1]
	bx	lr

/* ---- f_00CF30 @ 0x00CF30 (496 B) ---- */
	.section .t00CF30,"ax",%progbits
	.global _f00CF30
_f00CF30:
	push	{r4, r5, r6, lr}
	mov	r2, r1
	ldr	r4, [pc, #-352]	@ 0xcde0
	ldrb	r1, [r4]
	cmp	r1, #0
	popeq	{r4, r5, r6, pc}
	mov	r1, r0
	ldr	r0, [pc, #392]	@ 0xd0dc
	bl _a014028
	movs	r5, r0
	popeq	{r4, r5, r6, pc}
	mov	r1, r0
	add	r0, pc, #376	@ 0x178
	bl _a054268
	cmp	r0, #0
	moveq	r1, #1
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #360	@ 0x168
	bl _a054268
	cmp	r0, #0
	moveq	r1, #2
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #344	@ 0x158
	bl _a054268
	cmp	r0, #0
	moveq	r1, #4
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #328	@ 0x148
	bl _a054268
	cmp	r0, #0
	moveq	r1, #17
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #316	@ 0x13c
	bl _a054268
	cmp	r0, #0
	moveq	r1, #18
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #304	@ 0x130
	bl _a054268
	cmp	r0, #0
	moveq	r1, #20
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #292	@ 0x124
	bl _a054268
	cmp	r0, #0
	movweq	r1, #32769	@ 0x8001
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #280	@ 0x118
	bl _a054268
	cmp	r0, #0
	movweq	r1, #32770	@ 0x8002
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #268	@ 0x10c
	bl _a054268
	cmp	r0, #0
	movweq	r1, #32772	@ 0x8004
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #256	@ 0x100
	bl _a054268
	cmp	r0, #0
	movweq	r1, #32785	@ 0x8011
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #244	@ 0xf4
	bl _a054268
	cmp	r0, #0
	movweq	r1, #32786	@ 0x8012
	beq _a00D07C
	mov	r1, r5
	add	r0, pc, #232	@ 0xe8
	bl _a054268
	cmp	r0, #0
	movweq	r1, #32788	@ 0x8014
	popne	{r4, r5, r6, pc}
	ldr	r0, [r4, #8]
	pop	{r4, r5, r6, lr}
	b _a04FF80
	andeq	r0, r0, r0
	subsvc	r3, ip, #299008	@ 0x49000
	/* D090: ldrbvc	r6, [pc, -pc, ror #26] */
	.word 0x775F6D6F
	ldrbvs	r6, [r4, #-2418]!	@ 0xfffff68e
	/* D098: smcvs	17122	@ 0x42e2 */
	.word 0x61642E72
	andeq	r0, r0, r4, ror r0
	/* D0A0: cmpmi	ip, r9, asr #20 */
	.word 0x415C3A49
	ldrtcc	r3, [r7], -r8, asr #32
	strbmi	r5, [r9], -r8, asr #30
	/* D0AC: cdpcs	3, 5, cr5, cr0, cr4, {2} */
	.word 0x2E505344
	rsbseq	r6, r4, r4, ror #2
	/* D0B4: cmpmi	ip, r9, asr #20 */
	.word 0x415C3A49
	ldmdacc	r6!, {r3, r6, ip, sp}
	strbmi	r4, [r6], #-351	@ 0xfffffea1
	/* D0C0: @ <UNDEFINED> instruction: 0x565f5053 */
	.word 0x565F5053
	eorscc	r3, r0, r0, lsr r0
	strbtvc	r6, [r1], #-1070	@ 0xfffffbd2
	andeq	r0, r0, r0
	andeq	r6, r0, r2, ror r2
	subcs	r0, r5, r5, lsr r0
	subcs	r0, r5, r4, lsr r0
	addcs	ip, r7, r0, lsl #10
	/* D0E0: cmncc	r0, r4, ror #6 */
	.word 0x31707364
	andeq	r7, r0, r5, ror r0
	rsbscc	r7, r0, #100, 6	@ 0x90000001
	andeq	r7, r0, r5, ror r0
	/* D0F0: cmncc	r0, #100, 6	@ 0x90000001 */
	.word 0x33707364
	andeq	r7, r0, r5, ror r0
	/* D0F8: cmncc	r0, r4, ror #6 */
	.word 0x31707364
	/* D0FC: @ <UNDEFINED> instruction: 0x332f7075 */
	.word 0x332F7075
	andeq	r0, r0, r2, lsr r0
	rsbscc	r7, r0, #100, 6	@ 0x90000001
	/* D108: @ <UNDEFINED> instruction: 0x332f7075 */
	.word 0x332F7075
	andeq	r0, r0, r2, lsr r0
	/* D110: cmncc	r0, #100, 6	@ 0x90000001 */
	.word 0x33707364
	/* D114: @ <UNDEFINED> instruction: 0x332f7075 */
	.word 0x332F7075
	andeq	r0, r0, r2, lsr r0
	/* D11C: cmncc	r0, r4, ror #6 */
	.word 0x31707364

/* ---- f_00D120 @ 0x00D120 (12 B) ---- */
	.section .t00D120,"ax",%progbits
	.global _f00D120
_f00D120:
	/* D120: stmdbcc	pc!, {r0, r2, r4, r5, r6, ip, sp, lr}	@ <UNPREDICTABLE> */
	.word 0x392F7075
	andeq	r0, r0, r0
	rsbscc	r7, r0, #100, 6	@ 0x90000001

/* ---- f_00D12C @ 0x00D12C (12 B) ---- */
	.section .t00D12C,"ax",%progbits
	.global _f00D12C
_f00D12C:
	/* D12C: stmdbcc	pc!, {r0, r2, r4, r5, r6, ip, sp, lr}	@ <UNPREDICTABLE> */
	.word 0x392F7075
	andeq	r0, r0, r0
	/* D134: cmncc	r0, #100, 6	@ 0x90000001 */
	.word 0x33707364

/* ---- f_00D138 @ 0x00D138 (44 B) ---- */
	.section .t00D138,"ax",%progbits
	.global _f00D138
_f00D138:
	/* D138: stmdbcc	pc!, {r0, r2, r4, r5, r6, ip, sp, lr}	@ <UNPREDICTABLE> */
	.word 0x392F7075
	andeq	r0, r0, r0
	/* D140: cmncc	r0, r4, ror #6 */
	.word 0x31707364
	/* D144: @ <UNDEFINED> instruction: 0x332f7075 */
	.word 0x332F7075
	eorseq	r2, r9, r2, lsr pc
	rsbscc	r7, r0, #100, 6	@ 0x90000001
	/* D150: @ <UNDEFINED> instruction: 0x332f7075 */
	.word 0x332F7075
	eorseq	r2, r9, r2, lsr pc
	/* D158: cmncc	r0, #100, 6	@ 0x90000001 */
	.word 0x33707364
	/* D15C: @ <UNDEFINED> instruction: 0x332f7075 */
	.word 0x332F7075
	eorseq	r2, r9, r2, lsr pc

/* ---- f_00D164 @ 0x00D164 (4 B) ---- */
	.section .t00D164,"ax",%progbits
	.global _f00D164
_f00D164:
	ldr	r0, [pc, #84]	@ 0xd1c0

/* ---- f_00D168 @ 0x00D168 (100 B) ---- */
	.section .t00D168,"ax",%progbits
	.global _f00D168
_f00D168:
	push	{r1, r2, r3, lr}
	ldm	r0, {r0, r1, r2}
	stm	sp, {r0, r1, r2}
	mov	r1, sp
	mov	r0, #0
	bl _a04E07C
	cmp	r0, #0
	ble _a00D1B8
	ldr	r1, [pc, #-944]	@ 0xcde0
	str	r0, [r1, #8]
	mov	r0, #0
	ldr	r1, [pc, #40]	@ 0xd1c4
	bl _a04F174
	cmp	r0, #0
	ble _a00D1B8
	mov	r1, #0
	bl _a050700
	cmp	r0, #0
	ldreq	r0, [pc, #16]	@ 0xd1c8
	beq _a00D1BC
	mov	r0, #0
	pop	{r1, r2, r3, pc}
	andscs	r4, r6, r0, lsr #2
	andscs	r4, r6, r4, lsl #2
	andscs	ip, r0, r0, lsr pc

/* ---- f_00D1CC @ 0x00D1CC (228 B) ---- */
	.section .t00D1CC,"ax",%progbits
	.global _f00D1CC
_f00D1CC:
	push	{r4, r5, r6, lr}
	mov	r1, #172	@ 0xac
	ldr	r0, [pc, #620]	@ 0xd448
	/* D1D8: blx	0x5419c */
	.word 0xFA011BEF
	ldr	r0, [pc, #616]	@ 0xd44c
	mov	r1, #172	@ 0xac
	/* D1E4: blx	0x5419c */
	.word 0xFA011BEC
	ldr	r0, [pc, #608]	@ 0xd450
	mov	r1, #172	@ 0xac
	/* D1F0: blx	0x5419c */
	.word 0xFA011BE9
	ldr	r0, [pc, #600]	@ 0xd454
	mov	r1, #172	@ 0xac
	/* D1FC: blx	0x5419c */
	.word 0xFA011BE6
	ldr	r0, [pc, #592]	@ 0xd458
	mov	r1, #172	@ 0xac
	/* D208: blx	0x5419c */
	.word 0xFA011BE3
	ldr	r1, [pc, #564]	@ 0xd448
	mov	r0, #172	@ 0xac
	mov	r0, r1
	mov	r4, r0
	mov	r1, #172	@ 0xac
	/* D220: blx	0x5419c */
	.word 0xFA011BDD
	mov	r0, r4
	bl _a05F12C
	ldr	r4, [pc, #552]	@ 0xd45c
	sub	r1, r4, #748	@ 0x2ec
	str	r0, [r4]
	mov	r0, #172	@ 0xac
	mov	r0, r1
	mov	r5, r0
	mov	r1, #172	@ 0xac
	/* D248: blx	0x5419c */
	.word 0xFA011BD3
	mov	r0, r5
	bl _a05F7EC
	str	r0, [r4, #4]
	sub	r1, r4, #556	@ 0x22c
	mov	r0, #172	@ 0xac
	mov	r0, r1
	mov	r1, #1
	bl _a05F3D4
	str	r0, [r4, #8]
	sub	r1, r4, #364	@ 0x16c
	mov	r0, #172	@ 0xac
	mov	r0, r1
	mov	r1, #1
	bl _a05EEB8
	str	r0, [r4, #12]
	sub	r1, r4, #172	@ 0xac
	mov	r0, #172	@ 0xac
	mov	r0, r1
	mov	r5, r0
	mov	r1, #172	@ 0xac
	/* D29C: blx	0x5419c */
	.word 0xFA011BBE
	mov	r0, r5
	bl _a05F2A8
	str	r0, [r4, #16]
	pop	{r4, r5, r6, pc}

/* ---- f_00D2B0 @ 0x00D2B0 (568 B) ---- */
	.section .t00D2B0,"ax",%progbits
	.global _f00D2B0
_f00D2B0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	sub	sp, sp, #16
	bl _a00D1CC
	add	r1, pc, #408	@ 0x198
	mov	r0, sp
	bl _a062D90
	ldr	r8, [pc, #392]	@ 0xd45c
	mov	r1, r0
	ldr	r2, [r8]
	add	r3, r2, #4
	mov	r2, #10
	mov	r0, r3
	bl _a05405C
	add	r1, pc, #376	@ 0x178
	mov	r0, sp
	bl _a062D90
	ldr	r2, [r8, #4]
	mov	r1, r0
	add	r3, r2, #4
	mov	r2, #10
	mov	r0, r3
	bl _a05405C
	add	r1, pc, #348	@ 0x15c
	mov	r0, sp
	bl _a062D90
	ldr	r2, [r8, #8]
	mov	r1, r0
	add	r3, r2, #4
	mov	r2, #10
	mov	r0, r3
	bl _a05405C
	add	r1, pc, #316	@ 0x13c
	mov	r0, sp
	bl _a062D90
	ldr	r2, [r8, #12]
	mov	r1, r0
	add	r3, r2, #4
	mov	r2, #10
	mov	r0, r3
	bl _a05405C
	add	r1, pc, #284	@ 0x11c
	mov	r0, sp
	bl _a062D90
	ldr	r2, [r8, #16]
	mov	r1, r0
	add	r3, r2, #4
	mov	r2, #10
	mov	r0, r3
	bl _a05405C
	ldr	r0, [r8]
	add	r2, pc, #248	@ 0xf8
	add	r1, pc, #252	@ 0xfc
	add	r0, r0, #20
	bl _a05F144
	ldr	r0, [r8, #4]
	add	r2, pc, #228	@ 0xe4
	add	r1, pc, #248	@ 0xf8
	add	r0, r0, #20
	bl _a05F144
	ldr	r0, [r8, #8]
	add	r2, pc, #208	@ 0xd0
	add	r1, pc, #248	@ 0xf8
	add	r0, r0, #20
	bl _a05F144
	ldr	r0, [r8, #12]
	add	r2, pc, #188	@ 0xbc
	add	r1, pc, #244	@ 0xf4
	add	r0, r0, #20
	bl _a05F144
	ldr	r0, [r8, #16]
	add	r2, pc, #168	@ 0xa8
	add	r1, pc, #240	@ 0xf0
	add	r0, r0, #20
	bl _a05F144
	mov	r4, #0
	mov	r7, r4
	add	r1, pc, #236	@ 0xec
	add	r5, r4, r4, lsl #3
	strb	r7, [r6, r5, lsl #3]
	ldr	r0, [r8, r4, lsl #2]
	bl _a05EF80
	ldr	r0, [r8, r4, lsl #2]
	add	r5, r6, r5, lsl #3
	add	r1, r0, #137	@ 0x89
	add	r0, r5, #21
	/* D408: blx	0x53fb8 */
	.word 0xFA011AEA
	ldr	r0, [r8, r4, lsl #2]
	add	r1, r5, #1
	strb	r7, [r0, #169]	@ 0xa9
	str	r7, [r5, #52]	@ 0x34
	str	r7, [r5, #56]	@ 0x38
	ldr	r0, [r8, r4, lsl #2]
	bl _a062304
	ldr	r0, [r8, r4, lsl #2]
	add	r1, r5, #41	@ 0x29
	bl _a0622D8
	add	r4, r4, #1
	cmp	r4, #5
	blt _a00D3E4
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, pc}
	addcs	ip, r7, r0, asr #10
	addcs	ip, r7, r0, lsl #12
	addcs	ip, r7, r0, asr #13
	addcs	ip, r7, r0, lsl #15
	addcs	ip, r7, r0, asr #16
	addcs	ip, r7, ip, ror #17
	/* D460: dvfmiem	f4, f1, #5.0 */
	.word 0x4E49414D
	andeq	r0, r0, r0
	subspl	r4, r3, r4, asr #18
	subseq	r4, r9, ip, asr #2
	subseq	r5, r0, r4, asr #6
	subseq	r4, r2, r3, asr r4
	andeq	r4, r0, r1, asr #12
	stclvs	3, cr7, [r6], #-184	@ 0xffffff48
	andeq	r0, r0, r0
	stmdapl	r4, {r1, r2, r6, sl, ip, lr}^
	ldclmi	0, cr3, [pc, #-196]	@ 0xd3cc
	svcpl	0x004e4941
	andeq	r0, r0, r6, asr r0
	stmdapl	r4, {r1, r2, r6, sl, ip, lr}^
	/* D498: ldrbmi	r3, [pc], #-49	@ 0xd4a0 */
	.word 0x445F3031
	mrrcmi	3, 4, r5, r0, cr9
	/* D4A0: ldrbpl	r5, [pc], -r1, asr #18 */
	.word 0x565F5941
	andeq	r0, r0, r0
	stmdapl	r4, {r1, r2, r6, sl, ip, lr}^
	/* D4AC: ldmdbmi	pc, {r0, r4, r5, ip, sp}^	@ <UNPREDICTABLE> */
	.word 0x495F3031
	subspl	r4, r3, r6, asr #8
	andeq	r5, r0, pc, asr r6
	stmdapl	r4, {r1, r2, r6, sl, ip, lr}^
	/* D4BC: cmppl	pc, #49	@ 0x31 */
	.word 0x535F3031
	/* D4C0: ldrbpl	r5, [pc], -r4, asr #4 */
	.word 0x565F5244
	andeq	r0, r0, r0
	stmdapl	r4, {r1, r2, r6, sl, ip, lr}^
	/* D4CC: cmpmi	pc, r1, lsr r0	@ <UNPREDICTABLE> */
	.word 0x415F3031
	ldrbpl	r4, [r0, #-838]	@ 0xfffffcba
	andeq	r5, r0, pc, asr r6
	strbvs	r6, [ip, #-2374]!	@ 0xfffff6ba
	strbvs	r6, [r8, #-800]!	@ 0xfffffce0
	/* D4E0: vnmulvs.f64	d22, d9, d19 */
	.word 0x6E696B63
	andeq	r0, r0, r7, rrx

/* ---- f_00D4E8 @ 0x00D4E8 (12 B) ---- */
	.section .t00D4E8,"ax",%progbits
	.global _f00D4E8
_f00D4E8:
	ldr	r1, [pc, #488]	@ 0xd6d8
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_00D4F4 @ 0x00D4F4 (552 B) ---- */
	.section .t00D4F4,"ax",%progbits
	.global _f00D4F4
_f00D4F4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	fp, #0
	mov	r9, r1
	mov	r5, r0
	mov	r0, fp
	mov	r8, #2
	add	r1, r0, r0, lsl #3
	add	r0, r0, #1
	cmp	r0, #5
	strb	r8, [r5, r1, lsl #3]
	blt _a00D50C
	add	r0, pc, #436	@ 0x1b4
	bl _a04B654
	ldr	r7, [pc, #-212]	@ 0xd45c
	mov	sl, r0
	mov	r4, #0
	ldr	r0, [r7, r4, lsl #2]
	bl _a05EEF0
	add	r4, r4, #1
	cmp	r4, #5
	blt _a00D534
	mov	r0, sl
	bl _a04BC90
	movs	r6, r0
	beq _a00D5C4
	mov	r1, #32
	ldr	r0, [r6]
	ldrsb	r0, [r0, #11]
	bl _a046934
	cmp	r0, #0
	moveq	r4, #0
	bne _a00D548
	cmp	r9, #0
	beq _a00D590
	add	r0, r4, r4, lsl #3
	add	r0, r5, r0, lsl #3
	ldr	r0, [r0, #52]	@ 0x34
	cmp	r0, #0
	beq _a00D5B4
	add	r0, r6, #10
	/* D594: blx	0x53ffe */
	.word 0xFB011A98
	ldr	r3, [r7, r4, lsl #2]
	mov	r2, r0
	add	r1, r6, #10
	mov	r0, r3
	bl _a05EEFC
	cmp	r0, #0
	bne _a00D548
	add	r4, r4, #1
	cmp	r4, #5
	blt _a00D574
	b _a00D548
	mov	r0, sl
	bl _a04B6FC
	mov	r4, #0
	mov	r9, #1
	mov	sl, #3
	ldr	r0, [r7, r4, lsl #2]
	ldrb	r0, [r0, #87]	@ 0x57
	cmp	r0, #0
	beq _a00D668
	ldr	r0, [r7, r4, lsl #2]
	bl _a05EFAC
	ldr	r0, [r7, r4, lsl #2]
	add	r1, pc, #236	@ 0xec
	bl _a05EED8
	ldr	r0, [r7, r4, lsl #2]
	mov	r2, #0
	ldr	r1, [r0]
	ldr	r3, [r1]
	mov	r1, r2
	blx	r3
	mov	r6, r0
	ldr	r0, [r7, r4, lsl #2]
	mov	r1, r6
	strb	r1, [r0, #54]	@ 0x36
	cmp	r6, #0
	add	r0, r4, r4, lsl #3
	beq _a00D64C
	strb	sl, [r5, r0, lsl #3]
	add	r1, pc, #184	@ 0xb8
	ldr	r0, [r7, r4, lsl #2]
	bl _a05EF80
	ldr	r0, [r7, r4, lsl #2]
	strb	sl, [r0, #169]	@ 0xa9
	b _a00D684
	strb	r9, [r5, r0, lsl #3]
	add	r1, pc, #172	@ 0xac
	ldr	r0, [r7, r4, lsl #2]
	bl _a05EF80
	ldr	r0, [r7, r4, lsl #2]
	strb	r9, [r0, #169]	@ 0xa9
	b _a00D684
	add	r0, r4, r4, lsl #3
	add	r1, pc, #152	@ 0x98
	strb	r8, [r5, r0, lsl #3]
	ldr	r0, [r7, r4, lsl #2]
	bl _a05EF80
	ldr	r0, [r7, r4, lsl #2]
	strb	r8, [r0, #169]	@ 0xa9
	add	r0, r4, r4, lsl #3
	add	r6, r5, r0, lsl #3
	ldr	r0, [r7, r4, lsl #2]
	add	r1, r6, #1
	bl _a062304
	ldr	r0, [r7, r4, lsl #2]
	add	r1, r0, #137	@ 0x89
	add	r0, r6, #21
	/* D6A4: blx	0x53fb8 */
	.word 0xFA011A43
	ldr	r0, [r7, r4, lsl #2]
	add	r1, r6, #41	@ 0x29
	bl _a0622D8
	ldr	r0, [r7, r4, lsl #2]
	add	r1, r0, #44	@ 0x2c
	add	r0, r6, #60	@ 0x3c
	bl _a06241C
	add	r4, r4, #1
	cmp	r4, #5
	blt _a00D5D8
	mov	r0, fp
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* D6D8: ldrdcs	r0, [r0], r8 */
	.word 0x208001D8
	ldrbmi	r3, [ip], -r9, asr #20
	/* D6E0: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	andeq	r0, r0, r0, lsr r0
	ldrbmi	r3, [ip], -r9, asr #20
	/* D6EC: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	andeq	r5, r0, r0, lsr ip
	svcvs	0x00724228
	rsbcs	r6, lr, fp, ror #10
	strbvs	r6, [ip, #-2406]!	@ 0xfffff69a
	andeq	r0, r0, r9, lsr #32
	strbtvs	r6, [r1], #-1362	@ 0xfffffaae
	andeq	r0, r0, r9, ror r0
	rsbcs	r4, pc, r8, lsr #28
	stmdavs	r3!, {r0, r1, r4, r5, r6, r8, sl, ip, sp, lr}^
	stclvs	6, cr6, [r9], #-128	@ 0xffffff80
	andeq	r2, r0, r5, ror #18

/* ---- f_00D71C @ 0x00D71C (200 B) ---- */
	.section .t00D71C,"ax",%progbits
	.global _f00D71C
_f00D71C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mvn	sl, #0
	ldr	fp, [pc, #-84]	@ 0xd6d8
	sub	sp, sp, #12
	ldr	r5, [pc, #-728]	@ 0xd45c
	mov	r6, #4
	mov	r7, #5
	mov	r8, #6
	mov	r9, #1
	str	sl, [sp]
	ldr	r0, [fp, #8]
	add	r3, sp, #4
	mov	r2, #5
	movw	r1, #65535	@ 0xffff
	bl _a051864
	cmp	r0, #0
	moveq	r4, #0
	bne _a00D7DC
	ldr	r0, [r5, r4, lsl #2]
	ldrb	r0, [r0, #136]	@ 0x88
	cmp	r0, #0
	beq _a00D7C4
	ldr	r0, [r5, r4, lsl #2]
	strb	r6, [r0, #169]	@ 0xa9
	mov	r0, #0
	bl _a014294
	ldr	r0, [r5, r4, lsl #2]
	mov	r2, #1
	ldr	r1, [r0]
	ldr	r3, [r1]
	mov	r1, #0
	blx	r3
	cmp	r0, #0
	ldr	r0, [r5, r4, lsl #2]
	addeq	r1, pc, #56	@ 0x38
	addne	r1, pc, #64	@ 0x40
	strbeq	r7, [r0, #169]	@ 0xa9
	strbne	r8, [r0, #169]	@ 0xa9
	ldr	r0, [r5, r4, lsl #2]
	bl _a05EF80
	ldr	r0, [r5, r4, lsl #2]
	strb	r9, [r0, #170]	@ 0xaa
	mov	r0, #0
	bl _a04FE4C
	add	r4, r4, #1
	cmp	r4, #5
	blt _a00D764
	b _a00D740
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_00D7E4 @ 0x00D7E4 (20 B) ---- */
	.section .t00D7E4,"ax",%progbits
	.global _f00D7E4
_f00D7E4:
	stmdbvs	lr!, {r1, r2, r6, r8, fp, sp, lr}^
	strbtvs	r6, [r5], #-2163	@ 0xfffff78d
	andeq	r0, r0, r0
	/* D7F0: stfvse	f6, [r9], #-408	@ 0xfffffe68 */
	.word 0x6C696166
	andeq	r6, r0, r5, ror #8

/* ---- f_00D7F8 @ 0x00D7F8 (440 B) ---- */
	.section .t00D7F8,"ax",%progbits
	.global _f00D7F8
_f00D7F8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r0
	ldr	r8, [pc, #-304]	@ 0xd6d8
	ldr	r7, [pc, #-944]	@ 0xd45c
	ldrb	r0, [r8]
	cmp	r0, #0
	moveq	r4, #0
	beq _a00D8DC
	mov	r0, #0
	bl _a04FE4C
	mov	r4, #0
	ldr	r0, [r7, r4, lsl #2]
	add	r9, r4, r4, lsl #3
	add	r6, r5, r9, lsl #3
	add	r1, r0, #137	@ 0x89
	add	r0, r6, #21
	/* D838: blx	0x53fb8 */
	.word 0xFA0119DE
	ldr	r0, [r7, r4, lsl #2]
	ldrb	r0, [r0, #169]	@ 0xa9
	strb	r0, [r5, r9, lsl #3]
	bl _a0142A0
	str	r0, [r6, #56]	@ 0x38
	add	r1, r6, #1
	ldr	r0, [r7, r4, lsl #2]
	bl _a062304
	ldr	r0, [r7, r4, lsl #2]
	add	r1, r6, #41	@ 0x29
	bl _a0622D8
	add	r4, r4, #1
	cmp	r4, #5
	blt _a00D824
	mov	r5, #0
	mov	r6, #1
	mov	r4, r5
	ldr	r0, [r7, r4, lsl #2]
	ldrb	r0, [r0, #136]	@ 0x88
	cmp	r0, #0
	beq _a00D8B0
	ldr	r0, [r7, r4, lsl #2]
	ldrb	r1, [r0, #170]	@ 0xaa
	cmp	r1, #0
	moveq	r6, #0
	beq _a00D8B0
	ldrb	r0, [r0, #169]	@ 0xa9
	cmp	r0, #5
	movne	r5, #1
	add	r4, r4, #1
	cmp	r4, #5
	blt _a00D880
	cmp	r6, #0
	beq _a00D9A8
	mov	r0, #0
	strb	r0, [r8]
	cmp	r5, #0
	moveq	r0, #1
	movne	r0, #2
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r6, r4, r4, lsl #3
	ldrb	r0, [r5, r6, lsl #3]
	cmp	r0, #1
	bne _a00D908
	add	r0, r5, r6, lsl #3
	ldr	r0, [r0, #52]	@ 0x34
	cmp	r0, #0
	bne _a00D908
	ldr	r0, [r7, r4, lsl #2]
	add	r1, pc, #168	@ 0xa8
	bl _a05EF80
	add	r0, r5, r6, lsl #3
	ldr	r0, [r0, #52]	@ 0x34
	cmp	r0, #0
	ldr	r0, [r7, r4, lsl #2]
	movne	r1, #1
	moveq	r1, #0
	bl _a05EFC0
	ldr	r0, [r7, r4, lsl #2]
	ldrb	r0, [r0, #136]	@ 0x88
	cmp	r0, #0
	beq _a00D940
	ldr	r0, [r7, r4, lsl #2]
	add	r1, pc, #124	@ 0x7c
	bl _a05EF80
	add	r4, r4, #1
	cmp	r4, #5
	blt _a00D8DC
	mov	r0, #1
	strb	r0, [r8]
	mov	r1, r0
	ldr	r0, [r8, #8]
	bl _a04FF80
	mov	r4, #0
	ldr	r0, [r7, r4, lsl #2]
	add	r1, r0, #137	@ 0x89
	add	r0, r4, r4, lsl #3
	add	r6, r5, r0, lsl #3
	add	r0, r6, #21
	/* D978: blx	0x53fb8 */
	.word 0xFA01198E
	bl _a0142A0
	str	r0, [r6, #56]	@ 0x38
	add	r1, r6, #1
	ldr	r0, [r7, r4, lsl #2]
	bl _a062304
	ldr	r0, [r7, r4, lsl #2]
	add	r1, r6, #41	@ 0x29
	bl _a0622D8
	add	r4, r4, #1
	cmp	r4, #5
	blt _a00D964
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_00D9B0 @ 0x00D9B0 (20 B) ---- */
	.section .t00D9B0,"ax",%progbits
	.global _f00D9B0
_f00D9B0:
	stmdbvs	fp!, {r3, r5, r8, r9, ip, lr}^
	strbtvs	r7, [r5], #-112	@ 0xffffff90
	andeq	r0, r0, r9, lsr #32
	strbtvc	r6, [r9], #-343	@ 0xfffffea9
	rsbeq	r6, r7, r9, ror #28

/* ---- f_00D9C4 @ 0x00D9C4 (12 B) ---- */
	.section .t00D9C4,"ax",%progbits
	.global _f00D9C4
_f00D9C4:
	ldr	r0, [pc, #-756]	@ 0xd6d8
	ldr	r0, [r0, #4]
	b _a050810

/* ---- f_00D9D0 @ 0x00D9D0 (108 B) ---- */
	.section .t00D9D0,"ax",%progbits
	.global _f00D9D0
_f00D9D0:
	push	{r4, lr}
	sub	sp, sp, #16
	bl _a00D1CC
	ldr	r2, [pc, #84]	@ 0xda38
	ldr	r0, [r2, #28]
	ldr	r1, [r2, #32]
	ldr	r2, [r2, #36]	@ 0x24
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04E07C
	cmp	r0, #0
	ble _a00DA30
	ldr	r4, [pc, #-824]	@ 0xd6d8
	ldr	r1, [pc, #36]	@ 0xda38
	str	r0, [r4, #8]
	mov	r0, #0
	bl _a04F174
	cmp	r0, #0
	ble _a00DA30
	mov	r1, #0
	str	r0, [r4, #4]
	bl _a050700
	add	sp, sp, #16
	pop	{r4, pc}
	andscs	r4, r6, ip, lsr #2

/* ---- f_00DA3C @ 0x00DA3C (76 B) ---- */
	.section .t00DA3C,"ax",%progbits
	.global _f00DA3C
_f00DA3C:
	push	{r4, lr}
	mov	r2, r0
	mov	r4, #2
	mov	r0, #0
	subs	r4, r4, #1
	popcc	{r4, pc}
	lsl	r0, r0, #4
	ldrb	r1, [r2], #1
	sub	r3, r1, #48	@ 0x30
	cmp	r3, #9
	orrls	r0, r0, r3
	bls _a00DA4C
	sub	r3, r1, #65	@ 0x41
	cmp	r3, #5
	subls	r1, r1, #55	@ 0x37
	orrls	r0, r0, r1
	mvnhi	r0, #0
	bls _a00DA4C
	pop	{r4, pc}

/* ---- f_00DA88 @ 0x00DA88 (320 B) ---- */
	.section .t00DA88,"ax",%progbits
	.global _f00DA88
_f00DA88:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	fp, r1
	ldrb	r1, [r0], #1
	mov	r8, r2
	mov	r9, #0
	cmp	r1, #83	@ 0x53
	bne _a00DBC0
	ldrb	r1, [r0], #1
	mov	r4, r0
	sub	r0, r1, #48	@ 0x30
	cmp	r0, #10
	addcc	pc, pc, r0, lsl #2
	b _a00DBC0
	b _a00DB20
	b _a00DAE4
	b _a00DAEC
	b _a00DAF4
	b _a00DBC0
	b _a00DBC0
	b _a00DBC0
	b _a00DB20
	b _a00DB20
	b _a00DB20
	mov	r7, #2
	b _a00DAF8
	mov	r7, #3
	b _a00DAF8
	mov	r7, #4
	mov	r0, r4
	bl _a00DA3C
	mov	sl, r0
	sub	r0, r0, #1
	cmp	r0, #255	@ 0xff
	add	r5, r4, #2
	andcc	r4, sl, #255	@ 0xff
	movcc	r6, #0
	bcs _a00DBC0
	b _a00DB4C
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r0, r5
	bl _a00DA3C
	cmp	r0, #0
	add	r5, r5, #2
	blt _a00DBC0
	orr	r9, r0, r9, lsl #8
	add	r0, r0, r4
	add	r6, r6, #1
	and	r4, r0, #255	@ 0xff
	cmp	r6, r7
	blt _a00DB28
	sub	r0, sl, r7
	sub	r7, r0, #1
	sub	r0, r0, #2
	cmp	r0, #16
	movcc	r6, #0
	strcc	r9, [fp]
	bcs _a00DBC0
	b _a00DB98
	mov	r0, r5
	bl _a00DA3C
	cmp	r0, #0
	add	r5, r5, #2
	blt _a00DBA0
	add	r1, r4, r0
	strb	r0, [r8], #1
	and	r4, r1, #255	@ 0xff
	add	r6, r6, #1
	cmp	r6, r7
	blt _a00DB74
	mov	r0, r5
	bl _a00DA3C
	cmp	r0, #0
	mvnge	r1, r4
	andge	r1, r1, #255	@ 0xff
	cmpge	r1, r0
	moveq	r0, r7
	popeq	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mvn	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_00DBC8 @ 0x00DBC8 (184 B) ---- */
	.section .t00DBC8,"ax",%progbits
	.global _f00DBC8
_f00DBC8:
	push	{r4, r5, lr}
	cmp	r2, #0
	moveq	r3, #0
	sub	sp, sp, #316	@ 0x13c
	mov	r4, r1
	mov	r5, r0
	moveq	r2, r3
	moveq	r1, r0
	beq _a00DC08
	mov	r1, #0
	bl _a014E64
	cmp	r0, #0
	moveq	r3, #32
	addeq	r2, sp, #280	@ 0x118
	moveq	r1, r5
	bne _a00DC64
	add	r0, sp, #256	@ 0x100
	bl _a014C08
	mov	r5, #0
	mov	r1, #128	@ 0x80
	mov	r0, sp
	str	r5, [sp, #312]	@ 0x138
	/* DC20: blx	0x5419c */
	.word 0xFA01195D
	add	r2, sp, #256	@ 0x100
	mov	r1, #256	@ 0x100
	add	r0, sp, #128	@ 0x80
	bl _a014D00
	cmp	r0, #0
	beq _a00DC68
	mov	r2, sp
	add	r1, sp, #312	@ 0x138
	add	r0, sp, #128	@ 0x80
	bl _a00DA88
	subs	r2, r0, #0
	blt _a00DC64
	beq _a00DC14
	ldr	r0, [sp, #312]	@ 0x138
	cmp	r0, #524288	@ 0x80000
	bcc _a00DC70
	mov	r0, #1
	add	sp, sp, #316	@ 0x13c
	pop	{r4, r5, pc}
	add	r0, r0, r4
	mov	r1, sp
	bl _a05405C
	b _a00DC14

/* ---- f_00DC80 @ 0x00DC80 (264 B) ---- */
	.section .t00DC80,"ax",%progbits
	.global _f00DC80
_f00DC80:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	sub	sp, sp, #316	@ 0x13c
	mov	r8, r3
	mov	r7, r2
	mov	r5, r1
	ldr	r0, [sp, #344]	@ 0x158
	mov	r6, #0
	cmp	r0, #0
	moveq	r3, #0
	moveq	r2, r3
	beq _a00DCCC
	mov	r1, #0
	mov	r0, r4
	bl _a014E64
	cmp	r0, #0
	moveq	r3, #32
	addeq	r2, sp, #280	@ 0x118
	bne _a00DD24
	mov	r1, r4
	add	r0, sp, #256	@ 0x100
	bl _a014C08
	mov	r9, #0
	mov	r1, #128	@ 0x80
	mov	r0, sp
	str	r9, [sp, #312]	@ 0x138
	/* DCE8: blx	0x5419c */
	.word 0xFA01192B
	mov	r4, #0
	add	r2, sp, #256	@ 0x100
	mov	r1, #128	@ 0x80
	add	r0, sp, #128	@ 0x80
	bl _a014D00
	cmp	r0, #0
	moveq	r0, r6
	beq _a00DD28
	mov	r2, sp
	add	r1, sp, #312	@ 0x138
	add	r0, sp, #128	@ 0x80
	bl _a00DA88
	cmp	r0, #0
	bge _a00DD30
	mvn	r0, #0
	add	sp, sp, #316	@ 0x13c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	beq _a00DCDC
	ldr	r1, [sp, #312]	@ 0x138
	cmp	r1, r7
	addls	r1, r1, r0
	subls	r1, r1, #1
	cmpls	r5, r1
	movls	r2, sp
	bhi _a00DCDC
	b _a00DD7C
	ldr	r1, [sp, #312]	@ 0x138
	add	r1, r1, r4
	cmp	r1, r5
	cmpcs	r7, r1
	bcc _a00DD78
	sub	r1, r1, r5
	ldrb	r3, [r2, r4]
	add	r6, r6, #1
	strb	r3, [r8, r1]
	add	r4, r4, #1
	cmp	r4, r0
	bge _a00DCDC
	b _a00DD54

/* ---- f_00DD88 @ 0x00DD88 (252 B) ---- */
	.section .t00DD88,"ax",%progbits
	.global _f00DD88
_f00DD88:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	sub	sp, sp, #320	@ 0x140
	mov	r4, r3
	mov	r6, r2
	mov	r7, r1
	ldr	r0, [sp, #348]	@ 0x15c
	ldr	r5, [sp, #344]	@ 0x158
	cmp	r0, #0
	moveq	r3, #0
	moveq	r2, r3
	beq _a00DDD4
	mov	r1, #0
	mov	r0, r8
	bl _a014E64
	cmp	r0, #0
	moveq	r3, #32
	addeq	r2, sp, #280	@ 0x118
	bne _a00DE2C
	mov	r1, r8
	add	r0, sp, #256	@ 0x100
	bl _a014C08
	str	r6, [r4]
	mov	r8, #0
	str	r7, [r5]
	mov	r1, #128	@ 0x80
	add	r0, sp, #128	@ 0x80
	str	r8, [sp, #312]	@ 0x138
	/* DDF8: blx	0x5419c */
	.word 0xFA0118E7
	add	r2, sp, #256	@ 0x100
	mov	r1, #128	@ 0x80
	mov	r0, sp
	bl _a014D00
	cmp	r0, #0
	beq _a00DE30
	add	r2, sp, #128	@ 0x80
	add	r1, sp, #312	@ 0x138
	mov	r0, sp
	bl _a00DA88
	cmp	r0, #0
	bge _a00DE38
	mvn	r0, #0
	add	sp, sp, #320	@ 0x140
	pop	{r4, r5, r6, r7, r8, pc}
	beq _a00DDEC
	ldr	r1, [sp, #312]	@ 0x138
	cmp	r1, r6
	addls	r2, r1, r0
	subls	r2, r2, #1
	cmpls	r7, r2
	bhi _a00DDEC
	ldr	r2, [r4]
	cmp	r2, r1
	strhi	r1, [r4]
	ldr	r2, [sp, #312]	@ 0x138
	ldr	r1, [r5]
	add	r0, r0, r2
	sub	r0, r0, #1
	cmp	r1, r0
	strcc	r0, [r5]
	b _a00DDEC
	/* DE7C: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_00DE84 @ 0x00DE84 (48 B) ---- */
	.section .t00DE84,"ax",%progbits
	.global _f00DE84
_f00DE84:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	/* DE8C: mrc	15, 0, r0, cr9, cr13, {0} */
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

/* ---- f_00DEB4 @ 0x00DEB4 (12 B) ---- */
	.section .t00DEB4,"ax",%progbits
	.global _f00DEB4
_f00DEB4:
	b _a00DE84
	orr	r0, r1, r0, lsl #16
	bx	lr

/* ---- f_00DEC0 @ 0x00DEC0 (4 B) ---- */
	.section .t00DEC0,"ax",%progbits
	.global _f00DEC0
_f00DEC0:
	mov	r3, #0

/* ---- f_00DEC4 @ 0x00DEC4 (52 B) ---- */
	.section .t00DEC4,"ax",%progbits
	.global _f00DEC4
_f00DEC4:
	push	{r4, lr}
	mov	r2, r3
	b _a00DEE0
	ldrb	r4, [r0, r2]
	add	r2, r2, #1
	add	r3, r3, r4
	and	r3, r3, #255	@ 0xff
	cmp	r2, r1
	blt _a00DED0
	cmp	r3, #0
	movne	r0, #0
	moveq	r0, #1
	pop	{r4, pc}

/* ---- f_00DEF8 @ 0x00DEF8 (60 B) ---- */
	.section .t00DEF8,"ax",%progbits
	.global _f00DEF8
_f00DEF8:
	push	{r4, r5, lr}
	mov	r3, #0
	mov	r2, r3
	sub	r4, r1, #1
	b _a00DF1C
	ldrb	r5, [r0, r2]
	add	r2, r2, #1
	add	r3, r3, r5
	and	r3, r3, #255	@ 0xff
	cmp	r2, r4
	addge	r0, r0, r1
	rsbge	r2, r3, #256	@ 0x100
	strbge	r2, [r0, #-1]
	blt _a00DF0C
	pop	{r4, r5, pc}

/* ---- f_00DF34 @ 0x00DF34 (4372 B) ---- */
	.section .t00DF34,"ax",%progbits
	.global _f00DF34
_f00DF34:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r2
	sub	sp, sp, #344	@ 0x158
	mov	r2, #10
	mov	r1, #5
	add	r0, sp, #324	@ 0x144
	bl _a0142AC
	mov	r0, #0
	bl _a014A78
	mov	r4, r0
	mov	r0, #1
	str	r0, [sp]
	mov	r3, #0
	ldr	r0, [r4]
	mov	r2, #8
	mov	r1, #19200	@ 0x4b00
	ldr	r5, [r0, #4]
	mov	r0, r4
	blx	r5
	ldr	r9, [pc, #1296]	@ 0xe498
	mov	r0, #66	@ 0x42
	strh	r0, [r9]
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	mov	r2, #0
	add	r0, sp, #324	@ 0x144
	mov	r3, r2
	bl _a0142B8
	bl _a014294
	mov	r1, #64	@ 0x40
	add	r0, sp, #4
	/* DFB0: blx	0x5419c */
	.word 0xFA011879
	mov	r7, #0
	mov	r5, #30
	mov	r6, r7
	mov	fp, r7
	str	fp, [sp]
	mov	r2, #1
	ldr	r0, [r4]
	mov	r1, sp
	ldr	r3, [r0, #32]
	mov	r0, r4
	blx	r3
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r3, #2
	mov	r2, #1
	add	r1, sp, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00E020
	ldrb	r1, [sp, #4]
	cmp	r1, #0
	movne	r0, #90	@ 0x5a
	beq _a00E03C
	b _a00F040
	add	r6, r6, #1
	cmp	r6, r5
	blt _a00DFC4
	cmp	r7, #0
	ldrbeq	r1, [sp, #4]
	moveq	r0, #96	@ 0x60
	beq _a00F040
	mov	r0, #98	@ 0x62
	ldr	r2, [pc, #1108]	@ 0xe49c
	strh	r0, [r9]
	add	r0, sp, #324	@ 0x144
	add	r3, r2, #211812352	@ 0xca00000
	bl _a0142B8
	bl _a014294
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	r7, #0
	moveq	fp, #85	@ 0x55
	moveq	r6, r7
	bne _a00E058
	cmp	r6, r5
	bge _a00E0EC
	mov	r2, #1
	strb	fp, [sp]
	mov	r1, sp
	ldr	r0, [r4]
	ldr	r3, [r0, #32]
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, sp, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00E08C
	ldrb	r1, [sp, #4]
	cmp	r1, #230	@ 0xe6
	movne	r0, #120	@ 0x78
	beq _a00E0FC
	b _a00F040
	cmp	r7, #0
	ldrbeq	r1, [sp, #4]
	moveq	r0, #125	@ 0x7d
	beq _a00F040
	mov	r0, #127	@ 0x7f
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	fp, #0
	moveq	r7, fp
	bne _a00E104
	b _a00E1FC
	add	r0, pc, #864	@ 0x360
	mov	r2, #1
	mov	r1, sp
	ldr	r0, [r0]
	str	r0, [sp]
	ldr	r0, [r4]
	ldr	r3, [r0, #32]
	mov	r0, r4
	blx	r3
	mov	r1, #256	@ 0x100
	add	r0, sp, #68	@ 0x44
	/* E164: blx	0x5419c */
	.word 0xFA01180C
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #3
	add	r1, sp, #68	@ 0x44
	ldr	r6, [r0, #24]
	mov	r0, r4
	blx	r6
	cmn	r0, #1
	beq _a00E1F8
	ldrb	r0, [sp, #68]	@ 0x44
	cmp	r0, #48	@ 0x30
	bne _a00E1F8
	ldrb	r6, [sp, #69]	@ 0x45
	ldrb	r0, [sp, #70]	@ 0x46
	cmp	r6, #6
	cmpcs	r0, #1
	bne _a00E1F8
	cmp	r6, #253	@ 0xfd
	mov	r2, r6
	movge	r1, #1
	movge	r0, #163	@ 0xa3
	bge _a00F040
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	add	r1, sp, #71	@ 0x47
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	beq _a00E1F8
	add	r1, r6, #3
	add	r0, sp, #68	@ 0x44
	bl _a00DEC0
	cmp	r0, #0
	ldrne	sl, [sp, #72]	@ 0x48
	bne _a00E214
	add	r7, r7, #1
	cmp	r7, r5
	blt _a00E138
	cmp	fp, #0
	ldrbeq	r1, [sp, #4]
	moveq	r0, #179	@ 0xb3
	beq _a00F040
	mov	r0, #181	@ 0xb5
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	r7, #0
	moveq	r6, r7
	bne _a00E21C
	cmp	r6, r5
	bge _a00E2D0
	mov	r2, #1
	add	r0, pc, #580	@ 0x244
	mov	r1, sp
	ldr	r0, [r0]
	str	r0, [sp]
	ldr	r0, [r4]
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #5
	add	r1, sp, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00E24C
	mov	r1, #5
	add	r0, sp, #4
	bl _a00DEC0
	cmp	r0, #0
	ldrbeq	r1, [sp, #8]
	moveq	r0, #203	@ 0xcb
	beq _a00F040
	ldrb	r1, [sp, #4]
	cmp	r1, #55	@ 0x37
	movne	r0, #205	@ 0xcd
	beq _a00E3A0
	b _a00F040
	cmp	r7, #0
	ldrbeq	r1, [sp, #4]
	moveq	r0, #214	@ 0xd6
	beq _a00F040
	mov	r0, #216	@ 0xd8
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	ldreq	r7, [pc, #404]	@ 0xe4a8
	moveq	fp, #0
	moveq	r6, fp
	bne _a00E2E8
	cmp	r6, r5
	bge _a00E3D4
	ldrd	r0, [r7, #8]
	strd	r0, [sp, #68]	@ 0x44
	lsr	r0, sl, #16
	strh	r0, [sp, #72]	@ 0x48
	mov	r1, #7
	add	r0, sp, #68	@ 0x44
	strh	sl, [sp, #70]	@ 0x46
	bl _a00DEF8
	ldr	r0, [r4]
	mov	r2, #7
	add	r1, sp, #68	@ 0x44
	ldr	r3, [r0, #32]
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, sp, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00E31C
	ldrb	r1, [sp, #4]
	cmp	r1, #6
	beq _a00E3E4
	cmp	r1, #144	@ 0x90
	movne	r0, #250	@ 0xfa
	beq _a00E4AC
	b _a00F040
	ldrb	r1, [sp, #5]
	cmp	r1, #2
	movne	r0, #207	@ 0xcf
	bne _a00F040
	ldrb	r0, [sp, #6]
	cmp	r0, #0
	ldrbeq	r0, [sp, #7]
	cmpeq	r0, #128	@ 0x80
	ldrhne	r0, [sp, #6]
	rev16ne	r1, r0
	movne	r0, #209	@ 0xd1
	bne _a00F040
	b _a00E2E0
	cmp	fp, #0
	ldrbeq	r1, [sp, #4]
	movweq	r0, #257	@ 0x101
	beq _a00F040
	movw	r0, #259	@ 0x103
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	sl, #0
	moveq	r6, sl
	bne _a00E3EC
	cmp	r6, r5
	bge _a00E4DC
	mov	r1, #4
	ldr	r0, [pc, #120]	@ 0xe4a8
	ldr	r0, [r0]
	str	r0, [sp]
	mov	r0, sp
	bl _a00DEF8
	ldr	r0, [r4]
	mov	r2, #4
	mov	r1, sp
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, sp, #4
	ldr	r7, [r0, #24]
	mov	r0, r4
	blx	r7
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00E41C
	ldrb	r1, [sp, #4]
	cmp	r1, #6
	beq _a00E4EC
	cmp	r1, #145	@ 0x91
	movne	r0, #292	@ 0x124
	beq _a00E5A8
	b _a00F040
	addcs	r0, r0, r4, ror #3
	/* E49C: teqcc	r3, #-872415232	@ 0xcc000000 */
	.word 0x33333333
	andeq	r0, r0, r0, lsr #32
	andeq	r0, r0, r7, lsr #32
	andscs	r4, r6, r4, asr r1
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	ldrb	r1, [sp, #4]
	ldrb	r0, [sp]
	orr	r1, r0, r1, lsl #8
	mov	r0, #246	@ 0xf6
	b _a00F040
	cmp	sl, #0
	ldrbeq	r1, [sp, #4]
	movweq	r0, #299	@ 0x12b
	beq _a00F040
	movw	r0, #301	@ 0x12d
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	r7, #0
	moveq	r6, r7
	bne _a00E4F4
	cmp	r6, r5
	bge _a00E5D4
	add	r3, sp, #68	@ 0x44
	add	r0, pc, #844	@ 0x34c
	ldm	r0, {r0, r1, r2}
	stm	r3, {r0, r1, r2}
	mov	r1, #10
	add	r0, sp, #68	@ 0x44
	bl _a00DEF8
	ldr	r0, [r4]
	mov	r2, #10
	add	r1, sp, #68	@ 0x44
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, sp, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00E524
	ldrb	r1, [sp, #4]
	cmp	r1, #6
	moveq	r7, #1
	beq _a00E5E4
	cmp	r1, #191	@ 0xbf
	movwne	r0, #335	@ 0x14f
	beq _a00E630
	b _a00F040
	ldr	r0, [r4]
	mov	r2, #1
	add	r1, sp, #68	@ 0x44
	ldr	r3, [r0, #20]
	mov	r0, r4
	blx	r3
	ldrb	r1, [sp, #4]
	ldrb	r0, [sp, #68]	@ 0x44
	orr	r1, r0, r1, lsl #8
	mov	r0, #288	@ 0x120
	b _a00F040
	cmp	r7, #0
	ldrbeq	r1, [sp, #4]
	movweq	r0, #342	@ 0x156
	beq _a00F040
	movw	r0, #345	@ 0x159
	strh	r0, [r9]
	ldr	r0, [r4]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r0, #1
	mov	r3, #0
	str	r0, [sp]
	mov	r2, #8
	ldr	r0, [r4]
	mov	r1, #57600	@ 0xe100
	ldr	r6, [r0, #4]
	mov	r0, r4
	blx	r6
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	mov	r6, #0
	b _a00E6BC
	ldr	r0, [r4]
	mov	r2, #1
	mov	r1, sp
	ldr	r3, [r0, #20]
	mov	r0, r4
	blx	r3
	ldrb	r1, [sp, #4]
	ldrb	r0, [sp]
	orr	r1, r0, r1, lsl #8
	movw	r0, #331	@ 0x14b
	b _a00F040
	add	r0, pc, #556	@ 0x22c
	mov	r2, #1
	mov	r1, sp
	ldr	r0, [r0]
	str	r0, [sp]
	ldr	r0, [r4]
	ldr	r3, [r0, #32]
	mov	r0, r4
	blx	r3
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #1
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #1
	ldrbge	r0, [sp, #4]
	cmpge	r0, #6
	beq _a00E6D4
	mov	r0, #2
	bl _a04F7C0
	add	r6, r6, #1
	cmp	r6, r5
	blt _a00E65C
	cmp	r7, #0
	ldrbeq	r1, [sp, #4]
	movweq	r0, #371	@ 0x173
	beq _a00F040
	movw	r0, #375	@ 0x177
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	bne _a00E6DC
	cmp	r8, #0
	moveq	r1, #7
	moveq	r0, #3
	/* E710: bleq	0x127a0 */
	.word 0x0B001022
	add	r0, sp, #324	@ 0x144
	ldr	r2, [pc, #372]	@ 0xe894
	sub	r3, r2, #645922816	@ 0x26800000
	bl _a0142B8
	bl _a014294
	mov	r7, #0
	movw	sl, #394	@ 0x18a
	mov	r6, r7
	cmp	r6, r5
	bge _a00E7B0
	mov	r2, #1
	add	r0, pc, #336	@ 0x150
	add	r1, sp, #68	@ 0x44
	ldr	r0, [r0]
	str	r0, [sp, #68]	@ 0x44
	ldr	r0, [r4]
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [pc, #308]	@ 0xe89c
	bl _a00DEB4
	strh	sl, [r9]
	mov	r3, #1000	@ 0x3e8
	ldr	r0, [r4]
	mov	r2, #1
	add	r1, sp, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00E734
	ldrb	r1, [sp, #4]
	cmp	r1, #6
	beq _a00E7C0
	cmp	r1, #192	@ 0xc0
	movne	r0, #412	@ 0x19c
	beq _a00E8A4
	b _a00F040
	cmp	r7, #0
	ldrbeq	r1, [sp, #4]
	movweq	r0, #419	@ 0x1a3
	beq _a00F040
	ldr	r0, [pc, #212]	@ 0xe89c
	bl _a00DEB4
	movw	r0, #423	@ 0x1a7
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	r7, #0
	moveq	r6, r7
	bne _a00E7D0
	cmp	r6, r5
	bge _a00E8D4
	mov	r2, #1
	add	r0, pc, #140	@ 0x8c
	mov	r1, sp
	ldr	r0, [r0]
	str	r0, [sp]
	ldr	r0, [r4]
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #5
	add	r1, sp, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00E800
	mov	r1, #5
	add	r0, sp, #4
	bl _a00DEC0
	cmp	r0, #0
	ldrbeq	r1, [sp, #8]
	movweq	r0, #445	@ 0x1bd
	beq _a00F040
	ldrb	r1, [sp, #4]
	cmp	r1, #95	@ 0x5f
	movwne	r0, #447	@ 0x1bf
	beq _a00E8E8
	b _a00F040
	andmi	r0, r2, pc, lsr r7
	streq	r5, [r2], #-1540	@ 0xfffff9fc
	andeq	r0, r0, r2
	andeq	r0, r0, r6
	strbtvs	r6, [r6], -r6, ror #12
	andeq	r0, r0, r0, asr #32
	addcs	ip, r7, r0, lsl #18
	andeq	r0, r0, pc, asr #32
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	ldrb	r1, [sp, #4]
	ldrb	r0, [sp]
	orr	r1, r0, r1, lsl #8
	mov	r0, #408	@ 0x198
	b _a00F040
	cmp	r7, #0
	ldrbeq	r1, [sp, #4]
	moveq	r0, #456	@ 0x1c8
	bne _a00E908
	b _a00F040
	ldrb	r1, [sp, #5]
	cmp	r1, #2
	movwne	r0, #449	@ 0x1c1
	bne _a00F040
	ldrb	r1, [sp, #7]
	cmp	r1, #0
	movwne	r0, #451	@ 0x1c3
	bne _a00F040
	movw	r0, #458	@ 0x1ca
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	sl, #0
	moveq	r6, sl
	bne _a00E910
	cmp	r6, r5
	bge _a00E9B0
	mov	r2, #1
	add	r0, pc, #792	@ 0x318
	add	r1, sp, #68	@ 0x44
	ldr	r0, [r0]
	str	r0, [sp, #68]	@ 0x44
	ldr	r0, [r4]
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, sp, #4
	ldr	r7, [r0, #24]
	mov	r0, r4
	blx	r7
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00E940
	ldrb	r1, [sp, #4]
	cmp	r1, #6
	beq _a00E9C0
	cmp	r1, #204	@ 0xcc
	movwne	r0, #489	@ 0x1e9
	beq _a00EA68
	b _a00F040
	cmp	sl, #0
	ldrbeq	r1, [sp, #4]
	moveq	r0, #496	@ 0x1f0
	beq _a00F040
	movw	r0, #498	@ 0x1f2
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	r7, #0
	moveq	r6, r7
	bne _a00E9C8
	cmp	r6, r5
	bge _a00EA94
	mov	r2, #1
	add	r0, pc, #612	@ 0x264
	add	r1, sp, #68	@ 0x44
	ldr	r0, [r0]
	str	r0, [sp, #68]	@ 0x44
	ldr	r0, [r4]
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, sp, #4
	ldr	ip, [r0, #24]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00E9F8
	ldrb	r1, [sp, #4]
	cmp	r1, #6
	beq _a00EAA4
	cmp	r1, #205	@ 0xcd
	movwne	r0, #529	@ 0x211
	beq _a00EB60
	b _a00F040
	ldr	r0, [r4]
	mov	r2, #1
	mov	r1, sp
	ldr	r3, [r0, #20]
	mov	r0, r4
	blx	r3
	ldrb	r1, [sp, #4]
	ldrb	r0, [sp]
	orr	r1, r0, r1, lsl #8
	movw	r0, #485	@ 0x1e5
	b _a00F040
	cmp	r7, #0
	ldrbeq	r1, [sp, #4]
	moveq	r0, #536	@ 0x218
	beq _a00F040
	movw	r0, #538	@ 0x21a
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	sl, #0
	moveq	r6, sl
	bne _a00EAAC
	cmp	r6, r5
	bge _a00EB90
	mov	r2, #1
	sub	r0, pc, #592	@ 0x250
	mov	r1, sp
	ldr	r0, [r0]
	str	r0, [sp]
	ldr	r0, [r4]
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #5
	add	r1, sp, #4
	ldr	r7, [r0, #24]
	mov	r0, r4
	blx	r7
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00EADC
	mov	r1, #5
	add	r0, sp, #4
	bl _a00DEC0
	cmp	r0, #0
	ldrbeq	r1, [sp, #8]
	moveq	r0, #560	@ 0x230
	beq _a00F040
	ldrb	r1, [sp, #4]
	cmp	r1, #95	@ 0x5f
	movwne	r0, #562	@ 0x232
	beq _a00EBA4
	b _a00F040
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	ldrb	r1, [sp, #4]
	ldrb	r0, [sp]
	orr	r1, r0, r1, lsl #8
	movw	r0, #525	@ 0x20d
	b _a00F040
	cmp	sl, #0
	ldrbeq	r1, [sp, #4]
	movweq	r0, #571	@ 0x23b
	bne _a00EBC4
	b _a00F040
	ldrb	r1, [sp, #5]
	cmp	r1, #2
	movne	r0, #564	@ 0x234
	bne _a00F040
	ldrb	r1, [sp, #7]
	cmp	r1, #0
	movwne	r0, #566	@ 0x236
	bne _a00F040
	movw	r0, #573	@ 0x23d
	strh	r0, [r9]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	sl, #0
	moveq	r6, sl
	bne _a00EBCC
	cmp	r6, r5
	bge _a00EC78
	mov	r2, #1
	add	r0, pc, #100	@ 0x64
	add	r1, sp, #68	@ 0x44
	ldr	r0, [r0]
	str	r0, [sp, #68]	@ 0x44
	ldr	r0, [r4]
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, sp, #4
	ldr	r7, [r0, #24]
	mov	r0, r4
	blx	r7
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00EBFC
	ldrb	r1, [sp, #4]
	cmp	r1, #6
	beq _a00EC88
	cmp	r1, #195	@ 0xc3
	movne	r0, #604	@ 0x25c
	beq _a00ED18
	b _a00F040
	andeq	r0, r0, ip, asr #32
	andeq	r0, r0, sp, asr #32
	andeq	r0, r0, r3, asr #32
	cmp	sl, #0
	ldrbeq	r1, [sp, #7]
	movweq	r0, #611	@ 0x263
	beq _a00F040
	movw	r1, #613	@ 0x265
	ldr	r0, [pc, #-2044]	@ 0xe498
	strh	r1, [r0]
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	bne _a00EC94
	cmp	r8, #0
	moveq	r1, #7
	moveq	r0, #4
	/* ECC8: bleq	0x127a0 */
	.word 0x0B000EB4
	mov	r2, #0
	ldr	r3, [pc, #1316]	@ 0xf1fc
	add	r0, sp, #324	@ 0x144
	bl _a0142B8
	bl _a014294
	ldr	r1, [sp, #328]	@ 0x148
	mov	r2, #100	@ 0x64
	add	r0, sp, #332	@ 0x14c
	bl _a0142AC
	ldr	r0, [sp, #348]	@ 0x15c
	mov	r6, #0
	mov	r8, r6
	str	r6, [sp]
	add	r0, r0, #127	@ 0x7f
	asr	r1, r0, #31
	add	r0, r0, r1, lsr #25
	mov	r1, r6
	asr	r9, r0, #7
	b _a00ED7C
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	mov	r1, sp
	ldr	r5, [r0, #24]
	mov	r0, r4
	blx	r5
	ldrb	r1, [sp, #4]
	ldrb	r0, [sp]
	orr	r1, r0, r1, lsl #8
	mov	r0, #600	@ 0x258
	b _a00F040
	ldr	r0, [sp, #344]	@ 0x158
	mov	r7, #1
	add	r2, r0, r1, lsl #7
	mov	r0, #0
	ldr	r3, [r2, r0, lsl #2]
	cmn	r3, #1
	bne _a00ED78
	add	r0, r0, #1
	cmp	r0, #32
	blt _a00ED58
	cmp	r7, #0
	addne	r8, r8, #1
	add	r1, r1, #1
	cmp	r1, r9
	movge	r7, #0
	blt _a00ED48
	b _a00EEE8
	ldr	r3, [r1, r0, lsl #2]
	cmn	r3, #1
	bne _a00EDAC
	add	r0, r0, #1
	cmp	r0, #32
	blt _a00ED8C
	cmp	r2, #0
	bne _a00EEE0
	sub	r0, r9, r8
	/* EDB0: blx	0x63aae */
	.word 0xFB01533D
	mov	sl, r0
	ldr	r0, [sp]
	mov	fp, r1
	/* EDC0: blx	0x63aae */
	.word 0xFB015339
	mov	r2, sl
	mov	r3, fp
	/* EDCC: blx	0x6373c */
	.word 0xFA01525A
	mov	r2, r0
	mov	r3, r1
	add	r0, sp, #332	@ 0x14c
	bl _a0142B8
	bl _a014294
	ldr	r0, [sp]
	add	r0, r0, #1
	str	r0, [sp]
	mov	r0, #0
	mov	sl, r0
	str	r0, [sp, #208]	@ 0xd0
	cmp	sl, r5
	bge _a00EEB8
	mov	r1, #130	@ 0x82
	add	fp, sp, #68	@ 0x44
	add	r0, sp, #72	@ 0x48
	/* EE10: blx	0x5419c */
	.word 0xFA0114E1
	ldr	r0, [pc, #-2420]	@ 0xe4a8
	mov	r2, #128	@ 0x80
	ldr	r1, [sp, #204]	@ 0xcc
	ldr	r0, [r0, #4]
	strb	r6, [sp, #72]	@ 0x48
	str	r0, [sp, #68]	@ 0x44
	lsr	r0, r6, #24
	strb	r0, [sp, #69]	@ 0x45
	lsr	r0, r6, #16
	strb	r0, [sp, #70]	@ 0x46
	lsr	r0, r6, #8
	strb	r0, [sp, #71]	@ 0x47
	add	r0, fp, #5
	bl _a05405C
	mov	r1, #134	@ 0x86
	add	r0, sp, #68	@ 0x44
	bl _a00DEF8
	ldr	r0, [r4]
	mov	r2, #134	@ 0x86
	add	r1, sp, #68	@ 0x44
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #1000	@ 0x3e8
	mov	r2, #1
	add	r1, sp, #4
	ldr	ip, [r0, #28]
	mov	r0, r4
	blx	ip
	cmn	r0, #1
	addeq	sl, sl, #1
	beq _a00EDFC
	ldrb	r0, [sp, #4]
	cmp	r0, #6
	beq _a00EECC
	and	r1, r0, #255	@ 0xff
	cmp	r1, #208	@ 0xd0
	movwne	r0, #698	@ 0x2ba
	beq _a00EFBC
	b _a00F040
	ldr	r0, [sp, #208]	@ 0xd0
	cmp	r0, #0
	ldrbeq	r1, [sp, #4]
	movweq	r0, #705	@ 0x2c1
	beq _a00F040
	tst	r7, #31
	ldr	r0, [pc, #-2624]	@ 0xe498
	strh	r7, [r0]
	moveq	r0, #1
	/* EEDC: bleq	0x4f7c0 */
	.word 0x0B010237
	add	r6, r6, #128	@ 0x80
	add	r7, r7, #1
	cmp	r7, r9
	ldrlt	r0, [sp, #344]	@ 0x158
	movlt	r2, #1
	addlt	r1, r0, r7, lsl #7
	ldrge	r0, [pc, #-2664]	@ 0xe498
	strlt	r1, [sp, #204]	@ 0xcc
	movwge	r1, #714	@ 0x2ca
	movlt	r0, #0
	strhge	r1, [r0]
	blt _a00ED8C
	mov	r0, #2
	bl _a04F7C0
	ldr	r0, [r4]
	mov	r2, #4
	add	r1, sp, #4
	ldr	r3, [r0, #16]
	mov	r0, r4
	blx	r3
	cmp	r0, #0
	moveq	r8, #0
	moveq	r6, r8
	bne _a00EF10
	cmp	r6, r5
	bge _a00EFE8
	add	r0, pc, #688	@ 0x2b0
	ldm	r0, {r0, r1}
	strd	r0, [sp, #68]	@ 0x44
	mov	r1, #6
	add	r0, sp, #68	@ 0x44
	bl _a00DEF8
	ldr	r0, [r4]
	mov	r2, #6
	add	r1, sp, #68	@ 0x44
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	ldr	r0, [r4]
	mov	r3, #100	@ 0x64
	mov	r2, #1
	add	r1, sp, #4
	ldr	r7, [r0, #24]
	mov	r0, r4
	blx	r7
	cmn	r0, #1
	addeq	r6, r6, #1
	beq _a00EF40
	ldrb	r1, [sp, #4]
	cmp	r1, #6
	beq _a00EFF8
	cmp	r1, #208	@ 0xd0
	movwne	r0, #746	@ 0x2ea
	beq _a00F018
	b _a00F040
	ldr	r0, [r4]
	mov	r2, #1
	mov	r1, sp
	ldr	r3, [r0, #20]
	mov	r0, r4
	blx	r3
	ldrb	r1, [sp, #4]
	ldrb	r0, [sp]
	orr	r1, r0, r1, lsl #8
	movw	r0, #694	@ 0x2b6
	b _a00F040
	cmp	r8, #0
	ldrbeq	r1, [sp, #4]
	movweq	r0, #753	@ 0x2f1
	beq _a00F040
	mov	r2, #0
	ldr	r3, [pc, #504]	@ 0xf1fc
	add	r0, sp, #332	@ 0x14c
	bl _a0142B8
	bl _a014294
	mov	r0, #0
	add	sp, sp, #356	@ 0x164
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [r4]
	mov	r2, #1
	mov	r1, sp
	ldr	r3, [r0, #20]
	mov	r0, r4
	blx	r3
	ldrb	r1, [sp, #4]
	ldrb	r0, [sp]
	orr	r1, r0, r1, lsl #8
	movw	r0, #742	@ 0x2e6
	orr	r0, r1, r0, lsl #16
	b _a00F010

/* ---- f_00F048 @ 0x00F048 (500 B) ---- */
	.section .t00F048,"ax",%progbits
	.global _f00F048
_f00F048:
	push	{r2, r3, r4, r5, r6, r7, r8, lr}
	mvn	r6, #0
	ldr	r5, [pc, #-3008]	@ 0xe498
	add	r3, sp, #4
	str	r6, [sp]
	mov	r2, #5
	mov	r1, #1
	ldr	r0, [r5, #4]
	bl _a051864
	cmp	r0, #0
	bne _a00F1F8
	mov	r0, #1
	bl _a025CF4
	mov	r0, #20
	bl _a04F7C0
	mov	r0, #0
	bl _a0126F0
	mov	r7, r0
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	mov	r0, #100	@ 0x64
	bl _a04F7C0
	mov	r1, #7
	mov	r0, #1
	bl _a0127A0
	ldr	r1, [sp, #4]
	add	r0, pc, #320	@ 0x140
	cmp	r1, #2
	add	r1, pc, #352	@ 0x160
	addeq	r0, pc, #328	@ 0x148
	bl _a040D00
	movs	r4, r0
	moveq	r0, #796	@ 0x31c
	strheq	r0, [r5]
	beq _a00F134
	mov	r1, #7
	mov	r0, #2
	bl _a0127A0
	movw	r0, #806	@ 0x326
	strh	r0, [r5]
	mov	r0, #1
	bl _a04F7C0
	mov	r2, #255	@ 0xff
	mov	r1, #524288	@ 0x80000
	mov	r0, r7
	/* F10C: blx	0x54138 */
	.word 0xFA011409
	mov	r2, #0
	mov	r1, r7
	mov	r0, r4
	bl _a00DBC8
	mov	r8, r0
	mov	r0, r4
	bl _a041234
	cmp	r8, #0
	beq _a00F140
	mov	r0, #5
	bl _a04F7C0
	b _a00F09C
	mov	r0, #1
	bl _a0004D0
	mov	r0, #1
	bl _a001C18
	mov	r0, #1
	bl _a001C00
	mov	r0, #1
	bl _a04F7C0
	mov	r0, #0
	bl _a001C00
	mov	r0, #1
	bl _a04F7C0
	mov	r2, #0
	mov	r1, #524288	@ 0x80000
	mov	r0, r7
	bl _a00DF34
	cmp	r0, #0
	beq _a00F1C4
	lsr	r0, r0, #16
	strh	r0, [sp]
	ldrh	r0, [sp]
	movw	r1, #9000	@ 0x2328
	add	r0, r0, r1
	mov	r1, #7
	strh	r0, [r5]
	mov	r0, #5
	bl _a0127A0
	mov	r0, #10
	bl _a04F7C0
	bl _a032ADC
	mov	r0, #0
	bl _a025CF4
	b _a00F054
	mov	r1, #7
	mov	r0, r1
	bl _a0127A0
	movw	r0, #7777	@ 0x1e61
	strh	r0, [r5]
	mov	r0, #1
	bl _a001C00
	mov	r0, #1
	bl _a04F7C0
	mov	r0, #0
	bl _a001C00
	mov	r0, #1
	b _a00F1B0
	pop	{r2, r3, r4, r5, r6, r7, r8, pc}
	svccc	0x00f00000	@ IMB
	/* F200: @ <UNDEFINED> instruction: 0xffffff50 */
	.word 0xFFFFFF50
	/* F204: strdeq	r0, [r0], -pc	@ <UNPREDICTABLE> */
	.word 0x000000FF
	/* F208: cmpmi	ip, r9, asr #20 */
	.word 0x415C3A49
	ldrtcc	r3, [r7], -r8, asr #32
	strbmi	r5, [r8, #-3912]	@ 0xfffff0b8
	svcvs	0x006d2e57
	andeq	r0, r0, r4, ror r0
	/* F21C: cmpmi	ip, r9, asr #20 */
	.word 0x415C3A49
	ldmdacc	r6!, {r3, r6, ip, sp}
	strbmi	r5, [r8, #-3912]	@ 0xfffff0b8
	svcvs	0x006d2e57
	andeq	r0, r0, r4, ror r0
	andeq	r0, r0, r2, ror r0
	mov	r2, r1
	mov	r1, r0

/* ---- f_00F23C @ 0x00F23C (224 B) ---- */
	.section .t00F23C,"ax",%progbits
	.global _f00F23C
_f00F23C:
	push	{r4, r5, r6, lr}
	ldr	r0, [pc, #304]	@ 0xf378
	bl _a014028
	movs	r5, r0
	popeq	{r4, r5, r6, pc}
	mov	r1, r0
	add	r0, pc, #288	@ 0x120
	bl _a054268
	ldr	r4, [pc, #-3532]	@ 0xe498
	cmp	r0, #0
	moveq	r1, #1
	beq _a00F2E4
	mov	r1, r5
	add	r0, pc, #268	@ 0x10c
	bl _a054268
	cmp	r0, #0
	moveq	r1, #2
	beq _a00F2E4
	mov	r1, r5
	add	r0, pc, #252	@ 0xfc
	bl _a054268
	cmp	r0, #0
	beq _a00F2F0
	mov	r1, r5
	add	r0, pc, #240	@ 0xf0
	bl _a054268
	cmp	r0, #0
	moveq	r0, #1
	streq	r0, [r4, #8]
	beq _a00F2D8
	mov	r1, r5
	add	r0, pc, #216	@ 0xd8
	bl _a054268
	cmp	r0, #0
	popne	{r4, r5, r6, pc}
	ldr	r0, [r4, #12]
	cmp	r0, #0
	moveq	r0, #1
	beq _a00F2DC
	mov	r0, #0
	str	r0, [r4, #12]
	pop	{r4, r5, r6, pc}
	ldr	r0, [r4, #4]
	pop	{r4, r5, r6, lr}
	b _a04FF80
	mov	r0, #1
	bl _a0004D0
	mov	r0, #1
	bl _a001C00
	mov	r0, #1
	bl _a04F7C0
	mov	r0, #0
	bl _a001C00
	pop	{r4, r5, r6, lr}
	mov	r0, #1
	b _a04F7C0

/* ---- f_00F31C @ 0x00F31C (4 B) ---- */
	.section .t00F31C,"ax",%progbits
	.global _f00F31C
_f00F31C:
	ldr	r0, [pc, #120]	@ 0xf39c

/* ---- f_00F320 @ 0x00F320 (136 B) ---- */
	.section .t00F320,"ax",%progbits
	.global _f00F320
_f00F320:
	push	{r1, r2, r3, lr}
	ldm	r0, {r0, r1, r2}
	stm	sp, {r0, r1, r2}
	mov	r1, sp
	mov	r0, #0
	bl _a04E07C
	cmp	r0, #0
	ble _a00F370
	ldr	r1, [pc, #-3760]	@ 0xe498
	str	r0, [r1, #4]
	mov	r0, #0
	ldr	r1, [pc, #76]	@ 0xf3a0
	bl _a04F174
	cmp	r0, #0
	ble _a00F370
	mov	r1, #0
	bl _a050700
	cmp	r0, #0
	ldreq	r0, [pc, #52]	@ 0xf3a4
	beq _a00F374
	mov	r0, #0
	pop	{r1, r2, r3, pc}
	addcs	ip, r7, r0, lsl r9
	ldrbvs	r7, [r4, #-117]!	@ 0xffffff8b
	andeq	r7, r0, r3, ror r4
	ldrbvs	r7, [r4, #-117]!	@ 0xffffff8b
	eorseq	r7, r2, r3, ror r4
	ldrbtvc	r7, [r3], #-621	@ 0xfffffd93
	andeq	r0, r0, r0
	eorseq	r6, r0, r2, ror r6
	eorseq	r6, r1, r2, ror r6
	andscs	r4, r6, r0, lsl #3
	andscs	r4, r6, r4, ror #2
	andscs	pc, r0, r4, lsr r2	@ <UNPREDICTABLE>

/* ---- f_00F3A8 @ 0x00F3A8 (204 B) ---- */
	.section .t00F3A8,"ax",%progbits
	.global _f00F3A8
_f00F3A8:
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #12
	add	r0, r0, #1
	bl _a034940
	uxth	r5, r0
	add	r0, r4, #3
	bl _a034940
	ldr	r3, [pc, #152]	@ 0xf468
	uxth	r2, r0
	ldrh	r1, [r3, #2]
	cmp	r1, r5
	bls _a00F3F8
	add	r0, r5, r2
	cmp	r0, r1
	bhi _a00F3F8
	ldrb	r1, [r3]
	ldrb	ip, [r4]
	cmp	r1, ip
	beq _a00F404
	add	sp, sp, #12
	mov	r0, #0
	pop	{r4, r5, pc}
	strh	r0, [r3, #4]
	add	r0, r3, r5
	add	r1, r4, #5
	add	r0, r0, #6
	bl _a05405C
	add	r1, pc, #76	@ 0x4c
	ldr	r0, [r1]
	ldr	r1, [r1, #4]
	strd	r0, [sp]
	mov	r1, #6
	ldrb	r0, [r4]
	strb	r0, [sp, #1]
	ldrb	r0, [r4, #1]
	strb	r0, [sp, #2]
	ldrb	r0, [r4, #2]
	strb	r0, [sp, #3]
	ldrb	r0, [r4, #3]
	strb	r0, [sp, #4]
	ldrb	r0, [r4, #4]
	strb	r0, [sp, #5]
	mov	r0, sp
	bl _a015308
	add	sp, sp, #12
	mov	r0, #1
	pop	{r4, r5, pc}
	addcs	ip, r7, r4, lsr r9
	andeq	r0, r0, r5, asr #1
	andeq	r0, r0, r0

/* ---- f_00F474 @ 0x00F474 (212 B) ---- */
	.section .t00F474,"ax",%progbits
	.global _f00F474
_f00F474:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #264	@ 0x108
	add	r0, r0, #1
	bl _a034940
	uxth	r5, r0
	add	r0, r4, #3
	bl _a034940
	ldr	r7, [pc, #-52]	@ 0xf468
	uxth	r6, r0
	ldrh	r1, [r7, #2]
	cmp	r1, r5
	bls _a00F4C4
	add	r0, r5, r6
	cmp	r0, r1
	bhi _a00F4C4
	ldrb	r1, [r7]
	ldrb	r2, [r4]
	cmp	r1, r2
	beq _a00F4D0
	add	sp, sp, #264	@ 0x108
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	strh	r0, [r7, #4]
	mov	r1, #254	@ 0xfe
	mov	r8, sp
	add	r0, sp, #8
	/* F4E0: blx	0x5419c */
	.word 0xFA01132D
	ldr	r1, [pc, #412]	@ 0xf688
	mov	r2, r6
	ldr	r0, [r1]
	ldr	r1, [r1, #4]
	strd	r0, [sp]
	add	r1, r7, r5
	ldrb	r0, [r4]
	add	r1, r1, #6
	strb	r0, [sp, #1]
	ldrb	r0, [r4, #1]
	strb	r0, [sp, #2]
	ldrb	r0, [r4, #2]
	strb	r0, [sp, #3]
	ldrb	r0, [r4, #3]
	strb	r0, [sp, #4]
	ldrb	r0, [r4, #4]
	strb	r0, [sp, #5]
	add	r0, r8, #6
	bl _a05405C
	movw	r1, #262	@ 0x106
	mov	r0, sp
	bl _a015308
	add	sp, sp, #264	@ 0x108
	mov	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_00F548 @ 0x00F548 (340 B) ---- */
	.section .t00F548,"ax",%progbits
	.global _f00F548
_f00F548:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	sl, r1
	ldr	r1, [pc, #308]	@ 0xf68c
	mov	fp, r2
	ldr	r0, [r1, r0, lsl #2]
	bl _a04B654
	cmp	r0, #0
	str	r0, [sp]
	beq _a00F684
	mov	r0, #1
	bl _a025CF4
	movw	r0, #33616	@ 0x8350
	bl _a0126F0
	mov	r8, r0
	mov	r5, #0
	ldr	r0, [sp]
	bl _a04BC90
	movs	r4, r0
	beq _a00F628
	mov	r1, #32
	ldr	r0, [r4]
	ldrsb	r0, [r0, #11]
	bl _a046934
	cmp	r0, #0
	bne _a00F584
	add	r6, r4, #10
	mov	r0, r6
	/* F5B4: blx	0x53ffe */
	.word 0xFB011290
	cmp	r0, #19
	mov	r7, r0
	bhi _a00F584
	sub	r4, r7, #1
	cmp	r4, #0
	mov	r9, #0
	ble _a00F584
	ldrb	r0, [r6, r4]
	cmp	r0, #46	@ 0x2e
	bne _a00F5F4
	add	r0, r6, r4
	add	r1, pc, #164	@ 0xa4
	bl _a04D44C
	cmp	r0, #0
	beq _a00F608
	sub	r4, r4, #1
	cmp	r4, #0
	bgt _a00F5D4
	cmp	r9, #0
	beq _a00F584
	add	r0, r8, r5, lsl #4
	sub	r2, r7, #4
	mov	r1, r6
	bl _a04D528
	add	r5, r5, #1
	cmp	r5, #100	@ 0x64
	cmplt	r5, fp
	blt _a00F584
	ldr	r0, [sp]
	bl _a04B6FC
	cmp	r5, #0
	beq _a00F674
	mov	r2, #16
	ldr	r3, [pc, #84]	@ 0xf698
	mov	r1, r5
	mov	r0, r8
	/* F648: blx	0x53ea6 */
	.word 0xFB011215
	cmp	r5, #0
	mov	r4, #0
	ble _a00F674
	mov	r2, #16
	add	r1, r8, r4, lsl #4
	add	r0, sl, r4, lsl #4
	bl _a05405C
	add	r4, r4, #1
	cmp	r5, r4
	bgt _a00F658
	bl _a032ADC
	mov	r0, #0
	bl _a025CF4
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	andscs	r4, r6, ip, lsl #3
	addcs	r0, r0, r4, lsl #4
	strbtvc	r6, [r1], #-1070	@ 0xfffffbd2
	andeq	r0, r0, r0
	andscs	sp, r4, ip, asr #8

/* ---- f_00F69C @ 0x00F69C (260 B) ---- */
	.section .t00F69C,"ax",%progbits
	.global _f00F69C
_f00F69C:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r2
	sub	sp, sp, #36	@ 0x24
	mov	r8, r1
	mov	r9, r3
	add	r2, sp, #28
	add	r1, sp, #24
	add	r0, sp, #20
	bl _a0146EC
	ldrb	r0, [sp, #28]
	add	r1, pc, #184	@ 0xb8
	ldrb	r3, [sp, #24]
	str	r0, [sp]
	add	r0, sp, #4
	ldrb	r2, [sp, #20]
	/* F6D8: blx	0x538e4 */
	.word 0xFA011081
	mov	r4, #0
	cmp	r7, #0
	mov	r5, r4
	ble _a00F74C
	add	r6, r8, r5, lsl #4
	mov	r0, r6
	/* F6F4: blx	0x53ffe */
	.word 0xFB011240
	cmp	r0, #13
	bne _a00F738
	mov	r2, #11
	mov	r1, r6
	add	r0, sp, #4
	bl _a04D4E8
	cmp	r0, #0
	bne _a00F738
	mov	r2, sp
	mov	r1, #2
	add	r0, r6, #11
	bl _a0128F0
	ldr	r1, [sp]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq _a00F774
	add	r5, r5, #1
	cmp	r5, r7
	blt _a00F6EC
	cmp	r4, #100	@ 0x64
	movge	r4, #99	@ 0x63
	mov	r2, #11
	add	r1, sp, #4
	mov	r0, r9
	bl _a05405C
	mov	r2, r4
	add	r1, pc, #48	@ 0x30
	add	r0, r9, #11
	/* F768: blx	0x538e4 */
	.word 0xFA01105D
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, pc}
	cmp	r0, r4
	addeq	r4, r4, #1
	bne _a00F744
	b _a00F738
	eorcc	r3, r5, r2, lsr r0
	ldrbcs	r5, [pc, #-2098]	@ 0xef5e
	svcpl	0x00583230
	ldmdapl	r2!, {r0, r2, r5, ip, sp}
	subeq	r4, lr, pc, asr lr
	ldrtvs	r3, [r2], #-37	@ 0xffffffdb
	andeq	r0, r0, r0

/* ---- f_00F7A0 @ 0x00F7A0 (8 B) ---- */
	.section .t00F7A0,"ax",%progbits
	.global _f00F7A0
_f00F7A0:
	ldr	r2, [pc, #-284]	@ 0xf68c
	mov	r3, r1

/* ---- f_00F7A8 @ 0x00F7A8 (88 B) ---- */
	.section .t00F7A8,"ax",%progbits
	.global _f00F7A8
_f00F7A8:
	push	{lr}		@ (str lr, [sp, #-4]!)
	add	r1, pc, #64	@ 0x40
	sub	sp, sp, #44	@ 0x2c
	ldr	r2, [r2, r0, lsl #2]
	mov	r0, sp
	/* F7BC: blx	0x538e4 */
	.word 0xFA011048
	mov	r0, sp
	bl _a04A158
	cmn	r0, #1
	beq _a00F7E8
	mov	r1, #1
	sxtb	r0, r0
	bl _a046934
	cmp	r0, #0
	moveq	r0, #1
	beq _a00F7EC
	mov	r0, #0
	add	sp, sp, #44	@ 0x2c
	pop	{pc}		@ (ldr pc, [sp], #4)
	ldrbcs	r7, [ip, #-805]	@ 0xfffffcdb
	/* F7F8: smcvs	17123	@ 0x42e3 */
	.word 0x61642E73
	andeq	r0, r0, r4, ror r0

/* ---- f_00F800 @ 0x00F800 (68 B) ---- */
	.section .t00F800,"ax",%progbits
	.global _f00F800
_f00F800:
	uxth	r1, r1
	ldr	r2, [pc, #-932]	@ 0xf468
	cmp	r0, #0
	beq _a00F81C
	cmp	r0, #1
	beq _a00F82C
	b _a00F838
	mov	r0, #65	@ 0x41
	strb	r0, [r2]
	strh	r1, [r2, #2]
	b _a00F838
	mov	r0, #67	@ 0x43
	strb	r0, [r2]
	strh	r1, [r2, #2]
	mov	r0, #0
	strh	r0, [r2, #4]
	bx	lr

/* ---- f_00F844 @ 0x00F844 (68 B) ---- */
	.section .t00F844,"ax",%progbits
	.global _f00F844
_f00F844:
	uxth	r1, r1
	ldr	r2, [pc, #-1000]	@ 0xf468
	cmp	r0, #0
	beq _a00F860
	cmp	r0, #1
	beq _a00F870
	b _a00F87C
	mov	r0, #66	@ 0x42
	strb	r0, [r2]
	strh	r1, [r2, #2]
	b _a00F87C
	mov	r0, #68	@ 0x44
	strb	r0, [r2]
	strh	r1, [r2, #2]
	mov	r0, #0
	strh	r0, [r2, #4]
	bx	lr

/* ---- f_00F888 @ 0x00F888 (32 B) ---- */
	.section .t00F888,"ax",%progbits
	.global _f00F888
_f00F888:
	ldr	r0, [pc, #-1064]	@ 0xf468
	cmp	r1, #0
	ldrheq	r0, [r0, #2]
	beq _a00F8A4
	cmp	r1, #1
	ldrheq	r0, [r0, #4]
	movne	r0, #32000	@ 0x7d00
	bx	lr

/* ---- f_00F8A8 @ 0x00F8A8 (24 B) ---- */
	.section .t00F8A8,"ax",%progbits
	.global _f00F8A8
_f00F8A8:
	ldr	r3, [pc, #752]	@ 0xfba0
	strb	r0, [r3, #1]
	ldr	r0, [pc, #748]	@ 0xfba4
	strb	r2, [r3, #2]
	mov	r2, #16
	b _a05405C

/* ---- f_00F8C0 @ 0x00F8C0 (92 B) ---- */
	.section .t00F8C0,"ax",%progbits
	.global _f00F8C0
_f00F8C0:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [pc, #720]	@ 0xfba0
	add	r1, r1, r2, lsl #4
	mov	r2, #16
	strb	r4, [r0, #1]
	strb	r3, [r0, #2]
	ldr	r0, [pc, #704]	@ 0xfba4
	bl _a05405C
	ldr	r0, [pc, #-1156]	@ 0xf468
	cmp	r4, #0
	beq _a00F90C
	cmp	r4, #1
	bne _a00F908
	mov	r1, #68	@ 0x44
	strb	r1, [r0]
	mov	r1, #200	@ 0xc8
	strh	r1, [r0, #2]
	pop	{r4, pc}
	mov	r1, #66	@ 0x42
	strb	r1, [r0]
	mov	r1, #32000	@ 0x7d00
	b _a00F904

/* ---- f_00F91C @ 0x00F91C (20 B) ---- */
	.section .t00F91C,"ax",%progbits
	.global _f00F91C
_f00F91C:
	push	{r4, lr}
	bl _a0040B4
	cmp	r0, #0
	movne	r0, #1
	pop	{r4, pc}

/* ---- f_00F930 @ 0x00F930 (668 B) ---- */
	.section .t00F930,"ax",%progbits
	.global _f00F930
_f00F930:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	fp, r2
	sub	sp, sp, #76	@ 0x4c
	mov	sl, r1
	mov	r7, r3
	mov	r2, #32
	ldr	r8, [sp, #128]	@ 0x80
	mov	r1, #64	@ 0x40
	add	r0, sp, #8
	/* F954: blx	0x54138 */
	.word 0xFA0111F7
	mov	r0, #10
	mov	r5, #0
	strb	r0, [sp, #71]	@ 0x47
	mov	r0, #13
	strb	r0, [sp, #70]	@ 0x46
	add	r0, r8, #576	@ 0x240
	mov	r4, r5
	/* F974: blx	0x63aae */
	.word 0xFB01504C
	mov	r9, r0
	str	r1, [sp, #4]
	ldr	r6, [sp, #4]
	add	r5, r5, #64	@ 0x40
	mov	r0, r5
	/* F98C: blx	0x63aae */
	.word 0xFB015046
	mov	r3, r6
	mov	r2, r9
	/* F998: blx	0x6373c */
	.word 0xFA014F67
	mov	r2, r0
	ldr	r0, [sp, #132]	@ 0x84
	mov	r3, r1
	bl _a0142B8
	bl _a014294
	mov	r0, #0
	bl _a04FE4C
	ldr	r3, [sp, #76]	@ 0x4c
	mov	r2, #64	@ 0x40
	mov	r1, #1
	add	r0, sp, #8
	bl _a0428C0
	cmp	r0, #64	@ 0x40
	bcs _a00F9E0
	add	sp, sp, #92	@ 0x5c
	mov	r0, #1
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r4, r4, #1
	cmp	r4, #8
	blt _a00F980
	add	r0, pc, #436	@ 0x1b4
	ldr	r0, [r0]
	str	r0, [sp, #72]	@ 0x48
	bl _a000A34
	mov	r2, r7
	mov	r1, r8
	mvn	r0, #0
	bl _a000A7C
	add	r2, sp, #72	@ 0x48
	mov	r1, #4
	bl _a000A7C
	mvn	r0, r0
	cmp	sl, #0
	str	r0, [sp]
	addne	r2, pc, #384	@ 0x180
	addeq	r2, pc, #388	@ 0x184
	mov	r3, fp
	add	r1, pc, #388	@ 0x184
	add	r0, sp, #8
	/* FA38: blx	0x538e4 */
	.word 0xFA010FA9
	add	r0, sp, #8
	/* FA40: blx	0x53ffe */
	.word 0xFB01116D
	add	r1, sp, #8
	mov	r2, #32
	add	r6, r5, #64	@ 0x40
	strb	r2, [r1, r0]
	mov	r0, r6
	ldr	r4, [sp, #4]
	/* FA5C: blx	0x63aae */
	.word 0xFB015012
	mov	r3, r4
	mov	r2, r9
	/* FA68: blx	0x6373c */
	.word 0xFA014F33
	mov	r2, r0
	ldr	r0, [sp, #132]	@ 0x84
	mov	r3, r1
	bl _a0142B8
	bl _a014294
	mov	r0, #0
	bl _a04FE4C
	ldr	r3, [sp, #76]	@ 0x4c
	mov	r2, #64	@ 0x40
	mov	r1, #1
	add	r0, sp, #8
	bl _a0428C0
	cmp	r0, #64	@ 0x40
	bcc _a00FB88
	mov	r4, #256	@ 0x100
	lsr	sl, r8, #8
	mov	r1, r4
	mov	r0, r8
	bl _a055148
	cmp	sl, #0
	mov	fp, r1
	mov	r5, #0
	ble _a00FB2C
	ldr	r8, [sp, #4]
	add	r6, r6, r4
	mov	r0, r6
	/* FAD4: blx	0x63aae */
	.word 0xFB014FF4
	mov	r2, r9
	mov	r3, r8
	/* FAE0: blx	0x6373c */
	.word 0xFA014F15
	mov	r2, r0
	ldr	r0, [sp, #132]	@ 0x84
	mov	r3, r1
	bl _a0142B8
	bl _a014294
	mov	r0, #0
	bl _a04FE4C
	ldr	r3, [sp, #76]	@ 0x4c
	mov	r2, r4
	mov	r1, #1
	mov	r0, r7
	bl _a0428C0
	cmp	r0, r4
	blt _a00FB88
	add	r5, r5, #1
	cmp	r5, sl
	add	r7, r7, r4
	blt _a00FAC8
	cmp	fp, #0
	beq _a00FB94
	ldr	r5, [sp, #4]
	add	r0, r6, fp
	mov	r4, r9
	/* FB40: blx	0x63aae */
	.word 0xFB014FD9
	mov	r2, r4
	mov	r3, r5
	/* FB4C: blx	0x6373c */
	.word 0xFA014EFA
	mov	r2, r0
	ldr	r0, [sp, #132]	@ 0x84
	mov	r3, r1
	bl _a0142B8
	bl _a014294
	mov	r0, #0
	bl _a04FE4C
	ldr	r3, [sp, #76]	@ 0x4c
	mov	r2, fp
	mov	r1, #1
	mov	r0, r7
	bl _a0428C0
	cmp	r0, fp
	bge _a00FB94
	add	sp, sp, #92	@ 0x5c
	mov	r0, #2
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	sp, sp, #92	@ 0x5c
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* FBA0: strdcs	r0, [r0], r4 */
	.word 0x208001F4
	addcs	r4, r8, sl, lsr r6
	orrsne	lr, lr, #42496	@ 0xa600
	strbvc	r6, [lr, #-1357]!	@ 0xfffffab3
	andeq	r0, r0, r0
	/* FBB4: cfstr64mi	mvdx6, [sp], #-308	@ 0xfffffecc */
	.word 0x4C6D654D
	rsbseq	r7, r4, r9, ror #6
	eorcs	r7, r0, r5, lsr #6
	eorcs	r6, r0, r5, lsr #8
	ldmdapl	r8!, {r0, r2, r5, ip, sp}
	andeq	r0, r0, r0

/* ---- f_00FBCC @ 0x00FBCC (540 B) ---- */
	.section .t00FBCC,"ax",%progbits
	.global _f00FBCC
_f00FBCC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r2
	sub	sp, sp, #64	@ 0x40
	mov	r7, r1
	mov	r5, r0
	mov	r2, #5
	mov	r1, #1
	add	r0, sp, #48	@ 0x30
	bl _a0142AC
	ldr	r0, [sp, #48]	@ 0x30
	bl _a014294
	bl _a03EDE4
	cmp	r0, #0
	bne _a00FD88
	ldr	r4, [pc, #-1408]	@ 0xf68c
	ldr	r0, [r4, r5, lsl #2]
	bl _a04B654
	cmp	r0, #0
	beq _a00FD4C
	bl _a04B6FC
	ldr	r3, [pc, #412]	@ 0xfdc0
	mov	r2, #0
	add	r0, sp, #48	@ 0x30
	bl _a0142B8
	bl _a014294
	ldr	r2, [r4, r5, lsl #2]
	mov	r3, r7
	add	r1, pc, #388	@ 0x184
	add	r0, sp, #8
	/* FC40: blx	0x538e4 */
	.word 0xFA010F27
	add	r1, pc, #388	@ 0x184
	add	r0, sp, #8
	bl _a040D00
	movs	r8, r0
	beq _a00FD84
	mov	r0, #1
	bl _a025CF4
	movw	r0, #33616	@ 0x8350
	bl _a0126F0
	mov	r4, r0
	movw	r1, #32016	@ 0x7d10
	add	r0, r0, #1600	@ 0x640
	/* FC74: blx	0x54150 */
	.word 0xFA011135
	strb	r5, [r4, #1600]	@ 0x640
	lsr	r0, r5, #8
	strb	r0, [r4, #1601]	@ 0x641
	lsr	r0, r5, #16
	strb	r0, [r4, #1602]	@ 0x642
	lsr	r0, r5, #24
	strb	r0, [r4, #1603]	@ 0x643
	lsr	r0, r6, #8
	strb	r6, [r4, #1604]	@ 0x644
	mov	r2, #32000	@ 0x7d00
	strb	r0, [r4, #1605]	@ 0x645
	lsr	r0, r6, #16
	strb	r0, [r4, #1606]	@ 0x646
	lsr	r0, r6, #24
	ldr	r1, [pc, #284]	@ 0xfdd4
	strb	r0, [r4, #1607]	@ 0x647
	add	r0, r4, #1616	@ 0x650
	bl _a05405C
	movw	r2, #32016	@ 0x7d10
	add	r1, r4, #1600	@ 0x640
	mov	r0, #0
	bl _a014BA4
	ldr	r3, [pc, #256]	@ 0xfdd8
	cmp	r5, #0
	moveq	r7, #32000	@ 0x7d00
	movne	r7, #200	@ 0xc8
	mov	r2, #0
	add	r0, sp, #48	@ 0x30
	bl _a0142B8
	bl _a014294
	ldr	r1, [sp, #52]	@ 0x34
	mov	r2, #99	@ 0x63
	add	r0, sp, #56	@ 0x38
	bl _a0142AC
	add	r1, sp, #56	@ 0x38
	add	r0, r7, #16
	add	r3, r4, #1600	@ 0x640
	mov	r2, r6
	strd	r0, [sp]
	mov	r1, r5
	mov	r0, r8
	bl _a00F930
	mov	r4, r0
	bl _a032ADC
	mov	r0, #0
	bl _a025CF4
	cmp	r4, #0
	beq _a00FD90
	bl _a04CBA0
	mov	r4, r0
	mov	r0, r8
	bl _a041234
	b _a00FDB4
	add	r0, pc, #136	@ 0x88
	bl _a04B654
	cmp	r0, #0
	beq _a00FD74
	bl _a04B6FC
	ldr	r0, [r4, r5, lsl #2]
	bl _a04B130
	cmp	r0, #0
	bne _a00FD84
	b _a00FC1C
	add	r0, pc, #96	@ 0x60
	bl _a04B130
	cmp	r0, #0
	beq _a00FD60
	bl _a04CBA0
	add	sp, sp, #64	@ 0x40
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #1
	bl _a03EE90
	mov	r0, r8
	bl _a041234
	mov	r4, r0
	mov	r0, #0
	bl _a03EE90
	mov	r0, #100	@ 0x64
	bl _a014294
	add	sp, sp, #64	@ 0x40
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	svccc	0x00e00000
	ldrbcs	r7, [ip, #-805]	@ 0xfffffcdb
	/* FDC8: smcvs	17123	@ 0x42e3 */
	.word 0x61642E73
	andeq	r0, r0, r4, ror r0
	andeq	r0, r0, r7, ror r0
	addcs	ip, r7, sl, lsr r9
	svccc	0x00f00000	@ IMB
	ldrbmi	r3, [ip], -r9, asr #20
	/* FDE0: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	andeq	r0, r0, r0, lsr r0

/* ---- f_00FDE8 @ 0x00FDE8 (896 B) ---- */
	.section .t00FDE8,"ax",%progbits
	.global _f00FDE8
_f00FDE8:
	push	{r0, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	sub	sp, sp, #384	@ 0x180
	ldr	r0, [sp, #384]	@ 0x180
	ldr	r0, [r0]
	bl _a014294
	ldr	r1, [pc, #-1912]	@ 0xf68c
	ldr	r3, [pc, #-612]	@ 0xfba4
	sub	r6, r1, #16
	ldrb	r0, [r6, #1]
	ldr	r2, [r1, r0, lsl #2]
	sub	r1, pc, #84	@ 0x54
	add	r0, sp, #256	@ 0x100
	/* FE18: blx	0x538e4 */
	.word 0xFA010EB1
	ldrb	r0, [r6, #1]
	mov	r4, #4
	cmp	r0, #0
	movweq	r7, #32592	@ 0x7f50
	beq _a00FE44
	cmp	r0, #1
	strbne	r4, [r6, #5]
	moveq	r7, #792	@ 0x318
	movne	r0, #2
	bne _a00FF1C
	add	r1, sp, #304	@ 0x130
	add	r0, sp, #256	@ 0x100
	bl _a04A10C
	cmp	r0, #0
	strbne	r4, [r6, #5]
	bne _a00FF18
	ldr	r0, [sp, #356]	@ 0x164
	mov	r8, #1
	cmp	r0, r7
	bne _a00FF24
	add	r0, sp, #256	@ 0x100
	add	r1, pc, #740	@ 0x2e4
	bl _a040D00
	cmp	r0, #0
	str	r0, [sp, #296]	@ 0x128
	beq _a00FF24
	mov	r4, #0
	mov	r5, r4
	mov	r0, r7
	str	sp, [sp, #300]	@ 0x12c
	/* FE94: blx	0x63adc */
	.word 0xFA014F10
	mov	sl, r1
	mov	r9, r0
	add	r4, r4, #64	@ 0x40
	mov	r0, r4
	/* FEA8: blx	0x63aae */
	.word 0xFB014EFF
	mov	r2, r9
	mov	r3, sl
	/* FEB4: blx	0x6373c */
	.word 0xFA014E20
	mov	r2, r0
	ldr	r0, [sp, #384]	@ 0x180
	mov	r3, r1
	bl _a0142B8
	bl _a014294
	ldr	r3, [sp, #296]	@ 0x128
	mov	r2, #64	@ 0x40
	mov	r1, #1
	mov	r0, sp
	bl _a041C9C
	cmp	r0, #0
	beq _a00FF90
	mov	r0, #0
	bl _a04FE4C
	add	r5, r5, #1
	cmp	r5, #9
	blt _a00FEA0
	mov	r0, #0
	strb	r0, [sp, #64]	@ 0x40
	mov	r0, sp
	/* FF08: blx	0x53ffe */
	.word 0xFB01103B
	cmp	r0, #64	@ 0x40
	bne _a00FF90
	b _a00FF2C
	mov	r0, #2
	add	sp, sp, #388	@ 0x184
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	strb	r8, [r6, #5]
	b _a00FF18
	add	r2, sp, #300	@ 0x12c
	add	r1, pc, #552	@ 0x228
	mov	r0, sp
	bl _a04D564
	cmp	r0, #0
	beq _a00FF90
	ldr	r0, [sp, #300]	@ 0x12c
	add	r2, sp, #300	@ 0x12c
	add	r1, pc, #524	@ 0x20c
	bl _a04D564
	cmp	r0, #0
	beq _a00FF90
	ldr	r0, [sp, #300]	@ 0x12c
	add	r2, sp, #300	@ 0x12c
	add	r1, pc, #500	@ 0x1f4
	bl _a04D564
	movs	r5, r0
	beq _a00FF90
	add	r2, sp, #372	@ 0x174
	mov	r1, #8
	bl _a012830
	str	r0, [sp, #380]	@ 0x17c
	ldr	r0, [sp, #372]	@ 0x174
	cmp	r0, r5
	bne _a00FFA0
	strb	r8, [r6, #5]
	ldr	r0, [sp, #296]	@ 0x128
	bl _a041234
	b _a00FF18
	mvn	r0, #0
	str	r0, [sp, #360]	@ 0x168
	add	r0, pc, #436	@ 0x1b4
	ldr	r0, [r0]
	str	r0, [sp, #376]	@ 0x178
	bl _a000A34
	mov	r0, #1
	bl _a025CF4
	movw	r0, #33616	@ 0x8350
	bl _a0126F0
	mov	fp, r0
	mov	r0, #2
	str	r0, [sp, #368]	@ 0x170
	mov	r0, #0
	add	r7, fp, #1600	@ 0x640
	str	r0, [sp, #364]	@ 0x16c
	ldr	r3, [sp, #296]	@ 0x128
	mov	r2, #256	@ 0x100
	mov	r1, #1
	mov	r0, sp
	bl _a041C9C
	movs	r5, r0
	beq _a010070
	add	r4, r4, r5
	mov	r0, r4
	/* 10004: blx	0x63aae */
	.word 0xFB014EA8
	mov	r2, r9
	mov	r3, sl
	/* 10010: blx	0x6373c */
	.word 0xFA014DC9
	mov	r2, r0
	ldr	r0, [sp, #384]	@ 0x180
	mov	r3, r1
	bl _a0142B8
	bl _a014294
	mov	r0, #0
	bl _a04FE4C
	ldr	r0, [sp, #360]	@ 0x168
	mov	r2, sp
	mov	r1, r5
	bl _a000A7C
	str	r0, [sp, #360]	@ 0x168
	mov	r2, r5
	ldr	r0, [sp, #364]	@ 0x16c
	mov	r1, sp
	bl _a014B40
	str	r0, [sp, #364]	@ 0x16c
	mov	r2, r5
	mov	r1, sp
	mov	r0, r7
	bl _a05405C
	add	r7, r7, r5
	b _a00FFE0
	ldr	r0, [sp, #296]	@ 0x128
	bl _a041234
	ldr	r0, [sp, #360]	@ 0x168
	add	r2, sp, #376	@ 0x178
	mov	r1, #4
	bl _a000A7C
	mvn	r0, r0
	ldr	r3, [pc, #-700]	@ 0xfdd8
	mov	r4, r0
	ldr	r0, [sp, #384]	@ 0x180
	mov	r2, #0
	bl _a0142B8
	bl _a014294
	ldr	r0, [sp, #380]	@ 0x17c
	cmp	r0, r4
	bne _a0100DC
	ldrb	r2, [fp, #1600]	@ 0x640
	ldrb	r1, [fp, #1603]	@ 0x643
	mov	r0, r2
	ldrb	r2, [fp, #1601]	@ 0x641
	orr	r0, r0, r2, lsl #8
	ldrb	r2, [fp, #1602]	@ 0x642
	orr	r0, r0, r2, lsl #16
	orr	r0, r0, r1, lsl #24
	ldrb	r1, [r6, #1]
	cmp	r0, r1
	beq _a0100E4
	strb	r8, [r6, #5]
	b _a010144
	movw	r0, #1604	@ 0x644
	add	r1, fp, r0
	ldrb	r2, [r1]
	mov	r0, r2
	ldrb	r2, [r1, #1]
	orr	r0, r0, r2, lsl #8
	ldrb	r2, [r1, #2]
	ldrb	r1, [r1, #3]
	orr	r0, r0, r2, lsl #16
	orr	r0, r0, r1, lsl #24
	ldrb	r1, [r6, #2]
	cmp	r0, r1
	beq _a010124
	mov	r0, #2
	strb	r0, [r6, #5]
	b _a010144
	ldr	r0, [pc, #-856]	@ 0xfdd4
	mov	r2, #32000	@ 0x7d00
	add	r1, fp, #1616	@ 0x650
	bl _a05405C
	mov	r0, #0
	strb	r0, [r6, #5]
	mov	r0, #1
	str	r0, [sp, #368]	@ 0x170
	bl _a032ADC
	mov	r0, #0
	bl _a025CF4
	ldr	r0, [sp, #368]	@ 0x170
	add	sp, sp, #388	@ 0x184
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	andeq	r6, r0, r2, ror r2
	andeq	r0, r0, r0, lsr #32
	orrsne	lr, lr, #42496	@ 0xa600

