/*
 * DISPLAY 固件代码区 0x050000-0x05FFFF
 * 每段一个 .tXXXXXX section, 链接时放回原始地址。
 * 分支用绝对符号 _aXXXXXX; 无法由汇编器精确复现的指令用 .word + 注释。
 */
	.syntax unified
	.arm

/* ---- f_050268 @ 0x050268 (288 B) ---- */
	.section .t050268,"ax",%progbits
	.global _f050268
_f050268:
	push	{r4, r5, r6, lr}
	movs	r4, r0
	beq _a050284
	ldr	r0, [pc, #240]	@ 0x5036c
	ldr	r0, [r0, #4]
	cmp	r4, r0
	bls _a050294
	mvn	r0, #17
	ldr	r1, [pc, #224]	@ 0x50370
	str	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #216]	@ 0x50374
	svc	0x00000000
	ldr	r0, [pc, #212]	@ 0x50378
	add	r0, r0, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	beq _a0502C4
	ldrsh	r1, [r0, #4]
	cmp	r1, #0
	addeq	r2, r0, #8
	beq _a0502D4
	b _a050338
	ldr	r0, [pc, #176]	@ 0x5037c
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, pc}
	ldrb	r4, [r2], #1
	cmp	r4, #0
	beq _a0502D4
	cmp	r4, #254	@ 0xfe
	bge _a050338
	ldr	r0, [pc, #144]	@ 0x50380
	add	r0, r0, r4, lsl #2
	ldr	r5, [r0, #-4]
	ldrb	r0, [r5, #5]
	tst	r0, #2
	beq _a05030C
	mov	r1, r4
	mov	r0, r5
	bl _a0529B0
	mov	r0, #16
	mov	r1, r4
	strb	r0, [r5, #5]
	ldrb	r0, [r5, #9]
	cmp	r0, #0
	mov	r0, r5
	beq _a050330
	pop	{r4, r5, r6, lr}
	b _a053400
	pop	{r4, r5, r6, lr}
	b _a05345C
	add	r2, r1, #1
	strh	r2, [r0, #4]
	ldrsh	r2, [r0, #6]
	cmp	r1, r2
	bne _a050360
	strh	r2, [r0, #4]
	ldr	r0, [pc, #36]	@ 0x5037c
	svc	0x00000000
	mvn	r0, #42	@ 0x2a
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #28]	@ 0x50384
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	andscs	r4, r6, r4, asr #10
	/* 50370: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 50374: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #24
	/* 5037C: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	addscs	r6, r4, r4, ror #22
	/* 50384: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_050388 @ 0x050388 (536 B) ---- */
	.section .t050388,"ax",%progbits
	.global _f050388
_f050388:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r5, r0
	ldr	sl, [pc, #468]	@ 0x5056c
	mov	r8, r2
	mov	r6, r1
	beq _a0503B0
	ldr	fp, [pc, #456]	@ 0x50570
	ldr	r0, [fp, #76]	@ 0x4c
	cmp	r5, r0
	bls _a0503B8
	mvn	r0, #17
	b _a0504B8
	ldr	r0, [pc, #436]	@ 0x50574
	svc	0x00000000
	ldr	r0, [pc, #432]	@ 0x50578
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a0503E8
	ldrh	r0, [r4, #22]
	ldr	r1, [pc, #412]	@ 0x5057c
	cmp	r0, #0
	beq _a0503F8
	b _a05045C
	ldr	r0, [pc, #400]	@ 0x50580
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldrb	r7, [r4, #24]
	cmp	r7, #0
	beq _a05045C
	add	r0, r1, r7, lsl #2
	ldr	r4, [r0, #-4]
	ldr	r0, [r4]
	ldr	r0, [r0, #12]
	str	r6, [r0]
	ldrb	r0, [r4, #5]
	tst	r0, #2
	beq _a050430
	mov	r1, r7
	mov	r0, r4
	bl _a0529B0
	mov	r0, #16
	mov	r1, r7
	strb	r0, [r4, #5]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	mov	r0, r4
	beq _a050454
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	b _a053400
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	b _a05345C
	ldrh	r2, [r4, #20]
	cmp	r0, r2
	bne _a05053C
	cmp	r8, #0
	beq _a05052C
	ldr	r0, [pc, #268]	@ 0x50584
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a0504AC
	ldr	r0, [pc, #256]	@ 0x50588
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a0504AC
	ldr	r0, [pc, #244]	@ 0x5058c
	ldrb	r9, [r0]
	ldrb	r0, [fp]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r9, r0
	bne _a0504C0
	ldr	r0, [pc, #204]	@ 0x50580
	svc	0x00000000
	mvn	r0, #24
	str	r0, [sl]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r0, r1, r9, lsl #2
	cmn	r8, #1
	ldr	r7, [r0, #-4]
	moveq	r0, #100	@ 0x64
	beq _a0504E8
	mov	r2, r9
	mov	r1, r7
	mov	r0, r8
	bl _a053374
	mov	r0, #102	@ 0x66
	strb	r0, [r7, #5]
	ldr	r0, [pc, #156]	@ 0x50590
	str	r6, [r0]
	ldr	r0, [pc, #152]	@ 0x50594
	str	r5, [r0]
	add	r0, r4, #26
	ldrb	r1, [r4, #27]
	cmp	r1, #254	@ 0xfe
	bcs _a05051C
	ldr	r1, [pc, #132]	@ 0x50598
	ldrsb	r1, [r1]
	add	r0, r0, r1
	sub	r0, r0, #1
	mov	r2, r9
	mov	r1, r7
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	b _a0534B8
	ldr	r0, [pc, #76]	@ 0x50580
	svc	0x00000000
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [r4, #8]
	str	r6, [r0], #4
	ldrh	r1, [r4, #22]
	add	r1, r1, #1
	strh	r1, [r4, #22]
	ldr	r1, [r4, #16]
	cmp	r0, r1
	ldrcs	r0, [r4, #4]
	str	r0, [r4, #8]
	ldr	r0, [pc, #52]	@ 0x5059c
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* 5056C: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 50574: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #30
	addscs	r6, r4, r4, ror #22
	/* 50580: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 50584: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 50588: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	addcs	r0, r0, ip, lsl #6
	addcs	r0, r0, r0, lsl r3
	addcs	r0, r0, r3, lsl #6
	/* 5059C: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_0505A0 @ 0x0505A0 (352 B) ---- */
	.section .t0505A0,"ax",%progbits
	.global _f0505A0
_f0505A0:
	push	{r4, r5, r6, lr}
	movs	r5, r0
	mov	r4, r1
	beq _a0505C0
	ldr	r0, [pc, #300]	@ 0x506e4
	ldr	r0, [r0, #12]
	cmp	r5, r0
	bls _a0505D0
	mvn	r0, #17
	ldr	r1, [pc, #284]	@ 0x506e8
	str	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #276]	@ 0x506ec
	svc	0x00000000
	ldr	r0, [pc, #272]	@ 0x506f0
	add	r0, r0, r5, lsl #2
	ldr	r2, [r0, #-4]
	cmp	r2, #0
	addne	r0, r2, #7
	beq _a050658
	ldrb	r5, [r0], #1
	cmp	r5, #0
	beq _a0505F0
	cmp	r5, #254	@ 0xfe
	bge _a050670
	ldr	r0, [pc, #232]	@ 0x506f4
	add	r0, r0, r5, lsl #2
	ldr	r6, [r0, #-4]
	ldr	r0, [r6]
	ldr	r0, [r0, #12]
	str	r4, [r0]
	ldrb	r0, [r6, #5]
	tst	r0, #2
	beq _a050634
	mov	r1, r5
	mov	r0, r6
	bl _a0529B0
	mov	r0, #16
	mov	r1, r5
	strb	r0, [r6, #5]
	ldrb	r0, [r6, #9]
	cmp	r0, #0
	mov	r0, r6
	beq _a050668
	pop	{r4, r5, r6, lr}
	b _a053400
	ldr	r0, [pc, #152]	@ 0x506f8
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, pc}
	pop	{r4, r5, r6, lr}
	b _a05345C
	ldrb	r0, [r2, #6]
	cmp	r0, #0
	addne	r0, r0, r2
	ldreq	r0, [r2]
	ldrb	r2, [r2, #4]
	ldreq	r0, [r0, #8]
	cmp	r2, #1
	bls _a0506B8
	ldr	r1, [r4, #4]
	cmp	r2, r1
	cmpge	r1, #1
	addge	r0, r0, r1, lsl #3
	subge	r0, r0, #8
	bge _a0506B8
	ldr	r0, [pc, #72]	@ 0x506f8
	svc	0x00000000
	mvn	r0, #16
	pop	{r4, r5, r6, pc}
	ldr	r1, [r0]
	cmp	r1, #0
	ldrne	r1, [r0, #4]
	strne	r4, [r1]
	streq	r4, [r0]
	str	r4, [r0, #4]
	mov	r0, #0
	str	r0, [r4]
	ldr	r0, [pc, #28]	@ 0x506fc
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	andscs	r4, r6, r4, asr #10
	/* 506E8: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 506EC: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #28
	addscs	r6, r4, r4, ror #22
	/* 506F8: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 506FC: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_050700 @ 0x050700 (272 B) ---- */
	.section .t050700,"ax",%progbits
	.global _f050700
_f050700:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r6, r0
	mov	r8, r1
	mvneq	r0, #40	@ 0x28
	beq _a050760
	ldr	r0, [pc, #216]	@ 0x507f4
	ldr	r0, [r0]
	cmp	r6, r0
	mvnhi	r0, #17
	bhi _a050760
	ldr	r0, [pc, #200]	@ 0x507f8
	svc	0x00000000
	ldr	r0, [pc, #196]	@ 0x507fc
	add	r0, r0, r6, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a05076C
	ldrb	r0, [r4, #5]
	cmp	r0, #0
	beq _a05077C
	ldr	r0, [pc, #168]	@ 0x50800
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r1, [pc, #156]	@ 0x50804
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r0, [pc, #140]	@ 0x50800
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, pc}
	ldrd	r0, [r4, #20]
	ldr	r2, [r1, #16]
	ldr	r7, [r1, #8]
	add	r0, r0, r2
	sub	r5, r0, #72	@ 0x48
	tst	r7, #1
	str	r0, [r0, #-24]	@ 0xffffffe8
	str	r8, [r0, #-72]	@ 0xffffffb8
	ldr	r0, [pc, #100]	@ 0x50808
	ldr	r0, [r0]
	orrne	r0, r0, #32
	str	r0, [r5, #60]	@ 0x3c
	bl _a0557A0
	ldr	r1, [r5, #60]	@ 0x3c
	orr	r0, r0, r1
	mov	r1, r6
	str	r0, [r5, #60]	@ 0x3c
	ldr	r0, [pc, #68]	@ 0x5080c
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
	andscs	r4, r6, r4, asr #10
	/* 507F8: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r4, ror #22
	/* 50800: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 50804: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 50808: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208002D0
	andscs	pc, r4, ip, ror #18

/* ---- f_050810 @ 0x050810 (368 B) ---- */
	.section .t050810,"ax",%progbits
	.global _f050810
_f050810:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r6, [pc, #312]	@ 0x50958
	ldrb	r1, [r6]
	ldr	r0, [pc, #308]	@ 0x5095c
	ldr	r5, [pc, #308]	@ 0x50960
	cmp	r1, #0
	bne _a050858
	ldr	r1, [pc, #300]	@ 0x50964
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a050858
	ldrb	r2, [r0]
	ldrb	r1, [r5]
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	cmp	r1, r2
	bne _a050864
	cmp	r4, #0
	mvneq	r0, #24
	beq _a0508D4
	ldr	r0, [r0]
	cmp	r0, r4
	mvncc	r0, #17
	bcc _a0508D4
	cmp	r4, #0
	ldr	r0, [pc, #232]	@ 0x50968
	ldrbeq	r4, [r5]
	svc	0x00000000
	ldr	r0, [pc, #224]	@ 0x5096c
	add	r0, r0, r4, lsl #2
	ldr	r0, [r0, #-4]
	cmp	r0, #0
	beq _a0508E0
	ldrb	r1, [r0, #5]
	cmp	r1, #0
	beq _a050948
	ldrb	r2, [r0, #9]
	add	r2, r2, #1
	sxtb	r2, r2
	cmp	r2, #0
	strb	r2, [r0, #9]
	beq _a050930
	cmp	r2, #1
	cmpeq	r1, #16
	beq _a0508F0
	ldr	r0, [pc, #160]	@ 0x50970
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	ldr	r1, [pc, #152]	@ 0x50974
	str	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #144]	@ 0x50978
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, pc}
	ldrb	r1, [r5]
	and	r2, r4, #255	@ 0xff
	cmp	r1, r2
	bne _a050918
	ldrb	r1, [r6]
	cmp	r1, #0
	beq _a050924
	mov	r1, #1
	ldr	r2, [pc, #100]	@ 0x5097c
	strb	r1, [r2]
	mov	r1, r4
	pop	{r4, r5, r6, lr}
	b _a053400
	mov	r1, r4
	pop	{r4, r5, r6, lr}
	b _a0534A4
	mov	r1, #255	@ 0xff
	strb	r1, [r0, #9]
	ldr	r0, [pc, #56]	@ 0x50978
	svc	0x00000000
	mvn	r0, #42	@ 0x2a
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #40]	@ 0x50978
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, pc}
	/* 50958: strdcs	r0, [r0], lr */
	.word 0x208002FE
	andscs	r4, r6, r4, asr #10
	addscs	r7, r4, ip, asr #2
	/* 50964: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	/* 50968: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r4, ror #22
	/* 50970: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 50974: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 50978: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 5097C: strdcs	r0, [r0], sp */
	.word 0x208002FD

/* ---- f_050980 @ 0x050980 (408 B) ---- */
	.section .t050980,"ax",%progbits
	.global _f050980
_f050980:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	movs	r5, r0
	ldr	r6, [pc, #340]	@ 0x50ae4
	mov	r7, r2
	mov	r8, r1
	beq _a0509A8
	ldr	sl, [pc, #328]	@ 0x50ae8
	ldr	r0, [sl, #28]
	cmp	r5, r0
	bls _a0509B0
	mvn	r0, #17
	b _a050A5C
	ldr	r0, [pc, #308]	@ 0x50aec
	svc	0x00000000
	ldr	r0, [pc, #304]	@ 0x50af0
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a0509FC
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq _a050A0C
	str	r0, [r8]
	ldr	r0, [r0]
	str	r0, [r4, #4]
	ldrh	r0, [r4, #16]
	sub	r0, r0, #1
	strh	r0, [r4, #16]
	ldr	r0, [pc, #252]	@ 0x50af4
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #244]	@ 0x50af8
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	cmp	r7, #0
	beq _a050AD4
	ldr	r0, [pc, #224]	@ 0x50afc
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a050A50
	ldr	r0, [pc, #212]	@ 0x50b00
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a050A50
	ldr	r0, [pc, #200]	@ 0x50b04
	ldrb	r9, [r0]
	ldrb	r0, [sl]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r9, r0
	bne _a050A64
	ldr	r0, [pc, #160]	@ 0x50af8
	svc	0x00000000
	mvn	r0, #24
	str	r0, [r6]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #156]	@ 0x50b08
	cmn	r7, #1
	add	r0, r0, r9, lsl #2
	ldr	r6, [r0, #-4]
	moveq	r0, #208	@ 0xd0
	beq _a050A90
	mov	r2, r9
	mov	r1, r6
	mov	r0, r7
	bl _a053374
	mov	r0, #210	@ 0xd2
	strb	r0, [r6, #5]
	ldr	r0, [pc, #112]	@ 0x50b0c
	str	r8, [r0]
	ldr	r0, [pc, #108]	@ 0x50b10
	str	r5, [r0]
	add	r0, r4, #18
	ldrb	r1, [r4, #19]
	cmp	r1, #254	@ 0xfe
	bcs _a050AC4
	ldr	r1, [pc, #88]	@ 0x50b14
	ldrsb	r1, [r1]
	add	r0, r0, r1
	sub	r0, r0, #1
	mov	r2, r9
	mov	r1, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a0534B8
	ldr	r0, [pc, #28]	@ 0x50af8
	svc	0x00000000
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	/* 50AE4: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 50AEC: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #29
	/* 50AF4: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 50AF8: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 50AFC: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 50B00: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, ip, lsl #6
	addcs	r0, r0, r0, lsl r3
	addcs	r0, r0, r3, lsl #6

/* ---- f_050B18 @ 0x050B18 (556 B) ---- */
	.section .t050B18,"ax",%progbits
	.global _f050B18
_f050B18:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r7, r0
	mov	sl, r1
	beq _a050B38
	ldr	r0, [pc, #480]	@ 0x50d10
	ldr	r1, [r0, #80]	@ 0x50
	cmp	r7, r1
	bls _a050B40
	mvn	r0, #17
	b _a050B80
	ldr	r1, [pc, #460]	@ 0x50d14
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a050B7C
	ldr	r1, [pc, #448]	@ 0x50d18
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a050B7C
	ldrb	r0, [r0]
	ldr	fp, [pc, #432]	@ 0x50d1c
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	ldrb	r1, [fp]
	cmp	r1, r0
	bne _a050B8C
	mvn	r0, #24
	ldr	r1, [pc, #408]	@ 0x50d20
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #400]	@ 0x50d24
	svc	0x00000000
	ldr	r0, [pc, #396]	@ 0x50d28
	add	r0, r0, r7, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a050BC4
	ldrb	r0, [r4, #10]
	ldrb	r9, [fp]
	cmp	r0, r9
	bne _a050BD4
	ldr	r0, [pc, #364]	@ 0x50d2c
	svc	0x00000000
	b _a050C04
	ldr	r0, [pc, #352]	@ 0x50d2c
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r1, [pc, #340]	@ 0x50d30
	ldr	r8, [r4, #4]
	add	r1, r1, r9, lsl #2
	ldrsb	r6, [r4, #11]
	cmp	r8, #3
	ldr	r5, [r1, #-4]
	bne _a050C0C
	ldrsb	r1, [r5, #39]	@ 0x27
	cmp	r1, r6
	bge _a050C0C
	ldr	r0, [pc, #296]	@ 0x50d2c
	svc	0x00000000
	mvn	r0, #27
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	cmp	r0, #0
	beq _a050C80
	cmp	sl, #0
	beq _a050CF4
	cmn	sl, #1
	moveq	r0, #148	@ 0x94
	beq _a050C3C
	mov	r2, r9
	mov	r1, r5
	mov	r0, sl
	bl _a053374
	mov	r0, #150	@ 0x96
	strb	r0, [r5, #5]
	ldr	r0, [pc, #236]	@ 0x50d34
	str	r7, [r0]
	add	r0, r4, #12
	ldrb	r1, [r4, #13]
	ldr	r7, [pc, #224]	@ 0x50d38
	cmp	r1, #254	@ 0xfe
	bcs _a050C68
	ldrsb	r1, [r7]
	add	r0, r0, r1
	sub	r0, r0, #1
	mov	r2, r9
	mov	r1, r5
	bl _a052914
	cmp	r8, #2
	bne _a050CE8
	b _a050CCC
	strb	r9, [r4, #10]
	cmp	r8, #2
	ldrh	r0, [r5, #36]	@ 0x24
	strh	r7, [r5, #36]	@ 0x24
	strh	r0, [r4, #8]
	ldrbeq	r0, [r5, #4]
	strbeq	r0, [r4, #11]
	beq _a050D04
	cmp	r8, #3
	bne _a050D04
	ldrsb	r0, [r5, #4]
	cmp	r0, r6
	ble _a050D04
	add	r0, fp, r6
	mov	r2, r9
	mov	r1, r5
	strb	r6, [r5, #4]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	b _a0534B8
	ldrsb	r0, [r7]
	cmp	r6, r0
	ble _a050CE8
	ldrb	r0, [r7]
	strb	r0, [r4, #11]
	ldrb	r0, [r4, #10]
	bl _a052E04
	ldr	r0, [pc, #76]	@ 0x50d3c
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #48]	@ 0x50d2c
	svc	0x00000000
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #52]	@ 0x50d40
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	andscs	r4, r6, r4, asr #10
	/* 50D14: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 50D18: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	/* 50D20: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 50D24: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, lsl #31
	/* 50D2C: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, r0, lsl r3
	addcs	r0, r0, r3, lsl #6
	/* 50D3C: @ <UNDEFINED> instruction: 0x201555d8 */
	.word 0x201555D8
	/* 50D40: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_050D44 @ 0x050D44 (584 B) ---- */
	.section .t050D44,"ax",%progbits
	.global _f050D44
_f050D44:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	movs	r6, r0
	ldr	r9, [pc, #520]	@ 0x50f5c
	mov	r8, r2
	mov	r7, r1
	beq _a050D6C
	ldr	sl, [pc, #508]	@ 0x50f60
	ldr	r0, [sl, #76]	@ 0x4c
	cmp	r6, r0
	bls _a050D74
	mvn	r0, #17
	b _a050EC8
	ldr	r0, [pc, #488]	@ 0x50f64
	svc	0x00000000
	ldr	r0, [pc, #484]	@ 0x50f68
	add	r0, r0, r6, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a050E54
	ldrh	r0, [r4, #22]
	ldr	r1, [pc, #464]	@ 0x50f6c
	cmp	r0, #0
	addeq	r0, r4, #26
	beq _a050E64
	ldr	r0, [r4, #12]
	ldr	r2, [r0], #4
	str	r2, [r7]
	ldrh	r2, [r4, #22]
	sub	r2, r2, #1
	strh	r2, [r4, #22]
	ldr	r2, [r4, #16]
	cmp	r0, r2
	ldrcs	r0, [r4, #4]
	str	r0, [r4, #12]
	add	r0, r4, #26
	ldrb	r5, [r0], #1
	cmp	r5, #0
	beq _a050DD0
	cmp	r5, #254	@ 0xfe
	bge _a050F50
	add	r0, r1, r5, lsl #2
	ldr	r6, [r0, #-4]
	ldr	r0, [r4, #8]
	ldr	r1, [r6]
	ldr	r1, [r1, #12]
	str	r1, [r0], #4
	ldrh	r1, [r4, #22]
	add	r1, r1, #1
	strh	r1, [r4, #22]
	ldr	r1, [r4, #16]
	cmp	r0, r1
	ldrcs	r0, [r4, #4]
	str	r0, [r4, #8]
	ldrb	r0, [r6, #5]
	tst	r0, #2
	beq _a050E30
	mov	r1, r5
	mov	r0, r6
	bl _a0529B0
	mov	r0, #16
	mov	r1, r5
	strb	r0, [r6, #5]
	ldrb	r0, [r6, #9]
	cmp	r0, #0
	mov	r0, r6
	beq _a050F48
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a053400
	ldr	r0, [pc, #276]	@ 0x50f70
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldrb	r5, [r0], #1
	cmp	r5, #0
	beq _a050E64
	cmp	r5, #254	@ 0xfe
	blt _a050F30
	cmp	r8, #0
	beq _a050F20
	ldr	r0, [pc, #236]	@ 0x50f74
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a050EBC
	ldr	r0, [pc, #224]	@ 0x50f78
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a050EBC
	ldr	r0, [pc, #212]	@ 0x50f7c
	ldrb	r5, [r0]
	ldrb	r0, [sl]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r5, r0
	bne _a050ED0
	ldr	r0, [pc, #172]	@ 0x50f70
	svc	0x00000000
	mvn	r0, #24
	str	r0, [r9]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r0, r1, r5, lsl #2
	cmn	r8, #1
	ldr	r9, [r0, #-4]
	moveq	r0, #180	@ 0xb4
	beq _a050EF8
	mov	r2, r5
	mov	r1, r9
	mov	r0, r8
	bl _a053374
	mov	r0, #182	@ 0xb6
	mov	r2, r5
	strb	r0, [r9, #5]
	mov	r1, r9
	ldr	r0, [pc, #116]	@ 0x50f80
	str	r7, [r0]
	ldr	r0, [pc, #112]	@ 0x50f84
	str	r6, [r0]
	add	r0, r4, #24
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a0534B8
	ldr	r0, [pc, #72]	@ 0x50f70
	svc	0x00000000
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r0, r1, r5, lsl #2
	ldr	r6, [r0, #-4]
	ldr	r0, [r6]
	ldr	r0, [r0, #12]
	str	r0, [r7]
	b _a050E18
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a05345C
	ldr	r0, [pc, #48]	@ 0x50f88
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	/* 50F5C: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 50F64: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #30
	addscs	r6, r4, r4, ror #22
	/* 50F70: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 50F74: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 50F78: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	addcs	r0, r0, ip, lsl #6
	addcs	r0, r0, r0, lsl r3
	/* 50F88: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_050F8C @ 0x050F8C (248 B) ---- */
	.section .t050F8C,"ax",%progbits
	.global _f050F8C
_f050F8C:
	push	{r4, r5, r6}
	ldrh	ip, [r0, #16]
	ldrh	r2, [r0, #10]
	ldr	r3, [r0, #4]
	cmp	ip, #1
	beq _a051050
	ldrh	r6, [r0, #14]
	ldrb	ip, [r3, r2]
	add	r2, r2, #1
	bfi	r4, ip, #0, #8
	ldrh	ip, [r0, #12]
	cmp	ip, r2
	moveq	r2, #0
	ldrb	r5, [r3, r2]
	add	r2, r2, #1
	cmp	ip, r2
	moveq	r2, #0
	bfi	r4, r5, #8, #8
	uxth	r5, r4
	add	r6, r6, r5
	add	r6, r6, #2
	strh	r6, [r0, #14]
	add	r6, r5, r2
	cmp	r6, ip
	bcc _a051018
	add	r3, r3, r2
	subs	r2, ip, r2
	sub	ip, r5, r2
	uxth	r4, ip
	beq _a051014
	ldrb	ip, [r3], #1
	subs	r2, r2, #1
	strb	ip, [r1], #1
	bne _a051004
	mov	r2, #0
	ldr	r3, [r0, #4]
	add	ip, r3, r2
	lsl	r3, r4, #16
	lsrs	r3, r3, #16
	add	r2, r2, r3
	strh	r2, [r0, #10]
	beq _a051044
	ldrb	r0, [ip], #1
	subs	r3, r3, #1
	strb	r0, [r1], #1
	bne _a051034
	mov	r0, r5
	pop	{r4, r5, r6}
	bx	lr
	ldrb	r3, [r3, r2]
	strb	r3, [r1]
	ldrh	r1, [r0, #14]
	add	r1, r1, #1
	strh	r1, [r0, #14]
	add	r1, r2, #1
	ldrh	r2, [r0, #12]
	cmp	r1, r2
	moveq	r1, #0
	strh	r1, [r0, #10]
	mov	r0, #1
	pop	{r4, r5, r6}
	bx	lr

/* ---- f_051084 @ 0x051084 (652 B) ---- */
	.section .t051084,"ax",%progbits
	.global _f051084
_f051084:
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movs	r6, r0
	ldr	r9, [pc, #584]	@ 0x512dc
	mov	r7, r2
	beq _a0510A8
	ldr	sl, [pc, #576]	@ 0x512e0
	ldr	r0, [sl, #16]
	cmp	r6, r0
	bls _a0510B8
	mvn	r0, #17
	str	r0, [r9]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #548]	@ 0x512e4
	svc	0x00000000
	ldr	r0, [pc, #544]	@ 0x512e8
	add	r0, r0, r6, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a05117C
	ldrh	r0, [r4, #12]
	ldrh	r1, [r4, #14]
	cmp	r0, r1
	addeq	r0, r4, #19
	bne _a05129C
	ldrb	r5, [r0], #1
	cmp	r5, #0
	beq _a0510E8
	cmp	r5, #254	@ 0xfe
	ldr	r0, [pc, #492]	@ 0x512ec
	ldr	fp, [pc, #492]	@ 0x512f0
	ldr	r8, [pc, #492]	@ 0x512f4
	bcs _a0511BC
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	ldr	r0, [r4]
	ldr	r7, [r0, #8]
	cmp	r7, #0
	beq _a051130
	ldr	r1, [r0, #12]
	ldr	r0, [sp, #4]
	mov	r2, r7
	bl _a0534CC
	ldrb	r0, [r4, #5]
	tst	r0, #2
	beq _a051148
	mov	r1, r5
	mov	r0, r4
	bl _a0529B0
	mov	r0, #16
	strb	r0, [r4, #5]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	beq _a051190
	mov	r1, r5
	mov	r0, r4
	bl _a0528C8
	ldr	r0, [pc, #392]	@ 0x512f8
	svc	0x00000000
	add	sp, sp, #12
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [pc, #372]	@ 0x512f8
	svc	0x00000000
	add	sp, sp, #12
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrsb	r6, [r4, #4]
	mov	r2, r5
	mov	r1, r4
	add	r0, r8, r6
	bl _a052914
	ldrsb	r0, [fp]
	cmp	r6, r0
	bge _a051168
	ldr	r0, [pc, #324]	@ 0x512fc
	svc	0x00000000
	b _a051170
	cmp	r7, #0
	beq _a051288
	ldr	r1, [pc, #308]	@ 0x51300
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a0511FC
	ldr	r1, [pc, #296]	@ 0x51304
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a0511FC
	ldrb	r1, [sl]
	ldrb	r5, [r8]
	add	r1, r1, #1
	and	r1, r1, #255	@ 0xff
	cmp	r5, r1
	bne _a051214
	ldr	r0, [pc, #244]	@ 0x512f8
	svc	0x00000000
	mvn	r0, #24
	str	r0, [r9]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, r0, r5, lsl #2
	cmn	r7, #1
	ldr	r8, [r0, #-4]
	moveq	r0, #176	@ 0xb0
	beq _a05123C
	mov	r2, r5
	mov	r1, r8
	mov	r0, r7
	bl _a053374
	mov	r0, #178	@ 0xb2
	ldr	r1, [pc, #196]	@ 0x51308
	strb	r0, [r8, #5]
	ldr	r0, [sp, #4]
	str	r0, [r1]
	ldr	r0, [pc, #184]	@ 0x5130c
	str	r6, [r0]
	ldrb	r0, [r4, #18]
	add	r0, r0, r4
	ldrb	r1, [r0, #1]
	cmp	r1, #254	@ 0xfe
	bcs _a051274
	ldrsb	r1, [fp]
	add	r0, r0, r1
	sub	r0, r0, #1
	add	sp, sp, #12
	mov	r2, r5
	mov	r1, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a0534B8
	ldr	r0, [pc, #104]	@ 0x512f8
	svc	0x00000000
	add	sp, sp, #12
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r1, [sp, #4]
	mov	r0, r4
	bl _a050F8C
	mov	r4, r0
	mov	r0, r6
	bl _a052CC8
	cmp	r0, #0
	beq _a0512C8
	ldr	r0, [pc, #56]	@ 0x512fc
	svc	0x00000000
	b _a0512D0
	ldr	r0, [pc, #40]	@ 0x512f8
	svc	0x00000000
	add	sp, sp, #12
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 512DC: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 512E4: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, lsl #29
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, r3, lsl #6
	addscs	r7, r4, ip, asr #2
	/* 512F8: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	andscs	r5, r5, r4, asr #8
	/* 51300: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 51304: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addcs	r0, r0, ip, lsl #6
	addcs	r0, r0, r0, lsl r3

/* ---- f_051310 @ 0x051310 (452 B) ---- */
	.section .t051310,"ax",%progbits
	.global _f051310
_f051310:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	movs	r5, r0
	ldr	r8, [pc, #384]	@ 0x514a0
	mov	r6, r2
	mov	r7, r1
	beq _a051338
	ldr	r9, [pc, #372]	@ 0x514a4
	ldr	r0, [r9, #12]
	cmp	r5, r0
	bls _a051340
	mvn	r0, #17
	b _a051418
	ldr	r0, [pc, #352]	@ 0x514a8
	svc	0x00000000
	ldr	r0, [pc, #348]	@ 0x514ac
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a0513A8
	ldrb	r0, [r4, #6]
	ldrb	r1, [r4, #4]
	mov	r3, #0
	cmp	r0, #0
	ldreq	r0, [r4]
	ldreq	r0, [r0, #8]
	addne	r0, r0, r4
	cmp	r1, #0
	ble _a0513C8
	ldr	r2, [r0]
	cmp	r2, #0
	beq _a0513B8
	mov	r1, r2
	ldr	r2, [r2]
	str	r2, [r0]
	ldr	r0, [pc, #272]	@ 0x514b0
	str	r1, [r7]
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #260]	@ 0x514b4
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r3, r3, #1
	add	r0, r0, #8
	cmp	r1, r3
	bgt _a051380
	cmp	r6, #0
	beq _a051490
	ldr	r0, [pc, #224]	@ 0x514b8
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a05140C
	ldr	r0, [pc, #212]	@ 0x514bc
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a05140C
	ldr	r0, [pc, #200]	@ 0x514c0
	ldrb	sl, [r0]
	ldrb	r0, [r9]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	sl, r0
	bne _a051420
	ldr	r0, [pc, #160]	@ 0x514b4
	svc	0x00000000
	mvn	r0, #24
	str	r0, [r8]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #156]	@ 0x514c4
	cmn	r6, #1
	add	r0, r0, sl, lsl #2
	ldr	r8, [r0, #-4]
	moveq	r0, #160	@ 0xa0
	beq _a05144C
	mov	r2, sl
	mov	r1, r8
	mov	r0, r6
	bl _a053374
	mov	r0, #162	@ 0xa2
	strb	r0, [r8, #5]
	ldr	r0, [pc, #112]	@ 0x514c8
	str	r7, [r0]
	ldr	r0, [pc, #108]	@ 0x514cc
	str	r5, [r0]
	add	r0, r4, #7
	ldrb	r1, [r4, #8]
	cmp	r1, #254	@ 0xfe
	bcs _a051480
	ldr	r1, [pc, #88]	@ 0x514d0
	ldrsb	r1, [r1]
	add	r0, r0, r1
	sub	r0, r0, #1
	mov	r2, sl
	mov	r1, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a0534B8
	ldr	r0, [pc, #28]	@ 0x514b4
	svc	0x00000000
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	/* 514A0: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 514A8: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #28
	/* 514B0: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 514B4: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 514B8: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 514BC: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, ip, lsl #6
	addcs	r0, r0, r0, lsl r3
	addcs	r0, r0, r3, lsl #6

/* ---- f_0514D4 @ 0x0514D4 (252 B) ---- */
	.section .t0514D4,"ax",%progbits
	.global _f0514D4
_f0514D4:
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldr	r0, [pc, #200]	@ 0x515ac
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a05151C
	ldr	r0, [pc, #188]	@ 0x515b0
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a05151C
	ldr	r0, [pc, #176]	@ 0x515b4
	ldrb	r5, [r0]
	ldr	r0, [pc, #172]	@ 0x515b8
	ldrb	r0, [r0]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r5, r0
	bne _a05152C
	mvn	r0, #24
	ldr	r1, [pc, #148]	@ 0x515bc
	str	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #140]	@ 0x515c0
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	ldr	r0, [pc, #132]	@ 0x515c4
	svc	0x00000000
	ldrsb	r0, [r4, #8]
	cmp	r0, #0
	beq _a051560
	sub	r0, r0, #1
	strb	r0, [r4, #8]
	ldr	r0, [pc, #108]	@ 0x515c8
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	cmp	r6, #0
	beq _a05159C
	cmn	r6, #1
	moveq	r0, #32
	beq _a051588
	mov	r2, r5
	mov	r1, r4
	mov	r0, r6
	bl _a053374
	mov	r0, #34	@ 0x22
	mov	r1, r5
	strb	r0, [r4, #5]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a0534A4
	ldr	r0, [pc, #40]	@ 0x515cc
	svc	0x00000000
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, pc}
	/* 515AC: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 515B0: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 515BC: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	addscs	r6, r4, r4, ror #22
	/* 515C4: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	/* 515C8: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 515CC: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_0515D0 @ 0x0515D0 (660 B) ---- */
	.section .t0515D0,"ax",%progbits
	.global _f0515D0
_f0515D0:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r6, r0
	ldr	r8, [pc, #588]	@ 0x5182c
	mov	r7, r3
	mov	r5, r2
	beq _a0515F8
	ldr	r9, [pc, #576]	@ 0x51830
	ldr	r0, [r9, #16]
	cmp	r6, r0
	bls _a051608
	mvn	r0, #17
	str	r0, [r8]
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #548]	@ 0x51834
	svc	0x00000000
	ldr	r0, [pc, #544]	@ 0x51838
	add	r0, r0, r6, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a05164C
	ldrh	r0, [r4, #16]
	cmp	r0, r5
	ldrbcs	r0, [r4, #18]
	addcs	r0, r0, r4
	bcs _a051660
	ldr	r0, [pc, #508]	@ 0x5183c
	svc	0x00000000
	add	sp, sp, #16
	mvn	r0, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #488]	@ 0x5183c
	svc	0x00000000
	add	sp, sp, #16
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldrb	fp, [r0], #1
	cmp	fp, #0
	beq _a051660
	cmp	fp, #254	@ 0xfe
	ldr	sl, [pc, #456]	@ 0x51840
	bge _a0516F0
	cmp	r5, #0
	add	r0, sl, fp, lsl #2
	ldr	r4, [r0, #-4]
	beq _a05169C
	ldr	r1, [sp, #4]
	mov	r2, r5
	ldr	r0, [r4]
	ldr	r0, [r0, #12]
	bl _a0534CC
	ldr	r0, [r4]
	str	r5, [r0]
	ldrb	r0, [r4, #5]
	tst	r0, #2
	beq _a0516BC
	mov	r1, fp
	mov	r0, r4
	bl _a0529B0
	mov	r0, #16
	mov	r1, fp
	strb	r0, [r4, #5]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	mov	r0, r4
	beq _a0516E4
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	b _a053400
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	b _a05345C
	cmp	r5, #0
	addne	r0, r4, #19
	beq _a051740
	ldrb	r1, [r0]
	cmp	r1, #0
	addeq	r0, r0, #1
	beq _a0516FC
	and	r0, r1, #255	@ 0xff
	cmp	r0, #254	@ 0xfe
	bcc _a051740
	ldr	r1, [sp, #4]
	mov	r2, r5
	mov	r0, r4
	bl _a052BB0
	cmp	r0, #0
	beq _a051740
	ldr	r0, [pc, #268]	@ 0x51844
	svc	0x00000000
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	cmp	r7, #0
	beq _a051818
	ldr	r0, [pc, #248]	@ 0x51848
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a051784
	ldr	r0, [pc, #236]	@ 0x5184c
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a051784
	ldr	r0, [pc, #224]	@ 0x51850
	ldrb	fp, [r0]
	ldrb	r0, [r9]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	fp, r0
	bne _a05179C
	ldr	r0, [pc, #176]	@ 0x5183c
	svc	0x00000000
	mvn	r0, #24
	str	r0, [r8]
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r0, sl, fp, lsl #2
	cmn	r7, #1
	ldr	r8, [r0, #-4]
	moveq	r0, #96	@ 0x60
	beq _a0517C4
	mov	r2, fp
	mov	r1, r8
	mov	r0, r7
	bl _a053374
	mov	r0, #98	@ 0x62
	ldr	r1, [pc, #136]	@ 0x51854
	strb	r0, [r8, #5]
	ldr	r0, [sp, #4]
	str	r0, [r1]
	ldr	r0, [pc, #124]	@ 0x51858
	str	r5, [r0]
	ldr	r0, [pc, #120]	@ 0x5185c
	str	r6, [r0]
	add	r0, r4, #19
	ldrb	r1, [r4, #20]
	cmp	r1, #254	@ 0xfe
	bcs _a051804
	ldr	r1, [pc, #100]	@ 0x51860
	ldrsb	r1, [r1]
	add	r0, r0, r1
	sub	r0, r0, #1
	add	sp, sp, #16
	mov	r2, fp
	mov	r1, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	b _a0534B8
	ldr	r0, [pc, #28]	@ 0x5183c
	svc	0x00000000
	add	sp, sp, #16
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* 5182C: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 51834: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, lsl #29
	/* 5183C: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	addscs	r6, r4, r4, ror #22
	/* 51844: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 51848: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 5184C: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	addcs	r0, r0, ip, lsl #6
	addcs	r0, r0, r8, lsl #6
	addcs	r0, r0, r0, lsl r3
	addcs	r0, r0, r3, lsl #6

/* ---- f_051864 @ 0x051864 (552 B) ---- */
	.section .t051864,"ax",%progbits
	.global _f051864
_f051864:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	movs	r7, r0
	ldr	fp, [pc, #480]	@ 0x51a54
	mov	r9, r3
	ldr	r8, [sp, #40]	@ 0x28
	mov	r5, r2
	mov	r6, r1
	beq _a051894
	ldr	sl, [pc, #460]	@ 0x51a58
	ldr	r0, [sl, #8]
	cmp	r7, r0
	bls _a05189C
	mvn	r0, #17
	b _a0518B8
	cmp	r6, #0
	beq _a0518B4
	bics	r0, r5, #5
	bne _a0518B4
	cmn	r8, #2
	bge _a0518C0
	mvn	r0, #16
	str	r0, [fp]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #404]	@ 0x51a5c
	svc	0x00000000
	ldr	r0, [pc, #400]	@ 0x51a60
	add	r0, r0, r7, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a0518EC
	ldrsb	r1, [r4, #8]
	tst	r1, #2
	beq _a0518FC
	b _a051918
	ldr	r0, [pc, #368]	@ 0x51a64
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	beq _a051918
	ldr	r0, [pc, #340]	@ 0x51a64
	svc	0x00000000
	mvn	r0, #27
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [r4, #4]
	tst	r5, #1
	beq _a051950
	tst	r0, r6
	beq _a051958
	tst	r5, #4
	str	r0, [r9]
	ldrbeq	r0, [r4, #8]
	tsteq	r0, #4
	movne	r0, #0
	strne	r0, [r4, #4]
	ldr	r0, [pc, #284]	@ 0x51a68
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	bics	r2, r6, r0
	beq _a05192C
	cmp	r8, #0
	beq _a051A44
	ldr	r0, [pc, #260]	@ 0x51a6c
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a05199C
	ldr	r0, [pc, #248]	@ 0x51a70
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a05199C
	ldrb	r2, [sl]
	ldr	r0, [pc, #232]	@ 0x51a74
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	ldrb	r0, [r0]
	cmp	r0, r2
	bne _a0519B0
	ldr	r0, [pc, #192]	@ 0x51a64
	svc	0x00000000
	mvn	r0, #24
	str	r0, [fp]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r2, [pc, #192]	@ 0x51a78
	mov	sl, r0
	cmn	r8, #1
	add	r0, r2, sl, lsl #2
	ldr	fp, [r0, #-4]
	beq _a0519EC
	mov	r2, sl
	mov	r0, r8
	mov	r1, fp
	bl _a053374
	ldrb	r0, [r4, #8]
	and	r0, r0, #4
	orr	r0, r0, r5
	orr	r0, r0, #82	@ 0x52
	b _a0519F8
	and	r0, r1, #4
	orr	r0, r0, r5
	orr	r0, r0, #80	@ 0x50
	strb	r0, [fp, #5]
	ldr	r0, [pc, #120]	@ 0x51a7c
	str	r6, [r0]
	ldr	r0, [pc, #116]	@ 0x51a80
	str	r9, [r0]
	ldr	r0, [pc, #112]	@ 0x51a84
	str	r7, [r0]
	add	r0, r4, #9
	ldrb	r1, [r4, #10]
	cmp	r1, #254	@ 0xfe
	bcs _a051A34
	ldr	r1, [pc, #92]	@ 0x51a88
	ldrsb	r1, [r1]
	add	r0, r0, r1
	sub	r0, r0, #1
	mov	r2, sl
	mov	r1, fp
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	b _a0534B8
	ldr	r0, [pc, #24]	@ 0x51a64
	svc	0x00000000
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	/* 51A54: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 51A5C: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #26
	/* 51A64: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 51A68: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 51A6C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 51A70: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, r8, lsl #6
	addcs	r0, r0, ip, lsl #6
	addcs	r0, r0, r0, lsl r3
	addcs	r0, r0, r3, lsl #6

/* ---- f_051A8C @ 0x051A8C (376 B) ---- */
	.section .t051A8C,"ax",%progbits
	.global _f051A8C
_f051A8C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	movs	r5, r0
	ldr	r6, [pc, #312]	@ 0x51bd4
	mov	r8, r1
	beq _a051AB0
	ldr	r9, [pc, #304]	@ 0x51bd8
	ldr	r0, [r9, #4]
	cmp	r5, r0
	bls _a051AB8
	mvn	r0, #17
	b _a051B54
	ldr	r0, [pc, #284]	@ 0x51bdc
	svc	0x00000000
	ldr	r0, [pc, #280]	@ 0x51be0
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a051AF4
	ldrsh	r0, [r4, #4]
	cmp	r0, #0
	beq _a051B04
	sub	r0, r0, #1
	strh	r0, [r4, #4]
	ldr	r0, [pc, #244]	@ 0x51be4
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #236]	@ 0x51be8
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	cmp	r8, #0
	beq _a051BC4
	ldr	r0, [pc, #216]	@ 0x51bec
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a051B48
	ldr	r0, [pc, #204]	@ 0x51bf0
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a051B48
	ldr	r0, [pc, #192]	@ 0x51bf4
	ldrb	r7, [r0]
	ldrb	r0, [r9]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	cmp	r7, r0
	bne _a051B5C
	ldr	r0, [pc, #152]	@ 0x51be8
	svc	0x00000000
	mvn	r0, #24
	str	r0, [r6]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #148]	@ 0x51bf8
	cmn	r8, #1
	add	r0, r0, r7, lsl #2
	ldr	r6, [r0, #-4]
	moveq	r0, #144	@ 0x90
	beq _a051B88
	mov	r2, r7
	mov	r1, r6
	mov	r0, r8
	bl _a053374
	mov	r0, #146	@ 0x92
	ldr	r1, [pc, #108]	@ 0x51bfc
	strb	r0, [r6, #5]
	add	r0, r4, #8
	str	r5, [r1]
	ldrb	r1, [r4, #9]
	cmp	r1, #254	@ 0xfe
	bcs _a051BB4
	ldr	r1, [pc, #84]	@ 0x51c00
	ldrsb	r1, [r1]
	add	r0, r0, r1
	sub	r0, r0, #1
	mov	r2, r7
	mov	r1, r6
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a0534B8
	ldr	r0, [pc, #28]	@ 0x51be8
	svc	0x00000000
	mvn	r0, #49	@ 0x31
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	/* 51BD4: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	andscs	r4, r6, r4, asr #10
	/* 51BDC: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, ror #24
	/* 51BE4: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 51BE8: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	/* 51BEC: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 51BF0: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, r0, lsl r3
	addcs	r0, r0, r3, lsl #6

/* ---- f_051C04 @ 0x051C04 (4 B) ---- */
	.section .t051C04,"ax",%progbits
	.global _f051C04
_f051C04:
	ldr	r0, [pc, #156]	@ 0x51ca8

/* ---- f_051C08 @ 0x051C08 (200 B) ---- */
	.section .t051C08,"ax",%progbits
	.global _f051C08
_f051C08:
	push	{r4, lr}
	svc	0x00000000
	ldr	r0, [pc, #148]	@ 0x51cac
	ldr	r1, [r0]
	bic	r1, r1, #192	@ 0xc0
	str	r1, [r0]
	ldr	r0, [pc, #136]	@ 0x51cb0
	ldrb	r1, [r0]
	tst	r1, #8
	movne	r1, #9
	strbne	r1, [r0]
	bne _a051C9C
	mov	r1, #0
	strb	r1, [r0]
	ldr	r0, [pc, #108]	@ 0x51cb4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a051C9C
	ldr	r1, [pc, #100]	@ 0x51cbc
	ldr	r0, [pc, #92]	@ 0x51cb8
	ldrb	r1, [r1]
	ldrb	r0, [r0]
	add	r1, r1, #1
	and	r1, r1, #255	@ 0xff
	cmp	r0, r1
	beq _a051C9C
	ldr	r0, [pc, #72]	@ 0x51cc0
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a051C90
	ldr	r0, [pc, #60]	@ 0x51cc4
	ldrb	r0, [r0]
	cmp	r0, #0
	beq _a051C9C
	ldr	r0, [pc, #48]	@ 0x51cc8
	svc	0x00000000
	pop	{r4, pc}
	ldr	r0, [pc, #40]	@ 0x51ccc
	svc	0x00000000
	pop	{r4, pc}
	/* 51CA8: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	/* 51CAC: strdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208002F0
	/* 51CB0: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	/* 51CB4: strdcs	r0, [r0], lr */
	.word 0x208002FE
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 51CC0: strdcs	r0, [r0], sp */
	.word 0x208002FD
	addcs	r0, r0, r0, lsl #6
	andscs	r5, r5, r0, lsr r6
	/* 51CCC: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_051CD0 @ 0x051CD0 (440 B) ---- */
	.section .t051CD0,"ax",%progbits
	.global _f051CD0
_f051CD0:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	movs	r6, r0
	beq _a051CEC
	ldr	r0, [pc, #372]	@ 0x51e58
	ldr	r1, [r0, #80]	@ 0x50
	cmp	r6, r1
	bls _a051CF4
	mvn	r0, #17
	b _a051D34
	ldr	r1, [pc, #352]	@ 0x51e5c
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a051D30
	ldr	r1, [pc, #340]	@ 0x51e60
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a051D30
	ldrb	r0, [r0]
	ldr	r8, [pc, #324]	@ 0x51e64
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	ldrb	r1, [r8]
	cmp	r1, r0
	bne _a051D40
	mvn	r0, #24
	ldr	r1, [pc, #300]	@ 0x51e68
	str	r0, [r1]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #292]	@ 0x51e6c
	svc	0x00000000
	ldr	r9, [pc, #288]	@ 0x51e70
	add	r0, r9, r6, lsl #2
	ldr	r5, [r0, #-4]
	cmp	r5, #0
	beq _a051D7C
	ldrb	r0, [r5, #10]
	ldrb	r2, [r8]
	cmp	r0, r2
	beq _a051D8C
	ldr	r0, [pc, #256]	@ 0x51e74
	svc	0x00000000
	mvn	r0, #27
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #240]	@ 0x51e74
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r0, [pc, #228]	@ 0x51e78
	ldrsb	ip, [r5, #11]
	add	r0, r0, r2, lsl #2
	ldr	r7, [r0, #-4]
	add	r0, r7, #36	@ 0x24
	ldrh	r1, [r7, #36]	@ 0x24
	ldrsb	r4, [r7, #39]	@ 0x27
	cmp	r1, #0
	beq _a051DD8
	ldrsh	r1, [r0]
	cmp	r1, r6
	bne _a051E2C
	ldrh	r1, [r5, #8]
	cmp	ip, #0
	strh	r1, [r0]
	beq _a051DD8
	ldrh	r1, [r0]
	cmp	r1, #0
	bne _a051DB0
	ldrsb	r0, [r7, #4]
	cmp	r0, r4
	moveq	r8, #0
	beq _a051E0C
	add	r0, r8, r4
	mov	r1, r7
	bl _a052914
	ldr	r0, [pc, #128]	@ 0x51e7c
	ldrsb	r0, [r0]
	strb	r4, [r7, #4]
	cmp	r4, r0
	movgt	r8, #1
	movle	r8, #0
	mov	r1, r6
	mov	r0, r5
	bl _a0536AC
	orrs	r0, r0, r8
	beq _a051E4C
	ldr	r0, [pc, #88]	@ 0x51e80
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	add	r0, r9, r1, lsl #2
	ldr	r3, [r0, #-4]
	ldrsb	r0, [r3, #11]
	cmp	r0, #0
	cmpne	r0, r4
	movlt	r4, r0
	add	r0, r3, #8
	b _a051DCC
	ldr	r0, [pc, #48]	@ 0x51e84
	svc	0x00000000
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	andscs	r4, r6, r4, asr #10
	/* 51E5C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	/* 51E60: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addscs	r7, r4, ip, asr #2
	/* 51E68: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 51E6C: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r8, lsl #31
	/* 51E74: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, r3, lsl #6
	/* 51E80: @ <UNDEFINED> instruction: 0x201555d8 */
	.word 0x201555D8
	/* 51E84: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC

/* ---- f_051E88 @ 0x051E88 (312 B) ---- */
	.section .t051E88,"ax",%progbits
	.global _f051E88
_f051E88:
	push	{r4, r5, r6, lr}
	movs	r5, r0
	ldreq	r0, [pc, #268]	@ 0x51fa4
	ldrbeq	r5, [r0]
	ldr	r0, [pc, #264]	@ 0x51fa8
	ldr	r0, [r0]
	cmp	r0, r5
	bcs _a051EB8
	mvn	r0, #17
	ldr	r1, [pc, #248]	@ 0x51fac
	str	r0, [r1]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #240]	@ 0x51fb0
	svc	0x00000000
	ldr	r0, [pc, #236]	@ 0x51fb4
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	cmp	r4, #0
	beq _a051F18
	ldrb	r0, [r4, #5]
	mov	r1, #16
	cmp	r0, #34	@ 0x22
	beq _a051F28
	cmp	r0, #32
	beq _a051F50
	cmp	r0, #0
	beq _a051F94
	ldrb	r0, [r4, #8]
	add	r0, r0, #1
	sxtb	r0, r0
	cmp	r0, #0
	strb	r0, [r4, #8]
	beq _a051F7C
	ldr	r0, [pc, #164]	@ 0x51fb8
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #156]	@ 0x51fbc
	svc	0x00000000
	mvn	r0, #41	@ 0x29
	pop	{r4, r5, r6, pc}
	strb	r1, [r4, #5]
	mov	r1, r5
	mov	r0, r4
	bl _a0529B0
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	beq _a051F6C
	ldr	r0, [pc, #108]	@ 0x51fb8
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	strb	r1, [r4, #5]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	beq _a051F6C
	ldr	r0, [pc, #80]	@ 0x51fb8
	svc	0x00000000
	pop	{r4, r5, r6, pc}
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a053414
	mov	r0, #255	@ 0xff
	strb	r0, [r4, #8]
	ldr	r0, [pc, #48]	@ 0x51fbc
	svc	0x00000000
	mvn	r0, #42	@ 0x2a
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #32]	@ 0x51fbc
	svc	0x00000000
	mvn	r0, #40	@ 0x28
	pop	{r4, r5, r6, pc}
	addscs	r7, r4, ip, asr #2
	andscs	r4, r6, r4, asr #10
	/* 51FAC: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 51FB0: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	addscs	r6, r4, r4, ror #22
	/* 51FB8: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	/* 51FBC: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_051FC0 @ 0x051FC0 (24 B) ---- */
	.section .t051FC0,"ax",%progbits
	.global _f051FC0
_f051FC0:
	bic	r1, r1, #7
	mov	r2, #0
	str	r1, [r0, #4]
	str	r2, [r0]
	mov	r0, r2
	bx	lr

/* ---- f_051FD8 @ 0x051FD8 (1316 B) ---- */
	.section .t051FD8,"ax",%progbits
	.global _f051FD8
_f051FD8:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [pc, #2072]	@ 0x52800
	mov	r5, r1
	svc	0x00000000
	ldr	r0, [pc, #2064]	@ 0x52804
	mov	r1, #0
	ldr	r2, [pc, #2060]	@ 0x52808
	ldr	r3, [r0]
	cmp	r3, #0
	ldrne	r0, [r2, #72]	@ 0x48
	movne	r4, r3
	addne	r3, r0, r4
	ldreq	r0, [r2, #60]	@ 0x3c
	subeq	r3, r5, r0
	ldr	r0, [pc, #2032]	@ 0x5280c
	str	r3, [r0]
	ldr	r0, [r2, #56]	@ 0x38
	subs	ip, r0, #1
	bcc _a052034
	subs	ip, ip, #1
	strb	r1, [r3, #-1]!
	bcs _a052028
	ldr	r0, [pc, #2004]	@ 0x52810
	str	r4, [r0]
	sub	r0, r3, r4
	bic	r0, r0, #7
	ldr	r3, [pc, #1996]	@ 0x52818
	str	r0, [r4, #4]
	ldr	r0, [pc, #1984]	@ 0x52814
	str	r1, [r4]
	ldr	r0, [r0]
	cmp	r0, #0
	str	r0, [r3]
	beq _a052074
	ldr	r3, [r2, #68]	@ 0x44
	str	r1, [r0]
	bic	r3, r3, #7
	str	r3, [r0, #4]
	ldr	r0, [pc, #1952]	@ 0x5281c
	ldr	r3, [pc, #1952]	@ 0x52820
	ldr	r0, [r0]
	cmp	r0, #0
	str	r0, [r3]
	beq _a05209C
	ldr	r3, [r2, #64]	@ 0x40
	str	r1, [r0]
	bic	r3, r3, #7
	str	r3, [r0, #4]
	ldr	r3, [pc, #1920]	@ 0x52824
	ldr	r0, [pc, #1920]	@ 0x52828
	strh	r1, [r3]
	strh	r1, [r0]
	str	r1, [r3, #4]
	str	r1, [r0, #4]
	ldr	r0, [pc, #1904]	@ 0x5282c
	str	r1, [r0]
	ldr	r0, [pc, #1900]	@ 0x52830
	strb	r1, [r0]
	ldr	r0, [pc, #1896]	@ 0x52834
	str	r1, [r0]
	ldr	r0, [pc, #1892]	@ 0x52838
	strb	r1, [r0]
	ldr	r0, [pc, #1888]	@ 0x5283c
	strb	r1, [r0]
	ldr	r0, [pc, #1884]	@ 0x52840
	strb	r1, [r0]
	ldr	r0, [pc, #1880]	@ 0x52844
	strb	r1, [r0]
	ldr	r0, [pc, #1876]	@ 0x52848
	strb	r1, [r0]
	ldr	r0, [r2, #40]	@ 0x28
	add	r3, r0, #1
	ldr	r0, [pc, #1864]	@ 0x5284c
	strb	r3, [r0]
	ldr	r0, [pc, #1860]	@ 0x52850
	str	r1, [r0]
	ldr	r0, [pc, #1856]	@ 0x52854
	str	r1, [r0]
	ldr	r0, [pc, #1852]	@ 0x52858
	str	r1, [r0, #12]
	mov	r0, #1
	ldr	ip, [r2]
	add	lr, ip, #1
	ldr	ip, [pc, #1836]	@ 0x5285c
	cmp	lr, #1
	blt _a052148
	add	r4, ip, r0, lsl #2
	add	r0, r0, #1
	cmp	lr, r0
	str	r1, [r4, #-4]
	bge _a052134
	ldr	lr, [r2, #4]
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1796]	@ 0x52860
	blt _a052174
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #4]
	cmp	r4, r0
	bge _a05215C
	ldr	lr, [r2, #8]
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1756]	@ 0x52864
	blt _a0521A0
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #8]
	cmp	r4, r0
	bge _a052188
	ldr	lr, [r2, #12]
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1716]	@ 0x52868
	blt _a0521CC
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #12]
	cmp	r4, r0
	bge _a0521B4
	ldr	lr, [r2, #16]
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1676]	@ 0x5286c
	blt _a0521F8
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #16]
	cmp	r4, r0
	bge _a0521E0
	ldr	lr, [r2, #20]
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1636]	@ 0x52870
	blt _a052224
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #20]
	cmp	r4, r0
	bge _a05220C
	ldr	lr, [r2, #24]
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1596]	@ 0x52874
	blt _a052250
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #24]
	cmp	r4, r0
	bge _a052238
	ldr	lr, [r2, #28]
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1556]	@ 0x52878
	blt _a05227C
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #28]
	cmp	r4, r0
	bge _a052264
	ldr	lr, [r2, #76]	@ 0x4c
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1516]	@ 0x5287c
	blt _a0522A8
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #76]	@ 0x4c
	cmp	r4, r0
	bge _a052290
	ldr	lr, [r2, #32]
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1476]	@ 0x52880
	blt _a0522D4
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #32]
	cmp	r4, r0
	bge _a0522BC
	ldr	lr, [r2, #36]	@ 0x24
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1436]	@ 0x52884
	blt _a052300
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #36]	@ 0x24
	cmp	r4, r0
	bge _a0522E8
	ldr	lr, [r2, #80]	@ 0x50
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1396]	@ 0x52888
	blt _a05232C
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #80]	@ 0x50
	cmp	r4, r0
	bge _a052314
	ldr	lr, [r2, #84]	@ 0x54
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1356]	@ 0x5288c
	blt _a052358
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #84]	@ 0x54
	cmp	r4, r0
	bge _a052340
	ldr	lr, [r2, #88]	@ 0x58
	mov	r0, #1
	cmp	lr, #1
	ldrge	lr, [pc, #1316]	@ 0x52890
	blt _a052384
	add	r4, lr, r0, lsl #2
	add	r0, r0, #1
	str	r1, [r4, #-4]
	ldr	r4, [r2, #88]	@ 0x58
	cmp	r4, r0
	bge _a05236C
	cmp	r3, #1
	ldr	lr, [pc, #1284]	@ 0x52894
	mov	r0, #1
	blt _a0523A4
	strb	r1, [lr, r0]
	add	r0, r0, #1
	cmp	r3, r0
	bge _a052394
	ldr	r3, [r2, #44]	@ 0x2c
	mov	r0, #0
	cmp	r3, #0
	ldrgt	r3, [pc, #1248]	@ 0x52898
	ble _a0523CC
	strb	r1, [r3, r0]
	add	r0, r0, #1
	ldr	r4, [r2, #44]	@ 0x2c
	cmp	r4, r0
	bgt _a0523B8
	ldr	r3, [r2, #48]	@ 0x30
	mov	r0, #0
	cmp	r3, #0
	ldrgt	r3, [pc, #1212]	@ 0x5289c
	ble _a0523F4
	strb	r1, [r3, r0]
	add	r0, r0, #1
	ldr	r4, [r2, #48]	@ 0x30
	cmp	r4, r0
	bgt _a0523E0
	ldr	r3, [r2, #52]	@ 0x34
	mov	r0, #0
	cmp	r3, #0
	ldrgt	r3, [pc, #1176]	@ 0x528a0
	ble _a05241C
	strb	r1, [r3, r0]
	add	r0, r0, #1
	ldr	r4, [r2, #52]	@ 0x34
	cmp	r4, r0
	bgt _a052408
	mov	r0, #1
	ldr	r1, [pc, #1148]	@ 0x528a4
	strb	r0, [r1]
	ldrb	r0, [r2, #44]	@ 0x2c
	ldr	r1, [pc, #1140]	@ 0x528a8
	sub	r0, r0, #1
	ldr	r3, [pc, #1144]	@ 0x528b4
	strb	r0, [r1]
	ldrb	r0, [r2, #48]	@ 0x30
	ldr	r1, [pc, #1124]	@ 0x528ac
	sub	r0, r0, #1
	strb	r0, [r1]
	ldrb	r0, [r2, #52]	@ 0x34
	ldr	r1, [pc, #1112]	@ 0x528b0
	sub	r0, r0, #1
	strb	r0, [r1]
	ldr	r0, [r2]
	ldr	r1, [r2, #12]
	add	r0, r0, #1
	str	r1, [r3]
	ldr	r1, [pc, #1092]	@ 0x528b8
	add	r3, ip, r0, lsl #2
	str	r1, [r3, #-4]
	strb	r0, [lr]
	ldr	r1, [r2, #40]	@ 0x28
	ldr	r2, [pc, #1076]	@ 0x528bc
	strb	r0, [r1, r2]
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	ldr	ip, [pc, #1064]	@ 0x528c0
	push	{r4}		@ (str r4, [sp, #-4]!)
	cmp	r0, ip
	ldr	r3, [r1, #4]
	ldreq	ip, [pc, #1028]	@ 0x528ac
	ldrne	ip, [pc, #1028]	@ 0x528b0
	ldrb	ip, [ip]
	and	r3, r3, ip
	ldreq	ip, [pc, #996]	@ 0x5289c
	ldrne	ip, [pc, #996]	@ 0x528a0
	add	r3, r3, ip
	ldrb	ip, [r1, #9]
	cmp	ip, r2
	moveq	r0, #0
	strbeq	r0, [r3]
	beq _a0524F4
	ldrb	r4, [r3]
	and	r2, r2, #255	@ 0xff
	ldrb	r1, [r1, #8]
	cmp	r4, r2
	strbeq	r1, [r3]
	ldr	r2, [r0, r1, lsl #2]
	strb	ip, [r2, #9]
	ldr	r0, [r0, ip, lsl #2]
	strb	r1, [r0, #8]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_0524FC @ 0x0524FC (360 B) ---- */
	.section .t0524FC,"ax",%progbits
	.global _f0524FC
_f0524FC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	ldr	r0, [pc, #796]	@ 0x52824
	ldr	r1, [pc, #932]	@ 0x528b0
	ldr	r2, [pc, #912]	@ 0x528a0
	ldr	r5, [r0, #4]
	ldrsh	r6, [r0]
	ldrb	r0, [r1]
	and	r0, r0, r5
	add	r7, r0, r2
	ldrb	r0, [r7]
	cmp	r0, #0
	beq _a0525E0
	mov	r9, #0
	ldr	r8, [pc, #904]	@ 0x528c0
	ldr	sl, [pc, #840]	@ 0x52884
	add	r1, sl, r0, lsl #2
	ldr	r4, [r1, #-4]
	ldrb	r1, [r4, #9]
	ldr	r2, [r4, #4]
	cmp	r2, r5
	ldrsheq	r2, [r4]
	cmpeq	r2, r6
	bne _a0525E4
	sub	ip, sl, #4
	cmp	ip, r8
	ldr	r2, [r4, #4]
	ldreq	r1, [pc, #832]	@ 0x528ac
	ldrne	r1, [pc, #832]	@ 0x528b0
	ldrb	r3, [r4, #9]
	ldrb	r1, [r1]
	and	r2, r2, r1
	ldreq	r1, [pc, #796]	@ 0x5289c
	ldrne	r1, [pc, #796]	@ 0x528a0
	cmp	r3, r0
	add	r1, r1, r2
	strbeq	r9, [r1]
	beq _a0525B0
	ldrb	fp, [r1]
	ldrb	r2, [r4, #8]
	cmp	fp, r0
	strbeq	r2, [r1]
	ldr	r0, [ip, r2, lsl #2]
	strb	r3, [r0, #9]
	ldr	r0, [ip, r3, lsl #2]
	strb	r2, [r0, #8]
	ldr	fp, [r4, #16]
	strb	r9, [r4, #8]
	ldr	r0, [pc, #772]	@ 0x528c4
	strb	r9, [r4, #9]
	svc	0x00000000
	ldr	r0, [r4, #12]
	blx	fp
	ldr	r0, [pc, #556]	@ 0x52800
	svc	0x00000000
	ldrb	r0, [r7]
	cmp	r0, #0
	bne _a052538
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	cmp	r0, r1
	beq _a0525E0
	ldrb	r0, [r4, #8]
	add	r2, sl, r0, lsl #2
	ldr	r4, [r2, #-4]
	b _a052544
	ldr	ip, [pc, #700]	@ 0x528c0
	and	r2, r2, #255	@ 0xff
	ldr	r3, [r1, #4]
	cmp	r0, ip
	ldreq	ip, [pc, #664]	@ 0x528ac
	ldrne	ip, [pc, #664]	@ 0x528b0
	ldrb	ip, [ip]
	and	r3, r3, ip
	ldreq	ip, [pc, #632]	@ 0x5289c
	ldrne	ip, [pc, #632]	@ 0x528a0
	add	ip, ip, r3
	ldrb	r3, [ip]
	cmp	r3, #0
	beq _a052654
	strb	r3, [r1, #8]
	ldr	ip, [r0, r3, lsl #2]
	ldrb	r3, [ip, #9]
	strb	r2, [ip, #9]
	strb	r3, [r1, #9]
	ldr	r0, [r0, r3, lsl #2]
	strb	r2, [r0, #8]
	bx	lr
	strb	r2, [ip]
	strb	r2, [r1, #8]
	strb	r2, [r1, #9]
	bx	lr

/* ---- f_052664 @ 0x052664 (332 B) ---- */
	.section .t052664,"ax",%progbits
	.global _f052664
_f052664:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	ldr	r0, [pc, #436]	@ 0x52824
	ldr	r8, [pc, #568]	@ 0x528ac
	ldr	r9, [pc, #548]	@ 0x5289c
	ldr	r5, [r0, #4]
	ldrsh	r6, [r0]
	ldrb	r0, [r8]
	ldr	r7, [pc, #504]	@ 0x52880
	and	r0, r0, r5
	add	sl, r0, r9
	ldrb	r0, [sl]
	cmp	r0, #0
	beq _a0527AC
	add	r1, r7, r0, lsl #2
	ldr	r4, [r1, #-4]
	ldrb	r1, [r4, #9]
	ldr	r2, [r4, #4]
	cmp	r2, r5
	ldrsheq	r2, [r4]
	cmpeq	r2, r6
	bne _a052794
	ldr	r1, [r4, #4]
	ldrb	r2, [r8]
	sub	ip, r7, #4
	and	r1, r1, r2
	ldrb	r2, [r4, #9]
	add	r3, r1, r9
	cmp	r2, r0
	moveq	r1, #0
	strbeq	r1, [r3]
	beq _a052700
	ldrb	lr, [r3]
	ldrb	r1, [r4, #8]
	cmp	lr, r0
	strbeq	r1, [r3]
	ldr	r3, [ip, r1, lsl #2]
	strb	r2, [r3, #9]
	ldr	r2, [ip, r2, lsl #2]
	strb	r1, [r2, #8]
	ldr	r3, [r4, #20]
	add	r2, r3, r5
	str	r2, [r4, #4]
	cmp	r2, r3
	ldrh	r1, [r4, #16]
	mov	r3, ip
	add	r1, r1, r6
	sxth	r1, r1
	strh	r1, [r4]
	addcc	r1, r1, #1
	strhcc	r1, [r4]
	ldrb	r1, [r8]
	and	r1, r1, r2
	add	r2, r1, r9
	ldrb	r1, [r2]
	cmp	r1, #0
	beq _a052764
	strb	r1, [r4, #8]
	ldr	r2, [r3, r1, lsl #2]
	ldrb	r1, [r2, #9]
	strb	r0, [r2, #9]
	strb	r1, [r4, #9]
	ldr	r1, [ip, r1, lsl #2]
	strb	r0, [r1, #8]
	b _a052770
	strb	r0, [r2]
	strb	r0, [r4, #8]
	strb	r0, [r4, #9]
	ldr	r0, [pc, #332]	@ 0x528c4
	svc	0x00000000
	ldrb	r0, [r4, #12]
	tst	r0, #1
	ldrdne	r0, [r4, #24]
	blxne	r1
	ldr	r0, [pc, #112]	@ 0x52800
	svc	0x00000000
	b _a05268C
	cmp	r0, r1
	beq _a0527AC
	ldrb	r0, [r4, #8]
	add	r2, r7, r0, lsl #2
	ldr	r4, [r2, #-4]
	b _a0526A4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_0527B0 @ 0x0527B0 (280 B) ---- */
	.section .t0527B0,"ax",%progbits
	.global _f0527B0
_f0527B0:
	str	r0, [r1, #16]
	and	r2, r2, #255	@ 0xff
	ldrb	r3, [r0]
	cmp	r3, #0
	beq _a0527F0
	strb	r3, [r1, #6]
	ldr	ip, [pc, #140]	@ 0x5285c
	add	r0, ip, r3, lsl #2
	ldr	r3, [r0, #-4]
	ldrb	r0, [r3, #7]
	strb	r2, [r3, #7]
	strb	r0, [r1, #7]
	add	r0, ip, r0, lsl #2
	ldr	r0, [r0, #-4]
	strb	r2, [r0, #6]
	bx	lr
	strb	r2, [r0]
	strb	r2, [r1, #6]
	strb	r2, [r1, #7]
	bx	lr
	/* 52800: @ <UNDEFINED> instruction: 0x201556bc */
	.word 0x201556BC
	andscs	r4, r6, ip, lsr #11
	andscs	r4, r6, r4, asr #10
	addcs	r0, r0, r4, lsl r3
	addcs	r0, r0, r0, lsr #6
	andscs	r4, r6, r8, lsr #11
	addcs	r0, r0, ip, lsl r3
	andscs	r4, r6, r4, lsr #11
	addcs	r0, r0, r8, lsl r3
	addcs	r0, r0, r8, ror #5
	addcs	r0, r0, r0, ror #5
	/* 5282C: strdcs	r0, [r0], r4 */
	.word 0x208002F4
	/* 52830: strdcs	r0, [r0], ip */
	.word 0x208002FC
	/* 52834: strdcs	r0, [r0], r8 */
	.word 0x208002F8
	/* 52838: strdcs	r0, [r0], sp */
	.word 0x208002FD
	/* 5283C: strdcs	r0, [r0], lr */
	.word 0x208002FE
	addcs	r0, r0, r0, lsl #6
	addcs	r0, r0, r1, lsl #6
	addcs	r0, r0, r2, lsl #6
	addcs	r0, r0, r3, lsl #6
	/* 52850: ldrdcs	r0, [r0], ip */
	.word 0x208002DC
	/* 52854: ldrdcs	r0, [r0], r4 */
	.word 0x208002D4
	addscs	r7, r4, r8, lsr #2
	addscs	r6, r4, r4, ror #22
	addscs	r6, r4, r8, ror #24
	addscs	r6, r4, r8, ror #26
	addscs	r6, r4, r8, ror #28
	addscs	r6, r4, r8, lsl #29
	addscs	r6, r4, r8, lsr #29
	addscs	r6, r4, r8, asr #29
	addscs	r6, r4, r8, ror #29
	addscs	r6, r4, r8, ror #30
	addscs	r6, r4, r8, lsr #30
	addscs	r6, r4, r8, asr #30
	addscs	r6, r4, r8, lsl #31
	addscs	r7, r4, r8
	addscs	r7, r4, r8, lsl #2
	addscs	r7, r4, ip, asr #2
	addcs	r0, r0, r4, lsr #6
	addcs	r0, r0, r5, lsr #6
	addcs	r0, r0, r6, lsr #6
	/* 528A4: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	addcs	r0, r0, r4, lsl #6
	addcs	r0, r0, r5, lsl #6
	addcs	r0, r0, r6, lsl #6
	/* 528B4: ldrdcs	r0, [r0], r8 */
	.word 0x208002D8
	addscs	r7, r4, r8, lsr r1
	addscs	r7, r4, sp, asr #2
	addscs	r6, r4, r4, lsr #30
	/* 528C4: @ <UNDEFINED> instruction: 0x201556fc */
	.word 0x201556FC

/* ---- f_0528C8 @ 0x0528C8 (76 B) ---- */
	.section .t0528C8,"ax",%progbits
	.global _f0528C8
_f0528C8:
	ldrb	r2, [r0, #7]
	ldr	r3, [r0, #16]
	cmp	r2, r1
	moveq	r0, #0
	strbeq	r0, [r3]
	beq _a052910
	ldrb	ip, [r3]
	and	r1, r1, #255	@ 0xff
	ldrb	r0, [r0, #6]
	cmp	ip, r1
	strbeq	r0, [r3]
	ldr	r3, [pc, #-160]	@ 0x5285c
	add	r1, r3, r0, lsl #2
	ldr	r1, [r1, #-4]
	strb	r2, [r1, #7]
	add	r1, r3, r2, lsl #2
	ldr	r1, [r1, #-4]
	strb	r0, [r1, #6]
	bx	lr

/* ---- f_052914 @ 0x052914 (156 B) ---- */
	.section .t052914,"ax",%progbits
	.global _f052914
_f052914:
	push	{r4, r5, r6}
	ldrb	ip, [r1, #7]
	ldr	r4, [r1, #16]
	cmp	ip, r2
	ldr	r5, [pc, #-208]	@ 0x5285c
	moveq	r3, #0
	strbeq	r3, [r4]
	beq _a05295C
	ldrb	r3, [r1, #6]
	ldrb	r6, [r4]
	cmp	r6, r2
	strbeq	r3, [r4]
	add	r4, r5, r3, lsl #2
	ldr	r4, [r4, #-4]
	strb	ip, [r4, #7]
	add	ip, r5, ip, lsl #2
	ldr	ip, [ip, #-4]
	strb	r3, [ip, #6]
	and	r2, r2, #255	@ 0xff
	str	r0, [r1, #16]
	ldrb	r3, [r0]
	cmp	r3, #0
	beq _a05299C
	add	r0, r5, r3, lsl #2
	strb	r3, [r1, #6]
	ldr	r3, [r0, #-4]
	ldrb	r0, [r3, #7]
	strb	r2, [r3, #7]
	strb	r0, [r1, #7]
	add	r0, r5, r0, lsl #2
	ldr	r0, [r0, #-4]
	strb	r2, [r0, #6]
	pop	{r4, r5, r6}
	bx	lr
	strb	r2, [r0]
	strb	r2, [r1, #6]
	strb	r2, [r1, #7]
	pop	{r4, r5, r6}
	bx	lr

/* ---- f_0529B0 @ 0x0529B0 (96 B) ---- */
	.section .t0529B0,"ax",%progbits
	.global _f0529B0
_f0529B0:
	ldr	r3, [pc, #-272]	@ 0x528a8
	ldr	r2, [r0, #12]
	ldrb	r3, [r3]
	and	r2, r2, r3
	ldr	r3, [pc, #-304]	@ 0x52898
	add	r3, r3, r2
	ldrb	r2, [r0, #11]
	cmp	r2, r1
	moveq	r0, #0
	strbeq	r0, [r3]
	beq _a052A0C
	ldrb	ip, [r3]
	and	r1, r1, #255	@ 0xff
	ldrb	r0, [r0, #10]
	cmp	ip, r1
	strbeq	r0, [r3]
	ldr	r3, [pc, #-412]	@ 0x5285c
	add	r1, r3, r0, lsl #2
	ldr	r1, [r1, #-4]
	strb	r2, [r1, #11]
	add	r1, r3, r2, lsl #2
	ldr	r1, [r1, #-4]
	strb	r0, [r1, #10]
	bx	lr

/* ---- f_052A10 @ 0x052A10 (88 B) ---- */
	.section .t052A10,"ax",%progbits
	.global _f052A10
_f052A10:
	mov	r2, r0
	add	r1, r1, #7
	bics	r3, r1, #7
	ldrne	r0, [r2]
	moveq	r0, #0
	beq _a052A64
	cmp	r0, #0
	beq _a052A64
	ldr	ip, [r0, #4]
	ldr	r1, [r0]
	cmp	ip, r3
	movcc	r2, r0
	movcc	r0, r1
	bcc _a052A28
	subs	ip, ip, r3
	streq	r1, [r2]
	beq _a052A64
	add	r3, r3, r0
	str	r3, [r2]
	str	r1, [r3]
	str	ip, [r3, #4]
	bx	lr

/* ---- f_052A68 @ 0x052A68 (328 B) ---- */
	.section .t052A68,"ax",%progbits
	.global _f052A68
_f052A68:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, #0
	ldr	r1, [pc, #-516]	@ 0x52874
	add	r0, r1, r0, lsl #2
	ldr	sl, [r0, #-4]
	add	r6, sl, #16
	ldrb	r5, [sl, #16]
	cmp	r5, #254	@ 0xfe
	ldrcc	r9, [pc, #-564]	@ 0x5285c
	ldrcc	fp, [pc, #-584]	@ 0x5284c
	bcs _a052B6C
	cmp	r5, #0
	beq _a052B60
	add	r0, r9, r5, lsl #2
	ldr	r4, [r0, #-4]
	ldr	r0, [r4]
	ldr	r0, [r0, #8]
	add	r8, r0, #8
	add	r0, sl, #4
	mov	r1, r8
	bl _a052A10
	cmp	r0, #0
	beq _a052B6C
	str	r8, [r0], #8
	ldr	r1, [r4]
	ldr	r1, [r1, #12]
	str	r0, [r1]
	ldrb	r0, [r4, #5]
	tst	r0, #2
	beq _a052B34
	ldr	r1, [r4, #12]
	ldr	r0, [pc, #-580]	@ 0x528a8
	ldrb	r0, [r0]
	and	r1, r1, r0
	ldr	r0, [pc, #-608]	@ 0x52898
	add	r2, r1, r0
	ldrb	r1, [r4, #11]
	cmp	r1, r5
	moveq	r0, #0
	strbeq	r0, [r2]
	beq _a052B34
	ldrb	r0, [r4, #10]
	ldrb	ip, [r2]
	cmp	ip, r5
	strbeq	r0, [r2]
	add	r2, r9, r0, lsl #2
	ldr	r2, [r2, #-4]
	strb	r1, [r2, #11]
	add	r1, r9, r1, lsl #2
	ldr	r1, [r1, #-4]
	strb	r0, [r1, #10]
	mov	r0, #16
	strb	r0, [r4, #5]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	beq _a052B74
	mov	r1, r5
	mov	r0, r4
	bl _a0528C8
	ldrb	r5, [r6]
	cmp	r5, #0
	bne _a052A9C
	ldrb	r5, [r6, #1]!
	cmp	r5, #254	@ 0xfe
	bcc _a052A94
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrsb	r0, [r4, #4]
	ldrsb	r1, [fp]
	cmp	r0, r1
	bge _a052B98
	ldrsb	r2, [fp]
	cmp	r0, r2
	movge	r1, #0
	movlt	r1, #1
	orr	r7, r7, r1
	ldr	r1, [pc, #-780]	@ 0x52894
	mov	r2, r5
	add	r0, r0, r1
	mov	r1, r4
	bl _a052914
	b _a052B54

/* ---- f_052BB0 @ 0x052BB0 (280 B) ---- */
	.section .t052BB0,"ax",%progbits
	.global _f052BB0
_f052BB0:
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldrh	r3, [r0, #16]
	ldrh	ip, [r0, #14]
	cmp	r3, #1
	beq _a052BDC
	add	r3, r2, #2
	cmp	ip, r3
	bcs _a052C14
	pop	{r4}		@ (ldr r4, [sp], #4)
	mov	r0, #0
	bx	lr
	cmp	ip, #0
	beq _a052BD0
	sub	r2, ip, #1
	strh	r2, [r0, #14]
	ldrb	r2, [r1]
	ldr	r3, [r0, #4]
	ldrh	r1, [r0, #8]
	strb	r2, [r3, r1]
	add	r1, r1, #1
	ldrh	r2, [r0, #12]
	cmp	r1, r2
	moveq	r1, #0
	strh	r1, [r0, #8]
	b _a052CBC
	uxth	r3, r2
	sub	r2, ip, r3
	ldrh	r4, [r0, #8]
	sub	r2, r2, #2
	strh	r2, [r0, #14]
	ldr	r2, [r0, #4]
	strb	r3, [r2, r4]
	add	r2, r4, #1
	ldrh	ip, [r0, #12]
	ldr	r4, [r0, #4]
	cmp	ip, r2
	asr	ip, r3, #8
	moveq	r2, #0
	strb	ip, [r4, r2]
	add	r2, r2, #1
	ldrh	r4, [r0, #12]
	cmp	r4, r2
	moveq	r2, #0
	add	ip, r3, r2
	cmp	ip, r4
	bcc _a052C94
	ldr	ip, [r0, #4]
	add	ip, ip, r2
	subs	r2, r4, r2
	sub	r3, r3, r2
	uxth	r3, r3
	beq _a052C90
	ldrb	r4, [r1], #1
	subs	r2, r2, #1
	strb	r4, [ip], #1
	bne _a052C80
	mov	r2, #0
	ldr	ip, [r0, #4]
	cmp	r3, #0
	add	ip, ip, r2
	add	r2, r2, r3
	strh	r2, [r0, #8]
	beq _a052CBC
	ldrb	r0, [r1], #1
	subs	r3, r3, #1
	strb	r0, [ip], #1
	bne _a052CAC
	pop	{r4}		@ (ldr r4, [sp], #4)
	mov	r0, #1
	bx	lr

/* ---- f_052CC8 @ 0x052CC8 (316 B) ---- */
	.section .t052CC8,"ax",%progbits
	.global _f052CC8
_f052CC8:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, #0
	ldr	r1, [pc, #-1132]	@ 0x5286c
	ldr	sl, [pc, #-1076]	@ 0x528a8
	add	r0, r1, r0, lsl #2
	ldr	fp, [pc, #-1100]	@ 0x52898
	ldr	r8, [pc, #-1164]	@ 0x5285c
	ldr	r0, [r0, #-4]
	ldr	r9, [pc, #-1188]	@ 0x5284c
	add	r6, r0, #19
	str	r0, [sp]
	ldrb	r5, [r6]
	cmp	r5, #0
	beq _a052DB8
	cmp	r5, #254	@ 0xfe
	bge _a052DC0
	add	r0, r8, r5, lsl #2
	ldr	r4, [r0, #-4]
	ldr	r0, [r4]
	ldr	r2, [r0, #8]
	cmp	r2, #0
	beq _a052DC0
	ldr	r1, [r0, #12]
	ldr	r0, [sp]
	bl _a052BB0
	cmp	r0, #0
	beq _a052DC0
	ldrb	r0, [r4, #5]
	tst	r0, #2
	beq _a052D8C
	ldr	r0, [r4, #12]
	ldrb	r1, [sl]
	and	r0, r0, r1
	ldrb	r1, [r4, #11]
	add	r2, r0, fp
	cmp	r1, r5
	moveq	r0, #0
	strbeq	r0, [r2]
	beq _a052D8C
	ldrb	r0, [r4, #10]
	ldrb	ip, [r2]
	cmp	ip, r5
	strbeq	r0, [r2]
	add	r2, r8, r0, lsl #2
	ldr	r2, [r2, #-4]
	strb	r1, [r2, #11]
	add	r1, r8, r1, lsl #2
	ldr	r1, [r1, #-4]
	strb	r0, [r1, #10]
	mov	r0, #16
	strb	r0, [r4, #5]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	beq _a052DC8
	mov	r1, r5
	mov	r0, r4
	bl _a0528C8
	ldrb	r5, [r6]
	cmp	r5, #0
	bne _a052D08
	add	r6, r6, #1
	b _a052CF4
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrsb	r0, [r4, #4]
	ldrsb	r1, [r9]
	cmp	r0, r1
	bge _a052DEC
	ldrsb	r2, [r9]
	cmp	r0, r2
	movge	r1, #0
	movlt	r1, #1
	orr	r7, r7, r1
	ldr	r1, [pc, #-1376]	@ 0x52894
	mov	r2, r5
	add	r0, r0, r1
	mov	r1, r4
	bl _a052914
	b _a052DAC

/* ---- f_052E04 @ 0x052E04 (412 B) ---- */
	.section .t052E04,"ax",%progbits
	.global _f052E04
_f052E04:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r0
	ldr	r9, [pc, #-1464]	@ 0x5285c
	ldr	sl, [pc, #-1412]	@ 0x52894
	add	r0, r9, r5, lsl #2
	ldr	r8, [pc, #-1432]	@ 0x52888
	ldr	r4, [r0, #-4]
	ldrsh	r0, [r4, #36]	@ 0x24
	ldrsb	r1, [r4, #39]	@ 0x27
	add	r0, r8, r0, lsl #2
	ldr	r2, [r0, #-4]
	ldr	r0, [r2, #4]
	cmp	r0, #2
	addeq	r0, r2, #12
	moveq	r3, #1
	beq _a052E50
	cmp	r0, #3
	beq _a052E74
	b _a052E80
	ldrb	ip, [r0]
	cmp	ip, #0
	addeq	r0, r0, #1
	addeq	r3, r3, #1
	beq _a052E50
	cmp	r3, r1
	movlt	r1, r3
	strb	r3, [r2, #11]
	b _a052E80
	ldrsb	r0, [r2, #11]
	cmp	r0, r1
	movlt	r1, r0
	ldrsh	r0, [r2, #8]
	cmp	r0, #0
	bne _a052E28
	ldrsb	r6, [r4, #4]
	cmp	r6, r1
	beq _a052F9C
	sxtb	r7, r1
	strb	r7, [r4, #4]
	ldrb	r0, [r4, #5]
	cmp	r0, #16
	bne _a052EC8
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	bne _a052F9C
	add	r0, sl, r1
	mov	r2, r5
	mov	r1, r4
	bl _a052914
	ldrb	r0, [r4, #5]
	cmp	r0, #80	@ 0x50
	bcc _a052F9C
	ldr	r0, [r4, #16]
	ldrb	r1, [r0, #1]
	cmp	r1, #254	@ 0xfe
	beq _a052EF8
	sub	r1, r6, r7
	sub	r0, r0, r1
	mov	r2, r5
	mov	r1, r4
	bl _a052914
	ldrb	r0, [r4, #5]
	and	r0, r0, #252	@ 0xfc
	cmp	r0, #148	@ 0x94
	beq _a052F34
	ldrb	r0, [r4, #5]
	and	r1, r0, #252	@ 0xfc
	cmp	r1, #96	@ 0x60
	beq _a052F8C
	and	r0, r0, #240	@ 0xf0
	cmp	r0, #192	@ 0xc0
	bne _a052F9C
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a052A68
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	add	r0, r8, r0, lsl #2
	ldr	r2, [r0, #-4]
	ldr	r0, [r2, #4]
	cmp	r0, #2
	addeq	r1, r2, #12
	moveq	r0, #1
	bne _a052F9C
	ldrb	r3, [r1]
	cmp	r3, #0
	addeq	r0, r0, #1
	addeq	r1, r1, #1
	beq _a052F58
	ldrsb	r1, [r2, #11]
	cmp	r1, r0
	beq _a052F9C
	ldrb	r5, [r2, #10]
	strb	r0, [r2, #11]
	add	r1, r9, r5, lsl #2
	ldr	r4, [r1, #-4]
	b _a052E20
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a052CC8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_052FA0 @ 0x052FA0 (508 B) ---- */
	.section .t052FA0,"ax",%progbits
	.global _f052FA0
_f052FA0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	fp, #0
	ldr	r0, [pc, #-1932]	@ 0x52824
	ldr	r8, [pc, #-1880]	@ 0x5285c
	ldr	r7, [r0, #4]
	ldr	r0, [pc, #-1812]	@ 0x528a8
	ldrb	r1, [r0]
	and	r2, r7, r1
	ldr	r1, [pc, #-1840]	@ 0x52898
	add	sl, r2, r1
	ldrb	r5, [sl]
	cmp	r5, #0
	beq _a053188
	add	r0, r8, r5, lsl #2
	ldr	r4, [r0, #-4]
	ldrb	r0, [r4, #11]
	ldr	r1, [r4, #12]
	cmp	r1, r7
	bne _a053170
	ldr	r0, [pc, #-1868]	@ 0x528a8
	ldrb	r0, [r0]
	and	r1, r1, r0
	ldr	r0, [pc, #-1896]	@ 0x52898
	add	r2, r1, r0
	ldrb	r1, [r4, #11]
	cmp	r1, r5
	strbeq	fp, [r2]
	beq _a053038
	ldrb	r0, [r4, #10]
	ldrb	ip, [r2]
	cmp	ip, r5
	strbeq	r0, [r2]
	add	r2, r8, r0, lsl #2
	ldr	r2, [r2, #-4]
	strb	r1, [r2, #11]
	add	r1, r8, r1, lsl #2
	ldr	r1, [r1, #-4]
	strb	r0, [r1, #10]
	mov	r0, #16
	ldrb	r6, [r4, #5]
	strb	r0, [r4, #5]
	and	r9, r6, #240	@ 0xf0
	cmp	r9, #48	@ 0x30
	ldreq	r0, [r4]
	streq	fp, [r0]
	beq _a0530EC
	ldr	r1, [r4]
	mvn	r0, #49	@ 0x31
	cmp	r6, #80	@ 0x50
	str	r0, [r1]
	blt _a0530EC
	mov	r1, r5
	mov	r0, r4
	bl _a0528C8
	and	r0, r6, #252	@ 0xfc
	cmp	r0, #148	@ 0x94
	beq _a053098
	cmp	r0, #96	@ 0x60
	beq _a0530D0
	cmp	r9, #192	@ 0xc0
	beq _a0530E0
	b _a0530EC
	ldr	r0, [r4]
	ldr	r1, [r0, #4]
	ldr	r0, [pc, #-2080]	@ 0x52888
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0, #-4]
	ldr	r1, [r0, #4]
	cmp	r1, #2
	bne _a0530EC
	ldrsb	r1, [r0, #11]
	ldrsb	r2, [r4, #4]
	cmp	r1, r2
	ldrbge	r0, [r0, #10]
	/* 530C8: blge	0x52e04 */
	.word 0xABFFFF4D
	b _a0530EC
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	bl _a052CC8
	b _a0530EC
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	bl _a052A68
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	bne _a053164
	ldrsb	r0, [r4, #4]
	ldr	r1, [pc, #-2232]	@ 0x5284c
	ldrsb	r1, [r1]
	cmp	r0, r1
	bge _a053118
	mov	r1, #1
	ldr	r2, [pc, #-2272]	@ 0x52838
	strb	r1, [r2]
	ldr	r1, [pc, #-2188]	@ 0x52894
	add	r1, r1, r0
	str	r1, [r4, #16]
	ldrb	r0, [r1]
	cmp	r0, #0
	beq _a053158
	strb	r0, [r4, #6]
	add	r0, r8, r0, lsl #2
	ldr	r1, [r0, #-4]
	ldrb	r0, [r1, #7]
	strb	r5, [r1, #7]
	strb	r0, [r4, #7]
	add	r0, r8, r0, lsl #2
	ldr	r0, [r0, #-4]
	strb	r5, [r0, #6]
	b _a053164
	strb	r5, [r1]
	strb	r5, [r4, #6]
	strb	r5, [r4, #7]
	ldr	r0, [pc, #1320]	@ 0x53694
	svc	0x00000000
	b _a052FC8
	cmp	r5, r0
	beq _a053188
	ldrb	r5, [r4, #10]
	add	r1, r8, r5, lsl #2
	ldr	r4, [r1, #-4]
	b _a052FE0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [pc, #-2400]	@ 0x52834
	ldr	r0, [r0]
	cmp	r0, #0
	bxne	lr

/* ---- f_05319C @ 0x05319C (472 B) ---- */
	.section .t05319C,"ax",%progbits
	.global _f05319C
_f05319C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r9, #0
	ldr	r8, [pc, #-2312]	@ 0x528a4
	strb	r9, [r8]
	ldr	r0, [pc, #1252]	@ 0x53698
	ldr	r7, [pc, #-2424]	@ 0x52840
	ldr	sl, [pc, #-2408]	@ 0x52854
	ldr	r1, [r0]
	ldr	fp, [pc, #-2456]	@ 0x5282c
	bic	r1, r1, #128	@ 0x80
	ldr	r5, [pc, #-2472]	@ 0x52824
	str	r1, [r0]
	ldr	r0, [pc, #-2508]	@ 0x52808
	ldr	r4, [pc, #-2452]	@ 0x52844
	ldrb	r0, [r0, #40]	@ 0x28
	add	r0, r0, #1
	sxtb	r6, r0
	ldr	r0, [pc, #-2352]	@ 0x528b8
	strb	r6, [r0, #4]
	ldrb	r0, [r8]
	cmp	r0, #0
	strbeq	r9, [r7]
	beq _a053204
	ldr	r0, [pc, #-2488]	@ 0x52848
	ldrb	r0, [r0]
	strb	r0, [r7]
	ldr	r0, [pc, #1168]	@ 0x5369c
	svc	0x00000000
	ldr	r0, [sl]
	cmp	r0, #0
	blxne	r0
	mvn	r0, #0
	ldrb	r1, [r4]
	cmp	r1, #0
	beq _a05324C
	mvn	r0, r0
	str	r0, [fp]
	ldr	r0, [pc, #-2616]	@ 0x52800
	svc	0x00000000
	ldr	r0, [r5, #4]
	adds	r0, r0, #1
	str	r0, [r5, #4]
	bne _a053264
	b _a053258
	cmp	r0, #0
	subne	r0, r0, #1
	b _a05321C
	ldrh	r0, [r5]
	add	r0, r0, #1
	strh	r0, [r5]
	bl _a052FA0
	bl _a052664
	bl _a0524FC
	ldrb	r0, [r4]
	sub	r0, r0, #1
	sxtb	r0, r0
	strb	r0, [r4]
	cmp	r0, #0
	bne _a053238
	b _a0531E0
	ldr	r1, [pc, #-2524]	@ 0x528b8
	mov	r0, #0
	strb	r0, [r1, #4]
	ldr	r0, [pc, #-2712]	@ 0x52808
	ldr	r1, [pc, #-2660]	@ 0x52840
	ldrb	r0, [r0]
	add	r0, r0, #1
	strb	r0, [r1]
	ldr	r0, [pc, #-2672]	@ 0x52844
	ldrb	r1, [r0]
	add	r1, r1, #1
	strb	r1, [r0]
	bx	lr
	ldr	r3, [r0, #4]
	ldr	ip, [r1, #4]
	add	r3, r3, ip
	str	r3, [r2, #4]
	ldrh	ip, [r0]
	ldrh	r1, [r1]
	add	r1, r1, ip
	sxth	r1, r1
	strh	r1, [r2]
	ldr	r0, [r0, #4]
	cmp	r3, r0
	addcc	r0, r1, #1
	strhcc	r0, [r2]
	bx	lr
	push	{r4}		@ (str r4, [sp, #-4]!)
	mov	r4, #0
	ldrsh	r3, [r1]
	ldrsh	ip, [r0]
	cmp	r3, ip
	strhle	r4, [r2]
	strlt	r4, [r2, #4]
	ble _a053350
	sub	r3, r3, ip
	sxth	r3, r3
	strh	r3, [r2]
	ldr	ip, [r1, #4]
	ldr	r4, [r0, #4]
	cmp	ip, r4
	subcc	r3, r3, #1
	strhcc	r3, [r2]
	ldr	r1, [r1, #4]
	ldr	r0, [r0, #4]
	sub	r0, r1, r0
	str	r0, [r2, #4]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	bne _a053348
	ldr	r1, [r1, #4]
	ldr	r0, [r0, #4]
	cmp	r1, r0
	subcs	r0, r1, r0
	strcs	r0, [r2, #4]
	strcc	r4, [r2, #4]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_053374 @ 0x053374 (112 B) ---- */
	.section .t053374,"ax",%progbits
	.global _f053374
_f053374:
	ldr	r3, [pc, #-2904]	@ 0x52824
	ldr	r3, [r3, #4]
	add	r0, r0, r3
	ldr	r3, [pc, #-2784]	@ 0x528a8
	str	r0, [r1, #12]
	ldrb	r3, [r3]
	and	r0, r0, r3
	ldr	r3, [pc, #-2816]	@ 0x52898
	add	ip, r0, r3
	and	r0, r2, #255	@ 0xff
	ldrb	r3, [ip]
	cmp	r3, #0
	beq _a0533D4
	strb	r3, [r1, #10]
	ldr	ip, [pc, #-2904]	@ 0x5285c
	add	r2, ip, r3, lsl #2
	ldr	r3, [r2, #-4]
	ldrb	r2, [r3, #11]
	strb	r0, [r3, #11]
	strb	r2, [r1, #11]
	add	r1, ip, r2, lsl #2
	ldr	r1, [r1, #-4]
	strb	r0, [r1, #10]
	bx	lr
	strb	r0, [ip]
	strb	r0, [r1, #10]
	strb	r0, [r1, #11]
	bx	lr

/* ---- f_0533E4 @ 0x0533E4 (28 B) ---- */
	.section .t0533E4,"ax",%progbits
	.global _f0533E4
_f0533E4:
	ldr	r3, [pc, #-2904]	@ 0x52894
	mov	r2, r1
	ldrsb	r1, [r0, #4]
	add	r3, r3, r1
	mov	r1, r0
	mov	r0, r3
	b _a052914

/* ---- f_053400 @ 0x053400 (20 B) ---- */
	.section .t053400,"ax",%progbits
	.global _f053400
_f053400:
	push	{r4, lr}
	bl _a0528C8
	ldr	r0, [pc, #656]	@ 0x536a0
	svc	0x00000000
	pop	{r4, pc}

/* ---- f_053414 @ 0x053414 (72 B) ---- */
	.section .t053414,"ax",%progbits
	.global _f053414
_f053414:
	push	{r4, lr}
	mov	r2, r1
	ldrsb	r4, [r0, #4]
	ldr	r1, [pc, #-2964]	@ 0x52894
	add	r3, r1, r4
	mov	r1, r0
	mov	r0, r3
	bl _a0527B0
	ldr	r0, [pc, #-3056]	@ 0x5284c
	ldrsb	r0, [r0]
	cmp	r4, r0
	bge _a053450
	ldr	r0, [pc, #600]	@ 0x536a4
	svc	0x00000000
	pop	{r4, pc}
	ldr	r0, [pc, #584]	@ 0x536a0
	svc	0x00000000
	pop	{r4, pc}

/* ---- f_05345C @ 0x05345C (72 B) ---- */
	.section .t05345C,"ax",%progbits
	.global _f05345C
_f05345C:
	push	{r4, lr}
	mov	r2, r1
	ldrsb	r4, [r0, #4]
	ldr	r1, [pc, #-3036]	@ 0x52894
	add	r3, r1, r4
	mov	r1, r0
	mov	r0, r3
	bl _a052914
	ldr	r0, [pc, #-3128]	@ 0x5284c
	ldrsb	r0, [r0]
	cmp	r4, r0
	bge _a053498
	ldr	r0, [pc, #528]	@ 0x536a4
	svc	0x00000000
	pop	{r4, pc}
	ldr	r0, [pc, #512]	@ 0x536a0
	svc	0x00000000
	pop	{r4, pc}

/* ---- f_0534A4 @ 0x0534A4 (20 B) ---- */
	.section .t0534A4,"ax",%progbits
	.global _f0534A4
_f0534A4:
	push	{r4, lr}
	bl _a0528C8
	ldr	r0, [pc, #500]	@ 0x536a8
	svc	0x00000000
	pop	{r4, pc}

/* ---- f_0534B8 @ 0x0534B8 (20 B) ---- */
	.section .t0534B8,"ax",%progbits
	.global _f0534B8
_f0534B8:
	push	{r4, lr}
	bl _a052914
	ldr	r0, [pc, #480]	@ 0x536a8
	svc	0x00000000
	pop	{r4, pc}

/* ---- f_0534CC @ 0x0534CC (276 B) ---- */
	.section .t0534CC,"ax",%progbits
	.global _f0534CC
_f0534CC:
	subs	r2, r2, #1
	bcc _a0534E4
	ldrb	r3, [r1], #1
	subs	r2, r2, #1
	strb	r3, [r0], #1
	bcs _a0534D4
	bx	lr
	push	{r4}		@ (str r4, [sp, #-4]!)
	add	r2, r2, #7
	ldr	r4, [r0]
	bic	ip, r2, #7
	mov	r3, #0
	movs	r2, r4
	beq _a053518
	cmp	r2, r1
	bls _a053574
	add	r4, r1, ip
	cmp	r4, r2
	bhi _a05358C
	add	r4, r0, r3
	cmp	r4, r1
	strne	r1, [r0]
	addeq	ip, ip, r3
	movne	r0, r1
	cmp	r2, #0
	moveq	r1, #0
	streq	r1, [r0]
	beq _a053564
	add	r1, r0, ip
	cmp	r1, r2
	strne	r2, [r0]
	bne _a053564
	ldr	r1, [r2]
	str	r1, [r0]
	ldr	r1, [r2, #4]
	add	r1, r1, ip
	str	r1, [r0, #4]
	b _a053568
	str	ip, [r0, #4]
	mov	r0, #0
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	mov	r0, r4
	ldr	r4, [r4]
	ldr	r3, [r0, #4]
	add	r2, r0, r3
	cmp	r2, r1
	bls _a0534FC
	pop	{r4}		@ (ldr r4, [sp], #4)
	mvn	r0, #16
	bx	lr
	mov	ip, #0
	cmp	r0, #0
	mov	r2, ip
	push	{r4}		@ (str r4, [sp, #-4]!)
	beq _a0535D0
	ldr	r3, [r0]
	tst	r3, #1
	ldreq	r0, [r0, #4]
	movne	r0, #8
	cmp	r0, ip
	add	r2, r2, r0
	movhi	ip, r0
	bics	r0, r3, #1
	bne _a0535AC
	str	r2, [r1]
	pop	{r4}		@ (ldr r4, [sp], #4)
	mov	r0, ip
	bx	lr

/* ---- f_0535E0 @ 0x0535E0 (28 B) ---- */
	.section .t0535E0,"ax",%progbits
	.global _f0535E0
_f0535E0:
	mov	r1, r0
	ldr	r0, [pc, #-3548]	@ 0x52810
	b _a052A10
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #-3564]	@ 0x52810
	b _a0534E8

/* ---- f_0535FC @ 0x0535FC (76 B) ---- */
	.section .t0535FC,"ax",%progbits
	.global _f0535FC
_f0535FC:
	ldr	r2, [pc, #-3568]	@ 0x52814
	mov	r1, r0
	ldr	r2, [r2]
	cmp	r2, #0
	beq _a053618
	ldr	r0, [pc, #-3584]	@ 0x52818
	b _a052A10
	ldr	r0, [pc, #-3600]	@ 0x52810
	b _a052A10
	mov	r2, r1
	ldr	r1, [pc, #-3608]	@ 0x52814
	ldr	r1, [r1]
	cmp	r1, #0
	mov	r1, r0
	beq _a053640
	ldr	r0, [pc, #-3624]	@ 0x52818
	b _a0534E8
	ldr	r0, [pc, #-3640]	@ 0x52810
	b _a0534E8

/* ---- f_053648 @ 0x053648 (36 B) ---- */
	.section .t053648,"ax",%progbits
	.global _f053648
_f053648:
	ldr	r2, [pc, #-3636]	@ 0x5281c
	mov	r1, r0
	ldr	r2, [r2]
	cmp	r2, #0
	beq _a053664
	ldr	r0, [pc, #-3652]	@ 0x52820
	b _a052A10
	ldr	r0, [pc, #-3676]	@ 0x52810
	b _a052A10

/* ---- f_05366C @ 0x05366C (64 B) ---- */
	.section .t05366C,"ax",%progbits
	.global _f05366C
_f05366C:
	mov	r2, r1
	ldr	r1, [pc, #-3676]	@ 0x5281c
	ldr	r1, [r1]
	cmp	r1, #0
	mov	r1, r0
	beq _a05368C
	ldr	r0, [pc, #-3692]	@ 0x52820
	b _a0534E8
	ldr	r0, [pc, #-3716]	@ 0x52810
	b _a0534E8
	andscs	r5, r5, r8, lsl r7
	/* 53698: strdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208002F0
	andscs	r5, r5, r0, lsr r6
	/* 536A0: @ <UNDEFINED> instruction: 0x201556dc */
	.word 0x201556DC
	andscs	r5, r5, r4, asr #8
	/* 536A8: @ <UNDEFINED> instruction: 0x201555d8 */
	.word 0x201555D8

/* ---- f_0536AC @ 0x0536AC (352 B) ---- */
	.section .t0536AC,"ax",%progbits
	.global _f0536AC
_f0536AC:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r7, #0
	strb	r7, [r0, #10]
	mov	r9, r0
	ldr	sl, [r0, #4]
	add	r6, r0, #12
	ldrsb	r8, [r0, #11]
	ldr	fp, [pc, #368]	@ 0x53840
	ldrb	r5, [r6]
	cmp	r5, #254	@ 0xfe
	bge _a053800
	cmp	r5, #0
	beq _a0537F8
	ldr	r0, [pc, #348]	@ 0x53844
	add	r0, r0, r5, lsl #2
	ldr	r4, [r0, #-4]
	ldrb	r0, [r4, #5]
	tst	r0, #2
	beq _a053704
	mov	r1, r5
	mov	r0, r4
	bl _a0529B0
	mov	r1, r5
	mov	r0, r4
	bl _a0528C8
	mov	r0, #16
	cmp	sl, #3
	strb	r0, [r4, #5]
	bne _a05378C
	ldrsb	r0, [r4, #39]	@ 0x27
	cmp	r0, r8
	bge _a05377C
	ldr	r1, [r4]
	mvn	r0, #27
	str	r0, [r1]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	bne _a053758
	ldrsb	r0, [r4, #4]
	mov	r2, r5
	mov	r1, r4
	add	r0, r0, fp
	bl _a0527B0
	ldr	r0, [pc, #232]	@ 0x53848
	ldrb	r5, [r6]
	ldrsb	r1, [r4, #4]
	ldrsb	r0, [r0]
	cmp	r1, r0
	movlt	r0, #1
	movge	r0, #0
	orr	r7, r7, r0
	b _a0536D8
	ldrsb	r0, [r4, #4]
	cmp	r8, r0
	strble	r8, [r4, #4]
	ble _a053798
	cmp	r8, #0
	ldrbne	r0, [r4, #4]
	strbne	r0, [r9, #11]
	strb	r5, [r9, #10]
	ldr	r1, [sp, #4]
	ldrh	r0, [r4, #36]	@ 0x24
	strh	r1, [r4, #36]	@ 0x24
	strh	r0, [r9, #8]
	ldrb	r0, [r4, #9]
	cmp	r0, #0
	bne _a0537CC
	ldrsb	r0, [r4, #4]
	mov	r2, r5
	mov	r1, r4
	add	r0, r0, fp
	bl _a0527B0
	cmp	r7, #0
	bne _a0537EC
	ldrsb	r1, [r4, #4]
	ldr	r0, [pc, #104]	@ 0x53848
	ldrsb	r0, [r0]
	cmp	r1, r0
	movge	r0, #0
	bge _a0537F0
	mov	r0, #1
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	add	r6, r6, #1
	b _a0536CC
	add	sp, sp, #8
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_05380C @ 0x05380C (68 B) ---- */
	.section .t05380C,"ax",%progbits
	.global _f05380C
_f05380C:
	push	{r4, r5, r6, lr}
	mov	r5, #0
	ldr	r6, [pc, #48]	@ 0x5384c
	add	r1, r6, r0, lsl #2
	ldr	r2, [r1, #-4]
	mov	r1, r0
	mov	r0, r2
	ldrsh	r4, [r2, #8]
	strh	r5, [r2, #8]
	bl _a0536AC
	movs	r0, r4
	bne _a053818
	pop	{r4, r5, r6, pc}
	addscs	r7, r4, ip, asr #2
	addscs	r6, r4, r4, ror #22
	addcs	r0, r0, r3, lsl #6
	addscs	r6, r4, r8, lsl #31

/* ---- f_053850 @ 0x053850 (16 B) ---- */
	.section .t053850,"ax",%progbits
	.global _f053850
_f053850:
	/* 53850: @ <UNDEFINED> instruction: 0xf000b510 */
	.word 0xF000B510
	stcne	14, cr15, [r0, #-684]	@ 0xfffffd54
	svclt	0x0000bd10
	/* 5385C: @ <UNDEFINED> instruction: 0x0000ecbd */
	.word 0x0000ECBD

/* ---- f_053860 @ 0x053860 (96 B) ---- */
	.section .t053860,"ax",%progbits
	.global _f053860
_f053860:
	push	{r4, lr}
	asrs	r4, r1, #1
	eor	r4, r4, r3, lsr #1
	bpl _a05387C
	rsbs	r0, r0, #0
	rsb	r1, r1, #0
	subcc	r1, r1, #1
	tst	r3, r3
	bpl _a053890
	rsbs	r2, r2, #0
	rsb	r3, r3, #0
	subcc	r3, r3, #1
	bl _a0545BC
	tst	r4, #1073741824	@ 0x40000000
	beq _a0538A8
	rsbs	r0, r0, #0
	rsb	r1, r1, #0
	subcc	r1, r1, #1
	tst	r4, #-2147483648	@ 0x80000000
	beq _a0538BC
	rsbs	r2, r2, #0
	rsb	r3, r3, #0
	subcc	r3, r3, #1
	pop	{r4, pc}

/* ---- f_0538C0 @ 0x0538C0 (36 B) ---- */
	.section .t0538C0,"ax",%progbits
	.global _f0538C0
_f0538C0:
	/* 538C0: @ <UNDEFINED> instruction: 0x4604b510 */
	.word 0x4604B510
	/* 538C4: @ <UNDEFINED> instruction: 0xffc4f7ff */
	.word 0xFFC4F7FF
	stcpl	8, cr6, [r0, #-0]
	strle	r0, [r2, #-1728]	@ 0xfffff940
	eoreq	pc, r0, r4, lsl #2
	/* 538D4: @ <UNDEFINED> instruction: 0x4620bd10 */
	.word 0x4620BD10
	andeq	fp, r0, r0, lsl sp
	add	ip, pc, #1
	bx	ip

/* ---- f_0538E4 @ 0x0538E4 (40 B) ---- */
	.section .t0538E4,"ax",%progbits
	.global _f0538E4
_f0538E4:
	ldrlt	fp, [ip, #-1039]	@ 0xfffffbf1
	bge _a1E650C
	/* 538EC: @ <UNDEFINED> instruction: 0x4669447b */
	.word 0x4669447B
	stmdals	r5, {ip, pc}
	/* 538F4: blx	0xfebcf900 */
	.word 0xFAADF001
	strbtmi	r2, [r9], -r0
	/* 538FC: blx	0xfef8f908 */
	.word 0xFABCF001
	/* 53900: @ <UNDEFINED> instruction: 0xf85dbc1c */
	.word 0xF85DBC1C
	andeq	pc, r0, r4, lsl fp	@ <UNPREDICTABLE>
	andeq	r1, r0, r9, lsl #11

/* ---- f_05390C @ 0x05390C (800 B) ---- */
	.section .t05390C,"ax",%progbits
	.global _f05390C
_f05390C:
	ldrlt	fp, [ip, #-1039]	@ 0xfffffbf1
	bge _a213948
	andle	r9, r1, r0
	/* 53918: cdpne	4, 4, cr4, cr0, cr0, {1} */
	.word 0x1E404420
	ldrbtmi	r4, [fp], #-2823	@ 0xfffff4f9
	andls	r4, r1, r9, ror #12
	/* 53924: @ <UNDEFINED> instruction: 0xf0019806 */
	.word 0xF0019806
	/* 53928: @ <UNDEFINED> instruction: 0x2c00fa94 */
	.word 0x2C00FA94
	strbtmi	sp, [r9], -r3
	/* 53930: @ <UNDEFINED> instruction: 0xf0012000 */
	.word 0xF0012000
	/* 53934: @ <UNDEFINED> instruction: 0xbc1cfaa1 */
	.word 0xBC1CFAA1
	/* 53938: blx	0x591ab6 */
	.word 0xFB14F85D
	andeq	r1, r0, r1, ror #10
	/* 53940: @ <UNDEFINED> instruction: 0x4604b570 */
	.word 0x4604B570
	stmdavs	r0, {r0, r2, r7, r8, fp, sp, lr}
	strle	r0, [r1, #-1729]	@ 0xfffff93f
	and	r2, r0, r0, lsr r6
	strbeq	r2, [r0, r0, lsr #12]
	ldcllt	0, cr13, [r0, #-28]!	@ 0xffffffe4
	/* 53958: ldrdcs	lr, [r1, -r4] */
	.word 0x2101E9D4
	/* 5395C: @ <UNDEFINED> instruction: 0x47904630 */
	.word 0x47904630
	mcrrne	10, 2, r6, r0, cr0
	/* 53964: cdpne	2, 6, cr6, cr13, cr0, {1} */
	.word 0x1E6D6220
	/* 53968: cfldr64lt	mvdx13, [r0, #-984]!	@ 0xfffffc28 */
	.word 0xBD70D5F6
	/* 5396C: @ <UNDEFINED> instruction: 0x4604b570 */
	.word 0x4604B570
	stmdavc	r0, {r0, r2, r7, r8, fp, sp, lr}
	smlabtle	r7, r0, r7, r0
	ldmib	r4, {r4, r5, r6, r8, sl, fp, ip, sp, pc}^
	eorcs	r2, r0, r1, lsl #2
	/* 53980: bvs	0x8657c8 */
	.word 0x6A204790
	eorvs	r1, r0, #64, 24	@ 0x4000
	ldrble	r1, [r6, #3693]!	@ 0xe6d
	ldrblt	fp, [r0, #-3440]!	@ 0xfffff290
	strmi	r4, [r5], -ip, lsl #12
	andle	r2, r5, r1, lsl #20
	streq	r7, [r0], r8, lsr #16
	stmibvs	sl!, {r8, sl, ip, lr, pc}^
	and	r2, r2, r0, lsl #6
	and	r2, r5, r1, lsl #6
	addsmi	r1, r3, #23296	@ 0x5b00
	/* 539AC: sfmpl	f5, 3, [r0], #8 */
	.word 0x5CE0D202
	/* 539B0: mvnsle	r2, r0, lsl #16 */
	.word 0xD1F92800
	stmiane	r6!, {r3, r5, r7, r8, fp, sp, lr}^
	/* 539B8: @ <UNDEFINED> instruction: 0x61a81ac0 */
	.word 0x61A81AC0
	ldrmi	r6, [r8], #-2600	@ 0xfffff5d8
	strtmi	r6, [r8], -r8, lsr #4
	/* 539C4: @ <UNDEFINED> instruction: 0xffbcf7ff */
	.word 0xFFBCF7FF
	ldmib	r5, {r2, sp, lr, pc}^
	/* 539CC: @ <UNDEFINED> instruction: 0xf8142101 */
	.word 0xF8142101
	ldrmi	r0, [r0, r1, lsl #22]
	/* 539D4: mvnsle	r4, #180, 4	@ 0x4000000b */
	.word 0xD3F842B4
	/* 539D8: @ <UNDEFINED> instruction: 0xf7ff4628 */
	.word 0xF7FF4628
	ldcllt	15, cr15, [r0, #-796]!	@ 0xfffffce4
	mvnsmi	lr, sp, lsr #18
	strcs	r4, [r0, #-1664]	@ 0xfffff980
	ldmdbcs	r5!, {r4, fp, sp, lr}^
	ldrge	r4, [r4], -r1, asr #12
	/* 539F0: vshr.u32	d13, d1, #17 */
	.word 0xF3AFD011
	stmdacs	r0, {pc}
	submi	sp, r0, #8192	@ 0x2000
	and	sl, r8, r1, lsl r6
	/* 53A00: ldrdne	pc, [r0], -r8 */
	.word 0x1000F8D8
	strle	r0, [r1, #-1930]	@ 0xfffff876
	and	sl, r2, pc, lsl #12
	strle	r0, [r4, #-1865]	@ 0xfffff8b7
	strcs	sl, [r1, #-1550]	@ 0xfffff9f2
	/* 53A14: vaddl.u32	q7, d15, d1 */
	.word 0xF3AFE001
	strcs	r8, [r0], #-0
	streq	pc, [r4, -r8, lsl #2]!
	/* 53A20: @ <UNDEFINED> instruction: 0xf001e004 */
	.word 0xF001E004
	/* 53A24: teqcc	r0, r4, asr sl */
	.word 0x3130EA54
	/* 53A28: cfstr64ne	mvdx5, [r4], #-228	@ 0xffffff1c */
	.word 0x1C645539
	/* 53A2C: mvnsle	r2, r0, lsl #16 */
	.word 0xD1F82800
	ldrtmi	r4, [r2], -fp, lsr #12
	strbmi	r4, [r0], -r1, lsr #12
	ldrhmi	lr, [r0, #141]!	@ 0x8d
	svclt	0x00a2f000
	andeq	r0, r0, r0
	andeq	r0, r0, sp, lsr #32
	andeq	r0, r0, fp, lsr #32
	andeq	r0, r0, r0, lsr #32
	mvnsmi	lr, sp, lsr #18
	ldclne	6, cr4, [r2, #512]	@ 0x200
	andeq	pc, r7, #34	@ 0x22
	ldmib	r2, {r8, sl, sp}^
	ldmibcs	r5!, {r9}^
	andsle	sl, r4, r5, lsl r6
	/* 53A68: @ <UNDEFINED> instruction: 0xf1721e01 */
	.word 0xF1721E01
	ble _a1D3E74
	/* 53A70: bl	0xff45c678 */
	.word 0xEBD02300
	/* 53A74: bl	0x1913a88 */
	.word 0xEB630003
	ldrge	r0, [r1], -r2, lsl #4
	/* 53A7C: @ <UNDEFINED> instruction: 0xf8d8e008 */
	.word 0xF8D8E008
	streq	r1, [fp, r0]
	/* 53A84: strge	sp, [pc], -r1, lsl #10 */
	.word 0xA60FD501
	strbeq	lr, [r9, -r2]
	strge	sp, [lr], -r1, lsl #10
	ldrmi	r2, [r1], -r1, lsl #10
	/* 53A94: @ <UNDEFINED> instruction: 0xf1082400 */
	.word 0xF1082400
	and	r0, r4, r4, lsr #14
	svc	0x0026f000
	ldrpl	r3, [sl, #-560]!	@ 0xfffffdd0
	/* 53AA4: b	0x145ac3c */
	.word 0xEA501C64
	/* 53AA8: mvnsle	r0, r1, lsl #4 */
	.word 0xD1F70201
	ldrtmi	r4, [r2], -fp, lsr #12
	strbmi	r4, [r0], -r1, lsr #12
	ldrhmi	lr, [r0, #141]!	@ 0x8d
	svclt	0x0064f000
	andeq	r0, r0, r0
	andeq	r0, r0, sp, lsr #32
	andeq	r0, r0, fp, lsr #32
	andeq	r0, r0, r0, lsr #32
	/* 53ACC: @ <UNDEFINED> instruction: 0x4604b570 */
	.word 0x4604B570
	strtmi	r4, [r1], -sp, lsl #12
	/* 53AD4: vqshrun.s64	d6, q0, #17 */
	.word 0xF3AF6810
	stmdahi	r1!, {pc}
	strle	r0, [r2, #-1289]	@ 0xfffffaf7
	ldrbtmi	r4, [sl], #-2575	@ 0xfffff5f1
	/* 53AE4: bmi	0x40baf4 */
	.word 0x4A0EE002
	andcc	r4, lr, #2046820352	@ 0x7a000000
	/* 53AEC: @ <UNDEFINED> instruction: 0xf1042100 */
	.word 0xF1042100
	and	r0, r5, r4, lsr #6
	/* 53AF4: streq	pc, [pc], -r0 */
	.word 0x060FF000
	/* 53AF8: vldrpl.16	s0, [r6]	@ <UNPREDICTABLE> */
	.word 0x5D960900
	/* 53AFC: cfstrdne	mvd5, [r9], {94}	@ 0x5e */
	.word 0x1C49545E
	/* 53B00: mvnsle	r2, r0, lsl #16 */
	.word 0xD1F72800
	movwcs	r7, #2080	@ 0x820
	strle	r0, [r4, #-1792]	@ 0xfffff900
	andle	r2, r2, r0, ror sp
	movwcs	fp, #8457	@ 0x2109
	/* 53B14: @ <UNDEFINED> instruction: 0x46203211 */
	.word 0x46203211
	ldrhtmi	lr, [r0], #-141	@ 0xffffff73
	svclt	0x0032f000
	eoreq	r8, sp, r6, lsl #30
	svcpl	0x00f0e92d
	strmi	r4, [r4], -r9, lsl #13
	beq _a08FC70
	/* 53B30: ldrsblt	pc, [r4, #-143]!	@ 0xffffff71	@ <UNPREDICTABLE> */
	.word 0xB174F8DF
	/* 53B34: @ <UNDEFINED> instruction: 0xf8c044fb */
	.word 0xF8C044FB
	strtmi	sl, [r0], -r0, lsr #32
	strmi	r6, [r8, r1, ror #17]
	rsbsle	r2, r4, r0, lsl #16
	andle	r2, r6, r5, lsr #16
	/* 53B48: ldrdcs	lr, [r1, -r4] */
	.word 0x2101E9D4
	/* 53B4C: bvs	0x865994 */
	.word 0x6A204790
	eorvs	r1, r0, #64, 24	@ 0x4000
	/* 53B54: @ <UNDEFINED> instruction: 0x2600e7f1 */
	.word 0x2600E7F1
	/* 53B58: @ <UNDEFINED> instruction: 0x4620465f */
	.word 0x4620465F
	strmi	r6, [r8, r1, ror #17]
	strmi	r2, [r5], -r0, lsr #16
	/* 53B64: fldmdbxcs	r1!, {d13-d15}	@ Deprecated */
	.word 0x2D31DB07
	ldmdbne	r8!, {r0, r2, r9, ip, lr, pc}^
	stceq	8, cr15, [r0], #-64	@ 0xffffffc0
	movwmi	fp, #24840	@ 0x6108
	/* 53B74: @ <UNDEFINED> instruction: 0x07b0e7f1 */
	.word 0x07B0E7F1
	/* 53B78: @ <UNDEFINED> instruction: 0xf026d501 */
	.word 0xF026D501
	/* 53B7C: @ <UNDEFINED> instruction: 0xf8c40604 */
	.word 0xF8C40604
	smladcs	r0, ip, r0, sl
	andsge	pc, r8, r4, asr #17
	andle	r2, r9, sl, lsr #26
	/* 53B8C: @ <UNDEFINED> instruction: 0xf00e4628 */
	.word 0xF00E4628
	/* 53B90: teqlt	r8, #188, 24	@ 0xbc00	@ <UNPREDICTABLE> */
	.word 0xB338FCBC
	stmeq	r7, {r2, r8, r9, fp, sp, lr, pc}
	/* 53B98: @ <UNDEFINED> instruction: 0xf8c83d30 */
	.word 0xF8C83D30
	ands	r5, r9, r8, lsl r0
	/* 53BA0: blne	0x191d0c */
	.word 0x1B04F859
	bl _a16542C
	orrsvs	r0, r1, r7, lsl #5
	strmi	r6, [r8, r1, ror #17]
	strmi	r2, [r5], -r1, lsl #30
	stmibvs	r0!, {r3, r4, r8, ip, lr, pc}^
	/* 53BB8: ble	0x85dbc0 */
	.word 0xDA202800
	strteq	pc, [r0], -r6, lsr #32
	/* 53BC0: @ <UNDEFINED> instruction: 0xf8d8e01d */
	.word 0xF8D8E01D
	bl _a053C2C
	bl _a193DD0
	ldmdacc	r0!, {r6}
	andseq	pc, r8, r8, asr #17
	stmiavs	r1!, {r5, r9, sl, lr}^
	strmi	r4, [r5], -r8, lsl #15
	ldc2	0, cr15, [r5], {14}
	/* 53BE0: mvnle	r2, r0, lsl #16 */
	.word 0xD1EE2800
	andle	r2, sl, r1, lsl #30
	/* 53BE8: tstle	r8, lr, lsr #26 */
	.word 0xD1082D2E
	stmiavs	r1!, {r5, r9, sl, lr}^
	/* 53BF0: ldclne	7, cr4, [pc], #-544	@ 0x539d8 */
	.word 0x1C7F4788
	svccs	0x00024605
	strteq	pc, [r0], -r6, asr #32
	stmibvs	r0!, {r2, r6, r7, r8, r9, fp, ip, lr, pc}
	ble _a11DC08
	/* 53C04: @ <UNDEFINED> instruction: 0xf0464240 */
	.word 0xF0464240
	lslvs	r0, r1, #12
	/* 53C0C: strdle	r0, [r1], -r0	@ <UNPREDICTABLE> */
	.word 0xD00107F0
	ldreq	pc, [r0], -r6, lsr #32
	andle	r2, fp, ip, ror #26
	andle	r2, r9, r8, ror #26
	eorsle	r2, r9, ip, asr #26
	eorsle	r2, r5, sl, ror #26
	eorsle	r2, r5, r4, ror sp
	eorsle	r2, r3, sl, ror sp

/* ---- f_053C2C @ 0x053C2C (108 B) ---- */
	.section .t053C2C,"ax",%progbits
	.global _f053C2C
_f053C2C:
	eors	lr, r8, r6, lsl r0
	/* 53C30: strtmi	r6, [pc], -r1, ror #17 */
	.word 0x462F68E1
	strmi	r4, [r8, r0, lsr #12]
	/* 53C38: @ <UNDEFINED> instruction: 0x460542b8 */
	.word 0x460542B8
	svccs	0x006cd109
	/* 53C40: vst4.8	{d29-d32}, [pc :128], r6 */
	.word 0xF44FD026
	stmiavs	r1!, {r7, sp, lr}^
	strtmi	r4, [r0], -r6, lsl #6
	strmi	r4, [r5], -r8, lsl #15
	svccs	0x006ce004
	/* 53C54: vst4.8	{d29-d32}, [pc :64], sl */
	.word 0xF44FD01A
	movwmi	r7, #24704	@ 0x6080
	/* 53C5C: @ <UNDEFINED> instruction: 0xf1a5b30d */
	.word 0xF1A5B30D
	ldmdacs	r9, {r0, r6}
	strcc	sp, [r0, #-2050]!	@ 0xfffff7fe
	strvs	pc, [r0], -r6, asr #8
	strtmi	r4, [r9], -sl, asr #12
	eorvs	r4, r6, r0, lsr #12
	/* 53C74: @ <UNDEFINED> instruction: 0xf7ad464e */
	.word 0xF7AD464E
	orrlt	pc, r0, r1, lsr r8	@ <UNPREDICTABLE>
	andle	r2, fp, r1, lsl #16
	/* 53C80: @ <UNDEFINED> instruction: 0xf0261df6 */
	.word 0xF0261DF6
	/* 53C84: cps	#7 */
	.word 0xF1000007
	ldrb	r0, [r6, -r8, lsl #18]
	strb	r2, [r4, r0, asr #32]!
	ldrb	r2, [r8, r0, lsl #1]
	ldrb	r2, [r6, r0]

/* ---- f_053C98 @ 0x053C98 (20 B) ---- */
	.section .t053C98,"ax",%progbits
	.global _f053C98
_f053C98:
	stmdbeq	r4, {r1, r2, r8, ip, sp, lr, pc}
	strtmi	lr, [r8], -sp, asr #14
	/* 53CA0: bvs	0x88d9f0 */
	.word 0x6A20E752
	svcls	0x00f0e8bd
	/* 53CA8: ldrdeq	r8, [sp], -ip	@ <UNPREDICTABLE> */
	.word 0x002D8EDC

/* ---- f_053CAC @ 0x053CAC (44 B) ---- */
	.section .t053CAC,"ax",%progbits
	.global _f053CAC
_f053CAC:
	/* 53CAC: @ <UNDEFINED> instruction: 0x4606b570 */
	.word 0x4606B570
	/* 53CB0: stc2	0, cr15, [r0], {0} */
	.word 0xFC80F000
	strmi	r6, [r5], -r4, lsl #16
	andcs	r4, sl, #48, 12	@ 0x3000000
	/* 53CBC: @ <UNDEFINED> instruction: 0xf7f92100 */
	.word 0xF7F92100
	eorvs	lr, ip, r4, lsr #25
	push	{r4, r5, r6, r8, sl, fp, ip, sp, pc}
	/* 53CC8: @ <UNDEFINED> instruction: 0x469b4ff0 */
	.word 0x469B4FF0
	/* 53CCC: @ <UNDEFINED> instruction: 0xf04f4616 */
	.word 0xF04F4616
	sbclt	r0, r1, r1, lsl #18
	andls	r9, r0, r0, lsr #2

/* ---- f_053CD8 @ 0x053CD8 (232 B) ---- */
	.section .t053CD8,"ax",%progbits
	.global _f053CD8
_f053CD8:
	stmdbeq	r1, {r0, r3, r5, r7, r8, ip, sp, lr, pc}
	/* 53CDC: @ <UNDEFINED> instruction: 0xf85da820 */
	.word 0xF85DA820
	/* 53CE0: @ <UNDEFINED> instruction: 0xf8505029 */
	.word 0xF8505029
	sbc	r0, r6, r9, lsr #32
	rsbeq	lr, sl, pc, asr #20
	stmdane	ip!, {r4, r5, r6, r8, r9, lr}
	bicvc	lr, sl, pc, asr sl
	/* 53CF4: blne	0xfe0880fc */
	.word 0x1B80D100
	/* 53CF8: @ <UNDEFINED> instruction: 0x4621465a */
	.word 0x4621465A
	strtmi	r1, [r8], -r7, lsr #16
	stmdacs	r0, {r4, r7, r8, r9, sl, lr}
	ldrtmi	sp, [r0], -lr, lsl #26
	/* 53D08: tsteq	r5, r6, asr #20 */
	.word 0x0105EA46
	rsble	r0, r5, r9, lsl #15
	stmdavc	r9!, {r1, r5, fp, ip, sp, lr}
	/* 53D14: @ <UNDEFINED> instruction: 0xf8051e40 */
	.word 0xF8051E40
	/* 53D18: @ <UNDEFINED> instruction: 0xf8042b01 */
	.word 0xF8042B01
	/* 53D1C: mvnsle	r1, r1, lsl #22 */
	.word 0xD1F71B01
	/* 53D20: blne	0xfe95abdc */
	.word 0x1BA41BAD
	/* 53D24: @ <UNDEFINED> instruction: 0x4639465a */
	.word 0x4639465A
	ldrmi	r4, [r0, r0, lsr #12]
	/* 53D2C: stcle	8, cr2, [r3, #-0] */
	.word 0xDD232800
	/* 53D30: @ <UNDEFINED> instruction: 0x4639465a */
	.word 0x4639465A
	ldrmi	r4, [r0, r8, lsr #12]
	stcle	8, cr2, [lr, #-0]
	/* 53D3C: b	0x11e5604 */
	.word 0xEA464630
	streq	r0, [r9, r5, lsl #2]
	ldmdavc	sl!, {r0, r4, r6, ip, lr, pc}
	/* 53D48: cdpne	8, 4, cr7, cr0, cr9, {1} */
	.word 0x1E407829
	/* 53D4C: blcs	0xd1d68 */
	.word 0x2B01F805
	/* 53D50: blne	0xd1d74 */
	.word 0x1B01F807
	/* 53D54: blne	0xfebc8538 */
	.word 0x1BADD1F7
	/* 53D58: @ <UNDEFINED> instruction: 0x46301bbf */
	.word 0x46301BBF
	/* 53D5C: tsteq	r4, r6, asr #20 */
	.word 0x0104EA46
	suble	r0, r9, r9, lsl #15
	stmdavc	r1!, {r1, r3, r4, r5, fp, ip, sp, lr}
	/* 53D68: @ <UNDEFINED> instruction: 0xf8041e40 */
	.word 0xF8041E40
	/* 53D6C: @ <UNDEFINED> instruction: 0xf8072b01 */
	.word 0xF8072B01
	/* 53D70: mvnsle	r1, r1, lsl #22 */
	.word 0xD1F71B01
	/* 53D74: blne	0xff01ac0c */
	.word 0x1BBF1BA4
	/* 53D78: b	0x11e5644 */
	.word 0xEA464631
	/* 53D7C: blne	0xfee54594 */
	.word 0x1BB80204
	umaalle	r0, r0, r2, r7
	stmdavc	r2!, {r0, r1, fp, ip, sp, lr}
	/* 53D88: @ <UNDEFINED> instruction: 0xf8041e49 */
	.word 0xF8041E49
	/* 53D8C: @ <UNDEFINED> instruction: 0xf8003b01 */
	.word 0xF8003B01
	/* 53D90: mvnsle	r2, r1, lsl #22 */
	.word 0xD1F72B01
	/* 53D94: blne	0xfe22564c */
	.word 0x1B87462C
	ldrtmi	r4, [r4], #-1720	@ 0xfffff948
	/* 53D9C: @ <UNDEFINED> instruction: 0x4641465a */
	.word 0x4641465A
	ldrmi	r4, [r0, r0, lsr #12]
	/* 53DA4: blle	0xffe5ddac */
	.word 0xDBF82800
	/* 53DA8: @ <UNDEFINED> instruction: 0x4641465a */
	.word 0x4641465A
	/* 53DAC: @ <UNDEFINED> instruction: 0x46381bbf */
	.word 0x46381BBF
	stmdacs	r0, {r4, r7, r8, r9, sl, lr}
	/* 53DB4: @ <UNDEFINED> instruction: 0x4630dcf8 */
	.word 0x4630DCF8
	/* 53DB8: tsteq	r4, r6, asr #20 */
	.word 0x0104EA46
	/* 53DBC: b	0x1424860 */
	.word 0xEA4F42A7

/* ---- f_053DC0 @ 0x053DC0 (200 B) ---- */
	.section .t053DC0,"ax",%progbits
	.global _f053DC0
_f053DC0:
	stmdble	lr!, {r0, r7, r8, ip, sp, lr}
	ldmdavc	sl!, {r0, r4, r5, r8, r9, ip, sp, pc}
	/* 53DC8: cdpne	8, 4, cr7, cr0, cr1, {1} */
	.word 0x1E407821
	/* 53DCC: blcs	0xd1de4 */
	.word 0x2B01F804
	/* 53DD0: blne	0xd1df4 */
	.word 0x1B01F807
	/* 53DD4: blne	0xfe9885b8 */
	.word 0x1BA4D1F7
	/* 53DD8: @ <UNDEFINED> instruction: 0xe7de1bbf */
	.word 0xE7DE1BBF
	stmdavs	r9!, {r1, r5, fp, sp, lr}
	strgt	r1, [r4, #-3840]	@ 0xfffff100
	/* 53DE4: mvnsle	ip, r2, lsl #8 */
	.word 0xD1F9C402
	ldmdavs	sl!, {r1, r3, r4, r7, r8, r9, sl, sp, lr, pc}
	svcne	0x00006829
	strgt	ip, [r2, -r4, lsl #10]
	/* 53DF4: @ <UNDEFINED> instruction: 0xe7aed1f9 */
	.word 0xE7AED1F9
	stmdavs	r1!, {r1, r3, r4, r5, fp, sp, lr}
	strgt	r1, [r4], #-3840	@ 0xfffff100
	/* 53E00: mvnsle	ip, r2, lsl #14 */
	.word 0xD1F9C702
	stmdavs	r3, {r1, r2, r4, r5, r7, r8, r9, sl, sp, lr, pc}
	svcne	0x00096822
	andgt	ip, r4, r8, lsl #8
	/* 53E10: @ <UNDEFINED> instruction: 0xe7bfd1f9 */
	.word 0xE7BFD1F9
	stmdavs	r1!, {r1, r3, r4, r5, fp, sp, lr}
	strgt	r1, [r4], #-3840	@ 0xfffff100
	/* 53E1C: mvnsle	ip, r2, lsl #14 */
	.word 0xD1F9C702
	/* 53E20: ldrdlt	lr, [r9, #121]!	@ 0x79 */
	.word 0xB1E9E7D9
	/* 53E24: mulcs	r0, r8, r8 */
	.word 0x2000F898
	/* 53E28: cdpne	8, 4, cr7, cr0, cr1, {1} */
	.word 0x1E407821
	/* 53E2C: blcs	0xd1e44 */
	.word 0x2B01F804
	/* 53E30: blne	0xd1e58 */
	.word 0x1B01F808
	/* 53E34: @ <UNDEFINED> instruction: 0x4631d1f6 */
	.word 0x4631D1F6
	/* 53E38: blne	0x185acd0 */
	.word 0x1B601BA4
	stmib	r4, {r0, ip, sp, lr, pc}
	/* 53E40: bl	0xfeadb748 */
	.word 0xEBAA1E40
	/* 53E44: dvfnee	f0, f1, f0 */
	.word 0x1E490100
	/* 53E48: lfmle	f4, 4, [r6, #-544]	@ 0xfffffde0 */
	.word 0xDD164288
	/* 53E4C: vldrle.16	s4, [r0, #-20]	@ 0xffffffec	@ <UNPREDICTABLE> */
	.word 0xDD10290A
	/* 53E50: @ <UNDEFINED> instruction: 0xf84daa20 */
	.word 0xF84DAA20
	/* 53E54: @ <UNDEFINED> instruction: 0xf8425029 */
	.word 0xF8425029
	/* 53E58: @ <UNDEFINED> instruction: 0xf1090029 */
	.word 0xF1090029
	ands	r0, r8, r1, lsl #18
	/* 53E60: ldrdcs	pc, [r0], -r8 */
	.word 0x2000F8D8
	svcne	0x00006821
	/* 53E68: @ <UNDEFINED> instruction: 0xf848c404 */
	.word 0xF848C404
	/* 53E6C: mvnsle	r1, r4, lsl #22 */
	.word 0xD1F71B04
	stmdacs	sl, {r0, r5, r6, r7, r8, r9, sl, sp, lr, pc}
	pkhbtmi	sp, r2, r0, lsl #26
	stmdacs	sl, {r1, r2, r4, r5, r8, r9, sl, sp, lr, pc}
	/* 53E7C: bge	0x88b2a0 */
	.word 0xAA20DD07
	eormi	pc, r9, sp, asr #16
	eorne	pc, r9, r2, asr #16

/* ---- f_053E88 @ 0x053E88 (4 B) ---- */
	.section .t053E88,"ax",%progbits
	.global _f053E88
_f053E88:
	stmdbeq	r1, {r0, r3, r8, ip, sp, lr, pc}

/* ---- f_053E8C @ 0x053E8C (204 B) ---- */
	.section .t053E8C,"ax",%progbits
	.global _f053E8C
_f053E8C:
	stmdbcs	sl, {r0, r1, r4, r5, r6, r7, r8, r9, sl, sp, lr, pc}
	strtmi	sp, [r5], -r2, lsl #26
	str	r4, [r7, -sl, lsl #13]!
	svceq	0x0000f1b9
	svcge	0x001cf47f
	pop	{r0, r6, ip, sp, pc}
	push	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	/* 53EA8: @ <UNDEFINED> instruction: 0x469947f0 */
	.word 0x469947F0
	/* 53EAC: strmi	r4, [r6], -pc, lsl #12 */
	.word 0x4606460F
	eorsle	r0, r9, r4, lsl r0
	eorsle	r2, r7, r0, lsl #30
	stmdble	r1, {r1, r3, r8, r9, sl, fp, sp}
	/* 53EBC: @ <UNDEFINED> instruction: 0xff03f7ff */
	.word 0xFF03F7FF
	/* 53EC0: @ <UNDEFINED> instruction: 0x46351e7f */
	.word 0x46351E7F
	stmdapl	r4, {r0, r1, r2, r8, r9, fp, ip, sp, lr, pc}
	/* 53EC8: strtmi	lr, [pc], -ip, lsr #32 */
	.word 0x462FE02C
	and	r4, r0, r5, lsr #8
	adcsmi	r1, r7, #64512	@ 0xfc00
	strbmi	sp, [sl], -r5, lsl #6
	ldrtmi	r4, [r8], -r9, lsr #12
	stmdacs	r0, {r4, r7, r8, r9, sl, lr}
	/* 53EE0: b	0x118b2c0 */
	.word 0xEA44DCF6
	ldmdbne	fp!, {r0, r2}
	andle	r0, ip, r0, lsl #15
	ands	r2, r7, r0, lsl #2
	/* 53EF0: blne	0x2d9f9c */
	.word 0x1B0A1829
	and	r6, r2, pc, lsl #16
	/* 53EF8: tstpl	r1, r1, lsl r8 */
	.word 0x51116811
	addsmi	r1, sl, #18432	@ 0x4800
	/* 53F00: sfmne	f5, 1, [r0, #-1000]	@ 0xfffffc18 */
	.word 0x1D00D2FA
	adcmi	r5, r0, #-1073741819	@ 0xc0000005
	ldrb	sp, [r1, ip, lsl #4]!
	stmdavc	r2, {r3, r5, r6, fp, ip}
	stmdavc	r7, {r0, sp, lr, pc}
	/* 53F14: blne	0x69338 */
	.word 0x1B005507
	rscsle	r4, sl, #152, 4	@ 0x80000009
	strpl	r1, [r2, #-3145]	@ 0xfffff3b7
	/* 53F20: mvnsle	r4, #268435466	@ 0x1000000a */
	.word 0xD3F342A1
	bicsle	r4, r0, #289406976	@ 0x11400000
	/* 53F28: @ <UNDEFINED> instruction: 0x87f0e8bd */
	.word 0x87F0E8BD
	add	ip, pc, #1
	bx	ip
	/* 53F34: @ <UNDEFINED> instruction: 0x4605b530 */
	.word 0x4605B530
	strtmi	r4, [sl], -fp, lsl #12
	/* 53F3C: blmi	0xd1f90 */
	.word 0x4B01F813
	/* 53F40: bleq	0xd1f90 */
	.word 0x0B01F812
	adcmi	fp, r0, #8, 2
	ldrshlt	sp, [ip, -r8]
	andle	r2, r2, r0, lsl #16
	ldrb	r1, [r1, sp, ror #24]!
	ldclt	6, cr4, [r0, #-160]!	@ 0xffffff60

/* ---- f_053F58 @ 0x053F58 (28 B) ---- */
	.section .t053F58,"ax",%progbits
	.global _f053F58
_f053F58:
	movweq	lr, #6720	@ 0x1a40
	/* 53F5C: @ <UNDEFINED> instruction: 0x079bb510 */
	.word 0x079BB510
	bcs _a1883A4
	ldmdagt	r0, {r0, r2, r3, r8, r9, ip, lr, pc}
	svcne	0x0012c908
	smlalsle	r4, r8, ip, r2
	/* 53F70: blt	0x6c27f8 */
	.word 0xBA19BA20

/* ---- f_053F74 @ 0x053F74 (68 B) ---- */
	.section .t053F74,"ax",%progbits
	.global _f053F74
_f053F74:
	stmdble	r1, {r3, r7, r9, lr}
	ldclt	0, cr2, [r0, #-4]
	rscscc	pc, pc, pc, asr #32
	/* 53F80: tstlt	sl, r0, lsl sp */
	.word 0xB11ABD10
	/* 53F84: ldrdle	r0, [r3], -r3 */
	.word 0xD00307D3
	and	r1, r7, r2, asr ip
	ldclt	0, cr2, [r0, #-0]
	/* 53F90: blcc	0xd1fd8 */
	.word 0x3B01F810
	/* 53F94: blmi	0xd1fe0 */
	.word 0x4B01F811
	/* 53F98: tstle	r7, fp, lsl fp */
	.word 0xD1071B1B
	/* 53F9C: blcc	0xd1fe4 */
	.word 0x3B01F810
	/* 53FA0: blmi	0xd1fec */
	.word 0x4B01F811
	/* 53FA4: tstle	r1, fp, lsl fp */
	.word 0xD1011B1B
	/* 53FA8: @ <UNDEFINED> instruction: 0xd1f11e92 */
	.word 0xD1F11E92
	ldclt	6, cr4, [r0, #-96]	@ 0xffffffa0
	add	ip, pc, #1
	bx	ip

/* ---- f_053FB8 @ 0x053FB8 (92 B) ---- */
	.section .t053FB8,"ax",%progbits
	.global _f053FB8
_f053FB8:
	movweq	lr, #6720	@ 0x1a40
	ldrlt	r4, [r0, #-1538]!	@ 0xfffff9fe
	/* 53FC0: @ <UNDEFINED> instruction: 0xd10f079b */
	.word 0xD10F079B
	strcc	pc, [r1], #-79	@ 0xffffffb1
	andgt	lr, r8, #0
	/* 53FCC: blx	0xff1863f4 */
	.word 0xFAC4C908
	/* 53FD0: cfstr32cs	mvfx15, [r0, #-332]	@ 0xfffffeb4 */
	.word 0x2D00F553
	/* 53FD4: @ <UNDEFINED> instruction: 0xf013d0f9 */
	.word 0xF013D0F9
	/* 53FD8: @ <UNDEFINED> instruction: 0xf80201ff */
	.word 0xF80201FF
	andle	r1, sp, r1, lsl #22
	/* 53FE0: @ <UNDEFINED> instruction: 0xe7f80a1b */
	.word 0xE7F80A1B
	/* 53FE4: blcc	0xd2030 */
	.word 0x3B01F811
	/* 53FE8: @ <UNDEFINED> instruction: 0xf8022b00 */
	.word 0xF8022B00
	andle	r3, r5, r1, lsl #22
	/* 53FF0: blcc	0xd203c */
	.word 0x3B01F811
	/* 53FF4: @ <UNDEFINED> instruction: 0xf8022b00 */
	.word 0xF8022B00
	/* 53FF8: mvnsle	r3, r1, lsl #22 */
	.word 0xD1F33B01
	mcrrne	13, 3, fp, r2, cr0
	/* 54000: @ <UNDEFINED> instruction: 0xf810e002 */
	.word 0xF810E002
	/* 54004: cmnlt	r9, r1, lsl #22 */
	.word 0xB1691B01
	/* 54008: mvnsle	r0, r1, lsl #15 */
	.word 0xD1FA0781
	/* 5400C: movwcc	pc, #4175	@ 0x104f	@ <UNPREDICTABLE> */
	.word 0x3301F04F
	/* 54010: blx	0xff146020 */
	.word 0xFAC3C802

/* ---- f_054014 @ 0x054014 (36 B) ---- */
	.section .t054014,"ax",%progbits
	.global _f054014
_f054014:
	stmdbcs	r0, {r0, r4, r6, r8, ip, sp, lr, pc}
	/* 54018: bne	0xfe088408 */
	.word 0x1A80D0FA
	andle	r0, r3, sl, lsl #12
	ldrbmi	r1, [r0, -r0, asr #29]!
	ldrbmi	r1, [r0, -r0, lsl #21]!
	andle	r0, r1, sl, lsl #8
	ldrbmi	r1, [r0, -r0, lsl #29]!
	rscsle	r0, ip, r9, lsl #4
	ldrbmi	r1, [r0, -r0, asr #28]!

/* ---- f_054038 @ 0x054038 (36 B) ---- */
	.section .t054038,"ax",%progbits
	.global _f054038
_f054038:
	sub	r2, r0, #1
	ldrb	r3, [r2, #1]!
	cmp	r3, #0
	bne _a05403C
	ldrb	r3, [r1], #1
	cmp	r3, #0
	strb	r3, [r2], #1
	bne _a054048
	bx	lr

/* ---- f_05405C @ 0x05405C (220 B) ---- */
	.section .t05405C,"ax",%progbits
	.global _f05405C
_f05405C:
	cmp	r2, #3
	bls _a054110
	ands	ip, r0, #3
	beq _a054090
	ldrb	r3, [r1], #1
	cmp	ip, #2
	add	r2, r2, ip
	ldrbls	ip, [r1], #1
	strb	r3, [r0], #1
	ldrbcc	r3, [r1], #1
	strbls	ip, [r0], #1
	sub	r2, r2, #4
	strbcc	r3, [r0], #1
	ands	r3, r1, #3
	beq _a0541EC
	subs	r2, r2, #4
	bcc _a054110
	ldr	ip, [r1, -r3]!
	cmp	r3, #2
	beq _a0540D0
	bhi _a0540F0
	lsr	r3, ip, #8
	ldr	ip, [r1, #4]!
	subs	r2, r2, #4
	orr	r3, r3, ip, lsl #24
	str	r3, [r0], #4
	bcs _a0540B0
	add	r1, r1, #1
	b _a054110
	lsr	r3, ip, #16
	ldr	ip, [r1, #4]!
	subs	r2, r2, #4
	orr	r3, r3, ip, lsl #16
	str	r3, [r0], #4
	bcs _a0540D0
	add	r1, r1, #2
	b _a054110
	lsr	r3, ip, #24
	ldr	ip, [r1, #4]!
	subs	r2, r2, #4
	orr	r3, r3, ip, lsl #8
	str	r3, [r0], #4
	bcs _a0540F0
	add	r1, r1, #3
	/* 5410C: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	lsls	r2, r2, #31
	ldrbcs	r3, [r1], #1
	ldrbcs	ip, [r1], #1
	ldrbmi	r2, [r1], #1
	strbcs	r3, [r0], #1
	strbcs	ip, [r0], #1
	strbmi	r2, [r0], #1
	bx	lr
	add	ip, pc, #1
	bx	ip

/* ---- f_054138 @ 0x054138 (24 B) ---- */
	.section .t054138,"ax",%progbits
	.global _f054138
_f054138:
	/* 54138: mvnseq	pc, #2 */
	.word 0x03FFF002
	andcs	lr, r3, #274432	@ 0x43000
	andmi	lr, r2, #270336	@ 0x42000
	stmdalt	r6, {ip, sp, lr, pc}
	add	ip, pc, #1
	bx	ip

/* ---- f_054150 @ 0x054150 (76 B) ---- */
	.section .t054150,"ax",%progbits
	.global _f054150
_f054150:
	andeq	pc, r0, #79	@ 0x4f
	/* 54154: @ <UNDEFINED> instruction: 0xf0c02904 */
	.word 0xF0C02904
	/* 54158: @ <UNDEFINED> instruction: 0xf0108012 */
	.word 0xF0108012
	/* 5415C: @ <UNDEFINED> instruction: 0xf0000c03 */
	.word 0xF0000C03
	/* 54160: @ <UNDEFINED> instruction: 0xf1cc801f */
	.word 0xF1CC801F
	/* 54164: @ <UNDEFINED> instruction: 0xf1bc0c04 */
	.word 0xF1BC0C04
	svclt	0x00180f02
	/* 5416C: blcs	0xd2174 */
	.word 0x2B01F800
	/* 54170: @ <UNDEFINED> instruction: 0xf820bfa8 */
	.word 0xF820BFA8
	/* 54174: bl	0xfe89ed84 */
	.word 0xEBA12B02
	/* 54178: @ <UNDEFINED> instruction: 0xf000010c */
	.word 0xF000010C
	/* 5417C: b	0x18421c8 */
	.word 0xEA5FB811
	svclt	0x00247cc1
	/* 54184: blcs	0xd218c */
	.word 0x2B01F800
	/* 54188: blcs	0xd2190 */
	.word 0x2B01F800
	/* 5418C: @ <UNDEFINED> instruction: 0xf800bf48 */
	.word 0xF800BF48
	ldrbmi	r2, [r0, -r1, lsl #22]!
	add	ip, pc, #1
	bx	ip

/* ---- f_05419C @ 0x05419C (80 B) ---- */
	.section .t05419C,"ax",%progbits
	.global _f05419C
_f05419C:
	andeq	pc, r0, #79	@ 0x4f
	ldrmi	fp, [r3], -r0, lsl #10
	/* 541A4: @ <UNDEFINED> instruction: 0x46964694 */
	.word 0x46964694
	svclt	0x00223920
	andpl	lr, ip, r0, lsr #17
	andpl	lr, ip, r0, lsr #17
	/* 541B4: msreq	CPSR_, r1	@ <illegal shifter operand> */
	.word 0x0120F1B1
	svcge	0x00f7f4bf
	svclt	0x00280709
	andpl	lr, ip, r0, lsr #17
	andgt	fp, ip, r8, asr #30
	bl _a192344
	svclt	0x00280089
	/* 541D0: blcs	0x1922d8 */
	.word 0x2B04F840
	ldrbmi	fp, [r0, -r8, lsl #30]!
	/* 541D8: @ <UNDEFINED> instruction: 0xf820bf48 */
	.word 0xF820BF48
	/* 541DC: @ <UNDEFINED> instruction: 0xf0112b02 */
	.word 0xF0112B02
	svclt	0x00184f80
	/* 541E4: blcs	0xd21ec */
	.word 0x2B01F800
	andeq	r4, r0, r0, ror r7

/* ---- f_0541EC @ 0x0541EC (124 B) ---- */
	.section .t0541EC,"ax",%progbits
	.global _f0541EC
_f0541EC:
	push	{r4, r5, r6, r7, r8, lr}
	subs	r2, r2, #32
	bcc _a054228
	cmp	r2, #128	@ 0x80
	bcc _a054218
	pld	[r1, #128]	@ 0x80
	ldm	r1!, {r3, r4, r5, r6, r7, r8, ip, lr}
	sub	r2, r2, #32
	cmp	r2, #128	@ 0x80
	stmia	r0!, {r3, r4, r5, r6, r7, r8, ip, lr}
	bcs _a054200
	ldm	r1!, {r3, r4, r5, r6, r7, r8, ip, lr}
	subs	r2, r2, #32
	stmia	r0!, {r3, r4, r5, r6, r7, r8, ip, lr}
	bcs _a054218
	lsls	ip, r2, #28
	ldmcs	r1!, {r3, r4, ip, lr}
	stmiacs	r0!, {r3, r4, ip, lr}
	ldmmi	r1!, {r3, r4}
	stmiami	r0!, {r3, r4}
	pop	{r4, r5, r6, r7, r8, lr}
	lsls	ip, r2, #30
	ldrcs	r3, [r1], #4
	strcs	r3, [r0], #4
	bxeq	lr
	lsls	r2, r2, #31
	ldrhcs	r3, [r1], #2
	ldrbmi	r2, [r1], #1
	strhcs	r3, [r0], #2
	strbmi	r2, [r0], #1
	bx	lr

/* ---- f_054268 @ 0x054268 (96 B) ---- */
	.section .t054268,"ax",%progbits
	.global _f054268
_f054268:
	eor	r2, r0, r1
	tst	r2, #3
	bne _a054328
	tst	r0, #3
	beq _a0542C8
	ldrb	r2, [r0], #1
	ldrb	r3, [r1], #1
	cmp	r2, #1
	cmpcs	r2, r3
	bne _a054350
	tst	r0, #3
	beq _a0542C8
	ldrb	r2, [r0], #1
	ldrb	r3, [r1], #1
	cmp	r2, #1
	cmpcs	r2, r3
	bne _a054350
	tst	r0, #3
	beq _a0542C8
	ldrb	r2, [r0], #1
	ldrb	r3, [r1], #1
	cmp	r2, #1
	cmpcs	r2, r3
	bne _a054350

/* ---- f_0542C8 @ 0x0542C8 (148 B) ---- */
	.section .t0542C8,"ax",%progbits
	.global _f0542C8
_f0542C8:
	stmfd	sp!, {lr}
	ldr	lr, [pc, #132]	@ 0x54358
	ldr	r2, [r0], #4
	ldr	r3, [r1], #4
	sub	ip, r2, lr
	bic	ip, ip, r2
	ands	ip, ip, lr, lsl #7
	cmpeq	r2, r3
	beq _a0542D0
	ldmfd	sp!, {lr}
	lsl	r0, r3, #24
	subs	r0, r0, r2, lsl #24
	tsteq	ip, #4080	@ 0xff0
	bne _a054320
	lsl	r0, r3, #16
	subs	r0, r0, r2, lsl #16
	tsteq	ip, #65280	@ 0xff00
	bne _a054320
	lsl	r0, r3, #8
	subs	r0, r0, r2, lsl #8
	tsteq	ip, #16711680	@ 0xff0000
	subseq	r0, r3, r2
	rrxne	r0, r0
	bx	lr
	ldrb	r2, [r0], #1
	ldrb	r3, [r1], #1
	cmp	r2, #1
	cmpcs	r2, r3
	bne _a054350
	ldrb	r2, [r0], #1
	ldrb	r3, [r1], #1
	cmp	r2, #1
	cmpcs	r2, r3
	beq _a054328
	sub	r0, r2, r3
	bx	lr
	/* 54358: tsteq	r1, r1, lsl #2 */
	.word 0x01010101

/* ---- f_05435C @ 0x05435C (540 B) ---- */
	.section .t05435C,"ax",%progbits
	.global _f05435C
_f05435C:
	orrs	r3, r0, r1
	bmi _a05449C
	rsbs	r3, r1, r0, lsr #1
	bcc _a054480
	movs	r2, #0
	rsbs	r3, r1, r0, lsr #4
	bcc _a05444C
	rsbs	r3, r1, r0, lsr #8
	bcc _a05441C
	rsbs	r3, r1, r0, lsr #12
	bcc _a0543E8
	rsbs	r3, r1, r0, lsr #16
	bcc _a0543B8
	lsl	r1, r1, #8
	rsbs	r3, r1, r0, lsr #16
	orr	r2, r2, #-16777216	@ 0xff000000
	orrcs	r2, r2, #16711680	@ 0xff0000
	lslcs	r1, r1, #8
	rsbs	r3, r1, r0, lsr #12
	bcc _a0543E8
	rsbs	r3, r1, #0
	bcs _a054578
	lsrcs	r1, r1, #8
	rsbs	r3, r1, r0, lsr #15
	subcs	r0, r0, r1, lsl #15
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #14
	subcs	r0, r0, r1, lsl #14
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #13
	subcs	r0, r0, r1, lsl #13
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #12
	subcs	r0, r0, r1, lsl #12
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #11
	subcs	r0, r0, r1, lsl #11
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #10
	subcs	r0, r0, r1, lsl #10
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #9
	subcs	r0, r0, r1, lsl #9
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #8
	subcs	r0, r0, r1, lsl #8
	adcs	r2, r2, r2
	bcs _a0543B4
	rsbs	r3, r1, r0, lsr #7
	subcs	r0, r0, r1, lsl #7
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #6
	subcs	r0, r0, r1, lsl #6
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #5
	subcs	r0, r0, r1, lsl #5
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #4
	subcs	r0, r0, r1, lsl #4
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #3
	subcs	r0, r0, r1, lsl #3
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #2
	subcs	r0, r0, r1, lsl #2
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #1
	subcs	r0, r0, r1, lsl #1
	adcs	r2, r2, r2
	subs	r1, r0, r1
	movcc	r1, r0
	adc	r0, r2, r2
	bx	lr
	subs	r1, r0, r1
	bcc _a054490
	movs	r0, #1
	bx	lr
	mov	r1, r0
	movs	r0, #0
	bx	lr
	ands	r2, r1, #-2147483648	@ 0x80000000
	rsbmi	r1, r1, #0
	eors	ip, r2, r0, asr #32
	rsbcs	r0, r0, #0
	rsbs	r3, r1, r0, lsr #4
	bcc _a05452C
	rsbs	r3, r1, r0, lsr #8
	bcc _a0544FC
	lsl	r1, r1, #6
	rsbs	r3, r1, r0, lsr #8
	orr	r2, r2, #-67108864	@ 0xfc000000
	bcc _a0544FC
	lsl	r1, r1, #6
	rsbs	r3, r1, r0, lsr #8
	orr	r2, r2, #66060288	@ 0x3f00000
	bcc _a0544FC
	lsl	r1, r1, #6
	rsbs	r3, r1, r0, lsr #8
	orr	r2, r2, #1032192	@ 0xfc000
	lslcs	r1, r1, #6
	orrcs	r2, r2, #16128	@ 0x3f00
	rsbs	r3, r1, #0
	bcs _a054570
	lsrcs	r1, r1, #6
	rsbs	r3, r1, r0, lsr #7
	subcs	r0, r0, r1, lsl #7
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #6
	subcs	r0, r0, r1, lsl #6
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #5
	subcs	r0, r0, r1, lsl #5
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #4
	subcs	r0, r0, r1, lsl #4
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #3
	subcs	r0, r0, r1, lsl #3
	adcs	r2, r2, r2
	rsbs	r3, r1, r0, lsr #2
	subcs	r0, r0, r1, lsl #2
	adcs	r2, r2, r2
	bcs _a0544F8
	rsbs	r3, r1, r0, lsr #1
	subcs	r0, r0, r1, lsl #1
	adcs	r2, r2, r2
	subs	r1, r0, r1
	movcc	r1, r0
	adc	r0, r2, r2
	asrs	ip, ip, #31
	rsbmi	r0, r0, #0
	rsbcs	r1, r1, #0
	bx	lr
	asrs	ip, ip, #31
	rsbmi	r0, r0, #0

/* ---- f_054578 @ 0x054578 (68 B) ---- */
	.section .t054578,"ax",%progbits
	.global _f054578
_f054578:
	push	{r0, lr}
	movs	r0, #0
	/* 54580: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	pop	{r1, pc}
	/* 54588: cfstr32mi	mvfx11, [r6], {112}	@ 0x70 */
	.word 0x4C06B570
	/* 5458C: cfstrsmi	mvf4, [r6, #-496]	@ 0xfffffe10 */
	.word 0x4D06447C
	and	r4, r3, sp, ror r4
	strtmi	r6, [r0], #-2080	@ 0xfffff7e0
	stcne	7, cr4, [r4, #-512]!	@ 0xfffffe00
	/* 5459C: mvnsle	r4, ip, lsr #5 */
	.word 0xD1F942AC
	andeq	fp, r0, r0, ror sp
	eoreq	r8, sp, r0, lsl #29
	eoreq	r8, sp, ip, lsl #29
	ldrbmi	r4, [r0, -r0, lsl #16]!
	umullscs	r4, r7, r0, r4
	ldrbmi	r4, [r0, -r0, lsl #16]!
	addscs	r4, r7, r0, ror r4

/* ---- f_0545BC @ 0x0545BC (816 B) ---- */
	.section .t0545BC,"ax",%progbits
	.global _f0545BC
_f0545BC:
	push	{r4, r5, r6, lr}
	mov	r4, r3
	mov	r5, r2
	mov	r3, r1
	mov	r2, r0
	cmp	r4, #0
	movne	ip, r4
	moveq	ip, r5
	clz	lr, ip
	add	r0, lr, #1
	lsl	ip, ip, r0
	rsbsne	lr, lr, #63	@ 0x3f
	rsbseq	lr, lr, #31
	bmi _a054848
	cmp	r3, #0
	clzne	r1, r3
	clzeq	r1, r2
	rsbsne	r1, r1, #63	@ 0x3f
	rsbseq	r1, r1, #31
	subs	r6, r1, lr
	bmi _a05485C
	rsbspl	r0, r6, #4
	bpl _a054868
	sub	r0, lr, #32
	cmp	r0, #4
	lsrle	r1, r5, r0
	orrle	ip, ip, r1
	add	r1, pc, #636	@ 0x27c
	lsr	ip, ip, #28
	cmp	lr, #31
	ldr	ip, [r1, ip, lsl #2]
	subhi	lr, lr, #32
	rsb	r6, lr, #32
	bhi _a054768
	umull	r0, r1, ip, r5
	lsr	r4, r0, lr
	lsl	r1, r1, r6
	lsl	r0, r0, r6
	orr	r1, r1, r4
	rsbs	r0, r0, #0
	rsb	r1, r1, #0
	subcc	r1, r1, #1
	umull	r0, r1, ip, r1
	add	ip, ip, r1
	umull	r0, r1, ip, r5
	lsr	r4, r0, lr
	lsl	r1, r1, r6
	lsl	r0, r0, r6
	orr	r1, r1, r4
	rsbs	r0, r0, #0
	rsb	r1, r1, #0
	subcc	r1, r1, #1
	cmp	r3, #0
	umull	r0, r1, ip, r1
	add	ip, ip, r1
	beq _a0546C4
	umull	r0, r1, ip, r5
	lsr	r4, r0, lr
	lsl	r1, r1, r6
	lsl	r0, r0, r6
	orr	r1, r1, r4
	rsbs	r0, r0, #0
	rsb	r1, r1, #0
	subcc	r1, r1, #1
	umull	r0, r1, ip, r1
	add	ip, ip, r1
	umull	r1, r0, ip, r2
	mov	r1, #0
	umlal	r0, r1, ip, r3
	lsr	r0, r0, lr
	lsl	r4, r1, r6
	orr	r0, r0, r4
	lsr	r1, r1, lr
	umull	r6, r4, r0, r5
	subs	r2, r2, r6
	mla	r4, r1, r5, r4
	sbc	r3, r3, r4
	cmp	r3, #1
	cmpcc	r2, r5
	popcc	{r4, r5, r6, pc}
	umull	r4, r6, ip, r2
	mov	r4, #0
	umlal	r6, r4, ip, r3
	rsb	ip, lr, #32
	lsr	r6, r6, lr
	lsl	r3, r4, ip
	orr	r6, r6, r3
	mov	r3, #0
	lsr	r4, r4, lr
	umull	lr, ip, r6, r5
	adds	r0, r0, r6
	adc	r1, r1, r4
	sub	r2, r2, lr
	cmp	r2, r5
	popcc	{r4, r5, r6, pc}
	adds	r0, r0, #1
	adc	r1, r1, #0
	sub	r2, r2, r5
	subs	ip, r2, r5
	movcs	r2, ip
	adcs	r0, r0, #0
	adc	r1, r1, #0
	subs	ip, r2, r5
	movcs	r2, ip
	adcs	r0, r0, #0
	adc	r1, r1, #0
	pop	{r4, r5, r6, pc}
	umull	r1, r0, ip, r5
	mov	r1, #0
	umlal	r0, r1, ip, r4
	lsl	r1, r1, r6
	lsr	r6, r0, lr
	orr	r1, r1, r6
	rsb	r6, lr, #32
	rsb	r1, r1, #0
	lsl	r0, r0, r6
	rsbs	r0, r0, #0
	subcc	r1, r1, #1
	umull	r0, r1, ip, r1
	add	ip, ip, r1
	umull	r1, r0, ip, r5
	mov	r1, #0
	umlal	r0, r1, ip, r4
	lsl	r1, r1, r6
	lsr	r6, r0, lr
	orr	r1, r1, r6
	rsb	r6, lr, #32
	rsb	r1, r1, #0
	lsl	r0, r0, r6
	rsbs	r0, r0, #0
	subcc	r1, r1, #1
	umull	r0, r1, ip, r1
	add	ip, ip, r1
	sub	ip, ip, #1
	umull	r1, r0, ip, r2
	mov	r1, #0
	umlal	r0, r1, ip, r3
	lsr	r0, r1, lr
	umull	r6, r1, r0, r5
	subs	r2, r2, r6
	mla	r1, r0, r4, r1
	sbc	r3, r3, r1
	cmp	r3, r4
	cmpeq	r2, r5
	movcc	r1, #0
	popcc	{r4, r5, r6, pc}
	umull	r6, r1, ip, r2
	mov	r6, #0
	umlal	r1, r6, ip, r3
	mov	r1, #0
	lsr	r6, r6, lr
	umull	lr, ip, r6, r5
	add	r0, r0, r6
	subs	r2, r2, lr
	mla	lr, r6, r4, ip
	sbc	r3, r3, lr
	cmp	r3, r4
	cmpeq	r2, r5
	popcc	{r4, r5, r6, pc}
	add	r0, r0, #1
	subs	r2, r2, r5
	sbc	r3, r3, r4
	pop	{r4, r5, r6, pc}
	push	{r2, r3}
	mov	r1, #0
	mov	r0, #0
	/* 54854: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	pop	{r2, r3, r4, r5, r6, pc}
	mov	r1, #0
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	rsb	lr, r6, #32
	mov	r0, #0
	mov	r1, #0
	lsl	r4, r4, r6
	lsr	ip, r5, lr
	lsl	r5, r5, r6
	orr	r4, r4, ip
	subs	lr, r2, r5
	sbcs	ip, r3, r4
	adc	r0, r0, r0
	movcs	r3, ip
	movcs	r2, lr
	subs	r6, r6, #1
	popcc	{r4, r5, r6, pc}
	lsrs	r4, r4, #1
	rrx	r5, r5
	b _a054884
	/* 548AC: @ <UNDEFINED> instruction: 0xf0f0f0f0 */
	.word 0xF0F0F0F0
	orr	r3, lr, #14876672	@ 0xe30000
	ldrle	r3, [r4, r5, ror #11]
	stclgt	12, cr12, [ip], {204}	@ 0xcc
	movwgt	r3, #49347	@ 0xc0c3
	/* 548C0: blt	0xbf7750 */
	.word 0xBA2E8BA2
	andslt	r4, r6, #200, 4	@ 0x8000000c
	/* 548C8: bge	0xfeaff378 */
	.word 0xAAAAAAAA
	bicsge	r0, r7, #249856	@ 0x3d000
	stcls	8, cr13, [r9, #628]	@ 0x274
	ldrls	r2, [r4, sp, ror #11]!
	subls	r2, r9, #-1845493760	@ 0x92000000
	/* 548DC: vldmdbhi	sp!, {d12-d15} */
	.word 0x8D3DCB08
	stmhi	r8, {r3, r7, fp, pc}
	strthi	r0, [r1], #-2114	@ 0xfffff7be
	andhi	r0, r0, r0

/* ---- f_0548EC @ 0x0548EC (360 B) ---- */
	.section .t0548EC,"ax",%progbits
	.global _f0548EC
_f0548EC:
	push	{r4, r5, lr}
	subs	r2, r0, #10
	lsr	lr, r0, #2
	sbcs	r3, r1, #0
	orr	lr, lr, r1, lsl #30
	subs	r0, r0, lr
	sbc	r1, r1, r1, lsr #2
	lsr	lr, r0, #4
	orr	lr, lr, r1, lsl #28
	adds	r0, r0, lr
	adc	r1, r1, r1, lsr #4
	lsr	lr, r0, #8
	orr	lr, lr, r1, lsl #24
	adds	r0, r0, lr
	adc	r1, r1, r1, lsr #8
	lsr	lr, r0, #16
	orr	lr, lr, r1, lsl #16
	adds	r0, r0, lr
	adc	r1, r1, r1, lsr #16
	adds	r0, r0, r1
	adc	r1, r1, #0
	lsr	r0, r0, #3
	orr	r0, r0, r1, lsl #29
	lsr	r1, r1, #3
	adds	r5, r0, r0, lsl #2
	lsl	r4, r1, #2
	orr	r4, r4, r0, lsr #30
	adc	r4, r4, r1
	adds	r5, r5, r5
	adc	r4, r4, r4
	subs	r2, r2, r5
	sbcs	r3, r3, r4
	mov	r3, #0
	addmi	r2, r2, #10
	popmi	{r4, r5, pc}
	adds	r0, r0, #1
	adc	r1, r1, #0
	pop	{r4, r5, pc}
	ldrbmi	lr, [r0, sp, lsr #18]!
	ldrmi	r4, [r9], sp, lsl #12
	/* 5498C: @ <UNDEFINED> instruction: 0x46044692 */
	.word 0x46044692
	stmdaeq	r4!, {r8, ip, sp, lr, pc}
	streq	r6, [r8], r1, lsl #16
	stmibvs	r0!, {r2, r8, sl, ip, lr, pc}^
	/* 5499C: tsteq	r0, r1, lsr #32	@ <UNPREDICTABLE> */
	.word 0x0110F021
	and	r6, r0, r1, lsr #32
	adcmi	r2, r8, #1
	/* 549A8: blne	0x124bdb4 */
	.word 0x1B47DD01
	strcs	lr, [r0, -r0]
	ldmdbne	sl!, {r0, r5, r7, r8, fp, sp, lr}^
	andeq	lr, r9, r2, lsl #22
	lslvs	r1, r8, #20
	strbeq	r7, [r0], r0, lsr #16
	strtmi	sp, [r0], -r2, lsl #8
	/* 549C4: @ <UNDEFINED> instruction: 0xffbcf7fe */
	.word 0xFFBCF7FE
	and	r2, r8, r0, lsl #12
	/* 549CC: ldrdcs	lr, [r1, -r4] */
	.word 0x2101E9D4
	andeq	pc, r6, sl, lsl r8	@ <UNPREDICTABLE>
	/* 549D4: bvs	0x86681c */
	.word 0x6A204790
	ldclne	12, cr1, [r6], #-256	@ 0xffffff00
	strbmi	r6, [lr, #-544]	@ 0xfffffde0
	stmdavc	r0!, {r2, r4, r5, r6, r7, r8, r9, fp, ip, lr, pc}
	strle	r0, [sl, #-1728]	@ 0xfffff940
	/* 549E8: @ <UNDEFINED> instruction: 0xf7fe4620 */
	.word 0xF7FE4620
	and	pc, r6, r9, lsr #31
	/* 549F0: ldrdcs	lr, [r1, -r4] */
	.word 0x2101E9D4
	/* 549F4: @ <UNDEFINED> instruction: 0x47902030 */
	.word 0x47902030
	mcrrne	10, 2, r6, r0, cr0
	/* 549FC: cdpne	2, 3, cr6, cr8, cr0, {1} */
	.word 0x1E386220
	streq	pc, [r1, -r7, lsr #3]
	/* 54A04: strd	sp, [r7], -r4 */
	.word 0xE007DCF4
	/* 54A08: ldrdcs	lr, [r1, -r4] */
	.word 0x2101E9D4
	andeq	pc, r5, r8, lsl r8	@ <UNPREDICTABLE>
	/* 54A10: bvs	0x866858 */
	.word 0x6A204790
	eorvs	r1, r0, #64, 24	@ 0x4000
	/* 54A18: @ <UNDEFINED> instruction: 0xf1a51e28 */
	.word 0xF1A51E28
	/* 54A1C: cfldr64le	mvdx0, [r3], #4 */
	.word 0xDCF30501
	/* 54A20: @ <UNDEFINED> instruction: 0xf7fe4620 */
	.word 0xF7FE4620
	stmdavc	r0!, {r0, r1, r5, r7, r8, r9, sl, fp, ip, sp, lr, pc}
	strle	r0, [r2, #-1536]	@ 0xfffffa00
	pop	{r1, sp}
	/* 54A30: strdcs	r8, [r1], -r0 */
	.word 0x200187F0
	/* 54A34: @ <UNDEFINED> instruction: 0x4770e7fb */
	.word 0x4770E7FB
	svcmi	0x00ffe92d
	ldrmi	r4, [lr], -ip, lsl #12
	/* 54A40: ldrbcc	pc, [pc, pc, asr #32]!	@ <UNPREDICTABLE> */
	.word 0x37FFF04F
	ldmib	r2, {r0, r1, r3, r7, ip, sp, pc}^
	/* 54A48: @ <UNDEFINED> instruction: 0xf8dd0100 */
	.word 0xF8DD0100
	andls	r8, sl, r0, rrx
	/* 54A50: vrsubhn.i16	d20, <illegal reg q8.5>, q5 */
	.word 0xF3C1468A

/* ---- f_054A54 @ 0x054A54 (120 B) ---- */
	.section .t054A54,"ax",%progbits
	.global _f054A54
_f054A54:
	stmdblt	r5, {r1, r3, r8, sl, ip, lr}
	/* 54A58: tstcs	r0, sp, lsr r6 */
	.word 0x2100463D
	/* 54A5C: @ <UNDEFINED> instruction: 0xf04f4608 */
	.word 0xF04F4608
	/* 54A60: @ <UNDEFINED> instruction: 0xf1ba0000 */
	.word 0xF1BA0000
	/* 54A64: @ <UNDEFINED> instruction: 0xf4000f00 */
	.word 0xF4000F00
	ble _a194B70
	addeq	lr, r0, r0, lsl #22
	/* 54A70: cmpeq	r0, pc, asr #8	@ <UNPREDICTABLE> */
	.word 0x0140F44F
	subseq	lr, r0, r1, lsl #20
	ldmibpl	r0, {r0, r1, r2, r3, r6, r9, fp, sp, lr, pc}
	svceq	0x0001f1b9
	ldrtmi	sp, [r9], r0, lsl #26
	/* 54A84: b	0x147aab4 */
	.word 0xEA50980A
	andle	r0, pc, sl, asr #32
	andspl	pc, r0, r4, asr #12
	/* 54A90: ldrbcc	pc, [pc, #677]!	@ 0x54d3d	@ <UNPREDICTABLE> */
	.word 0x35FFF2A5
	/* 54A94: @ <UNDEFINED> instruction: 0xf000fb15 */
	.word 0xF000FB15
	/* 54A98: @ <UNDEFINED> instruction: 0xf1b81407 */
	.word 0xF1B81407
	andsle	r0, lr, r0, lsl #30
	/* 54AA0: mcrne	2, 1, r4, cr9, cr5, {3} */
	.word 0x1E294275
	/* 54AA4: @ <UNDEFINED> instruction: 0xf1c9dd1e */
	.word 0xF1C9DD1E
	ands	r0, ip, r0, lsl #4
	svceq	0x0001f1b8
	andeq	pc, r0, pc, asr #32
	/* 54AB4: teqcs	r0, r1 */
	.word 0x2130D001
	/* 54AB8: mvnsmi	lr, #3 */
	.word 0x43F2E003
	strtpl	lr, [r1], #-5
	adcsmi	r1, r0, #64, 24	@ 0x4000
	/* 54AC4: @ <UNDEFINED> instruction: 0x4630dbfb */
	.word 0x4630DBFB
	/* 54AC8: mrscs	r2, R8_usr */
	.word 0x21002200

/* ---- f_054ACC @ 0x054ACC (48 B) ---- */
	.section .t054ACC,"ax",%progbits
	.global _f054ACC
_f054ACC:
	stmdbls	fp, {r0, r5, sl, ip, lr}
	andhi	pc, r8, r1, asr #17
	andcs	lr, r0, r1, asr #19
	pop	{r0, r1, r2, r3, ip, sp, pc}
	/* 54ADC: blne	0xfefb8aa4 */
	.word 0x1BBD8FF0
	ldrb	r1, [lr, sp, ror #24]
	ble _a066414
	stmdage	r6, {r0, r3, r5, r6, r9, lr}
	/* 54AEC: blx	0x1290af4 */
	.word 0xFA48F000
	ldm	r3, {r1, r2, r8, r9, fp, sp, pc}
	/* 54AF4: blge	0x114b18 */
	.word 0xAB030007
	andeq	lr, r7, r3, lsl #17

/* ---- f_054AFC @ 0x054AFC (236 B) ---- */
	.section .t054AFC,"ax",%progbits
	.global _f054AFC
_f054AFC:
	stmdbls	sl, {r4, r6, r9, sl, lr}
	/* 54B00: cdp2	0, 13, cr15, cr2, cr0, {0} */
	.word 0xFED2F000
	andeq	lr, r7, sp, lsl #17
	andpl	pc, r0, r0, lsr #11
	andls	r3, r0, pc, lsl r8
	stccs	8, cr9, [r0, #-12]
	/* 54B14: vadd.f32	d29, d2, d10 */
	.word 0xF242DD0A
	/* 54B18: @ <UNDEFINED> instruction: 0x464a011f */
	.word 0x464A011F
	movwcs	r4, #1032	@ 0x408
	andls	sl, r3, r3, lsl #18
	/* 54B24: @ <UNDEFINED> instruction: 0xf0014668 */
	.word 0xF0014668
	and	pc, r9, fp, lsr r9	@ <UNPREDICTABLE>
	andpl	pc, r0, r0, lsr #11
	/* 54B30: ldmdacc	pc, {r1, r3, r6, r9, sl, lr}	@ <UNPREDICTABLE> */
	.word 0x381F464A
	stmdbge	r3, {r8, r9, sp}
	strbtmi	r9, [r8], -r3
	/* 54B3C: @ <UNDEFINED> instruction: 0xf945f001 */
	.word 0xF945F001
	andeq	lr, r7, sp, lsl #17
	/* 54B44: cfstrseq	mvf0, [r0], {-0} */
	.word 0x0C000400
	/* 54B48: @ <UNDEFINED> instruction: 0xf04fd003 */
	.word 0xF04FD003
	stmdaeq	r1, {r0, r1, r2, r3, r4, r5, r6, r7, ip, sp}^
	ldrmi	lr, [r0], -r0
	svceq	0x0000f1b8
	andcs	sp, r0, #3
	ldrmi	r9, [r5], -r0, lsl #4
	/* 54B60: mrcne	0, 3, lr, cr5, cr14, {0} */
	.word 0x1E75E01E
	/* 54B64: @ <UNDEFINED> instruction: 0xf7ffd405 */
	.word 0xF7FFD405
	eorscc	lr, r0, #3104	@ 0xc20
	/* 54B6C: cdpne	5, 6, cr5, cr13, cr2, {3} */
	.word 0x1E6D5562
	/* 54B70: @ <UNDEFINED> instruction: 0x46b3d5f9 */
	.word 0x46B3D5F9
	movwmi	r2, #33281	@ 0x8201
	andcs	sp, r0, #2
	and	r1, r4, pc, ror ip
	ldmdacs	r0!, {r5, fp, ip, sp, lr}
	andcs	sp, r0, #1073741824	@ 0x40000000
	bcs _a05C58C
	addle	r9, r4, r9, lsl #14
	ldccs	0, cr14, [r1, #-116]	@ 0xffffff8c
	/* 54B94: @ <UNDEFINED> instruction: 0xf7ffda07 */
	.word 0xF7FFDA07
	eorscc	lr, r0, #2720	@ 0xaa0
	/* 54B9C: cfstr64ne	mvdx5, [sp], #-392	@ 0xfffffe78 */
	.word 0x1C6D5562
	andeq	lr, r1, #80, 20	@ 0x50000
	movwmi	sp, #33269	@ 0x81f5
	stmdals	r0, {r1, ip, lr, pc}
	and	fp, lr, r8, asr #3
	/* 54BB0: pownee	f2, f0, f0 */
	.word 0x1E682100
	stcpl	0, cr14, [r3], #-20	@ 0xffffffec
	strbtpl	r5, [r3], #-3170	@ 0xfffff39e
	/* 54BBC: cdpne	4, 4, cr5, cr0, cr2, {1} */
	.word 0x1E405422
	addmi	r1, r1, #18688	@ 0x4900
	/* 54BC4: @ <UNDEFINED> instruction: 0x46abdbf7 */
	.word 0x46ABDBF7
	/* 54BC8: vmlane.f64	d17, d16, d24 */
	.word 0x1E401BA8
	andcs	r9, r0, r9
	andeq	pc, fp, r4, lsl #16
	bls _a2BAC08
	andhi	pc, r8, r0, asr #17
	/* 54BDC: blcs	0x8f2e4 */
	.word 0x2B00E9C0
	/* 54BE0: @ <UNDEFINED> instruction: 0x2611e77a */
	.word 0x2611E77A
	stmdaeq	r0, {r0, r1, r2, r3, r6, ip, sp, lr, pc}

/* ---- f_054BE8 @ 0x054BE8 (256 B) ---- */
	.section .t054BE8,"ax",%progbits
	.global _f054BE8
_f054BE8:
	push	{r0, r1, r2, r4, r6, r8, r9, sl, sp, lr, pc}
	/* 54BEC: @ <UNDEFINED> instruction: 0x46884ff0 */
	.word 0x46884FF0
	ldclne	6, cr4, [r2, #16]
	/* 54BF4: tsteq	r7, r2, lsr #32	@ <UNPREDICTABLE> */
	.word 0x0107F022
	ldmib	r1, {r0, r4, r7, ip, sp, pc}^
	stmib	sp, {r8}^
	/* 54C00: @ <UNDEFINED> instruction: 0xf00d010a */
	.word 0xF00D010A
	strmi	pc, [r2], -fp, asr #24
	svceq	0x00c0980b
	eorcs	sp, sp, r1
	stmdavs	r0!, {r0, r1, r2, sp, lr, pc}
	strle	r0, [r1, #-1921]	@ 0xfffff87f
	and	r2, r2, fp, lsr #32
	b _a09D0A4
	bcs _a114F28
	andle	r9, r1, r9
	/* 54C28: blle	0x19f44c */
	.word 0xDB052A07
	strbmi	r4, [r1], -r3, lsl #12
	/* 54C30: @ <UNDEFINED> instruction: 0xf0004620 */
	.word 0xF0004620
	/* 54C34: tst	r4, r5, ror #18	@ <UNPREDICTABLE> */
	.word 0xE104F965
	streq	r7, [r0], r0, lsr #16
	stmibvs	r7!, {r0, r8, sl, ip, lr, pc}^
	strcs	lr, [r6, -r0]
	svceq	0x0065f1b8
	/* 54C48: @ <UNDEFINED> instruction: 0xf1b8d006 */
	.word 0xF1B8D006
	andsle	r0, r5, r6, ror #30
	svceq	0x0067f1b8
	eor	sp, fp, r7, ror #2
	svccs	0x00112000
	/* 54C5C: blle	0xb8c64 */
	.word 0xDB019000
	and	r2, r0, r1, lsl r3
	bge _a2DBE58
	stmdage	ip, {r0, r8, fp, sp, pc}
	/* 54C6C: mcr2	7, 7, pc, cr4, cr15, {7}	@ <UNPREDICTABLE> */
	.word 0xFEE4F7FF
	/* 54C70: ldrdeq	lr, [ip, -sp] */
	.word 0x010CE9DD
	ldclne	6, cr2, [sp], #-0
	sub	r4, r0, fp, lsl #13
	ldrtmi	r2, [fp], -r1
	/* 54C80: @ <UNDEFINED> instruction: 0xf04f9000 */
	.word 0xF04F9000
	bge _a2E708C
	stmdage	ip, {r0, r8, fp, sp, pc}
	/* 54C8C: mrc2	7, 6, pc, cr4, cr15, {7} */
	.word 0xFED4F7FF
	/* 54C90: ldrdlt	lr, [sp], -sp */
	.word 0xB00DE9DD
	ldrbmi	r9, [sp], -ip, lsl #18
	stmdblt	r8, {r9, sl, sp}
	stmdane	sp, {r3, r4, r5, r6, sl, fp, ip}
	strle	r1, [r2], #-2936	@ 0xfffff488
	/* 54CA4: @ <UNDEFINED> instruction: 0xf1c01c7d */
	.word 0xF1C01C7D
	/* 54CA8: bl	0xfe9a28ac */
	.word 0xEBA536FF
	eors	r0, sl, r7, lsl #20
	ble _a0608BC
	andcs	r2, r0, r1, lsl #14
	andls	r2, r0, r1, lsl pc
	/* 54CBC: tstcs	r1, #1, 26	@ 0x40 */
	.word 0x2311DD01
	ldrtmi	lr, [fp], -r0
	stmdbge	r1, {r1, r3, r9, fp, sp, pc}
	/* 54CC8: @ <UNDEFINED> instruction: 0xf7ffa80c */
	.word 0xF7FFA80C
	ldmib	sp, {r0, r2, r4, r5, r7, r9, sl, fp, ip, sp, lr, pc}^
	ldrtmi	r0, [sp], -ip, lsl #2
	strmi	r2, [fp], r0, lsl #12
	streq	r7, [r9, -r1, lsr #16]
	strmi	sp, [fp, #1034]!	@ 0x40a
	ldrbmi	sp, [sp], -r0, lsl #20
	/* 54CE4: vstrcs.16	s20, [r1, #-2]	@ <UNPREDICTABLE> */
	.word 0x2D01A901

/* ---- f_054CE8 @ 0x054CE8 (108 B) ---- */
	.section .t054CE8,"ax",%progbits
	.global _f054CE8
_f054CE8:
	stmdbne	sl, {r2, r8, sl, fp, ip, lr, pc}^
	/* 54CEC: stccs	8, cr15, [r1], {18} */
	.word 0x2C01F812
	andle	r2, r7, r0, lsr sl
	ble _a0E57DC
	svceq	0x0004f110
	/* 54CFC: @ <UNDEFINED> instruction: 0xf04fda04 */
	.word 0xF04FDA04
	and	r0, pc, r1, lsl #20
	strb	r1, [lr, sp, ror #28]!
	/* 54D08: stcle	8, cr2, [r2], {-0} */
	.word 0xDC022800
	strmi	r1, [r6], #-2605	@ 0xfffff5d3
	mcrrne	0, 0, lr, r1, cr3
	/* 54D14: sfmle	f4, 4, [r0, #-676]	@ 0xfffffd5c */
	.word 0xDD0042A9
	/* 54D18: blne	0xfe066554 */
	.word 0x1B80460D
	beq _a0D1124
	andmi	pc, r0, pc, asr #32
	stmdavc	r0!, {r0, r7, r9, sl, lr}
	strle	r0, [r3], #-1792	@ 0xfffff900
	/* 54D2C: blle	0xa63dc */
	.word 0xDB0145AA
	bcc _a050E74
	/* 54D34: @ <UNDEFINED> instruction: 0xf1b92000 */
	.word 0xF1B92000
	/* 54D38: @ <UNDEFINED> instruction: 0xf10d4f00 */
	.word 0xF10D4F00
	/* 54D3C: @ <UNDEFINED> instruction: 0xf88d0743 */
	.word 0xF88D0743
	eorle	r0, r5, r3, asr #32
	stmdaeq	r2, {r0, r1, r2, r3, r6, ip, sp, lr, pc}
	/* 54D48: @ <UNDEFINED> instruction: 0xf1b9202b */
	.word 0xF1B9202B
	andls	r0, r0, r0, lsl #30
	eorcs	sp, sp, fp, lsl #20

/* ---- f_054D54 @ 0x054D54 (1012 B) ---- */
	.section .t054D54,"ax",%progbits
	.global _f054D54
_f054D54:
	stmdbeq	r0, {r0, r3, r6, r7, r8, ip, sp, lr, pc}
	and	r9, r6, r0
	/* 54D5C: @ <UNDEFINED> instruction: 0xf0004648 */
	.word 0xF0004648
	/* 54D60: teqcc	r0, r6	@ <illegal shifter operand> */
	.word 0x3130E8B6
	/* 54D64: @ <UNDEFINED> instruction: 0xf8074681 */
	.word 0xF8074681
	/* 54D68: @ <UNDEFINED> instruction: 0xf1b81d01 */
	.word 0xF1B81D01
	/* 54D6C: @ <UNDEFINED> instruction: 0xf1a80100 */
	.word 0xF1A80100
	ldclle	8, cr0, [r3], #4
	svceq	0x0000f1b9
	stmdals	r0, {r4, r5, r6, r7, r8, ip, lr, pc}
	stceq	8, cr15, [r1, #-28]	@ 0xffffffe4
	streq	r8, [r0, #-2080]	@ 0xfffff7e0
	subcs	sp, r5, r1, lsl #10
	rsbcs	lr, r5, r0
	stceq	8, cr15, [r1, #-28]	@ 0xffffffe4
	/* 54D90: blne	0xff07edd4 */
	.word 0x1BC0A80F
	stmdaeq	r7, {r8, ip, sp, lr, pc}
	/* 54D98: tstlt	r0, r9, lsl #16 */
	.word 0xB1009809
	stmdbne	r1, {r0, sp}^
	/* 54DA0: mvnvc	lr, r1, lsl #22 */
	.word 0x71EAEB01
	andeq	lr, r8, r1, lsl #22
	bne _a26F434
	asrvs	r1, r0, #28
	strbeq	r7, [r0], r0, lsr #16
	strtmi	sp, [r0], -r2, lsl #8
	stc2l	7, cr15, [r2, #1016]	@ 0x3f8
	/* 54DBC: @ <UNDEFINED> instruction: 0xb1289809 */
	.word 0xB1289809
	/* 54DC0: ldrdcs	lr, [r1, -r4] */
	.word 0x2101E9D4
	/* 54DC4: bvs	0x866c0c */
	.word 0x6A204790
	eorvs	r1, r0, #64, 24	@ 0x4000
	strbeq	r7, [r0], r0, lsr #16
	strtmi	sp, [r0], -r2, lsr #10
	ldc2	7, cr15, [r4, #1016]!	@ 0x3f8
	/* 54DD8: mcrcs	0, 0, lr, cr0, cr14, {0} */
	.word 0x2E00E01E
	ldrmi	sp, [r3, #2820]!	@ 0xb04
	stmdage	r1, {r1, r8, sl, fp, ip, lr, pc}
	and	r5, r0, r0, lsl #27
	ldmib	r4, {r4, r5, sp}^
	ldrmi	r2, [r0, r1, lsl #2]
	mcrrne	10, 2, r6, r0, cr0
	/* 54DF4: lfmne	f6, 2, [r6], #-128	@ 0xffffff80 */
	.word 0x1C766220
	andeq	pc, r1, sl, lsr #3
	beq _a08F780
	/* 54E00: @ <UNDEFINED> instruction: 0xf7ffd10a */
	.word 0xF7FFD10A
	stmiavs	r0, {r0, r1, r4, r6, r7, r8, r9, fp, ip, sp, lr, pc}^
	mcrrpl	8, 0, r6, r0, cr1
	/* 54E0C: ldrdcs	lr, [r1, -r4] */
	.word 0x2101E9D4
	/* 54E10: bvs	0x866c58 */
	.word 0x6A204790
	eorvs	r1, r0, #64, 24	@ 0x4000
	/* 54E18: @ <UNDEFINED> instruction: 0xf1a51e28 */
	.word 0xF1A51E28
	/* 54E1C: cfldr64le	mvdx0, [ip], {1} */
	.word 0xDCDC0501
	ldmib	r4, {r0, r1, r2, sp, lr, pc}^
	/* 54E24: @ <UNDEFINED> instruction: 0xf8172101 */
	.word 0xF8172101
	ldrmi	r0, [r0, r1, lsl #22]
	mcrrne	10, 2, r6, r0, cr0
	/* 54E30: @ <UNDEFINED> instruction: 0xf1b86220 */
	.word 0xF1B86220
	/* 54E34: @ <UNDEFINED> instruction: 0xf1a80100 */
	.word 0xF1A80100
	ldclle	8, cr0, [r2], #4
	/* 54E3C: @ <UNDEFINED> instruction: 0xf7fe4620 */
	.word 0xF7FE4620
	/* 54E40: mulcs	r3, r5, sp */
	.word 0x2003FD95
	/* 54E44: @ <UNDEFINED> instruction: 0xe648b011 */
	.word 0xE648B011
	mcrrne	9, 0, r6, sl, cr1	@ <UNPREDICTABLE>
	stmdavc	r8, {r1, r8, sp, lr}
	strlt	r4, [r0, #-1904]	@ 0xfffff890
	stmib	sp, {r0, r1, r2, r3, r7, ip, sp, pc}^
	/* 54E58: tstcs	r0, r1, lsl #2 */
	.word 0x21003101
	stmdbmi	r5, {r0, r2, r8, ip, pc}
	stmib	sp, {r0, r3, r4, r5, r6, sl, lr}^
	ldrmi	r1, [r1], -r3
	/* 54E68: @ <UNDEFINED> instruction: 0xf7fe4668 */
	.word 0xF7FE4668
	andlt	pc, pc, fp, asr lr	@ <UNPREDICTABLE>
	andeq	fp, r0, r0, lsl #26
	/* 54E74: @ <UNDEFINED> instruction: 0xffffffe5 */
	.word 0xFFFFFFE5
	/* 54E78: @ <UNDEFINED> instruction: 0xf802680a */
	.word 0xF802680A
	andvs	r0, sl, r1, lsl #22
	ldmib	r1, {r4, r5, r6, r8, r9, sl, lr}^
	addsmi	r2, sl, #0, 6
	/* 54E88: lfmne	f5, 3, [r3], {2} */
	.word 0x1C53D202
	andsvc	r6, r0, fp
	ldrlt	r4, [r0, #-1904]	@ 0xfffff890
	/* 54E94: tstlt	r3, r3, asr #18 */
	.word 0xB1136943
	andhi	pc, r0, pc, lsr #7
	/* 54E9C: @ <UNDEFINED> instruction: 0xf7fee001 */
	.word 0xF7FEE001
	andcs	pc, r1, r6, ror sp	@ <UNPREDICTABLE>
	ldmdavc	r2, {r4, r8, sl, fp, ip, sp, pc}
	/* 54EA8: msreq	CPSR_s, r0, lsl #2 */
	.word 0x0124F100
	andcs	r7, r0, #10
	andcs	r7, r1, #74	@ 0x4a
	ldmdavs	r1, {r0, r2, r3, r5, r6, r7, r8, r9, sl, sp, lr, pc}
	rscscc	pc, pc, #79	@ 0x4f
	ldrlt	lr, [r0, #-2025]	@ 0xfffff817
	/* 54EC0: @ <UNDEFINED> instruction: 0xf8d4f000 */
	.word 0xF8D4F000
	/* 54EC4: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	stmialt	sl, {ip, sp, lr, pc}^
	sub	r1, r0, #10
	sub	r0, r0, r0, lsr #2
	add	r0, r0, r0, lsr #4
	add	r0, r0, r0, lsr #8
	add	r0, r0, r0, lsr #16
	lsr	r0, r0, #3
	add	r2, r0, r0, lsl #2
	subs	r1, r1, r2, lsl #1
	addpl	r0, r0, #1
	addmi	r1, r1, #10
	bx	lr
	ldrbmi	r4, [r0, -r0, lsl #16]!
	addscs	r4, r7, r0, ror r4
	mvnsmi	lr, sp, lsr #18
	/* 54F04: @ <UNDEFINED> instruction: 0x4604461f */
	.word 0x4604461F
	stmdavs	r1, {r0, r1, r9, sl, sp}
	/* 54F0C: vst1.8	{d2-d3}, [r1], r7 */
	.word 0xF4012A07
	/* 54F10: blle	0x16cf18 */
	.word 0xDB046000
	ldrge	fp, [r6, #-264]	@ 0xfffffef8
	ldrge	lr, [r6, #-5]
	/* 54F1C: tstlt	r8, r3 */
	.word 0xB108E003
	and	sl, r0, r5, lsl r5
	/* 54F24: @ <UNDEFINED> instruction: 0xf021a515 */
	.word 0xF021A515
	eorvs	r0, r0, r0, lsl r0
	/* 54F2C: vdivne.f16	s13, s1, s1	@ <UNPREDICTABLE> */
	.word 0x1EC069A0
	/* 54F30: smlatblt	pc, r0, r1, r6	@ <UNPREDICTABLE> */
	.word 0xB10F61A0
	asrvs	r1, r0, #28
	/* 54F38: @ <UNDEFINED> instruction: 0xf7fe4620 */
	.word 0xF7FE4620
	/* 54F3C: cmplt	pc, r1, lsl #26	@ <UNPREDICTABLE> */
	.word 0xB14FFD01
	/* 54F40: ldrdcs	lr, [r1, -r4] */
	.word 0x2101E9D4
	/* 54F44: @ <UNDEFINED> instruction: 0x47904638 */
	.word 0x47904638
	mcrrne	10, 2, r6, r0, cr0
	/* 54F4C: sfmne	f6, 2, [r0], {32} */
	.word 0x1CC06220
	and	r6, r6, r0, lsr #4
	ldrb	r6, [sl, r0, lsr #20]!
	/* 54F58: ldrdcs	lr, [r1, -r4] */
	.word 0x2101E9D4
	/* 54F5C: bleq	0xd2fb8 */
	.word 0x0B01F815
	/* 54F60: mrcne	7, 3, r4, cr6, cr0, {4} */
	.word 0x1E764790
	/* 54F64: @ <UNDEFINED> instruction: 0x4620d2f8 */
	.word 0x4620D2F8
	stc2	7, cr15, [r0, #-1016]	@ 0xfffffc08
	ldrhhi	lr, [r0, #141]!	@ 0x8d
	subeq	r4, lr, lr, asr #2
	rsbeq	r6, lr, lr, ror #2
	subeq	r4, r6, r9, asr #28
	rsbeq	r6, r6, r9, ror #28
	ldrbmi	lr, [r0, sp, lsr #18]!
	pkhbtmi	r4, r1, r6, lsl #12
	/* 54F88: bmi	0xd811b8 */
	.word 0x4A34B08A
	/* 54F8C: bgt	0x3a617c */
	.word 0xCA0D447A
	andeq	lr, sp, sp, lsl #17
	ldrbtmi	r4, [sl], #-2609	@ 0xfffff5cf
	/* 54F98: stcge	12, cr1, [r3], {146}	@ 0x92 */
	.word 0xAC031C92
	stm	r4, {r0, r2, r3, r9, fp, lr, pc}
	/* 54FA0: @ <UNDEFINED> instruction: 0xf501000d */
	.word 0xF501000D
	ldrsbcs	r5, [r7, -ip]!
	/* 54FA8: @ <UNDEFINED> instruction: 0xf7ff301b */
	.word 0xF7FF301B
	/* 54FAC: @ <UNDEFINED> instruction: 0xf1b1e9d8 */
	.word 0xF1B1E9D8
	/* 54FB0: @ <UNDEFINED> instruction: 0xf1a0041b */
	.word 0xF1A0041B
	strle	r0, [r2, #-1408]	@ 0xfffffa80
	andcs	r4, r1, r4, ror #4
	andcs	lr, r0, r0
	/* 54FC0: @ <UNDEFINED> instruction: 0xa098f8df */
	.word 0xA098F8DF
	strcs	r4, [r0, -r0, lsl #13]
	/* 54FC8: @ <UNDEFINED> instruction: 0xf1aa44fa */
	.word 0xF1AA44FA
	/* 54FCC: @ <UNDEFINED> instruction: 0xe00e0ab8 */
	.word 0xE00E0AB8
	andle	r0, sl, r0, ror #15
	/* 54FD4: @ <UNDEFINED> instruction: 0x46684632 */
	.word 0x46684632
	/* 54FD8: cmpeq	r7, r7, lsl #22 */
	.word 0x0147EB07
	bl _a2DDBE8
	/* 54FE0: @ <UNDEFINED> instruction: 0xf0000181 */
	.word 0xF0000181
	stm	sp, {r1, r4, r5, r6, r7, r9, sl, fp, ip, sp, lr, pc}
	rsbne	r0, r4, r7
	/* 54FEC: stccs	12, cr1, [r0], {127}	@ 0x7f */
	.word 0x2C001C7F
	svcmi	0x001ad1ee
	svccc	0x00a8447f
	/* 54FF8: @ <UNDEFINED> instruction: 0x07e8e019 */
	.word 0x07E8E019
	bl _a249058
	/* 55000: @ <UNDEFINED> instruction: 0xf10d1004 */
	.word 0xF10D1004
	ldm	r0, {r3, r4, r9, fp}
	stm	sl, {r1, r2, r3}
	stmiavs	r0, {r1, r2, r3}^
	/* 55010: strdle	r4, [r1, -r0] */
	.word 0xD10142F0
	/* 55014: mulls	r8, r8, r9 */
	.word 0x90081998
	movwcs	r4, #5682	@ 0x1632
	stmdage	r3, {r1, r2, r8, fp, sp, pc}
	/* 55020: cdp2	0, 13, cr15, cr3, cr0, {0} */
	.word 0xFED3F000
	stm	r3, {r0, r1, r8, r9, fp, sp, pc}
	rsbne	r0, sp, r7
	stccs	12, cr1, [r0, #-400]	@ 0xfffffe70
	/* 55030: @ <UNDEFINED> instruction: 0xf04fd1e3 */
	.word 0xF04FD1E3
	ldrtmi	r0, [r2], -r1, lsl #6
	/* 55038: @ <UNDEFINED> instruction: 0xf1b84669 */
	.word 0xF1B84669
	stmdage	r3, {r8, r9, sl, fp}
	/* 55040: @ <UNDEFINED> instruction: 0xf000d002 */
	.word 0xF000D002
	and	pc, r1, sp, lsr #29
	/* 55048: cdp2	0, 11, cr15, cr15, cr0, {0} */
	.word 0xFEBFF000
	smlabteq	r0, r9, r9, lr
	andcs	pc, r8, r9, asr #17
	pop	{r1, r3, ip, sp, pc}
	/* 55058: strdeq	r8, [r0], -r0 */
	.word 0x000087F0
	eoreq	r7, sp, r4, lsl fp
	andle	r2, r1, r0, lsl #16
	ldmdalt	sl, {ip, sp, lr, pc}
	andeq	r4, r0, r0, ror r7
	/* 5506C: tstcs	r0, r0, lsl r5 */
	.word 0x2100B510
	/* 55070: @ <UNDEFINED> instruction: 0xf000a002 */
	.word 0xF000A002
	andcs	pc, r1, r7, asr #16
	andeq	fp, r0, r0, lsl sp
	subpl	r4, r7, r3, asr r9
	/* 55080: bcc	0x13e69e0 */
	.word 0x3A4E4656
	rsbsvc	r5, r5, #32
	ldmdbvs	r6!, {r0, r2, r5, r6, sp}^
	/* 5508C: cmnvs	r5, r2, ror r4 */
	.word 0x61757472
	/* 55090: cdpvs	0, 6, cr2, cr6, cr12, {3} */
	.word 0x6E66206C
	stclvs	3, cr6, [r1], #-128	@ 0xffffff80
	rsbeq	r6, r4, ip, ror #10
	andscs	r4, r8, r1, lsl #18
	ldrb	sp, [lr, fp, lsr #31]!
	andeq	r0, r2, r6, lsr #32
	/* 550A8: @ <UNDEFINED> instruction: 0xf7ff4675 */
	.word 0xF7FF4675
	strtmi	pc, [lr], r5, lsr #30
	strbtmi	r0, [r9], -r5
	/* 550B4: @ <UNDEFINED> instruction: 0xf0204653 */
	.word 0xF0204653
	strmi	r0, [r5], r7
	strlt	fp, [r0, #-24]!	@ 0xffffffe8
	svc	0x0010f7c0
	/* 550C4: strhtmi	lr, [r0], -sp */
	.word 0x4020E8BD
	/* 550C8: streq	pc, [r0], -pc, asr #32 */
	.word 0x0600F04F
	/* 550CC: streq	pc, [r0, -pc, asr #32] */
	.word 0x0700F04F
	stmdaeq	r0, {r0, r1, r2, r3, r6, ip, sp, lr, pc}
	/* 550D4: bleq	0x91218 */
	.word 0x0B00F04F
	/* 550D8: tsteq	r7, r1, lsr #32	@ <UNPREDICTABLE> */
	.word 0x0107F021
	stmia	ip!, {r2, r3, r5, r7, r9, sl, lr}
	stmia	ip!, {r6, r7, r8, fp}
	stmia	ip!, {r6, r7, r8, fp}
	stmia	ip!, {r6, r7, r8, fp}
	strmi	r0, [sp], r0, asr #19
	ldrlt	r4, [r0, #-1904]	@ 0xfffff890
	/* 550F4: vrsubhn.i64	d4, <illegal reg q7.5>, q2 */
	.word 0xF3AF4604
	strtmi	r8, [r0], -r0
	/* 550FC: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	/* 55100: cdplt	7, 2, cr15, cr5, cr11, {5} */
	.word 0xBE25F7AB
	/* 55104: @ <UNDEFINED> instruction: 0x4605b570 */
	.word 0x4605B570
	andcs	r4, sl, ip, lsl #12
	stclne	0, cr14, [sp], #-0
	/* 55110: @ <UNDEFINED> instruction: 0xf811f000 */
	.word 0xF811F000
	stmdavc	r8!, {r0, r2, r4, r5, r8, ip, sp, pc}
	/* 55118: mvnsle	r2, r0, lsl #16 */
	.word 0xD1F82800
	stclne	0, cr14, [r4], #-8
	/* 55120: @ <UNDEFINED> instruction: 0xf809f000 */
	.word 0xF809F000
	stmdavc	r0!, {r2, r4, r8, ip, sp, pc}
	/* 55128: mvnsle	r2, r0, lsl #16 */
	.word 0xD1F82800
	ldrhtmi	lr, [r0], #-141	@ 0xffffff73
	/* 55130: vaddl.u32	q1, d15, d10 */
	.word 0xF3AF200A
	strlt	r8, [r8, #-0]
	/* 55138: @ <UNDEFINED> instruction: 0xf88d4669 */
	.word 0xF88D4669
	andcs	r0, r3, r0
	stclt	15, cr13, [r8, #-684]	@ 0xfffffd54
	andeq	r4, r0, r0, ror r7

/* ---- f_055148 @ 0x055148 (84 B) ---- */
	.section .t055148,"ax",%progbits
	.global _f055148
_f055148:
	movs	r2, #0
	rsbs	r3, r1, r0, lsr #2
	bcc _a054464
	rsbs	r3, r1, r0, lsr #5
	bcc _a054440
	rsbs	r3, r1, r0, lsr #8
	bcc _a05441C
	rsbs	r3, r1, r0, lsr #12
	bcc _a0543E8
	rsbs	r3, r1, r0, lsr #16
	bcc _a0543B8
	b _a054390
	ldrbpl	r4, [r2], #-3918	@ 0xfffff0b2
	stmdbcs	r3!, {r0, r3, r5, r6, fp, sp}^
	subspl	r6, r3, sp, asr #18
	andeq	r0, r0, pc, asr #32
	andeq	r0, r0, r8, lsl #2
	orrsmi	r5, r2, #0, 8
	/* 55190: (zero/跳过区域) */
	.word 0x00000000
	/* 55194: (zero/跳过区域) */
	.word 0x00000000
	/* 55198: (zero/跳过区域) */
	.word 0x00000000

/* ---- f_05519C @ 0x05519C (128 B) ---- */
	.section .t05519C,"ax",%progbits
	.global _f05519C
_f05519C:
	push	{r4, lr}
	ldr	r2, [pc, #1664]	@ 0x55828
	blx	r2
	teq	r0, #0
	bne _a0551F4
	mrs	r1, CPSR
	ldr	r0, [pc, #1648]	@ 0x5582c
	and	r1, r1, #31
	str	r1, [r0]
	ldr	r0, [pc, #1640]	@ 0x55830
	ldr	r2, [r0]
	ldr	r0, [pc, #1636]	@ 0x55834
	orr	r1, r1, r2
	str	r1, [r0]
	mov	r1, sp
	bic	r1, r1, #7
	ldr	r0, [pc, #1620]	@ 0x55838
	ldr	r0, [r0]
	add	r0, r0, #7
	bic	r0, r0, #7
	ldr	r2, [pc, #1608]	@ 0x5583c
	blx	r2
	pop	{r4, pc}
	pop	{r0, r1, r2, r3}
	ldr	ip, [sp, #4]
	sub	ip, ip, #4
	str	ip, [sp, #4]
	mrs	ip, SPSR
	push	{r0, ip}
	push	{r0, r1, r2, r3}
	mov	r3, sp
	sub	sp, sp, #16

/* ---- f_05521C @ 0x05521C (8 B) ---- */
	.section .t05521C,"ax",%progbits
	.global _f05521C
_f05521C:
	stmdb	r3, {sp, lr}^
	sub	r3, r3, #8

/* ---- f_055224 @ 0x055224 (584 B) ---- */
	.section .t055224,"ax",%progbits
	.global _f055224
_f055224:
	stmdb	r3!, {lr}
	ldm	r3, {lr}^
	add	sp, sp, #8
	str	r0, [sp, #24]
	ldr	r2, [pc, #1540]	@ 0x55840
	ldrb	r1, [r2]
	teq	r1, #0
	sub	r1, r1, #1
	strb	r1, [r2]
	bne _a0552CC
	ldr	r2, [pc, #1520]	@ 0x55844
	ldrb	r2, [r2]
	ldr	r3, [pc, #1516]	@ 0x55848
	ldr	r3, [r3]
	ldr	r0, [r3, r2, lsl #2]
	ldr	ip, [sp]
	bic	ip, ip, #7
	sub	r1, ip, #72	@ 0x48
	str	r1, [r0]
	add	lr, sp, #28
	ldm	lr, {r1, r2, r3}
	stmdb	ip!, {r0, r1, r2, r3}
	pop	{r0, r1}
	stmdb	ip!, {r0, r1}
	pop	{r0, r1, r2, r3}
	sub	ip, ip, #32
	stmdb	ip, {r0, r1, r2, r3}
	ldr	r0, [sp]
	ldr	r1, [pc, #1456]	@ 0x5584c
	ldr	r1, [r1]
	str	r1, [sp]
	ldm	sp, {sp}^
	ldr	r1, [pc, #1416]	@ 0x55834
	ldr	r2, [r1]
	mrs	r1, CPSR
	bic	r1, r1, #223	@ 0xdf
	orr	r1, r1, r2
	msr	CPSR_c, r1
	mov	r1, sp
	bic	r1, r1, #7
	mov	sp, r1
	bx	lr
	ldr	r0, [sp, #24]
	b _a0552A4
	ldr	r0, [pc, #1396]	@ 0x55850
	svc	0x00000000
	add	sp, sp, #16
	mrs	ip, CPSR
	bic	ip, ip, #1
	msr	CPSR_c, ip
	ldr	r0, [pc, #1376]	@ 0x55854
	blx	r0
	ldr	r0, [pc, #1348]	@ 0x55840
	ldrb	r1, [r0]
	add	r1, r1, #1
	strb	r1, [r0]
	ldr	r0, [pc, #1332]	@ 0x55840
	ldrb	r0, [r0]
	teq	r0, #0
	bne _a05542C
	ldr	r1, [pc, #1340]	@ 0x55858
	ldr	r3, [pc, #1316]	@ 0x55844
	ldrb	r0, [r1]
	teq	r0, #0
	beq _a055340
	ldr	r1, [pc, #1324]	@ 0x5585c
	ldr	r2, [r1, #40]	@ 0x28
	cmp	r2, r0
	ldrpl	r1, [pc, #1316]	@ 0x55860
	ldrbpl	r2, [r3]
	strbpl	r2, [r1]
	ldr	r1, [sp, #4]
	add	sp, sp, #16
	ands	r1, r1, #192	@ 0xc0
	bne _a0553E0
	teq	r0, #0
	beq _a0553E0
	ldr	r0, [pc, #1284]	@ 0x55864
	ldrb	r1, [r0]
	teq	r1, #0
	movne	r0, r3
	bne _a0553A4
	ldr	r0, [pc, #1268]	@ 0x55868
	ldrb	r0, [r0]
	teq	r0, #0
	bne _a0553E0
	ldr	r1, [pc, #1256]	@ 0x5586c
	ldrb	r2, [r1]
	teq	r2, #0
	beq _a0553E0
	mov	r2, #0
	strb	r2, [r1]
	mov	r0, r3
	ldrb	r1, [r3, #1]!
	teq	r1, #0
	beq _a055398
	ldrb	r2, [r0]
	teq	r1, r2
	beq _a0553E0
	ldr	r3, [pc, #1168]	@ 0x55848
	ldr	r3, [r3]
	ldr	r2, [r3, r2, lsl #2]
	ldr	ip, [r2]
	add	ip, ip, #48	@ 0x30
	stmdb	ip, {r4, r5, r6, r7, r8, r9, sl, fp}
	strb	r1, [r0]
	ldr	r1, [r3, r1, lsl #2]
	ldr	ip, [r1]
	add	ip, ip, #16
	ldm	ip!, {r4, r5, r6, r7, r8, r9, sl, fp}
	b _a0553F4
	ldr	r0, [pc, #1116]	@ 0x55844
	ldrb	r0, [r0]
	ldr	r1, [pc, #1112]	@ 0x55848
	ldr	r1, [r1]
	ldr	r1, [r1, r0, lsl #2]
	ldr	ip, [r1]
	ldrb	r2, [r1, #4]
	ldr	r3, [pc, #1108]	@ 0x55858
	strb	r2, [r3]
	teq	r2, #0
	ldrne	r3, [pc, #1128]	@ 0x55878
	strbne	r2, [r3]
	ldm	ip!, {r0, r1, r2, r3}
	add	ip, ip, #32
	ldm	ip, {sp, lr}^
	add	ip, ip, #12
	ldm	ip!, {lr}
	msr	SPSR_fsxc, lr
	ldm	ip, {ip, pc}^
	mov	ip, sp
	ldm	ip, {sp, lr}^
	add	sp, sp, #8
	pop	{r0, r1, r2, r3, ip, lr}
	msr	SPSR_fsxc, lr
	ldm	sp!, {ip, pc}^
	pop	{r0, r1, r2, r3}
	mrs	ip, CPSR
	orr	ip, ip, #31
	msr	CPSR_c, ip
	mov	r0, sp
	bic	r1, r1, #192	@ 0xc0
	ldr	ip, [pc, #1048]	@ 0x5587c
	ldr	ip, [ip]
	orr	r1, r1, ip
	push	{r0, r1, r2, r3}

/* ---- f_05546C @ 0x05546C (404 B) ---- */
	.section .t05546C,"ax",%progbits
	.global _f05546C
_f05546C:
	push	{r0, lr}
	ldr	r2, [pc, #1012]	@ 0x5586c
	mov	r0, #1
	strb	r0, [r2]
	mov	r0, #0
	tst	r1, #128	@ 0x80
	bne _a0555B4
	ldr	r1, [pc, #944]	@ 0x55840
	ldrb	r1, [r1]
	teq	r1, #0
	bne _a0555B4
	ldr	r1, [pc, #968]	@ 0x55868
	ldrb	r1, [r1]
	teq	r1, #0
	bne _a0555B4
	ldr	r1, [pc, #936]	@ 0x55858
	ldrb	r1, [r1]
	teq	r1, #0
	beq _a0555B4
	mrs	lr, CPSR
	bic	lr, lr, #128	@ 0x80
	msr	CPSR_c, lr
	nop	{0}
	orr	lr, lr, #128	@ 0x80
	msr	CPSR_c, lr
	ldr	ip, [pc, #916]	@ 0x5586c
	ldrb	lr, [ip]
	teq	lr, #0
	beq _a0555B4
	push	{r0, r1}
	ldr	ip, [pc, #888]	@ 0x55864
	ldrb	r1, [ip]
	teq	r1, #0
	mov	r0, #0
	ldr	lr, [pc, #840]	@ 0x55844
	strb	r0, [ip]
	ldrb	r0, [lr]
	bne _a05551C
	ldr	ip, [pc, #864]	@ 0x5586c
	mov	r1, #0
	strb	r1, [ip]
	ldrb	r1, [lr, #1]!
	teq	r1, #0
	beq _a055510
	ldr	lr, [pc, #800]	@ 0x55844
	strb	r1, [lr]
	teq	r0, r1
	ldr	lr, [pc, #792]	@ 0x55848
	ldr	lr, [lr]
	ldr	ip, [lr, r0, lsl #2]
	beq _a055598
	pop	{r0, r1}
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp}
	str	sp, [ip]
	ldr	r0, [pc, #760]	@ 0x55844
	ldrb	r0, [r0]
	ldr	r1, [pc, #756]	@ 0x55848
	ldr	r1, [r1]
	ldr	r1, [r1, r0, lsl #2]
	ldr	r4, [r1]
	ldrb	r2, [r1, #4]
	ldr	r3, [pc, #752]	@ 0x55858
	strb	r2, [r3]
	teq	r2, #0
	ldrne	r3, [pc, #772]	@ 0x55878
	strbne	r2, [r3]
	mov	ip, r4
	mrs	r0, CPSR
	bic	r0, r0, #12
	msr	CPSR_c, r0
	ldm	ip, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, sp, lr}^
	add	ip, ip, #60	@ 0x3c
	ldm	ip!, {lr}
	msr	SPSR_fsxc, lr
	ldm	ip, {ip, pc}^
	ldrb	r0, [ip, #4]
	ldr	r1, [pc, #692]	@ 0x55858
	strb	r0, [r1]
	teq	r0, #0
	ldrne	r1, [pc, #712]	@ 0x55878
	strbne	r0, [r1]
	pop	{r0, r1}
	mov	ip, sp
	mrs	r1, CPSR
	bic	r1, r1, #12
	msr	CPSR_c, r1
	ldm	ip, {sp, lr}^
	add	ip, ip, #12
	ldm	ip!, {r1}
	msr	SPSR_fsxc, r1
	ldm	ip, {ip, pc}^
	pop	{r0, r1, r2, r3}
	mrs	ip, CPSR
	orr	ip, ip, #31
	msr	CPSR_c, ip
	mov	r0, sp
	bic	r1, r1, #192	@ 0xc0
	ldr	ip, [pc, #644]	@ 0x5587c
	ldr	ip, [ip]
	orr	r1, r1, ip
	push	{r0, r1, r2, r3}

/* ---- f_055600 @ 0x055600 (88 B) ---- */
	.section .t055600,"ax",%progbits
	.global _f055600
_f055600:
	push	{r0, lr}
	ldr	r0, [pc, #636]	@ 0x55888
	ldr	r2, [r0]
	ldr	r0, [pc, #632]	@ 0x5588c
	ldr	r3, [r0]
	ldr	r0, [pc, #628]	@ 0x55890
	ldr	r1, [r0]
	mov	r0, #1
	ldr	ip, [pc, #580]	@ 0x5586c
	strb	r0, [ip]
	mov	r0, #0
	b _a0554B8
	pop	{r0, r1, r2, r3}
	mrs	ip, CPSR
	orr	ip, ip, #31
	msr	CPSR_c, ip
	mov	r0, sp
	bic	r1, r1, #192	@ 0xc0
	ldr	ip, [pc, #556]	@ 0x5587c
	ldr	ip, [ip]
	orr	r1, r1, ip
	push	{r0, r1, r2, r3}

/* ---- f_055658 @ 0x055658 (240 B) ---- */
	.section .t055658,"ax",%progbits
	.global _f055658
_f055658:
	push	{r0, lr}
	mov	r0, #0
	b _a0554E0
	add	sp, sp, #16
	ldr	lr, [pc, #468]	@ 0x55844
	ldrb	r4, [lr, #1]!
	teq	r4, #0
	beq _a05566C
	ldr	r0, [pc, #452]	@ 0x55844
	strb	r4, [r0]
	ldr	r1, [pc, #448]	@ 0x55848
	ldr	r1, [r1]
	ldr	r1, [r1, r4, lsl #2]
	ldr	ip, [r1]
	ldrb	r2, [r1, #4]
	ldr	r3, [pc, #444]	@ 0x55858
	strb	r2, [r3]
	teq	r2, #0
	ldrne	r3, [pc, #464]	@ 0x55878
	strbne	r2, [r3]
	ldm	ip, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, sp, lr}^
	add	ip, ip, #60	@ 0x3c
	ldm	ip!, {lr}
	msr	SPSR_fsxc, lr
	ldm	ip, {ip, pc}^
	pop	{r0, r1}
	bic	r0, r1, #192	@ 0xc0
	orr	r0, r0, #128	@ 0x80
	ldr	ip, [pc, #428]	@ 0x5587c
	and	r2, r1, #192	@ 0xc0
	str	r2, [ip]
	msr	SPSR_fsxc, r0
	ldm	sp!, {ip, pc}^
	pop	{r0, r1}
	bic	r0, r1, #192	@ 0xc0
	ldr	ip, [pc, #400]	@ 0x5587c
	ldr	r1, [ip]
	orr	r1, r1, r0
	mov	r0, #0
	msr	SPSR_fsxc, r1
	ldm	sp!, {ip, pc}^
	pop	{r0, r1}
	bic	r0, r1, #192	@ 0xc0
	ldr	ip, [pc, #368]	@ 0x5587c
	ldr	r1, [ip]
	orr	r1, r1, r0
	msr	SPSR_fsxc, r1
	ldm	sp!, {ip, pc}^
	pop	{r0, r1}
	mrs	r0, CPSR
	orr	ip, r0, #15
	bic	ip, ip, #192	@ 0xc0
	ldr	r3, [pc, #332]	@ 0x5587c
	ldr	r2, [r3]
	orr	ip, r2, ip
	msr	CPSR_c, ip
	msr	CPSR_c, r0
	str	r2, [r3]
	msr	SPSR_fsxc, r1
	ldm	sp!, {ip, pc}^

/* ---- f_055748 @ 0x055748 (12 B) ---- */
	.section .t055748,"ax",%progbits
	.global _f055748
_f055748:
	mov	sp, r0
	ldr	lr, [pc, #324]	@ 0x55898
	bx	lr

/* ---- f_055754 @ 0x055754 (32 B) ---- */
	.section .t055754,"ax",%progbits
	.global _f055754
_f055754:
	ldr	r0, [pc, #276]	@ 0x55870
	svc	0x00000000
	bx	lr
	pop	{r0, r1}
	and	r0, r1, #192	@ 0xc0
	orr	r1, r1, #128	@ 0x80
	msr	SPSR_fsxc, r1
	ldm	sp!, {ip, pc}^

/* ---- f_055774 @ 0x055774 (44 B) ---- */
	.section .t055774,"ax",%progbits
	.global _f055774
_f055774:
	mov	r1, r0
	ldr	r0, [pc, #244]	@ 0x55874
	svc	0x00000000
	bx	lr
	pop	{r0, r2}
	bic	r0, r2, #192	@ 0xc0
	orr	r2, r0, r1
	msr	SPSR_fsxc, r2
	ldm	sp!, {ip, pc}^
	bx	lr
	bx	lr

/* ---- f_0557A0 @ 0x0557A0 (40 B) ---- */
	.section .t0557A0,"ax",%progbits
	.global _f0557A0
_f0557A0:
	ldr	r0, [pc, #216]	@ 0x55880
	svc	0x00000000
	bx	lr
	pop	{r0, r1}
	/* 557B0: mrc	15, 0, r0, cr1, cr0, {0} */
	.word 0xEE110F10
	tst	r0, #33554432	@ 0x2000000
	moveq	r0, #0
	movne	r0, #512	@ 0x200
	msr	SPSR_fsxc, r1
	ldm	sp!, {ip, pc}^

/* ---- f_0557C8 @ 0x0557C8 (1244 B) ---- */
	.section .t0557C8,"ax",%progbits
	.global _f0557C8
_f0557C8:
	push	{r0, r1, r2, r3, ip, lr}
	ldr	r0, [pc, #68]	@ 0x55818
	teq	r0, #0
	blxne	r0
	push	{r4, r5}
	ldr	r4, [pc, #48]	@ 0x55814
	teq	r4, #0
	beq _a055800
	ldr	ip, [r4]
	ldr	r0, [r4, #4]
	blx	ip
	ldr	r4, [r4, #8]
	teq	r4, #0
	bne _a0557E8
	pop	{r4, r5}
	ldr	r0, [pc, #16]	@ 0x5581c
	teq	r0, #0
	svcne	0x00000000
	pop	{r0, r1, r2, r3, ip, pc}
	/* 55814: (zero/跳过区域) */
	.word 0x00000000
	/* 55818: (zero/跳过区域) */
	.word 0x00000000
	/* 5581C: (zero/跳过区域) */
	.word 0x00000000
	andeq	r5, r0, ip, asr #16
	addscs	r6, r4, r0, ror #22
	andscs	r5, r1, r4, lsr pc
	/* 5582C: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208002D0
	andscs	r4, r6, r0, lsr #11
	addcs	r0, r0, ip, asr #5
	andscs	r0, r0, ip, lsr #4
	/* 5583C: @ <UNDEFINED> instruction: 0x20151fd8 */
	.word 0x20151FD8
	/* 55840: strdcs	r0, [r0], lr */
	.word 0x208002FE
	addscs	r7, r4, ip, asr #2
	andscs	r5, r5, r4, lsr #16
	addcs	r0, r0, r4, lsl r3
	/* 55850: @ <UNDEFINED> instruction: 0x201552dc */
	.word 0x201552DC
	andscs	r6, r1, r0, lsr #6
	/* 55858: strdcs	r0, [r0], ip */
	.word 0x208002FC
	andscs	r4, r6, r4, asr #10
	addcs	r0, r0, r2, lsl #6
	addcs	r0, r0, r0, lsl #6
	/* 55868: strdcs	r0, [r0], pc	@ <UNPREDICTABLE> */
	.word 0x208002FF
	/* 5586C: strdcs	r0, [r0], sp */
	.word 0x208002FD
	andscs	r5, r5, r0, ror #14
	andscs	r5, r5, r4, lsl #15
	addcs	r0, r0, r3, lsl #6
	/* 5587C: strdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208002F0
	andscs	r5, r5, ip, lsr #15
	andeq	r0, r0, r0
	addcs	r0, r0, r8, lsl #6
	addcs	r0, r0, ip, lsl #6
	addcs	r0, r0, r0, lsl r3
	andeq	r0, r0, r0
	andscs	pc, r4, r4, ror sl	@ <UNPREDICTABLE>
	/* 5589C: (zero/跳过区域) */
	.word 0x00000000
	/* 558A0: (zero/跳过区域) */
	.word 0x00000000
	/* 558A4: (zero/跳过区域) */
	.word 0x00000000
	mcrreq	10, 5, lr, r0, cr15
	/* 558AC: @ <UNDEFINED> instruction: 0xf091bf08 */
	.word 0xF091BF08
	/* 558B0: b	0x14194b8 */
	.word 0xEA4F0F00
	/* 558B4: b	0x141e6ec */
	.word 0xEA4F238C
	/* 558B8: b	0x111e3c4 */
	.word 0xEA4322C1
	/* 558BC: b	0x1429e08 */
	.word 0xEA4F5151
	svclt	0x0018501c
	rscsmi	pc, r0, r0, lsl #10
	eorseq	lr, r0, pc, asr #20
	/* 558CC: @ <UNDEFINED> instruction: 0xf041bf18 */
	.word 0xF041BF18
	/* 558D0: b	0x1825cd8 */
	.word 0xEA5F4100
	/* 558D4: @ <UNDEFINED> instruction: 0xf0005c6c */
	.word 0xF0005C6C
	/* 558D8: @ <UNDEFINED> instruction: 0xf1bc8029 */
	.word 0xF1BC8029
	svclt	0x00083fff
	addmi	pc, r0, r0, asr #32
	/* 558E4: ldceq	7, cr4, [r3], {112}	@ 0x70 */
	.word 0x0C134770
	ldreq	fp, [r2], #-3846	@ 0xfffff0fa
	/* 558EC: ldceq	0, cr15, [r0], {79}	@ 0x4f */
	.word 0x0C10F04F
	/* 558F0: stceq	0, cr15, [r0], {79}	@ 0x4f */
	.word 0x0C00F04F
	svclt	0x00040e13
	/* 558F8: @ <UNDEFINED> instruction: 0xf10c0212 */
	.word 0xF10C0212
	svceq	0x00130c08
	/* 55900: tsteq	r2, r4, lsl #30 */
	.word 0x0112BF04
	/* 55904: stfeqd	f7, [r4], {12} */
	.word 0x0C04F10C
	svclt	0x00040f93
	/* 5590C: cps	#18 */
	.word 0xF10C0092
	svceq	0x00d30c02
	subseq	fp, r2, r4, lsl #30
	/* 55918: stfeqd	f7, [r1], {12} */
	.word 0x0C01F10C
	/* 5591C: @ <UNDEFINED> instruction: 0xf04f4611 */
	.word 0xF04F4611
	/* 55920: @ <UNDEFINED> instruction: 0xf1a00200 */
	.word 0xF1A00200
	/* 55924: bl	0xfe8559a8 */
	.word 0xEBA0001F
	ldrbmi	r0, [r0, -ip]!
	svcmi	0x0000f011
	ldrbmi	fp, [r0, -r8, lsl #30]!
	/* 55934: tstmi	r0, r1, lsr r0	@ <UNPREDICTABLE> */
	.word 0x4100F031
	svcge	0x00d5f43f
	svclt	0x00060c0b
	/* 55940: @ <UNDEFINED> instruction: 0xf04f0409 */
	.word 0xF04F0409
	/* 55944: @ <UNDEFINED> instruction: 0xf04f0c10 */
	.word 0xF04F0C10
	/* 55948: cdpeq	12, 0, cr0, cr11, cr0, {0} */
	.word 0x0E0B0C00
	andeq	fp, r9, #4, 30
	/* 55950: stfeqd	f7, [r8], {12} */
	.word 0x0C08F10C
	svclt	0x00040f0b
	/* 55958: cps	#9 */
	.word 0xF10C0109
	svceq	0x008b0c04
	addeq	fp, r9, r4, lsl #30
	/* 55964: stfeqd	f7, [r2], {12} */
	.word 0x0C02F10C
	svclt	0x00040fcb
	/* 5596C: cps	#9 */
	.word 0xF10C0049
	/* 55970: @ <UNDEFINED> instruction: 0xf1cc0c01 */
	.word 0xF1CC0C01
	/* 55974: bl	0xfe8565fc */
	.word 0xEBA00320
	/* 55978: blx	0x8d59b0 */
	.word 0xFA22000C
	/* 5597C: blx	0x112590 */
	.word 0xFA02F303
	/* 55980: b	0x10d21b8 */
	.word 0xEA41F20C
	/* 55984: cps	#3 */
	.word 0xF1000103
	ldrbmi	r0, [r0, -r1]!
	/* 5598C: ldclmi	0, cr15, [pc], #-128	@ 0x55914 */
	.word 0x4C7FF020
	andeq	lr, r3, r0, lsl #21
	/* 55994: ldrbmi	pc, [pc, -r3, lsr #32]!	@ <UNPREDICTABLE> */
	.word 0x477FF023
	movweq	lr, #31660	@ 0x7bac
	/* 5599C: cmnpl	ip, #12582912	@ 0xc00000	@ <UNPREDICTABLE> */
	.word 0x537CF503
	andmi	pc, r0, r0
	/* 559A4: mvnseq	pc, #-1073741824	@ 0xc0000000 */
	.word 0x03FFF103
	stmibmi	r0, {r0, r2, r3, r5, r8, fp, sp, lr, pc}
	/* 559AC: blmi	0x5d02f0 */
	.word 0x4B15EA4F
	/* 559B0: b	0x14429dc */
	.word 0xEA4FB409
	/* 559B4: b	0x9a660c */
	.word 0xEA254314
	/* 559B8: b	0x9691ec */
	.word 0xEA244E0B
	/* 559BC: vadd.i8	d4, d15, d3 */
	.word 0xF20F4803
	bl _a1DF1D8
	stmdaeq	r9, {r0, r1, r4, r8, r9, sl, sp}^
	/* 559C8: b	0x1833ac8 */
	.word 0xEA5F783E
	/* 559CC: blx	0x11629e */
	.word 0xFB030232
	/* 559D0: @ <UNDEFINED> instruction: 0xf5c76706 */
	.word 0xF5C76706
	/* 559D4: blx	0x2175de */
	.word 0xFB070700
	/* 559D8: b	0x14531f8 */
	.word 0xEA4FF606
	/* 559DC: b	0x1423734 */
	.word 0xEA4F3754
	/* 559E0: @ <UNDEFINED> instruction: 0xf10646d6 */
	.word 0xF10646D6
	/* 559E4: blx	0x2171f6 */
	.word 0xFB070602
	/* 559E8: @ <UNDEFINED> instruction: 0xf1cc6c06 */
	.word 0xF1CC6C06
	/* 559EC: b	0x142c9f4 */
	.word 0xEA4F5C00
	/* 559F0: b	0xb67668 */
	.word 0xEA2C471C
	/* 559F4: blx	0x228a1a */
	.word 0xFB074C07
	/* 559F8: blx	0x392a1a */
	.word 0xFB0CF406
	bl _a192E1C
	/* 55A00: b	0x142725c */
	.word 0xEA4F4615
	svclt	0x00341696
	/* 55A08: @ <UNDEFINED> instruction: 0xf04f2000 */
	.word 0xF04F2000
	/* 55A0C: b	0x1425a14 */
	.word 0xEA4F4000
	/* 55A10: blx	0x1e395e */
	.word 0xFB0637D1
	/* 55A14: b	0x1454a38 */
	.word 0xEA4FFC07
	/* 55A18: blx	0x368a92 */
	.word 0xFB0C4C1C
	/* 55A1C: blne	0xff513650 */
	.word 0x1BD2F70B
	/* 55A20: @ <UNDEFINED> instruction: 0xf70cfb03 */
	.word 0xF70CFB03
	/* 55A24: tsteq	r7, r1, ror #22 */
	.word 0x0107EB61
	/* 55A28: @ <UNDEFINED> instruction: 0xf70efb0c */
	.word 0xF70EFB0C
	/* 55A2C: @ <UNDEFINED> instruction: 0x4007ebb0 */
	.word 0x4007EBB0
	andsmi	lr, r7, #116736	@ 0x1c800
	/* 55A34: @ <UNDEFINED> instruction: 0xf708fb0c */
	.word 0xF708FB0C
	/* 55A38: bl	0xfe905710 */
	.word 0xEBA2BF34
	/* 55A3C: bl	0xfece6260 */
	.word 0xEBB24207
	/* 55A40: bl	0x18a6264 */
	.word 0xEB614207
	/* 55A44: b	0x1425ea8 */
	.word 0xEA4F4117
	/* 55A48: b	0x1426a80 */
	.word 0xEA4F440C
	/* 55A4C: blx	0x1d789a */
	.word 0xFB060791
	/* 55A50: b	0x1454a74 */
	.word 0xEA4FFC07
	/* 55A54: blx	0x368ace */
	.word 0xFB0C4C1C
	/* 55A58: bl	0xfec9368c */
	.word 0xEBB0F70B
	/* 55A5C: bl	0x1ce5d80 */
	.word 0xEB7240C7
	/* 55A60: blx	0x1223c6 */
	.word 0xFB033257
	svclt	0x0034f70c
	sbcmi	lr, r7, #165888	@ 0x28800
	sbcmi	lr, r7, #182272	@ 0x2c800
	/* 55A70: cmpcc	r7, r1, ror #22 */
	.word 0x3157EB61
	/* 55A74: @ <UNDEFINED> instruction: 0xf70efb0c */
	.word 0xF70EFB0C
	strheq	lr, [r7], #176	@ 0xb0
	subsvc	lr, r7, #116736	@ 0x1c800
	/* 55A80: @ <UNDEFINED> instruction: 0xf708fb0c */
	.word 0xF708FB0C
	/* 55A84: bl	0xfe90575c */
	.word 0xEBA2BF34
	/* 55A88: bl	0xfecd65ac */
	.word 0xEBB202C7
	/* 55A8C: bl	0x18965b0 */
	.word 0xEB6102C7
	svcls	0x00037157
	orrvs	lr, r1, pc, asr #20
	orrsne	lr, r2, r1, asr #20
	strbeq	lr, [ip], #2820	@ 0xb04
	/* 55AA0: ldrbcc	lr, [r1, pc, asr #20] */
	.word 0x37D1EA4F
	addvs	lr, r2, #323584	@ 0x4f000
	/* 55AA8: stc2	11, cr15, [r7], {6}	@ <UNPREDICTABLE> */
	.word 0xFC07FB06
	addsne	lr, r0, #270336	@ 0x42000
	addvs	lr, r0, pc, asr #20
	/* 55AB4: @ <UNDEFINED> instruction: 0x4c1cea4f */
	.word 0x4C1CEA4F
	/* 55AB8: @ <UNDEFINED> instruction: 0xf70bfb0c */
	.word 0xF70BFB0C
	/* 55ABC: blx	0x11ca0e */
	.word 0xFB031BD2
	/* 55AC0: bl	0x18d36f8 */
	.word 0xEB61F70C
	/* 55AC4: blx	0x355eea */
	.word 0xFB0C0107
	/* 55AC8: bl	0xfec93708 */
	.word 0xEBB0F70E
	/* 55ACC: bl	0x1ce5af0 */
	.word 0xEB724007
	/* 55AD0: blx	0x366336 */
	.word 0xFB0C4217
	svclt	0x0034f708
	andmi	lr, r7, #165888	@ 0x28800
	andmi	lr, r7, #182272	@ 0x2c800
	/* 55AE0: tstmi	r7, r1, ror #22 */
	.word 0x4117EB61
	strpl	lr, [ip, #2639]	@ 0xa4f
	/* 55AE8: ldreq	lr, [r1, pc, asr #20] */
	.word 0x0791EA4F
	ldrcs	lr, [ip], #2820	@ 0xb04
	/* 55AF0: stc2	11, cr15, [r7], {6}	@ <UNPREDICTABLE> */
	.word 0xFC07FB06
	/* 55AF4: @ <UNDEFINED> instruction: 0x4c1cea4f */
	.word 0x4C1CEA4F
	/* 55AF8: @ <UNDEFINED> instruction: 0xf70bfb0c */
	.word 0xF70BFB0C
	strhmi	lr, [r7], #176	@ 0xb0
	subscc	lr, r7, #116736	@ 0x1c800
	/* 55B04: @ <UNDEFINED> instruction: 0xf70cfb03 */
	.word 0xF70CFB03
	/* 55B08: bl	0xfe9057e0 */
	.word 0xEBA2BF34
	/* 55B0C: bl	0xfece6630 */
	.word 0xEBB242C7
	/* 55B10: bl	0x18a6634 */
	.word 0xEB6142C7
	/* 55B14: blx	0x36207a */
	.word 0xFB0C3157
	/* 55B18: bl	0xfec93758 */
	.word 0xEBB0F70E
	/* 55B1C: bl	0x1cd5e40 */
	.word 0xEB7200C7
	/* 55B20: blx	0x372486 */
	.word 0xFB0C7257
	svclt	0x0034f708
	sbceq	lr, r7, #165888	@ 0x28800
	sbceq	lr, r7, #182272	@ 0x2c800
	/* 55B30: cmpvc	r7, r1, ror #22 */
	.word 0x7157EB61
	strbcs	lr, [ip, #-2837]	@ 0xfffff4eb
	orrvs	lr, r1, pc, asr #20
	orrsne	lr, r2, r1, asr #20
	addvs	lr, r2, #323584	@ 0x4f000
	/* 55B44: ldrbcc	lr, [r1, pc, asr #20] */
	.word 0x37D1EA4F
	addsne	lr, r0, #270336	@ 0x42000
	/* 55B4C: stc2	11, cr15, [r7], {6}	@ <UNPREDICTABLE> */
	.word 0xFC07FB06
	streq	pc, [r0], #-324	@ 0xfffffebc
	addvs	lr, r0, pc, asr #20
	/* 55B58: @ <UNDEFINED> instruction: 0x4c1cea4f */
	.word 0x4C1CEA4F
	/* 55B5C: @ <UNDEFINED> instruction: 0xf70bfb0c */
	.word 0xF70BFB0C
	/* 55B60: blx	0x11cab2 */
	.word 0xFB031BD2
	/* 55B64: bl	0x18d379c */
	.word 0xEB61F70C
	/* 55B68: blx	0x355f8e */
	.word 0xFB0C0107
	/* 55B6C: bl	0xfec937ac */
	.word 0xEBB0F70E
	/* 55B70: bl	0x1ce5b94 */
	.word 0xEB724007
	/* 55B74: blx	0x3663da */
	.word 0xFB0C4217
	svclt	0x0034f708
	andmi	lr, r7, #165888	@ 0x28800
	andmi	lr, r7, #182272	@ 0x2c800
	/* 55B84: tstmi	r7, r1, ror #22 */
	.word 0x4117EB61
	ldrne	lr, [ip, #-2837]	@ 0xfffff4eb
	orrcc	lr, r1, pc, asr #20
	orrsmi	lr, r2, r1, asr #20
	addcc	lr, r2, #323584	@ 0x4f000
	addsmi	lr, r0, #270336	@ 0x42000
	addcc	lr, r0, pc, asr #20
	/* 55BA0: strvc	lr, [ip], -pc, asr #20 */
	.word 0x760CEA4F
	streq	pc, [r0], #-324	@ 0xfffffebc
	movwmi	lr, #14920	@ 0x3a48
	stmdami	fp, {r1, r2, r3, r6, r9, fp, sp, lr, pc}
	/* 55BB0: cdpeq	0, 0, cr15, cr0, cr15, {2} */
	.word 0x0E00F04F
	/* 55BB4: @ <UNDEFINED> instruction: 0x0c08ebb2 */
	.word 0x0C08EBB2
	smlsdxeq	r3, r1, fp, lr
	strbtmi	fp, [r2], -r4, lsr #30
	/* 55BC0: bl	0x13e74ac */
	.word 0xEB4E4639
	/* 55BC4: @ <UNDEFINED> instruction: 0xf04f0e0e */
	.word 0xF04F0E0E
	stmdane	r0, {r8, r9, fp}
	/* 55BCC: cmpmi	r9, r2, asr r1 */
	.word 0x41494152
	/* 55BD0: bleq	0x350904 */
	.word 0x0B0BEB4B
	/* 55BD4: @ <UNDEFINED> instruction: 0x0c08ebb2 */
	.word 0x0C08EBB2
	smlsdxeq	r3, r1, fp, lr
	/* 55BDC: bleq	0x921d0 */
	.word 0x0B00F17B
	strbtmi	fp, [r2], -r4, lsr #30
	/* 55BE4: bl	0x13e74d0 */
	.word 0xEB4E4639
	/* 55BE8: @ <UNDEFINED> instruction: 0xf04f0e0e */
	.word 0xF04F0E0E
	stmdane	r0, {r8, r9, fp}
	/* 55BF0: cmpmi	r9, r2, asr r1 */
	.word 0x41494152
	/* 55BF4: bleq	0x350928 */
	.word 0x0B0BEB4B
	/* 55BF8: @ <UNDEFINED> instruction: 0x0c08ebb2 */
	.word 0x0C08EBB2
	smlsdxeq	r3, r1, fp, lr
	/* 55C00: bleq	0x921f4 */
	.word 0x0B00F17B
	strbtmi	fp, [r2], -r4, lsr #30
	/* 55C08: bl	0x13e74f4 */
	.word 0xEB4E4639
	/* 55C0C: b	0x149944c */
	.word 0xEA510E0E
	svclt	0x00180702
	streq	pc, [r1], -r6, asr #32
	/* 55C18: @ <UNDEFINED> instruction: 0x760eeb16 */
	.word 0x760EEB16
	andeq	pc, r0, #1073741845	@ 0x40000015
	/* 55C20: tsteq	r0, r4, asr r1	@ <UNPREDICTABLE> */
	.word 0x0100F154
	pop	{r0, r1, r8, sl, ip, lr, pc}
	pop	{r0, r3, r7, r8}
	pop	{fp, pc}
	pop	{r0, r3, r7, r8}
	ldmibne	r6!, {fp, lr}
	/* 55C38: bl	0x10a6188 */
	.word 0xEB414152
	/* 55C3C: @ <UNDEFINED> instruction: 0xf1a30101 */
	.word 0xF1A30101
	ldrbmi	r0, [r0, -r1, lsl #6]!
	/* 55C44: cdpvc	0, 7, cr8, cr15, cr0, {4} */
	.word 0x7E7F8080
	/* 55C48: bvc	0x1f34e44 */
	.word 0x7A7B7C7D
	/* 55C4C: @ <UNDEFINED> instruction: 0x76777879 */
	.word 0x76777879
	/* 55C50: cmnvc	r4, #494927872	@ 0x1d800000 */
	.word 0x73747576
	rsbsvc	r7, r1, r2, ror r1
	stclvs	14, cr6, [lr, #-444]!	@ 0xfffffe44
	/* 55C5C: bvs	0x1b30e14 */
	.word 0x6A6B6C6C
	stmdavs	r8!, {r1, r3, r5, r6, r8, fp, sp, lr}^
	strbvs	r6, [r6, #-1639]!	@ 0xfffff999
	/* 55C68: cmnvs	r3, #100, 8	@ 0x64000000 */
	.word 0x63636464
	rsbvs	r6, r1, r2, ror #2
	/* 55C70: cdppl	15, 5, cr5, cr15, cr0, {3} */
	.word 0x5E5F5F60
	mrrcpl	13, 5, r5, sp, cr14
	/* 55C78: bpl	0x172c9f0 */
	.word 0x5A5B5B5C
	ldmdapl	r9, {r1, r3, r4, r6, r8, fp, ip, lr}^
	/* 55C80: @ <UNDEFINED> instruction: 0x56575758 */
	.word 0x56575758
	ldrbpl	r5, [r5, #-1366]	@ 0xfffffaaa
	/* 55C88: cmppl	r3, #84, 8	@ 0x54000000 */
	.word 0x53535454
	/* 55C8C: cmppl	r2, r2, asr r2 */
	.word 0x51525252
	subspl	r5, r0, r1, asr r0
	/* 55C94: cdpmi	15, 4, cr4, cr15, cr15, {2} */
	.word 0x4E4F4F4F
	stclmi	13, cr4, [sp, #-312]	@ 0xfffffec8
	/* 55C9C: blmi	0x1368dd4 */
	.word 0x4B4C4C4C
	/* 55CA0: bmi	0x12e89d4 */
	.word 0x4A4A4B4B

/* ---- f_055CA4 @ 0x055CA4 (380 B) ---- */
	.section .t055CA4,"ax",%progbits
	.global _f055CA4
_f055CA4:
	stmdbmi	r9, {r1, r3, r6, r8, fp, lr}^
	strbmi	r4, [r8, -r8, asr #16]
	strbmi	r4, [r7], -r7, asr #14
	strbmi	r4, [r5, #-1606]	@ 0xfffff9ba
	strbmi	r4, [r4], #-1093	@ 0xfffffbbb
	movtmi	r4, #13124	@ 0x3344
	submi	r4, r2, #805306372	@ 0x30000004
	/* 55CC0: cmpmi	r1, r2, asr #2 */
	.word 0x41414142
	ldrmi	r2, [ip], r0, lsl #22
	rsbseq	sp, r7, r0, lsr r4
	ldrlt	sp, [ip, #-43]	@ 0xffffffd5
	/* 55CD0: ldreq	lr, [r7, -pc, asr #20]! */
	.word 0x0737EA4F
	/* 55CD4: @ <UNDEFINED> instruction: 0xf04fb403 */
	.word 0xF04FB403
	/* 55CD8: @ <UNDEFINED> instruction: 0xf04f0010 */
	.word 0xF04F0010
	/* 55CDC: @ <UNDEFINED> instruction: 0xf1ba0110 */
	.word 0xF1BA0110
	andle	r0, r6, r0, lsl #30
	svceq	0x0000f1bc
	/* 55CE8: @ <UNDEFINED> instruction: 0xf040bfdc */
	.word 0xF040BFDC
	/* 55CEC: @ <UNDEFINED> instruction: 0xf0400008 */
	.word 0xF0400008
	/* 55CF0: @ <UNDEFINED> instruction: 0xf04f0108 */
	.word 0xF04F0108
	/* 55CF4: stclt	0, cr0, [pc], {-0} */
	.word 0xBC0F0000
	/* 55CF8: @ <UNDEFINED> instruction: 0x4010e8bd */
	.word 0x4010E8BD
	/* 55CFC: bleq	0xd2130 */
	.word 0x0B01F10B
	svceq	0x0001f1bb
	/* 55D04: b	0x184592c */
	.word 0xEA5FBF08
	svclt	0x00220717
	andeq	pc, r1, #-2147483644	@ 0x80000004
	/* 55D10: tsteq	r1, r1, lsl r1	@ <UNPREDICTABLE> */
	.word 0x0101F111
	/* 55D14: tstmi	r0, pc, asr #32	@ <UNPREDICTABLE> */
	.word 0x4100F04F
	/* 55D18: movweq	pc, #323	@ 0x143	@ <UNPREDICTABLE> */
	.word 0x0300F143
	andmi	pc, r0, r0
	andeq	lr, r0, r3, asr #20
	/* 55D24: mvnsle	r4, #112, 14	@ 0x1c00000 */
	.word 0xD3F94770
	/* 55D28: @ <UNDEFINED> instruction: 0xe7d00857 */
	.word 0xE7D00857
	strmi	lr, [r6], -r6, asr #20
	svceq	0x0040f113
	/* 55D34: ldrmi	lr, [r6], -pc, asr #20 */
	.word 0x4616EA4F
	/* 55D38: @ <UNDEFINED> instruction: 0xf113dd1f */
	.word 0xF113DD1F
	svclt	0x00df0f20
	/* 55D40: @ <UNDEFINED> instruction: 0x460a4316 */
	.word 0x460A4316
	/* 55D44: nopcc	{0}	@ <UNPREDICTABLE> */
	.word 0x33202100
	adcsle	r4, lr, fp, asr r2
	streq	pc, [r0, -r3, asr #3]!
	strmi	lr, [r6], -r6, asr #20
	/* 55D54: @ <UNDEFINED> instruction: 0xf707fa02 */
	.word 0xF707FA02
	/* 55D58: ldrmi	lr, [r6], -pc, asr #20 */
	.word 0x4616EA4F
	streq	lr, [r7], -r6, asr #20
	streq	pc, [r0, -r3, asr #3]!
	/* 55D64: vpmax.s8	d15, d3, d18 */
	.word 0xF203FA22
	/* 55D68: @ <UNDEFINED> instruction: 0xf707fa01 */
	.word 0xF707FA01
	/* 55D6C: @ <UNDEFINED> instruction: 0xf103fa21 */
	.word 0xF103FA21
	/* 55D70: movweq	pc, #79	@ 0x4f	@ <UNPREDICTABLE> */
	.word 0x0300F04F
	andeq	lr, r7, #270336	@ 0x42000
	/* 55D78: b	0x120fc1c */
	.word 0xEA46E7A7
	/* 55D7C: b	0x11d758c */
	.word 0xEA460602
	/* 55D80: b	0x14275a0 */
	.word 0xEA4F4606
	/* 55D84: b	0x11e75e4 */
	.word 0xEA464616
	svclt	0x00bc0601
	strmi	lr, [r6], -r6, asr #20
	/* 55D90: @ <UNDEFINED> instruction: 0xf04f0c36 */
	.word 0xF04F0C36
	/* 55D94: @ <UNDEFINED> instruction: 0xf04f0300 */
	.word 0xF04F0300
	/* 55D98: @ <UNDEFINED> instruction: 0xf04f0200 */
	.word 0xF04F0200
	ldr	r0, [r4, r0, lsl #2]
	/* 55DA0: @ <UNDEFINED> instruction: 0x4c80e92d */
	.word 0x4C80E92D
	/* 55DA4: @ <UNDEFINED> instruction: 0x4693469a */
	.word 0x4693469A
	ldm	r1, {r4, r5, r6, sl, ip, sp, pc}
	stmdagt	r7, {r3, r4, r5}
	/* 55DB0: vmoveq	s3, s4, lr, r0 */
	.word 0x0C40EA31
	/* 55DB4: b	0xd85adc */
	.word 0xEA34BF48
	strle	r0, [r3, #-3139]	@ 0xfffff3bd
	stc2l	7, cr15, [r6, #1020]!	@ 0x3fc
	/* 55DC0: @ <UNDEFINED> instruction: 0xff80f7ff */
	.word 0xFF80F7FF
	pop	{r4, r5, r6, r7, sl, fp, ip, sp, pc}
	push	{sl, fp, pc}
	ldrmi	r4, [sl], r0, lsl #25
	ldrbtlt	r4, [r0], #-1683	@ 0xfffff96d
	mlaseq	r8, r1, r8, lr
	/* 55DD8: @ <UNDEFINED> instruction: 0xf010c807 */
	.word 0xF010C807
	svclt	0x00084f80
	svcmi	0x0080f013
	/* 55DE4: @ <UNDEFINED> instruction: 0xf000d103 */
	.word 0xF000D103
	/* 55DE8: @ <UNDEFINED> instruction: 0xf7fff805 */
	.word 0xF7FFF805
	ldcllt	15, cr15, [r0], #428	@ 0x1ac
	/* 55DF0: stchi	8, cr14, [r0], {189}	@ 0xbd */
	.word 0x8C00E8BD
	/* 55DF4: ldrbmi	pc, [pc, -r0, lsr #32]!	@ <UNPREDICTABLE> */
	.word 0x477FF020
	andeq	lr, r3, r0, lsl #21
	/* 55DFC: ldclmi	0, cr15, [pc], #-140	@ 0x55d78 */
	.word 0x4C7FF023
	movweq	lr, #51975	@ 0xcb07
	/* 55E04: cmnpl	ip, #683671552	@ 0x28c00000	@ <UNPREDICTABLE> */
	.word 0x537CF5A3
	andmi	pc, r0, r0
	/* 55E0C: mvnseq	pc, #-1073741784	@ 0xc0000028 */
	.word 0x03FEF1A3
	svceq	0x0000f092
	adcshi	pc, r3, r0
	svceq	0x0000f095
	rsbshi	pc, r7, r0

/* ---- f_055E20 @ 0x055E20 (536 B) ---- */
	.section .t055E20,"ax",%progbits
	.global _f055E20
_f055E20:
	stmdbmi	r1, {r0, r2, r3, r5, r8, fp, sp, lr, pc}
	andsmi	lr, r1, pc, asr #20
	/* 55E28: ldrmi	lr, [r4], -pc, asr #20 */
	.word 0x4614EA4F
	stmdami	r0, {r0, r5, r9, fp, sp, lr, pc}
	/* 55E30: stc2	11, cr15, [r6], {-0}	@ <UNPREDICTABLE> */
	.word 0xFC06FB00
	strmi	lr, [r6, -r4, lsr #20]
	/* 55E38: @ <UNDEFINED> instruction: 0xf606fb08 */
	.word 0xF606FB08
	/* 55E3C: @ <UNDEFINED> instruction: 0xf808fb07 */
	.word 0xF808FB07
	/* 55E40: @ <UNDEFINED> instruction: 0xf707fb00 */
	.word 0xF707FB00
	stmdami	r6, {r3, r4, r8, r9, fp, sp, lr, pc}
	/* 55E48: @ <UNDEFINED> instruction: 0x4c16eb4c */
	.word 0x4C16EB4C
	/* 55E4C: blmi	0x510790 */
	.word 0x4B12EA4F
	stmdami	r7, {r3, r4, r8, r9, fp, sp, lr, pc}
	/* 55E54: ldrmi	lr, [r5], -pc, asr #20 */
	.word 0x4615EA4F
	andsmi	lr, r7, ip, asr #22
	/* 55E5C: vmlami.f32	s28, s22, s5 */
	.word 0x4E0BEA22
	/* 55E60: stc2	11, cr15, [r6], {11}	@ <UNPREDICTABLE> */
	.word 0xFC06FB0B
	strmi	lr, [r6, -r5, lsr #20]
	/* 55E68: @ <UNDEFINED> instruction: 0xf606fb0e */
	.word 0xF606FB0E
	/* 55E6C: vseleq.f64	d15, d14, d7 */
	.word 0xFE0EFB07
	/* 55E70: @ <UNDEFINED> instruction: 0xf707fb0b */
	.word 0xF707FB0B
	/* 55E74: vmovmi.32	d6[0], lr */
	.word 0x4E06EB1E
	/* 55E78: @ <UNDEFINED> instruction: 0x4c16eb4c */
	.word 0x4C16EB4C
	/* 55E7C: streq	pc, [r0], -pc, asr #32 */
	.word 0x0600F04F
	/* 55E80: vmovmi.32	d7[0], lr */
	.word 0x4E07EB1E
	/* 55E84: blmi	0x650bbc */
	.word 0x4B17EB4C
	stmdaeq	fp, {r3, r4, r8, r9, fp, sp, lr, pc}
	andeq	pc, r0, r0, asr #2
	/* 55E90: bleq	0x410af8 */
	.word 0x0B0EEB18
	stmdaeq	r0, {r3, r4, r6, r8, r9, fp, sp, lr, pc}
	andeq	pc, r0, r0, asr #2
	/* 55E9C: @ <UNDEFINED> instruction: 0xf04f1a8f */
	.word 0xF04F1A8F
	svclt	0x003c0100
	/* 55EA4: blne	0x19e6dd0 */
	.word 0x1B6643C9
	/* 55EA8: bl	0xfedc5b00 */
	.word 0xEBB5BF14
	/* 55EAC: tstcs	r0, r4, lsl #24 */
	.word 0x21000C04
	bicmi	fp, r9, #60, 30	@ 0xf0
	/* 55EB4: b	0x141ce94 */
	.word 0xEA4F1BF6
	/* 55EB8: b	0x13e6f1c */
	.word 0xEA4E4417
	/* 55EBC: b	0xa198fc */
	.word 0xEA270E8E
	/* 55EC0: b	0x14272d8 */
	.word 0xEA4F4504
	/* 55EC4: blx	0x167b3e */
	.word 0xFB04471C
	/* 55EC8: b	0xb6e6ec */
	.word 0xEA2C6207
	/* 55ECC: blx	0x1a8ef2 */
	.word 0xFB054C07
	/* 55ED0: blx	0x393af6 */
	.word 0xFB0CF707
	/* 55ED4: blx	0x1936f2 */
	.word 0xFB04F605
	/* 55ED8: bl	0x614f10 */
	.word 0xEB16FC0C
	/* 55EDC: bl	0x10e7700 */
	.word 0xEB424607
	/* 55EE0: bl	0x5e6744 */
	.word 0xEB164217
	/* 55EE4: bl	0x10e771c */
	.word 0xEB42460C
	/* 55EE8: bl	0x726760 */
	.word 0xEB1B421C
	/* 55EEC: bl	0x165770c */
	.word 0xEB580606
	/* 55EF0: cmpmi	r1, r2, lsl #4 */
	.word 0x41410202
	ldreq	lr, [lr], r6, asr #20
	pop	{r0, r8, sl, ip, lr, pc}
	ldmibne	r6!, {r0, r8, fp, pc}
	/* 55F00: bl	0x10a6450 */
	.word 0xEB414152
	/* 55F04: @ <UNDEFINED> instruction: 0xf1a30101 */
	.word 0xF1A30101
	pop	{r0, r8, r9}
	/* 55F0C: b	0x1438318 */
	.word 0xEA4F8901
	/* 55F10: b	0x1427368 */
	.word 0xEA4F4514
	/* 55F14: b	0x967b60 */
	.word 0xEA244711
	/* 55F18: b	0x8a7734 */
	.word 0xEA214605
	/* 55F1C: blx	0x1a8f42 */
	.word 0xFB054C07
	/* 55F20: blx	0x212f46 */
	.word 0xFB06F407
	/* 55F24: blx	0x393b4a */
	.word 0xFB0CF707
	/* 55F28: blx	0x1d234a */
	.word 0xFB05F106
	/* 55F2C: bl	0x4d4f64 */
	.word 0xEB11FC0C
	/* 55F30: bl	0x1166354 */
	.word 0xEB444107
	/* 55F34: b	0x1426f98 */
	.word 0xEA4F4417
	/* 55F38: bl	0x4a7b88 */
	.word 0xEB114712
	/* 55F3C: bl	0x1166374 */
	.word 0xEB44410C
	/* 55F40: b	0x8e6fb8 */
	.word 0xEA22441C
	/* 55F44: blx	0x1a8f6a */
	.word 0xFB054C07
	/* 55F48: blx	0x21276e */
	.word 0xFB06F207
	/* 55F4C: blx	0x393b72 */
	.word 0xFB0CF707
	/* 55F50: blx	0x1d3772 */
	.word 0xFB05F606
	/* 55F54: bl	0x614f8c */
	.word 0xEB16FC0C
	/* 55F58: bl	0x10e777c */
	.word 0xEB424607
	/* 55F5C: bl	0x5e67c0 */
	.word 0xEB164217
	/* 55F60: bl	0x10e7798 */
	.word 0xEB42460C
	stmdane	sl!, {r2, r3, r4, r8, sl, lr}^
	/* 55F68: tsteq	r0, r4, asr r1	@ <UNPREDICTABLE> */
	.word 0x0100F154
	ldrbmi	fp, [r0, -r8, asr #30]!
	ldrhmi	r1, [r2, #-150]	@ 0xffffff6a
	/* 55F74: tsteq	r1, r1, asr #22 */
	.word 0x0101EB41
	/* 55F78: movweq	pc, #4515	@ 0x11a3	@ <UNPREDICTABLE> */
	.word 0x0301F1A3
	/* 55F7C: @ <UNDEFINED> instruction: 0xf0954770 */
	.word 0xF0954770
	eorsle	r0, r7, r0, lsl #30
	andsmi	lr, r1, #323584	@ 0x4f000
	/* 55F88: ldrmi	lr, [r4, -pc, asr #20] */
	.word 0x4714EA4F
	strmi	lr, [r2], -r1, lsr #20
	/* 55F90: @ <UNDEFINED> instruction: 0x4c07ea24 */
	.word 0x4C07EA24
	/* 55F94: @ <UNDEFINED> instruction: 0xf107fb02 */
	.word 0xF107FB02
	/* 55F98: @ <UNDEFINED> instruction: 0xf707fb06 */
	.word 0xF707FB06
	/* 55F9C: @ <UNDEFINED> instruction: 0xf406fb0c */
	.word 0xF406FB0C
	/* 55FA0: stc2	11, cr15, [ip], {2}	@ <UNPREDICTABLE> */
	.word 0xFC0CFB02
	strmi	lr, [r7], #-2836	@ 0xfffff4ec
	/* 55FA8: tstmi	r7, r1, asr #22 */
	.word 0x4117EB41
	/* 55FAC: ldrmi	lr, [r5, -pc, asr #20] */
	.word 0x4715EA4F
	strmi	lr, [ip], #-2836	@ 0xfffff4ec
	/* 55FB4: tstmi	ip, r1, asr #22 */
	.word 0x411CEB41
	/* 55FB8: @ <UNDEFINED> instruction: 0x4c07ea25 */
	.word 0x4C07EA25
	/* 55FBC: @ <UNDEFINED> instruction: 0xf507fb02 */
	.word 0xF507FB02
	/* 55FC0: @ <UNDEFINED> instruction: 0xf707fb06 */
	.word 0xF707FB06
	/* 55FC4: @ <UNDEFINED> instruction: 0xf606fb0c */
	.word 0xF606FB0C
	/* 55FC8: stc2	11, cr15, [ip], {2}	@ <UNPREDICTABLE> */
	.word 0xFC0CFB02
	/* 55FCC: @ <UNDEFINED> instruction: 0x4607eb16 */
	.word 0x4607EB16
	ldrmi	lr, [r7, #-2885]	@ 0xfffff4bb
	/* 55FD4: @ <UNDEFINED> instruction: 0x460ceb16 */
	.word 0x460CEB16
	andsmi	lr, ip, #70656	@ 0x11400
	/* 55FDC: @ <UNDEFINED> instruction: 0xf1511912 */
	.word 0xF1511912
	svclt	0x00480100
	ldmibne	r6!, {r4, r5, r6, r8, r9, sl, lr}
	/* 55FE8: bl	0x10a6538 */
	.word 0xEB414152
	/* 55FEC: @ <UNDEFINED> instruction: 0xf1a30101 */
	.word 0xF1A30101
	ldrbmi	r0, [r0, -r1, lsl #6]!
	ldrmi	lr, [r4, #-2639]	@ 0xfffff5b1
	/* 55FF8: ldrmi	lr, [r1, -pc, asr #20] */
	.word 0x4711EA4F
	strmi	lr, [r5], -r4, lsr #20
	/* 56000: @ <UNDEFINED> instruction: 0x4c07ea21 */
	.word 0x4C07EA21
	/* 56004: @ <UNDEFINED> instruction: 0xf107fb05 */
	.word 0xF107FB05
	/* 56008: @ <UNDEFINED> instruction: 0xf707fb06 */
	.word 0xF707FB06
	/* 5600C: vqdmulh.s<illegal width 8>	d15, d6, d12 */
	.word 0xF206FB0C
	/* 56010: streq	pc, [r0], -pc, asr #32 */
	.word 0x0600F04F
	/* 56014: stc2	11, cr15, [ip], {5}	@ <UNPREDICTABLE> */
	.word 0xFC0CFB05
	andmi	lr, r7, #18432	@ 0x4800
	/* 5601C: tstmi	r7, r1, asr #22 */
	.word 0x4117EB41
	andmi	lr, ip, #18432	@ 0x4800
	/* 56024: tstmi	ip, r1, asr fp */
	.word 0x411CEB51
	ldrbmi	fp, [r0, -r8, asr #30]!
	/* 5602C: bl	0x109c27c */
	.word 0xEB411892
	/* 56030: @ <UNDEFINED> instruction: 0xf1a30101 */
	.word 0xF1A30101
	ldrbmi	r0, [r0, -r1, lsl #6]!

/* ---- f_056038 @ 0x056038 (20 B) ---- */
	.section .t056038,"ax",%progbits
	.global _f056038
_f056038:
	ldrb	ip, [r0]
	bic	r3, ip, r3
	orr	r1, r3, r1, lsl r2
	strb	r1, [r0]
	bx	lr

/* ---- f_05604C @ 0x05604C (20 B) ---- */
	.section .t05604C,"ax",%progbits
	.global _f05604C
_f05604C:
	ldrh	ip, [r0]
	bic	r3, ip, r3
	orr	r1, r3, r1, lsl r2
	strh	r1, [r0]
	bx	lr

/* ---- f_056060 @ 0x056060 (20 B) ---- */
	.section .t056060,"ax",%progbits
	.global _f056060
_f056060:
	ldr	ip, [r0]
	bic	r3, ip, r3
	orr	r1, r3, r1, lsl r2
	str	r1, [r0]
	bx	lr

/* ---- f_056074 @ 0x056074 (16 B) ---- */
	.section .t056074,"ax",%progbits
	.global _f056074
_f056074:
	ldrb	r0, [r0]
	and	r0, r0, r2
	lsr	r0, r0, r1
	bx	lr

/* ---- f_056084 @ 0x056084 (32 B) ---- */
	.section .t056084,"ax",%progbits
	.global _f056084
_f056084:
	ldrh	r0, [r0]
	and	r0, r0, r2
	lsr	r0, r0, r1
	bx	lr
	ldr	r0, [r0]
	and	r0, r0, r2
	lsr	r0, r0, r1
	bx	lr

/* ---- f_0560A4 @ 0x0560A4 (56 B) ---- */
	.section .t0560A4,"ax",%progbits
	.global _f0560A4
_f0560A4:
	push	{r4, lr}
	ldrb	r4, [r0, #80]	@ 0x50
	cmp	r4, #0
	beq _a0560C4
	cmp	r1, #0
	moveq	r0, #1
	beq _a0560D0
	b _a0560D4
	cmp	r1, #0
	movne	r0, #0
	beq _a0560D4
	bl _a056118
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_0560DC @ 0x0560DC (60 B) ---- */
	.section .t0560DC,"ax",%progbits
	.global _f0560DC
_f0560DC:
	ldrh	r2, [r0, #74]	@ 0x4a
	cmp	r2, r1
	movne	r1, #1
	moveq	r1, #0
	strb	r1, [r0, #80]	@ 0x50
	cmp	r1, #0
	bne _a056110
	ldrb	r1, [r0, #72]	@ 0x48
	cmp	r1, #0
	beq _a056110
	ldrh	r1, [r0, #82]	@ 0x52
	add	r1, r1, #1
	strh	r1, [r0, #82]	@ 0x52
	mov	r0, r2
	bx	lr

/* ---- f_056118 @ 0x056118 (148 B) ---- */
	.section .t056118,"ax",%progbits
	.global _f056118
_f056118:
	push	{r4, lr}
	cmp	r0, #0
	beq _a056178
	mov	r2, #2
	mov	r3, #0
	mov	r1, #12
	mov	r0, r2
	bl _a00069C
	mov	r2, #2
	mov	r3, #0
	mov	r1, #13
	mov	r0, r2
	bl _a00069C
	mov	r2, #2
	mov	r3, #0
	mov	r1, #14
	mov	r0, r2
	bl _a00069C
	pop	{r4, lr}
	mov	r3, #0
	mov	r2, #4
	mov	r1, #15
	mov	r0, #10
	b _a00069C
	mov	r1, #12
	mov	r0, #2
	bl _a000888
	mov	r1, #13
	mov	r0, #2
	bl _a000888
	mov	r1, #14
	mov	r0, #2
	bl _a000888
	pop	{r4, lr}
	mov	r1, #15
	mov	r0, #10
	b _a000888

/* ---- f_0561AC @ 0x0561AC (24 B) ---- */
	.section .t0561AC,"ax",%progbits
	.global _f0561AC
_f0561AC:
	push	{r4, lr}
	bl _a056918
	mov	r1, #0
	strh	r1, [r0, #82]	@ 0x52
	strb	r1, [r0, #80]	@ 0x50
	pop	{r4, pc}

/* ---- f_0561C4 @ 0x0561C4 (196 B) ---- */
	.section .t0561C4,"ax",%progbits
	.global _f0561C4
_f0561C4:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r1, [pc, #164]	@ 0x56278
	mov	r0, #0
	bl _a04E07C
	subs	r5, r0, #0
	ble _a056274
	bl _a014AC0
	mov	r1, #1
	str	r0, [r4]
	str	r1, [sp]
	mov	r3, #0
	ldr	r1, [r0]
	mov	r2, #8
	ldr	ip, [r1, #4]
	ldr	r1, [pc, #116]	@ 0x5627c
	blx	ip
	ldr	r1, [pc, #112]	@ 0x56280
	mov	r0, #0
	bl _a04F174
	subs	r7, r0, #0
	ble _a056274
	mov	r0, #0
	ldr	r1, [pc, #92]	@ 0x56284
	bl _a04F174
	subs	r6, r0, #0
	ble _a056274
	ldr	r1, [r4]
	add	r0, r4, #32
	bl _a057C74
	str	r5, [r4, #24]
	add	r2, r4, #32
	ldr	r1, [r4]
	add	r0, r4, #4
	bl _a057B84
	add	r1, r4, #32
	mov	r0, r7
	bl _a050700
	cmp	r0, #0
	bne _a056274
	add	r1, r4, #4
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b _a050700
	pop	{r3, r4, r5, r6, r7, pc}
	andscs	r4, r6, ip, ror r3
	andeq	ip, r1, r0, lsl #4
	andscs	r4, r6, r4, lsr #7
	andscs	r4, r6, r8, lsl #7

/* ---- f_056288 @ 0x056288 (40 B) ---- */
	.section .t056288,"ax",%progbits
	.global _f056288
_f056288:
	push	{r4, lr}
	add	r0, r0, #4
	bl _a057C5C
	add	r0, r0, #28
	bl _a057D50
	sub	r0, r0, #32
	pop	{r4, pc}
	ldr	r0, [r0]
	mvn	r1, #0
	b _a050B18

/* ---- f_0562B0 @ 0x0562B0 (8 B) ---- */
	.section .t0562B0,"ax",%progbits
	.global _f0562B0
_f0562B0:
	ldr	r0, [r0]
	b _a051CD0

/* ---- f_0562B8 @ 0x0562B8 (28 B) ---- */
	.section .t0562B8,"ax",%progbits
	.global _f0562B8
_f0562B8:
	push	{r4, lr}
	cmp	r2, #0
	mov	r4, r0
	str	r1, [r0]
	/* 562C8: blne	0x562a4 */
	.word 0x1BFFFFF5
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_0562D4 @ 0x0562D4 (24 B) ---- */
	.section .t0562D4,"ax",%progbits
	.global _f0562D4
_f0562D4:
	push	{r4, lr}
	mov	r4, r0
	bl _a0562B0
	mov	r0, r4
	pop	{r4, pc}
	ldr	r1, [pc, #28]	@ 0x5630c

/* ---- f_0562EC @ 0x0562EC (40 B) ---- */
	.section .t0562EC,"ax",%progbits
	.global _f0562EC
_f0562EC:
	push	{r4, lr}
	mov	r4, r0
	add	r0, r0, #2912	@ 0xb60
	/* 562F8: blx	0x5419c */
	.word 0xFAFFF7A7
	ldr	r0, [pc, #12]	@ 0x56310
	add	r0, r0, r4
	pop	{r4, lr}
	b _a063020
	andeq	r3, r1, r8, ror r1
	/* 56310: ldrdeq	r3, [r1], -r8 */
	.word 0x00013CD8

/* ---- f_056314 @ 0x056314 (36 B) ---- */
	.section .t056314,"ax",%progbits
	.global _f056314
_f056314:
	lsr	r0, r3, #2
	subs	r0, r0, #1
	bcc _a056334
	ldr	r3, [r2], #4
	subs	r0, r0, #1
	mvn	r3, r3
	str	r3, [r1], #4
	bcs _a056320
	bx	lr

/* ---- f_056338 @ 0x056338 (212 B) ---- */
	.section .t056338,"ax",%progbits
	.global _f056338
_f056338:
	push	{r4, lr}
	mov	r4, r0
	ldrb	r0, [r0, #2904]	@ 0xb58
	cmp	r0, #0
	beq _a05636C
	ldrb	r0, [r4, #2905]	@ 0xb59
	cmp	r0, #0
	beq _a0563E4
	add	r0, r4, #2304	@ 0x900
	pop	{r4, lr}
	mov	r2, #255	@ 0xff
	mov	r1, #600	@ 0x258
	b _a054130
	ldrb	r0, [r1]
	cmp	r0, #1
	bne _a0563E4
	ldr	r0, [pc, #104]	@ 0x563e8
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a056358
	ldrb	r0, [r4, #2905]	@ 0xb59
	cmp	r0, #0
	bne _a056358
	mov	r2, #600	@ 0x258
	add	r0, r4, #2304	@ 0x900
	bl _a05405C
	mov	r0, #255	@ 0xff
	strb	r0, [r4, #2304]	@ 0x900
	strb	r0, [r4, #2305]	@ 0x901
	ldr	r0, [pc, #56]	@ 0x563ec
	ldrh	r0, [r0]
	tst	r0, #1024	@ 0x400
	beq _a0563E4
	mov	r2, #200	@ 0xc8
	ldr	r1, [pc, #40]	@ 0x563f0
	add	r0, r4, #2304	@ 0x900
	bl _a05405C
	movw	r0, #2504	@ 0x9c8
	ldr	r1, [pc, #28]	@ 0x563f4
	add	r0, r0, r4
	mov	r2, #400	@ 0x190
	pop	{r4, lr}
	b _a05405C
	pop	{r4, pc}
	addcs	r0, r0, r2, lsr #8
	addcs	r5, r3, r8, ror #1
	andscs	r5, r6, r8, asr #30
	andscs	r6, r6, r0, lsl r0
	mov	r1, #0
	strb	r1, [r0, #2905]	@ 0xb59
	b _a0562E8
	strb	r1, [r0, #2904]	@ 0xb58
	bx	lr

/* ---- f_05640C @ 0x05640C (176 B) ---- */
	.section .t05640C,"ax",%progbits
	.global _f05640C
_f05640C:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movw	r0, #2504	@ 0x9c8
	sub	sp, sp, #784	@ 0x310
	mov	r6, r1
	add	r1, r4, r0
	mov	r5, r2
	mov	r0, sp
	bl _a033550
	cmp	r6, #0
	mov	r3, sp
	movw	ip, #391	@ 0x187
	mov	r1, #0
	beq _a056480
	ldrb	r0, [r3, r1, lsl #1]
	add	r2, r3, r1, lsl #1
	ldrb	r2, [r2, #1]
	add	r0, r0, r4
	ldrb	r0, [r0, #768]	@ 0x300
	strb	r0, [r5, r1, lsl #1]
	add	r0, r4, r2
	add	r2, r5, r1, lsl #1
	add	r1, r1, #1
	ldrb	r0, [r0, #768]	@ 0x300
	cmp	r1, ip
	strb	r0, [r2, #1]
	blt _a056444
	add	sp, sp, #784	@ 0x310
	pop	{r4, r5, r6, pc}
	ldrb	r2, [r3, r1, lsl #1]
	add	r0, r3, r1, lsl #1
	ldrb	r0, [r0, #1]
	add	r2, r2, r4
	ldrb	r2, [r2, #512]	@ 0x200
	add	r0, r0, r4
	strb	r2, [r5, r1, lsl #1]
	add	r2, r5, r1, lsl #1
	ldrb	r0, [r0, #512]	@ 0x200
	add	r1, r1, #1
	cmp	r1, ip
	strb	r0, [r2, #1]
	blt _a056480
	add	sp, sp, #784	@ 0x310
	pop	{r4, r5, r6, pc}

/* ---- f_0564BC @ 0x0564BC (136 B) ---- */
	.section .t0564BC,"ax",%progbits
	.global _f0564BC
_f0564BC:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	sub	sp, sp, #592	@ 0x250
	mov	r6, r1
	mov	r4, r0
	mov	r3, #200	@ 0xc8
	add	r2, r0, #2304	@ 0x900
	add	r1, sp, #392	@ 0x188
	bl _a056314
	add	r1, sp, #392	@ 0x188
	mov	r0, sp
	bl _a033530
	cmp	r6, #0
	mov	r3, sp
	movw	r2, #391	@ 0x187
	mov	r1, #0
	beq _a056520
	ldrb	r0, [r3, r1]
	add	r0, r0, r4
	ldrb	r0, [r0, #256]	@ 0x100
	strb	r0, [r5, r1]
	add	r1, r1, #1
	cmp	r1, r2
	blt _a056500
	b _a056538
	ldrb	r0, [r3, r1]
	ldrb	r0, [r4, r0]
	strb	r0, [r5, r1]
	add	r1, r1, #1
	cmp	r1, r2
	blt _a056520
	add	sp, sp, #592	@ 0x250
	mov	r0, #39	@ 0x27
	pop	{r4, r5, r6, pc}

/* ---- f_056544 @ 0x056544 (164 B) ---- */
	.section .t056544,"ax",%progbits
	.global _f056544
_f056544:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r0, [r0, #2904]	@ 0xb58
	sub	sp, sp, #1184	@ 0x4a0
	cmp	r0, #0
	bne _a0565DC
	add	r6, sp, #784	@ 0x310
	mov	r3, #200	@ 0xc8
	add	r2, r4, #2304	@ 0x900
	mov	r1, r6
	mov	r0, r4
	bl _a056314
	mov	r5, sp
	mov	r1, r6
	mov	r0, r5
	bl _a033530
	movw	r2, #391	@ 0x187
	add	r1, r6, #200	@ 0xc8
	add	r0, sp, r2
	bl _a033530
	ldr	r0, [pc, #72]	@ 0x565e4
	add	r0, r0, r4
	bl _a063004
	movw	r1, #391	@ 0x187
	movw	r3, #391	@ 0x187
	mul	r0, r0, r1
	mov	r1, #0
	add	r0, r4, r0, lsl #1
	add	r2, r0, #2912	@ 0xb60
	ldrb	r0, [r5, r1]
	add	ip, r2, r1, lsl #1
	add	r1, r1, #1
	cmp	r1, r3
	add	r0, r4, r0, lsl #1
	add	r0, r0, #1792	@ 0x700
	ldrh	r0, [r0]
	strh	r0, [ip]
	blt _a0565B8
	add	sp, sp, #1184	@ 0x4a0
	pop	{r4, r5, r6, pc}
	/* 565E4: ldrdeq	r3, [r1], -r8 */
	.word 0x00013CD8

/* ---- f_0565E8 @ 0x0565E8 (92 B) ---- */
	.section .t0565E8,"ax",%progbits
	.global _f0565E8
_f0565E8:
	push	{r4, r5, lr}
	mov	r4, r3
	sub	sp, sp, #404	@ 0x194
	mov	r5, r0
	mov	r3, #200	@ 0xc8
	add	r2, r0, #2304	@ 0x900
	mov	r1, sp
	bl _a056314
	mov	r1, sp
	add	r0, sp, #200	@ 0xc8
	bl _a033540
	mov	r1, #0
	add	r2, sp, #200	@ 0xc8
	add	r0, r5, #1024	@ 0x400
	ldrb	r3, [r2, r1]
	ldrb	r3, [r3, r0]
	strb	r3, [r4, r1]
	add	r1, r1, #1
	cmp	r1, #200	@ 0xc8
	blt _a056620
	add	sp, sp, #404	@ 0x194
	mov	r0, #44	@ 0x2c
	pop	{r4, r5, pc}

/* ---- f_056644 @ 0x056644 (80 B) ---- */
	.section .t056644,"ax",%progbits
	.global _f056644
_f056644:
	push	{r4, r5, lr}
	mov	r4, r1
	sub	sp, sp, #204	@ 0xcc
	mov	r5, r0
	mov	r3, #200	@ 0xc8
	add	r2, r0, #2304	@ 0x900
	mov	r1, sp
	bl _a056314
	mov	r2, #0
	mov	r3, sp
	add	r0, r5, #1024	@ 0x400
	ldrb	r1, [r3, r2]
	ldrb	r1, [r1, r0]
	strb	r1, [r4, r2]
	add	r2, r2, #1
	cmp	r2, #200	@ 0xc8
	blt _a056670
	add	sp, sp, #204	@ 0xcc
	mov	r0, #44	@ 0x2c
	pop	{r4, r5, pc}

/* ---- f_056694 @ 0x056694 (120 B) ---- */
	.section .t056694,"ax",%progbits
	.global _f056694
_f056694:
	push	{r4, lr}
	mov	r4, r0
	mov	r0, #0
	strb	r0, [r4, #2904]	@ 0xb58
	strb	r0, [r4, #2905]	@ 0xb59
	mov	r0, r4
	bl _a05F84C
	mov	r0, r4
	bl _a05F92C
	mov	r0, r4
	bl _a05F8CC
	mov	r0, r4
	bl _a05F9C0
	mov	r0, r4
	bl _a05FA20
	add	r0, r4, #1792	@ 0x700
	bl _a06172C
	mov	r1, #600	@ 0x258
	add	r0, r4, #2304	@ 0x900
	/* 566E0: blx	0x5419c */
	.word 0xFAFFF6AD
	add	r0, r4, #2304	@ 0x900
	mov	r2, #255	@ 0xff
	pop	{r4, lr}
	mov	r1, #200	@ 0xc8
	b _a054130
	mov	r1, #0
	strb	r1, [r0, #2905]	@ 0xb59
	b _a0562E8
	ldr	r2, [pc, #32]	@ 0x5672c
	mov	r1, #0

/* ---- f_05670C @ 0x05670C (40 B) ---- */
	.section .t05670C,"ax",%progbits
	.global _f05670C
_f05670C:
	push	{r4, lr}
	add	r0, r0, r2
	str	r1, [r0]
	ldr	r1, [pc, #16]	@ 0x56730
	add	r0, r0, r1
	add	r1, r0, #2304	@ 0x900
	str	r1, [r0, #2908]	@ 0xb5c
	pop	{r4, pc}
	/* 5672C: ldrdeq	r3, [r1], -r8 */
	.word 0x00013CD8
	/* 56730: @ <UNDEFINED> instruction: 0xfffec328 */
	.word 0xFFFEC328

/* ---- f_056734 @ 0x056734 (20 B) ---- */
	.section .t056734,"ax",%progbits
	.global _f056734
_f056734:
	ldrh	r1, [r0, #66]	@ 0x42
	strh	r1, [r0, #64]	@ 0x40
	mov	r1, #0
	strb	r1, [r0, #68]	@ 0x44
	bx	lr

/* ---- f_056748 @ 0x056748 (184 B) ---- */
	.section .t056748,"ax",%progbits
	.global _f056748
_f056748:
	push	{r4, r5, r6, lr}
	mov	ip, r0
	ldrb	r0, [r0, #68]	@ 0x44
	cmp	r0, #0
	beq _a05676C
	mov	r0, ip
	bl _a056734
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	ldrh	r0, [ip, #64]	@ 0x40
	ldrh	lr, [ip, #66]	@ 0x42
	cmp	r0, lr
	beq _a0567F8
	subs	r0, r0, lr
	addmi	r0, r0, #64	@ 0x40
	mov	r4, #0
	cmp	r2, r0
	mov	r3, r4
	movlt	r0, r2
	cmp	r0, #0
	ble _a0567F8
	add	r2, lr, r3
	asr	r5, r2, #31
	add	r5, r2, r5, lsr #26
	bic	r5, r5, #63	@ 0x3f
	sub	r2, r2, r5
	ldrb	r2, [r2, ip]
	strb	r2, [r1, r3]
	cmp	r2, #0
	beq _a0567F0
	add	r3, r3, #1
	cmp	r3, r0
	blt _a05679C
	cmp	r4, #0
	beq _a0567F8
	add	r1, lr, r0
	asr	r2, r1, #31
	add	r2, r1, r2, lsr #26
	bic	r2, r2, #63	@ 0x3f
	sub	r1, r1, r2
	strh	r1, [ip, #66]	@ 0x42
	pop	{r4, r5, r6, pc}
	add	r0, r3, #1
	b _a0567D4
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_056800 @ 0x056800 (280 B) ---- */
	.section .t056800,"ax",%progbits
	.global _f056800
_f056800:
	push	{r4, r5, lr}
	cmp	r2, #0
	sub	sp, sp, #68	@ 0x44
	mov	r4, r0
	mov	r0, #0
	mov	r5, #1
	ble _a056878
	ldrh	r3, [r4, #64]	@ 0x40
	ldrh	ip, [r4, #66]	@ 0x42
	add	r3, r3, #1
	cmp	r3, ip
	bne _a056848
	strb	r5, [r4, #68]	@ 0x44
	ldrh	r0, [r4, #70]	@ 0x46
	add	r0, r0, #1
	strh	r0, [r4, #70]	@ 0x46
	add	sp, sp, #68	@ 0x44
	pop	{r4, r5, pc}
	ldrb	r3, [r1, r0]
	ldrh	ip, [r4, #64]	@ 0x40
	strb	r3, [r4, ip]
	ldrh	r3, [r4, #64]	@ 0x40
	add	r3, r3, #1
	strh	r3, [r4, #64]	@ 0x40
	ldrh	r3, [r4, #64]	@ 0x40
	and	r3, r3, #63	@ 0x3f
	strh	r3, [r4, #64]	@ 0x40
	add	r0, r0, #1
	cmp	r0, r2
	blt _a05681C
	mov	r2, #64	@ 0x40
	mov	r1, sp
	mov	r0, r4
	bl _a056748
	cmp	r0, #0
	beq _a056840
	mov	r2, #6
	ldr	r1, [pc, #112]	@ 0x5690c
	mov	r0, sp
	/* 5689C: blx	0x53f58 */
	.word 0xFAFFF5AD
	cmp	r0, #0
	beq _a0568FC
	mov	r2, #9
	ldr	r1, [pc, #92]	@ 0x56910
	mov	r0, sp
	/* 568B4: blx	0x53f58 */
	.word 0xFAFFF5A7
	cmp	r0, #0
	strbeq	r5, [r4, #72]	@ 0x48
	beq _a056878
	ldr	r1, [pc, #72]	@ 0x56914
	mov	r2, #2
	mov	r0, sp
	/* 568D0: blx	0x53f58 */
	.word 0xFAFFF5A0
	cmp	r0, #0
	bne _a056878
	ldrb	r0, [sp, #2]
	strb	r0, [r4, #78]	@ 0x4e
	ldrb	r0, [sp, #3]
	strb	r0, [r4, #79]	@ 0x4f
	ldrh	r0, [r4, #76]	@ 0x4c
	add	r0, r0, #1
	strh	r0, [r4, #76]	@ 0x4c
	b _a056878
	ldrh	r0, [r4, #74]	@ 0x4a
	add	r0, r0, #1
	strh	r0, [r4, #74]	@ 0x4a
	b _a056878
	subcs	ip, r2, r4, ror #23
	subcs	ip, r2, sl, ror #23
	strdcs	ip, [r2], #-179	@ 0xffffff4d

/* ---- f_056918 @ 0x056918 (40 B) ---- */
	.section .t056918,"ax",%progbits
	.global _f056918
_f056918:
	mov	r1, #0
	strh	r1, [r0, #64]	@ 0x40
	strh	r1, [r0, #66]	@ 0x42
	strh	r1, [r0, #70]	@ 0x46
	strb	r1, [r0, #68]	@ 0x44
	strb	r1, [r0, #72]	@ 0x48
	strh	r1, [r0, #74]	@ 0x4a
	strh	r1, [r0, #76]	@ 0x4c
	strh	r1, [r0, #78]	@ 0x4e
	bx	lr

/* ---- f_056940 @ 0x056940 (192 B) ---- */
	.section .t056940,"ax",%progbits
	.global _f056940
_f056940:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r2
	mov	r2, #0
	mov	r6, r0
	mov	r0, r2
	strb	r0, [r6, r2]
	add	r2, r2, #1
	cmp	r2, #256	@ 0x100
	blt _a056954
	movw	r0, #10000	@ 0x2710
	ldrb	r4, [r5]
	mul	r8, r1, r0
	ldrb	r0, [r5, #1]
	ldr	r9, [pc, #128]	@ 0x569fc
	cmp	r0, r4
	movwge	sl, #9900	@ 0x26ac
	blt _a0569C8
	ldrb	r7, [r5]
	and	r0, r0, #255	@ 0xff
	sub	r0, r0, r7
	add	r1, r0, #1
	mov	r0, r8
	bl _a05435C
	sub	r1, r4, r7
	add	r1, r1, #1
	mla	r0, r0, r1, sl
	smull	r1, r0, r9, r0
	asr	r1, r0, #12
	sub	r0, r1, r0, asr #31
	strb	r0, [r6, r4]
	add	r4, r4, #1
	ldrb	r0, [r5, #1]
	cmp	r4, r0
	ble _a056984
	and	r0, r0, #255	@ 0xff
	add	r1, r0, #1
	cmp	r1, #256	@ 0x100
	bge _a0569F8
	smull	r2, r0, r9, r8
	asr	r2, r0, #12
	sub	r0, r2, r0, asr #31
	and	r0, r0, #255	@ 0xff
	strb	r0, [r6, r1]
	add	r1, r1, #1
	cmp	r1, #256	@ 0x100
	blt _a0569E8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^

/* ---- f_056A00 @ 0x056A00 (132 B) ---- */
	.section .t056A00,"ax",%progbits
	.global _f056A00
_f056A00:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [pc, #92]	@ 0x56a6c
	cmp	r1, #0
	ldr	r2, [pc, #88]	@ 0x56a70
	ldr	r6, [pc, #88]	@ 0x56a74
	add	r0, r0, r4
	add	r5, r4, r2
	beq _a056A50
	cmp	r1, #1
	moveq	r0, #1
	beq _a056A64
	ldr	r1, [pc, #64]	@ 0x56a78
	/* 56A34: blx	0x5419c */
	.word 0xFAFFF5D8
	mov	r0, r5
	bl _a063048
	ldr	r0, [pc, #52]	@ 0x56a7c
	add	r0, r0, r4
	pop	{r4, r5, r6, lr}
	b _a063048
	ldr	r1, [pc, #40]	@ 0x56a80
	/* 56A54: blx	0x5419c */
	.word 0xFAFFF5D0
	mov	r0, r5
	bl _a063048
	mov	r0, #0
	str	r0, [r6, #8]
	pop	{r4, r5, r6, pc}
	andeq	sl, r1, r0, ror #27
	andeq	r2, r8, r4, ror #24
	strdcs	r0, [r5], #-24	@ 0xffffffe8
	andeq	r7, r6, r0, lsl #29
	andeq	r2, r8, r0, ror #24
	andeq	r3, r3, r0, asr #30

/* ---- f_056A84 @ 0x056A84 (104 B) ---- */
	.section .t056A84,"ax",%progbits
	.global _f056A84
_f056A84:
	push	{r4, lr}
	mov	r4, r0
	movw	r0, #40063	@ 0x9c7f
	mov	r2, #255	@ 0xff
	movw	r1, #850	@ 0x352
	add	r0, r0, r4
	/* 56A9C: blx	0x54138 */
	.word 0xFAFFF5A5
	ldr	r0, [pc, #60]	@ 0x56ae4
	movw	r1, #26520	@ 0x6798
	add	r0, r0, r4
	/* 56AAC: blx	0x5419c */
	.word 0xFAFFF5BA
	movw	r0, #40913	@ 0x9fd1
	movw	r1, #24000	@ 0x5dc0
	add	r0, r0, r4
	/* 56ABC: blx	0x54150 */
	.word 0xFAFFF5A3
	ldr	r0, [pc, #32]	@ 0x56ae8
	movw	r1, #16084	@ 0x3ed4
	add	r0, r0, r4
	/* 56ACC: blx	0x5419c */
	.word 0xFAFFF5B2
	movw	r0, #64916	@ 0xfd94
	movw	r1, #2520	@ 0x9d8
	add	r0, r0, r4
	pop	{r4, lr}
	b _a054194
	andeq	r0, r1, ip, ror #14
	andeq	r6, r1, r8, lsl #30

/* ---- f_056AEC @ 0x056AEC (40 B) ---- */
	.section .t056AEC,"ax",%progbits
	.global _f056AEC
_f056AEC:
	lsr	r0, r3, #2
	subs	r0, r0, #1
	bcc _a056B0C
	ldr	r3, [r2], #4
	subs	r0, r0, #1
	mvn	r3, r3
	str	r3, [r1], #4
	bcs _a056AF8
	bx	lr
	add	r2, r0, #36864	@ 0x9000

/* ---- f_056B14 @ 0x056B14 (164 B) ---- */
	.section .t056B14,"ax",%progbits
	.global _f056B14
_f056B14:
	push	{r4, lr}
	mov	r4, r0
	ldrb	r3, [r2, #3196]	@ 0xc7c
	movw	r0, #40063	@ 0x9c7f
	add	r0, r0, r4
	cmp	r3, #0
	beq _a056B4C
	ldrb	r1, [r2, #3198]	@ 0xc7e
	cmp	r1, #0
	beq _a056BA8
	mov	r2, #255	@ 0xff
	pop	{r4, lr}
	movw	r1, #850	@ 0x352
	b _a054130
	ldr	r3, [pc, #88]	@ 0x56bac
	ldrb	r3, [r3]
	cmp	r3, #0
	bne _a056B68
	ldrb	r2, [r2, #3198]	@ 0xc7e
	cmp	r2, #0
	beq _a056B9C
	mov	r2, #255	@ 0xff
	movw	r1, #850	@ 0x352
	/* 56B70: blx	0x54138 */
	.word 0xFAFFF570
	ldr	r0, [pc, #52]	@ 0x56bb0
	ldrh	r0, [r0]
	tst	r0, #1024	@ 0x400
	beq _a056BA8
	movw	r0, #40088	@ 0x9c98
	add	r0, r0, r4
	ldr	r1, [pc, #32]	@ 0x56bb4
	pop	{r4, lr}
	mov	r2, #800	@ 0x320
	b _a0541EC
	movw	r2, #850	@ 0x352
	bl _a05405C
	b _a056B74
	pop	{r4, pc}
	addcs	r0, r0, r2, lsr #8
	addcs	r5, r3, r8, ror #1
	eorscs	r5, lr, r8, lsl #3

/* ---- f_056BB8 @ 0x056BB8 (4 B) ---- */
	.section .t056BB8,"ax",%progbits
	.global _f056BB8
_f056BB8:
	b _a06192C

/* ---- f_056BBC @ 0x056BBC (52 B) ---- */
	.section .t056BBC,"ax",%progbits
	.global _f056BBC
_f056BBC:
	push	{r4, lr}
	movw	r2, #40062	@ 0x9c7e
	mov	r1, #0
	mov	r4, r0
	strb	r1, [r2, r0]
	bl _a056A84
	mov	r0, r4
	mov	r1, #0
	pop	{r4, lr}
	b _a056A00
	add	r0, r0, #36864	@ 0x9000
	strb	r1, [r0, #3197]	@ 0xc7d
	bx	lr

/* ---- f_056BF0 @ 0x056BF0 (260 B) ---- */
	.section .t056BF0,"ax",%progbits
	.global _f056BF0
_f056BF0:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r6, r1
	ldr	r8, [pc, #224]	@ 0x56ce0
	mov	r4, r0
	movw	r0, #12812	@ 0x320c
	mov	r5, r2
	add	r0, r0, r4
	mov	r9, r0
	ldr	r1, [r8, r6, lsl #2]
	bl _a062CBC
	add	r7, r8, #104	@ 0x68
	movw	r0, #24004	@ 0x5dc4
	add	r0, r0, r4
	ldr	r1, [r7, r6, lsl #2]
	mov	sl, r0
	bl _a062BE8
	mov	r0, sl
	bl _a0633CC
	mov	sl, r0
	mov	r0, r9
	bl _a0633E8
	add	r9, r8, #148	@ 0x94
	mov	r2, r0
	ldr	r0, [pc, #144]	@ 0x56ce4
	mov	r3, sl
	ldr	r1, [r9, r6, lsl #2]
	bl _a057AA8
	ldr	r1, [r8, r5, lsl #2]
	movw	r0, #26436	@ 0x6744
	add	r0, r0, r4
	mov	r6, r0
	bl _a062CBC
	ldr	r1, [r7, r5, lsl #2]
	movw	r0, #37628	@ 0x92fc
	add	r0, r0, r4
	mov	r7, r0
	bl _a062BE8
	mov	r0, r7
	bl _a0633CC
	mov	r7, r0
	mov	r0, r6
	bl _a0633E8
	ldr	r1, [r9, r5, lsl #2]
	mov	r2, r0
	ldr	r0, [pc, #64]	@ 0x56ce8
	mov	r3, r7
	bl _a057AA8
	ldr	r0, [pc, #56]	@ 0x56cec
	ldr	r0, [r0, #136]	@ 0x88
	mov	r1, r0
	movw	r0, #11782	@ 0x2e06
	add	r0, r0, r4
	bl _a06180C
	ldr	r0, [pc, #36]	@ 0x56cf0
	ldr	r0, [r0, #136]	@ 0x88
	mov	r1, r0
	movw	r0, #12296	@ 0x3008
	add	r0, r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a06180C
	eorscs	r5, lr, r8, asr #1
	subcs	r1, r7, r0, lsl #5
	subcs	r5, r7, r4, asr ip
	umaalcs	r1, r7, r0, r2
	subcs	r5, r7, r4, ror #24

/* ---- f_056CF4 @ 0x056CF4 (460 B) ---- */
	.section .t056CF4,"ax",%progbits
	.global _f056CF4
_f056CF4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r8, r0
	add	r0, r0, #36864	@ 0x9000
	mov	r6, r1
	mov	r9, r2
	ldrb	r1, [r0, #3196]	@ 0xc7c
	cmp	r1, #0
	bne _a056EA4
	ldrb	r1, [r0, #3197]	@ 0xc7d
	cmp	r1, #0
	bne _a056EA4
	ldrb	r0, [r0, #3198]	@ 0xc7e
	cmp	r0, #0
	bne _a056EA4
	ldr	r0, [pc, #372]	@ 0x56ea8
	add	r0, r0, r8
	mov	sl, r0
	bl _a063070
	ldr	r5, [pc, #360]	@ 0x56eac
	mov	r4, #29
	rsb	r1, r4, #0
	mov	r0, sl
	bl _a063574
	add	r1, r0, r0, lsl #3
	add	r0, r1, r0, lsl #4
	add	r0, r8, r0, lsl #5
	add	r7, r0, r5
	add	r0, r4, r4, lsl #3
	add	r0, r0, r4, lsl #4
	add	r1, r8, r0, lsl #5
	movw	r0, #40913	@ 0x9fd1
	add	fp, r1, r0
	mov	r1, #800	@ 0x320
	mov	r0, fp
	/* 56D7C: blx	0x54150 */
	.word 0xFAFFF4F3
	cmp	r6, #8
	beq _a056D94
	cmp	r6, #9
	beq _a056DB8
	b _a056DD0
	cmp	r9, #0
	mov	r2, r7
	mov	r1, fp
	mov	r0, r4
	beq _a056DB0
	bl _a0333B8
	b _a056DD0
	bl _a0333A4
	b _a056DD0
	cmp	r4, #15
	bge _a056DD0
	mov	r2, r7
	mov	r1, fp
	mov	r0, r4
	bl _a0333E0
	sub	r4, r4, #1
	cmp	r4, #1
	bgt _a056D44
	mov	r5, #29
	rsb	r1, r5, #0
	mov	r0, sl
	bl _a063574
	rsb	r0, r0, r0, lsl #3
	cmp	r6, #8
	add	r0, r0, r0, lsl #1
	add	r1, r8, r0, lsl #2
	ldr	r0, [pc, #172]	@ 0x56eb0
	add	r7, r1, r0
	rsb	r0, r5, r5, lsl #3
	add	r0, r0, r0, lsl #1
	add	r1, r8, r0, lsl #2
	movw	r0, #64916	@ 0xfd94
	add	fp, r1, r0
	beq _a056E2C
	cmp	r6, #9
	bne _a056E98
	cmp	r5, #15
	bge _a056E98
	ldr	r0, [r7]
	mov	r4, #0
	cmp	r0, #0
	ble _a056E94
	add	r0, r7, r4, lsl #2
	add	r1, r0, #4
	add	r0, fp, r4, lsl #2
	cmp	r6, #8
	add	r2, r0, #4
	beq _a056E60
	cmp	r6, #9
	beq _a056E74
	b _a056E84
	cmp	r9, #0
	beq _a056E7C
	mov	r0, r5
	bl _a033414
	b _a056E84
	cmp	r5, #15
	bge _a056E84
	mov	r0, r5
	bl _a033400
	ldr	r0, [r7]
	add	r4, r4, #1
	cmp	r0, r4
	bgt _a056E3C
	str	r0, [fp]
	sub	r5, r5, #1
	cmp	r5, #1
	bgt _a056DE0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	andeq	r6, r1, r4, lsl #30
	andeq	r0, r1, ip, ror #14
	andeq	r6, r1, ip, lsr #10
	add	r0, r0, #36864	@ 0x9000
	strb	r1, [r0, #3196]	@ 0xc7c
	bx	lr

/* ---- f_056EC0 @ 0x056EC0 (128 B) ---- */
	.section .t056EC0,"ax",%progbits
	.global _f056EC0
_f056EC0:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movw	r0, #12812	@ 0x320c
	mov	r5, r1
	add	r0, r0, r4
	strb	r1, [r0]
	movw	r0, #24004	@ 0x5dc4
	mov	r1, r5
	add	r0, r0, r4
	strb	r1, [r0]
	movw	r0, #26436	@ 0x6744
	mov	r1, r5
	add	r0, r0, r4
	strb	r1, [r0]
	movw	r0, #37628	@ 0x92fc
	mov	r1, r5
	add	r0, r0, r4
	strb	r1, [r0]
	cmp	r5, #0
	ldr	r0, [pc, #24]	@ 0x56f2c
	ldrne	r1, [pc, #24]	@ 0x56f30
	ldreq	r1, [pc, #24]	@ 0x56f34
	str	r1, [r0]
	ldrne	r1, [pc, #20]	@ 0x56f38
	ldreq	r1, [pc, #20]	@ 0x56f3c
	str	r1, [r0, #4]
	pop	{r4, r5, r6, pc}
	strdcs	r0, [r5], #-24	@ 0xffffffe8
	eorscs	r5, lr, ip, lsl #1
	eorscs	r5, lr, r0, asr r0
	eorscs	r5, lr, r2, lsl r1
	ldrshtcs	r5, [lr], -r4

/* ---- f_056F40 @ 0x056F40 (120 B) ---- */
	.section .t056F40,"ax",%progbits
	.global _f056F40
_f056F40:
	push	{r3, r4, r5, lr}
	mov	r5, r2
	ldr	r4, [pc, #96]	@ 0x56fb0
	movw	r2, #40088	@ 0x9c98
	cmp	r1, #8
	add	r2, r2, r0
	mov	ip, #255	@ 0xff
	beq _a056F84
	cmp	r1, #9
	mov	r1, r5
	str	ip, [sp]
	beq _a056F9C
	add	r0, r0, #11520	@ 0x2d00
	bl _a0620C4
	add	r0, r4, #16
	pop	{r3, r4, r5, lr}
	b _a0633B8
	mov	r1, r5
	str	ip, [sp]
	bl _a0620C4
	add	r0, r4, #156	@ 0x9c
	pop	{r3, r4, r5, lr}
	b _a0633C0
	add	r0, r0, #7680	@ 0x1e00
	bl _a0620C4
	pop	{r3, r4, r5, lr}
	ldr	r0, [pc, #4]	@ 0x56fb4
	b _a0633A0
	subcs	r1, r7, r0, lsl #5
	subcs	r4, r7, r8, ror #22

/* ---- f_056FB8 @ 0x056FB8 (572 B) ---- */
	.section .t056FB8,"ax",%progbits
	.global _f056FB8
_f056FB8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r0
	add	r0, r0, #36864	@ 0x9000
	mov	r8, r1
	mov	sl, r2
	ldrb	r1, [r0, #3196]	@ 0xc7c
	cmp	r1, #0
	bne _a0571CC
	ldrb	r1, [r0, #3197]	@ 0xc7d
	cmp	r1, #0
	bne _a0571CC
	ldrb	r0, [r0, #3198]	@ 0xc7e
	cmp	r0, #0
	bne _a0571CC
	mvn	r1, #0
	ldr	r0, [pc, #468]	@ 0x571d0
	add	r0, r0, r4
	bl _a063574
	add	r1, r0, r0, lsl #3
	add	r0, r1, r0, lsl #4
	ldr	r1, [pc, #452]	@ 0x571d4
	add	r0, r4, r0, lsl #5
	add	r5, r0, r1
	ldr	r0, [pc, #444]	@ 0x571d8
	mov	r1, #0
	add	r0, r0, r4
	mov	r7, r0
	bl _a063530
	add	r1, r0, r0, lsl #3
	ldr	r9, [pc, #424]	@ 0x571dc
	add	r0, r1, r0, lsl #4
	mov	r2, #800	@ 0x320
	add	r0, r4, r0, lsl #5
	add	r1, r0, r9
	mov	r0, r5
	bl _a05405C
	cmp	r8, #1
	mov	r6, #1
	ble _a05709C
	rsb	r1, r6, #0
	mov	r0, r7
	bl _a063530
	add	r1, r0, r0, lsl #3
	add	r0, r1, r0, lsl #4
	mov	r1, #0
	add	r0, r4, r0, lsl #5
	add	r2, r0, r9
	ldrb	r3, [r5, r1]
	ldrb	r0, [r2, r1]
	cmp	r3, r0
	strbcc	r0, [r5, r1]
	add	r1, r1, #1
	cmp	r1, #800	@ 0x320
	blt _a057074
	add	r6, r6, #1
	cmp	r6, r8
	blt _a057054
	ldr	r0, [pc, #316]	@ 0x571e0
	add	r0, r0, r4
	bl _a06302C
	ldr	r6, [pc, #308]	@ 0x571e4
	ldr	r1, [r6, #8]
	cmp	r1, #1
	bne _a0570C4
	ldr	r0, [pc, #296]	@ 0x571e8
	add	r0, r0, r4
	bl _a06302C
	ldr	r1, [r6, #8]
	movw	r2, #3325	@ 0xcfd
	cmp	sl, #0
	movne	r6, #0
	mul	r1, r1, r2
	add	r2, r0, r0, lsl #3
	add	r0, r2, r0, lsl #4
	add	r1, r4, r1, lsl #6
	add	r0, r1, r0, lsl #6
	ldr	r1, [pc, #252]	@ 0x571ec
	add	r8, r0, r1
	moveq	r0, #0
	beq _a057128
	mov	r1, sl
	ldrb	r0, [r5, r6]
	bl _a033688
	add	r0, r4, r0, lsl #1
	add	r1, r8, r6, lsl #1
	add	r0, r0, #11776	@ 0x2e00
	add	r6, r6, #1
	cmp	r6, #800	@ 0x320
	ldrh	r0, [r0, #6]
	strh	r0, [r1]
	blt _a0570F8
	b _a05714C
	ldrb	r1, [r5, r0]
	add	r2, r8, r0, lsl #1
	add	r0, r0, #1
	cmp	r0, #800	@ 0x320
	add	r1, r4, r1, lsl #1
	add	r1, r1, #11776	@ 0x2e00
	ldrh	r1, [r1, #6]
	strh	r1, [r2]
	blt _a057128
	ldr	r0, [pc, #156]	@ 0x571f0
	mov	r6, #0
	add	r9, r4, r0
	ldr	r0, [r9]
	cmp	r0, #0
	ble _a0571CC
	rsb	r1, r6, #0
	mov	r0, r7
	bl _a063530
	add	r0, r9, r0, lsl #2
	ldrh	r1, [r0, #4]
	ldrh	r2, [r0, #6]
	add	r0, r0, #4
	add	r2, r2, r1
	cmp	r2, r1
	ble _a0571BC
	add	r3, r8, r1, lsl #1
	ldrb	r2, [r5, r1]
	add	r1, r1, #1
	add	r2, r4, r2, lsl #1
	add	r2, r2, #12288	@ 0x3000
	ldrh	r2, [r2, #8]
	strh	r2, [r3]
	ldrh	r2, [r0]
	ldrh	r3, [r0, #2]
	add	r2, r2, r3
	cmp	r2, r1
	bgt _a05718C
	ldr	r0, [r9]
	add	r6, r6, #1
	cmp	r0, r6
	bgt _a057164
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	andeq	r6, r1, r4, lsl #30
	andeq	r0, r1, ip, ror #14
	/* 571D8: ldrdeq	sl, [r1], -ip */
	.word 0x0001ADDC
	andeq	r6, r1, r8, lsl #30
	andeq	r2, r8, r4, ror #24
	strdcs	r0, [r5], #-24	@ 0xffffffe8
	andeq	r2, r8, r0, ror #24
	andeq	sl, r1, r0, ror #27
	andeq	sl, r1, r8, lsl #27

/* ---- f_0571F4 @ 0x0571F4 (132 B) ---- */
	.section .t0571F4,"ax",%progbits
	.global _f0571F4
_f0571F4:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	add	r0, r0, #36864	@ 0x9000
	ldrb	r1, [r0, #3196]	@ 0xc7c
	cmp	r1, #0
	bne _a05726C
	ldrb	r1, [r0, #3197]	@ 0xc7d
	cmp	r1, #0
	bne _a05726C
	ldrb	r0, [r0, #3198]	@ 0xc7e
	cmp	r0, #0
	bne _a05726C
	ldr	r0, [pc, #68]	@ 0x57270
	add	r0, r0, r4
	mov	r5, r0
	bl _a063054
	mov	r1, #0
	mov	r0, r5
	bl _a063530
	add	r1, r0, r0, lsl #3
	mov	r3, #800	@ 0x320
	add	r0, r1, r0, lsl #4
	ldr	r1, [pc, #32]	@ 0x57274
	add	r0, r4, r0, lsl #5
	add	r1, r1, r0
	movw	r0, #40088	@ 0x9c98
	add	r2, r4, r0
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a056AEC
	pop	{r4, r5, r6, pc}
	/* 57270: ldrdeq	sl, [r1], -ip */
	.word 0x0001ADDC
	andeq	r6, r1, r8, lsl #30

/* ---- f_057278 @ 0x057278 (196 B) ---- */
	.section .t057278,"ax",%progbits
	.global _f057278
_f057278:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	add	r0, r0, #36864	@ 0x9000
	mov	r6, r1
	mov	r5, r2
	ldrb	r1, [r0, #3196]	@ 0xc7c
	cmp	r1, #0
	bne _a05732C
	ldrb	r1, [r0, #3197]	@ 0xc7d
	cmp	r1, #0
	bne _a05732C
	ldrb	r0, [r0, #3198]	@ 0xc7e
	cmp	r0, #0
	bne _a05732C
	ldr	r0, [pc, #120]	@ 0x57330
	add	r0, r0, r4
	mov	r7, r0
	bl _a063054
	mov	r1, #0
	mov	r0, r7
	bl _a063530
	mov	r7, r0
	add	r1, r0, r0, lsl #3
	mov	r3, #800	@ 0x320
	add	r0, r1, r7, lsl #4
	ldr	r1, [pc, #80]	@ 0x57334
	add	r0, r4, r0, lsl #5
	add	r1, r1, r0
	movw	r0, #40088	@ 0x9c98
	add	r2, r4, r0
	mov	r0, r4
	bl _a056AEC
	ldr	r1, [pc, #56]	@ 0x57338
	add	r0, r4, r7, lsl #2
	add	r0, r0, r1
	ldrh	r1, [r5]
	strh	r1, [r0, #140]	@ 0x8c
	ldrh	r1, [r5, #2]
	strh	r1, [r0, #142]	@ 0x8e
	add	r0, r4, #106496	@ 0x1a000
	ldr	r1, [r0, #3464]	@ 0xd88
	add	r2, r1, #1
	cmp	r2, r6
	str	r2, [r0, #3464]	@ 0xd88
	strge	r6, [r0, #3464]	@ 0xd88
	pop	{r4, r5, r6, r7, r8, pc}
	/* 57330: ldrdeq	sl, [r1], -ip */
	.word 0x0001ADDC
	andeq	r6, r1, r8, lsl #30
	andeq	sl, r1, r0, lsl #26

/* ---- f_05733C @ 0x05733C (604 B) ---- */
	.section .t05733C,"ax",%progbits
	.global _f05733C
_f05733C:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	add	r0, r0, #36864	@ 0x9000
	mov	r7, r1
	mov	r9, r3
	mov	sl, r2
	ldrb	r1, [r0, #3196]	@ 0xc7c
	cmp	r1, #0
	bne _a057578
	ldrb	r1, [r0, #3197]	@ 0xc7d
	cmp	r1, #0
	bne _a057578
	ldrb	r0, [r0, #3198]	@ 0xc7e
	cmp	r0, #0
	bne _a057578
	mvn	r1, #0
	ldr	r0, [pc, #504]	@ 0x5757c
	add	r0, r0, r4
	bl _a063574
	mov	fp, r0
	ldr	r1, [pc, #492]	@ 0x57580
	add	r0, r0, fp, lsl #3
	add	r0, r0, fp, lsl #4
	add	r0, r4, r0, lsl #5
	add	r6, r0, r1
	ldr	r0, [pc, #476]	@ 0x57584
	mov	r1, #0
	add	r0, r0, r4
	mov	r8, r0
	bl _a063530
	add	r1, r0, r0, lsl #3
	mov	r2, #800	@ 0x320
	add	r0, r1, r0, lsl #4
	add	r1, r4, r0, lsl #5
	ldr	r0, [pc, #444]	@ 0x57588
	add	r1, r1, r0
	mov	r0, r6
	bl _a05405C
	cmp	sl, #1
	mov	r5, #1
	ble _a05742C
	rsb	r1, r5, #0
	mov	r0, r8
	bl _a063530
	add	r1, r0, r0, lsl #3
	add	r0, r1, r0, lsl #4
	add	r1, r4, r0, lsl #5
	ldr	r0, [pc, #392]	@ 0x57588
	add	r2, r1, r0
	mov	r0, #0
	ldrb	r3, [r6, r0]
	ldrb	r1, [r2, r0]
	cmp	r3, r1
	strbcc	r1, [r6, r0]
	add	r0, r0, #1
	cmp	r0, #800	@ 0x320
	blt _a057404
	add	r5, r5, #1
	cmp	r5, sl
	blt _a0573E0
	add	sl, r4, #106496	@ 0x1a000
	mov	r5, #0
	ldr	r0, [sl, #3464]	@ 0xd88
	cmp	r0, #0
	ble _a057490
	rsb	r0, fp, fp, lsl #3
	add	r0, r0, r0, lsl #1
	add	r0, r4, r0, lsl #2
	str	r0, [sp]
	rsb	r1, r5, #0
	mov	r0, r8
	bl _a063530
	ldr	r1, [sp]
	add	r2, r1, r5, lsl #2
	ldr	r1, [pc, #288]	@ 0x5758c
	add	r5, r5, #1
	add	r1, r1, r2
	add	r2, r4, r0, lsl #2
	ldr	r0, [pc, #276]	@ 0x57590
	add	r0, r0, r2
	ldr	r0, [r0, #140]	@ 0x8c
	str	r0, [r1, #48]	@ 0x30
	ldr	r0, [sl, #3464]	@ 0xd88
	cmp	r0, r5
	bgt _a057450
	mov	r1, r0
	rsb	r0, fp, fp, lsl #3
	add	r0, r0, r0, lsl #1
	add	r8, r4, r0, lsl #2
	ldr	r0, [pc, #236]	@ 0x57594
	str	r1, [r0, r8]
	movw	r0, #41713	@ 0xa2f1
	add	r0, r0, r4
	mov	r1, #800	@ 0x320
	mov	r5, r0
	/* 574B8: blx	0x54150 */
	.word 0xFAFFF324
	cmp	r7, #8
	beq _a0574D0
	cmp	r7, #9
	beq _a0574F4
	b _a057504
	cmp	r9, #0
	mov	r2, r6
	mov	r1, r5
	mov	r0, #1
	beq _a0574EC
	bl _a033390
	b _a057504
	bl _a03337C
	b _a057504
	mov	r2, r6
	mov	r1, r5
	mov	r0, #1
	bl _a0333CC
	ldr	r0, [pc, #136]	@ 0x57594
	add	r5, r8, r0
	movw	r0, #65000	@ 0xfde8
	add	r6, r4, r0
	mov	r4, #0
	ldr	r0, [r5]
	cmp	r0, #0
	ble _a057574
	add	r0, r5, r4, lsl #2
	add	r1, r0, #4
	add	r0, r6, r4, lsl #2
	cmp	r7, #8
	add	r2, r0, #4
	beq _a057548
	cmp	r7, #9
	beq _a05755C
	b _a057564
	cmp	r9, #0
	beq _a05755C
	mov	r0, #1
	bl _a033414
	b _a057564
	mov	r0, #1
	bl _a033400
	ldr	r0, [r5]
	add	r4, r4, #1
	cmp	r0, r4
	bgt _a057524
	str	r0, [r6]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	andeq	r6, r1, r4, lsl #30
	andeq	r0, r1, ip, ror #14
	/* 57584: ldrdeq	sl, [r1], -ip */
	.word 0x0001ADDC
	andeq	r6, r1, r8, lsl #30
	andeq	r6, r1, r0, lsl #10
	andeq	sl, r1, r0, lsl #26
	andeq	r6, r1, ip, lsr #10

/* ---- f_057598 @ 0x057598 (436 B) ---- */
	.section .t057598,"ax",%progbits
	.global _f057598
_f057598:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	add	r0, r0, #36864	@ 0x9000
	mov	r1, #0
	mov	r2, #255	@ 0xff
	strb	r1, [r0, #3196]	@ 0xc7c
	strb	r1, [r0, #3197]	@ 0xc7d
	strb	r1, [r0, #3198]	@ 0xc7e
	movw	r0, #40063	@ 0x9c7f
	movw	r1, #850	@ 0x352
	add	r0, r0, r4
	/* 575C4: blx	0x54138 */
	.word 0xFAFFF2DB
	ldr	r0, [pc, #344]	@ 0x57728
	mov	r2, #30
	mov	r1, #0
	add	r3, r0, #60	@ 0x3c
	str	r0, [sp]
	movw	r0, #12812	@ 0x320c
	add	r0, r0, r4
	mov	r6, r0
	bl _a062CF8
	ldr	r0, [pc, #312]	@ 0x5772c
	mov	r2, #15
	mov	r1, #0
	add	r3, r0, #30
	str	r0, [sp]
	movw	r0, #24004	@ 0x5dc4
	add	r0, r0, r4
	mov	r5, r0
	bl _a062C24
	ldr	r0, [pc, #280]	@ 0x57730
	ldr	r1, [r0]
	mov	r0, r6
	bl _a062CBC
	ldr	r0, [pc, #268]	@ 0x57734
	ldr	r1, [r0]
	mov	r0, r5
	bl _a062BE8
	ldr	r0, [pc, #256]	@ 0x57738
	bl _a057A6C
	mov	r0, r5
	bl _a0633CC
	mov	r8, r0
	mov	r0, r6
	bl _a0633E8
	ldr	r7, [pc, #232]	@ 0x5773c
	mov	r2, r0
	ldr	r0, [pc, #220]	@ 0x57738
	mov	r3, r8
	ldr	r1, [r7]
	bl _a057AA8
	movw	r0, #26436	@ 0x6744
	mov	r1, r6
	add	r0, r0, r4
	mov	r6, r0
	bl _a062D48
	movw	r0, #37628	@ 0x92fc
	mov	r1, r5
	add	r0, r0, r4
	mov	r5, r0
	bl _a062C74
	ldr	r0, [pc, #172]	@ 0x57740
	bl _a057A6C
	mov	r0, r5
	bl _a0633CC
	mov	r5, r0
	mov	r0, r6
	bl _a0633E8
	ldr	r1, [r7]
	mov	r2, r0
	ldr	r0, [pc, #136]	@ 0x57740
	mov	r3, r5
	bl _a057AA8
	mov	r1, #100	@ 0x64
	mov	r0, r4
	bl _a056BB8
	mov	r1, #0
	mov	r0, r4
	bl _a05774C
	mov	r1, #0
	mov	r0, r4
	bl _a057798
	ldr	r0, [pc, #92]	@ 0x57744
	ldr	r0, [r0, #136]	@ 0x88
	mov	r1, r0
	movw	r0, #11782	@ 0x2e06
	add	r0, r0, r4
	bl _a06180C
	ldr	r0, [pc, #72]	@ 0x57748
	ldr	r0, [r0, #136]	@ 0x88
	mov	r1, r0
	movw	r0, #12296	@ 0x3008
	add	r0, r0, r4
	bl _a06180C
	mov	r1, #2
	mov	r0, r4
	bl _a056A00
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b _a056A84
	eorscs	r5, lr, r0, asr r0
	ldrshtcs	r5, [lr], -r4
	eorscs	r5, lr, r8, asr #1
	eorscs	r5, lr, r0, lsr r1
	subcs	r1, r7, r0, lsl #5
	eorscs	r5, lr, ip, asr r1
	subcs	r5, r7, r4, asr ip
	umaalcs	r1, r7, r0, r2
	subcs	r5, r7, r4, ror #24

/* ---- f_05774C @ 0x05774C (76 B) ---- */
	.section .t05774C,"ax",%progbits
	.global _f05774C
_f05774C:
	cmp	r1, #0
	add	ip, r0, #11776	@ 0x2e00
	add	r3, r0, #12288	@ 0x3000
	add	r2, r0, #12800	@ 0x3200
	beq _a057778
	ldr	r1, [pc, #40]	@ 0x57790
	ldrh	r1, [r1]
	strh	r1, [ip]
	strh	r1, [r3, #6]
	strh	r1, [r2, #8]
	b _a05778C
	ldr	r1, [pc, #20]	@ 0x57794
	ldrh	r1, [r1]
	strh	r1, [ip]
	strh	r1, [r3, #6]
	strh	r1, [r2, #8]
	b _a061938
	subcs	ip, r2, r0, asr #28
	subcs	ip, r2, r4, asr #28

/* ---- f_057798 @ 0x057798 (36 B) ---- */
	.section .t057798,"ax",%progbits
	.global _f057798
_f057798:
	cmp	r1, #0
	add	r2, r0, #11776	@ 0x2e00
	ldrne	r1, [pc, #12]	@ 0x577b4
	ldreq	r1, [pc, #12]	@ 0x577b8
	ldrh	r1, [r1]
	strh	r1, [r2, #2]
	b _a06194C
	subcs	ip, r2, r8, asr #28
	subcs	ip, r2, ip, asr #28

/* ---- f_0577BC @ 0x0577BC (48 B) ---- */
	.section .t0577BC,"ax",%progbits
	.global _f0577BC
_f0577BC:
	push	{r4, lr}
	movw	r2, #40062	@ 0x9c7e
	mov	r1, #0
	mov	r4, r0
	strb	r1, [r2, r0]
	bl _a056A84
	mov	r0, r4
	mov	r1, #1
	pop	{r4, lr}
	b _a056A00
	ldr	r2, [pc, #96]	@ 0x5784c
	mov	r1, #0

/* ---- f_0577EC @ 0x0577EC (128 B) ---- */
	.section .t0577EC,"ax",%progbits
	.global _f0577EC
_f0577EC:
	push	{r4, lr}
	add	r0, r0, r2
	str	r1, [r0]
	ldr	r1, [pc, #80]	@ 0x57850
	ldr	r2, [pc, #80]	@ 0x57854
	add	r0, r0, r1
	mov	r1, #0
	add	r0, r0, r2
	str	r1, [r0]
	ldr	r1, [pc, #64]	@ 0x57858
	ldr	r2, [pc, #64]	@ 0x5785c
	add	r0, r0, r1
	mov	r1, #0
	add	r0, r0, r2
	str	r1, [r0]
	ldr	r1, [pc, #48]	@ 0x57860
	ldr	r2, [pc, #48]	@ 0x57864
	add	r0, r0, r1
	mov	r1, #0
	add	r0, r0, r2
	str	r1, [r0]
	ldr	r1, [pc, #32]	@ 0x57868
	add	r0, r0, r1
	pop	{r4, pc}
	andeq	r6, r1, r4, lsl #30
	/* 57850: @ <UNDEFINED> instruction: 0xfffe90fc */
	.word 0xFFFE90FC
	/* 57854: ldrdeq	sl, [r1], -ip */
	.word 0x0001ADDC
	/* 57858: @ <UNDEFINED> instruction: 0xfffe5224 */
	.word 0xFFFE5224
	andeq	r2, r8, r0, ror #24
	/* 57860: @ <UNDEFINED> instruction: 0xfff7d3a0 */
	.word 0xFFF7D3A0
	andeq	r2, r8, r4, ror #24
	/* 57868: @ <UNDEFINED> instruction: 0xfff7d39c */
	.word 0xFFF7D39C

/* ---- f_05786C @ 0x05786C (24 B) ---- */
	.section .t05786C,"ax",%progbits
	.global _f05786C
_f05786C:
	mov	r1, #0
	strh	r1, [r0, #4]
	strh	r1, [r0, #6]
	mov	r1, #128	@ 0x80
	add	r0, r0, #8
	b _a054194

/* ---- f_057884 @ 0x057884 (24 B) ---- */
	.section .t057884,"ax",%progbits
	.global _f057884
_f057884:
	mov	r1, #0
	strh	r1, [r0]
	strh	r1, [r0, #2]
	strh	r1, [r0, #4]
	strh	r1, [r0, #6]
	bx	lr

/* ---- f_05789C @ 0x05789C (76 B) ---- */
	.section .t05789C,"ax",%progbits
	.global _f05789C
_f05789C:
	ldrh	r2, [r0]
	ldrh	r3, [r1]
	cmp	r2, r3
	bne _a0578E0
	ldrh	r2, [r0, #2]
	ldrh	r3, [r1, #2]
	cmp	r2, r3
	bne _a0578E0
	ldrh	r2, [r0, #4]
	ldrh	r3, [r1, #4]
	cmp	r2, r3
	bne _a0578E0
	ldrh	r0, [r0, #6]
	ldrh	r1, [r1, #6]
	cmp	r0, r1
	moveq	r0, #1
	beq _a0578E4
	mov	r0, #0
	bx	lr

/* ---- f_0578E8 @ 0x0578E8 (16 B) ---- */
	.section .t0578E8,"ax",%progbits
	.global _f0578E8
_f0578E8:
	push	{r4, lr}
	bl _a05789C
	eor	r0, r0, #1
	pop	{r4, pc}

/* ---- f_0578F8 @ 0x0578F8 (12 B) ---- */
	.section .t0578F8,"ax",%progbits
	.global _f0578F8
_f0578F8:
	movw	r1, #33052	@ 0x811c
	add	r0, r0, r1
	b _a063174

/* ---- f_057904 @ 0x057904 (96 B) ---- */
	.section .t057904,"ax",%progbits
	.global _f057904
_f057904:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	str	r1, [r0, #24]
	movw	r0, #33052	@ 0x811c
	add	r0, r0, r6
	mov	r7, r0
	bl _a063128
	mov	r4, #0
	add	r0, r4, r4, lsl #7
	add	r5, r6, r0, lsl #3
	add	r0, r5, #28
	bl _a05786C
	uxth	r1, r4
	add	r2, r5, #28
	mov	r0, r7
	bl _a063168
	add	r4, r4, #1
	cmp	r4, #32
	blt _a057924
	mov	r0, r6
	bl _a0618F4
	movw	r1, #33188	@ 0x81a4
	str	r0, [r1, r6]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_057964 @ 0x057964 (184 B) ---- */
	.section .t057964,"ax",%progbits
	.global _f057964
_f057964:
	mov	r1, #0
	str	r1, [r0, #16]
	str	r1, [r0, #20]
	bx	lr
	sub	sp, sp, #8
	mov	r4, r0
	bl _a057964
	add	r5, r4, #32768	@ 0x8000
	mvn	r2, #0
	mov	r1, sp
	ldr	r0, [r5, #420]	@ 0x1a4
	bl _a051310
	ldr	r0, [r4, #16]
	add	r0, r0, #1
	str	r0, [r4, #16]
	ldr	r0, [r4, #24]
	ldr	r1, [r0]
	ldr	r1, [r1, #12]
	blx	r1
	cmp	r0, #0
	beq _a057984
	ldr	r3, [r4, #24]
	ldr	r0, [sp]
	ldr	r1, [r3]
	ldrh	r2, [r0, #6]
	ldr	ip, [r1, #36]	@ 0x24
	add	r1, r0, #8
	mov	r0, r3
	blx	ip
	cmp	r0, #0
	beq _a0579F4
	ldr	r0, [sp]
	ldrh	r1, [r0, #6]
	add	r0, r0, #8
	bl _a0129FC
	b _a057984
	ldr	r0, [r4, #20]
	add	r0, r0, #1
	str	r0, [r4, #20]
	mov	r0, #1
	bl _a04F7C0
	b _a0579B8
	mov	r2, r1
	movw	r1, #33188	@ 0x81a4
	ldr	r1, [r1, r0]
	b _a061920

/* ---- f_057A1C @ 0x057A1C (4 B) ---- */
	.section .t057A1C,"ax",%progbits
	.global _f057A1C
_f057A1C:
	ldr	r1, [pc, #24]	@ 0x57a3c

/* ---- f_057A20 @ 0x057A20 (32 B) ---- */
	.section .t057A20,"ax",%progbits
	.global _f057A20
_f057A20:
	push	{r4, lr}
	movw	r4, #33052	@ 0x811c
	str	r1, [r0]
	add	r0, r0, r4
	bl _a0617F4
	sub	r0, r0, r4
	pop	{r4, pc}
	subcs	ip, r2, r4, asr #21

/* ---- f_057A40 @ 0x057A40 (44 B) ---- */
	.section .t057A40,"ax",%progbits
	.global _f057A40
_f057A40:
	mov	r1, #0
	strb	r1, [r0, #4]
	str	r1, [r0, #8]
	str	r1, [r0, #12]
	str	r1, [r0, #16]
	str	r1, [r0, #20]
	str	r1, [r0, #24]
	str	r1, [r0, #28]
	str	r1, [r0, #32]
	str	r1, [r0, #36]	@ 0x24
	bx	lr

/* ---- f_057A6C @ 0x057A6C (60 B) ---- */
	.section .t057A6C,"ax",%progbits
	.global _f057A6C
_f057A6C:
	push	{r4, lr}
	mov	r4, r0
	mov	r1, #0
	add	r0, r0, #16
	bl _a0629E8
	mov	r1, #0
	add	r0, r4, #156	@ 0x9c
	bl _a062BB8
	movw	r0, #14568	@ 0x38e8
	mov	r1, #0
	add	r0, r0, r4
	bl _a062784
	mov	r0, #0
	strb	r0, [r4]
	pop	{r4, pc}

/* ---- f_057AA8 @ 0x057AA8 (16 B) ---- */
	.section .t057AA8,"ax",%progbits
	.global _f057AA8
_f057AA8:
	str	r1, [r0, #4]
	strd	r2, [r0, #8]
	ldrb	r1, [r0]
	/* 57AB4: nop			@ (mov r0, r0) */
	.word 0xE1A00000

/* ---- f_057AB8 @ 0x057AB8 (204 B) ---- */
	.section .t057AB8,"ax",%progbits
	.global _f057AB8
_f057AB8:
	push	{r3, r4, r5, r6, r7, lr}
	cmp	r1, #1
	ldr	r5, [pc, #164]	@ 0x57b6c
	mov	r6, r0
	mov	r4, #0
	beq _a057AEC
	cmp	r1, #2
	beq _a057AF8
	cmp	r1, #3
	beq _a057B04
	cmp	r1, #4
	beq _a057B10
	b _a057B18
	ldr	r4, [pc, #124]	@ 0x57b70
	ldr	r5, [pc, #124]	@ 0x57b74
	b _a057B18
	ldr	r4, [pc, #120]	@ 0x57b78
	add	r5, r4, #212860928	@ 0xcb00000
	b _a057B18
	ldr	r4, [pc, #100]	@ 0x57b70
	ldr	r5, [pc, #108]	@ 0x57b7c
	b _a057B18
	ldr	r4, [pc, #88]	@ 0x57b70
	ldr	r5, [pc, #100]	@ 0x57b80
	strb	r1, [r6]
	mov	r2, r4
	ldr	r0, [r6, #4]
	mov	r3, r5
	str	r0, [sp]
	add	r0, r6, #16
	bl _a062948
	ldr	r0, [r6, #8]
	mov	r2, r4
	mov	r3, r5
	str	r0, [sp]
	add	r0, r6, #156	@ 0x9c
	bl _a062B18
	ldr	r0, [r6, #12]
	mov	r2, r4
	mov	r3, r5
	str	r0, [sp]
	movw	r0, #14568	@ 0x38e8
	add	r0, r0, r6
	bl _a0626E4
	pop	{r3, r4, r5, r6, r7, pc}
	svccc	0x00f00000	@ IMB
	ldmibls	r9, {r1, r3, r4, r7, r8, fp, ip, pc}
	svccc	0x00e99999
	/* 57B78: teqcc	r3, #-872415232	@ 0xcc000000 */
	.word 0x33333333
	svccc	0x00d99999
	svccc	0x00c99999

/* ---- f_057B84 @ 0x057B84 (12 B) ---- */
	.section .t057B84,"ax",%progbits
	.global _f057B84
_f057B84:
	str	r1, [r0, #4]
	str	r2, [r0, #8]
	bx	lr

/* ---- f_057B90 @ 0x057B90 (16 B) ---- */
	.section .t057B90,"ax",%progbits
	.global _f057B90
_f057B90:
	mov	r1, #0
	str	r1, [r0, #12]
	str	r1, [r0, #16]
	bx	lr

/* ---- f_057BA0 @ 0x057BA0 (188 B) ---- */
	.section .t057BA0,"ax",%progbits
	.global _f057BA0
_f057BA0:
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #260	@ 0x104
	mvn	r5, #0
	bl _a057B90
	str	r5, [sp]
	add	r3, sp, #256	@ 0x100
	ldr	r0, [r4, #20]
	mov	r2, #5
	movw	r1, #49153	@ 0xc001
	bl _a051864
	cmn	r0, #50	@ 0x32
	beq _a057C40
	cmp	r0, #0
	bne _a057C54
	ldr	r0, [sp, #256]	@ 0x100
	tst	r0, #49152	@ 0xc000
	mvnne	r5, #0
	bne _a057BB4
	tst	r0, #1
	beq _a057BB4
	mov	r1, #256	@ 0x100
	mov	r0, sp
	/* 57BFC: blx	0x5419c */
	.word 0xFAFFF166
	ldr	r0, [r4, #12]
	mov	r2, #256	@ 0x100
	add	r0, r0, #1
	str	r0, [r4, #12]
	ldr	r0, [r4, #4]
	ldr	r1, [r0]
	ldr	r3, [r1, #16]
	mov	r1, sp
	blx	r3
	cmp	r0, #0
	beq _a057BB4
	mov	r1, r0
	mov	r0, sp
	bl _a0137E4
	mov	r5, #3
	b _a057BB4
	ldr	r0, [r4, #16]
	mvn	r5, #0
	add	r0, r0, #1
	str	r0, [r4, #16]
	b _a057BB4
	add	sp, sp, #260	@ 0x104
	pop	{r4, r5, pc}

/* ---- f_057C5C @ 0x057C5C (16 B) ---- */
	.section .t057C5C,"ax",%progbits
	.global _f057C5C
_f057C5C:
	ldr	r1, [pc, #4]	@ 0x57c68
	str	r1, [r0]
	bx	lr
	ldrdcs	ip, [r2], #-160	@ 0xffffff60

/* ---- f_057C6C @ 0x057C6C (8 B) ---- */
	.section .t057C6C,"ax",%progbits
	.global _f057C6C
_f057C6C:
	add	r0, r0, #1104	@ 0x450
	b _a0631F8

/* ---- f_057C74 @ 0x057C74 (88 B) ---- */
	.section .t057C74,"ax",%progbits
	.global _f057C74
_f057C74:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	str	r1, [r0, #12]!
	add	r0, r0, #1024	@ 0x400
	add	r0, r0, #68	@ 0x44
	bl _a0631AC
	mov	r4, #0
	add	r0, r4, r4, lsl #4
	add	r6, r5, r0, lsl #3
	add	r0, r6, #16
	bl _a05786C
	uxth	r1, r4
	add	r2, r6, #16
	add	r0, r5, #1104	@ 0x450
	bl _a0631EC
	add	r4, r4, #1
	cmp	r4, #8
	blt _a057C90
	mov	r0, r5
	bl _a0618F4
	str	r0, [r5, #1144]	@ 0x478
	pop	{r4, r5, r6, pc}

/* ---- f_057CCC @ 0x057CCC (132 B) ---- */
	.section .t057CCC,"ax",%progbits
	.global _f057CCC
_f057CCC:
	mov	r1, #0
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	bx	lr
	sub	sp, sp, #8
	mov	r4, r0
	bl _a057CCC
	ldr	r0, [r4, #1144]	@ 0x478
	mvn	r2, #0
	mov	r1, sp
	bl _a051310
	ldr	r0, [r4, #4]
	add	r0, r0, #1
	str	r0, [r4, #4]
	ldr	r3, [r4, #12]
	ldr	r0, [sp]
	ldr	r1, [r3]
	ldrh	r2, [r0, #6]
	ldr	ip, [r1, #36]	@ 0x24
	add	r1, r0, #8
	mov	r0, r3
	blx	ip
	cmp	r0, #0
	bne _a057CE8
	ldr	r0, [r4, #8]
	add	r0, r0, #1
	str	r0, [r4, #8]
	mov	r0, #1
	bl _a04F7C0
	b _a057D04
	mov	r2, r1
	ldr	r1, [r0, #1144]	@ 0x478
	b _a061920

/* ---- f_057D50 @ 0x057D50 (4 B) ---- */
	.section .t057D50,"ax",%progbits
	.global _f057D50
_f057D50:
	ldr	r1, [pc, #16]	@ 0x57d68

/* ---- f_057D54 @ 0x057D54 (24 B) ---- */
	.section .t057D54,"ax",%progbits
	.global _f057D54
_f057D54:
	push	{r4, lr}
	str	r1, [r0], #1104	@ 0x450
	bl _a0617FC
	sub	r0, r0, #1104	@ 0x450
	pop	{r4, pc}
	ldrdcs	ip, [r2], #-172	@ 0xffffff54

/* ---- f_057D6C @ 0x057D6C (12 B) ---- */
	.section .t057D6C,"ax",%progbits
	.global _f057D6C
_f057D6C:
	str	r1, [r0, #16]
	strd	r2, [r0, #20]
	bx	lr

/* ---- f_057D78 @ 0x057D78 (16 B) ---- */
	.section .t057D78,"ax",%progbits
	.global _f057D78
_f057D78:
	mov	r1, #0
	str	r1, [r0, #28]
	str	r1, [r0, #32]
	bx	lr

/* ---- f_057D88 @ 0x057D88 (180 B) ---- */
	.section .t057D88,"ax",%progbits
	.global _f057D88
_f057D88:
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #268	@ 0x10c
	mov	r1, #256	@ 0x100
	add	r0, sp, #8
	/* 57D9C: blx	0x5419c */
	.word 0xFAFFF0FE
	mvn	r5, #0
	mov	r0, r4
	bl _a057D78
	str	r5, [sp]
	add	r3, sp, #4
	ldr	r0, [r4, #36]	@ 0x24
	mov	r2, #5
	movw	r1, #49153	@ 0xc001
	bl _a051864
	cmn	r0, #50	@ 0x32
	beq _a057E20
	cmp	r0, #0
	bne _a057E34
	ldr	r0, [sp, #4]
	tst	r0, #49152	@ 0xc000
	mvnne	r5, #0
	bne _a057DAC
	tst	r0, #1
	beq _a057DAC
	ldr	r0, [r4, #28]
	mov	r2, #256	@ 0x100
	add	r0, r0, #1
	str	r0, [r4, #28]
	ldr	r0, [r4, #16]
	ldr	r1, [r0]
	ldr	r3, [r1, #16]
	add	r1, sp, #8
	blx	r3
	mov	r1, r0
	add	r0, sp, #8
	bl _a0307F8
	b _a057DAC
	ldr	r0, [r4, #32]
	mvn	r5, #0
	add	r0, r0, #1
	str	r0, [r4, #32]
	b _a057DAC
	add	sp, sp, #268	@ 0x10c
	pop	{r4, r5, pc}

/* ---- f_057E3C @ 0x057E3C (16 B) ---- */
	.section .t057E3C,"ax",%progbits
	.global _f057E3C
_f057E3C:
	ldr	r1, [pc, #4]	@ 0x57e48
	str	r1, [r0]
	bx	lr
	subcs	ip, r2, r8, ror #21

/* ---- f_057E4C @ 0x057E4C (12 B) ---- */
	.section .t057E4C,"ax",%progbits
	.global _f057E4C
_f057E4C:
	movw	r1, #4380	@ 0x111c
	add	r0, r0, r1
	b _a063174

/* ---- f_057E58 @ 0x057E58 (96 B) ---- */
	.section .t057E58,"ax",%progbits
	.global _f057E58
_f057E58:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	str	r1, [r0, #24]
	movw	r0, #4380	@ 0x111c
	add	r0, r0, r6
	mov	r7, r0
	bl _a063128
	mov	r4, #0
	add	r0, r4, r4, lsl #4
	add	r5, r6, r0, lsl #3
	add	r0, r5, #28
	bl _a05786C
	uxth	r1, r4
	add	r2, r5, #28
	mov	r0, r7
	bl _a063168
	add	r4, r4, #1
	cmp	r4, #32
	blt _a057E78
	mov	r0, r6
	bl _a0618F4
	movw	r1, #4516	@ 0x11a4
	str	r0, [r1, r6]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_057EB8 @ 0x057EB8 (124 B) ---- */
	.section .t057EB8,"ax",%progbits
	.global _f057EB8
_f057EB8:
	mov	r1, #0
	str	r1, [r0, #16]
	str	r1, [r0, #20]
	bx	lr
	sub	sp, sp, #8
	mov	r4, r0
	bl _a057EB8
	add	r5, r4, #4096	@ 0x1000
	mvn	r2, #0
	mov	r1, sp
	ldr	r0, [r5, #420]	@ 0x1a4
	bl _a051310
	ldr	r0, [r4, #16]
	add	r0, r0, #1
	str	r0, [r4, #16]
	ldr	r3, [r4, #24]
	ldr	r0, [sp]
	ldr	r1, [r3]
	ldrh	r2, [r0, #6]
	ldr	ip, [r1, #36]	@ 0x24
	add	r1, r0, #8
	mov	r0, r3
	blx	ip
	cmp	r0, #0
	bne _a057ED8
	ldr	r0, [r4, #20]
	add	r0, r0, #1
	str	r0, [r4, #20]
	mov	r0, #1
	bl _a04F7C0
	b _a057EF4

/* ---- f_057F34 @ 0x057F34 (16 B) ---- */
	.section .t057F34,"ax",%progbits
	.global _f057F34
_f057F34:
	mov	r2, r1
	movw	r1, #4516	@ 0x11a4
	ldr	r1, [r1, r0]
	b _a061920

/* ---- f_057F44 @ 0x057F44 (4 B) ---- */
	.section .t057F44,"ax",%progbits
	.global _f057F44
_f057F44:
	ldr	r1, [pc, #24]	@ 0x57f64

/* ---- f_057F48 @ 0x057F48 (32 B) ---- */
	.section .t057F48,"ax",%progbits
	.global _f057F48
_f057F48:
	push	{r4, lr}
	movw	r4, #4380	@ 0x111c
	str	r1, [r0]
	add	r0, r0, r4
	bl _a0617F4
	sub	r0, r0, r4
	pop	{r4, pc}
	strdcs	ip, [r2], #-164	@ 0xffffff5c

/* ---- f_057F68 @ 0x057F68 (312 B) ---- */
	.section .t057F68,"ax",%progbits
	.global _f057F68
_f057F68:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r1, [pc, #280]	@ 0x58090
	mov	r0, #0
	bl _a04F174
	subs	r8, r0, #0
	ble _a05808C
	mov	r0, #0
	ldr	r1, [pc, #260]	@ 0x58094
	bl _a04F174
	subs	r7, r0, #0
	ble _a05808C
	mov	r0, #0
	ldr	r1, [pc, #244]	@ 0x58098
	bl _a04F174
	subs	r6, r0, #0
	ble _a05808C
	ldr	r1, [r4, #16]
	movw	r0, #33304	@ 0x8218
	add	r0, r0, r4
	mov	r5, r0
	bl _a057904
	mov	r1, r5
	add	r0, r4, #88	@ 0x58
	bl _a05EB88
	ldr	r0, [r4, #20]
	add	r3, r4, #88	@ 0x58
	mov	r2, r5
	str	r0, [r4, #76]	@ 0x4c
	add	r0, r4, #24
	ldr	r1, [r4, #16]
	bl _a05D898
	mov	r1, r5
	mov	r0, r8
	bl _a050700
	cmp	r0, #0
	bne _a05808C
	add	r1, r4, #88	@ 0x58
	mov	r0, r7
	bl _a050700
	cmp	r0, #0
	bne _a05808C
	add	r1, r4, #24
	mov	r0, r6
	bl _a050700
	cmp	r0, #0
	bne _a05808C
	mov	r0, #2
	str	r0, [sp]
	mov	r3, #0
	ldr	r0, [r4, #16]
	mov	r2, #8
	ldr	r1, [r0]
	ldr	ip, [r1, #4]
	ldr	r1, [pc, #84]	@ 0x5809c
	blx	ip
	mov	r0, #3
	bl _a015190
	cmp	r0, #0
	beq _a058080
	mov	r5, #29
	add	r4, r4, #32768	@ 0x8000
	bl _a015444
	mov	r0, #10
	bl _a04F7C0
	ldr	r0, [r4, #520]	@ 0x208
	cmp	r0, #0
	bne _a058080
	subs	r5, r5, #1
	bcs _a058060
	mvn	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b _a0514D4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	andscs	r4, r6, r4, lsr #9
	andscs	r4, r6, r8, lsl #9
	andscs	r4, r6, ip, ror #8
	andeq	ip, r1, r0, lsl #4

/* ---- f_0580A0 @ 0x0580A0 (4 B) ---- */
	.section .t0580A0,"ax",%progbits
	.global _f0580A0
_f0580A0:
	ldr	r1, [pc, #40]	@ 0x580d0

/* ---- f_0580A4 @ 0x0580A4 (48 B) ---- */
	.section .t0580A4,"ax",%progbits
	.global _f0580A4
_f0580A4:
	push	{r4, lr}
	str	r1, [r0], #24
	bl _a05DD38
	add	r0, r0, #64	@ 0x40
	bl _a05ED4C
	movw	r4, #33304	@ 0x8218
	sub	r0, r0, #88	@ 0x58
	add	r0, r0, r4
	bl _a057A1C
	sub	r0, r0, r4
	pop	{r4, pc}
	subcs	ip, r2, r0, lsl #22

/* ---- f_0580D4 @ 0x0580D4 (584 B) ---- */
	.section .t0580D4,"ax",%progbits
	.global _f0580D4
_f0580D4:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, #1
	mov	r4, r0
	mov	r3, #0
	str	r8, [sp]
	mov	r2, #8
	ldr	r0, [r0, #16]
	ldr	r1, [r0]
	ldr	ip, [r1, #4]
	mov	r1, #38400	@ 0x9600
	blx	ip
	ldr	r0, [pc, #496]	@ 0x582f8
	movw	r1, #48059	@ 0xbbbb
	ldr	r0, [r0]
	cmp	r0, r1
	bne _a05811C
	mvn	r0, #0
	bl _a0514D4
	ldr	r6, [pc, #472]	@ 0x582fc
	mov	r7, #2
	ldrb	r0, [r6, #1]
	cmp	r0, #1
	bne _a05813C
	mvn	r0, #0
	strb	r7, [r6, #1]
	bl _a0514D4
	mov	r5, #5
	ldr	r0, [pc, #440]	@ 0x58300
	mov	r2, #1
	ldr	r0, [r0]
	str	r0, [sp]
	ldr	r0, [r4, #16]
	ldr	r1, [r0]
	ldr	r3, [r1, #36]	@ 0x24
	mov	r1, sp
	blx	r3
	ldr	r0, [r4, #16]
	mov	r3, #100	@ 0x64
	mov	r2, #2
	ldr	r1, [r0]
	ldr	ip, [r1, #24]
	ldr	r1, [pc, #388]	@ 0x58304
	blx	ip
	cmn	r0, #1
	ldrb	r0, [r6, #1]
	subne	r5, r5, #1
	cmp	r0, #1
	bne _a0581A0
	mvn	r0, #0
	strb	r7, [r6, #1]
	bl _a0514D4
	cmp	r5, #0
	bne _a058140
	mov	r0, #0
	ldr	r1, [pc, #340]	@ 0x58308
	strb	r8, [r6]
	bl _a04F174
	subs	r8, r0, #0
	ble _a0582F4
	mov	r0, #0
	ldr	r1, [pc, #320]	@ 0x5830c
	bl _a04F174
	subs	r7, r0, #0
	ble _a0582F4
	mov	r0, #0
	ldr	r1, [pc, #304]	@ 0x58310
	bl _a04F174
	subs	r6, r0, #0
	ble _a0582F4
	ldr	r1, [r4, #16]
	movw	r0, #2360	@ 0x938
	add	r0, r0, r4
	mov	r5, r0
	bl _a057E58
	mov	r1, r5
	add	r0, r4, #80	@ 0x50
	bl _a05EAD4
	ldr	r0, [r4, #20]
	add	r3, r4, #80	@ 0x50
	mov	r2, r5
	str	r0, [r4, #60]	@ 0x3c
	add	r0, r4, #24
	ldr	r1, [r4, #16]
	bl _a057D6C
	mov	r1, r5
	mov	r0, r8
	bl _a050700
	cmp	r0, #0
	bne _a0582F4
	add	r1, r4, #80	@ 0x50
	mov	r0, r7
	bl _a050700
	cmp	r0, #0
	bne _a0582F4
	add	r1, r4, #24
	mov	r0, r6
	bl _a050700
	cmp	r0, #0
	bne _a0582F4
	mov	r0, #10
	bl _a04F7C0
	ldr	r0, [pc, #164]	@ 0x58314
	ldr	r4, [r0]
	mov	r0, r5
	bl _a057E4C
	mov	r6, #170	@ 0xaa
	mov	r7, #3
	strh	r6, [r0, #4]
	lsr	r1, r4, #8
	strh	r7, [r0, #6]
	strb	r4, [r0, #8]
	strb	r1, [r0, #9]
	lsr	r1, r4, #16
	strb	r1, [r0, #10]
	mov	r1, r0
	mov	r0, r5
	bl _a057F34
	mov	r0, #10
	bl _a04F7C0
	ldr	r0, [pc, #96]	@ 0x58318
	ldr	r4, [r0]
	mov	r0, r5
	bl _a057E4C
	strh	r6, [r0, #4]
	lsr	r1, r4, #8
	strh	r7, [r0, #6]
	strb	r4, [r0, #8]
	strb	r1, [r0, #9]
	lsr	r1, r4, #16
	strb	r1, [r0, #10]
	mov	r1, r0
	mov	r0, r5
	bl _a057F34
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	mvn	r0, #0
	b _a0514D4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	addscs	r6, r4, r4, lsl #22
	subcs	r0, r5, r4, lsr r0
	umaalcs	sp, r2, r4, r0
	subcs	r0, r5, r6, lsr r0
	andscs	r4, r6, r0, lsr #8
	andscs	r4, r6, r4, lsl #8
	andscs	r4, r6, r8, ror #7
	andscs	r4, r6, ip, lsr r4
	andscs	r4, r6, r0, asr #8

/* ---- f_05831C @ 0x05831C (4 B) ---- */
	.section .t05831C,"ax",%progbits
	.global _f05831C
_f05831C:
	ldr	r1, [pc, #40]	@ 0x5834c

/* ---- f_058320 @ 0x058320 (48 B) ---- */
	.section .t058320,"ax",%progbits
	.global _f058320
_f058320:
	push	{r4, lr}
	str	r1, [r0], #24
	bl _a057E3C
	add	r0, r0, #56	@ 0x38
	bl _a05EB58
	movw	r4, #2360	@ 0x938
	sub	r0, r0, #80	@ 0x50
	add	r0, r0, r4
	bl _a057F44
	sub	r0, r0, r4
	pop	{r4, pc}
	subcs	ip, r2, r4, lsl fp

/* ---- f_058350 @ 0x058350 (4 B) ---- */
	.section .t058350,"ax",%progbits
	.global _f058350
_f058350:
	ldr	r2, [pc, #72]	@ 0x583a0

/* ---- f_058354 @ 0x058354 (80 B) ---- */
	.section .t058354,"ax",%progbits
	.global _f058354
_f058354:
	push	{r4, r5, lr}
	mov	r5, r1
	sub	sp, sp, #12
	mov	r4, r0
	ldrd	r0, [r2]
	strd	r0, [sp]
	mov	r1, r5
	add	r0, sp, #1
	bl _a062388
	mov	r1, #6
	mov	r0, sp
	bl _a015308
	mov	r1, r5
	add	r0, r4, #34	@ 0x22
	bl _a062388
	ldrb	r0, [sp]
	strb	r0, [r4]
	add	sp, sp, #12
	pop	{r4, r5, pc}
	subcs	ip, r2, r0, asr lr

/* ---- f_0583A4 @ 0x0583A4 (108 B) ---- */
	.section .t0583A4,"ax",%progbits
	.global _f0583A4
_f0583A4:
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #40	@ 0x28
	mov	r4, r0
	mov	r1, #30
	mov	r5, sp
	add	r0, sp, #4
	/* 583C0: blx	0x5419c */
	.word 0xFAFFEF75
	ldr	r0, [pc, #64]	@ 0x5840c
	mov	r2, #33	@ 0x21
	mov	r1, r6
	ldr	r0, [r0]
	str	r0, [sp]
	add	r0, r5, #1
	bl _a05405C
	mov	r1, #34	@ 0x22
	mov	r0, sp
	bl _a015308
	mov	r2, #33	@ 0x21
	mov	r1, r6
	add	r0, r4, #1
	bl _a05405C
	ldrb	r0, [sp]
	strb	r0, [r4]
	add	sp, sp, #40	@ 0x28
	pop	{r4, r5, r6, pc}
	subcs	ip, r2, r8, asr lr

/* ---- f_058410 @ 0x058410 (140 B) ---- */
	.section .t058410,"ax",%progbits
	.global _f058410
_f058410:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	sub	sp, sp, #600	@ 0x258
	mov	r8, r0
	mov	r7, r3
	mov	r5, r2
	ldr	r4, [sp, #624]	@ 0x270
	mov	r1, #572	@ 0x23c
	add	r0, sp, #16
	/* 58434: blx	0x5419c */
	.word 0xFAFFEF58
	mov	r1, #0
	str	sp, [sp, #588]	@ 0x24c
	strh	r1, [sp, #8]
	add	r0, sp, #8
	strb	r1, [sp, #10]
	add	r3, sp, #588	@ 0x24c
	strb	r1, [sp, #12]
	mov	r2, #1
	strh	r5, [sp, #4]
	strh	r6, [sp]
	strb	r8, [sp, #11]
	str	r0, [sp, #592]	@ 0x250
	mov	r0, #0
	str	r1, [sp, #596]	@ 0x254
	mov	r1, #5
	strh	r7, [sp, #6]
	strh	r4, [sp, #2]
	bl _a032B14
	mov	r2, #1
	add	r3, sp, #588	@ 0x24c
	mov	r1, #5
	mov	r0, r2
	bl _a032B14
	add	sp, sp, #600	@ 0x258
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_05849C @ 0x05849C (116 B) ---- */
	.section .t05849C,"ax",%progbits
	.global _f05849C
_f05849C:
	push	{r4, lr}
	sub	sp, sp, #24
	bl _a058728
	mov	r4, #0
	bl _a032F48
	mov	r1, #1
	mov	r0, sp
	strh	r4, [sp, #12]
	strh	r4, [sp, #16]
	bl _a001FA8
	ldr	r0, [sp, #8]
	add	r3, sp, #16
	add	r2, sp, #12
	sxth	r1, r0
	ldr	r0, [sp, #4]
	sxth	r0, r0
	bl _a002CC4
	ldrb	r0, [sp]
	cmp	r0, #2
	cmpne	r0, #4
	beq _a058508
	cmp	r0, #5
	cmpne	r0, #6
	beq _a058508
	mvn	r0, #0
	bl _a0514D4
	b _a0584AC
	add	sp, sp, #24
	pop	{r4, pc}

/* ---- f_058510 @ 0x058510 (236 B) ---- */
	.section .t058510,"ax",%progbits
	.global _f058510
_f058510:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r0
	ldr	r0, [pc, #200]	@ 0x585e8
	sub	sp, sp, #12
	mov	r5, r1
	ldr	r0, [r0]
	bl _a031DAC
	mov	r6, #480	@ 0x1e0
	mov	r2, #0
	mov	r3, #800	@ 0x320
	mov	r1, r2
	str	r6, [sp]
	bl _a034A8C
	ldr	r4, [pc, #160]	@ 0x585ec
	ldr	r0, [r4]
	bl _a031DAC
	mov	r2, #0
	mov	r3, #800	@ 0x320
	mov	r1, r2
	str	r6, [sp]
	bl _a034A8C
	bl _a032F48
	ldr	r0, [r5, #8]
	cmp	r0, #2
	beq _a0585D4
	ldr	r0, [pc, #116]	@ 0x585f0
	ldr	r5, [r0]
	ldr	r0, [r4]
	bl _a031DAC
	mov	r2, #0
	mov	r7, r0
	mov	r3, #800	@ 0x320
	mov	r1, r2
	str	r6, [sp]
	bl _a034A8C
	ldr	r1, [pc, #80]	@ 0x585f4
	mov	r0, #12
	uxth	r3, r5
	strd	r0, [sp]
	lsr	r2, r5, #16
	ldr	r1, [pc, #64]	@ 0x585f8
	mov	r0, r7
	bl _a0354C0
	bl _a032F48
	ldr	r0, [r4]
	bl _a031DAC
	mvn	r0, #0
	bl _a0514D4
	b _a0585BC
	add	sp, sp, #12
	mov	r1, r5
	mov	r0, r7
	pop	{r4, r5, r6, r7, lr}
	b _a058744
	addcs	r4, r3, r8, lsr #24
	addcs	r4, r3, ip, lsr #24
	subcs	ip, r2, ip, asr lr
	addcs	r3, r0, r8, lsl fp
	strdcs	ip, [r2], #-182	@ 0xffffff4a

/* ---- f_0585FC @ 0x0585FC (300 B) ---- */
	.section .t0585FC,"ax",%progbits
	.global _f0585FC
_f0585FC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r2, #68	@ 0x44
	ldr	r1, [pc, #264]	@ 0x58714
	sub	sp, sp, #96	@ 0x60
	add	r0, sp, #12
	bl _a0541EC
	mov	r1, #1
	mov	r0, #191	@ 0xbf
	movw	r4, #261	@ 0x105
	add	ip, sp, #12
	str	r0, [sp, #4]
	mov	r2, r1
	mov	r3, #0
	mov	r0, r1
	str	ip, [sp, #8]
	str	r4, [sp]
	bl _a0261D8
	ldr	r0, [pc, #208]	@ 0x58718
	ldrh	r0, [r0, #8]
	add	r0, r0, r4
	uxth	r5, r0
	ldr	r0, [pc, #196]	@ 0x5871c
	ldrh	r0, [r0, #6]
	add	r0, r0, #191	@ 0xbf
	uxth	r4, r0
	ldr	r0, [pc, #184]	@ 0x58720
	ldrb	r1, [r0, #1]
	ldr	r0, [pc, #180]	@ 0x58724
	ldr	r0, [r0, r1, lsl #2]
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, r5
	add	r0, r0, r4
	uxth	r7, r1
	uxth	r6, r0
	bl _a058728
	mov	r8, #0
	mov	r1, #1
	add	r0, sp, #80	@ 0x50
	strh	r8, [sp]
	strh	r8, [sp, #4]
	bl _a001FA8
	ldr	r0, [sp, #88]	@ 0x58
	add	r3, sp, #4
	mov	r2, sp
	sxth	r1, r0
	ldr	r0, [sp, #84]	@ 0x54
	sxth	r0, r0
	bl _a002CC4
	ldrb	r0, [sp, #80]	@ 0x50
	cmp	r0, #2
	cmpne	r0, #4
	beq _a0586DC
	cmp	r0, #5
	cmpne	r0, #6
	bne _a0586FC
	ldrsh	r0, [sp]
	cmp	r0, r5
	cmpge	r7, r0
	ble _a0586FC
	ldrsh	r0, [sp, #4]
	cmp	r0, r4
	cmpge	r6, r0
	bgt _a05870C
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	b _a058690
	add	sp, sp, #96	@ 0x60
	pop	{r4, r5, r6, r7, r8, pc}
	subcs	ip, r2, r0, ror #28
	ldrhcs	sp, [r6], -r4
	eorcs	r6, r6, sl, lsr #20
	/* 58720: ldrdcs	r0, [r0], r4 */
	.word 0x208005D4
	addcs	r2, r0, ip, asr r6

/* ---- f_058728 @ 0x058728 (28 B) ---- */
	.section .t058728,"ax",%progbits
	.global _f058728
_f058728:
	push	{lr}		@ (str lr, [sp, #-4]!)
	mov	r1, #1
	sub	sp, sp, #12
	mov	r0, sp
	bl _a001FA8
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_058744 @ 0x058744 (1888 B) ---- */
	.section .t058744,"ax",%progbits
	.global _f058744
_f058744:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r0, [pc, #1780]	@ 0x58e48
	sub	sp, sp, #780	@ 0x30c
	str	r0, [sp, #728]	@ 0x2d8
	ldr	r0, [pc, #1772]	@ 0x58e4c
	ldr	r8, [r0]
	ldr	r0, [pc, #1768]	@ 0x58e50
	ldr	r9, [r0]
	ldr	r0, [pc, #1764]	@ 0x58e54
	ldr	r5, [r0]
	ldr	r0, [pc, #1760]	@ 0x58e58
	ldr	r6, [r0]
	ldr	r0, [pc, #1756]	@ 0x58e5c
	ldr	r7, [r0]
	ldr	r0, [pc, #1752]	@ 0x58e60
	ldr	r0, [r0]
	str	r0, [sp, #768]	@ 0x300
	ldr	r0, [pc, #1744]	@ 0x58e64
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	bl _a00CF20
	mov	r0, #480	@ 0x1e0
	mov	r2, #0
	str	r0, [sp]
	mov	r3, #800	@ 0x320
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r1, r2
	bl _a034A8C
	uxth	r0, r9
	uxth	r3, r8
	lsr	r1, r9, #16
	lsr	r2, r8, #16
	strd	r0, [sp]
	movw	r1, #12678	@ 0x3186
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a034B28
	uxth	r8, r5
	ldr	r3, [pc, #1664]	@ 0x58e68
	lsr	r5, r5, #16
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r1, r5
	mov	r2, r8
	bl _a034DA0
	ldr	r0, [pc, #1644]	@ 0x58e6c
	mov	fp, #12
	str	fp, [sp]
	mov	r3, r8
	ldr	r1, [sp, #728]	@ 0x2d8
	mov	r2, r5
	str	r0, [sp, #4]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	uxth	r0, r6
	ldr	r9, [pc, #1608]	@ 0x58e70
	mov	r8, #0
	ldr	sl, [pc, #1604]	@ 0x58e74
	lsr	r7, r7, #16
	lsr	r5, r6, #16
	str	r0, [sp, #764]	@ 0x2fc
	mla	r0, r7, r8, r5
	str	sl, [sp, #4]
	str	fp, [sp]
	ldr	r3, [sp, #764]	@ 0x2fc
	uxth	r2, r0
	add	r0, r9, r8, lsl #2
	ldr	r1, [r0, #8]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	add	r0, r8, #1
	and	r8, r0, #255	@ 0xff
	cmp	r8, #2
	bcc _a058838
	bl _a032F48
	bl _a059468
	str	r0, [sp, #732]	@ 0x2dc
	bl _a00806C
	bl _a00D4E8
	bl _a0040A4
	cmp	r0, #0
	bne _a0588E0
	ldr	r0, [pc, #1488]	@ 0x58e64
	ldr	r0, [r0]
	bl _a031DAC
	lsr	r8, r6, #16
	str	r0, [sp, #760]	@ 0x2f8
	rsb	r0, r8, #480	@ 0x1e0
	mov	r3, #800	@ 0x320
	mov	r2, #0
	mov	r1, r8
	uxth	r0, r0
	str	r0, [sp]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a034A8C
	uxth	r3, r6
	str	fp, [sp]
	mov	r2, r8
	str	sl, [sp, #4]
	ldr	r1, [r9, #8]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	bl _a032F48
	bl _a0040A4
	cmp	r0, #0
	bne _a058900
	mvn	r0, #0
	bl _a0514D4
	bl _a0040A4
	cmp	r0, #0
	beq _a0588EC
	ldr	r0, [sp, #732]	@ 0x2dc
	cmp	r0, #0
	beq _a058918
	ldr	r1, [sp, #728]	@ 0x2d8
	mov	r0, r4
	bl _a059518
	add	r0, r5, r7
	str	r0, [sp, #772]	@ 0x304
	rsb	r0, r5, #480	@ 0x1e0
	uxth	r8, r0
	ldr	r9, [pc, #1332]	@ 0x58e64
	ldr	r0, [r9]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	lsr	r0, r6, #16
	str	r0, [sp, #728]	@ 0x2d8
	rsb	r0, r0, #480	@ 0x1e0
	ldr	r1, [sp, #728]	@ 0x2d8
	mov	r3, #800	@ 0x320
	uxth	r0, r0
	mov	r2, #0
	str	r0, [sp]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a034A8C
	ldr	r0, [pc, #1296]	@ 0x58e78
	uxth	r3, r6
	str	sl, [sp, #4]
	str	fp, [sp]
	ldr	r1, [r0]
	ldr	r0, [sp, #760]	@ 0x2f8
	ldr	r2, [sp, #728]	@ 0x2d8
	bl _a0354C0
	bl _a032F48
	ldr	r0, [r9]
	bl _a031DAC
	add	r0, r4, #12
	bl _a00D2B0
	mov	r0, #1
	str	r0, [r4, #64]	@ 0x40
	mov	r1, r0
	str	r0, [r4, #136]	@ 0x88
	add	r0, r4, #12
	bl _a00D4F4
	mov	r0, #0
	str	r0, [r4, #64]	@ 0x40
	str	r0, [r4, #136]	@ 0x88
	bl _a032F48
	ldr	r0, [r9]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	bl _a0040A4
	cmp	r0, #0
	beq _a058B1C
	ldrb	r0, [r4, #12]
	cmp	r0, #1
	bne _a0589EC
	ldrb	r0, [r4, #84]	@ 0x54
	cmp	r0, #1
	beq _a058BC8
	str	r8, [sp]
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r3, #800	@ 0x320
	mov	r2, #0
	mov	r1, r5
	bl _a034A8C
	mov	r9, #0
	str	r9, [sp, #728]	@ 0x2d8
	str	r9, [sp, #732]	@ 0x2dc
	str	r9, [sp, #736]	@ 0x2e0
	str	r9, [sp, #740]	@ 0x2e4
	str	r9, [sp, #744]	@ 0x2e8
	str	r9, [sp, #748]	@ 0x2ec
	str	r9, [sp, #752]	@ 0x2f0
	str	r9, [sp, #756]	@ 0x2f4
	ldrb	r0, [r4, #12]
	cmp	r0, #1
	beq _a058CC4
	add	r2, r4, #33	@ 0x21
	ldr	r1, [pc, #1084]	@ 0x58e7c
	add	r0, sp, #728	@ 0x2d8
	/* 58A40: blx	0x538e4 */
	.word 0xFAFFEBA7
	str	fp, [sp]
	mov	r3, #157	@ 0x9d
	ldr	r1, [pc, #1068]	@ 0x58e80
	mov	r2, r5
	ldr	r0, [sp, #760]	@ 0x2f8
	str	sl, [sp, #4]
	bl _a035390
	str	fp, [sp]
	mov	r3, #420	@ 0x1a4
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r2, r5
	add	r1, sp, #728	@ 0x2d8
	str	sl, [sp, #4]
	bl _a035390
	str	r9, [sp, #728]	@ 0x2d8
	str	r9, [sp, #732]	@ 0x2dc
	str	r9, [sp, #736]	@ 0x2e0
	str	r9, [sp, #740]	@ 0x2e4
	str	r9, [sp, #744]	@ 0x2e8
	str	r9, [sp, #748]	@ 0x2ec
	str	r9, [sp, #752]	@ 0x2f0
	str	r9, [sp, #756]	@ 0x2f4
	ldrb	r0, [r4, #84]	@ 0x54
	cmp	r0, #1
	beq _a058CD4
	add	r2, r4, #105	@ 0x69
	ldr	r1, [pc, #968]	@ 0x58e7c
	add	r0, sp, #728	@ 0x2d8
	/* 58AB4: blx	0x538e4 */
	.word 0xFAFFEB8A
	ldr	r9, [sp, #772]	@ 0x304
	mov	r3, #157	@ 0x9d
	str	fp, [sp]
	ldr	r1, [pc, #952]	@ 0x58e84
	ldr	r0, [sp, #760]	@ 0x2f8
	uxth	r2, r9
	str	sl, [sp, #4]
	bl _a035390
	uxth	r2, r9
	str	fp, [sp]
	mov	r3, #420	@ 0x1a4
	ldr	r0, [sp, #760]	@ 0x2f8
	add	r1, sp, #728	@ 0x2d8
	str	sl, [sp, #4]
	bl _a035390
	add	r0, r7, r7, lsl #1
	str	sl, [sp, #4]
	add	r0, r0, r5
	str	fp, [sp]
	uxth	r3, r6
	uxth	r2, r0
	ldr	r0, [pc, #884]	@ 0x58e88
	ldr	r1, [r0]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	bl _a032F48
	ldr	r9, [pc, #828]	@ 0x58e64
	ldr	r0, [r9]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	bl _a004094
	cmp	r0, #0
	beq _a058B60
	mvn	r0, #0
	bl _a0514D4
	bl _a032F48
	ldr	r0, [r9]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	bl _a004094
	cmp	r0, #0
	bne _a058B3C
	str	r8, [sp]
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r3, #800	@ 0x320
	mov	r2, #0
	mov	r1, r5
	bl _a034A8C
	ldr	r0, [pc, #752]	@ 0x58e70
	mov	r2, r5
	uxth	r3, r6
	str	sl, [sp, #4]
	str	fp, [sp]
	ldr	r1, [r0, #8]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	bl _a032F48
	ldr	r0, [r9]
	bl _a031DAC
	bl _a0040A4
	cmp	r0, #0
	bne _a058928
	mvn	r0, #0
	bl _a0514D4
	bl _a0040A4
	cmp	r0, #0
	beq _a058BB0
	b _a058928
	mov	r0, #1
	mov	r3, #800	@ 0x320
	str	r0, [r4, #64]	@ 0x40
	mov	r2, #0
	str	r0, [r4, #136]	@ 0x88
	mov	r1, r5
	str	r8, [sp]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a034A8C
	uxth	r3, r6
	str	fp, [sp]
	mov	r2, r5
	ldr	r1, [pc, #652]	@ 0x58e8c
	ldr	r0, [sp, #760]	@ 0x2f8
	str	sl, [sp, #4]
	bl _a0354C0
	mov	r0, #0
	mov	r1, #12
	add	r9, r0, #1
	str	r1, [sp]
	str	sl, [sp, #4]
	mla	r1, r7, r9, r5
	ldr	r3, [sp, #764]	@ 0x2fc
	uxth	r2, r1
	ldr	r1, [pc, #608]	@ 0x58e90
	ldr	r1, [r1, r0, lsl #2]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	and	r0, r9, #255	@ 0xff
	cmp	r0, #2
	bcc _a058C0C
	bl _a032F48
	ldr	r9, [pc, #532]	@ 0x58e64
	ldr	r0, [r9]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	mov	fp, #255	@ 0xff
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #368	@ 0x170
	bl _a0541EC
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #8
	bl _a0541EC
	ldr	r0, [sp, #768]	@ 0x300
	lsr	r0, r0, #16
	str	r0, [sp, #728]	@ 0x2d8
	ldr	r0, [sp, #768]	@ 0x300
	uxth	r0, r0
	str	r0, [sp, #732]	@ 0x2dc
	add	r0, r4, #12
	bl _a00D7F8
	mov	r9, r0
	bl _a004094
	cmp	r0, #0
	beq _a058CE8
	subs	r0, fp, r9
	movne	r0, #1
	mov	fp, r9
	cmp	r0, #0
	beq _a058CF0
	b _a058D10
	ldr	r1, [pc, #456]	@ 0x58e94
	add	r0, sp, #728	@ 0x2d8
	/* 58CCC: blx	0x538e4 */
	.word 0xFAFFEB04
	b _a058A44
	ldr	r1, [pc, #444]	@ 0x58e98
	add	r2, r4, #144	@ 0x90
	add	r0, sp, #728	@ 0x2d8
	/* 58CE0: blx	0x538e4 */
	.word 0xFAFFEAFF
	b _a058AB8
	mov	r9, #2
	b _a058E18
	mov	r2, #360	@ 0x168
	add	r1, sp, #8
	add	r0, r4, #12
	/* 58CFC: blx	0x53f58 */
	.word 0xFAFFEC95
	cmp	r0, #0
	movne	r0, #1
	cmp	r0, #0
	beq _a058C94
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #8
	bl _a0541EC
	ldrb	r0, [r4, #12]
	cmp	r0, #4
	beq _a058D3C
	ldrb	r0, [r4, #84]	@ 0x54
	cmp	r0, #4
	beq _a058D5C
	b _a058E00
	ldr	r0, [r4, #68]	@ 0x44
	ldr	r1, [sp, #728]	@ 0x2d8
	ldr	r2, [sp, #732]	@ 0x2dc
	str	r0, [sp]
	uxth	r3, r0
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a02198C
	b _a058E00
	ldrb	r0, [sp, #440]	@ 0x1b8
	cmp	r0, #4
	beq _a058DE4
	str	r8, [sp]
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r3, #800	@ 0x320
	mov	r2, #0
	mov	r1, r5
	bl _a034A8C
	uxth	r3, r6
	mov	r0, #12
	ldr	sl, [pc, #228]	@ 0x58e74
	str	r0, [sp]
	mov	r2, r5
	ldr	r1, [pc, #256]	@ 0x58e9c
	ldr	r0, [sp, #760]	@ 0x2f8
	str	sl, [sp, #4]
	bl _a0354C0
	mov	r0, #0
	mov	r1, #12
	add	sl, r0, #1
	str	r1, [sp]
	ldr	r2, [pc, #184]	@ 0x58e74
	mla	r1, r7, sl, r5
	str	r2, [sp, #4]
	ldr	r3, [sp, #764]	@ 0x2fc
	uxth	r2, r1
	ldr	r1, [pc, #208]	@ 0x58ea0
	ldr	r1, [r1, r0, lsl #2]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	and	r0, sl, #255	@ 0xff
	cmp	r0, #2
	bcc _a058DA8
	ldr	r0, [r4, #140]	@ 0x8c
	ldr	r1, [sp, #728]	@ 0x2d8
	ldr	r2, [sp, #732]	@ 0x2dc
	str	r0, [sp]
	uxth	r3, r0
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a02198C
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #368	@ 0x170
	bl _a0541EC
	cmp	r9, #0
	beq _a058E30
	bl _a00D9C4
	cmp	r9, #1
	/* 58E20: blne	0x585fc */
	.word 0x1BFFFDF5
	bl _a014FB8
	add	sp, sp, #780	@ 0x30c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	bl _a032F48
	ldr	r0, [pc, #40]	@ 0x58e64
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	b _a058C94
	subcs	ip, r2, sl, lsl #24
	subcs	ip, r2, r4, lsr #29
	subcs	ip, r2, r8, lsr #29
	subcs	ip, r2, ip, lsr #29
	strhcs	ip, [r2], #-224	@ 0xffffff20
	strhcs	ip, [r2], #-228	@ 0xffffff1c
	strhcs	ip, [r2], #-232	@ 0xffffff18
	addcs	r4, r3, ip, lsr #24
	/* 58E68: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	umullcs	r3, r0, r8, ip
	/* 58E70: ldrdcs	r4, [r3], r8 */
	.word 0x20834BD8
	addcs	r3, r0, r8, lsl fp
	addcs	r4, r3, ip, lsr #23
	subcs	ip, r2, r1, lsr ip
	subcs	ip, r2, sp, lsr ip
	subcs	ip, r2, sl, asr ip
	/* 58E88: @ <UNDEFINED> instruction: 0x20834bb0 */
	.word 0x20834BB0
	subcs	ip, r2, r0, ror ip
	/* 58E90: @ <UNDEFINED> instruction: 0x20834bbc */
	.word 0x20834BBC
	subcs	ip, r2, sl, lsr #24
	subcs	ip, r2, r0, asr ip
	subcs	ip, r2, sp, ror ip
	addcs	r4, r3, r4, asr #23

/* ---- f_058EA4 @ 0x058EA4 (76 B) ---- */
	.section .t058EA4,"ax",%progbits
	.global _f058EA4
_f058EA4:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r0, r1
	bl _a034940
	strh	r0, [r4]
	add	r0, r5, #2
	bl _a034940
	strh	r0, [r4, #2]
	add	r0, r5, #4
	bl _a034940
	strh	r0, [r4, #4]
	add	r0, r5, #10
	bl _a034940
	strh	r0, [r4, #6]
	add	r0, r5, #8
	bl _a034940
	strh	r0, [r4, #8]
	pop	{r4, r5, r6, pc}

/* ---- f_058EF0 @ 0x058EF0 (1400 B) ---- */
	.section .t058EF0,"ax",%progbits
	.global _f058EF0
_f058EF0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	ldr	r8, [pc, #1332]	@ 0x59430
	mov	r4, r0
	sub	sp, sp, #764	@ 0x2fc
	ldr	r0, [r8]
	bl _a031DAC
	mov	r7, #174	@ 0xae
	str	r0, [sp, #760]	@ 0x2f8
	mov	r3, #800	@ 0x320
	mov	r2, #0
	movw	r1, #306	@ 0x132
	str	r7, [sp]
	bl _a034A8C
	ldr	fp, [pc, #1288]	@ 0x59434
	mov	r9, #0
	ldr	r5, [pc, #1284]	@ 0x59438
	movw	sl, #306	@ 0x132
	mov	r6, #15
	add	r2, sl, r9, lsl #5
	str	r6, [sp]
	mov	r3, #400	@ 0x190
	str	r5, [sp, #4]
	ldr	r1, [fp, r9, lsl #2]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	add	r0, r9, #1
	and	r9, r0, #255	@ 0xff
	cmp	r9, #4
	bcc _a058F38
	bl _a032F48
	bl _a05849C
	bl _a00806C
	bl _a00D4E8
	mov	sl, #1
	mov	r9, #0
	ldr	r0, [r8]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	mov	r3, #800	@ 0x320
	mov	r2, #0
	movw	r1, #306	@ 0x132
	str	r7, [sp]
	bl _a034A8C
	ldr	r0, [pc, #1176]	@ 0x5943c
	mov	r3, #400	@ 0x190
	str	r5, [sp, #4]
	movw	r2, #306	@ 0x132
	str	r6, [sp]
	ldr	r1, [r0]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	add	r0, r4, #12
	bl _a00D2B0
	str	sl, [r4, #64]	@ 0x40
	mov	r1, #1
	add	r0, r4, #12
	str	sl, [r4, #136]	@ 0x88
	bl _a00D4F4
	str	r9, [r4, #64]	@ 0x40
	str	r9, [r4, #136]	@ 0x88
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	bl _a0040A4
	cmp	r0, #0
	beq _a059140
	ldrb	r0, [r4, #12]
	cmp	r0, #1
	bne _a059020
	ldrb	r0, [r4, #84]	@ 0x54
	cmp	r0, #1
	beq _a0591E4
	str	r7, [sp]
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r3, #800	@ 0x320
	mov	r2, #0
	movw	r1, #306	@ 0x132
	bl _a034A8C
	str	r9, [sp, #728]	@ 0x2d8
	str	r9, [sp, #732]	@ 0x2dc
	str	r9, [sp, #736]	@ 0x2e0
	str	r9, [sp, #740]	@ 0x2e4
	str	r9, [sp, #744]	@ 0x2e8
	str	r9, [sp, #748]	@ 0x2ec
	str	r9, [sp, #752]	@ 0x2f0
	str	r9, [sp, #756]	@ 0x2f4
	ldrb	r0, [r4, #12]
	cmp	r0, #1
	beq _a0592B0
	add	r2, r4, #33	@ 0x21
	ldr	r1, [pc, #976]	@ 0x59440
	add	r0, sp, #728	@ 0x2d8
	/* 59070: blx	0x538e4 */
	.word 0xFAFFEA1B
	str	r6, [sp]
	mov	r3, #157	@ 0x9d
	ldr	r1, [pc, #960]	@ 0x59444
	movw	r2, #306	@ 0x132
	ldr	r0, [sp, #760]	@ 0x2f8
	str	r5, [sp, #4]
	bl _a035390
	str	r6, [sp]
	mov	r3, #420	@ 0x1a4
	ldr	r0, [sp, #760]	@ 0x2f8
	movw	r2, #306	@ 0x132
	add	r1, sp, #728	@ 0x2d8
	str	r5, [sp, #4]
	bl _a035390
	str	r9, [sp, #728]	@ 0x2d8
	str	r9, [sp, #732]	@ 0x2dc
	str	r9, [sp, #736]	@ 0x2e0
	str	r9, [sp, #740]	@ 0x2e4
	str	r9, [sp, #744]	@ 0x2e8
	str	r9, [sp, #748]	@ 0x2ec
	str	r9, [sp, #752]	@ 0x2f0
	str	r9, [sp, #756]	@ 0x2f4
	ldrb	r0, [r4, #84]	@ 0x54
	cmp	r0, #1
	beq _a0592C0
	add	r2, r4, #105	@ 0x69
	ldr	r1, [pc, #860]	@ 0x59440
	add	r0, sp, #728	@ 0x2d8
	/* 590E4: blx	0x538e4 */
	.word 0xFAFFE9FE
	str	r6, [sp]
	mov	r3, #157	@ 0x9d
	ldr	r1, [pc, #848]	@ 0x59448
	movw	r2, #338	@ 0x152
	ldr	r0, [sp, #760]	@ 0x2f8
	str	r5, [sp, #4]
	bl _a035390
	str	r6, [sp]
	mov	r3, #420	@ 0x1a4
	ldr	r0, [sp, #760]	@ 0x2f8
	movw	r2, #338	@ 0x152
	add	r1, sp, #728	@ 0x2d8
	str	r5, [sp, #4]
	bl _a035390
	ldr	r0, [pc, #804]	@ 0x5944c
	mov	r3, #400	@ 0x190
	str	r5, [sp, #4]
	movw	r2, #402	@ 0x192
	str	r6, [sp]
	ldr	r1, [r0]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	bl _a004094
	cmp	r0, #0
	beq _a059180
	mvn	r0, #0
	bl _a0514D4
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	bl _a004094
	cmp	r0, #0
	bne _a05915C
	str	r7, [sp]
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r3, #800	@ 0x320
	mov	r2, #0
	movw	r1, #306	@ 0x132
	bl _a034A8C
	str	r6, [sp]
	mov	r3, #400	@ 0x190
	str	r5, [sp, #4]
	movw	r2, #306	@ 0x132
	ldr	r1, [fp, #8]
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	bl _a0040A4
	cmp	r0, #0
	bne _a058F7C
	mvn	r0, #0
	bl _a0514D4
	bl _a0040A4
	cmp	r0, #0
	beq _a0591CC
	b _a058F7C
	str	sl, [r4, #64]	@ 0x40
	mov	r3, #800	@ 0x320
	str	sl, [r4, #136]	@ 0x88
	mov	r2, #0
	str	r7, [sp]
	movw	r1, #306	@ 0x132
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a034A8C
	str	r6, [sp]
	mov	r3, #400	@ 0x190
	ldr	r1, [pc, #572]	@ 0x59450
	movw	r2, #306	@ 0x132
	ldr	r0, [sp, #760]	@ 0x2f8
	str	r5, [sp, #4]
	bl _a0354C0
	ldr	fp, [pc, #556]	@ 0x59454
	mov	r9, #0
	movw	sl, #338	@ 0x152
	str	r6, [sp]
	str	r5, [sp, #4]
	add	r2, sl, r9, lsl #5
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r3, #400	@ 0x190
	ldr	r1, [fp, r9, lsl #2]
	bl _a0354C0
	add	r0, r9, #1
	and	r9, r0, #255	@ 0xff
	cmp	r9, #2
	bcc _a05922C
	mov	r9, #255	@ 0xff
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #368	@ 0x170
	bl _a0541EC
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #8
	bl _a0541EC
	ldr	fp, [pc, #468]	@ 0x59458
	add	r0, r4, #12
	bl _a00D7F8
	mov	r8, r0
	bl _a004094
	cmp	r0, #0
	beq _a0592D4
	subs	r0, r9, r8
	movne	r0, #1
	mov	r9, r8
	cmp	r0, #0
	beq _a0592DC
	b _a0592FC
	ldr	r1, [pc, #420]	@ 0x5945c
	add	r0, sp, #728	@ 0x2d8
	/* 592B8: blx	0x538e4 */
	.word 0xFAFFE989
	b _a059074
	ldr	r1, [pc, #408]	@ 0x59460
	add	r2, r4, #144	@ 0x90
	add	r0, sp, #728	@ 0x2d8
	/* 592CC: blx	0x538e4 */
	.word 0xFAFFE984
	b _a0590E8
	mov	r8, #2
	b _a059400
	mov	r2, #360	@ 0x168
	add	r1, sp, #8
	add	r0, r4, #12
	/* 592E8: blx	0x53f58 */
	.word 0xFAFFEB1A
	cmp	r0, #0
	movne	r0, #1
	cmp	r0, #0
	beq _a059280
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #8
	bl _a0541EC
	ldrb	r0, [r4, #12]
	cmp	r0, #4
	beq _a059328
	ldrb	r0, [r4, #84]	@ 0x54
	cmp	r0, #4
	beq _a059348
	b _a0593E8
	ldr	r0, [r4, #68]	@ 0x44
	movw	r2, #297	@ 0x129
	movw	r1, #421	@ 0x1a5
	str	r0, [sp]
	uxth	r3, r0
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a02198C
	b _a0593E8
	ldrb	r0, [sp, #440]	@ 0x1b8
	cmp	r0, #4
	beq _a0593BC
	mov	r0, #174	@ 0xae
	str	r0, [sp]
	mov	r3, #800	@ 0x320
	ldr	r0, [sp, #760]	@ 0x2f8
	mov	r2, #0
	movw	r1, #306	@ 0x132
	bl _a034A8C
	str	r6, [sp]
	mov	r3, #400	@ 0x190
	ldr	r1, [pc, #228]	@ 0x59464
	movw	r2, #306	@ 0x132
	ldr	r0, [sp, #760]	@ 0x2f8
	str	r5, [sp, #4]
	bl _a0354C0
	mov	r7, #0
	str	r6, [sp]
	str	r5, [sp, #4]
	mov	r3, #400	@ 0x190
	ldr	r1, [fp, r7, lsl #2]
	add	r2, sl, r7, lsl #5
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a0354C0
	add	r0, r7, #1
	and	r7, r0, #255	@ 0xff
	cmp	r7, #2
	bcc _a059390
	ldr	r0, [r4, #140]	@ 0x8c
	movw	r2, #297	@ 0x129
	movw	r1, #421	@ 0x1a5
	str	r0, [sp]
	uxth	r3, r0
	ldr	r0, [sp, #760]	@ 0x2f8
	bl _a02198C
	bl _a032F48
	ldr	r0, [pc, #76]	@ 0x59430
	ldr	r0, [r0]
	bl _a031DAC
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #368	@ 0x170
	bl _a0541EC
	cmp	r8, #0
	beq _a059418
	bl _a00D9C4
	cmp	r8, #1
	/* 59408: blne	0x585fc */
	.word 0x1BFFFC7B
	bl _a014FB8
	add	sp, sp, #764	@ 0x2fc
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	bl _a032F48
	ldr	r0, [pc, #12]	@ 0x59430
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #760]	@ 0x2f8
	b _a059280
	addcs	r4, r3, ip, lsr #24
	/* 59434: ldrdcs	r4, [r3], r8 */
	.word 0x20834BD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, lsr #23
	umaalcs	ip, r2, r1, ip
	umaalcs	ip, r2, sp, ip
	strhcs	ip, [r2], #-202	@ 0xffffff36
	/* 5944C: @ <UNDEFINED> instruction: 0x20834bb0 */
	.word 0x20834BB0
	ldrdcs	ip, [r2], #-192	@ 0xffffff40
	/* 59454: @ <UNDEFINED> instruction: 0x20834bbc */
	.word 0x20834BBC
	addcs	r4, r3, r4, asr #23
	subcs	ip, r2, sl, lsl #25
	strhcs	ip, [r2], #-192	@ 0xffffff40
	ldrdcs	ip, [r2], #-205	@ 0xffffff33

/* ---- f_059468 @ 0x059468 (176 B) ---- */
	.section .t059468,"ax",%progbits
	.global _f059468
_f059468:
	push	{r4, r5, r6, lr}
	mov	r6, #0
	sub	sp, sp, #24
	bl _a058728
	ldr	r5, [pc, #144]	@ 0x59510
	mov	r4, #0
	ldr	r0, [pc, #140]	@ 0x59514
	mov	r1, r6
	ldrsb	r2, [r5, #1]
	bl _a0632B4
	cmp	r0, #5
	mov	r6, r0
	bcc _a0594A8
	add	sp, sp, #24
	mov	r0, #1
	pop	{r4, r5, r6, pc}
	bl _a032F48
	mov	r1, #1
	mov	r0, sp
	strh	r4, [sp, #12]
	strh	r4, [sp, #16]
	bl _a001FA8
	ldr	r0, [sp, #8]
	add	r3, sp, #16
	add	r2, sp, #12
	sxth	r1, r0
	ldr	r0, [sp, #4]
	sxth	r0, r0
	bl _a002CC4
	ldrb	r0, [sp]
	cmp	r0, #2
	cmpne	r0, #4
	beq _a059504
	cmp	r0, #5
	cmpne	r0, #6
	beq _a059504
	mvn	r0, #0
	bl _a0514D4
	b _a059480
	add	sp, sp, #24
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	addscs	r4, r4, r4, lsr #24
	addcs	r5, r3, r8, lsr #4

/* ---- f_059518 @ 0x059518 (564 B) ---- */
	.section .t059518,"ax",%progbits
	.global _f059518
_f059518:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r6, [pc, #528]	@ 0x59738
	sub	sp, sp, #588	@ 0x24c
	ldr	r0, [r6]
	bl _a031DAC
	ldr	r8, [pc, #516]	@ 0x5973c
	mov	r5, r0
	ldr	fp, [pc, #512]	@ 0x59740
	mov	r7, #70	@ 0x46
	mov	r9, #12
	movw	sl, #454	@ 0x1c6
	mov	r0, #480	@ 0x1e0
	mov	r2, #0
	str	r0, [sp]
	mov	r3, #800	@ 0x320
	mov	r1, r2
	mov	r0, r5
	bl _a034A8C
	ldr	r2, [sp, #592]	@ 0x250
	mov	r1, #0
	mov	r0, r4
	bl _a059770
	bl _a032F48
	ldr	r0, [r6]
	bl _a031DAC
	ldr	r0, [pc, #444]	@ 0x59744
	ldr	r5, [r0]
	ldrb	r0, [r4, #372]	@ 0x174
	cmp	r0, #195	@ 0xc3
	bne _a0596C0
	mov	r1, #572	@ 0x23c
	add	r0, sp, #8
	/* 5959C: blx	0x5419c */
	.word 0xFAFFEAFE
	mov	r0, #67	@ 0x43
	strb	r0, [sp, #8]
	ldrb	r0, [r4, #374]	@ 0x176
	cmp	r0, #0
	bne _a059654
	ldrb	r0, [r4, #375]	@ 0x177
	cmp	r0, #0
	beq _a059654
	mov	r0, #10
	strb	r0, [sp, #13]
	add	r1, sp, #8
	ldrb	r0, [r4, #375]	@ 0x177
	strb	r0, [sp, #12]
	ldr	r2, [sp, #592]	@ 0x250
	strb	r0, [sp, #11]
	mov	r0, r4
	bl _a05A31C
	movw	r0, #430	@ 0x1ae
	mov	r1, #50	@ 0x32
	str	r0, [sp]
	mov	r3, #35	@ 0x23
	mov	r2, #117	@ 0x75
	mov	r0, r1
	bl _a058410
	ldr	r0, [r6]
	bl _a031DAC
	mov	r3, #380	@ 0x17c
	mov	r2, #420	@ 0x1a4
	movw	r1, #410	@ 0x19a
	str	r7, [sp]
	bl _a034AD4
	bl _a032F48
	bl _a059B80
	cmp	r0, #0
	beq _a0596C0
	mov	r0, #5
	bl _a032D2C
	ldr	r2, [sp, #592]	@ 0x250
	mov	r1, #0
	mov	r0, r4
	bl _a05A020
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	b _a059644
	ldr	r0, [r6]
	bl _a031DAC
	str	r0, [sp, #580]	@ 0x244
	mov	r3, #800	@ 0x320
	mov	r2, #0
	movw	r1, #410	@ 0x19a
	str	r7, [sp]
	bl _a034AD4
	ldr	r0, [pc, #204]	@ 0x59748
	mov	r3, #400	@ 0x190
	str	r8, [sp, #4]
	movw	r2, #423	@ 0x1a7
	str	r9, [sp]
	ldr	r1, [r0]
	ldr	r0, [sp, #580]	@ 0x244
	bl _a0354C0
	bl _a004094
	cmp	r0, #0
	beq _a0596C0
	mvn	r0, #0
	bl _a0514D4
	bl _a032F48
	ldr	r0, [r6]
	bl _a031DAC
	bl _a004094
	cmp	r0, #0
	bne _a0596A0
	ldr	r0, [r6]
	bl _a031DAC
	str	r0, [sp, #580]	@ 0x244
	mov	r3, #800	@ 0x320
	mov	r2, #0
	mov	r1, #26
	str	sl, [sp]
	bl _a034AD4
	uxth	r3, r5
	str	r9, [sp]
	lsr	r2, r5, #16
	str	r8, [sp, #4]
	ldr	r1, [fp, #8]
	ldr	r0, [sp, #580]	@ 0x244
	bl _a0354C0
	mov	r0, #5
	bl _a032D2C
	bl _a032F48
	ldr	r0, [r6]
	bl _a031DAC
	mov	r5, r0
	bl _a0040A4
	cmp	r0, #0
	bne _a059548
	mvn	r0, #0
	bl _a0514D4
	bl _a0040A4
	cmp	r0, #0
	beq _a059720
	b _a059548
	addcs	r4, r3, ip, lsr #24
	addcs	r3, r0, r8, lsl fp
	/* 59740: ldrdcs	r4, [r3], r8 */
	.word 0x20834BD8
	strhcs	ip, [r2], #-236	@ 0xffffff14
	/* 59748: @ <UNDEFINED> instruction: 0x20834bb0 */
	.word 0x20834BB0

/* ---- f_05974C @ 0x05974C (36 B) ---- */
	.section .t05974C,"ax",%progbits
	.global _f05974C
_f05974C:
	push	{r4, lr}
	bl _a002184
	bl _a0021FC
	mov	r2, #0
	mov	r1, #255	@ 0xff
	mov	r0, r2
	bl _a02146C
	pop	{r4, lr}
	b _a058728

/* ---- f_059770 @ 0x059770 (1040 B) ---- */
	.section .t059770,"ax",%progbits
	.global _f059770
_f059770:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	ldr	r6, [pc, #952]	@ 0x59b34
	mov	r4, r0
	sub	sp, sp, #84	@ 0x54
	mov	r5, r2
	ldr	r0, [r6]
	bl _a031DAC
	mov	r7, r0
	bl _a00806C
	bl _a00D4E8
	mov	r0, #480	@ 0x1e0
	mov	r2, #0
	str	r0, [sp]
	mov	r3, #800	@ 0x320
	mov	r1, r2
	mov	r0, r7
	bl _a034A8C
	mov	r1, #24
	movw	r0, #794	@ 0x31a
	mov	r3, #2
	strd	r0, [sp]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r7
	bl _a034B28
	ldr	r3, [pc, #860]	@ 0x59b38
	mov	r2, #400	@ 0x190
	mov	r1, #4
	mov	r0, r7
	bl _a034DA0
	ldr	r0, [pc, #844]	@ 0x59b3c
	cmp	r5, #0
	mov	r9, #15
	movne	r1, r5
	str	r9, [sp]
	mov	r3, #400	@ 0x190
	str	r0, [sp, #4]
	mov	r2, #4
	ldreq	r0, [pc, #816]	@ 0x59b40
	ldreq	r1, [r0, #8]
	mov	r0, r7
	bl _a0354C0
	bl _a032F48
	ldr	r0, [pc, #784]	@ 0x59b34
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #44]	@ 0x2c
	bl _a0040A4
	cmp	r0, #0
	mov	fp, #0
	beq _a059958
	add	r0, r4, #12
	bl _a00D2B0
	ldr	r8, [pc, #760]	@ 0x59b44
	mov	r5, #0
	mov	sl, #65	@ 0x41
	mov	r3, #196	@ 0xc4
	add	r7, r5, r5, lsl #4
	str	r9, [sp]
	str	r8, [sp, #4]
	add	r0, sl, r7, lsl #2
	uxth	r2, r0
	add	r0, r5, r5, lsl #3
	add	r6, r4, r0, lsl #3
	ldr	r0, [sp, #44]	@ 0x2c
	add	r1, r6, #13
	bl _a0352A4
	mov	r0, r7
	mov	r7, #67	@ 0x43
	str	r8, [sp, #4]
	add	r1, r6, #33	@ 0x21
	add	r0, r7, r0, lsl #2
	mov	r3, #476	@ 0x1dc
	str	r9, [sp]
	uxth	r2, r0
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a0352A4
	add	r5, r5, #1
	cmp	r5, #4
	ble _a059850
	bl _a032F48
	ldr	r6, [pc, #632]	@ 0x59b34
	ldr	r0, [r6]
	bl _a031DAC
	mov	r0, #1
	bl _a025CF4
	mov	r1, #0
	add	r0, r4, #12
	bl _a00D4F4
	mov	r5, r0
	bl _a032F48
	ldr	r0, [r6]
	bl _a031DAC
	str	r0, [sp, #44]	@ 0x2c
	bl _a032ADC
	mov	r0, #0
	bl _a025CF4
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	bl _a004094
	cmp	r0, #0
	beq _a0599A0
	cmp	r5, #1
	cmpne	r5, #3
	beq _a0599C0
	str	fp, [sp, #8]
	mov	r0, #71	@ 0x47
	str	fp, [sp, #28]
	strb	r0, [sp, #8]
	cmp	r5, #0
	str	fp, [sp, #12]
	mov	r6, #1
	str	fp, [sp, #16]
	moveq	r0, #0
	str	fp, [sp, #20]
	strb	r5, [sp, #9]
	str	fp, [sp, #24]
	str	fp, [sp, #32]
	str	fp, [sp, #36]	@ 0x24
	str	fp, [sp, #40]	@ 0x28
	beq _a059A04
	b _a059A50
	str	fp, [sp, #44]	@ 0x2c
	mov	r0, #71	@ 0x47
	str	fp, [sp, #64]	@ 0x40
	add	r1, sp, #44	@ 0x2c
	strb	r0, [sp, #44]	@ 0x2c
	mov	r0, #4
	strb	r0, [sp, #45]	@ 0x2d
	add	r0, r4, #372	@ 0x174
	str	fp, [sp, #48]	@ 0x30
	str	fp, [sp, #52]	@ 0x34
	str	fp, [sp, #56]	@ 0x38
	str	fp, [sp, #60]	@ 0x3c
	str	fp, [sp, #68]	@ 0x44
	str	fp, [sp, #72]	@ 0x48
	str	fp, [sp, #76]	@ 0x4c
	bl _a0583A4
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	str	fp, [sp]
	mov	r1, sp
	strb	fp, [sp]
	add	r0, r4, #372	@ 0x174
	str	fp, [sp, #4]
	bl _a058350
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	str	fp, [sp, #44]	@ 0x2c
	mov	r0, #71	@ 0x47
	str	fp, [sp, #64]	@ 0x40
	add	r1, sp, #44	@ 0x2c
	strb	r0, [sp, #44]	@ 0x2c
	add	r0, r4, #372	@ 0x174
	str	fp, [sp, #48]	@ 0x30
	str	fp, [sp, #52]	@ 0x34
	str	fp, [sp, #56]	@ 0x38
	strb	r5, [sp, #45]	@ 0x2d
	str	fp, [sp, #60]	@ 0x3c
	str	fp, [sp, #68]	@ 0x44
	str	fp, [sp, #72]	@ 0x48
	str	fp, [sp, #76]	@ 0x4c
	bl _a0583A4
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r1, r0, r0, lsl #3
	add	r1, r4, r1, lsl #3
	ldrb	r2, [r1, #12]
	cmp	r2, #1
	bne _a059A28
	rsb	r3, r0, #7
	ldrb	r2, [sp, #10]
	orr	r2, r2, r6, lsl r3
	strb	r2, [sp, #10]
	ldrb	r1, [r1, #12]
	cmp	r1, #3
	bne _a059A44
	rsb	r2, r0, #7
	ldrb	r1, [sp, #12]
	orr	r1, r1, r6, lsl r2
	strb	r1, [sp, #12]
	add	r0, r0, #1
	cmp	r0, #4
	ble _a059A04
	mov	r5, #0
	ldr	r1, [pc, #236]	@ 0x59b48
	add	r0, r4, r5, lsl #1
	ldrh	r2, [r0]
	mov	r0, sp
	/* 59A64: blx	0x538e4 */
	.word 0xFAFFE79E
	add	r0, r5, r5, lsl #3
	mov	r1, sp
	add	r0, r4, r0, lsl #3
	add	r0, r0, #53	@ 0x35
	bl _a04D44C
	cmp	r0, #0
	ble _a059A94
	rsb	r1, r5, #7
	ldrb	r0, [sp, #11]
	orr	r0, r0, r6, lsl r1
	strb	r0, [sp, #11]
	add	r5, r5, #1
	cmp	r5, #4
	ble _a059A54
	add	r1, sp, #8
	add	r0, r4, #372	@ 0x174
	bl _a0583A4
	mov	r5, #0
	mov	r1, #26
	mov	r0, #800	@ 0x320
	mov	r3, #604	@ 0x25c
	add	fp, r5, r5, lsl #4
	strd	r0, [sp]
	ldr	r0, [sp, #44]	@ 0x2c
	movw	r1, #2081	@ 0x821
	add	r6, sl, fp, lsl #2
	uxth	r2, r6
	bl _a034B28
	uxth	r2, r6
	add	r0, r5, r5, lsl #3
	str	r8, [sp, #4]
	mov	r3, #196	@ 0xc4
	str	r9, [sp]
	add	r6, r4, r0, lsl #3
	ldr	r0, [sp, #44]	@ 0x2c
	add	r1, r6, #13
	bl _a0352A4
	add	r0, r7, fp, lsl #2
	str	r8, [sp, #4]
	add	r1, r6, #33	@ 0x21
	mov	r3, #476	@ 0x1dc
	uxth	r2, r0
	ldr	r0, [sp, #44]	@ 0x2c
	str	r9, [sp]
	bl _a0352A4
	add	r5, r5, #1
	cmp	r5, #4
	ble _a059AB0
	bl _a05974C
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r4, r3, ip, lsr #24
	/* 59B38: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr ip
	addcs	r4, r3, ip, lsr #23
	addcs	r0, r0, r4, lsr #21
	subcs	ip, r2, sl, ror #25
	ldrb	r2, [r1, #2]
	cmp	r2, #1
	beq _a059B70
	cmp	r2, #2
	beq _a059B78
	cmp	r2, #3
	bne _a059B7C
	mov	r2, #0
	b _a05A020
	mov	r2, #0
	b _a05A31C
	b _a05A600
	bx	lr

/* ---- f_059B80 @ 0x059B80 (204 B) ---- */
	.section .t059B80,"ax",%progbits
	.global _f059B80
_f059B80:
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #24
	bl _a058728
	ldr	r0, [pc, #180]	@ 0x59c48
	movw	r4, #410	@ 0x19a
	mov	r7, #250	@ 0xfa
	mov	r8, #0
	ldrh	r1, [r0]
	ldrh	r0, [r0, #2]
	add	r1, r1, #250	@ 0xfa
	add	r0, r0, r4
	uxth	r6, r1
	uxth	r5, r0
	bl _a0040A4
	cmp	r0, #0
	beq _a059C34
	bl _a032F48
	mov	r1, #1
	add	r0, sp, #8
	strh	r8, [sp]
	strh	r8, [sp, #4]
	bl _a001FA8
	ldr	r0, [sp, #16]
	add	r3, sp, #4
	mov	r2, sp
	sxth	r1, r0
	ldr	r0, [sp, #12]
	sxth	r0, r0
	bl _a002CC4
	ldrb	r0, [sp, #8]
	cmp	r0, #2
	cmpne	r0, #4
	beq _a059C10
	cmp	r0, #5
	cmpne	r0, #6
	bne _a059C3C
	ldrsh	r0, [sp]
	cmp	r0, r7
	cmpge	r6, r0
	ble _a059C3C
	ldrsh	r0, [sp, #4]
	cmp	r0, r4
	cmpge	r5, r0
	ble _a059C3C
	mov	r0, #1
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, pc}
	mvn	r0, #0
	bl _a0514D4
	b _a059BB4
	/* 59C48: strhtcs	r9, [r5], -ip */
	.word 0x202596BC

/* ---- f_059C4C @ 0x059C4C (980 B) ---- */
	.section .t059C4C,"ax",%progbits
	.global _f059C4C
_f059C4C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	ldr	r8, [pc, #936]	@ 0x5a000
	mov	r4, r0
	sub	sp, sp, #788	@ 0x314
	ldr	r0, [r8]
	bl _a031DAC
	mov	r7, #174	@ 0xae
	str	r0, [sp, #780]	@ 0x30c
	mov	r3, #800	@ 0x320
	mov	r2, #0
	movw	r1, #306	@ 0x132
	str	r7, [sp]
	bl _a034A8C
	ldr	r9, [pc, #892]	@ 0x5a004
	mov	fp, #0
	ldr	r5, [pc, #888]	@ 0x5a008
	movw	sl, #306	@ 0x132
	mov	r6, #15
	add	r2, sl, fp, lsl #5
	str	r6, [sp]
	mov	r3, #400	@ 0x190
	str	r5, [sp, #4]
	ldr	r1, [r9, fp, lsl #2]
	ldr	r0, [sp, #780]	@ 0x30c
	bl _a0354C0
	add	r0, fp, #1
	and	fp, r0, #255	@ 0xff
	cmp	fp, #3
	bcc _a059C94
	bl _a032F48
	bl _a05849C
	bl _a00806C
	bl _a00D4E8
	mov	fp, #1
	ldr	r0, [r8]
	bl _a031DAC
	mov	r9, r0
	mov	r3, #800	@ 0x320
	mov	r2, #0
	movw	r1, #306	@ 0x132
	str	r7, [sp]
	bl _a034A8C
	ldr	r0, [pc, #784]	@ 0x5a00c
	mov	r3, #400	@ 0x190
	str	r5, [sp, #4]
	movw	r2, #306	@ 0x132
	str	r6, [sp]
	ldr	r1, [r0]
	mov	r0, r9
	bl _a0354C0
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	str	r0, [sp, #780]	@ 0x30c
	add	r0, r4, #12
	bl _a00D2B0
	mov	r1, #1
	add	r0, r4, #12
	str	fp, [r4, #64]	@ 0x40
	bl _a00D4F4
	mov	r9, #0
	str	r9, [r4, #64]	@ 0x40
	bl _a0040A4
	cmp	r0, #0
	beq _a059E00
	ldrb	r0, [r4, #12]
	cmp	r0, #1
	beq _a059E98
	str	r7, [sp]
	ldr	r0, [sp, #780]	@ 0x30c
	mov	r3, #800	@ 0x320
	mov	r2, #0
	movw	r1, #306	@ 0x132
	bl _a034A8C
	str	r9, [sp, #728]	@ 0x2d8
	str	r9, [sp, #732]	@ 0x2dc
	str	r9, [sp, #736]	@ 0x2e0
	str	r9, [sp, #740]	@ 0x2e4
	str	r9, [sp, #744]	@ 0x2e8
	str	r9, [sp, #748]	@ 0x2ec
	str	r9, [sp, #752]	@ 0x2f0
	str	r9, [sp, #756]	@ 0x2f4
	str	r9, [sp, #760]	@ 0x2f8
	str	r9, [sp, #764]	@ 0x2fc
	str	r9, [sp, #768]	@ 0x300
	str	r9, [sp, #772]	@ 0x304
	str	r9, [sp, #776]	@ 0x308
	ldrb	r0, [r4, #12]
	cmp	r0, #1
	beq _a059F4C
	add	r2, r4, #33	@ 0x21
	ldr	r1, [pc, #592]	@ 0x5a010
	add	r0, sp, #728	@ 0x2d8
	/* 59DC0: blx	0x538e4 */
	.word 0xFAFFE6C7
	str	r6, [sp]
	mov	r3, #400	@ 0x190
	ldr	r0, [sp, #780]	@ 0x30c
	movw	r2, #306	@ 0x132
	add	r1, sp, #728	@ 0x2d8
	str	r5, [sp, #4]
	bl _a0354C0
	ldr	r0, [pc, #556]	@ 0x5a014
	mov	r3, #400	@ 0x190
	str	r5, [sp, #4]
	movw	r2, #370	@ 0x172
	str	r6, [sp]
	ldr	r1, [r0]
	ldr	r0, [sp, #780]	@ 0x30c
	bl _a0354C0
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	mov	r9, r0
	bl _a004094
	cmp	r0, #0
	beq _a059E30
	mvn	r0, #0
	bl _a0514D4
	bl _a004094
	cmp	r0, #0
	bne _a059E1C
	mov	r3, #800	@ 0x320
	mov	r2, #0
	movw	r1, #306	@ 0x132
	mov	r0, r9
	str	r7, [sp]
	bl _a034A8C
	ldr	r0, [pc, #436]	@ 0x5a004
	mov	r3, #400	@ 0x190
	str	r5, [sp, #4]
	movw	r2, #306	@ 0x132
	str	r6, [sp]
	ldr	r1, [r0]
	mov	r0, r9
	bl _a0354C0
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	bl _a0040A4
	cmp	r0, #0
	bne _a059CD4
	mvn	r0, #0
	bl _a0514D4
	bl _a0040A4
	cmp	r0, #0
	beq _a059E80
	b _a059CD4
	str	fp, [r4, #64]	@ 0x40
	mov	r3, #800	@ 0x320
	str	r7, [sp]
	mov	r2, #0
	ldr	r0, [sp, #780]	@ 0x30c
	movw	r1, #306	@ 0x132
	bl _a034A8C
	ldr	r9, [pc, #348]	@ 0x5a018
	mov	r7, #0
	str	r6, [sp]
	mov	r3, #400	@ 0x190
	str	r5, [sp, #4]
	add	r2, sl, r7, lsl #5
	ldr	r0, [sp, #780]	@ 0x30c
	ldr	r1, [r9, r7, lsl #2]
	bl _a0354C0
	add	r0, r7, #1
	and	r7, r0, #255	@ 0xff
	cmp	r7, #2
	bcc _a059EBC
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	mov	r7, r0
	mov	r6, #255	@ 0xff
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #368	@ 0x170
	bl _a0541EC
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #8
	bl _a0541EC
	add	r0, r4, #12
	bl _a00D7F8
	mov	r5, r0
	bl _a004094
	cmp	r0, #0
	beq _a059F5C
	subs	r0, r6, r5
	movne	r0, #1
	mov	r6, r5
	cmp	r0, #0
	beq _a059F64
	b _a059F84
	ldr	r1, [pc, #200]	@ 0x5a01c
	add	r0, sp, #728	@ 0x2d8
	/* 59F54: blx	0x538e4 */
	.word 0xFAFFE662
	b _a059DC4
	mov	r5, #2
	b _a059FD4
	mov	r2, #360	@ 0x168
	add	r1, sp, #8
	add	r0, r4, #12
	/* 59F70: blx	0x53f58 */
	.word 0xFAFFE7F8
	cmp	r0, #0
	movne	r0, #1
	cmp	r0, #0
	beq _a059F1C
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #8
	bl _a0541EC
	ldrb	r0, [r4, #12]
	cmp	r0, #4
	bne _a059FBC
	ldr	r0, [r4, #68]	@ 0x44
	movw	r2, #297	@ 0x129
	movw	r1, #389	@ 0x185
	str	r0, [sp]
	uxth	r3, r0
	mov	r0, r7
	bl _a02198C
	mov	r2, #360	@ 0x168
	add	r1, r4, #12
	add	r0, sp, #368	@ 0x170
	bl _a0541EC
	cmp	r5, #0
	beq _a059FEC
	bl _a00D9C4
	cmp	r5, #1
	/* 59FDC: blne	0x585fc */
	.word 0x1BFFF986
	bl _a014FB8
	add	sp, sp, #788	@ 0x314
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	bl _a032F48
	ldr	r0, [r8]
	bl _a031DAC
	mov	r7, r0
	b _a059F1C
	addcs	r4, r3, ip, lsr #24
	addcs	r4, r3, ip, asr #23
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, lsr #23
	subcs	ip, r2, r9, lsl #26
	/* 5A014: @ <UNDEFINED> instruction: 0x20834bb0 */
	.word 0x20834BB0
	/* 5A018: @ <UNDEFINED> instruction: 0x20834bbc */
	.word 0x20834BBC
	subcs	ip, r2, pc, ror #25

/* ---- f_05A020 @ 0x05A020 (764 B) ---- */
	.section .t05A020,"ax",%progbits
	.global _f05A020
_f05A020:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r8, r0
	ldr	r7, [pc, #724]	@ 0x5a304
	sub	sp, sp, #740	@ 0x2e4
	mov	r4, r2
	ldr	r0, [r7]
	bl _a031DAC
	str	r0, [sp, #728]	@ 0x2d8
	bl _a0141B0
	mov	r0, #480	@ 0x1e0
	mov	r2, #0
	str	r0, [sp]
	mov	r3, #800	@ 0x320
	ldr	r0, [sp, #728]	@ 0x2d8
	mov	r1, r2
	bl _a034A8C
	mov	r1, #24
	movw	r0, #794	@ 0x31a
	mov	r3, #2
	strd	r0, [sp]
	mov	r2, r3
	ldr	r0, [sp, #728]	@ 0x2d8
	movw	r1, #12678	@ 0x3186
	bl _a034B28
	ldr	r3, [pc, #640]	@ 0x5a308
	mov	r2, #400	@ 0x190
	ldr	r0, [sp, #728]	@ 0x2d8
	mov	r1, #4
	bl _a034DA0
	ldr	r5, [pc, #624]	@ 0x5a30c
	mov	sl, #15
	ldr	r6, [pc, #620]	@ 0x5a310
	cmp	r4, #0
	str	sl, [sp]
	movne	r1, r4
	str	r5, [sp, #4]
	mov	r3, #400	@ 0x190
	ldr	r0, [sp, #728]	@ 0x2d8
	mov	r2, #4
	ldreq	r1, [r6, #8]
	bl _a0354C0
	str	r5, [sp, #4]
	mov	r3, #400	@ 0x190
	str	sl, [sp]
	movw	r2, #423	@ 0x1a7
	ldr	r1, [r6, #12]
	ldr	r0, [sp, #728]	@ 0x2d8
	bl _a0354C0
	mov	r0, #255	@ 0xff
	mov	r2, #360	@ 0x168
	str	r0, [sp, #732]	@ 0x2dc
	add	r1, r8, #12
	add	r0, sp, #8
	bl _a0541EC
	mov	r2, #360	@ 0x168
	add	r1, r8, #12
	add	r0, sp, #368	@ 0x170
	bl _a0541EC
	mov	r0, #1
	bl _a025CF4
	ldr	fp, [pc, #508]	@ 0x5a314
	add	r0, r8, #12
	bl _a00D7F8
	mov	r9, r0
	bl _a004094
	cmp	r0, #0
	beq _a05A148
	ldr	r0, [sp, #732]	@ 0x2dc
	str	r9, [sp, #732]	@ 0x2dc
	subs	r0, r0, r9
	movne	r0, #1
	cmp	r0, #0
	beq _a05A150
	b _a05A170
	mov	r9, #2
	b _a05A234
	mov	r2, #360	@ 0x168
	add	r1, sp, #368	@ 0x170
	add	r0, r8, #12
	/* 5A15C: blx	0x53f58 */
	.word 0xFAFFE77D
	cmp	r0, #0
	movne	r0, #1
	cmp	r0, #0
	beq _a05A114
	mov	r2, #360	@ 0x168
	add	r1, r8, #12
	add	r0, sp, #368	@ 0x170
	bl _a0541EC
	mov	r5, #0
	mov	r0, #65	@ 0x41
	mov	r3, #196	@ 0xc4
	strd	sl, [sp]
	add	r4, r5, r5, lsl #4
	add	r7, r5, r5, lsl #3
	add	r2, r0, r4, lsl #2
	ldr	r0, [sp, #728]	@ 0x2d8
	add	r6, r8, r7, lsl #3
	add	r1, r6, #13
	bl _a0352A4
	ldrb	r0, [r6, #12]
	cmp	r0, #4
	beq _a05A24C
	cmp	r0, #5
	beq _a05A2A0
	add	r1, sp, #8
	ldrb	r1, [r1, r7, lsl #3]
	cmp	r0, r1
	beq _a05A1F0
	mov	r0, #25
	str	r0, [sp]
	mov	r0, #66	@ 0x42
	add	r1, r0, r4, lsl #2
	ldr	r0, [sp, #728]	@ 0x2d8
	mov	r3, #324	@ 0x144
	mov	r2, #476	@ 0x1dc
	bl _a034A8C
	mov	r0, #67	@ 0x43
	add	r1, r6, #33	@ 0x21
	add	r2, r0, r4, lsl #2
	ldr	r0, [sp, #728]	@ 0x2d8
	mov	r3, #476	@ 0x1dc
	strd	sl, [sp]
	bl _a0352A4
	add	r0, r5, #1
	and	r5, r0, #255	@ 0xff
	cmp	r5, #4
	bls _a05A184
	mov	r2, #360	@ 0x168
	add	r1, r8, #12
	add	r0, sp, #8
	bl _a0541EC
	cmp	r9, #0
	beq _a05A2EC
	bl _a00D9C4
	cmp	r9, #1
	/* 5A23C: blne	0x585fc */
	.word 0x1BFFF8EE
	bl _a014FB8
	add	sp, sp, #740	@ 0x2e4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	add	r0, sp, #8
	ldrb	r0, [r0, r7, lsl #3]
	cmp	r0, #4
	beq _a05A27C
	mov	r0, #25
	str	r0, [sp]
	mov	r0, #66	@ 0x42
	add	r1, r0, r4, lsl #2
	ldr	r0, [sp, #728]	@ 0x2d8
	mov	r3, #324	@ 0x144
	mov	r2, #476	@ 0x1dc
	bl _a034A8C
	ldr	r0, [r6, #68]	@ 0x44
	mov	r2, #476	@ 0x1dc
	str	r0, [sp]
	uxth	r3, r0
	mov	r0, #66	@ 0x42
	add	r1, r0, r4, lsl #2
	ldr	r0, [sp, #728]	@ 0x2d8
	bl _a02198C
	b _a05A20C
	add	r0, sp, #8
	ldrb	r0, [r0, r7, lsl #3]
	cmp	r0, #5
	beq _a05A2D0
	mov	r0, #25
	str	r0, [sp]
	mov	r0, #66	@ 0x42
	add	r1, r0, r4, lsl #2
	ldr	r0, [sp, #728]	@ 0x2d8
	mov	r3, #324	@ 0x144
	mov	r2, #476	@ 0x1dc
	bl _a034A8C
	mov	r0, #50	@ 0x32
	ldr	r3, [pc, #60]	@ 0x5a318
	add	r1, r0, r4, lsl #2
	ldr	r0, [sp, #728]	@ 0x2d8
	mov	r2, #117	@ 0x75
	bl _a034DA0
	b _a05A1F0
	bl _a032F48
	ldr	r0, [pc, #12]	@ 0x5a304
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #728]	@ 0x2d8
	b _a05A114
	addcs	r4, r3, ip, lsr #24
	/* 5A308: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr ip
	addcs	r4, r3, ip, lsr #23
	addcs	r0, r0, r4, lsr #21
	eorscs	r0, fp, r8, lsl sp

/* ---- f_05A31C @ 0x05A31C (740 B) ---- */
	.section .t05A31C,"ax",%progbits
	.global _f05A31C
_f05A31C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	ldr	r0, [pc, #676]	@ 0x5a5d0
	sub	sp, sp, #12
	mov	r4, r2
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	str	r0, [sp, #8]
	mov	r0, #480	@ 0x1e0
	ldrb	r9, [r6, #5]
	mov	r2, #0
	str	r0, [sp]
	mov	r3, #800	@ 0x320
	ldr	r0, [sp, #8]
	mov	r1, r2
	bl _a034A8C
	mov	r1, #24
	movw	r0, #794	@ 0x31a
	mov	r3, #2
	strd	r0, [sp]
	mov	r2, r3
	ldr	r0, [sp, #8]
	movw	r1, #12678	@ 0x3186
	bl _a034B28
	ldr	r3, [pc, #588]	@ 0x5a5d4
	mov	r2, #400	@ 0x190
	ldr	r0, [sp, #8]
	mov	r1, #4
	bl _a034DA0
	mov	r0, #15
	cmp	r4, #0
	str	r0, [sp]
	movne	r1, r4
	ldr	r5, [pc, #556]	@ 0x5a5d8
	mov	r3, #400	@ 0x190
	ldreq	r0, [pc, #552]	@ 0x5a5dc
	mov	r2, #4
	str	r5, [sp, #4]
	ldreq	r1, [r0, #8]
	ldr	r0, [sp, #8]
	bl _a0354C0
	ldr	fp, [pc, #532]	@ 0x5a5e0
	mov	r4, #0
	ldrb	r0, [r6, #3]
	rsb	r1, r4, #7
	mov	sl, #1
	lsl	r5, sl, r1
	tst	r0, r5
	beq _a05A47C
	mov	r0, #35	@ 0x23
	add	r1, r4, r4, lsl #4
	str	r0, [sp]
	mov	r0, #50	@ 0x32
	mov	r3, #35	@ 0x23
	add	r8, r0, r1, lsl #2
	ldr	r0, [sp, #8]
	mov	r2, #117	@ 0x75
	mov	r1, r8
	bl _a034A8C
	ldrb	r0, [r6, #4]
	tst	r0, r5
	beq _a05A42C
	add	r0, r4, r4, lsl #3
	ldr	r5, [pc, #448]	@ 0x5a5e4
	add	r0, r7, r0, lsl #3
	str	sl, [r0, #64]	@ 0x40
	b _a05A440
	add	r1, r4, r4, lsl #3
	ldr	r5, [pc, #432]	@ 0x5a5e8
	mov	r0, #0
	add	r1, r7, r1, lsl #3
	str	r0, [r1, #64]	@ 0x40
	mov	r3, r5
	ldr	r0, [sp, #8]
	mov	r2, #117	@ 0x75
	mov	r1, r8
	bl _a034DA0
	cmp	r4, r9
	bne _a05A47C
	mov	r1, #3
	ldrh	r0, [r5, #2]
	mov	r2, #117	@ 0x75
	strd	r0, [sp]
	mov	r1, r8
	ldrh	r3, [r5]
	ldr	r0, [sp, #8]
	bl _a035868
	add	r8, r4, r4, lsl #4
	mov	r0, #65	@ 0x41
	mov	sl, #15
	mov	r3, #196	@ 0xc4
	add	r2, r0, r8, lsl #2
	add	r0, r4, r4, lsl #3
	strd	sl, [sp]
	add	r5, r7, r0, lsl #3
	ldr	r0, [sp, #8]
	add	r1, r5, #13
	bl _a0352A4
	mov	r0, #67	@ 0x43
	add	r1, r5, #33	@ 0x21
	add	r2, r0, r8, lsl #2
	ldr	r0, [sp, #8]
	mov	r3, #476	@ 0x1dc
	strd	sl, [sp]
	bl _a0352A4
	add	r0, r4, #1
	and	r4, r0, #255	@ 0xff
	cmp	r4, #4
	bls _a05A3CC
	ldr	r0, [sp, #8]
	mov	r3, #2
	mov	r2, #250	@ 0xfa
	movw	r1, #410	@ 0x19a
	bl _a026094
	ldr	r5, [pc, #252]	@ 0x5a5ec
	movw	r1, #410	@ 0x19a
	ldrb	r2, [r6, #4]
	ldrh	r0, [r5, #8]
	ldrh	r3, [r5, #10]
	cmp	r2, #0
	add	r0, r0, #250	@ 0xfa
	add	r4, r3, r1
	uxth	r2, r0
	uxth	r1, r4
	beq _a05A530
	ldr	r0, [sp, #8]
	ldr	r3, [pc, #208]	@ 0x5a5f0
	bl _a034DA0
	ldr	r6, [pc, #204]	@ 0x5a5f4
	cmp	r9, #10
	bne _a05A568
	b _a05A540
	ldr	r3, [pc, #192]	@ 0x5a5f8
	ldr	r0, [sp, #8]
	bl _a034DA0
	b _a05A520
	ldr	r0, [r6, #8]
	mov	r2, #3
	ldrh	r1, [r0, #2]
	str	r2, [sp, #4]
	mov	r2, #250	@ 0xfa
	str	r1, [sp]
	movw	r1, #410	@ 0x19a
	ldrh	r3, [r0]
	ldr	r0, [sp, #8]
	bl _a035868
	ldr	r0, [sp, #8]
	mov	r3, #2
	mov	r2, #420	@ 0x1a4
	movw	r1, #410	@ 0x19a
	bl _a026094
	ldrh	r0, [r5, #8]
	uxth	r1, r4
	add	r0, r0, #420	@ 0x1a4
	ldr	r3, [pc, #108]	@ 0x5a5fc
	uxth	r2, r0
	ldr	r0, [sp, #8]
	bl _a034DA0
	cmp	r9, #11
	bne _a05A5C8
	ldr	r0, [r6, #8]
	mov	r2, #3
	ldrh	r1, [r0, #2]
	str	r2, [sp, #4]
	mov	r2, #420	@ 0x1a4
	str	r1, [sp]
	movw	r1, #410	@ 0x19a
	ldrh	r3, [r0]
	ldr	r0, [sp, #8]
	bl _a035868
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r4, r3, ip, lsr #24
	/* 5A5D4: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr ip
	addcs	r4, r3, ip, lsr #23
	addcs	r0, r0, r4, lsr #21
	eorscs	r0, fp, r8, lsl #26
	/* 5A5E8: ldrshtcs	r0, [fp], -r8 */
	.word 0x203B0CF8
	eorcs	r6, r6, r8, lsl #18
	eorcs	r8, r5, r4, asr r0
	addcs	r2, r0, ip, asr r6
	eorcs	r8, r5, r8, ror #22
	eorcs	r5, r5, ip, lsl r9

/* ---- f_05A600 @ 0x05A600 (432 B) ---- */
	.section .t05A600,"ax",%progbits
	.global _f05A600
_f05A600:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r1
	ldr	r0, [pc, #376]	@ 0x5a788
	sub	sp, sp, #12
	ldr	r0, [r0]
	bl _a031DAC
	ldrb	r4, [r4, #5]
	mov	r6, r0
	mov	r0, #480	@ 0x1e0
	mov	r2, #0
	str	r0, [sp]
	mov	r3, #800	@ 0x320
	mov	r1, r2
	mov	r0, r6
	bl _a034A8C
	mov	r1, #24
	movw	r0, #794	@ 0x31a
	mov	r3, #2
	strd	r0, [sp]
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	mov	r0, r6
	bl _a034B28
	ldr	r3, [pc, #296]	@ 0x5a78c
	mov	r2, #400	@ 0x190
	mov	r1, #4
	mov	r0, r6
	bl _a034DA0
	ldr	r3, [pc, #280]	@ 0x5a790
	mov	r2, #360	@ 0x168
	mov	r1, #8
	mov	r0, r6
	bl _a034DA0
	ldr	r0, [pc, #264]	@ 0x5a794
	ldr	r2, [pc, #264]	@ 0x5a798
	ldr	r1, [r0]
	mov	r0, #15
	str	r2, [sp, #4]
	str	r0, [sp]
	mov	r0, r6
	uxth	r3, r1
	lsr	r2, r1, #16
	ldr	r1, [pc, #236]	@ 0x5a79c
	bl _a0354C0
	mov	r3, #2
	mov	r2, #250	@ 0xfa
	movw	r1, #410	@ 0x19a
	mov	r0, r6
	bl _a026094
	ldr	r8, [pc, #212]	@ 0x5a7a0
	ldr	r3, [pc, #212]	@ 0x5a7a4
	ldrh	r0, [r8, #8]
	ldrh	r1, [r8, #10]
	add	r0, r0, #250	@ 0xfa
	uxth	r2, r0
	movw	r0, #410	@ 0x19a
	add	r5, r1, r0
	mov	r0, r6
	uxth	r1, r5
	bl _a034DA0
	ldr	r9, [pc, #176]	@ 0x5a7a8
	cmp	r4, #10
	mov	r7, #3
	bne _a05A724
	mov	r2, #250	@ 0xfa
	ldr	r1, [r9, #8]
	ldrh	r0, [r1, #2]
	str	r7, [sp, #4]
	str	r0, [sp]
	mov	r0, r6
	ldrh	r3, [r1]
	movw	r1, #410	@ 0x19a
	bl _a035868
	mov	r3, #2
	mov	r2, #420	@ 0x1a4
	movw	r1, #410	@ 0x19a
	mov	r0, r6
	bl _a026094
	ldrh	r0, [r8, #8]
	uxth	r1, r5
	add	r0, r0, #420	@ 0x1a4
	ldr	r3, [pc, #96]	@ 0x5a7ac
	uxth	r2, r0
	mov	r0, r6
	bl _a034DA0
	cmp	r4, #11
	bne _a05A780
	ldr	r1, [r9, #8]
	mov	r2, #420	@ 0x1a4
	ldrh	r0, [r1, #2]
	str	r7, [sp, #4]
	str	r0, [sp]
	mov	r0, r6
	ldrh	r3, [r1]
	movw	r1, #410	@ 0x19a
	bl _a035868
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	addcs	r4, r3, ip, lsr #24
	/* 5A78C: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	eorscs	r0, fp, r8, lsr #26
	subcs	ip, r2, r0, asr #29
	addcs	r0, r0, r4, lsr ip
	subcs	ip, r2, r8, lsr #26
	eorcs	r6, r6, r8, lsl #18
	eorcs	r7, r5, r0, asr #10
	addcs	r2, r0, ip, asr r6
	eorcs	r5, r5, ip, lsl r9

/* ---- f_05A7B0 @ 0x05A7B0 (176 B) ---- */
	.section .t05A7B0,"ax",%progbits
	.global _f05A7B0
_f05A7B0:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r2
	sub	sp, sp, #836	@ 0x344
	mov	r4, r1
	mov	r6, r3
	add	r2, sp, #32
	ldr	fp, [sp, #888]	@ 0x378
	mov	r0, r4
	ldr	r5, [sp, #892]	@ 0x37c
	mov	r1, fp
	bl _a033880
	mov	r8, r0
	mov	r0, fp
	bl _a033854
	mov	sl, r0
	mov	r0, r4
	bl _a0338C4
	mov	r9, r0
	mov	r1, fp
	mov	r0, r4
	bl _a033814
	mov	r1, r0
	str	r9, [sp, #20]
	str	r1, [sp]
	rsb	r1, r4, #0
	add	r0, r4, r4, lsl #2
	add	r2, sp, #32
	add	r2, r2, r0
	add	r1, r1, r1, lsl #2
	str	r5, [sp, #24]
	add	r0, r0, r6
	str	r2, [sp, #4]
	movw	r2, #791	@ 0x317
	add	r1, r2, r1, lsl #1
	str	sl, [sp, #16]
	uxth	r2, r0
	uxth	r3, r1
	ldr	r0, [sp, #836]	@ 0x344
	mov	r1, r7
	str	r4, [sp, #12]
	str	r8, [sp, #8]
	bl _a05AB24
	add	sp, sp, #852	@ 0x354
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_05A860 @ 0x05A860 (36 B) ---- */
	.section .t05A860,"ax",%progbits
	.global _f05A860
_f05A860:
	push	{r4, lr}
	bl _a0337CC
	ldr	r0, [pc, #16]	@ 0x5a880
	ldr	r1, [pc, #8]	@ 0x5a87c
	ldr	r0, [r0, #4]
	pop	{r4, lr}
	b _a054148
	andeq	fp, r6, r0, lsl #1
	addcs	r4, r3, r0, lsr #24

/* ---- f_05A884 @ 0x05A884 (256 B) ---- */
	.section .t05A884,"ax",%progbits
	.global _f05A884
_f05A884:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, #0
	sub	sp, sp, #12
	mov	r5, r0
	movs	r8, r2
	mov	r4, r1
	ldr	fp, [sp, #48]	@ 0x30
	addne	r7, r5, #124	@ 0x7c
	str	r9, [sp, #8]
	addeq	r7, r5, #4
	ldrh	r0, [r3]
	ldrne	r6, [pc, #188]	@ 0x5a974
	ldreq	r6, [pc, #188]	@ 0x5a978
	cmp	r0, #4
	bcc _a05A8CC
	strh	r0, [sp, #8]
	ldrh	r0, [r3, #2]
	strh	r0, [sp, #10]
	add	r1, sp, #8
	ldr	sl, [pc, #164]	@ 0x5a97c
	ldrh	r0, [sl]
	bl _a033804
	ldrh	r1, [sl]
	mov	r2, r8
	mov	r0, #8
	bl _a0337E4
	ldrh	r1, [sl]
	mov	r0, r4
	bl _a05435C
	cmp	r1, #0
	bne _a05A90C
	mov	r1, r8
	mov	r0, #8
	bl _a0337D4
	ldr	r0, [r5]
	ldr	r1, [pc, #104]	@ 0x5a980
	/* 5A914: blx	0x54150 */
	.word 0xFAFFE60D
	mov	r4, #1
	mov	sl, #8
	str	r9, [sp, #4]
	mov	r3, #4
	str	sl, [sp]
	mov	r1, r4
	ldr	r0, [r7, r4, lsl #2]
	uxth	r2, r0
	ldr	r0, [r5]
	blx	r6
	add	r4, r4, #1
	cmp	r4, #30
	blt _a05A920
	cmp	r8, #0
	movwne	r0, #274	@ 0x112
	moveq	r0, #222	@ 0xde
	mov	r1, #1600	@ 0x640
	smulbb	r2, r0, r1
	ldr	r1, [r5]
	mov	r0, fp
	bl _a05405C
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	andscs	sl, r5, r4, lsl #19
	/* 5A978: @ <UNDEFINED> instruction: 0x2015a7b0 */
	.word 0x2015A7B0
	addcs	r4, r3, r0, lsr #24
	andeq	fp, r6, r0, lsl #1

/* ---- f_05A984 @ 0x05A984 (176 B) ---- */
	.section .t05A984,"ax",%progbits
	.global _f05A984
_f05A984:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r2
	sub	sp, sp, #836	@ 0x344
	mov	r4, r1
	mov	r6, r3
	add	r2, sp, #32
	ldr	fp, [sp, #888]	@ 0x378
	mov	r0, r4
	ldr	r5, [sp, #892]	@ 0x37c
	mov	r1, fp
	bl _a033880
	mov	r8, r0
	mov	r0, fp
	bl _a033854
	mov	sl, r0
	mov	r0, r4
	bl _a0338C4
	mov	r9, r0
	mov	r1, fp
	mov	r0, r4
	bl _a033814
	mov	r1, r0
	str	r9, [sp, #20]
	str	r1, [sp]
	rsb	r1, r4, #0
	add	r0, r4, r4, lsl #2
	add	r2, sp, #32
	add	r2, r2, r0
	add	r1, r1, r1, lsl #2
	str	r5, [sp, #24]
	add	r0, r0, r6
	str	r2, [sp, #4]
	movw	r2, #791	@ 0x317
	add	r1, r2, r1, lsl #1
	str	sl, [sp, #16]
	uxth	r2, r0
	uxth	r3, r1
	ldr	r0, [sp, #836]	@ 0x344
	mov	r1, r7
	str	r4, [sp, #12]
	str	r8, [sp, #8]
	bl _a05AB24
	add	sp, sp, #852	@ 0x354
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_05AA34 @ 0x05AA34 (240 B) ---- */
	.section .t05AA34,"ax",%progbits
	.global _f05AA34
_f05AA34:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, #0
	sub	sp, sp, #12
	mov	r5, r0
	movs	r7, r2
	mov	sl, r1
	ldr	r8, [sp, #48]	@ 0x30
	addne	r6, r5, #304	@ 0x130
	str	r9, [sp, #8]
	movne	r4, #156	@ 0x9c
	ldrh	r0, [r3]
	addeq	r6, r5, #244	@ 0xf4
	moveq	r4, #104	@ 0x68
	cmp	r0, #4
	bcc _a05AA7C
	strh	r0, [sp, #8]
	ldrh	r0, [r3, #2]
	strh	r0, [sp, #10]
	add	r1, sp, #8
	ldr	fp, [pc, #152]	@ 0x5ab20
	ldrh	r0, [fp]
	bl _a033804
	ldrh	r1, [fp]
	mov	r2, r7
	mov	r0, #9
	bl _a0337E4
	ldrh	r1, [fp]
	mov	r0, sl
	bl _a05435C
	cmp	r1, #0
	bne _a05AABC
	mov	r1, r7
	mov	r0, #9
	bl _a0337D4
	mov	r0, #1600	@ 0x640
	ldr	fp, [r5]
	smulbb	r7, r4, r0
	mov	r0, fp
	mov	r1, r7
	/* 5AAD0: blx	0x54150 */
	.word 0xFAFFE59E
	mov	r4, #1
	mov	sl, #9
	str	r9, [sp, #4]
	mov	r3, #4
	str	sl, [sp]
	mov	r1, r4
	ldr	r0, [r6, r4, lsl #2]
	uxth	r2, r0
	ldr	r0, [r5]
	bl _a05A7B0
	add	r4, r4, #1
	cmp	r4, #15
	blt _a05AADC
	mov	r2, r7
	mov	r1, fp
	mov	r0, r8
	bl _a05405C
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r4, r3, r0, lsr #24

/* ---- f_05AB24 @ 0x05AB24 (484 B) ---- */
	.section .t05AB24,"ax",%progbits
	.global _f05AB24
_f05AB24:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, #800	@ 0x320
	sub	sp, sp, #972	@ 0x3cc
	mul	r1, r1, r5
	ldr	r0, [sp, #1032]	@ 0x408
	mov	lr, sp
	ldr	r4, [sp, #1048]	@ 0x418
	ldr	r7, [sp, #1040]	@ 0x410
	ldr	r3, [sp, #1024]	@ 0x400
	str	r1, [sp, #968]	@ 0x3c8
	ldrh	r1, [r0, #2]
	ldrh	r5, [r0]
	ldr	r6, [sp, #1036]	@ 0x40c
	ldr	ip, [sp, #1044]	@ 0x414
	cmp	r1, #0
	ldr	sl, [r0, #4]
	mov	r0, #0
	ldr	r9, [r7, #4]
	subgt	r8, r1, r3
	ble _a05AB98
	add	r7, r8, r0
	add	fp, lr, r0, lsl #1
	add	r0, r0, #1
	mla	r7, r7, r5, r6
	cmp	r1, r0
	add	r7, sl, r7, lsl #1
	ldrh	r7, [r7]
	strh	r7, [fp]
	bgt _a05AB74
	cmp	r1, #0
	mov	r0, #0
	add	sl, sp, #480	@ 0x1e0
	subgt	r8, r1, r3
	ble _a05ABD0
	add	r7, r8, r0
	add	fp, sl, r0, lsl #1
	add	r0, r0, #1
	mla	r7, r7, r5, r6
	cmp	r1, r0
	add	r7, r9, r7, lsl #1
	ldrh	r7, [r7]
	strh	r7, [fp]
	bgt _a05ABAC
	ldr	r0, [sp, #984]	@ 0x3d8
	mov	r8, #0
	add	r0, r0, r2
	cmp	r0, r2
	str	r0, [sp, #964]	@ 0x3c4
	ble _a05ACD8
	sub	r0, r4, #1
	str	r0, [sp, #960]	@ 0x3c0
	mov	sl, #0
	ldr	r0, [sp, #1028]	@ 0x404
	mov	r6, sl
	ldr	fp, [ip]
	ldrb	r0, [r0, r8]
	cmp	fp, #0
	sub	r1, r3, r0
	add	r0, r1, r1, lsl #3
	add	r5, r0, r1, lsl #4
	ldr	r0, [sp, #968]	@ 0x3c8
	add	r7, r0, r5, lsl #5
	mov	r5, sl
	ble _a05AC9C
	add	r0, ip, r6, lsl #2
	cmp	r5, #0
	add	r0, r0, #4
	beq _a05AC54
	ldrh	r9, [r5]
	ldrh	lr, [r0]
	cmp	r9, lr
	bne _a05AC54
	ldrh	r9, [r5, #2]
	ldrh	lr, [r0, #2]
	cmp	r9, lr
	beq _a05AC90
	ldrh	r9, [r0, #2]
	cmp	r9, #0
	beq _a05AC90
	ldrh	r5, [r0]
	add	lr, r5, r4
	cmp	lr, r2
	bgt _a05AC8C
	add	r9, r9, r5
	ldr	r5, [sp, #960]	@ 0x3c0
	add	r5, r5, r9
	cmp	r2, r5
	bgt _a05AC8C
	mov	sl, #1
	b _a05AC9C
	mov	r5, r0
	add	r6, r6, #1
	cmp	r6, fp
	blt _a05AC24
	cmp	r1, r3
	bge _a05ACC4
	add	r5, sp, #480	@ 0x1e0
	mov	r6, sp
	ldr	r0, [sp, #972]	@ 0x3cc
	add	r9, r2, r7
	add	r0, r0, r9, lsl #1
	ldrh	r9, [r0]
	cmp	r9, #0
	beq _a05ACE0
	ldr	r0, [sp, #964]	@ 0x3c4
	add	r2, r2, #1
	add	r8, r8, #1
	cmp	r2, r0
	blt _a05ABF0
	add	sp, sp, #988	@ 0x3dc
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	sl, #0
	add	r7, r7, #800	@ 0x320
	addne	r9, r5, r1, lsl #1
	addeq	r9, r6, r1, lsl #1
	add	r1, r1, #1
	ldrh	r9, [r9]
	cmp	r1, r3
	strh	r9, [r0]
	blt _a05ACAC
	b _a05ACC4

/* ---- f_05AD08 @ 0x05AD08 (312 B) ---- */
	.section .t05AD08,"ax",%progbits
	.global _f05AD08
_f05AD08:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, #0
	mov	r2, #0
	mov	r1, #8
	mov	r0, r4
	bl _a033824
	rsb	r1, r4, #0
	cmp	r4, #1
	rsb	r0, r0, r1, lsl #2
	add	r1, r5, r4, lsl #2
	add	r0, r0, #222	@ 0xde
	str	r0, [r1, #4]
	blt _a05AD48
	add	r0, r0, #3
	str	r0, [r1, #4]
	add	r4, r4, #1
	cmp	r4, #30
	blt _a05AD14
	mov	r4, #0
	movw	r6, #274	@ 0x112
	mov	r2, #1
	mov	r1, #8
	mov	r0, r4
	bl _a033824
	sub	r1, r4, r4, lsl #2
	cmp	r4, #1
	rsb	r0, r0, r1, lsl #1
	add	r1, r5, r4, lsl #2
	add	r0, r0, r6
	str	r0, [r1, #124]	@ 0x7c
	blt _a05AD90
	add	r0, r0, #5
	str	r0, [r1, #124]	@ 0x7c
	add	r4, r4, #1
	cmp	r4, #30
	blt _a05AD5C
	mov	r4, #0
	mov	r2, #0
	mov	r1, #9
	mov	r0, r4
	bl _a033824
	sub	r1, r4, r4, lsl #2
	cmp	r4, #1
	sub	r0, r1, r0
	add	r1, r5, r4, lsl #2
	add	r0, r0, #104	@ 0x68
	str	r0, [r1, #244]	@ 0xf4
	blt _a05ADD4
	add	r0, r0, #2
	str	r0, [r1, #244]	@ 0xf4
	add	r4, r4, #1
	cmp	r4, #15
	blt _a05ADA0
	mov	r4, #0
	mov	r2, #1
	mov	r1, #9
	mov	r0, r4
	bl _a033824
	sub	r1, r4, r4, lsl #2
	cmp	r4, #1
	rsb	r0, r0, r1, lsl #1
	add	r1, r5, r4, lsl #2
	add	r0, r0, #156	@ 0x9c
	str	r0, [r1, #304]	@ 0x130
	blt _a05AE18
	add	r0, r0, #5
	str	r0, [r1, #304]	@ 0x130
	add	r4, r4, #1
	cmp	r4, #15
	blt _a05ADE4
	mov	r0, r5
	bl _a05A860
	ldr	r0, [pc, #8]	@ 0x5ae3c
	ldr	r0, [r0, #4]
	str	r0, [r5]
	pop	{r4, r5, r6, pc}
	addcs	r4, r3, r0, lsr #24

/* ---- f_05AE40 @ 0x05AE40 (192 B) ---- */
	.section .t05AE40,"ax",%progbits
	.global _f05AE40
_f05AE40:
	push	{r4, r5, r6, r7, r8, r9, sl}
	cmp	r3, #0
	movw	r9, #511	@ 0x1ff
	mov	ip, #0
	ble _a05AEEC
	ldr	r4, [pc, #156]	@ 0x5aef8
	ldr	r5, [pc, #156]	@ 0x5aefc
	ldrb	r4, [r4]
	rsb	r6, r4, r4, lsl #4
	add	r4, r6, r4, lsl #5
	add	r8, r4, r5
	add	r4, ip, ip, lsl #2
	cmp	ip, #32
	add	r5, r2, r4, lsl #1
	ldrh	r4, [r5]
	ldrh	r6, [r5, #4]
	add	r6, r6, r4
	uxth	r7, r6
	ldrh	r6, [r5, #2]
	ldrh	r5, [r5, #6]
	add	r5, r5, r6
	uxth	sl, r5
	bne _a05AEB4
	ldrb	r5, [r8, #32]
	cmp	r5, #226	@ 0xe2
	cmpne	r5, #227	@ 0xe3
	beq _a05AEB4
	add	r4, r4, #36	@ 0x24
	uxth	r4, r4
	cmp	r4, r0
	cmpls	r0, r7
	bcs _a05AEDC
	cmp	r1, r6
	cmpcs	sl, r1
	bls _a05AEDC
	add	r0, ip, ip, lsl #2
	add	r0, r2, r0, lsl #1
	ldrh	r9, [r0, #8]
	b _a05AEEC
	add	ip, ip, #1
	and	ip, ip, #255	@ 0xff
	cmp	ip, r3
	blt _a05AE6C
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, sl}
	bx	lr
	/* 5AEF8: strdcs	r0, [r0], r8 */
	.word 0x208003F8
	addcs	r2, r0, r7, lsr r3

/* ---- f_05AF00 @ 0x05AF00 (544 B) ---- */
	.section .t05AF00,"ax",%progbits
	.global _f05AF00
_f05AF00:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	ldr	r1, [pc, #492]	@ 0x5b0fc
	mov	r5, r0
	movw	r0, #511	@ 0x1ff
	ldrb	r2, [r1]
	cmp	r2, #64	@ 0x40
	beq _a05B058
	bgt _a05AF60
	sub	r1, r2, #48	@ 0x30
	cmp	r1, #11
	ldrcc	pc, [pc, r1, lsl #2]
	b _a05B0CC
	/* 5AF34: @ <UNDEFINED> instruction: 0x2015afd4 */
	.word 0x2015AFD4
	andscs	fp, r5, r8, ror #1
	andscs	fp, r5, ip, asr #1
	andscs	fp, r5, ip, asr #1
	andscs	fp, r5, ip, asr #1
	andscs	fp, r5, ip, asr #1
	andscs	fp, r5, ip, asr #1
	/* 5AF50: mulscs	r5, r4, pc	@ <UNPREDICTABLE> */
	.word 0x2015AF94
	andscs	sl, r5, ip, ror #31
	/* 5AF58: @ <UNDEFINED> instruction: 0x2015affc */
	.word 0x2015AFFC
	ldrhcs	fp, [r5], -r8
	cmp	r2, #80	@ 0x50
	beq _a05B090
	bgt _a05AF80
	cmp	r2, #65	@ 0x41
	beq _a05B068
	cmp	r2, #67	@ 0x43
	beq _a05B080
	b _a05B0D8
	cmp	r2, #112	@ 0x70
	beq _a05B0A8
	cmp	r2, #124	@ 0x7c
	beq _a05B0F4
	b _a05B0D8
	ldr	r0, [pc, #352]	@ 0x5b0fc
	ldrb	r0, [r0, #147]	@ 0x93
	tst	r0, #1
	beq _a05AFBC
	mov	r3, #35	@ 0x23
	ldr	r2, [pc, #336]	@ 0x5b100
	mov	r1, r4
	mov	r0, r5
	bl _a05AE40
	b _a05B0CC
	ldr	r2, [pc, #320]	@ 0x5b104
	mov	r3, #43	@ 0x2b
	mov	r1, r4
	mov	r0, r5
	bl _a05AE40
	b _a05B0CC
	ldr	r0, [pc, #288]	@ 0x5b0fc
	mov	r1, r4
	ldrb	r2, [r0, #147]	@ 0x93
	mov	r0, r5
	bl _a05B1B0
	b _a05B0CC
	mov	r1, r4
	mov	r0, r5
	bl _a05B6F0
	b _a05B0CC
	ldr	r0, [pc, #248]	@ 0x5b0fc
	ldrb	r0, [r0, #172]	@ 0xac
	ands	r0, r0, #3
	beq _a05B02C
	cmp	r0, #1
	mov	r3, #11
	beq _a05B044
	ldr	r2, [pc, #232]	@ 0x5b108
	mov	r1, r4
	mov	r0, r5
	bl _a05AE40
	b _a05B0CC
	ldr	r2, [pc, #216]	@ 0x5b10c
	mov	r3, #11
	mov	r1, r4
	mov	r0, r5
	bl _a05AE40
	b _a05B0CC
	ldr	r2, [pc, #196]	@ 0x5b110
	mov	r1, r4
	mov	r0, r5
	bl _a05AE40
	b _a05B0CC
	mov	r1, r4
	mov	r0, r5
	bl _a05B120
	b _a05B0CC
	ldr	r2, [pc, #164]	@ 0x5b114
	mov	r3, #11
	mov	r1, r4
	mov	r0, r5
	bl _a05AE40
	b _a05B0CC
	mov	r1, r4
	mov	r0, r5
	bl _a05B4C8
	b _a05B0CC
	ldr	r2, [pc, #128]	@ 0x5b118
	mov	r3, #48	@ 0x30
	mov	r1, r4
	mov	r0, r5
	bl _a05AE40
	b _a05B0CC
	mov	r1, r4
	mov	r0, r5
	bl _a05B938
	b _a05B0CC
	ldr	r2, [pc, #92]	@ 0x5b11c
	mov	r3, #13
	mov	r1, r4
	mov	r0, r5
	bl _a05AE40
	movw	r1, #511	@ 0x1ff
	cmp	r0, r1
	bne _a05B0F8
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05BA40
	bl _a0302EC
	cmp	r0, #0
	bne _a05B0D8
	mov	r0, #255	@ 0xff
	pop	{r4, r5, r6, pc}
	addscs	ip, r5, r2, ror #22
	addcs	r1, r0, r8, asr #28
	andscs	ip, r6, r0, asr #18
	eorscs	ip, r6, r4, lsr #12
	andscs	lr, r6, ip, asr #32
	ldrhcs	lr, [r6], -sl
	andscs	ip, r6, r8, ror #30
	/* 5B118: @ <UNDEFINED> instruction: 0x2016cbfc */
	.word 0x2016CBFC
	andscs	sp, r6, r4, lsl r6

/* ---- f_05B120 @ 0x05B120 (144 B) ---- */
	.section .t05B120,"ax",%progbits
	.global _f05B120
_f05B120:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	movw	r4, #511	@ 0x1ff
	bl _a05B89C
	cmp	r0, r4
	bne _a05B150
	mov	r3, #1
	ldr	r2, [pc, #96]	@ 0x5b1a8
	mov	r1, r5
	mov	r0, r6
	bl _a05BB94
	cmp	r0, r4
	bne _a05B16C
	mov	r3, #3
	ldr	r2, [pc, #68]	@ 0x5b1a8
	mov	r1, r5
	mov	r0, r6
	bl _a05BB94
	cmp	r0, r4
	bne _a05B180
	mov	r1, r5
	mov	r0, r6
	bl _a05BC70
	cmp	r0, r4
	bne _a05B19C
	mov	r3, #2
	ldr	r2, [pc, #24]	@ 0x5b1ac
	mov	r1, r5
	mov	r0, r6
	bl _a05AE40
	cmp	r0, r4
	moveq	r0, #255	@ 0xff
	pop	{r4, r5, r6, pc}
	eorcs	r6, r6, r0, ror #17
	eorcs	r6, r6, ip, asr #17

/* ---- f_05B1B0 @ 0x05B1B0 (288 B) ---- */
	.section .t05B1B0,"ax",%progbits
	.global _f05B1B0
_f05B1B0:
	cmp	r2, #15
	mov	ip, r0
	movw	r0, #511	@ 0x1ff
	ldrcc	pc, [pc, r2, lsl #2]
	bx	lr
	andscs	fp, r5, r0, lsl #4
	andscs	fp, r5, r0, lsl r2
	andscs	fp, r5, r0, lsl r2
	andscs	fp, r5, r0, lsl r2
	andscs	fp, r5, r0, lsl r2
	andscs	fp, r5, r8, lsl r2
	andscs	fp, r5, r8, lsr #4
	andscs	fp, r5, r8, lsr r2
	andscs	fp, r5, r8, lsr r2
	andscs	fp, r5, r8, asr r2
	andscs	fp, r5, r8, ror #4
	andscs	fp, r5, r8, asr #4
	andscs	fp, r5, r8, ror r2
	andscs	fp, r5, r8, lsl #5
	/* 5B1FC: mulscs	r5, r8, r2 */
	.word 0x2015B298
	ldr	r2, [pc, #160]	@ 0x5b2a8
	mov	r3, #7
	mov	r0, ip
	b _a05AE40
	mov	r0, ip
	b _a05BD80
	ldr	r2, [pc, #140]	@ 0x5b2ac
	mov	r3, #17
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #128]	@ 0x5b2b0
	mov	r3, #11
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #116]	@ 0x5b2b4
	mov	r3, #16
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #104]	@ 0x5b2b8
	mov	r3, #13
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #92]	@ 0x5b2bc
	mov	r3, #4
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #80]	@ 0x5b2c0
	mov	r3, #13
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #68]	@ 0x5b2c4
	mov	r3, #13
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #56]	@ 0x5b2c8
	mov	r3, #18
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #44]	@ 0x5b2cc
	mov	r3, #7
	mov	r0, ip
	b _a05AE40
	andscs	sp, r6, r4, lsr #2
	andscs	sp, r6, r4, lsr #23
	andscs	sp, r6, r4, lsl fp
	/* 5B2B4: @ <UNDEFINED> instruction: 0x2016cddc */
	.word 0x2016CDDC
	/* 5B2B8: @ <UNDEFINED> instruction: 0x2016d9b0 */
	.word 0x2016D9B0
	andscs	ip, r6, r8, asr #9
	andscs	sp, r6, ip, lsl #7
	andscs	sp, r6, r8, lsr #29
	/* 5B2C8: mulscs	r6, r8, r1 */
	.word 0x2016E198
	/* 5B2CC: mulscs	r6, r4, r2 */
	.word 0x2016E294

/* ---- f_05B2D0 @ 0x05B2D0 (420 B) ---- */
	.section .t05B2D0,"ax",%progbits
	.global _f05B2D0
_f05B2D0:
	push	{r4, r5, r6, lr}
	movw	r5, #511	@ 0x1ff
	ldr	r3, [pc, #384]	@ 0x5b460
	ldr	ip, [pc, #380]	@ 0x5b460
	ldrb	r2, [r3, #5]
	ldrb	r3, [r3, #1]
	ldrb	r4, [ip, #3]
	ldrb	ip, [ip, #2]
	cmp	r3, #2
	movcs	r3, #1
	ubfx	r2, r2, #5, #1
	cmp	r3, #0
	beq _a05B310
	cmp	r3, #1
	beq _a05B3CC
	b _a05B43C
	tst	r4, #4
	bne _a05B3D4
	cmp	ip, #12
	ldrcc	pc, [pc, ip, lsl #2]
	b _a05B43C
	/* 5B324: @ <UNDEFINED> instruction: 0x2015b3b0 */
	.word 0x2015B3B0
	/* 5B328: @ <UNDEFINED> instruction: 0x2015b3b0 */
	.word 0x2015B3B0
	/* 5B32C: @ <UNDEFINED> instruction: 0x2015b3b0 */
	.word 0x2015B3B0
	andscs	fp, r5, r4, asr r3
	andscs	fp, r5, r0, ror r3
	/* 5B338: mulscs	r5, r0, r3 */
	.word 0x2015B390
	andscs	fp, r5, r4, asr r3
	andscs	fp, r5, r0, ror r3
	/* 5B344: mulscs	r5, r0, r3 */
	.word 0x2015B390
	andscs	fp, r5, r4, asr r3
	andscs	fp, r5, r0, ror r3
	/* 5B350: mulscs	r5, r0, r3 */
	.word 0x2015B390
	ldr	r3, [pc, #264]	@ 0x5b464
	rsb	r2, r2, r2, lsl #4
	add	r2, r3, r2, lsl #2
	mov	r3, #2
	bl _a05AE40
	mov	r5, r0
	b _a05B43C
	ldr	r3, [pc, #236]	@ 0x5b464
	rsb	r2, r2, r2, lsl #4
	add	r2, r3, r2, lsl #2
	mov	r3, #2
	add	r2, r2, #20
	bl _a05AE40
	mov	r5, r0
	b _a05B43C
	ldr	r3, [pc, #204]	@ 0x5b464
	rsb	r2, r2, r2, lsl #4
	add	r2, r3, r2, lsl #2
	mov	r3, #2
	add	r2, r2, #40	@ 0x28
	bl _a05AE40
	mov	r5, r0
	b _a05B43C
	ldr	r3, [pc, #176]	@ 0x5b468
	add	r2, r2, r2, lsl #2
	add	r2, r3, r2, lsl #4
	mov	r3, #4
	bl _a05AE40
	mov	r5, r0
	b _a05B43C
	tst	r4, #4
	beq _a05B3E4
	mov	r3, #2
	ldr	r2, [pc, #140]	@ 0x5b46c
	bl _a05B594
	b _a05B438
	cmp	ip, #12
	ldrcc	pc, [pc, ip, lsl #2]
	b _a05B43C
	andscs	fp, r5, r4, asr #8
	andscs	fp, r5, r4, asr #8
	andscs	fp, r5, r4, asr #8
	andscs	fp, r5, r0, lsr #8
	andscs	fp, r5, r0, lsr #8
	andscs	fp, r5, r0, lsr #8
	andscs	fp, r5, r0, lsr #8
	andscs	fp, r5, r0, lsr #8
	andscs	fp, r5, r0, lsr #8
	andscs	fp, r5, r0, lsr #8
	andscs	fp, r5, r0, lsr #8
	andscs	fp, r5, r0, lsr #8
	ldr	r3, [pc, #72]	@ 0x5b470
	add	r2, r2, r2, lsl #2
	add	r2, r3, r2, lsl #4
	mov	r3, #4
	add	r2, r2, #40	@ 0x28
	bl _a05AE40
	mov	r5, r0
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	ldr	r3, [pc, #28]	@ 0x5b468
	add	r2, r2, r2, lsl #2
	add	r2, r3, r2, lsl #4
	mov	r3, #4
	add	r2, r2, #40	@ 0x28
	bl _a05AE40
	b _a05B438
	addscs	ip, r5, r2, ror #22
	eorcs	fp, pc, r2, asr #19
	eorcs	fp, pc, r2, lsl #17
	eorscs	r0, fp, r8, asr #20
	eorcs	fp, pc, r2, lsr #18

/* ---- f_05B474 @ 0x05B474 (84 B) ---- */
	.section .t05B474,"ax",%progbits
	.global _f05B474
_f05B474:
	push	{r4, r5, r6, r7}
	cmp	r3, #1
	ldrh	r4, [r2]
	movw	r5, #511	@ 0x1ff
	ldrh	ip, [r2, #4]
	ldrh	r7, [r2, #6]
	add	ip, ip, r4
	uxth	r6, ip
	ldrh	ip, [r2, #2]
	add	r7, r7, ip
	moveq	ip, #0
	cmp	r4, r0
	uxth	r7, r7
	cmpls	r0, r6
	bcs _a05B4BC
	cmp	ip, r1
	cmpls	r1, r7
	ldrhcc	r5, [r2, #8]
	mov	r0, r5
	pop	{r4, r5, r6, r7}
	bx	lr

/* ---- f_05B4C8 @ 0x05B4C8 (204 B) ---- */
	.section .t05B4C8,"ax",%progbits
	.global _f05B4C8
_f05B4C8:
	ldr	r2, [pc, #172]	@ 0x5b57c
	mov	ip, r0
	movw	r0, #511	@ 0x1ff
	ldrb	r2, [r2]
	sub	r3, r2, #65	@ 0x41
	ldr	r2, [pc, #152]	@ 0x5b57c
	cmp	r3, #8
	ldrb	r2, [r2, #1]
	ldrcc	pc, [pc, r3, lsl #2]
	bx	lr
	andscs	fp, r5, r8, lsl r5
	andscs	fp, r5, r0, lsr r5
	andscs	fp, r5, r8, lsl r5
	andscs	fp, r5, r0, lsr r5
	andscs	fp, r5, ip, asr r5
	andscs	fp, r5, ip, ror #9
	andscs	fp, r5, r0, lsl r5
	andscs	fp, r5, ip, ror #10
	mov	r0, ip
	b _a05BF38
	cmp	r2, #16
	beq _a05B54C
	mov	r3, #10
	ldr	r2, [pc, #84]	@ 0x5b580
	mov	r0, ip
	b _a05AE40
	cmp	r2, #4
	cmpne	r2, #16
	beq _a05B54C
	mov	r3, #10
	ldr	r2, [pc, #60]	@ 0x5b584
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #52]	@ 0x5b588
	mov	r3, #1
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #40]	@ 0x5b58c
	mov	r3, #3
	mov	r0, ip
	b _a05AE40
	ldr	r2, [pc, #28]	@ 0x5b590
	mov	r3, #3
	mov	r0, ip
	b _a05AE40
	umullscs	ip, r5, sp, sp
	eorcs	r6, r6, r0, lsl #19
	eorcs	r6, r6, ip, lsl r9
	eorcs	r6, r6, r0, lsr #20
	eorcs	r6, r6, r4, ror #19
	eorcs	r6, r6, r2, lsl #20

/* ---- f_05B594 @ 0x05B594 (348 B) ---- */
	.section .t05B594,"ax",%progbits
	.global _f05B594
_f05B594:
	push	{r4, r5, r6, r7, r8, lr}
	movw	r7, #511	@ 0x1ff
	ldr	r6, [pc, #328]	@ 0x5b6ec
	ldrb	lr, [r6, #859]	@ 0x35b
	ldrb	ip, [r6, #858]	@ 0x35a
	ldrb	r4, [r6, #860]	@ 0x35c
	orr	ip, ip, lr, lsl #8
	ldrb	lr, [r6, #861]	@ 0x35d
	orr	lr, r4, lr, lsl #8
	cmp	ip, lr
	beq _a05B6E4
	cmp	r3, #0
	strb	ip, [r6, #860]	@ 0x35c
	lsr	ip, ip, #8
	strb	ip, [r6, #861]	@ 0x35d
	mov	ip, #0
	ble _a05B6D0
	add	lr, ip, ip, lsl #2
	add	lr, r2, lr, lsl #1
	ldrh	r5, [lr]
	ldrh	r4, [lr, #4]
	cmp	r5, r0
	add	r4, r4, r5
	uxth	r8, r4
	ldrh	r4, [lr, #2]
	ldrh	lr, [lr, #6]
	cmpls	r0, r8
	add	lr, lr, r4
	uxth	lr, lr
	bcs _a05B628
	cmp	r1, r4
	cmpcs	lr, r1
	bls _a05B628
	add	r0, ip, ip, lsl #2
	add	r0, r2, r0, lsl #1
	ldrh	r7, [r0, #8]
	b _a05B638
	add	ip, ip, #1
	and	ip, ip, #255	@ 0xff
	cmp	ip, r3
	blt _a05B5D8
	cmp	r7, #364	@ 0x16c
	ldr	r0, [pc, #168]	@ 0x5b6ec
	ldrb	r0, [r0, #8]
	beq _a05B674
	movw	r1, #365	@ 0x16d
	cmp	r7, r1
	bne _a05B6D0
	cmp	r0, #0
	beq _a05B6C8
	mov	r0, #0
	bl _a021818
	ldrb	r0, [r6, #8]
	sub	r0, r0, #1
	strb	r0, [r6, #8]
	b _a05B6D0
	ldrb	r1, [r6, #857]	@ 0x359
	cmp	r1, #0
	beq _a05B6C8
	ldrb	r1, [r6, #3]
	ldrb	r2, [r6, #6]
	cmp	r1, r2
	bls _a05B6BC
	sub	r1, r1, r2
	cmp	r1, r0
	bgt _a05B6AC
	mov	r0, #2
	strb	r1, [r6, #8]
	bl _a021818
	b _a05B6D0
	add	r0, r0, #1
	strb	r0, [r6, #8]
	mov	r0, #0
	b _a05B6CC
	mov	r0, #2
	bl _a021818
	b _a05B6D0
	mov	r0, #2
	bl _a021818
	ldrb	r0, [r6, #8]
	cmp	r0, #15
	bls _a05B6E4
	mov	r0, #15
	strb	r0, [r6, #8]
	movw	r0, #511	@ 0x1ff
	pop	{r4, r5, r6, r7, r8, pc}
	addscs	lr, r5, r0, asr #18

/* ---- f_05B6F0 @ 0x05B6F0 (428 B) ---- */
	.section .t05B6F0,"ax",%progbits
	.global _f05B6F0
_f05B6F0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movw	r3, #511	@ 0x1ff
	ldr	r4, [pc, #380]	@ 0x5b87c
	mov	r2, #0
	ldr	ip, [pc, #376]	@ 0x5b880
	ldr	lr, [pc, #364]	@ 0x5b878
	ldr	fp, [pc, #372]	@ 0x5b884
	ldrh	sl, [r4]
	ldrh	r9, [ip]
	ldrh	r8, [r4, #2]
	ldrh	r7, [ip, #2]
	smull	r4, ip, lr, r2
	ldrh	r5, [fp]
	asr	r4, ip, #1
	sub	ip, r4, ip, asr #31
	mla	r4, ip, sl, r9
	rsb	ip, ip, #0
	add	ip, ip, ip, lsl #2
	add	ip, ip, r2
	uxth	r4, r4
	mla	ip, ip, r8, r7
	add	r5, r5, r4
	cmp	r4, r0
	uxth	r6, r5
	uxth	ip, ip
	ldrh	r5, [fp, #2]
	cmpls	r0, r6
	add	r5, r5, ip
	uxth	r5, r5
	bcs _a05B780
	cmp	r1, ip
	cmpcs	r5, r1
	bls _a05B780
	add	r2, r2, #416	@ 0x1a0
	uxth	r3, r2
	b _a05B78C
	add	r2, r2, #1
	cmp	r2, #10
	blt _a05B71C
	movw	r5, #511	@ 0x1ff
	ldr	r2, [pc, #240]	@ 0x5b888
	cmp	r3, r5
	ldr	r2, [r2, #4]
	bne _a05B7E0
	ldr	r4, [pc, #228]	@ 0x5b88c
	ldrh	ip, [r4]
	cmp	ip, r0
	bhi _a05B7E0
	ldrh	r6, [r2]
	add	ip, ip, r6
	cmp	r0, ip
	bhi _a05B7E0
	ldrh	ip, [r4, #2]
	cmp	ip, r1
	bhi _a05B7E0
	ldrh	r4, [r2, #2]
	add	ip, ip, r4
	cmp	ip, r1
	movwcs	r3, #426	@ 0x1aa
	bcs _a05B870
	cmp	r3, r5
	bne _a05B828
	ldr	r4, [pc, #160]	@ 0x5b890
	ldrh	ip, [r4]
	cmp	ip, r0
	bhi _a05B828
	ldrh	r6, [r2]
	add	ip, ip, r6
	cmp	r0, ip
	bhi _a05B828
	ldrh	ip, [r4, #2]
	cmp	ip, r1
	bhi _a05B828
	ldrh	r2, [r2, #2]
	add	r2, r2, ip
	cmp	r2, r1
	movwcs	r3, #427	@ 0x1ab
	bcs _a05B870
	cmp	r3, r5
	bne _a05B870
	ldr	ip, [pc, #92]	@ 0x5b894
	ldrh	r2, [ip]
	cmp	r2, r0
	bhi _a05B870
	ldr	r4, [pc, #80]	@ 0x5b898
	ldrh	r5, [r4]
	add	r2, r2, r5
	cmp	r0, r2
	bhi _a05B870
	ldrh	r0, [ip, #2]
	cmp	r0, r1
	bhi _a05B870
	ldrh	r2, [r4, #2]
	add	r0, r0, r2
	cmp	r1, r0
	movls	r3, #255	@ 0xff
	mov	r0, r3
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	strbtvs	r6, [r6], -r7, ror #12
	addcs	r0, r0, ip, lsl #13
	addcs	r0, r0, r8, lsl #13
	andscs	ip, r6, ip, ror #15
	addcs	r2, r0, ip, asr r6
	addcs	r0, r0, r0, lsr #13
	addcs	r0, r0, r4, lsr #13
	addcs	r0, r0, r4, ror r6
	addcs	r0, r0, r8, ror r6

/* ---- f_05B89C @ 0x05B89C (156 B) ---- */
	.section .t05B89C,"ax",%progbits
	.global _f05B89C
_f05B89C:
	push	{r4, r5, r6, r7, r8}
	movw	r8, #511	@ 0x1ff
	ldr	r2, [pc, #132]	@ 0x5b930
	mov	r7, #8
	ldr	r5, [pc, #120]	@ 0x5b92c
	ldrb	r2, [r2, #147]	@ 0x93
	cmp	r2, #1
	mov	r2, #0
	ldreq	r5, [pc, #112]	@ 0x5b934
	add	r3, r2, r2, lsl #2
	add	r3, r5, r3, lsl #1
	ldrh	r4, [r3]
	ldrh	ip, [r3, #4]
	cmp	r4, r0
	add	ip, ip, r4
	uxth	r6, ip
	ldrh	ip, [r3, #2]
	ldrh	r3, [r3, #6]
	cmpls	r0, r6
	add	r3, r3, ip
	uxth	r3, r3
	bcs _a05B910
	cmp	r1, ip
	cmpcs	r3, r1
	bls _a05B910
	add	r0, r2, r2, lsl #2
	add	r0, r5, r0, lsl #1
	ldrh	r8, [r0, #8]
	b _a05B920
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	cmp	r2, r7
	blt _a05B8C0
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8}
	bx	lr
	andscs	sp, r6, r8, asr r0
	addscs	ip, r5, r2, ror #22
	eorcs	r6, r6, ip, ror r8

/* ---- f_05B938 @ 0x05B938 (264 B) ---- */
	.section .t05B938,"ax",%progbits
	.global _f05B938
_f05B938:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r7, r0
	ldr	r9, [pc, #224]	@ 0x5ba28
	mov	r6, r1
	movw	r5, #511	@ 0x1ff
	add	r0, r9, #151	@ 0x97
	ldrb	r4, [r9, #148]	@ 0x94
	bl _a034940
	uxth	r8, r0
	add	r0, r9, #153	@ 0x99
	bl _a034940
	uxth	r0, r0
	cmp	r4, #2
	movhi	r5, #336	@ 0x150
	bhi _a05BA20
	ldr	r1, [pc, #176]	@ 0x5ba2c
	mov	r2, #0
	ldrb	sl, [r1, r4]
	cmp	sl, #0
	bls _a05BA1C
	ldr	r1, [pc, #160]	@ 0x5ba30
	ldr	r3, [pc, #164]	@ 0x5ba38
	ldr	ip, [pc, #164]	@ 0x5ba3c
	add	r9, r1, r4, lsl #3
	ldr	r1, [pc, #148]	@ 0x5ba34
	add	r1, r1, r4, lsl #2
	ldrh	r1, [r1, #2]
	add	r0, r0, r1
	ldrb	r1, [r3, r4]
	uxth	r3, r0
	ldr	r1, [ip, r1, lsl #2]
	ldrh	lr, [r1]
	ldrh	r1, [r1, #2]
	add	fp, r1, r3
	add	r1, r9, r2, lsl #2
	uxth	ip, r0
	ldrh	r1, [r1]
	add	r1, r1, r8
	uxth	r3, r1
	add	r1, lr, r3
	cmp	r3, r7
	uxth	r4, r1
	uxth	r1, fp
	cmpls	r7, r4
	bcs _a05BA00
	cmp	r6, ip
	cmpcs	r1, r6
	bls _a05BA00
	add	r5, r2, #336	@ 0x150
	b _a05BA10
	add	r1, r2, #1
	and	r2, r1, #255	@ 0xff
	cmp	sl, r2
	bhi _a05B9C0
	movw	r0, #511	@ 0x1ff
	cmp	r5, r0
	bne _a05BA20
	mov	r5, #255	@ 0xff
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	addscs	ip, r5, r2, ror #22
	/* 5BA2C: ldrdcs	r0, [r0], r0	@ <UNPREDICTABLE> */
	.word 0x208005D0
	ldrhcs	sp, [r6], -r4
	eorcs	r6, r6, sl, lsr #20
	/* 5BA38: ldrdcs	r0, [r0], r4 */
	.word 0x208005D4
	addcs	r2, r0, ip, asr r6

/* ---- f_05BA40 @ 0x05BA40 (340 B) ---- */
	.section .t05BA40,"ax",%progbits
	.global _f05BA40
_f05BA40:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	ldr	r5, [pc, #292]	@ 0x5bb74
	mov	r7, r1
	movw	r6, #511	@ 0x1ff
	ldrb	r0, [r5, #5]
	ubfx	r4, r0, #5, #1
	cmp	r4, #0
	bne _a05BA88
	ldrb	r0, [r5]
	cmp	r0, #55	@ 0x37
	beq _a05BA88
	mov	r3, #0
	ldr	r2, [pc, #252]	@ 0x5bb78
	mov	r0, r8
	bl _a05B474
	cmp	r0, r6
	bne _a05BA9C
	mov	r3, #0
	ldr	r2, [pc, #232]	@ 0x5bb7c
	mov	r1, r7
	mov	r0, r8
	bl _a05B474
	cmp	r0, r6
	bne _a05BAB8
	mov	r3, #0
	ldr	r2, [pc, #208]	@ 0x5bb80
	mov	r1, r7
	mov	r0, r8
	bl _a05B474
	cmp	r0, r6
	bne _a05BAD4
	mov	r3, #3
	ldr	r2, [pc, #184]	@ 0x5bb84
	mov	r1, r7
	mov	r0, r8
	bl _a05AE40
	cmp	r0, r6
	beq _a05BAFC
	ldrb	r1, [r5]
	cmp	r1, #48	@ 0x30
	bne _a05BAFC
	ldrb	r1, [r5, #147]	@ 0x93
	sub	r1, r1, #1
	cmp	r1, #3
	movwls	r0, #511	@ 0x1ff
	bls _a05BB04
	cmp	r0, r6
	bne _a05BB2C
	cmp	r4, #0
	bne _a05BB2C
	ldrb	r1, [r5]
	cmp	r1, #55	@ 0x37
	beq _a05BB2C
	mov	r3, #4
	ldr	r2, [pc, #100]	@ 0x5bb88
	mov	r1, r7
	mov	r0, r8
	bl _a05AE40
	ldr	r1, [pc, #88]	@ 0x5bb8c
	ldrb	r1, [r1]
	cmp	r1, #0
	bne _a05BB70
	cmp	r0, r6
	bne _a05BB50
	mov	r1, r7
	mov	r0, r8
	bl _a05B2D0
	cmp	r0, r6
	bne _a05BB70
	mov	r1, r7
	mov	r0, r8
	ldr	r2, [pc, #40]	@ 0x5bb90
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r3, #6
	b _a05AE40
	pop	{r4, r5, r6, r7, r8, pc}
	addscs	ip, r5, r2, ror #22
	andscs	r1, r9, r0, ror #3
	subcs	r4, r2, r8, lsr #23
	eorscs	r6, r4, ip, asr #23
	/* 5BB84: ldrdcs	r9, [r1], -r4	@ <UNPREDICTABLE> */
	.word 0x202195D4
	/* 5BB88: @ <UNDEFINED> instruction: 0x2016d4dc */
	.word 0x2016D4DC
	addcs	r0, r0, pc, lsl #8
	andscs	sp, r6, r4, lsl #15

/* ---- f_05BB94 @ 0x05BB94 (220 B) ---- */
	.section .t05BB94,"ax",%progbits
	.global _f05BB94
_f05BB94:
	push	{r4, r5, r6, r7, r8}
	cmp	r3, #1
	ldr	r6, [pc, #192]	@ 0x5bc64
	mov	r4, #0
	mov	ip, r4
	movw	r5, #511	@ 0x1ff
	moveq	ip, #50	@ 0x32
	ldrb	r7, [r6, #150]	@ 0x96
	ldrb	r6, [r6, #151]	@ 0x97
	and	r7, r7, #15
	and	r6, r6, #15
	beq _a05BBD4
	cmp	r3, #3
	bne _a05BBD4
	mov	r4, #50	@ 0x32
	mov	ip, r4
	cmp	r7, #3
	bne _a05BC58
	ldr	r7, [pc, #132]	@ 0x5bc68
	ldrh	r7, [r7, #2]
	cmp	r7, r1
	bhi _a05BC58
	add	r3, r3, r3, lsl #2
	ldrh	r7, [r2]
	add	r3, r2, r3, lsl #1
	ldrh	r2, [r2, #2]
	ldrh	r8, [r3]
	add	r7, r7, r8
	sub	r4, r7, r4
	ldrh	r7, [r3, #4]
	uxth	r4, r4
	add	ip, ip, r4
	cmp	r4, r0
	add	ip, ip, r7
	ldr	r7, [pc, #72]	@ 0x5bc6c
	uxth	ip, ip
	ldrh	r7, [r7, #2]
	cmpls	r0, ip
	mla	r2, r7, r6, r2
	ldrh	r6, [r3, #2]
	add	r2, r2, r6
	ldrh	r6, [r3, #6]
	uxth	r2, r2
	add	r6, r6, r2
	uxth	r6, r6
	bcs _a05BC58
	cmp	r2, r1
	cmpls	r1, r6
	ldrhcc	r5, [r3, #8]
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8}
	bx	lr
	addscs	ip, r5, r2, ror #22
	addcs	r0, r0, r8, lsl #11
	addcs	r0, r0, ip, asr #11

/* ---- f_05BC70 @ 0x05BC70 (272 B) ---- */
	.section .t05BC70,"ax",%progbits
	.global _f05BC70
_f05BC70:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, r1
	ldr	r9, [pc, #224]	@ 0x5bd60
	mov	r7, r0
	movw	r8, #511	@ 0x1ff
	ldrh	r1, [r9, #2]
	rsb	r0, r1, #480	@ 0x1e0
	cmp	r0, r4
	blt _a05BD34
	ldr	r0, [pc, #200]	@ 0x5bd64
	ldrh	r0, [r0, #2]
	cmp	r0, r4
	bhi _a05BD34
	sub	r0, r4, r0
	bl _a05435C
	and	r6, r0, #255	@ 0xff
	ldr	r1, [pc, #176]	@ 0x5bd68
	mov	r2, #4
	rsb	r0, r6, r6, lsl #4
	add	r0, r0, r0, lsl #1
	add	r0, r0, r1
	ldr	r1, [pc, #160]	@ 0x5bd6c
	add	r0, r0, #300	@ 0x12c
	/* 5BCCC: blx	0x53f58 */
	.word 0xFAFFE0A1
	cmp	r0, #0
	beq _a05BD3C
	ldr	r2, [pc, #148]	@ 0x5bd74
	ldr	r1, [pc, #140]	@ 0x5bd70
	ldrh	r3, [r2]
	ldrh	r2, [r2, #2]
	ldrh	r0, [r1]
	bfi	r5, r3, #0, #16
	ldrh	r1, [r1, #2]
	bfi	r5, r2, #16, #16
	ldrh	ip, [r9, #2]
	uxth	r2, r5
	add	r0, r0, r2
	cmp	r2, r7
	uxth	r3, r0
	lsr	r0, r5, #16
	mla	r0, ip, r6, r0
	cmpls	r7, r3
	uxth	r0, r0
	add	r1, r1, r0
	uxth	r1, r1
	bcs _a05BD34
	cmp	r0, r4
	cmpls	r4, r1
	addcc	r8, r6, #376	@ 0x178
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	ldr	r2, [pc, #56]	@ 0x5bd7c
	ldr	r1, [pc, #48]	@ 0x5bd78
	ldrh	r3, [r2]
	ldrh	r2, [r2, #2]
	ldrh	r0, [r1]
	bfi	r5, r3, #0, #16
	ldrh	r1, [r1, #2]
	bfi	r5, r2, #16, #16
	b _a05BCF8
	addcs	r0, r0, ip, asr #11
	addcs	r0, r0, r8, lsl #11
	addscs	ip, r5, r2, ror #22
	subcs	ip, r2, r0, lsr sp
	addcs	r3, r2, r8, ror #7
	addcs	r0, r0, r4, lsr #11
	addcs	r0, r0, r4, asr #11
	addcs	r0, r0, r0, asr #11

/* ---- f_05BD80 @ 0x05BD80 (284 B) ---- */
	.section .t05BD80,"ax",%progbits
	.global _f05BD80
_f05BD80:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r1
	ldr	r3, [pc, #244]	@ 0x5be84
	cmp	r2, #1
	mov	sl, r0
	movw	r0, #511	@ 0x1ff
	add	r5, r3, #148	@ 0x94
	ldrb	r1, [r3, #151]	@ 0x97
	beq _a05BDD8
	cmp	r2, #2
	beq _a05BDF4
	cmp	r2, #3
	beq _a05BE10
	cmp	r2, #4
	bne _a05BDD4
	mov	r3, #5
	ldr	r2, [pc, #192]	@ 0x5be88
	mov	r1, r9
	mov	r0, sl
	str	r5, [sp]
	bl _a05BE9C
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r2, [pc, #172]	@ 0x5be8c
	mov	r3, #4
	mov	r1, r9
	mov	r0, sl
	str	r5, [sp]
	bl _a05BE9C
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r2, [pc, #148]	@ 0x5be90
	mov	r3, #3
	mov	r1, r9
	mov	r0, sl
	str	r5, [sp]
	bl _a05BE9C
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	cmp	r1, #1
	ldr	r3, [pc, #120]	@ 0x5be94
	movne	r2, #0
	moveq	r2, #1
	mov	r4, #0
	movw	r8, #511	@ 0x1ff
	add	r2, r2, r2, lsl #2
	add	r7, r3, r2, lsl #3
	ldr	r2, [pc, #96]	@ 0x5be98
	add	r6, r2, r1, lsl #2
	ldrb	r1, [r6, r4]
	cmp	r1, #1
	bne _a05BE70
	mov	r3, #0
	ldrb	r0, [r5]
	mov	r1, r9
	cmp	r0, r4
	add	r0, r4, r4, lsl #2
	ldrbeq	r3, [r5, #1]
	add	r2, r7, r0, lsl #1
	mov	r0, sl
	bl _a05B474
	cmp	r0, r8
	bne _a05BDD4
	add	r1, r4, #1
	and	r4, r1, #255	@ 0xff
	cmp	r4, #4
	bcc _a05BE38
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addscs	ip, r5, r2, ror #22
	eorcs	ip, fp, r6, asr #9
	eorcs	ip, fp, r0, lsl #9
	eorcs	ip, fp, r8, lsr #9
	andscs	sp, r6, r4, lsl #10
	/* 5BE98: @ <UNDEFINED> instruction: 0x2016d5b4 */
	.word 0x2016D5B4

/* ---- f_05BE9C @ 0x05BE9C (156 B) ---- */
	.section .t05BE9C,"ax",%progbits
	.global _f05BE9C
_f05BE9C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp}
	cmp	r3, #0
	movw	sl, #511	@ 0x1ff
	mov	ip, #0
	ldr	r7, [sp, #32]
	ldrbgt	r9, [r7]
	ble _a05BF2C
	add	r4, ip, ip, lsl #2
	add	r4, r2, r4, lsl #1
	cmp	r9, ip
	ldrh	r6, [r4]
	ldrh	r5, [r4, #4]
	add	r5, r5, r6
	uxth	r8, r5
	ldrh	r5, [r4, #2]
	ldrh	r4, [r4, #6]
	add	r4, r4, r5
	uxth	r4, r4
	bne _a05BEF4
	ldrb	fp, [r7, #1]
	cmp	fp, #1
	moveq	r5, #0
	cmp	r6, r0
	cmpls	r0, r8
	bcs _a05BF1C
	cmp	r1, r5
	cmpcs	r4, r1
	bls _a05BF1C
	add	r0, ip, ip, lsl #2
	add	r0, r2, r0, lsl #1
	ldrh	sl, [r0, #8]
	b _a05BF2C
	add	ip, ip, #1
	and	ip, ip, #255	@ 0xff
	cmp	ip, r3
	blt _a05BEB8
	mov	r0, sl
	pop	{r4, r5, r6, r7, r8, r9, sl, fp}
	bx	lr

/* ---- f_05BF38 @ 0x05BF38 (360 B) ---- */
	.section .t05BF38,"ax",%progbits
	.global _f05BF38
_f05BF38:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movw	r3, #511	@ 0x1ff
	ldr	r2, [pc, #316]	@ 0x5c084
	mov	fp, r3
	ldrb	r7, [r2, #1]
	cmp	r7, #1
	bne _a05BFCC
	mov	r2, #0
	ldr	r9, [pc, #296]	@ 0x5c088
	ldr	sl, [pc, #300]	@ 0x5c090
	ldr	lr, [pc, #292]	@ 0x5c08c
	ldrh	ip, [r9]
	ldrh	r4, [sl]
	add	r8, r4, ip
	ldrh	r5, [lr, #2]
	ldrh	ip, [r9, #2]
	ldrh	r6, [sl, #2]
	mla	ip, r5, r2, ip
	ldrh	r4, [r9]
	uxth	r5, r8
	uxth	ip, ip
	cmp	r4, r0
	cmpls	r0, r5
	add	r6, r6, ip
	uxth	r6, r6
	bcs _a05BFB4
	cmp	r1, ip
	cmpcs	r6, r1
	bls _a05BFB4
	add	r3, r2, #336	@ 0x150
	b _a05BFC4
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	cmp	r2, #4
	bls _a05BF70
	cmp	r7, #1
	beq _a05BFD4
	cmp	r7, #2
	bne _a05C074
	cmp	r3, fp
	ldr	r2, [pc, #180]	@ 0x5c094
	ldr	r2, [r2, #8]
	bne _a05C028
	ldr	r4, [pc, #172]	@ 0x5c098
	ldrh	r5, [r2]
	ldrh	ip, [r4]
	ldrh	r4, [r4, #2]
	ldrh	r6, [r2, #2]
	add	r5, r5, ip
	cmp	ip, r0
	uxth	r5, r5
	add	r6, r6, r4
	uxth	r6, r6
	cmpls	r0, r5
	bcs _a05C028
	cmp	r1, r4
	bcc _a05C028
	cmp	r1, r6
	movwcc	r3, #346	@ 0x15a
	bcc _a05C07C
	cmp	r3, fp
	bne _a05C074
	ldr	ip, [pc, #100]	@ 0x5c09c
	ldrh	r5, [r2]
	ldrh	r2, [r2, #2]
	ldrh	r4, [ip]
	ldrh	ip, [ip, #2]
	add	r5, r5, r4
	cmp	r4, r0
	add	r2, r2, ip
	uxth	r5, r5
	uxth	r2, r2
	cmpls	r0, r5
	bcs _a05C074
	cmp	r1, ip
	bcc _a05C074
	cmp	r1, r2
	movwcc	r3, #347	@ 0x15b
	bcc _a05C07C
	cmp	r3, fp
	moveq	r3, #255	@ 0xff
	mov	r0, r3
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	umullscs	ip, r5, sp, sp
	eorscs	r2, fp, r4, lsr r6
	eorscs	r2, fp, ip, lsr r6
	eorscs	r2, fp, r8, lsr r6
	addcs	r2, r0, ip, asr r6
	eorscs	r2, fp, r0, asr #12
	eorscs	r2, fp, r4, asr #12

/* ---- f_05C0A0 @ 0x05C0A0 (368 B) ---- */
	.section .t05C0A0,"ax",%progbits
	.global _f05C0A0
_f05C0A0:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	cmp	r0, #4
	ldr	r8, [pc, #204]	@ 0x5c17c
	mov	r9, #1
	ldrcc	pc, [pc, r0, lsl #2]
	b _a05C10C
	andscs	ip, r5, r8, asr #1
	ldrsbcs	ip, [r5], -r8
	andscs	ip, r5, r8, ror #1
	ldrshcs	ip, [r5], -r8
	mov	r0, #600	@ 0x258
	strh	r0, [r8, #2]
	mov	r0, #20
	b _a05C104
	movw	r0, #450	@ 0x1c2
	strh	r0, [r8, #2]
	mov	r0, #15
	b _a05C104
	mov	r0, #300	@ 0x12c
	strh	r0, [r8, #2]
	mov	r0, #10
	b _a05C104
	mov	r0, #150	@ 0x96
	strh	r0, [r8, #2]
	mov	r0, #5
	strh	r0, [r8, #6]
	b _a05C118
	mov	r0, #30
	strh	r0, [r8, #2]
	strh	r9, [r8, #6]
	mov	r4, #1
	ldr	r7, [pc, #92]	@ 0x5c180
	mov	sl, #0
	strb	r9, [r7]
	ldrh	r6, [r8, #2]
	cmp	r6, #1
	ble _a05C174
	mov	r0, #100	@ 0x64
	mov	r1, r6
	mul	r0, r4, r0
	bl _a05435C
	mov	r5, r0
	sub	r0, r4, #1
	mov	r1, #100	@ 0x64
	mul	r0, r0, r1
	mov	r1, r6
	bl _a05435C
	cmp	r5, r0
	strbgt	r9, [r7, r4]
	strble	sl, [r7, r4]
	add	r4, r4, #1
	cmp	r4, r6
	blt _a05C134
	strh	sl, [r8, #4]
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	addcs	r4, r3, r8, asr #22
	addscs	lr, r5, r8, ror #13
	ldr	r1, [pc, #128]	@ 0x5c20c
	cmp	r0, #11
	ldrcc	pc, [pc, r0, lsl #2]
	b _a05C1D4
	andscs	ip, r5, r0, asr #3
	andscs	ip, r5, r0, asr #3
	/* 5C19C: @ <UNDEFINED> instruction: 0x2015c1f4 */
	.word 0x2015C1F4
	andscs	ip, r5, r4, lsl #4
	/* 5C1A4: @ <UNDEFINED> instruction: 0x2015c1d4 */
	.word 0x2015C1D4
	/* 5C1A8: @ <UNDEFINED> instruction: 0x2015c1dc */
	.word 0x2015C1DC
	andscs	ip, r5, r4, ror #3
	andscs	ip, r5, ip, ror #3
	/* 5C1B4: @ <UNDEFINED> instruction: 0x2015c1f4 */
	.word 0x2015C1F4
	/* 5C1B8: @ <UNDEFINED> instruction: 0x2015c1fc */
	.word 0x2015C1FC
	andscs	ip, r5, r4, lsl #4
	movw	r0, #46527	@ 0xb5bf
	strh	r0, [r1]
	bx	lr
	strh	r0, [r1]
	bx	lr
	movw	r0, #46527	@ 0xb5bf
	b _a05C1CC
	movw	r0, #64950	@ 0xfdb6
	b _a05C1CC
	movw	r0, #59167	@ 0xe71f
	b _a05C1CC
	movw	r0, #65055	@ 0xfe1f
	b _a05C1CC
	movw	r0, #65535	@ 0xffff
	b _a05C1CC
	movw	r0, #28653	@ 0x6fed
	b _a05C1CC
	movw	r0, #65264	@ 0xfef0
	b _a05C1CC
	addcs	r4, r3, r8, asr #22

/* ---- f_05C210 @ 0x05C210 (132 B) ---- */
	.section .t05C210,"ax",%progbits
	.global _f05C210
_f05C210:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [pc, #112]	@ 0x5c290
	sub	sp, sp, #12
	ldr	r0, [r0]
	bl _a031DAC
	movw	r8, #325	@ 0x145
	mov	r7, r0
	mov	r6, #39	@ 0x27
	mov	r5, #79	@ 0x4f
	movw	r9, #365	@ 0x16d
	movw	r3, #391	@ 0x187
	movw	r2, #405	@ 0x195
	mov	r1, r8
	str	r4, [sp]
	bl _a05CB6C
	bl _a021394
	movw	r3, #391	@ 0x187
	movw	r2, #405	@ 0x195
	mov	r1, r9
	mov	r0, r7
	str	r6, [sp]
	bl _a05C918
	mov	r3, #0
	mov	r2, #4
	mov	r1, r8
	mov	r0, r7
	str	r4, [sp, #4]
	str	r5, [sp]
	bl _a05C52C
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	addcs	r4, r3, r8, lsr #24

/* ---- f_05C294 @ 0x05C294 (228 B) ---- */
	.section .t05C294,"ax",%progbits
	.global _f05C294
_f05C294:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #196]	@ 0x5c368
	sub	sp, sp, #12
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r4, #0
	mov	r7, r0
	ldr	r0, [pc, #172]	@ 0x5c36c
	movne	r1, #3
	moveq	r1, #0
	movne	r4, #133	@ 0x85
	moveq	r4, #100	@ 0x64
	movw	r3, #791	@ 0x317
	add	r0, r0, r1, lsl #1
	ldrh	r2, [r0]
	movw	r0, #402	@ 0x192
	sub	r5, r0, r4
	str	r1, [sp, #4]
	str	r6, [sp, #8]
	sub	r0, r5, r2
	str	r2, [sp]
	sub	r0, r0, #1
	mov	r2, #4
	uxth	r1, r0
	mov	r0, r7
	bl _a05CA5C
	mov	r1, r6
	ldr	r6, [pc, #96]	@ 0x5c370
	ldrh	r0, [r6, #6]
	bl _a033804
	ldrh	r1, [r6, #4]
	ldr	r0, [pc, #84]	@ 0x5c374
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	beq _a05C330
	ldrh	r0, [r6, #6]
	bl _a0338D0
	ldrh	r0, [r6, #4]
	ldrh	r1, [r6, #2]
	add	r0, r0, #1
	uxth	r0, r0
	bl _a055148
	strh	r1, [r6, #4]
	movw	r3, #791	@ 0x317
	mov	r2, #4
	mov	r1, r5
	mov	r0, r7
	str	r4, [sp]
	bl _a05C978
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}
	addcs	r4, r3, r8, lsr #24
	eorscs	sp, sl, r4, asr r5
	addcs	r4, r3, r8, asr #22
	addscs	lr, r5, r8, ror #13

/* ---- f_05C378 @ 0x05C378 (108 B) ---- */
	.section .t05C378,"ax",%progbits
	.global _f05C378
_f05C378:
	push	{r4, r5, lr}
	mov	r5, r0
	ldr	r0, [pc, #88]	@ 0x5c3e0
	sub	sp, sp, #20
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r5, #0
	mov	ip, r0
	mov	r1, #8
	movne	r0, #240	@ 0xf0
	moveq	r0, #186	@ 0xba
	mov	r2, #30
	strd	r0, [sp]
	movne	r0, #240	@ 0xf0
	moveq	r0, #186	@ 0xba
	movw	r1, #402	@ 0x192
	sub	r1, r1, r0
	str	r2, [sp, #12]
	movw	r3, #791	@ 0x317
	mov	r2, #4
	mov	r0, ip
	str	r4, [sp, #8]
	bl _a05C5E8
	add	sp, sp, #20
	pop	{r4, r5, pc}
	addcs	r4, r3, r8, lsr #24

/* ---- f_05C3E4 @ 0x05C3E4 (224 B) ---- */
	.section .t05C3E4,"ax",%progbits
	.global _f05C3E4
_f05C3E4:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #192]	@ 0x5c4b4
	sub	sp, sp, #12
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r4, #0
	mov	r7, r0
	ldr	r0, [pc, #168]	@ 0x5c4b8
	movne	r1, #7
	moveq	r1, #6
	movne	r4, #75	@ 0x4b
	moveq	r4, #42	@ 0x2a
	movw	r3, #791	@ 0x317
	add	r0, r0, r1, lsl #1
	rsb	r5, r4, #284	@ 0x11c
	ldrh	r2, [r0]
	str	r1, [sp, #4]
	str	r6, [sp, #8]
	sub	r0, r5, r2
	str	r2, [sp]
	sub	r0, r0, #1
	mov	r2, #4
	uxth	r1, r0
	mov	r0, r7
	bl _a05CA5C
	mov	r1, r6
	ldr	r6, [pc, #96]	@ 0x5c4bc
	ldrh	r0, [r6, #6]
	bl _a033804
	ldrh	r1, [r6, #4]
	ldr	r0, [pc, #84]	@ 0x5c4c0
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	beq _a05C47C
	ldrh	r0, [r6, #6]
	bl _a0338D0
	ldrh	r0, [r6, #4]
	ldrh	r1, [r6, #2]
	add	r0, r0, #1
	uxth	r0, r0
	bl _a055148
	strh	r1, [r6, #4]
	movw	r3, #791	@ 0x317
	mov	r2, #4
	mov	r1, r5
	mov	r0, r7
	str	r4, [sp]
	bl _a05C978
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}
	addcs	r4, r3, r8, lsr #24
	eorscs	sp, sl, r4, asr r5
	addcs	r4, r3, r8, asr #22
	addscs	lr, r5, r8, ror #13

/* ---- f_05C4C4 @ 0x05C4C4 (104 B) ---- */
	.section .t05C4C4,"ax",%progbits
	.global _f05C4C4
_f05C4C4:
	push	{r4, r5, lr}
	mov	r5, r0
	ldr	r0, [pc, #84]	@ 0x5c528
	sub	sp, sp, #20
	mov	r4, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r5, #0
	mov	ip, r0
	mov	r1, #9
	movne	r0, #144	@ 0x90
	moveq	r0, #80	@ 0x50
	mov	r2, #15
	strd	r0, [sp]
	movne	r0, #144	@ 0x90
	moveq	r0, #80	@ 0x50
	str	r2, [sp, #12]
	rsb	r1, r0, #284	@ 0x11c
	movw	r3, #791	@ 0x317
	mov	r2, #4
	mov	r0, ip
	str	r4, [sp, #8]
	bl _a05C5E8
	add	sp, sp, #20
	pop	{r4, r5, pc}
	addcs	r4, r3, r8, lsr #24

/* ---- f_05C52C @ 0x05C52C (188 B) ---- */
	.section .t05C52C,"ax",%progbits
	.global _f05C52C
_f05C52C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	mov	r0, #800	@ 0x320
	sub	sp, sp, #788	@ 0x314
	mov	r5, r2
	mov	r6, #0
	mul	r9, r1, r0
	ldr	r2, [sp, #828]	@ 0x33c
	mov	r1, sp
	ldr	r8, [sp, #824]	@ 0x338
	mov	r0, r2
	bl _a0213A8
	movw	r0, #391	@ 0x187
	add	ip, r5, r0
	cmp	r5, ip
	bge _a05C5E0
	mov	r3, sp
	movw	r0, #1631	@ 0x65f
	mov	sl, #0
	cmp	r8, #1
	mov	r4, r9
	mov	r1, #1
	addge	r2, r3, r6, lsl #1
	blt _a05C5D0
	ldrb	fp, [r2, #1]
	cmp	fp, r1
	bgt _a05C5B4
	ldrb	fp, [r3, r6, lsl #1]
	cmp	r1, fp
	bgt _a05C5B4
	add	fp, r5, r4
	add	fp, r7, fp, lsl #1
	strh	r0, [fp]
	b _a05C5C0
	add	fp, r5, r4
	add	fp, r7, fp, lsl #1
	strh	sl, [fp]
	add	r1, r1, #1
	cmp	r1, r8
	add	r4, r4, #800	@ 0x320
	ble _a05C58C
	add	r5, r5, #1
	cmp	r5, ip
	add	r6, r6, #1
	blt _a05C578
	add	sp, sp, #788	@ 0x314
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_05C5E8 @ 0x05C5E8 (360 B) ---- */
	.section .t05C5E8,"ax",%progbits
	.global _f05C5E8
_f05C5E8:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	sub	sp, sp, #1024	@ 0x400
	mov	r9, r1
	sub	sp, sp, #740	@ 0x2e4
	mov	r8, r3
	mov	r6, r2
	mov	r1, sp
	ldr	r4, [sp, #1800]	@ 0x708
	ldr	r5, [sp, #1812]	@ 0x714
	ldr	sl, [sp, #1808]	@ 0x710
	ldr	r0, [sp, #1804]	@ 0x70c
	bl _a033838
	mov	fp, r0
	ldr	r0, [sp, #1804]	@ 0x70c
	bl _a033854
	ldr	lr, [fp, #4]
	cmp	r4, #0
	ldr	fp, [r0, #4]
	add	r2, sp, r6
	ldrh	r0, [sl]
	sub	r1, r0, r6
	ldrh	r0, [sl, #2]
	add	r3, r0, r1
	mov	r0, #0
	ble _a05C674
	mul	ip, r0, r5
	add	ip, lr, ip, lsl #1
	ldrh	sl, [ip]
	add	ip, sp, #800	@ 0x320
	add	ip, ip, r0, lsl #1
	add	r0, r0, #1
	cmp	r4, r0
	strh	sl, [ip]
	bgt _a05C650
	cmp	r4, #0
	mov	r0, #0
	add	ip, sp, #1280	@ 0x500
	ble _a05C6A4
	mul	sl, r0, r5
	add	lr, ip, r0, lsl #1
	add	r0, r0, #1
	cmp	r4, r0
	add	sl, fp, sl, lsl #1
	ldrh	sl, [sl]
	strh	sl, [lr]
	bgt _a05C684
	cmp	r8, #0
	mov	r0, #0
	ble _a05C744
	mov	sl, #800	@ 0x320
	ldrb	ip, [r2, r0]
	cmp	r1, r0
	cmple	r0, r3
	sub	r5, r4, ip
	add	ip, r9, r5
	mul	ip, ip, sl
	bge _a05C704
	cmp	r5, r4
	addlt	fp, sp, #1280	@ 0x500
	bge _a05C734
	add	sl, fp, r5, lsl #1
	add	r5, r5, #1
	cmp	r5, r4
	ldrh	sl, [sl]
	add	lr, r6, ip
	add	ip, ip, #800	@ 0x320
	add	lr, r7, lr, lsl #1
	strh	sl, [lr]
	blt _a05C6DC
	b _a05C734
	cmp	r4, r5
	addgt	fp, sp, #800	@ 0x320
	ble _a05C734
	add	sl, fp, r5, lsl #1
	add	lr, r6, ip
	add	r5, r5, #1
	add	ip, ip, #800	@ 0x320
	ldrh	sl, [sl]
	add	lr, r7, lr, lsl #1
	cmp	r5, r4
	strh	sl, [lr]
	blt _a05C710
	add	r0, r0, #1
	add	r6, r6, #1
	cmp	r0, r8
	blt _a05C6B0
	add	sp, sp, #1024	@ 0x400
	add	sp, sp, #740	@ 0x2e4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_05C750 @ 0x05C750 (228 B) ---- */
	.section .t05C750,"ax",%progbits
	.global _f05C750
_f05C750:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #196]	@ 0x5c824
	sub	sp, sp, #12
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r4, #0
	mov	r7, r0
	ldr	r0, [pc, #172]	@ 0x5c828
	movne	r1, #4
	moveq	r1, #1
	movne	r4, #63	@ 0x3f
	moveq	r4, #60	@ 0x3c
	movw	r3, #791	@ 0x317
	add	r0, r0, r1, lsl #1
	ldrh	r2, [r0]
	movw	r0, #402	@ 0x192
	sub	r5, r0, r4
	str	r1, [sp, #4]
	str	r6, [sp, #8]
	sub	r0, r5, r2
	str	r2, [sp]
	sub	r0, r0, #1
	mov	r2, #4
	uxth	r1, r0
	mov	r0, r7
	bl _a05CA5C
	mov	r1, r6
	ldr	r6, [pc, #96]	@ 0x5c82c
	ldrh	r0, [r6, #6]
	bl _a033804
	ldrh	r1, [r6, #4]
	ldr	r0, [pc, #84]	@ 0x5c830
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	beq _a05C7EC
	ldrh	r0, [r6, #6]
	bl _a0338D0
	ldrh	r0, [r6, #4]
	ldrh	r1, [r6, #2]
	add	r0, r0, #1
	uxth	r0, r0
	bl _a055148
	strh	r1, [r6, #4]
	movw	r3, #791	@ 0x317
	mov	r2, #4
	mov	r1, r5
	mov	r0, r7
	str	r4, [sp]
	bl _a05C978
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}
	addcs	r4, r3, r8, lsr #24
	eorscs	sp, sl, r4, asr r5
	addcs	r4, r3, r8, asr #22
	addscs	lr, r5, r8, ror #13

/* ---- f_05C834 @ 0x05C834 (228 B) ---- */
	.section .t05C834,"ax",%progbits
	.global _f05C834
_f05C834:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [pc, #196]	@ 0x5c908
	sub	sp, sp, #12
	mov	r6, r1
	ldr	r0, [r0]
	bl _a031DAC
	cmp	r4, #0
	mov	r7, r0
	ldr	r0, [pc, #172]	@ 0x5c90c
	movne	r1, #5
	moveq	r1, #2
	movne	r4, #213	@ 0xd5
	moveq	r4, #140	@ 0x8c
	movw	r3, #791	@ 0x317
	add	r0, r0, r1, lsl #1
	ldrh	r2, [r0]
	movw	r0, #402	@ 0x192
	sub	r5, r0, r4
	str	r1, [sp, #4]
	str	r6, [sp, #8]
	sub	r0, r5, r2
	str	r2, [sp]
	sub	r0, r0, #1
	mov	r2, #4
	uxth	r1, r0
	mov	r0, r7
	bl _a05CA5C
	mov	r1, r6
	ldr	r6, [pc, #96]	@ 0x5c910
	ldrh	r0, [r6, #6]
	bl _a033804
	ldrh	r1, [r6, #4]
	ldr	r0, [pc, #84]	@ 0x5c914
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	beq _a05C8D0
	ldrh	r0, [r6, #6]
	bl _a0338D0
	ldrh	r0, [r6, #4]
	ldrh	r1, [r6, #2]
	add	r0, r0, #1
	uxth	r0, r0
	bl _a055148
	strh	r1, [r6, #4]
	movw	r3, #791	@ 0x317
	mov	r2, #4
	mov	r1, r5
	mov	r0, r7
	str	r4, [sp]
	bl _a05C978
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}
	addcs	r4, r3, r8, lsr #24
	eorscs	sp, sl, r4, asr r5
	addcs	r4, r3, r8, asr #22
	addscs	lr, r5, r8, ror #13

/* ---- f_05C918 @ 0x05C918 (96 B) ---- */
	.section .t05C918,"ax",%progbits
	.global _f05C918
_f05C918:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r0
	sub	sp, sp, #12
	mov	r6, r3
	mov	r8, r2
	mov	r7, r1
	ldr	r0, [sp, #40]	@ 0x28
	subs	r4, r0, #1
	movpl	r5, #1
	bmi _a05C970
	mov	r0, r4
	bl _a02139C
	add	r1, r7, r4
	mov	r3, r0
	mov	r2, r8
	mov	r0, r9
	uxth	r1, r1
	str	r5, [sp, #4]
	str	r6, [sp]
	bl _a034A04
	subs	r4, r4, #1
	bpl _a05C940
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_05C978 @ 0x05C978 (228 B) ---- */
	.section .t05C978,"ax",%progbits
	.global _f05C978
_f05C978:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r3
	sub	sp, sp, #12
	mov	r9, r2
	mov	r6, r1
	mov	fp, r0
	ldr	r4, [sp, #48]	@ 0x30
	mov	sl, #1
	tst	r4, #1
	beq _a05C9CC
	lsr	r7, r4, #1
	mov	r0, r7
	bl _a0338F0
	add	r3, r0, r9, lsl #1
	add	r0, r6, r7, lsl #1
	mov	r2, r9
	str	r5, [sp]
	uxth	r1, r0
	mov	r0, fp
	str	sl, [sp, #4]
	bl _a034A04
	mvn	r0, #0
	mov	r3, r5
	add	r4, r0, r4, lsr #1
	mov	r0, #0
	str	r0, [sp, #4]
	sub	r0, r6, #1
	mov	r2, r9
	str	sl, [sp]
	uxth	r1, r0
	mov	r0, fp
	bl _a034F74
	cmp	r4, #0
	blt _a05CA54
	mov	r0, r4
	bl _a0338F0
	add	r8, r6, r4, lsl #1
	add	r7, r0, r9, lsl #1
	mov	r3, r7
	mov	r2, r9
	uxth	r1, r8
	mov	r0, fp
	str	r5, [sp]
	str	sl, [sp, #4]
	bl _a034A04
	add	r0, r8, #1
	mov	r3, r7
	mov	r2, r9
	str	r5, [sp]
	uxth	r1, r0
	mov	r0, fp
	str	sl, [sp, #4]
	bl _a034A04
	subs	r4, r4, #1
	bpl _a05CA00
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_05CA5C @ 0x05CA5C (272 B) ---- */
	.section .t05CA5C,"ax",%progbits
	.global _f05CA5C
_f05CA5C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r0
	sub	sp, sp, #804	@ 0x324
	mov	r7, r1
	mov	r9, r3
	mov	r4, r2
	ldr	r0, [sp, #844]	@ 0x34c
	mov	r1, sp
	ldr	sl, [sp, #848]	@ 0x350
	ldr	r5, [sp, #840]	@ 0x348
	bl _a033838
	ldrh	r1, [sl]
	add	r9, r9, r4
	cmp	r9, r4
	add	r0, sp, r4
	mov	ip, #0
	sub	r8, r1, r4
	ldrh	r1, [sl, #2]
	add	r1, r1, r8
	str	r1, [sp, #800]	@ 0x320
	ble _a05CB60
	mov	r1, #800	@ 0x320
	mov	sl, #0
	mul	fp, r7, r1
	ldr	r1, [pc, #164]	@ 0x5cb68
	ldrh	r3, [r1]
	cmp	r8, ip
	mov	r1, fp
	bgt _a05CB18
	ldr	r2, [sp, #800]	@ 0x320
	cmp	r2, ip
	ble _a05CB18
	cmp	r5, #0
	mov	r2, #0
	ble _a05CB50
	ldrb	r7, [r0, ip]
	sub	lr, r5, r2
	add	r2, r2, #1
	cmp	r7, lr
	add	r7, r4, r1
	add	r1, r1, #800	@ 0x320
	add	r7, r6, r7, lsl #1
	strhge	r3, [r7]
	strhlt	sl, [r7]
	cmp	r2, r5
	blt _a05CAE8
	b _a05CB50
	cmp	r5, #0
	mov	r2, #0
	ble _a05CB50
	sub	lr, r5, r2
	ldrb	r7, [r0, ip]
	add	r2, r2, #1
	cmp	r7, lr
	add	r7, r4, r1
	add	r1, r1, #800	@ 0x320
	add	r7, r6, r7, lsl #1
	strhge	r3, [r7]
	strhlt	sl, [r7]
	cmp	r2, r5
	blt _a05CB24
	add	r4, r4, #1
	cmp	r4, r9
	add	ip, ip, #1
	blt _a05CAC4
	add	sp, sp, #804	@ 0x324
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r4, r3, r8, asr #22

/* ---- f_05CB6C @ 0x05CB6C (536 B) ---- */
	.section .t05CB6C,"ax",%progbits
	.global _f05CB6C
_f05CB6C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	sub	sp, sp, #396	@ 0x18c
	mov	r4, r1
	mov	r7, r3
	mov	r6, r2
	ldr	r0, [sp, #432]	@ 0x1b0
	mov	r1, sp
	bl _a021364
	subs	r8, r0, #0
	mov	r0, #800	@ 0x320
	mul	ip, r4, r0
	mov	r4, #0
	ble _a05CC00
	mov	r9, sp
	movw	r0, #21147	@ 0x529b
	mov	sl, #0
	add	r2, r7, r6
	mov	r1, r6
	mov	r3, #0
	cmp	r2, r1
	subgt	r7, r8, r4
	ble _a05CBF0
	ldrb	fp, [r9, r3]
	add	r3, r3, #1
	cmp	fp, r7
	add	fp, r1, ip
	add	r1, r1, #1
	add	fp, r5, fp, lsl #1
	strhge	r0, [fp]
	strhlt	sl, [fp]
	cmp	r2, r1
	bgt _a05CBC8
	add	r4, r4, #1
	cmp	r8, r4
	add	ip, ip, #800	@ 0x320
	bgt _a05CBB4
	add	sp, sp, #396	@ 0x18c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldrb	r0, [r1, #147]	@ 0x93
	cmp	r0, #3
	bhi _a05CC30
	ldrb	r0, [r1, #148]	@ 0x94
	cmp	r0, #4
	bhi _a05CC30
	ldrb	r0, [r1, #149]	@ 0x95
	cmp	r0, #1
	movls	r0, #1
	bls _a05CC34
	mov	r0, #0
	bx	lr
	ldrb	r0, [r1, #147]	@ 0x93
	cmp	r0, #64	@ 0x40
	ldrcc	pc, [pc, r0, lsl #2]
	b _a05CD50
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r0, asr sp
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	andscs	ip, r5, r8, asr #26
	mov	r0, #1
	bx	lr
	mov	r0, #0
	bx	lr
	ldrb	r0, [r1, #1]
	cmp	r0, #1
	movhi	r0, #0
	movls	r0, #1
	bx	lr
	ldrb	r0, [r1, #147]	@ 0x93
	and	r0, r0, #15
	cmp	r0, #8
	movhi	r0, #0
	movls	r0, #1
	bx	lr

/* ---- f_05CD84 @ 0x05CD84 (24 B) ---- */
	.section .t05CD84,"ax",%progbits
	.global _f05CD84
_f05CD84:
	push	{r4, lr}
	add	r1, r1, #15
	bl _a05CFC4
	cmp	r0, #0
	movne	r0, #1
	pop	{r4, pc}

/* ---- f_05CD9C @ 0x05CD9C (204 B) ---- */
	.section .t05CD9C,"ax",%progbits
	.global _f05CD9C
_f05CD9C:
	push	{r4, lr}
	mov	r4, r1
	ldrb	r0, [r1, #2]
	bl _a034928
	cmp	r0, #99	@ 0x63
	bgt _a05CE10
	ldrb	r0, [r4, #3]
	bl _a034928
	ands	r0, r0, #255	@ 0xff
	beq _a05CE10
	cmp	r0, #12
	bhi _a05CE10
	ldrb	r0, [r4, #4]
	bl _a034928
	ands	r0, r0, #255	@ 0xff
	beq _a05CE10
	cmp	r0, #31
	bhi _a05CE10
	ldrb	r0, [r4, #5]
	bl _a034928
	and	r0, r0, #255	@ 0xff
	cmp	r0, #23
	bhi _a05CE10
	ldrb	r0, [r4, #6]
	bl _a034928
	and	r0, r0, #255	@ 0xff
	cmp	r0, #59	@ 0x3b
	movls	r0, #1
	bls _a05CE14
	mov	r0, #0
	pop	{r4, pc}
	ldrb	r0, [r1, #147]	@ 0x93
	tst	r0, #64	@ 0x40
	ldrb	r0, [r1, #148]	@ 0x94
	beq _a05CE38
	lsr	r0, r0, #4
	cmp	r0, #5
	bls _a05CE4C
	b _a05CE44
	and	r0, r0, #15
	cmp	r0, #3
	bls _a05CE4C
	mov	r0, #0
	bx	lr
	mov	r0, #1
	bx	lr
	ldrb	r0, [r1, #147]	@ 0x93
	cmp	r0, #11
	movhi	r0, #0
	movls	r0, #1
	bx	lr

/* ---- f_05CE68 @ 0x05CE68 (104 B) ---- */
	.section .t05CE68,"ax",%progbits
	.global _f05CE68
_f05CE68:
	push	{r4, lr}
	ldrb	r0, [r1, #175]	@ 0xaf
	cmp	r0, #10
	bhi _a05CEB4
	ldrb	r0, [r1, #176]	@ 0xb0
	cmp	r0, #10
	bhi _a05CEB4
	ldrb	r0, [r1, #178]	@ 0xb2
	cmp	r0, #100	@ 0x64
	bhi _a05CEB4
	ldrb	r0, [r1, #179]	@ 0xb3
	cmp	r0, #100	@ 0x64
	bhi _a05CEB4
	add	r0, r1, #181	@ 0xb5
	bl _a034940
	movw	r1, #9999	@ 0x270f
	cmp	r0, r1
	movle	r0, #1
	ble _a05CEB8
	mov	r0, #0
	pop	{r4, pc}
	ldrb	r0, [r1, #1]
	cmp	r0, #1
	movhi	r0, #0
	movls	r0, #1
	bx	lr

/* ---- f_05CED0 @ 0x05CED0 (244 B) ---- */
	.section .t05CED0,"ax",%progbits
	.global _f05CED0
_f05CED0:
	and	r1, r1, #127	@ 0x7f
	mov	r0, #1
	sub	r2, r1, #34	@ 0x22
	cmp	r2, #66	@ 0x42
	bcc _a05CEF0
	sub	r1, r1, #112	@ 0x70
	cmp	r1, #15
	bcs _a05CEF4
	mov	r0, #0
	bx	lr
	ldrb	r0, [r1, #148]	@ 0x94
	cmp	r0, #42	@ 0x2a
	bhi _a05CF14
	ldrb	r0, [r1, #149]	@ 0x95
	cmp	r0, #42	@ 0x2a
	movls	r0, #1
	bls _a05CF18
	mov	r0, #0
	bx	lr
	ldrb	r0, [r1, #147]	@ 0x93
	lsr	r1, r0, #4
	cmp	r1, #4
	bhi _a05CF3C
	and	r0, r0, #15
	cmp	r0, #2
	movls	r0, #1
	bls _a05CF40
	mov	r0, #0
	bx	lr
	ldrb	r0, [r1, #147]	@ 0x93
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a05CFB4
	/* 5CF54: @ <UNDEFINED> instruction: 0x2015cfbc */
	.word 0x2015CFBC
	andscs	ip, r5, r8, ror #30
	andscs	ip, r5, ip, lsl #31
	andscs	ip, r5, r8, lsr #31
	/* 5CF64: @ <UNDEFINED> instruction: 0x2015cfbc */
	.word 0x2015CFBC
	ldrb	r0, [r1, #152]	@ 0x98
	and	r0, r0, #15
	cmp	r0, #4
	bhi _a05CFB4
	ldrb	r0, [r1, #153]	@ 0x99
	and	r0, r0, #15
	cmp	r0, #4
	bhi _a05CFB4
	b _a05CFBC
	ldrb	r0, [r1, #152]	@ 0x98
	cmp	r0, #3
	bhi _a05CFB4
	ldrb	r0, [r1, #153]	@ 0x99
	cmp	r0, #5
	bhi _a05CFB4
	b _a05CFBC
	ldrb	r0, [r1, #152]	@ 0x98
	cmp	r0, #3
	bls _a05CFBC
	mov	r0, #0
	bx	lr
	mov	r0, #1
	bx	lr

/* ---- f_05CFC4 @ 0x05CFC4 (1116 B) ---- */
	.section .t05CFC4,"ax",%progbits
	.global _f05CFC4
_f05CFC4:
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldrb	r0, [r1]
	mov	r4, r1
	cmp	r0, #2
	bcs _a05D410
	ldrb	r0, [r4, #1]
	cmp	r0, #12
	bcs _a05D410
	mov	r0, #3
	ldrb	r1, [r4, #2]
	bics	r2, r0, r1
	beq _a05D410
	ubfx	r1, r1, #4, #3
	cmp	r1, #4
	bhi _a05D410
	ldrb	r1, [r4, #3]
	and	r1, r1, #31
	cmp	r1, #20
	bhi _a05D410
	ldrb	r1, [r4, #5]
	and	r1, r1, #31
	cmp	r1, #20
	bhi _a05D410
	mov	r2, #48	@ 0x30
	ldrb	r1, [r4, #6]
	bics	r1, r2, r1
	beq _a05D410
	ldrb	r1, [r4, #7]
	and	r1, r1, #31
	cmp	r1, #20
	bhi _a05D410
	mov	r2, #112	@ 0x70
	ldrb	r1, [r4, #9]
	bics	r2, r2, r1
	beq _a05D410
	and	r1, r1, #15
	cmp	r1, #10
	bhi _a05D410
	ldrb	r1, [r4, #10]
	and	r1, r1, #7
	cmp	r1, #5
	bhi _a05D410
	ldrb	r1, [r4, #11]
	ubfx	r1, r1, #2, #2
	cmp	r1, #3
	beq _a05D410
	ldrb	r1, [r4, #12]
	and	r1, r1, #7
	cmp	r1, #4
	bhi _a05D410
	mov	r2, #192	@ 0xc0
	ldrb	r1, [r4, #14]
	bics	r2, r2, r1
	beq _a05D410
	mov	r2, #24
	bics	r2, r2, r1
	bicsne	r0, r0, r1
	beq _a05D410
	ldrb	r0, [r4, #15]
	and	r0, r0, #7
	cmp	r0, #4
	bhi _a05D410
	ldrb	r0, [r4, #17]
	cmp	r0, #10
	bhi _a05D410
	ldrb	r1, [r4, #24]
	ldrb	r0, [r4, #25]
	add	r0, r0, r1, lsl #8
	uxth	r0, r0
	bics	r1, r0, #32768	@ 0x8000
	strh	r1, [sp]
	beq _a05D410
	cmp	r1, #320	@ 0x140
	bhi _a05D410
	ldrb	r1, [r4, #26]
	ldrb	r0, [r4, #27]
	add	r0, r0, r1, lsl #8
	lsl	r1, r0, #16
	lsrs	r1, r1, #16
	strh	r1, [sp]
	beq _a05D410
	cmp	r1, #320	@ 0x140
	bhi _a05D410
	ldrb	r0, [r4, #28]
	sub	r0, r0, #5
	cmp	r0, #126	@ 0x7e
	bcs _a05D410
	ldrb	r0, [r4, #44]	@ 0x2c
	cmp	r0, #15
	ldrcc	pc, [pc, r0, lsl #2]
	b _a05D1DC
	andscs	sp, r5, r0, ror r1
	andscs	sp, r5, r0, ror r1
	andscs	sp, r5, ip, lsl #3
	andscs	sp, r5, ip, lsl #3
	andscs	sp, r5, r8, lsr #3
	andscs	sp, r5, r8, lsr #3
	andscs	sp, r5, r4, asr #3
	andscs	sp, r5, r4, asr #3
	andscs	sp, r5, ip, lsl #3
	andscs	sp, r5, ip, lsl #3
	andscs	sp, r5, ip, lsl #3
	andscs	sp, r5, ip, lsl #3
	andscs	sp, r5, ip, lsl #3
	andscs	sp, r5, ip, lsl #3
	andscs	sp, r5, ip, lsl #3
	ldrb	r0, [r4, #29]
	cmp	r0, #22
	bhi _a05D410
	ldrb	r0, [r4, #19]
	cmp	r0, #22
	bhi _a05D410
	b _a05D1DC
	ldrb	r0, [r4, #29]
	cmp	r0, #20
	bhi _a05D410
	ldrb	r0, [r4, #19]
	cmp	r0, #20
	bhi _a05D410
	b _a05D1DC
	ldrb	r0, [r4, #29]
	cmp	r0, #1
	bhi _a05D410
	ldrb	r0, [r4, #19]
	cmp	r0, #1
	bhi _a05D410
	b _a05D1DC
	ldrb	r0, [r4, #29]
	cmp	r0, #1
	bhi _a05D410
	ldrb	r0, [r4, #19]
	cmp	r0, #1
	bhi _a05D410
	ldrb	r1, [r4, #30]
	ldrb	r0, [r4, #31]
	add	r0, r0, r1, lsl #8
	strh	r0, [sp]
	sxth	r0, r0
	add	r0, r0, #1200	@ 0x4b0
	cmp	r0, #2400	@ 0x960
	bhi _a05D410
	ldrsb	r0, [r4, #32]
	add	r0, r0, #25
	cmp	r0, #51	@ 0x33
	bcs _a05D410
	ldrb	r0, [r4, #33]	@ 0x21
	sub	r0, r0, #30
	cmp	r0, #76	@ 0x4c
	bcs _a05D410
	ldrb	r0, [r4, #34]	@ 0x22
	and	r0, r0, #7
	cmp	r0, #4
	bhi _a05D410
	mov	r0, #2
	ldrb	r1, [r4, #35]	@ 0x23
	cmp	r0, r1, lsr #4
	bcc _a05D410
	and	r0, r1, #15
	cmp	r0, #4
	bhi _a05D410
	mov	r0, r5
	ldrb	r1, [r4, #36]	@ 0x24
	bl _a05CED0
	cmp	r0, #0
	beq _a05D414
	mov	r0, r5
	ldrb	r1, [r4, #37]	@ 0x25
	bl _a05CED0
	cmp	r0, #0
	beq _a05D414
	mov	r0, r5
	ldrb	r1, [r4, #38]	@ 0x26
	bl _a05CED0
	cmp	r0, #0
	beq _a05D414
	mov	r0, r5
	ldrb	r1, [r4, #39]	@ 0x27
	bl _a05CED0
	cmp	r0, #0
	beq _a05D414
	mov	r0, r5
	ldrb	r1, [r4, #40]	@ 0x28
	bl _a05CED0
	cmp	r0, #0
	beq _a05D414
	mov	r0, r5
	ldrb	r1, [r4, #41]	@ 0x29
	bl _a05CED0
	cmp	r0, #0
	beq _a05D414
	mov	r0, r5
	ldrb	r1, [r4, #42]	@ 0x2a
	bl _a05CED0
	cmp	r0, #0
	beq _a05D414
	mov	r0, r5
	ldrb	r1, [r4, #43]	@ 0x2b
	bl _a05CED0
	cmp	r0, #0
	beq _a05D414
	ldrb	r0, [r4, #44]	@ 0x2c
	cmp	r0, #14
	bhi _a05D410
	ldrb	r0, [r4, #45]	@ 0x2d
	cmp	r0, #9
	bhi _a05D410
	cmp	r0, #2
	beq _a05D324
	cmp	r0, #5
	beq _a05D358
	cmp	r0, #7
	beq _a05D334
	cmp	r0, #8
	beq _a05D348
	b _a05D368
	ldrb	r0, [r4, #46]	@ 0x2e
	cmp	r0, #116	@ 0x74
	bhi _a05D410
	b _a05D368
	ldrb	r0, [r4, #46]	@ 0x2e
	sub	r0, r0, #117	@ 0x75
	cmp	r0, #13
	bcs _a05D410
	b _a05D368
	ldrb	r0, [r4, #46]	@ 0x2e
	cmp	r0, #130	@ 0x82
	bne _a05D410
	b _a05D368
	ldrb	r0, [r4, #46]	@ 0x2e
	sub	r0, r0, #131	@ 0x83
	cmp	r0, #10
	bcs _a05D410
	ldrb	r1, [r4, #65]	@ 0x41
	ldrb	r0, [r4, #66]	@ 0x42
	add	r0, r0, r1, lsl #8
	movw	r1, #9999	@ 0x270f
	strh	r0, [sp]
	sxth	r0, r0
	add	r0, r0, r1
	movw	r1, #19999	@ 0x4e1f
	cmp	r1, r0
	bls _a05D410
	ldrb	r0, [r4, #68]	@ 0x44
	cmp	r0, #14
	bhi _a05D410
	ldrb	r0, [r4, #69]	@ 0x45
	cmp	r0, #9
	bhi _a05D410
	cmp	r0, #2
	beq _a05D3CC
	cmp	r0, #5
	beq _a05D400
	cmp	r0, #7
	beq _a05D3DC
	cmp	r0, #8
	beq _a05D3F0
	b _a05D418
	ldrb	r0, [r4, #70]	@ 0x46
	cmp	r0, #116	@ 0x74
	bhi _a05D410
	b _a05D418
	ldrb	r0, [r4, #70]	@ 0x46
	sub	r0, r0, #117	@ 0x75
	cmp	r0, #13
	bcs _a05D410
	b _a05D418
	ldrb	r0, [r4, #70]	@ 0x46
	cmp	r0, #130	@ 0x82
	bne _a05D410
	b _a05D418
	ldrb	r0, [r4, #70]	@ 0x46
	sub	r0, r0, #131	@ 0x83
	cmp	r0, #10
	bcc _a05D418
	mov	r0, #0
	pop	{r3, r4, r5, pc}
	mov	r0, #1
	pop	{r3, r4, r5, pc}

/* ---- f_05D420 @ 0x05D420 (920 B) ---- */
	.section .t05D420,"ax",%progbits
	.global _f05D420
_f05D420:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldrb	r0, [r1]
	mov	r6, r1
	mov	r4, r1
	cmp	r0, #69	@ 0x45
	beq _a05D5DC
	bgt _a05D47C
	cmp	r0, #63	@ 0x3f
	beq _a05D500
	bgt _a05D468
	cmp	r0, #27
	beq _a05D5DC
	cmp	r0, #35	@ 0x23
	beq _a05D520
	cmp	r0, #51	@ 0x33
	beq _a05D5DC
	b _a05D4BC
	cmp	r0, #66	@ 0x42
	cmpne	r0, #67	@ 0x43
	cmpne	r0, #68	@ 0x44
	bne _a05D4BC
	b _a05D5DC
	cmp	r0, #122	@ 0x7a
	beq _a05D510
	bgt _a05D4A4
	cmp	r0, #96	@ 0x60
	beq _a05D530
	cmp	r0, #100	@ 0x64
	beq _a05D540
	cmp	r0, #101	@ 0x65
	beq _a05D550
	b _a05D4BC
	cmp	r0, #123	@ 0x7b
	beq _a05D560
	cmp	r0, #124	@ 0x7c
	beq _a05D570
	cmp	r0, #127	@ 0x7f
	beq _a05D5DC
	add	r1, r4, #1
	mov	r0, r5
	bl _a05CFC4
	cmp	r0, #0
	beq _a05D5D8
	ldrb	r0, [r4]
	cmp	r0, #57	@ 0x39
	beq _a05D624
	bgt _a05D59C
	cmp	r0, #48	@ 0x30
	beq _a05D5E4
	bgt _a05D580
	cmp	r0, #32
	cmpne	r0, #33	@ 0x21
	cmpne	r0, #34	@ 0x22
	bne _a05D5D4
	b _a05D5DC
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CD58
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05D87C
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05D864
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CD84
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CEBC
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CD9C
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05D884
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05D85C
	cmp	r0, #49	@ 0x31
	beq _a05D5F4
	cmp	r0, #55	@ 0x37
	beq _a05D604
	cmp	r0, #56	@ 0x38
	beq _a05D614
	b _a05D5D4
	cmp	r0, #80	@ 0x50
	beq _a05D664
	bgt _a05D5C4
	cmp	r0, #58	@ 0x3a
	beq _a05D634
	cmp	r0, #64	@ 0x40
	beq _a05D644
	cmp	r0, #65	@ 0x41
	beq _a05D654
	b _a05D5D4
	cmp	r0, #98	@ 0x62
	beq _a05D674
	cmp	r0, #112	@ 0x70
	beq _a05D684
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	mov	r0, #1
	pop	{r4, r5, r6, pc}
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05D694
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CC38
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CEF8
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CE54
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CE68
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CF44
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05DCA4
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CE18
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CF1C
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CD6C
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a05CC08
	ldrb	r0, [r1, #148]	@ 0x94
	ldrb	r1, [r1, #147]	@ 0x93
	cmp	r1, #8
	beq _a05D7B0
	bgt _a05D6D4
	cmp	r1, #8
	ldrcc	pc, [pc, r1, lsl #2]
	b _a05D7A8
	andscs	sp, r5, r8, lsl r7
	andscs	sp, r5, r4, lsr #14
	andscs	sp, r5, r0, lsr r7
	andscs	sp, r5, r8, asr #14
	andscs	sp, r5, ip, lsr r7
	andscs	sp, r5, r0, ror r7
	andscs	sp, r5, ip, ror r7
	/* 5D6D0: @ <UNDEFINED> instruction: 0x2015d7b0 */
	.word 0x2015D7B0
	cmp	r1, #12
	beq _a05D788
	bgt _a05D6FC
	cmp	r1, #9
	beq _a05D754
	cmp	r1, #10
	beq _a05D7B0
	cmp	r1, #11
	beq _a05D760
	b _a05D7A8
	cmp	r1, #13
	beq _a05D794
	cmp	r1, #14
	beq _a05D7A0
	cmp	r1, #255	@ 0xff
	beq _a05D7B0
	b _a05D7A8
	cmp	r0, #5
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #3
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #2
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #4
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #3
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #2
	bhi _a05D7A8
	b _a05D7B0
	and	r0, r0, #15
	cmp	r0, #10
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #14
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #9
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #11
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #17
	bhi _a05D7A8
	b _a05D7B0
	cmp	r0, #4
	bls _a05D7B0
	mov	r0, #0
	bx	lr
	mov	r0, #1
	bx	lr

/* ---- f_05D7B8 @ 0x05D7B8 (224 B) ---- */
	.section .t05D7B8,"ax",%progbits
	.global _f05D7B8
_f05D7B8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r0, #40]	@ 0x28
	mov	r4, r1
	mov	r7, r2
	add	r0, r0, #1
	str	r0, [r5, #40]	@ 0x28
	ldrb	r0, [r1]
	cmp	r0, #6
	cmpne	r0, #21
	beq _a05D7F8
	mov	r1, r2
	mov	r0, r4
	bl _a0129FC
	ldrb	r0, [r4]
	strb	r0, [r5, #36]	@ 0x24
	ldrb	r0, [r4]
	cmp	r0, #68	@ 0x44
	beq _a05D850
	cmp	r0, #69	@ 0x45
	beq _a05D844
	ldr	r0, [r5, #24]
	bl _a05EB7C
	mov	r6, r0
	mov	r0, #170	@ 0xaa
	mov	r2, r7
	mov	r1, r4
	strh	r0, [r6, #4]
	add	r0, r6, #8
	strh	r7, [r6, #6]
	bl _a05405C
	ldr	r0, [r5, #24]
	mov	r1, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b _a05ED3C
	add	r0, r4, #1
	pop	{r4, r5, r6, r7, r8, lr}
	b _a00F3A8
	add	r0, r4, #1
	pop	{r4, r5, r6, r7, r8, lr}
	b _a00F474
	mov	r0, #1
	bx	lr
	ldrb	r0, [r1, #1]
	and	r0, r0, #63	@ 0x3f
	cmp	r0, #50	@ 0x32
	movhi	r0, #0
	movls	r0, #1
	bx	lr
	mov	r0, #1
	bx	lr
	ldrb	r0, [r1, #1]
	cmp	r0, #1
	movhi	r0, #0
	movls	r0, #1
	bx	lr

/* ---- f_05D898 @ 0x05D898 (12 B) ---- */
	.section .t05D898,"ax",%progbits
	.global _f05D898
_f05D898:
	str	r1, [r0, #16]
	strd	r2, [r0, #20]
	bx	lr

/* ---- f_05D8A4 @ 0x05D8A4 (16 B) ---- */
	.section .t05D8A4,"ax",%progbits
	.global _f05D8A4
_f05D8A4:
	mov	r1, #0
	str	r1, [r0, #28]
	str	r1, [r0, #32]
	bx	lr

/* ---- f_05D8B4 @ 0x05D8B4 (140 B) ---- */
	.section .t05D8B4,"ax",%progbits
	.global _f05D8B4
_f05D8B4:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	ldrb	r2, [r1]
	mov	r4, r3
	mov	ip, r0
	cmp	r2, #6
	cmpne	r2, #21
	cmpne	r2, #27
	beq _a05D918
	mov	r0, #0
	ldr	r3, [pc, #88]	@ 0x5d93c
	add	r6, r0, r0, lsl #1
	ldrb	r6, [r3, r6, lsl #2]
	cmp	r6, r2
	bne _a05D928
	add	r0, r0, r0, lsl #1
	mov	r2, r1
	add	r6, r3, r0, lsl #2
	mov	r3, r5
	mov	r1, r6
	mov	r0, ip
	bl _a05DB98
	cmp	r0, #0
	streq	r6, [r4]
	pop	{r4, r5, r6, pc}
	mov	r2, #1
	bl _a05D7B8
	mov	r0, #1
	pop	{r4, r5, r6, pc}
	add	r0, r0, #1
	cmp	r0, #36	@ 0x24
	bcc _a05D8E0
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	subcs	r0, r5, r8, asr #32

/* ---- f_05D940 @ 0x05D940 (464 B) ---- */
	.section .t05D940,"ax",%progbits
	.global _f05D940
_f05D940:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r6, r0
	sub	sp, sp, #1296	@ 0x510
	mov	r1, #256	@ 0x100
	add	r9, sp, #1024	@ 0x400
	add	r9, r9, #8
	mov	r0, r9
	/* 5D95C: blx	0x5419c */
	.word 0xFAFFDA0E
	add	sl, sp, #8
	mov	r1, #1024	@ 0x400
	mov	r0, sl
	/* 5D96C: blx	0x5419c */
	.word 0xFAFFDA0A
	mov	r5, #0
	mvn	r7, #0
	mov	r8, r5
	mov	r4, r5
	mov	r0, r6
	str	r5, [sp, #4]
	bl _a05D8A4
	add	fp, sp, #4
	str	r7, [sp]
	ldr	r0, [r6, #52]	@ 0x34
	add	r3, sp, #1024	@ 0x400
	add	r3, r3, #264	@ 0x108
	mov	r2, #5
	movw	r1, #49153	@ 0xc001
	bl _a051864
	cmn	r0, #50	@ 0x32
	beq _a05D9D8
	cmp	r0, #0
	bne _a05DB08
	ldr	r0, [sp, #1288]	@ 0x508
	tst	r0, #49152	@ 0xc000
	beq _a05DA10
	mvn	r7, #0
	mov	r5, #0
	str	r8, [sp, #4]
	b _a05D990
	mov	r0, r4
	add	r4, r4, #1
	cmp	r0, #3
	blt _a05DAFC
	mov	r0, r6
	bl _a05DB54
	str	r8, [sp, #4]
	mov	r5, #0
	ldr	r0, [r6, #32]
	mvn	r7, #0
	mov	r4, r5
	add	r0, r0, #1
	str	r0, [r6, #32]
	b _a05DAFC
	tst	r0, #1
	beq _a05D990
	ldr	r0, [r6, #28]
	mov	r2, #256	@ 0x100
	add	r0, r0, #1
	str	r0, [r6, #28]
	ldr	r0, [r6, #16]
	ldr	r1, [r0]
	ldr	r3, [r1, #16]
	mov	r1, r9
	blx	r3
	movs	r2, r0
	beq _a05DAEC
	add	r7, r5, r2
	cmp	r7, #1024	@ 0x400
	add	r0, sl, r5
	mov	r1, r9
	strcs	r7, [r6, #56]	@ 0x38
	bl _a05405C
	ldr	r1, [sp, #4]
	mov	r5, r7
	cmp	r1, #0
	beq _a05DAA0
	mov	r3, r7
	mov	r2, sl
	mov	r0, r6
	bl _a05DB98
	cmp	r0, #600	@ 0x258
	mov	r7, r0
	bls _a05DAB8
	mov	r0, r6
	bl _a05DB54
	mov	r5, #0
	str	r8, [sp, #4]
	mov	r4, r5
	b _a05DAB8
	mov	r3, fp
	mov	r2, r7
	mov	r1, sl
	mov	r0, r6
	bl _a05D8B4
	mov	r7, r0
	cmp	r7, #0
	moveq	r7, #2
	beq _a05D990
	cmp	r7, r5
	cmpne	r7, #0
	ble _a05DAD8
	mov	r0, r6
	bl _a05DB54
	mov	r5, #0
	mvn	r7, #0
	mov	r4, r5
	str	r8, [sp, #4]
	b _a05D990
	mov	r0, r4
	add	r4, r4, #1
	cmp	r0, #3
	bge _a05D9E8
	mov	r0, #1
	bl _a04F7C0
	b _a05D990
	add	sp, sp, #1296	@ 0x510
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_05DB10 @ 0x05DB10 (68 B) ---- */
	.section .t05DB10,"ax",%progbits
	.global _f05DB10
_f05DB10:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #44]	@ 0x2c
	add	r0, r0, #1
	str	r0, [r4, #44]	@ 0x2c
	ldr	r0, [r4, #20]
	bl _a0578F8
	mov	r1, r0
	mov	r0, #170	@ 0xaa
	strh	r0, [r1, #4]
	mov	r0, #1
	strh	r0, [r1, #6]
	mov	r0, #6
	strb	r0, [r1, #8]
	ldr	r0, [r4, #20]
	pop	{r4, lr}
	b _a057A0C

/* ---- f_05DB54 @ 0x05DB54 (68 B) ---- */
	.section .t05DB54,"ax",%progbits
	.global _f05DB54
_f05DB54:
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #48]	@ 0x30
	add	r0, r0, #1
	str	r0, [r4, #48]	@ 0x30
	ldr	r0, [r4, #20]
	bl _a0578F8
	mov	r1, r0
	mov	r0, #170	@ 0xaa
	strh	r0, [r1, #4]
	mov	r0, #1
	strh	r0, [r1, #6]
	mov	r0, #21
	strb	r0, [r1, #8]
	ldr	r0, [r4, #20]
	pop	{r4, lr}
	b _a057A0C

/* ---- f_05DB98 @ 0x05DB98 (416 B) ---- */
	.section .t05DB98,"ax",%progbits
	.global _f05DB98
_f05DB98:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r0
	ldrh	r0, [r1, #2]
	sub	sp, sp, #12
	mov	r4, r2
	mov	r5, r1
	add	r6, r0, #2
	cmp	r3, r6
	movlt	r0, #0
	blt _a05DC98
	mov	r1, #0
	sub	r2, r6, #1
	cmp	r2, #0
	mov	r0, r1
	ble _a05DBEC
	ldrb	ip, [r4, r0]
	add	r0, r0, #1
	cmp	r2, r0
	add	r1, r1, ip
	and	r1, r1, #255	@ 0xff
	bgt _a05DBD4
	add	r0, r4, r6
	ldrb	r0, [r0, #-1]
	cmp	r0, r1
	beq _a05DC4C
	ldr	r2, [pc, #156]	@ 0x5dca0
	ldr	r0, [r2]
	ldr	r2, [r2, #4]
	str	r0, [sp]
	str	r2, [sp, #4]
	ldrb	r0, [r4]
	strb	r1, [sp, #4]
	mov	r1, r3
	strb	r0, [sp, #1]
	lsr	r0, r3, #8
	strb	r0, [sp, #2]
	mov	r0, r4
	strb	r3, [sp, #3]
	bl _a0129FC
	mov	r1, #5
	mov	r0, sp
	bl _a0129FC
	mov	r0, r7
	bl _a05DB54
	b _a05DC94
	mov	r1, r4
	mov	r0, r7
	bl _a05D420
	cmp	r0, #0
	mvneq	r0, #0
	beq _a05DC98
	ldr	r0, [r5, #8]
	add	r0, r0, #1
	str	r0, [r5, #8]
	ldrb	r0, [r5, #4]
	cmp	r0, #0
	bne _a05DC84
	mov	r0, r7
	bl _a05DB10
	mov	r2, r6
	mov	r1, r4
	mov	r0, r7
	bl _a05D7B8
	mov	r0, r6
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, pc}
	andscs	r4, r6, r0, asr #9
	ldrb	r3, [r1, #147]	@ 0x93
	cmp	r3, #1
	bhi _a05DD1C
	ldrb	r0, [r1, #148]	@ 0x94
	cmp	r0, #0
	beq _a05DD20
	ldrb	r2, [r1, #150]	@ 0x96
	lsrs	r0, r2, #4
	beq _a05DD1C
	cmp	r0, #5
	bhi _a05DD1C
	and	r0, r2, #15
	cmp	r0, #4
	bhi _a05DD1C
	ldrb	r0, [r1, #151]	@ 0x97
	lsr	r2, r0, #4
	cmp	r2, #7
	bhi _a05DD1C
	and	r0, r0, #15
	cmp	r0, #4
	bhi _a05DD1C
	cmp	r3, #0
	moveq	r0, #0
	bne _a05DD30
	rsb	r2, r0, r0, lsl #4
	add	r2, r2, r2, lsl #1
	add	r2, r2, r1
	ldrb	r2, [r2, #277]	@ 0x115
	cmp	r2, #25
	bls _a05DD24
	mov	r0, #0
	bx	lr
	add	r0, r0, #1
	cmp	r0, #5
	blt _a05DD04
	mov	r0, #1
	bx	lr

/* ---- f_05DD38 @ 0x05DD38 (16 B) ---- */
	.section .t05DD38,"ax",%progbits
	.global _f05DD38
_f05DD38:
	ldr	r1, [pc, #4]	@ 0x5dd44
	str	r1, [r0]
	bx	lr
	subcs	ip, r2, r8, lsr #22

/* ---- f_05DD48 @ 0x05DD48 (76 B) ---- */
	.section .t05DD48,"ax",%progbits
	.global _f05DD48
_f05DD48:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r1, [pc, #56]	@ 0x5dd90
	mov	r0, #0
	bl _a04F174
	subs	r5, r0, #0
	ble _a05DD8C
	add	r0, r4, #4
	bl _a05E864
	add	r1, r4, #4
	mov	r0, r5
	bl _a050700
	cmp	r0, #0
	bne _a05DD8C
	mvn	r0, #0
	pop	{r4, r5, r6, lr}
	b _a0514D4
	pop	{r4, r5, r6, pc}
	/* 5DD90: @ <UNDEFINED> instruction: 0x201642dc */
	.word 0x201642DC

/* ---- f_05DD94 @ 0x05DD94 (4 B) ---- */
	.section .t05DD94,"ax",%progbits
	.global _f05DD94
_f05DD94:
	ldr	r1, [pc, #16]	@ 0x5ddac

/* ---- f_05DD98 @ 0x05DD98 (24 B) ---- */
	.section .t05DD98,"ax",%progbits
	.global _f05DD98
_f05DD98:
	push	{r4, lr}
	str	r1, [r0], #4
	bl _a05EAB0
	sub	r0, r0, #4
	pop	{r4, pc}
	subcs	ip, r2, r4, lsr fp

/* ---- f_05DDB0 @ 0x05DDB0 (60 B) ---- */
	.section .t05DDB0,"ax",%progbits
	.global _f05DDB0
_f05DDB0:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r0, #0
	strb	r0, [r5, #129]	@ 0x81
	mov	r4, r0
	add	r0, r5, #136	@ 0x88
	uxth	r1, r4
	add	r2, r5, r4, lsl #3
	bl _a063344
	add	r4, r4, #1
	cmp	r4, #16
	blt _a05DDC4
	add	r0, r5, #136	@ 0x88
	pop	{r4, r5, r6, lr}
	b _a063330

/* ---- f_05DDEC @ 0x05DDEC (28 B) ---- */
	.section .t05DDEC,"ax",%progbits
	.global _f05DDEC
_f05DDEC:
	strb	r2, [r0, #129]	@ 0x81
	cmp	r2, #0
	str	r1, [r0, #132]	@ 0x84
	bne _a05DE04
	mov	r1, #0
	strb	r1, [r0, #128]	@ 0x80
	bx	lr

/* ---- f_05DE08 @ 0x05DE08 (16 B) ---- */
	.section .t05DE08,"ax",%progbits
	.global _f05DE08
_f05DE08:
	mov	r1, #1
	strb	r1, [r0, #128]	@ 0x80
	add	r0, r0, #136	@ 0x88
	b _a063330

/* ---- f_05DE18 @ 0x05DE18 (8 B) ---- */
	.section .t05DE18,"ax",%progbits
	.global _f05DE18
_f05DE18:
	add	r0, r0, #136	@ 0x88
	b _a063330

/* ---- f_05DE20 @ 0x05DE20 (32 B) ---- */
	.section .t05DE20,"ax",%progbits
	.global _f05DE20
_f05DE20:
	push	{r4, lr}
	add	r0, r0, #136	@ 0x88
	bl _a063384
	sub	r0, r0, #136	@ 0x88
	pop	{r4, pc}
	mov	r4, r0
	mov	r0, r4
	bl _a05E380

/* ---- f_05DE40 @ 0x05DE40 (260 B) ---- */
	.section .t05DE40,"ax",%progbits
	.global _f05DE40
_f05DE40:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r1, r5
	ldr	r0, [pc, #216]	@ 0x5df30
	bl _a054268
	cmp	r0, #0
	bne _a05DE78
	movw	r1, #4097	@ 0x1001
	ldr	r2, [r4]
	mov	r0, r2
	bl _a04FF80
	mov	r0, #1
	pop	{r4, r5, r6, pc}
	mov	r1, r5
	ldr	r0, [pc, #176]	@ 0x5df34
	bl _a054268
	cmp	r0, #0
	bne _a05DEA4
	movw	r1, #12289	@ 0x3001
	ldr	r2, [r4]
	mov	r0, r2
	bl _a04FF80
	mov	r0, #1
	b _a05DE74
	mov	r1, r5
	ldr	r0, [pc, #136]	@ 0x5df38
	bl _a054268
	cmp	r0, #0
	bne _a05DED0
	mov	r1, #1
	ldr	r2, [r4]
	mov	r0, r2
	bl _a04FF80
	mov	r0, #1
	b _a05DE74
	mov	r1, r5
	ldr	r0, [pc, #96]	@ 0x5df3c
	bl _a054268
	cmp	r0, #0
	bne _a05DEFC
	mov	r1, #2
	ldr	r2, [r4]
	mov	r0, r2
	bl _a04FF80
	mov	r0, #1
	b _a05DE74
	mov	r1, r5
	ldr	r0, [pc, #56]	@ 0x5df40
	bl _a054268
	cmp	r0, #0
	bne _a05DF28
	mov	r1, #4
	ldr	r2, [r4]
	mov	r0, r2
	bl _a04FF80
	mov	r0, #1
	b _a05DE74
	mov	r0, #0
	b _a05DE74
	subcs	ip, r2, r5, lsr sp
	subcs	ip, r2, fp, lsr sp
	subcs	ip, r2, r2, asr #26
	subcs	ip, r2, r6, asr #26
	subcs	ip, r2, sl, asr #26

/* ---- f_05DF44 @ 0x05DF44 (344 B) ---- */
	.section .t05DF44,"ax",%progbits
	.global _f05DF44
_f05DF44:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	sub	sp, sp, #12
	mov	r5, r0
	ldr	r0, [pc, #312]	@ 0x5e090
	ldr	r0, [r0]
	add	r0, r0, #1
	ldr	r1, [pc, #300]	@ 0x5e090
	str	r0, [r1]
	ldr	r0, [pc, #296]	@ 0x5e094
	ldr	r9, [r0]
	mov	r0, #0
	str	r0, [sp, #8]
	ldr	r1, [pc, #284]	@ 0x5e098
	ldr	r0, [sp, #16]
	bl _a040D00
	mov	sl, r0
	cmp	sl, #0
	bne _a05DF98
	mov	r0, #3
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r1, #7
	mov	r0, #3
	bl _a0127A0
	mov	r0, #10
	bl _a04F7C0
	mov	r0, #10
	bl _a04F7C0
	mov	r1, #7
	mov	r0, #4
	bl _a0127A0
	mov	r8, #402653184	@ 0x18000000
	add	r6, r8, #4194304	@ 0x400000
	mov	r7, #0
	mov	r0, #0
	str	r0, [sp, #4]
	nop	{0}
	mov	r3, sl
	mov	r2, #256	@ 0x100
	mov	r1, #1
	add	r0, r5, #4
	bl _a041C9C
	mov	r4, r0
	cmp	r4, #0
	bne _a05DFFC
	b _a05E064
	add	r7, r7, #1
	mov	r1, #100	@ 0x64
	mov	r0, r7
	bl _a05435C
	cmp	r1, #0
	bne _a05E01C
	mov	r0, #10
	bl _a04F7C0
	mov	r2, r4
	mov	r1, r6
	add	r0, r5, #4
	/* 5E028: blx	0x53f58 */
	.word 0xFAFFD7CA
	mov	fp, r0
	cmp	fp, #0
	beq _a05E04C
	ldr	r0, [pc, #84]	@ 0x5e094
	ldr	r0, [r0]
	add	r0, r0, #1
	ldr	r1, [pc, #72]	@ 0x5e094
	str	r0, [r1]
	add	r6, r6, #256	@ 0x100
	ldr	r0, [sp, #8]
	add	r0, r0, r4
	str	r0, [sp, #8]
	cmp	r4, #0
	bne _a05DFD8
	nop	{0}
	mov	r0, sl
	bl _a041234
	ldr	r0, [pc, #28]	@ 0x5e094
	ldr	r0, [r0]
	cmp	r9, r0
	beq _a05E088
	mov	r0, #3
	b _a05DF90
	mov	r0, #0
	b _a05DF90
	addcs	r0, r0, ip, lsl r2
	addcs	r0, r0, r0, lsr #4
	subcs	ip, r2, lr, asr #26

/* ---- f_05E09C @ 0x05E09C (532 B) ---- */
	.section .t05E09C,"ax",%progbits
	.global _f05E09C
_f05E09C:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	sub	sp, sp, #28
	mov	r6, r0
	ldr	r1, [pc, #492]	@ 0x5e29c
	ldr	r0, [sp, #32]
	bl _a040D00
	mov	fp, r0
	cmp	fp, #0
	bne _a05E0CC
	mov	r0, #1
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r9, #0
	add	r1, sp, #24
	mov	r0, fp
	bl _a04A20C
	mov	r0, #0
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	str	r0, [sp, #12]
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	mov	r4, #0
	mov	r5, #0
	ldr	r0, [pc, #412]	@ 0x5e2a0
	ldr	r0, [r0]
	cmp	r0, #1
	bne _a05E118
	ldr	r4, [pc, #400]	@ 0x5e2a4
	sub	r5, r4, #32
	b _a05E13C
	ldr	r0, [pc, #384]	@ 0x5e2a0
	ldr	r0, [r0]
	cmp	r0, #2
	bne _a05E134
	ldr	r4, [pc, #376]	@ 0x5e2a8
	add	r5, r4, #32
	b _a05E13C
	ldr	r4, [pc, #364]	@ 0x5e2a8
	add	r5, r4, #32
	ldr	sl, [sp, #24]
	ldr	r8, [r4, #4]
	mov	r1, #7
	mov	r0, #3
	bl _a0127A0
	mov	r2, #20
	mov	r0, #0
	ldr	r1, [r4]
	bl _a004368
	cmp	r0, #0
	beq _a05E178
	mov	r0, fp
	bl _a041234
	mov	r0, #3
	b _a05E0C4
	mov	r2, sl
	mov	r0, #0
	ldr	r1, [r4, #4]
	bl _a004368
	cmp	r0, #0
	beq _a05E1A0
	mov	r0, fp
	bl _a041234
	mov	r0, #3
	b _a05E0C4
	mov	r1, #7
	mov	r0, #4
	bl _a0127A0
	mvn	r0, #0
	str	r0, [sp]
	bl _a000A34
	nop	{0}
	mov	r3, fp
	mov	r2, #256	@ 0x100
	mov	r1, #1
	add	r0, r6, #4
	bl _a041C9C
	mov	r7, r0
	cmp	r7, #0
	bne _a05E1E0
	b _a05E22C
	mov	r2, r7
	add	r1, r6, #4
	mov	r0, r8
	bl _a0042C4
	cmp	r0, #0
	beq _a05E208
	mov	r0, fp
	bl _a041234
	mov	r0, #3
	b _a05E0C4
	add	r2, r6, #4
	mov	r1, r7
	ldr	r0, [sp]
	bl _a000A7C
	str	r0, [sp]
	add	r8, r8, #256	@ 0x100
	add	r9, r9, r7
	cmp	r7, #0
	bne _a05E1BC
	nop	{0}
	mov	r0, fp
	bl _a041234
	ldr	r0, [pc, #108]	@ 0x5e2ac
	str	r0, [sp, #4]
	ldr	r0, [sp]
	mvn	r0, r0
	str	r0, [sp, #20]
	str	sl, [sp, #8]
	mov	r2, #20
	add	r1, sp, #4
	ldr	r3, [r4]
	mov	r0, r3
	bl _a0042C4
	cmp	r0, #0
	beq _a05E274
	mov	r0, #3
	b _a05E0C4
	mov	r2, #20
	mov	r0, #0
	ldr	r1, [r5]
	bl _a004368
	cmp	r0, #0
	beq _a05E294
	mov	r0, #3
	b _a05E0C4
	mov	r0, #0
	b _a05E0C4
	subcs	ip, r2, r0, asr sp
	addscs	r6, r4, r4, lsl #22
	addscs	r6, r4, r4, asr #22
	addscs	r6, r4, r4, lsr #22
	/* 5E2AC: tstne	r1, r1, lsl r1 */
	.word 0x11111111

/* ---- f_05E2B0 @ 0x05E2B0 (208 B) ---- */
	.section .t05E2B0,"ax",%progbits
	.global _f05E2B0
_f05E2B0:
	push	{r4, r5, r6, lr}
	sub	sp, sp, #40	@ 0x28
	mov	r4, r0
	ldr	r0, [pc, #180]	@ 0x5e378
	ldm	r0, {r1, r2, r3, ip}
	str	r1, [sp, #12]
	str	r2, [sp, #16]
	str	r3, [sp, #20]
	str	ip, [sp, #24]
	ldr	r1, [r0, #16]
	ldr	r2, [r0, #20]
	ldr	r0, [r0, #24]
	str	r0, [sp, #36]	@ 0x24
	str	r1, [sp, #28]
	str	r2, [sp, #32]
	ldr	r0, [pc, #136]	@ 0x5e37c
	ldr	r1, [r0]
	ldr	r2, [r0, #4]
	ldr	r0, [r0, #8]
	str	r0, [sp, #8]
	str	r1, [sp]
	str	r2, [sp, #4]
	mov	r1, sp
	mov	r0, #0
	bl _a04E07C
	str	r0, [r4]
	ldr	r0, [r4]
	cmp	r0, #0
	bgt _a05E330
	mvn	r0, #0
	add	sp, sp, #40	@ 0x28
	pop	{r4, r5, r6, pc}
	add	r1, sp, #12
	mov	r0, #0
	bl _a04F174
	mov	r5, r0
	cmp	r5, #0
	bgt _a05E350
	mvn	r0, #0
	b _a05E328
	mov	r1, r4
	mov	r0, r5
	bl _a050700
	mov	r6, r0
	cmp	r6, #0
	beq _a05E370
	mvn	r0, #0
	b _a05E328
	mov	r0, #0
	b _a05E328
	subcs	ip, r2, r4, asr #29
	subcs	ip, r2, r0, ror #29

/* ---- f_05E380 @ 0x05E380 (1044 B) ---- */
	.section .t05E380,"ax",%progbits
	.global _f05E380
_f05E380:
	sub	sp, sp, #104	@ 0x68
	mov	r5, r0
	b _a05E780
	mvn	r0, #0
	str	r0, [sp]
	add	r3, sp, #96	@ 0x60
	mov	r2, #5
	movw	r1, #65535	@ 0xffff
	ldr	ip, [r5]
	mov	r0, ip
	bl _a051864
	str	r0, [sp, #92]	@ 0x5c
	mov	r4, #0
	mov	sl, #0
	mov	r6, #0
	ldr	r0, [sp, #96]	@ 0x60
	and	r0, r0, #1
	cmp	r0, #0
	beq _a05E3D4
	mov	r6, r4
	b _a05E408
	ldr	r0, [sp, #96]	@ 0x60
	and	r0, r0, #2
	cmp	r0, #0
	beq _a05E3F0
	add	r6, r4, #4194304	@ 0x400000
	add	sl, r4, #4063232	@ 0x3e0000
	b _a05E408
	ldr	r0, [sp, #96]	@ 0x60
	and	r0, r0, #4
	cmp	r0, #0
	beq _a05E408
	add	r6, r4, #10485760	@ 0xa00000
	add	sl, r4, #4128768	@ 0x3f0000
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	b _a05E770
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	mov	r0, #100	@ 0x64
	bl _a04F7C0
	mov	r1, #7
	mov	r0, #1
	bl _a0127A0
	ldr	r0, [pc, #836]	@ 0x5e784
	str	r0, [sp, #88]	@ 0x58
	ldr	r0, [sp, #96]	@ 0x60
	cmp	r0, #1
	bne _a05E454
	ldr	r0, [pc, #820]	@ 0x5e788
	str	r0, [sp, #88]	@ 0x58
	add	r1, sp, #32
	ldr	r0, [sp, #88]	@ 0x58
	bl _a04A10C
	str	r0, [sp, #28]
	ldr	r0, [sp, #28]
	cmp	r0, #0
	beq _a05E474
	b _a05E770
	ldr	r1, [pc, #784]	@ 0x5e78c
	ldr	r0, [sp, #88]	@ 0x58
	bl _a040D00
	mov	fp, r0
	cmp	fp, #0
	bne _a05E490
	b _a05E770
	mov	r1, #7
	mov	r0, #2
	bl _a0127A0
	mov	r9, #0
	nop	{0}
	mov	r3, fp
	mov	r2, #256	@ 0x100
	mov	r1, #1
	add	r0, r5, #4
	bl _a041C9C
	mov	r8, r0
	add	r9, r9, r8
	cmp	r8, #0
	bne _a05E4A4
	ldr	r0, [sp, #84]	@ 0x54
	cmp	r0, r9
	beq _a05E4D8
	b _a05E778
	mov	r0, fp
	bl _a041234
	movw	r1, #4097	@ 0x1001
	ldr	r0, [sp, #96]	@ 0x60
	cmp	r0, r1
	bne _a05E52C
	mov	r0, r5
	ldr	r1, [sp, #88]	@ 0x58
	bl _a05E09C
	str	r0, [sp, #16]
	ldr	r0, [sp, #16]
	cmp	r0, #0
	beq _a05E51C
	mov	r1, #7
	mov	r0, #5
	bl _a0127A0
	b _a05E528
	mov	r1, #7
	mov	r0, r1
	bl _a0127A0
	b _a05E778
	nop	{0}
	movw	r1, #12289	@ 0x3001
	ldr	r0, [sp, #96]	@ 0x60
	cmp	r0, r1
	bne _a05E58C
	b _a05E588
	mov	r0, r5
	ldr	r1, [sp, #88]	@ 0x58
	bl _a05DF44
	str	r0, [sp, #16]
	ldr	r0, [sp, #16]
	cmp	r0, #0
	beq _a05E570
	mov	r1, #7
	mov	r0, #5
	bl _a0127A0
	b _a05E57C
	mov	r1, #7
	mov	r0, r1
	bl _a0127A0
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	nop	{0}
	b _a05E544
	mov	r1, #7
	mov	r0, #3
	bl _a0127A0
	cmp	sl, #0
	bne _a05E5B0
	ldr	r0, [sp, #96]	@ 0x60
	and	r0, r0, #4096	@ 0x1000
	cmp	r0, #0
	beq _a05E5E8
	mov	r2, #20
	add	r1, r4, #4063232	@ 0x3e0000
	mov	r0, #0
	bl _a004368
	cmp	r0, #0
	beq _a05E5CC
	b _a05E778
	mov	r2, #20
	add	r1, r4, #4128768	@ 0x3f0000
	mov	r0, #0
	bl _a004368
	cmp	r0, #0
	beq _a05E5E8
	b _a05E778
	mov	r2, r9
	mov	r1, r6
	mov	r0, #0
	bl _a004368
	cmp	r0, #0
	beq _a05E604
	b _a05E778
	mov	r1, #7
	mov	r0, #4
	bl _a0127A0
	ldr	r1, [pc, #372]	@ 0x5e78c
	ldr	r0, [sp, #88]	@ 0x58
	bl _a040D00
	mov	fp, r0
	cmp	fp, #0
	bne _a05E62C
	b _a05E770
	mov	r7, #0
	mov	r0, #0
	str	r0, [sp, #24]
	mvn	r0, #0
	str	r0, [sp, #20]
	bl _a000A34
	nop	{0}
	mov	r3, fp
	mov	r2, #256	@ 0x100
	mov	r1, #1
	add	r0, r5, #4
	bl _a041C9C
	mov	r8, r0
	cmp	r8, #0
	bne _a05E66C
	b _a05E6DC
	mov	r0, #0
	b _a05E690
	add	r1, r5, #4
	ldrb	r1, [r1, r0]
	ldrb	r2, [sp, #24]
	add	r1, r1, r2
	and	r1, r1, #255	@ 0xff
	str	r1, [sp, #24]
	add	r0, r0, #1
	cmp	r0, r8
	bcc _a05E674
	add	r2, r5, #4
	mov	r1, r8
	ldr	r0, [sp, #20]
	bl _a000A7C
	str	r0, [sp, #20]
	mov	r2, r8
	add	r1, r5, #4
	mov	r0, r6
	bl _a0042C4
	cmp	r0, #0
	beq _a05E6CC
	mov	r7, #0
	b _a05E6DC
	add	r6, r6, #256	@ 0x100
	mov	r7, #1
	cmp	r8, #0
	bne _a05E648
	nop	{0}
	mov	r0, fp
	bl _a041234
	cmp	r7, #0
	beq _a05E748
	cmp	sl, #0
	beq _a05E748
	mov	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	str	r0, [sp, #12]
	str	r0, [sp, #16]
	ldr	r0, [pc, #120]	@ 0x5e790
	str	r0, [sp]
	ldr	r0, [sp, #20]
	mvn	r0, r0
	str	r0, [sp, #16]
	str	r9, [sp, #4]
	mov	r2, #20
	mov	r1, sp
	mov	r0, sl
	bl _a0042C4
	cmp	r0, #0
	beq _a05E744
	mov	r7, #0
	nop	{0}
	cmp	r7, #0
	bne _a05E760
	mov	r1, #7
	mov	r0, #5
	bl _a0127A0
	b _a05E76C
	mov	r1, #7
	mov	r0, r1
	bl _a0127A0
	b _a05E778
	nop	{0}
	b _a05E418
	nop	{0}
	nop	{0}
	b _a05E38C
	subcs	ip, r2, r2, asr sp
	subcs	ip, r2, r8, ror #26
	subcs	ip, r2, r4, lsl #27
	/* 5E790: tstne	r1, r1, lsl r1 */
	.word 0x11111111

/* ---- f_05E794 @ 0x05E794 (20 B) ---- */
	.section .t05E794,"ax",%progbits
	.global _f05E794
_f05E794:
	movw	r1, #1284	@ 0x504
	add	r0, r0, r1
	b _a06327C
	ldrb	r0, [r0, #1424]	@ 0x590
	bx	lr

/* ---- f_05E7A8 @ 0x05E7A8 (52 B) ---- */
	.section .t05E7A8,"ax",%progbits
	.global _f05E7A8
_f05E7A8:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #1432]	@ 0x598
	mov	r5, r1
	mov	r6, r2
	mvn	r1, #0
	bl _a051A8C
	add	r0, r4, #1280	@ 0x500
	strh	r5, [r0, #146]	@ 0x92
	strh	r6, [r0, #148]	@ 0x94
	ldr	r0, [r4, #1432]	@ 0x598
	pop	{r4, r5, r6, lr}
	b _a050268

/* ---- f_05E7DC @ 0x05E7DC (60 B) ---- */
	.section .t05E7DC,"ax",%progbits
	.global _f05E7DC
_f05E7DC:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #1432]	@ 0x598
	mov	r5, r1
	mov	r6, r2
	mvn	r1, #0
	bl _a051A8C
	add	r0, r4, #1280	@ 0x500
	ldrh	r1, [r0, #146]	@ 0x92
	strh	r1, [r5]
	ldrh	r0, [r0, #148]	@ 0x94
	strh	r0, [r6]
	ldr	r0, [r4, #1432]	@ 0x598
	pop	{r4, r5, r6, lr}
	b _a050268

/* ---- f_05E818 @ 0x05E818 (4 B) ---- */
	.section .t05E818,"ax",%progbits
	.global _f05E818
_f05E818:
	ldr	r0, [pc, #64]	@ 0x5e860

/* ---- f_05E81C @ 0x05E81C (72 B) ---- */
	.section .t05E81C,"ax",%progbits
	.global _f05E81C
_f05E81C:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	ldrb	r0, [r0]
	cmp	r0, #32
	bne _a05E858
	mov	r0, #0
	str	r0, [sp]
	str	r0, [sp, #4]
	mov	r0, #234	@ 0xea
	strb	r0, [sp]
	ldrb	r0, [r1, #34]	@ 0x22
	mov	r1, #5
	strb	r0, [sp, #1]
	mov	r0, sp
	bl _a015308
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)
	addscs	ip, r5, r2, ror #22

/* ---- f_05E864 @ 0x05E864 (588 B) ---- */
	.section .t05E864,"ax",%progbits
	.global _f05E864
_f05E864:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	movw	r0, #1284	@ 0x504
	add	r0, r0, r5
	mov	r7, r0
	bl _a063230
	mov	r4, #0
	add	r0, r4, r4, lsl #2
	add	r6, r5, r0, lsl #3
	add	r0, r6, #4
	bl _a057A40
	uxth	r1, r4
	add	r2, r6, #4
	mov	r0, r7
	bl _a063270
	add	r4, r4, #1
	cmp	r4, #32
	blt _a05E880
	mov	r0, r5
	bl _a0618F4
	str	r0, [r5, #1420]	@ 0x58c
	mov	r0, #0
	strb	r0, [r5, #1424]	@ 0x590
	add	r0, r5, #1280	@ 0x500
	mov	r1, #400	@ 0x190
	strh	r1, [r0, #146]	@ 0x92
	mov	r1, #240	@ 0xf0
	strh	r1, [r0, #148]	@ 0x94
	ldr	r1, [pc, #28]	@ 0x5e8f8
	ldr	r0, [pc, #28]	@ 0x5e8fc
	bl _a04D7C8
	cmp	r0, #0
	ble _a05E8F4
	str	r0, [r5, #1432]	@ 0x598
	pop	{r4, r5, r6, r7, r8, lr}
	b _a050268
	pop	{r4, r5, r6, r7, r8, pc}
	subcs	ip, r2, r6, lsl #27
	/* 5E8FC: @ <UNDEFINED> instruction: 0x201642b0 */
	.word 0x201642B0
	ldr	r9, [pc, #404]	@ 0x5ea9c
	sub	sp, sp, #16
	ldr	r8, [pc, #400]	@ 0x5eaa0
	mov	r6, r0
	mov	sl, #0
	mov	fp, #1
	add	r7, r0, #1280	@ 0x500
	ldr	r0, [r6, #1420]	@ 0x58c
	mvn	r2, #0
	mov	r1, sp
	bl _a051310
	ldr	r0, [sp]
	ldrb	r0, [r0, #4]
	cmp	r0, #0
	beq _a05EA04
	cmp	r0, #1
	beq _a05EA28
	cmp	r0, #2
	bne _a05E91C
	ldr	r0, [r6, #1432]	@ 0x598
	mvn	r1, #0
	bl _a051A8C
	ldr	r0, [sp]
	ldrsh	r1, [r9]
	ldrsh	r2, [r0, #18]
	add	r1, r1, #150	@ 0x96
	mul	r2, r2, r1
	smull	r3, r2, r8, r2
	asr	r3, r2, #5
	sub	r2, r3, r2, asr #31
	ldrh	r3, [r7, #146]	@ 0x92
	add	r2, r2, r3
	sxth	r5, r2
	cmp	r5, #0
	movlt	r5, #0
	blt _a05E998
	cmp	r5, #800	@ 0x320
	movwge	r5, #799	@ 0x31f
	ldrsh	r0, [r0, #20]
	mul	r0, r0, r1
	smull	r1, r0, r8, r0
	asr	r1, r0, #5
	sub	r0, r1, r0, asr #31
	ldrh	r1, [r7, #148]	@ 0x94
	add	r0, r0, r1
	sxth	r4, r0
	cmp	r4, #0
	movlt	r4, #0
	blt _a05E9CC
	cmp	r4, #480	@ 0x1e0
	movwge	r4, #479	@ 0x1df
	ldr	r0, [r6, #1432]	@ 0x598
	bl _a050268
	uxth	r2, r4
	uxth	r1, r5
	mov	r0, r6
	bl _a05E7A8
	ldr	r0, [sp]
	ldrb	r0, [r0, #14]
	tst	r0, #1
	beq _a05EA70
	uxth	r1, r4
	uxth	r0, r5
	bl _a0021B0
	b _a05EA74
	strb	sl, [r6, #1424]	@ 0x590
	mov	r1, #6
	mov	r0, #0
	bl _a016AF8
	mov	r1, #6
	mov	r0, #1
	bl _a016AF8
	bl _a0021FC
	b _a05E91C
	strb	fp, [r6, #1424]	@ 0x590
	mov	r0, #3
	strb	r0, [sp, #8]
	add	r0, sp, #8
	str	r0, [sp, #4]
	add	r2, sp, #4
	mov	r1, #6
	mov	r0, #0
	bl _a016AB4
	add	r2, sp, #4
	mov	r1, #6
	mov	r0, #1
	bl _a016AB4
	mov	r2, #240	@ 0xf0
	mov	r1, #400	@ 0x190
	mov	r0, r6
	bl _a05E7A8
	b _a05E91C
	bl _a0021FC
	ldr	r1, [sp]
	ldrh	r0, [r1, #16]
	tst	r0, #256	@ 0x100
	beq _a05E91C
	ldrh	r0, [r1, #34]	@ 0x22
	cmp	r0, #0
	beq _a05E91C
	mov	r0, r6
	bl _a05E818
	b _a05E91C
	umullcs	r0, r0, r8, r2	@ <UNPREDICTABLE>
	/* 5EAA0: mvnpl	r8, pc, lsl r5 */
	.word 0x51EB851F
	mov	r2, r1
	ldr	r1, [r0, #1420]	@ 0x58c
	b _a061920

/* ---- f_05EAB0 @ 0x05EAB0 (4 B) ---- */
	.section .t05EAB0,"ax",%progbits
	.global _f05EAB0
_f05EAB0:
	ldr	r1, [pc, #24]	@ 0x5ead0

/* ---- f_05EAB4 @ 0x05EAB4 (32 B) ---- */
	.section .t05EAB4,"ax",%progbits
	.global _f05EAB4
_f05EAB4:
	push	{r4, lr}
	movw	r4, #1284	@ 0x504
	str	r1, [r0]
	add	r0, r0, r4
	bl _a061804
	sub	r0, r0, r4
	pop	{r4, pc}
	subcs	ip, r2, r8, asr #22

/* ---- f_05EAD4 @ 0x05EAD4 (132 B) ---- */
	.section .t05EAD4,"ax",%progbits
	.global _f05EAD4
_f05EAD4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	str	r1, [r0, #16]
	movw	r0, #2196	@ 0x894
	add	r0, r0, r6
	mov	r7, r0
	bl _a0630DC
	mov	r4, #0
	add	r0, r4, r4, lsl #4
	add	r5, r6, r0, lsl #3
	add	r0, r5, #20
	bl _a05786C
	uxth	r1, r4
	add	r2, r5, #20
	mov	r0, r7
	bl _a06311C
	add	r4, r4, #1
	cmp	r4, #16
	blt _a05EAF4
	mov	r0, r6
	bl _a0618F4
	str	r0, [r6, #2268]	@ 0x8dc
	pop	{r4, r5, r6, r7, r8, pc}
	sub	sp, sp, #8
	mov	r4, r0
	mvn	r2, #0
	mov	r1, sp
	ldr	r0, [r4, #2268]	@ 0x8dc
	bl _a051310
	ldr	r0, [r4, #2272]	@ 0x8e0
	add	r0, r0, #1
	str	r0, [r4, #2272]	@ 0x8e0
	b _a05EB38

/* ---- f_05EB58 @ 0x05EB58 (4 B) ---- */
	.section .t05EB58,"ax",%progbits
	.global _f05EB58
_f05EB58:
	ldr	r1, [pc, #24]	@ 0x5eb78

/* ---- f_05EB5C @ 0x05EB5C (32 B) ---- */
	.section .t05EB5C,"ax",%progbits
	.global _f05EB5C
_f05EB5C:
	push	{r4, lr}
	movw	r4, #2196	@ 0x894
	str	r1, [r0]
	add	r0, r0, r4
	bl _a0617EC
	sub	r0, r0, r4
	pop	{r4, pc}
	subcs	ip, r2, r4, asr fp

/* ---- f_05EB7C @ 0x05EB7C (12 B) ---- */
	.section .t05EB7C,"ax",%progbits
	.global _f05EB7C
_f05EB7C:
	movw	r1, #33044	@ 0x8114
	add	r0, r0, r1
	b _a063174

/* ---- f_05EB88 @ 0x05EB88 (452 B) ---- */
	.section .t05EB88,"ax",%progbits
	.global _f05EB88
_f05EB88:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	str	r1, [r0, #16]
	movw	r0, #33044	@ 0x8114
	add	r0, r0, r6
	mov	r7, r0
	bl _a063128
	mov	r4, #0
	add	r0, r4, r4, lsl #7
	add	r5, r6, r0, lsl #3
	add	r0, r5, #20
	bl _a05786C
	uxth	r1, r4
	add	r2, r5, #20
	mov	r0, r7
	bl _a063168
	add	r4, r4, #1
	cmp	r4, #32
	blt _a05EBA8
	mov	r0, r6
	bl _a0618F4
	movw	r1, #33180	@ 0x819c
	str	r0, [r1, r6]
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r7, [pc, #312]	@ 0x5ed28
	sub	sp, sp, #8
	ldr	r6, [pc, #308]	@ 0x5ed2c
	mov	r5, #1
	add	r4, r0, #32768	@ 0x8000
	mvn	r2, #0
	mov	r1, sp
	ldr	r0, [r4, #412]	@ 0x19c
	bl _a051310
	ldr	r0, [r4, #416]	@ 0x1a0
	add	r0, r0, #1
	str	r0, [r4, #416]	@ 0x1a0
	ldr	r1, [sp]
	ldrb	r0, [r1, #8]
	cmp	r0, #32
	beq _a05EC68
	bgt _a05EC48
	cmp	r0, #6
	beq _a05ECB0
	cmp	r0, #21
	beq _a05ECC4
	cmp	r0, #27
	beq _a05ECD4
	b _a05ECE4
	cmp	r0, #35	@ 0x23
	strbeq	r5, [r7]
	beq _a05ECE4
	cmp	r0, #67	@ 0x43
	beq _a05ECA0
	cmp	r0, #96	@ 0x60
	beq _a05EC78
	b _a05ECE4
	ldr	r0, [r4, #436]	@ 0x1b4
	add	r0, r0, #1
	str	r0, [r4, #436]	@ 0x1b4
	b _a05ECE4
	ldr	r0, [r4, #432]	@ 0x1b0
	add	r0, r0, #1
	str	r0, [r4, #432]	@ 0x1b0
	ldrh	r2, [r1, #6]
	add	r1, r1, #8
	ldr	r0, [pc, #156]	@ 0x5ed30
	bl _a05405C
	mov	r0, #0
	bl _a0004D0
	b _a05ECE4
	ldr	r0, [r4, #440]	@ 0x1b8
	add	r0, r0, #1
	str	r0, [r4, #440]	@ 0x1b8
	b _a05ECE4
	ldr	r0, [r4, #420]	@ 0x1a4
	add	r0, r0, #1
	str	r0, [r4, #420]	@ 0x1a4
	bl _a0302BC
	b _a05ECE4
	ldr	r0, [r4, #424]	@ 0x1a8
	add	r0, r0, #1
	str	r0, [r4, #424]	@ 0x1a8
	b _a05ECE4
	str	r5, [r6, #4]
	ldr	r0, [r4, #428]	@ 0x1ac
	add	r0, r0, #1
	str	r0, [r4, #428]	@ 0x1ac
	ldr	r1, [sp]
	ldrb	r0, [r1, #8]
	cmp	r0, #6
	cmpne	r0, #21
	strb	r0, [r6]
	cmpne	r0, #27
	beq _a05EBFC
	ldrh	r2, [r1, #6]
	add	r1, r1, #8
	ldr	r0, [pc, #36]	@ 0x5ed34
	bl _a0541EC
	ldr	r0, [sp]
	add	r1, r0, #8
	ldrh	r2, [r0, #6]
	ldr	r0, [pc, #20]	@ 0x5ed38
	bl _a0541EC
	b _a05EBFC
	addcs	r4, r3, r0, asr fp
	subcs	r0, r5, ip, lsr r0
	subcs	r0, r6, fp, ror ip
	subcs	r0, r6, r0, lsl #8
	subcs	r0, r6, r0, asr #20
	mov	r2, r1
	movw	r1, #33180	@ 0x819c
	ldr	r1, [r1, r0]
	b _a061920

/* ---- f_05ED4C @ 0x05ED4C (4 B) ---- */
	.section .t05ED4C,"ax",%progbits
	.global _f05ED4C
_f05ED4C:
	ldr	r1, [pc, #24]	@ 0x5ed6c

/* ---- f_05ED50 @ 0x05ED50 (32 B) ---- */
	.section .t05ED50,"ax",%progbits
	.global _f05ED50
_f05ED50:
	push	{r4, lr}
	movw	r4, #33044	@ 0x8114
	str	r1, [r0]
	add	r0, r0, r4
	bl _a0617F4
	sub	r0, r0, r4
	pop	{r4, pc}
	subcs	ip, r2, r0, ror #22

/* ---- f_05ED70 @ 0x05ED70 (328 B) ---- */
	.section .t05ED70,"ax",%progbits
	.global _f05ED70
_f05ED70:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r3, r1
	ldr	r1, [pc, #304]	@ 0x5eeb0
	mov	r4, r0
	addeq	r3, r4, #88	@ 0x58
	sub	sp, sp, #8
	mov	r5, r2
	mov	r6, #1
	mov	r0, r3
	bl _a040D00
	movs	r7, r0
	moveq	r0, #1
	beq _a05EDDC
	mov	r0, #5
	bl _a014294
	mov	r0, #0
	bl _a04FE4C
	add	r1, sp, #4
	mov	r0, r7
	bl _a04A20C
	ldr	r0, [sp, #4]
	ldr	r1, [pc, #232]	@ 0x5eeb4
	cmp	r0, r1
	beq _a05EDE4
	mov	r0, r7
	bl _a041234
	mov	r0, #2
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r1, sp
	mov	r0, #0
	bl _a04FB2C
	ldr	r0, [sp]
	sub	r1, r0, #1
	mov	r0, #0
	str	r1, [sp]
	bl _a04DAC8
	mov	r1, #0
	mov	r0, r7
	bl _a014E64
	mov	r8, r0
	mov	r1, #0
	mov	r0, r1
	bl _a04DAC8
	cmp	r5, #0
	beq _a05EE94
	mov	r0, #1
	bl _a0004D0
	mov	r0, #1
	bl _a001C00
	mov	r0, #1
	bl _a001CE8
	mov	r0, #1
	bl _a001CD0
	mov	r0, #5
	bl _a04F7C0
	mov	r0, #0
	bl _a001CD0
	mov	r0, #170	@ 0xaa
	bl _a04F7C0
	ldrb	r2, [r4, #171]	@ 0xab
	mov	r1, r6
	mov	r0, r7
	bl _a010FD8
	mov	r4, r0
	mov	r0, r7
	bl _a041234
	cmp	r4, #0
	moveq	r0, #3
	beq _a05EDDC
	add	sp, sp, #8
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, r7
	bl _a041234
	cmp	r8, #0
	movne	r0, #2
	beq _a05EE88
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
	umaalcs	ip, r2, r7, sp
	subeq	r0, r3, sl, asr r7

/* ---- f_05EEB8 @ 0x05EEB8 (32 B) ---- */
	.section .t05EEB8,"ax",%progbits
	.global _f05EEB8
_f05EEB8:
	push	{r4, lr}
	mov	r4, r1
	bl _a05EFD8
	ldr	r2, [pc, #8]	@ 0x5eed4
	str	r2, [r0]
	strb	r4, [r0, #171]	@ 0xab
	pop	{r4, pc}
	subcs	ip, r2, r0, lsr #23

/* ---- f_05EED8 @ 0x05EED8 (24 B) ---- */
	.section .t05EED8,"ax",%progbits
	.global _f05EED8
_f05EED8:
	add	r3, r0, #55	@ 0x37
	mov	r2, r1
	ldr	r1, [pc, #4]	@ 0x5eeec
	add	r0, r0, #88	@ 0x58
	b _a0538DC
	umaalcs	ip, r2, sl, sp

/* ---- f_05EEF0 @ 0x05EEF0 (12 B) ---- */
	.section .t05EEF0,"ax",%progbits
	.global _f05EEF0
_f05EEF0:
	mov	r1, #0
	strb	r1, [r0, #87]	@ 0x57
	bx	lr

/* ---- f_05EEFC @ 0x05EEFC (132 B) ---- */
	.section .t05EEFC,"ax",%progbits
	.global _f05EEFC
_f05EEFC:
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #36	@ 0x24
	mov	r5, r1
	add	r0, r0, #20
	bl _a062320
	cmp	r0, #0
	beq _a05EF5C
	mov	r1, r5
	mov	r0, sp
	bl _a062DA8
	ldrb	r0, [r4, #87]	@ 0x57
	cmp	r0, #0
	beq _a05EF64
	mov	r1, sp
	add	r0, r4, #55	@ 0x37
	bl _a063404
	cmp	r0, #1
	bge _a05EF58
	mov	r2, #32
	mov	r1, sp
	add	r0, r4, #55	@ 0x37
	bl _a05405C
	mov	r0, #1
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, pc}
	mov	r2, #32
	mov	r1, sp
	add	r0, r4, #55	@ 0x37
	bl _a05405C
	mov	r0, #1
	strb	r0, [r4, #87]	@ 0x57
	b _a05EF58

/* ---- f_05EF80 @ 0x05EF80 (44 B) ---- */
	.section .t05EF80,"ax",%progbits
	.global _f05EF80
_f05EF80:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #32
	mov	r0, sp
	bl _a062DA8
	mov	r1, r0
	mov	r2, #32
	add	r0, r4, #137	@ 0x89
	bl _a05405C
	add	sp, sp, #32
	pop	{r4, pc}

/* ---- f_05EFAC @ 0x05EFAC (20 B) ---- */
	.section .t05EFAC,"ax",%progbits
	.global _f05EFAC
_f05EFAC:
	ldr	r1, [r0, #32]
	add	r2, r0, #55	@ 0x37
	add	r0, r0, #14
	add	r1, r1, r2
	b _a05F804

/* ---- f_05EFC0 @ 0x05EFC0 (24 B) ---- */
	.section .t05EFC0,"ax",%progbits
	.global _f05EFC0
_f05EFC0:
	mov	r2, #0
	strb	r2, [r0, #170]	@ 0xaa
	strb	r1, [r0, #136]	@ 0x88
	mov	r1, #1
	strb	r1, [r0, #169]	@ 0xa9
	bx	lr

/* ---- f_05EFD8 @ 0x05EFD8 (4 B) ---- */
	.section .t05EFD8,"ax",%progbits
	.global _f05EFD8
_f05EFD8:
	ldr	r1, [pc, #80]	@ 0x5f030

/* ---- f_05EFDC @ 0x05EFDC (96 B) ---- */
	.section .t05EFDC,"ax",%progbits
	.global _f05EFDC
_f05EFDC:
	push	{r4, lr}
	str	r1, [r0], #4
	ldr	r1, [pc, #72]	@ 0x5f034
	bl _a062D90
	ldr	r1, [pc, #68]	@ 0x5f038
	add	r0, r0, #10
	bl _a05F838
	ldr	r1, [pc, #52]	@ 0x5f034
	add	r0, r0, #30
	bl _a062D90
	ldr	r1, [pc, #40]	@ 0x5f034
	add	r0, r0, #11
	bl _a062DA8
	ldr	r1, [pc, #28]	@ 0x5f034
	add	r0, r0, #33	@ 0x21
	bl _a062DC0
	ldr	r1, [pc, #16]	@ 0x5f034
	add	r0, r0, #49	@ 0x31
	bl _a062DA8
	sub	r0, r0, #137	@ 0x89
	pop	{r4, pc}
	subcs	ip, r2, ip, lsr #23
	subcs	ip, r2, r8, lsr #31
	/* 5F038: umaalcs	ip, r2, r4, pc	@ <UNPREDICTABLE> */
	.word 0x2042CF94

/* ---- f_05F03C @ 0x05F03C (240 B) ---- */
	.section .t05F03C,"ax",%progbits
	.global _f05F03C
_f05F03C:
	push	{r3, r4, r5, r6, r7, lr}
	movs	r3, r1
	ldr	r1, [pc, #220]	@ 0x5f128
	addeq	r3, r0, #88	@ 0x58
	mov	r5, r2
	mov	r4, #1
	mov	r0, r3
	bl _a040D00
	movs	r6, r0
	moveq	r0, #1
	beq _a05F118
	mov	r0, #0
	bl _a0126F0
	mov	r7, r0
	mov	r2, #255	@ 0xff
	mov	r1, #524288	@ 0x80000
	/* 5F07C: blx	0x54138 */
	.word 0xFAFFD42D
	mov	r0, #3
	bl _a014294
	mov	r0, #0
	bl _a04FE4C
	mov	r2, r4
	mov	r1, r7
	mov	r0, r6
	bl _a00DBC8
	mov	r4, r0
	mov	r0, r6
	bl _a041234
	cmp	r5, #0
	beq _a05F11C
	mov	r0, #5
	bl _a014294
	mov	r0, #1
	bl _a0004D0
	mov	r0, #1
	bl _a001C18
	mov	r0, #1
	bl _a001C00
	mov	r0, #1
	bl _a001CE8
	mov	r0, #1
	bl _a04F7C0
	mov	r0, #0
	bl _a001C00
	mov	r0, #1
	bl _a04F7C0
	mov	r2, #1
	mov	r1, #524288	@ 0x80000
	mov	r0, r7
	bl _a00DF34
	cmp	r0, #0
	beq _a05F118
	lsr	r0, r0, #16
	strh	r0, [sp]
	mov	r0, #3
	pop	{r3, r4, r5, r6, r7, pc}
	adds	r0, r4, #0
	movne	r0, #2
	pop	{r3, r4, r5, r6, r7, pc}
	/* 5F128: umaalcs	ip, r2, pc, sp	@ <UNPREDICTABLE> */
	.word 0x2042CD9F

/* ---- f_05F12C @ 0x05F12C (24 B) ---- */
	.section .t05F12C,"ax",%progbits
	.global _f05F12C
_f05F12C:
	push	{r4, lr}
	bl _a05EFD8
	ldr	r1, [pc, #4]	@ 0x5f140
	str	r1, [r0]
	pop	{r4, pc}
	strhcs	ip, [r2], #-184	@ 0xffffff48

/* ---- f_05F144 @ 0x05F144 (84 B) ---- */
	.section .t05F144,"ax",%progbits
	.global _f05F144
_f05F144:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r0, r1
	str	r1, [r4, #4]
	str	r2, [r4, #8]
	/* 5F15C: blx	0x53ffe */
	.word 0xFBFFD3A6
	str	r0, [r4, #12]
	mov	r0, r5
	/* 5F168: blx	0x53ffe */
	.word 0xFBFFD3A3
	str	r0, [r4, #20]
	ldr	r0, [pc, #28]	@ 0x5f194
	/* 5F174: blx	0x53ffe */
	.word 0xFBFFD3A0
	ldr	r1, [r4, #12]
	add	r0, r0, r1
	str	r0, [r4, #16]
	ldr	r1, [r4, #20]
	add	r0, r0, r1
	str	r0, [r4]
	pop	{r4, r5, r6, pc}
	subcs	ip, r2, r2, lsr #27

/* ---- f_05F198 @ 0x05F198 (272 B) ---- */
	.section .t05F198,"ax",%progbits
	.global _f05F198
_f05F198:
	push	{r3, r4, r5, r6, r7, lr}
	movs	r3, r1
	ldr	r1, [pc, #252]	@ 0x5f2a4
	addeq	r3, r0, #88	@ 0x58
	mov	r5, r2
	mov	r6, #1
	mov	r0, r3
	bl _a040D00
	movs	r7, r0
	moveq	r0, #1
	beq _a05F288
	mov	r0, #5
	bl _a014294
	mov	r0, #0
	bl _a04FE4C
	mov	r1, sp
	mov	r0, #0
	bl _a04FB2C
	ldr	r0, [sp]
	sub	r1, r0, #1
	mov	r0, #0
	str	r1, [sp]
	bl _a04DAC8
	mov	r1, #0
	mov	r0, r7
	bl _a014E64
	mov	r4, r0
	mov	r1, #0
	mov	r0, r1
	bl _a04DAC8
	cmp	r5, #0
	beq _a05F28C
	mov	r0, #1
	bl _a0155B4
	mov	r0, #1
	bl _a015278
	mov	r0, #1
	bl _a0004D0
	mov	r0, #1
	bl _a001C00
	mov	r0, #1
	bl _a001CE8
	mov	r0, #1
	bl _a001C48
	mov	r0, #5
	bl _a04F7C0
	mov	r0, #0
	bl _a001CE8
	mov	r0, #40	@ 0x28
	bl _a04F7C0
	mov	r1, r6
	mov	r0, r7
	bl _a00CB14
	mov	r4, r0
	mov	r0, r7
	bl _a041234
	cmp	r4, #0
	moveq	r0, #3
	beq _a05F288
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
	mov	r0, r7
	bl _a041234
	cmp	r4, #0
	movne	r0, #2
	beq _a05F284
	pop	{r3, r4, r5, r6, r7, pc}
	subcs	ip, r2, r7, lsr #27

/* ---- f_05F2A8 @ 0x05F2A8 (24 B) ---- */
	.section .t05F2A8,"ax",%progbits
	.global _f05F2A8
_f05F2A8:
	push	{r4, lr}
	bl _a05EFD8
	ldr	r1, [pc, #4]	@ 0x5f2bc
	str	r1, [r0]
	pop	{r4, pc}
	subcs	ip, r2, r4, asr #23

/* ---- f_05F2C0 @ 0x05F2C0 (276 B) ---- */
	.section .t05F2C0,"ax",%progbits
	.global _f05F2C0
_f05F2C0:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r3, r1
	ldr	r1, [pc, #256]	@ 0x5f3d0
	mov	r4, r0
	addeq	r3, r4, #88	@ 0x58
	sub	sp, sp, #16
	mov	r7, r2
	mov	r6, #1
	mov	r0, r3
	bl _a040D00
	movs	r5, r0
	moveq	r0, #1
	beq _a05F3AC
	mov	r0, #5
	bl _a014294
	mov	r0, #0
	bl _a04FE4C
	mov	r1, sp
	mov	r0, #0
	bl _a04FB2C
	ldr	r0, [sp]
	sub	r1, r0, #1
	mov	r0, #0
	str	r1, [sp]
	bl _a04DAC8
	mov	r1, #0
	mov	r0, r5
	bl _a014E64
	mov	r8, r0
	mov	r1, #0
	mov	r0, r1
	bl _a04DAC8
	cmp	r7, #0
	beq _a05F3B4
	mov	r0, #1
	bl _a0004D0
	mov	r0, #1
	bl _a001C00
	mov	r0, #1
	bl _a001CE8
	ldrb	r0, [r4, #171]	@ 0xab
	mov	r2, #0
	mov	r3, #0
	str	r2, [sp, #8]
	mov	r2, r3
	cmp	r0, #0
	moveq	r1, #1
	movne	r1, #0
	strd	r0, [sp]
	mov	r1, r6
	mov	r0, r5
	bl _a00AB8C
	mov	r4, r0
	mov	r0, r5
	bl _a041234
	cmp	r4, #0
	moveq	r0, #3
	beq _a05F3AC
	mov	r0, #0
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, r5
	bl _a041234
	cmp	r8, #0
	movne	r0, #2
	beq _a05F3A8
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, pc}
	subcs	ip, r2, sl, lsr #27

/* ---- f_05F3D4 @ 0x05F3D4 (32 B) ---- */
	.section .t05F3D4,"ax",%progbits
	.global _f05F3D4
_f05F3D4:
	push	{r4, lr}
	mov	r4, r1
	bl _a05EFD8
	ldr	r2, [pc, #8]	@ 0x5f3f0
	str	r2, [r0]
	strb	r4, [r0, #171]	@ 0xab
	pop	{r4, pc}
	ldrdcs	ip, [r2], #-176	@ 0xffffff50

/* ---- f_05F3F4 @ 0x05F3F4 (1016 B) ---- */
	.section .t05F3F4,"ax",%progbits
	.global _f05F3F4
_f05F3F4:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r1
	sub	sp, sp, #172	@ 0xac
	mov	r5, r0
	mov	r7, r2
	mov	r9, #0
	mov	fp, #1
	mov	r1, #68	@ 0x44
	mov	r0, sp
	/* 5F418: blx	0x5419c */
	.word 0xFAFFD35F
	ldr	r1, [pc, #936]	@ 0x5f7cc
	cmp	r4, #0
	addeq	r4, r5, #88	@ 0x58
	mov	r0, r4
	bl _a040D00
	cmp	r0, #0
	str	r0, [sp, #88]	@ 0x58
	moveq	r0, #1
	beq _a05F610
	add	r1, sp, #92	@ 0x5c
	mov	r0, #0
	bl _a04FB2C
	ldr	r0, [sp, #92]	@ 0x5c
	sub	r1, r0, #1
	mov	r0, #0
	str	r1, [sp, #92]	@ 0x5c
	bl _a04DAC8
	ldr	r0, [sp, #88]	@ 0x58
	mov	r1, sp
	bl _a014E64
	mov	r8, r0
	mov	r1, #0
	mov	r0, r1
	bl _a04DAC8
	ldr	r0, [pc, #844]	@ 0x5f7d0
	mov	r4, #0
	ldrb	r0, [r0, #1]
	cmp	r0, #58	@ 0x3a
	bne _a05F50C
	mov	r0, sp
	ldr	sl, [pc, #824]	@ 0x5f7d4
	mov	r1, sl
	bl _a062384
	movs	r6, r0
	beq _a05F50C
	mov	r0, sl
	/* 5F4AC: blx	0x53ffe */
	.word 0xFBFFD2D2
	add	r6, r6, r0
	ldr	r0, [pc, #796]	@ 0x5f7d8
	mov	r2, #8
	mov	r1, r6
	strb	r4, [r6, #8]
	/* 5F4C4: blx	0x53f58 */
	.word 0xFAFFD2A3
	cmp	r0, #0
	bne _a05F50C
	mov	r1, r6
	add	r0, sp, #148	@ 0x94
	bl _a062D90
	mov	r1, r0
	mov	r2, #10
	add	r0, r5, #4
	bl _a05405C
	ldr	r1, [pc, #744]	@ 0x5f7dc
	add	r0, sp, #160	@ 0xa0
	bl _a062D90
	mov	r1, r0
	mov	r2, #10
	add	r0, r5, #44	@ 0x2c
	bl _a05405C
	mov	r9, #1
	cmp	r7, #0
	beq _a05F5F8
	mov	r0, #1
	bl _a0004D0
	mov	r0, #1
	bl _a001C00
	mov	r0, #1
	bl _a001CE8
	mov	r0, #256	@ 0x100
	bl _a0126F0
	str	r0, [sp, #128]	@ 0x80
	mov	r2, #30
	mov	r1, #5
	add	r0, sp, #96	@ 0x60
	bl _a0142AC
	ldr	r0, [sp, #88]	@ 0x58
	mov	r5, #0
	mov	r7, r5
	add	r1, sp, #144	@ 0x90
	bl _a04A20C
	ldr	r0, [sp, #144]	@ 0x90
	movw	r1, #577	@ 0x241
	cmp	r0, r1
	bls _a05F7C0
	str	r4, [sp, #68]	@ 0x44
	ldr	r2, [pc, #616]	@ 0x5f7e0
	sub	r0, r0, #576	@ 0x240
	str	r4, [sp, #72]	@ 0x48
	mov	r3, fp
	str	r4, [sp, #76]	@ 0x4c
	str	r4, [sp, #80]	@ 0x50
	str	r4, [sp, #84]	@ 0x54
	ldr	r1, [r2]
	str	r0, [sp, #92]	@ 0x5c
	add	r0, sp, #104	@ 0x68
	cmp	r1, #1
	ldr	r1, [sp, #88]	@ 0x58
	addeq	r4, r2, #64	@ 0x40
	addne	r4, r2, #32
	addeq	sl, r2, #32
	addne	sl, r2, #64	@ 0x40
	ldr	r6, [r4, #4]
	mov	r2, #0
	bl _a014C08
	ldr	r3, [pc, #544]	@ 0x5f7e4
	mov	r2, #0
	add	r0, sp, #96	@ 0x60
	bl _a0142B8
	bl _a014294
	cmp	r9, #0
	beq _a05F634
	mov	r6, #0
	mov	r2, #20
	mov	r1, #3932160	@ 0x3c0000
	mov	r0, r6
	bl _a004368
	cmp	r0, #0
	beq _a05F618
	b _a05F6B4
	ldr	r0, [sp, #88]	@ 0x58
	bl _a041234
	cmp	r8, #0
	movne	r0, #2
	bne _a05F610
	mov	r0, #0
	add	sp, sp, #172	@ 0xac
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r2, [sp, #92]	@ 0x5c
	mov	r1, r6
	add	r0, sp, #96	@ 0x60
	bl _a004368
	cmp	r0, #0
	bne _a05F6B4
	b _a05F664
	ldr	r1, [r4]
	mov	r2, #20
	mov	r0, #0
	bl _a004368
	cmp	r0, #0
	bne _a05F6B4
	ldr	r1, [r4, #4]
	ldr	r2, [sp, #92]	@ 0x5c
	add	r0, sp, #96	@ 0x60
	bl _a004368
	cmp	r0, #0
	bne _a05F6B4
	ldr	r1, [sp, #100]	@ 0x64
	mov	r2, #99	@ 0x63
	add	r0, sp, #136	@ 0x88
	bl _a0142AC
	mvn	r0, #0
	str	r0, [sp, #132]	@ 0x84
	bl _a000A34
	ldr	r0, [sp, #128]	@ 0x80
	add	r3, sp, #104	@ 0x68
	mov	r2, #256	@ 0x100
	mov	r1, #1
	bl _a014DC0
	movs	r8, r0
	beq _a05F734
	ldr	r1, [sp, #128]	@ 0x80
	mov	r2, r0
	mov	r0, r6
	bl _a0042C4
	cmp	r0, #0
	beq _a05F6C8
	ldr	r0, [sp, #88]	@ 0x58
	bl _a041234
	add	sp, sp, #172	@ 0xac
	mov	r0, #3
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #132]	@ 0x84
	mov	r1, r8
	ldr	r2, [sp, #128]	@ 0x80
	bl _a000A7C
	str	r0, [sp, #132]	@ 0x84
	add	r7, r7, r8
	ldr	r0, [sp, #92]	@ 0x5c
	add	r6, r6, #256	@ 0x100
	/* 5F6E8: blx	0x63adc */
	.word 0xFA0010FB
	mov	r8, r0
	mov	fp, r1
	mov	r0, r7
	/* 5F6F8: blx	0x63adc */
	.word 0xFA0010F7
	mov	r2, r8
	mov	r3, fp
	/* 5F704: blx	0x6373c */
	.word 0xFA00100C
	mov	r2, r0
	mov	r3, r1
	add	r0, sp, #136	@ 0x88
	bl _a0142B8
	bl _a014294
	tst	r5, #15
	bne _a05F72C
	mov	r0, #0
	bl _a04FE4C
	add	r5, r5, #1
	b _a05F680
	mov	r0, #100	@ 0x64
	bl _a014294
	ldr	r0, [sp, #88]	@ 0x58
	bl _a041234
	ldr	r0, [sp, #92]	@ 0x5c
	cmp	r0, r7
	bne _a05F7C0
	ldr	r0, [pc, #144]	@ 0x5f7e8
	str	r0, [sp, #68]	@ 0x44
	ldr	r0, [sp, #132]	@ 0x84
	mvn	r0, r0
	str	r0, [sp, #84]	@ 0x54
	cmp	r9, #0
	ldr	r0, [sp, #92]	@ 0x5c
	str	r0, [sp, #72]	@ 0x48
	beq _a05F790
	mov	r2, #20
	add	r1, sp, #68	@ 0x44
	mov	r0, #3932160	@ 0x3c0000
	bl _a0042C4
	cmp	r0, #0
	beq _a05F60C
	b _a05F7C0
	ldr	r0, [r4]
	mov	r2, #20
	add	r1, sp, #68	@ 0x44
	bl _a0042C4
	cmp	r0, #0
	bne _a05F7C0
	ldr	r1, [sl]
	mov	r2, #20
	mov	r0, #0
	bl _a004368
	cmp	r0, #0
	beq _a05F60C
	add	sp, sp, #172	@ 0xac
	mov	r0, #3
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	subcs	ip, r2, sp, lsr #27
	/* 5F7D0: ldrdcs	r0, [r0], r8 */
	.word 0x208001D8
	strhcs	ip, [r2], #-208	@ 0xffffff30
	strhcs	ip, [r2], #-212	@ 0xffffff2c
	strhcs	ip, [r2], #-221	@ 0xffffff23
	addscs	r6, r4, r4, lsl #22
	svccc	0x00f00000	@ IMB
	/* 5F7E8: tstne	r1, r1, lsl r1 */
	.word 0x11111111

/* ---- f_05F7EC @ 0x05F7EC (24 B) ---- */
	.section .t05F7EC,"ax",%progbits
	.global _f05F7EC
_f05F7EC:
	push	{r4, lr}
	bl _a05EFD8
	ldr	r1, [pc, #4]	@ 0x5f800
	str	r1, [r0]
	pop	{r4, pc}
	ldrdcs	ip, [r2], #-188	@ 0xffffff44

/* ---- f_05F804 @ 0x05F804 (52 B) ---- */
	.section .t05F804,"ax",%progbits
	.global _f05F804
_f05F804:
	ldrb	r2, [r1]
	strb	r2, [r0]
	ldrb	r2, [r1, #1]
	strb	r2, [r0, #1]
	mov	r2, #45	@ 0x2d
	strb	r2, [r0, #2]
	ldrb	r2, [r1, #2]
	strb	r2, [r0, #3]
	ldrb	r1, [r1, #3]
	strb	r1, [r0, #4]
	mov	r1, #0
	strb	r1, [r0, #5]
	bx	lr

/* ---- f_05F838 @ 0x05F838 (20 B) ---- */
	.section .t05F838,"ax",%progbits
	.global _f05F838
_f05F838:
	push	{r4, lr}
	mov	r4, r0
	bl _a05F804
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_05F84C @ 0x05F84C (128 B) ---- */
	.section .t05F84C,"ax",%progbits
	.global _f05F84C
_f05F84C:
	mov	r1, #0
	push	{r4, r5}
	mov	r3, r1
	strb	r3, [r0, r1]
	add	r1, r1, #1
	cmp	r1, #256	@ 0x100
	blt _a05F858
	mov	r1, #129	@ 0x81
	ldr	r4, [pc, #84]	@ 0x5f8c8
	movw	ip, #9900	@ 0x26ac
	sub	r2, r1, #129	@ 0x81
	cmp	r2, #0
	strble	r3, [r0, r1]
	ble _a05F89C
	movw	r5, #3223	@ 0xc97
	mla	r2, r2, r5, ip
	smull	r5, r2, r4, r2
	asr	r5, r2, #12
	sub	r2, r5, r2, asr #31
	strb	r2, [r0, r1]
	add	r1, r1, #1
	cmp	r1, #251	@ 0xfb
	blt _a05F874
	mov	r1, #251	@ 0xfb
	mov	r2, #39	@ 0x27
	strb	r2, [r0, r1]
	add	r1, r1, #1
	cmp	r1, #256	@ 0x100
	blt _a05F8B0
	pop	{r4, r5}
	bx	lr
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^

/* ---- f_05F8CC @ 0x05F8CC (96 B) ---- */
	.section .t05F8CC,"ax",%progbits
	.global _f05F8CC
_f05F8CC:
	ldr	ip, [pc, #84]	@ 0x5f928
	mov	r1, #0
	push	{r4, r5}
	movw	r3, #8500	@ 0x2134
	mov	r4, r1
	b _a05F90C
	cmp	r1, #0
	ble _a05F90C
	movw	r2, #3098	@ 0xc1a
	mla	r2, r2, r1, r3
	smull	r5, r2, ip, r2
	asr	r5, r2, #12
	sub	r2, r5, r2, asr #31
	add	r5, r0, r1
	strb	r2, [r5, #512]	@ 0x200
	b _a05F914
	add	r2, r0, r1
	strb	r4, [r2, #512]	@ 0x200
	add	r1, r1, #1
	cmp	r1, #256	@ 0x100
	blt _a05F8E4
	pop	{r4, r5}
	bx	lr
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^

/* ---- f_05F92C @ 0x05F92C (148 B) ---- */
	.section .t05F92C,"ax",%progbits
	.global _f05F92C
_f05F92C:
	mov	r1, #0
	push	{r4, r5}
	mov	r3, r1
	add	r2, r0, r1
	add	r1, r1, #1
	cmp	r1, #256	@ 0x100
	strb	r3, [r2, #256]	@ 0x100
	blt _a05F938
	ldr	r4, [pc, #104]	@ 0x5f9bc
	mov	r1, #129	@ 0x81
	movw	ip, #9900	@ 0x26ac
	sub	r2, r1, #129	@ 0x81
	cmp	r2, #0
	ble _a05F984
	movw	r5, #3223	@ 0xc97
	mla	r2, r2, r5, ip
	smull	r5, r2, r4, r2
	asr	r5, r2, #12
	sub	r2, r5, r2, asr #31
	add	r5, r0, r1
	strb	r2, [r5, #256]	@ 0x100
	b _a05F98C
	add	r2, r0, r1
	strb	r3, [r2, #256]	@ 0x100
	add	r1, r1, #1
	cmp	r1, #251	@ 0xfb
	blt _a05F958
	mov	r1, #251	@ 0xfb
	mov	r2, #39	@ 0x27
	add	r3, r0, r1
	add	r1, r1, #1
	strb	r2, [r3, #256]	@ 0x100
	cmp	r1, #256	@ 0x100
	blt _a05F9A0
	pop	{r4, r5}
	bx	lr
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^

/* ---- f_05F9C0 @ 0x05F9C0 (96 B) ---- */
	.section .t05F9C0,"ax",%progbits
	.global _f05F9C0
_f05F9C0:
	ldr	ip, [pc, #84]	@ 0x5fa1c
	mov	r1, #0
	push	{r4, r5}
	movw	r3, #8500	@ 0x2134
	mov	r4, r1
	b _a05FA00
	cmp	r1, #0
	ble _a05FA00
	movw	r2, #3098	@ 0xc1a
	mla	r2, r2, r1, r3
	smull	r5, r2, ip, r2
	asr	r5, r2, #12
	sub	r2, r5, r2, asr #31
	add	r5, r0, r1
	strb	r2, [r5, #768]	@ 0x300
	b _a05FA08
	add	r2, r0, r1
	strb	r4, [r2, #768]	@ 0x300
	add	r1, r1, #1
	cmp	r1, #256	@ 0x100
	blt _a05F9D8
	pop	{r4, r5}
	bx	lr
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^

/* ---- f_05FA20 @ 0x05FA20 (148 B) ---- */
	.section .t05FA20,"ax",%progbits
	.global _f05FA20
_f05FA20:
	mov	r1, #0
	push	{r4, r5}
	mov	r3, r1
	add	r2, r0, r1
	add	r1, r1, #1
	cmp	r1, #256	@ 0x100
	strb	r3, [r2, #1024]	@ 0x400
	blt _a05FA2C
	ldr	r4, [pc, #104]	@ 0x5fab0
	mov	r1, #129	@ 0x81
	movw	ip, #9900	@ 0x26ac
	sub	r2, r1, #129	@ 0x81
	cmp	r2, #0
	ble _a05FA78
	movw	r5, #3636	@ 0xe34
	mla	r2, r2, r5, ip
	smull	r5, r2, r4, r2
	asr	r5, r2, #12
	sub	r2, r5, r2, asr #31
	add	r5, r0, r1
	strb	r2, [r5, #1024]	@ 0x400
	b _a05FA80
	add	r2, r0, r1
	strb	r3, [r2, #1024]	@ 0x400
	add	r1, r1, #1
	cmp	r1, #251	@ 0xfb
	blt _a05FA4C
	mov	r1, #251	@ 0xfb
	mov	r2, #44	@ 0x2c
	add	r3, r0, r1
	add	r1, r1, #1
	strb	r2, [r3, #1024]	@ 0x400
	cmp	r1, #256	@ 0x100
	blt _a05FA94
	pop	{r4, r5}
	bx	lr
	ldmvs	fp, {r0, r2, r3, r5, r7, r8, r9, fp, pc}^

/* ---- f_05FAB4 @ 0x05FAB4 (4 B) ---- */
	.section .t05FAB4,"ax",%progbits
	.global _f05FAB4
_f05FAB4:
	ldr	r1, [pc, #44]	@ 0x5fae8

/* ---- f_05FAB8 @ 0x05FAB8 (52 B) ---- */
	.section .t05FAB8,"ax",%progbits
	.global _f05FAB8
_f05FAB8:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	ldr	r0, [r1]
	ldr	r1, [r1, #4]
	strd	r0, [sp]
	mov	r0, #0
	strb	r0, [sp, #1]
	mov	r1, #6
	mov	r0, sp
	bl _a015308
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)
	subcs	ip, r2, ip, ror #29

/* ---- f_05FAEC @ 0x05FAEC (224 B) ---- */
	.section .t05FAEC,"ax",%progbits
	.global _f05FAEC
_f05FAEC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldrb	r7, [r1, #1]
	mov	r6, #0
	ldr	r0, [r0, #1600]	@ 0x640
	sub	sp, sp, #72	@ 0x48
	mov	r8, r1
	mov	r4, r6
	cmp	r0, #0
	ble _a05FB38
	add	r1, r5, r4, lsl #4
	add	r0, r8, #3
	bl _a04D44C
	cmp	r0, #0
	beq _a05FBC4
	ldr	r0, [r5, #1600]	@ 0x640
	add	r4, r4, #1
	cmp	r0, r4
	bgt _a05FB14
	mov	r0, #0
	str	r0, [sp]
	mov	r4, #2
	str	r0, [sp, #20]
	cmp	r7, #66	@ 0x42
	strb	r7, [sp]
	strb	r4, [sp, #1]
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	str	r0, [sp, #12]
	strb	r0, [sp, #2]
	str	r0, [sp, #16]
	str	r0, [sp, #24]
	str	r0, [sp, #28]
	str	r0, [sp, #32]
	movne	r0, #1
	cmp	r6, #0
	beq _a05FB98
	mov	r1, #1
	strb	r1, [sp, #2]
	mov	r1, r6
	bl _a00F7A0
	cmp	r0, #0
	strbne	r4, [sp, #2]
	mov	r0, #195	@ 0xc3
	strb	r0, [sp, #36]	@ 0x24
	mov	r2, #33	@ 0x21
	mov	r1, sp
	add	r0, sp, #37	@ 0x25
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #36	@ 0x24
	bl _a015308
	add	sp, sp, #72	@ 0x48
	pop	{r4, r5, r6, r7, r8, pc}
	add	r6, r5, r4, lsl #4
	b _a05FB38

/* ---- f_05FBCC @ 0x05FBCC (220 B) ---- */
	.section .t05FBCC,"ax",%progbits
	.global _f05FBCC
_f05FBCC:
	push	{r4, r5, lr}
	mov	r2, #0
	ldrb	ip, [r1, #1]
	sub	sp, sp, #76	@ 0x4c
	ldrb	r3, [r1, #3]
	mov	r1, #1
	str	r2, [sp]
	str	r2, [sp, #20]
	cmp	ip, #66	@ 0x42
	strb	ip, [sp]
	moveq	r5, #0
	strb	r1, [sp, #1]
	movne	r5, #1
	str	r2, [sp, #4]
	cmp	r3, #255	@ 0xff
	str	r2, [sp, #8]
	mov	ip, sp
	str	r2, [sp, #12]
	strb	r2, [sp, #2]
	str	r2, [sp, #16]
	str	r2, [sp, #24]
	str	r2, [sp, #28]
	str	r2, [sp, #32]
	beq _a05FC84
	add	r1, r0, r3, lsl #4
	add	r0, ip, #3
	mov	r4, r1
	/* 5FC38: blx	0x53fb8 */
	.word 0xFAFFD0DE
	mov	r1, r4
	mov	r0, r5
	bl _a00F7A0
	cmp	r0, #0
	beq _a05FC58
	mov	r0, #2
	strb	r0, [sp, #2]
	mov	r0, #195	@ 0xc3
	strb	r0, [sp, #36]	@ 0x24
	mov	r2, #33	@ 0x21
	mov	r1, sp
	add	r0, sp, #37	@ 0x25
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #36	@ 0x24
	bl _a015308
	add	sp, sp, #76	@ 0x4c
	pop	{r4, r5, pc}
	ldr	r2, [r0, #1600]	@ 0x640
	cmp	r2, #100	@ 0x64
	strbge	r1, [sp, #2]
	bge _a05FC58
	mov	r1, r0
	add	r3, ip, #3
	mov	r0, r5
	bl _a00F69C
	b _a05FC58

/* ---- f_05FCA8 @ 0x05FCA8 (724 B) ---- */
	.section .t05FCA8,"ax",%progbits
	.global _f05FCA8
_f05FCA8:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r0
	ldr	r7, [pc, #680]	@ 0x5ff60
	sub	sp, sp, #116	@ 0x74
	mov	r5, r1
	ldr	r0, [r7]
	bl _a031DAC
	str	r0, [sp, #44]	@ 0x2c
	mov	r4, #0
	ldrb	r0, [r5, #3]
	mov	r1, #800	@ 0x320
	ldrb	r6, [r5, #1]
	mov	r3, r4
	str	r4, [sp, #100]	@ 0x64
	mov	r2, r4
	str	r0, [sp, #108]	@ 0x6c
	mov	r0, #480	@ 0x1e0
	str	r0, [sp, #4]
	ldr	r0, [sp, #44]	@ 0x2c
	str	r1, [sp]
	movw	r1, #2081	@ 0x821
	bl _a034B28
	mov	r0, #24
	movw	r8, #794	@ 0x31a
	str	r0, [sp, #4]
	mov	r3, #3
	ldr	r0, [sp, #44]	@ 0x2c
	mov	r2, r3
	movw	r1, #12678	@ 0x3186
	str	r8, [sp]
	bl _a034B28
	ldr	r3, [pc, #568]	@ 0x5ff64
	mov	r2, #3
	ldr	r0, [sp, #44]	@ 0x2c
	mov	r1, r2
	bl _a034DA0
	ldr	r0, [pc, #556]	@ 0x5ff6c
	mov	sl, #15
	ldr	fp, [pc, #544]	@ 0x5ff68
	mov	r3, #400	@ 0x190
	str	sl, [sp]
	mov	r2, #4
	add	r0, r0, r6, lsl #2
	str	fp, [sp, #4]
	ldr	r1, [r0, #-256]	@ 0xffffff00
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	mov	r3, #3
	str	r0, [sp, #4]
	mov	r2, #30
	ldr	r0, [sp, #44]	@ 0x2c
	movw	r1, #19049	@ 0x4a69
	str	r8, [sp]
	bl _a034B28
	ldr	r3, [pc, #484]	@ 0x5ff70
	mov	r2, #3
	ldr	r0, [sp, #44]	@ 0x2c
	mov	r1, #30
	bl _a034E8C
	strd	sl, [sp]
	mov	r3, #400	@ 0x190
	ldr	r1, [pc, #460]	@ 0x5ff74
	mov	r2, #220	@ 0xdc
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a0354C0
	cmp	r6, #66	@ 0x42
	mov	r2, #16
	moveq	r8, #0
	movne	r8, #1
	add	r1, r5, #6
	add	r0, sp, #48	@ 0x30
	bl _a05405C
	ldr	r1, [pc, #420]	@ 0x5ff78
	mov	r2, #15
	add	r0, sp, #48	@ 0x30
	/* 5FDD8: blx	0x53f58 */
	.word 0xFAFFD05E
	cmp	r0, #0
	beq _a05FDF0
	ldrb	r0, [sp, #48]	@ 0x30
	cmp	r0, #0
	bne _a05FE14
	str	r4, [sp, #48]	@ 0x30
	str	r4, [sp, #52]	@ 0x34
	add	r3, sp, #48	@ 0x30
	str	r4, [sp, #56]	@ 0x38
	mov	r1, r9
	str	r4, [sp, #60]	@ 0x3c
	mov	r0, r8
	ldr	r2, [r9, #1600]	@ 0x640
	bl _a00F69C
	ldr	r2, [sp, #108]	@ 0x6c
	add	r1, sp, #48	@ 0x30
	mov	r0, r8
	bl _a00F8A8
	add	r2, sp, #104	@ 0x68
	add	r1, sp, #100	@ 0x64
	mov	r0, #1
	bl _a0107C0
	movs	r5, r0
	beq _a05FE54
	cmp	r5, #1
	beq _a05FE9C
	bl _a0040A4
	cmp	r0, #0
	beq _a05FE90
	b _a05FECC
	ldr	r0, [sp, #100]	@ 0x64
	movw	r2, #297	@ 0x129
	mov	r1, #240	@ 0xf0
	uxth	r3, r0
	ldr	r0, [sp, #44]	@ 0x2c
	bl _a02198C
	mov	r0, #1
	bl _a032738
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	ldr	r0, [r7]
	bl _a031DAC
	str	r0, [sp, #44]	@ 0x2c
	b _a05FE24
	bl _a05FAB4
	add	sp, sp, #116	@ 0x74
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #44]	@ 0x2c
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
	str	r4, [sp, #8]
	mov	r0, #16
	str	r4, [sp, #28]
	cmp	r5, #1
	strb	r6, [sp, #8]
	strb	r0, [sp, #9]
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	strbeq	r4, [sp, #10]
	str	r4, [sp, #24]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	str	r4, [sp, #40]	@ 0x28
	beq _a05FF30
	ldr	r0, [sp, #104]	@ 0x68
	cmp	r0, #1
	beq _a05FF28
	cmp	r0, #2
	moveq	r0, #3
	movne	r0, #255	@ 0xff
	strb	r0, [sp, #10]
	b _a05FF30
	mov	r0, #2
	strb	r0, [sp, #10]
	mov	r0, #195	@ 0xc3
	strb	r0, [sp, #64]	@ 0x40
	mov	r2, #33	@ 0x21
	add	r1, sp, #8
	add	r0, sp, #65	@ 0x41
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #64	@ 0x40
	bl _a015308
	bl _a060794
	add	sp, sp, #116	@ 0x74
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r4, r3, ip, lsr #24
	/* 5FF64: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9
	subcs	ip, r2, r2, asr #27
	subcs	ip, r2, r9, asr #27

/* ---- f_05FF7C @ 0x05FF7C (712 B) ---- */
	.section .t05FF7C,"ax",%progbits
	.global _f05FF7C
_f05FF7C:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r1
	ldr	r8, [pc, #672]	@ 0x6022c
	sub	sp, sp, #92	@ 0x5c
	ldr	r0, [r8]
	bl _a031DAC
	str	r0, [sp, #80]	@ 0x50
	mov	r0, #480	@ 0x1e0
	ldrb	r5, [r4, #1]
	mov	r3, #800	@ 0x320
	ldrb	r9, [r4, #3]
	ldrb	sl, [r4, #4]
	mov	r4, #0
	str	r0, [sp]
	mov	r2, r4
	ldr	r0, [sp, #80]	@ 0x50
	mov	r1, r4
	str	r4, [sp, #88]	@ 0x58
	bl _a034A8C
	mov	r0, #24
	movw	r6, #794	@ 0x31a
	str	r0, [sp, #4]
	mov	r3, #3
	str	r6, [sp]
	mov	r2, r3
	ldr	r0, [sp, #80]	@ 0x50
	movw	r1, #12678	@ 0x3186
	bl _a034B28
	ldr	r3, [pc, #572]	@ 0x60230
	mov	r2, #3
	ldr	r0, [sp, #80]	@ 0x50
	mov	r1, r2
	bl _a034DA0
	ldr	r0, [pc, #560]	@ 0x60238
	mov	r7, #15
	ldr	fp, [pc, #548]	@ 0x60234
	mov	r3, #400	@ 0x190
	str	r7, [sp]
	mov	r2, #4
	add	r0, r0, r5, lsl #2
	str	fp, [sp, #4]
	ldr	r1, [r0, #-256]	@ 0xffffff00
	ldr	r0, [sp, #80]	@ 0x50
	bl _a0354C0
	mov	r0, #448	@ 0x1c0
	str	r6, [sp]
	str	r0, [sp, #4]
	mov	r3, #3
	ldr	r0, [sp, #80]	@ 0x50
	mov	r2, #30
	movw	r1, #19049	@ 0x4a69
	bl _a034B28
	ldr	r3, [pc, #488]	@ 0x6023c
	mov	r2, #3
	ldr	r0, [sp, #80]	@ 0x50
	mov	r1, #30
	bl _a034E8C
	str	r7, [sp]
	mov	r3, #400	@ 0x190
	ldr	r1, [pc, #464]	@ 0x60240
	mov	r2, #220	@ 0xdc
	ldr	r0, [sp, #80]	@ 0x50
	str	fp, [sp, #4]
	bl _a0354C0
	cmp	r5, #65	@ 0x41
	ldr	r1, [sp, #92]	@ 0x5c
	moveq	r0, #0
	moveq	r7, #32000	@ 0x7d00
	movne	r0, #1
	movne	r7, #200	@ 0xc8
	mov	r3, sl
	mov	r2, r9
	bl _a00F8C0
	add	r2, sp, #84	@ 0x54
	add	r1, sp, #88	@ 0x58
	mov	r0, #0
	bl _a0107C0
	movs	r6, r0
	beq _a0600D0
	cmp	r6, #1
	beq _a06011C
	bl _a0040A4
	cmp	r0, #0
	beq _a06010C
	b _a06014C
	ldr	r0, [sp, #88]	@ 0x58
	movw	r2, #297	@ 0x129
	mov	r1, #240	@ 0xf0
	uxth	r3, r0
	ldr	r0, [sp, #80]	@ 0x50
	bl _a02198C
	mov	r0, #1
	bl _a032738
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	ldr	r0, [r8]
	bl _a031DAC
	str	r0, [sp, #80]	@ 0x50
	b _a0600A0
	bl _a05FAB4
	add	sp, sp, #100	@ 0x64
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	ldr	r0, [sp, #80]	@ 0x50
	mov	r3, #100	@ 0x64
	movw	r2, #297	@ 0x129
	mov	r1, #240	@ 0xf0
	bl _a02198C
	mov	r0, #1
	bl _a032738
	bl _a032F48
	mvn	r0, #0
	bl _a0514D4
	ldr	r0, [r8]
	bl _a031DAC
	str	r4, [sp, #8]
	mov	r0, #16
	str	r4, [sp, #28]
	cmp	r6, #1
	strb	r5, [sp, #8]
	str	r4, [sp, #12]
	str	r4, [sp, #16]
	str	r4, [sp, #20]
	strb	r0, [sp, #9]
	str	r4, [sp, #24]
	str	r4, [sp, #32]
	str	r4, [sp, #36]	@ 0x24
	str	r4, [sp, #40]	@ 0x28
	beq _a0601B8
	ldr	r0, [sp, #84]	@ 0x54
	cmp	r0, #1
	moveq	r0, #2
	beq _a0601CC
	cmp	r0, #2
	movne	r0, #255	@ 0xff
	strbne	r0, [sp, #10]
	moveq	r0, #3
	beq _a0601CC
	ldr	r0, [sp, #84]	@ 0x54
	cmp	r0, #0
	beq _a0601D4
	b _a0601EC
	strb	r4, [sp, #10]
	add	r1, sp, #11
	mov	r0, r7
	bl _a034958
	b _a0601A8
	strb	r0, [sp, #10]
	b _a0601EC
	cmp	r5, #65	@ 0x41
	movne	r0, #1
	movne	r1, #200	@ 0xc8
	moveq	r0, #0
	moveq	r1, #32000	@ 0x7d00
	bl _a00F800
	mov	r0, #195	@ 0xc3
	mov	r2, #33	@ 0x21
	strb	r0, [sp, #44]	@ 0x2c
	add	r1, sp, #8
	add	r0, sp, #45	@ 0x2d
	bl _a05405C
	mov	r1, #34	@ 0x22
	add	r0, sp, #44	@ 0x2c
	bl _a015308
	bl _a060794
	ldr	r0, [sp, #84]	@ 0x54
	add	sp, sp, #100	@ 0x64
	cmp	r0, #0
	moveq	r0, #1
	movne	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	addcs	r4, r3, ip, lsr #24
	/* 60230: @ <UNDEFINED> instruction: 0x2016cfd8 */
	.word 0x2016CFD8
	addcs	r0, r0, r4, lsr #21
	addcs	r4, r3, ip, ror #24
	eorscs	r1, pc, r0, lsr #9
	ldrdcs	ip, [r2], #-217	@ 0xffffff27

