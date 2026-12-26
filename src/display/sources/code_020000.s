/*
 * DISPLAY 固件代码区 0x020000-0x02FFFF
 * 每段一个 .tXXXXXX section, 链接时放回原始地址。
 * 分支用绝对符号 _aXXXXXX; 无法由汇编器精确复现的指令用 .word + 注释。
 */
	.syntax unified
	.arm

/* ---- f_020094 @ 0x020094 (508 B) ---- */
	.section .t020094,"ax",%progbits
	.global _f020094
_f020094:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	cmp	r0, #0
	ldr	fp, [pc, #1756]	@ 0x20780
	cmpne	r0, #1
	add	r4, fp, #256	@ 0x100
	sub	r5, r4, #15872	@ 0x3e00
	sub	r6, r4, #15616	@ 0x3d00
	add	r7, r4, #256	@ 0x100
	sub	r8, r4, #15360	@ 0x3c00
	sub	r9, r4, #15104	@ 0x3b00
	sub	sl, r4, #14080	@ 0x3700
	beq _a0200D0
	cmp	r0, #2
	cmpne	r0, #3
	bne _a02028C
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	mov	r0, fp
	bl _a05604C
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	mov	r0, r4
	bl _a05604C
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	mov	r0, r5
	bl _a05604C
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	mov	r0, r6
	bl _a05604C
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	mov	r0, r7
	bl _a05604C
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	mov	r0, r4
	bl _a05604C
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	mov	r0, r8
	bl _a05604C
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	mov	r0, r9
	bl _a05604C
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	mov	r0, sl
	bl _a05604C
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	mov	r0, r7
	bl _a05604C
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	mov	r0, r6
	bl _a05604C
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	mov	r0, fp
	bl _a05604C
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	mov	r0, r4
	bl _a05604C
	mov	r2, #1
	mov	r3, #2
	mov	r1, r2
	mov	r0, r5
	bl _a05604C
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	mov	r0, r6
	bl _a05604C
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	mov	r0, r7
	bl _a05604C
	mov	r2, #1
	mov	r3, #2
	mov	r1, r2
	mov	r0, r4
	bl _a05604C
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	mov	r0, r8
	bl _a05604C
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	mov	r0, r9
	bl _a05604C
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	mov	r0, sl
	bl _a05604C
	mov	r2, #1
	mov	r3, #2
	mov	r1, r2
	mov	r0, r7
	bl _a05604C
	mov	r0, r6
	mov	r2, #1
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r3, #2
	mov	r1, r2
	b _a05604C
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_020290 @ 0x020290 (144 B) ---- */
	.section .t020290,"ax",%progbits
	.global _f020290
_f020290:
	push	{r3, r4, r5, lr}
	mov	r3, #128	@ 0x80
	ldr	r4, [pc, #1252]	@ 0x20784
	mov	r2, #7
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldrb	r0, [r4]
	strb	r0, [sp]
	mov	r0, #0
	bl _a020094
	mov	r0, #0
	bl _a01FF74
	ldr	r1, [pc, #1212]	@ 0x20788
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a02031C
	mov	r0, #0
	ldr	r1, [pc, #1192]	@ 0x2078c
	bl _a04E228
	cmp	r0, #0
	ble _a02031C
	mov	r0, #0
	ldr	r1, [pc, #1176]	@ 0x20790
	bl _a04E228
	cmp	r0, #0
	ble _a02031C
	mov	r0, #191	@ 0xbf
	bl _a016354
	mov	r0, #190	@ 0xbe
	bl _a016354
	pop	{r3, r4, r5, lr}
	mov	r0, #189	@ 0xbd
	b _a016354
	pop	{r3, r4, r5, pc}

/* ---- f_020320 @ 0x020320 (144 B) ---- */
	.section .t020320,"ax",%progbits
	.global _f020320
_f020320:
	push	{r3, r4, r5, lr}
	mov	r3, #64	@ 0x40
	ldr	r4, [pc, #1108]	@ 0x20784
	mov	r2, #6
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldrb	r0, [r4]
	strb	r0, [sp]
	mov	r0, #1
	bl _a020094
	mov	r0, #1
	bl _a01FF74
	ldr	r1, [pc, #1080]	@ 0x20794
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a0203AC
	mov	r0, #0
	ldr	r1, [pc, #1060]	@ 0x20798
	bl _a04E228
	cmp	r0, #0
	ble _a0203AC
	mov	r0, #0
	ldr	r1, [pc, #1044]	@ 0x2079c
	bl _a04E228
	cmp	r0, #0
	ble _a0203AC
	mov	r0, #199	@ 0xc7
	bl _a016354
	mov	r0, #198	@ 0xc6
	bl _a016354
	pop	{r3, r4, r5, lr}
	mov	r0, #197	@ 0xc5
	b _a016354
	pop	{r3, r4, r5, pc}

/* ---- f_0203B0 @ 0x0203B0 (136 B) ---- */
	.section .t0203B0,"ax",%progbits
	.global _f0203B0
_f0203B0:
	push	{r3, r4, r5, lr}
	mov	r3, #32
	ldr	r4, [pc, #964]	@ 0x20784
	mov	r2, #5
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldrb	r0, [r4]
	strb	r0, [sp]
	mov	r0, #2
	bl _a01FF74
	ldr	r1, [pc, #956]	@ 0x207a0
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a020434
	mov	r0, #0
	ldr	r1, [pc, #936]	@ 0x207a4
	bl _a04E228
	cmp	r0, #0
	ble _a020434
	mov	r0, #0
	ldr	r1, [pc, #920]	@ 0x207a8
	bl _a04E228
	cmp	r0, #0
	ble _a020434
	mov	r0, #207	@ 0xcf
	bl _a016354
	mov	r0, #206	@ 0xce
	bl _a016354
	pop	{r3, r4, r5, lr}
	mov	r0, #205	@ 0xcd
	b _a016354
	pop	{r3, r4, r5, pc}

/* ---- f_020438 @ 0x020438 (136 B) ---- */
	.section .t020438,"ax",%progbits
	.global _f020438
_f020438:
	push	{r3, r4, r5, lr}
	mov	r3, #16
	ldr	r4, [pc, #828]	@ 0x20784
	mov	r2, #4
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldrb	r0, [r4]
	strb	r0, [sp]
	mov	r0, #3
	bl _a01FF74
	ldr	r1, [pc, #832]	@ 0x207ac
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a0204BC
	mov	r0, #0
	ldr	r1, [pc, #812]	@ 0x207b0
	bl _a04E228
	cmp	r0, #0
	ble _a0204BC
	mov	r0, #0
	ldr	r1, [pc, #796]	@ 0x207b4
	bl _a04E228
	cmp	r0, #0
	ble _a0204BC
	mov	r0, #215	@ 0xd7
	bl _a016354
	mov	r0, #214	@ 0xd6
	bl _a016354
	pop	{r3, r4, r5, lr}
	mov	r0, #213	@ 0xd5
	b _a016354
	pop	{r3, r4, r5, pc}

/* ---- f_0204C0 @ 0x0204C0 (16 B) ---- */
	.section .t0204C0,"ax",%progbits
	.global _f0204C0
_f0204C0:
	ldr	r1, [pc, #752]	@ 0x207b8
	mov	r0, #0
	strb	r0, [r1]
	bx	lr

/* ---- f_0204D0 @ 0x0204D0 (16 B) ---- */
	.section .t0204D0,"ax",%progbits
	.global _f0204D0
_f0204D0:
	ldr	r1, [pc, #736]	@ 0x207b8
	mov	r0, #0
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_0204E0 @ 0x0204E0 (16 B) ---- */
	.section .t0204E0,"ax",%progbits
	.global _f0204E0
_f0204E0:
	ldr	r1, [pc, #720]	@ 0x207b8
	mov	r0, #0
	strb	r0, [r1, #2]
	bx	lr

/* ---- f_0204F0 @ 0x0204F0 (16 B) ---- */
	.section .t0204F0,"ax",%progbits
	.global _f0204F0
_f0204F0:
	ldr	r1, [pc, #704]	@ 0x207b8
	mov	r0, #0
	strb	r0, [r1, #3]
	bx	lr

/* ---- f_020500 @ 0x020500 (16 B) ---- */
	.section .t020500,"ax",%progbits
	.global _f020500
_f020500:
	ldr	r1, [pc, #692]	@ 0x207bc
	mov	r0, #0
	strb	r0, [r1]
	bx	lr

/* ---- f_020510 @ 0x020510 (16 B) ---- */
	.section .t020510,"ax",%progbits
	.global _f020510
_f020510:
	ldr	r1, [pc, #676]	@ 0x207bc
	mov	r0, #0
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_020520 @ 0x020520 (16 B) ---- */
	.section .t020520,"ax",%progbits
	.global _f020520
_f020520:
	ldr	r1, [pc, #660]	@ 0x207bc
	mov	r0, #0
	strb	r0, [r1, #2]
	bx	lr

/* ---- f_020530 @ 0x020530 (16 B) ---- */
	.section .t020530,"ax",%progbits
	.global _f020530
_f020530:
	ldr	r1, [pc, #644]	@ 0x207bc
	mov	r0, #0
	strb	r0, [r1, #3]
	bx	lr

/* ---- f_020540 @ 0x020540 (24 B) ---- */
	.section .t020540,"ax",%progbits
	.global _f020540
_f020540:
	cmp	r0, #0
	mov	r1, #0
	ldreq	r0, [pc, #624]	@ 0x207c0
	ldrne	r0, [pc, #612]	@ 0x207b8
	strb	r1, [r0]
	bx	lr

/* ---- f_020558 @ 0x020558 (24 B) ---- */
	.section .t020558,"ax",%progbits
	.global _f020558
_f020558:
	cmp	r0, #0
	mov	r1, #0
	ldreq	r0, [pc, #600]	@ 0x207c0
	ldrne	r0, [pc, #588]	@ 0x207b8
	strb	r1, [r0, #1]
	bx	lr

/* ---- f_020570 @ 0x020570 (24 B) ---- */
	.section .t020570,"ax",%progbits
	.global _f020570
_f020570:
	cmp	r0, #0
	mov	r1, #0
	ldreq	r0, [pc, #576]	@ 0x207c0
	ldrne	r0, [pc, #564]	@ 0x207b8
	strb	r1, [r0, #2]
	bx	lr

/* ---- f_020588 @ 0x020588 (24 B) ---- */
	.section .t020588,"ax",%progbits
	.global _f020588
_f020588:
	cmp	r0, #0
	mov	r1, #0
	ldreq	r0, [pc, #552]	@ 0x207c0
	ldrne	r0, [pc, #540]	@ 0x207b8
	strb	r1, [r0, #3]
	bx	lr

/* ---- f_0205A0 @ 0x0205A0 (16 B) ---- */
	.section .t0205A0,"ax",%progbits
	.global _f0205A0
_f0205A0:
	ldr	r1, [pc, #528]	@ 0x207b8
	mov	r0, #1
	strb	r0, [r1]
	bx	lr

/* ---- f_0205B0 @ 0x0205B0 (16 B) ---- */
	.section .t0205B0,"ax",%progbits
	.global _f0205B0
_f0205B0:
	ldr	r1, [pc, #512]	@ 0x207b8
	mov	r0, #1
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_0205C0 @ 0x0205C0 (32 B) ---- */
	.section .t0205C0,"ax",%progbits
	.global _f0205C0
_f0205C0:
	ldr	r1, [pc, #496]	@ 0x207b8
	mov	r0, #1
	strb	r0, [r1, #2]
	bx	lr
	ldr	r1, [pc, #480]	@ 0x207b8
	mov	r0, #1
	strb	r0, [r1, #3]
	bx	lr

/* ---- f_0205E0 @ 0x0205E0 (16 B) ---- */
	.section .t0205E0,"ax",%progbits
	.global _f0205E0
_f0205E0:
	ldr	r1, [pc, #468]	@ 0x207bc
	mov	r0, #1
	strb	r0, [r1]
	bx	lr

/* ---- f_0205F0 @ 0x0205F0 (16 B) ---- */
	.section .t0205F0,"ax",%progbits
	.global _f0205F0
_f0205F0:
	ldr	r1, [pc, #452]	@ 0x207bc
	mov	r0, #1
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_020600 @ 0x020600 (32 B) ---- */
	.section .t020600,"ax",%progbits
	.global _f020600
_f020600:
	ldr	r1, [pc, #436]	@ 0x207bc
	mov	r0, #1
	strb	r0, [r1, #2]
	add	r0, r1, #8
	ldrb	r1, [r0, #2]
	add	r1, r1, #1
	strb	r1, [r0, #2]
	bx	lr

/* ---- f_020620 @ 0x020620 (28 B) ---- */
	.section .t020620,"ax",%progbits
	.global _f020620
_f020620:
	ldr	r0, [pc, #412]	@ 0x207c4
	ldrb	r0, [r0, #2]
	bx	lr
	ldr	r1, [pc, #392]	@ 0x207bc
	mov	r0, #1
	strb	r0, [r1, #3]
	bx	lr

/* ---- f_02063C @ 0x02063C (16 B) ---- */
	.section .t02063C,"ax",%progbits
	.global _f02063C
_f02063C:
	ldr	r1, [pc, #380]	@ 0x207c0
	mov	r0, #1
	strb	r0, [r1]
	bx	lr

/* ---- f_02064C @ 0x02064C (16 B) ---- */
	.section .t02064C,"ax",%progbits
	.global _f02064C
_f02064C:
	ldr	r1, [pc, #364]	@ 0x207c0
	mov	r0, #1
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_02065C @ 0x02065C (32 B) ---- */
	.section .t02065C,"ax",%progbits
	.global _f02065C
_f02065C:
	ldr	r1, [pc, #348]	@ 0x207c0
	mov	r0, #1
	strb	r0, [r1, #2]
	bx	lr
	ldr	r1, [pc, #332]	@ 0x207c0
	mov	r0, #1
	strb	r0, [r1, #3]
	bx	lr

/* ---- f_02067C @ 0x02067C (20 B) ---- */
	.section .t02067C,"ax",%progbits
	.global _f02067C
_f02067C:
	ldr	r0, [pc, #308]	@ 0x207b8
	ldrb	r1, [r0]
	cmp	r1, #0
	beq _a020680
	bx	lr

/* ---- f_020690 @ 0x020690 (20 B) ---- */
	.section .t020690,"ax",%progbits
	.global _f020690
_f020690:
	ldr	r0, [pc, #288]	@ 0x207b8
	ldrb	r1, [r0, #1]
	cmp	r1, #0
	beq _a020694
	bx	lr

/* ---- f_0206A4 @ 0x0206A4 (20 B) ---- */
	.section .t0206A4,"ax",%progbits
	.global _f0206A4
_f0206A4:
	ldr	r0, [pc, #268]	@ 0x207b8
	ldrb	r1, [r0, #2]
	cmp	r1, #0
	beq _a0206A8
	bx	lr

/* ---- f_0206B8 @ 0x0206B8 (20 B) ---- */
	.section .t0206B8,"ax",%progbits
	.global _f0206B8
_f0206B8:
	ldr	r0, [pc, #248]	@ 0x207b8
	ldrb	r1, [r0, #3]
	cmp	r1, #0
	beq _a0206BC
	bx	lr

/* ---- f_0206CC @ 0x0206CC (20 B) ---- */
	.section .t0206CC,"ax",%progbits
	.global _f0206CC
_f0206CC:
	ldr	r0, [pc, #232]	@ 0x207bc
	ldrb	r1, [r0]
	cmp	r1, #0
	beq _a0206D0
	bx	lr

/* ---- f_0206E0 @ 0x0206E0 (20 B) ---- */
	.section .t0206E0,"ax",%progbits
	.global _f0206E0
_f0206E0:
	ldr	r0, [pc, #212]	@ 0x207bc
	ldrb	r1, [r0, #1]
	cmp	r1, #0
	beq _a0206E4
	bx	lr

/* ---- f_0206F4 @ 0x0206F4 (20 B) ---- */
	.section .t0206F4,"ax",%progbits
	.global _f0206F4
_f0206F4:
	ldr	r0, [pc, #192]	@ 0x207bc
	ldrb	r1, [r0, #2]
	cmp	r1, #0
	beq _a0206F8
	bx	lr

/* ---- f_020708 @ 0x020708 (20 B) ---- */
	.section .t020708,"ax",%progbits
	.global _f020708
_f020708:
	ldr	r0, [pc, #172]	@ 0x207bc
	ldrb	r1, [r0, #3]
	cmp	r1, #0
	beq _a02070C
	bx	lr

/* ---- f_02071C @ 0x02071C (48 B) ---- */
	.section .t02071C,"ax",%progbits
	.global _f02071C
_f02071C:
	cmp	r0, #0
	ldreq	r0, [pc, #152]	@ 0x207c0
	ldrne	r0, [pc, #140]	@ 0x207b8
	beq _a02073C
	ldrb	r1, [r0]
	cmp	r1, #0
	beq _a02072C
	bx	lr
	ldrb	r1, [r0]
	cmp	r1, #0
	beq _a02073C
	bx	lr

/* ---- f_02074C @ 0x02074C (124 B) ---- */
	.section .t02074C,"ax",%progbits
	.global _f02074C
_f02074C:
	cmp	r0, #0
	ldreq	r0, [pc, #104]	@ 0x207c0
	ldrne	r0, [pc, #92]	@ 0x207b8
	beq _a02076C
	ldrb	r1, [r0, #1]
	cmp	r1, #0
	beq _a02075C
	bx	lr
	ldrb	r1, [r0, #1]
	cmp	r1, #0
	beq _a02076C
	bx	lr
	andscs	r5, r6, r8, ror lr
	ldc2l	0, cr7, [lr], #16
	ldc2l	4, cr0, [lr], #224	@ 0xe0
	andscs	r5, r6, r8, lsl #27
	/* 2078C: mulscs	r6, ip, sp */
	.word 0x20165D9C
	/* 20790: @ <UNDEFINED> instruction: 0x20165db0 */
	.word 0x20165DB0
	andscs	r5, r6, r4, asr #27
	/* 20798: @ <UNDEFINED> instruction: 0x20165dd8 */
	.word 0x20165DD8
	andscs	r5, r6, ip, ror #27
	andscs	r5, r6, r0, lsl #28
	andscs	r5, r6, r4, lsl lr
	andscs	r5, r6, r8, lsr #28
	andscs	r5, r6, ip, lsr lr
	andscs	r5, r6, r0, asr lr
	andscs	r5, r6, r4, ror #28
	addcs	r0, r0, r8, ror #7
	addcs	r0, r0, ip, ror #7
	/* 207C0: strdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208003F0
	/* 207C4: strdcs	r0, [r0], r4 */
	.word 0x208003F4

/* ---- f_0207C8 @ 0x0207C8 (48 B) ---- */
	.section .t0207C8,"ax",%progbits
	.global _f0207C8
_f0207C8:
	cmp	r0, #0
	ldreq	r0, [pc, #-20]	@ 0x207c0
	ldrne	r0, [pc, #-32]	@ 0x207b8
	beq _a0207E8
	ldrb	r1, [r0, #2]
	cmp	r1, #0
	beq _a0207D8
	bx	lr
	ldrb	r1, [r0, #2]
	cmp	r1, #0
	beq _a0207E8
	bx	lr

/* ---- f_0207F8 @ 0x0207F8 (48 B) ---- */
	.section .t0207F8,"ax",%progbits
	.global _f0207F8
_f0207F8:
	cmp	r0, #0
	ldreq	r0, [pc, #-68]	@ 0x207c0
	ldrne	r0, [pc, #-80]	@ 0x207b8
	beq _a020818
	ldrb	r1, [r0, #3]
	cmp	r1, #0
	beq _a020808
	bx	lr
	ldrb	r1, [r0, #3]
	cmp	r1, #0
	beq _a020818
	bx	lr

/* ---- f_020828 @ 0x020828 (72 B) ---- */
	.section .t020828,"ax",%progbits
	.global _f020828
_f020828:
	push	{r4, lr}
	cmp	r0, #0
	ldr	r4, [pc, #512]	@ 0x20a38
	beq _a020854
	mov	r2, #128	@ 0x80
	mov	r1, #7
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a020838
	pop	{r4, pc}
	mov	r2, #128	@ 0x80
	mov	r1, #7
	mov	r0, r4
	bl _a056074
	cmp	r0, #1
	beq _a020854
	pop	{r4, pc}

/* ---- f_020870 @ 0x020870 (72 B) ---- */
	.section .t020870,"ax",%progbits
	.global _f020870
_f020870:
	push	{r4, lr}
	cmp	r0, #0
	ldr	r4, [pc, #444]	@ 0x20a3c
	beq _a02089C
	mov	r2, #128	@ 0x80
	mov	r1, #7
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a020880
	pop	{r4, pc}
	mov	r2, #128	@ 0x80
	mov	r1, #7
	mov	r0, r4
	bl _a056074
	cmp	r0, #1
	beq _a02089C
	pop	{r4, pc}

/* ---- f_0208B8 @ 0x0208B8 (72 B) ---- */
	.section .t0208B8,"ax",%progbits
	.global _f0208B8
_f0208B8:
	push	{r4, lr}
	cmp	r0, #0
	ldr	r4, [pc, #376]	@ 0x20a40
	beq _a0208E4
	mov	r2, #128	@ 0x80
	mov	r1, #7
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a0208C8
	pop	{r4, pc}
	mov	r2, #128	@ 0x80
	mov	r1, #7
	mov	r0, r4
	bl _a056074
	cmp	r0, #1
	beq _a0208E4
	pop	{r4, pc}

/* ---- f_020900 @ 0x020900 (72 B) ---- */
	.section .t020900,"ax",%progbits
	.global _f020900
_f020900:
	push	{r4, lr}
	cmp	r0, #0
	ldr	r4, [pc, #308]	@ 0x20a44
	beq _a02092C
	mov	r2, #128	@ 0x80
	mov	r1, #7
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a020910
	pop	{r4, pc}
	mov	r2, #128	@ 0x80
	mov	r1, #7
	mov	r0, r4
	bl _a056074
	cmp	r0, #1
	beq _a02092C
	pop	{r4, pc}

/* ---- f_020948 @ 0x020948 (36 B) ---- */
	.section .t020948,"ax",%progbits
	.global _f020948
_f020948:
	push	{r4, lr}
	ldr	r4, [pc, #244]	@ 0x20a48
	mov	r2, #8
	mov	r1, #3
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a020950
	pop	{r4, pc}

/* ---- f_02096C @ 0x02096C (36 B) ---- */
	.section .t02096C,"ax",%progbits
	.global _f02096C
_f02096C:
	push	{r4, lr}
	ldr	r4, [pc, #212]	@ 0x20a4c
	mov	r2, #8
	mov	r1, #3
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a020974
	pop	{r4, pc}

/* ---- f_020990 @ 0x020990 (36 B) ---- */
	.section .t020990,"ax",%progbits
	.global _f020990
_f020990:
	push	{r4, lr}
	ldr	r4, [pc, #180]	@ 0x20a50
	mov	r2, #8
	mov	r1, #3
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a020998
	pop	{r4, pc}

/* ---- f_0209B4 @ 0x0209B4 (164 B) ---- */
	.section .t0209B4,"ax",%progbits
	.global _f0209B4
_f0209B4:
	push	{r4, lr}
	ldr	r4, [pc, #148]	@ 0x20a54
	mov	r2, #8
	mov	r1, #3
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a0209BC
	pop	{r4, pc}
	mov	r0, #0
	b _a021208
	mov	r0, #0
	b _a021258
	mov	r0, #0
	b _a0212B4
	mov	r0, #1
	b _a021208
	mov	r0, #1
	b _a021258
	mov	r0, #1
	b _a0212B4
	mov	r0, #2
	b _a021208
	mov	r0, #2
	b _a021258
	mov	r0, #2
	b _a0212B4
	mov	r0, #3
	b _a021208
	mov	r0, #3
	b _a021258
	mov	r0, #3
	b _a0212B4
	ldc2l	0, cr14, [lr], #16
	ldc2l	4, cr14, [lr], #16
	/* 20A40: vcmla.f32	d30, d14, d4, #90 */
	.word 0xFCFEE804
	ldc2l	12, cr14, [lr], #16
	ldc2l	0, cr14, [lr], #144	@ 0x90
	ldc2l	4, cr14, [lr], #144	@ 0x90
	/* 20A50: vcmla.f32	d30, d14, d20, #90 */
	.word 0xFCFEE824
	ldc2l	12, cr14, [lr], #144	@ 0x90

/* ---- f_020A58 @ 0x020A58 (4 B) ---- */
	.section .t020A58,"ax",%progbits
	.global _f020A58
_f020A58:
	cmp	r0, #4

/* ---- f_020A5C @ 0x020A5C (76 B) ---- */
	.section .t020A5C,"ax",%progbits
	.global _f020A5C
_f020A5C:
	push	{r4, lr}
	mvncs	r0, #0
	bcs _a020AA4
	cmp	r0, #0
	beq _a020A8C
	cmp	r0, #1
	beq _a020A94
	cmp	r0, #2
	beq _a020A9C
	cmp	r0, #3
	/* 20A84: bleq	0x20438 */
	.word 0x0BFFFE6B
	b _a020AA0
	bl _a020290
	b _a020AA0
	bl _a020320
	b _a020AA0
	bl _a0203B0
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_020AA8 @ 0x020AA8 (48 B) ---- */
	.section .t020AA8,"ax",%progbits
	.global _f020AA8
_f020AA8:
	movs	r1, r0
	ldr	r0, [pc, #2036]	@ 0x212a8
	beq _a020AD4
	cmp	r1, #1
	addeq	r0, r0, #1024	@ 0x400
	beq _a020AD4
	cmp	r1, #2
	ldreq	r0, [pc, #2016]	@ 0x212ac
	beq _a020AD4
	cmp	r1, #3
	ldreq	r0, [pc, #2008]	@ 0x212b0
	bx	lr

/* ---- f_020AD8 @ 0x020AD8 (56 B) ---- */
	.section .t020AD8,"ax",%progbits
	.global _f020AD8
_f020AD8:
	push	{r4, lr}
	bl _a020AA8
	mov	r4, r0
	mov	r3, #8
	mov	r2, #3
	mov	r1, #0
	add	r0, r0, #36	@ 0x24
	bl _a056038
	add	r0, r4, #4
	mov	r3, #8
	pop	{r4, lr}
	mov	r2, #3
	mov	r1, #1
	b _a056038

/* ---- f_020B10 @ 0x020B10 (180 B) ---- */
	.section .t020B10,"ax",%progbits
	.global _f020B10
_f020B10:
	push	{r4, lr}
	movs	r4, r0
	beq _a020B38
	cmp	r4, #1
	beq _a020B54
	cmp	r4, #2
	beq _a020B70
	cmp	r4, #3
	beq _a020B8C
	b _a020BA4
	mov	r0, #1
	bl _a020828
	bl _a0204C0
	bl _a020500
	mov	r0, #0
	bl _a020540
	b _a020BA4
	mov	r0, #1
	bl _a020870
	bl _a0204D0
	bl _a020510
	mov	r0, #0
	bl _a020558
	b _a020BA4
	mov	r0, #1
	bl _a0208B8
	bl _a0204E0
	bl _a020520
	mov	r0, #0
	bl _a020570
	b _a020BA4
	mov	r0, #1
	bl _a020900
	bl _a0204F0
	bl _a020530
	mov	r0, #0
	bl _a020588
	mov	r0, r4
	bl _a020AA8
	pop	{r4, lr}
	mov	r3, #4
	mov	r2, #2
	mov	r1, #1
	add	r0, r0, #4
	b _a056038

/* ---- f_020BC4 @ 0x020BC4 (180 B) ---- */
	.section .t020BC4,"ax",%progbits
	.global _f020BC4
_f020BC4:
	push	{r4, lr}
	movs	r4, r0
	beq _a020BEC
	cmp	r4, #1
	beq _a020C08
	cmp	r4, #2
	beq _a020C24
	cmp	r4, #3
	beq _a020C40
	b _a020C58
	mov	r0, #0
	bl _a020828
	bl _a0204C0
	bl _a020500
	mov	r0, #0
	bl _a020540
	b _a020C58
	mov	r0, #0
	bl _a020870
	bl _a0204D0
	bl _a020510
	mov	r0, #0
	bl _a020558
	b _a020C58
	mov	r0, #0
	bl _a0208B8
	bl _a0204E0
	bl _a020520
	mov	r0, #0
	bl _a020570
	b _a020C58
	mov	r0, #0
	bl _a020900
	bl _a0204F0
	bl _a020530
	mov	r0, #0
	bl _a020588
	mov	r0, r4
	bl _a020AA8
	pop	{r4, lr}
	mov	r2, #1
	mov	r3, #2
	mov	r1, r2
	add	r0, r0, #4
	b _a056038

/* ---- f_020C78 @ 0x020C78 (76 B) ---- */
	.section .t020C78,"ax",%progbits
	.global _f020C78
_f020C78:
	push	{r4, lr}
	cmp	r0, #4
	bcs _a020C8C
	cmp	r1, #2
	bls _a020C94
	mvn	r0, #0
	pop	{r4, pc}
	cmp	r1, #0
	beq _a020CB0
	cmp	r1, #1
	beq _a020CB8
	cmp	r1, #2
	/* 20CA8: bleq	0x20ad8 */
	.word 0x0BFFFF8A
	b _a020CBC
	bl _a020BC4
	b _a020CBC
	bl _a020B10
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_020CC4 @ 0x020CC4 (144 B) ---- */
	.section .t020CC4,"ax",%progbits
	.global _f020CC4
_f020CC4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r4, r0
	bl _a020AA8
	mov	r6, r0
	mov	r2, #16
	mov	r1, #4
	add	r0, r0, #36	@ 0x24
	bl _a056074
	cmp	r0, #0
	mvnne	r5, #1
	bne _a020D4C
	cmp	r4, #0
	mov	r5, #0
	beq _a020D1C
	cmp	r4, #1
	beq _a020D28
	cmp	r4, #2
	beq _a020D34
	cmp	r4, #3
	beq _a020D40
	b _a020D48
	bl _a0206CC
	bl _a020500
	b _a020D48
	bl _a0206E0
	bl _a020510
	b _a020D48
	bl _a0206F4
	bl _a020520
	b _a020D48
	bl _a020708
	bl _a020530
	strb	r7, [r6, #60]	@ 0x3c
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_020D54 @ 0x020D54 (24 B) ---- */
	.section .t020D54,"ax",%progbits
	.global _f020D54
_f020D54:
	cmp	r0, #4
	bcs _a020D64
	cmp	r2, #1
	bls _a020D6C
	mvn	r0, #0
	bx	lr

/* ---- f_020D6C @ 0x020D6C (180 B) ---- */
	.section .t020D6C,"ax",%progbits
	.global _f020D6C
_f020D6C:
	push	{r4, r5, r6, lr}
	mov	r6, r2
	mov	r4, r0
	and	r1, r1, #255	@ 0xff
	bl _a020CC4
	movs	r5, r0
	bne _a020E18
	cmp	r4, #0
	beq _a020DAC
	cmp	r4, #1
	beq _a020DC0
	cmp	r4, #2
	beq _a020DD4
	cmp	r4, #3
	beq _a020DE8
	b _a020DF8
	mov	r0, r6
	bl _a02071C
	mov	r0, r6
	bl _a020540
	b _a020DF8
	mov	r0, r6
	bl _a02074C
	mov	r0, r6
	bl _a020558
	b _a020DF8
	mov	r0, r6
	bl _a0207C8
	mov	r0, r6
	bl _a020570
	b _a020DF8
	mov	r0, r6
	bl _a0207F8
	mov	r0, r6
	bl _a020588
	mov	r0, r4
	bl _a020AA8
	mov	r2, #16
	mov	r1, #4
	add	r0, r0, #36	@ 0x24
	bl _a056074
	cmp	r0, #0
	mvnne	r5, #1
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_020E20 @ 0x020E20 (12 B) ---- */
	.section .t020E20,"ax",%progbits
	.global _f020E20
_f020E20:
	cmp	r0, #4
	mvncs	r0, #0
	bxcs	lr

/* ---- f_020E2C @ 0x020E2C (220 B) ---- */
	.section .t020E2C,"ax",%progbits
	.global _f020E2C
_f020E2C:
	push	{r4, r5, r6, r7, r8, lr}
	subs	r7, r2, #0
	mov	r8, r1
	mov	r5, r0
	moveq	r0, #0
	beq _a020F04
	mov	r6, #0
	mov	r4, r6
	bls _a020E70
	mov	r0, r5
	ldrb	r1, [r8, r4]
	bl _a020CC4
	movs	r6, r0
	bne _a020F00
	add	r4, r4, #1
	cmp	r4, r7
	bcc _a020E50
	cmp	r5, #0
	beq _a020E94
	cmp	r5, #1
	beq _a020EA8
	cmp	r5, #2
	beq _a020EBC
	cmp	r5, #3
	beq _a020ED0
	b _a020EE0
	mov	r0, #0
	bl _a02071C
	mov	r0, #0
	bl _a020540
	b _a020EE0
	mov	r0, #0
	bl _a02074C
	mov	r0, #0
	bl _a020558
	b _a020EE0
	mov	r0, #0
	bl _a0207C8
	mov	r0, #0
	bl _a020570
	b _a020EE0
	mov	r0, #0
	bl _a0207F8
	mov	r0, #0
	bl _a020588
	mov	r0, r5
	bl _a020AA8
	mov	r2, #16
	mov	r1, #4
	add	r0, r0, #36	@ 0x24
	bl _a056074
	cmp	r0, #0
	mvnne	r6, #1
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_020F08 @ 0x020F08 (20 B) ---- */
	.section .t020F08,"ax",%progbits
	.global _f020F08
_f020F08:
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	add	r0, r0, #36	@ 0x24
	b _a056038

/* ---- f_020F1C @ 0x020F1C (100 B) ---- */
	.section .t020F1C,"ax",%progbits
	.global _f020F1C
_f020F1C:
	push	{r4, lr}
	movs	r4, r0
	beq _a020F44
	cmp	r4, #1
	beq _a020F4C
	cmp	r4, #2
	beq _a020F54
	cmp	r4, #3
	/* 20F3C: bleq	0x209b4 */
	.word 0x0BFFFE9C
	b _a020F58
	bl _a020948
	b _a020F58
	bl _a02096C
	b _a020F58
	bl _a020990
	mov	r0, r4
	bl _a020AA8
	mov	r4, r0
	bl _a020F08
	add	r0, r4, #36	@ 0x24
	mov	r3, #8
	pop	{r4, lr}
	mov	r2, #3
	mov	r1, #0
	b _a056038

/* ---- f_020F80 @ 0x020F80 (268 B) ---- */
	.section .t020F80,"ax",%progbits
	.global _f020F80
_f020F80:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r5, r0
	mov	r7, r2
	mov	r6, r1
	beq _a020FB0
	cmp	r5, #1
	beq _a020FBC
	cmp	r5, #2
	beq _a020FC8
	cmp	r5, #3
	beq _a020FD4
	b _a020FDC
	bl _a02067C
	bl _a0204C0
	b _a020FDC
	bl _a020690
	bl _a0204D0
	b _a020FDC
	bl _a0206A4
	bl _a0204E0
	b _a020FDC
	bl _a0206B8
	bl _a0204F0
	mov	r0, r5
	bl _a020AA8
	cmp	r6, #5
	mov	r4, r0
	ldrcc	pc, [pc, r6, lsl #2]
	b _a021080
	andscs	r1, r2, r0, lsl #1
	andscs	r1, r2, r8
	andscs	r1, r2, r4, lsr r0
	andscs	r1, r2, ip, asr #32
	andscs	r1, r2, r8, ror r0
	mov	r3, #16
	mov	r2, #4
	mov	r1, #1
	add	r0, r4, #16
	bl _a056038
	mov	r3, #8
	mov	r2, #3
	mov	r1, #0
	add	r0, r4, #16
	bl _a056038
	b _a021080
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	add	r0, r4, #16
	bl _a056038
	b _a021080
	mov	r3, #16
	mov	r2, #4
	mov	r1, #1
	add	r0, r4, #16
	bl _a056038
	mov	r3, #8
	mov	r2, #3
	mov	r1, #1
	add	r0, r4, #16
	bl _a056038
	b _a021080
	mov	r0, r5
	bl _a020AD8
	ldrb	r0, [r4, #64]	@ 0x40
	strb	r0, [r7]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_02108C @ 0x02108C (20 B) ---- */
	.section .t02108C,"ax",%progbits
	.global _f02108C
_f02108C:
	push	{r3, lr}
	bl _a020AA8
	ldrb	r0, [r0, #64]	@ 0x40
	strb	r0, [sp]
	pop	{r3, pc}

/* ---- f_0210A0 @ 0x0210A0 (24 B) ---- */
	.section .t0210A0,"ax",%progbits
	.global _f0210A0
_f0210A0:
	cmp	r0, #4
	mvncs	r0, #0
	bxcs	lr
	cmp	r2, #0
	moveq	r0, #0
	bxeq	lr

/* ---- f_0210B8 @ 0x0210B8 (248 B) ---- */
	.section .t0210B8,"ax",%progbits
	.global _f0210B8
_f0210B8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	mov	r4, r1
	mov	r7, r0
	bl _a020AA8
	cmp	r5, #1
	mov	r6, r0
	bne _a021114
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	add	r0, r6, #16
	bl _a056038
	mov	r3, #16
	mov	r2, #4
	mov	r1, #1
	add	r0, r6, #16
	bl _a056038
	mov	r3, #8
	mov	r2, #3
	mov	r1, #1
	add	r0, r6, #16
	bl _a056038
	mov	r0, r7
	bl _a02108C
	cmp	r5, #1
	beq _a02117C
	cmp	r5, #2
	beq _a021168
	cmp	r5, #3
	bls _a021154
	mov	r2, r4
	mov	r1, #0
	mov	r0, r7
	bl _a020F80
	sub	r5, r5, #1
	add	r4, r4, #1
	cmp	r5, #3
	bhi _a021134
	mov	r2, r4
	mov	r1, #2
	mov	r0, r7
	bl _a020F80
	add	r4, r4, #1
	mov	r1, #3
	mov	r2, r4
	mov	r0, r7
	bl _a020F80
	add	r4, r4, #1
	mov	r1, #4
	mov	r2, r4
	mov	r0, r7
	bl _a020F80
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	add	r0, r6, #16
	bl _a056038
	mov	r0, r7
	bl _a020F1C
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_0211B0 @ 0x0211B0 (12 B) ---- */
	.section .t0211B0,"ax",%progbits
	.global _f0211B0
_f0211B0:
	cmp	r0, #4
	mvncs	r0, #0
	bxcs	lr

/* ---- f_0211BC @ 0x0211BC (16 B) ---- */
	.section .t0211BC,"ax",%progbits
	.global _f0211BC
_f0211BC:
	push	{r4, lr}
	bl _a02108C
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_0211CC @ 0x0211CC (12 B) ---- */
	.section .t0211CC,"ax",%progbits
	.global _f0211CC
_f0211CC:
	cmp	r0, #4
	mvncs	r0, #0
	bxcs	lr

/* ---- f_0211D8 @ 0x0211D8 (28 B) ---- */
	.section .t0211D8,"ax",%progbits
	.global _f0211D8
_f0211D8:
	push	{r4, lr}
	bl _a020F1C
	mov	r0, #0
	pop	{r4, pc}
	cmp	r0, #4
	mvncs	r0, #0
	bxcs	lr

/* ---- f_0211F4 @ 0x0211F4 (24 B) ---- */
	.section .t0211F4,"ax",%progbits
	.global _f0211F4
_f0211F4:
	push	{r4, lr}
	bl _a020AA8
	bl _a020F08
	mov	r0, #0
	pop	{r4, pc}
	cmp	r0, #4

/* ---- f_02120C @ 0x02120C (80 B) ---- */
	.section .t02120C,"ax",%progbits
	.global _f02120C
_f02120C:
	push	{r4, lr}
	mvncs	r0, #0
	bcs _a021254
	cmp	r0, #0
	beq _a02123C
	cmp	r0, #1
	beq _a021244
	cmp	r0, #2
	beq _a02124C
	cmp	r0, #3
	/* 21234: bleq	0x205d0 */
	.word 0x0BFFFCE5
	b _a021250
	bl _a0205A0
	b _a021250
	bl _a0205B0
	b _a021250
	bl _a0205C0
	mov	r0, #0
	pop	{r4, pc}
	cmp	r0, #4

/* ---- f_02125C @ 0x02125C (88 B) ---- */
	.section .t02125C,"ax",%progbits
	.global _f02125C
_f02125C:
	push	{r4, lr}
	mvncs	r0, #0
	bcs _a0212A4
	cmp	r0, #0
	beq _a02128C
	cmp	r0, #1
	beq _a021294
	cmp	r0, #2
	beq _a02129C
	cmp	r0, #3
	/* 21284: bleq	0x2062c */
	.word 0x0BFFFCE8
	b _a0212A0
	bl _a0205E0
	b _a0212A0
	bl _a0205F0
	b _a0212A0
	bl _a020600
	mov	r0, #0
	pop	{r4, pc}
	/* 212A8: ldc2l	0, cr14, [lr] */
	.word 0xFCFEE000
	/* 212AC: vcmla.f32	d30, d14, d0, #90 */
	.word 0xFCFEE800
	/* 212B0: ldc2l	12, cr14, [lr] */
	.word 0xFCFEEC00

/* ---- f_0212B4 @ 0x0212B4 (136 B) ---- */
	.section .t0212B4,"ax",%progbits
	.global _f0212B4
_f0212B4:
	push	{r3, r4, r5, lr}
	cmp	r0, #4
	mov	r4, r0
	mvncs	r0, #0
	bcs _a021338
	cmp	r4, #0
	beq _a0212EC
	cmp	r4, #1
	beq _a0212F4
	cmp	r4, #2
	beq _a0212FC
	cmp	r4, #3
	/* 212E4: bleq	0x2066c */
	.word 0x0BFFFCE0
	b _a021300
	bl _a02063C
	b _a021300
	bl _a02064C
	b _a021300
	bl _a02065C
	mov	r0, r4
	bl _a020AA8
	mov	r4, r0
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	add	r0, r0, #36	@ 0x24
	bl _a056038
	mov	r2, #64	@ 0x40
	mov	r1, #6
	add	r0, r4, #36	@ 0x24
	bl _a056074
	strb	r0, [sp]
	mov	r0, #0
	pop	{r3, r4, r5, pc}

/* ---- f_02133C @ 0x02133C (8 B) ---- */
	.section .t02133C,"ax",%progbits
	.global _f02133C
_f02133C:
	ldr	r0, [pc, #156]	@ 0x213e0
	b _a056694

/* ---- f_021344 @ 0x021344 (12 B) ---- */
	.section .t021344,"ax",%progbits
	.global _f021344
_f021344:
	mov	r1, r0
	ldr	r0, [pc, #144]	@ 0x213e0
	b _a056338

/* ---- f_021350 @ 0x021350 (12 B) ---- */
	.section .t021350,"ax",%progbits
	.global _f021350
_f021350:
	mov	r1, r0
	ldr	r0, [pc, #132]	@ 0x213e0
	b _a056404

/* ---- f_02135C @ 0x02135C (8 B) ---- */
	.section .t02135C,"ax",%progbits
	.global _f02135C
_f02135C:
	ldr	r0, [pc, #124]	@ 0x213e0
	b _a0562E8

/* ---- f_021364 @ 0x021364 (36 B) ---- */
	.section .t021364,"ax",%progbits
	.global _f021364
_f021364:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #108]	@ 0x213e0
	b _a0564BC
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #88]	@ 0x213e0
	b _a0565E8

/* ---- f_021388 @ 0x021388 (12 B) ---- */
	.section .t021388,"ax",%progbits
	.global _f021388
_f021388:
	mov	r1, r0
	ldr	r0, [pc, #76]	@ 0x213e0
	b _a056644

/* ---- f_021394 @ 0x021394 (8 B) ---- */
	.section .t021394,"ax",%progbits
	.global _f021394
_f021394:
	ldr	r0, [pc, #68]	@ 0x213e0
	b _a056544

/* ---- f_02139C @ 0x02139C (12 B) ---- */
	.section .t02139C,"ax",%progbits
	.global _f02139C
_f02139C:
	mov	r1, r0
	ldr	r0, [pc, #56]	@ 0x213e0
	b _a062094

/* ---- f_0213A8 @ 0x0213A8 (16 B) ---- */
	.section .t0213A8,"ax",%progbits
	.global _f0213A8
_f0213A8:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #40]	@ 0x213e0
	b _a05640C

/* ---- f_0213B8 @ 0x0213B8 (12 B) ---- */
	.section .t0213B8,"ax",%progbits
	.global _f0213B8
_f0213B8:
	mov	r1, r0
	ldr	r0, [pc, #28]	@ 0x213e0
	b _a0563F8

/* ---- f_0213C4 @ 0x0213C4 (8 B) ---- */
	.section .t0213C4,"ax",%progbits
	.global _f0213C4
_f0213C4:
	ldr	r0, [pc, #20]	@ 0x213e0
	b _a0566F8

/* ---- f_0213CC @ 0x0213CC (24 B) ---- */
	.section .t0213CC,"ax",%progbits
	.global _f0213CC
_f0213CC:
	ldr	r0, [pc, #12]	@ 0x213e0
	ldr	r0, [r0, #2908]	@ 0xb5c
	bx	lr
	ldr	r0, [pc]	@ 0x213e0
	b _a056704
	addscs	r8, r4, r4, ror lr

/* ---- f_0213E4 @ 0x0213E4 (4 B) ---- */
	.section .t0213E4,"ax",%progbits
	.global _f0213E4
_f0213E4:
	b _a05AF00

/* ---- f_0213E8 @ 0x0213E8 (4 B) ---- */
	.section .t0213E8,"ax",%progbits
	.global _f0213E8
_f0213E8:
	ldr	r1, [pc, #328]	@ 0x21538

/* ---- f_0213EC @ 0x0213EC (128 B) ---- */
	.section .t0213EC,"ax",%progbits
	.global _f0213EC
_f0213EC:
	push	{r4, lr}
	ldrb	r0, [r1]
	cmp	r0, #80	@ 0x50
	beq _a021404
	pop	{r4, lr}
	b _a0076C0
	ldrb	r2, [r1, #147]	@ 0x93
	ldr	r3, [pc, #300]	@ 0x2153c
	ldrb	r0, [r1, #10]
	lsr	r1, r2, #4
	umull	ip, r3, r3, r1
	and	r0, r0, #15
	lsr	r3, r3, #2
	rsb	r3, r3, #0
	add	r3, r3, r3, lsl #2
	add	r1, r1, r3
	and	r3, r1, #255	@ 0xff
	and	r1, r2, #15
	ldr	r2, [pc, #260]	@ 0x21540
	umull	ip, r2, r2, r1
	lsr	r2, r2, #1
	sub	r2, r2, r2, lsl #2
	add	r1, r1, r2
	add	r2, r3, r3, lsl #1
	ldr	r3, [pc, #240]	@ 0x21544
	and	r1, r1, #255	@ 0xff
	add	r2, r2, r3
	ldrb	r4, [r2, r1]
	bl _a0076AC
	mov	r0, r4
	pop	{r4, lr}
	b _a0076D8

/* ---- f_02146C @ 0x02146C (8 B) ---- */
	.section .t02146C,"ax",%progbits
	.global _f02146C
_f02146C:
	add	ip, pc, #212	@ 0xd4
	cmp	r0, #0

/* ---- f_021474 @ 0x021474 (232 B) ---- */
	.section .t021474,"ax",%progbits
	.global _f021474
_f021474:
	push	{r4, lr}
	mov	r4, #1
	ldr	r3, [ip]
	sub	sp, sp, #8
	ldr	ip, [ip, #4]
	str	r3, [sp]
	mov	r3, #0
	str	ip, [sp, #4]
	ldr	ip, [pc, #180]	@ 0x21550
	beq _a0214EC
	ldr	r0, [ip, #4]
	add	r0, r0, #1
	str	r0, [ip, #4]
	ldr	r0, [pc, #164]	@ 0x21554
	strb	r4, [sp, #1]
	ldrh	ip, [r0, #8]
	cmp	ip, r1
	beq _a0214C8
	ldrh	r0, [r0, #18]
	cmp	r0, r1
	bne _a0214D8
	cmp	r2, #3
	movlt	r0, #1
	subge	r0, r2, #3
	sxth	r3, r0
	strb	r1, [sp, #2]
	strb	r3, [sp, #3]
	lsr	r0, r3, #8
	strb	r0, [sp, #4]
	b _a0214F8
	ldr	r0, [ip, #8]
	add	r0, r0, #1
	str	r0, [ip, #8]
	ldr	r0, [pc, #56]	@ 0x21538
	ldrb	r1, [r0]
	cmp	r1, #123	@ 0x7b
	bne _a021524
	ldrb	r0, [r0, #1]
	cmp	r0, #0
	beq _a021524
	ldr	r0, [pc, #60]	@ 0x21558
	strb	r4, [r0]
	add	sp, sp, #8
	pop	{r4, pc}
	mov	r1, #5
	mov	r0, sp
	bl _a015308
	add	sp, sp, #8
	pop	{r4, pc}
	addscs	ip, r5, r2, ror #22
	stclgt	12, cr12, [ip], {205}	@ 0xcd
	/* 21540: bge	0xfeacbff4 */
	.word 0xAAAAAAAB
	addcs	r2, r0, r8, lsr #6
	andeq	r0, r0, r0, ror #1
	andeq	r0, r0, r0
	/* 21550: strdcs	r0, [r0], ip */
	.word 0x208003FC
	eorcs	fp, pc, r2, asr #19
	addcs	r0, r0, r3, lsl r4

/* ---- f_02155C @ 0x02155C (580 B) ---- */
	.section .t02155C,"ax",%progbits
	.global _f02155C
_f02155C:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #20
	mov	r0, #0
	mov	r1, r4
	strh	r0, [sp]
	strh	r0, [sp, #4]
	add	r0, sp, #8
	bl _a001FA8
	ldr	r5, [sp, #16]
	cmp	r4, #0
	ldr	r6, [sp, #12]
	beq _a0215A8
	add	r3, sp, #4
	mov	r2, sp
	sxth	r1, r5
	sxth	r0, r6
	bl _a002CC4
	b _a0215B0
	strh	r6, [sp]
	strh	r5, [sp, #4]
	ldrb	r0, [sp, #8]
	ldr	r7, [pc, #-108]	@ 0x21550
	cmp	r0, #7
	ldrcc	pc, [pc, r0, lsl #2]
	b _a0215FC
	/* 215C4: @ <UNDEFINED> instruction: 0x201215fc */
	.word 0x201215FC
	andscs	r1, r2, r0, ror #11
	andscs	r1, r2, r4, lsl #12
	andscs	r1, r2, r0, ror r6
	andscs	r1, r2, r4, lsl #13
	andscs	r1, r2, r0, ror #13
	andscs	r1, r2, r0, lsr r7
	ldrh	r0, [r7]
	tst	r0, #256	@ 0x100
	beq _a0215FC
	mov	r2, #0
	ldrh	r1, [r7]
	mov	r0, r2
	bl _a02146C
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, pc}
	cmp	r4, #0
	beq _a021618
	uxth	r1, r5
	uxth	r0, r6
	bl _a0300EC
	ldrh	r0, [sp, #4]
	uxth	r1, r0
	ldrh	r0, [sp]
	uxth	r0, r0
	bl _a0213E4
	strh	r0, [r7]
	ldrh	r0, [r7]
	tst	r0, #256	@ 0x100
	beq _a02164C
	ldrsh	r2, [sp]
	ldrh	r1, [r7]
	mov	r0, #1
	bl _a02146C
	cmp	r4, #0
	beq _a0215FC
	ldrh	r0, [sp, #4]
	uxth	r1, r0
	ldrh	r0, [sp]
	uxth	r0, r0
	bl _a014248
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, pc}
	ldr	r0, [r7, #12]
	add	r0, r0, #1
	str	r0, [r7, #12]
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, pc}
	ldrh	r0, [r7]
	tst	r0, #256	@ 0x100
	beq _a0216A0
	mov	r2, #0
	ldrh	r1, [r7]
	mov	r0, r2
	bl _a02146C
	ldrh	r0, [sp, #4]
	uxth	r1, r0
	ldrh	r0, [sp]
	uxth	r0, r0
	bl _a0213E4
	strh	r0, [r7]
	ldrh	r0, [r7]
	tst	r0, #256	@ 0x100
	beq _a0216D4
	ldrsh	r2, [sp]
	ldrh	r1, [r7]
	mov	r0, #1
	bl _a02146C
	cmp	r4, #0
	beq _a0215FC
	b _a021654
	ldrh	r0, [sp, #4]
	uxth	r1, r0
	ldrh	r0, [sp]
	uxth	r0, r0
	bl _a0213E4
	strh	r0, [r7]
	ldrh	r0, [r7]
	tst	r0, #256	@ 0x100
	beq _a021724
	ldrsh	r2, [sp]
	ldrh	r1, [r7]
	mov	r0, #1
	bl _a02146C
	ldrh	r1, [r7]
	mov	r2, #0
	mov	r0, r2
	bl _a02146C
	cmp	r4, #0
	beq _a0215FC
	b _a021654
	ldrh	r0, [sp, #4]
	uxth	r1, r0
	ldrh	r0, [sp]
	uxth	r0, r0
	bl _a0213E4
	strh	r0, [r7]
	ldrh	r0, [r7]
	tst	r0, #256	@ 0x100
	beq _a021764
	mov	r2, #0
	ldrh	r1, [r7]
	mov	r0, r2
	bl _a02146C
	ldrh	r0, [r7]
	tst	r0, #256	@ 0x100
	beq _a021790
	ldrsh	r2, [sp]
	ldrh	r1, [r7]
	mov	r0, #1
	bl _a02146C
	ldrh	r1, [r7]
	mov	r2, #0
	mov	r0, r2
	bl _a02146C
	cmp	r4, #0
	bne _a021654
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, pc}

/* ---- f_0217A0 @ 0x0217A0 (120 B) ---- */
	.section .t0217A0,"ax",%progbits
	.global _f0217A0
_f0217A0:
	push	{r3, lr}
	bl _a0213E8
	ldr	r0, [pc, #-632]	@ 0x21538
	mov	r1, #0
	str	r1, [sp]
	ldrb	r2, [r0]
	cmp	r2, #123	@ 0x7b
	bne _a021804
	ldrb	r0, [r0, #1]
	cmp	r0, #0
	beq _a021804
	mov	r0, #228	@ 0xe4
	strb	r0, [sp]
	ldr	r0, [pc, #-644]	@ 0x21558
	ldrb	r2, [r0]
	cmp	r2, #0
	beq _a021804
	strb	r1, [r0]
	mov	r0, #1
	ldr	r1, [pc, #336]	@ 0x21944
	strb	r0, [r1]
	mov	r1, #4
	mov	r0, sp
	bl _a015308
	pop	{r3, pc}
	mov	r0, #0
	bl _a02155C
	mov	r0, #1
	bl _a02155C
	pop	{r3, pc}

/* ---- f_021818 @ 0x021818 (40 B) ---- */
	.section .t021818,"ax",%progbits
	.global _f021818
_f021818:
	push	{r3, lr}
	mov	r1, #0
	str	r1, [sp]
	mov	r1, #230	@ 0xe6
	strb	r1, [sp]
	mov	r1, #4
	strb	r0, [sp, #1]
	mov	r0, sp
	bl _a015308
	pop	{r3, pc}

/* ---- f_021840 @ 0x021840 (4 B) ---- */
	.section .t021840,"ax",%progbits
	.global _f021840
_f021840:
	sub	r3, pc, #768	@ 0x300

/* ---- f_021844 @ 0x021844 (48 B) ---- */
	.section .t021844,"ax",%progbits
	.global _f021844
_f021844:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	ldr	r2, [r3]
	ldr	r3, [r3, #4]
	strd	r2, [sp]
	strb	r0, [sp, #1]
	mov	r0, sp
	strb	r1, [sp, #2]
	mov	r1, #5
	bl _a015308
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_021874 @ 0x021874 (168 B) ---- */
	.section .t021874,"ax",%progbits
	.global _f021874
_f021874:
	push	{r4, lr}
	sub	sp, sp, #16
	mov	r1, sp
	add	r0, sp, #4
	bl _a014270
	ldrh	r3, [sp]
	mov	r1, #0
	ldrh	r2, [sp, #4]
	add	r0, sp, #8
	bl _a031D30
	ldrh	r0, [sp, #8]
	mov	r1, #6
	ldr	r4, [pc, #156]	@ 0x21948
	ldr	r2, [pc, #156]	@ 0x2194c
	strh	r0, [r4]
	ldrh	r0, [sp, #10]
	strh	r0, [r4, #2]
	ldrh	r0, [sp, #12]
	strh	r0, [r4, #4]
	ldrh	r0, [sp, #14]
	strh	r0, [r4, #6]
	mov	r0, #0
	bl _a016A54
	ldrh	r3, [sp]
	mov	r1, #1
	ldrh	r2, [sp, #4]
	add	r0, sp, #8
	bl _a031D30
	ldrh	r0, [sp, #8]
	mov	r1, #6
	ldr	r2, [pc, #88]	@ 0x2194c
	strh	r0, [r4]
	ldrh	r0, [sp, #10]
	strh	r0, [r4, #2]
	ldrh	r0, [sp, #12]
	strh	r0, [r4, #4]
	ldrh	r0, [sp, #14]
	strh	r0, [r4, #6]
	mov	r0, #1
	bl _a016A54
	add	sp, sp, #16
	pop	{r4, pc}

/* ---- f_02191C @ 0x02191C (64 B) ---- */
	.section .t02191C,"ax",%progbits
	.global _f02191C
_f02191C:
	ldrb	r0, [r0, #8]
	ldr	r1, [pc, #40]	@ 0x21950
	and	r0, r0, #31
	cmp	r0, #20
	movhi	r0, #20
	sub	r0, r0, #10
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	strh	r0, [r1]
	bx	lr
	addcs	r0, r0, r4, lsl r4
	/* 21948: strdcs	r4, [r3], r8 */
	.word 0x20834BF8
	addscs	lr, r5, r8, ror #28
	umullcs	r0, r0, r8, r2	@ <UNPREDICTABLE>
	/* 21954: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_02195C @ 0x02195C (48 B) ---- */
	.section .t02195C,"ax",%progbits
	.global _f02195C
_f02195C:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	/* 21964: mrc	15, 0, r0, cr9, cr13, {0} */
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

/* ---- f_02198C @ 0x02198C (312 B) ---- */
	.section .t02198C,"ax",%progbits
	.global _f02198C
_f02198C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r1
	sub	sp, sp, #12
	mov	r1, #16
	mov	fp, r0
	mov	r0, #206	@ 0xce
	mov	r7, r3
	mov	r5, r2
	mov	r3, r2
	strd	r0, [sp]
	mov	r2, r6
	movw	r1, #2081	@ 0x821
	mov	r0, fp
	bl _a034B28
	add	r4, r6, #2
	movw	r8, #19049	@ 0x4a69
	mov	r9, #1
	mov	r3, #12
	uxth	r1, r4
	mov	r2, r5
	mov	r0, fp
	str	r8, [sp, #4]
	str	r9, [sp]
	bl _a034FA8
	add	r0, r5, #205	@ 0xcd
	mov	r3, #12
	uxth	r1, r4
	uxth	r2, r0
	mov	r0, fp
	str	r8, [sp, #4]
	str	r9, [sp]
	bl _a034FA8
	add	r4, r5, #2
	mov	r3, #202	@ 0xca
	mov	r1, r6
	mov	r0, fp
	uxth	r2, r4
	str	r8, [sp, #4]
	str	r9, [sp]
	bl _a034F74
	add	r0, r6, #15
	mov	r3, #202	@ 0xca
	uxth	r2, r4
	uxth	r1, r0
	mov	r0, fp
	str	r8, [sp, #4]
	str	r9, [sp]
	bl _a034F74
	ldr	r3, [pc, #736]	@ 0x21d34
	mov	r2, r5
	mov	r1, r6
	mov	r0, fp
	bl _a034DA0
	cmp	r7, #100	@ 0x64
	mov	r4, #0
	movhi	r7, #100	@ 0x64
	cmp	r4, r7, lsl #1
	bcs _a021ABC
	mov	sl, #10
	ldr	r8, [pc, #696]	@ 0x21d38
	add	r1, r5, r4
	str	r9, [sp]
	str	sl, [sp, #4]
	ldr	r3, [pc, #684]	@ 0x21d3c
	ldrh	r0, [r8]
	add	r0, r0, r1
	uxth	r2, r0
	ldrh	r0, [r8, #2]
	add	r0, r0, r6
	uxth	r1, r0
	mov	r0, fp
	bl _a034A04
	add	r0, r4, #1
	uxth	r4, r0
	cmp	r4, r7, lsl #1
	bcc _a021A7C
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_021AC4 @ 0x021AC4 (160 B) ---- */
	.section .t021AC4,"ax",%progbits
	.global _f021AC4
_f021AC4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	mov	r0, #800	@ 0x320
	sub	sp, sp, #204	@ 0xcc
	mov	r4, r3
	mov	r8, r2
	mul	r5, r1, r0
	mov	r0, sp
	bl _a021388
	ldr	sl, [pc, #592]	@ 0x21d40
	subs	r2, r0, #0
	mov	ip, #0
	ble _a021B5C
	mov	r9, sp
	add	r0, r4, r8
	add	r3, sl, ip, lsl #1
	mov	r4, r8
	cmp	r0, r4
	mov	r1, #0
	ldrh	r6, [r3]
	subgt	fp, r2, ip
	ble _a021B4C
	ldrb	r3, [r9, r1]
	cmp	r3, fp
	blt _a021B3C
	add	r3, r4, r5
	add	r3, r7, r3, lsl #1
	ldrh	lr, [r3]
	cmp	lr, #0
	strheq	r6, [r3]
	add	r4, r4, #1
	cmp	r0, r4
	add	r1, r1, #1
	bgt _a021B1C
	add	ip, ip, #1
	cmp	r2, ip
	add	r5, r5, #800	@ 0x320
	bgt _a021B00
	add	sp, sp, #204	@ 0xcc
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_021B64 @ 0x021B64 (172 B) ---- */
	.section .t021B64,"ax",%progbits
	.global _f021B64
_f021B64:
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
	bls _a021C0C
	ldr	r0, [r6, #8]
	add	r1, sl, r5, lsl #2
	ldrh	r1, [r0, r1]
	add	r0, r0, r5, lsl #2
	ldrh	r7, [r0]
	subs	r8, r1, #1
	bcc _a021BFC
	mov	r1, fp
	mov	r0, r7
	bl _a05435C
	add	r2, r0, r0, lsl #3
	add	r0, r2, r0, lsl #4
	add	r0, r1, r0, lsl #5
	add	r0, r9, r0, lsl #1
	ldrh	r1, [r0]
	cmp	r1, #0
	bne _a021BEC
	ldr	r1, [r6, #12]
	add	r1, r1, r4, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r0]
	subs	r8, r8, #1
	add	r4, r4, #1
	add	r7, r7, #1
	bcs _a021BB4
	ldr	r0, [r6, #4]
	add	r5, r5, #1
	cmp	r0, r5
	bhi _a021B98
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_021C10 @ 0x021C10 (4 B) ---- */
	.section .t021C10,"ax",%progbits
	.global _f021C10
_f021C10:
	ldr	r0, [pc, #300]	@ 0x21d44

/* ---- f_021C14 @ 0x021C14 (192 B) ---- */
	.section .t021C14,"ax",%progbits
	.global _f021C14
_f021C14:
	push	{r4, r5, r6, lr}
	ldr	r0, [r0]
	bl _a031DAC
	ldr	r4, [pc, #288]	@ 0x21d48
	mov	r5, r0
	ldrh	r1, [r4, #64]	@ 0x40
	cmp	r1, #0
	beq _a021C58
	sub	r0, r1, #1
	uxth	r0, r0
	cmp	r0, #90	@ 0x5a
	strh	r0, [r4, #64]	@ 0x40
	bne _a021CD0
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	mov	r0, #5
	b _a032E28
	ldr	r1, [pc, #236]	@ 0x21d4c
	/* 21C5C: blx	0x54150 */
	.word 0xFA00C93B
	mov	r0, #3
	bl _a032EC8
	mov	r0, #4
	bl _a032EC8
	mov	r0, #6
	bl _a032EC8
	mov	r1, #1
	mov	r0, #5
	bl _a032E28
	ldrh	r1, [r4, #66]	@ 0x42
	ldr	r0, [pc, #192]	@ 0x21d50
	ldr	r3, [pc, #192]	@ 0x21d54
	add	r1, r0, r1, lsl #2
	mov	r0, r5
	ldrh	r2, [r1]
	ldrh	r1, [r1, #2]
	bl _a034DA0
	ldrh	r0, [r4, #66]	@ 0x42
	ldr	r1, [pc, #168]	@ 0x21d58
	add	r0, r0, #1
	uxth	r0, r0
	umull	r2, r1, r1, r0
	lsr	r1, r1, #1
	sub	r1, r1, r1, lsl #2
	add	r0, r0, r1
	strh	r0, [r4, #66]	@ 0x42
	mov	r0, #180	@ 0xb4
	strh	r0, [r4, #64]	@ 0x40
	pop	{r4, r5, r6, pc}

/* ---- f_021CD4 @ 0x021CD4 (144 B) ---- */
	.section .t021CD4,"ax",%progbits
	.global _f021CD4
_f021CD4:
	push	{r4, r5, lr}
	add	r1, pc, #124	@ 0x7c
	sub	sp, sp, #12
	ldr	r0, [r1]
	ldr	r1, [r1, #4]
	strd	r0, [sp]
	bl _a004094
	ldr	r5, [pc, #80]	@ 0x21d48
	mov	r4, r0
	ldr	r0, [r5, #908]	@ 0x38c
	cmp	r0, r4
	bne _a021D10
	ldrb	r0, [r5, #6]
	cmp	r0, #0
	bne _a021D2C
	mov	r1, #6
	strb	r4, [sp, #1]
	mov	r0, sp
	bl _a015308
	mov	r0, #1
	str	r4, [r5, #908]	@ 0x38c
	strb	r0, [r5, #6]
	add	sp, sp, #12
	pop	{r4, r5, pc}
	/* 21D34: mulscs	r6, r8, r6 */
	.word 0x2016D698
	addcs	r0, r0, r0, ror r6
	andscs	sp, r6, r8, lsr #13
	andscs	ip, r6, r0, lsl #10
	addcs	r4, r3, ip, lsr #24
	addcs	r0, r0, ip, lsl #8
	andeq	fp, fp, r0, lsl #16
	addcs	r0, r0, r8, lsl r8
	andscs	ip, r6, r0, lsr r4
	/* 21D58: bge	0xfeacc80c */
	.word 0xAAAAAAAB
	andeq	r0, r0, r2, ror #1
	andeq	r0, r0, r0

/* ---- f_021D64 @ 0x021D64 (4 B) ---- */
	.section .t021D64,"ax",%progbits
	.global _f021D64
_f021D64:
	ldr	r2, [pc, #2348]	@ 0x22698

/* ---- f_021D68 @ 0x021D68 (252 B) ---- */
	.section .t021D68,"ax",%progbits
	.global _f021D68
_f021D68:
	push	{r4, r5, lr}
	mov	r5, #9
	ldr	r1, [r2, #748]	@ 0x2ec
	sub	sp, sp, #36	@ 0x24
	ldr	r0, [r2, #744]	@ 0x2e8
	ldr	r2, [r2, #752]	@ 0x2f0
	ldr	r4, [pc, #-64]	@ 0x21d48
	strd	r0, [sp]
	ldr	r1, [pc, #2316]	@ 0x2269c
	str	r2, [sp, #8]
	ldrb	r0, [r1]
	cmp	r0, #123	@ 0x7b
	beq _a021DC0
	cmp	r0, #35	@ 0x23
	beq _a021E58
	ldrsh	r0, [r4, #62]	@ 0x3e
	cmp	r0, #0
	beq _a021DD0
	sub	r0, r0, #1
	strh	r0, [r4, #62]	@ 0x3e
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, pc}
	ldrb	r0, [r1, #1]
	cmp	r0, #0
	bne _a021E58
	b _a021DA4
	add	r2, sp, #32
	add	r1, sp, #16
	add	r0, sp, #12
	bl _a014760
	ldrb	r0, [sp, #12]
	mov	r2, #600	@ 0x258
	ubfx	r1, r0, #4, #2
	smulbb	r1, r1, r2
	and	r0, r0, #15
	rsb	r0, r0, r0, lsl #4
	add	r0, r1, r0, lsl #2
	ldrb	r1, [sp, #16]
	add	r0, r0, r1
	ldrsh	r1, [r4, #60]	@ 0x3c
	cmp	r0, r1
	beq _a021E58
	strh	r0, [r4, #60]	@ 0x3c
	add	r2, sp, #28
	add	r1, sp, #24
	add	r0, sp, #20
	bl _a0146EC
	ldrb	r0, [sp, #20]
	mov	r1, #9
	strb	r0, [sp, #2]
	ldrb	r0, [sp, #24]
	strb	r0, [sp, #3]
	ldrb	r0, [sp, #28]
	strb	r0, [sp, #4]
	ldrb	r0, [sp, #12]
	strb	r0, [sp, #5]
	ldrb	r0, [sp, #16]
	strb	r0, [sp, #6]
	mov	r0, sp
	bl _a015308
	strh	r5, [r4, #62]	@ 0x3e
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, pc}

/* ---- f_021E64 @ 0x021E64 (1464 B) ---- */
	.section .t021E64,"ax",%progbits
	.global _f021E64
_f021E64:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	ldr	r0, [pc, #2096]	@ 0x226a0
	sub	sp, sp, #576	@ 0x240
	ldr	r0, [r0]
	bl _a031DAC
	ldr	r7, [pc, #2084]	@ 0x226a4
	mov	r8, r0
	add	r0, sp, #4
	bl _a0152B4
	sub	r0, r7, #604	@ 0x25c
	ldrb	r4, [r0]
	cmp	r4, #112	@ 0x70
	bne _a021EB0
	ldrb	r0, [sp, #4]
	cmp	r0, #48	@ 0x30
	bne _a021EB0
	ldrb	r0, [sp, #151]	@ 0x97
	cmp	r0, #255	@ 0xff
	beq _a022414
	ldrb	r1, [sp, #4]
	cmp	r1, #100	@ 0x64
	beq _a021EF4
	bgt _a021EDC
	cmp	r1, #35	@ 0x23
	cmpne	r1, #58	@ 0x3a
	beq _a021EF4
	cmp	r1, #63	@ 0x3f
	cmpne	r1, #96	@ 0x60
	beq _a021EF4
	b _a021F04
	cmp	r1, #101	@ 0x65
	cmpne	r1, #122	@ 0x7a
	beq _a021EF4
	cmp	r1, #123	@ 0x7b
	cmpne	r1, #124	@ 0x7c
	bne _a021F04
	movw	r2, #571	@ 0x23b
	mov	r1, r7
	add	r0, sp, #4
	bl _a05405C
	ldr	sl, [pc, #1948]	@ 0x226a8
	ldrb	r0, [sl, #8]
	cmp	r0, #0
	bne _a022414
	ldrb	r0, [sl, #7]
	cmp	r0, #0
	beq _a021F28
	cmp	r4, #55	@ 0x37
	beq _a022414
	mov	r9, #19
	ldrb	r0, [sp, #4]
	ldr	r6, [pc, #-496]	@ 0x21d48
	cmp	r0, #32
	cmpne	r0, #55	@ 0x37
	cmpne	r0, #57	@ 0x39
	bne _a022000
	str	r9, [sp]
	ldr	r5, [pc, #1884]	@ 0x226ac
	mov	r3, #48	@ 0x30
	ldrb	r0, [sp, #9]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	ubfx	r4, r0, #2, #1
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #0
	beq _a021F90
	ldrb	r0, [r6, #17]
	cmp	r0, #0
	beq _a021F9C
	mov	r0, r8
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #1824]	@ 0x226b0
	bl _a034DA0
	ldrb	r0, [r6, #17]
	cmp	r0, #0
	bne _a022000
	str	r9, [sp]
	ldr	r5, [pc, #1804]	@ 0x226b4
	mov	r3, #35	@ 0x23
	ldrb	r0, [sp, #19]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	and	r4, r0, #192	@ 0xc0
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #64	@ 0x40
	beq _a021FD4
	cmp	r4, #128	@ 0x80
	beq _a021FEC
	b _a022000
	ldrh	r2, [r5]
	mov	r0, r8
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #1744]	@ 0x226b8
	bl _a034DA0
	b _a022000
	ldrh	r2, [r5]
	mov	r0, r8
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #1724]	@ 0x226bc
	bl _a034DA0
	ldr	r5, [pc, #1720]	@ 0x226c0
	mov	r3, #38	@ 0x26
	ldrb	r0, [sp, #9]
	str	r9, [sp]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	lsr	r4, r0, #7
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #0
	beq _a022040
	mov	r0, r8
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #1668]	@ 0x226c4
	bl _a034DA0
	ldrb	r0, [sl, #5]
	cmp	r0, #0
	bne _a022404
	ldrb	r0, [sl, #6]
	cmp	r0, #0
	bne _a022404
	ldrb	r0, [sl, #4]
	cmp	r0, #0
	ldrb	r0, [sp, #18]
	movne	r5, #109	@ 0x6d
	moveq	r5, #180	@ 0xb4
	mov	r1, r5
	and	r4, r0, #3
	mov	r0, #17
	str	r0, [sp]
	mov	r3, r0
	ldrh	r2, [r6, #28]
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #1
	beq _a0220A0
	cmp	r4, #3
	beq _a0220B8
	b _a0220CC
	ldrh	r2, [r6, #28]
	mov	r1, r5
	ldr	r3, [pc, #1560]	@ 0x226c8
	mov	r0, r8
	bl _a034DA0
	b _a0220CC
	ldrh	r2, [r6, #28]
	mov	r1, r5
	ldr	r3, [pc, #1540]	@ 0x226cc
	mov	r0, r8
	bl _a034DA0
	ldrb	r0, [sp, #19]
	mov	r3, #34	@ 0x22
	str	r9, [sp]
	mov	r1, r5
	ldrh	r2, [r6, #30]
	and	r4, r0, #3
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #1
	beq _a022100
	cmp	r4, #2
	beq _a022118
	b _a02212C
	ldrh	r2, [r6, #30]
	mov	r1, r5
	ldr	r3, [pc, #1472]	@ 0x226d0
	mov	r0, r8
	bl _a034DA0
	b _a02212C
	ldrh	r2, [r6, #30]
	mov	r1, r5
	ldr	r3, [pc, #1452]	@ 0x226d4
	mov	r0, r8
	bl _a034DA0
	ldrb	r0, [sp, #18]
	mov	r3, #45	@ 0x2d
	str	r9, [sp]
	mov	r1, r5
	ldrh	r2, [r6, #32]
	ubfx	r4, r0, #2, #1
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #0
	beq _a022168
	mov	r1, r5
	ldrh	r2, [r6, #32]
	mov	r0, r8
	ldr	r3, [pc, #1392]	@ 0x226d8
	bl _a034DA0
	ldrb	r0, [sp, #18]
	mov	r3, #40	@ 0x28
	str	r9, [sp]
	mov	r1, r5
	ldrh	r2, [r6, #34]	@ 0x22
	ubfx	r4, r0, #4, #1
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #0
	beq _a0221A4
	mov	r1, r5
	ldrh	r2, [r6, #34]	@ 0x22
	mov	r0, r8
	ldr	r3, [pc, #1336]	@ 0x226dc
	bl _a034DA0
	ldrb	r0, [sp, #19]
	mov	r3, #34	@ 0x22
	str	r9, [sp]
	mov	r1, r5
	ldrh	r2, [r6, #36]	@ 0x24
	ubfx	r4, r0, #2, #1
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #0
	beq _a0221E0
	mov	r1, r5
	ldrh	r2, [r6, #36]	@ 0x24
	mov	r0, r8
	ldr	r3, [pc, #1280]	@ 0x226e0
	bl _a034DA0
	ldrb	r0, [sp, #18]
	mov	r3, #46	@ 0x2e
	str	r9, [sp]
	mov	r1, r5
	ldrh	r2, [r6, #38]	@ 0x26
	ubfx	r4, r0, #6, #1
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #0
	beq _a02221C
	mov	r1, r5
	ldrh	r2, [r6, #38]	@ 0x26
	mov	r0, r8
	ldr	r3, [pc, #1224]	@ 0x226e4
	bl _a034DA0
	ldrb	r0, [sp, #18]
	mov	r3, #57	@ 0x39
	str	r9, [sp]
	mov	r1, r5
	ldrh	r2, [r6, #40]	@ 0x28
	ubfx	r4, r0, #5, #1
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #0
	beq _a022258
	mov	r1, r5
	ldrh	r2, [r6, #40]	@ 0x28
	mov	r0, r8
	ldr	r3, [pc, #1168]	@ 0x226e8
	bl _a034DA0
	ldrb	r0, [sp, #19]
	mov	r3, #45	@ 0x2d
	str	r9, [sp]
	mov	r1, r5
	ldrh	r2, [r6, #42]	@ 0x2a
	ubfx	r4, r0, #3, #2
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #1
	beq _a02228C
	cmp	r4, #2
	beq _a0222A4
	b _a0222B8
	ldrh	r2, [r6, #42]	@ 0x2a
	mov	r1, r5
	ldr	r3, [pc, #1104]	@ 0x226ec
	mov	r0, r8
	bl _a034DA0
	b _a0222B8
	ldrh	r2, [r6, #42]	@ 0x2a
	mov	r1, r5
	ldr	r3, [pc, #1084]	@ 0x226f0
	mov	r0, r8
	bl _a034DA0
	ldrb	r0, [sl, #7]
	cmp	r0, #0
	bne _a022404
	str	r9, [sp]
	ldrb	r0, [sp, #9]
	mov	r3, #46	@ 0x2e
	ldrh	r2, [r6, #44]	@ 0x2c
	mov	r1, r5
	ubfx	r4, r0, #4, #1
	mov	r0, r8
	bl _a034A8C
	cmp	r4, #0
	beq _a022300
	mov	r1, r5
	ldrh	r2, [r6, #44]	@ 0x2c
	mov	r0, r8
	ldr	r3, [pc, #1012]	@ 0x226f4
	bl _a034DA0
	ldrb	r0, [sp, #119]	@ 0x77
	ldr	sl, [pc, #1004]	@ 0x226f8
	lsr	r4, r0, #6
	ldr	r0, [sl]
	ldrh	r1, [r0, #2]
	str	r1, [sp]
	mov	r1, r5
	ldrh	r3, [r0]
	mov	r0, r8
	ldrh	r2, [r6, #46]	@ 0x2e
	bl _a034A8C
	cmp	r4, #2
	mov	r1, r5
	ldrh	r2, [r6, #46]	@ 0x2e
	movhi	r4, #2
	mov	r0, r8
	ldr	r3, [sl, r4, lsl #2]
	bl _a034DA0
	ldrb	r0, [sp, #120]	@ 0x78
	ldr	sl, [pc, #936]	@ 0x226fc
	and	r4, r0, #7
	ldr	r0, [sl]
	ldrh	r1, [r0, #2]
	str	r1, [sp]
	mov	r1, r5
	ldrh	r3, [r0]
	mov	r0, r8
	ldrh	r2, [r6, #48]	@ 0x30
	bl _a034A8C
	cmp	r4, #5
	mov	r1, r5
	ldrh	r2, [r6, #48]	@ 0x30
	movcs	r4, #4
	mov	r0, r8
	ldr	r3, [sl, r4, lsl #2]
	bl _a034DA0
	ldrb	r0, [sp, #119]	@ 0x77
	mov	r3, #45	@ 0x2d
	str	r9, [sp]
	mov	r1, r5
	ldrh	r2, [r6, #50]	@ 0x32
	and	r4, r0, #31
	mov	r0, r8
	bl _a034A8C
	ldr	r9, [pc, #840]	@ 0x22700
	ldr	r0, [r9]
	ldrh	r1, [r0, #2]
	str	r1, [sp]
	mov	r1, r5
	ldrh	r3, [r0]
	mov	r0, r8
	ldrh	r2, [r6, #52]	@ 0x34
	bl _a034A8C
	ldrh	r2, [r6, #50]	@ 0x32
	mov	r1, r5
	ldr	r3, [pc, #800]	@ 0x22704
	mov	r0, r8
	bl _a034DA0
	cmp	r4, #10
	mov	r1, r5
	ldrh	r2, [r6, #52]	@ 0x34
	movcs	r4, #9
	mov	r0, r8
	ldr	r3, [r9, r4, lsl #2]
	bl _a034DA0
	movw	r2, #571	@ 0x23b
	add	r1, sp, #4
	mov	r0, r7
	bl _a05405C
	add	sp, sp, #576	@ 0x240
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_02241C @ 0x02241C (220 B) ---- */
	.section .t02241C,"ax",%progbits
	.global _f02241C
_f02241C:
	push	{r4, r5, r6, r7, r8, lr}
	cmp	r1, #15
	mov	r7, r0
	ldrcc	pc, [pc, r1, lsl #2]
	pop	{r4, r5, r6, r7, r8, pc}
	andscs	r2, r2, ip, ror #8
	andscs	r2, r2, ip, ror #8
	andscs	r2, r2, ip, ror #8
	andscs	r2, r2, ip, ror #8
	andscs	r2, r2, ip, lsr #8
	andscs	r2, r2, ip, lsr #8
	andscs	r2, r2, ip, lsr #8
	andscs	r2, r2, ip, lsr #8
	andscs	r2, r2, ip, ror #8
	andscs	r2, r2, ip, ror #8
	andscs	r2, r2, ip, lsr #8
	andscs	r2, r2, ip, lsr #8
	andscs	r2, r2, ip, ror #8
	andscs	r2, r2, ip, ror #8
	andscs	r2, r2, ip, ror #8
	ldr	r0, [pc, #660]	@ 0x22708
	movw	r2, #443	@ 0x1bb
	ldr	r3, [pc, #656]	@ 0x2270c
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0, #4]
	add	r1, r1, r2
	add	r0, r0, r2
	uxth	r5, r1
	uxth	r4, r0
	mov	r1, #129	@ 0x81
	sub	r0, r4, r5
	uxth	r6, r0
	sub	r0, r5, #10
	uxth	r2, r0
	mov	r0, r7
	bl _a021B64
	ldr	r3, [pc, #604]	@ 0x22710
	mov	r2, r4
	mov	r1, #129	@ 0x81
	mov	r0, r7
	bl _a021B64
	cmp	r6, #0
	mov	r4, #0
	bls _a02242C
	add	r0, r5, r4
	ldr	r3, [pc, #572]	@ 0x22714
	mov	r1, #129	@ 0x81
	uxth	r2, r0
	mov	r0, r7
	bl _a021B64
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r6, r4
	bhi _a0224CC
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_0224F8 @ 0x0224F8 (552 B) ---- */
	.section .t0224F8,"ax",%progbits
	.global _f0224F8
_f0224F8:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	cmp	r1, #15
	sub	sp, sp, #12
	ldrcc	pc, [pc, r1, lsl #2]
	b _a022548
	andscs	r2, r2, r0, asr r5
	andscs	r2, r2, r0, asr r5
	andscs	r2, r2, r0, asr r5
	andscs	r2, r2, r0, asr r5
	andscs	r2, r2, r8, asr #10
	andscs	r2, r2, r8, asr #10
	andscs	r2, r2, r8, asr #10
	andscs	r2, r2, r8, asr #10
	andscs	r2, r2, r0, asr r5
	andscs	r2, r2, r0, asr r5
	andscs	r2, r2, r8, asr #10
	andscs	r2, r2, r8, asr #10
	andscs	r2, r2, r0, asr r5
	andscs	r2, r2, r0, asr r5
	andscs	r2, r2, r0, asr r5
	cmp	r3, #0
	bne _a022690
	movw	r9, #797	@ 0x31d
	ldr	r0, [pc, #444]	@ 0x22718
	movw	sl, #65535	@ 0xffff
	ldrh	r1, [r0, #2]
	ldrh	r3, [r0, #4]
	movw	r0, #26215	@ 0x6667
	smulbb	r0, r2, r0
	asr	r2, r0, #19
	sub	r0, r2, r0, asr #31
	movw	r2, #443	@ 0x1bb
	add	r1, r1, r0
	add	r0, r0, r3
	add	r1, r1, r2
	add	r0, r0, r2
	movw	r2, #445	@ 0x1bd
	uxth	r4, r1
	uxth	r5, r0
	sub	r0, r4, #11
	uxth	r6, r0
	add	r0, r5, #11
	uxth	r7, r0
	ldr	r0, [pc, #368]	@ 0x2271c
	add	r8, r0, #16
	str	r0, [sp, #8]
	sub	r0, r6, r2
	cmp	r0, #0
	ble _a0225DC
	movw	r3, #65535	@ 0xffff
	str	r3, [sp, #4]
	mov	r1, #2
	uxth	r3, r0
	ldr	r0, [sp, #12]
	str	r1, [sp]
	mov	r1, #172	@ 0xac
	bl _a035B40
	mvn	fp, #444	@ 0x1bc
	add	r0, r6, fp
	cmp	r0, #352	@ 0x160
	movwhi	r4, #445	@ 0x1bd
	bhi _a022604
	ldr	r0, [sp, #12]
	mov	r2, r6
	ldr	r3, [sp, #8]
	mov	r1, #127	@ 0x7f
	bl _a021B64
	ldrh	r0, [r8]
	add	r1, r5, fp
	add	r0, r0, r1
	cmp	r0, #352	@ 0x160
	movwhi	r5, #797	@ 0x31d
	bhi _a022630
	ldr	r0, [sp, #12]
	mov	r3, r8
	mov	r2, r5
	mov	r1, #127	@ 0x7f
	bl _a021B64
	add	r0, r4, fp
	cmp	r0, #352	@ 0x160
	bhi _a022660
	mov	r0, #2
	str	r0, [sp]
	sub	r0, r5, r4
	mov	r2, r4
	mov	r1, #127	@ 0x7f
	uxth	r3, r0
	ldr	r0, [sp, #12]
	str	sl, [sp, #4]
	bl _a035B40
	sub	r0, r9, r7
	cmp	r0, #0
	ble _a022690
	movw	r2, #65535	@ 0xffff
	uxth	r3, r0
	ldr	r0, [sp, #12]
	mov	r1, #2
	str	r1, [sp]
	mov	r1, #172	@ 0xac
	str	r2, [sp, #4]
	mov	r2, r7
	bl _a035B40
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	andscs	sp, r6, r8, ror #31
	addscs	ip, r5, r2, ror #22
	addcs	r4, r3, r8, lsr #24
	/* 226A4: @ <UNDEFINED> instruction: 0x2095cdbe */
	.word 0x2095CDBE
	/* 226A8: @ <UNDEFINED> instruction: 0x2095e6d6 */
	.word 0x2095E6D6
	/* 226AC: ldrdcs	r0, [r0], ip */
	.word 0x208005DC
	/* 226B0: @ <UNDEFINED> instruction: 0x2016d1fc */
	.word 0x2016D1FC
	addcs	r0, r0, r4, ror #11
	andscs	sp, r6, ip, ror #3
	andscs	sp, r6, ip, asr #3
	addcs	r0, r0, r0, ror #11
	andscs	sp, r6, ip, lsr #3
	andscs	sp, r6, ip, lsl #4
	andscs	sp, r6, ip, lsl r2
	andscs	sp, r6, ip, lsl #3
	andscs	sp, r6, ip, lsr #4
	andscs	sp, r6, ip, ror #2
	/* 226DC: @ <UNDEFINED> instruction: 0x2016d1bc */
	.word 0x2016D1BC
	andscs	sp, r6, ip, ror r1
	/* 226E4: @ <UNDEFINED> instruction: 0x2016d1dc */
	.word 0x2016D1DC
	/* 226E8: mulscs	r6, ip, r1 */
	.word 0x2016D19C
	andscs	sp, r6, ip, lsr r2
	andscs	sp, r6, ip, asr #4
	andscs	sp, r6, ip, asr r2
	addcs	r2, r0, r0, asr #15
	addcs	r2, r0, ip, asr #15
	addcs	r2, r0, r0, ror #15
	andscs	sp, r6, ip, ror #4
	/* 22708: @ <UNDEFINED> instruction: 0x208007b0 */
	.word 0x208007B0
	andscs	ip, r6, ip, lsr #17
	/* 22710: @ <UNDEFINED> instruction: 0x2016c8bc */
	.word 0x2016C8BC
	/* 22714: mulscs	r6, ip, r8 */
	.word 0x2016C89C
	addcs	r0, r0, sl, lsr #15
	/* 2271C: mulscs	r6, r8, r5 */
	.word 0x2016C598

/* ---- f_022720 @ 0x022720 (880 B) ---- */
	.section .t022720,"ax",%progbits
	.global _f022720
_f022720:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r1
	sub	sp, sp, #20
	ldr	r1, [pc, #-152]	@ 0x2269c
	mov	r0, #0
	mov	r8, r0
	str	r0, [sp, #4]
	str	r0, [sp, #12]
	str	r0, [sp, #8]
	ldrb	r0, [r1, #102]	@ 0x66
	and	sl, r0, #3
	lsr	fp, r0, #7
	ldrb	r0, [r1, #103]	@ 0x67
	ubfx	r9, r0, #4, #2
	ldrb	r0, [r1, #34]	@ 0x22
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	str	r0, [sp]
	add	r0, r1, #113	@ 0x71
	bl _a034940
	uxth	r0, r0
	cmp	r9, #2
	movw	r1, #3000	@ 0xbb8
	movhi	r9, #2
	cmp	r0, r1
	movwhi	r0, #3000	@ 0xbb8
	cmp	r4, #15
	ldrcc	pc, [pc, r4, lsl #2]
	b _a022934
	andscs	r2, r2, r4, lsr r9
	andscs	r2, r2, r4, lsr r9
	/* 2279C: @ <UNDEFINED> instruction: 0x201227d0 */
	.word 0x201227D0
	/* 227A0: @ <UNDEFINED> instruction: 0x201227d0 */
	.word 0x201227D0
	andscs	r2, r2, r4, lsr r9
	andscs	r2, r2, r4, lsr r9
	andscs	r2, r2, r4, lsr r9
	andscs	r2, r2, r4, lsr r9
	/* 227B4: @ <UNDEFINED> instruction: 0x201228d4 */
	.word 0x201228D4
	/* 227B8: @ <UNDEFINED> instruction: 0x201228d4 */
	.word 0x201228D4
	andscs	r2, r2, r4, lsr r9
	andscs	r2, r2, r4, lsr r9
	andscs	r2, r2, r8, ror #16
	/* 227C8: @ <UNDEFINED> instruction: 0x201227fc */
	.word 0x201227FC
	/* 227CC: @ <UNDEFINED> instruction: 0x201228fc */
	.word 0x201228FC
	ldr	r0, [sp]
	ldr	r1, [pc, #2348]	@ 0x23108
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	umull	r1, r0, r1, r0
	lsr	r0, r0, #6
	add	r0, r0, #78	@ 0x4e
	bfi	r7, r0, #0, #16
	mov	r0, #111	@ 0x6f
	bfi	r7, r0, #16, #16
	b _a022940
	ldr	r0, [pc, #2312]	@ 0x2310c
	mov	r8, #1
	ldr	r1, [pc, #2308]	@ 0x23110
	ldr	r2, [pc, #2296]	@ 0x23108
	add	r0, r0, fp, lsl #1
	add	r1, r1, sl, lsl #1
	ldrsh	r0, [r0]
	ldrsh	r1, [r1]
	add	r1, r1, r0
	add	r0, r0, r0, lsl #2
	add	r1, r1, r1, lsl #2
	lsl	r0, r0, #1
	lsl	r1, r1, #1
	smull	r3, r1, r2, r1
	smull	r2, r0, r2, r0
	asr	r3, r1, #6
	sub	r1, r3, r1, asr #31
	add	r1, r1, #78	@ 0x4e
	asr	r2, r0, #6
	sub	r0, r2, r0, asr #31
	add	r0, r0, #78	@ 0x4e
	bfi	r6, r1, #0, #16
	bfi	r5, r0, #0, #16
	mov	r1, #111	@ 0x6f
	bfi	r6, r1, #16, #16
	bfi	r5, r1, #16, #16
	b _a0229E8
	ldr	r0, [pc, #2204]	@ 0x2310c
	mov	r8, #1
	ldr	r2, [pc, #2192]	@ 0x23108
	add	r0, r0, fp, lsl #1
	ldrsh	r0, [r0]
	add	r1, r0, r0, lsl #2
	lsl	r1, r1, #1
	smull	r3, r1, r2, r1
	asr	r3, r1, #6
	sub	r1, r3, r1, asr #31
	ldr	r3, [pc, #2168]	@ 0x23110
	add	r1, r1, #78	@ 0x4e
	bfi	r5, r1, #0, #16
	add	r3, r3, sl, lsl #1
	mov	r1, #111	@ 0x6f
	ldrsh	r3, [r3]
	bfi	r5, r1, #16, #16
	add	r0, r0, r3
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	smull	r2, r0, r2, r0
	asr	r2, r0, #6
	sub	r0, r2, r0, asr #31
	add	r0, r0, #78	@ 0x4e
	bfi	r6, r0, #0, #16
	bfi	r6, r1, #16, #16
	b _a0229E8
	add	r0, r0, r0, lsl #2
	lsl	r1, r0, #1
	ldr	r0, [pc, #2084]	@ 0x23108
	umull	r1, r0, r0, r1
	lsr	r0, r0, #6
	add	r0, r0, #78	@ 0x4e
	bfi	r4, r0, #0, #16
	mov	r0, #111	@ 0x6f
	bfi	r4, r0, #16, #16
	b _a022994
	ldr	r0, [pc, #2064]	@ 0x23114
	ldr	r1, [pc, #2048]	@ 0x23108
	add	r0, r0, r9, lsl #1
	ldrsh	r0, [r0]
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	smull	r1, r0, r1, r0
	asr	r1, r0, #6
	sub	r0, r1, r0, asr #31
	add	r0, r0, #78	@ 0x4e
	bfi	r4, r0, #0, #16
	mov	r0, #111	@ 0x6f
	bfi	r4, r0, #16, #16
	b _a022994
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq _a022988
	add	r0, r7, #436	@ 0x1b4
	ldr	r3, [pc, #1996]	@ 0x23118
	lsr	r1, r7, #16
	uxth	r2, r0
	ldr	r0, [sp, #20]
	mov	r9, r1
	bl _a034DA0
	mov	r1, #64512	@ 0xfc00
	mov	r0, #48	@ 0x30
	mov	r3, #1
	strd	r0, [sp]
	movw	r0, #443	@ 0x1bb
	add	r0, r0, r7
	uxth	r2, r0
	add	r0, r9, #15
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034F74
	ldr	r0, [sp, #12]
	cmp	r0, #0
	beq _a0229DC
	add	r0, r4, #436	@ 0x1b4
	ldr	r3, [pc, #1916]	@ 0x2311c
	lsr	r1, r4, #16
	uxth	r2, r0
	ldr	r0, [sp, #20]
	mov	r7, r1
	bl _a034DA0
	mov	r1, #64512	@ 0xfc00
	mov	r0, #48	@ 0x30
	mov	r3, #1
	strd	r0, [sp]
	movw	r0, #443	@ 0x1bb
	add	r0, r0, r4
	uxth	r2, r0
	add	r0, r7, #15
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034F74
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq _a022A34
	movw	r0, #431	@ 0x1af
	add	r0, r0, r5
	ldr	r3, [pc, #1832]	@ 0x23120
	lsr	r1, r5, #16
	uxth	r2, r0
	ldr	r0, [sp, #20]
	mov	r4, r1
	bl _a034DA0
	mov	r1, #64512	@ 0xfc00
	mov	r0, #48	@ 0x30
	mov	r3, #1
	strd	r0, [sp]
	movw	r0, #443	@ 0x1bb
	add	r0, r0, r5
	uxth	r2, r0
	add	r0, r4, #15
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034F74
	cmp	r8, #0
	beq _a022A88
	movw	r0, #441	@ 0x1b9
	add	r0, r0, r6
	ldr	r3, [pc, #1752]	@ 0x23124
	lsr	r1, r6, #16
	uxth	r2, r0
	ldr	r0, [sp, #20]
	mov	r4, r1
	bl _a034DA0
	movw	r1, #65504	@ 0xffe0
	mov	r0, #48	@ 0x30
	mov	r3, #1
	strd	r0, [sp]
	movw	r0, #443	@ 0x1bb
	add	r0, r0, r6
	uxth	r2, r0
	add	r0, r4, #15
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034F74
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_022A90 @ 0x022A90 (440 B) ---- */
	.section .t022A90,"ax",%progbits
	.global _f022A90
_f022A90:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	fp, r0
	sub	sp, sp, #36	@ 0x24
	mov	r0, #0
	ldr	r2, [pc, #1664]	@ 0x23128
	mov	r3, #124	@ 0x7c
	str	r0, [sp, #28]
	str	r0, [sp, #32]
	str	r0, [sp, #24]
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	str	r0, [sp, #8]
	str	r0, [sp, #12]
	ldrb	r4, [r2, #25]
	ldrb	r5, [r2, #6]
	ldrh	r0, [r2, #26]
	cmp	r4, #0
	ldrh	r1, [r2, #34]	@ 0x22
	ldr	ip, [pc, #1576]	@ 0x23108
	beq _a022B14
	ldr	r4, [pc, #1604]	@ 0x2312c
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	str	r4, [sp, #28]
	strh	r3, [sp, #10]
	umull	r4, r0, ip, r0
	ldr	r4, [sp, #28]
	ldrh	r4, [r4]
	lsr	r0, r0, #6
	sub	r0, r0, r4, lsr #1
	movw	r4, #521	@ 0x209
	add	r0, r0, r4
	strh	r0, [sp, #18]
	ldrb	r0, [r2, #29]
	cmp	r0, #0
	beq _a022B64
	movw	r6, #510	@ 0x1fe
	ldr	r0, [pc, #-1168]	@ 0x2269c
	ldr	r7, [pc, #1496]	@ 0x23108
	ldrb	r0, [r0, #25]
	tst	r0, #128	@ 0x80
	ldr	r0, [pc, #1516]	@ 0x23128
	ldrh	r0, [r0, #30]
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	umull	r7, r0, r7, r0
	add	r0, r6, r0, lsr #6
	sxth	r0, r0
	beq _a022C34
	strh	r3, [sp, #8]
	ldr	r4, [pc, #1488]	@ 0x23130
	strh	r0, [sp, #16]
	str	r4, [sp, #24]
	ldrb	r0, [r2, #33]	@ 0x21
	cmp	r0, #0
	beq _a022B94
	ldr	r0, [pc, #1468]	@ 0x23134
	str	r0, [sp, #32]
	add	r0, r1, r1, lsl #2
	strh	r3, [sp, #12]
	lsl	r0, r0, #1
	umull	r1, r0, ip, r0
	lsr	r0, r0, #6
	add	r0, r0, #520	@ 0x208
	strh	r0, [sp, #20]
	cmp	r5, #4
	cmpne	r5, #5
	beq _a022C2C
	cmp	r5, #6
	cmpne	r5, #7
	beq _a022C2C
	cmp	r5, #10
	cmpne	r5, #11
	beq _a022C2C
	mov	r4, #0
	add	r8, sp, #24
	add	r9, sp, #16
	add	sl, sp, #8
	movw	r6, #445	@ 0x1bd
	movw	r7, #797	@ 0x31d
	ldr	r3, [r8, r4, lsl #2]
	cmp	r3, #0
	beq _a022C10
	add	r0, r9, r4, lsl #1
	ldrsh	r2, [r0]
	cmp	r2, r6
	ble _a022C10
	ldrh	r0, [r3]
	add	r0, r0, r2
	cmp	r0, r7
	bgt _a022C10
	add	r0, sl, r4, lsl #1
	strd	r6, [sp]
	ldrsh	r1, [r0]
	mov	r0, fp
	bl _a035BB0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #3
	bcc _a022BD0
	mov	r1, r5
	mov	r0, fp
	bl _a022720
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r4, [pc, #1276]	@ 0x23138
	strh	r3, [sp, #8]
	strh	r0, [sp, #16]
	str	r4, [sp, #24]
	b _a022B64

/* ---- f_022C48 @ 0x022C48 (664 B) ---- */
	.section .t022C48,"ax",%progbits
	.global _f022C48
_f022C48:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	sub	sp, sp, #8
	cmp	r2, #15
	mov	r5, r0
	ldr	r1, [sp, #28]
	ldr	r6, [sp, #24]
	ldrcc	pc, [pc, r2, lsl #2]
	b _a022ED8
	/* 22C6C: @ <UNDEFINED> instruction: 0x20122cbc */
	.word 0x20122CBC
	/* 22C70: @ <UNDEFINED> instruction: 0x20122cbc */
	.word 0x20122CBC
	/* 22C74: @ <UNDEFINED> instruction: 0x20122cd0 */
	.word 0x20122CD0
	/* 22C78: @ <UNDEFINED> instruction: 0x20122cd0 */
	.word 0x20122CD0
	andscs	r2, r2, r8, lsr #25
	andscs	r2, r2, r8, lsr #25
	andscs	r2, r2, r8, lsr #25
	andscs	r2, r2, r8, lsr #25
	/* 22C8C: @ <UNDEFINED> instruction: 0x20122dd8 */
	.word 0x20122DD8
	/* 22C90: @ <UNDEFINED> instruction: 0x20122dd8 */
	.word 0x20122DD8
	andscs	r2, r2, r8, lsr #25
	andscs	r2, r2, r8, lsr #25
	andscs	r2, r2, r8, ror #26
	andscs	r2, r2, r8, ror #26
	andscs	r2, r2, ip, lsl lr
	ldr	r0, [pc, #1164]	@ 0x2313c
	add	r0, r0, r4, lsl #3
	ldrsh	r2, [r0, #4]
	ldrsh	r1, [r0, #6]
	b _a022E70
	ldr	r0, [pc, #1148]	@ 0x23140
	add	r0, r0, r4, lsl #3
	ldrsh	r2, [r0, #4]
	ldrsh	r1, [r0, #6]
	b _a022E70
	ldr	r2, [pc, #1132]	@ 0x23144
	add	r0, r3, r3, lsl #1
	add	r0, r2, r0, lsl #1
	ldr	r2, [pc, #1124]	@ 0x23148
	ldrh	r0, [r0]
	add	r2, r2, r4, lsl #1
	ldrh	r2, [r2]
	cmp	r2, r0
	movcc	r0, r2
	cmp	r0, r1
	bcs _a022D18
	add	r0, r1, r1, lsl #2
	ldr	r1, [pc, #1024]	@ 0x23108
	lsl	r0, r0, #1
	umull	r1, r0, r1, r0
	lsr	r0, r0, #6
	add	r0, r0, #78	@ 0x4e
	b _a022D44
	lsr	r0, r1, #1
	ldr	r1, [pc, #996]	@ 0x23108
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	umull	r1, r0, r1, r0
	ldr	r1, [pc, #1048]	@ 0x2314c
	add	r1, r1, r4, lsl #1
	ldrsh	r1, [r1]
	lsr	r0, r0, #6
	add	r0, r0, #78	@ 0x4e
	add	r0, r0, r1
	ldr	r1, [pc, #1028]	@ 0x23150
	add	r1, r1, r4, lsl #1
	ldrsh	r1, [r1]
	add	r1, r1, r1, lsr #31
	sub	r2, r0, r1, asr #1
	add	r0, r0, r1, asr #1
	sxth	r2, r2
	sxth	r1, r0
	b _a022E70
	ldr	r0, [pc, #-1748]	@ 0x2269c
	ldr	r2, [pc, #924]	@ 0x23110
	ldrb	r0, [r0, #102]	@ 0x66
	lsr	r1, r0, #7
	and	r0, r0, #3
	add	r0, r2, r0, lsl #1
	sub	r2, r2, #22
	add	r1, r2, r1, lsl #1
	ldrsh	r0, [r0]
	ldrsh	r1, [r1]
	add	r0, r0, r0, lsr #31
	add	r0, r1, r0, asr #1
	ldr	r1, [pc, #872]	@ 0x23108
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	smull	r1, r0, r1, r0
	asr	r1, r0, #6
	sub	r0, r1, r0, asr #31
	add	r1, r2, #46	@ 0x2e
	add	r1, r1, r4, lsl #1
	add	r0, r0, #78	@ 0x4e
	ldrsh	r1, [r1]
	add	r1, r1, r1, lsr #31
	sub	r2, r0, r1, asr #1
	add	r0, r0, r1, asr #1
	sxth	r2, r2
	sxth	r1, r0
	b _a022E70
	ldr	r0, [pc, #884]	@ 0x23154
	bl _a034940
	uxth	r0, r0
	ldr	r1, [pc, #796]	@ 0x23108
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	umull	r1, r0, r1, r0
	lsr	r0, r0, #6
	add	r1, r0, #78	@ 0x4e
	ldr	r0, [pc, #844]	@ 0x23150
	add	r0, r0, r4, lsl #1
	ldrsh	r0, [r0]
	add	r0, r0, r0, lsr #31
	sub	r2, r1, r0, asr #1
	add	r0, r1, r0, asr #1
	sxth	r2, r2
	b _a022D60
	ldr	r0, [pc, #-1928]	@ 0x2269c
	ldr	r1, [pc, #748]	@ 0x23114
	ldrb	r0, [r0, #103]	@ 0x67
	ubfx	r0, r0, #4, #2
	add	r0, r1, r0, lsl #1
	ldr	r1, [pc, #720]	@ 0x23108
	ldrsh	r0, [r0]
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	smull	r1, r0, r1, r0
	asr	r1, r0, #6
	sub	r0, r1, r0, asr #31
	ldr	r1, [pc, #764]	@ 0x23150
	add	r0, r0, #78	@ 0x4e
	add	r1, r1, r4, lsl #1
	ldrsh	r1, [r1]
	add	r1, r1, r1, lsr #31
	sub	r2, r0, r1, asr #1
	add	r0, r0, r1, asr #1
	sxth	r2, r2
	sxth	r1, r0
	movw	r0, #26215	@ 0x6667
	mul	r0, r6, r0
	asr	r3, r0, #19
	sub	r0, r3, r0, asr #31
	movw	r3, #443	@ 0x1bb
	add	r2, r2, r0
	add	r0, r0, r1
	add	r2, r2, r3
	add	r0, r0, r3
	movw	r3, #25407	@ 0x633f
	sxth	r2, r2
	sxth	r1, r0
	cmp	r2, #444	@ 0x1bc
	movw	r0, #797	@ 0x31d
	movwle	r2, #445	@ 0x1bd
	str	r3, [sp, #4]
	cmp	r1, r0
	mov	r0, #3
	movwgt	r1, #797	@ 0x31d
	str	r0, [sp]
	sub	r0, r1, r2
	mov	r1, #174	@ 0xae
	uxth	r2, r2
	uxth	r3, r0
	mov	r0, r5
	bl _a034F74
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}

/* ---- f_022EE0 @ 0x022EE0 (636 B) ---- */
	.section .t022EE0,"ax",%progbits
	.global _f022EE0
_f022EE0:
	push	{r4, r5, r6, lr}
	cmp	r1, #15
	mov	r4, r2
	mov	r5, r0
	ldrcc	pc, [pc, r1, lsl #2]
	b _a0230EC
	andscs	r2, r2, r4, lsr pc
	andscs	r2, r2, r4, lsr pc
	andscs	r2, r2, r0, asr pc
	andscs	r2, r2, r0, asr pc
	andscs	r3, r2, ip, ror #1
	andscs	r3, r2, ip, ror #1
	andscs	r3, r2, ip, ror #1
	andscs	r3, r2, ip, ror #1
	andscs	r3, r2, ip, lsr r0
	andscs	r3, r2, ip, lsr r0
	andscs	r3, r2, ip, ror #1
	andscs	r3, r2, ip, ror #1
	andscs	r2, r2, r4, asr #31
	andscs	r2, r2, r4, asr #31
	andscs	r3, r2, ip, lsl #1
	ldr	r0, [pc, #540]	@ 0x23158
	add	r1, r2, r2, lsl #1
	add	r0, r0, r1, lsl #1
	ldrh	r3, [r0]
	ldrh	r1, [r0, #2]
	ldrh	r2, [r0, #4]
	b _a0230F8
	ldr	r0, [pc, #492]	@ 0x23144
	add	r1, r2, r2, lsl #1
	add	r0, r0, r1, lsl #1
	ldrh	r1, [r0]
	cmp	r1, r3
	bcs _a022F84
	add	r1, r3, r3, lsl #2
	ldr	r2, [pc, #404]	@ 0x23108
	lsl	r1, r1, #1
	umull	r2, r1, r2, r1
	lsr	r1, r1, #6
	add	r1, r1, #78	@ 0x4e
	b _a022FA4
	add	r1, r1, r3
	ldr	r2, [pc, #376]	@ 0x23108
	lsr	r1, r1, #1
	add	r1, r1, r1, lsl #2
	lsl	r1, r1, #1
	umull	r2, r1, r2, r1
	lsr	r1, r1, #6
	add	r1, r1, #78	@ 0x4e
	ldrh	r2, [r0, #2]
	uxth	r1, r1
	ldrh	r0, [r0, #4]
	add	r2, r2, r1
	uxth	r3, r2
	add	r0, r0, r1
	uxth	r2, r0
	b _a0230F8
	ldr	r0, [pc, #-2352]	@ 0x2269c
	ldr	r2, [pc, #320]	@ 0x23110
	ldrb	r0, [r0, #102]	@ 0x66
	lsr	r1, r0, #7
	and	r0, r0, #3
	add	r0, r2, r0, lsl #1
	sub	r2, r2, #22
	add	r1, r2, r1, lsl #1
	add	r2, r4, r4, lsl #1
	ldrsh	r0, [r0]
	ldrsh	r1, [r1]
	add	r0, r0, r0, lsr #31
	add	r0, r1, r0, asr #1
	ldr	r1, [pc, #264]	@ 0x23108
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	smull	r1, r0, r1, r0
	asr	r1, r0, #6
	sub	r0, r1, r0, asr #31
	add	r0, r0, #78	@ 0x4e
	uxth	r1, r0
	ldr	r0, [pc, #292]	@ 0x23144
	add	r0, r0, r2, lsl #1
	ldrh	r2, [r0, #2]
	ldrh	r0, [r0, #4]
	add	r2, r2, r1
	uxth	r3, r2
	add	r0, r0, r1
	uxth	r2, r0
	b _a0230F8
	ldr	r0, [pc, #272]	@ 0x23154
	bl _a034940
	uxth	r0, r0
	ldr	r1, [pc, #184]	@ 0x23108
	add	r2, r4, r4, lsl #1
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	umull	r1, r0, r1, r0
	lsr	r0, r0, #6
	add	r0, r0, #78	@ 0x4e
	uxth	r1, r0
	ldr	r0, [pc, #212]	@ 0x23144
	add	r0, r0, r2, lsl #1
	ldrh	r2, [r0, #2]
	ldrh	r0, [r0, #4]
	add	r2, r2, r1
	uxth	r3, r2
	add	r0, r0, r1
	uxth	r2, r0
	b _a0230F8
	ldr	r0, [pc, #-2552]	@ 0x2269c
	add	r2, r2, r2, lsl #1
	ldr	r1, [pc, #120]	@ 0x23114
	ldrb	r0, [r0, #103]	@ 0x67
	ubfx	r0, r0, #4, #2
	add	r0, r1, r0, lsl #1
	ldr	r1, [pc, #92]	@ 0x23108
	ldrsh	r0, [r0]
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	smull	r1, r0, r1, r0
	asr	r1, r0, #6
	sub	r0, r1, r0, asr #31
	add	r0, r0, #78	@ 0x4e
	uxth	r1, r0
	ldr	r0, [pc, #116]	@ 0x23144
	add	r0, r0, r2, lsl #1
	ldrh	r2, [r0, #2]
	ldrh	r0, [r0, #4]
	add	r2, r2, r1
	uxth	r3, r2
	add	r0, r0, r1
	uxth	r2, r0
	b _a0230F8
	mov	r1, #153	@ 0x99
	mov	r3, #145	@ 0x91
	mov	r2, #160	@ 0xa0
	strh	r1, [r5]
	strh	r3, [r5, #2]
	strh	r2, [r5, #4]
	pop	{r4, r5, r6, pc}
	/* 23108: mvnpl	r8, pc, lsl r5 */
	.word 0x51EB851F
	andscs	ip, r6, r8, ror #7
	/* 23110: @ <UNDEFINED> instruction: 0x2016c3fe */
	.word 0x2016C3FE
	/* 23114: @ <UNDEFINED> instruction: 0x2016c3f8 */
	.word 0x2016C3F8
	/* 23118: @ <UNDEFINED> instruction: 0x2016c5d8 */
	.word 0x2016C5D8
	/* 2311C: @ <UNDEFINED> instruction: 0x2016c5b8 */
	.word 0x2016C5B8
	andscs	ip, r6, r8, asr #11
	andscs	ip, r6, r8, ror #11
	addscs	lr, r5, ip, lsr #13
	andscs	ip, r6, r8, lsl #11
	andscs	ip, r6, r8, ror #10
	andscs	ip, r6, r8, asr r5
	andscs	ip, r6, r8, ror r5
	andscs	ip, r6, sl, asr #14
	andscs	ip, r6, sl, ror #14
	/* 23144: @ <UNDEFINED> instruction: 0x2016c6b0 */
	.word 0x2016C6B0
	andscs	ip, r6, r6, lsl #8
	andscs	ip, r6, lr, lsl #8
	andscs	ip, r6, r6, lsl r4
	/* 23154: @ <UNDEFINED> instruction: 0x2095cbd3 */
	.word 0x2095CBD3
	andscs	ip, r6, r6, lsr #12

/* ---- f_02315C @ 0x02315C (816 B) ---- */
	.section .t02315C,"ax",%progbits
	.global _f02315C
_f02315C:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r8, [pc, #-2768]	@ 0x2269c
	ldrb	r0, [r8, #34]	@ 0x22
	ldrb	r5, [r8, #30]
	add	r0, r0, r0, lsl #2
	cmp	r5, #23
	lsl	sl, r0, #1
	movcs	r5, #22
	ldrb	r0, [r8, #35]	@ 0x23
	and	r9, r0, #7
	ldrb	r0, [r8, #12]
	ubfx	fp, r0, #4, #2
	add	r0, r8, #31
	bl _a034940
	cmn	r0, #1200	@ 0x4b0
	ldrlt	r0, [pc, #2084]	@ 0x239c8
	ldrb	r7, [r8, #45]	@ 0x2d
	cmp	r0, #1200	@ 0x4b0
	movgt	r0, #1200	@ 0x4b0
	mov	r6, r0
	ldr	r0, [pc, #2068]	@ 0x239cc
	cmp	r7, #16
	movcs	r7, #15
	bl _a034940
	lsl	r0, r0, #16
	lsrs	r0, r0, #16
	moveq	r0, #1
	cmp	r0, #320	@ 0x140
	movhi	r0, #320	@ 0x140
	add	r1, r0, r0, lsl #2
	movw	r0, #65535	@ 0xffff
	and	r8, r0, r1, lsl #1
	ldr	r0, [pc, #2024]	@ 0x239d0
	ldrb	r1, [r0, #43]	@ 0x2b
	ldrb	r0, [r0, #44]	@ 0x2c
	strb	r0, [sp, #1]
	and	r0, r1, #127	@ 0x7f
	strb	r0, [sp]
	mov	r0, sp
	bl _a034940
	lsl	r0, r0, #16
	lsrs	r0, r0, #16
	moveq	r0, #1
	cmp	r0, #320	@ 0x140
	movhi	r0, #320	@ 0x140
	add	r1, r0, r0, lsl #2
	movw	r0, #65535	@ 0xffff
	and	r2, r0, r1, lsl #1
	ldr	r0, [pc, #-2956]	@ 0x2269c
	ldrb	r1, [r0, #29]
	cmp	r1, #5
	movlt	r1, #5
	cmp	r1, #130	@ 0x82
	movgt	r1, #130	@ 0x82
	add	r1, r1, r1, lsl #2
	lsl	r3, r1, #1
	ldrsb	r1, [r0, #33]	@ 0x21
	strb	r9, [r4]
	strb	fp, [r4, #2]
	cmn	r1, #25
	mvnlt	r1, #24
	cmp	r1, #25
	strb	r4, [r4, #3]
	movgt	r1, #25
	strh	r7, [r4, #6]
	cmp	r7, #15
	add	r1, r1, r1, lsl #2
	strh	r6, [r4, #10]
	strh	r5, [r4, #14]
	lsl	ip, r1, #1
	strh	r8, [r4, #26]
	ldrb	r1, [r0, #13]
	ubfx	r1, r1, #4, #1
	strb	r1, [r4, #24]
	strh	r2, [r4, #30]
	ldrb	r2, [r0, #13]
	ubfx	r2, r2, #5, #1
	strb	r2, [r4, #28]
	strh	r3, [r4, #34]	@ 0x22
	strh	ip, [r4, #38]	@ 0x26
	ldrb	r3, [r0, #13]
	ubfx	r3, r3, #6, #1
	strb	r3, [r4, #32]
	strh	sl, [r4, #40]	@ 0x28
	strb	r1, [r4, #25]
	strb	r2, [r4, #29]
	strb	r3, [r4, #33]	@ 0x21
	ldrcc	pc, [pc, r7, lsl #2]
	b _a02347C
	andscs	r3, r2, r0, lsr #6
	andscs	r3, r2, r0, lsr #6
	andscs	r3, r2, r0, ror r3
	andscs	r3, r2, r0, ror r3
	andscs	r3, r2, r0, lsl #6
	andscs	r3, r2, r0, lsl #6
	andscs	r3, r2, r0, lsl #6
	andscs	r3, r2, r0, lsl #6
	/* 232E4: @ <UNDEFINED> instruction: 0x201233f4 */
	.word 0x201233F4
	/* 232E8: @ <UNDEFINED> instruction: 0x201233f4 */
	.word 0x201233F4
	andscs	r3, r2, r0, lsl #6
	andscs	r3, r2, r0, lsl #6
	/* 232F4: @ <UNDEFINED> instruction: 0x201233b0 */
	.word 0x201233B0
	/* 232F8: @ <UNDEFINED> instruction: 0x201233b0 */
	.word 0x201233B0
	andscs	r3, r2, r8, lsr r4
	mov	r0, #3
	strb	r0, [r4, #1]
	mov	r0, #0
	strh	r0, [r4, #22]
	strb	r0, [r4, #8]
	strb	r0, [r4, #16]
	strh	r0, [r4, #18]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r1, #0
	cmp	r6, #0
	strb	r1, [r4, #1]
	movne	r1, #1
	ldrb	r0, [r0, #20]
	moveq	r1, #0
	strh	r0, [r4, #22]
	strb	r1, [r4, #8]
	ldr	r1, [pc, #1676]	@ 0x239d4
	add	r1, r1, r5, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r4, #18]
	ldrsh	r1, [r4, #14]
	cmp	r1, r0
	beq _a023364
	mov	r0, #1
	b _a023368
	mov	r0, #0
	strb	r0, [r4, #16]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r1, #1
	cmp	r6, #0
	strb	r1, [r4, #1]
	moveq	r1, #0
	ldrb	r0, [r0, #20]
	ldr	r2, [pc, #-584]	@ 0x23144
	strh	r0, [r4, #22]
	strb	r1, [r4, #8]
	add	r1, r5, r5, lsl #1
	add	r1, r2, r1, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r4, #18]
	ldrsh	r1, [r4, #14]
	cmp	r1, r0
	beq _a023364
	b _a02335C
	mov	r1, #5
	cmp	r6, #0
	strb	r1, [r4, #1]
	movne	r1, #1
	ldrb	r0, [r0, #20]
	moveq	r1, #0
	ldr	r2, [pc, #-652]	@ 0x23144
	strh	r0, [r4, #22]
	strb	r1, [r4, #8]
	add	r1, r5, r5, lsl #1
	add	r1, r2, r1, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r4, #18]
	ldrsh	r1, [r4, #14]
	cmp	r1, r0
	beq _a023364
	b _a02335C
	mov	r1, #4
	cmp	r6, #0
	strb	r1, [r4, #1]
	movne	r1, #1
	ldrb	r0, [r0, #20]
	moveq	r1, #0
	ldr	r2, [pc, #-720]	@ 0x23144
	strh	r0, [r4, #22]
	strb	r1, [r4, #8]
	add	r1, r5, r5, lsl #1
	add	r1, r2, r1, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r4, #18]
	ldrsh	r1, [r4, #14]
	cmp	r1, r0
	beq _a023364
	b _a02335C
	mov	r1, #6
	cmp	r6, #0
	strb	r1, [r4, #1]
	movne	r1, #1
	ldrb	r0, [r0, #20]
	moveq	r1, #0
	ldr	r2, [pc, #-788]	@ 0x23144
	strh	r0, [r4, #22]
	strb	r1, [r4, #8]
	add	r1, r5, r5, lsl #1
	add	r1, r2, r1, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r4, #18]
	ldrsh	r1, [r4, #14]
	cmp	r1, r0
	beq _a023364
	b _a02335C
	mov	r0, #1
	strb	r0, [r4, #8]
	strb	r0, [r4, #16]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02348C @ 0x02348C (516 B) ---- */
	.section .t02348C,"ax",%progbits
	.global _f02348C
_f02348C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	ldr	r9, [pc, #1344]	@ 0x239d8
	sub	sp, sp, #28
	ldrb	r0, [r9]
	cmp	r0, #0
	movne	r4, #0
	bne _a0234B0
	bl _a032AFC
	mov	r4, r0
	ldr	r5, [pc, #-3608]	@ 0x226a0
	ldr	r0, [r5]
	bl _a031DAC
	str	r0, [sp, #20]
	ldr	r0, [r5]
	bl _a031DAC
	ldr	r8, [pc, #-3636]	@ 0x2269c
	str	r0, [sp, #12]
	ldrb	r0, [r8, #5]
	ubfx	fp, r0, #5, #1
	ldrb	r0, [r8, #10]
	ubfx	r7, r0, #4, #3
	ldr	r0, [pc, #-960]	@ 0x23128
	bl _a02315C
	ldr	r0, [pc, #-968]	@ 0x23128
	ldrb	r1, [r0, #2]
	str	r1, [sp, #8]
	ldrb	r1, [r0, #14]
	ldrb	sl, [r0, #6]
	ldrsh	r5, [r0, #10]
	mov	r2, r1
	str	r1, [sp, #16]
	ldrh	r6, [r0, #40]	@ 0x28
	mov	r1, sl
	ldrb	r0, [r0, #22]
	mov	r3, r6
	str	r0, [sp]
	ldr	r0, [pc, #-3596]	@ 0x22718
	bl _a022EE0
	ldr	r0, [pc, #-3620]	@ 0x22708
	mov	r3, r6
	ldr	r2, [sp]
	mov	r1, sl
	bl _a022EE0
	cmp	fp, #0
	bne _a023670
	cmp	r4, #0
	beq _a023554
	ldr	r0, [pc, #1164]	@ 0x239dc
	add	r0, r0, r4
	str	r0, [sp, #12]
	mov	r1, #69	@ 0x45
	mov	r0, #356	@ 0x164
	movw	r3, #443	@ 0x1bb
	strd	r0, [sp]
	mov	r2, #109	@ 0x6d
	ldr	r0, [sp, #12]
	mov	r1, #0
	bl _a034B28
	ldr	r3, [pc, #1124]	@ 0x239e0
	movw	r2, #443	@ 0x1bb
	ldr	r0, [sp, #12]
	mov	r1, #109	@ 0x6d
	bl _a034DA0
	ldrb	r0, [r9, #10]
	cmp	r0, #0
	bne _a0235C4
	ldr	r0, [sp, #12]
	ldr	r3, [sp, #16]
	mov	r2, sl
	ldr	r1, [sp, #8]
	str	r5, [sp]
	str	r6, [sp, #4]
	bl _a022C48
	ldr	r0, [sp, #12]
	bl _a022A90
	ldrb	r0, [r9, #10]
	cmp	r0, #0
	beq _a023678
	ldrb	r0, [r8, #10]
	tst	r0, #128	@ 0x80
	beq _a023600
	mov	r3, #0
	ldr	r0, [pc, #1032]	@ 0x239e4
	ldr	r1, [pc, #-3784]	@ 0x22718
	add	r0, r0, r7, lsl #2
	ldrh	r2, [r0]
	strh	r2, [r1, #2]
	mov	r2, r3
	ldrh	r0, [r0, #2]
	strh	r0, [r1, #4]
	mov	r1, sl
	ldr	r0, [sp, #12]
	bl _a0224F8
	ldrb	r0, [r8, #9]
	tst	r0, #8
	beq _a023620
	ldr	r0, [sp, #12]
	mov	r3, #200	@ 0xc8
	movw	r2, #521	@ 0x209
	mov	r1, #129	@ 0x81
	bl _a021AC4
	ldr	r0, [sp, #12]
	mov	r1, sl
	bl _a02241C
	cmp	r4, #0
	beq _a023670
	ldr	r0, [sp, #20]
	ldr	r1, [pc, #936]	@ 0x239e8
	add	r6, r0, r1
	movw	r0, #886	@ 0x376
	add	r5, r4, r0
	mov	r4, #0
	mov	r2, #712	@ 0x2c8
	mov	r1, r5
	mov	r0, r6
	bl _a05405C
	add	r4, r4, #1
	add	r5, r5, #1600	@ 0x640
	cmp	r4, #69	@ 0x45
	add	r6, r6, #1600	@ 0x640
	blt _a02364C
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #12]
	mov	r3, #1
	mov	r2, r5
	mov	r1, sl
	bl _a0224F8
	b _a023600

/* ---- f_023690 @ 0x023690 (888 B) ---- */
	.section .t023690,"ax",%progbits
	.global _f023690
_f023690:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r1
	ldr	r0, [pc, #844]	@ 0x239ec
	sub	sp, sp, #36	@ 0x24
	add	r4, sp, #16
	movw	r9, #65535	@ 0xffff
	mov	r5, #0
	mov	r6, #73	@ 0x49
	add	r1, r0, #756	@ 0x2f4
	ldm	r1, {r1, r2, r3, ip}
	stm	r4, {r1, r2, r3, ip}
	mov	r3, #352	@ 0x160
	ldr	r0, [r0, #772]	@ 0x304
	movw	r2, #445	@ 0x1bd
	mov	r1, #180	@ 0xb4
	str	r9, [sp, #4]
	str	r0, [sp, #32]
	mov	r0, #1
	str	r0, [sp]
	ldr	r0, [sp, #36]	@ 0x24
	bl _a034F74
	mvn	r4, #13
	movw	fp, #442	@ 0x1ba
	mov	sl, #2
	mvn	r8, #444	@ 0x1bc
	add	r6, r6, #109	@ 0x6d
	add	r0, r4, r4, lsl #3
	add	r0, r0, r4, lsl #4
	add	r0, r0, r7
	add	r0, r0, fp
	uxth	r2, r0
	movw	r0, #351	@ 0x15f
	add	r1, r2, r8
	cmp	r1, r0
	bcs _a023750
	tst	r4, #1
	str	r9, [sp, #4]
	str	sl, [sp]
	beq _a023740
	ldr	r0, [sp, #36]	@ 0x24
	mov	r3, #4
	mov	r1, r6
	bl _a034FA8
	b _a023750
	ldr	r0, [sp, #36]	@ 0x24
	mov	r3, #6
	mov	r1, r6
	bl _a034FA8
	add	r0, r4, #1
	sxth	r4, r0
	cmp	r4, #14
	ble _a0236F8
	movw	r0, #443	@ 0x1bb
	ldr	r9, [pc, #644]	@ 0x239f0
	mov	r4, #0
	add	r6, r7, r0
	add	r7, sp, #16
	add	r0, r9, r4, lsl #1
	ldrh	r0, [r0]
	add	r0, r0, r6
	uxth	r2, r0
	add	r0, r2, r8
	cmp	r0, #352	@ 0x160
	bhi _a0237A0
	ldr	r3, [r7, r4, lsl #2]
	ldr	r0, [sp, #36]	@ 0x24
	mov	r1, #190	@ 0xbe
	bl _a034DA0
	add	r0, r4, #1
	sxth	r4, r0
	cmp	r4, #5
	blt _a023774
	mov	r0, #0
	ldr	r1, [pc, #-1684]	@ 0x23128
	movw	r6, #783	@ 0x30f
	str	r0, [sp, #8]
	mov	r7, #27
	str	r0, [sp, #12]
	ldr	r2, [pc, #548]	@ 0x239f4
	ldrb	r0, [r1]
	cmp	r0, #0
	beq _a0237FC
	cmp	r0, #1
	beq _a023850
	cmp	r0, #2
	beq _a0238A8
	cmp	r0, #3
	beq _a023900
	cmp	r0, #4
	beq _a023958
	b _a0239AC
	ldrb	r0, [r1, #8]
	cmp	r0, #0
	ldr	r5, [r2, r0, lsl #2]
	add	r0, sp, #8
	ldrsh	r2, [r1, #10]
	add	r1, pc, #488	@ 0x1e8
	ldrne	r4, [pc, #476]	@ 0x239f8
	ldreq	r4, [pc, #476]	@ 0x239fc
	/* 2381C: blx	0x538e4 */
	.word 0xFA00C030
	add	r0, sp, #8
	/* 23824: blx	0x53ffe */
	.word 0xFB00C1F4
	mvn	r1, #26
	mov	r2, #226	@ 0xe2
	str	r4, [sp, #4]
	mla	r0, r0, r1, r6
	add	r1, sp, #8
	str	r7, [sp]
	uxth	r3, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a0352A4
	b _a0239AC
	ldrb	r0, [r1, #16]
	cmp	r0, #0
	add	r2, r2, r0, lsl #2
	ldrne	r4, [pc, #404]	@ 0x239f8
	ldreq	r4, [pc, #404]	@ 0x239fc
	add	r0, sp, #8
	ldr	r5, [r2, #8]
	ldrsh	r2, [r1, #18]
	add	r1, pc, #392	@ 0x188
	/* 23874: blx	0x538e4 */
	.word 0xFA00C01A
	add	r0, sp, #8
	/* 2387C: blx	0x53ffe */
	.word 0xFB00C1DE
	mvn	r1, #26
	mov	r2, #226	@ 0xe2
	str	r4, [sp, #4]
	mla	r0, r0, r1, r6
	add	r1, sp, #8
	str	r7, [sp]
	uxth	r3, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a0352A4
	b _a0239AC
	ldrb	r0, [r1, #24]
	cmp	r0, #0
	add	r2, r2, r0, lsl #2
	ldrne	r4, [pc, #316]	@ 0x239f8
	ldreq	r4, [pc, #316]	@ 0x239fc
	add	r0, sp, #8
	ldr	r5, [r2, #16]
	ldrsh	r2, [r1, #26]
	add	r1, pc, #304	@ 0x130
	/* 238CC: blx	0x538e4 */
	.word 0xFA00C004
	add	r0, sp, #8
	/* 238D4: blx	0x53ffe */
	.word 0xFB00C1C8
	mvn	r1, #26
	mov	r2, #226	@ 0xe2
	str	r4, [sp, #4]
	mla	r0, r0, r1, r6
	add	r1, sp, #8
	str	r7, [sp]
	uxth	r3, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a0352A4
	b _a0239AC
	ldrb	r0, [r1, #28]
	cmp	r0, #0
	add	r2, r2, r0, lsl #2
	ldrne	r4, [pc, #228]	@ 0x239f8
	ldreq	r4, [pc, #228]	@ 0x239fc
	add	r0, sp, #8
	ldr	r5, [r2, #24]
	ldrsh	r2, [r1, #30]
	add	r1, pc, #216	@ 0xd8
	/* 23924: blx	0x538e4 */
	.word 0xFA00BFEE
	add	r0, sp, #8
	/* 2392C: blx	0x53ffe */
	.word 0xFB00C1B2
	mvn	r1, #26
	mov	r2, #226	@ 0xe2
	str	r4, [sp, #4]
	mla	r0, r0, r1, r6
	add	r1, sp, #8
	str	r7, [sp]
	uxth	r3, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a0352A4
	b _a0239AC
	ldrb	r0, [r1, #32]
	cmp	r0, #0
	add	r2, r2, r0, lsl #2
	ldrne	r4, [pc, #140]	@ 0x239f8
	ldreq	r4, [pc, #140]	@ 0x239fc
	add	r0, sp, #8
	ldr	r5, [r2, #32]
	ldrsh	r2, [r1, #38]	@ 0x26
	add	r1, pc, #128	@ 0x80
	/* 2397C: blx	0x538e4 */
	.word 0xFA00BFD8
	add	r0, sp, #8
	/* 23984: blx	0x53ffe */
	.word 0xFB00C19C
	mvn	r1, #26
	mov	r2, #226	@ 0xe2
	str	r4, [sp, #4]
	mla	r0, r0, r1, r6
	add	r1, sp, #8
	str	r7, [sp]
	uxth	r3, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a0352A4
	ldr	r0, [sp, #36]	@ 0x24
	mov	r3, r5
	movw	r2, #449	@ 0x1c1
	mov	r1, #228	@ 0xe4
	bl _a034DA0
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 239C8: @ <UNDEFINED> instruction: 0xfffffb50 */
	.word 0xFFFFFB50
	addscs	ip, r5, sp, ror fp
	addscs	ip, r5, r0, asr fp
	/* 239D4: @ <UNDEFINED> instruction: 0x2016c5f8 */
	.word 0x2016C5F8
	addcs	r0, r0, ip, lsl #8
	/* 239DC: @ <UNDEFINED> instruction: 0xfffd56c0 */
	.word 0xFFFD56C0
	/* 239E0: @ <UNDEFINED> instruction: 0x2016c4f0 */
	.word 0x2016C4F0
	andscs	ip, r6, lr, lsr #14
	/* 239E8: @ <UNDEFINED> instruction: 0x0002acb6 */
	.word 0x0002ACB6
	andscs	sp, r6, r8, ror #31
	andscs	ip, r6, ip, asr #17
	addcs	r0, r0, r8, ror r8
	addcs	r3, r0, r4, lsl #11
	addcs	r3, r0, r4, lsl #14
	/* 23A00: bvc	0x123ca9c */
	.word 0x7A486425
	andeq	r0, r0, r0

/* ---- f_023A08 @ 0x023A08 (568 B) ---- */
	.section .t023A08,"ax",%progbits
	.global _f023A08
_f023A08:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	ldr	r0, [pc, #-60]	@ 0x239d8
	sub	sp, sp, #28
	ldrb	r0, [r0]
	cmp	r0, #0
	movne	r4, #0
	bne _a023A2C
	bl _a032AFC
	mov	r4, r0
	ldr	r5, [pc, #2068]	@ 0x24248
	ldr	r0, [r5]
	bl _a031DAC
	str	r0, [sp, #24]
	ldr	r0, [r5]
	bl _a031DAC
	mov	r6, r0
	ldr	r0, [pc, #2044]	@ 0x2424c
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #20]
	ldr	sl, [pc, #2032]	@ 0x24250
	ldr	r0, [pc, #-2364]	@ 0x23128
	bl _a02315C
	ldr	r0, [pc, #-2372]	@ 0x23128
	ldrb	r1, [r0, #2]
	str	r1, [sp, #16]
	ldrb	r1, [r0, #6]
	str	r1, [sp, #12]
	ldrb	r1, [r0, #14]
	ldrsh	r7, [r0, #10]
	str	r1, [sp, #8]
	mov	r2, r1
	ldrh	r8, [r0, #40]	@ 0x28
	ldrb	r5, [r0, #22]
	ldr	r0, [pc, #1980]	@ 0x24254
	ldr	r1, [sp, #12]
	mov	r3, r8
	bl _a022EE0
	ldr	r0, [pc, #1968]	@ 0x24258
	mov	r3, r8
	ldr	r1, [sp, #12]
	mov	r2, r5
	bl _a022EE0
	cmp	r4, #0
	beq _a023AC4
	ldr	r0, [pc, #-232]	@ 0x239dc
	add	r6, r4, r0
	mov	fp, #69	@ 0x45
	ldrb	r0, [sl]
	mov	r5, r6
	mov	r9, #356	@ 0x164
	cmp	r0, #48	@ 0x30
	cmpne	r0, #98	@ 0x62
	cmpne	r0, #80	@ 0x50
	beq _a023AF4
	ldr	r1, [pc, #1904]	@ 0x2425c
	ldrb	r1, [r1, #4]
	cmp	r1, #0
	beq _a023B1C
	ldr	r5, [sp, #20]
	cmp	r0, #80	@ 0x50
	beq _a023B1C
	movw	r3, #443	@ 0x1bb
	mov	r2, #109	@ 0x6d
	movw	r1, #2081	@ 0x821
	mov	r0, r6
	str	r9, [sp]
	str	fp, [sp, #4]
	bl _a034B28
	movw	r3, #443	@ 0x1bb
	mov	r2, #109	@ 0x6d
	mov	r1, #0
	mov	r0, r5
	str	r9, [sp]
	str	fp, [sp, #4]
	bl _a034B28
	ldr	r3, [pc, #1824]	@ 0x24260
	movw	r2, #443	@ 0x1bb
	mov	r1, #109	@ 0x6d
	mov	r0, r5
	bl _a034DA0
	mov	r0, #90	@ 0x5a
	str	r9, [sp]
	str	r0, [sp, #4]
	movw	r3, #443	@ 0x1bb
	ldr	r0, [sp, #20]
	mov	r2, #178	@ 0xb2
	movw	r1, #2081	@ 0x821
	bl _a034B28
	ldr	r3, [pc, #1776]	@ 0x24264
	movw	r2, #443	@ 0x1bb
	ldr	r0, [sp, #20]
	mov	r1, #178	@ 0xb2
	bl _a034DA0
	mov	r0, r5
	bl _a022A90
	ldr	r1, [sp, #16]
	mov	r0, r5
	ldr	r2, [sp, #12]
	ldr	r3, [sp, #8]
	str	r7, [sp]
	str	r8, [sp, #4]
	bl _a022C48
	ldr	r1, [sp, #12]
	mov	r3, #1
	mov	r2, r7
	mov	r0, r5
	bl _a0224F8
	ldrb	r0, [sl, #9]
	tst	r0, #8
	beq _a023BD8
	mov	r3, #200	@ 0xc8
	movw	r2, #521	@ 0x209
	mov	r1, #129	@ 0x81
	mov	r0, r5
	bl _a021AC4
	ldr	r1, [sp, #12]
	mov	r0, r5
	bl _a02241C
	ldr	r0, [pc, #1644]	@ 0x24258
	ldrh	r1, [r0]
	ldr	r0, [sp, #20]
	bl _a023690
	cmp	r4, #0
	beq _a023C38
	ldr	r0, [sp, #24]
	ldr	r1, [pc, #-544]	@ 0x239e8
	add	r5, r0, r1
	movw	r0, #886	@ 0x376
	add	r6, r4, r0
	mov	r4, #0
	mov	r2, #712	@ 0x2c8
	mov	r1, r6
	mov	r0, r5
	bl _a05405C
	add	r4, r4, #1
	add	r5, r5, #1600	@ 0x640
	cmp	r4, #69	@ 0x45
	add	r6, r6, #1600	@ 0x640
	blt _a023C14
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_023C40 @ 0x023C40 (1464 B) ---- */
	.section .t023C40,"ax",%progbits
	.global _f023C40
_f023C40:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldr	r0, [pc, #1528]	@ 0x24248
	sub	sp, sp, #76	@ 0x4c
	ldr	r0, [r0]
	bl _a031DAC
	ldr	r6, [pc, #1520]	@ 0x24250
	str	r0, [sp, #20]
	ldr	r2, [pc, #-656]	@ 0x239d8
	ldrb	r1, [r6, #9]
	add	sl, r2, #68	@ 0x44
	ubfx	ip, r1, #6, #1
	lsr	r0, r1, #7
	str	r0, [sp, #68]	@ 0x44
	ubfx	r0, r1, #4, #1
	str	r0, [sp, #52]	@ 0x34
	ldrb	r0, [r6, #5]
	ubfx	r3, r1, #5, #1
	ubfx	r1, r0, #5, #1
	ldr	r0, [sp, #80]	@ 0x50
	cmp	r0, #0
	movne	r0, #1
	cmp	r1, #0
	str	r0, [sp, #64]	@ 0x40
	movne	r8, #128	@ 0x80
	moveq	r8, #201	@ 0xc9
	cmp	r5, #0
	add	r0, r2, #512	@ 0x200
	add	r2, r2, #768	@ 0x300
	beq _a023CC4
	cmp	r5, #1
	beq _a023D58
	b _a023DD0
	cmp	r1, #0
	beq _a023CFC
	ldrh	r5, [r0, #180]	@ 0xb4
	ldrh	r0, [r0, #182]	@ 0xb6
	bfi	r9, r5, #0, #16
	ldr	r5, [pc, #1416]	@ 0x24268
	bfi	r9, r0, #16, #16
	ldrb	r0, [sl, #2]
	add	r0, r5, r0, lsl #2
	ldrh	r5, [r0]
	ldrh	r0, [r0, #2]
	bfi	r4, r5, #0, #16
	bfi	r4, r0, #16, #16
	b _a023D28
	ldrh	r5, [r0, #176]	@ 0xb0
	ldrh	r0, [r0, #178]	@ 0xb2
	bfi	r9, r5, #0, #16
	ldr	r5, [pc, #1372]	@ 0x2426c
	bfi	r9, r0, #16, #16
	ldrb	r0, [sl, #2]
	add	r0, r5, r0, lsl #2
	ldrh	r5, [r0]
	ldrh	r0, [r0, #2]
	bfi	r4, r5, #0, #16
	bfi	r4, r0, #16, #16
	ldrb	r0, [sl]
	cmp	r0, #1
	bne _a023D40
	cmp	ip, #0
	movne	r7, r4
	bne _a023D4C
	cmp	r0, #1
	mov	r7, r9
	bne _a023DD0
	cmp	r3, #0
	beq _a023DD0
	b _a023DCC
	cmp	r1, #0
	beq _a023D80
	ldrh	r5, [r0, #188]	@ 0xbc
	ldrh	r0, [r0, #190]	@ 0xbe
	bfi	r9, r5, #0, #16
	bfi	r9, r0, #16, #16
	ldrh	r0, [r2, #248]	@ 0xf8
	bfi	r4, r0, #0, #16
	ldrh	r0, [r2, #250]	@ 0xfa
	b _a023D9C
	ldrh	r5, [r0, #184]	@ 0xb8
	ldrh	r0, [r0, #186]	@ 0xba
	bfi	r9, r5, #0, #16
	bfi	r9, r0, #16, #16
	ldrh	r0, [r2, #244]	@ 0xf4
	bfi	r4, r0, #0, #16
	ldrh	r0, [r2, #246]	@ 0xf6
	bfi	r4, r0, #16, #16
	ldrb	r0, [sl]
	cmp	r0, #1
	bne _a023DB8
	cmp	ip, #0
	movne	r7, r4
	bne _a023DC4
	cmp	r0, #1
	mov	r7, r9
	bne _a023DD0
	cmp	r3, #0
	beq _a023DD0
	mov	r9, r4
	lsr	r0, r7, #16
	cmp	r1, #0
	str	r0, [sp, #8]
	movw	r0, #399	@ 0x18f
	str	r0, [sp, #12]
	movne	r0, #128	@ 0x80
	moveq	r0, #201	@ 0xc9
	ldr	r4, [pc, #1116]	@ 0x24250
	str	r0, [sp, #16]
	ldr	r0, [pc, #1140]	@ 0x24270
	ldrh	r1, [r0, #2]
	add	r1, r1, r8
	sxth	r1, r1
	str	r1, [sp]
	ldrh	r0, [r0, #10]
	add	r0, r0, r8
	sxth	r0, r0
	str	r0, [sp, #36]	@ 0x24
	ldrh	r0, [r2, #236]	@ 0xec
	str	r0, [sp, #40]	@ 0x28
	ldrh	r0, [r2, #238]	@ 0xee
	str	r0, [sp, #60]	@ 0x3c
	ldrh	r0, [r2, #240]	@ 0xf0
	str	r0, [sp, #32]
	ldrh	r0, [r2, #242]	@ 0xf2
	str	r0, [sp, #56]	@ 0x38
	add	r0, r4, #119	@ 0x77
	bl _a034968
	mov	sl, r0
	add	r0, r4, #123	@ 0x7b
	bl _a034968
	mov	r5, r0
	ldr	fp, [pc, #1052]	@ 0x24274
	ldrb	r0, [r4, #115]	@ 0x73
	and	r6, r0, #31
	ldr	r0, [sp, #80]	@ 0x50
	cmp	r6, #9
	movhi	r6, #9
	cmp	r0, #0
	ldr	r0, [pc, #988]	@ 0x24250
	beq _a023F74
	add	r0, r0, #131	@ 0x83
	bl _a034968
	ldr	r1, [fp, r6, lsl #2]
	mov	r4, r0
	add	r6, r1, r4
	sub	r0, sl, r4
	movw	r2, #791	@ 0x317
	sub	r1, r6, r4
	mov	fp, r1
	mul	r0, r0, r2
	bl _a055148
	add	r0, r0, #4
	sxth	r0, r0
	cmp	r0, #10
	str	r0, [sp, #28]
	cmpge	sl, r4
	movlt	r0, #10
	blt _a023EC8
	cmp	r0, #788	@ 0x314
	movgt	r0, #788	@ 0x314
	ble _a023ECC
	str	r0, [sp, #28]
	sub	r0, r5, r4
	movw	r2, #791	@ 0x317
	mov	r1, fp
	mul	r0, r0, r2
	bl _a055148
	add	r0, r0, #4
	sxth	fp, r0
	cmp	fp, #10
	cmpge	r5, r4
	movlt	fp, #10
	blt _a023F00
	cmp	fp, #788	@ 0x314
	movgt	fp, #788	@ 0x314
	ldr	r1, [pc, #880]	@ 0x24278
	mov	r0, #0
	strh	r0, [r1]
	strh	r0, [r1, #2]
	add	r0, r8, #13
	str	r0, [sp, #24]
	str	r0, [sp, #48]	@ 0x30
	ldr	r0, [sp, #28]
	sub	r0, r0, #6
	sxth	r0, r0
	str	r0, [sp, #4]
	sub	r0, fp, #6
	sxth	r0, r0
	str	r0, [sp, #44]	@ 0x2c
	ldr	r0, [sp, #68]	@ 0x44
	cmp	r0, #0
	beq _a0241F0
	ldr	r0, [sp, #64]	@ 0x40
	cmp	r0, #0
	beq _a023F64
	ldr	r0, [sp, #80]	@ 0x50
	cmp	r0, #1
	beq _a023F94
	cmp	r0, #2
	beq _a02407C
	ldr	r0, [sp, #80]	@ 0x50
	cmp	r0, #1
	beq _a02401C
	b _a024110
	add	r0, r0, #127	@ 0x7f
	bl _a034968
	mov	r1, r0
	ldr	r0, [fp, r6, lsl #2]
	add	r0, r0, r0, lsr #31
	sub	r4, r1, r0, asr #1
	add	r6, r1, r0, asr #1
	b _a023E88
	cmp	sl, r4
	bgt _a023FBC
	ldr	r1, [sp, #60]	@ 0x3c
	ldr	r3, [pc, #724]	@ 0x2427c
	ldr	r2, [sp, #40]	@ 0x28
	add	r0, r1, r8
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	b _a023FE0
	cmp	r6, sl
	bgt _a023FE0
	ldr	r1, [sp, #56]	@ 0x38
	ldr	r3, [pc, #688]	@ 0x24280
	ldr	r2, [sp, #32]
	add	r0, r1, r8
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	ldr	r0, [sp, #4]
	mov	r1, r8
	ldr	r3, [pc, #660]	@ 0x24284
	uxth	r2, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	mov	r1, #2016	@ 0x7e0
	and	r0, r7, #255	@ 0xff
	lsr	r3, r7, #16
	strd	r0, [sp]
	mov	r1, r8
	ldr	r0, [sp, #28]
	uxth	r2, r0
	ldr	r0, [sp, #20]
	bl _a034FA8
	cmp	r4, r5
	cmple	r5, r6
	bgt _a024068
	ldr	r0, [sp, #44]	@ 0x2c
	ldr	r3, [pc, #596]	@ 0x24288
	uxth	r2, r0
	ldr	r0, [sp, #48]	@ 0x30
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	mov	r1, #63488	@ 0xf800
	and	r0, r9, #255	@ 0xff
	uxth	r2, fp
	strd	r0, [sp]
	lsr	r0, r9, #16
	sub	r0, r0, #13
	uxth	r3, r0
	ldrd	r0, [sp, #20]
	bl _a034FA8
	cmp	r5, r4
	blt _a024164
	cmp	r5, r6
	ble _a0241A8
	b _a02418C
	cmp	sl, r4
	bgt _a0240A4
	ldr	r0, [pc, #484]	@ 0x24270
	ldr	r3, [pc, #508]	@ 0x2428c
	ldrh	r2, [r0]
	ldr	r0, [sp]
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	b _a0240C8
	cmp	r6, sl
	bgt _a0240C8
	ldr	r0, [pc, #444]	@ 0x24270
	ldr	r3, [pc, #472]	@ 0x24290
	ldrh	r2, [r0, #4]
	ldr	r0, [sp]
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	cmp	r4, sl
	cmplt	sl, r6
	bge _a024110
	ldr	r0, [sp, #4]
	ldr	r3, [pc, #420]	@ 0x24284
	mov	r1, r8
	uxth	r2, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	mov	r1, #2016	@ 0x7e0
	and	r0, r7, #255	@ 0xff
	lsr	r3, r7, #16
	strd	r0, [sp]
	mov	r1, r8
	ldr	r0, [sp, #28]
	uxth	r2, r0
	ldr	r0, [sp, #20]
	bl _a034FA8
	cmp	r4, r5
	cmplt	r5, r6
	bge _a02415C
	ldr	r0, [sp, #44]	@ 0x2c
	ldr	r3, [pc, #352]	@ 0x24288
	uxth	r2, r0
	ldr	r0, [sp, #48]	@ 0x30
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	mov	r1, #63488	@ 0xf800
	and	r0, r9, #255	@ 0xff
	uxth	r2, fp
	strd	r0, [sp]
	lsr	r0, r9, #16
	sub	r0, r0, #13
	uxth	r3, r0
	ldrd	r0, [sp, #20]
	bl _a034FA8
	cmp	r5, r4
	bgt _a024184
	ldr	r0, [pc, #260]	@ 0x24270
	ldr	r3, [pc, #292]	@ 0x24294
	ldrh	r2, [r0, #8]
	ldr	r0, [sp, #36]	@ 0x24
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	b _a0241A8
	cmp	r6, r5
	bgt _a0241A8
	ldr	r0, [pc, #220]	@ 0x24270
	ldr	r3, [pc, #256]	@ 0x24298
	ldrh	r2, [r0, #12]
	ldr	r0, [sp, #36]	@ 0x24
	uxth	r1, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	ldr	r0, [sp, #52]	@ 0x34
	cmp	r0, #0
	beq _a0241F0
	ldr	r0, [sp, #80]	@ 0x50
	cmp	r0, #0
	bne _a0241F0
	ldr	r0, [pc, #136]	@ 0x24250
	ldrb	r0, [r0, #45]	@ 0x2d
	cmp	r0, #2
	bcc _a0241F0
	movw	r1, #65535	@ 0xffff
	mov	r0, #1
	ldr	r2, [sp, #12]
	strd	r0, [sp]
	ldr	r0, [sp, #20]
	ldr	r1, [sp, #16]
	ldr	r3, [sp, #8]
	bl _a034FA8
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0241F8 @ 0x0241F8 (164 B) ---- */
	.section .t0241F8,"ax",%progbits
	.global _f0241F8
_f0241F8:
	ldr	r0, [pc, #-2088]	@ 0x239d8
	add	r1, r0, #68	@ 0x44
	ldrb	r2, [r0, #2]
	ldrb	r0, [r1]
	ldrb	r1, [r1, #1]
	cmp	r2, #0
	beq _a024230
	cmp	r2, #1
	bne _a024244
	cmp	r0, #0
	cmpne	r0, #1
	bne _a024244
	mov	r0, #1
	b _a023C40
	cmp	r0, #0
	cmpne	r0, #1
	bne _a024244
	mov	r0, #0
	b _a023C40
	bx	lr
	addcs	r4, r3, r8, lsr #24
	addcs	r4, r3, ip, lsr #24
	addscs	ip, r5, r2, ror #22
	addcs	r0, r0, sl, lsr #15
	/* 24258: @ <UNDEFINED> instruction: 0x208007b0 */
	.word 0x208007B0
	/* 2425C: @ <UNDEFINED> instruction: 0x2095e6d6 */
	.word 0x2095E6D6
	andscs	ip, r6, ip, ror r8
	andscs	ip, r6, ip, lsl #17
	addcs	r2, r0, r0, ror pc
	addcs	r2, r0, r4, ror #30
	addcs	r2, r0, ip, ror pc
	/* 24274: @ <UNDEFINED> instruction: 0x2016c8d8 */
	.word 0x2016C8D8
	umullcs	r0, r0, ip, r7	@ <UNPREDICTABLE>
	andscs	sp, r6, r0, ror #16
	andscs	sp, r6, r0, ror r8
	andscs	sp, r6, r0, lsl #17
	/* 24288: mulscs	r6, r0, r8 */
	.word 0x2016D890
	andscs	sp, r6, r0, lsr #16
	andscs	sp, r6, r0, lsr r8
	andscs	sp, r6, r0, asr #16
	andscs	sp, r6, r0, asr r8

/* ---- f_02429C @ 0x02429C (484 B) ---- */
	.section .t02429C,"ax",%progbits
	.global _f02429C
_f02429C:
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r0, [pc, #-96]	@ 0x24248
	ldr	r0, [r0]
	bl _a031DAC
	mov	r6, r0
	ldr	r0, [pc, #-104]	@ 0x24250
	ldr	r5, [pc, #-2276]	@ 0x239d8
	ldrb	r0, [r0, #5]
	ubfx	r4, r0, #5, #1
	ldrb	r0, [r5, #9]
	cmp	r0, #0
	beq _a0242E4
	sub	r0, r0, #1
	ands	r0, r0, #255	@ 0xff
	strb	r0, [r5, #9]
	bne _a0242E4
	mov	r0, #0
	bl _a0337C0
	ldrb	r0, [r5, #2]
	ldr	r7, [pc, #608]	@ 0x24550
	cmp	r0, #0
	beq _a024300
	cmp	r0, #1
	beq _a024398
	b _a024418
	ldrb	r0, [r7]
	cmp	r0, #0
	beq _a024318
	cmp	r0, #1
	beq _a02435C
	b _a024418
	ldrb	r0, [r5]
	cmp	r0, #0
	bne _a02434C
	cmp	r4, #0
	movne	r2, #128	@ 0x80
	moveq	r2, #180	@ 0xb4
	mov	r1, r4
	add	r0, r2, r2, lsl #3
	add	r0, r0, r2, lsl #4
	ldr	r2, [pc, #-204]	@ 0x24278
	add	r3, r6, r0, lsl #6
	ldr	r0, [r5, #900]	@ 0x384
	bl _a032A94
	ldr	r1, [pc, #-220]	@ 0x24278
	mov	r0, r4
	bl _a030304
	b _a024418
	ldrb	r0, [r7, #2]
	cmp	r0, #2
	beq _a024380
	cmp	r0, #0
	ldr	r1, [pc, #-252]	@ 0x24278
	mov	r0, r4
	beq _a024390
	bl _a03030C
	b _a024418
	ldr	r1, [pc, #-272]	@ 0x24278
	mov	r0, r4
	bl _a030310
	b _a024418
	bl _a030314
	b _a024418
	ldrb	r0, [r7]
	cmp	r0, #0
	beq _a0243B0
	cmp	r0, #1
	beq _a0243F4
	b _a024418
	ldrb	r0, [r5]
	cmp	r0, #0
	bne _a0243E4
	cmp	r4, #0
	movne	r2, #128	@ 0x80
	moveq	r2, #180	@ 0xb4
	mov	r1, r4
	add	r0, r2, r2, lsl #3
	add	r0, r0, r2, lsl #4
	ldr	r2, [pc, #-356]	@ 0x24278
	add	r3, r6, r0, lsl #6
	ldr	r0, [r5, #900]	@ 0x384
	bl _a032AB4
	ldr	r1, [pc, #-372]	@ 0x24278
	mov	r0, r4
	bl _a030308
	b _a024400
	ldr	r1, [pc, #-388]	@ 0x24278
	mov	r0, r4
	bl _a030318
	ldrb	r0, [r7]
	cmp	r0, #0
	cmpne	r0, #1
	bne _a024418
	mov	r0, r4
	bl _a03031C
	ldr	r0, [r5, #900]	@ 0x384
	ldr	r1, [pc, #304]	@ 0x24554
	add	r0, r0, #1
	smull	r2, r1, r1, r0
	asr	r2, r1, #15
	sub	r1, r2, r1, asr #31
	sub	r1, r1, r1, lsl #8
	add	r1, r1, r1, lsl #1
	add	r1, r1, r1, lsl #6
	add	r0, r0, r1, lsl #2
	str	r0, [r5, #900]	@ 0x384
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [pc, #-512]	@ 0x24250
	ldr	r1, [pc, #-2684]	@ 0x239d8
	ldrb	r0, [r0, #5]
	ldrb	r1, [r1, #2]
	ubfx	r0, r0, #5, #1
	cmp	r1, #0
	cmpne	r1, #1
	bne _a02447C
	ldr	r1, [pc, #224]	@ 0x24550
	ldrb	r1, [r1]
	cmp	r1, #3
	bne _a02447C
	b _a0311F0
	bx	lr

/* ---- f_024480 @ 0x024480 (232 B) ---- */
	.section .t024480,"ax",%progbits
	.global _f024480
_f024480:
	push	{r4, r5, lr}
	mov	r4, r0
	ldr	r5, [pc, #-2744]	@ 0x239d8
	add	r1, pc, #196	@ 0xc4
	sub	sp, sp, #12
	ldrb	r0, [r5, #14]
	ldrd	r2, [r1]
	ldr	r1, [r1, #8]
	cmp	r0, #1
	moveq	r0, #231	@ 0xe7
	movne	r0, #232	@ 0xe8
	strd	r2, [sp]
	strb	r0, [sp]
	str	r1, [sp, #8]
	ldr	r0, [r5, #916]	@ 0x394
	cmp	r4, r0
	beq _a024548
	add	r1, r4, #7
	cmp	r1, #7
	mov	r0, #6
	ldrcc	pc, [pc, r1, lsl #2]
	b _a024520
	andscs	r4, r2, r0, lsr #10
	andscs	r4, r2, ip, lsl r5
	andscs	r4, r2, r4, lsl r5
	andscs	r4, r2, ip, lsl #10
	andscs	r4, r2, r4, lsl #10
	/* 244EC: @ <UNDEFINED> instruction: 0x201244fc */
	.word 0x201244FC
	/* 244F0: @ <UNDEFINED> instruction: 0x201244f4 */
	.word 0x201244F4
	mov	r0, #0
	b _a024520
	mov	r0, #1
	b _a024520
	mov	r0, #2
	b _a024520
	mov	r0, #3
	b _a024520
	mov	r0, #4
	b _a024520
	mov	r0, #5
	mov	r1, #127	@ 0x7f
	strb	r0, [sp, #5]
	ldr	r0, [pc, #52]	@ 0x24564
	strb	r1, [r0, #1]
	mov	r1, #255	@ 0xff
	strb	r1, [r0]
	mov	r1, #9
	mov	r0, sp
	bl _a015308
	str	r4, [r5, #916]	@ 0x394
	add	sp, sp, #12
	pop	{r4, r5, pc}
	addcs	r0, r0, r0, asr r4
	/* 24554: bcs	0xb57938 */
	.word 0x2A2CCCF7
	andeq	pc, r0, r0, lsl #30
	/* 2455C: (zero/跳过区域) */
	.word 0x00000000
	/* 24560: (zero/跳过区域) */
	.word 0x00000000
	addscs	sp, r5, r8, asr #4

/* ---- f_024568 @ 0x024568 (92 B) ---- */
	.section .t024568,"ax",%progbits
	.global _f024568
_f024568:
	push	{r4, lr}
	mov	r1, r0
	add	r0, pc, #64	@ 0x40
	sub	sp, sp, #16
	mov	r4, #1
	ldrd	r2, [r0]
	ldr	r0, [r0, #8]
	str	r0, [sp, #8]
	ldr	r0, [pc, #-44]	@ 0x24564
	strd	r2, [sp]
	mov	r2, #127	@ 0x7f
	strb	r2, [r0, #1]
	strb	r4, [r0]
	mov	r0, sp
	strb	r1, [sp, #5]
	mov	r1, #9
	bl _a015308
	add	sp, sp, #16
	mov	r0, r4
	pop	{r4, pc}
	andeq	r0, r0, r7, ror #3
	/* 245BC: (zero/跳过区域) */
	.word 0x00000000
	/* 245C0: (zero/跳过区域) */
	.word 0x00000000

/* ---- f_0245C4 @ 0x0245C4 (92 B) ---- */
	.section .t0245C4,"ax",%progbits
	.global _f0245C4
_f0245C4:
	push	{r4, lr}
	mov	r1, r0
	add	r0, pc, #64	@ 0x40
	sub	sp, sp, #16
	mov	r4, #1
	ldrd	r2, [r0]
	ldr	r0, [r0, #8]
	str	r0, [sp, #8]
	ldr	r0, [pc, #-136]	@ 0x24564
	strd	r2, [sp]
	mov	r2, #0
	strb	r2, [r0, #1]
	strb	r4, [r0]
	mov	r0, sp
	strb	r1, [sp, #5]
	mov	r1, #9
	bl _a015308
	add	sp, sp, #16
	mov	r0, r4
	pop	{r4, pc}
	andeq	r0, r0, r8, ror #3
	/* 24618: (zero/跳过区域) */
	.word 0x00000000
	/* 2461C: (zero/跳过区域) */
	.word 0x00000000

/* ---- f_024620 @ 0x024620 (380 B) ---- */
	.section .t024620,"ax",%progbits
	.global _f024620
_f024620:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, #0
	ldr	r4, [pc, #-3160]	@ 0x239d8
	mov	r5, r6
	ldrb	r1, [r4, #14]
	cmp	r1, #2
	cmpne	r1, #3
	bne _a024754
	ldr	r7, [pc, #-1016]	@ 0x24250
	ldrb	r1, [r7, #45]	@ 0x2d
	cmp	r1, #0
	cmpne	r1, #1
	beq _a02466C
	cmp	r1, #4
	cmpne	r1, #5
	beq _a02466C
	cmp	r1, #6
	cmpne	r1, #7
	bne _a024708
	bl _a004094
	cmp	r0, #0
	bne _a024694
	bl _a005DB8
	cmp	r0, #0
	bne _a024694
	ldrb	r0, [r4, #16]
	ldrb	r1, [r4, #15]
	orrs	r0, r0, r1
	beq _a0246C0
	ldrb	r1, [r7, #45]	@ 0x2d
	cmp	r1, #0
	cmpne	r1, #1
	beq _a0246D0
	cmp	r1, #4
	cmpne	r1, #5
	beq _a0246D0
	cmp	r1, #6
	cmpne	r1, #7
	beq _a0246D0
	b _a024708
	mvn	r0, #0
	bl _a024480
	strb	r5, [r4, #14]
	b _a024794
	ldrb	r0, [r4, #16]
	cmp	r0, #1
	beq _a0246E8
	ldrb	r0, [r4, #15]
	cmp	r0, #1
	bne _a024708
	bl _a005DB8
	cmp	r0, #0
	beq _a024708
	mov	r1, #1
	mov	r0, #0
	bl _a0245C4
	bl _a005DB8
	bl _a024480
	bl _a005C64
	cmp	r0, #0
	bne _a024754
	ldrb	r0, [r4, #16]
	ldrb	r1, [r4, #15]
	orrs	r0, r0, r1
	beq _a024754
	cmp	r1, #1
	bne _a024734
	bl _a005F1C
	strb	r5, [r4, #15]
	ldrb	r0, [r4, #16]
	cmp	r0, #1
	bne _a024748
	bl _a005C70
	strb	r5, [r4, #16]
	mov	r1, #0
	mov	r0, r1
	bl _a0245C4
	ldrb	r0, [r4, #14]
	cmp	r0, #1
	bne _a024794
	bl _a005DB8
	cmp	r0, #0
	beq _a024794
	mov	r1, #1
	mov	r0, #0
	bl _a024568
	bl _a005DB8
	bl _a024480
	str	r5, [r4, #916]	@ 0x394
	strb	r5, [r4, #14]
	bl _a005DC4
	strb	r5, [r4, #16]
	strb	r5, [r4, #17]
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_02479C @ 0x02479C (36 B) ---- */
	.section .t02479C,"ax",%progbits
	.global _f02479C
_f02479C:
	add	r0, r0, r1
	uxth	r0, r0
	add	r1, r0, r0, lsl #2
	add	r0, r1, r0, lsl #3
	ldr	r1, [pc, #292]	@ 0x248d8
	add	r0, r1, r0, lsl #2
	ldr	r0, [r0, #48]	@ 0x30
	str	r0, [r2]
	bx	lr

/* ---- f_0247C0 @ 0x0247C0 (32 B) ---- */
	.section .t0247C0,"ax",%progbits
	.global _f0247C0
_f0247C0:
	add	r0, r0, r1
	uxth	r0, r0
	add	r1, r0, r0, lsl #2
	add	r0, r1, r0, lsl #3
	ldr	r1, [pc, #256]	@ 0x248d8
	add	r1, r1, r0, lsl #2
	mov	r0, r2
	b _a053FB0

/* ---- f_0247E0 @ 0x0247E0 (36 B) ---- */
	.section .t0247E0,"ax",%progbits
	.global _f0247E0
_f0247E0:
	add	r0, r0, r1
	uxth	r0, r0
	add	r1, r0, r0, lsl #2
	add	r0, r1, r0, lsl #3
	ldr	r1, [pc, #224]	@ 0x248d8
	add	r0, r1, r0, lsl #2
	add	r1, r0, #38	@ 0x26
	mov	r0, r2
	b _a053FB0

/* ---- f_024804 @ 0x024804 (236 B) ---- */
	.section .t024804,"ax",%progbits
	.global _f024804
_f024804:
	push	{r4, r5, lr}
	add	r2, pc, #204	@ 0xcc
	mov	r4, r0
	ldr	r5, [pc, #-692]	@ 0x24564
	ldr	r0, [r2]
	sub	sp, sp, #36	@ 0x24
	ldr	r1, [r2, #4]
	ldr	r2, [r2, #8]
	strd	r0, [sp, #24]
	str	r2, [sp, #32]
	ldrh	r0, [r5, #2]
	cmp	r0, #0
	beq _a0248B4
	mov	r1, #0
	str	r1, [sp]
	add	r0, r4, #150	@ 0x96
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	str	r1, [sp, #12]
	str	r1, [sp, #16]
	str	r1, [sp, #20]
	bl _a034940
	uxth	r0, r0
	ldrb	r1, [r4, #152]	@ 0x98
	mov	r2, sp
	bl _a0247C0
	add	r1, pc, #116	@ 0x74
	mov	r0, sp
	bl _a054038
	mov	r3, #1
	mov	r2, #100	@ 0x64
	add	r1, r5, #20
	mov	r0, sp
	bl _a005CAC
	subs	r4, r0, #0
	ble _a0248C8
	mov	r1, #9
	ubfx	r0, r4, #8, #7
	strb	r0, [sp, #29]
	add	r0, sp, #24
	strb	r4, [sp, #30]
	bl _a015308
	strh	r4, [r5, #2]
	b _a0248CC
	mvn	r0, #5
	bl _a024480
	add	sp, sp, #36	@ 0x24
	mvn	r0, #5
	pop	{r4, r5, pc}
	bl _a024480
	sxtb	r0, r4
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, pc}
	addscs	sp, r5, ip, asr r2
	andeq	r0, r0, r7, ror #1
	/* 248E0: (zero/跳过区域) */
	.word 0x00000000
	/* 248E4: (zero/跳过区域) */
	.word 0x00000000
	strbtvc	r7, [r1], -lr, lsr #14
	andeq	r0, r0, r0

/* ---- f_0248F0 @ 0x0248F0 (4 B) ---- */
	.section .t0248F0,"ax",%progbits
	.global _f0248F0
_f0248F0:
	sub	r2, pc, #28

/* ---- f_0248F4 @ 0x0248F4 (104 B) ---- */
	.section .t0248F4,"ax",%progbits
	.global _f0248F4
_f0248F4:
	push	{r4, lr}
	ldr	r1, [r2, #4]
	sub	sp, sp, #16
	ldr	r0, [r2]
	ldr	r2, [r2, #8]
	strd	r0, [sp]
	mov	r1, #100	@ 0x64
	ldr	r0, [pc, #-64]	@ 0x248d8
	str	r2, [sp, #8]
	mov	r2, #1
	bl _a005A44
	subs	r4, r0, #0
	ble _a02494C
	mov	r1, #9
	ubfx	r0, r4, #8, #7
	strb	r0, [sp, #5]
	mov	r0, sp
	strb	r4, [sp, #6]
	bl _a015308
	ldr	r0, [pc, #-996]	@ 0x24564
	strh	r4, [r0, #2]
	b _a024950
	bl _a024480
	sxtb	r0, r4
	add	sp, sp, #16
	pop	{r4, pc}

/* ---- f_02495C @ 0x02495C (4400 B) ---- */
	.section .t02495C,"ax",%progbits
	.global _f02495C
_f02495C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r0, [pc, #-1824]	@ 0x2424c
	sub	sp, sp, #68	@ 0x44
	mov	sl, r1
	ldr	r0, [r0]
	bl _a031DAC
	ldr	r7, [pc, #-4008]	@ 0x239d8
	mov	r6, #0
	str	r6, [sp, #8]
	mov	r8, r6
	str	r0, [sp, #16]
	mov	fp, r6
	ldrb	r0, [r7, #14]
	cmp	r0, #0
	cmpne	r0, #1
	bne _a024A10
	mov	r0, #1
	strb	r0, [r7, #14]
	mov	r5, #0
	strb	r0, [r7, #3]
	strb	r0, [r7, #4]
	ldrb	r0, [r4, #147]	@ 0x93
	ldr	r9, [pc, #1716]	@ 0x25074
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a024B6C
	/* 249C8: @ <UNDEFINED> instruction: 0x201249dc */
	.word 0x201249DC
	andscs	r4, r2, r8, lsl sl
	/* 249D0: mulscs	r2, r8, sl */
	.word 0x20124A98
	andscs	r4, r2, ip, asr #21
	andscs	r4, r2, r4, lsr #22
	ldrb	r0, [sl]
	cmp	r0, #58	@ 0x3a
	bne _a0249F4
	ldrb	r0, [sl, #147]	@ 0x93
	cmp	r0, #0
	beq _a0249F8
	bl _a0248F0
	ldrb	r0, [r4, #150]	@ 0x96
	strb	r0, [r7, #23]
	ldr	r0, [pc, #-1188]	@ 0x24564
	strb	r5, [r0, #4]
	strb	r5, [r7, #16]
	strb	r5, [r7, #13]
	add	sp, sp, #68	@ 0x44
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, r4, #150	@ 0x96
	bl _a034940
	uxth	r6, r0
	ldr	r0, [pc, #-1224]	@ 0x24564
	strh	r6, [r0, #6]
	ldrb	r1, [r4, #152]	@ 0x98
	and	r8, r1, #15
	strb	r8, [r0, #8]
	ldrb	r1, [r4, #153]	@ 0x99
	and	r1, r1, #15
	strb	r1, [r0, #9]
	ldrb	r1, [r4, #154]	@ 0x9a
	lsr	r1, r1, #7
	strb	r1, [r0, #10]
	ldr	r0, [pc, #1568]	@ 0x25078
	ldr	r9, [r9]
	ldr	r0, [r0]
	str	r0, [sp, #20]
	bl _a005C70
	ldrb	r0, [r7, #16]
	cmp	r0, #0
	beq _a024A8C
	mov	r1, #1
	mov	r0, #0
	bl _a024568
	cmp	r0, #0
	beq _a024A10
	strb	r5, [r7, #13]
	strb	r5, [r7, #16]
	ldr	r0, [pc, #-1328]	@ 0x24564
	strb	r5, [r0, #4]
	b _a024B44
	add	r0, r4, #150	@ 0x96
	bl _a034940
	uxth	r6, r0
	ldr	r0, [pc, #-1352]	@ 0x24564
	strh	r6, [r0, #12]
	ldrb	r8, [r4, #152]	@ 0x98
	strb	r8, [r0, #14]
	ldrb	r1, [r4, #153]	@ 0x99
	strb	r1, [r0, #15]
	ldr	r0, [pc, #1460]	@ 0x25078
	ldr	r9, [r9]
	ldr	r0, [r0]
	b _a024B40
	mov	r0, r4
	bl _a024804
	add	r0, r4, #150	@ 0x96
	bl _a034940
	uxth	r6, r0
	ldr	r0, [pc, #-1412]	@ 0x24564
	strh	r6, [r0, #6]
	ldrb	r1, [r4, #152]	@ 0x98
	and	r8, r1, #15
	strb	r8, [r0, #8]
	ldrb	r1, [r4, #153]	@ 0x99
	and	r1, r1, #15
	strb	r1, [r0, #9]
	ldrb	r1, [r4, #154]	@ 0x9a
	lsr	r1, r1, #7
	strb	r1, [r0, #10]
	ldr	r1, [pc, #1380]	@ 0x25078
	ldr	r9, [r9]
	ldr	r1, [r1]
	str	r1, [sp, #20]
	strb	r5, [r7, #16]
	b _a024A90
	ldrb	r0, [r4, #150]	@ 0x96
	and	fp, r0, #1
	ldrb	r0, [r4, #151]	@ 0x97
	strb	r0, [r7, #23]
	ldr	r0, [pc, #1340]	@ 0x25078
	ldr	r9, [r9, fp, lsl #2]
	ldr	r0, [r0, fp, lsl #2]
	str	r0, [sp, #20]
	bl _a004094
	cmp	r0, #0
	beq _a024B78
	ldrb	r0, [r4, #147]	@ 0x93
	ldrb	r1, [sl, #147]	@ 0x93
	cmp	r0, r1
	bne _a024B94
	cmp	r0, #3
	bne _a024D64
	b _a024B94
	strb	r5, [r7, #16]
	add	sp, sp, #68	@ 0x44
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	strb	r5, [r7, #16]
	strb	r5, [r7, #13]
	bl _a005C70
	mvn	r0, #0
	bl _a024480
	add	sp, sp, #68	@ 0x44
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #-2368]	@ 0x2425c
	ldrb	r0, [r0, #1]
	cmp	r0, #0
	bne _a024C10
	mov	r1, #480	@ 0x1e0
	mov	r0, #800	@ 0x320
	mov	r3, #0
	strd	r0, [sp]
	mov	r2, r3
	ldr	r0, [sp, #16]
	movw	r1, #19049	@ 0x4a69
	bl _a034B28
	ldr	r0, [pc, #1200]	@ 0x2507c
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #8484	@ 0x2124
	ldr	r0, [pc, #1184]	@ 0x25080
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	ldr	r0, [pc, #1168]	@ 0x25084
	ldr	r3, [pc, #1168]	@ 0x25088
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #-2480]	@ 0x2425c
	mov	r1, #1
	strb	r1, [r0, #1]
	mov	r1, #18
	mov	r0, #122	@ 0x7a
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #1124]	@ 0x2508c
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	mov	r1, #24
	mov	r0, #68	@ 0x44
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #1092]	@ 0x25090
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	ldrh	r1, [r9, #2]
	mov	r3, #660	@ 0x294
	ldrh	r0, [r9]
	mov	r2, #126	@ 0x7e
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #16]
	bl _a034B28
	ldr	r0, [sp, #16]
	mov	r3, r9
	mov	r2, #660	@ 0x294
	mov	r1, #126	@ 0x7e
	bl _a034DA0
	ldr	r0, [pc, #1024]	@ 0x25094
	ldr	r3, [sp, #20]
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, #660	@ 0x294
	uxth	r2, r1
	add	r0, r0, #126	@ 0x7e
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldrb	r0, [r7, #16]
	cmp	r0, #1
	beq _a024D5C
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #4
	beq _a024D5C
	add	r0, sp, #24
	add	r1, pc, #960	@ 0x3c0
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	str	r5, [sp, #32]
	str	r5, [sp, #36]	@ 0x24
	/* 24CE4: blx	0x538e4 */
	.word 0xFA00BAFE
	ldr	r0, [pc, #948]	@ 0x250a4
	ldr	r0, [r0, #72]	@ 0x48
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	movw	r0, #65535	@ 0xffff
	and	r0, r0, r2, lsl #3
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #920]	@ 0x250a8
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	ldr	r1, [pc, #896]	@ 0x250a4
	mov	r0, #15
	strd	r0, [sp]
	add	r1, sp, #24
	ldr	r0, [pc, #884]	@ 0x250a8
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a0352A4
	ldr	r0, [pc, #868]	@ 0x250ac
	mov	r3, r5
	strh	r5, [sp, #12]
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a02198C
	mov	r0, #1
	str	r0, [sp, #8]
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #4
	cmpne	r0, #2
	bne _a024EC4
	mov	r1, #18
	mov	r0, #122	@ 0x7a
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #768]	@ 0x2508c
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	mov	r1, #24
	mov	r0, #68	@ 0x44
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #736]	@ 0x25090
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	ldrb	r0, [r7, #16]
	orrs	r0, r0, fp
	bne _a024DE4
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #2
	bne _a024E5C
	ldr	r0, [pc, #-2168]	@ 0x24564
	ldrb	r0, [r0, #15]
	cmp	r0, #1
	bne _a024ED8
	ldr	r0, [pc, #672]	@ 0x2508c
	ldr	r3, [pc, #704]	@ 0x250b0
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldrb	r0, [r7, #23]
	cmp	r0, #100	@ 0x64
	bls _a024E10
	mov	r0, #100	@ 0x64
	strb	r0, [r7, #23]
	and	r2, r0, #255	@ 0xff
	add	r1, pc, #664	@ 0x298
	add	r0, sp, #24
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	str	r5, [sp, #32]
	str	r5, [sp, #36]	@ 0x24
	/* 24E2C: blx	0x538e4 */
	.word 0xFA00BAAC
	ldr	r1, [pc, #640]	@ 0x250b8
	mov	r0, #37	@ 0x25
	strb	r0, [sp, #27]
	mov	r0, #17
	strd	r0, [sp]
	add	r1, sp, #24
	ldr	r0, [pc, #576]	@ 0x25090
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a0352A4
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #4
	bne _a024EC4
	mov	r3, #660	@ 0x294
	ldrh	r1, [r9, #2]
	mov	r2, #126	@ 0x7e
	ldrh	r0, [r9]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #16]
	bl _a034B28
	ldr	r0, [sp, #16]
	mov	r3, r9
	mov	r2, #660	@ 0x294
	mov	r1, #126	@ 0x7e
	bl _a034DA0
	ldr	r0, [pc, #496]	@ 0x25094
	ldr	r3, [sp, #20]
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, #660	@ 0x294
	uxth	r2, r1
	add	r0, r0, #126	@ 0x7e
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #1
	cmpne	r0, #2
	cmpne	r0, #3
	bne _a0253F0
	ldr	r0, [sp, #8]
	cmp	r0, #0
	bne _a024F00
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #2
	bne _a024FB4
	ldrb	r0, [r4, #153]	@ 0x99
	ldrb	r1, [sl, #153]	@ 0x99
	cmp	r0, r1
	beq _a0253FC
	ldrb	r0, [r4, #153]	@ 0x99
	cmp	r0, #3
	cmpne	r0, #2
	beq _a024FA8
	ldrb	r0, [sl, #153]	@ 0x99
	cmp	r0, #3
	cmpne	r0, #2
	beq _a024FA8
	mov	sl, #0
	ldr	fp, [pc, #400]	@ 0x250bc
	ldr	r0, [pc, #400]	@ 0x250c0
	add	r1, sl, sl, lsl #2
	add	r9, r0, r1, lsl #1
	ldrh	r1, [r9, #6]
	ldrh	r0, [r9, #4]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r9]
	ldrh	r2, [r9, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	ldr	r0, [pc, #360]	@ 0x250c4
	ldrh	r2, [r9]
	ldrh	r1, [r9, #2]
	ldr	r3, [r0, #4]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #340]	@ 0x250c8
	ldrh	r1, [fp]
	ldr	r3, [r0, sl, lsl #2]
	ldrh	r0, [r9]
	add	r0, r0, r1
	ldrh	r1, [fp, #2]
	uxth	r2, r0
	ldrh	r0, [r9, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034DA0
	add	sl, sl, #1
	cmp	sl, #4
	ble _a024F28
	ldr	r0, [sp, #8]
	cmp	r0, #0
	bne _a024FC4
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #1
	cmpne	r0, #3
	bne _a0253E4
	ldr	r9, [pc, #216]	@ 0x250a4
	sub	sl, r9, #1120	@ 0x460
	ldr	r0, [r9, #72]	@ 0x48
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	rsb	r0, r0, r0, lsl #4
	add	r0, r0, #15
	uxth	r0, r0
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldrh	r3, [sl]
	ldrh	r2, [sl, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	add	r2, sp, #24
	mov	r1, r8
	mov	r0, r6
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	str	r5, [sp, #32]
	str	r5, [sp, #36]	@ 0x24
	bl _a0247C0
	add	r1, sp, #24
	add	r0, sp, #44	@ 0x2c
	/* 25024: blx	0x53fb8 */
	.word 0xFA00BBE3
	mov	fp, #15
	str	r9, [sp, #4]
	str	fp, [sp]
	add	r1, sp, #24
	ldrh	r3, [sl]
	ldrh	r2, [sl, #2]
	ldr	r0, [sp, #16]
	bl _a0352A4
	ldr	r0, [r9, #72]	@ 0x48
	add	sl, sl, #4
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	add	r0, r0, r0, lsl #3
	uxth	r0, r0
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldrh	r3, [sl]
	ldrh	r2, [sl, #2]
	b _a0250CC
	/* 25074: ldrdcs	r0, [r0], r8 */
	.word 0x208007D8
	addcs	r0, r0, r0, ror #15
	addcs	r0, r0, ip, lsr r6
	addcs	r0, r0, r8, lsr r6
	addcs	r0, r0, r0, asr #12
	/* 25088: @ <UNDEFINED> instruction: 0x2016d5d4 */
	.word 0x2016D5D4
	addcs	r0, r0, r8, ror #12
	addcs	r0, r0, ip, ror #12
	addcs	r0, r0, r4, ror #12
	eorscc	r3, sl, r0, lsr r0
	eorscc	r3, r0, r0, lsr sl
	andeq	r0, r0, r0
	addcs	r0, r0, r4, lsr #21
	addcs	r0, r0, ip, asr #12
	addcs	r0, r0, r0, asr r6
	andscs	lr, r6, ip, lsl r0
	rsbeq	r3, r4, r5, lsr #6
	addcs	r3, r0, r4, ror #4
	addcs	r0, r0, r4, asr r6
	andscs	sp, r6, r4, lsl r6
	addcs	r2, r0, ip, asr r6
	/* 250C8: @ <UNDEFINED> instruction: 0x208028b4 */
	.word 0x208028B4
	ldr	r0, [sp, #16]
	bl _a034B28
	add	r2, sp, #24
	mov	r1, r8
	mov	r0, r6
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	str	r5, [sp, #32]
	str	r5, [sp, #36]	@ 0x24
	bl _a0247E0
	str	r9, [sp, #4]
	add	r1, sp, #24
	str	fp, [sp]
	ldrh	r3, [sl]
	ldrh	r2, [sl, #2]
	ldr	r0, [sp, #16]
	bl _a0352A4
	mov	sl, #5
	ldr	r0, [pc, #-92]	@ 0x250c0
	add	r1, sl, sl, lsl #2
	add	r9, r0, r1, lsl #1
	ldrh	r1, [r9, #6]
	ldrh	r0, [r9, #4]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r9]
	ldrh	r2, [r9, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	ldrh	r2, [r9]
	ldrh	r1, [r9, #2]
	ldr	r3, [pc, #2328]	@ 0x25a68
	ldr	r0, [sp, #16]
	bl _a034DA0
	mov	fp, #0
	movw	r1, #33808	@ 0x8410
	mov	r0, #1
	strd	r0, [sp]
	ldr	r0, [pc, #2304]	@ 0x25a6c
	ldrh	r1, [r9]
	add	r0, r0, fp, lsl #2
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r9, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldrh	r0, [r9, #6]
	sub	r0, r0, #2
	uxth	r3, r0
	ldr	r0, [sp, #16]
	bl _a034FA8
	add	fp, fp, #1
	cmp	fp, #2
	blt _a025158
	mov	r1, #15
	ldr	r2, [pc, #-276]	@ 0x250a4
	add	r0, r6, sl
	str	r1, [sp]
	sub	r0, r0, #5
	ldr	r1, [pc, #2216]	@ 0x25a70
	and	r0, r0, #255	@ 0xff
	str	r2, [sp, #4]
	ldrh	r2, [r9]
	ldrh	r3, [r1]
	ldrh	r1, [r1, #2]
	add	r2, r2, r3
	uxth	r3, r2
	ldrh	r2, [r9, #2]
	add	r1, r1, r2
	uxth	r2, r1
	add	r1, r0, r0, lsl #2
	add	r1, r1, r0, lsl #3
	ldr	r0, [pc, #-2340]	@ 0x248d8
	add	fp, r0, r1, lsl #2
	ldr	r0, [sp, #16]
	mov	r1, fp
	bl _a0352A4
	ldr	r1, [pc, #-364]	@ 0x250a4
	mov	r0, #15
	strd	r0, [sp]
	ldr	r0, [pc, #2136]	@ 0x25a74
	ldrh	r1, [r9]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r3, r1
	ldrh	r1, [r9, #2]
	add	r0, r0, r1
	add	r1, fp, #16
	uxth	r2, r0
	ldr	r0, [sp, #16]
	bl _a0352A4
	ldr	r1, [pc, #-424]	@ 0x250a4
	mov	r0, #15
	strd	r0, [sp]
	ldr	r0, [pc, #2080]	@ 0x25a78
	ldrh	r1, [r9]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r3, r1
	ldrh	r1, [r9, #2]
	add	r0, r0, r1
	add	r1, fp, #27
	uxth	r2, r0
	ldr	r0, [sp, #16]
	bl _a0352A4
	ldr	fp, [pc, #-3364]	@ 0x24564
	sub	r1, sl, #5
	ldrb	r0, [fp, #8]
	cmp	r0, r1
	bne _a0252D8
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #1
	bne _a0252D8
	mov	r2, #3
	ldrb	r0, [fp, #10]
	ldrh	r1, [r9, #6]
	str	r2, [sp, #4]
	cmp	r0, #0
	movwne	r0, #65535	@ 0xffff
	movweq	r0, #63872	@ 0xf980
	str	r0, [sp, #8]
	str	r1, [sp]
	ldrh	r3, [r9, #4]
	ldrh	r2, [r9]
	ldrh	r1, [r9, #2]
	ldr	r0, [sp, #16]
	bl _a035760
	add	sl, sl, #1
	cmp	sl, #8
	ble _a025114
	mov	sl, #9
	ldr	r0, [pc, #-560]	@ 0x250c0
	add	r1, sl, sl, lsl #2
	add	r9, r0, r1, lsl #1
	ldrh	r1, [r9, #6]
	ldrh	r0, [r9, #4]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r9]
	ldrh	r2, [r9, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	ldr	r0, [pc, #-600]	@ 0x250c4
	ldrh	r2, [r9]
	ldrh	r1, [r9, #2]
	ldr	r3, [r0, #4]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #-632]	@ 0x250bc
	ldrh	r1, [r9]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r9, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [pc, #1828]	@ 0x25a7c
	add	r0, r0, sl, lsl #2
	ldr	r3, [r0, #-36]	@ 0xffffffdc
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldrb	r0, [fp, #10]
	cmp	r0, #0
	beq _a0253A0
	sub	r1, sl, #9
	ldrb	r0, [fp, #9]
	cmp	r0, r1
	bne _a0253A0
	mov	r1, #3
	ldrh	r0, [r9, #6]
	strd	r0, [sp]
	ldrh	r3, [r9, #4]
	ldrh	r2, [r9]
	ldrh	r1, [r9, #2]
	ldr	r0, [sp, #16]
	bl _a035868
	add	sl, sl, #1
	cmp	sl, #10
	ble _a0252E8
	ldrb	r0, [fp, #10]
	cmp	r0, #0
	bne _a0253E4
	ldrb	r0, [fp, #8]
	cmp	r0, #4
	bne _a0253E4
	mov	r1, #3
	mov	r0, #60	@ 0x3c
	mov	r3, #104	@ 0x68
	strd	r0, [sp]
	mov	r2, #692	@ 0x2b4
	ldr	r0, [sp, #16]
	movw	r1, #418	@ 0x1a2
	bl _a035868
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #2
	beq _a0253FC
	ldrb	r0, [r7, #16]
	cmp	r0, #0
	beq _a0259BC
	mov	sl, #104	@ 0x68
	ldr	r9, [pc, #-3748]	@ 0x24564
	movw	fp, #270	@ 0x10e
	ldrb	r0, [r9, #15]
	strb	r0, [r7, #12]
	ldrb	r1, [r7, #13]
	cmp	r0, r1
	beq _a0257E4
	cmp	r0, #1
	beq _a025454
	cmp	r0, #0
	beq _a025660
	cmp	r0, #3
	beq _a025734
	cmp	r0, #2
	beq _a02577C
	strb	r5, [r7, #16]
	strb	r5, [r9, #4]
	bl _a005C70
	ldrb	r0, [r7, #12]
	strb	r0, [r7, #13]
	b _a0259BC
	ldrb	r0, [r7, #16]
	cmp	r0, #0
	beq _a025570
	bl _a005C64
	cmp	r0, #4
	beq _a025448
	bl _a005C64
	cmp	r0, #8
	beq _a025448
	bl _a005C64
	cmp	r0, #16
	beq _a025448
	bl _a005C64
	cmp	r0, #32
	beq _a025448
	mov	r1, #1
	mov	r0, #0
	bl _a024568
	cmp	r0, #0
	beq _a024A10
	mov	r0, #60	@ 0x3c
	str	r0, [sp, #4]
	movw	r3, #270	@ 0x10e
	ldr	r0, [sp, #16]
	mov	r2, #126	@ 0x7e
	movw	r1, #2081	@ 0x821
	str	sl, [sp]
	bl _a034B28
	ldr	r0, [pc, #-1032]	@ 0x250c4
	movw	r2, #270	@ 0x10e
	mov	r1, #126	@ 0x7e
	ldr	r3, [r0, #4]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #-1064]	@ 0x250bc
	ldr	r3, [pc, #1432]	@ 0x25a80
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, fp
	uxth	r2, r1
	add	r0, r0, #126	@ 0x7e
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034DA0
	mov	r1, #18
	mov	r0, #122	@ 0x7a
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #-1168]	@ 0x2508c
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	mov	r1, #24
	mov	r0, #68	@ 0x44
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #-1200]	@ 0x25090
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	strb	r5, [r7, #16]
	mov	r0, #2
	strb	r0, [r4, #147]	@ 0x93
	mov	r0, r4
	strb	r5, [r4, #153]	@ 0x99
	strb	r5, [r7, #12]
	strb	r5, [r7, #13]
	bl _a0152F8
	b _a025448
	add	r2, sp, #40	@ 0x28
	mov	r1, r8
	mov	r0, r6
	bl _a02479C
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r0, #0
	bne _a025798
	mov	r1, #1
	mov	r0, r1
	bl _a024568
	cmp	r0, #0
	beq _a024A10
	add	r1, sp, #24
	add	r0, sp, #12
	strh	r5, [sp, #12]
	bl _a0060C0
	ldrh	r0, [sp, #12]
	cmp	r0, #0
	beq _a025630
	bl _a005FC0
	mov	r0, #60	@ 0x3c
	movw	r3, #270	@ 0x10e
	str	r0, [sp, #4]
	mov	r2, #126	@ 0x7e
	ldr	r0, [sp, #16]
	movw	r1, #2081	@ 0x821
	str	sl, [sp]
	bl _a034B28
	ldr	r0, [pc, #-1316]	@ 0x250c4
	movw	r2, #270	@ 0x10e
	mov	r1, #126	@ 0x7e
	ldr	r3, [r0, #4]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #-1348]	@ 0x250bc
	ldr	r3, [pc, #1152]	@ 0x25a84
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, fp
	uxth	r2, r1
	add	r0, r0, #126	@ 0x7e
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034DA0
	mov	r0, #1
	strb	r0, [r9, #4]
	strb	r0, [r7, #16]
	b _a025448
	add	r2, sp, #24
	mov	r1, r8
	mov	r0, r6
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	str	r5, [sp, #32]
	str	r5, [sp, #36]	@ 0x24
	bl _a0247C0
	mov	r1, #1
	add	r0, sp, #24
	bl _a005F50
	b _a0255C0
	mov	r1, #1
	mov	r0, #0
	bl _a024568
	cmp	r0, #0
	beq _a024A10
	ldrb	r0, [r7, #16]
	cmp	r0, #0
	beq _a025448
	bl _a006000
	mov	r0, #60	@ 0x3c
	movw	r3, #270	@ 0x10e
	str	r0, [sp, #4]
	mov	r2, #126	@ 0x7e
	ldr	r0, [sp, #16]
	movw	r1, #2081	@ 0x821
	str	sl, [sp]
	bl _a034B28
	ldr	r0, [pc, #-1512]	@ 0x250c4
	movw	r2, #270	@ 0x10e
	mov	r1, #126	@ 0x7e
	ldr	r3, [r0, #4]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #-1544]	@ 0x250bc
	ldr	r3, [pc, #952]	@ 0x25a80
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, fp
	uxth	r2, r1
	add	r0, r0, #126	@ 0x7e
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034DA0
	mov	r1, #18
	mov	r0, #122	@ 0x7a
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #-1648]	@ 0x2508c
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	mov	r1, #24
	mov	r0, #68	@ 0x44
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #-1680]	@ 0x25090
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	strb	r5, [r7, #16]
	b _a025448
	add	r2, sp, #40	@ 0x28
	mov	r1, r8
	mov	r0, r6
	bl _a02479C
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r0, #0
	bne _a025798
	mov	r1, #1
	mov	r0, r1
	bl _a024568
	cmp	r0, #0
	beq _a024A10
	bl _a006040
	mov	r0, #1
	strb	r0, [r4, #153]	@ 0x99
	mov	r0, r4
	bl _a0152F8
	b _a025448
	add	r2, sp, #40	@ 0x28
	mov	r1, r8
	mov	r0, r6
	bl _a02479C
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r0, #0
	beq _a0257B8
	mvn	r0, #6
	bl _a024480
	strb	r5, [r9, #4]
	strb	r5, [r7, #16]
	strb	r5, [r7, #13]
	bl _a005C70
	add	sp, sp, #68	@ 0x44
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r1, #1
	mov	r0, r1
	bl _a024568
	cmp	r0, #0
	beq _a024A10
	bl _a006080
	mov	r0, #1
	strb	r0, [r4, #153]	@ 0x99
	mov	r0, r4
	bl _a0152F8
	b _a025448
	cmp	r0, #1
	beq _a0257FC
	cmp	r0, #3
	cmpne	r0, #2
	beq _a025918
	b _a0259BC
	ldrb	r0, [r7, #16]
	cmp	r0, #1
	bne _a0259BC
	bl _a005C64
	cmp	r0, #4
	beq _a0259BC
	bl _a005C64
	cmp	r0, #8
	beq _a0259BC
	bl _a005C64
	cmp	r0, #16
	beq _a0259BC
	bl _a005C64
	cmp	r0, #32
	beq _a0259BC
	mov	r1, #1
	mov	r0, #0
	bl _a024568
	cmp	r0, #0
	beq _a024A10
	mov	r0, #60	@ 0x3c
	str	r0, [sp, #4]
	movw	r3, #270	@ 0x10e
	ldr	r0, [sp, #16]
	mov	r2, #126	@ 0x7e
	movw	r1, #2081	@ 0x821
	str	sl, [sp]
	bl _a034B28
	ldr	r0, [pc, #-1968]	@ 0x250c4
	movw	r2, #270	@ 0x10e
	mov	r1, #126	@ 0x7e
	ldr	r3, [r0, #4]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #-2000]	@ 0x250bc
	ldr	r3, [pc, #496]	@ 0x25a80
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, fp
	uxth	r2, r1
	add	r0, r0, #126	@ 0x7e
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034DA0
	mov	r1, #18
	mov	r0, #122	@ 0x7a
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #-2104]	@ 0x2508c
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	mov	r1, #24
	mov	r0, #68	@ 0x44
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #-2136]	@ 0x25090
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	strb	r5, [r7, #16]
	mov	r0, #2
	strb	r0, [r4, #147]	@ 0x93
	mov	r0, r4
	strb	r5, [r4, #153]	@ 0x99
	strb	r5, [r7, #12]
	strb	r5, [r7, #13]
	bl _a0152F8
	b _a0259BC
	ldrb	r0, [r7, #16]
	cmp	r0, #1
	bne _a0259BC
	bl _a005C64
	cmp	r0, #0
	bne _a0259BC
	mov	r1, #1
	mov	r0, #0
	bl _a024568
	cmp	r0, #0
	beq _a024A10
	mov	r0, #60	@ 0x3c
	str	r0, [sp, #4]
	movw	r3, #270	@ 0x10e
	ldr	r0, [sp, #16]
	mov	r2, #126	@ 0x7e
	movw	r1, #2081	@ 0x821
	str	sl, [sp]
	bl _a034B28
	ldr	r0, [pc, #-2216]	@ 0x250c4
	movw	r2, #270	@ 0x10e
	mov	r1, #126	@ 0x7e
	ldr	r3, [r0, #4]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #-2248]	@ 0x250bc
	ldr	r3, [pc, #248]	@ 0x25a80
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, fp
	uxth	r2, r1
	add	r0, r0, #126	@ 0x7e
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034DA0
	strb	r5, [r7, #16]
	mov	r0, r4
	strb	r5, [r4, #153]	@ 0x99
	strb	r5, [r7, #12]
	strb	r5, [r7, #13]
	bl _a0152F8
	ldr	r6, [pc, #196]	@ 0x25a88
	ldrb	r0, [r6, #4]
	cmp	r0, #0
	beq _a024A10
	add	r1, sp, #24
	add	r0, sp, #12
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	str	r5, [sp, #32]
	str	r5, [sp, #36]	@ 0x24
	bl _a0060C0
	ldr	r7, [pc, #-2380]	@ 0x250a4
	ldr	r4, [pc, #-2380]	@ 0x250a8
	ldr	r0, [r7, #72]	@ 0x48
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	movw	r0, #65535	@ 0xffff
	and	r0, r0, r2, lsl #3
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	ldr	r0, [sp, #16]
	bl _a034B28
	mov	r0, #15
	str	r7, [sp, #4]
	str	r0, [sp]
	add	r1, sp, #24
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	ldr	r0, [sp, #16]
	bl _a0352A4
	add	r0, r4, #4
	ldrh	r3, [sp, #12]
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #16]
	bl _a02198C
	ldrh	r0, [sp, #12]
	cmp	r0, #100	@ 0x64
	strbeq	r5, [r6, #4]
	add	sp, sp, #68	@ 0x44
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	andscs	sp, r6, r4, ror #11
	/* 25A6C: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208007D0
	addcs	r0, r0, r8, asr r6
	addcs	r0, r0, ip, asr r6
	addcs	r0, r0, r0, ror #12
	addcs	r0, r0, r8, ror #15
	andscs	sp, r6, r4, lsl #12
	/* 25A84: @ <UNDEFINED> instruction: 0x2016d5f4 */
	.word 0x2016D5F4
	addscs	sp, r5, r8, asr #4

/* ---- f_025A8C @ 0x025A8C (236 B) ---- */
	.section .t025A8C,"ax",%progbits
	.global _f025A8C
_f025A8C:
	push	{r4, r5, r6, r7, lr}
	mov	r5, #0
	ldr	r7, [pc, #2936]	@ 0x26614
	sub	sp, sp, #28
	ldr	r6, [pc, #2932]	@ 0x26618
	mov	r4, r5
	ldrb	r1, [r7]
	ldrb	r0, [r6, #20]
	cmp	r1, #112	@ 0x70
	cmpeq	r0, #58	@ 0x3a
	bne _a025AD0
	ldrb	r0, [r6, #16]
	cmp	r0, #0
	beq _a025AD0
	bl _a004094
	cmp	r0, #0
	beq _a025AEC
	ldrb	r0, [r6, #14]
	cmp	r0, #1
	beq _a025B04
	bl _a005C64
	cmp	r0, #8
	beq _a025AF8
	b _a025B68
	mov	r0, #1
	strb	r0, [r6, #14]
	b _a025B58
	strb	r4, [r6, #16]
	bl _a005C70
	b _a025B68
	ldrb	r0, [r7]
	cmp	r0, #58	@ 0x3a
	bne _a025B68
	bl _a004094
	cmp	r0, #0
	beq _a025B58
	ldr	r0, [pc, #-156]	@ 0x25a88
	ldrb	r1, [r0, #15]
	cmp	r1, #1
	cmpne	r1, #3
	cmpne	r1, #2
	moveq	r5, #1
	beq _a025B68
	add	r1, sp, #8
	mov	r0, sp
	strh	r4, [sp]
	bl _a0060C0
	ldrh	r0, [sp]
	cmp	r0, #100	@ 0x64
	/* 25B50: bleq	0x5c70 */
	.word 0x0BFF8046
	b _a025B68
	strb	r4, [r6, #16]
	bl _a005C70
	mvn	r0, #0
	bl _a024480
	add	sp, sp, #28
	mov	r0, r5
	pop	{r4, r5, r6, r7, pc}
	bx	lr

/* ---- f_025B78 @ 0x025B78 (244 B) ---- */
	.section .t025B78,"ax",%progbits
	.global _f025B78
_f025B78:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldr	r0, [pc, #2708]	@ 0x2661c
	sub	sp, sp, #56	@ 0x38
	ldr	r0, [r0]
	bl _a031DAC
	mov	sl, r0
	mov	r0, #5
	bl _a032D2C
	mov	r1, #480	@ 0x1e0
	mov	r0, #800	@ 0x320
	mov	r3, #0
	strd	r0, [sp]
	mov	r2, r3
	mov	r1, r3
	mov	r0, sl
	bl _a034B28
	mov	r0, r4
	/* 25BC0: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r0, [pc, #2644]	@ 0x26620
	ldr	r3, [pc, #2644]	@ 0x26624
	add	r0, r0, r4, lsl #2
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	mov	r0, sl
	bl _a034DA0
	ldr	r6, [pc, #2624]	@ 0x26628
	mov	r5, #0
	mov	r4, r5
	mov	r8, #15
	movw	r9, #375	@ 0x177
	add	r7, r6, #588	@ 0x24c
	str	r4, [sp, #8]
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
	ldr	r1, [r6, r5, lsl #2]
	/* 25C30: blx	0x53fb8 */
	.word 0xFA00B8E0
	add	r0, r5, r5, lsl #2
	mov	r3, #400	@ 0x190
	add	r1, sp, #8
	str	r7, [sp, #4]
	add	r2, r9, r0, lsl #2
	mov	r0, sl
	str	r8, [sp]
	bl _a0354C0
	add	r0, r5, #1
	and	r5, r0, #255	@ 0xff
	cmp	r5, #4
	bcc _a025BF8
	add	sp, sp, #56	@ 0x38
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_025C6C @ 0x025C6C (136 B) ---- */
	.section .t025C6C,"ax",%progbits
	.global _f025C6C
_f025C6C:
	push	{r4, r5, lr}
	mov	r4, r0
	ldr	r0, [pc, #2464]	@ 0x2661c
	sub	sp, sp, #12
	ldr	r0, [r0]
	bl _a031DAC
	mov	r5, r0
	mov	r0, #5
	bl _a032D2C
	ldrb	r0, [r4, #1]
	mov	r2, #480	@ 0x1e0
	mov	r1, #800	@ 0x320
	cmp	r0, #0
	beq _a025CD0
	cmp	r0, #1
	bne _a025CC8
	mov	r3, #0
	str	r1, [sp]
	movw	r1, #65535	@ 0xffff
	str	r2, [sp, #4]
	mov	r2, r3
	mov	r0, r5
	bl _a034B28
	add	sp, sp, #12
	pop	{r4, r5, pc}
	mov	r3, #0
	str	r1, [sp]
	str	r2, [sp, #4]
	mov	r2, r3
	mov	r1, r3
	mov	r0, r5
	bl _a034B28
	add	sp, sp, #12
	pop	{r4, r5, pc}

/* ---- f_025CF4 @ 0x025CF4 (12 B) ---- */
	.section .t025CF4,"ax",%progbits
	.global _f025CF4
_f025CF4:
	ldr	r1, [pc, #2332]	@ 0x26618
	strb	r0, [r1]
	bx	lr

/* ---- f_025D00 @ 0x025D00 (116 B) ---- */
	.section .t025D00,"ax",%progbits
	.global _f025D00
_f025D00:
	push	{r4, r5, r6, lr}
	cmp	r0, #1
	ldr	r4, [pc, #2312]	@ 0x26618
	mov	r1, r0
	beq _a025D44
	cmp	r1, #0
	mov	r5, #0
	add	r0, r4, #0
	ldr	r0, [r0, #904]	@ 0x388
	beq _a025D60
	cmp	r0, #0
	beq _a025D70
	str	r5, [r4, #904]	@ 0x388
	bl _a032ADC
	pop	{r4, r5, r6, lr}
	mov	r0, #0
	b _a025CF4
	mov	r0, #1
	bl _a025CF4
	mvn	r0, #0
	bl _a0126F0
	str	r0, [r4, #904]	@ 0x388
	pop	{r4, r5, r6, lr}
	b _a033238
	cmp	r0, #0
	beq _a025D70
	bl _a033264
	b _a025D30
	pop	{r4, r5, r6, pc}

/* ---- f_025D74 @ 0x025D74 (552 B) ---- */
	.section .t025D74,"ax",%progbits
	.global _f025D74
_f025D74:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #32
	mov	r0, #0
	mov	r1, #800	@ 0x320
	mov	r3, sp
	strh	r0, [sp, #28]
	mov	r2, #1
	strh	r1, [sp, #30]
	mov	r1, #480	@ 0x1e0
	strh	r0, [sp, #24]
	strh	r0, [sp, #12]
	strh	r1, [sp, #26]
	add	r1, sp, #24
	strb	r0, [sp, #14]
	str	r1, [sp]
	mov	r1, #255	@ 0xff
	strb	r1, [sp, #15]
	add	r1, sp, #12
	strb	r0, [sp, #16]
	str	r1, [sp, #4]
	mov	r1, #5
	str	r0, [sp, #8]
	bl _a032B14
	mov	r2, #1
	mov	r3, sp
	mov	r1, #5
	mov	r0, r2
	bl _a032B14
	ldrb	r0, [r4, #1]
	cmp	r0, #65	@ 0x41
	beq _a025E64
	bgt _a025E28
	cmp	r0, #9
	ldrcc	pc, [pc, r0, lsl #2]
	b _a025E5C
	andscs	r5, r2, ip, asr lr
	andscs	r5, r2, r4, asr lr
	andscs	r5, r2, r4, asr lr
	andscs	r5, r2, r4, asr lr
	andscs	r5, r2, r4, asr lr
	andscs	r5, r2, r8, lsl pc
	andscs	r5, r2, ip, asr lr
	andscs	r5, r2, r8, lsr pc
	andscs	r5, r2, r8, asr pc
	sub	r0, r0, #66	@ 0x42
	cmp	r0, #7
	ldrcc	pc, [pc, r0, lsl #2]
	b _a025E5C
	andscs	r5, r2, r8, lsr #29
	andscs	r5, r2, r4, ror #28
	andscs	r5, r2, r8, lsr #29
	andscs	r5, r2, r8, lsr #30
	andscs	r5, r2, ip, asr lr
	andscs	r5, r2, r8, asr #30
	andscs	r5, r2, r8, ror #30
	mov	r0, r4
	bl _a033E34
	add	sp, sp, #32
	pop	{r4, pc}
	ldrb	r0, [r4, #2]
	cmp	r0, #1
	beq _a025E98
	cmp	r0, #16
	bne _a025E5C
	mov	r0, r4
	bl _a033E4C
	cmp	r0, #0
	beq _a025E5C
	mov	r0, r4
	bl _a033E58
	add	sp, sp, #32
	pop	{r4, pc}
	mov	r0, r4
	bl _a033E40
	add	sp, sp, #32
	pop	{r4, pc}
	ldrb	r1, [r4, #2]
	cmp	r1, #3
	beq _a025EF8
	bgt _a025ED8
	cmp	r1, #1
	beq _a025E98
	cmp	r1, #2
	bne _a025E5C
	mov	r0, r4
	bl _a033E64
	add	sp, sp, #32
	pop	{r4, pc}
	cmp	r1, #4
	beq _a025F08
	cmp	r1, #16
	bne _a025E5C
	mov	r0, r4
	bl _a033E88
	add	sp, sp, #32
	pop	{r4, pc}
	mov	r0, r4
	bl _a033E70
	add	sp, sp, #32
	pop	{r4, pc}
	mov	r0, r4
	bl _a033E7C
	add	sp, sp, #32
	pop	{r4, pc}
	mov	r0, r4
	bl _a033E94
	add	sp, sp, #32
	pop	{r4, pc}
	mov	r0, r4
	bl _a033EA0
	add	sp, sp, #32
	pop	{r4, pc}
	mov	r0, r4
	bl _a031978
	add	sp, sp, #32
	pop	{r4, pc}
	mov	r0, r4
	bl _a031988
	add	sp, sp, #32
	pop	{r4, pc}
	mov	r0, r4
	bl _a033EAC
	add	sp, sp, #32
	pop	{r4, pc}
	ldrb	r0, [r4, #2]
	cmp	r0, #1
	beq _a025F8C
	cmp	r0, #16
	bne _a025E5C
	mov	r0, r4
	bl _a033EC4
	add	sp, sp, #32
	pop	{r4, pc}
	mov	r0, r4
	bl _a033EB8
	add	sp, sp, #32
	pop	{r4, pc}

/* ---- f_025F9C @ 0x025F9C (248 B) ---- */
	.section .t025F9C,"ax",%progbits
	.global _f025F9C
_f025F9C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r3
	ldr	r5, [pc, #1664]	@ 0x2662c
	sub	sp, sp, #12
	movw	r9, #63872	@ 0xf980
	mov	r8, #2
	str	r8, [sp]
	mov	fp, r0
	str	r9, [sp, #4]
	add	sl, r1, #1
	ldr	r0, [r5, r4, lsl #2]
	mov	r7, r1
	uxth	r1, sl
	ldrh	r0, [r0, #2]
	mov	r6, r2
	sub	r0, r0, #2
	uxth	r3, r0
	mov	r0, fp
	bl _a034FA8
	str	r8, [sp]
	str	r9, [sp, #4]
	ldr	r0, [r5, r4, lsl #2]
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	sub	r1, r1, #2
	uxth	r3, r1
	sub	r1, r6, #2
	add	r0, r0, r1
	uxth	r1, sl
	uxth	r2, r0
	mov	r0, fp
	bl _a034FA8
	str	r8, [sp]
	add	sl, r6, #1
	str	r9, [sp, #4]
	mov	r1, r7
	ldr	r0, [r5, r4, lsl #2]
	uxth	r2, sl
	ldrh	r0, [r0]
	sub	r0, r0, #2
	uxth	r3, r0
	mov	r0, fp
	bl _a034F74
	strd	r8, [sp]
	ldr	r0, [r5, r4, lsl #2]
	uxth	r2, sl
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	sub	r1, r1, #2
	uxth	r3, r1
	sub	r1, r7, #2
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, fp
	bl _a034F74
	ldr	r3, [r5, r4, lsl #2]
	add	sp, sp, #12
	mov	r2, r6
	mov	r1, r7
	mov	r0, fp
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a034DA0

/* ---- f_026094 @ 0x026094 (324 B) ---- */
	.section .t026094,"ax",%progbits
	.global _f026094
_f026094:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r3
	ldr	r8, [pc, #-4064]	@ 0x250c4
	mov	r6, r1
	sub	sp, sp, #12
	mov	r5, r2
	ldr	r0, [r8, r4, lsl #2]
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	sub	r1, r1, #4
	sub	r0, r0, #4
	uxth	r1, r1
	uxth	r0, r0
	strd	r0, [sp]
	add	r0, r2, #2
	movw	r1, #19049	@ 0x4a69
	uxth	r3, r0
	add	r0, r6, #2
	uxth	r2, r0
	ldr	r0, [sp, #12]
	bl _a034B28
	movw	sl, #2081	@ 0x821
	mov	r9, #2
	str	r9, [sp]
	add	r7, r6, #1
	str	sl, [sp, #4]
	mov	r2, r5
	ldr	r0, [r8, r4, lsl #2]
	uxth	r1, r7
	ldrh	r0, [r0, #2]
	sub	r0, r0, #2
	uxth	r3, r0
	ldr	r0, [sp, #12]
	bl _a034FA8
	add	fp, r8, #20
	str	r9, [sp]
	str	sl, [sp, #4]
	sub	r1, r5, #2
	ldr	r0, [fp, r4, lsl #2]
	ldrh	r0, [r0, #2]
	sub	r0, r0, #2
	uxth	r3, r0
	ldr	r0, [r8, r4, lsl #2]
	ldrh	r0, [r0]
	add	r0, r0, r1
	uxth	r1, r7
	uxth	r2, r0
	ldr	r0, [sp, #12]
	bl _a034FA8
	str	r9, [sp]
	add	r7, r5, #1
	str	sl, [sp, #4]
	mov	r1, r6
	ldr	r0, [r8, r4, lsl #2]
	uxth	r2, r7
	ldrh	r0, [r0]
	sub	r0, r0, #2
	uxth	r3, r0
	ldr	r0, [sp, #12]
	bl _a034F74
	str	r9, [sp]
	sub	r1, r6, #2
	str	sl, [sp, #4]
	ldr	r0, [fp, r4, lsl #2]
	uxth	r2, r7
	ldrh	r0, [r0]
	sub	r0, r0, #2
	uxth	r3, r0
	ldr	r0, [r8, r4, lsl #2]
	ldrh	r0, [r0, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034F74
	ldr	r3, [r8, r4, lsl #2]
	mov	r2, r5
	ldr	r0, [sp, #12]
	add	sp, sp, #28
	mov	r1, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a034DA0

/* ---- f_0261D8 @ 0x0261D8 (1152 B) ---- */
	.section .t0261D8,"ax",%progbits
	.global _f0261D8
_f0261D8:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	ldr	r0, [pc, #1076]	@ 0x2661c
	sub	sp, sp, #44	@ 0x2c
	mov	r4, r2
	mov	r8, r1
	ldr	r5, [sp, #96]	@ 0x60
	ldr	r9, [sp, #100]	@ 0x64
	ldr	fp, [sp, #104]	@ 0x68
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #36]	@ 0x24
	mov	r0, #0
	cmp	r4, #3
	mov	r7, r0
	str	r0, [sp, #40]	@ 0x28
	bcc _a026230
	ldr	r0, [pc, #1036]	@ 0x26630
	ldr	sl, [r0, r8, lsl #2]
	mov	r0, #1
	str	r0, [sp, #40]	@ 0x28
	b _a026238
	ldr	r0, [pc, #1020]	@ 0x26634
	ldr	sl, [r0, r8, lsl #2]
	ldrh	r0, [sl, #2]
	add	r1, r0, r9
	cmp	r1, #480	@ 0x1e0
	bhi _a026478
	ldrh	r1, [sl]
	add	r2, r1, r5
	cmp	r2, #800	@ 0x320
	bhi _a026478
	cmp	r6, #0
	beq _a026384
	str	r0, [sp, #4]
	ldr	r0, [sp, #36]	@ 0x24
	mov	r2, #2
	str	r2, [sp, #8]
	mov	r3, r5
	str	r1, [sp]
	mov	r2, r9
	movw	r1, #63872	@ 0xf980
	bl _a034C0C
	ldrh	r0, [sl, #2]
	ldrh	r1, [sl]
	sub	r0, r0, #4
	uxth	r0, r0
	sub	r1, r1, #4
	uxth	r1, r1
	str	r0, [sp, #4]
	add	r0, r5, #2
	uxth	r3, r0
	add	r0, r9, #2
	str	r1, [sp]
	movw	r1, #2081	@ 0x821
	uxth	r2, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a034B28
	ldr	r0, [pc, #880]	@ 0x26638
	mov	r6, #0
	ldrb	r1, [r0, r8]
	cmp	r1, #0
	ble _a026384
	cmp	r8, #3
	beq _a026480
	cmp	r8, #1
	beq _a026518
	mov	r7, #0
	str	r7, [sp, #12]
	cmp	r8, #0
	mov	r0, r7
	str	r7, [sp, #16]
	str	r7, [sp, #20]
	str	r7, [sp, #24]
	str	r7, [sp, #28]
	str	r7, [sp, #32]
	beq _a0265B4
	add	r0, r6, r6, lsl #1
	mov	r2, #22
	add	r0, r0, r6, lsl #3
	add	r1, fp, r0, lsl #1
	add	r0, sp, #12
	bl _a05405C
	add	r0, sp, #12
	bl _a0349BC
	ldr	r1, [pc, #776]	@ 0x2663c
	add	r2, r6, r6, lsl #2
	add	r2, r9, r2, lsl #3
	ldr	r1, [r1, r8, lsl #2]
	ldr	r0, [r1, #72]	@ 0x48
	ldrh	r0, [r0]
	strd	r0, [sp]
	ldr	r0, [pc, #752]	@ 0x26640
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	add	r1, r1, r2
	add	r0, r0, r5
	uxth	r2, r1
	uxth	r3, r0
	ldr	r0, [sp, #36]	@ 0x24
	add	r1, sp, #12
	bl _a0354C0
	ldr	r0, [pc, #704]	@ 0x26638
	add	r6, r6, #1
	ldrb	r0, [r0, r8]
	cmp	r0, r6
	bgt _a0262D4
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r0, #0
	bne _a026478
	mov	r6, #0
	ldrh	r0, [sl, #2]
	ldr	r2, [pc, #680]	@ 0x26648
	add	r0, r0, r9
	ldr	r9, [pc, #668]	@ 0x26644
	ldrb	r1, [r9, r4]
	ldr	r1, [r2, r1, lsl #2]
	ldrh	r1, [r1, #2]
	sub	r0, r0, r1
	sub	r0, r0, #20
	uxth	sl, r0
	sub	r0, r9, #4
	ldrb	r1, [r0, r4]
	cmp	r1, #0
	bls _a026478
	add	r1, r2, #100	@ 0x64
	ldr	r2, [pc, #628]	@ 0x2664c
	add	r1, r1, r4, lsl #3
	str	r1, [sp]
	sub	r1, r2, #32
	add	r7, r2, r4, lsl #2
	add	fp, r1, r4, lsl #3
	mov	r1, sl
	add	r8, fp, r6, lsl #2
	ldrb	r3, [r9, r4]
	ldrh	r0, [r8]
	add	r0, r0, r5
	uxth	r2, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a026094
	ldr	r0, [sp]
	ldrh	r1, [r7]
	ldr	r3, [r0, r6, lsl #2]
	ldrh	r0, [r8]
	add	r0, r0, r1
	add	r0, r0, r5
	uxth	r2, r0
	ldrh	r0, [r7, #2]
	add	r0, r0, sl
	uxth	r1, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a034DA0
	ldr	r0, [sp, #56]	@ 0x38
	cmp	r6, r0
	bne _a026460
	mov	r1, sl
	ldrh	r0, [r8]
	ldrb	r3, [r9, r4]
	add	r0, r0, r5
	uxth	r2, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a025F9C
	add	r0, r6, #1
	and	r6, r0, #255	@ 0xff
	ldr	r0, [pc, #480]	@ 0x26650
	ldrb	r0, [r0, r4]
	cmp	r0, r6
	bhi _a0263E8
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r4, #3
	movcs	r7, #2
	bcs _a026498
	cmp	r4, #0
	cmpne	r4, #1
	moveq	r7, #0
	mov	r0, #0
	str	r0, [sp, #12]
	mov	r2, #22
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	str	r0, [sp, #24]
	str	r0, [sp, #28]
	str	r0, [sp, #32]
	add	r0, r6, r6, lsl #1
	add	r0, r0, r6, lsl #3
	add	r1, fp, r0, lsl #1
	add	r0, sp, #12
	bl _a05405C
	add	r0, sp, #12
	bl _a0349BC
	ldr	r1, [pc, #352]	@ 0x2663c
	ldr	r1, [r1, #12]
	ldr	r0, [r1, #72]	@ 0x48
	ldrh	r0, [r0]
	strd	r0, [sp]
	ldr	r0, [pc, #336]	@ 0x26640
	add	r0, r0, r7, lsl #2
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r5
	add	r0, r0, r9
	uxth	r3, r1
	uxth	r2, r0
	ldr	r0, [sp, #36]	@ 0x24
	add	r1, sp, #12
	bl _a0354C0
	b _a026370
	cmp	r4, #3
	movcs	r7, #1
	bcs _a02652C
	cmp	r4, #1
	moveq	r7, #0
	mov	r0, #0
	str	r0, [sp, #12]
	mov	r2, #22
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	str	r0, [sp, #24]
	str	r0, [sp, #28]
	str	r0, [sp, #32]
	add	r0, r6, r6, lsl #1
	add	r0, r0, r6, lsl #3
	add	r1, fp, r0, lsl #1
	add	r0, sp, #12
	bl _a05405C
	add	r0, sp, #12
	bl _a0349BC
	ldr	r1, [pc, #204]	@ 0x2663c
	add	r2, r6, r6, lsl #2
	add	r2, r9, r2, lsl #3
	ldr	r1, [r1, #4]
	ldr	r0, [r1, #72]	@ 0x48
	ldrh	r0, [r0]
	strd	r0, [sp]
	ldr	r0, [pc, #180]	@ 0x26640
	add	r0, r0, r7, lsl #2
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	add	r1, r1, r2
	add	r0, r0, r5
	uxth	r2, r1
	uxth	r3, r0
	ldr	r0, [sp, #36]	@ 0x24
	add	r1, sp, #12
	bl _a0354C0
	b _a026370
	mov	r2, #22
	add	r1, pc, #148	@ 0x94
	add	r0, sp, #12
	bl _a0541EC
	add	r0, sp, #12
	bl _a0349BC
	ldr	r1, [pc, #104]	@ 0x2663c
	add	r2, r6, r6, lsl #2
	add	r2, r9, r2, lsl #3
	ldr	r1, [r1]
	ldr	r0, [r1, #72]	@ 0x48
	ldrh	r0, [r0]
	strd	r0, [sp]
	ldr	r0, [pc, #80]	@ 0x26640
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	add	r1, r1, r2
	add	r0, r0, r5
	uxth	r2, r1
	uxth	r3, r0
	ldr	r0, [sp, #36]	@ 0x24
	add	r1, sp, #12
	bl _a0354C0
	b _a026370
	addscs	ip, r5, r2, ror #22
	addcs	r0, r0, ip, lsl #8
	addcs	r4, r3, ip, lsr #24
	andscs	ip, r6, ip, lsr #16
	andscs	ip, r6, ip, lsl r8
	addcs	r0, r0, r8, asr r8
	addcs	r2, r0, r0, ror r6
	addcs	r2, r0, r0, lsr #13
	umullcs	r2, r0, r0, r6
	andscs	ip, r6, ip, ror #7
	/* 2663C: @ <UNDEFINED> instruction: 0x208026b0 */
	.word 0x208026B0
	andscs	sp, r6, r8, lsr #1
	/* 26644: ldrdcs	r0, [r0], r4 */
	.word 0x208005D4
	addcs	r2, r0, ip, asr r6
	ldrsbcs	sp, [r6], -r4
	/* 26650: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208005D0
	eorseq	r4, pc, pc, asr #22

/* ---- f_026658 @ 0x026658 (108 B) ---- */
	.section .t026658,"ax",%progbits
	.global _f026658
_f026658:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldrb	r6, [r0, #147]	@ 0x93
	sub	sp, sp, #12
	ldrb	r5, [r4, #148]	@ 0x94
	mov	r8, r1
	ldrb	r9, [r4, #149]	@ 0x95
	cmp	r6, #4
	movcs	r6, #3
	add	r0, r4, #151	@ 0x97
	cmp	r5, #4
	movcs	r5, #3
	bl _a034940
	uxth	r7, r0
	add	r0, r4, #153	@ 0x99
	bl _a034940
	uxth	r0, r0
	add	r1, r4, #155	@ 0x9b
	str	r7, [sp]
	mov	r3, r9
	mov	r2, r5
	strd	r0, [sp, #4]
	mov	r1, r6
	mov	r0, r8
	bl _a0261D8
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_0266C4 @ 0x0266C4 (676 B) ---- */
	.section .t0266C4,"ax",%progbits
	.global _f0266C4
_f0266C4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldr	r0, [pc, #-184]	@ 0x2661c
	sub	sp, sp, #84	@ 0x54
	mov	sl, r2
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	ldr	r7, [pc, #-212]	@ 0x26618
	cmp	sl, #0
	mov	r8, #0
	mov	r9, #800	@ 0x320
	str	r0, [sp, #36]	@ 0x24
	beq _a0267CC
	strh	r8, [sp, #68]	@ 0x44
	add	r3, sp, #40	@ 0x28
	ldrh	r0, [r7, #24]
	mov	r2, #1
	strh	r8, [sp, #52]	@ 0x34
	mov	r1, #5
	strb	r8, [sp, #54]	@ 0x36
	strh	r0, [sp, #64]	@ 0x40
	rsb	r0, r0, #480	@ 0x1e0
	strh	r0, [sp, #66]	@ 0x42
	add	r0, sp, #64	@ 0x40
	str	r0, [sp, #40]	@ 0x28
	mov	r0, #255	@ 0xff
	strb	r0, [sp, #55]	@ 0x37
	add	r0, sp, #52	@ 0x34
	strh	r9, [sp, #70]	@ 0x46
	strb	r8, [sp, #56]	@ 0x38
	str	r0, [sp, #44]	@ 0x2c
	mov	r0, #0
	str	r8, [sp, #48]	@ 0x30
	bl _a032B14
	mov	r2, #1
	add	r3, sp, #40	@ 0x28
	mov	r1, #5
	mov	r0, r2
	bl _a032B14
	ldrh	r2, [r7, #24]
	mov	r3, #0
	movw	r1, #2081	@ 0x821
	str	r9, [sp]
	rsb	r0, r2, #480	@ 0x1e0
	uxth	r0, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #36]	@ 0x24
	bl _a034B28
	mov	r4, #0
	add	fp, r7, #100	@ 0x64
	movw	r1, #33808	@ 0x8410
	ldrb	r0, [fp, #2]
	strd	r0, [sp]
	ldr	r0, [pc, #1364]	@ 0x26cf8
	ldrh	r2, [r7, #26]
	ldrh	r3, [fp]
	ldrh	r1, [r0, #2]
	mla	r1, r4, r2, r1
	ldrh	r2, [r0]
	ldr	r0, [sp, #36]	@ 0x24
	uxth	r1, r1
	bl _a034F74
	add	r4, r4, #1
	cmp	r4, #8
	blt _a026790
	mov	r4, #0
	ldr	fp, [pc, #1316]	@ 0x26cfc
	mov	r9, #15
	cmp	sl, #0
	bne _a026814
	ldrb	r0, [r5, #147]	@ 0x93
	ldrb	r1, [r6, #147]	@ 0x93
	cmp	r0, r1
	bne _a026814
	rsb	r0, r4, r4, lsl #3
	mov	r2, #28
	add	r1, r6, r0, lsl #2
	add	r0, r5, r0, lsl #2
	add	r0, r0, #149	@ 0x95
	add	r1, r1, #149	@ 0x95
	/* 26808: blx	0x53f58 */
	.word 0xFA00B5D2
	cmp	r0, #0
	beq _a026954
	mov	r0, #0
	str	r0, [sp, #72]	@ 0x48
	mov	r2, #5
	str	r0, [sp, #76]	@ 0x4c
	str	r0, [sp, #8]
	str	r0, [sp, #12]
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	str	r0, [sp, #24]
	str	r0, [sp, #28]
	str	r0, [sp, #32]
	rsb	r0, r4, r4, lsl #3
	add	r8, r5, r0, lsl #2
	add	r0, sp, #72	@ 0x48
	add	r1, r8, #149	@ 0x95
	bl _a04D528
	add	r1, r8, #154	@ 0x9a
	mov	r2, #20
	add	r0, sp, #8
	bl _a04D528
	add	r1, r8, #174	@ 0xae
	mov	r2, #3
	add	r0, sp, #32
	bl _a04D528
	mov	r1, #24
	mov	r0, #800	@ 0x320
	mov	r3, #0
	strd	r0, [sp]
	ldrh	r1, [r7, #26]
	ldrh	r0, [fp, #2]
	mla	r0, r4, r1, r0
	movw	r1, #2081	@ 0x821
	uxth	r2, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a034B28
	ldrb	r0, [r5, #147]	@ 0x93
	cmp	r0, r4
	bne _a0268D0
	ldr	r0, [pc, #1100]	@ 0x26d00
	ldrh	r2, [r7, #26]
	ldr	r3, [pc, #1096]	@ 0x26d04
	ldrh	r1, [r0, #2]
	mla	r1, r4, r2, r1
	ldrh	r2, [r0]
	ldr	r0, [sp, #36]	@ 0x24
	uxth	r1, r1
	bl _a034DA0
	ldr	r8, [pc, #1072]	@ 0x26d08
	str	r9, [sp]
	str	r8, [sp, #4]
	ldrh	r1, [r7, #26]
	ldrh	r0, [fp, #2]
	ldrh	r3, [fp]
	mla	r0, r4, r1, r0
	add	r1, sp, #72	@ 0x48
	uxth	r2, r0
	ldr	r0, [sp, #36]	@ 0x24
	bl _a0352A4
	str	r8, [sp, #4]
	sub	r0, r8, #2000	@ 0x7d0
	str	r9, [sp]
	ldrh	r2, [r7, #26]
	ldrh	r1, [r0, #2]
	ldrh	r3, [r0]
	mla	r1, r4, r2, r1
	ldr	r0, [sp, #36]	@ 0x24
	uxth	r2, r1
	add	r1, sp, #8
	bl _a0352A4
	ldr	r0, [pc, #988]	@ 0x26d0c
	str	r8, [sp, #4]
	str	r9, [sp]
	ldrh	r2, [r7, #26]
	ldrh	r1, [r0, #2]
	ldrh	r3, [r0]
	mla	r1, r4, r2, r1
	ldr	r0, [sp, #36]	@ 0x24
	uxth	r2, r1
	add	r1, sp, #32
	bl _a0352A4
	add	r4, r4, #1
	cmp	r4, #9
	blt _a0267D8
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_026968 @ 0x026968 (1024 B) ---- */
	.section .t026968,"ax",%progbits
	.global _f026968
_f026968:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	ldr	r0, [pc, #-860]	@ 0x2661c
	sub	sp, sp, #12
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #8]
	mov	r5, #0
	ldr	r0, [pc, #896]	@ 0x26d10
	mov	r8, r5
	ldr	r1, [pc, #892]	@ 0x26d14
	ldr	sl, [pc, #-900]	@ 0x26618
	strb	r6, [r0]
	rsb	r0, r6, r6, lsl #4
	add	r0, r0, r6, lsl #5
	add	fp, r0, r1
	ldr	r0, [pc, #872]	@ 0x26d18
	add	r1, r8, r8, lsl #2
	add	r6, r0, r1, lsl #1
	movw	r1, #258	@ 0x102
	ldrh	r0, [r6, #4]
	cmp	r0, r1
	ldreq	r7, [pc, #852]	@ 0x26d1c
	beq _a0269E0
	cmp	r0, #126	@ 0x7e
	ldreq	r7, [pc, #844]	@ 0x26d20
	beq _a0269E0
	cmp	r0, #102	@ 0x66
	ldreq	r7, [pc, #836]	@ 0x26d24
	ldrne	r7, [pc, #836]	@ 0x26d28
	ldrb	r0, [fp, r8]
	cmp	r0, #226	@ 0xe2
	ldreq	r7, [pc, #828]	@ 0x26d2c
	beq _a026A00
	cmp	r0, #227	@ 0xe3
	cmpne	r0, #236	@ 0xec
	cmpne	r0, #237	@ 0xed
	ldreq	r7, [pc, #800]	@ 0x26d24
	mov	r1, #0
	bfi	r9, r1, #0, #16
	bfi	r4, r1, #0, #16
	cmp	r0, #231	@ 0xe7
	bfi	r9, r1, #16, #16
	bfi	r4, r1, #16, #16
	beq _a026B04
	bgt _a026A64
	cmp	r0, #227	@ 0xe3
	beq _a026AB4
	bgt _a026A48
	cmp	r0, #0
	beq _a026BA8
	cmp	r0, #225	@ 0xe1
	beq _a026A8C
	cmp	r0, #226	@ 0xe2
	beq _a026AA0
	b _a026B88
	cmp	r0, #228	@ 0xe4
	beq _a026AC8
	cmp	r0, #229	@ 0xe5
	beq _a026ADC
	cmp	r0, #230	@ 0xe6
	beq _a026AF0
	b _a026B88
	sub	r2, r0, #232	@ 0xe8
	cmp	r2, #6
	ldrcc	pc, [pc, r2, lsl #2]
	b _a026B88
	andscs	r6, r2, ip, lsl fp
	andscs	r6, r2, ip, lsl fp
	andscs	r6, r2, ip, lsr #22
	andscs	r6, r2, r4, asr #22
	andscs	r6, r2, ip, asr fp
	andscs	r6, r2, r0, ror fp
	ldrh	r0, [sl, #236]	@ 0xec
	ldr	r5, [pc, #664]	@ 0x26d30
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #238]	@ 0xee
	b _a026B80
	ldrh	r0, [sl, #244]	@ 0xf4
	ldr	r5, [pc, #648]	@ 0x26d34
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #246]	@ 0xf6
	b _a026B80
	ldrh	r0, [sl, #244]	@ 0xf4
	ldr	r5, [pc, #632]	@ 0x26d38
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #246]	@ 0xf6
	b _a026B80
	ldrh	r0, [sl, #240]	@ 0xf0
	ldr	r5, [pc, #616]	@ 0x26d3c
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #242]	@ 0xf2
	b _a026B80
	ldrh	r0, [sl, #248]	@ 0xf8
	ldr	r5, [pc, #600]	@ 0x26d40
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #250]	@ 0xfa
	b _a026B80
	ldrh	r0, [sl, #240]	@ 0xf0
	ldr	r5, [pc, #584]	@ 0x26d44
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #242]	@ 0xf2
	b _a026B80
	ldrh	r0, [sl, #240]	@ 0xf0
	ldr	r7, [pc, #532]	@ 0x26d24
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #242]	@ 0xf2
	add	r5, r7, #176	@ 0xb0
	b _a026B80
	ldrh	r0, [sl, #228]	@ 0xe4
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #230]	@ 0xe6
	b _a026B80
	ldr	r0, [pc, #-1308]	@ 0x26618
	ldr	r5, [pc, #528]	@ 0x26d48
	ldrh	r2, [r0, #252]	@ 0xfc
	ldrh	r0, [r0, #254]	@ 0xfe
	bfi	r4, r2, #0, #16
	b _a026B80
	ldr	r0, [pc, #-1332]	@ 0x26618
	ldr	r5, [pc, #508]	@ 0x26d4c
	ldrh	r2, [r0, #252]	@ 0xfc
	ldrh	r0, [r0, #254]	@ 0xfe
	bfi	r4, r2, #0, #16
	b _a026B80
	ldrh	r0, [sl, #232]	@ 0xe8
	ldr	r5, [pc, #488]	@ 0x26d50
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #234]	@ 0xea
	b _a026B80
	ldrh	r0, [sl, #232]	@ 0xe8
	ldr	r5, [pc, #472]	@ 0x26d54
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #234]	@ 0xea
	bfi	r4, r0, #16, #16
	b _a026BA8
	ldr	r2, [pc, #456]	@ 0x26d58
	ldrb	r2, [r2, r0]
	ldr	r0, [pc, #452]	@ 0x26d5c
	ldr	r5, [r0, r2, lsl #2]
	ldrh	r0, [sl, #224]	@ 0xe0
	bfi	r4, r0, #0, #16
	ldrh	r0, [sl, #226]	@ 0xe2
	bfi	r4, r0, #16, #16
	cmp	r8, #32
	bne _a026BD8
	ldrb	r0, [fp, #32]
	cmp	r0, #226	@ 0xe2
	cmpne	r0, #227	@ 0xe3
	beq _a026BD8
	mov	r0, #36	@ 0x24
	bfi	r9, r0, #0, #16
	add	r0, r4, #36	@ 0x24
	ldr	r7, [pc, #340]	@ 0x26d28
	bfi	r4, r0, #0, #16
	bfi	r9, r1, #16, #16
	ldrh	r0, [r7, #2]
	ldrh	r1, [r7]
	sub	r0, r0, #2
	sub	r1, r1, #2
	uxth	r0, r0
	uxth	r1, r1
	str	r0, [sp, #4]
	str	r1, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r0, [r6]
	add	r0, r0, r9
	add	r0, r0, #1
	uxth	r3, r0
	ldrh	r0, [r6, #2]
	add	r0, r0, #1
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a034B28
	ldrh	r0, [r6]
	mov	r3, r7
	ldrh	r1, [r6, #2]
	add	r0, r0, r9
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a034DA0
	ldrb	r0, [fp, r8]
	cmp	r0, #232	@ 0xe8
	beq _a026C90
	cmp	r0, #233	@ 0xe9
	beq _a026CC4
	cmp	r0, #0
	beq _a026C7C
	mov	r3, r5
	ldrh	r0, [r6]
	add	r0, r0, r4
	uxth	r2, r0
	ldrh	r0, [r6, #2]
	add	r0, r0, r4, lsr #16
	uxth	r1, r0
	ldr	r0, [sp, #8]
	bl _a034DA0
	add	r8, r8, #1
	cmp	r8, #47	@ 0x2f
	blt _a0269A8
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [pc, #196]	@ 0x26d5c
	mov	r0, #24
	strd	r0, [sp]
	add	r1, pc, #188	@ 0xbc
	ldrh	r0, [r6]
	add	r0, r0, r4
	uxth	r3, r0
	ldrh	r0, [r6, #2]
	add	r0, r0, r4, lsr #16
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a035390
	b _a026C7C
	ldr	r1, [pc, #144]	@ 0x26d5c
	mov	r0, #24
	strd	r0, [sp]
	add	r1, pc, #140	@ 0x8c
	ldrh	r0, [r6]
	add	r0, r0, r4
	uxth	r3, r0
	ldrh	r0, [r6, #2]
	add	r0, r0, r4, lsr #16
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a035390
	b _a026C7C
	addcs	r0, r0, ip, ror #8
	addcs	r0, r0, r0, ror #8
	addcs	r0, r0, ip, asr r4
	andscs	ip, r6, r0, lsl #9
	addcs	r0, r0, r4, lsr ip
	addcs	r0, r0, r8, ror #8
	/* 26D10: strdcs	r0, [r0], r8 */
	.word 0x208003F8
	addcs	r2, r0, r7, lsr r3
	/* 26D18: @ <UNDEFINED> instruction: 0x2016cbfc */
	.word 0x2016CBFC
	andscs	ip, r6, ip, lsr #22
	andscs	ip, r6, ip, lsl fp
	/* 26D24: @ <UNDEFINED> instruction: 0x2016cafc */
	.word 0x2016CAFC
	andscs	ip, r6, ip, lsr fp
	andscs	ip, r6, ip, lsl #22
	andscs	ip, r6, ip, ror #22
	andscs	ip, r6, ip, lsl #23
	andscs	ip, r6, ip, ror fp
	andscs	ip, r6, ip, asr fp
	andscs	ip, r6, ip, ror #23
	/* 26D44: @ <UNDEFINED> instruction: 0x2016cbbc */
	.word 0x2016CBBC
	andscs	ip, r6, ip, asr #23
	/* 26D4C: @ <UNDEFINED> instruction: 0x2016cbdc */
	.word 0x2016CBDC
	andscs	ip, r6, ip, asr #22
	/* 26D54: mulscs	r6, ip, fp */
	.word 0x2016CB9C
	/* 26D58: strdcs	r1, [r0], r8 */
	.word 0x20801CF8
	addcs	r1, r0, r0, asr #10
	andeq	r5, r0, r3, asr #4
	andeq	r4, r0, ip, asr #12

/* ---- f_026D68 @ 0x026D68 (1308 B) ---- */
	.section .t026D68,"ax",%progbits
	.global _f026D68
_f026D68:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldr	r0, [pc, #-1884]	@ 0x2661c
	sub	sp, sp, #140	@ 0x8c
	mov	r9, r2
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #104]	@ 0x68
	cmp	r9, #0
	ldrb	r0, [r5, #147]	@ 0x93
	mov	r7, #0
	ldr	r2, [pc, #2768]	@ 0x27870
	lsr	r1, r0, #4
	umull	r3, r2, r2, r1
	ldr	r3, [pc, #2760]	@ 0x27874
	lsr	r2, r2, #2
	rsb	r2, r2, #0
	add	r2, r2, r2, lsl #2
	add	r1, r1, r2
	and	r2, r1, #255	@ 0xff
	and	r1, r0, #15
	umull	ip, r3, r3, r1
	add	r2, r2, r2, lsl #1
	lsr	r3, r3, #1
	sub	r3, r3, r3, lsl #2
	add	r1, r1, r3
	ldr	r3, [pc, #2716]	@ 0x27878
	and	r1, r1, #255	@ 0xff
	add	r2, r2, r3
	ldrb	sl, [r2, r1]
	ldrb	r1, [r5, #148]	@ 0x94
	and	r8, r1, #63	@ 0x3f
	ldrb	r1, [r4, #148]	@ 0x94
	and	r6, r1, #63	@ 0x3f
	mov	r1, #40	@ 0x28
	str	r1, [sp, #136]	@ 0x88
	bne _a026E0C
	ldrb	r1, [r4, #147]	@ 0x93
	cmp	r1, r0
	beq _a026F24
	mov	r0, sl
	bl _a007F68
	mov	r0, #0
	mov	r9, #480	@ 0x1e0
	strh	r0, [sp, #128]	@ 0x80
	add	r1, sp, #128	@ 0x80
	strh	r0, [sp, #120]	@ 0x78
	mov	r4, #800	@ 0x320
	strh	r9, [sp, #130]	@ 0x82
	add	r3, sp, #108	@ 0x6c
	strb	r0, [sp, #122]	@ 0x7a
	mov	r2, #1
	str	r1, [sp, #108]	@ 0x6c
	mov	r1, #255	@ 0xff
	strh	r0, [sp, #132]	@ 0x84
	strb	r1, [sp, #123]	@ 0x7b
	add	r1, sp, #120	@ 0x78
	strh	r4, [sp, #134]	@ 0x86
	strb	r0, [sp, #124]	@ 0x7c
	str	r1, [sp, #112]	@ 0x70
	mov	r1, #5
	str	r0, [sp, #116]	@ 0x74
	bl _a032B14
	mov	r2, #1
	add	r3, sp, #108	@ 0x6c
	mov	r1, #5
	mov	r0, r2
	bl _a032B14
	ldr	r0, [sp, #104]	@ 0x68
	mov	r2, #0
	mov	r3, #800	@ 0x320
	mov	r1, r2
	str	r9, [sp]
	bl _a034A8C
	str	r9, [sp, #4]
	mov	r3, #0
	ldr	r0, [sp, #104]	@ 0x68
	mov	r2, r3
	movw	r1, #2081	@ 0x821
	str	r4, [sp]
	bl _a034B28
	ldr	r0, [pc, #2500]	@ 0x2787c
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #2484]	@ 0x27880
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #104]	@ 0x68
	bl _a034B28
	ldr	r0, [pc, #2468]	@ 0x27884
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [pc, #2452]	@ 0x27888
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #104]	@ 0x68
	bl _a034B28
	mov	r0, sl
	bl _a026968
	mov	r1, #50	@ 0x32
	add	r0, sp, #8
	/* 26F10: blx	0x5419c */
	.word 0xFA00B4A1
	ldr	r1, [sp, #136]	@ 0x88
	add	r0, sp, #60	@ 0x3c
	/* 26F1C: blx	0x5419c */
	.word 0xFA00B49E
	b _a026F44
	mov	r2, #50	@ 0x32
	add	r1, r4, #189	@ 0xbd
	add	r0, sp, #8
	bl _a05405C
	ldr	r2, [sp, #136]	@ 0x88
	add	r1, r4, #149	@ 0x95
	add	r0, sp, #60	@ 0x3c
	bl _a05405C
	ldr	sl, [pc, #2368]	@ 0x2788c
	mov	r4, #0
	cmp	r8, r6
	beq _a026FB0
	rsb	r1, r6, r6, lsl #4
	ldrh	r0, [sl]
	add	r0, r0, r1
	mov	r1, #24
	uxth	r9, r0
	add	r0, r5, r6
	ldrb	r6, [r0, #189]	@ 0xbd
	mov	r0, #15
	strd	r0, [sp]
	mov	r3, r9
	ldrh	r2, [sl, #2]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #104]	@ 0x68
	bl _a034B28
	ldr	r0, [pc, #-572]	@ 0x26d58
	mov	r2, r9
	ldrb	r1, [r0, r6]
	ldr	r0, [pc, #-664]	@ 0x26d08
	ldr	r3, [r0, r1, lsl #2]
	ldrh	r1, [sl, #2]
	ldr	r0, [sp, #104]	@ 0x68
	bl _a034DA0
	mov	r6, r8
	add	r0, r5, r4
	ldrb	r9, [r0, #189]	@ 0xbd
	add	r0, sp, #8
	ldrb	r0, [r0, r4]
	cmp	r0, r9
	beq _a02701C
	mov	r1, #24
	mov	r0, #15
	rsb	fp, r4, r4, lsl #4
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r0, [sl]
	ldrh	r2, [sl, #2]
	add	r0, r0, fp
	uxth	r3, r0
	ldr	r0, [sp, #104]	@ 0x68
	bl _a034B28
	ldrh	r0, [sl]
	add	r0, r0, fp
	uxth	r2, r0
	ldr	r0, [pc, #-688]	@ 0x26d58
	ldrb	r1, [r0, r9]
	ldr	r0, [pc, #-776]	@ 0x26d08
	ldr	r3, [r0, r1, lsl #2]
	ldrh	r1, [sl, #2]
	ldr	r0, [sp, #104]	@ 0x68
	bl _a034DA0
	add	r4, r4, #1
	cmp	r4, #50	@ 0x32
	blt _a026F4C
	ldr	r0, [pc, #2144]	@ 0x27890
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	rsb	r1, r8, r8, lsl #4
	ldrh	r0, [sl]
	add	r1, r1, #1
	ldrh	r2, [sl, #2]
	add	r0, r0, r1
	movw	r1, #65535	@ 0xffff
	uxth	r3, r0
	ldr	r0, [sp, #104]	@ 0x68
	bl _a034B28
	ldr	r2, [sp, #136]	@ 0x88
	add	r1, sp, #60	@ 0x3c
	add	r0, r5, #149	@ 0x95
	/* 27068: blx	0x53f58 */
	.word 0xFA00B3BA
	cmp	r0, #0
	beq _a02727C
	ldr	r0, [pc, #2048]	@ 0x2787c
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	rsb	r1, r1, #480	@ 0x1e0
	uxth	r1, r1
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [pc, #2044]	@ 0x27894
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #104]	@ 0x68
	bl _a034B28
	mov	r4, #0
	mov	r2, #20
	str	r4, [sp, #8]
	add	r1, r5, #159	@ 0x9f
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
	bl _a05405C
	mov	r6, #0
	add	r0, sp, #8
	/* 270F4: blx	0x53ffe */
	.word 0xFB00B3C0
	cmp	r0, #0
	addhi	r8, sp, #8
	bls _a027124
	ldrb	r0, [r8, r6]
	add	r6, r6, #1
	cmp	r0, #32
	add	r0, sp, #8
	addeq	r7, r7, #1
	/* 27118: blx	0x53ffe */
	.word 0xFB00B3B7
	cmp	r0, r6
	bhi _a027104
	add	r0, sp, #8
	/* 27128: blx	0x53ffe */
	.word 0xFB00B3B3
	sub	r0, r0, r7
	ldr	r9, [pc, #1888]	@ 0x27898
	rsb	r0, r0, r0, lsl #4
	add	r0, r0, r7, lsl #3
	mov	r7, #0
	ldrh	r1, [r9]
	uxth	r0, r0
	sub	r0, r1, r0, lsr #1
	uxth	r6, r0
	add	r0, sp, #8
	/* 27154: blx	0x53ffe */
	.word 0xFB00B3A8
	cmp	r0, #0
	bls _a0271B0
	add	r8, sp, #8
	ldr	sl, [pc, #-1044]	@ 0x26d58
	add	fp, r9, #1888	@ 0x760
	ldrb	r0, [r8, r7]
	cmp	r0, #32
	addeq	r0, r6, #8
	beq _a027198
	ldrh	r1, [r9, #2]
	mov	r2, r6
	ldrb	r0, [sl, r0]
	ldr	r3, [fp, r0, lsl #2]
	ldr	r0, [sp, #104]	@ 0x68
	bl _a034DA0
	add	r0, r6, #15
	add	r7, r7, #1
	uxth	r6, r0
	add	r0, sp, #8
	/* 271A4: blx	0x53ffe */
	.word 0xFB00B394
	cmp	r0, r7
	bhi _a02716C
	str	r4, [sp, #8]
	str	r4, [sp, #12]
	mov	r2, #10
	str	r4, [sp, #16]
	add	r1, r5, #149	@ 0x95
	str	r4, [sp, #20]
	add	r0, sp, #8
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	str	r4, [sp, #40]	@ 0x28
	str	r4, [sp, #44]	@ 0x2c
	str	r4, [sp, #48]	@ 0x30
	str	r4, [sp, #52]	@ 0x34
	str	r4, [sp, #56]	@ 0x38
	bl _a05405C
	ldr	r7, [pc, #-1268]	@ 0x26d08
	mov	r6, #15
	ldr	r0, [pc, #1688]	@ 0x2789c
	add	r1, sp, #8
	str	r6, [sp]
	str	r7, [sp, #4]
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #104]	@ 0x68
	bl _a035390
	str	r4, [sp, #8]
	mov	r2, #10
	str	r4, [sp, #12]
	add	r1, r5, #179	@ 0xb3
	str	r4, [sp, #16]
	add	r0, sp, #8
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
	bl _a05405C
	ldr	r0, [pc, #1592]	@ 0x278a0
	add	r1, sp, #8
	strd	r6, [sp]
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #104]	@ 0x68
	bl _a035390
	add	sp, sp, #140	@ 0x8c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_027284 @ 0x027284 (1692 B) ---- */
	.section .t027284,"ax",%progbits
	.global _f027284
_f027284:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	ldr	r0, [pc, #1552]	@ 0x278a4
	sub	sp, sp, #44	@ 0x2c
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #12]
	cmp	r4, #0
	ldrb	r0, [r7, #147]	@ 0x93
	ubfx	r8, r0, #6, #1
	ldrb	r0, [r7, #148]	@ 0x94
	lsr	r2, r0, #4
	and	r0, r0, #15
	str	r0, [sp, #32]
	str	r2, [sp, #36]	@ 0x24
	beq _a02731C
	ldrb	r0, [r7, #5]
	mov	r3, #0
	tst	r0, #32
	mov	r0, #800	@ 0x320
	moveq	r2, #180	@ 0xb4
	movne	r2, #109	@ 0x6d
	rsb	r1, r2, #480	@ 0x1e0
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #12]
	bl _a034B28
	ldr	r0, [pc, #1452]	@ 0x278a8
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #1436]	@ 0x278ac
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a034B28
	ldr	r0, [pc, #1420]	@ 0x278b0
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #8484	@ 0x2124
	ldr	r0, [pc, #1404]	@ 0x278b4
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a034B28
	ldr	r0, [pc, #1388]	@ 0x278b8
	ldr	r3, [pc, #1388]	@ 0x278bc
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a034DA0
	mov	r4, #0
	add	r1, r7, #166	@ 0xa6
	add	r0, sp, #16
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	bl _a062388
	ldr	r5, [pc, #1340]	@ 0x278c0
	mov	r9, #15
	ldr	r0, [pc, #1336]	@ 0x278c4
	add	r1, sp, #16
	str	r9, [sp]
	str	r5, [sp, #4]
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a0352A4
	str	r4, [sp, #16]
	add	r1, sp, #16
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	ldrb	r0, [r7, #171]	@ 0xab
	strb	r0, [sp, #16]
	ldrb	r0, [r7, #172]	@ 0xac
	strb	r0, [sp, #17]
	ldrb	r0, [r7, #173]	@ 0xad
	strb	r0, [sp, #18]
	ldrb	r0, [r7, #174]	@ 0xae
	str	r5, [sp, #4]
	strb	r0, [sp, #19]
	mov	r0, #14
	str	r0, [sp]
	ldr	r0, [pc, #1244]	@ 0x278c8
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a0352A4
	mov	r5, #0
	ldr	fp, [pc, #1224]	@ 0x278cc
	movw	r0, #569	@ 0x239
	mov	r9, #60	@ 0x3c
	str	r0, [sp]
	add	r0, r5, r5, lsl #2
	str	r9, [sp, #4]
	movw	r1, #2081	@ 0x821
	add	r4, fp, r0, lsl #1
	ldr	r0, [sp, #12]
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	bl _a034B28
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r3, [pc, #1172]	@ 0x278d0
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldr	sl, [pc, #1164]	@ 0x278d4
	mov	r6, #0
	movw	r1, #33808	@ 0x8410
	mov	r0, #1
	mov	r3, #58	@ 0x3a
	strd	r0, [sp]
	add	r0, sl, r6, lsl #2
	ldrh	r1, [r4]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034FA8
	add	r6, r6, #1
	cmp	r6, #3
	blt _a027448
	ldr	r0, [sp, #32]
	cmp	r5, r0
	bne _a0274CC
	cmp	r8, #0
	movwne	r0, #65535	@ 0xffff
	movweq	r0, #63872	@ 0xf980
	mov	r1, #3
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	movw	r3, #569	@ 0x239
	str	r9, [sp]
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r0, [sp, #12]
	bl _a035760
	add	r0, r5, r5, lsl #3
	add	r6, r7, r0, lsl #2
	ldrb	r0, [r6, #176]	@ 0xb0
	tst	r0, #2
	beq _a027510
	ldr	r0, [pc, #1008]	@ 0x278d8
	ldrh	r1, [r4]
	ldr	r3, [pc, #1004]	@ 0x278dc
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	mov	r9, #0
	add	r1, r6, #177	@ 0xb1
	add	r0, sp, #16
	str	r9, [sp, #16]
	str	r9, [sp, #20]
	str	r9, [sp, #24]
	str	r9, [sp, #28]
	bl _a062388
	ldr	fp, [pc, #936]	@ 0x278e0
	mov	sl, #15
	sub	r0, fp, #1392	@ 0x570
	strd	sl, [sp]
	ldrh	r2, [r0]
	ldrh	r1, [r4]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r3, r1
	ldrh	r1, [r4, #2]
	add	r0, r0, r1
	add	r1, sp, #16
	uxth	r2, r0
	ldr	r0, [sp, #12]
	bl _a0352A4
	add	r1, r6, #182	@ 0xb6
	mov	r2, #10
	add	r0, sp, #16
	str	r9, [sp, #16]
	str	r9, [sp, #20]
	str	r9, [sp, #24]
	str	r9, [sp, #28]
	bl _a05405C
	ldr	r0, [pc, #848]	@ 0x278e4
	strd	sl, [sp]
	ldrh	r1, [r4]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r3, r1
	ldrh	r1, [r4, #2]
	add	r0, r0, r1
	add	r1, sp, #16
	uxth	r2, r0
	ldr	r0, [sp, #12]
	bl _a0352A4
	add	r1, r6, #192	@ 0xc0
	mov	r2, #7
	add	r0, sp, #16
	str	r9, [sp, #16]
	str	r9, [sp, #20]
	str	r9, [sp, #24]
	str	r9, [sp, #28]
	bl _a05405C
	ldr	r0, [pc, #768]	@ 0x278e8
	strd	sl, [sp]
	ldrh	r1, [r4]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r3, r1
	ldrh	r1, [r4, #2]
	add	r0, r0, r1
	add	r1, sp, #16
	uxth	r2, r0
	ldr	r0, [sp, #12]
	bl _a0352A4
	ldrb	r0, [r6, #176]	@ 0xb0
	add	r1, r6, #200	@ 0xc8
	mov	r2, #12
	str	r9, [sp, #16]
	str	r9, [sp, #20]
	str	r9, [sp, #24]
	tst	r0, #1
	add	r0, sp, #16
	addne	fp, fp, #400	@ 0x190
	ldreq	fp, [pc, #684]	@ 0x278ec
	str	r9, [sp, #28]
	bl _a05405C
	ldr	r0, [pc, #676]	@ 0x278f0
	strd	sl, [sp]
	ldrh	r1, [r4]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	ldr	r9, [pc, #620]	@ 0x278cc
	add	r1, r1, r2
	uxth	r3, r1
	ldrh	r1, [r4, #2]
	add	r0, r0, r1
	add	r1, sp, #16
	uxth	r2, r0
	ldr	r0, [sp, #12]
	bl _a0352A4
	add	r5, r5, #1
	cmp	r5, #3
	ble _a0273FC
	ldr	r0, [sp, #36]	@ 0x24
	ldr	r6, [pc, #608]	@ 0x278f4
	mov	r4, #4
	mov	fp, #3
	add	sl, r0, #4
	ldr	r0, [r6, #4]
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	add	r0, r4, r4, lsl #2
	movw	r1, #2081	@ 0x821
	add	r5, r9, r0, lsl #1
	ldr	r0, [sp, #12]
	ldrh	r3, [r5]
	ldrh	r2, [r5, #2]
	bl _a034B28
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	ldr	r3, [r6, #4]
	ldr	r0, [sp, #12]
	bl _a034DA0
	cmp	r8, #0
	beq _a02770C
	cmp	r4, sl
	bne _a02770C
	ldrh	r0, [r5, #6]
	str	fp, [sp, #4]
	str	r0, [sp]
	ldrh	r3, [r5, #4]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	ldr	r0, [sp, #12]
	bl _a035868
	add	r4, r4, #1
	cmp	r4, #9
	ble _a02769C
	ldr	r4, [pc, #472]	@ 0x278f8
	ldr	r3, [pc, #472]	@ 0x278fc
	ldrh	r0, [r4]
	add	r0, r0, #580	@ 0x244
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #211	@ 0xd3
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldrh	r0, [r4]
	ldr	r3, [pc, #436]	@ 0x27900
	add	r0, r0, #692	@ 0x2b4
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #211	@ 0xd3
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	r5, r4, #4
	ldr	r3, [pc, #404]	@ 0x27904
	ldrh	r0, [r5]
	add	r0, r0, #580	@ 0x244
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, #280	@ 0x118
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	r6, r5, #4
	ldr	r3, [pc, #368]	@ 0x27908
	ldrh	r0, [r6]
	add	r0, r0, #580	@ 0x244
	uxth	r2, r0
	ldrh	r0, [r6, #2]
	add	r0, r0, #280	@ 0x118
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldrh	r0, [r5]
	ldr	r3, [pc, #332]	@ 0x2790c
	add	r0, r0, #692	@ 0x2b4
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, #280	@ 0x118
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldrh	r0, [r6]
	ldr	r3, [pc, #300]	@ 0x27910
	add	r0, r0, #692	@ 0x2b4
	uxth	r2, r0
	ldrh	r0, [r6, #2]
	add	r0, r0, #280	@ 0x118
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldrh	r1, [r4]
	ldrb	r0, [r7, #147]	@ 0x93
	add	r1, r1, #692	@ 0x2b4
	uxth	r2, r1
	ldrh	r1, [r4, #2]
	tst	r0, #128	@ 0x80
	movw	r0, #349	@ 0x15d
	add	r0, r0, r1
	uxth	r1, r0
	beq _a027834
	ldr	r0, [sp, #12]
	ldr	r3, [pc, #228]	@ 0x27914
	bl _a034DA0
	b _a027840
	ldr	r3, [pc, #220]	@ 0x27918
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldrh	r0, [r4]
	movw	r1, #418	@ 0x1a2
	ldr	r3, [pc, #204]	@ 0x2791c
	add	r0, r0, #692	@ 0x2b4
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	sp, sp, #44	@ 0x2c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	stclgt	12, cr12, [ip], {205}	@ 0xcd
	/* 27874: bge	0xfead2328 */
	.word 0xAAAAAAAB
	addcs	r2, r0, r8, lsr #6
	addcs	r0, r0, r8, asr #9
	addcs	r0, r0, r4, asr #9
	addcs	r0, r0, r4, ror #9
	addcs	r0, r0, r0, ror #9
	/* 2788C: ldrdcs	r0, [r0], ip */
	.word 0x208004DC
	addcs	r0, r0, r8, ror #9
	addcs	r0, r0, ip, asr #9
	/* 27898: ldrdcs	r0, [r0], r4 */
	.word 0x208004D4
	/* 2789C: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208004D0
	/* 278A0: ldrdcs	r0, [r0], r8 */
	.word 0x208004D8
	addcs	r4, r3, r8, lsr #24
	addcs	r0, r0, r0, lsl r5
	addcs	r0, r0, ip, lsl #10
	addcs	r0, r0, r8, lsl r5
	addcs	r0, r0, r4, lsl r5
	addcs	r0, r0, r4, lsl #13
	/* 278BC: @ <UNDEFINED> instruction: 0x2016ceb8 */
	.word 0x2016CEB8
	addcs	r0, r0, r4, lsr #18
	addcs	r0, r0, ip, lsl r5
	addcs	r0, r0, r0, lsr #10
	andscs	ip, r6, r8, ror #30
	andscs	ip, r6, ip, lsl #16
	addcs	r2, r0, r0, asr r6
	addcs	r0, r0, r0, lsr r5
	andscs	ip, r6, r8, asr #29
	addcs	r0, r0, r4, lsr #21
	addcs	r0, r0, r8, lsr r5
	addcs	r0, r0, ip, lsr r5
	strhcs	r1, [r0], ip
	addcs	r0, r0, r0, asr #10
	addcs	r2, r0, ip, asr r6
	addcs	r0, r0, r4, lsr #10
	andscs	ip, r6, r8, lsl pc
	andscs	ip, r6, r8, lsl #30
	andscs	ip, r6, r8, lsr pc
	/* 27908: @ <UNDEFINED> instruction: 0x2016cef8 */
	.word 0x2016CEF8
	/* 2790C: @ <UNDEFINED> instruction: 0x2016ced8 */
	.word 0x2016CED8
	andscs	ip, r6, r8, asr #30
	andscs	ip, r6, r8, lsr #30
	andscs	ip, r6, r8, ror #29
	andscs	ip, r6, r8, asr pc

/* ---- f_027920 @ 0x027920 (560 B) ---- */
	.section .t027920,"ax",%progbits
	.global _f027920
_f027920:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldr	r0, [pc, #512]	@ 0x27b30
	sub	sp, sp, #52	@ 0x34
	mov	r6, r2
	mov	sl, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #44]	@ 0x2c
	cmp	r6, #0
	ldrb	r0, [r5, #150]	@ 0x96
	ldr	fp, [pc, #480]	@ 0x27b34
	and	r9, r0, #15
	beq _a027994
	sub	r0, fp, #72	@ 0x48
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	add	r1, fp, #12
	ldrh	r0, [fp]
	ldrh	r1, [r1]
	add	r0, r0, r1
	movw	r1, #2081	@ 0x821
	add	r0, r0, #1
	uxth	r3, r0
	sub	r0, fp, #32
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a034B28
	ldr	r8, [pc, #412]	@ 0x27b38
	mov	r4, #0
	mov	r7, r4
	cmp	r6, #0
	bne _a0279CC
	rsb	r0, r4, r4, lsl #4
	mov	r2, #30
	add	r1, sl, r0, lsl #1
	add	r0, r5, r0, lsl #1
	add	r0, r0, #276	@ 0x114
	add	r1, r1, #276	@ 0x114
	/* 279C0: blx	0x53f58 */
	.word 0xFA00B164
	cmp	r0, #0
	beq _a027A6C
	rsb	r0, r4, r4, lsl #4
	str	r7, [sp, #12]
	mov	r2, #30
	add	r0, r5, r0, lsl #1
	str	r7, [sp, #16]
	add	r1, r0, #276	@ 0x114
	str	r7, [sp, #20]
	add	r0, sp, #12
	str	r7, [sp, #24]
	str	r7, [sp, #28]
	str	r7, [sp, #32]
	str	r7, [sp, #36]	@ 0x24
	str	r7, [sp, #40]	@ 0x28
	bl _a05405C
	ldr	r1, [pc, #-300]	@ 0x278e0
	mov	r0, #15
	strd	r0, [sp]
	ldr	r0, [pc, #292]	@ 0x27b3c
	ldrh	r2, [r8, #2]
	ldrh	r1, [r0, #2]
	ldrh	r3, [r0]
	mla	r1, r2, r4, r1
	ldr	r0, [sp, #44]	@ 0x2c
	uxth	r2, r1
	add	r1, sp, #12
	bl _a0352A4
	cmp	r4, #4
	beq _a027A6C
	ldr	r0, [pc, #252]	@ 0x27b40
	ldrb	r1, [r0, #2]
	str	r7, [sp, #4]
	str	r1, [sp]
	ldrh	r2, [r8, #2]
	ldrh	r1, [fp, #2]
	ldrh	r3, [r0]
	mla	r1, r2, r4, r1
	ldrh	r2, [fp]
	ldr	r0, [sp, #44]	@ 0x2c
	uxth	r1, r1
	bl _a034F74
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #5
	bcc _a0279A0
	ldr	r4, [pc, #192]	@ 0x27b44
	sub	r5, r4, #8
	ldrh	r1, [r4, #2]
	ldrh	r0, [r4]
	strd	r0, [sp]
	movw	r1, #12678	@ 0x3186
	ldrh	r3, [r5]
	ldrh	r2, [r5, #2]
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a034B28
	sub	r0, r5, #40	@ 0x28
	add	r1, r4, #2464	@ 0x9a0
	ldrh	r0, [r0]
	strd	r0, [sp]
	sub	r0, r5, #44	@ 0x2c
	add	r1, pc, #136	@ 0x88
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a0352A4
	cmp	r9, #4
	cmpne	r9, #1
	beq _a027B08
	mov	r1, #1
	ldrh	r0, [r4, #2]
	movw	r2, #2081	@ 0x821
	str	r2, [sp, #8]
	strd	r0, [sp]
	ldrh	r3, [r4]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a035760
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrh	r0, [r4, #2]
	mov	r1, #3
	strd	r0, [sp]
	ldrh	r3, [r4]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a035868
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r4, r3, ip, lsr #24
	addcs	r0, r0, r8, lsr #11
	addcs	r0, r0, ip, asr #11
	/* 27B3C: @ <UNDEFINED> instruction: 0x208005b8 */
	.word 0x208005B8
	/* 27B40: @ <UNDEFINED> instruction: 0x208005bc */
	.word 0x208005BC
	umullcs	r0, r0, ip, r5	@ <UNPREDICTABLE>
	/* 27B48: blmi	0x10f8058 */
	.word 0x4B434142
	andeq	r0, r0, r0

/* ---- f_027B50 @ 0x027B50 (360 B) ---- */
	.section .t027B50,"ax",%progbits
	.global _f027B50
_f027B50:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldr	r0, [pc, #-48]	@ 0x27b30
	sub	sp, sp, #36	@ 0x24
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #32]
	rsb	r0, r5, r5, lsl #4
	mov	r2, #21
	add	r0, r0, r0, lsl #1
	add	r6, r0, r4
	mov	r4, #0
	ldrb	r0, [r6, #276]	@ 0x114
	str	r4, [sp, #8]
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	lsr	r9, r0, #7
	movw	r0, #279	@ 0x117
	add	r1, r6, r0
	add	r0, sp, #8
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	bl _a05405C
	ldr	r0, [pc, #-732]	@ 0x278e0
	mov	r8, #15
	str	r8, [sp]
	str	r0, [sp, #4]
	ldr	r0, [pc, #2048]	@ 0x283cc
	add	r7, r0, #44	@ 0x2c
	ldrh	r1, [r0, #2]
	ldrh	r2, [r7, #2]
	ldrh	r3, [r0]
	ldr	r0, [sp, #32]
	mla	r1, r2, r5, r1
	uxth	r2, r1
	add	r1, sp, #8
	bl _a035390
	ldr	fp, [pc, #-768]	@ 0x278f4
	sub	sl, r7, #40	@ 0x28
	ldr	r0, [fp, #16]
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	ldrh	r1, [r7, #2]
	ldrh	r0, [sl, #2]
	ldrh	r3, [sl]
	mla	r0, r1, r5, r0
	movw	r1, #2081	@ 0x821
	uxth	r2, r0
	ldr	r0, [sp, #32]
	bl _a034B28
	ldrh	r1, [r7, #2]
	ldrh	r0, [sl, #2]
	ldrh	r2, [sl]
	mla	r0, r1, r5, r0
	ldr	r3, [fp, #16]
	uxth	r1, r0
	ldr	r0, [sp, #32]
	bl _a034DA0
	str	r4, [sp, #8]
	add	r1, r6, #300	@ 0x12c
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	ldrb	r0, [r6, #277]	@ 0x115
	and	r2, r0, #31
	add	r0, sp, #8
	bl _a05405C
	add	r0, sp, #8
	bl _a0349BC
	cmp	r9, #0
	str	r8, [sp]
	ldreq	r0, [pc, #-936]	@ 0x278e0
	addne	r0, r7, #2032	@ 0x7f0
	str	r0, [sp, #4]
	ldr	r0, [pc, #1852]	@ 0x283d0
	ldrh	r2, [r7, #2]
	ldrh	r1, [r0, #2]
	ldrh	r3, [r0]
	mla	r1, r2, r5, r1
	ldr	r0, [sp, #32]
	uxth	r2, r1
	add	r1, sp, #8
	bl _a0354C0
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_027CB8 @ 0x027CB8 (416 B) ---- */
	.section .t027CB8,"ax",%progbits
	.global _f027CB8
_f027CB8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldr	r0, [pc, #-408]	@ 0x27b30
	sub	sp, sp, #32
	mov	r5, r1
	ldr	r0, [r0]
	bl _a031DAC
	mov	r8, r0
	rsb	r0, r4, r4, lsl #4
	mov	r2, #21
	add	r0, r0, r0, lsl #1
	add	r6, r0, r5
	mov	r5, #0
	ldrb	r0, [r6, #276]	@ 0x114
	str	r5, [sp, #8]
	str	r5, [sp, #12]
	str	r5, [sp, #16]
	str	r5, [sp, #20]
	lsr	r9, r0, #7
	movw	r0, #279	@ 0x117
	add	r1, r6, r0
	add	r0, sp, #8
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	bl _a05405C
	ldr	r1, [pc, #-1092]	@ 0x278e0
	mov	r0, #15
	strd	r0, [sp]
	ldr	r0, [pc, #1692]	@ 0x283cc
	add	r7, r0, #44	@ 0x2c
	ldrh	r1, [r0, #2]
	ldrh	r2, [r7, #2]
	ldrh	r3, [r0]
	mov	r0, r8
	mla	r1, r2, r4, r1
	uxth	r2, r1
	add	r1, sp, #8
	bl _a035390
	ldr	sl, [pc, #1660]	@ 0x283d4
	mov	r3, #288	@ 0x120
	ldr	r0, [sl]
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r0, [r7, #2]
	mul	r0, r0, r4
	add	r0, r0, #47	@ 0x2f
	uxth	r2, r0
	mov	r0, r8
	bl _a034B28
	ldrh	r0, [r7, #2]
	mov	r2, #288	@ 0x120
	ldr	r3, [sl]
	mul	r0, r0, r4
	add	r0, r0, #47	@ 0x2f
	uxth	r1, r0
	mov	r0, r8
	bl _a034DA0
	ldrh	r0, [r7, #2]
	movw	r2, #297	@ 0x129
	ldr	r3, [sl, #4]
	mul	r0, r0, r4
	add	r0, r0, #57	@ 0x39
	uxth	r1, r0
	mov	r0, r8
	bl _a034DA0
	ldrh	r0, [r7, #2]
	movw	r2, #657	@ 0x291
	ldr	r3, [sl, #8]
	mul	r0, r0, r4
	add	r0, r0, #57	@ 0x39
	uxth	r1, r0
	mov	r0, r8
	bl _a034DA0
	str	r5, [sp, #8]
	add	r1, r6, #300	@ 0x12c
	str	r5, [sp, #12]
	str	r5, [sp, #16]
	str	r5, [sp, #20]
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	ldrb	r0, [r6, #277]	@ 0x115
	and	r2, r0, #31
	add	r0, sp, #8
	bl _a05405C
	add	r0, sp, #8
	bl _a0349BC
	cmp	r9, #0
	mov	r1, #24
	ldreq	r0, [pc, #1456]	@ 0x283d8
	subne	r0, sl, #4032	@ 0xfc0
	str	r1, [sp]
	movw	r3, #489	@ 0x1e9
	add	r1, sp, #8
	str	r0, [sp, #4]
	ldrh	r0, [r7, #2]
	mul	r0, r0, r4
	add	r0, r0, #57	@ 0x39
	uxth	r2, r0
	mov	r0, r8
	bl _a0354C0
	add	sp, sp, #32
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_027E58 @ 0x027E58 (348 B) ---- */
	.section .t027E58,"ax",%progbits
	.global _f027E58
_f027E58:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r0
	ldr	r0, [pc, #-824]	@ 0x27b30
	sub	sp, sp, #32
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	mov	r4, #0
	mov	r7, r0
	rsb	r0, r5, r5, lsl #4
	str	r4, [sp, #8]
	mov	r2, #21
	str	r4, [sp, #12]
	add	r0, r0, r0, lsl #1
	str	r4, [sp, #16]
	add	r6, r6, r0
	movw	r0, #279	@ 0x117
	add	r1, r6, r0
	add	r0, sp, #8
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	bl _a05405C
	ldr	r1, [pc, #-1500]	@ 0x278e0
	mov	r0, #15
	strd	r0, [sp]
	ldr	r0, [pc, #1284]	@ 0x283cc
	add	r8, r0, #44	@ 0x2c
	ldrh	r1, [r0, #2]
	ldrh	r2, [r8, #2]
	ldrh	r3, [r0]
	mov	r0, r7
	mla	r1, r2, r5, r1
	uxth	r2, r1
	add	r1, sp, #8
	bl _a035390
	ldr	sl, [pc, #-1532]	@ 0x278f4
	sub	r9, r8, #12
	ldr	r0, [sl, #4]
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	ldrh	r1, [r8, #2]
	ldrh	r0, [r9, #2]
	ldrh	r3, [r9]
	mla	r0, r1, r5, r0
	movw	r1, #2081	@ 0x821
	uxth	r2, r0
	mov	r0, r7
	bl _a034B28
	ldrh	r1, [r8, #2]
	ldrh	r0, [r9, #2]
	ldrh	r2, [r9]
	mla	r0, r1, r5, r0
	ldr	r3, [sl, #4]
	uxth	r1, r0
	mov	r0, r7
	bl _a034DA0
	str	r4, [sp, #8]
	add	r1, r6, #300	@ 0x12c
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	ldrb	r0, [r6, #277]	@ 0x115
	and	r2, r0, #31
	add	r0, sp, #8
	bl _a05405C
	add	r0, sp, #8
	bl _a0349BC
	add	r0, r9, #8
	ldr	r3, [pc, #1116]	@ 0x283dc
	ldrh	r1, [r9]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r9, #2]
	add	r0, r0, r1
	ldrh	r1, [r8, #2]
	mla	r0, r1, r5, r0
	uxth	r1, r0
	mov	r0, r7
	bl _a034DA0
	add	sp, sp, #32
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_027FB4 @ 0x027FB4 (1172 B) ---- */
	.section .t027FB4,"ax",%progbits
	.global _f027FB4
_f027FB4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	ldr	r0, [pc, #-1172]	@ 0x27b30
	sub	sp, sp, #28
	mov	r9, r2
	mov	sl, r1
	ldr	r0, [r0]
	bl _a031DAC
	mov	r7, #255	@ 0xff
	str	r0, [sp, #20]
	str	r7, [sp, #16]
	ldrb	r0, [r6, #149]	@ 0x95
	str	r0, [sp, #12]
	ldrb	r0, [r6, #148]	@ 0x94
	str	r0, [sp, #8]
	ldrb	r0, [r6, #150]	@ 0x96
	and	r5, r0, #15
	cmp	r5, #2
	cmpne	r5, #3
	beq _a028010
	ldr	r0, [sp, #12]
	cmp	r0, #5
	bls _a028018
	ldrb	r0, [r6, #151]	@ 0x97
	and	r7, r0, #15
	ldrb	r0, [sl, #150]	@ 0x96
	and	r8, r0, #15
	cmp	r8, #2
	cmpne	r8, #3
	beq _a028038
	ldr	r0, [sp, #12]
	cmp	r0, #5
	bls _a028044
	ldrb	r0, [sl, #151]	@ 0x97
	and	r0, r0, #15
	str	r0, [sp, #16]
	mov	r4, #0
	ldr	fp, [pc, #-1304]	@ 0x27b38
	cmp	r9, #0
	bne _a02808C
	ldr	r0, [sp, #16]
	cmp	r7, r0
	cmpeq	r5, r8
	bne _a02808C
	rsb	r0, r4, r4, lsl #4
	mov	r2, #45	@ 0x2d
	add	r0, r0, r0, lsl #1
	add	r1, r0, sl
	add	r0, r0, r6
	add	r0, r0, #276	@ 0x114
	add	r1, r1, #276	@ 0x114
	/* 28080: blx	0x53f58 */
	.word 0xFA00AFB4
	cmp	r0, #0
	beq _a02820C
	ldr	r0, [pc, #844]	@ 0x283e0
	add	r1, r0, #28
	ldrh	r2, [r0, #2]
	ldrh	r1, [r1, #2]
	ldrh	r0, [r0]
	add	r1, r1, r2
	uxth	r1, r1
	strd	r0, [sp]
	ldr	r0, [pc, #816]	@ 0x283e4
	ldrh	r2, [fp, #2]
	ldrh	r1, [r0, #2]
	ldrh	r3, [r0]
	mla	r1, r2, r4, r1
	ldr	r0, [sp, #20]
	uxth	r2, r1
	movw	r1, #19049	@ 0x4a69
	bl _a034B28
	rsb	r0, r4, r4, lsl #4
	add	r0, r0, r0, lsl #1
	add	r0, r0, r6
	ldrb	r1, [r0, #276]	@ 0x114
	ubfx	r1, r1, #6, #1
	str	r1, [sp]
	ldrb	r1, [r0, #277]	@ 0x115
	tst	r1, #31
	beq _a0281D0
	mov	r2, #4
	add	r1, pc, #744	@ 0x2e8
	add	r0, r0, #300	@ 0x12c
	/* 28100: blx	0x53f58 */
	.word 0xFA00AF94
	cmp	r0, #0
	beq _a028118
	cmp	r5, #3
	beq _a028168
	b _a028184
	mov	r1, r6
	mov	r0, r4
	bl _a027E58
	cmp	r5, #2
	cmpeq	r4, r7
	bne _a0281D0
	mov	r1, #3
	ldr	r2, [pc, #692]	@ 0x283f0
	ldrh	r0, [r2, #2]
	strd	r0, [sp]
	sub	r0, r2, #4
	ldrh	r3, [fp, #2]
	ldrh	r1, [r0, #2]
	mla	r1, r3, r4, r1
	ldrh	r3, [r2]
	ldrh	r2, [r0]
	ldr	r0, [sp, #20]
	uxth	r1, r1
	bl _a035868
	b _a0281D0
	ldr	r0, [sp]
	cmp	r0, #0
	beq _a028184
	mov	r1, r6
	mov	r0, r4
	bl _a027CB8
	b _a0281D0
	mov	r1, r6
	mov	r0, r4
	bl _a027B50
	cmp	r5, #2
	cmpeq	r4, r7
	bne _a0281D0
	mov	r1, #3
	ldr	r2, [pc, #568]	@ 0x283e0
	ldrh	r0, [r2, #2]
	strd	r0, [sp]
	sub	r0, r2, #4
	ldrh	r3, [fp, #2]
	ldrh	r1, [r0, #2]
	mla	r1, r3, r4, r1
	ldrh	r3, [r2]
	ldrh	r2, [r0]
	ldr	r0, [sp, #20]
	uxth	r1, r1
	bl _a035868
	cmp	r4, #4
	beq _a02820C
	movw	r1, #2081	@ 0x821
	ldr	r2, [pc, #528]	@ 0x283f4
	ldrb	r0, [r2, #2]
	strd	r0, [sp]
	sub	r0, r2, #4
	ldrh	r3, [fp, #2]
	ldrh	r1, [r0, #2]
	mla	r1, r3, r4, r1
	ldrh	r3, [r2]
	ldrh	r2, [r0]
	ldr	r0, [sp, #20]
	uxth	r1, r1
	bl _a034F74
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #5
	bcc _a02804C
	cmp	r9, #0
	bne _a028248
	ldr	r0, [pc, #460]	@ 0x283f8
	ldrb	r1, [r6, #148]	@ 0x94
	ldrb	r2, [r0, #148]	@ 0x94
	cmp	r1, r2
	bne _a028248
	ldrb	r1, [r6, #149]	@ 0x95
	ldrb	r0, [r0, #149]	@ 0x95
	cmp	r1, r0
	beq _a02832C
	ldr	r0, [sp, #12]
	movw	r3, #2081	@ 0x821
	mov	r1, #5
	str	r1, [sp, #12]
	str	r0, [sp, #4]
	ldr	r0, [pc, #408]	@ 0x283fc
	str	r3, [sp, #16]
	ldrh	r1, [r0, #2]
	str	r1, [sp]
	ldrh	r3, [r0]
	sub	r0, r0, #4
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #20]
	bl _a035890
	ldr	r4, [pc, #372]	@ 0x28400
	mov	sl, #60	@ 0x3c
	mov	r7, #98	@ 0x62
	str	sl, [sp, #4]
	str	r7, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #20]
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	bl _a034B28
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r3, [pc, #328]	@ 0x28404
	ldr	r0, [sp, #20]
	bl _a034DA0
	add	r0, r4, #4
	ldr	r3, [pc, #316]	@ 0x28408
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #20]
	bl _a034DA0
	add	r4, r4, #8
	str	r7, [sp]
	str	sl, [sp, #4]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	ldr	r0, [sp, #20]
	bl _a034B28
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r3, [pc, #252]	@ 0x28404
	ldr	r0, [sp, #20]
	bl _a034DA0
	add	r0, r4, #4
	ldr	r3, [pc, #244]	@ 0x2840c
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #20]
	bl _a034DA0
	cmp	r9, #0
	bne _a028334
	cmp	r5, r8
	beq _a0283C4
	ldrb	r0, [r6, #147]	@ 0x93
	cmp	r0, #0
	bne _a0283C4
	ldr	r6, [pc, #200]	@ 0x28410
	sub	r4, r6, #4
	ldrh	r1, [r6, #2]
	ldrh	r0, [r6]
	strd	r0, [sp]
	movw	r1, #12678	@ 0x3186
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	ldr	r0, [sp, #20]
	bl _a034B28
	sub	r0, r6, #44	@ 0x2c
	ldr	r1, [pc, #160]	@ 0x28414
	ldrh	r0, [r0]
	strd	r0, [sp]
	sub	r0, r6, #48	@ 0x30
	add	r1, pc, #148	@ 0x94
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #20]
	bl _a0352A4
	cmp	r5, #4
	cmpne	r5, #1
	beq _a028420
	mov	r1, #1
	ldrh	r0, [r6, #2]
	movw	r2, #2081	@ 0x821
	str	r2, [sp, #8]
	strd	r0, [sp]
	ldrh	r3, [r6]
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r0, [sp, #20]
	bl _a035760
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r0, r0, r0, lsr #11
	/* 283D0: @ <UNDEFINED> instruction: 0x208005b0 */
	.word 0x208005B0
	addcs	r2, r0, r4, lsl #13
	addcs	r1, r0, r0, asr #10
	andscs	ip, r6, r8, ror #31
	umullcs	r0, r0, r0, r5	@ <UNPREDICTABLE>
	addcs	r0, r0, ip, lsl #11
	strbmi	r4, [lr, #-3908]	@ 0xfffff0bc
	andeq	r0, r0, r0
	addcs	r0, r0, r4, asr #11
	addcs	r0, r0, ip, lsr #11
	addscs	ip, r5, r2, ror #22
	addcs	r0, r0, r4, lsl #11
	addcs	r0, r0, r0, ror r5
	andscs	sp, r6, r8, lsr #32
	andscs	sp, r6, r8, lsr r0
	andscs	sp, r6, r8, asr #32
	umullcs	r0, r0, r8, r5	@ <UNPREDICTABLE>
	addcs	r0, r0, ip, lsr pc
	/* 28418: blmi	0x10f8928 */
	.word 0x4B434142
	andeq	r0, r0, r0
	ldrh	r0, [r6, #2]
	mov	r1, #3
	strd	r0, [sp]
	ldrh	r3, [r6]
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r0, [sp, #20]
	bl _a035868
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_028448 @ 0x028448 (404 B) ---- */
	.section .t028448,"ax",%progbits
	.global _f028448
_f028448:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	ldr	r0, [pc, #-2344]	@ 0x27b30
	sub	sp, sp, #36	@ 0x24
	mov	r5, r2
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #28]
	cmp	r5, #0
	ldrb	r1, [r6, #151]	@ 0x97
	ldrb	r0, [r6, #150]	@ 0x96
	lsr	r7, r1, #4
	and	r8, r0, #15
	ldrb	r0, [r4, #150]	@ 0x96
	ldrb	r1, [r4, #151]	@ 0x97
	and	r0, r0, #15
	cmpeq	r8, r0
	lsr	r1, r1, #4
	cmpeq	r7, r1
	bne _a0284B4
	mov	r2, #104	@ 0x68
	add	r1, r4, #172	@ 0xac
	add	r0, r6, #172	@ 0xac
	/* 284A8: blx	0x53f58 */
	.word 0xFA00AEAA
	cmp	r0, #0
	beq _a028594
	mov	r5, #0
	ldr	sl, [pc, #1652]	@ 0x28b34
	ldr	fp, [pc, #1652]	@ 0x28b38
	add	r0, r5, r5, lsl #2
	add	r4, sl, r0, lsl #1
	ldrh	r1, [r4, #6]
	ldrh	r0, [r4, #4]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	ldr	r0, [sp, #28]
	bl _a034B28
	ldr	r9, [pc, #-3088]	@ 0x278e0
	cmp	r5, r7
	bne _a02851C
	cmp	r8, #0
	beq _a02859C
	ldrh	r1, [r4, #6]
	ldrh	r0, [r4, #4]
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	ldr	r0, [sp, #28]
	bl _a034B28
	mov	r0, #0
	mov	r2, #13
	str	r0, [sp, #12]
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	str	r0, [sp, #24]
	add	r0, r5, r5, lsl #2
	add	r0, r0, r5, lsl #3
	add	r0, r0, r6
	add	r1, r0, #172	@ 0xac
	add	r0, sp, #12
	bl _a05405C
	mov	r0, #15
	str	r9, [sp, #4]
	str	r0, [sp]
	ldrh	r0, [r4]
	ldrh	r1, [fp]
	add	r0, r0, r1
	ldrh	r1, [fp, #2]
	uxth	r3, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, r1
	add	r1, sp, #12
	uxth	r2, r0
	ldr	r0, [sp, #28]
	bl _a035390
	add	r0, r5, #1
	and	r5, r0, #255	@ 0xff
	cmp	r5, #7
	bcc _a0284C0
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r3, [pc, #1424]	@ 0x28b3c
	ldr	r0, [sp, #28]
	bl _a034DA0
	ldrh	r0, [r4, #6]
	movw	r1, #2081	@ 0x821
	movw	r2, #19049	@ 0x4a69
	str	r2, [sp, #8]
	strd	r0, [sp]
	ldrh	r3, [r4, #4]
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r0, [sp, #28]
	bl _a034D34
	b _a02851C

/* ---- f_0285DC @ 0x0285DC (4 B) ---- */
	.section .t0285DC,"ax",%progbits
	.global _f0285DC
_f0285DC:
	ldr	r0, [pc, #-2740]	@ 0x27b30

/* ---- f_0285E0 @ 0x0285E0 (180 B) ---- */
	.section .t0285E0,"ax",%progbits
	.global _f0285E0
_f0285E0:
	push	{r4, lr}
	sub	sp, sp, #8
	ldr	r0, [r0]
	bl _a031DAC
	mov	r1, #480	@ 0x1e0
	mov	r4, r0
	mov	r0, #800	@ 0x320
	mov	r3, #0
	strd	r0, [sp]
	mov	r2, r3
	movw	r1, #2081	@ 0x821
	mov	r0, r4
	bl _a034B28
	ldr	r0, [pc, #1316]	@ 0x28b40
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	mov	r0, r4
	ldr	r1, [pc, #1300]	@ 0x28b44
	ldrh	r3, [r1]
	ldrh	r2, [r1, #2]
	movw	r1, #12678	@ 0x3186
	bl _a034B28
	ldr	r0, [pc, #1284]	@ 0x28b48
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	mov	r0, r4
	ldr	r1, [pc, #1268]	@ 0x28b4c
	ldrh	r3, [r1]
	ldrh	r2, [r1, #2]
	movw	r1, #2081	@ 0x821
	bl _a034B28
	ldr	r0, [pc, #1252]	@ 0x28b50
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #1236]	@ 0x28b54
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	mov	r0, r4
	bl _a034B28
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_028694 @ 0x028694 (264 B) ---- */
	.section .t028694,"ax",%progbits
	.global _f028694
_f028694:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #-2932]	@ 0x27b30
	sub	sp, sp, #36	@ 0x24
	mov	r5, r2
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r5, #0
	mov	r7, r0
	beq _a0286C8
	bl _a0285DC
	b _a0286E0
	mov	r2, #20
	add	r1, r6, #152	@ 0x98
	add	r0, r4, #152	@ 0x98
	/* 286D4: blx	0x53f58 */
	.word 0xFA00AE1F
	cmp	r0, #0
	beq _a028748
	ldr	r0, [pc, #1116]	@ 0x28b44
	ldr	r3, [pc, #1132]	@ 0x28b58
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	mov	r0, r7
	bl _a034DA0
	mov	r1, #0
	mov	r2, #20
	str	r1, [sp, #8]
	add	r0, sp, #8
	str	r1, [sp, #12]
	str	r1, [sp, #16]
	str	r1, [sp, #20]
	str	r1, [sp, #24]
	str	r1, [sp, #28]
	add	r1, r4, #152	@ 0x98
	bl _a05405C
	ldr	r1, [pc, #-3660]	@ 0x278e0
	mov	r0, #15
	strd	r0, [sp]
	add	r1, sp, #8
	ldr	r0, [pc, #1056]	@ 0x28b5c
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	mov	r0, r7
	bl _a0354C0
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a028448
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #0
	beq _a028784
	cmp	r0, #1
	bne _a02877C
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a027920
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, pc}
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a027FB4
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, pc}

/* ---- f_02879C @ 0x02879C (184 B) ---- */
	.section .t02879C,"ax",%progbits
	.global _f02879C
_f02879C:
	push	{r4, r5, r6, lr}
	movs	r4, r2
	sub	sp, sp, #32
	mov	r5, r1
	mov	r6, r0
	beq _a028820
	mov	r3, #0
	mov	r0, #800	@ 0x320
	strh	r3, [sp, #28]
	mov	r2, #1
	strh	r0, [sp, #30]
	mov	r0, #480	@ 0x1e0
	strh	r3, [sp, #24]
	mov	r1, #5
	strh	r3, [sp, #12]
	strh	r0, [sp, #26]
	add	r0, sp, #24
	strb	r3, [sp, #14]
	str	r0, [sp]
	mov	r0, #255	@ 0xff
	strb	r0, [sp, #15]
	add	r0, sp, #12
	strb	r3, [sp, #16]
	str	r0, [sp, #4]
	mov	r0, #0
	str	r3, [sp, #8]
	mov	r3, sp
	bl _a032B14
	mov	r2, #1
	mov	r3, sp
	mov	r1, #5
	mov	r0, r2
	bl _a032B14
	ldrb	r3, [r6, #147]	@ 0x93
	ldrb	r0, [r5, #147]	@ 0x93
	cmp	r3, r0
	movne	r4, #1
	cmp	r3, #0
	cmpne	r3, #1
	bne _a02884C
	mov	r2, r4
	mov	r1, r5
	mov	r0, r6
	bl _a028694
	add	sp, sp, #32
	pop	{r4, r5, r6, pc}

/* ---- f_028854 @ 0x028854 (812 B) ---- */
	.section .t028854,"ax",%progbits
	.global _f028854
_f028854:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, #0
	sub	sp, sp, #60	@ 0x3c
	add	r1, pc, #760	@ 0x2f8
	str	r4, [sp]
	str	r4, [sp, #4]
	str	r4, [sp, #8]
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	str	r4, [sp, #24]
	str	r4, [sp, #28]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	str	r4, [sp, #40]	@ 0x28
	str	r4, [sp, #44]	@ 0x2c
	ldrb	r0, [r0, #36]	@ 0x24
	lsr	r5, r0, #4
	and	r0, r0, #15
	add	r8, r0, #1
	ldr	r0, [pc, #-1204]	@ 0x283f8
	mov	r2, r8
	ldrb	r9, [r0, #45]	@ 0x2d
	add	r0, sp, #16
	/* 288B4: blx	0x538e4 */
	.word 0xFA00AC0A
	ldr	r7, [pc, #684]	@ 0x28b6c
	cmp	r5, #1
	mov	r6, #1
	beq _a0288E8
	cmp	r5, #2
	beq _a0289F0
	cmp	r5, #0
	beq _a028A9C
	bl _a005C64
	cmp	r0, #0
	beq _a028A9C
	b _a028AB4
	ldrb	r0, [r7, #15]
	cmp	r0, #0
	bne _a0288D8
	ldrb	r0, [r7, #16]
	cmp	r0, #1
	bne _a028910
	ldrb	r0, [r7, #19]
	cmp	r0, r8
	beq _a0289C4
	bl _a005C70
	ldr	r0, [pc, #600]	@ 0x28b70
	mov	r2, #2
	strb	r8, [r7, #19]
	mov	r1, #100	@ 0x64
	bl _a005A44
	cmp	r0, #0
	ble _a028A48
	strb	r4, [sp, #48]	@ 0x30
	strb	r4, [sp, #52]	@ 0x34
	ldrb	r0, [sp, #52]	@ 0x34
	cmp	r0, #5
	ldrcc	r4, [pc, #556]	@ 0x28b70
	bcs _a028980
	ldrb	r0, [sp, #52]	@ 0x34
	mov	r2, #7
	add	r1, r0, r0, lsl #2
	add	r0, r1, r0, lsl #3
	add	r1, sp, #16
	add	r0, r4, r0, lsl #2
	/* 2895C: blx	0x53f58 */
	.word 0xFA00AD7D
	cmp	r0, #0
	ldrb	r0, [sp, #52]	@ 0x34
	beq _a0289A0
	add	r0, r0, #1
	strb	r0, [sp, #52]	@ 0x34
	ldrb	r0, [sp, #52]	@ 0x34
	cmp	r0, #5
	bcc _a028944
	ldrb	r0, [sp, #48]	@ 0x30
	cmp	r0, #0
	mvneq	r0, #3
	beq _a028A48
	ldrb	r0, [r7, #16]
	cmp	r0, #0
	beq _a0289CC
	b _a0289D8
	add	r1, r0, r0, lsl #2
	add	r0, r1, r0, lsl #3
	add	r0, r4, r0, lsl #2
	ldr	r0, [r0, #48]	@ 0x30
	cmp	r0, #0
	strbeq	r6, [sp, #48]	@ 0x30
	beq _a028980
	mvn	r0, #6
	bl _a024480
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mov	r1, #1
	mov	r0, r1
	bl _a0245C4
	mov	r1, #2
	add	r0, sp, #16
	bl _a005F50
	strb	r6, [r7, #16]
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	ldrb	r0, [r7, #15]
	cmp	r0, #0
	bne _a0288D8
	cmp	r9, #12
	ldrcc	pc, [pc, r9, lsl #2]
	b _a0289C4
	andscs	r8, r2, r8, lsr sl
	andscs	r8, r2, r8, lsr sl
	andscs	r8, r2, r4, asr #19
	andscs	r8, r2, r4, asr #19
	andscs	r8, r2, r8, lsr sl
	andscs	r8, r2, r8, lsr sl
	andscs	r8, r2, r8, lsr sl
	andscs	r8, r2, r8, lsr sl
	andscs	r8, r2, r4, asr #19
	andscs	r8, r2, r4, asr #19
	andscs	r8, r2, r8, lsr sl
	andscs	r8, r2, r8, lsr sl
	bl _a0040B4
	cmp	r0, #0
	mvnne	r0, #2
	beq _a028A54
	bl _a024480
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	mov	r1, #1
	mov	r0, #2
	bl _a0245C4
	ldr	r0, [pc, #268]	@ 0x28b74
	bl _a034968
	mov	r3, r0
	add	r2, pc, #260	@ 0x104
	mov	r1, #16
	mov	r0, sp
	/* 28A78: blx	0x5390c */
	.word 0xFA00ABA3
	mov	r3, #2
	mov	r2, r9
	mov	r1, sp
	add	r0, sp, #16
	bl _a005DD4
	strb	r6, [r7, #15]
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	ldrb	r0, [r7, #16]
	cmp	r0, #1
	beq _a028AD0
	ldrb	r0, [r7, #15]
	cmp	r0, #1
	beq _a028AD0
	cmp	r5, #0
	bne _a0289C4
	bl _a005DB8
	cmp	r0, #0
	/* 28AC4: blne	0x5dc4 */
	.word 0x1BFF74BE
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	bl _a005DB8
	cmp	r0, #0
	beq _a028AF4
	bl _a005DB8
	bl _a024480
	str	r4, [r7, #916]	@ 0x394
	bl _a005DC4
	strb	r4, [r7, #16]
	b _a028B18
	ldrb	r0, [r7, #16]
	cmp	r0, #1
	bne _a028B08
	bl _a005C70
	strb	r4, [r7, #16]
	ldrb	r0, [r7, #15]
	cmp	r0, #1
	bne _a028B1C
	bl _a005F1C
	strb	r4, [r7, #15]
	mov	r1, #0
	mov	r0, r1
	bl _a0245C4
	strb	r4, [r7, #14]
	add	sp, sp, #60	@ 0x3c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	andscs	sp, r6, r8, asr r0
	addcs	r0, r0, r4, ror #10
	andscs	sp, r6, r8
	addcs	r0, r0, ip, asr #10
	addcs	r0, r0, r4, asr #10
	addcs	r0, r0, r4, asr r5
	addcs	r0, r0, r0, asr r5
	addcs	r0, r0, ip, asr r5
	addcs	r0, r0, r8, asr r5
	/* 28B58: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r8, asr #10
	svcpl	0x0047534d
	strtvs	r4, [r5], #-2115	@ 0xfffff7bd
	andeq	r0, r0, r0
	addcs	r0, r0, ip, lsl #8
	addscs	sp, r5, ip, asr r2
	/* 28B74: @ <UNDEFINED> instruction: 0x2095cbdd */
	.word 0x2095CBDD
	ldrtvs	r3, [r8], #-37	@ 0xffffffdb
	andeq	r0, r0, r0

/* ---- f_028B80 @ 0x028B80 (2132 B) ---- */
	.section .t028B80,"ax",%progbits
	.global _f028B80
_f028B80:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	ldr	r0, [pc, #1388]	@ 0x290fc
	sub	sp, sp, #52	@ 0x34
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	ldr	r0, [pc, #1372]	@ 0x29100
	ldr	r0, [r0]
	bl _a031DAC
	ldr	r5, [pc, #-68]	@ 0x28b6c
	str	r0, [sp, #40]	@ 0x28
	ldrb	r0, [r5, #14]
	cmp	r0, #0
	cmpne	r0, #2
	bne _a028D20
	bl _a005C64
	cmp	r0, #0
	bne _a028C0C
	bl _a005DB8
	cmp	r0, #0
	bne _a028C0C
	ldrb	r0, [r6, #45]	@ 0x2d
	cmp	r0, #0
	cmpne	r0, #1
	beq _a028C00
	cmp	r0, #4
	cmpne	r0, #5
	beq _a028C00
	cmp	r0, #6
	cmpne	r0, #7
	bne _a028C0C
	bl _a004094
	cmp	r0, #0
	beq _a028D18
	mov	r0, #2
	strb	r0, [r5, #14]
	cmp	r4, #0
	beq _a028C9C
	mov	r2, #604	@ 0x25c
	str	r2, [sp]
	mov	r1, #210	@ 0xd2
	str	r0, [sp, #8]
	mov	r3, #98	@ 0x62
	ldr	r0, [sp, #40]	@ 0x28
	mov	r2, #109	@ 0x6d
	str	r1, [sp, #4]
	movw	r1, #2081	@ 0x821
	bl _a034C0C
	mov	r1, #206	@ 0xce
	mov	r0, #600	@ 0x258
	mov	r3, #100	@ 0x64
	mov	r2, #111	@ 0x6f
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034B28
	mov	r1, #23
	movw	r0, #589	@ 0x24d
	mov	r3, #105	@ 0x69
	mov	r2, #116	@ 0x74
	strd	r0, [sp]
	movw	r1, #12678	@ 0x3186
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034B28
	ldr	r0, [pc, #1144]	@ 0x29104
	ldr	r3, [pc, #1144]	@ 0x29108
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	ldr	r8, [pc, #1128]	@ 0x2910c
	mov	r1, #18
	mov	r0, #122	@ 0x7a
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [sp, #40]	@ 0x28
	ldrh	r3, [r8]
	ldrh	r2, [r8, #2]
	bl _a034B28
	mov	r1, #24
	mov	r0, #68	@ 0x44
	add	r7, r8, #4
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldrh	r3, [r7]
	ldrh	r2, [r7, #2]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034B28
	ldrb	r0, [r6, #172]	@ 0xac
	mov	r5, #0
	tst	r0, #12
	beq _a028D9C
	tst	r0, #8
	beq _a028D28
	ldr	r0, [sp, #40]	@ 0x28
	ldrb	r4, [r6, #179]	@ 0xb3
	ldrh	r2, [r8]
	ldrh	r1, [r8, #2]
	ldr	r3, [pc, #1020]	@ 0x29110
	bl _a034DA0
	b _a028D40
	mvn	r0, #0
	bl _a024480
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r4, [r6, #178]	@ 0xb2
	ldrh	r2, [r8]
	ldrh	r1, [r8, #2]
	ldr	r3, [pc, #984]	@ 0x29114
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	cmp	r4, #100	@ 0x64
	str	r5, [sp, #12]
	movhi	r4, #100	@ 0x64
	str	r5, [sp, #16]
	mov	r2, r4
	add	r1, pc, #956	@ 0x3bc
	add	r0, sp, #12
	str	r5, [sp, #20]
	str	r5, [sp, #24]
	str	r5, [sp, #28]
	str	r5, [sp, #32]
	str	r5, [sp, #36]	@ 0x24
	/* 28D70: blx	0x538e4 */
	.word 0xFA00AADB
	ldr	r1, [pc, #928]	@ 0x2911c
	mov	r0, #37	@ 0x25
	strb	r0, [sp, #15]
	mov	r0, #17
	strd	r0, [sp]
	add	r1, sp, #12
	ldrh	r3, [r7]
	ldrh	r2, [r7, #2]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a0352A4
	ldrb	r0, [r6, #172]	@ 0xac
	mov	r4, #0
	and	r7, r0, #3
	ldrb	r0, [r6, #175]	@ 0xaf
	str	r0, [sp, #48]	@ 0x30
	mov	r0, #0
	str	r0, [sp, #8]
	mov	fp, r0
	mov	r8, r0
	ldr	r0, [sp, #48]	@ 0x30
	add	r1, r4, #1
	cmp	r1, r0
	bne _a028E30
	cmp	r7, #0
	ldr	r3, [pc, #836]	@ 0x29120
	beq _a028E1C
	ldr	r5, [pc, #832]	@ 0x29124
	ldr	r8, [pc, #832]	@ 0x29128
	add	r0, r3, #420	@ 0x1a4
	add	fp, r3, #80	@ 0x50
	add	r0, r0, r4, lsl #3
	ldr	r9, [r0, #4]
	add	r0, r3, #48	@ 0x30
	str	r0, [sp, #8]
	add	r1, r4, r4, lsl #2
	ldr	r0, [pc, #804]	@ 0x2912c
	add	r0, r0, r1, lsl #1
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	b _a028E94
	ldr	r0, [pc, #780]	@ 0x29130
	ldr	r5, [pc, #780]	@ 0x29134
	add	r0, r0, r4, lsl #3
	ldr	r9, [r0, #4]
	b _a028DFC
	cmp	r7, #0
	beq _a028ED8
	ldr	r0, [pc, #760]	@ 0x29138
	ldr	r5, [pc, #736]	@ 0x29124
	ldr	r8, [pc, #736]	@ 0x29128
	ldr	r9, [r0, r4, lsl #3]
	sub	r0, r0, #388	@ 0x184
	add	fp, r0, #64	@ 0x40
	str	r0, [sp, #8]
	ldr	r0, [pc, #720]	@ 0x2912c
	add	r1, r4, r4, lsl #2
	add	sl, r0, r1, lsl #1
	ldrh	r1, [sl, #6]
	ldrh	r0, [sl, #4]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [sl]
	ldrh	r2, [sl, #2]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034B28
	ldrh	r2, [sl]
	ldrh	r1, [sl, #2]
	ldr	r3, [pc, #684]	@ 0x2913c
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	ldr	r0, [pc, #656]	@ 0x2912c
	add	sl, r4, r4, lsl #2
	ldrh	r2, [r5]
	mov	r3, r9
	add	r0, r0, sl, lsl #1
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	cmp	r7, #1
	beq _a028EE8
	b _a028F78
	ldr	r0, [pc, #592]	@ 0x29130
	ldr	r5, [pc, #592]	@ 0x29134
	ldr	r9, [r0, r4, lsl #3]
	b _a028E54
	ldrb	r1, [r6, #173]	@ 0xad
	mov	r0, #1
	lsl	r5, r0, r4
	tst	r1, r5
	beq _a028F34
	ldr	r0, [pc, #572]	@ 0x29140
	ldr	r1, [pc, #572]	@ 0x29144
	add	r0, r0, sl, lsl #1
	ldrh	r2, [r0]
	ldrh	r3, [r1]
	ldrh	r0, [r0, #2]
	ldrh	r1, [r1, #2]
	add	r2, r2, r3
	ldr	r3, [sp, #8]
	uxth	r2, r2
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	ldrb	r0, [r6, #174]	@ 0xae
	tst	r0, r5
	beq _a028F78
	ldr	r0, [pc, #504]	@ 0x29140
	ldr	r1, [pc, #508]	@ 0x29148
	add	r0, r0, sl, lsl #1
	ldrh	r2, [r0]
	ldrh	r3, [r1]
	ldrh	r0, [r0, #2]
	ldrh	r1, [r1, #2]
	add	r2, r2, r3
	mov	r3, fp
	uxth	r2, r2
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	cmp	r8, #0
	beq _a02902C
	mov	r0, #0
	str	r0, [sp, #12]
	cmp	r7, #1
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	str	r0, [sp, #24]
	str	r0, [sp, #28]
	str	r0, [sp, #32]
	str	r0, [sp, #36]	@ 0x24
	bne _a028FD8
	ldrb	r1, [r6, #177]	@ 0xb1
	mov	r0, #1
	tst	r1, r0, lsl r4
	beq _a028FD8
	mov	r5, #32
	strb	r5, [sp, #12]
	mov	r2, #127	@ 0x7f
	mov	r1, #6
	add	r0, sp, #13
	/* 28FCC: blx	0x54138 */
	.word 0xFA00AC59
	strb	r5, [sp, #19]
	b _a028FE8
	add	r0, r6, r4, lsl #3
	add	r1, r0, #187	@ 0xbb
	add	r0, sp, #12
	bl _a0623B4
	mov	r0, #13
	ldr	r1, [pc, #344]	@ 0x2914c
	str	r0, [sp]
	ldr	r0, [pc, #324]	@ 0x29140
	str	r8, [sp, #4]
	ldrh	r3, [r1]
	add	r0, r0, sl, lsl #1
	ldrh	r1, [r1, #2]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r2, r2, r3
	uxth	r3, r2
	add	r0, r0, r1
	add	r1, sp, #12
	uxth	r2, r0
	ldr	r0, [sp, #40]	@ 0x28
	bl _a0352A4
	add	r4, r4, #1
	cmp	r4, #4
	ble _a028DB0
	mov	r4, #6
	ldr	sl, [pc, #268]	@ 0x29150
	sub	r9, sl, #300	@ 0x12c
	sub	r5, sl, #130	@ 0x82
	cmp	r7, #0
	beq _a0291CC
	cmp	r7, #1
	cmpeq	r4, #6
	beq _a02928C
	add	r0, r4, r4, lsl #2
	add	r0, r9, r0, lsl #1
	ldrh	r2, [r0, #6]
	ldrh	r1, [r0, #4]
	str	r2, [sp, #4]
	str	r1, [sp]
	movw	r1, #19049	@ 0x4a69
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034B28
	add	r4, r4, #1
	cmp	r4, #7
	ble _a029048
	ldr	r0, [sp, #48]	@ 0x30
	ldr	r4, [pc, #180]	@ 0x29154
	mov	r7, #60	@ 0x3c
	mov	r5, #110	@ 0x6e
	cmp	r0, #6
	beq _a02937C
	str	r5, [sp]
	ldr	r0, [sp, #40]	@ 0x28
	mov	r3, #105	@ 0x69
	mov	r2, #252	@ 0xfc
	movw	r1, #2081	@ 0x821
	str	r7, [sp, #4]
	bl _a034B28
	ldr	r3, [pc, #108]	@ 0x2913c
	mov	r2, #105	@ 0x69
	ldr	r0, [sp, #40]	@ 0x28
	mov	r1, #252	@ 0xfc
	bl _a034DA0
	ldrh	r0, [r4]
	ldr	r3, [pc, #112]	@ 0x29158
	add	r0, r0, #105	@ 0x69
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #252	@ 0xfc
	uxth	r1, r0
	b _a02915C
	addcs	r4, r3, r8, lsr #24
	addcs	r4, r3, ip, lsr #24
	addcs	r0, r0, r4, asr #14
	andscs	lr, r6, ip, lsr #32
	addcs	r0, r0, r8, asr #14
	andscs	lr, r6, ip, lsr r0
	andscs	lr, r6, ip, lsl r0
	rsbeq	r3, r4, r5, lsr #6
	addcs	r3, r0, r4, ror #4
	andscs	sp, r6, ip, lsr #31
	addcs	r0, r0, r4, asr r7
	/* 29128: strdcs	r3, [r0], r4 */
	.word 0x208033F4
	andscs	lr, r6, ip, asr #32
	andscs	lr, r6, r8, lsr #2
	addcs	r0, r0, r0, asr r7
	andscs	lr, r6, r0, asr r1
	/* 2913C: mulscs	r6, ip, pc	@ <UNPREDICTABLE> */
	.word 0x2016DF9C
	ldrhcs	lr, [r6], -sl
	addcs	r0, r0, r8, asr r7
	addcs	r0, r0, ip, asr r7
	addcs	r0, r0, r0, ror #14
	andscs	lr, r6, r8, ror r1
	addcs	r0, r0, r0, ror r7
	andscs	sp, r6, ip, ror #31
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	str	r5, [sp]
	movw	r3, #585	@ 0x249
	ldr	r0, [sp, #40]	@ 0x28
	mov	r2, #252	@ 0xfc
	movw	r1, #2081	@ 0x821
	str	r7, [sp, #4]
	bl _a034B28
	ldr	r3, [pc, #-76]	@ 0x2913c
	movw	r2, #585	@ 0x249
	ldr	r0, [sp, #40]	@ 0x28
	mov	r1, #252	@ 0xfc
	bl _a034DA0
	ldrh	r0, [r4]
	movw	r1, #585	@ 0x249
	ldr	r3, [pc, #532]	@ 0x293b8
	add	r0, r0, r1
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #252	@ 0xfc
	uxth	r1, r0
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	mov	r0, r6
	bl _a028854
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #48]	@ 0x30
	add	r1, r4, #1
	cmp	r1, r0
	bne _a029204
	add	r0, sl, r4, lsl #3
	ldr	r3, [pc, #-200]	@ 0x29120
	ldr	fp, [r0, #-44]	@ 0xffffffd4
	add	r0, r4, r4, lsl #2
	add	r0, r9, r0, lsl #1
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	b _a029250
	ldr	r0, [pc, #-208]	@ 0x2913c
	str	r0, [sp, #44]	@ 0x2c
	add	r0, sl, r4, lsl #3
	ldr	fp, [r0, #-48]	@ 0xffffffd0
	add	r0, r4, r4, lsl #2
	add	r8, r9, r0, lsl #1
	ldrh	r1, [r8, #6]
	ldrh	r0, [r8, #4]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r8]
	ldrh	r2, [r8, #2]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034B28
	ldrh	r2, [r8]
	ldrh	r1, [r8, #2]
	ldr	r0, [sp, #40]	@ 0x28
	ldr	r3, [sp, #44]	@ 0x2c
	bl _a034DA0
	ldr	r1, [pc, #356]	@ 0x293bc
	add	r0, r4, r4, lsl #2
	add	r0, r9, r0, lsl #1
	ldrh	r2, [r0]
	ldrh	r3, [r1]
	ldrh	r0, [r0, #2]
	ldrh	r1, [r1, #2]
	add	r2, r2, r3
	mov	r3, fp
	uxth	r2, r2
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	b _a029088
	ldr	r1, [pc, #-340]	@ 0x29140
	ldrh	r0, [r5, #4]
	ldrh	r1, [r1, #66]	@ 0x42
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r5]
	ldrh	r2, [r5, #2]
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034B28
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #-388]	@ 0x2913c
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	ldr	r0, [pc, #244]	@ 0x293c0
	ldrh	r1, [r5]
	ldr	r3, [pc, #240]	@ 0x293c4
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	mov	r0, #0
	str	r0, [sp, #12]
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	str	r0, [sp, #24]
	str	r0, [sp, #28]
	str	r0, [sp, #32]
	str	r0, [sp, #36]	@ 0x24
	add	r0, r6, #181	@ 0xb5
	bl _a034940
	uxth	r2, r0
	movw	r0, #9999	@ 0x270f
	add	r1, pc, #156	@ 0x9c
	cmp	r2, r0
	add	r0, sp, #12
	movwhi	r2, #9999	@ 0x270f
	/* 29334: blx	0x538e4 */
	.word 0xFA00A96A
	ldr	r1, [pc, #-536]	@ 0x29128
	mov	r0, #13
	strd	r0, [sp]
	ldr	r0, [pc, #-524]	@ 0x29140
	ldrh	r1, [r0, #60]	@ 0x3c
	ldr	r0, [pc, #124]	@ 0x293d0
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r3, r1
	ldrh	r1, [r5, #2]
	add	r0, r0, r1
	add	r1, sp, #12
	uxth	r2, r0
	ldr	r0, [sp, #40]	@ 0x28
	bl _a0352A4
	b _a029088
	ldr	r3, [pc, #-612]	@ 0x29120
	mov	r2, #105	@ 0x69
	ldr	r0, [sp, #40]	@ 0x28
	mov	r1, #252	@ 0xfc
	bl _a034DA0
	ldrh	r0, [r4]
	ldr	r3, [pc, #-580]	@ 0x29158
	add	r0, r0, #105	@ 0x69
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #252	@ 0xfc
	uxth	r1, r0
	ldr	r0, [sp, #40]	@ 0x28
	bl _a034DA0
	b _a029164
	andscs	sp, r6, ip, lsl #31
	addcs	r0, r0, r4, ror #14
	addcs	r0, r0, r8, ror #14
	/* 293C4: @ <UNDEFINED> instruction: 0x2016dfbc */
	.word 0x2016DFBC
	ldrtvs	r3, [r4], #-37	@ 0xffffffdb
	andeq	r0, r0, r0
	addcs	r0, r0, ip, ror #14

/* ---- f_0293D4 @ 0x0293D4 (172 B) ---- */
	.section .t0293D4,"ax",%progbits
	.global _f0293D4
_f0293D4:
	ldr	r2, [pc, #2608]	@ 0x29e0c
	mov	r3, #4
	push	{r4, r5}
	cmp	r0, r2
	movlt	r0, r2
	blt _a0293F8
	movw	r2, #9999	@ 0x270f
	cmp	r2, r0
	movwlt	r0, #9999	@ 0x270f
	cmp	r0, #0
	movge	r2, r0
	rsblt	r2, r0, #0
	sxth	r2, r2
	cmp	r2, #0
	ldrgt	r4, [pc, #2556]	@ 0x29e10
	beq _a029470
	ble _a029454
	smull	r5, ip, r4, r2
	asr	r5, ip, #2
	sub	ip, r5, ip, asr #31
	rsb	ip, ip, #0
	add	ip, ip, ip, lsl #2
	add	ip, r2, ip, lsl #1
	add	ip, ip, #48	@ 0x30
	strb	ip, [r1, r3]
	movw	ip, #26215	@ 0x6667
	sub	r3, r3, #1
	smulbb	r2, r2, ip
	asr	ip, r2, #18
	sub	r2, ip, r2, asr #31
	cmp	r2, #0
	bgt _a029418
	cmp	r0, #0
	movlt	r0, #45	@ 0x2d
	movgt	r0, #43	@ 0x2b
	beq _a029468
	strb	r0, [r1, r3]
	pop	{r4, r5}
	bx	lr
	mov	r2, #48	@ 0x30
	mov	r3, #3
	strb	r2, [r1, #4]
	b _a029454

/* ---- f_029480 @ 0x029480 (364 B) ---- */
	.section .t029480,"ax",%progbits
	.global _f029480
_f029480:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r0, [pc, #-916]	@ 0x290fc
	sub	sp, sp, #20
	mov	r8, r2
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #8]
	add	r0, r4, #66	@ 0x42
	ldrb	r5, [r4, #65]	@ 0x41
	ldrb	r7, [r6, #65]	@ 0x41
	bl _a034940
	str	r0, [sp, #4]
	add	r0, r6, #66	@ 0x42
	bl _a034940
	mov	r9, r0
	cmp	r8, #0
	ldrb	r0, [r4, #3]
	cmpeq	r5, r7
	and	sl, r5, #3
	ubfx	r4, r0, #4, #3
	ldrb	r0, [r6, #3]
	ldr	r6, [pc, #2352]	@ 0x29e14
	ubfx	r0, r0, #4, #3
	cmpeq	r4, r0
	beq _a029530
	mov	r0, #54	@ 0x36
	ldr	fp, [pc, #2336]	@ 0x29e18
	movw	r3, #289	@ 0x121
	str	r0, [sp]
	ldrh	r1, [r6, #2]
	ldrh	r2, [fp]
	ldr	r0, [sp, #8]
	bl _a034A8C
	cmp	r4, #3
	cmpne	r4, #4
	bne _a0295E4
	ldr	r0, [pc, #2300]	@ 0x29e1c
	ldrh	r2, [fp]
	ldrh	r1, [fp, #2]
	ldr	r3, [r0, sl, lsl #2]
	ldr	r0, [sp, #8]
	bl _a034DA0
	cmp	r4, #3
	cmpne	r4, #4
	bne _a0295E4
	cmp	r8, #0
	cmpeq	r5, r7
	bne _a029554
	ldr	r0, [sp, #4]
	cmp	r0, r9
	beq _a0295E4
	mov	r0, #38	@ 0x26
	str	r0, [sp]
	ldr	r0, [pc, #2236]	@ 0x29e20
	ldrh	r2, [r6]
	ldrh	r1, [r6, #2]
	ldrh	r3, [r0]
	ldr	r0, [sp, #8]
	bl _a034A8C
	cmp	r4, #3
	add	r0, sp, #12
	ldreq	r4, [pc, #2208]	@ 0x29e24
	mov	r1, #32
	ldreq	r5, [pc, #2204]	@ 0x29e28
	ldrne	r4, [pc, #2204]	@ 0x29e2c
	ldrne	r5, [pc, #2204]	@ 0x29e30
	bl _a062484
	mov	r0, #0
	add	r1, sp, #12
	strb	r0, [sp, #17]
	ldr	r0, [sp, #4]
	bl _a0293D4
	ldr	r0, [pc, #2180]	@ 0x29e34
	add	r1, sp, #12
	ldrh	r0, [r0]
	str	r4, [sp, #4]
	str	r0, [sp]
	ldrh	r3, [r6]
	ldrh	r2, [r6, #2]
	ldr	r0, [sp, #8]
	bl _a0352A4
	ldr	r0, [pc, #2148]	@ 0x29e38
	mov	r3, r5
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #8]
	bl _a034DA0
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_0295EC @ 0x0295EC (280 B) ---- */
	.section .t0295EC,"ax",%progbits
	.global _f0295EC
_f0295EC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r9, r0
	ldr	r0, [pc, #-1280]	@ 0x290fc
	mov	r8, r3
	mov	r6, r2
	mov	r7, r1
	ldr	r0, [r0]
	bl _a031DAC
	mov	sl, r0
	ldr	r1, [pc, #-2732]	@ 0x28b6c
	ldrb	r0, [r9]
	mov	r4, #0
	ubfx	r5, r7, #5, #1
	cmp	r0, #255	@ 0xff
	strbne	r0, [r1, #18]
	bne _a02963C
	ldrb	r0, [r1, #18]
	mov	r4, #2
	cmp	r0, #0
	movne	r5, #0
	cmp	r4, #8
	bge _a0296B8
	add	r1, r4, r4, lsr #31
	add	r0, r4, #1
	ldrb	r1, [r9, r1, asr #1]
	add	r2, r0, r0, lsr #31
	bic	r2, r2, #1
	sub	r0, r0, r2
	lsl	r0, r0, #2
	lsr	r0, r1, r0
	cmp	r4, #7
	tsteq	r7, #16
	and	ip, r0, #15
	beq _a0296AC
	cmp	ip, #0
	beq _a0296F4
	cmp	ip, #15
	moveq	r5, #0
	beq _a0296AC
	cmp	ip, #11
	movls	r5, #0
	bhi _a0296AC
	add	r0, r6, r4, lsl #2
	ldr	r3, [r8, ip, lsl #2]
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	mov	r0, sl
	bl _a034DA0
	add	r4, r4, #1
	cmp	r4, #8
	blt _a029644
	tst	r7, #128	@ 0x80
	beq _a0296D4
	ldr	r3, [r8, #48]	@ 0x30
	ldrh	r2, [r6, #32]
	mov	r0, sl
	ldrh	r1, [r6, #34]	@ 0x22
	bl _a034DA0
	tst	r7, #64	@ 0x40
	beq _a029700
	ldr	r3, [r8, #48]	@ 0x30
	ldrh	r2, [r6, #36]	@ 0x24
	mov	r0, sl
	ldrh	r1, [r6, #38]	@ 0x26
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a034DA0
	cmp	r5, #0
	bne _a0296AC
	b _a029694
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_029704 @ 0x029704 (1940 B) ---- */
	.section .t029704,"ax",%progbits
	.global _f029704
_f029704:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r0
	ldr	r0, [pc, #-1560]	@ 0x290fc
	sub	sp, sp, #104	@ 0x68
	mov	r8, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #20]
	mov	r2, #12
	ldr	r0, [pc, #1808]	@ 0x29e40
	ldr	sl, [pc, #1800]	@ 0x29e3c
	str	r0, [sp, #84]	@ 0x54
	ldr	r0, [pc, #1800]	@ 0x29e44
	str	r0, [sp, #80]	@ 0x50
	ldrb	r0, [r9, #69]	@ 0x45
	str	r0, [sp, #4]
	ldrb	r0, [r8, #69]	@ 0x45
	str	r0, [sp, #96]	@ 0x60
	ldrb	r0, [r9, #72]	@ 0x48
	str	r0, [sp, #64]	@ 0x40
	ldrb	r0, [r8, #72]	@ 0x48
	str	r0, [sp, #92]	@ 0x5c
	ldrb	r0, [r9, #73]	@ 0x49
	strb	r0, [sp, #40]	@ 0x28
	ldrb	r0, [r9, #74]	@ 0x4a
	strb	r0, [sp, #41]	@ 0x29
	ldrb	r0, [r9, #75]	@ 0x4b
	strb	r0, [sp, #42]	@ 0x2a
	ldrb	r0, [r9, #76]	@ 0x4c
	strb	r0, [sp, #43]	@ 0x2b
	ldrb	r0, [r8, #73]	@ 0x49
	strb	r0, [sp, #60]	@ 0x3c
	ldrb	r0, [r8, #74]	@ 0x4a
	strb	r0, [sp, #61]	@ 0x3d
	ldrb	r0, [r8, #75]	@ 0x4b
	strb	r0, [sp, #62]	@ 0x3e
	ldrb	r0, [r8, #76]	@ 0x4c
	strb	r0, [sp, #63]	@ 0x3f
	ldrb	r0, [r9, #3]
	ldrb	r1, [r8, #3]
	ubfx	r5, r0, #4, #3
	and	r1, r1, #128	@ 0x80
	and	fp, r0, #128	@ 0x80
	str	r1, [sp, #72]	@ 0x48
	add	r1, r9, #77	@ 0x4d
	add	r0, sp, #24
	bl _a05405C
	mov	r6, #0
	mov	r2, #12
	strb	r6, [sp, #36]	@ 0x24
	add	r1, r8, #77	@ 0x4d
	add	r0, sp, #44	@ 0x2c
	bl _a05405C
	strb	r6, [sp, #56]	@ 0x38
	ldrb	r0, [r8, #70]	@ 0x46
	ldrb	r6, [r9, #70]	@ 0x46
	str	r0, [sp, #76]	@ 0x4c
	ldrb	r0, [r8, #71]	@ 0x47
	cmp	r6, #1
	ldrb	r7, [r9, #71]	@ 0x47
	ldr	r8, [pc, #1616]	@ 0x29e4c
	str	r0, [sp, #88]	@ 0x58
	ldr	r0, [pc, #1604]	@ 0x29e48
	beq _a029828
	cmp	r6, #2
	add	r4, r8, #0
	beq _a0298C0
	cmp	r6, #5
	addeq	r4, r8, #12
	beq _a0298D0
	cmp	r6, #7
	beq _a0298CC
	b _a0298D0
	ldr	r1, [sp, #112]	@ 0x70
	cmp	r1, #0
	bne _a02984C
	ldr	r1, [sp, #72]	@ 0x48
	cmp	fp, r1
	bne _a02984C
	ldr	r1, [sp, #76]	@ 0x4c
	cmp	r1, #1
	beq _a029988
	ldr	r0, [r0]
	ldr	r2, [pc, #1528]	@ 0x29e50
	ldrh	r3, [r0, #2]
	ldrh	r1, [r2, #2]
	add	r3, r3, r1
	ldrh	r1, [r8, #2]
	sub	r3, r3, r1
	uxth	r3, r3
	str	r3, [sp]
	ldrh	r3, [r0]
	ldrh	r2, [r2]
	ldr	r0, [sp, #20]
	bl _a034A8C
	cmp	r5, #1
	cmpne	r5, #2
	bne _a02997C
	cmp	r5, #1
	ldr	r3, [pc, #1468]	@ 0x29e54
	addeq	r3, r3, #16
	cmp	fp, #0
	beq _a0298AC
	cmp	r5, #1
	ldr	r3, [pc, #1452]	@ 0x29e58
	addeq	r3, r3, #16
	ldr	r0, [sp, #20]
	ldrh	r2, [r8]
	ldrh	r1, [r8, #2]
	bl _a034DA0
	b _a02997C
	cmp	r7, #99	@ 0x63
	ldrcs	r4, [pc, #1424]	@ 0x29e5c
	bcs _a0298D0
	ldr	r4, [pc, #1420]	@ 0x29e60
	ldr	r1, [sp, #112]	@ 0x70
	cmp	r1, #0
	bne _a029900
	ldr	r1, [sp, #72]	@ 0x48
	cmp	fp, r1
	bne _a029900
	ldr	r1, [sp, #76]	@ 0x4c
	cmp	r6, r1
	bne _a029900
	ldr	r1, [sp, #88]	@ 0x58
	cmp	r7, r1
	beq _a029988
	ldr	r0, [r0]
	ldr	r2, [pc, #1348]	@ 0x29e50
	ldrh	r3, [r0, #2]
	ldrh	r1, [r2, #2]
	add	r3, r3, r1
	ldrh	r1, [r8, #2]
	sub	r3, r3, r1
	uxth	r3, r3
	str	r3, [sp]
	ldrh	r3, [r0]
	ldrh	r2, [r2]
	ldr	r0, [sp, #20]
	bl _a034A8C
	cmp	r5, #1
	beq _a029948
	cmp	r5, #2
	beq _a029964
	b _a02997C
	ldr	r0, [pc, #1300]	@ 0x29e64
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r3, [r0, r6, lsl #2]
	ldr	r0, [sp, #20]
	bl _a034DA0
	b _a02997C
	ldr	r0, [pc, #1276]	@ 0x29e68
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r3, [r0, r6, lsl #2]
	ldr	r0, [sp, #20]
	bl _a034DA0
	ldr	r0, [sp, #112]	@ 0x70
	cmp	r0, #0
	bne _a0299BC
	ldr	r0, [sp, #72]	@ 0x48
	cmp	fp, r0
	bne _a0299BC
	ldr	r0, [sp, #96]	@ 0x60
	ldr	r1, [sp, #4]
	cmp	r1, r0
	bne _a0299BC
	ldr	r0, [sp, #76]	@ 0x4c
	cmp	r6, r0
	bne _a0299BC
	ldr	r0, [sp, #88]	@ 0x58
	cmp	r7, r0
	beq _a029A20
	cmp	r5, #1
	cmpne	r5, #2
	bne _a029A3C
	ldr	r0, [sp, #4]
	ldr	r8, [pc, #1140]	@ 0x29e48
	cmp	r5, #1
	addeq	r8, r8, #60	@ 0x3c
	cmp	r0, #16
	movcs	fp, #15
	movcc	fp, r0
	ldr	r0, [r8, fp, lsl #2]
	ldrh	r1, [r0, #2]
	str	r1, [sp]
	ldrh	r3, [r0]
	ldr	r0, [pc, #1108]	@ 0x29e50
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #20]
	bl _a034A8C
	ldr	r0, [pc, #1088]	@ 0x29e50
	ldr	r3, [r8, fp, lsl #2]
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #20]
	bl _a034DA0
	cmp	r5, #1
	bne _a029A3C
	ldr	r0, [pc, #1088]	@ 0x29e70
	ldr	sl, [pc, #1080]	@ 0x29e6c
	str	r0, [sp, #84]	@ 0x54
	ldr	r0, [pc, #1080]	@ 0x29e74
	str	r0, [sp, #80]	@ 0x50
	cmp	r6, #2
	bne _a029B2C
	cmp	r5, #2
	cmpne	r5, #1
	bne _a029C94
	cmp	r7, #99	@ 0x63
	mov	fp, #0
	bcs _a029A9C
	add	r0, r7, #1
	mov	r1, #205	@ 0xcd
	mov	fp, #2
	smulbb	r1, r0, r1
	lsr	r1, r1, #11
	ldr	r1, [sl, r1, lsl #2]
	str	r1, [sp, #8]
	ldr	r1, [pc, #1016]	@ 0x29e78
	umull	r2, r1, r1, r0
	lsr	r1, r1, #3
	rsb	r1, r1, #0
	add	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #1
	ldr	r0, [sl, r0, lsl #2]
	str	r0, [sp, #12]
	b _a029AD8
	cmp	r7, #116	@ 0x74
	bhi _a029AD8
	ldr	r0, [sp, #84]	@ 0x54
	and	r1, r7, #1
	mov	fp, #3
	str	r0, [sp, #8]
	sub	r0, r7, #99	@ 0x63
	add	r0, r0, r0, lsr #31
	asr	r0, r0, #1
	add	r0, sl, r0, lsl #2
	ldr	r0, [r0, #4]
	str	r0, [sp, #12]
	ldr	r0, [sp, #80]	@ 0x50
	ldr	r0, [r0, r1, lsl #2]
	str	r0, [sp, #16]
	cmp	fp, #0
	mov	r8, #0
	bls _a029C94
	ldr	r0, [pc, #892]	@ 0x29e68
	ldrh	r1, [r4]
	ldr	r0, [r0, r6, lsl #2]
	ldrh	r0, [r0]
	add	r1, r1, r0
	ldr	r0, [pc, #892]	@ 0x29e7c
	ldrh	r0, [r0]
	mla	r0, r0, r8, r1
	ldrh	r1, [r4, #2]
	uxth	r2, r0
	add	r0, sp, #8
	ldr	r3, [r0, r8, lsl #2]
	ldr	r0, [sp, #20]
	bl _a034DA0
	add	r0, r8, #1
	and	r8, r0, #255	@ 0xff
	cmp	r8, fp
	bcc _a029AE4
	cmp	r6, #7
	bne _a029BD4
	cmp	r5, #2
	cmpne	r5, #1
	bne _a029C94
	sub	r0, r7, #116	@ 0x74
	mov	r1, #205	@ 0xcd
	mov	fp, #2
	mov	r8, #0
	smulbb	r0, r0, r1
	asr	r1, r0, #11
	sub	r0, r1, r0, asr #31
	ldr	r1, [pc, #684]	@ 0x29e10
	ldr	r0, [sl, r0, lsl #2]
	str	r0, [sp, #8]
	sub	r0, r7, #116	@ 0x74
	smull	r2, r1, r1, r0
	asr	r2, r1, #2
	sub	r1, r2, r1, asr #31
	rsb	r1, r1, #0
	add	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #1
	ldr	r0, [sl, r0, lsl #2]
	str	r0, [sp, #12]
	ldr	r0, [pc, #724]	@ 0x29e68
	ldrh	r1, [r4]
	ldr	r0, [r0, r6, lsl #2]
	ldrh	r0, [r0]
	add	r1, r1, r0
	ldr	r0, [pc, #724]	@ 0x29e7c
	ldrh	r0, [r0]
	mla	r0, r0, r8, r1
	ldrh	r1, [r4, #2]
	uxth	r2, r0
	add	r0, sp, #8
	ldr	r3, [r0, r8, lsl #2]
	ldr	r0, [sp, #20]
	bl _a034DA0
	add	r0, r8, #1
	and	r8, r0, #255	@ 0xff
	cmp	r8, fp
	bcc _a029B8C
	cmp	r6, #5
	bne _a029C94
	cmp	r5, #2
	cmpne	r5, #1
	bne _a029C94
	mov	r0, #0
	str	r0, [sp, #8]
	sub	r0, r7, #130	@ 0x82
	cmp	r0, #10
	mov	r8, #2
	blt _a029C18
	mov	r1, #205	@ 0xcd
	smulbb	r0, r0, r1
	asr	r1, r0, #11
	sub	r0, r1, r0, asr #31
	ldr	r0, [sl, r0, lsl #2]
	str	r0, [sp, #8]
	sub	r0, r7, #130	@ 0x82
	ldr	r1, [pc, #492]	@ 0x29e10
	mov	r7, #0
	ldr	fp, [pc, #572]	@ 0x29e68
	smull	r2, r1, r1, r0
	asr	r2, r1, #2
	sub	r1, r2, r1, asr #31
	rsb	r1, r1, #0
	add	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #1
	ldr	r0, [sl, r0, lsl #2]
	add	sl, sp, #8
	str	r0, [sp, #12]
	ldr	r3, [sl, r7, lsl #2]
	cmp	r3, #0
	beq _a029C84
	ldr	r1, [fp, r6, lsl #2]
	ldrh	r0, [r4]
	ldrh	r1, [r1]
	add	r1, r1, r0
	ldr	r0, [pc, #524]	@ 0x29e7c
	ldrh	r0, [r0]
	mla	r0, r0, r7, r1
	ldrh	r1, [r4, #2]
	uxth	r2, r0
	ldr	r0, [sp, #20]
	bl _a034DA0
	add	r0, r7, #1
	and	r7, r0, #255	@ 0xff
	cmp	r7, r8
	bcc _a029C4C
	ldr	r0, [sp, #112]	@ 0x70
	cmp	r0, #0
	bne _a029CE0
	ldr	r0, [sp, #64]	@ 0x40
	ldr	r1, [sp, #92]	@ 0x5c
	cmp	r0, r1
	bne _a029CE0
	mov	r2, #4
	add	r1, sp, #60	@ 0x3c
	add	r0, sp, #40	@ 0x28
	/* 29CBC: blx	0x53f58 */
	.word 0xFA00A8A5
	cmp	r0, #0
	bne _a029CE0
	mov	r2, #13
	add	r1, sp, #44	@ 0x2c
	add	r0, sp, #24
	/* 29CD4: blx	0x53f58 */
	.word 0xFA00A89F
	cmp	r0, #0
	beq _a029D84
	cmp	r5, #2
	cmpne	r5, #1
	bne _a029D84
	cmp	r5, #1
	ldr	r6, [pc, #392]	@ 0x29e80
	ldr	r4, [pc, #392]	@ 0x29e84
	bne _a029D04
	ldr	r6, [pc, #388]	@ 0x29e88
	sub	r4, r4, #384	@ 0x180
	mov	r0, #38	@ 0x26
	str	r0, [sp]
	ldr	r5, [pc, #376]	@ 0x29e8c
	ldr	r1, [r6]
	ldr	r7, [pc, #372]	@ 0x29e90
	ldrh	r0, [r5, #28]
	ldrh	r1, [r1]
	ldrh	r2, [r5]
	add	r0, r0, r1
	ldrh	r1, [r7, #2]
	sub	r0, r0, r2
	uxth	r3, r0
	ldr	r0, [sp, #20]
	bl _a034A8C
	ldrb	r0, [r9]
	cmp	r0, #48	@ 0x30
	bne _a029D54
	ldrb	r0, [r9, #147]	@ 0x93
	cmp	r0, #7
	beq _a029D8C
	ldr	r0, [sp, #64]	@ 0x40
	tst	r0, #1
	beq _a029DF0
	add	r1, sp, #24
	ldr	r0, [pc, #296]	@ 0x29e94
	ldrh	r0, [r0]
	str	r4, [sp, #4]
	str	r0, [sp]
	ldrh	r3, [r7]
	ldrh	r2, [r7, #2]
	ldr	r0, [sp, #20]
	bl _a0352A4
	add	sp, sp, #116	@ 0x74
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r0, [sp, #41]	@ 0x29
	mov	r4, #0
	add	r7, sp, #68	@ 0x44
	lsr	r1, r0, #4
	and	r0, r0, #15
	strb	r1, [sp, #68]	@ 0x44
	strb	r0, [sp, #69]	@ 0x45
	ldrb	r0, [sp, #42]	@ 0x2a
	lsr	r0, r0, #4
	strb	r0, [sp, #70]	@ 0x46
	ldrb	r0, [r7, r4]
	cmp	r0, #11
	bhi _a029DD8
	ldr	r3, [r6, r0, lsl #2]
	add	r0, r5, r4, lsl #2
	ldrh	r2, [r0, #16]
	ldrh	r1, [r0, #18]
	ldr	r0, [sp, #20]
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #3
	bcc _a029DB4
	add	sp, sp, #116	@ 0x74
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r2, [pc, #148]	@ 0x29e8c
	mov	r3, r6
	ldr	r1, [sp, #64]	@ 0x40
	add	r0, sp, #40	@ 0x28
	bl _a0295EC
	add	sp, sp, #116	@ 0x74
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 29E0C: @ <UNDEFINED> instruction: 0xffffd8f1 */
	.word 0xFFFFD8F1
	strbtvs	r6, [r6], -r7, ror #12
	addcs	r0, r0, r0, lsr #9
	umullcs	r0, r0, ip, r4	@ <UNPREDICTABLE>
	addcs	r0, r0, r8, ror #16
	addcs	r0, r0, r8, lsr #9
	addcs	r1, r0, r4, asr #16
	andscs	ip, r6, ip, asr r8
	/* 29E2C: strdcs	r1, [r0], r8 */
	.word 0x208019F8
	andscs	ip, r6, ip, ror #16
	addcs	r0, r0, r4, lsr #9
	addcs	r0, r0, ip, lsr #9
	addcs	r2, r0, r8, lsl #14
	andscs	sp, r6, ip, lsl #5
	addcs	r0, r0, r0, asr #15
	addcs	r3, r0, ip, ror #3
	addcs	r0, r0, r0, lsl #12
	addcs	r0, r0, r0, lsr r7
	andscs	sp, r6, ip, ror #5
	/* 29E58: @ <UNDEFINED> instruction: 0x2016d2bc */
	.word 0x2016D2BC
	addcs	r0, r0, r4, lsl #12
	addcs	r0, r0, r8, lsl #12
	addcs	r2, r0, r0, asr r8
	addcs	r2, r0, ip, lsr #16
	addcs	r2, r0, r0, lsr r7
	/* 29E70: mulscs	r6, ip, r2 */
	.word 0x2016D29C
	addcs	r0, r0, r8, asr #15
	stclgt	12, cr12, [ip], {205}	@ 0xcd
	/* 29E7C: strdcs	r0, [r0], ip */
	.word 0x208005FC
	addcs	r2, r0, r8, asr r7
	addcs	r1, r0, r0, asr #7
	addcs	r1, r0, r4, asr #19
	addcs	r1, r0, r0, lsr #28
	addcs	r0, r0, r4, lsr #14
	addcs	r0, r0, r8, lsr #14

/* ---- f_029E98 @ 0x029E98 (612 B) ---- */
	.section .t029E98,"ax",%progbits
	.global _f029E98
_f029E98:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	ldr	r0, [pc, #-3500]	@ 0x290fc
	sub	sp, sp, #52	@ 0x34
	mov	r7, r2
	mov	r5, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #48]	@ 0x30
	mov	fp, #0
	ldrb	r0, [r6, #3]
	mov	sl, fp
	ldrb	r8, [r6, #48]	@ 0x30
	mov	r2, #13
	add	r1, r6, #53	@ 0x35
	ubfx	r4, r0, #4, #3
	ldrb	r0, [r5, #3]
	ubfx	r9, r0, #4, #3
	ldrb	r0, [r5, #48]	@ 0x30
	str	r0, [sp]
	ldrb	r0, [r6, #49]	@ 0x31
	strb	r0, [sp, #24]
	ldrb	r0, [r6, #50]	@ 0x32
	strb	r0, [sp, #25]
	ldrb	r0, [r6, #51]	@ 0x33
	strb	r0, [sp, #26]
	ldrb	r0, [r6, #52]	@ 0x34
	strb	r0, [sp, #27]
	ldrb	r0, [r5, #49]	@ 0x31
	strb	r0, [sp, #44]	@ 0x2c
	ldrb	r0, [r5, #50]	@ 0x32
	strb	r0, [sp, #45]	@ 0x2d
	ldrb	r0, [r5, #51]	@ 0x33
	strb	r0, [sp, #46]	@ 0x2e
	ldrb	r0, [r5, #52]	@ 0x34
	strb	r0, [sp, #47]	@ 0x2f
	add	r0, sp, #8
	bl _a05405C
	mov	r0, #0
	mov	r2, #13
	strb	r0, [sp, #20]
	add	r1, r5, #53	@ 0x35
	add	r0, sp, #28
	bl _a05405C
	mov	r0, #0
	cmp	r7, #0
	strb	r0, [sp, #40]	@ 0x28
	bne _a029F98
	ldr	r0, [sp]
	cmp	r8, r0
	bne _a029F98
	mov	r2, #4
	add	r1, sp, #44	@ 0x2c
	add	r0, sp, #24
	/* 29F70: blx	0x53f58 */
	.word 0xFA00A7F8
	cmp	r0, #0
	bne _a029F98
	mov	r2, #13
	add	r1, sp, #28
	add	r0, sp, #8
	/* 29F88: blx	0x53f58 */
	.word 0xFA00A7F2
	cmp	r0, #0
	cmpeq	r4, r9
	beq _a029FE4
	mov	r0, #50	@ 0x32
	str	r0, [sp]
	movw	r3, #418	@ 0x1a2
	ldr	r0, [sp, #48]	@ 0x30
	movw	r2, #382	@ 0x17e
	mov	r1, #10
	bl _a034A8C
	tst	r8, #1
	beq _a029FFC
	ldr	r0, [pc, #2808]	@ 0x2aabc
	ldr	r1, [pc, #2800]	@ 0x2aab8
	ldrh	r0, [r0]
	strd	r0, [sp]
	add	r1, sp, #8
	ldr	r0, [pc, #2792]	@ 0x2aac0
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #48]	@ 0x30
	bl _a0352A4
	cmp	r4, r9
	movne	r7, #1
	cmp	r4, #1
	cmpne	r4, #2
	beq _a02A014
	b _a02A050
	ldr	r3, [pc, #2752]	@ 0x2aac4
	mov	r1, r8
	ldr	r2, [pc, #2748]	@ 0x2aac8
	add	r0, sp, #24
	bl _a0295EC
	b _a029FE4
	ldrb	r0, [r6]
	cmp	r0, #48	@ 0x30
	bne _a02A02C
	ldrb	r0, [r6, #147]	@ 0x93
	cmp	r0, #7
	moveq	fp, #1
	ldrb	r0, [r5]
	cmp	r0, #48	@ 0x30
	bne _a02A044
	ldrb	r0, [r5, #147]	@ 0x93
	cmp	r0, #7
	moveq	sl, #1
	cmp	fp, sl
	movne	r7, #1
	bne _a02A058
	cmp	r7, #0
	beq _a02A0B4
	ldr	r2, [pc, #-536]	@ 0x29e48
	ldr	r0, [pc, #-532]	@ 0x29e50
	ldr	r3, [pc, #-488]	@ 0x29e80
	ldr	r2, [r2]
	ldrh	r1, [r0, #2]
	ldrh	r2, [r2, #2]
	add	r2, r2, r1
	sub	r1, r0, #304	@ 0x130
	ldrh	r1, [r1, #2]
	sub	r2, r2, r1
	uxth	r2, r2
	str	r2, [sp]
	ldr	r2, [pc, #-516]	@ 0x29e8c
	ldr	r3, [r3]
	ldrh	r2, [r2, #28]
	ldrh	r3, [r3]
	add	r3, r3, r2
	ldrh	r2, [r0]
	sub	r0, r3, r2
	add	r0, r0, #1
	uxth	r3, r0
	ldr	r0, [sp, #48]	@ 0x30
	bl _a034A8C
	cmp	r4, #1
	cmpne	r4, #2
	beq _a02A0E4
	cmp	r4, #3
	cmpne	r4, #4
	bne _a02A0DC
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl _a029480
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl _a029704
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02A0FC @ 0x02A0FC (1120 B) ---- */
	.section .t02A0FC,"ax",%progbits
	.global _f02A0FC
_f02A0FC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r0
	ldr	r0, [pc, #2496]	@ 0x2aacc
	sub	sp, sp, #28
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #8]
	cmp	r4, #0
	ldrb	r0, [r8, #147]	@ 0x93
	and	r9, r0, #15
	ldrh	r0, [r8, #148]	@ 0x94
	str	r0, [sp, #24]
	beq _a02A1C8
	ldrb	r0, [r8, #5]
	mov	r3, #0
	tst	r0, #32
	mov	r0, #800	@ 0x320
	moveq	r2, #180	@ 0xb4
	movne	r2, #109	@ 0x6d
	rsb	r1, r2, #480	@ 0x1e0
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #8]
	bl _a034B28
	ldr	r0, [pc, #2408]	@ 0x2aad0
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [pc, #2392]	@ 0x2aad4
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #8]
	bl _a034B28
	ldr	r0, [pc, #2376]	@ 0x2aad8
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #8484	@ 0x2124
	ldr	r0, [pc, #2360]	@ 0x2aadc
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #8]
	bl _a034B28
	ldr	r0, [pc, #2344]	@ 0x2aae0
	ldr	r3, [pc, #2344]	@ 0x2aae4
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #8]
	bl _a034DA0
	ldr	r5, [pc, #2328]	@ 0x2aae8
	ldr	r4, [pc, #2328]	@ 0x2aaec
	ldr	r0, [r5, #4]
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	ldr	r0, [sp, #8]
	bl _a034B28
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r3, [r5, #4]
	ldr	r0, [sp, #8]
	bl _a034DA0
	add	r7, r4, #8
	ldr	r3, [pc, #2268]	@ 0x2aaf0
	ldrh	r1, [r4]
	ldrh	r0, [r7]
	add	r0, r0, r1
	ldrh	r1, [r7, #2]
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #8]
	bl _a034DA0
	cmp	r9, #10
	mov	r6, #3
	bne _a02A268
	ldr	r0, [r5, #4]
	ldrh	r1, [r0, #2]
	str	r6, [sp, #4]
	str	r1, [sp]
	ldrh	r3, [r0]
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r0, [sp, #8]
	bl _a035868
	ldr	r0, [r5, #4]
	ldr	r4, [pc, #2176]	@ 0x2aaf4
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	ldr	r0, [sp, #8]
	bl _a034B28
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r3, [r5, #4]
	ldr	r0, [sp, #8]
	bl _a034DA0
	ldrh	r0, [r4]
	ldrh	r1, [r7]
	ldr	r3, [pc, #2116]	@ 0x2aaf8
	add	r0, r0, r1
	ldrh	r1, [r7, #2]
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #8]
	bl _a034DA0
	cmp	r9, #11
	bne _a02A2FC
	ldr	r0, [r5, #4]
	ldrh	r1, [r0, #2]
	str	r6, [sp, #4]
	str	r1, [sp]
	ldrh	r3, [r0]
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r0, [sp, #8]
	bl _a035868
	mov	r4, #0
	ldr	r0, [pc, #-1272]	@ 0x29e10
	smull	r1, r0, r0, r4
	asr	r1, r0, #1
	sub	r0, r1, r0, asr #31
	ldr	r1, [pc, #2020]	@ 0x2aafc
	sub	r2, r1, #4
	ldrh	r3, [r1]
	ldrh	ip, [r2]
	ldrh	r1, [r1, #2]
	mla	r3, r0, r3, ip
	rsb	r0, r0, #0
	ldrh	r2, [r2, #2]
	add	r0, r0, r0, lsl #2
	add	r0, r0, r4
	mla	r0, r0, r1, r2
	uxth	r6, r3
	mov	r1, #48	@ 0x30
	uxth	r5, r0
	movw	r0, #338	@ 0x152
	strd	r0, [sp]
	add	r0, r6, #1
	movw	r1, #2081	@ 0x821
	uxth	r3, r0
	add	r0, r5, #1
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a034B28
	cmp	r4, r9
	bne _a02A38C
	ldr	r0, [sp, #8]
	ldr	r3, [pc, #1920]	@ 0x2ab00
	mov	r2, r6
	mov	r1, r5
	bl _a034DA0
	b _a02A3A0
	ldr	r3, [pc, #1904]	@ 0x2ab04
	mov	r2, r6
	ldr	r0, [sp, #8]
	mov	r1, r5
	bl _a034DA0
	mov	r0, #1
	lsl	r1, r0, r4
	ldr	r0, [sp, #24]
	tst	r1, r0
	beq _a02A3DC
	ldr	r0, [pc, #1868]	@ 0x2ab08
	ldr	r3, [pc, #1868]	@ 0x2ab0c
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r6
	uxth	r2, r1
	add	r0, r0, r5
	uxth	r1, r0
	ldr	r0, [sp, #8]
	bl _a034DA0
	mov	sl, #0
	add	r0, r4, r4, lsl #2
	str	sl, [sp, #12]
	add	r7, r8, r0, lsl #2
	str	sl, [sp, #16]
	str	sl, [sp, #20]
	ldrb	r0, [r7, #150]	@ 0x96
	ldr	fp, [pc, #1808]	@ 0x2ab10
	strb	r0, [sp, #12]
	ldrb	r0, [r7, #151]	@ 0x97
	str	fp, [sp, #4]
	strb	r0, [sp, #13]
	mov	r0, #15
	str	r0, [sp]
	sub	r0, fp, #1040	@ 0x410
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r6
	add	r0, r0, r5
	uxth	r3, r1
	uxth	r2, r0
	ldr	r0, [sp, #8]
	add	r1, sp, #12
	bl _a0352A4
	add	r1, r7, #152	@ 0x98
	mov	r2, #10
	add	r0, sp, #12
	str	sl, [sp, #12]
	str	sl, [sp, #16]
	str	sl, [sp, #20]
	bl _a05405C
	mov	r0, #15
	str	fp, [sp, #4]
	str	r0, [sp]
	ldr	r0, [pc, #1704]	@ 0x2ab14
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r6
	add	r0, r0, r5
	uxth	r3, r1
	uxth	r2, r0
	ldr	r0, [sp, #8]
	add	r1, sp, #12
	bl _a0352A4
	add	r1, r7, #162	@ 0xa2
	mov	r2, #7
	add	r0, sp, #12
	str	sl, [sp, #12]
	str	sl, [sp, #16]
	str	sl, [sp, #20]
	bl _a05405C
	mov	r0, #15
	str	fp, [sp, #4]
	str	r0, [sp]
	ldr	r0, [pc, #1628]	@ 0x2ab18
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r6
	add	r0, r0, r5
	uxth	r3, r1
	uxth	r2, r0
	ldr	r0, [sp, #8]
	add	r1, sp, #12
	bl _a0352A4
	ldr	r7, [pc, #1592]	@ 0x2ab1c
	movw	fp, #33808	@ 0x8410
	add	sl, r7, #324	@ 0x144
	ldrb	r0, [r7]
	str	fp, [sp, #4]
	str	r0, [sp]
	ldrh	r0, [sl]
	ldrh	r3, [r7, #2]
	add	r0, r0, r6
	uxth	r2, r0
	ldrh	r0, [sl, #2]
	add	r0, r0, r5
	uxth	r1, r0
	ldr	r0, [sp, #8]
	bl _a034FA8
	ldrb	r0, [r7]
	str	fp, [sp, #4]
	str	r0, [sp]
	ldrh	r0, [sl, #4]
	ldrh	r3, [r7, #2]
	add	r0, r0, r6
	uxth	r2, r0
	ldrh	r0, [sl, #6]
	add	r0, r0, r5
	uxth	r1, r0
	ldr	r0, [sp, #8]
	bl _a034FA8
	add	r4, r4, #1
	cmp	r4, #10
	blt _a02A300
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02A55C @ 0x02A55C (204 B) ---- */
	.section .t02A55C,"ax",%progbits
	.global _f02A55C
_f02A55C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r0
	ldr	r0, [pc, #1376]	@ 0x2aacc
	mov	r6, r2
	mov	r7, r1
	ldr	r0, [r0]
	bl _a031DAC
	mov	r8, r0
	mov	r0, #8
	mov	r4, #0
	ldrb	r1, [r5, r4]
	cmp	r1, #32
	bhi _a02A59C
	add	r4, r4, #1
	cmp	r4, r0
	blt _a02A584
	sub	r0, r0, r4
	movw	r2, #65535	@ 0xffff
	tst	r0, #1
	add	r1, r0, r0, lsl #1
	and	r1, r2, r1, lsl #2
	bne _a02A5BC
	add	r2, r6, #1
	uxth	r6, r2
	add	r0, r0, r0, lsr #31
	cmp	r4, #8
	ldrlt	r9, [pc, #1364]	@ 0x2ab20
	asr	r0, r0, #1
	rsb	r0, r0, #0
	sub	r1, r6, r1, lsr #1
	add	r0, r1, r0, lsl #1
	uxth	r6, r0
	bge _a02A624
	mov	r1, r7
	ldrb	r0, [r5, r4]
	mov	r2, r6
	add	r0, r9, r0, lsl #2
	ldr	r3, [r0, #-128]	@ 0xffffff80
	mov	r0, r8
	bl _a034DA0
	ldrb	r0, [r5, r4]
	add	r1, r6, #2
	add	r4, r4, #1
	cmp	r4, #8
	add	r0, r9, r0, lsl #2
	ldr	r0, [r0, #-128]	@ 0xffffff80
	ldrh	r0, [r0]
	add	r0, r0, r1
	uxth	r6, r0
	blt _a02A5E0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_02A628 @ 0x02A628 (1332 B) ---- */
	.section .t02A628,"ax",%progbits
	.global _f02A628
_f02A628:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	sl, r0
	ldr	r0, [pc, #1172]	@ 0x2aacc
	sub	sp, sp, #52	@ 0x34
	mov	r7, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #12]
	mov	r0, #42	@ 0x2a
	str	r0, [sp, #28]
	ldrb	r0, [sl, #148]	@ 0x94
	ldr	r5, [pc, #1224]	@ 0x2ab24
	and	r0, r0, #63	@ 0x3f
	str	r0, [sp, #40]	@ 0x28
	ldrb	r0, [sl, #149]	@ 0x95
	and	r0, r0, #63	@ 0x3f
	str	r0, [sp, #48]	@ 0x30
	ldrb	r0, [sl, #147]	@ 0x93
	tst	r0, #64	@ 0x40
	and	r4, r0, #1
	lsr	r1, r0, #7
	movwne	r2, #65535	@ 0xffff
	movweq	r2, #63872	@ 0xf980
	and	r0, r0, #32
	cmp	r7, #0
	str	r0, [sp, #44]	@ 0x2c
	str	r1, [sp, #32]
	str	r2, [sp, #36]	@ 0x24
	beq _a02A6BC
	movw	r1, #371	@ 0x173
	mov	r0, #800	@ 0x320
	mov	r3, #0
	mov	r2, #109	@ 0x6d
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #12]
	bl _a034B28
	cmp	r4, #0
	mov	r8, #50	@ 0x32
	beq _a02A79C
	mov	r0, #33	@ 0x21
	ldr	r5, [pc, #1108]	@ 0x2ab28
	str	r0, [sp, #28]
	mov	r0, #165	@ 0xa5
	ldr	r3, [pc, #1100]	@ 0x2ab2c
	add	r4, r5, r0, lsl #1
	ldr	r0, [sp, #12]
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	bl _a034DA0
	ldr	r0, [pc, #1080]	@ 0x2ab30
	ldrh	r1, [r4]
	ldr	r3, [pc, #1076]	@ 0x2ab34
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldr	r0, [sp, #32]
	cmp	r0, #0
	beq _a02A760
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r0, #33	@ 0x21
	bne _a02A760
	ldr	r0, [sp, #36]	@ 0x24
	mov	r1, #3
	str	r8, [sp]
	str	r1, [sp, #4]
	mov	r3, #225	@ 0xe1
	str	r0, [sp, #8]
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r0, [sp, #12]
	bl _a035760
	ldr	r7, [pc, #976]	@ 0x2ab38
	mov	r4, #0
	mov	r9, #2
	movw	fp, #790	@ 0x316
	str	r9, [sp, #4]
	movw	r1, #19049	@ 0x4a69
	add	r0, r7, r4, lsl #2
	str	fp, [sp]
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a034B28
	add	r4, r4, #1
	cmp	r4, #3
	bcc _a02A770
	ldr	r0, [sp, #28]
	mov	r7, #0
	cmp	r0, #0
	ble _a02AAB0
	add	r4, r7, r7, lsl #2
	add	r0, sl, r4, lsl #1
	ldrb	r8, [r0, #151]	@ 0x97
	ldrb	r0, [r0, #150]	@ 0x96
	tst	r0, #128	@ 0x80
	ldrne	fp, [pc, #884]	@ 0x2ab3c
	ldreq	fp, [pc, #884]	@ 0x2ab40
	cmp	r8, #65	@ 0x41
	bcs _a02AA7C
	ldr	r0, [fp, r8, lsl #2]
	cmp	r0, #0
	beq _a02AA7C
	add	r9, r5, r4, lsl #1
	ldr	r3, [pc, #860]	@ 0x2ab44
	ldrh	r2, [r9]
	ldrh	r1, [r9, #2]
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldr	r1, [pc, #844]	@ 0x2ab48
	cmp	r8, #64	@ 0x40
	ldrh	r0, [r9, #2]
	ldrh	r2, [r1, #2]
	ldrh	r1, [r1]
	add	r0, r0, r2
	bfi	r6, r0, #16, #16
	ldrh	r0, [r9]
	add	r0, r0, r1
	bfi	r6, r0, #0, #16
	ldrcc	pc, [pc, r8, lsl #2]
	b _a02A9B0
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	/* 2A870: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A874: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A878: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A87C: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A880: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A884: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A888: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A88C: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A890: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	/* 2A8AC: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	andscs	sl, r2, r4, lsr #18
	andscs	sl, r2, r4, lsr #18
	andscs	sl, r2, r4, lsr #18
	andscs	sl, r2, r4, lsr #18
	andscs	sl, r2, r4, lsr #18
	/* 2A8C4: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8C8: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8CC: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8D0: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8D4: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8D8: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8DC: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8E0: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8E4: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8E8: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8EC: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8F0: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8F4: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8F8: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A8FC: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A900: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A904: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A908: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A90C: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A910: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	/* 2A914: @ <UNDEFINED> instruction: 0x2012a9b0 */
	.word 0x2012A9B0
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	andscs	sl, r2, ip, asr r9
	ldr	r1, [pc, #544]	@ 0x2ab4c
	add	r0, r5, r4, lsl #1
	ldrh	r2, [r0]
	ldrh	r3, [r1]
	ldrh	r0, [r0, #2]
	ldrh	r1, [r1, #2]
	add	r2, r2, r3
	ldr	r3, [pc, #520]	@ 0x2ab50
	uxth	r2, r2
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	b _a02A9D8
	mov	r0, #0
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	str	r0, [sp, #24]
	add	r0, sl, r4, lsl #1
	add	r1, r0, #152	@ 0x98
	add	r0, sp, #16
	bl _a0623B4
	ldr	r1, [pc, #464]	@ 0x2ab54
	add	r0, r5, r4, lsl #1
	ldrh	r2, [r0]
	ldrh	r3, [r1]
	ldrh	r0, [r0, #2]
	ldrh	r1, [r1, #2]
	add	r2, r2, r3
	uxth	r2, r2
	add	r0, r0, r1
	uxth	r1, r0
	add	r0, sp, #16
	bl _a02A55C
	b _a02A9D8
	ldr	r1, [pc, #416]	@ 0x2ab58
	add	r0, r5, r4, lsl #1
	ldrh	r2, [r0, #2]
	ldrh	r3, [r1, #2]
	ldrh	r0, [r0]
	ldrh	r1, [r1]
	add	r2, r2, r3
	bfi	r6, r2, #16, #16
	add	r0, r0, r1
	bfi	r6, r0, #0, #16
	ldr	r3, [fp, r8, lsl #2]
	ldr	r0, [sp, #12]
	uxth	r2, r6
	lsr	r1, r6, #16
	bl _a034DA0
	ldr	r0, [sp, #32]
	cmp	r0, #0
	beq _a02AA34
	ldr	r0, [sp, #40]	@ 0x28
	cmp	r7, r0
	bne _a02AA34
	ldr	r2, [sp, #36]	@ 0x24
	mov	r1, #3
	mov	r0, #50	@ 0x32
	mov	r3, #110	@ 0x6e
	strd	r0, [sp]
	add	r0, r5, r4, lsl #1
	str	r2, [sp, #8]
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a035760
	b _a02AAA0
	ldr	r0, [sp, #48]	@ 0x30
	cmp	r7, r0
	bne _a02AAA0
	ldr	r0, [sp, #44]	@ 0x2c
	cmp	r0, #0
	beq _a02AAA0
	mov	r1, #3
	mov	r0, #50	@ 0x32
	movw	r2, #25407	@ 0x633f
	strd	r0, [sp]
	add	r0, r5, r4, lsl #1
	str	r2, [sp, #8]
	mov	r3, #110	@ 0x6e
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a035760
	b _a02AAA0
	mov	r1, #50	@ 0x32
	mov	r0, #110	@ 0x6e
	strd	r0, [sp]
	add	r0, r5, r4, lsl #1
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a034B28
	ldr	r0, [sp, #28]
	add	r7, r7, #1
	cmp	r7, r0
	blt _a02A7AC
	add	sp, sp, #52	@ 0x34
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r1, r0, r8, ror fp
	addcs	r0, r0, r0, lsr #14
	addcs	r0, r0, ip, lsl r7
	addcs	r2, r0, ip, lsl #15
	/* 2AAC8: strdcs	r1, [r0], r8 */
	.word 0x20801DF8
	addcs	r4, r3, r8, lsr #24
	addcs	r0, r0, r8, ror r6
	addcs	r0, r0, r4, ror r6
	addcs	r0, r0, r0, lsl #13
	addcs	r0, r0, ip, ror r6
	addcs	r0, r0, r4, lsl #13
	andscs	sp, r6, ip, ror #13
	addcs	r2, r0, ip, asr r6
	addcs	r0, r0, r0, lsr #13
	/* 2AAF0: @ <UNDEFINED> instruction: 0x2016d6bc */
	.word 0x2016D6BC
	addcs	r0, r0, r4, lsr #13
	/* 2AAF8: @ <UNDEFINED> instruction: 0x2016d6dc */
	.word 0x2016D6DC
	addcs	r0, r0, ip, lsl #13
	/* 2AB00: @ <UNDEFINED> instruction: 0x2016c7fc */
	.word 0x2016C7FC
	andscs	ip, r6, ip, ror #15
	umullcs	r0, r0, r0, r6	@ <UNPREDICTABLE>
	andscs	sp, r6, ip, asr #13
	addcs	r0, r0, r4, lsr #21
	umullcs	r0, r0, r8, r6	@ <UNPREDICTABLE>
	umullcs	r0, r0, ip, r6	@ <UNPREDICTABLE>
	addcs	r0, r0, ip, lsr #13
	addcs	r2, r0, r8, lsr #3
	andscs	ip, r6, r0, asr #18
	addcs	r1, r0, r8, asr #28
	andscs	ip, r6, r0, lsr r9
	/* 2AB30: @ <UNDEFINED> instruction: 0x208004b0 */
	.word 0x208004B0
	andscs	ip, r6, r0, lsl r9
	andscs	ip, r6, lr, ror #21
	addcs	r2, r0, r8, lsr #1
	addcs	r1, r0, r8, lsr #31
	andscs	ip, r6, r0, lsl #18
	/* 2AB48: @ <UNDEFINED> instruction: 0x208004b8 */
	.word 0x208004B8
	addcs	r0, r0, r0, asr #9
	andscs	ip, r6, r0, lsr #18
	/* 2AB54: @ <UNDEFINED> instruction: 0x208004bc */
	.word 0x208004BC
	/* 2AB58: @ <UNDEFINED> instruction: 0x208004b4 */
	.word 0x208004B4

/* ---- f_02AB5C @ 0x02AB5C (648 B) ---- */
	.section .t02AB5C,"ax",%progbits
	.global _f02AB5C
_f02AB5C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	ldr	r0, [pc, #2320]	@ 0x2b47c
	sub	sp, sp, #20
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #16]
	ldrb	r4, [r7, #147]	@ 0x93
	ldr	r0, [pc, #2300]	@ 0x2b480
	ldr	r8, [r0, r4, lsl #2]
	add	r0, r0, #572	@ 0x23c
	ldr	r6, [r0, r4, lsl #2]
	cmp	r6, #0
	beq _a02AD34
	ldrh	r0, [r6, #2]
	ldrh	r1, [r6]
	sub	r0, r0, #4
	uxth	r0, r0
	sub	r1, r1, #4
	uxth	r1, r1
	str	r0, [sp, #4]
	ldr	r0, [pc, #2252]	@ 0x2b484
	str	r1, [sp]
	movw	r1, #2081	@ 0x821
	add	r5, r0, r4, lsl #2
	ldrh	r0, [r5]
	add	r0, r0, #2
	uxth	r3, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, #2
	uxth	r2, r0
	ldr	r0, [sp, #16]
	bl _a034B28
	ldrh	r2, [r5]
	mov	r3, r6
	ldrh	r1, [r5, #2]
	ldr	r0, [sp, #16]
	bl _a034DA0
	movw	sl, #25388	@ 0x632c
	mov	r9, #2
	str	r9, [sp]
	str	sl, [sp, #4]
	ldrh	r0, [r6]
	ldrh	r1, [r5, #2]
	sub	r0, r0, #12
	uxth	r3, r0
	ldrh	r0, [r5]
	add	r0, r0, #6
	uxth	r2, r0
	ldr	r0, [sp, #16]
	bl _a034F74
	str	r9, [sp]
	str	sl, [sp, #4]
	ldrh	r0, [r5, #2]
	ldrh	r1, [r6, #2]
	add	r0, r0, r1
	sub	r0, r0, #2
	uxth	r1, r0
	ldrh	r0, [r6]
	sub	r0, r0, #12
	uxth	r3, r0
	ldrh	r0, [r5]
	add	r0, r0, #6
	uxth	r2, r0
	ldr	r0, [sp, #16]
	bl _a034F74
	ldr	sl, [pc, #-436]	@ 0x2aab8
	cmp	r8, #0
	mov	fp, #34	@ 0x22
	add	r9, sl, #3664	@ 0xe50
	beq _a02AD3C
	add	r0, r9, r4, lsl #2
	mov	r3, r8
	ldrh	r1, [r5]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #2008]	@ 0x2b488
	add	r8, r0, r4, lsl #2
	ldrh	r0, [r8]
	cmp	r0, #0
	beq _a02AD34
	add	r1, r7, #148	@ 0x94
	add	r0, sp, #8
	bl _a0623B4
	add	r0, sp, #8
	bl _a0349BC
	add	r0, r9, r4, lsl #2
	ldrh	r0, [r0]
	cmp	r0, #0
	beq _a02ADA8
	add	r0, sp, #8
	/* 2ACE4: blx	0x53ffe */
	.word 0xFB00A4C4
	add	r0, r0, r0, lsl #4
	str	sl, [sp, #4]
	str	fp, [sp]
	movw	r1, #65535	@ 0xffff
	and	r0, r1, r0, lsl #1
	ldrh	r1, [r5]
	ldrh	r2, [r6]
	add	r1, r1, r2
	sub	r0, r1, r0
	ldrh	r1, [r8]
	sub	r0, r0, r1
	ldrh	r1, [r8, #2]
	uxth	r3, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	add	r1, sp, #8
	uxth	r2, r0
	ldr	r0, [sp, #16]
	bl _a0352A4
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r8, r9, r4, lsl #2
	ldrh	r0, [r8]
	cmp	r0, #0
	beq _a02ACA8
	mov	r0, #0
	str	r0, [sp, #8]
	str	r0, [sp, #12]
	ldr	r0, [pc, #1836]	@ 0x2b48c
	ldrb	r2, [r0, r4]
	sub	r0, r0, #256	@ 0x100
	ldr	r1, [r0, r4, lsl #2]
	add	r0, sp, #8
	bl _a05405C
	str	sl, [sp, #4]
	str	fp, [sp]
	ldrh	r0, [r5]
	ldrh	r1, [r8]
	add	r0, r0, r1
	ldrh	r1, [r8, #2]
	uxth	r3, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	add	r1, sp, #8
	uxth	r2, r0
	ldr	r0, [sp, #16]
	bl _a0352A4
	b _a02ACA8
	str	sl, [sp, #4]
	str	fp, [sp]
	ldrh	r0, [r5]
	ldrh	r1, [r8]
	add	r0, r0, r1
	ldrh	r1, [r8, #2]
	uxth	r3, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	add	r1, sp, #8
	uxth	r2, r0
	ldr	r0, [sp, #16]
	bl _a0354C0
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02ADE4 @ 0x02ADE4 (204 B) ---- */
	.section .t02ADE4,"ax",%progbits
	.global _f02ADE4
_f02ADE4:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #1672]	@ 0x2b47c
	sub	sp, sp, #12
	mov	r5, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r4, #5
	mov	r7, r0
	ldr	r0, [pc, #1664]	@ 0x2b490
	movcs	r4, #4
	uxth	r6, r5
	add	r4, r0, r4, lsl #2
	mov	r2, #2
	lsr	r5, r5, #16
	ldrh	r1, [r4, #2]
	mov	r3, r6
	ldrh	r0, [r4]
	str	r2, [sp, #8]
	mov	r2, r5
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	mov	r0, r7
	bl _a034C0C
	ldrh	r0, [r4, #2]
	ldrh	r1, [r4]
	sub	r0, r0, #4
	uxth	r0, r0
	sub	r1, r1, #4
	uxth	r1, r1
	str	r0, [sp, #4]
	add	r0, r6, #2
	uxth	r3, r0
	add	r0, r5, #2
	str	r1, [sp]
	movw	r1, #19049	@ 0x4a69
	uxth	r2, r0
	mov	r0, r7
	bl _a034B28
	mov	r1, #23
	movw	r0, #469	@ 0x1d5
	strd	r0, [sp]
	add	r0, r6, #7
	movw	r1, #12678	@ 0x3186
	uxth	r3, r0
	add	r0, r5, #7
	uxth	r2, r0
	mov	r0, r7
	bl _a034B28
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}

/* ---- f_02AEB0 @ 0x02AEB0 (220 B) ---- */
	.section .t02AEB0,"ax",%progbits
	.global _f02AEB0
_f02AEB0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r6, r0
	ldr	r0, [pc, #1468]	@ 0x2b47c
	ldr	r0, [r0]
	bl _a031DAC
	mov	fp, r0
	ldr	r0, [pc, #1476]	@ 0x2b494
	ldrh	r2, [r0, #222]	@ 0xde
	ldrh	r0, [r0, #224]	@ 0xe0
	bfi	r1, r2, #0, #16
	bfi	r1, r0, #16, #16
	mov	r0, #0
	bl _a02ADE4
	ldr	r3, [pc, #1452]	@ 0x2b498
	movw	r2, #355	@ 0x163
	mov	r1, #169	@ 0xa9
	mov	r0, fp
	bl _a034DA0
	ldr	r8, [pc, #1436]	@ 0x2b49c
	cmp	r6, #4
	ldr	r9, [pc, #1432]	@ 0x2b4a0
	movhi	r6, #4
	mov	r4, #0
	add	sl, r8, #40	@ 0x28
	ldr	r7, [r8, r4, lsl #3]
	cmp	r7, #0
	beq _a02AF78
	cmp	r4, r6
	ldrne	r3, [pc, #1404]	@ 0x2b4a4
	bne _a02AF34
	add	r0, r8, r4, lsl #3
	ldr	r3, [pc, #1396]	@ 0x2b4a8
	ldr	r7, [r0, #4]
	add	r0, r4, r4, lsl #2
	add	r5, sl, r0, lsl #1
	mov	r0, fp
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	bl _a034DA0
	ldrh	r0, [r5]
	mov	r3, r7
	ldrh	r1, [r9]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, fp
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #5
	bcc _a02AF10
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_02AF8C @ 0x02AF8C (364 B) ---- */
	.section .t02AF8C,"ax",%progbits
	.global _f02AF8C
_f02AF8C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r0
	ldr	r0, [pc, #1248]	@ 0x2b47c
	sub	sp, sp, #12
	mov	r4, r3
	mov	r7, r2
	mov	r8, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r4, #0
	str	r0, [sp, #8]
	beq _a02B040
	ldr	r0, [pc, #1232]	@ 0x2b494
	ldrh	r2, [r0, #90]	@ 0x5a
	ldrh	r0, [r0, #92]	@ 0x5c
	bfi	r1, r2, #0, #16
	bfi	r1, r0, #16, #16
	mov	r0, #4
	bl _a02ADE4
	ldr	r0, [pc, #1228]	@ 0x2b4ac
	ldr	r4, [pc, #1228]	@ 0x2b4b0
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #12678	@ 0x3186
	ldrh	r0, [r4]
	add	r0, r0, #7
	uxth	r3, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #7
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a034B28
	add	r0, r4, #4
	ldr	r3, [pc, #1176]	@ 0x2b4b4
	ldrh	r1, [r4]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #8]
	bl _a034DA0
	ldr	sl, [pc, #1136]	@ 0x2b4b8
	mov	r4, #0
	ldr	fp, [pc, #1132]	@ 0x2b4bc
	cmp	r7, #0
	cmpeq	r4, #16
	beq _a02B0E0
	cmp	r9, r4
	ldr	r0, [pc, #1116]	@ 0x2b4c0
	moveq	r6, #1
	movne	r6, #0
	ldr	r3, [r0, r6, lsl #2]
	add	r0, r4, r4, lsl #2
	add	r5, fp, r0, lsl #1
	ldr	r0, [sp, #8]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	bl _a034DA0
	ldr	r0, [pc, #1080]	@ 0x2b4c4
	ldrh	r1, [sl]
	add	r0, r0, r4, lsl #3
	ldr	r3, [r0, r6, lsl #2]
	ldrh	r0, [r5]
	add	r0, r0, r1
	ldrh	r1, [sl, #2]
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #8]
	bl _a034DA0
	cmp	r8, r4
	bne _a02B0E0
	mov	r1, #3
	ldrh	r0, [r5, #6]
	strd	r0, [sp]
	ldrh	r3, [r5, #4]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	ldr	r0, [sp, #8]
	bl _a035868
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #17
	bcc _a02B04C
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02B0F8 @ 0x02B0F8 (564 B) ---- */
	.section .t02B0F8,"ax",%progbits
	.global _f02B0F8
_f02B0F8:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r0, [pc, #884]	@ 0x2b47c
	sub	sp, sp, #20
	ldr	r0, [r0]
	bl _a031DAC
	mov	r1, #241	@ 0xf1
	str	r0, [sp, #12]
	mov	r0, #484	@ 0x1e4
	mov	r2, #2
	strd	r0, [sp]
	mov	r3, #158	@ 0x9e
	ldr	r0, [sp, #12]
	movw	r1, #2081	@ 0x821
	str	r2, [sp, #8]
	mov	r2, #161	@ 0xa1
	bl _a034C0C
	mov	r1, #237	@ 0xed
	mov	r0, #480	@ 0x1e0
	mov	r3, #160	@ 0xa0
	mov	r2, #163	@ 0xa3
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	ldr	r0, [sp, #12]
	bl _a034B28
	ldr	r5, [pc, #868]	@ 0x2b4c8
	ldrh	r1, [r5, #2]
	ldrh	r0, [r5]
	strd	r0, [sp]
	sub	r0, r5, #16
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, #158	@ 0x9e
	add	r0, r0, #161	@ 0xa1
	uxth	r3, r1
	uxth	r2, r0
	ldr	r0, [sp, #12]
	movw	r1, #12678	@ 0x3186
	bl _a034B28
	ldrh	r1, [r5, #2]
	ldrh	r0, [r5]
	strd	r0, [sp]
	sub	r0, r5, #12
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, #158	@ 0x9e
	add	r0, r0, #161	@ 0xa1
	uxth	r3, r1
	uxth	r2, r0
	ldr	r0, [sp, #12]
	movw	r1, #12678	@ 0x3186
	bl _a034B28
	sub	r0, r5, #8
	ldr	r3, [pc, #760]	@ 0x2b4cc
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, #158	@ 0x9e
	uxth	r2, r1
	add	r0, r0, #161	@ 0xa1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	sub	r0, r5, #4
	ldr	r3, [pc, #724]	@ 0x2b4d0
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, #158	@ 0x9e
	uxth	r2, r1
	add	r0, r0, #161	@ 0xa1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldr	fp, [pc, #692]	@ 0x2b4d4
	lsr	r7, r4, #4
	ldr	r9, [pc, #688]	@ 0x2b4d8
	cmp	r7, #3
	and	r6, r4, #15
	movcs	r7, #2
	cmp	r6, #6
	mov	r4, #0
	movcs	r6, #5
	add	sl, fp, #96	@ 0x60
	cmp	r4, r7
	bne _a02B258
	add	r0, fp, r4, lsl #3
	ldr	r3, [pc, #596]	@ 0x2b4a8
	ldr	r8, [r0, #4]
	b _a02B260
	ldr	r8, [fp, r4, lsl #3]
	ldr	r3, [pc, #576]	@ 0x2b4a4
	add	r0, r4, r4, lsl #2
	add	r5, sl, r0, lsl #1
	ldr	r0, [sp, #12]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	bl _a034DA0
	ldrh	r0, [r5]
	mov	r3, r8
	ldrh	r1, [r9]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #3
	bcc _a02B240
	mov	r4, #0
	cmp	r4, r6
	add	r0, fp, r4, lsl #3
	ldreq	r3, [pc, #480]	@ 0x2b4a8
	ldrne	r3, [pc, #472]	@ 0x2b4a4
	ldreq	r7, [r0, #52]	@ 0x34
	ldrne	r7, [r0, #48]	@ 0x30
	add	r0, r4, r4, lsl #2
	add	r5, sl, r0, lsl #1
	ldr	r0, [sp, #12]
	ldrh	r2, [r5, #60]	@ 0x3c
	ldrh	r1, [r5, #62]	@ 0x3e
	bl _a034DA0
	ldrh	r0, [r5, #60]	@ 0x3c
	mov	r3, r7
	ldrh	r1, [r9]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r5, #62]	@ 0x3e
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #6
	bcc _a02B2B8
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02B32C @ 0x02B32C (452 B) ---- */
	.section .t02B32C,"ax",%progbits
	.global _f02B32C
_f02B32C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	ldr	r0, [pc, #320]	@ 0x2b47c
	sub	sp, sp, #12
	ldr	r0, [r0]
	bl _a031DAC
	mov	r1, #101	@ 0x65
	mov	fp, r0
	mov	r2, #2
	mov	r0, #364	@ 0x16c
	strd	r0, [sp]
	mov	r3, #218	@ 0xda
	str	r2, [sp, #8]
	mov	r2, #161	@ 0xa1
	movw	r1, #2081	@ 0x821
	mov	r0, fp
	bl _a034C0C
	mov	r1, #97	@ 0x61
	mov	r0, #360	@ 0x168
	mov	r3, #220	@ 0xdc
	mov	r2, #163	@ 0xa3
	strd	r0, [sp]
	movw	r1, #19049	@ 0x4a69
	mov	r0, fp
	bl _a034B28
	ldr	r0, [pc, #324]	@ 0x2b4dc
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	ldr	r0, [pc, #312]	@ 0x2b4e0
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, #218	@ 0xda
	add	r0, r0, #161	@ 0xa1
	uxth	r3, r1
	uxth	r2, r0
	movw	r1, #12678	@ 0x3186
	mov	r0, fp
	bl _a034B28
	ldr	r0, [pc, #276]	@ 0x2b4e4
	ldr	r3, [pc, #276]	@ 0x2b4e8
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, #218	@ 0xda
	uxth	r2, r1
	add	r0, r0, #161	@ 0xa1
	uxth	r1, r0
	mov	r0, fp
	bl _a034DA0
	ldr	r8, [pc, #244]	@ 0x2b4ec
	mov	r4, #0
	ldr	r9, [pc, #216]	@ 0x2b4d8
	add	sl, r8, #24
	cmp	r4, r7
	bne _a02B418
	add	r0, r8, r4, lsl #3
	ldr	r3, [pc, #148]	@ 0x2b4a8
	ldr	r6, [r0, #4]
	b _a02B420
	ldr	r6, [r8, r4, lsl #3]
	ldr	r3, [pc, #128]	@ 0x2b4a4
	add	r0, r4, r4, lsl #2
	add	r5, sl, r0, lsl #1
	mov	r0, fp
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	bl _a034DA0
	ldrh	r0, [r5]
	mov	r3, r6
	ldrh	r1, [r9]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, fp
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #3
	bcc _a02B400
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r4, r3, ip, lsr #24
	addcs	r2, r0, r8, asr #23
	addcs	r2, r0, r8, asr #17
	addcs	r2, r0, r8, asr #21
	addcs	r2, r0, r8, asr #27
	andscs	sp, r6, r0, lsr #21
	andscs	lr, r6, r8, ror #3
	andscs	lr, r6, ip, asr r2
	andscs	lr, r6, ip, ror #4
	/* 2B4A0: ldrdcs	r0, [r0], r8 */
	.word 0x208005D8
	andscs	sp, r6, r0, ror sl
	andscs	sp, r6, r0, ror #20
	addcs	r0, r0, ip, ror r7
	addcs	r0, r0, r4, ror r7
	andscs	lr, r6, r8, lsl #3
	addcs	r0, r0, r0, lsl #15
	/* 2B4BC: mulscs	r6, r8, r1 */
	.word 0x2016E198
	addcs	r0, r0, r8, lsl #16
	addcs	r3, r0, r8, ror r8
	addcs	r0, r0, r0, lsr #12
	andscs	sp, r6, ip, lsl #6
	andscs	sp, r6, ip, lsl r3
	andscs	sp, r6, ip, lsr #6
	addcs	r0, r0, r4, lsl #9
	addcs	r0, r0, r0, lsl #9
	addcs	r0, r0, ip, ror r4
	addcs	r0, r0, r8, ror r4
	andscs	ip, r6, r0, lsr #9
	/* 2B4EC: @ <UNDEFINED> instruction: 0x2016c4b0 */
	.word 0x2016C4B0

/* ---- f_02B4F0 @ 0x02B4F0 (916 B) ---- */
	.section .t02B4F0,"ax",%progbits
	.global _f02B4F0
_f02B4F0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	sl, r0
	ldr	r0, [pc, #-132]	@ 0x2b47c
	sub	sp, sp, #36	@ 0x24
	mov	fp, r2
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #12]
	ldrb	r0, [sl, #148]	@ 0x94
	and	r0, r0, #15
	strb	r0, [sp, #20]
	ldrb	r0, [r4, #148]	@ 0x94
	and	r0, r0, #15
	strb	r0, [sp, #16]
	ldrb	r0, [sl, #150]	@ 0x96
	strb	r0, [sp, #28]
	ldrb	r0, [r4, #150]	@ 0x96
	strb	r0, [sp, #24]
	mov	r9, #0
	ldrb	r0, [sp, #20]
	mov	r5, #12
	cmp	r0, #10
	bls _a02B558
	mov	r0, #10
	strb	r0, [sp, #20]
	ldrb	r0, [sp, #28]
	cmp	r0, #11
	bls _a02B56C
	mov	r0, #11
	strb	r0, [sp, #28]
	cmp	fp, #0
	ldr	r6, [pc, #2196]	@ 0x2be0c
	mov	r7, #2
	mov	r8, #60	@ 0x3c
	bne _a02B590
	ldrb	r0, [sl, #147]	@ 0x93
	ldrb	r1, [r4, #147]	@ 0x93
	cmp	r0, r1
	beq _a02B65C
	mov	fp, #296	@ 0x128
	ldr	r0, [pc, #2160]	@ 0x2be0c
	movw	sl, #678	@ 0x2a6
	str	r7, [sp, #8]
	mov	r9, #1
	str	sl, [sp]
	movw	r1, #2081	@ 0x821
	str	fp, [sp, #4]
	add	r4, r0, #120	@ 0x78
	ldrh	r3, [r0, #120]	@ 0x78
	ldrh	r2, [r0, #122]	@ 0x7a
	ldr	r0, [sp, #12]
	bl _a034C0C
	strd	sl, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r4]
	ldrh	r2, [r4, #2]
	ldr	r0, [sp, #12]
	bl _a034B28
	ldrh	r2, [r4]
	ldrh	r1, [r4, #2]
	ldr	r3, [pc, #2084]	@ 0x2be10
	ldr	r0, [sp, #12]
	bl _a034E8C
	add	r0, r5, r5, lsl #2
	mov	r4, #8
	movw	sl, #670	@ 0x29e
	add	r5, r6, r0, lsl #1
	ldr	r3, [pc, #2060]	@ 0x2be14
	ldrh	r0, [r5]
	ldrh	r1, [r5, #2]
	add	r0, r0, r4
	uxth	r2, r0
	ldr	r0, [sp, #12]
	bl _a034E8C
	add	r0, r4, #1
	uxth	r4, r0
	cmp	r4, sl
	bcc _a02B600
	ldr	r0, [pc, #2020]	@ 0x2be18
	ldrh	r1, [r5]
	ldr	r3, [pc, #2016]	@ 0x2be1c
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	ldrb	r0, [sp, #16]
	ldrb	r1, [sp, #20]
	cmp	r0, r1
	bne _a02B680
	ldrb	r0, [sp, #24]
	ldrb	r1, [sp, #28]
	cmp	r0, r1
	cmpeq	r9, #0
	beq _a02B87C
	mov	r4, #0
	ldr	r5, [pc, #1940]	@ 0x2be20
	ldr	r9, [pc, #1940]	@ 0x2be24
	add	sl, r5, #88	@ 0x58
	ldr	r0, [r5, r4, lsl #2]
	ldrh	r2, [r0, #2]
	ldrh	r1, [r0]
	str	r2, [sp, #4]
	str	r1, [sp]
	ldr	r3, [r0, #12]
	add	r0, r4, r4, lsl #2
	add	r0, r6, r0, lsl #1
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a034A04
	add	r0, r9, r4, lsl #2
	ldr	r3, [sl, r4, lsl #2]
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #10
	bls _a02B690
	ldrb	r1, [sp, #20]
	ldr	r4, [pc, #1844]	@ 0x2be28
	ldrb	r0, [sp, #20]
	ldr	r1, [r4, r1, lsl #2]
	ldrh	r1, [r1, #2]
	ldr	r0, [r4, r0, lsl #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	ldrb	r0, [sp, #20]
	ldr	r5, [pc, #1816]	@ 0x2be2c
	add	r0, r0, r0, lsl #2
	ldrh	r1, [r5]
	add	r0, r6, r0, lsl #1
	ldrh	r0, [r0]
	add	r0, r0, r1
	uxth	r3, r0
	ldrb	r0, [sp, #20]
	ldrh	r1, [r5, #2]
	add	r0, r0, r0, lsl #2
	add	r0, r6, r0, lsl #1
	ldrh	r0, [r0, #2]
	add	r0, r0, r1
	movw	r1, #2081	@ 0x821
	uxth	r2, r0
	ldr	r0, [sp, #12]
	bl _a034B28
	ldrb	r0, [sp, #20]
	ldrh	r1, [r5]
	add	r0, r0, r0, lsl #2
	add	r0, r6, r0, lsl #1
	ldrh	r0, [r0]
	add	r0, r0, r1
	uxth	r2, r0
	ldrb	r0, [sp, #20]
	ldrh	r1, [r5, #2]
	add	r0, r0, r0, lsl #2
	add	r0, r6, r0, lsl #1
	ldrh	r0, [r0, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldrb	r0, [sp, #20]
	ldr	r3, [r4, r0, lsl #2]
	ldr	r0, [sp, #12]
	bl _a034DA0
	mov	r0, #104	@ 0x68
	mov	r3, #628	@ 0x274
	str	r0, [sp]
	movw	r2, #390	@ 0x186
	ldr	r0, [sp, #12]
	movw	r1, #12678	@ 0x3186
	str	r8, [sp, #4]
	str	r7, [sp, #8]
	bl _a034C0C
	mov	r1, #56	@ 0x38
	mov	r0, #100	@ 0x64
	movw	r3, #630	@ 0x276
	mov	r2, #392	@ 0x188
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldr	r0, [sp, #12]
	bl _a034B28
	ldr	r3, [pc, #1612]	@ 0x2be30
	mov	r2, #628	@ 0x274
	ldr	r0, [sp, #12]
	movw	r1, #390	@ 0x186
	bl _a034DA0
	ldr	r3, [pc, #1596]	@ 0x2be34
	mov	r2, #636	@ 0x27c
	ldr	r0, [sp, #12]
	mov	r1, #412	@ 0x19c
	bl _a034DA0
	ldrb	r0, [sp, #28]
	cmp	r0, #11
	bcs _a02B844
	ldrb	r0, [sp, #28]
	add	r0, r0, r0, lsl #2
	add	r0, r6, r0, lsl #1
	ldrh	r2, [r0]
	ldrb	r0, [sp, #28]
	ldr	r3, [pc, #1548]	@ 0x2be38
	add	r0, r0, r0, lsl #2
	add	r0, r6, r0, lsl #1
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #12]
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a034DA0
	mov	r0, #3
	str	r8, [sp]
	str	r0, [sp, #4]
	ldrb	r0, [sp, #28]
	add	r0, r0, r0, lsl #2
	add	r0, r6, r0, lsl #1
	ldrh	r2, [r0]
	ldrb	r0, [sp, #28]
	mov	r3, #104	@ 0x68
	add	r0, r0, r0, lsl #2
	add	r0, r6, r0, lsl #1
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #12]
	bl _a035868
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02B884 @ 0x02B884 (252 B) ---- */
	.section .t02B884,"ax",%progbits
	.global _f02B884
_f02B884:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	ldr	r0, [pc, #-1048]	@ 0x2b47c
	sub	sp, sp, #8
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r4, #7
	mov	r1, #296	@ 0x128
	ldreq	r6, [pc, #1424]	@ 0x2be3c
	mov	sl, r0
	ldrne	r6, [pc, #1420]	@ 0x2be40
	movw	r0, #439	@ 0x1b7
	strd	r0, [sp]
	movw	r3, #361	@ 0x169
	mov	r2, #184	@ 0xb8
	movw	r1, #19049	@ 0x4a69
	mov	r0, sl
	bl _a034B28
	ldr	r7, [pc, #1392]	@ 0x2be44
	mov	r5, #0
	ldr	r9, [pc, #1388]	@ 0x2be48
	add	r8, r7, #160	@ 0xa0
	add	r0, r5, r5, lsl #2
	add	r4, r7, r0, lsl #1
	ldrh	r0, [r4, #6]
	ldrh	r1, [r4, #4]
	sub	r0, r0, #2
	sub	r1, r1, #2
	uxth	r0, r0
	uxth	r1, r1
	str	r0, [sp, #4]
	str	r1, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r0, [r4]
	add	r0, r0, #1
	uxth	r3, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #1
	uxth	r2, r0
	mov	r0, sl
	bl _a034B28
	ldrh	r2, [r4]
	mov	r0, sl
	ldrh	r1, [r4, #2]
	ldr	r3, [r9, r5, lsl #2]
	bl _a034DA0
	add	r0, r8, r5, lsl #2
	ldr	r3, [r6, r5, lsl #2]
	ldrh	r1, [r4]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r4, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, sl
	bl _a034DA0
	add	r5, r5, #1
	cmp	r5, #15
	blt _a02B8DC
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_02B980 @ 0x02B980 (208 B) ---- */
	.section .t02B980,"ax",%progbits
	.global _f02B980
_f02B980:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r7, r0
	ldr	r0, [pc, #-1300]	@ 0x2b47c
	ldr	r0, [r0]
	bl _a031DAC
	mov	fp, r0
	ldr	r0, [pc, #1196]	@ 0x2be4c
	ldrh	r2, [r0, #144]	@ 0x90
	ldrh	r0, [r0, #146]	@ 0x92
	bfi	r1, r2, #0, #16
	bfi	r1, r0, #16, #16
	mov	r0, #1
	bl _a02ADE4
	ldr	r3, [pc, #1172]	@ 0x2be50
	movw	r2, #355	@ 0x163
	mov	r1, #169	@ 0xa9
	mov	r0, fp
	bl _a034DA0
	ldr	r8, [pc, #1156]	@ 0x2be54
	mov	r4, #0
	ldr	r9, [pc, #1152]	@ 0x2be58
	add	sl, r8, #80	@ 0x50
	cmp	r4, r7
	bne _a02B9F0
	add	r0, r8, r4, lsl #3
	ldr	r3, [pc, #-1348]	@ 0x2b4a8
	ldr	r6, [r0, #4]
	b _a02B9F8
	ldr	r6, [r8, r4, lsl #3]
	ldr	r3, [pc, #-1368]	@ 0x2b4a4
	add	r0, r4, r4, lsl #2
	add	r5, sl, r0, lsl #1
	mov	r0, fp
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	bl _a034DA0
	ldrh	r0, [r5]
	mov	r3, r6
	ldrh	r1, [r9]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, fp
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #10
	bcc _a02B9D8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_02BA50 @ 0x02BA50 (224 B) ---- */
	.section .t02BA50,"ax",%progbits
	.global _f02BA50
_f02BA50:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r0, [pc, #-1508]	@ 0x2b47c
	mov	r7, r1
	ldr	r0, [r0]
	bl _a031DAC
	mov	fp, r0
	ldrb	r0, [r4, #150]	@ 0x96
	strb	r0, [sp]
	ldr	r0, [pc, #992]	@ 0x2be5c
	ldrh	r2, [r0, #56]	@ 0x38
	ldrh	r0, [r0, #58]	@ 0x3a
	bfi	r1, r2, #0, #16
	bfi	r1, r0, #16, #16
	mov	r0, #1
	bl _a02ADE4
	ldr	r0, [pc, #968]	@ 0x2be60
	ldr	r3, [pc, #968]	@ 0x2be64
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	mov	r0, fp
	bl _a034DA0
	ldr	r8, [pc, #952]	@ 0x2be68
	mov	r4, #0
	ldr	r9, [pc, #948]	@ 0x2be6c
	sub	sl, r8, #132	@ 0x84
	cmp	r4, r7
	bne _a02BAD0
	add	r0, r8, r4, lsl #3
	ldr	r3, [pc, #-1572]	@ 0x2b4a8
	ldr	r6, [r0, #4]
	b _a02BAD8
	ldr	r6, [r8, r4, lsl #3]
	ldr	r3, [pc, #-1592]	@ 0x2b4a4
	add	r0, r4, r4, lsl #2
	add	r5, sl, r0, lsl #1
	mov	r0, fp
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	bl _a034DA0
	ldrh	r0, [r5]
	mov	r3, r6
	ldrh	r1, [r9]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, fp
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #12
	bcc _a02BAB8
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02BB30 @ 0x02BB30 (268 B) ---- */
	.section .t02BB30,"ax",%progbits
	.global _f02BB30
_f02BB30:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	ldr	r0, [pc, #-1732]	@ 0x2b47c
	mov	fp, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp]
	ldr	r0, [pc, #796]	@ 0x2be70
	ldrh	r2, [r0, #92]	@ 0x5c
	ldrh	r0, [r0, #94]	@ 0x5e
	bfi	r1, r2, #0, #16
	bfi	r1, r0, #16, #16
	mov	r0, #2
	bl _a02ADE4
	ldr	r0, [pc, #772]	@ 0x2be74
	ldr	r3, [pc, #772]	@ 0x2be78
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp]
	bl _a034DA0
	ldr	r8, [pc, #756]	@ 0x2be7c
	mov	r4, #0
	ldr	r9, [pc, #752]	@ 0x2be80
	sub	sl, r8, #172	@ 0xac
	b _a02BB9C
	cmp	r4, #15
	beq _a02BBC0
	cmp	r4, fp
	bne _a02BBB4
	add	r0, r8, r4, lsl #3
	ldr	r3, [pc, #-1800]	@ 0x2b4a8
	ldr	r6, [r0, #4]
	b _a02BBE4
	ldr	r6, [r8, r4, lsl #3]
	ldr	r3, [pc, #-1820]	@ 0x2b4a4
	b _a02BBE4
	ldrb	r0, [r7, #5]
	tst	r0, #64	@ 0x40
	beq _a02BBDC
	ldr	r3, [pc, #-1836]	@ 0x2b4a8
	add	r0, r3, #496	@ 0x1f0
	ldr	r6, [r0, #124]	@ 0x7c
	b _a02BBE4
	ldr	r3, [pc, #672]	@ 0x2be84
	ldr	r6, [r8, #120]	@ 0x78
	add	r0, r4, r4, lsl #2
	add	r5, sl, r0, lsl #1
	ldr	r0, [sp]
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	bl _a034DA0
	ldrh	r0, [r5]
	mov	r3, r6
	ldrh	r1, [r9]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp]
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #16
	bcc _a02BB94
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02BC3C @ 0x02BC3C (632 B) ---- */
	.section .t02BC3C,"ax",%progbits
	.global _f02BC3C
_f02BC3C:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r3
	ldr	r0, [pc, #-2000]	@ 0x2b47c
	sub	sp, sp, #20
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #4]
	mov	r6, #0
	ldr	r0, [sp, #20]
	sub	r0, r0, #1
	and	r1, r0, #255	@ 0xff
	ldr	r0, [pc, #536]	@ 0x2be88
	ldrb	r0, [r0, r1]
	str	r0, [sp, #12]
	ldr	r0, [sp, #20]
	cmp	r0, #1
	cmpne	r0, #2
	beq _a02BC94
	cmp	r0, #3
	beq _a02BD08
	cmp	r0, #4
	bne _a02BCA8
	ldr	r0, [pc, #496]	@ 0x2be8c
	ldr	r0, [r0, r1, lsl #2]
	str	r0, [sp, #8]
	ldr	r0, [pc, #488]	@ 0x2be90
	ldr	r6, [r0, r1, lsl #2]
	mov	r4, #0
	ldr	r0, [sp, #12]
	cmp	r0, #0
	bls _a02BDEC
	ldr	r0, [pc, #468]	@ 0x2be94
	add	sl, r0, r5, lsl #2
	ldr	r0, [sp, #20]
	cmp	r0, #3
	movne	r0, r4
	beq _a02BD3C
	ldr	r1, [sp, #24]
	cmp	r0, r1
	bne _a02BDF4
	ldr	r0, [sp, #28]
	cmp	r0, #0
	beq _a02BD54
	ldr	r0, [pc, #428]	@ 0x2be9c
	ldr	r9, [pc, #420]	@ 0x2be98
	ldr	r5, [pc, #424]	@ 0x2bea0
	ldrh	r7, [r0, #58]	@ 0x3a
	add	r0, r4, r4, lsl #1
	add	r0, r6, r0, lsl #2
	ldr	r8, [r0, #8]
	b _a02BD70
	cmp	r5, #4
	ldr	r2, [pc, #400]	@ 0x2bea4
	movcs	r5, #3
	cmp	r5, #1
	moveq	r0, #1
	movne	r0, #0
	add	r1, r0, r0, lsl #2
	add	r0, r0, r0, lsl #1
	add	r1, r2, r1, lsl #3
	str	r1, [sp, #8]
	add	r1, r2, #80	@ 0x50
	add	r6, r1, r0, lsl #4
	b _a02BCA8
	ldrb	r0, [sl, r4]
	cmp	r0, #1
	bne _a02BDD8
	add	r0, sl, r4
	ldrb	r0, [r0, #16]
	b _a02BCD0
	ldr	r0, [pc, #320]	@ 0x2be9c
	ldr	r9, [pc, #328]	@ 0x2bea8
	ldrh	r7, [r0, #56]	@ 0x38
	add	r0, r4, r4, lsl #1
	add	r0, r6, r0, lsl #2
	ldr	r8, [r0, #4]
	ldr	r5, [pc, #312]	@ 0x2beac
	mov	r0, #104	@ 0x68
	str	r0, [sp]
	add	r1, r4, r4, lsl #2
	ldr	r0, [sp, #8]
	mov	r3, #107	@ 0x6b
	add	fp, r0, r1, lsl #1
	ldr	r0, [pc, #268]	@ 0x2be9c
	ldrh	r2, [fp]
	ldrh	r1, [r0, #58]	@ 0x3a
	ldr	r0, [sp, #4]
	bl _a034A8C
	ldrh	r2, [fp]
	mov	r3, r9
	ldr	r0, [sp, #4]
	mov	r1, r7
	bl _a034DA0
	ldrh	r0, [fp]
	mov	r3, r8
	ldrh	r1, [r5]
	add	r0, r0, r1
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r7
	uxth	r1, r0
	ldr	r0, [sp, #4]
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	ldr	r0, [sp, #12]
	cmp	r4, r0
	bcc _a02BCC0
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #160]	@ 0x2be9c
	ldr	r9, [pc, #176]	@ 0x2beb0
	ldrh	r7, [r0, #56]	@ 0x38
	add	r0, r4, r4, lsl #1
	ldr	r8, [r6, r0, lsl #2]
	b _a02BD6C
	/* 2BE0C: @ <UNDEFINED> instruction: 0x2016d9b0 */
	.word 0x2016D9B0
	andscs	sp, r6, r0, lsl #21
	/* 2BE14: mulscs	r6, r0, sl */
	.word 0x2016DA90
	addcs	r0, r0, r4, lsl r7
	andscs	sp, r6, r0, lsr #19
	addcs	r3, r0, r8, asr r1
	andscs	sp, r6, r2, lsr sl
	addcs	r3, r0, r4, lsl #3
	addcs	r0, r0, r0, lsl r7
	andscs	sp, r6, r8, lsl r0
	andscs	ip, r6, r8, asr pc
	/* 2BE38: mulscs	r6, r0, r9 */
	.word 0x2016D990
	/* 2BE3C: ldrdcs	r2, [r0], r8 */
	.word 0x208025D8
	addcs	r2, r0, r4, lsl r6
	/* 2BE44: @ <UNDEFINED> instruction: 0x2016cddc */
	.word 0x2016CDDC
	umullcs	r2, r0, ip, r5
	andscs	sp, r6, r8, ror #21
	/* 2BE50: @ <UNDEFINED> instruction: 0x2016dab4 */
	.word 0x2016DAB4
	andscs	sp, r6, r4, asr #21
	addcs	r0, r0, r8, lsl r7
	andscs	sp, r6, r8, ror #29
	addcs	r0, r0, r0, asr #14
	/* 2BE64: mulscs	r6, r8, lr */
	.word 0x2016DE98
	andscs	sp, r6, ip, lsr #30
	addcs	r0, r0, ip, lsr r7
	andscs	sp, r6, r8, ror #23
	addcs	r0, r0, r8, lsr r7
	/* 2BE78: mulscs	r6, r4, fp */
	.word 0x2016DB94
	andscs	sp, r6, r0, asr ip
	addcs	r0, r0, r4, lsr r7
	/* 2BE84: ldrdcs	r3, [r0], ip */
	.word 0x208031DC
	/* 2BE88: @ <UNDEFINED> instruction: 0x2016c3f0 */
	.word 0x2016C3F0
	umullcs	r2, r0, r4, r8
	addcs	r2, r0, r4, lsr #17
	/* 2BE94: @ <UNDEFINED> instruction: 0x2016d5b4 */
	.word 0x2016D5B4
	andscs	sp, r6, ip, lsr #9
	addcs	r0, r0, ip, lsl #8
	addcs	r0, r0, r4, lsr r6
	andscs	sp, r6, r4, lsl #10
	/* 2BEA8: @ <UNDEFINED> instruction: 0x2016d4bc */
	.word 0x2016D4BC
	addcs	r0, r0, r0, lsr r6
	andscs	sp, r6, ip, asr #9

/* ---- f_02BEB4 @ 0x02BEB4 (220 B) ---- */
	.section .t02BEB4,"ax",%progbits
	.global _f02BEB4
_f02BEB4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r6, r0
	ldr	r0, [pc, #-2632]	@ 0x2b47c
	ldr	r0, [r0]
	bl _a031DAC
	mov	fp, r0
	ldr	r0, [pc, #2552]	@ 0x2c8cc
	ldrh	r2, [r0, #120]	@ 0x78
	ldrh	r0, [r0, #122]	@ 0x7a
	bfi	r1, r2, #0, #16
	bfi	r1, r0, #16, #16
	mov	r0, #0
	bl _a02ADE4
	ldr	r3, [pc, #2528]	@ 0x2c8d0
	mov	r2, #197	@ 0xc5
	mov	r1, #117	@ 0x75
	mov	r0, fp
	bl _a034DA0
	ldr	r8, [pc, #2512]	@ 0x2c8d4
	cmp	r6, #5
	ldr	r9, [pc, #-2668]	@ 0x2b4a0
	movhi	r6, #5
	mov	r4, #0
	add	sl, r8, #48	@ 0x30
	ldr	r7, [r8, r4, lsl #3]
	cmp	r7, #0
	beq _a02BF7C
	cmp	r4, r6
	ldrne	r3, [pc, #-2696]	@ 0x2b4a4
	bne _a02BF38
	add	r0, r8, r4, lsl #3
	ldr	r3, [pc, #-2704]	@ 0x2b4a8
	ldr	r7, [r0, #4]
	add	r0, r4, r4, lsl #2
	add	r5, sl, r0, lsl #1
	mov	r0, fp
	ldrh	r2, [r5]
	ldrh	r1, [r5, #2]
	bl _a034DA0
	ldrh	r0, [r5]
	mov	r3, r7
	ldrh	r1, [r9]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, fp
	bl _a034DA0
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #6
	bcc _a02BF14
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_02BF90 @ 0x02BF90 (388 B) ---- */
	.section .t02BF90,"ax",%progbits
	.global _f02BF90
_f02BF90:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldrb	r4, [r0, #147]	@ 0x93
	mov	fp, r2
	ldrb	r6, [r0, #148]	@ 0x94
	ldrb	sl, [r0, #150]	@ 0x96
	ldrb	r0, [r0, #149]	@ 0x95
	ldrb	r8, [r5, #151]	@ 0x97
	and	r9, r0, #1
	ldrb	r0, [r5, #11]
	ubfx	r7, r0, #5, #1
	ldr	r0, [pc, #-2888]	@ 0x2b47c
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r4, #8
	beq _a02C0C0
	bgt _a02C004
	cmp	r4, #8
	mov	r0, r4
	ldrcc	pc, [pc, r4, lsl #2]
	b _a02C10C
	andscs	ip, r2, r0, rrx
	andscs	ip, r2, r0, ror r0
	andscs	ip, r2, r0, ror r0
	andscs	ip, r2, r0, ror r0
	andscs	ip, r2, r0, ror r0
	andscs	ip, r2, r8, lsl #1
	ldrhcs	ip, [r2], -r0
	andscs	ip, r2, r0, asr #1
	cmp	r4, #12
	beq _a02C09C
	bgt _a02C040
	cmp	r4, #9
	beq _a02C0D0
	cmp	r4, #10
	beq _a02C0E0
	cmp	r4, #11
	bne _a02C10C
	ldr	r1, [sp, #4]
	add	sp, sp, #12
	mov	r2, fp
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02B4F0
	cmp	r4, #13
	beq _a02C0F0
	cmp	r4, #14
	bne _a02C10C
	add	sp, sp, #12
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02AEB0
	add	sp, sp, #12
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02BEB4
	add	sp, sp, #12
	mov	r3, r8
	mov	r2, r9
	mov	r1, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02BC3C
	add	sp, sp, #12
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02BB30
	add	sp, sp, #12
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02BA50
	add	sp, sp, #12
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02B980
	add	sp, sp, #12
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02B884
	add	sp, sp, #12
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02B32C
	add	sp, sp, #12
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02B0F8
	add	sp, sp, #12
	mov	r2, r7
	mov	r1, sl
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r3, #1
	b _a02AF8C
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02C114 @ 0x02C114 (384 B) ---- */
	.section .t02C114,"ax",%progbits
	.global _f02C114
_f02C114:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	ldrb	r0, [r0]
	ldrb	r1, [r1]
	cmp	r0, r1
	bne _a02C1A4
	cmp	r0, #58	@ 0x3a
	beq _a02C1A4
	bgt _a02C174
	sub	r0, r0, #48	@ 0x30
	cmp	r0, #10
	ldrcc	pc, [pc, r0, lsl #2]
	b _a02C1A4
	andscs	ip, r2, ip, lsr #3
	/* 2C150: @ <UNDEFINED> instruction: 0x2012c1f0 */
	.word 0x2012C1F0
	andscs	ip, r2, r4, lsr #3
	andscs	ip, r2, r4, lsr #3
	andscs	ip, r2, r4, lsr #3
	andscs	ip, r2, r4, lsr #3
	andscs	ip, r2, r4, lsr #3
	andscs	ip, r2, r8, lsl #4
	andscs	ip, r2, r0, lsr #4
	andscs	ip, r2, r0, asr r2
	cmp	r0, #80	@ 0x50
	beq _a02C1A4
	bgt _a02C194
	cmp	r0, #64	@ 0x40
	beq _a02C1A4
	cmp	r0, #65	@ 0x41
	beq _a02C238
	b _a02C1A4
	cmp	r0, #98	@ 0x62
	beq _a02C1A4
	cmp	r0, #112	@ 0x70
	beq _a02C268
	mvn	r0, #0
	pop	{r4, r5, r6, pc}
	mov	r2, #19
	add	r1, r5, #147	@ 0x93
	add	r0, r4, #147	@ 0x93
	/* 2C1B8: blx	0x53f58 */
	.word 0xFA009F66
	sxtb	r0, r0
	cmp	r0, #0
	bne _a02C284
	ldrb	r0, [r4, #147]	@ 0x93
	cmp	r0, #5
	bne _a02C28C
	ldrb	r0, [r4, #5]
	ldrb	r1, [r5, #5]
	and	r0, r0, #64	@ 0x40
	and	r1, r1, #64	@ 0x40
	cmp	r0, r1
	bne _a02C284
	b _a02C28C
	mov	r2, #9
	add	r1, r5, #147	@ 0x93
	add	r0, r4, #147	@ 0x93
	/* 2C1FC: blx	0x53f58 */
	.word 0xFA009F55
	sxtb	r0, r0
	b _a02C27C
	movw	r2, #423	@ 0x1a7
	add	r1, r5, #147	@ 0x93
	add	r0, r4, #147	@ 0x93
	/* 2C214: blx	0x53f58 */
	.word 0xFA009F4F
	sxtb	r0, r0
	b _a02C27C
	mov	r2, #203	@ 0xcb
	add	r1, r5, #147	@ 0x93
	add	r0, r4, #147	@ 0x93
	/* 2C22C: blx	0x53f58 */
	.word 0xFA009F49
	sxtb	r0, r0
	b _a02C27C
	mov	r2, #173	@ 0xad
	add	r1, r5, #147	@ 0x93
	add	r0, r4, #147	@ 0x93
	/* 2C244: blx	0x53f58 */
	.word 0xFA009F43
	sxtb	r0, r0
	b _a02C27C
	mov	r2, #80	@ 0x50
	add	r1, r5, #147	@ 0x93
	add	r0, r4, #147	@ 0x93
	/* 2C25C: blx	0x53f58 */
	.word 0xFA009F3D
	sxtb	r0, r0
	b _a02C27C
	mov	r2, #74	@ 0x4a
	add	r1, r5, #147	@ 0x93
	add	r0, r4, #147	@ 0x93
	/* 2C274: blx	0x53f58 */
	.word 0xFA009F37
	sxtb	r0, r0
	cmp	r0, #0
	beq _a02C28C
	mov	r0, #1
	pop	{r4, r5, r6, pc}
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_02C294 @ 0x02C294 (248 B) ---- */
	.section .t02C294,"ax",%progbits
	.global _f02C294
_f02C294:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, [pc, #-1032]	@ 0x2be9c
	ldrb	r1, [r5, #14]
	cmp	r1, #0
	cmpne	r1, #3
	bne _a02C388
	ldrb	r0, [r4, #36]	@ 0x24
	lsrs	r0, r0, #4
	bne _a02C31C
	bl _a005DB8
	cmn	r0, #1
	bne _a02C30C
	ldr	r0, [pc, #1544]	@ 0x2c8d8
	ldrb	r1, [r0, #45]	@ 0x2d
	cmp	r1, #0
	cmpne	r1, #1
	beq _a02C2F4
	cmp	r1, #4
	cmpne	r1, #5
	beq _a02C2F4
	cmp	r1, #6
	cmpne	r1, #7
	bne _a02C308
	bl _a004094
	cmp	r0, #0
	bne _a02C308
	mvn	r0, #0
	bl _a024480
	bl _a005DC4
	ldrb	r0, [r5, #16]
	ldrb	r1, [r5, #15]
	orrs	r0, r0, r1
	beq _a02C388
	bl _a005C64
	cmp	r0, #0
	bne _a02C368
	bl _a005DB8
	cmp	r0, #0
	bne _a02C368
	ldrb	r1, [r4, #45]	@ 0x2d
	cmp	r1, #0
	cmpne	r1, #1
	beq _a02C35C
	cmp	r1, #4
	cmpne	r1, #5
	beq _a02C35C
	cmp	r1, #6
	cmpne	r1, #7
	bne _a02C368
	bl _a004094
	cmp	r0, #0
	beq _a02C37C
	mov	r0, #3
	strb	r0, [r5, #14]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a028854
	pop	{r4, r5, r6, lr}
	mvn	r0, #0
	b _a024480
	pop	{r4, r5, r6, pc}

/* ---- f_02C38C @ 0x02C38C (216 B) ---- */
	.section .t02C38C,"ax",%progbits
	.global _f02C38C
_f02C38C:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #1344]	@ 0x2c8dc
	sub	sp, sp, #12
	mov	r7, r2
	mov	r5, r1
	ldr	r0, [r0]
	bl _a031DAC
	ldrb	r4, [r4, #44]	@ 0x2c
	mov	r6, r0
	ldrb	r1, [r5, #44]	@ 0x2c
	cmp	r4, #34	@ 0x22
	movcs	r4, #33	@ 0x21
	cmp	r7, #0
	beq _a02C408
	ldr	r0, [pc, #1296]	@ 0x2c8e0
	ldr	r5, [pc, #1296]	@ 0x2c8e4
	ldrh	r1, [r0, #2]
	ldrh	r0, [r0]
	strd	r0, [sp]
	movw	r1, #2081	@ 0x821
	ldrh	r3, [r5]
	mov	r0, r6
	ldrh	r2, [r5, #2]
	bl _a034B28
	ldrh	r2, [r5]
	mov	r0, r6
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #1252]	@ 0x2c8e8
	bl _a034DA0
	b _a02C410
	cmp	r4, r1
	beq _a02C45C
	ldr	r7, [pc, #1236]	@ 0x2c8ec
	ldr	r5, [pc, #1236]	@ 0x2c8f0
	ldr	r1, [r7, r4, lsl #2]
	ldrh	r2, [r1, #2]
	ldrh	r0, [r1]
	movw	r1, #2081	@ 0x821
	str	r2, [sp, #4]
	str	r0, [sp]
	mov	r0, r6
	ldrh	r3, [r5]
	ldrh	r2, [r5, #2]
	bl _a034B28
	ldrh	r2, [r5]
	mov	r0, r6
	ldrh	r1, [r5, #2]
	ldr	r3, [r7, r4, lsl #2]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, lr}
	b _a034DA0
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}

/* ---- f_02C464 @ 0x02C464 (88 B) ---- */
	.section .t02C464,"ax",%progbits
	.global _f02C464
_f02C464:
	push	{r4, lr}
	cmp	r2, #0
	ldrb	r0, [r0, #116]	@ 0x74
	bne _a02C488
	ldrb	r1, [r1, #116]	@ 0x74
	and	r2, r0, #7
	and	r1, r1, #7
	cmp	r2, r1
	beq _a02C4B8
	and	r4, r0, #7
	cmp	r4, #5
	movcs	r4, #4
	mov	r0, r4
	bl _a030300
	ldr	r1, [pc, #-1544]	@ 0x2be9c
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a02C4B8
	mov	r0, r4
	pop	{r4, lr}
	b _a032A80
	pop	{r4, pc}

/* ---- f_02C4BC @ 0x02C4BC (1148 B) ---- */
	.section .t02C4BC,"ax",%progbits
	.global _f02C4BC
_f02C4BC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	sub	sp, sp, #12
	mov	r8, r1
	mov	r0, #0
	bl _a031DAC
	mov	sl, r0
	ldr	r0, [pc, #-1604]	@ 0x2be9c
	ldrb	r0, [r0]
	cmp	r0, #0
	movne	r7, #0
	bne _a02C4F4
	bl _a032AFC
	mov	r7, r0
	ldr	r9, [pc, #1016]	@ 0x2c8f4
	cmp	r8, #0
	mov	fp, sl
	sub	r0, r9, #216	@ 0xd8
	beq _a02C51C
	cmp	r8, #2
	beq _a02C548
	cmp	r8, #3
	beq _a02C580
	b _a02C5B4
	ldr	r1, [pc, #980]	@ 0x2c8f8
	ldrb	r1, [r1]
	str	r1, [sp]
	ldrh	r1, [r0, #200]	@ 0xc8
	bfi	r5, r1, #0, #16
	ldrh	r1, [r0, #202]	@ 0xca
	bfi	r5, r1, #16, #16
	ldrh	r1, [r0, #212]	@ 0xd4
	ldrh	r0, [r0, #214]	@ 0xd6
	bfi	r4, r1, #0, #16
	b _a02C578
	ldr	r1, [pc, #940]	@ 0x2c8fc
	ldrh	r3, [r9, #2]
	ldrh	r2, [r1, #2]
	ldrh	r1, [r1]
	add	r2, r2, r3
	bfi	r5, r2, #16, #16
	ldrh	r2, [r9]
	add	r1, r1, r2
	bfi	r5, r1, #0, #16
	ldrh	r1, [r0, #204]	@ 0xcc
	ldrh	r0, [r0, #206]	@ 0xce
	bfi	r4, r1, #0, #16
	bfi	r4, r0, #16, #16
	b _a02C5B4
	ldr	r2, [pc, #888]	@ 0x2c900
	ldrh	r3, [r9, #2]
	ldrh	r1, [r2, #2]
	add	r1, r1, r3
	bfi	r5, r1, #16, #16
	ldrh	r1, [r2]
	ldrh	r2, [r9]
	add	r1, r1, r2
	bfi	r5, r1, #0, #16
	ldrh	r1, [r0, #208]	@ 0xd0
	ldrh	r0, [r0, #210]	@ 0xd2
	bfi	r4, r1, #0, #16
	bfi	r4, r0, #16, #16
	cmp	r7, #0
	beq _a02C5CC
	lsr	r0, r5, #16
	mvn	r1, #24
	mul	r0, r0, r1
	add	sl, r7, r0, lsl #6
	cmp	r8, #0
	beq _a02C5E8
	cmp	r8, #2
	beq _a02C64C
	cmp	r8, #3
	beq _a02C7C0
	b _a02C754
	ldr	r0, [sp]
	cmp	r0, #3
	bne _a02C754
	lsr	r1, r4, #16
	uxth	r0, r4
	uxth	r3, r5
	strd	r0, [sp]
	lsr	r2, r5, #16
	movw	r1, #8484	@ 0x2124
	mov	r0, sl
	bl _a034B28
	mov	r0, #0
	bl _a0325EC
	ldrb	r0, [r6, #3]
	ldr	r1, [pc, #732]	@ 0x2c904
	and	r0, r0, #3
	cmp	r0, #2
	movhi	r0, #2
	ldr	r3, [r1, r0, lsl #2]
	ldr	r0, [pc, #716]	@ 0x2c908
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	mov	r0, sl
	bl _a034DA0
	b _a02C754
	uxth	r3, r4
	uxth	r2, r5
	lsr	r0, r4, #16
	lsr	r1, r5, #16
	str	r0, [sp]
	mov	r0, sl
	bl _a034A8C
	mov	r0, #0
	bl _a0325EC
	ldr	r8, [pc, #644]	@ 0x2c8fc
	ldrh	r1, [r9]
	ldr	r3, [pc, #652]	@ 0x2c90c
	ldrh	r0, [r8]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r8, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, sl
	bl _a034DA0
	ldrb	r0, [r6, #5]
	ubfx	r0, r0, #4, #1
	cmp	r0, #0
	beq _a02C6E0
	add	r0, r8, #44	@ 0x2c
	ldrh	r1, [r8]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	ldr	r3, [pc, #584]	@ 0x2c910
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r8, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, sl
	bl _a034DA0
	ldr	r1, [pc, #556]	@ 0x2c914
	ldrh	r2, [r8]
	ldrb	r0, [r6, #111]	@ 0x6f
	ldrh	r3, [r1]
	ldrh	r1, [r1, #2]
	and	r0, r0, #7
	cmp	r0, #6
	add	r2, r2, r3
	movcs	r0, #5
	ldrh	r3, [r8, #2]
	uxth	r2, r2
	add	r1, r1, r3
	ldr	r3, [pc, #512]	@ 0x2c918
	uxth	r1, r1
	ldr	r3, [r3, r0, lsl #2]
	mov	r0, sl
	bl _a034DA0
	ldr	r0, [pc, #496]	@ 0x2c91c
	ldrh	r1, [r8]
	ldr	r3, [pc, #492]	@ 0x2c920
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r8, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, sl
	bl _a034DA0
	cmp	r7, #0
	beq _a02C7B8
	lsr	r0, r5, #16
	uxth	r1, r5
	add	r2, r0, r0, lsl #3
	mov	r5, #0
	add	r0, r2, r0, lsl #4
	add	r0, r1, r0, lsl #5
	add	r7, r7, r1, lsl #1
	add	r6, fp, r0, lsl #1
	lsr	r0, r4, #16
	cmp	r0, #0
	ble _a02C7B8
	lsl	r0, r4, #16
	lsr	r8, r0, #15
	mov	r1, r7
	mov	r2, r8
	mov	r0, r6
	bl _a05405C
	lsr	r0, r4, #16
	add	r5, r5, #1
	cmp	r0, r5
	add	r6, r6, #1600	@ 0x640
	add	r7, r7, #1600	@ 0x640
	bgt _a02C790
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	uxth	r3, r4
	uxth	r2, r5
	lsr	r0, r4, #16
	lsr	r1, r5, #16
	str	r0, [sp]
	mov	r0, sl
	bl _a034A8C
	mov	r0, #0
	bl _a0325EC
	ldr	r8, [pc, #276]	@ 0x2c900
	ldrh	r1, [r9]
	ldr	r3, [pc, #304]	@ 0x2c924
	ldrh	r0, [r8]
	add	r0, r0, r1
	ldrh	r1, [r9, #2]
	uxth	r2, r0
	ldrh	r0, [r8, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, sl
	bl _a034DA0
	ldrb	r0, [r6, #5]
	ubfx	r0, r0, #4, #1
	cmp	r0, #0
	beq _a02C854
	add	r0, r8, #28
	ldrh	r1, [r8]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	ldr	r3, [pc, #212]	@ 0x2c910
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r8, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, sl
	bl _a034DA0
	ldr	r0, [pc, #204]	@ 0x2c928
	ldrh	r1, [r8]
	ldr	r3, [pc, #200]	@ 0x2c92c
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r8, #2]
	add	r0, r0, r1
	uxth	r1, r0
	mov	r0, sl
	bl _a034DA0
	ldr	r1, [pc, #164]	@ 0x2c930
	ldrh	r2, [r8]
	ldrb	r0, [r6, #111]	@ 0x6f
	ldrh	r3, [r1]
	ldrh	r1, [r1, #2]
	ubfx	r0, r0, #5, #2
	add	r2, r2, r3
	cmp	r0, #3
	ldrh	r3, [r8, #2]
	movcs	r0, #2
	uxth	r2, r2
	add	r1, r1, r3
	ldr	r3, [pc, #120]	@ 0x2c934
	uxth	r1, r1
	ldr	r3, [r3, r0, lsl #2]
	mov	r0, sl
	bl _a034DA0
	b _a02C754
	andscs	sp, r6, r8, ror #1
	andscs	sp, r6, r4, ror #1
	ldrshcs	sp, [r6], -r4
	addscs	ip, r5, r2, ror #22
	addcs	r4, r3, r8, lsr #24
	addcs	r0, r0, r8, lsl #15
	addcs	r0, r0, r4, lsl #15
	andscs	lr, r6, ip, asr #4
	addcs	r3, r0, r0, lsl #18
	addcs	r0, r0, ip, lsl #15
	addcs	r0, r0, r4, ror #13
	addcs	r0, r0, r0, asr r4
	addcs	r0, r0, ip, asr #13
	/* 2C900: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208006D0
	addcs	r4, r3, r0, lsr #23
	addcs	r0, r0, r8, ror #13
	andscs	sp, r6, r0, lsl #16
	andscs	sp, r6, ip, asr r2
	/* 2C914: strdcs	r0, [r0], ip */
	.word 0x208006FC
	/* 2C918: umullcs	r2, r0, r8, pc	@ <UNPREDICTABLE> */
	.word 0x20802F98
	addcs	r0, r0, r0, lsl #14
	andscs	sp, r6, r0, lsl r8
	andscs	sp, r6, r0, ror #15
	/* 2C928: strdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208006F0
	/* 2C92C: @ <UNDEFINED> instruction: 0x2016d7f0 */
	.word 0x2016D7F0
	/* 2C930: strdcs	r0, [r0], r4 */
	.word 0x208006F4
	addcs	r2, r0, ip, lsl #31

/* ---- f_02C938 @ 0x02C938 (204 B) ---- */
	.section .t02C938,"ax",%progbits
	.global _f02C938
_f02C938:
	push	{r4, lr}
	cmp	r2, #0
	mov	r4, r0
	bne _a02C9B4
	ldrb	r2, [r1, #1]
	ldrb	r0, [r4, #1]
	cmp	r0, r2
	bne _a02C9B4
	ldrb	r0, [r4, #2]
	ldrb	r2, [r1, #2]
	cmp	r0, r2
	bne _a02C9B4
	ldrb	r2, [r4, #3]
	ldrb	r0, [r1, #3]
	and	r3, r2, #7
	and	ip, r0, #7
	cmp	r3, ip
	bne _a02C9B4
	lsl	r2, r2, #30
	cmp	r2, r0, lsl #30
	bne _a02C9B4
	ldrb	r0, [r4, #5]
	ldrb	r2, [r1, #5]
	and	r0, r0, #16
	and	r2, r2, #16
	cmp	r0, r2
	bne _a02C9B4
	ldrb	r0, [r4, #111]	@ 0x6f
	ldrb	r1, [r1, #111]	@ 0x6f
	cmp	r0, r1
	beq _a02CA00
	ldr	r0, [pc, #-196]	@ 0x2c8f8
	ldrb	r0, [r0]
	cmp	r0, #3
	beq _a02C9F0
	ldr	r0, [pc, #-2864]	@ 0x2be9c
	ldrb	r0, [r0, #2]
	cmp	r0, #1
	bne _a02CA00
	mov	r1, #2
	mov	r0, r4
	bl _a02C4BC
	mov	r0, r4
	mov	r1, #3
	pop	{r4, lr}
	b _a02C4BC
	mov	r0, r4
	mov	r1, #0
	pop	{r4, lr}
	b _a02C4BC
	pop	{r4, pc}

/* ---- f_02CA04 @ 0x02CA04 (168 B) ---- */
	.section .t02CA04,"ax",%progbits
	.global _f02CA04
_f02CA04:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r6, r3
	ldr	r7, [pc, #2084]	@ 0x2d238
	mov	r5, r2
	ldr	r8, [pc, #2080]	@ 0x2d23c
	mov	sl, r1
	mov	r9, r0
	mov	r4, #0
	b _a02CA9C
	cmp	r4, #6
	cmpne	r4, #3
	bne _a02CA58
	add	r0, r5, #4
	ldr	r3, [r7, #12]
	mov	r1, sl
	uxth	r5, r0
	mov	r0, r9
	mov	r2, r5
	bl _a034DA0
	sub	r0, r5, #8
	uxth	r5, r0
	umull	r1, r0, r8, r6
	mov	r2, r5
	mov	r1, sl
	lsr	fp, r0, #3
	rsb	r0, fp, #0
	add	r0, r0, r0, lsl #2
	add	r0, r6, r0, lsl #1
	add	r0, r7, r0, lsl #2
	ldr	r3, [r0, #20]
	mov	r0, r9
	bl _a034DA0
	mov	r0, #0
	bl _a0325EC
	sub	r0, r5, #8
	mov	r6, fp
	add	r4, r4, #1
	uxth	r5, r0
	cmp	r6, #0
	cmpne	r4, #8
	blt _a02CA28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_02CAAC @ 0x02CAAC (692 B) ---- */
	.section .t02CAAC,"ax",%progbits
	.global _f02CAAC
_f02CAAC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	sub	sp, sp, #36	@ 0x24
	mov	r5, r1
	mov	r0, #0
	bl _a031DAC
	str	r0, [sp, #8]
	ldr	r0, [pc, #-3124]	@ 0x2be9c
	ldrb	r0, [r0]
	cmp	r0, #0
	movne	r9, #0
	bne _a02CAE4
	bl _a032AFC
	mov	r9, r0
	ldr	r0, [sp, #8]
	cmp	r5, #0
	str	r0, [sp, #24]
	ldr	r0, [pc, #-512]	@ 0x2c8f8
	beq _a02CC58
	cmp	r5, #1
	bne _a02CC50
	add	r5, r0, #696	@ 0x2b8
	ldrb	r8, [r0, #1]
	mov	r6, #6
	ldrb	r0, [r4, #115]	@ 0x73
	mov	sl, #0
	and	r7, r0, #31
	ldrh	r0, [r5, #2]
	cmp	r7, #10
	movcs	r7, #9
	cmp	r9, #0
	str	r0, [sp, #4]
	mov	r0, #800	@ 0x320
	str	r0, [sp, #20]
	beq _a02CB4C
	ldr	r0, [sp, #4]
	mvn	r1, #24
	mul	r0, r0, r1
	add	r0, r9, r0, lsl #6
	str	r0, [sp, #8]
	mov	r0, #9
	str	r0, [sp]
	mov	r2, sl
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #4]
	ldr	r3, [sp, #20]
	bl _a034A8C
	mov	r0, #0
	bl _a0325EC
	cmp	r8, #0
	beq _a02CC64
	ldrb	r1, [r4, #132]	@ 0x84
	ldrb	r0, [r4, #131]	@ 0x83
	strb	r1, [sp, #13]
	ldrb	r1, [r4, #133]	@ 0x85
	and	r0, r0, #15
	strb	r1, [sp, #14]
	ldrb	r1, [r4, #134]	@ 0x86
	strb	r1, [sp, #15]
	strb	r0, [sp, #12]
	add	r0, sp, #12
	bl _a034968
	mov	r8, r0
	ldr	r0, [pc, #1680]	@ 0x2d240
	ldr	r0, [r0, r7, lsl #2]
	add	r1, r0, r8
	sub	r0, r1, r8
	mov	r1, #5
	bl _a055148
	ldr	fp, [pc, #1660]	@ 0x2d244
	mov	r7, r0
	mov	r4, #0
	ldrh	r0, [r5]
	add	r1, fp, r4, lsl #2
	mla	r3, r7, r4, r8
	ldrh	r1, [r1]
	add	r0, r0, r1
	ldrh	r1, [r5, #2]
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a02CA04
	add	r4, r4, #1
	cmp	r4, r6
	blt _a02CBCC
	cmp	r9, #0
	beq _a02CC50
	ldr	r0, [sp, #4]
	add	r6, r9, sl, lsl #1
	mov	r4, #0
	add	r1, r0, r0, lsl #3
	add	r0, r1, r0, lsl #4
	add	r1, sl, r0, lsl #5
	ldr	r0, [sp, #24]
	add	r5, r0, r1, lsl #1
	ldr	r0, [sp, #20]
	lsl	r7, r0, #1
	mov	r1, r6
	mov	r2, r7
	mov	r0, r5
	bl _a05405C
	add	r4, r4, #1
	add	r5, r5, #1600	@ 0x640
	cmp	r4, #9
	add	r6, r6, #1600	@ 0x640
	blt _a02CC2C
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r8, [r0, #1]
	ldr	r5, [pc, #1508]	@ 0x2d248
	b _a02CB08
	ldrb	r1, [r4, #128]	@ 0x80
	ldrb	r0, [r4, #127]	@ 0x7f
	strb	r1, [sp, #13]
	ldrb	r1, [r4, #129]	@ 0x81
	and	r0, r0, #15
	strb	r1, [sp, #14]
	ldrb	r1, [r4, #130]	@ 0x82
	strb	r1, [sp, #15]
	strb	r0, [sp, #12]
	add	r0, sp, #12
	bl _a034968
	ldr	r2, [pc, #1460]	@ 0x2d24c
	mov	r3, r0
	ldrh	r1, [r5]
	ldr	r0, [sp, #8]
	ldrh	r2, [r2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r5, #2]
	bl _a02CA04
	ldr	r0, [pc, #1428]	@ 0x2d250
	add	r1, r7, r7, lsl #1
	ldr	fp, [pc, #1396]	@ 0x2d238
	mov	r6, #0
	add	r0, r0, r7, lsl #4
	str	r0, [sp, #28]
	ldr	r0, [pc, #1408]	@ 0x2d254
	add	r0, r0, r1, lsl #3
	str	r0, [sp]
	mov	r4, #0
	ldr	r0, [sp, #28]
	ldrh	r1, [r5]
	add	r0, r0, r6, lsl #2
	ldrh	r0, [r0]
	add	r0, r0, r1
	add	r1, r6, r6, lsl #1
	uxth	r8, r0
	ldrh	r0, [r5, #2]
	str	r0, [sp, #16]
	ldr	r0, [sp]
	add	r7, r0, r1, lsl #1
	mov	r0, r7
	/* 2CD0C: blx	0x53ffe */
	.word 0xFB009CBA
	cmp	r0, #0
	bls _a02CD50
	ldr	r1, [sp, #16]
	ldrb	r0, [r7, r4]
	mov	r2, r8
	add	r0, fp, r0, lsl #2
	ldr	r3, [r0, #-172]	@ 0xffffff54
	ldr	r0, [sp, #8]
	bl _a034DA0
	add	r0, r8, #8
	add	r4, r4, #1
	uxth	r8, r0
	mov	r0, r7
	/* 2CD44: blx	0x53ffe */
	.word 0xFB009CAC
	cmp	r0, r4
	bhi _a02CD18
	add	r6, r6, #1
	cmp	r6, #4
	blt _a02CCD8
	b _a02CBFC

/* ---- f_02CD60 @ 0x02CD60 (208 B) ---- */
	.section .t02CD60,"ax",%progbits
	.global _f02CD60
_f02CD60:
	push	{r4, lr}
	cmp	r2, #0
	mov	r4, r0
	bne _a02CDD0
	ldrb	r2, [r1, #1]
	ldrb	r0, [r4, #1]
	cmp	r0, r2
	bne _a02CDD0
	ldrb	r0, [r4, #2]
	ldrb	r2, [r1, #2]
	cmp	r0, r2
	bne _a02CDD0
	ldrb	r0, [r4, #3]
	ldrb	r2, [r1, #3]
	and	r0, r0, #7
	and	r2, r2, #7
	cmp	r0, r2
	bne _a02CDD0
	ldrb	r0, [r4, #115]	@ 0x73
	ldrb	r2, [r1, #115]	@ 0x73
	cmp	r0, r2
	bne _a02CDD0
	mov	r2, #16
	add	r0, r4, #119	@ 0x77
	add	r1, r1, #119	@ 0x77
	/* 2CDC4: blx	0x53f58 */
	.word 0xFA009C63
	cmp	r0, #0
	beq _a02CE2C
	ldr	r0, [pc, #-3900]	@ 0x2be9c
	ldr	r1, [pc, #-1252]	@ 0x2c8f8
	ldrb	r0, [r0, #2]
	cmp	r0, #0
	beq _a02CE0C
	cmp	r0, #1
	bne _a02CE2C
	ldrb	r0, [r1]
	cmp	r0, #0
	cmpne	r0, #1
	bne _a02CE2C
	mov	r0, r4
	pop	{r4, lr}
	mov	r1, #1
	b _a02CAAC
	ldrb	r0, [r1]
	cmp	r0, #0
	cmpne	r0, #1
	bne _a02CE2C
	mov	r0, r4
	pop	{r4, lr}
	mov	r1, #0
	b _a02CAAC
	pop	{r4, pc}

/* ---- f_02CE30 @ 0x02CE30 (416 B) ---- */
	.section .t02CE30,"ax",%progbits
	.global _f02CE30
_f02CE30:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r0
	sub	sp, sp, #12
	mov	r5, r3
	mov	r6, r2
	mov	r7, r1
	ldr	r9, [sp, #48]	@ 0x30
	mov	r0, #0
	bl _a031DAC
	mov	fp, r0
	mov	r4, #0
	mov	r0, r4
	bl _a0325EC
	cmp	r8, #0
	beq _a02CE90
	cmp	r8, #1
	moveq	r4, #3
	beq _a02CEAC
	cmp	r8, #2
	moveq	r4, #4
	beq _a02CEAC
	cmp	r8, #3
	moveq	r4, #5
	b _a02CEAC
	cmp	r5, #0
	beq _a02CEAC
	cmp	r5, #1
	moveq	r4, #1
	beq _a02CEAC
	cmp	r5, #2
	moveq	r4, #2
	ldr	r0, [pc, #932]	@ 0x2d258
	rsb	r1, r9, r9, lsl #4
	mov	r5, #0
	mov	r9, #1
	movw	sl, #12678	@ 0x3186
	add	r0, r0, r1, lsl #3
	add	r1, r4, r4, lsl #2
	add	r4, r0, r1, lsl #2
	ldrh	r0, [r4, #6]
	cmp	r0, #0
	bls _a02CF20
	str	r9, [sp]
	str	sl, [sp, #4]
	ldrh	r1, [r4, #8]
	ldrh	r0, [r4]
	ldrh	r3, [r4, #4]
	mla	r0, r1, r5, r0
	add	r0, r0, r6
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, r7
	uxth	r1, r0
	mov	r0, fp
	bl _a034FA8
	add	r0, r5, #1
	uxth	r5, r0
	ldrh	r0, [r4, #6]
	cmp	r0, r5
	bhi _a02CED8
	mov	r5, #0
	ldrh	r0, [r4, #16]
	cmp	r0, #0
	bls _a02CF78
	str	r9, [sp]
	str	sl, [sp, #4]
	ldrh	r1, [r4, #18]
	ldrh	r0, [r4, #12]
	ldrh	r3, [r4, #14]
	mla	r0, r1, r5, r0
	add	r0, r0, r7
	uxth	r1, r0
	ldrh	r0, [r4, #10]
	add	r0, r0, r6
	uxth	r2, r0
	mov	r0, fp
	bl _a034F74
	add	r0, r5, #1
	uxth	r5, r0
	ldrh	r0, [r4, #16]
	cmp	r0, r5
	bhi _a02CF30
	cmp	r8, #3
	beq _a02CFC8
	movw	r0, #65535	@ 0xffff
	str	r0, [sp, #4]
	str	r9, [sp]
	ldrh	r1, [r4, #18]
	ldrh	r0, [r4, #12]
	ldrh	r3, [r4, #14]
	mla	r0, r1, r5, r0
	add	r0, r0, r7
	uxth	r1, r0
	ldrh	r0, [r4, #10]
	add	r0, r0, r6
	uxth	r2, r0
	mov	r0, fp
	bl _a034F74
	add	sp, sp, #12
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a0325EC
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02CFD0 @ 0x02CFD0 (380 B) ---- */
	.section .t02CFD0,"ax",%progbits
	.global _f02CFD0
_f02CFD0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	sub	sp, sp, #12
	mov	r0, #0
	bl _a031DAC
	str	r0, [sp, #8]
	mov	r0, #0
	bl _a0325EC
	cmp	r4, #0
	cmpne	r4, #1
	cmpne	r4, #2
	bne _a02D144
	movw	r9, #65535	@ 0xffff
	ldr	r0, [pc, #592]	@ 0x2d25c
	mov	r8, #1
	strd	r8, [sp]
	add	r0, r0, r4, lsl #1
	ldrh	r3, [r0]
	ldr	r0, [pc, #576]	@ 0x2d260
	add	r0, r0, r4, lsl #2
	ldrh	r2, [r0]
	ldrh	r1, [r0, #2]
	ldr	r0, [sp, #8]
	bl _a034F74
	ldr	sl, [pc, #556]	@ 0x2d264
	mov	r5, #0
	ldrb	r0, [sl, r4]
	cmp	r0, #0
	bls _a02D08C
	add	r1, sl, #50	@ 0x32
	ldr	r0, [pc, #536]	@ 0x2d268
	add	r7, r1, r4, lsl #1
	add	r6, r0, r4, lsl #2
	strd	r8, [sp]
	ldrh	r1, [r7]
	mov	r3, #2
	ldrh	r0, [r6]
	mla	r0, r1, r5, r0
	ldrh	r1, [r6, #2]
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a034FA8
	add	r0, r5, #1
	uxth	r5, r0
	ldrb	r0, [sl, r4]
	cmp	r0, r5
	bhi _a02D054
	cmp	r4, #2
	bne _a02D144
	mov	r6, #0
	ldr	sl, [pc, #460]	@ 0x2d26c
	add	fp, sl, #944	@ 0x3b0
	add	r8, fp, #124	@ 0x7c
	add	r0, fp, r6, lsl #2
	ldrh	r1, [sl]
	mov	r4, #0
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r7, r1
	ldrh	r1, [sl, #2]
	add	r0, r0, r1
	add	r1, r6, r6, lsl #1
	uxth	r9, r0
	ldr	r0, [pc, #408]	@ 0x2d270
	add	r5, r0, r1, lsl #1
	mov	r0, r5
	/* 2D0DC: blx	0x53ffe */
	.word 0xFB009BC6
	cmp	r0, #0
	bls _a02D134
	mov	r2, r7
	ldrb	r0, [r5, r4]
	mov	r1, r9
	add	r0, r8, r0, lsl #2
	ldr	r3, [r0, #-172]	@ 0xffffff54
	ldr	r0, [sp, #8]
	bl _a034DA0
	ldrb	r0, [r5, r4]
	add	r1, r7, #1
	add	r4, r4, #1
	add	r0, r8, r0, lsl #2
	ldr	r0, [r0, #-172]	@ 0xffffff54
	ldrh	r0, [r0]
	add	r0, r0, r1
	uxth	r7, r0
	mov	r0, r5
	/* 2D128: blx	0x53ffe */
	.word 0xFB009BB3
	cmp	r0, r4
	bhi _a02D0E8
	add	r0, r6, #1
	uxth	r6, r0
	cmp	r6, #5
	bcc _a02D0A4
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02D14C @ 0x02D14C (160 B) ---- */
	.section .t02D14C,"ax",%progbits
	.global _f02D14C
_f02D14C:
	ldr	r3, [pc, #-2140]	@ 0x2c8f8
	mov	r2, r0
	mov	r0, #100	@ 0x64
	ldrb	r1, [r3]
	cmp	r1, #1
	bne _a02D188
	sub	r1, r3, #68	@ 0x44
	ldrb	r1, [r1, #2]
	cmp	r1, #0
	beq _a02D18C
	cmp	r1, #1
	bne _a02D188
	cmp	r2, #0
	movne	r0, #80	@ 0x50
	moveq	r0, #40	@ 0x28
	bx	lr
	ldrb	r1, [r3, #2]
	cmp	r1, #0
	beq _a02D1C0
	cmp	r1, #1
	beq _a02D1AC
	cmp	r1, #2
	moveq	r0, #60	@ 0x3c
	bx	lr
	cmp	r2, #0
	moveq	r0, #100	@ 0x64
	beq _a02D188
	mov	r0, #140	@ 0x8c
	bx	lr
	cmp	r2, #0
	movne	r0, #210	@ 0xd2
	beq _a02D1B8
	bx	lr
	ldrb	r0, [r0, #3]
	tst	r0, #4
	beq _a02D1E8
	mov	r0, #3
	ldr	r1, [pc, #-2288]	@ 0x2c8f8
	strb	r0, [r1]
	bx	lr

/* ---- f_02D1EC @ 0x02D1EC (136 B) ---- */
	.section .t02D1EC,"ax",%progbits
	.global _f02D1EC
_f02D1EC:
	mov	r1, r0
	mov	r0, #1
	sub	r1, r1, #3
	cmp	r1, #9
	ldrcc	pc, [pc, r1, lsl #2]
	bx	lr
	andscs	sp, r2, r8, lsr #4
	andscs	sp, r2, r0, lsl #4
	andscs	sp, r2, r0, lsr r2
	andscs	sp, r2, r8, lsr #4
	andscs	sp, r2, r0, lsl #4
	andscs	sp, r2, r0, lsr r2
	andscs	sp, r2, r8, lsr #4
	andscs	sp, r2, r0, lsl #4
	andscs	sp, r2, r0, lsr r2
	mov	r0, #0
	bx	lr
	mov	r0, #2
	bx	lr
	addcs	r0, r0, r0, lsr #17
	stclgt	12, cr12, [ip], {205}	@ 0xcd
	/* 2D240: @ <UNDEFINED> instruction: 0x2016c8d8 */
	.word 0x2016C8D8
	/* 2D244: @ <UNDEFINED> instruction: 0x20802fb0 */
	.word 0x20802FB0
	addcs	r0, r0, r4, lsl #14
	addcs	r0, r0, ip, lsl #14
	addcs	r2, r0, r8, asr #31
	addcs	r3, r0, r8, rrx
	andscs	sp, r6, r0, lsr #17
	andscs	ip, r6, lr, lsl r4
	andscs	sp, r6, r0, asr #15
	/* 2D264: @ <UNDEFINED> instruction: 0x2016c3f4 */
	.word 0x2016C3F4
	/* 2D268: @ <UNDEFINED> instruction: 0x2016d7d0 */
	.word 0x2016D7D0
	addcs	r0, r0, r4, ror r4
	addcs	r0, r0, r8, lsr r8

/* ---- f_02D274 @ 0x02D274 (84 B) ---- */
	.section .t02D274,"ax",%progbits
	.global _f02D274
_f02D274:
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #12
	ldrcc	pc, [pc, r1, lsl #2]
	bx	lr
	andscs	sp, r2, r4, lsl #5
	/* 2D28C: @ <UNDEFINED> instruction: 0x2012d2b8 */
	.word 0x2012D2B8
	andscs	sp, r2, r0, asr #5
	andscs	sp, r2, r4, lsl #5
	andscs	sp, r2, r4, lsl #5
	andscs	sp, r2, r4, lsl #5
	/* 2D2A0: @ <UNDEFINED> instruction: 0x2012d2b8 */
	.word 0x2012D2B8
	/* 2D2A4: @ <UNDEFINED> instruction: 0x2012d2b8 */
	.word 0x2012D2B8
	/* 2D2A8: @ <UNDEFINED> instruction: 0x2012d2b8 */
	.word 0x2012D2B8
	andscs	sp, r2, r0, asr #5
	andscs	sp, r2, r0, asr #5
	andscs	sp, r2, r0, asr #5
	mov	r0, #1
	bx	lr
	mov	r0, #2
	bx	lr

/* ---- f_02D2C8 @ 0x02D2C8 (76 B) ---- */
	.section .t02D2C8,"ax",%progbits
	.global _f02D2C8
_f02D2C8:
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #12
	ldrcc	pc, [pc, r1, lsl #2]
	bx	lr
	/* 2D2DC: @ <UNDEFINED> instruction: 0x2012d2d8 */
	.word 0x2012D2D8
	/* 2D2E0: @ <UNDEFINED> instruction: 0x2012d2d8 */
	.word 0x2012D2D8
	/* 2D2E4: @ <UNDEFINED> instruction: 0x2012d2d8 */
	.word 0x2012D2D8
	andscs	sp, r2, ip, lsl #6
	andscs	sp, r2, ip, lsl #6
	andscs	sp, r2, ip, lsl #6
	andscs	sp, r2, ip, lsl #6
	andscs	sp, r2, ip, lsl #6
	andscs	sp, r2, ip, lsl #6
	andscs	sp, r2, ip, lsl #6
	andscs	sp, r2, ip, lsl #6
	andscs	sp, r2, ip, lsl #6
	mov	r0, #1
	bx	lr

/* ---- f_02D314 @ 0x02D314 (136 B) ---- */
	.section .t02D314,"ax",%progbits
	.global _f02D314
_f02D314:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r0, [r0, #1]
	mov	r2, #0
	ldrb	r3, [r4, #2]
	ldr	r1, [pc, #2204]	@ 0x2dbcc
	cmp	r0, #0
	add	r5, r1, #68	@ 0x44
	beq _a02D340
	cmp	r0, #1
	beq _a02D36C
	mov	r0, r3
	strb	r2, [r1, #2]
	bl _a02D2C8
	strb	r0, [r5]
	ldrb	r0, [r4, #2]
	bl _a02D274
	strb	r0, [r5, #1]
	ldrb	r0, [r4, #2]
	bl _a02D1EC
	strb	r0, [r5, #2]
	b _a02D390
	mov	r6, #1
	mov	r0, r3
	strb	r6, [r1, #2]
	bl _a02D2C8
	strb	r0, [r5]
	ldrb	r0, [r4, #2]
	bl _a02D274
	strb	r0, [r5, #1]
	strb	r6, [r5, #2]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a02D1D0

/* ---- f_02D39C @ 0x02D39C (864 B) ---- */
	.section .t02D39C,"ax",%progbits
	.global _f02D39C
_f02D39C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	sub	sp, sp, #20
	mov	r7, r2
	mov	r6, r1
	mov	r0, #0
	bl _a031DAC
	str	r0, [sp, #8]
	ldr	r0, [pc, #-2792]	@ 0x2c8dc
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #16]
	cmp	r7, #0
	ldrb	r0, [r5, #6]
	and	r0, r0, #128	@ 0x80
	str	r0, [sp, #4]
	ldrb	r0, [r5, #5]
	ubfx	r4, r0, #5, #1
	ldr	r0, [pc, #2020]	@ 0x2dbd0
	ldrb	r1, [r0, #14]
	ldrb	r0, [r0, #17]
	orr	r9, r1, r0
	bne _a02D430
	ldrb	r0, [r5, #1]
	ldrb	r1, [r6, #1]
	cmp	r0, r1
	bne _a02D430
	ldrb	r0, [r5, #2]
	ldrb	r1, [r6, #2]
	cmp	r0, r1
	bne _a02D430
	ldrb	r0, [r5, #3]
	ldrb	r1, [r6, #3]
	and	r0, r0, #7
	and	r1, r1, #7
	cmp	r0, r1
	beq _a02D5EC
	mov	r0, r5
	bl _a02D314
	ldr	sl, [pc, #-2888]	@ 0x2c8f8
	cmp	r4, #0
	beq _a02D48C
	mov	r8, #128	@ 0x80
	ldr	r0, [pc, #1924]	@ 0x2dbd4
	mov	r7, #292	@ 0x124
	add	fp, r0, #16
	str	r0, [sp, #12]
	ldr	r0, [sp, #8]
	mov	r3, #800	@ 0x320
	mov	r2, #0
	mov	r1, r8
	str	r7, [sp]
	bl _a034A8C
	mov	r0, #0
	bl _a0325EC
	ldr	r0, [pc, #1868]	@ 0x2dbcc
	ldrb	r0, [r0, #3]
	cmp	r0, #0
	beq _a02D4B4
	b _a02D4E8
	ldr	r0, [pc, #1860]	@ 0x2dbd8
	add	fp, r0, #16
	str	r0, [sp, #12]
	ldrb	r0, [sl]
	cmp	r0, #0
	movne	r8, #201	@ 0xc9
	moveq	r8, #180	@ 0xb4
	moveq	r7, #240	@ 0xf0
	movne	r7, #219	@ 0xdb
	b _a02D458
	cmp	r4, #0
	bne _a02D4C8
	ldrb	r0, [sl]
	cmp	r0, #0
	beq _a02D5F4
	add	r0, r7, #2
	str	r0, [sp]
	sub	r0, r8, #2
	mov	r3, #800	@ 0x320
	mov	r2, #0
	uxth	r1, r0
	ldr	r0, [sp, #16]
	bl _a034A8C
	ldr	r7, [pc, #1756]	@ 0x2dbcc
	mov	r0, #3
	strb	r0, [r7, #9]
	mov	r0, #1
	bl _a0337C0
	ldrb	r0, [r5, #7]
	tst	r0, #128	@ 0x80
	beq _a02D510
	mov	r0, #0
	bl _a03378C
	bl _a02135C
	ldrb	r0, [r7]
	cmp	r0, #0
	/* 2D51C: bleq	0x32ad4 */
	.word 0x0B00156C
	mov	r0, #0
	str	r0, [r7, #900]	@ 0x384
	ldrb	r0, [r7, #2]
	cmp	r0, #0
	beq _a02D614
	cmp	r0, #1
	bne _a02D5EC
	ldrb	r0, [sl]
	cmp	r0, #0
	beq _a02D6A8
	cmp	r0, #1
	beq _a02D6C8
	cmp	r0, #3
	bne _a02D5EC
	mov	r3, r4
	mov	r2, #1
	mov	r1, #184	@ 0xb8
	mov	r0, #0
	str	r6, [sp, #4]
	str	r9, [sp]
	bl _a031624
	ldrb	r0, [sl]
	cmp	r0, #0
	cmpne	r0, #1
	bne _a02D5EC
	ldr	r0, [sp, #8]
	ldr	r3, [pc, #1612]	@ 0x2dbdc
	mov	r2, #1
	movw	r1, #302	@ 0x12e
	bl _a034DA0
	mov	r0, #3
	bl _a02CFD0
	mov	r3, #1
	movw	r1, #302	@ 0x12e
	mov	r2, r3
	mov	r0, #3
	str	r4, [sp]
	bl _a02CE30
	ldr	r3, [pc, #1564]	@ 0x2dbdc
	movw	r2, #402	@ 0x192
	ldr	r0, [sp, #8]
	movw	r1, #302	@ 0x12e
	bl _a034DA0
	mov	r0, #2
	bl _a02CFD0
	mov	r3, #1
	movw	r2, #402	@ 0x192
	movw	r1, #302	@ 0x12e
	mov	r0, #2
	str	r4, [sp]
	bl _a02CE30
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #221	@ 0xdd
	mov	r3, #800	@ 0x320
	str	r0, [sp]
	mov	r2, #0
	ldr	r0, [sp, #16]
	mov	r1, #199	@ 0xc7
	bl _a034A8C
	b _a02D4E8
	ldrb	r0, [sl]
	cmp	r0, #0
	beq _a02D654
	cmp	r0, #1
	beq _a02D678
	cmp	r0, #3
	bne _a02D5EC
	mov	r3, r4
	mov	r2, #1
	mov	r1, #184	@ 0xb8
	mov	r0, #0
	str	r6, [sp, #4]
	str	r9, [sp]
	bl _a031624
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #0
	bl _a02CFD0
	ldr	r0, [sp, #8]
	mov	r1, r8
	ldr	r3, [sp, #12]
	add	sp, sp, #20
	mov	r2, #4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a034E8C
	mov	r0, r4
	bl _a02D14C
	ldr	r1, [sp, #4]
	bl _a033900
	mov	r0, #0
	bl _a02CFD0
	str	r4, [sp]
	mov	r2, #1
	ldrb	r3, [sl, #2]
	mov	r1, r8
	mov	r0, #0
	b _a02D5E8
	mov	r0, #1
	bl _a02CFD0
	ldr	r0, [sp, #8]
	mov	r3, fp
	mov	r2, #4
	mov	r1, r8
	bl _a034E8C
	b _a02D574
	mov	r0, r4
	bl _a02D14C
	ldr	r1, [sp, #4]
	bl _a033900
	mov	r0, #1
	bl _a02CFD0
	mov	r3, #1
	mov	r1, r8
	mov	r2, r3
	mov	r0, r3
	str	r4, [sp]
	bl _a02CE30
	b _a02D574

/* ---- f_02D6FC @ 0x02D6FC (744 B) ---- */
	.section .t02D6FC,"ax",%progbits
	.global _f02D6FC
_f02D6FC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	sub	sp, sp, #20
	mov	r8, r2
	mov	r5, r1
	mov	r0, #0
	bl _a031DAC
	mov	r9, #0
	str	r0, [sp, #16]
	str	r9, [sp, #8]
	str	r9, [sp, #12]
	ldrb	r0, [r7, #5]
	ldrb	r1, [r7]
	ubfx	r0, r0, #5, #1
	cmp	r1, #55	@ 0x37
	beq _a02D9DC
	ldrb	r1, [r5]
	cmp	r1, #55	@ 0x37
	moveq	r8, #1
	cmp	r0, #0
	bne _a02D9DC
	mov	sl, #69	@ 0x45
	ldrb	r0, [r5, #5]
	ldr	r6, [pc, #1152]	@ 0x2dbe0
	tst	r0, #32
	movne	r8, #1
	cmpeq	r8, #0
	beq _a02D800
	mov	r0, #3
	mov	fp, #1
	add	r4, r0, #1
	ldr	r3, [pc, #1124]	@ 0x2dbe4
	mov	r1, #109	@ 0x6d
	uxth	r2, r4
	ldr	r0, [sp, #16]
	str	sl, [sp, #4]
	str	fp, [sp]
	bl _a034A04
	uxth	r0, r4
	cmp	r0, #436	@ 0x1b4
	bls _a02D774
	ldr	r0, [sp, #16]
	ldr	r3, [pc, #1084]	@ 0x2dbe8
	mov	r2, #1
	mov	r1, #109	@ 0x6d
	bl _a034DA0
	ldr	fp, [pc, #1072]	@ 0x2dbec
	mov	r4, #1
	ldrb	r0, [fp]
	str	r9, [sp, #4]
	str	r0, [sp]
	add	r0, r4, r4, lsl #2
	ldrh	r3, [fp, #2]
	add	r0, r6, r0, lsl #1
	ldrh	r2, [r0]
	ldr	r0, [pc, #1004]	@ 0x2dbcc
	ldrh	r1, [r0, #54]	@ 0x36
	ldr	r0, [sp, #16]
	bl _a034FA8
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #3
	bls _a02D7BC
	mov	r0, #0
	bl _a0325EC
	ldrb	r2, [r7, #12]
	mov	r4, #0
	mov	fp, #1
	add	r9, sp, #8
	and	r0, r2, #3
	cmp	r0, #4
	strb	r0, [sp, #8]
	movcs	r0, #3
	strb	r0, [sp, #8]
	ldrb	r1, [r5, #12]
	and	r0, r1, #3
	cmp	r0, #4
	strb	r0, [sp, #12]
	movcs	r0, #3
	strb	r0, [sp, #12]
	ubfx	r0, r2, #2, #2
	cmp	r0, #3
	strb	r0, [sp, #9]
	movcs	r0, #2
	strb	r0, [sp, #9]
	ubfx	r0, r1, #2, #2
	cmp	r0, #3
	strb	r0, [sp, #13]
	movcs	r0, #2
	strb	r0, [sp, #13]
	ubfx	r0, r2, #4, #3
	cmp	r0, #4
	strb	r0, [sp, #10]
	movcs	r0, #3
	strb	r0, [sp, #10]
	ubfx	r0, r1, #4, #3
	cmp	r0, #4
	strb	r0, [sp, #14]
	movcs	r0, #3
	strb	r0, [sp, #14]
	ldrb	r0, [r7, #13]
	and	r0, r0, #7
	cmp	r0, #5
	strb	r0, [sp, #11]
	movcs	r0, #4
	strb	r0, [sp, #11]
	ldrb	r0, [r5, #13]
	and	r0, r0, #7
	cmp	r0, #5
	strb	r0, [sp, #15]
	movcs	r0, #4
	strb	r0, [sp, #15]
	cmp	r8, #0
	bne _a02D8D8
	add	r0, sp, #12
	ldrb	r1, [r9, r4]
	ldrb	r0, [r0, r4]
	cmp	r1, r0
	beq _a02D9CC
	mov	r5, #0
	ldr	r0, [pc, #780]	@ 0x2dbf0
	ldr	r6, [r0, r4, lsl #2]
	ldrb	r0, [r9, r4]
	ldr	r0, [r6, r0, lsl #2]
	ldrh	r0, [r0]
	cmp	r0, #0
	bls _a02D950
	add	r1, r4, r4, lsl #2
	ldr	r0, [pc, #732]	@ 0x2dbe0
	add	r7, r0, r1, lsl #1
	ldr	r0, [pc, #744]	@ 0x2dbf4
	str	sl, [sp, #4]
	str	fp, [sp]
	ldrh	r1, [r7]
	ldrh	r0, [r0]
	ldr	r3, [pc, #708]	@ 0x2dbe4
	add	r0, r0, r1
	add	r0, r0, r5
	ldrh	r1, [r7, #2]
	uxth	r2, r0
	ldr	r0, [sp, #16]
	bl _a034A04
	add	r0, r5, #1
	uxth	r5, r0
	ldrb	r0, [r9, r4]
	ldr	r0, [r6, r0, lsl #2]
	ldrh	r0, [r0]
	cmp	r0, r5
	bhi _a02D904
	add	r1, r4, r4, lsl #2
	ldr	r0, [pc, #644]	@ 0x2dbe0
	add	r5, r0, r1, lsl #1
	ldr	r0, [pc, #660]	@ 0x2dbf8
	ldrh	r1, [r5]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [pc, #628]	@ 0x2dbfc
	ldr	r3, [r0, r4, lsl #2]
	ldr	r0, [sp, #16]
	bl _a034DA0
	ldr	r0, [pc, #604]	@ 0x2dbf4
	ldrh	r1, [r5]
	ldrh	r2, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	ldrh	r1, [r5, #2]
	add	r0, r0, r1
	uxth	r1, r0
	ldrb	r0, [r9, r4]
	ldr	r3, [r6, r0, lsl #2]
	ldr	r0, [sp, #16]
	bl _a034DA0
	mov	r0, #0
	bl _a0325EC
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #4
	bcc _a02D8BC
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02D9E4 @ 0x02D9E4 (568 B) ---- */
	.section .t02D9E4,"ax",%progbits
	.global _f02D9E4
_f02D9E4:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r2
	sub	sp, sp, #16
	mov	r0, #0
	bl _a031DAC
	ldr	r6, [pc, #512]	@ 0x2dc00
	cmp	r8, #0
	mov	r9, #60	@ 0x3c
	mov	sl, #1
	movne	r4, #3
	str	r0, [sp, #8]
	beq _a02DAA4
	ldr	r0, [sp, #8]
	ldr	r3, [pc, #484]	@ 0x2dc04
	mov	r2, r4
	mov	r1, #420	@ 0x1a4
	str	r9, [sp, #4]
	str	sl, [sp]
	bl _a034A04
	add	r0, r4, #1
	uxth	r4, r0
	cmp	r4, #796	@ 0x31c
	bls _a02DA14
	ldr	r0, [sp, #8]
	ldr	r3, [pc, #444]	@ 0x2dc08
	mov	r2, #0
	mov	r1, #420	@ 0x1a4
	bl _a034DA0
	ldr	r5, [pc, #432]	@ 0x2dc0c
	mov	r4, #1
	mov	r7, #0
	sub	fp, r5, #4
	ldrb	r0, [r5]
	str	r7, [sp, #4]
	str	r0, [sp]
	add	r0, r4, r4, lsl #2
	ldrh	r3, [r5, #2]
	add	r0, r6, r0, lsl #1
	ldrh	r1, [fp, #2]
	ldrh	r2, [r0]
	ldr	r0, [sp, #8]
	bl _a034FA8
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #5
	bls _a02DA64
	mov	r0, #0
	bl _a0325EC
	ldr	fp, [pc, #356]	@ 0x2dc10
	mov	r5, #0
	ldr	r0, [sp, #16]
	cmp	r8, #0
	add	r0, r0, r5
	ldrb	r1, [r0, #37]	@ 0x25
	and	r0, r1, #127	@ 0x7f
	lsr	r2, r1, #7
	bne _a02DADC
	ldr	r3, [sp, #20]
	add	r3, r3, r5
	ldrb	r3, [r3, #37]	@ 0x25
	cmp	r1, r3
	beq _a02DBB4
	cmp	r0, #127	@ 0x7f
	mov	r7, #0
	beq _a02DB08
	sub	r1, r0, #100	@ 0x64
	cmp	r1, #11
	bhi _a02DB08
	cmp	r2, #0
	ldrne	r1, [pc, #276]	@ 0x2dc14
	addne	r0, r1, r0, lsl #2
	addeq	r0, fp, r0, lsl #2
	ldr	r7, [r0, #-400]	@ 0xfffffe70
	mov	r4, #0
	ldr	r0, [fp]
	ldrh	r0, [r0]
	cmp	r0, #0
	bls _a02DB70
	add	r1, r5, r5, lsl #2
	ldr	r0, [pc, #216]	@ 0x2dc00
	add	r6, r0, r1, lsl #1
	ldr	r0, [pc, #232]	@ 0x2dc18
	str	r9, [sp, #4]
	str	sl, [sp]
	ldrh	r1, [r6]
	ldrh	r0, [r0]
	ldr	r3, [pc, #192]	@ 0x2dc04
	add	r0, r0, r1
	add	r0, r0, r4
	ldrh	r1, [r6, #2]
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a034A04
	add	r0, r4, #1
	uxth	r4, r0
	ldr	r0, [fp]
	ldrh	r0, [r0]
	cmp	r0, r4
	bhi _a02DB28
	cmp	r7, #0
	beq _a02DBB4
	add	r1, r5, r5, lsl #2
	ldr	r0, [pc, #124]	@ 0x2dc00
	add	r0, r0, r1, lsl #1
	ldr	r1, [pc, #140]	@ 0x2dc18
	ldrh	r3, [r0]
	ldrh	r2, [r1]
	ldrh	r0, [r0, #2]
	ldrh	r1, [r1, #2]
	add	r2, r2, r3
	mov	r3, r7
	uxth	r2, r2
	add	r0, r0, r1
	uxth	r1, r0
	ldr	r0, [sp, #8]
	bl _a034DA0
	add	r0, r5, #1
	and	r5, r0, #255	@ 0xff
	cmp	r5, #6
	bcc _a02DAAC
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r0, r0, ip, lsl #8
	/* 2DBD0: @ <UNDEFINED> instruction: 0x2095e6d6 */
	.word 0x2095E6D6
	andscs	ip, r6, r0, ror #8
	andscs	ip, r6, r0, asr #8
	/* 2DBDC: mulscs	r6, r0, r4 */
	.word 0x2016C490
	/* 2DBE0: @ <UNDEFINED> instruction: 0x2016d4dc */
	.word 0x2016D4DC
	andscs	sp, r6, r0, lsr #8
	andscs	sp, r6, r0, lsl r4
	addcs	r0, r0, ip, lsr #12
	addcs	r2, r0, r4, lsl #17
	addcs	r0, r0, r8, lsr #12
	addcs	r0, r0, r4, lsr #12
	addcs	r2, r0, r4, ror r8
	andscs	sp, r6, r4, lsl #15
	andscs	sp, r6, ip, lsl #14
	/* 2DC08: @ <UNDEFINED> instruction: 0x2016d6fc */
	.word 0x2016D6FC
	/* 2DC0C: @ <UNDEFINED> instruction: 0x208006b4 */
	.word 0x208006B4
	addcs	r2, r0, r4, lsl #30
	addcs	r2, r0, r4, lsr pc
	/* 2DC18: @ <UNDEFINED> instruction: 0x208006b8 */
	.word 0x208006B8

/* ---- f_02DC1C @ 0x02DC1C (824 B) ---- */
	.section .t02DC1C,"ax",%progbits
	.global _f02DC1C
_f02DC1C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldr	r0, [pc, #2264]	@ 0x2e504
	sub	sp, sp, #20
	mov	r6, r2
	mov	r7, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r5, #9
	mov	r8, #0
	str	r0, [sp, #12]
	ldrcc	pc, [pc, r5, lsl #2]
	b _a02DC98
	/* 2DC50: mulscs	r2, r8, ip */
	.word 0x2012DC98
	andscs	sp, r2, r4, ror ip
	andscs	sp, r2, ip, ror ip
	andscs	sp, r2, r4, ror ip
	andscs	sp, r2, r4, ror ip
	/* 2DC64: mulscs	r2, r4, ip */
	.word 0x2012DC94
	/* 2DC68: mulscs	r2, r8, ip */
	.word 0x2012DC98
	andscs	sp, r2, ip, lsl #25
	andscs	sp, r2, r4, ror ip
	ldr	r4, [pc, #2188]	@ 0x2e508
	b _a02DC98
	cmp	r7, #99	@ 0x63
	ldrcs	r4, [pc, #2180]	@ 0x2e50c
	ldrcc	r4, [pc, #2180]	@ 0x2e510
	b _a02DC98
	ldr	r4, [pc, #2176]	@ 0x2e514
	b _a02DC98
	ldr	r4, [pc, #2172]	@ 0x2e518
	movw	r9, #282	@ 0x11a
	ldr	sl, [pc, #2168]	@ 0x2e51c
	ldr	r3, [sl, r5, lsl #2]
	cmp	r3, #0
	beq _a02DCCC
	ldrh	r0, [r4]
	add	r0, r0, r9
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #10
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	cmp	r5, #1
	beq _a02DCE4
	cmp	r5, #2
	ldr	fp, [pc, #2112]	@ 0x2e520
	beq _a02DD18
	b _a02DDF0
	ldrh	r0, [r4]
	cmp	r6, #0
	ldr	r3, [pc, #2096]	@ 0x2e524
	add	r0, r0, r9
	addne	r3, r3, #48	@ 0x30
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #10
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r7, #99	@ 0x63
	bcs _a02DD60
	add	r0, r7, #1
	mov	r1, #205	@ 0xcd
	mov	r8, #2
	smulbb	r1, r0, r1
	lsr	r1, r1, #11
	ldr	r1, [fp, r1, lsl #2]
	str	r1, [sp]
	ldr	r1, [pc, #-2824]	@ 0x2d23c
	umull	r2, r1, r1, r0
	lsr	r1, r1, #3
	rsb	r1, r1, #0
	add	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #1
	ldr	r0, [fp, r0, lsl #2]
	str	r0, [sp, #4]
	b _a02DD9C
	cmp	r7, #116	@ 0x74
	bhi _a02DD9C
	mov	r8, #3
	ldr	r0, [pc, #1972]	@ 0x2e528
	ldr	r1, [pc, #1972]	@ 0x2e52c
	str	r0, [sp]
	sub	r0, r7, #99	@ 0x63
	add	r0, r0, r0, lsr #31
	asr	r0, r0, #1
	add	r0, fp, r0, lsl #2
	ldr	r0, [r0, #4]
	str	r0, [sp, #4]
	and	r0, r7, #1
	ldr	r0, [r1, r0, lsl #2]
	str	r0, [sp, #8]
	cmp	r8, #0
	mov	r6, #0
	ble _a02DD10
	ldr	r1, [sl, r5, lsl #2]
	ldrh	r0, [r4]
	ldr	r3, [sp, r6, lsl #2]
	ldrh	r1, [r1]
	add	r1, r1, r0
	ldr	r0, [pc, #1900]	@ 0x2e530
	ldrh	r0, [r0]
	mla	r0, r0, r6, r9
	add	r0, r0, r1
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #10
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	r6, r6, #1
	cmp	r6, r8
	blt _a02DDA8
	cmp	r5, #7
	bne _a02DE90
	sub	r0, r7, #116	@ 0x74
	mov	r1, #205	@ 0xcd
	mov	r8, #2
	mov	r6, #0
	smulbb	r0, r0, r1
	asr	r1, r0, #11
	sub	r0, r1, r0, asr #31
	ldr	r1, [pc, #1816]	@ 0x2e534
	ldr	r0, [fp, r0, lsl #2]
	str	r0, [sp]
	sub	r0, r7, #116	@ 0x74
	smull	r2, r1, r1, r0
	asr	r2, r1, #2
	sub	r1, r2, r1, asr #31
	rsb	r1, r1, #0
	add	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #1
	ldr	r0, [fp, r0, lsl #2]
	mov	fp, sp
	str	r0, [sp, #4]
	ldr	r1, [sl, r5, lsl #2]
	ldrh	r0, [r4]
	ldr	r3, [fp, r6, lsl #2]
	ldrh	r1, [r1]
	add	r1, r1, r0
	ldr	r0, [pc, #1740]	@ 0x2e530
	ldrh	r0, [r0]
	mla	r0, r0, r6, r9
	add	r0, r0, r1
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #10
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	r6, r6, #1
	cmp	r6, r8
	blt _a02DE48
	cmp	r5, #5
	bne _a02DD10
	mov	r0, #0
	ldr	r2, [pc, #1684]	@ 0x2e538
	mov	r8, #2
	str	r0, [sp]
	sub	r0, r7, #130	@ 0x82
	cmp	r0, #10
	blt _a02DECC
	mov	r1, #205	@ 0xcd
	smulbb	r0, r0, r1
	asr	r1, r0, #11
	sub	r0, r1, r0, asr #31
	ldr	r0, [r2, r0, lsl #2]
	str	r0, [sp]
	sub	r0, r7, #130	@ 0x82
	ldr	r1, [pc, #1628]	@ 0x2e534
	mov	r6, #0
	ldr	fp, [pc, #1616]	@ 0x2e530
	mov	r7, sp
	smull	r3, r1, r1, r0
	asr	r3, r1, #2
	sub	r1, r3, r1, asr #31
	rsb	r1, r1, #0
	add	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #1
	ldr	r0, [r2, r0, lsl #2]
	str	r0, [sp, #4]
	ldr	r3, [r7, r6, lsl #2]
	cmp	r3, #0
	beq _a02DF40
	ldr	r1, [sl, r5, lsl #2]
	ldrh	r0, [r4]
	ldrh	r1, [r1]
	add	r0, r0, r1
	ldrh	r1, [fp]
	mla	r1, r1, r6, r9
	add	r0, r0, r1
	uxth	r2, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, #10
	uxth	r1, r0
	ldr	r0, [sp, #12]
	bl _a034DA0
	add	r6, r6, #1
	cmp	r6, r8
	blt _a02DF00
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02DF54 @ 0x02DF54 (216 B) ---- */
	.section .t02DF54,"ax",%progbits
	.global _f02DF54
_f02DF54:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r0
	ldr	r0, [pc, #1440]	@ 0x2e504
	mov	sl, r2
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	ldrb	r3, [r5, #3]
	mov	r9, r0
	ldrb	r6, [r5, #45]	@ 0x2d
	cmp	sl, #0
	ldrb	r8, [r5, #46]	@ 0x2e
	ldrb	r7, [r5, #47]	@ 0x2f
	and	r5, r3, #128	@ 0x80
	ldrb	r2, [r4, #45]	@ 0x2d
	ldrb	r3, [r4, #3]
	ldrb	r1, [r4, #46]	@ 0x2e
	cmpeq	r6, r2
	ldrb	r0, [r4, #47]	@ 0x2f
	and	r3, r3, #128	@ 0x80
	bne _a02DFB8
	cmp	r8, r1
	cmpeq	r7, r0
	cmpeq	r5, r3
	beq _a02E028
	cmp	r6, #16
	ldr	r3, [pc, #1400]	@ 0x2e53c
	movcs	r6, #15
	cmp	r8, #9
	movw	r2, #282	@ 0x11a
	movcs	r8, #8
	cmp	r7, #140	@ 0x8c
	movhi	r7, #140	@ 0x8c
	mov	r1, #10
	mov	r0, r9
	bl _a034DA0
	mov	r2, r5
	mov	r1, r7
	mov	r0, r8
	bl _a02DC1C
	ldr	r0, [pc, #1348]	@ 0x2e540
	movw	r2, #282	@ 0x11a
	ldr	r3, [r0, r6, lsl #2]
	sub	r0, r0, #10944	@ 0x2ac0
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r2
	uxth	r2, r1
	add	r0, r0, #10
	uxth	r1, r0
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a034DA0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_02E02C @ 0x02E02C (560 B) ---- */
	.section .t02E02C,"ax",%progbits
	.global _f02E02C
_f02E02C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldr	r0, [pc, #1224]	@ 0x2e504
	sub	sp, sp, #12
	mov	r7, r2
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	ldr	r9, [pc, #1264]	@ 0x2e544
	cmp	r7, #0
	str	r0, [sp, #8]
	bne _a02E08C
	ldrb	r0, [r5, #13]
	ldrb	r1, [r6, #13]
	and	r0, r0, #128	@ 0x80
	and	r1, r1, #128	@ 0x80
	cmp	r0, r1
	bne _a02E08C
	mov	r2, #4
	add	r1, r6, #21
	add	r0, r5, #21
	/* 2E080: blx	0x53f58 */
	.word 0xFA0097B4
	cmp	r0, #0
	beq _a02E14C
	ldr	r4, [pc, #1204]	@ 0x2e548
	ldr	r8, [pc, #1204]	@ 0x2e54c
	ldrh	r0, [r4, #2]
	str	r0, [sp]
	ldrh	r3, [r4]
	ldrh	r2, [r8]
	ldrh	r1, [r8, #2]
	ldr	r0, [sp, #8]
	bl _a034A8C
	ldrb	r0, [r5, #13]
	tst	r0, #128	@ 0x80
	beq _a02E144
	ldr	r0, [sp, #8]
	ldrh	r2, [r8]
	mov	r3, r4
	ldrh	r1, [r8, #2]
	bl _a034DA0
	add	sl, r8, #16
	mov	r4, #0
	sub	fp, sl, #4
	and	r2, r4, #7
	add	r0, r5, r4, lsr #3
	ldrb	r1, [r0, #21]
	mov	r0, #1
	tst	r1, r0, lsl r2
	beq _a02E134
	ldrh	r1, [sl, #2]
	ldrh	r0, [sl]
	strd	r0, [sp]
	ldrh	r0, [r8]
	ldrh	r1, [r9]
	add	r0, r0, r1
	ldrh	r1, [fp]
	mla	r0, r1, r4, r0
	ldrh	r1, [r9, #2]
	uxth	r3, r0
	ldrh	r0, [r8, #2]
	add	r0, r0, r1
	movw	r1, #65535	@ 0xffff
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a034B28
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #25
	bcc _a02E0DC
	cmp	r7, #0
	bne _a02E184
	ldrb	r0, [r5, #11]
	ldrb	r1, [r6, #11]
	and	r2, r0, #128	@ 0x80
	and	r3, r1, #128	@ 0x80
	cmp	r2, r3
	bne _a02E184
	and	r0, r0, #64	@ 0x40
	and	r1, r1, #64	@ 0x40
	cmp	r0, r1
	bne _a02E184
	ldrb	r0, [r5, #17]
	ldrb	r1, [r6, #17]
	cmp	r0, r1
	beq _a02E254
	ldrb	r0, [r5, #17]
	cmp	r0, #141	@ 0x8d
	movhi	r0, #141	@ 0x8d
	bhi _a02E19C
	cmp	r0, #5
	movcc	r0, #5
	ldr	r3, [pc, #948]	@ 0x2e558
	ldrh	r1, [r9]
	sub	r2, r0, #7
	add	r1, r1, r2
	ldr	r2, [pc, #928]	@ 0x2e554
	uxth	r6, r1
	ldrb	r1, [r5, #11]
	tst	r1, #64	@ 0x40
	ldr	r1, [pc, #908]	@ 0x2e550
	umull	ip, r1, r1, r0
	lsr	r1, r1, #2
	sub	r1, r1, r1, lsl #2
	add	r0, r0, r1, lsl #1
	ldrb	r0, [r0, r2]
	beq _a02E1E8
	sub	r4, r3, #32
	add	r0, r3, r0, lsl #3
	ldr	r8, [r0, #4]
	b _a02E1F0
	ldr	r8, [r3, r0, lsl #3]
	ldr	r4, [pc, #872]	@ 0x2e55c
	ldr	r7, [pc, #872]	@ 0x2e560
	ldrh	r0, [r4, #2]
	str	r0, [sp]
	ldrh	r3, [r4]
	ldrh	r2, [r7]
	ldrh	r1, [r7, #2]
	ldr	r0, [sp, #8]
	bl _a034A8C
	ldrb	r0, [r5, #11]
	tst	r0, #128	@ 0x80
	beq _a02E254
	ldr	r0, [sp, #8]
	ldrh	r2, [r7]
	mov	r3, r4
	ldrh	r1, [r7, #2]
	bl _a034DA0
	ldrh	r0, [r7]
	mov	r3, r8
	ldrh	r1, [r7, #2]
	add	r0, r0, r6
	uxth	r2, r0
	ldr	r0, [sp, #8]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a034DA0
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_02E25C @ 0x02E25C (24 B) ---- */
	.section .t02E25C,"ax",%progbits
	.global _f02E25C
_f02E25C:
	and	r0, r0, #15
	cmp	r0, #10
	movhi	r0, #10
	strb	r0, [r1]
	strb	r0, [r2]
	bx	lr

/* ---- f_02E274 @ 0x02E274 (756 B) ---- */
	.section .t02E274,"ax",%progbits
	.global _f02E274
_f02E274:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	sub	sp, sp, #28
	mov	sl, r2
	mov	r5, r1
	mov	r0, #0
	bl _a031DAC
	str	r0, [sp, #24]
	ldr	r0, [pc, #616]	@ 0x2e504
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #20]
	ldr	r0, [pc, #696]	@ 0x2e564
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #16]
	mov	r7, #0
	ldr	r0, [pc, #-1776]	@ 0x2dbd0
	mov	fp, #0
	ldrb	r0, [r0, #12]
	cmp	r0, #0
	ldrb	r0, [r4, #18]
	movne	r6, #1
	moveq	r6, #0
	str	r0, [sp, #8]
	ldrb	r0, [r5, #18]
	str	r0, [sp, #12]
	ldrb	r0, [r4, #16]
	lsr	r9, r0, #4
	mov	r0, #2
	bl _a025D00
	orrs	r8, sl, r6
	beq _a02E304
	ldrb	r0, [r4, #5]
	ubfx	r0, r0, #5, #1
	bl _a03393C
	ldrb	r0, [r4, #6]
	cmp	r8, #0
	and	r1, r0, #128	@ 0x80
	and	r0, r0, #64	@ 0x40
	str	r0, [sp]
	bne _a02E32C
	ldrb	r0, [r5, #6]
	and	r0, r0, #128	@ 0x80
	cmp	r0, r1
	beq _a02E340
	mov	r0, r1
	bl _a033924
	cmp	r8, #0
	mov	r7, #1
	bne _a02E354
	ldrb	r0, [r5, #6]
	and	r1, r0, #64	@ 0x40
	ldr	r0, [sp]
	cmp	r1, r0
	beq _a02E360
	ldr	r0, [sp]
	bl _a033930
	mov	r7, #1
	cmp	r9, #0
	beq _a02E374
	add	r0, r9, r9, lsl #1
	ldr	r1, [pc, #-1960]	@ 0x2dbcc
	strb	r0, [r1, #22]
	cmp	r8, #0
	bne _a02E394
	ldrb	r0, [r4, #16]
	ldrb	r1, [r5, #16]
	and	r0, r0, #7
	and	r1, r1, #7
	cmp	r0, r1
	beq _a02E3AC
	ldrb	r0, [r4, #16]
	and	r0, r0, #7
	cmp	r0, #4
	movhi	r0, #4
	bl _a0332A8
	mov	fp, #1
	cmp	r6, #0
	bne _a02E3C8
	ldrd	r0, [sp, #8]
	cmp	r0, r1
	cmpeq	fp, #0
	cmpeq	r7, #0
	beq _a02E3EC
	ldr	r0, [sp, #8]
	mov	r2, sp
	add	r1, sp, #4
	bl _a02E25C
	ldrb	r1, [sp]
	ldrb	r0, [sp, #4]
	bl _a033798
	ldrb	r0, [sp, #4]
	bl _a0302FC
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	bl _a0341E8
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	bl _a02E02C
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	bl _a02DF54
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	bl _a029E98
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	bl _a02D9E4
	cmp	r6, #0
	beq _a02E49C
	ldr	r0, [sp, #24]
	movw	r6, #311	@ 0x137
	mov	r3, #800	@ 0x320
	mov	r2, #0
	mov	r1, #109	@ 0x6d
	str	r6, [sp]
	bl _a034A8C
	mov	r0, #0
	bl _a0325EC
	str	r6, [sp]
	mov	r3, #800	@ 0x320
	ldr	r0, [sp, #20]
	mov	r2, #0
	mov	r1, #109	@ 0x6d
	bl _a034A8C
	ldr	r0, [sp, #16]
	mov	r3, #800	@ 0x320
	mov	r2, #0
	mov	r1, #109	@ 0x6d
	str	r6, [sp]
	bl _a034A8C
	mov	sl, #1
	mov	r1, r5
	mov	r2, sl
	mov	r0, r4
	bl _a02D6FC
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	bl _a02D39C
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	bl _a02CD60
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	bl _a02C938
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	bl _a02C464
	add	sp, sp, #28
	mov	r2, sl
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a02C38C
	addcs	r4, r3, r8, lsr #24
	addcs	r0, r0, r8, ror #11
	/* 2E50C: strdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208005F0
	addcs	r0, r0, ip, ror #11
	/* 2E514: strdcs	r0, [r0], r4 */
	.word 0x208005F4
	/* 2E518: strdcs	r0, [r0], r8 */
	.word 0x208005F8
	addcs	r2, r0, r8, lsl #16
	addcs	r2, r0, r0, ror #13
	andscs	sp, r6, ip, lsr #5
	andscs	sp, r6, ip, ror r2
	/* 2E52C: @ <UNDEFINED> instruction: 0x208007b8 */
	.word 0x208007B8
	/* 2E530: strdcs	r0, [r0], ip */
	.word 0x208005FC
	strbtvs	r6, [r6], -r7, ror #12
	addcs	r2, r0, r8, lsl #14
	andscs	sp, r6, r4, lsl #23
	addcs	r3, r0, ip, ror #3
	umullcs	r0, r0, r0, r4	@ <UNPREDICTABLE>
	andscs	ip, r6, ip, lsl #15
	addcs	r0, r0, r8, lsl #9
	/* 2E550: bge	0xfead9004 */
	.word 0xAAAAAAAB
	addcs	r0, r0, r4, lsr #15
	/* 2E558: @ <UNDEFINED> instruction: 0x2016c7bc */
	.word 0x2016C7BC
	andscs	ip, r6, ip, lsr #15
	addcs	r0, r0, ip, lsl #9
	addcs	r4, r3, ip, lsr #24

/* ---- f_02E568 @ 0x02E568 (304 B) ---- */
	.section .t02E568,"ax",%progbits
	.global _f02E568
_f02E568:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r5, r2
	sub	sp, sp, #32
	mov	r6, r1
	mov	r4, r0
	bne _a02E598
	ldrb	r1, [r6, #7]
	ldrb	r0, [r4, #7]
	and	r1, r1, #3
	and	r0, r0, #3
	cmp	r0, r1
	beq _a02E620
	cmp	r5, #0
	ldrb	r0, [r4, #7]
	and	r1, r0, #3
	ldrb	r0, [r6, #7]
	and	r2, r1, #1
	lsr	r7, r1, #1
	and	r0, r0, #3
	and	r3, r0, #1
	cmpeq	r2, r3
	lsr	r8, r0, #1
	beq _a02E5D4
	mov	r0, r2
	bl _a001DC4
	cmp	r5, #0
	bne _a02E5DC
	cmp	r7, r8
	beq _a02E620
	mov	r0, r7
	bl _a032270
	strb	r0, [sp, #28]
	bl _a014260
	cmp	r0, #0
	beq _a02E618
	add	r1, sp, #24
	add	r0, sp, #20
	bl _a014270
	mov	r0, #6
	bl _a032EF4
	ldrh	r1, [sp, #24]
	ldrh	r0, [sp, #20]
	bl _a014248
	bl _a021874
	cmp	r5, #0
	bne _a02E638
	ldrb	r0, [r4, #6]
	ldrb	r1, [r6, #6]
	and	r0, r0, #31
	and	r1, r1, #31
	cmp	r0, r1
	beq _a02E690
	mov	r1, #0
	str	r1, [sp]
	str	r1, [sp, #4]
	str	r1, [sp, #8]
	str	r1, [sp, #12]
	mov	r1, #28
	ldrb	r0, [r4, #6]
	and	r0, r0, #31
	cmp	r0, #20
	movhi	r0, #20
	add	r0, r0, r0, lsl #2
	add	r0, r1, r0, lsl #1
	sub	r1, r0, #11
	strb	r1, [sp, #18]
	mov	r1, sp
	strb	r0, [sp, #16]
	strb	r0, [sp, #17]
	add	r0, sp, #16
	str	r0, [sp, #8]
	mov	r0, #0
	bl _a016ECC
	strb	r0, [sp, #28]
	add	sp, sp, #32
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_02E698 @ 0x02E698 (80 B) ---- */
	.section .t02E698,"ax",%progbits
	.global _f02E698
_f02E698:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r0, #1
	bl _a001F34
	ldrb	r2, [r4, #3]
	tst	r2, #4
	bne _a02E6CC
	and	r2, r2, #3
	ldrb	r0, [r5, #3]
	and	r0, r0, #3
	cmp	r2, r0
	beq _a02E6D8
	mov	r1, #0
	ldr	r2, [pc, #492]	@ 0x2e8c4
	strb	r1, [r2, #1]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	mov	r1, #1
	b _a030790

/* ---- f_02E6E8 @ 0x02E6E8 (4 B) ---- */
	.section .t02E6E8,"ax",%progbits
	.global _f02E6E8
_f02E6E8:
	ldr	r0, [pc, #-396]	@ 0x2e564

/* ---- f_02E6EC @ 0x02E6EC (120 B) ---- */
	.section .t02E6EC,"ax",%progbits
	.global _f02E6EC
_f02E6EC:
	push	{r4, lr}
	ldr	r0, [r0]
	bl _a031DAC
	mov	r4, r0
	mov	r1, #0
	mov	r0, #5
	bl _a032E28
	mov	r0, #5
	bl _a032CB4
	ldr	r1, [pc, #432]	@ 0x2e8c8
	mov	r0, r4
	/* 2E718: blx	0x54150 */
	.word 0xFA00968C
	mov	r0, #6
	bl _a032EC8
	mov	r0, #15
	bl _a04F7C0
	bl _a014260
	cmp	r0, #0
	beq _a02E740
	mov	r0, #6
	bl _a032EF4
	ldr	r1, [pc, #-2940]	@ 0x2dbcc
	mov	r0, #0
	strh	r0, [r1, #64]	@ 0x40
	strh	r0, [r1, #66]	@ 0x42
	mov	r0, #3
	bl _a032EF4
	pop	{r4, lr}
	mov	r0, #4
	b _a032EF4

/* ---- f_02E764 @ 0x02E764 (400 B) ---- */
	.section .t02E764,"ax",%progbits
	.global _f02E764
_f02E764:
	push	{r4, r5, r6, r7, lr}
	mov	r4, #0
	sub	sp, sp, #92	@ 0x5c
	ldr	r6, [pc, #-2988]	@ 0x2dbcc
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
	ldrb	r1, [r6, #14]
	cmp	r1, #0
	cmpne	r1, #1
	bne _a02E7F8
	mov	r7, #1
	strb	r7, [r6, #14]
	ldrb	r5, [r0, #1]
	bl _a004094
	cmp	r0, #0
	mvneq	r0, #0
	beq _a02E810
	cmp	r5, #1
	beq _a02E800
	cmp	r5, #0
	bne _a02E7F8
	mov	r1, #0
	mov	r0, r1
	bl _a024568
	cmp	r0, #0
	/* 2E7F0: blne	0x5f1c */
	.word 0x1BFF5DC9
	strb	r4, [r6, #17]
	add	sp, sp, #92	@ 0x5c
	pop	{r4, r5, r6, r7, pc}
	bl _a0040B4
	cmp	r0, #0
	mvnne	r0, #2
	beq _a02E81C
	bl _a024480
	add	sp, sp, #92	@ 0x5c
	pop	{r4, r5, r6, r7, pc}
	mov	r1, #1
	mov	r0, #2
	bl _a024568
	cmp	r0, #0
	beq _a02E7F8
	add	r2, sp, #84	@ 0x54
	add	r1, sp, #88	@ 0x58
	add	r0, sp, #20
	bl _a0146EC
	add	r2, sp, #72	@ 0x48
	add	r1, sp, #76	@ 0x4c
	add	r0, sp, #80	@ 0x50
	bl _a014760
	ldrb	r0, [sp, #84]	@ 0x54
	add	r4, sp, #4
	ldrb	r1, [sp, #80]	@ 0x50
	ldrb	r2, [sp, #76]	@ 0x4c
	ldrb	r3, [sp, #72]	@ 0x48
	stm	r4, {r0, r1, r2, r3}
	add	r2, pc, #92	@ 0x5c
	ldrb	r0, [sp, #88]	@ 0x58
	mov	r1, #32
	str	r0, [sp]
	add	r0, sp, #24
	ldrb	r3, [sp, #20]
	/* 2E880: blx	0x5390c */
	.word 0xFA009421
	ldr	r4, [pc, #92]	@ 0x2e8e8
	add	r0, r4, #123	@ 0x7b
	bl _a034968
	mov	r3, r0
	add	r2, pc, #80	@ 0x50
	mov	r1, #16
	add	r0, sp, #56	@ 0x38
	/* 2E8A0: blx	0x5390c */
	.word 0xFA009419
	ldrb	r2, [r4, #45]	@ 0x2d
	mov	r3, #1
	add	r1, sp, #56	@ 0x38
	add	r0, sp, #24
	bl _a005DD4
	strb	r7, [r6, #17]
	add	sp, sp, #92	@ 0x5c
	pop	{r4, r5, r6, r7, pc}
	addscs	lr, r5, r0, asr #18
	andeq	fp, fp, r0, lsl #16
	eorcc	r3, r5, r2, lsr r0
	eorcc	r7, r5, r2, lsr r8
	eorcc	r7, r5, r2, lsr r8
	ldrbcs	r7, [pc, #-2098]	@ 0x2e0ae
	ldrbcs	r3, [r8, #-560]!	@ 0xfffffdd0
	ldrbcs	r3, [r8, #-560]!	@ 0xfffffdd0
	rsbseq	r3, r8, r0, lsr r2
	addscs	ip, r5, r2, ror #22
	ldrtvs	r3, [r8], #-37	@ 0xffffffdb
	andeq	r0, r0, r0

/* ---- f_02E8F4 @ 0x02E8F4 (180 B) ---- */
	.section .t02E8F4,"ax",%progbits
	.global _f02E8F4
_f02E8F4:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrb	r4, [r0, #2]
	ldrb	r9, [r0, #3]
	ldrb	r8, [r0, #4]
	ldrb	r5, [r0, #5]
	ldrb	r6, [r0, #6]
	mov	r0, r4
	bl _a034928
	cmp	r0, #99	@ 0x63
	mov	r0, r9
	movgt	r4, #99	@ 0x63
	mov	r7, r4
	bl _a034928
	cmp	r0, #12
	movgt	r4, #12
	movle	r4, r9
	mov	r0, r4
	bl _a034928
	cmp	r0, #1
	mov	r0, r8
	movlt	r4, #1
	mov	r9, r4
	bl _a034928
	cmp	r0, #31
	movgt	r4, #31
	movle	r4, r8
	mov	r0, r4
	bl _a034928
	cmp	r0, #1
	mov	r0, r5
	movlt	r4, #1
	bl _a034928
	cmp	r0, #23
	mov	r0, r6
	movgt	r5, #23
	bl _a034928
	cmp	r0, #59	@ 0x3b
	mov	r3, r5
	sxtb	r0, r7
	movgt	r6, #59	@ 0x3b
	mov	r2, r4
	mov	r1, r9
	str	r6, [sp]
	bl _a0147CC
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}

/* ---- f_02E9A8 @ 0x02E9A8 (204 B) ---- */
	.section .t02E9A8,"ax",%progbits
	.global _f02E9A8
_f02E9A8:
	ldr	r2, [pc, #-3552]	@ 0x2dbd0
	mov	r3, #0
	ldr	ip, [pc, #3156]	@ 0x2f60c
	strb	r3, [r2, #12]
	strb	r3, [r2, #13]
	strb	r3, [r2, #14]
	strb	r3, [r2, #15]
	strb	r3, [r2, #8]
	strb	r3, [r2, #16]
	strb	r3, [r2, #17]
	ldrb	r3, [ip]
	cmp	r3, #0
	bxeq	lr
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldrb	r3, [r0, #5]
	ldrb	r1, [r1, #5]
	and	r4, r3, #32
	mov	r3, #1
	and	r1, r1, #32
	cmp	r4, r1
	strbne	r3, [r2, #12]
	ldrb	r1, [r2, #6]
	ldrb	r4, [ip, #6]
	cmp	r1, r4
	strbne	r3, [r2, #13]
	ldrb	r1, [r2, #5]
	ldrb	r4, [ip, #5]
	cmp	r1, r4
	strbne	r3, [r2, #14]
	ldrb	r1, [r2, #7]
	cmp	r1, #0
	bne _a02EA34
	ldrb	r1, [ip, #7]
	cmp	r1, #1
	strbeq	r3, [r2, #15]
	ldrb	r1, [r2]
	cmp	r1, #64	@ 0x40
	cmpne	r1, #67	@ 0x43
	cmpne	r1, #58	@ 0x3a
	strbeq	r3, [r2, #8]
	cmp	r1, #48	@ 0x30
	bne _a02EA5C
	ldrb	r0, [r0, #147]	@ 0x93
	cmp	r0, #255	@ 0xff
	strbeq	r3, [r2, #16]
	ldrb	r0, [r2, #9]
	ldrb	r1, [ip, #9]
	cmp	r0, r1
	strbne	r3, [r2, #17]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_02EA74 @ 0x02EA74 (332 B) ---- */
	.section .t02EA74,"ax",%progbits
	.global _f02EA74
_f02EA74:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	ldrb	r4, [r0]
	mov	r5, r0
	cmp	r4, #35	@ 0x23
	cmpne	r4, #63	@ 0x3f
	beq _a02EBBC
	cmp	r4, #100	@ 0x64
	cmpne	r4, #101	@ 0x65
	beq _a02EBBC
	cmp	r4, #122	@ 0x7a
	cmpne	r4, #123	@ 0x7b
	beq _a02EBBC
	cmp	r4, #124	@ 0x7c
	cmpne	r4, #127	@ 0x7f
	beq _a02EBBC
	mov	r1, r0
	ldr	r0, [pc, #2896]	@ 0x2f610
	cmp	r4, #67	@ 0x43
	movw	r2, #571	@ 0x23b
	beq _a02EB64
	bl _a05405C
	ldr	r0, [pc, #-3844]	@ 0x2dbd0
	mov	r3, #0
	ldr	ip, [pc, #2864]	@ 0x2f60c
	strb	r4, [r0]
	ldrb	r1, [ip]
	cmp	r4, r1
	strbne	r3, [r0, #1]
	cmp	r4, #64	@ 0x40
	ldrb	r1, [r5, #1]
	strb	r1, [r0, #2]
	ldrb	r1, [r5, #2]
	strb	r1, [r0, #3]
	ldrb	r1, [r5, #5]
	ubfx	r1, r1, #5, #1
	strb	r1, [r0, #4]
	ldrb	r2, [r5, #3]
	ubfx	r1, r2, #2, #1
	strb	r1, [r0, #5]
	and	r2, r2, #3
	ldrb	r1, [r5, #4]
	ubfx	r1, r1, #5, #1
	strb	r1, [r0, #6]
	ldrb	r7, [r5, #35]	@ 0x23
	ubfx	r7, r7, #3, #1
	strb	r7, [r0, #7]
	strb	r2, [r0, #9]
	mov	r2, #1
	strbeq	r2, [r0, #10]
	beq _a02EB6C
	cmp	r4, #112	@ 0x70
	beq _a02EBA4
	cmp	r4, #80	@ 0x50
	beq _a02EB80
	cmp	r4, #55	@ 0x37
	strb	r3, [r0, #10]
	cmpne	r4, #64	@ 0x40
	beq _a02EB6C
	b _a02EB70
	pop	{r4, r5, r6, r7, r8, lr}
	b _a05405C
	strb	r3, [r0, #7]
	cmp	r4, #58	@ 0x3a
	strbeq	r2, [r0, #11]
	cmpne	r4, #49	@ 0x31
	beq _a02EB84
	strb	r3, [r0, #11]
	mov	r1, r6
	mov	r0, r5
	bl _a02E9A8
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r2, #18
	ldr	r1, [pc, #-4048]	@ 0x2dbd0
	ldr	r0, [pc, #2664]	@ 0x2f60c
	b _a05405C
	cmp	r1, #0
	bne _a02EB80
	ldrb	r1, [ip, #6]
	cmp	r1, #1
	strbeq	r2, [r0, #6]
	b _a02EB80
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_02EBC0 @ 0x02EBC0 (2656 B) ---- */
	.section .t02EBC0,"ax",%progbits
	.global _f02EBC0
_f02EBC0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r0, #0
	sub	sp, sp, #596	@ 0x254
	bl _a031DAC
	str	r0, [sp, #588]	@ 0x24c
	ldr	r0, [pc, #-1752]	@ 0x2e504
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #580]	@ 0x244
	ldr	r0, [pc, #-1672]	@ 0x2e564
	ldr	r0, [r0]
	bl _a031DAC
	ldr	r5, [pc, #2588]	@ 0x2f614
	mov	sl, #0
	str	r0, [sp, #584]	@ 0x248
	mov	r4, sl
	mov	r7, sl
	ldrb	r0, [r5, #8]
	cmp	r0, #1
	bne _a02EC1C
	ldr	r0, [pc, #2552]	@ 0x2f610
	bl _a0155FC
	strb	r7, [r5, #8]
	add	r0, sp, #8
	bl _a0152B4
	ldr	r1, [pc, #-836]	@ 0x2e8e8
	add	r0, sp, #8
	bl _a02EA74
	ldr	r1, [pc, #-848]	@ 0x2e8e8
	movw	r2, #571	@ 0x23b
	add	r0, sp, #8
	/* 2EC3C: blx	0x53f58 */
	.word 0xFA0094C5
	ldr	r6, [pc, #-864]	@ 0x2e8e8
	cmp	r0, #0
	beq _a02F58C
	ldrb	r0, [sp, #8]
	cmp	r0, #57	@ 0x39
	cmpne	r0, #58	@ 0x3a
	cmpne	r0, #63	@ 0x3f
	beq _a02EC84
	ldrb	r0, [r5, #16]
	ldrb	r1, [r5, #15]
	orr	r0, r0, r1
	ldrb	r1, [r5, #17]
	orrs	r0, r0, r1
	beq _a02EC98
	ldrb	r0, [sp, #8]
	cmp	r0, #124	@ 0x7c
	beq _a02EC88
	strb	r7, [r5, #21]
	ldrb	r0, [r6]
	cmp	r0, #100	@ 0x64
	beq _a02ECB0
	b _a02ECD0
	ldrb	r0, [r5, #14]
	cmp	r0, #3
	/* 2ECA0: blne	0x5dc4 */
	.word 0x1BFF5C47
	strb	r7, [r5, #14]
	str	r7, [r5, #916]	@ 0x394
	b _a02EC78
	ldrb	r0, [sp, #8]
	cmp	r0, #100	@ 0x64
	beq _a02ED7C
	mov	r0, #6
	bl _a032EF4
	ldrb	r0, [r6]
	cmp	r0, #100	@ 0x64
	beq _a02ECE4
	ldrb	r0, [sp, #8]
	cmp	r0, #100	@ 0x64
	bne _a02ECE4
	mov	r0, #6
	bl _a032EC8
	ldrb	r0, [sp, #8]
	cmp	r0, #127	@ 0x7f
	/* 2ECEC: bleq	0x14fb8 */
	.word 0x0BFF98B1
	ldrb	r0, [sp, #8]
	cmp	r0, #101	@ 0x65
	beq _a02ED14
	cmp	r0, #35	@ 0x23
	beq _a02ED24
	ldrb	r1, [r6]
	cmp	r1, #64	@ 0x40
	beq _a02ED34
	b _a02ED7C
	add	r0, sp, #8
	bl _a02E8F4
	add	sp, sp, #596	@ 0x254
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, sp, #8
	bl _a0309F8
	add	sp, sp, #596	@ 0x254
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r0, #64	@ 0x40
	cmpne	r0, #32
	beq _a02ED7C
	cmp	r0, #48	@ 0x30
	cmpne	r0, #49	@ 0x31
	beq _a02ED7C
	cmp	r0, #55	@ 0x37
	cmpne	r0, #67	@ 0x43
	beq _a02ED7C
	cmp	r0, #112	@ 0x70
	cmpne	r0, #123	@ 0x7b
	beq _a02ED7C
	cmp	r0, #124	@ 0x7c
	cmpne	r0, #122	@ 0x7a
	beq _a02ED7C
	cmp	r0, #65	@ 0x41
	cmpne	r0, #80	@ 0x50
	bne _a02ED1C
	mov	r9, #1
	ldr	r8, [pc, #2192]	@ 0x2f618
	ldrb	r0, [r8, #7]
	cmp	r0, #0
	beq _a02EDCC
	ldrb	r0, [r8, #12]
	cmp	r0, #0
	beq _a02EDAC
	ldr	r0, [sp, #584]	@ 0x248
	ldr	r1, [pc, #-1248]	@ 0x2e8c8
	/* 2EDA4: blx	0x54150 */
	.word 0xFA0094E9
	b _a02EDCC
	ldrb	r0, [sp, #8]
	cmp	r0, #58	@ 0x3a
	cmpne	r0, #57	@ 0x39
	cmpne	r0, #49	@ 0x31
	beq _a02EDF8
	ldrb	r0, [r6]
	cmp	r0, #112	@ 0x70
	beq _a02EDF8
	ldrb	r0, [r8, #16]
	cmp	r0, #0
	beq _a02EDE8
	ldrb	r0, [r6]
	cmp	r0, #49	@ 0x31
	cmpne	r0, #58	@ 0x3a
	beq _a02ED1C
	ldrb	r0, [r6]
	cmp	r0, #112	@ 0x70
	bne _a02EE18
	b _a02EE0C
	ldrb	r0, [r8, #4]
	cmp	r0, #0
	strbne	r9, [r5, #3]
	add	sp, sp, #596	@ 0x254
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r1, [sp, #8]
	cmp	r1, #48	@ 0x30
	beq _a02EE30
	ldrb	r1, [sp, #8]
	cmp	r1, #63	@ 0x3f
	beq _a02EE44
	cmp	r0, #123	@ 0x7b
	beq _a02EE6C
	b _a02EE9C
	ldrb	r0, [sp, #155]	@ 0x9b
	cmp	r0, #255	@ 0xff
	bne _a02EE9C
	add	sp, sp, #596	@ 0x254
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, sp, #8
	bl _a02E764
	ldrb	r0, [r6]
	movw	r2, #571	@ 0x23b
	add	r1, sp, #8
	strb	r0, [r5, #20]
	ldr	r0, [pc, #-1404]	@ 0x2e8e8
	bl _a05405C
	add	sp, sp, #596	@ 0x254
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r1, #123	@ 0x7b
	beq _a02EE9C
	add	r0, sp, #8
	bl _a02E6E8
	ldrb	r0, [r8, #10]
	cmp	r0, #0
	bne _a02EE94
	ldrb	r0, [sp, #8]
	cmp	r0, #58	@ 0x3a
	bne _a02EE9C
	mov	r0, #0
	bl _a025D00
	ldrb	r0, [r8, #15]
	cmp	r0, #0
	beq _a02EF0C
	ldr	r0, [sp, #584]	@ 0x248
	ldr	r1, [pc, #-1516]	@ 0x2e8c8
	/* 2EEB0: blx	0x54150 */
	.word 0xFA0094A6
	ldrb	r0, [r8, #4]
	cmp	r0, #0
	beq _a02EF0C
	mov	r1, #69	@ 0x45
	ldrb	r0, [sp, #8]
	cmp	r0, #65	@ 0x41
	cmpne	r0, #56	@ 0x38
	beq _a02EEF0
	str	r1, [sp]
	ldr	r0, [sp, #580]	@ 0x244
	mov	r3, #356	@ 0x164
	movw	r2, #443	@ 0x1bb
	mov	r1, #109	@ 0x6d
	bl _a034A8C
	b _a02EF0C
	mov	r0, #356	@ 0x164
	movw	r3, #443	@ 0x1bb
	strd	r0, [sp]
	mov	r2, #109	@ 0x6d
	ldr	r0, [sp, #580]	@ 0x244
	movw	r1, #2081	@ 0x821
	bl _a034B28
	ldrb	r0, [r8, #14]
	cmp	r0, #0
	beq _a02EF60
	mov	fp, #21
	ldrb	r0, [r8, #4]
	movw	r3, #798	@ 0x31e
	mov	r2, #1
	str	fp, [sp]
	cmp	r0, #0
	moveq	r0, #180	@ 0xb4
	movne	r0, #109	@ 0x6d
	str	r0, [sp, #4]
	mov	r1, r0
	ldr	r0, [sp, #588]	@ 0x24c
	bl _a034A8C
	str	fp, [sp]
	movw	r3, #798	@ 0x31e
	ldr	r0, [sp, #580]	@ 0x244
	mov	r2, #1
	ldr	r1, [sp, #4]
	bl _a034A8C
	ldrb	r0, [sp, #8]
	add	fp, sp, #8
	sub	r1, r0, #32
	cmp	r1, #33	@ 0x21
	bls _a02EFA4
	cmp	r0, #80	@ 0x50
	cmpne	r0, #98	@ 0x62
	cmpne	r0, #112	@ 0x70
	beq _a02EFA4
	cmp	r0, #122	@ 0x7a
	beq _a02F52C
	bgt _a02F4B8
	cmp	r0, #67	@ 0x43
	beq _a02F4CC
	cmp	r0, #100	@ 0x64
	beq _a02F558
	b _a02F58C
	add	r0, fp, #1
	bl _a01363C
	ldrb	r0, [r5, #10]
	strb	r0, [r5, #11]
	ldrb	r1, [sp, #15]
	tst	r1, #128	@ 0x80
	strbne	r9, [r5, #10]
	strbeq	r7, [r5, #10]
	ldrb	r1, [r5, #10]
	bics	r0, r1, r0
	beq _a02EFD8
	bl _a033948
	bl _a0213B8
	ldrb	r0, [r5, #11]
	ldrb	r1, [r5, #10]
	bics	r0, r0, r1
	beq _a02EFF0
	bl _a033954
	bl _a0213C4
	ldrb	r0, [sp, #12]
	ldrb	r2, [r6, #4]
	and	r1, r0, #31
	and	r2, r2, #31
	cmp	r1, r2
	beq _a02F010
	and	r0, r0, #31
	bl _a0022F8
	ldr	r1, [pc, #-1840]	@ 0x2e8e8
	mov	r2, #0
	add	r0, sp, #8
	bl _a02191C
	ldrb	r0, [sp, #13]
	ldrb	r2, [r6, #5]
	and	r1, r0, #16
	and	r2, r2, #16
	cmp	r1, r2
	beq _a02F04C
	ubfx	r0, r0, #4, #1
	bl _a0337B4
	ldrb	r0, [sp, #13]
	ubfx	r0, r0, #4, #1
	bl _a021350
	ldrb	r2, [r5, #5]
	add	r0, sp, #8
	ldr	r1, [pc, #-1908]	@ 0x2e8e8
	bl _a02E698
	ldrb	r1, [sp, #8]
	cmp	r1, #58	@ 0x3a
	beq _a02F1C8
	movw	r0, #371	@ 0x173
	ldrb	r2, [r8, #6]
	cmp	r2, #0
	bne _a02F084
	ldrb	r3, [r8, #10]
	cmp	r3, #0
	beq _a02F104
	cmp	r1, #55	@ 0x37
	strb	r9, [r5, #3]
	beq _a02F0C8
	cmp	r1, #112	@ 0x70
	bne _a02F0B8
	ldrb	r3, [r6]
	cmp	r3, #63	@ 0x3f
	cmpne	r3, #55	@ 0x37
	beq _a02F0C8
	cmp	r2, #0
	bne _a02F0C8
	cmp	r3, #112	@ 0x70
	beq _a02F0C8
	ldrb	r2, [r8, #10]
	cmp	r2, #0
	strbeq	r7, [r5, #4]
	beq _a02F0CC
	strb	r9, [r5, #4]
	ldrb	r2, [r6]
	cmp	r2, #55	@ 0x37
	bne _a02F178
	cmp	r1, #55	@ 0x37
	cmpne	r1, #112	@ 0x70
	beq _a02F178
	str	r0, [sp]
	ldr	r0, [sp, #580]	@ 0x244
	mov	r3, #800	@ 0x320
	mov	r2, #0
	mov	r1, #109	@ 0x6d
	bl _a034A8C
	strb	r9, [r5, #5]
	b _a02F178
	ldrb	r2, [r5, #3]
	cmp	r2, #0
	bne _a02F13C
	cmp	r1, #57	@ 0x39
	bne _a02F124
	ldrb	r1, [r6]
	cmp	r1, #57	@ 0x39
	bne _a02F13C
	ldrb	r1, [r8, #16]
	cmp	r1, #0
	beq _a02F178
	ldrb	r1, [r6]
	cmp	r1, #57	@ 0x39
	bne _a02F178
	mov	r3, #800	@ 0x320
	strb	r7, [r5, #3]
	mov	r2, #0
	strb	r7, [r5, #4]
	mov	r1, #109	@ 0x6d
	str	r0, [sp]
	ldr	r0, [sp, #580]	@ 0x244
	bl _a034A8C
	ldrb	r0, [sp, #8]
	cmp	r0, #57	@ 0x39
	beq _a02F198
	ldrb	r0, [r6]
	cmp	r0, #57	@ 0x39
	strbne	r9, [r5, #5]
	beq _a02F198
	ldr	r1, [pc, #-2200]	@ 0x2e8e8
	mov	r2, #0
	add	r0, sp, #8
	bl _a02E568
	ldrb	r0, [r8, #10]
	cmp	r0, #0
	bne _a02F1C8
	b _a02F1A0
	strb	r7, [r5, #5]
	b _a02F178
	ldrb	r0, [sp, #8]
	cmp	r0, #56	@ 0x38
	beq _a02F1F4
	cmp	r0, #58	@ 0x3a
	beq _a02F1C8
	add	r0, sp, #8
	ldrb	r2, [r5, #5]
	ldr	r1, [pc, #-2268]	@ 0x2e8e8
	bl _a02E274
	strb	r7, [r5, #5]
	ldrb	r0, [sp, #8]
	ldrb	r1, [r6]
	cmp	r0, r1
	beq _a02F284
	cmp	r0, #64	@ 0x40
	cmpne	r0, #67	@ 0x43
	beq _a02F220
	cmp	r0, #112	@ 0x70
	cmpne	r0, #49	@ 0x31
	beq _a02F220
	b _a02F200
	ldrb	r0, [r6]
	cmp	r0, #55	@ 0x37
	bne _a02F1B4
	mov	r4, #1
	mov	r0, #5
	bl _a032CB4
	ldrb	r0, [r6]
	cmp	r0, #123	@ 0x7b
	cmpne	r0, #122	@ 0x7a
	beq _a02F250
	b _a02F268
	cmp	r1, #64	@ 0x40
	cmpne	r1, #67	@ 0x43
	beq _a02F248
	cmp	r1, #112	@ 0x70
	cmpne	r1, #124	@ 0x7c
	beq _a02F248
	cmp	r1, #49	@ 0x31
	cmpne	r1, #122	@ 0x7a
	cmpne	r0, #112	@ 0x70
	bne _a02F200
	mov	r4, #1
	b _a02F2E4
	ldrb	r0, [r8, #10]
	cmp	r0, #0
	bne _a02F2E4
	ldrb	r0, [sp, #8]
	cmp	r0, #58	@ 0x3a
	beq _a02F308
	ldrb	r0, [sp, #8]
	cmp	r0, #48	@ 0x30
	bne _a02F2C4
	ldrb	r0, [sp, #155]	@ 0x9b
	cmp	r0, #255	@ 0xff
	bne _a02F2C4
	b _a02F308
	cmp	r0, #48	@ 0x30
	beq _a02F2A0
	cmp	r0, #49	@ 0x31
	beq _a02F2B4
	cmp	r0, #112	@ 0x70
	beq _a02F2D4
	b _a02F2E0
	ldrb	r0, [sp, #155]	@ 0x9b
	ldrb	r1, [r6, #147]	@ 0x93
	cmp	r0, r1
	bne _a02F2C4
	b _a02F2E0
	ldrb	r0, [sp, #155]	@ 0x9b
	ldrb	r1, [r6, #147]	@ 0x93
	cmp	r0, r1
	beq _a02F2E0
	ldr	r0, [sp, #584]	@ 0x248
	ldr	r1, [pc, #-2568]	@ 0x2e8c8
	/* 2F2CC: blx	0x54150 */
	.word 0xFA00939F
	b _a02F2E4
	ldr	sl, [pc, #-2548]	@ 0x2e8e8
	mov	r4, #1
	b _a02F308
	ldr	sl, [pc, #-2560]	@ 0x2e8e8
	ldrb	r0, [sp, #8]
	cmp	r0, #32
	cmpne	r0, #55	@ 0x37
	bne _a02F308
	ldrb	r0, [r6]
	cmp	r0, #112	@ 0x70
	beq _a02F308
	add	r0, sp, #8
	bl _a02C294
	mov	r1, sl
	add	r0, sp, #8
	bl _a02C114
	cmp	r0, #0
	beq _a02F49C
	ldrb	r0, [sp, #8]
	cmp	r0, #58	@ 0x3a
	beq _a02F3FC
	bgt _a02F368
	cmp	r0, #55	@ 0x37
	beq _a02F3BC
	bgt _a02F354
	cmp	r0, #32
	beq _a02F49C
	cmp	r0, #48	@ 0x30
	beq _a02F39C
	cmp	r0, #49	@ 0x31
	beq _a02F3B0
	b _a02F49C
	cmp	r0, #56	@ 0x38
	beq _a02F3CC
	cmp	r0, #57	@ 0x39
	beq _a02F3DC
	b _a02F49C
	cmp	r0, #80	@ 0x50
	beq _a02F438
	bgt _a02F388
	cmp	r0, #64	@ 0x40
	beq _a02F414
	cmp	r0, #65	@ 0x41
	beq _a02F428
	b _a02F49C
	cmp	r0, #98	@ 0x62
	beq _a02F458
	cmp	r0, #112	@ 0x70
	beq _a02F47C
	b _a02F49C
	mov	r2, r4
	mov	r1, sl
	add	r0, sp, #8
	bl _a02BF90
	b _a02F49C
	add	r0, sp, #8
	bl _a02AB5C
	b _a02F49C
	mov	r1, r4
	add	r0, sp, #8
	bl _a02A628
	b _a02F49C
	mov	r1, r4
	add	r0, sp, #8
	bl _a02A0FC
	b _a02F49C
	mov	r2, r4
	mov	r1, sl
	add	r0, sp, #8
	bl _a029E98
	mov	r1, r4
	add	r0, sp, #8
	bl _a028B80
	b _a02F49C
	ldr	r1, [pc, #-2844]	@ 0x2e8e8
	add	r0, sp, #8
	bl _a02495C
	mov	r0, #1
	bl _a025D00
	b _a02F49C
	mov	r2, r4
	mov	r1, sl
	add	r0, sp, #8
	bl _a02879C
	b _a02F49C
	mov	r1, r4
	add	r0, sp, #8
	bl _a027284
	b _a02F49C
	ldrb	r0, [r8, #15]
	mov	r2, r4
	mov	r1, sl
	cmp	r0, #0
	add	r0, sp, #8
	movne	r2, #1
	bl _a026D68
	b _a02F49C
	ldrb	r0, [r8, #15]
	mov	r2, r4
	mov	r1, sl
	cmp	r0, #0
	add	r0, sp, #8
	movne	r2, #1
	bl _a0266C4
	bl _a014978
	b _a02F49C
	mov	r1, r4
	add	r0, sp, #8
	bl _a026658
	ldrb	r0, [r8, #10]
	cmp	r0, #0
	beq _a02F49C
	mov	r0, #1
	bl _a025D00
	ldrb	r0, [r6]
	movw	r2, #571	@ 0x23b
	add	r1, sp, #8
	strb	r0, [r5, #20]
	ldr	r0, [pc, #-3020]	@ 0x2e8e8
	bl _a05405C
	b _a02F58C
	cmp	r0, #123	@ 0x7b
	beq _a02F50C
	cmp	r0, #124	@ 0x7c
	beq _a02F56C
	b _a02F58C
	ldrb	r0, [r6]
	cmp	r0, #67	@ 0x43
	bne _a02F4F0
	mov	r2, #33	@ 0x21
	ldr	r0, [pc, #312]	@ 0x2f61c
	add	r1, fp, #1
	/* 2F4E4: blx	0x53f58 */
	.word 0xFA00929B
	cmp	r0, #0
	beq _a02F584
	add	r0, sp, #8
	bl _a025D74
	ldr	r0, [pc, #284]	@ 0x2f61c
	mov	r2, #33	@ 0x21
	add	r1, fp, #1
	bl _a05405C
	b _a02F584
	ldrb	r1, [r6]
	cmp	r1, #123	@ 0x7b
	strbne	r7, [r5, #7]
	strb	r9, [r5, #5]
	strb	r0, [r6]
	ldrb	r0, [sp, #9]
	strb	r0, [r6, #1]
	b _a02F58C
	bl _a033B00
	ldrb	r0, [sp, #8]
	strb	r0, [r6]
	ldr	r0, [pc, #208]	@ 0x2f610
	strb	r9, [r5, #8]
	ldrb	r0, [r0]
	cmp	r0, #58	@ 0x3a
	bne _a02F58C
	mov	r0, #0
	bl _a025D00
	b _a02F58C
	mov	r0, fp
	bl _a025C6C
	ldrb	r0, [sp, #8]
	strb	r0, [r6]
	b _a02F58C
	ldrb	r0, [r6]
	cmp	r0, #124	@ 0x7c
	beq _a02F584
	mov	r0, r9
	strb	r9, [r5, #21]
	bl _a025B78
	ldrb	r0, [sp, #8]
	strb	r0, [r6]
	bl _a025A8C
	cmp	r0, #0
	beq _a02F5BC
	add	r0, sp, #8
	ldr	r1, [pc, #-3260]	@ 0x2e8e8
	bl _a02495C
	ldrb	r0, [r6]
	movw	r2, #571	@ 0x23b
	add	r1, sp, #8
	strb	r0, [r5, #20]
	ldr	r0, [pc, #-3284]	@ 0x2e8e8
	bl _a05405C
	bl _a024620
	ldrb	r0, [r5, #17]
	cmp	r0, #0
	beq _a02ED1C
	bl _a005C64
	cmp	r0, #0
	bne _a02F5E8
	mov	r1, #0
	mov	r0, r1
	bl _a024568
	strb	r7, [r5, #17]
	bl _a004094
	cmp	r0, #0
	bne _a02ED1C
	bl _a005F1C
	mvn	r0, #0
	bl _a024480
	strb	r7, [r5, #17]
	add	sp, sp, #596	@ 0x254
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addscs	ip, r5, r0, asr fp
	/* 2F610: @ <UNDEFINED> instruction: 0x2095cff9 */
	.word 0x2095CFF9
	addcs	r0, r0, ip, lsl #8
	/* 2F618: @ <UNDEFINED> instruction: 0x2095e6d6 */
	.word 0x2095E6D6
	umullscs	ip, r5, sp, sp

/* ---- f_02F620 @ 0x02F620 (548 B) ---- */
	.section .t02F620,"ax",%progbits
	.global _f02F620
_f02F620:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	ldr	r6, [pc, #2376]	@ 0x2ff78
	sub	sp, sp, #608	@ 0x260
	mov	r4, #0
	ldr	r0, [r6]
	bl _a031DAC
	mov	r5, r0
	add	r0, sp, #24
	bl _a0152C0
	ldrb	r0, [sp, #24]
	cmp	r0, #96	@ 0x60
	bne _a02F7E8
	mov	r1, #240	@ 0xf0
	ldrb	r0, [sp, #25]
	bics	r0, r1, r0
	beq _a02F7F4
	ldrb	r0, [sp, #54]	@ 0x36
	and	r0, r0, #7
	cmp	r0, #4
	movhi	r0, #4
	bl _a0332A8
	ldrb	r0, [sp, #45]	@ 0x2d
	ldr	r7, [pc, #-112]	@ 0x2f614
	tst	r0, #128	@ 0x80
	movne	r0, #1
	strbne	r0, [r7, #10]
	strbeq	r4, [r7, #10]
	ldrb	r0, [r7, #10]
	ldrb	r1, [r7, #11]
	bics	r0, r0, r1
	beq _a02F6A8
	bl _a033948
	bl _a0213B8
	ldrb	r0, [r7, #11]
	ldrb	r1, [r7, #10]
	bics	r0, r0, r1
	beq _a02F6C0
	bl _a033954
	bl _a0213C4
	ldrb	r0, [sp, #42]	@ 0x2a
	and	r0, r0, #31
	strb	r0, [r8]
	ldrb	r0, [sp, #43]	@ 0x2b
	ubfx	r0, r0, #5, #1
	bl _a03393C
	ldrb	r0, [sp, #43]	@ 0x2b
	and	r0, r0, #32
	bl _a02D14C
	mov	r2, r0
	ldrb	r0, [sp, #44]	@ 0x2c
	and	r1, r0, #128	@ 0x80
	and	r6, r0, #64	@ 0x40
	mov	r0, r2
	bl _a033900
	mov	r0, r6
	bl _a033930
	ldrb	r0, [sp, #56]	@ 0x38
	add	r2, sp, #600	@ 0x258
	add	r1, sp, #596	@ 0x254
	bl _a02E25C
	ldrb	r1, [sp, #600]	@ 0x258
	ldrb	r0, [sp, #596]	@ 0x254
	bl _a033798
	ldrb	r0, [sp, #596]	@ 0x254
	bl _a0302FC
	add	r6, sp, #24
	add	r0, sp, #25
	bl _a03196C
	ldrb	r0, [sp, #185]	@ 0xb9
	ands	r0, r0, #15
	strb	r0, [r7, #1]
	beq _a02F7B4
	ldrh	r0, [sp, #186]	@ 0xba
	str	r4, [sp, #8]
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	strh	r0, [sp, #8]
	ldrh	r0, [sp, #188]	@ 0xbc
	str	r4, [sp, #20]
	strh	r0, [sp, #10]
	ldrh	r0, [sp, #190]	@ 0xbe
	strh	r0, [sp, #12]
	ldrh	r0, [sp, #192]	@ 0xc0
	strh	r0, [sp, #14]
	ldrh	r0, [sp, #194]	@ 0xc2
	strh	r0, [sp, #16]
	ldrh	r0, [sp, #196]	@ 0xc4
	strh	r0, [sp, #18]
	add	r0, sp, #8
	bl _a0349BC
	ldr	r1, [pc, #2024]	@ 0x2ff7c
	mov	r0, #16
	strd	r0, [sp]
	add	r1, sp, #8
	ldr	r0, [pc, #2012]	@ 0x2ff80
	ldrh	r3, [r0]
	ldrh	r2, [r0, #2]
	mov	r0, r5
	bl _a0354C0
	bl _a032F48
	ldr	r0, [pc, #-3796]	@ 0x2e8e8
	mov	r1, #32
	mov	r2, #146	@ 0x92
	strb	r1, [r0], #1
	add	r1, r6, #15
	bl _a05405C
	mov	r1, #0
	add	r0, sp, #24
	bl _a030790
	ldrb	r1, [sp, #198]	@ 0xc6
	ldrb	r0, [sp, #199]	@ 0xc7
	bl _a005D94
	mov	r4, #1
	add	sp, sp, #608	@ 0x260
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r4, #0
	mov	r0, #20
	bl _a0022F8
	movw	r5, #2500	@ 0x9c4
	mvn	r0, #0
	bl _a0514D4
	add	r4, r4, #1
	add	r0, r4, r4, lsl #5
	cmp	r0, r5
	ble _a02F804
	ldr	r0, [r6]
	bl _a031DAC
	ldr	r1, [pc, #-3940]	@ 0x2e8c8
	/* 2F828: blx	0x54150 */
	.word 0xFA009248
	bl _a032F48
	bl _a0319A0
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	b _a02F834

/* ---- f_02F844 @ 0x02F844 (712 B) ---- */
	.section .t02F844,"ax",%progbits
	.global _f02F844
_f02F844:
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r6, [pc, #1832]	@ 0x2ff78
	sub	sp, sp, #604	@ 0x25c
	ldr	r0, [r6]
	bl _a031DAC
	mov	r8, r0
	mov	r0, #255	@ 0xff
	strb	r0, [sp, #600]	@ 0x258
	mov	r4, #0
	mov	r1, #572	@ 0x23c
	add	r0, sp, #16
	/* 2F870: blx	0x5419c */
	.word 0xFA009249
	ldr	r5, [pc, #1800]	@ 0x2ff84
	mov	r7, #0
	add	r3, sp, #588	@ 0x24c
	mov	r2, #1
	ldrh	r0, [r5]
	strh	r0, [sp, #12]
	movw	r0, #486	@ 0x1e6
	ldrh	r1, [r5, #2]
	strh	r0, [sp, #14]
	add	r0, r5, #4
	strh	r1, [sp, #8]
	ldrh	r0, [r0, #2]
	strb	r7, [sp, #2]
	strb	r7, [sp, #3]
	sub	r0, r0, r1
	add	r0, r0, #24
	mov	r1, #4
	strh	r0, [sp, #10]
	add	r0, sp, #8
	str	r0, [sp, #588]	@ 0x24c
	mov	r0, r7
	strb	r7, [sp, #4]
	str	sp, [sp, #592]	@ 0x250
	str	r7, [sp, #596]	@ 0x254
	strh	r7, [sp]
	bl _a032B14
	mov	r2, #1
	add	r3, sp, #588	@ 0x24c
	mov	r1, #4
	mov	r0, r2
	bl _a032B14
	mov	r0, #1
	bl _a032738
	mov	r0, #20
	bl _a04F7C0
	ldrh	r2, [r5]
	mov	r0, r8
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #1652]	@ 0x2ff88
	bl _a034DA0
	bl _a032F48
	mov	r0, #2
	add	r3, sp, #588	@ 0x24c
	strh	r0, [sp]
	mov	r2, #1
	mov	r1, #4
	mov	r0, #0
	bl _a032B14
	mov	r2, #1
	add	r3, sp, #588	@ 0x24c
	mov	r1, #4
	mov	r0, r2
	bl _a032B14
	mov	r0, #1
	bl _a001BB8
	mov	r0, #3
	bl _a015190
	ldr	r9, [pc, #1580]	@ 0x2ff8c
	cmp	r0, #0
	beq _a02FA84
	add	r0, sp, #600	@ 0x258
	bl _a02F620
	cmp	r0, #0
	movw	r5, #2500	@ 0x9c4
	movweq	r8, #5000	@ 0x1388
	beq _a02FAAC
	add	r0, r4, r4, lsl #5
	cmp	r0, r5
	bgt _a02F9A0
	mvn	r0, #0
	bl _a0514D4
	add	r4, r4, #1
	add	r0, r4, r4, lsl #5
	cmp	r0, r5
	ble _a02F988
	bl _a032F48
	ldr	r5, [pc, #-920]	@ 0x2f614
	mov	r4, #0
	ldrb	r0, [r5, #1]
	add	r1, r0, r0, lsl #1
	rsb	r0, r1, r0, lsl #7
	cmp	r7, r0, lsl #3
	bgt _a02F9E4
	mvn	r0, #0
	add	r4, r4, #1
	bl _a0514D4
	ldrb	r0, [r5, #1]
	add	r1, r4, r4, lsl #5
	add	r2, r0, r0, lsl #1
	rsb	r0, r2, r0, lsl #7
	cmp	r1, r0, lsl #3
	ble _a02F9C0
	mov	r2, #0
	add	r3, sp, #588	@ 0x24c
	mov	r1, #4
	mov	r0, r2
	bl _a032B14
	add	r3, sp, #588	@ 0x24c
	mov	r2, #0
	mov	r1, #4
	mov	r0, #1
	bl _a032B14
	bl _a032F48
	ldr	r0, [r6]
	bl _a031DAC
	mov	r1, r9
	/* 2FA1C: blx	0x54150 */
	.word 0xFA0091CB
	bl _a032F48
	ldrb	r0, [sp, #600]	@ 0x258
	bl _a0022F8
	ldr	r4, [pc, #1372]	@ 0x2ff90
	mov	r2, #146	@ 0x92
	add	r0, sp, #17
	add	r1, r4, #1
	bl _a05405C
	add	r0, r4, #1
	bl _a01363C
	mov	r2, #1
	mov	r1, #0
	add	r0, sp, #16
	bl _a02E698
	add	r1, r4, #0
	mov	r2, #1
	add	r0, r1, #0
	bl _a02E568
	mov	r2, #1
	mov	r1, #0
	add	r0, r4, #0
	bl _a02E274
	bl _a032F48
	add	sp, sp, #604	@ 0x25c
	pop	{r4, r5, r6, r7, r8, r9, pc}
	ldr	r0, [r6]
	bl _a031DAC
	mov	r1, r9
	/* 2FA90: blx	0x54150 */
	.word 0xFA0091AE
	bl _a032F48
	bl _a0319A0
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	b _a02FA9C
	bl _a0152CC
	cmp	r0, #0
	beq _a02FAE0
	add	r0, r4, r4, lsl #5
	cmp	r0, r5
	bgt _a02FADC
	mvn	r0, #0
	bl _a0514D4
	add	r4, r4, #1
	add	r0, r4, r4, lsl #5
	cmp	r0, r5
	ble _a02FAC4
	bl _a031964
	mvn	r0, #0
	bl _a0514D4
	add	r4, r4, #1
	add	r0, r4, r4, lsl #5
	cmp	r0, r8
	/* 2FAF4: blge	0x3195c */
	.word 0xAB000798
	add	r0, sp, #600	@ 0x258
	bl _a02F620
	cmp	r0, #0
	beq _a02FAAC
	b _a02F97C

/* ---- f_02FB0C @ 0x02FB0C (4 B) ---- */
	.section .t02FB0C,"ax",%progbits
	.global _f02FB0C
_f02FB0C:
	ldr	r0, [pc, #1124]	@ 0x2ff78

/* ---- f_02FB10 @ 0x02FB10 (292 B) ---- */
	.section .t02FB10,"ax",%progbits
	.global _f02FB10
_f02FB10:
	push	{r4, r5, r6, lr}
	ldr	r0, [r0]
	sub	sp, sp, #600	@ 0x258
	bl _a031DAC
	mov	r6, r0
	mov	r4, #0
	mov	r1, #572	@ 0x23c
	add	r0, sp, #16
	/* 2FB30: blx	0x5419c */
	.word 0xFA009199
	ldr	r5, [pc, #1096]	@ 0x2ff84
	ldrh	r0, [r5]
	strh	r0, [sp, #4]
	movw	r0, #486	@ 0x1e6
	ldrh	r1, [r5, #2]
	strh	r0, [sp, #6]
	add	r0, r5, #4
	strh	r1, [sp]
	ldrh	r0, [r0, #2]
	str	sp, [sp, #588]	@ 0x24c
	sub	r0, r0, r1
	mov	r1, #0
	add	r0, r0, #24
	str	r1, [sp, #596]	@ 0x254
	strh	r0, [sp, #2]
	mov	r0, #2
	strh	r0, [sp, #8]
	add	r0, sp, #8
	strb	r1, [sp, #10]
	strb	r1, [sp, #12]
	strb	r1, [sp, #11]
	str	r0, [sp, #592]	@ 0x250
	mov	r0, #20
	bl _a04F7C0
	add	r3, sp, #588	@ 0x24c
	mov	r2, #1
	mov	r1, #4
	mov	r0, #0
	bl _a032B14
	mov	r2, #1
	add	r3, sp, #588	@ 0x24c
	mov	r1, #4
	mov	r0, r2
	bl _a032B14
	ldrh	r2, [r5]
	mov	r0, r6
	ldrh	r1, [r5, #2]
	ldr	r3, [pc, #952]	@ 0x2ff88
	bl _a034DA0
	bl _a032F48
	mov	r0, #1
	bl _a032738
	mov	r0, #1
	bl _a001BB8
	movw	r5, #2500	@ 0x9c4
	mvn	r0, #0
	bl _a0514D4
	add	r4, r4, #1
	add	r0, r4, r4, lsl #5
	cmp	r0, r5
	ble _a02FBE8
	mov	r2, #0
	add	r3, sp, #588	@ 0x24c
	mov	r1, #4
	mov	r0, r2
	bl _a032B14
	add	r3, sp, #588	@ 0x24c
	mov	r2, #0
	mov	r1, #4
	mov	r0, #1
	bl _a032B14
	bl _a032F48
	add	sp, sp, #600	@ 0x258
	pop	{r4, r5, r6, pc}

/* ---- f_02FC34 @ 0x02FC34 (452 B) ---- */
	.section .t02FC34,"ax",%progbits
	.global _f02FC34
_f02FC34:
	ldr	r9, [pc, #856]	@ 0x2ff94
	sub	sp, sp, #8
	ldr	r0, [r9]
	bl _a031DAC
	mov	r0, #5
	bl _a031DAC
	mov	r5, r0
	ldr	r0, [pc, #832]	@ 0x2ff98
	movw	r1, #48059	@ 0xbbbb
	mov	r4, #0
	ldr	r0, [r0]
	cmp	r0, r1
	bne _a02FC84
	bl _a02FB0C
	ldr	r0, [pc, #804]	@ 0x2ff98
	bl _a031994
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	b _a02FC74
	bl _a02F844
	bl _a014260
	cmp	r0, #0
	beq _a02FC9C
	mov	r0, #6
	bl _a032EF4
	mov	r1, #19
	ldr	r3, [pc, #756]	@ 0x2ff9c
	mov	r0, #12
	mov	r2, #0
	strd	r0, [sp]
	mov	r1, r2
	mov	r0, r5
	bl _a034A04
	ldr	fp, [pc, #732]	@ 0x2ffa0
	ldr	r8, [pc, #-1712]	@ 0x2f618
	ldr	r7, [pc, #708]	@ 0x2ff90
	ldr	sl, [pc, #724]	@ 0x2ffa4
	sub	r6, fp, #68	@ 0x44
	add	r5, fp, #960	@ 0x3c0
	bl _a02EBC0
	ldrb	r0, [fp]
	cmp	r0, #3
	beq _a02FCF4
	ldrb	r0, [r6, #3]
	cmp	r0, #0
	beq _a02FD04
	b _a02FD18
	ldrb	r0, [r8, #6]
	cmp	r0, #0
	/* 2FCFC: bleq	0x24448 */
	.word 0x0BFFD1D1
	b _a02FD18
	ldrb	r0, [r7]
	cmp	r0, #122	@ 0x7a
	beq _a02FD18
	bl _a02429C
	bl _a0241F8
	ldrb	r0, [r6, #4]
	cmp	r0, #0
	bne _a02FD3C
	ldrb	r0, [r8, #7]
	cmp	r0, #0
	beq _a02FD38
	bl _a023A08
	b _a02FD3C
	bl _a02348C
	ldrb	r0, [r6, #22]
	cmp	r0, #0
	beq _a02FD50
	sub	r0, r0, #1
	strb	r0, [r6, #22]
	bl _a021E64
	bl _a033FEC
	bl _a021D64
	bl _a021CD4
	bl _a0217A0
	ldrb	r0, [r7]
	cmp	r0, #123	@ 0x7b
	bne _a02FD84
	ldrb	r0, [r7, #1]
	cmp	r0, #0
	beq _a02FD84
	bl _a021C10
	b _a02FD88
	bl _a021874
	bl _a030CDC
	ldr	r0, [pc, #532]	@ 0x2ffa8
	bl _a02195C
	ldr	r0, [r5]
	add	r4, r4, r0
	ldr	r0, [r9]
	bl _a031DAC
	bl swr_page_hook
	mov	r0, r4
	bl _a035C84
	ldr	r0, [pc, #496]	@ 0x2ffa8
	bl _a02195C
	bl _a032F48
	ldr	r0, [pc, #484]	@ 0x2ffa8
	bl _a02195C
	ldr	r4, [r5]
	mvn	r0, #0
	bl _a0514D4
	ldr	r0, [pc, #464]	@ 0x2ffa8
	bl _a02195C
	ldrb	r1, [sl, #859]	@ 0x35b
	ldrb	r0, [sl, #858]	@ 0x35a
	orr	r0, r0, r1, lsl #8
	add	r0, r0, #1
	strb	r0, [sl, #858]	@ 0x35a
	lsr	r0, r0, #8
	strb	r0, [sl, #859]	@ 0x35b
	b _a02FCD4

/* ---- f_02FDF8 @ 0x02FDF8 (456 B) ---- */
	.section .t02FDF8,"ax",%progbits
	.global _f02FDF8
_f02FDF8:
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r0, [pc, #400]	@ 0x2ff94
	sub	sp, sp, #24
	ldr	r0, [r0]
	bl _a031DAC
	mov	r6, r0
	ldr	r0, [pc, #404]	@ 0x2ffac
	ldr	r5, [r0, #220]	@ 0xdc
	cmp	r5, #0
	beq _a02FF70
	ldrh	r1, [r5]
	ldrh	r0, [r5, #2]
	sub	r1, r1, #4
	uxth	r1, r1
	sub	r0, r0, #4
	uxth	r0, r0
	str	r1, [sp]
	ldr	r1, [pc, #364]	@ 0x2ffb0
	str	r0, [sp, #4]
	add	r4, r1, #220	@ 0xdc
	ldrh	r0, [r1, #220]	@ 0xdc
	add	r0, r0, #2
	uxth	r3, r0
	ldrh	r0, [r1, #222]	@ 0xde
	movw	r1, #2081	@ 0x821
	add	r0, r0, #2
	uxth	r2, r0
	mov	r0, r6
	bl _a034B28
	ldrh	r2, [r4]
	mov	r3, r5
	ldrh	r1, [r4, #2]
	mov	r0, r6
	bl _a034DA0
	movw	r8, #25388	@ 0x632c
	mov	r7, #2
	str	r7, [sp]
	str	r8, [sp, #4]
	ldrh	r0, [r5]
	ldrh	r1, [r4, #2]
	sub	r0, r0, #12
	uxth	r3, r0
	ldrh	r0, [r4]
	add	r0, r0, #6
	uxth	r2, r0
	mov	r0, r6
	bl _a034F74
	str	r7, [sp]
	str	r8, [sp, #4]
	ldrh	r0, [r4, #2]
	ldrh	r1, [r5, #2]
	add	r0, r0, r1
	sub	r0, r0, #2
	uxth	r1, r0
	ldrh	r0, [r5]
	sub	r0, r0, #12
	uxth	r3, r0
	ldrh	r0, [r4]
	add	r0, r0, #6
	uxth	r2, r0
	mov	r0, r6
	bl _a034F74
	ldr	r1, [pc, #188]	@ 0x2ffb4
	add	r5, r1, #220	@ 0xdc
	ldrh	r0, [r1, #220]	@ 0xdc
	cmp	r0, #0
	beq _a02FF70
	mov	r1, #0
	ldr	r0, [pc, #168]	@ 0x2ffb8
	str	r1, [sp, #8]
	str	r1, [sp, #12]
	str	r1, [sp, #16]
	str	r1, [sp, #20]
	ldrb	r2, [r0, #55]	@ 0x37
	sub	r0, r0, #256	@ 0x100
	ldr	r1, [r0, #220]	@ 0xdc
	add	r0, sp, #8
	bl _a05405C
	ldr	r1, [pc, #132]	@ 0x2ffbc
	mov	r0, #34	@ 0x22
	strd	r0, [sp]
	add	r0, r1, #3408	@ 0xd50
	add	r1, r1, #3664	@ 0xe50
	ldrh	r0, [r0, #220]	@ 0xdc
	ldrh	r1, [r1, #220]	@ 0xdc
	add	r0, r0, r1
	ldrh	r1, [r5, #2]
	uxth	r3, r0
	ldrh	r0, [r4, #2]
	add	r0, r0, r1
	add	r1, sp, #8
	uxth	r2, r0
	mov	r0, r6
	bl _a0352A4
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, pc}
	addcs	r4, r3, r8, lsr #24
	addcs	r0, r0, r4, lsr #21
	addcs	r0, r0, r8, asr r4
	addcs	r0, r0, r4, asr r4
	andscs	ip, r6, r0, lsr r4
	andeq	fp, fp, r0, lsl #16
	addscs	ip, r5, r2, ror #22
	addcs	r4, r3, ip, lsr #24
	addscs	r6, r4, r4, lsl #22
	/* 2FF9C: @ <UNDEFINED> instruction: 0x2016dcd0 */
	.word 0x2016DCD0
	addcs	r0, r0, r0, asr r4
	addscs	lr, r5, r0, asr #18
	addcs	r0, r0, r0, lsl r8
	addcs	r2, r0, r4, lsl #28
	addcs	r2, r0, r8, asr #17
	addcs	r2, r0, r8, asr #19
	addcs	r2, r0, r8, asr #27
	addcs	r1, r0, r8, ror fp

/* ---- f_02FFC0 @ 0x02FFC0 (224 B) ---- */
	.section .t02FFC0,"ax",%progbits
	.global _f02FFC0
_f02FFC0:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	sub	sp, sp, #12
	mov	r1, #32
	mov	r9, r0
	mov	r0, #54	@ 0x36
	strd	r0, [sp]
	add	r0, r2, #2
	mov	r4, r2
	movw	r1, #19049	@ 0x4a69
	uxth	r3, r0
	add	r0, r5, #2
	uxth	r2, r0
	mov	r0, r9
	bl _a034B28
	add	r6, r5, #1
	movw	r8, #2081	@ 0x821
	mov	r7, #2
	mov	r3, #34	@ 0x22
	uxth	r1, r6
	mov	r2, r4
	mov	r0, r9
	str	r7, [sp]
	str	r8, [sp, #4]
	bl _a034FA8
	add	r0, r4, #56	@ 0x38
	mov	r3, #34	@ 0x22
	uxth	r1, r6
	uxth	r2, r0
	mov	r0, r9
	str	r7, [sp]
	str	r8, [sp, #4]
	bl _a034FA8
	add	r6, r4, #1
	mov	r3, #56	@ 0x38
	mov	r1, r5
	mov	r0, r9
	uxth	r2, r6
	str	r7, [sp]
	str	r8, [sp, #4]
	bl _a034F74
	add	r0, r5, #34	@ 0x22
	mov	r3, #56	@ 0x38
	uxth	r2, r6
	uxth	r1, r0
	mov	r0, r9
	str	r7, [sp]
	str	r8, [sp, #4]
	bl _a034F74
	add	sp, sp, #12
	mov	r2, r4
	mov	r1, r5
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, [pc, #520]	@ 0x302a8
	b _a034DA0

