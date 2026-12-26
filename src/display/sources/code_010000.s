/*
 * DISPLAY 固件代码区 0x010000-0x01FFFF
 * 每段一个 .tXXXXXX section, 链接时放回原始地址。
 * 分支用绝对符号 _aXXXXXX; 无法由汇编器精确复现的指令用 .word + 注释。
 */
	.syntax unified
	.arm

/* ---- f_010168 @ 0x010168 (344 B) ---- */
	.section .t010168,"ax",%progbits
	.global _f010168
_f010168:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, #2
	mov	r0, #1
	bl _a0040BC
	mov	r0, #20
	bl _a04F7C0
	mov	r0, #73	@ 0x49
	bl _a03EBC8
	ldr	r4, [pc, #-1520]	@ 0xfba0
	movs	r5, r0
	mov	r6, #5
	beq _a0101AC
	bl _a001D54
	cmp	r0, #0
	beq _a0101AC
	mvn	r5, #0
	strb	r6, [r4, #6]
	mov	r0, #0
	bl _a0040BC
	mov	r0, #20
	bl _a04F7C0
	cmp	r5, #0
	bne _a010274
	sub	r0, pc, #1008	@ 0x3f0
	bl _a04B130
	cmp	r0, #0
	beq _a0101E4
	bl _a001D54
	cmp	r0, #0
	beq _a010274
	b _a010260
	add	r0, pc, #144	@ 0x90
	bl _a04B130
	cmp	r0, #0
	beq _a010204
	bl _a001D54
	cmp	r0, #0
	beq _a010274
	b _a010260
	add	r0, pc, #132	@ 0x84
	bl _a04B130
	cmp	r0, #0
	beq _a010224
	bl _a001D54
	cmp	r0, #0
	beq _a010274
	b _a010260
	add	r0, pc, #120	@ 0x78
	bl _a04B130
	cmp	r0, #0
	beq _a010244
	bl _a001D54
	cmp	r0, #0
	beq _a010274
	b _a010260
	add	r0, pc, #104	@ 0x68
	bl _a04B130
	cmp	r0, #0
	beq _a010268
	bl _a001D54
	cmp	r0, #0
	beq _a010274
	strb	r6, [r4, #6]
	b _a010274
	mov	r0, #0
	mov	r7, #1
	strb	r0, [r4, #6]
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, pc}
	ldrbmi	r3, [ip], -r9, asr #20
	/* 10280: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	/* 10284: cmpvs	r3, r0, lsr ip */
	.word 0x61435C30
	rsbsvc	r7, r5, #112, 8	@ 0x70000000
	andeq	r0, r0, r5, rrx
	ldrbmi	r3, [ip], -r9, asr #20
	/* 10294: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	strbvs	r5, [sp, #-3120]	@ 0xfffff3d0
	/* 1029C: cmnvc	r9, #27904	@ 0x6d00 */
	.word 0x73694C6D
	andeq	r0, r0, r4, ror r0
	ldrbmi	r3, [ip], -r9, asr #20
	/* 102A8: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	strbvs	r5, [sp, #-3120]	@ 0xfffff3d0
	andeq	r7, r0, lr, ror #10
	ldrbmi	r3, [ip], -r9, asr #20
	/* 102B8: cmpcc	r8, r4, asr r4 */
	.word 0x31584454
	mrrcvs	12, 3, r5, r0, cr0

/* ---- f_0102C0 @ 0x0102C0 (8 B) ---- */
	.section .t0102C0,"ax",%progbits
	.global _f0102C0
_f0102C0:
	stmdbvs	ip, {r0, r5, r6, r8, fp, ip, sp, lr}^
	andeq	r7, r0, r3, ror r4

/* ---- f_0102C8 @ 0x0102C8 (836 B) ---- */
	.section .t0102C8,"ax",%progbits
	.global _f0102C8
_f0102C8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	mov	r8, r0
	mov	r0, #100	@ 0x64
	mov	r4, r3
	mov	r1, #0
	umull	r2, r3, r5, r0
	ldr	r6, [pc, #676]	@ 0x10590
	sub	sp, sp, #32
	mla	r0, r4, r0, r3
	mla	r1, r5, r1, r0
	subs	r0, r5, #10240	@ 0x2800
	sbcs	r0, r4, #0
	bcs _a010330
	lsl	r0, r1, #22
	orr	r0, r0, r2, lsr #10
	/* 10308: blx	0x63adc */
	.word 0xFA014DF3
	mov	r2, #0
	mov	r3, r6
	/* 10314: blx	0x6373c */
	.word 0xFA014D08
	mov	r2, r0
	mov	r3, r1
	add	r1, pc, #620	@ 0x26c
	mov	r0, r8
	/* 10328: blx	0x538e4 */
	.word 0xFA010D6D
	b _a010568
	mov	r0, #10
	mov	ip, #0
	ldr	r7, [pc, #604]	@ 0x1059c
	umull	r3, lr, r5, r0
	mla	r0, r4, r0, lr
	mla	r0, r5, ip, r0
	subs	ip, r5, #102400	@ 0x19000
	sbcs	ip, r4, #0
	bcs _a010384
	lsr	r1, r3, #10
	orr	r0, r1, r0, lsl #22
	/* 1035C: blx	0x63adc */
	.word 0xFA014DDE
	mov	r2, #0
	mov	r3, r7
	/* 10368: blx	0x6373c */
	.word 0xFA014CF3
	mov	r2, r0
	mov	r3, r1
	add	r1, pc, #548	@ 0x224
	mov	r0, r8
	/* 1037C: blx	0x538e4 */
	.word 0xFA010D58
	b _a010568
	subs	ip, r5, #1024000	@ 0xfa000
	sbcs	ip, r4, #0
	bcs _a0103A8
	lsr	r1, r5, #10
	orr	r2, r1, r4, lsl #22
	add	r1, pc, #520	@ 0x208
	mov	r0, r8
	/* 103A0: blx	0x538e4 */
	.word 0xFA010D4F
	b _a010568
	subs	ip, r5, #10485760	@ 0xa00000
	sbcs	ip, r4, #0
	bcs _a0103E4
	lsl	r0, r1, #12
	orr	r0, r0, r2, lsr #20
	/* 103BC: blx	0x63adc */
	.word 0xFA014DC6
	mov	r2, #0
	mov	r3, r6
	/* 103C8: blx	0x6373c */
	.word 0xFA014CDB
	mov	r2, r0
	mov	r3, r1
	add	r1, pc, #468	@ 0x1d4
	mov	r0, r8
	/* 103DC: blx	0x538e4 */
	.word 0xFA010D40
	b _a010568
	subs	ip, r5, #104857600	@ 0x6400000
	sbcs	ip, r4, #0
	bcs _a010420
	lsr	r1, r3, #20
	orr	r0, r1, r0, lsl #12
	/* 103F8: blx	0x63adc */
	.word 0xFA014DB7
	mov	r2, #0
	mov	r3, r7
	/* 10404: blx	0x6373c */
	.word 0xFA014CCC
	mov	r2, r0
	mov	r3, r1
	add	r1, pc, #416	@ 0x1a0
	mov	r0, r8
	/* 10418: blx	0x538e4 */
	.word 0xFA010D31
	b _a010568
	subs	ip, r5, #1048576000	@ 0x3e800000
	sbcs	ip, r4, #0
	bcs _a010444
	lsr	r1, r5, #20
	orr	r2, r1, r4, lsl #12
	add	r1, pc, #388	@ 0x184
	mov	r0, r8
	/* 1043C: blx	0x538e4 */
	.word 0xFA010D28
	b _a010568
	adds	ip, r5, #-2147483648	@ 0x80000000
	sbcs	ip, r4, #2
	bcs _a010480
	lsl	r0, r1, #2
	orr	r0, r0, r2, lsr #30
	/* 10458: blx	0x63adc */
	.word 0xFA014D9F
	mov	r2, #0
	mov	r3, r6
	/* 10464: blx	0x6373c */
	.word 0xFA014CB4
	mov	r2, r0
	mov	r3, r1
	add	r1, pc, #336	@ 0x150
	mov	r0, r8
	/* 10478: blx	0x538e4 */
	.word 0xFA010D19
	b _a010568
	cmp	r4, #25
	bcs _a0104B8
	lsr	r1, r3, #30
	orr	r0, r1, r0, lsl #2
	/* 10490: blx	0x63adc */
	.word 0xFA014D91
	mov	r2, #0
	mov	r3, r7
	/* 1049C: blx	0x6373c */
	.word 0xFA014CA6
	mov	r2, r0
	mov	r3, r1
	add	r1, pc, #288	@ 0x120
	mov	r0, r8
	/* 104B0: blx	0x538e4 */
	.word 0xFA010D0B
	b _a010568
	cmp	r4, #250	@ 0xfa
	bcs _a0104D8
	lsr	r1, r5, #30
	orr	r2, r1, r4, lsl #2
	add	r1, pc, #264	@ 0x108
	mov	r0, r8
	/* 104D0: blx	0x538e4 */
	.word 0xFA010D03
	b _a010568
	cmp	r4, #2560	@ 0xa00
	bcs _a01050C
	lsr	r0, r1, #8
	/* 104E4: blx	0x63adc */
	.word 0xFA014D7C
	mov	r2, #0
	mov	r3, r6
	/* 104F0: blx	0x6373c */
	.word 0xFA014C91
	mov	r2, r0
	mov	r3, r1
	add	r1, pc, #220	@ 0xdc
	mov	r0, r8
	/* 10504: blx	0x538e4 */
	.word 0xFA010CF6
	b _a010568
	cmp	r4, #25600	@ 0x6400
	bcs _a010540
	lsr	r0, r0, #8
	/* 10518: blx	0x63adc */
	.word 0xFA014D6F
	mov	r2, #0
	mov	r3, r7
	/* 10524: blx	0x6373c */
	.word 0xFA014C84
	mov	r2, r0
	mov	r3, r1
	add	r1, pc, #176	@ 0xb0
	mov	r0, r8
	/* 10538: blx	0x538e4 */
	.word 0xFA010CE9
	b _a010568
	cmp	r4, #256000	@ 0x3e800
	bcs _a01055C
	lsr	r2, r4, #8
	add	r1, pc, #156	@ 0x9c
	mov	r0, r8
	/* 10554: blx	0x538e4 */
	.word 0xFA010CE2
	b _a010568
	add	r1, pc, #148	@ 0x94
	mov	r0, r8
	/* 10564: blx	0x538e4 */
	.word 0xFA010CDE
	mov	r2, r5
	mov	r3, r4
	add	r1, pc, #140	@ 0x8c
	mov	r0, sp
	/* 10578: blx	0x538e4 */
	.word 0xFA010CD9
	mov	r1, sp
	mov	r0, r8
	bl _a054038
	add	sp, sp, #32
	pop	{r4, r5, r6, r7, r8, pc}
	subsmi	r0, r9, r0
	ldrtvs	r2, [r2], -r5, lsr #28
	subeq	r4, r2, r0, lsr #22
	eormi	r0, r4, r0
	ldrtvs	r2, [r1], -r5, lsr #28
	subeq	r4, r2, r0, lsr #22
	/* 105A8: blmi	0x829644 */
	.word 0x4B206425
	andeq	r0, r0, r2, asr #32
	ldrtvs	r2, [r2], -r5, lsr #28
	subeq	r4, r2, r0, lsr #26
	ldrtvs	r2, [r1], -r5, lsr #28
	subeq	r4, r2, r0, lsr #26
	/* 105C0: cfstrsmi	mvf6, [r0, #-148]!	@ 0xffffff6c */
	.word 0x4D206425
	andeq	r0, r0, r2, asr #32
	ldrtvs	r2, [r2], -r5, lsr #28
	subeq	r4, r2, r0, lsr #14
	ldrtvs	r2, [r1], -r5, lsr #28
	subeq	r4, r2, r0, lsr #14
	strmi	r6, [r0, -r5, lsr #8]!
	andeq	r0, r0, r2, asr #32
	ldrtvs	r2, [r2], -r5, lsr #28
	subeq	r5, r2, r0, lsr #8
	ldrtvs	r2, [r1], -r5, lsr #28
	subeq	r5, r2, r0, lsr #8
	strtpl	r6, [r0], #-1061	@ 0xfffffbdb
	andeq	r0, r0, r2, asr #32
	eorscc	r3, r0, r1, lsr r0
	/* 105FC: blcs	0x10a5684 */
	.word 0x2B425420
	andeq	r0, r0, r0
	stcvs	8, cr2, [r5], #-128	@ 0xffffff80
	eoreq	r7, r9, ip, ror #10

/* ---- f_01060C @ 0x01060C (216 B) ---- */
	.section .t01060C,"ax",%progbits
	.global _f01060C
_f01060C:
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #76	@ 0x4c
	mov	r0, #73	@ 0x49
	add	r2, sp, #68	@ 0x44
	add	r1, sp, #64	@ 0x40
	bl _a04AAC4
	cmp	r0, #0
	mov	r4, #0
	beq _a01068C
	mov	r0, sp
	add	r1, pc, #124	@ 0x7c
	/* 1063C: blx	0x538e4 */
	.word 0xFA010CA8
	mov	r2, sp
	add	r1, pc, #120	@ 0x78
	mov	r0, r5
	/* 1064C: blx	0x538e4 */
	.word 0xFA010CA4
	add	r2, sp, #68	@ 0x44
	add	r1, sp, #64	@ 0x40
	mov	r0, #73	@ 0x49
	bl _a04A420
	cmp	r0, #0
	beq _a0106A4
	mov	r0, sp
	add	r1, pc, #72	@ 0x48
	/* 10670: blx	0x538e4 */
	.word 0xFA010C9B
	mov	r2, sp
	add	r1, pc, #84	@ 0x54
	add	r0, r5, #64	@ 0x40
	/* 10680: blx	0x538e4 */
	.word 0xFA010C97
	add	sp, sp, #76	@ 0x4c
	pop	{r4, r5, pc}
	ldrd	r0, [sp, #64]	@ 0x40
	adds	r2, r4, r1
	adc	r3, r0, r4
	mov	r0, sp
	bl _a0102C8
	b _a010640
	ldrd	r0, [sp, #64]	@ 0x40
	adds	r2, r4, r1
	adc	r3, r0, r4
	mov	r0, sp
	bl _a0102C8
	b _a010674
	/* 106BC: mcrvs	14, 3, r6, cr11, cr5, {2} */
	.word 0x6E6B6E55
	rsbeq	r7, lr, pc, ror #14
	strbmi	r5, [r5, #-582]	@ 0xfffffdba
	/* 106C8: cmpmi	r0, r0, lsr #6 */
	.word 0x41505320
	/* 106CC: bcc	0x821be0 */
	.word 0x3A204543
	rsbseq	r2, r3, r0, lsr #10
	/* 106D4: cmpmi	r0, r3, asr #2 */
	.word 0x41504143
	ldmdbpl	r4, {r0, r1, r6, r8, fp, lr}^
	/* 106DC: bcc	0x818764 */
	.word 0x3A202020
	rsbseq	r2, r3, r0, lsr #10

/* ---- f_0106E4 @ 0x0106E4 (220 B) ---- */
	.section .t0106E4,"ax",%progbits
	.global _f0106E4
_f0106E4:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mvn	r7, #0
	ldr	r4, [pc, #-2900]	@ 0xfba0
	sub	sp, sp, #12
	mov	r8, #0
	mov	r6, #1
	mov	r5, #2
	mov	r9, #4
	str	r7, [sp]
	add	r3, sp, #8
	ldr	r0, [r4, #12]
	mov	r2, #5
	movw	r1, #65535	@ 0xffff
	bl _a051864
	cmp	r0, #0
	bne _a0107B8
	ldr	r0, [sp, #8]
	cmp	r0, #1
	beq _a01074C
	cmp	r0, #2
	beq _a01079C
	cmp	r0, #3
	bne _a010704
	bl _a010168
	strb	r0, [r4, #3]
	b _a010704
	ldrb	r2, [r4, #2]
	ldrb	r0, [r4, #1]
	ldr	r1, [pc, #-3000]	@ 0xfba4
	bl _a00FBCC
	str	r0, [r4, #8]
	cmn	r0, #58	@ 0x3a
	strbeq	r5, [r4, #4]
	beq _a010788
	cmn	r0, #11
	beq _a010790
	cmp	r0, #0
	strbeq	r8, [r4, #4]
	strbeq	r6, [r4, #3]
	strbne	r9, [r4, #4]
	beq _a010704
	strb	r5, [r4, #3]
	b _a010704
	strb	r6, [r4, #4]
	strb	r5, [r4, #3]
	b _a010704
	mov	r2, #100	@ 0x64
	mov	r1, #0
	mov	r0, sp
	bl _a0142AC
	mov	r0, sp
	bl _a00FDE8
	b _a010744
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_0107C0 @ 0x0107C0 (144 B) ---- */
	.section .t0107C0,"ax",%progbits
	.global _f0107C0
_f0107C0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r7, [pc, #-3120]	@ 0xfba0
	mov	r4, r2
	mov	r6, r1
	mov	r8, #0
	ldrb	r0, [r7]
	cmp	r0, #0
	beq _a010818
	mov	r0, #0
	bl _a04FE4C
	bl _a0142A0
	str	r0, [r6]
	ldrb	r0, [r7, #3]
	cmp	r0, #0
	beq _a010814
	cmp	r5, #0
	strb	r8, [r7]
	ldrbeq	r1, [r7, #5]
	ldrbne	r1, [r7, #4]
	str	r1, [r4]
	pop	{r4, r5, r6, r7, r8, pc}
	mov	r0, #1
	strb	r0, [r7]
	mov	r0, #0
	strb	r8, [r7, #3]
	bl _a014294
	bl _a0142A0
	str	r0, [r6]
	cmp	r5, #0
	ldr	r0, [r7, #12]
	movne	r1, #1
	moveq	r1, #2
	bl _a04FF80
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_010850 @ 0x010850 (240 B) ---- */
	.section .t010850,"ax",%progbits
	.global _f010850
_f010850:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, r0
	ldr	r7, [pc, #-3264]	@ 0xfba0
	mov	r9, r1
	mov	r8, #0
	ldrb	r0, [r7]
	cmp	r0, #0
	beq _a0108F4
	mov	r0, #20
	bl _a04F7C0
	ldr	r0, [pc, #320]	@ 0x109c0
	ldr	r1, [r0]
	ldr	r0, [r1, #760]	@ 0x2f8
	cmp	r0, #0
	beq _a0108C8
	ldr	r1, [r1, #756]	@ 0x2f4
	sub	sl, r0, r1
	/* 10894: blx	0x63adc */
	.word 0xFA014C90
	mov	r5, r0
	mov	r6, r1
	mov	r0, sl
	/* 108A4: blx	0x63adc */
	.word 0xFA014C8C
	mov	r2, r5
	mov	r3, r6
	/* 108B0: blx	0x6373c */
	.word 0xFA014BA1
	ldr	r3, [pc, #-812]	@ 0x10590
	mov	r2, #0
	/* 108BC: blx	0x63b04 */
	.word 0xFA014C90
	/* 108C0: blx	0x639f4 */
	.word 0xFA014C4B
	str	r0, [r4]
	ldrb	r0, [r7, #3]
	cmp	r0, #0
	beq _a0108EC
	mov	r1, #0
	mov	r0, r1
	bl _a04DAC8
	strb	r8, [r7]
	ldrb	r0, [r7, #6]
	str	r0, [r9]
	ldrb	r0, [r7, #3]
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #1
	mov	r1, sp
	strb	r0, [r7]
	mov	r0, #0
	strb	r8, [r7, #3]
	str	r8, [r4]
	bl _a04FB2C
	ldr	r0, [sp]
	sub	r1, r0, #1
	mov	r0, #0
	str	r1, [sp]
	bl _a04DAC8
	ldr	r0, [r7, #12]
	mov	r1, #3
	bl _a04FF80
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	mov	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_010940 @ 0x010940 (4 B) ---- */
	.section .t010940,"ax",%progbits
	.global _f010940
_f010940:
	mov	r1, #0

/* ---- f_010944 @ 0x010944 (28 B) ---- */
	.section .t010944,"ax",%progbits
	.global _f010944
_f010944:
	push	{r4, lr}
	mov	r0, r1
	bl _a04DAC8
	ldr	r1, [pc, #-3512]	@ 0xfba0
	mov	r0, #0
	strb	r0, [r1]
	pop	{r4, pc}

/* ---- f_010960 @ 0x010960 (4 B) ---- */
	.section .t010960,"ax",%progbits
	.global _f010960
_f010960:
	ldr	r2, [pc, #92]	@ 0x109c4

/* ---- f_010964 @ 0x010964 (104 B) ---- */
	.section .t010964,"ax",%progbits
	.global _f010964
_f010964:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	ldr	r0, [r2, #36]	@ 0x24
	ldr	r1, [r2, #40]	@ 0x28
	ldr	r2, [r2, #44]	@ 0x2c
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04E07C
	cmp	r0, #0
	ble _a0109B8
	ldr	r1, [pc, #-3580]	@ 0xfba0
	str	r0, [r1, #12]
	mov	r0, #0
	ldr	r1, [pc, #32]	@ 0x109c8
	bl _a04F174
	cmp	r0, #0
	ble _a0109B8
	mov	r1, #0
	bl _a050700
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)
	addcs	r5, r3, r0, lsr #3
	andscs	r4, r6, ip, lsl #3
	/* 109C8: mulscs	r6, r4, r1 */
	.word 0x20164194

/* ---- f_0109CC @ 0x0109CC (96 B) ---- */
	.section .t0109CC,"ax",%progbits
	.global _f0109CC
_f0109CC:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r4, #0
	mov	r7, r3
	mov	r8, r2
	mov	r9, r1
	mov	sl, r0
	mov	r5, r4
	cmp	r5, r8
	cmplt	r4, r7
	bge _a010A24
	add	r0, sl, r5
	mov	r6, r0
	mov	r2, sp
	mov	r1, #2
	bl _a012830
	and	r1, r0, #255	@ 0xff
	ldr	r0, [sp]
	cmp	r6, r0
	strbne	r1, [r9, r4]
	addne	r4, r4, #1
	addne	r5, r5, #2
	bne _a0109E8
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_010A2C @ 0x010A2C (184 B) ---- */
	.section .t010A2C,"ax",%progbits
	.global _f010A2C
_f010A2C:
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	sub	sp, sp, #260	@ 0x104
	mov	r6, r0
	mov	r1, #256	@ 0x100
	mov	r0, sp
	/* 10A44: blx	0x5419c */
	.word 0xFA010DD4
	mov	r4, #0
	mov	r5, sp
	mov	r0, #1
	bl _a04F7C0
	ldr	r0, [r6]
	add	r1, r5, r4
	mov	r2, #64	@ 0x40
	ldr	r3, [r0, #16]
	mov	r0, r6
	blx	r3
	add	r4, r4, r0
	str	r0, [sp, #256]	@ 0x100
	cmp	r4, #256	@ 0x100
	mvncs	r0, #0
	bcs _a010ADC
	cmp	r0, #0
	bne _a010A50
	add	r0, pc, #548	@ 0x224
	/* 10A90: blx	0x53ffe */
	.word 0xFB010D59
	sub	r6, r4, r0
	add	r1, pc, #544	@ 0x220
	add	r0, r5, r6
	mov	r4, r0
	bl _a054268
	cmp	r0, #0
	beq _a010AC8
	mov	r0, r4
	add	r1, pc, #524	@ 0x20c
	bl _a054268
	cmp	r0, #0
	movne	r0, #0
	bne _a010ADC
	mov	r2, r6
	mov	r1, sp
	mov	r0, r7
	bl _a05405C
	mov	r0, r6
	add	sp, sp, #260	@ 0x104
	pop	{r4, r5, r6, r7, pc}

/* ---- f_010AE4 @ 0x010AE4 (64 B) ---- */
	.section .t010AE4,"ax",%progbits
	.global _f010AE4
_f010AE4:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	mov	r0, r1
	/* 10AF8: blx	0x53ffe */
	.word 0xFB010D3F
	mov	r2, r0
	ldr	r0, [r4]
	mov	r1, r5
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	mov	r1, r6
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a010A2C

/* ---- f_010B24 @ 0x010B24 (164 B) ---- */
	.section .t010B24,"ax",%progbits
	.global _f010B24
_f010B24:
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #324	@ 0x144
	mov	r5, r1
	mov	r2, r1
	add	r1, pc, #400	@ 0x190
	add	r0, sp, #288	@ 0x120
	/* 10B40: blx	0x538e4 */
	.word 0xFA010B67
	mov	r2, sp
	add	r1, sp, #288	@ 0x120
	mov	r0, r4
	bl _a010AE4
	cmn	r0, #1
	beq _a010BC0
	mov	r2, r5
	add	r1, pc, #368	@ 0x170
	add	r0, sp, #256	@ 0x100
	/* 10B68: blx	0x538e4 */
	.word 0xFA010B5D
	add	r0, sp, #256	@ 0x100
	/* 10B70: blx	0x53ffe */
	.word 0xFB010D21
	mov	r2, r0
	add	r1, sp, #256	@ 0x100
	mov	r0, sp
	bl _a04D4E8
	cmp	r0, #0
	bne _a010BBC
	add	r0, sp, #256	@ 0x100
	/* 10B90: blx	0x53ffe */
	.word 0xFB010D19
	mov	r1, sp
	add	r2, sp, #320	@ 0x140
	add	r4, r0, r1
	mov	r1, #4
	mov	r0, r4
	bl _a012830
	uxth	r0, r0
	ldr	r1, [sp, #320]	@ 0x140
	cmp	r1, r4
	bne _a010BC0
	mvn	r0, #0
	add	sp, sp, #324	@ 0x144
	pop	{r4, r5, pc}

/* ---- f_010BC8 @ 0x010BC8 (60 B) ---- */
	.section .t010BC8,"ax",%progbits
	.global _f010BC8
_f010BC8:
	push	{r4, r5, lr}
	mov	r5, r3
	sub	sp, sp, #36	@ 0x24
	mov	r4, r0
	mov	r3, r2
	mov	r2, r1
	add	r1, pc, #252	@ 0xfc
	mov	r0, sp
	/* 10BE8: blx	0x538e4 */
	.word 0xFA010B3D
	mov	r2, r5
	mov	r1, sp
	mov	r0, r4
	bl _a010AE4
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, pc}

/* ---- f_010C04 @ 0x010C04 (88 B) ---- */
	.section .t010C04,"ax",%progbits
	.global _f010C04
_f010C04:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	uxth	r6, r2
	lsr	r0, r2, #16
	sub	sp, sp, #256	@ 0x100
	mov	r4, r1
	mov	r2, r0
	orr	r1, r1, #48	@ 0x30
	mov	r3, sp
	mov	r0, r5
	bl _a010BC8
	cmn	r0, #1
	beq _a010C54
	orr	r1, r4, #49	@ 0x31
	mov	r3, sp
	mov	r2, r6
	mov	r0, r5
	bl _a010BC8
	cmn	r0, #1
	movne	r0, #0
	add	sp, sp, #256	@ 0x100
	pop	{r4, r5, r6, pc}

/* ---- f_010C5C @ 0x010C5C (152 B) ---- */
	.section .t010C5C,"ax",%progbits
	.global _f010C5C
_f010C5C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r2
	mov	r6, r1
	mov	r7, r0
	mov	r5, #0
	b _a010C9C
	orr	r1, r6, #50	@ 0x32
	mov	r0, r7
	bl _a010B24
	cmn	r0, #1
	popeq	{r4, r5, r6, r7, r8, pc}
	asrs	r0, r0, #12
	cmpne	r0, #8
	beq _a010CB0
	mov	r0, #1
	bl _a04F7C0
	subs	r4, r4, #1
	bcs _a010C74
	cmp	r5, #0
	mvneq	r0, #0
	popeq	{r4, r5, r6, r7, r8, pc}
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	subcc	r4, r6, fp, asr r9
	eorseq	r5, lr, pc, lsr sp
	subcc	r4, r6, fp, asr r9
	eorseq	r5, lr, r0, lsr sp
	subcc	r4, r6, fp, asr r9
	eorseq	r5, lr, r1, lsr sp
	eorcc	r2, r5, r2, ror r0
	andeq	r5, sp, r4, lsr r8
	eorcc	r2, r5, r2, ror r0
	/* 10CDC: beq	0x366db4 */
	.word 0x0A0D5834
	andeq	r0, r0, r0
	eorcc	r2, r5, r7, ror r0
	strcs	r5, [ip, #-2100]!	@ 0xfffff7cc
	/* 10CEC: cfldrdeq	mvd3, [r8, #-192]	@ 0xffffff40 */
	.word 0x0D583430
	andeq	r0, r0, r0

/* ---- f_010CF4 @ 0x010CF4 (80 B) ---- */
	.section .t010CF4,"ax",%progbits
	.global _f010CF4
_f010CF4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r3
	mov	r7, r1
	mov	r8, r0
	mov	r4, #0
	add	r6, r2, r2, lsr #31
	b _a010D38
	add	r0, r4, #12288	@ 0x3000
	orr	r0, r0, r7
	uxth	r1, r0
	mov	r0, r8
	bl _a010B24
	lsr	r1, r0, #8
	strb	r1, [r5, r4, lsl #1]
	add	r1, r5, r4, lsl #1
	add	r4, r4, #1
	strb	r0, [r1, #1]
	cmp	r4, r6, asr #1
	blt _a010D10
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_010D44 @ 0x010D44 (100 B) ---- */
	.section .t010D44,"ax",%progbits
	.global _f010D44
_f010D44:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	ldr	r4, [pc, #1724]	@ 0x11410
	mov	r6, r0
	ldrb	r1, [r4]
	cmp	r1, #0
	bne _a010D70
	mov	r0, #2
	bl _a01F6D0
	mov	r1, #1
	strb	r1, [r4]
	mov	r0, #2
	bl _a01FDB8
	mov	r0, #2
	bl _a01F73C
	mov	r3, #255	@ 0xff
	mov	r2, r5
	mov	r1, r6
	mov	r0, #2
	bl _a01FD1C
	mov	r0, #2
	bl _a01FEFC
	pop	{r4, r5, r6, lr}
	mov	r0, #2
	b _a01F7B0

/* ---- f_010DA8 @ 0x010DA8 (156 B) ---- */
	.section .t010DA8,"ax",%progbits
	.global _f010DA8
_f010DA8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	sub	sp, sp, #256	@ 0x100
	mov	r7, r0
	mov	r5, r2
	mov	r1, #256	@ 0x100
	mov	r0, sp
	/* 10DC4: blx	0x5419c */
	.word 0xFA010CF4
	mov	r0, #2359296	@ 0x240000
	mov	r6, #30
	mov	r4, #0
	add	r8, r0, r8, lsl #12
	uxth	r1, r5
	mov	r2, r8
	mov	r0, r7
	bl _a010C04
	cmn	r0, #1
	beq _a010E2C
	mov	r3, sp
	uxth	r0, r5
	mov	r2, #3
	orr	r1, r0, #50	@ 0x32
	mov	r0, r7
	bl _a010BC8
	cmn	r0, #1
	beq _a010E2C
	mov	r2, #1000	@ 0x3e8
	uxth	r1, r5
	mov	r0, r7
	bl _a010C5C
	cmn	r0, #1
	movne	r0, #1
	bne _a010E3C
	add	r4, r4, #1
	cmp	r4, r6
	movge	r0, #0
	blt _a010DD8
	add	sp, sp, #256	@ 0x100
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_010E44 @ 0x010E44 (404 B) ---- */
	.section .t010E44,"ax",%progbits
	.global _f010E44
_f010E44:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r6, r1
	sub	sp, sp, #260	@ 0x104
	mov	fp, r0
	mov	r4, r3
	mov	r7, r2
	mov	r1, #256	@ 0x100
	mov	r0, sp
	/* 10E64: blx	0x5419c */
	.word 0xFA010CCC
	mov	r0, #0
	bl _a0126F0
	mov	r5, r0
	add	sl, r0, #8192	@ 0x2000
	mov	r9, #30
	mov	r3, r6
	mov	r2, #8192	@ 0x2000
	mov	r1, #1
	bl _a014DC0
	cmp	r0, #0
	str	r0, [sp, #256]	@ 0x100
	beq _a010FD0
	mov	r2, #255	@ 0xff
	mov	r1, #4096	@ 0x1000
	mov	r0, sl
	/* 10EA4: blx	0x54138 */
	.word 0xFA010CA3
	ldr	r2, [sp, #256]	@ 0x100
	mov	r3, #4096	@ 0x1000
	mov	r1, sl
	mov	r0, r5
	bl _a0109CC
	mov	r2, sl
	mov	r1, #4096	@ 0x1000
	movw	r0, #65535	@ 0xffff
	bl _a0009FC
	mov	r8, r0
	mov	r0, #2359296	@ 0x240000
	mov	r6, #0
	add	r7, r0, r7, lsl #12
	orr	r5, r4, #50	@ 0x32
	mov	r1, #4096	@ 0x1000
	mov	r0, sl
	bl _a010D44
	uxth	r1, r4
	mov	r2, r7
	mov	r0, fp
	bl _a010C04
	cmn	r0, #1
	beq _a010FC0
	mov	r3, sp
	uxth	r1, r5
	mov	r2, #3
	mov	r0, fp
	bl _a010BC8
	cmn	r0, #1
	beq _a010FC0
	mov	r2, #1000	@ 0x3e8
	uxth	r1, r4
	mov	r0, fp
	bl _a010C5C
	cmn	r0, #1
	beq _a010FC0
	mov	r3, sp
	uxth	r1, r5
	mov	r2, #4
	mov	r0, fp
	bl _a010BC8
	cmn	r0, #1
	beq _a010FC0
	mov	r2, #1000	@ 0x3e8
	uxth	r1, r4
	mov	r0, fp
	bl _a010C5C
	cmn	r0, #1
	beq _a010FC0
	mov	r3, sp
	uxth	r1, r5
	mov	r2, #5
	mov	r0, fp
	bl _a010BC8
	cmn	r0, #1
	beq _a010FC0
	mov	r2, #1000	@ 0x3e8
	uxth	r1, r4
	mov	r0, fp
	bl _a010C5C
	cmn	r0, #1
	beq _a010FC0
	uxth	r0, r4
	orr	r1, r0, #51	@ 0x33
	mov	r0, fp
	bl _a010B24
	cmp	r0, r8
	str	r0, [sp, #256]	@ 0x100
	moveq	r0, #1
	beq _a010FD0
	add	r6, r6, #1
	cmp	r6, r9
	movge	r0, #0
	blt _a010EE0
	add	sp, sp, #260	@ 0x104
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_010FD8 @ 0x010FD8 (500 B) ---- */
	.section .t010FD8,"ax",%progbits
	.global _f010FD8
_f010FD8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r2
	sub	sp, sp, #296	@ 0x128
	mov	r8, r1
	mov	sl, r0
	mov	r2, #99	@ 0x63
	mov	r1, #5
	add	r0, sp, #284	@ 0x11c
	bl _a0142AC
	mov	r2, #0
	add	r0, sp, #284	@ 0x11c
	mov	r3, r2
	bl _a0142B8
	bl _a014294
	mov	r0, #0
	bl _a001C78
	mov	r3, r8
	mov	r2, #0
	mov	r1, sl
	add	r0, sp, #260	@ 0x104
	bl _a014C08
	mov	r0, #1
	bl _a0155B4
	mov	r0, #0
	bl _a014A78
	mov	r7, r0
	mov	r0, #1
	str	r0, [sp]
	mov	r3, #0
	ldr	r0, [r7]
	mov	r2, #8
	ldr	r1, [pc, #952]	@ 0x11414
	ldr	r4, [r0, #4]
	mov	r0, r7
	blx	r4
	mov	r1, #256	@ 0x100
	add	r0, sp, #4
	/* 1106C: blx	0x5419c */
	.word 0xFA010C4A
	add	r4, pc, #928	@ 0x3a0
	mov	r0, r4
	/* 11078: blx	0x53ffe */
	.word 0xFB010BDF
	mov	r2, r0
	ldr	r0, [r7]
	mov	r1, r4
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r7
	blx	r3
	add	r1, sp, #4
	mov	r0, r7
	bl _a010A2C
	cmn	r0, #1
	beq _a011184
	cmp	r5, #0
	moveq	r6, #4096	@ 0x1000
	movne	r6, #0
	mov	r1, r6
	mov	r2, #100	@ 0x64
	mov	r0, r7
	bl _a010C5C
	cmn	r0, #1
	beq _a011184
	mov	r0, #0
	bl _a0126F0
	add	r3, sp, #260	@ 0x104
	mov	r2, #8192	@ 0x2000
	mov	r1, #1
	bl _a014DC0
	cmp	r0, #0
	beq _a011188
	mov	r2, r6
	mov	r1, #576	@ 0x240
	mov	r0, r7
	bl _a010DA8
	cmp	r0, #0
	beq _a011188
	bl _a0009B0
	ldr	r9, [pc, #788]	@ 0x11424
	mov	r4, #0
	mov	r0, r4
	/* 11114: blx	0x63aae */
	.word 0xFB014A64
	mov	r2, #0
	mov	r3, r9
	/* 11120: blx	0x6373c */
	.word 0xFA014985
	mov	r2, r0
	mov	r3, r1
	add	r0, sp, #284	@ 0x11c
	bl _a0142B8
	bl _a014294
	mov	r3, r6
	mov	r2, r4
	add	r1, sp, #260	@ 0x104
	mov	r0, r7
	bl _a010E44
	movs	r5, r0
	beq _a011188
	add	r4, r4, #1
	cmp	r4, #536	@ 0x218
	blt _a011110
	cmp	r8, #0
	movne	r1, #576	@ 0x240
	moveq	r1, #0
	mov	r2, #0
	mov	r0, sl
	bl _a042994
	cmp	r0, #0
	bne _a0111C4
	b _a011190
	mov	r0, #0
	add	sp, sp, #296	@ 0x128
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, #100	@ 0x64
	bl _a014294
	mov	r3, r8
	mov	r2, #0
	mov	r1, sl
	add	r0, sp, #260	@ 0x104
	bl _a014C08
	mov	r3, r6
	mov	r2, #576	@ 0x240
	add	r1, sp, #260	@ 0x104
	mov	r0, r7
	bl _a010E44
	mov	r5, r0
	mov	r0, r5
	b _a011188

/* ---- f_0111CC @ 0x0111CC (2764 B) ---- */
	.section .t0111CC,"ax",%progbits
	.global _f0111CC
_f0111CC:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	ldr	r8, [pc, #568]	@ 0x11410
	sub	sp, sp, #364	@ 0x16c
	mvn	r0, #0
	add	r3, sp, #336	@ 0x150
	str	r0, [sp]
	mov	r1, r0
	mov	r2, #5
	ldr	r0, [r8, #12]
	bl _a051864
	cmp	r0, #0
	bne _a011C88
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	ldr	r0, [sp, #336]	@ 0x150
	mov	sl, #0
	ubfx	r1, r0, #8, #1
	str	r1, [sp, #340]	@ 0x154
	ands	r6, r0, #1
	ubfx	r1, r0, #12, #1
	ubfx	r4, r0, #15, #1
	ubfx	r5, r0, #1, #1
	ubfx	r0, r0, #13, #1
	str	r0, [sp, #352]	@ 0x160
	movne	r0, #2
	moveq	r0, #0
	cmp	r5, #0
	str	r0, [sp, #348]	@ 0x15c
	movne	r0, #4
	moveq	r0, #0
	str	r1, [sp, #356]	@ 0x164
	str	r0, [sp, #344]	@ 0x158
	mov	r0, #1
	bl _a025CF4
	mov	r0, #20
	bl _a04F7C0
	mov	r0, #0
	bl _a0126F0
	add	fp, r0, #8192	@ 0x2000
	str	r0, [sp, #332]	@ 0x14c
	add	r0, r0, #12288	@ 0x3000
	cmp	r4, #0
	str	r0, [sp, #320]	@ 0x140
	beq _a0114C8
	ldr	r0, [pc, #416]	@ 0x11428
	mov	r7, #0
	mov	r4, #2
	mov	r5, r7
	mov	r6, r7
	add	r2, sp, #260	@ 0x104
	add	r1, pc, #396	@ 0x18c
	str	r0, [sp, #260]	@ 0x104
	bl _a04D564
	cmp	r0, #0
	beq _a0111D8
	add	r1, pc, #380	@ 0x17c
	bl _a054268
	cmp	r0, #0
	bne _a0111D8
	b _a01130C
	mov	r1, r0
	add	r0, pc, #364	@ 0x16c
	bl _a054268
	cmp	r0, #0
	moveq	r7, #1
	beq _a01130C
	mov	r1, r9
	add	r0, pc, #344	@ 0x158
	bl _a054268
	cmp	r0, #0
	beq _a011498
	mov	r2, sp
	mov	r1, #2
	mov	r0, r9
	bl _a012830
	mov	r4, r0
	ldr	r0, [sp]
	cmp	r0, r9
	beq _a0111D8
	ldr	r0, [sp, #260]	@ 0x104
	add	r2, sp, #260	@ 0x104
	add	r1, pc, #272	@ 0x110
	bl _a04D564
	movs	r9, r0
	bne _a0112C0
	cmp	r5, #0
	bne _a0111D8
	mov	r0, #0
	bl _a001C78
	mov	r0, #1
	bl _a0155B4
	mov	r0, #0
	bl _a014A78
	mov	r9, r0
	mov	r0, #1
	str	r0, [sp]
	mov	r3, #0
	ldr	r0, [r9]
	mov	r2, #8
	ldr	r1, [pc, #176]	@ 0x11414
	ldr	r5, [r0, #4]
	mov	r0, r9
	blx	r5
	mov	r1, #256	@ 0x100
	add	r0, sp, #4
	/* 11374: blx	0x5419c */
	.word 0xFA010B88
	add	r5, pc, #152	@ 0x98
	mov	r0, r5
	/* 11380: blx	0x53ffe */
	.word 0xFB010B1D
	mov	r2, r0
	ldr	r0, [r9]
	mov	r1, r5
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r9
	blx	r3
	add	r1, sp, #4
	mov	r0, r9
	bl _a010A2C
	cmn	r0, #1
	beq _a0111D8
	mov	r2, #100	@ 0x64
	mov	r1, #0
	mov	r0, r9
	bl _a010C5C
	cmn	r0, #1
	beq _a0111D8
	mov	r2, r4
	mov	r1, #4096	@ 0x1000
	mov	r0, fp
	/* 113D4: blx	0x54138 */
	.word 0xFA010B57
	mov	r0, #5
	bl _a04F7C0
	mov	r4, #0
	mov	r5, r4
	mov	sl, r4
	mov	r1, #4096	@ 0x1000
	mov	r0, fp
	bl _a010D44
	cmp	r7, #0
	beq _a011478
	mov	r2, #4096	@ 0x1000
	mov	r1, #0
	mov	r0, r9
	b _a011440
	addcs	r0, r0, ip, lsl #4
	andeq	ip, r1, r0, lsl #4
	eorscc	r3, r0, r3, ror r0
	ldceq	3, cr3, [r3, #-192]!	@ 0xffffff40
	andeq	r0, r0, r0
	addmi	ip, r0, r0
	addcs	r4, r8, ip, asr #12
	andeq	r0, r0, r0, lsr #32
	/* 11430: cmnvc	r2, #1929379840	@ 0x73000000 */
	.word 0x73726473
	andeq	r6, r0, r0, ror r9
	andeq	r7, r0, pc, lsr #12
	andeq	r6, r0, pc, lsr #28
	ldr	r3, [sp, #320]	@ 0x140
	bl _a010CF4
	mov	r1, #0
	mov	r0, r1
	ldr	r2, [sp, #320]	@ 0x140
	ldrb	r3, [fp, r0]
	ldrb	r2, [r2, r0]
	add	r0, r0, #1
	cmp	r2, r3
	addne	r1, r1, #1
	cmp	r0, #4096	@ 0x1000
	blt _a011450
	cmp	r1, #0
	bne _a0111D8
	adds	r4, r4, #1
	adc	r5, r5, #0
	cmp	r6, #0
	beq _a0113EC
	subs	r0, r4, r6
	sbcs	r0, r5, sl
	bcc _a0113EC
	b _a0111D8
	ldr	r0, [sp, #260]	@ 0x104
	add	r2, sp, #260	@ 0x104
	sub	r1, pc, #124	@ 0x7c
	bl _a04D564
	cmp	r0, #0
	beq _a0111D8
	mov	r2, sp
	mov	r1, #10
	bl _a0128F0
	movs	r6, r0
	beq _a0111D8
	b _a01130C
	ldr	r0, [sp, #336]	@ 0x150
	tst	r0, #65536	@ 0x10000
	movweq	r4, #742	@ 0x2e6
	beq _a011664
	mov	r0, #0
	bl _a001C78
	mov	r0, #1
	bl _a0155B4
	mov	r0, #0
	bl _a014A78
	mov	r4, r0
	mov	r0, #1
	str	r0, [sp]
	mov	r3, #0
	ldr	r0, [r4]
	mov	r2, #8
	ldr	r1, [pc, #-252]	@ 0x11414
	ldr	r5, [r0, #4]
	mov	r0, r4
	blx	r5
	mov	r1, #256	@ 0x100
	add	r0, sp, #4
	/* 11520: blx	0x5419c */
	.word 0xFA010B1D
	sub	r5, pc, #276	@ 0x114
	mov	r0, r5
	/* 1152C: blx	0x53ffe */
	.word 0xFB010AB2
	mov	r2, r0
	ldr	r0, [r4]
	mov	r1, r5
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	add	r1, sp, #4
	mov	r0, r4
	bl _a010A2C
	mov	r0, #10
	bl _a04F7C0
	mov	r0, r5
	/* 11560: blx	0x53ffe */
	.word 0xFB010AA5
	mov	r2, r0
	ldr	r0, [r4]
	mov	r1, r5
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	add	r1, sp, #4
	mov	r0, r4
	bl _a010A2C
	add	r5, pc, #852	@ 0x354
	mov	r0, r5
	/* 11590: blx	0x53ffe */
	.word 0xFB010A99
	mov	r2, r0
	ldr	r0, [r4]
	mov	r1, r5
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	add	r1, sp, #4
	mov	r0, r4
	bl _a010A2C
	add	r5, pc, #820	@ 0x334
	mov	r0, r5
	/* 115C0: blx	0x53ffe */
	.word 0xFB010A8D
	mov	r2, r0
	ldr	r0, [r4]
	mov	r1, r5
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	add	r1, sp, #4
	mov	r0, r4
	bl _a010A2C
	add	r5, pc, #788	@ 0x314
	mov	r0, r5
	/* 115F0: blx	0x53ffe */
	.word 0xFB010A81
	mov	r2, r0
	ldr	r0, [r4]
	mov	r1, r5
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	add	r1, sp, #4
	mov	r0, r4
	bl _a010A2C
	add	r5, pc, #756	@ 0x2f4
	mov	r0, r5
	/* 11620: blx	0x53ffe */
	.word 0xFB010A75
	mov	r2, r0
	ldr	r0, [r4]
	mov	r1, r5
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r4
	blx	r3
	add	r1, sp, #4
	mov	r0, r4
	bl _a010A2C
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	mov	r0, #0
	bl _a0155B4
	mov	r0, #255	@ 0xff
	bl _a001C78
	b _a011C78
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	mov	r0, #100	@ 0x64
	bl _a04F7C0
	mov	r1, #7
	mov	r0, #1
	bl _a0127A0
	add	r7, pc, #664	@ 0x298
	add	r1, pc, #676	@ 0x2a4
	mov	r0, r7
	bl _a040D00
	cmp	r0, #0
	str	r0, [sp, #324]	@ 0x144
	beq _a0116E0
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	movw	r0, #751	@ 0x2ef
	mov	r4, #1
	str	r0, [r8, #8]
	mov	r0, r4
	bl _a04F7C0
	add	r1, sp, #264	@ 0x108
	mov	r0, r7
	bl _a04A10C
	cmp	r0, #0
	ldrne	r0, [pc, #608]	@ 0x11938
	movne	r4, #0
	beq _a0116F0
	b _a01195C
	mov	r0, #5
	str	r4, [r8, #8]
	bl _a04F7C0
	b _a011664
	mov	r0, #0
	bl _a001C78
	mov	r0, #1
	bl _a0155B4
	mov	r0, #0
	bl _a014A78
	str	r0, [sp, #260]	@ 0x104
	mov	r0, #1
	str	r0, [sp]
	mov	r3, #0
	ldr	r0, [sp, #260]	@ 0x104
	mov	r2, #8
	ldr	r1, [pc, #-788]	@ 0x11414
	ldr	r0, [r0]
	ldr	r7, [r0, #4]
	ldr	r0, [sp, #260]	@ 0x104
	blx	r7
	mov	r1, #256	@ 0x100
	add	r0, sp, #4
	/* 1173C: blx	0x5419c */
	.word 0xFA010A96
	ldr	r7, [sp, #260]	@ 0x104
	sub	r9, pc, #820	@ 0x334
	mov	r0, r9
	/* 1174C: blx	0x53ffe */
	.word 0xFB010A2A
	mov	r2, r0
	ldr	r0, [r7]
	mov	r1, r9
	ldr	r3, [r0, #36]	@ 0x24
	mov	r0, r7
	blx	r3
	ldr	r0, [sp, #260]	@ 0x104
	add	r1, sp, #4
	bl _a010A2C
	cmn	r0, #1
	beq _a01194C
	cmp	r6, #0
	beq _a0117A4
	ldr	r0, [sp, #260]	@ 0x104
	mov	r2, #100	@ 0x64
	mov	r1, #0
	bl _a010C5C
	cmn	r0, #1
	ldreq	r0, [pc, #412]	@ 0x1193c
	moveq	r4, #0
	beq _a01195C
	cmp	r5, #0
	beq _a0117CC
	ldr	r0, [sp, #260]	@ 0x104
	mov	r2, #100	@ 0x64
	mov	r1, #4096	@ 0x1000
	bl _a010C5C
	cmn	r0, #1
	ldreq	r0, [pc, #376]	@ 0x11940
	moveq	r4, #0
	beq _a01195C
	ldr	r0, [sp, #260]	@ 0x104
	mov	r1, #0
	bl _a010B24
	strh	r0, [r8, #2]
	mov	r1, #1
	ldr	r0, [sp, #260]	@ 0x104
	bl _a010B24
	strh	r0, [r8, #4]
	bl _a0009B0
	mov	r0, #536	@ 0x218
	mov	r7, #0
	str	r0, [sp, #360]	@ 0x168
	cmp	sl, #0
	ldreq	r1, [sp, #348]	@ 0x15c
	movne	sl, #0
	ldreq	r0, [sp, #344]	@ 0x158
	orreq	sl, r1, r0
	mov	r1, #7
	mov	r0, sl
	bl _a0127EC
	ldr	r0, [sp, #332]	@ 0x14c
	mov	r2, #8192	@ 0x2000
	ldr	r3, [sp, #324]	@ 0x144
	mov	r1, #1
	bl _a041C9C
	cmp	r0, #0
	str	r0, [sp]
	beq _a011C54
	mov	r2, #255	@ 0xff
	mov	r1, #4096	@ 0x1000
	mov	r0, fp
	/* 11848: blx	0x54138 */
	.word 0xFA010A3A
	ldr	r0, [sp, #332]	@ 0x14c
	mov	r3, #4096	@ 0x1000
	ldr	r2, [sp]
	mov	r1, fp
	bl _a0109CC
	ldr	r0, [sp, #356]	@ 0x164
	mov	r2, fp
	mov	r1, #4096	@ 0x1000
	cmp	r0, #0
	movw	r0, #65535	@ 0xffff
	beq _a011964
	bl _a0009FC
	str	r0, [sp, #328]	@ 0x148
	mov	r9, #2359296	@ 0x240000
	ldr	r0, [sp, #340]	@ 0x154
	cmp	r0, #0
	movne	r9, #0
	cmp	r6, #0
	beq _a0118B8
	ldr	r0, [sp, #260]	@ 0x104
	add	r2, r9, r7, lsl #12
	mov	r1, #0
	bl _a010C04
	cmn	r0, #1
	ldreq	r0, [pc, #144]	@ 0x11944
	moveq	r4, #0
	beq _a01195C
	cmp	r5, #0
	beq _a011B50
	ldr	r0, [sp, #260]	@ 0x104
	add	r2, r9, r7, lsl #12
	mov	r1, #4096	@ 0x1000
	bl _a010C04
	cmn	r0, #1
	ldreq	r0, [pc, #108]	@ 0x11948
	moveq	r4, #0
	beq _a01195C
	b _a011B50
	eorscc	r2, r0, r7, ror r0
	stmdacc	ip!, {r4, r5, sl, ip, sp}
	ldceq	3, cr4, [r8, #-268]!	@ 0xfffffef4
	andeq	r0, r0, r0
	eorscc	r2, r1, r7, ror r0
	stmdacc	ip!, {r4, r5, sl, ip, sp}
	ldceq	3, cr4, [r8, #-268]!	@ 0xfffffef4
	andeq	r0, r0, r0
	eorscc	r2, r0, r7, ror r0
	/* 11908: @ <UNDEFINED> instruction: 0x312c3630 */
	.word 0x312C3630
	/* 1190C: cfldrseq	mvf3, [r0, #-224]!	@ 0xffffff20 */
	.word 0x0D303438
	andeq	r0, r0, r0
	eorscc	r2, r1, r7, ror r0
	/* 11918: @ <UNDEFINED> instruction: 0x312c3630 */
	.word 0x312C3630
	/* 1191C: cfldrseq	mvf3, [r0, #-224]!	@ 0xffffff20 */
	.word 0x0D303438
	andeq	r0, r0, r0
	/* 11924: cmppl	ip, #299008	@ 0x49000 */
	.word 0x535C3A49
	eorscc	r5, r0, r4, asr #4
	stmdavc	r5!, {r1, r2, r3, r5, fp, sp, lr}^
	andeq	r0, r0, r0
	andeq	r6, r0, r2, ror r2
	ldrbeq	r4, [sp, #-3447]	@ 0xfffff289
	ldrbeq	r4, [sp, #-3480]	@ 0xfffff268
	ldrbeq	r4, [sp, #-3486]	@ 0xfffff262
	ldrbeq	r4, [sp, #-3537]	@ 0xfffff22f
	ldrbeq	r4, [sp, #-3547]	@ 0xfffff225
	ldr	r0, [sp, #324]	@ 0x144
	bl _a041234
	ldr	r0, [pc, #1276]	@ 0x11e58
	mov	r4, #0
	str	r0, [r8, #8]
	b _a011C54
	bl _a0009FC
	str	r0, [sp, #328]	@ 0x148
	mov	r1, #4096	@ 0x1000
	mov	r0, fp
	bl _a010D44
	ldr	r0, [sp, #260]	@ 0x104
	mov	r2, #4096	@ 0x1000
	ldr	r3, [sp, #320]	@ 0x140
	mov	r1, #0
	bl _a010CF4
	mov	r1, #0
	mov	r0, r1
	ldr	r2, [sp, #320]	@ 0x140
	ldrb	r3, [fp, r0]
	ldrb	r2, [r2, r0]
	add	r0, r0, #1
	cmp	r2, r3
	addne	r1, r1, #1
	cmp	r0, #4096	@ 0x1000
	blt _a011994
	cmp	r1, #0
	movne	r4, #0
	bne _a011C54
	ldr	r0, [sp, #340]	@ 0x154
	mov	r9, #2359296	@ 0x240000
	cmp	r0, #0
	movne	r9, #0
	cmp	r6, #0
	beq _a011A3C
	ldr	r0, [sp, #260]	@ 0x104
	add	r2, r9, r7, lsl #12
	mov	r1, #0
	bl _a010C04
	cmn	r0, #1
	ldreq	r0, [pc, #1128]	@ 0x11e5c
	moveq	r4, #0
	beq _a01195C
	ldr	r0, [sp, #260]	@ 0x104
	add	r3, sp, #4
	mov	r2, #3
	mov	r1, #50	@ 0x32
	bl _a010BC8
	cmn	r0, #1
	ldreq	r0, [pc, #1096]	@ 0x11e60
	moveq	r4, #0
	beq _a01195C
	ldr	r0, [sp, #260]	@ 0x104
	mov	r2, #1000	@ 0x3e8
	mov	r1, #0
	bl _a010C5C
	cmn	r0, #1
	ldreq	r0, [pc, #1068]	@ 0x11e64
	moveq	r4, #0
	beq _a01195C
	cmp	r5, #0
	beq _a011AA8
	ldr	r0, [sp, #260]	@ 0x104
	add	r2, r9, r7, lsl #12
	mov	r1, #4096	@ 0x1000
	bl _a010C04
	cmn	r0, #1
	ldreq	r0, [pc, #1032]	@ 0x11e68
	moveq	r4, #0
	beq _a01195C
	ldr	r0, [sp, #260]	@ 0x104
	add	r3, sp, #4
	mov	r2, #3
	movw	r1, #4146	@ 0x1032
	bl _a010BC8
	cmn	r0, #1
	ldreq	r0, [pc, #1000]	@ 0x11e6c
	moveq	r4, #0
	beq _a01195C
	ldr	r0, [sp, #260]	@ 0x104
	mov	r2, #1000	@ 0x3e8
	mov	r1, #4096	@ 0x1000
	bl _a010C5C
	cmn	r0, #1
	ldreq	r0, [pc, #972]	@ 0x11e70
	moveq	r4, #0
	beq _a01195C
	cmp	r6, #0
	beq _a011AD4
	ldr	r0, [sp, #260]	@ 0x104
	add	r3, sp, #4
	mov	r2, #4
	mov	r1, #50	@ 0x32
	bl _a010BC8
	cmn	r0, #1
	ldreq	r0, [pc, #932]	@ 0x11e74
	moveq	r4, #0
	beq _a01195C
	cmp	r5, #0
	beq _a011B00
	ldr	r0, [sp, #260]	@ 0x104
	add	r3, sp, #4
	mov	r2, #4
	movw	r1, #4146	@ 0x1032
	bl _a010BC8
	cmn	r0, #1
	ldreq	r0, [pc, #892]	@ 0x11e78
	moveq	r4, #0
	beq _a01195C
	cmp	r6, #0
	beq _a011B28
	ldr	r0, [sp, #260]	@ 0x104
	mov	r2, #1000	@ 0x3e8
	mov	r1, #0
	bl _a010C5C
	cmn	r0, #1
	ldreq	r0, [pc, #856]	@ 0x11e7c
	moveq	r4, #0
	beq _a01195C
	cmp	r5, #0
	beq _a011B50
	ldr	r0, [sp, #260]	@ 0x104
	mov	r2, #1000	@ 0x3e8
	mov	r1, #4096	@ 0x1000
	bl _a010C5C
	cmn	r0, #1
	ldreq	r0, [pc, #820]	@ 0x11e80
	moveq	r4, #0
	beq _a01195C
	ldr	r0, [sp, #352]	@ 0x160
	cmp	r0, #0
	beq _a011B6C
	mov	r1, #4096	@ 0x1000
	mov	r0, fp
	bl _a010D44
	b _a011C44
	cmp	r6, #0
	beq _a011B98
	ldr	r0, [sp, #260]	@ 0x104
	add	r3, sp, #4
	mov	r2, #5
	mov	r1, #50	@ 0x32
	bl _a010BC8
	cmn	r0, #1
	ldreq	r0, [pc, #752]	@ 0x11e84
	moveq	r4, #0
	beq _a01195C
	cmp	r5, #0
	beq _a011BC4
	ldr	r0, [sp, #260]	@ 0x104
	add	r3, sp, #4
	mov	r2, #5
	movw	r1, #4146	@ 0x1032
	bl _a010BC8
	cmn	r0, #1
	ldreq	r0, [pc, #712]	@ 0x11e88
	moveq	r4, #0
	beq _a01195C
	ldr	r0, [sp, #260]	@ 0x104
	mov	r2, #1000	@ 0x3e8
	mov	r1, #0
	bl _a010C5C
	cmn	r0, #1
	ldreq	r0, [pc, #684]	@ 0x11e8c
	moveq	r4, #0
	beq _a01195C
	cmp	r6, #0
	beq _a011C14
	ldr	r0, [sp, #260]	@ 0x104
	mov	r1, #51	@ 0x33
	bl _a010B24
	str	r0, [sp]
	mov	r1, r0
	ldr	r0, [sp, #328]	@ 0x148
	cmp	r1, r0
	ldrne	r0, [pc, #640]	@ 0x11e90
	movne	r4, #0
	bne _a01195C
	cmp	r5, #0
	beq _a011C44
	ldr	r0, [sp, #260]	@ 0x104
	movw	r1, #4147	@ 0x1033
	bl _a010B24
	str	r0, [sp]
	mov	r1, r0
	ldr	r0, [sp, #328]	@ 0x148
	cmp	r1, r0
	ldrne	r0, [pc, #596]	@ 0x11e94
	movne	r4, #0
	bne _a01195C
	ldr	r0, [sp, #360]	@ 0x168
	add	r7, r7, #1
	cmp	r7, r0
	blt _a0117FC
	ldr	r0, [sp, #324]	@ 0x144
	bl _a041234
	cmp	r4, #0
	mov	r1, #7
	ldrne	r0, [pc, #556]	@ 0x11e98
	strne	r0, [r8, #8]
	movne	r0, #7
	moveq	r0, #3
	bl _a0127A0
	bl _a032ADC
	mov	r0, #0
	bl _a025CF4
	b _a0111D8
	add	sp, sp, #364	@ 0x16c
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r2, r1
	mov	r1, r0

/* ---- f_011C98 @ 0x011C98 (356 B) ---- */
	.section .t011C98,"ax",%progbits
	.global _f011C98
_f011C98:
	push	{r4, r5, r6, lr}
	ldr	r0, [pc, #504]	@ 0x11e9c
	bl _a014028
	movs	r5, r0
	popeq	{r4, r5, r6, pc}
	mov	r1, r0
	add	r0, pc, #488	@ 0x1e8
	bl _a054268
	ldr	r4, [pc, #-2224]	@ 0x11410
	cmp	r0, #0
	moveq	r1, #3
	beq _a011D10
	mov	r1, r5
	add	r0, pc, #468	@ 0x1d4
	bl _a054268
	cmp	r0, #0
	moveq	r1, #1
	beq _a011D10
	mov	r1, r5
	add	r0, pc, #452	@ 0x1c4
	bl _a054268
	cmp	r0, #0
	moveq	r1, #2
	beq _a011D10
	mov	r1, r5
	add	r0, pc, #436	@ 0x1b4
	bl _a054268
	cmp	r0, #0
	movweq	r1, #4097	@ 0x1001
	bne _a011D18
	ldr	r0, [r4, #12]
	bl _a04FF80
	mov	r1, r5
	add	r0, pc, #412	@ 0x19c
	bl _a054268
	cmp	r0, #0
	movweq	r1, #259	@ 0x103
	beq _a011DD0
	mov	r1, r5
	add	r0, pc, #396	@ 0x18c
	bl _a054268
	cmp	r0, #0
	movweq	r1, #257	@ 0x101
	beq _a011DD0
	mov	r1, r5
	add	r0, pc, #384	@ 0x180
	bl _a054268
	cmp	r0, #0
	movweq	r1, #258	@ 0x102
	beq _a011DD0
	mov	r1, r5
	add	r0, pc, #372	@ 0x174
	bl _a054268
	cmp	r0, #0
	beq _a011DDC
	mov	r1, r5
	add	r0, pc, #364	@ 0x16c
	bl _a054268
	cmp	r0, #0
	movweq	r1, #12545	@ 0x3101
	beq _a011DD0
	ldr	r0, [pc, #356]	@ 0x11ef8
	mov	r2, #6
	mov	r1, r5
	bl _a04D4E8
	cmp	r0, #0
	beq _a011DE4
	mov	r1, r5
	add	r0, pc, #332	@ 0x14c
	bl _a054268
	cmp	r0, #0
	beq _a011DDC
	mov	r1, r5
	add	r0, pc, #320	@ 0x140
	bl _a054268
	cmp	r0, #0
	moveq	r1, #65536	@ 0x10000
	popne	{r4, r5, r6, pc}
	ldr	r0, [r4, #12]
	pop	{r4, r5, r6, lr}
	b _a04FF80
	movw	r1, #4353	@ 0x1101
	b _a011DD0
	ldr	r0, [pc, #-2500]	@ 0x11428
	mov	r2, #32
	mov	r1, r5
	bl _a05405C
	mov	r1, #32768	@ 0x8000
	b _a011DD0

/* ---- f_011DFC @ 0x011DFC (4 B) ---- */
	.section .t011DFC,"ax",%progbits
	.global _f011DFC
_f011DFC:
	ldr	r0, [pc, #264]	@ 0x11f0c

/* ---- f_011E00 @ 0x011E00 (308 B) ---- */
	.section .t011E00,"ax",%progbits
	.global _f011E00
_f011E00:
	push	{r1, r2, r3, lr}
	ldm	r0, {r0, r1, r2}
	stm	sp, {r0, r1, r2}
	mov	r1, sp
	mov	r0, #0
	bl _a04E07C
	cmp	r0, #0
	ble _a011E50
	ldr	r1, [pc, #-2584]	@ 0x11410
	str	r0, [r1, #12]
	mov	r0, #0
	ldr	r1, [pc, #220]	@ 0x11f10
	bl _a04F174
	cmp	r0, #0
	ble _a011E50
	mov	r1, #0
	bl _a050700
	cmp	r0, #0
	ldreq	r0, [pc, #196]	@ 0x11f14
	beq _a011E54
	mov	r0, #0
	pop	{r1, r2, r3, pc}
	ldrbeq	r4, [sp, #-3472]	@ 0xfffff270
	ldrbeq	r4, [sp, #-3592]	@ 0xfffff1f8
	ldrbeq	r4, [sp, #-3600]	@ 0xfffff1f0
	ldrbeq	r4, [sp, #-3606]	@ 0xfffff1ea
	ldrbeq	r4, [sp, #-3616]	@ 0xfffff1e0
	ldrbeq	r4, [sp, #-3624]	@ 0xfffff1d8
	ldrbeq	r4, [sp, #-3630]	@ 0xfffff1d2
	ldrbeq	r4, [sp, #-3642]	@ 0xfffff1c6
	ldrbeq	r4, [sp, #-3652]	@ 0xfffff1bc
	ldrbeq	r4, [sp, #-3662]	@ 0xfffff1b2
	ldrbeq	r4, [sp, #-3671]	@ 0xfffff1a9
	ldrbeq	r4, [sp, #-3727]	@ 0xfffff171
	ldrbeq	r4, [sp, #-3737]	@ 0xfffff167
	ldrbeq	r4, [sp, #-3745]	@ 0xfffff15f
	ldrbeq	r4, [sp, #-3756]	@ 0xfffff154
	ldrbeq	r4, [sp, #-3766]	@ 0xfffff14a
	strteq	r9, [r1], #2976	@ 0xba0
	addcs	r4, r8, ip, ror #12
	ldrbvc	r6, [r2, #-1139]!	@ 0xfffffb8d
	andeq	r0, r0, r0, ror r0
	/* 11EA8: cmncc	r2, r3, ror r4 */
	.word 0x31726473
	andeq	r7, r0, r5, ror r0
	rsbscc	r6, r2, #1929379840	@ 0x73000000
	andeq	r7, r0, r5, ror r0
	/* 11EB8: cmnvs	r2, #1929379840	@ 0x73000000 */
	.word 0x63726473
	eorseq	r6, r1, r8, ror #22
	ldrbvc	r6, [r2, #-1139]!	@ 0xfffffb8d
	rsbeq	r2, r7, r0, ror pc
	/* 11EC8: cmncc	r2, r3, ror r4 */
	.word 0x31726473
	/* 11ECC: @ <UNDEFINED> instruction: 0x672f7075 */
	.word 0x672F7075
	andeq	r0, r0, r0
	rsbscc	r6, r2, #1929379840	@ 0x73000000
	/* 11ED8: @ <UNDEFINED> instruction: 0x672f7075 */
	.word 0x672F7075
	andeq	r0, r0, r0
	/* 11EE0: cmnvs	r2, #1929379840	@ 0x73000000 */
	.word 0x63726473
	svccs	0x00316b68
	andeq	r0, r0, r7, rrx
	/* 11EEC: cmnvs	r2, #1929379840	@ 0x73000000 */
	.word 0x63726473
	svccs	0x00326b68
	andeq	r0, r0, r7, rrx
	andscs	r1, r1, r0, lsr r4
	/* 11EFC: @ <UNDEFINED> instruction: 0x66726473 */
	.word 0x66726473
	rsbeq	r6, r5, r9, ror #24
	strbtvc	r6, [ip], #-1380	@ 0xfffffa9c
	andeq	r0, r0, r1, rrx
	/* 11F0C: @ <UNDEFINED> instruction: 0x201641d8 */
	.word 0x201641D8
	/* 11F10: @ <UNDEFINED> instruction: 0x201641bc */
	.word 0x201641BC
	/* 11F14: mulscs	r1, r0, ip */
	.word 0x20111C90
	mov	r0, #-2147483648	@ 0x80000000
	/* 11F1C: mcr	15, 0, r0, cr9, cr12, {1} */
	.word 0xEE090F3C
	/* 11F20: mrc	15, 0, r0, cr9, cr12, {0} */
	.word 0xEE190F1C
	orr	r0, r0, #13
	/* 11F28: mcr	15, 0, r0, cr9, cr12, {0} */
	.word 0xEE090F1C
	/* 11F2C: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_011F34 @ 0x011F34 (12 B) ---- */
	.section .t011F34,"ax",%progbits
	.global _f011F34
_f011F34:
	/* 11F34: mrc	15, 0, r1, cr9, cr13, {0} */
	.word 0xEE191F1D
	mov	r0, r1
	bx	lr

/* ---- f_011F40 @ 0x011F40 (48 B) ---- */
	.section .t011F40,"ax",%progbits
	.global _f011F40
_f011F40:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl _a011F34
	str	r0, [sp]
	ldr	r0, [r4, #4]
	ldr	r1, [sp]
	sub	r0, r1, r0
	str	r0, [r4]
	ldr	r0, [sp]
	str	r0, [r4, #4]
	ldr	r0, [r4]
	pop	{r3, r4, r5, pc}

/* ---- f_011F70 @ 0x011F70 (20 B) ---- */
	.section .t011F70,"ax",%progbits
	.global _f011F70
_f011F70:
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r4
	bl _a011F40
	pop	{r4, pc}

/* ---- f_011F84 @ 0x011F84 (56 B) ---- */
	.section .t011F84,"ax",%progbits
	.global _f011F84
_f011F84:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r2, r5
	mov	r1, r4
	ldr	r0, [pc, #392]	@ 0x12128
	bl _a014028
	mov	r6, r0
	cmp	r6, #0
	beq _a011FB8
	mov	r1, r6
	ldr	r0, [pc, #372]	@ 0x1212c
	bl _a05DE40
	pop	{r4, r5, r6, pc}

/* ---- f_011FBC @ 0x011FBC (344 B) ---- */
	.section .t011FBC,"ax",%progbits
	.global _f011FBC
_f011FBC:
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #24
	ldr	r0, [pc, #356]	@ 0x12130
	ldr	r0, [r0, #12]
	ldr	r1, [pc, #352]	@ 0x12134
	cmp	r0, r1
	beq _a011FE4
	mov	r0, #0
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r6, [pc, #332]	@ 0x12138
	ldr	r0, [pc, #332]	@ 0x1213c
	add	r1, r6, #0
	sub	r7, r0, r1
	mov	r4, #0
	mov	r2, r7
	mov	r1, #0
	mov	r0, r1
	bl _a004368
	cmp	r0, #0
	beq _a01201C
	bkpt	0x0001
	mov	r0, #1
	b _a011FDC
	mov	r2, #20
	add	r1, r4, #4063232	@ 0x3e0000
	mov	r0, #0
	bl _a004368
	cmp	r0, #0
	beq _a012040
	bkpt	0x0001
	mov	r0, #1
	b _a011FDC
	mov	r2, #20
	add	r1, r4, #4128768	@ 0x3f0000
	mov	r0, #0
	bl _a004368
	cmp	r0, #0
	beq _a012064
	bkpt	0x0001
	mov	r0, #1
	b _a011FDC
	mov	r2, r7
	mov	r1, r6
	mov	r0, #0
	bl _a0042C4
	mov	r8, r0
	cmp	r8, #0
	beq _a01208C
	bkpt	0x0002
	mov	r0, #2
	b _a011FDC
	mov	r0, #0
	str	r0, [sp, #4]
	str	r0, [sp, #8]
	str	r0, [sp, #12]
	str	r0, [sp, #16]
	str	r0, [sp, #20]
	ldr	r0, [pc, #148]	@ 0x12140
	str	r0, [sp, #4]
	add	r5, r4, #4063232	@ 0x3e0000
	mov	r2, #20
	add	r1, sp, #4
	mov	r0, r5
	bl _a0042C4
	cmp	r0, #0
	beq _a0120D4
	bkpt	0x0003
	mov	r0, #3
	b _a011FDC
	add	r5, r4, #4128768	@ 0x3f0000
	mov	r2, #20
	add	r1, sp, #4
	mov	r0, r5
	bl _a0042C4
	cmp	r0, #0
	beq _a0120FC
	bkpt	0x0004
	mov	r0, #4
	b _a011FDC
	mov	r0, #0
	ldr	r1, [pc, #40]	@ 0x12130
	str	r0, [r1, #12]
	bkpt	0x0000
	nop	{0}
	b _a011FDC

/* ---- f_012114 @ 0x012114 (124 B) ---- */
	.section .t012114,"ax",%progbits
	.global _f012114
_f012114:
	push	{r4, lr}
	ldr	r0, [pc, #12]	@ 0x1212c
	bl _a05E2B0
	ldr	r0, [pc, #28]	@ 0x12144
	pop	{r4, pc}
	umullcs	r4, r8, r4, r7
	umullcs	r4, r8, r0, r6
	/* 12130: ldc2l	0, cr4, [pc]	@ 0x12138 */
	.word 0xFCFF4000
	/* 12134: bge	0xfef054b0 */
	.word 0xAABBCCDD
	andscs	r0, r0, r0
	subcs	r0, r4, r0
	andscs	r2, r8, r8, lsl r0
	andscs	r1, r1, r4, lsl #31
	/* 12148: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr
	ldr	r2, [pc, #1200]	@ 0x12608
	ldr	r2, [r2]
	cmp	r2, #0
	beq _a01216C
	mov	r1, r0
	mov	r0, #2
	bx	r2
	bx	lr
	ldr	r2, [pc, #1168]	@ 0x12608
	ldr	r2, [r2]
	cmp	r2, #0
	beq _a01218C
	mov	r1, r0
	mov	r0, #1
	bx	r2
	bx	lr

/* ---- f_012190 @ 0x012190 (8 B) ---- */
	.section .t012190,"ax",%progbits
	.global _f012190
_f012190:
	add	r0, r0, r0, lsl #1
	mov	r1, #1

/* ---- f_012198 @ 0x012198 (52 B) ---- */
	.section .t012198,"ax",%progbits
	.global _f012198
_f012198:
	push	{r4, lr}
	add	r4, r1, r0, lsl #1
	sub	sp, sp, #8
	/* 121A4: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	str	r0, [sp, #4]
	/* 121AC: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	ldr	r1, [sp, #4]
	str	r0, [sp]
	sub	r0, r0, r1
	cmp	r0, r4
	bls _a0121AC
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_0121CC @ 0x0121CC (104 B) ---- */
	.section .t0121CC,"ax",%progbits
	.global _f0121CC
_f0121CC:
	push	{r3, lr}
	and	r0, r0, #127	@ 0x7f
	strb	r0, [sp]
	mov	r0, #300	@ 0x12c
	strb	r1, [sp, #1]
	bl _a012190
	mov	r1, #0
	mov	r0, #3
	bl _a020C78
	mov	r3, #0
	mov	r1, #48	@ 0x30
	mov	r2, r3
	mov	r0, #3
	bl _a020D54
	cmp	r0, #0
	bne _a01221C
	mov	r2, #2
	mov	r1, sp
	mov	r0, #3
	bl _a020E20
	mov	r1, #2
	mov	r0, #3
	bl _a020C78
	mov	r0, #3
	bl _a0211CC
	pop	{r3, pc}

/* ---- f_012234 @ 0x012234 (568 B) ---- */
	.section .t012234,"ax",%progbits
	.global _f012234
_f012234:
	push	{r4, lr}
	mov	r4, r0
	mov	r1, #0
	mov	r0, r1
	bl _a0121CC
	mov	r1, #1
	mov	r0, r1
	bl _a0121CC
	mov	r0, #1000	@ 0x3e8
	bl _a012190
	mov	r1, #1
	mov	r0, #0
	bl _a0121CC
	mov	r1, #8
	mov	r0, #1
	bl _a0121CC
	mov	r1, #1
	mov	r0, #2
	bl _a0121CC
	mov	r1, #5
	mov	r0, #123	@ 0x7b
	bl _a0121CC
	mov	r0, #4
	bl _a04F7C0
	mov	r1, #0
	mov	r0, r1
	bl _a0121CC
	mov	r1, #0
	mov	r0, #27
	bl _a0121CC
	mov	r1, #0
	mov	r0, #28
	bl _a0121CC
	mov	r1, #7
	mov	r0, #4
	bl _a0121CC
	mov	r1, #42	@ 0x2a
	mov	r0, #6
	bl _a0121CC
	mov	r1, #0
	mov	r0, #7
	bl _a0121CC
	mov	r1, #0
	mov	r0, #8
	bl _a0121CC
	mov	r1, #148	@ 0x94
	mov	r0, #5
	bl _a0121CC
	mov	r0, #1
	bl _a04F7C0
	mov	r1, #0
	mov	r0, #13
	bl _a0121CC
	mov	r1, #128	@ 0x80
	mov	r0, #14
	bl _a0121CC
	mov	r1, #128	@ 0x80
	mov	r0, #20
	bl _a0121CC
	mov	r1, #134	@ 0x86
	mov	r0, #11
	bl _a0121CC
	mov	r1, #135	@ 0x87
	mov	r0, #12
	bl _a0121CC
	mov	r1, #135	@ 0x87
	mov	r0, #18
	bl _a0121CC
	mov	r1, #134	@ 0x86
	mov	r0, #19
	bl _a0121CC
	mov	r1, #1
	mov	r0, #0
	bl _a0121CC
	mov	r1, #8
	mov	r0, #14
	bl _a0121CC
	mov	r1, #8
	mov	r0, #15
	bl _a0121CC
	mov	r1, #0
	mov	r0, r1
	bl _a0121CC
	mov	r1, #12
	mov	r0, #64	@ 0x40
	bl _a0121CC
	mov	r1, #0
	mov	r0, #65	@ 0x41
	bl _a0121CC
	mov	r1, #212	@ 0xd4
	mov	r0, #63	@ 0x3f
	bl _a0121CC
	mov	r1, #1
	mov	r0, #0
	bl _a0121CC
	ldrb	r1, [r4, #1]
	mov	r0, #18
	bl _a0121CC
	ldrb	r1, [r4, #1]
	mov	r0, #19
	bl _a0121CC
	mov	r1, #56	@ 0x38
	mov	r0, #9
	bl _a0121CC
	mov	r0, #100	@ 0x64
	bl _a012190
	mov	r1, #1
	mov	r0, #0
	bl _a0121CC
	mov	r1, #0
	mov	r0, #51	@ 0x33
	bl _a0121CC
	mov	r1, #64	@ 0x40
	mov	r0, #52	@ 0x34
	bl _a0121CC
	mov	r1, #64	@ 0x40
	mov	r0, #55	@ 0x37
	bl _a0121CC
	mov	r1, #64	@ 0x40
	mov	r0, #54	@ 0x36
	bl _a0121CC
	mov	r1, #64	@ 0x40
	mov	r0, #57	@ 0x39
	bl _a0121CC
	ldrb	r1, [r4]
	mov	r0, #59	@ 0x3b
	bl _a0121CC
	ldrb	r1, [r4]
	mov	r0, #60	@ 0x3c
	bl _a0121CC
	mov	r1, #0
	mov	r0, r1
	bl _a0121CC
	mov	r1, #192	@ 0xc0
	mov	r0, #81	@ 0x51
	bl _a0121CC
	mov	r1, #136	@ 0x88
	mov	r0, #82	@ 0x52
	bl _a0121CC
	pop	{r4, lr}
	mov	r0, #100	@ 0x64
	b _a012190

/* ---- f_01246C @ 0x01246C (12 B) ---- */
	.section .t01246C,"ax",%progbits
	.global _f01246C
_f01246C:
	cmp	r0, #0
	mvneq	r0, #0
	bxeq	lr

/* ---- f_012478 @ 0x012478 (108 B) ---- */
	.section .t012478,"ax",%progbits
	.global _f012478
_f012478:
	push	{r4, lr}
	mov	r4, r0
	mov	r0, #3
	bl _a020A58
	cmp	r0, #0
	bne _a0124E0
	mov	r0, r4
	bl _a012234
	bl _a01C5A0
	mov	r0, #0
	bl _a01C5D8
	cmp	r0, #0
	bne _a0124E0
	mov	r2, #1
	ldr	r3, [pc, #340]	@ 0x1260c
	mov	r1, #6
	mov	r0, #0
	bl _a01C708
	cmp	r0, #0
	bne _a0124E0
	mov	r2, #2
	pop	{r4, lr}
	mov	r1, #7
	ldr	r3, [pc, #308]	@ 0x12610
	mov	r0, #0
	b _a01C708
	pop	{r4, pc}

/* ---- f_0124E4 @ 0x0124E4 (48 B) ---- */
	.section .t0124E4,"ax",%progbits
	.global _f0124E4
_f0124E4:
	cmp	r0, #1
	cmpne	r0, #2
	bne _a01250C
	cmp	r1, #0
	beq _a01250C
	mov	r2, r1
	mov	r1, r0
	mov	r3, #16000	@ 0x3e80
	mov	r0, #0
	b _a01CD3C
	mvn	r0, #0
	bx	lr

/* ---- f_012514 @ 0x012514 (8 B) ---- */
	.section .t012514,"ax",%progbits
	.global _f012514
_f012514:
	mov	r1, #0
	cmp	r0, #1

/* ---- f_01251C @ 0x01251C (92 B) ---- */
	.section .t01251C,"ax",%progbits
	.global _f01251C
_f01251C:
	push	{r4, lr}
	mov	r0, r1
	beq _a012550
	bl _a0121CC
	mov	r1, #2
	mov	r0, #64	@ 0x40
	bl _a0121CC
	mov	r1, #0
	mov	r0, #82	@ 0x52
	bl _a0121CC
	pop	{r4, lr}
	mov	r0, #100	@ 0x64
	b _a012190
	bl _a0121CC
	mov	r1, #12
	mov	r0, #64	@ 0x40
	bl _a0121CC
	mov	r1, #136	@ 0x88
	mov	r0, #82	@ 0x52
	bl _a0121CC
	pop	{r4, lr}
	mov	r0, #100	@ 0x64
	b _a012190

/* ---- f_012578 @ 0x012578 (96 B) ---- */
	.section .t012578,"ax",%progbits
	.global _f012578
_f012578:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	bics	r0, r0, #3
	bne _a0125D0
	cmp	r4, #0
	beq _a0125D0
	mov	r0, #0
	bl _a012514
	mov	r1, r5
	mov	r0, #0
	bl _a01C7FC
	cmp	r0, #0
	bne _a0125CC
	mov	r1, r5
	mov	r0, #0
	bl _a01C908
	cmp	r0, #0
	bne _a0125CC
	ldr	r1, [pc, #60]	@ 0x12608
	str	r4, [r1]
	pop	{r4, r5, r6, pc}
	mvn	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_0125D8 @ 0x0125D8 (60 B) ---- */
	.section .t0125D8,"ax",%progbits
	.global _f0125D8
_f0125D8:
	push	{r4, lr}
	mov	r0, #0
	bl _a01CBCC
	movs	r4, r0
	bne _a012600
	mov	r0, #1
	bl _a012514
	ldr	r2, [pc, #12]	@ 0x12608
	mov	r1, #0
	str	r1, [r2]
	mov	r0, r4
	pop	{r4, pc}
	addcs	r0, r0, r4, lsr #4
	andscs	r2, r1, r0, ror r1
	andscs	r2, r1, r0, asr r1

/* ---- f_012614 @ 0x012614 (52 B) ---- */
	.section .t012614,"ax",%progbits
	.global _f012614
_f012614:
	ldr	r0, [pc, #36]	@ 0x12640
	ldr	r1, [pc, #36]	@ 0x12644
	ldr	r0, [r0]
	cmp	r0, r1
	moveq	r0, #1
	movne	r0, #0
	bx	lr
	ldr	r1, [pc, #8]	@ 0x12640
	ldr	r0, [pc, #8]	@ 0x12644
	str	r0, [r1]
	bx	lr
	subcs	r0, r5, r0
	adcsge	ip, r9, r7, ror #17

/* ---- f_012648 @ 0x012648 (144 B) ---- */
	.section .t012648,"ax",%progbits
	.global _f012648
_f012648:
	push	{r4, r5, r6, r7, r8}
	ldr	r8, [pc, #148]	@ 0x126e8
	ldrh	r1, [r8]
	lsr	r2, r1, #4
	ldr	r1, [pc, #140]	@ 0x126ec
	str	r2, [r1]
	ldrh	r3, [r8, #2]
	lsr	r3, r3, #4
	str	r3, [r1, #4]
	ldrh	ip, [r8, #4]
	lsr	ip, ip, #4
	str	ip, [r1, #8]
	ldrh	r4, [r8, #6]
	lsr	r4, r4, #4
	str	r4, [r1, #12]
	ldrh	r5, [r8, #8]
	lsr	r7, r5, #4
	str	r7, [r1, #16]
	ldrh	r5, [r8, #10]
	lsr	r6, r5, #4
	str	r6, [r1, #20]
	ldrh	r5, [r8, #12]
	lsr	r5, r5, #4
	str	r5, [r1, #24]
	ldrh	r8, [r8, #14]
	lsr	r8, r8, #4
	str	r8, [r1, #28]
	str	r4, [r0, #12]
	str	r7, [r0, #16]
	str	r5, [r0, #24]
	str	r8, [r0, #28]
	str	r6, [r0, #20]
	str	ip, [r0, #8]
	strd	r2, [r0]
	pop	{r4, r5, r6, r7, r8}
	bx	lr

/* ---- f_0126D8 @ 0x0126D8 (24 B) ---- */
	.section .t0126D8,"ax",%progbits
	.global _f0126D8
_f0126D8:
	ldr	r1, [pc, #8]	@ 0x126e8
	movw	r0, #8447	@ 0x20ff
	strh	r0, [r1, #96]	@ 0x60
	bx	lr
	stmda	r0, {fp, ip, lr}
	/* 126EC: @ <UNDEFINED> instruction: 0x208847b8 */
	.word 0x208847B8

/* ---- f_0126F0 @ 0x0126F0 (84 B) ---- */
	.section .t0126F0,"ax",%progbits
	.global _f0126F0
_f0126F0:
	push	{r4, lr}
	cmp	r0, #0
	bge _a01270C
	mov	r1, #786432	@ 0xc0000
	ldr	r0, [pc, #28]	@ 0x12724
	/* 12704: blx	0x5419c */
	.word 0xFA0106A4
	b _a01271C
	beq _a01271C
	mov	r1, r0
	ldr	r0, [pc, #8]	@ 0x12724
	/* 12718: blx	0x5419c */
	.word 0xFA01069F
	ldr	r0, [pc]	@ 0x12724
	pop	{r4, pc}
	addcs	r4, r8, r0, ror #15
	mov	r0, #-2147483648	@ 0x80000000
	/* 1272C: mcr	15, 0, r0, cr9, cr12, {1} */
	.word 0xEE090F3C
	/* 12730: mrc	15, 0, r0, cr9, cr12, {0} */
	.word 0xEE190F1C
	orr	r0, r0, #13
	/* 12738: mcr	15, 0, r0, cr9, cr12, {0} */
	.word 0xEE090F1C
	/* 1273C: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_012744 @ 0x012744 (12 B) ---- */
	.section .t012744,"ax",%progbits
	.global _f012744
_f012744:
	/* 12744: mrc	15, 0, r1, cr9, cr13, {0} */
	.word 0xEE191F1D
	mov	r0, r1
	bx	lr

/* ---- f_012750 @ 0x012750 (48 B) ---- */
	.section .t012750,"ax",%progbits
	.global _f012750
_f012750:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl _a012744
	str	r0, [sp]
	ldr	r0, [r4, #4]
	ldr	r1, [sp]
	sub	r0, r1, r0
	str	r0, [r4]
	ldr	r0, [sp]
	str	r0, [r4, #4]
	ldr	r0, [r4]
	pop	{r3, r4, r5, pc}

/* ---- f_012780 @ 0x012780 (20 B) ---- */
	.section .t012780,"ax",%progbits
	.global _f012780
_f012780:
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r4
	bl _a012750
	pop	{r4, pc}

/* ---- f_012794 @ 0x012794 (12 B) ---- */
	.section .t012794,"ax",%progbits
	.global _f012794
_f012794:
	ldr	r1, [pc, #1320]	@ 0x12cc4
	str	r0, [r1]
	bx	lr

/* ---- f_0127A0 @ 0x0127A0 (76 B) ---- */
	.section .t0127A0,"ax",%progbits
	.global _f0127A0
_f0127A0:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	and	r4, r4, #7
	and	r5, r5, #7
	ldr	r0, [pc, #1292]	@ 0x12cc8
	ldrb	r0, [r0]
	bic	r0, r0, r5
	orr	r0, r0, r4
	ldr	r1, [pc, #1276]	@ 0x12cc8
	strb	r0, [r1]
	add	r2, r1, #0
	mov	r1, #0
	ldr	r0, [pc, #1256]	@ 0x12cc4
	ldr	r0, [r0]
	bl _a03ACF0
	mov	r0, #1
	bl _a04F7C0
	pop	{r4, r5, r6, pc}

/* ---- f_0127EC @ 0x0127EC (68 B) ---- */
	.section .t0127EC,"ax",%progbits
	.global _f0127EC
_f0127EC:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	and	r4, r4, #7
	and	r5, r5, #7
	ldr	r0, [pc, #1216]	@ 0x12cc8
	ldrb	r0, [r0]
	bic	r0, r0, r5
	orr	r0, r0, r4
	ldr	r1, [pc, #1200]	@ 0x12cc8
	strb	r0, [r1]
	add	r2, r1, #0
	mov	r1, #0
	ldr	r0, [pc, #1180]	@ 0x12cc4
	ldr	r0, [r0]
	bl _a03ACF0
	pop	{r4, r5, r6, pc}

/* ---- f_012830 @ 0x012830 (192 B) ---- */
	.section .t012830,"ax",%progbits
	.global _f012830
_f012830:
	push	{r4, lr}
	mov	r3, r0
	mov	r4, r1
	mov	ip, r2
	mov	r2, #0
	mov	r0, #0
	str	r3, [ip]
	nop	{0}
	b _a0128D8
	ldrb	r1, [r3], #1
	cmp	r1, #0
	bne _a012864
	b _a0128E0
	cmp	r1, #48	@ 0x30
	blt _a012884
	cmp	r1, #57	@ 0x39
	bgt _a012884
	lsl	r0, r0, #4
	sub	lr, r1, #48	@ 0x30
	orr	r0, r0, lr
	b _a0128D4
	cmp	r1, #65	@ 0x41
	blt _a0128A4
	cmp	r1, #70	@ 0x46
	bgt _a0128A4
	lsl	r0, r0, #4
	sub	lr, r1, #55	@ 0x37
	orr	r0, r0, lr
	b _a0128D4
	cmp	r1, #97	@ 0x61
	blt _a0128C4
	cmp	r1, #102	@ 0x66
	bgt _a0128C4
	lsl	r0, r0, #4
	sub	lr, r1, #87	@ 0x57
	orr	r0, r0, lr
	b _a0128D4
	sub	lr, r3, #1
	mov	r3, lr
	str	lr, [ip]
	pop	{r4, pc}
	add	r2, r2, #1
	cmp	r2, r4
	blt _a012854
	nop	{0}
	str	r3, [ip]
	nop	{0}
	b _a0128D0

/* ---- f_0128F0 @ 0x0128F0 (132 B) ---- */
	.section .t0128F0,"ax",%progbits
	.global _f0128F0
_f0128F0:
	push	{r4, lr}
	mov	r3, r0
	mov	r4, r1
	mov	ip, r2
	mov	r2, #0
	mov	r0, #0
	str	r3, [ip]
	nop	{0}
	b _a01295C
	ldrb	r1, [r3], #1
	cmp	r1, #0
	bne _a012924
	b _a012964
	cmp	r1, #48	@ 0x30
	blt _a012948
	cmp	r1, #57	@ 0x39
	bgt _a012948
	add	lr, r0, r0, lsl #2
	lsl	r0, lr, #1
	sub	lr, r1, #48	@ 0x30
	add	r0, r0, lr
	b _a012958
	sub	lr, r3, #1
	mov	r3, lr
	str	lr, [ip]
	pop	{r4, pc}
	add	r2, r2, #1
	cmp	r2, r4
	blt _a012914
	nop	{0}
	str	r3, [ip]
	nop	{0}
	b _a012954

/* ---- f_012974 @ 0x012974 (24 B) ---- */
	.section .t012974,"ax",%progbits
	.global _f012974
_f012974:
	ldr	r0, [pc, #848]	@ 0x12ccc
	ldr	r0, [r0]
	add	r0, r0, #1
	ldr	r1, [pc, #836]	@ 0x12ccc
	str	r0, [r1]
	bx	lr

/* ---- f_01298C @ 0x01298C (88 B) ---- */
	.section .t01298C,"ax",%progbits
	.global _f01298C
_f01298C:
	push	{r4, lr}
	ldr	r0, [pc, #824]	@ 0x12cd0
	ldrb	r0, [r0]
	eor	r0, r0, #1
	ldr	r1, [pc, #812]	@ 0x12cd0
	strb	r0, [r1]
	add	r0, r1, #0
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a0129D0
	mov	r0, #0
	ldr	r1, [pc, #788]	@ 0x12cd4
	strb	r0, [r1]
	ldr	r1, [pc, #784]	@ 0x12cd8
	str	r0, [r1]
	ldr	r1, [pc, #780]	@ 0x12cdc
	str	r0, [r1]
	mov	r0, #4
	bl _a031DAC
	ldr	r1, [pc, #768]	@ 0x12ce0
	str	r0, [r1]
	pop	{r4, pc}

/* ---- f_0129E4 @ 0x0129E4 (24 B) ---- */
	.section .t0129E4,"ax",%progbits
	.global _f0129E4
_f0129E4:
	ldr	r0, [pc, #744]	@ 0x12cd4
	ldrb	r0, [r0]
	eor	r0, r0, #1
	ldr	r1, [pc, #732]	@ 0x12cd4
	strb	r0, [r1]
	bx	lr

/* ---- f_0129FC @ 0x0129FC (268 B) ---- */
	.section .t0129FC,"ax",%progbits
	.global _f0129FC
_f0129FC:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	ldr	r0, [pc, #720]	@ 0x12ce0
	ldr	r0, [r0]
	cmp	r0, #0
	beq _a012B04
	ldr	r0, [pc, #692]	@ 0x12cd4
	ldrb	r0, [r0]
	cmp	r0, #0
	beq _a012B04
	ldr	r0, [pc, #692]	@ 0x12ce4
	ldrb	r0, [r0]
	cmp	r0, #0
	bne _a012B04
	ldr	r0, [pc, #652]	@ 0x12ccc
	ldr	r0, [r0]
	str	r0, [sp]
	cmp	r4, #252	@ 0xfc
	bcs _a012A54
	mov	r0, r4
	b _a012A58
	mov	r0, #252	@ 0xfc
	mov	r6, r0
	ldr	r0, [pc, #636]	@ 0x12ce0
	ldr	r0, [r0]
	ldr	r1, [pc, #620]	@ 0x12cd8
	ldr	r1, [r1]
	add	r0, r0, r1, lsl #8
	ldrb	r1, [sp]
	strb	r1, [r0]
	ldrb	r1, [sp, #1]
	strb	r1, [r0, #1]
	ldrb	r1, [sp, #2]
	strb	r1, [r0, #2]
	ldrb	r1, [sp, #3]
	strb	r1, [r0, #3]
	ldr	r0, [pc, #584]	@ 0x12ce0
	ldr	r0, [r0]
	ldr	r1, [pc, #568]	@ 0x12cd8
	ldr	r1, [r1]
	add	r0, r0, r1, lsl #8
	add	r3, r0, #4
	mov	r2, r6
	mov	r1, r5
	mov	r0, r3
	bl _a05405C
	ldr	r0, [pc, #536]	@ 0x12cd8
	ldr	r0, [r0]
	add	r0, r0, #1
	ldr	r1, [pc, #524]	@ 0x12cd8
	str	r0, [r1]
	add	r0, r1, #0
	ldr	r0, [r0]
	bfc	r0, #11, #21
	str	r0, [r1]
	ldr	r0, [pc, #504]	@ 0x12cdc
	ldr	r0, [r0]
	cmp	r0, #2048	@ 0x800
	bcs _a012B00
	ldr	r0, [pc, #488]	@ 0x12cdc
	ldr	r0, [r0]
	add	r0, r0, #1
	ldr	r1, [pc, #476]	@ 0x12cdc
	str	r0, [r1]
	nop	{0}
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_012B08 @ 0x012B08 (1316 B) ---- */
	.section .t012B08,"ax",%progbits
	.global _f012B08
_f012B08:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	sub	sp, sp, #868	@ 0x364
	ldr	r0, [pc, #456]	@ 0x12ce0
	ldr	r0, [r0]
	cmp	r0, #0
	bne _a012B28
	add	sp, sp, #868	@ 0x364
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #1
	ldr	r1, [pc, #432]	@ 0x12ce4
	strb	r0, [r1]
	nop	{0}
	ldr	r0, [pc, #412]	@ 0x12cdc
	ldr	r7, [r0]
	cmp	r7, #0
	bne _a012B4C
	b _a012CAC
	cmp	r7, #2048	@ 0x800
	bcs _a012B5C
	mov	r0, #0
	b _a012B64
	ldr	r0, [pc, #372]	@ 0x12cd8
	ldr	r0, [r0]
	mov	r5, r0
	add	r1, pc, #376	@ 0x178
	add	r0, sp, #8
	/* 12B70: blx	0x538e4 */
	.word 0xFA01035B
	add	r1, pc, #380	@ 0x17c
	add	r0, sp, #8
	bl _a040D00
	str	r0, [sp, #76]	@ 0x4c
	ldr	r0, [sp, #76]	@ 0x4c
	cmp	r0, #0
	bne _a012B94
	b _a012CAC
	mov	sl, #0
	mov	r9, #0
	b _a012C98
	mov	r0, #756	@ 0x2f4
	str	r0, [sp]
	ldr	r0, [pc, #304]	@ 0x12ce0
	ldr	r0, [r0]
	add	r6, r0, r5, lsl #8
	add	r5, r5, #1
	mov	r0, r5
	bfc	r0, #11, #21
	mov	r5, r0
	ldr	fp, [r6]
	add	r6, r6, #4
	sub	r0, fp, sl
	str	r0, [sp, #4]
	mov	sl, fp
	add	r1, pc, #284	@ 0x11c
	ldr	r2, [sp, #4]
	add	r0, sp, #80	@ 0x50
	/* 12BE4: blx	0x538e4 */
	.word 0xFA01033E
	add	r0, sp, #80	@ 0x50
	/* 12BEC: blx	0x53ffe */
	.word 0xFB010502
	mov	r4, r0
	mov	r2, r4
	mov	r1, #1
	ldr	r3, [sp, #76]	@ 0x4c
	add	r0, sp, #80	@ 0x50
	bl _a0428C0
	mov	r8, r0
	add	r0, sp, #80	@ 0x50
	/* 12C10: blx	0x53ffe */
	.word 0xFB0104F9
	cmp	r0, r8
	beq _a012C20
	b _a012CA0
	mov	r4, #0
	b _a012C44
	ldrb	r2, [r6, r4]
	add	r1, r4, r4, lsl #1
	add	r3, sp, #80	@ 0x50
	add	r0, r1, r3
	add	r1, pc, #196	@ 0xc4
	/* 12C3C: blx	0x538e4 */
	.word 0xFA010328
	add	r4, r4, #1
	cmp	r4, #252	@ 0xfc
	bcc _a012C28
	mov	r2, #756	@ 0x2f4
	mov	r1, #1
	ldr	r3, [sp, #76]	@ 0x4c
	add	r0, sp, #80	@ 0x50
	bl _a0428C0
	mov	r8, r0
	cmp	r8, #756	@ 0x2f4
	beq _a012C70
	b _a012CA0
	mov	r2, #2
	mov	r1, #1
	add	r0, pc, #140	@ 0x8c
	ldr	r3, [sp, #76]	@ 0x4c
	bl _a0428C0
	mov	r8, r0
	cmp	r8, #2
	beq _a012C94
	b _a012CA0
	add	r9, r9, #1
	cmp	r9, r7
	bcc _a012BA0
	ldr	r0, [sp, #76]	@ 0x4c
	bl _a041234
	nop	{0}
	nop	{0}
	mov	r0, #0
	ldr	r1, [pc, #40]	@ 0x12ce4
	strb	r0, [r1]
	nop	{0}
	b _a012B20
	addcs	r0, r0, r8, lsr #4
	addcs	r0, r0, r8, ror #2
	addcs	r0, r0, ip, lsr #4
	addcs	r0, r0, r4, lsr r2
	addcs	r0, r0, r5, lsr r2
	addcs	r0, r0, ip, lsr r2
	addcs	r0, r0, r0, asr #4
	addcs	r0, r0, r8, lsr r2
	addcs	r0, r0, r6, lsr r2
	ldrbvs	r3, [ip], #-2633	@ 0xfffff5b7
	ldrbvs	r6, [r5, -r5, ror #4]!
	/* 12CF0: stfvss	f3, [lr], #-380	@ 0xfffffe84 */
	.word 0x6C2E315F
	andeq	r6, r0, pc, ror #14
	andeq	r0, r0, r7, ror r0
	ldrtvs	r2, [r6], #-3365	@ 0xfffff2db
	andeq	r2, r0, sl, lsr r0
	ldmdapl	r2!, {r0, r2, r5, ip, sp}
	andeq	r0, r0, r0, lsr #32
	andeq	r0, r0, sp, lsl #20
	sub	sp, sp, #24
	b _a01300C
	mvn	r0, #0
	str	r0, [sp]
	add	r3, sp, #20
	mov	r2, #5
	movw	r1, #65535	@ 0xffff
	ldr	r0, [pc, #732]	@ 0x13010
	ldr	r0, [r0]
	bl _a051864
	mov	r6, r0
	ldr	r0, [sp, #20]
	cmp	r0, #1
	beq _a013008
	ldr	r0, [sp, #20]
	cmp	r0, #2
	bne _a012E0C
	ldr	r0, [pc, #696]	@ 0x13014
	str	r0, [sp, #16]
	add	r2, sp, #16
	sub	r1, pc, #96	@ 0x60
	ldr	r0, [sp, #16]
	bl _a04D564
	mov	r5, r0
	cmp	r5, #0
	bne _a012D7C
	b _a01300C
	add	r1, pc, #660	@ 0x294
	mov	r0, r5
	bl _a054268
	cmp	r0, #0
	beq _a012D94
	b _a01300C
	add	r2, sp, #16
	sub	r1, pc, #152	@ 0x98
	ldr	r0, [sp, #16]
	bl _a04D564
	mov	r5, r0
	cmp	r5, #0
	bne _a012DC4
	mov	r2, sp
	add	r1, sp, #4
	add	r0, sp, #8
	bl _a0146EC
	b _a01300C
	nop	{0}
	add	r2, sp, #12
	mov	r1, #6
	mov	r0, r5
	bl _a012830
	mov	r4, r0
	ldr	r0, [sp, #12]
	cmp	r0, r5
	bne _a012DEC
	b _a01300C
	ubfx	r7, r4, #16, #8
	ubfx	r8, r4, #8, #8
	and	r9, r4, #255	@ 0xff
	mov	r2, r9
	mov	r1, r8
	mov	r0, r7
	bl _a014728
	b _a013008
	ldr	r0, [sp, #20]
	cmp	r0, #4
	bne _a012ED0
	ldr	r0, [pc, #500]	@ 0x13014
	str	r0, [sp, #16]
	add	r2, sp, #16
	sub	r1, pc, #292	@ 0x124
	ldr	r0, [sp, #16]
	bl _a04D564
	mov	r5, r0
	cmp	r5, #0
	bne _a012E40
	b _a01300C
	add	r1, pc, #472	@ 0x1d8
	mov	r0, r5
	bl _a054268
	cmp	r0, #0
	beq _a012E58
	b _a01300C
	add	r2, sp, #16
	sub	r1, pc, #348	@ 0x15c
	ldr	r0, [sp, #16]
	bl _a04D564
	mov	r5, r0
	cmp	r5, #0
	bne _a012E88
	mov	r2, sp
	add	r1, sp, #4
	add	r0, sp, #8
	bl _a014760
	b _a01300C
	nop	{0}
	add	r2, sp, #12
	mov	r1, #6
	mov	r0, r5
	bl _a012830
	mov	r4, r0
	ldr	r0, [sp, #12]
	cmp	r0, r5
	bne _a012EB0
	b _a01300C
	ubfx	r7, r4, #16, #8
	ubfx	r8, r4, #8, #8
	and	r9, r4, #255	@ 0xff
	mov	r2, r9
	mov	r1, r8
	mov	r0, r7
	bl _a01479C
	b _a013008
	ldr	r0, [sp, #20]
	cmp	r0, #8
	bne _a012FC4
	ldr	r0, [pc, #304]	@ 0x13014
	str	r0, [sp, #16]
	add	r2, sp, #16
	sub	r1, pc, #488	@ 0x1e8
	ldr	r0, [sp, #16]
	bl _a04D564
	mov	r4, r0
	cmp	r4, #0
	bne _a012F04
	b _a01300C
	add	r1, pc, #284	@ 0x11c
	mov	r0, r4
	bl _a054268
	cmp	r0, #0
	beq _a012F1C
	b _a01300C
	add	r2, sp, #16
	sub	r1, pc, #544	@ 0x220
	ldr	r0, [sp, #16]
	bl _a04D564
	mov	r4, r0
	cmp	r4, #0
	bne _a012F3C
	b _a01300C
	add	r2, sp, #12
	mov	r1, #2
	mov	r0, r4
	bl _a012830
	and	r7, r0, #255	@ 0xff
	ldr	r0, [sp, #12]
	cmp	r0, r4
	bne _a012F60
	b _a01300C
	add	r2, sp, #16
	sub	r1, pc, #612	@ 0x264
	ldr	r0, [sp, #16]
	bl _a04D564
	mov	r4, r0
	cmp	r4, #0
	bne _a012F80
	b _a01300C
	add	r2, sp, #12
	mov	r1, #4
	mov	r0, r4
	bl _a012830
	uxth	r5, r0
	ldr	r0, [sp, #12]
	cmp	r0, r4
	bne _a012FA4
	b _a01300C
	strb	r7, [sp, #8]
	strb	r5, [sp, #9]
	asr	r0, r5, #8
	strb	r0, [sp, #10]
	mov	r1, #3
	add	r0, sp, #8
	bl _a01513C
	b _a013008
	ldr	r0, [sp, #20]
	and	r0, r0, #57344	@ 0xe000
	cmp	r0, #0
	beq _a013008
	ldr	r0, [sp, #20]
	and	r0, r0, #8192	@ 0x2000
	cmp	r0, #0
	beq _a012FE8
	bl _a01298C
	ldr	r0, [sp, #20]
	cmp	r0, #16384	@ 0x4000
	bne _a012FF8
	bl _a0129E4
	ldr	r0, [sp, #20]
	cmp	r0, #32768	@ 0x8000
	bne _a013008
	bl _a012B08
	nop	{0}
	b _a012D18
	addcs	r0, r0, r0, lsr r2
	addscs	r4, r4, r0, ror #23
	ldrbvs	r6, [r4, #-356]!	@ 0xfffffe9c
	andeq	r0, r0, r0
	strbvs	r6, [sp, #-2420]!	@ 0xfffff68c
	andeq	r0, r0, r0
	rsbseq	r7, r0, r4, ror #6

/* ---- f_01302C @ 0x01302C (1420 B) ---- */
	.section .t01302C,"ax",%progbits
	.global _f01302C
_f01302C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r8, r0
	mov	r6, r1
	ldrb	r4, [r6, #12]
	ldrb	r7, [r6, #5]
	cmp	r4, #0
	bne _a013054
	cmp	r7, #0
	bne _a013054
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r2, r6
	mov	r1, r8
	ldr	r0, [pc, #1312]	@ 0x13584
	bl _a014028
	mov	r5, r0
	cmp	r4, #58	@ 0x3a
	bne _a0130B4
	ldr	r0, [pc, #1296]	@ 0x13588
	ldrb	r0, [r0]
	and	r0, r0, #1
	cmp	r0, #0
	beq _a01309C
	ldr	r0, [pc, #1276]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #1
	ldr	r1, [pc, #1264]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	ldr	r0, [pc, #1252]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #1
	ldr	r1, [pc, #1240]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	cmp	r4, #59	@ 0x3b
	bne _a013100
	ldr	r0, [pc, #1220]	@ 0x13588
	ldrb	r0, [r0]
	and	r0, r0, #2
	cmp	r0, #0
	beq _a0130E8
	ldr	r0, [pc, #1200]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #2
	ldr	r1, [pc, #1188]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	ldr	r0, [pc, #1176]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #2
	ldr	r1, [pc, #1164]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	cmp	r4, #60	@ 0x3c
	bne _a01314C
	ldr	r0, [pc, #1144]	@ 0x13588
	ldrb	r0, [r0]
	and	r0, r0, #4
	cmp	r0, #0
	beq _a013134
	ldr	r0, [pc, #1124]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #4
	ldr	r1, [pc, #1112]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	ldr	r0, [pc, #1100]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #4
	ldr	r1, [pc, #1088]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	cmp	r4, #61	@ 0x3d
	bne _a013198
	ldr	r0, [pc, #1068]	@ 0x13588
	ldrb	r0, [r0]
	and	r0, r0, #8
	cmp	r0, #0
	beq _a013180
	ldr	r0, [pc, #1048]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #8
	ldr	r1, [pc, #1036]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	ldr	r0, [pc, #1024]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #8
	ldr	r1, [pc, #1012]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	cmp	r4, #62	@ 0x3e
	bne _a0131E4
	ldr	r0, [pc, #992]	@ 0x13588
	ldrb	r0, [r0]
	and	r0, r0, #16
	cmp	r0, #0
	beq _a0131CC
	ldr	r0, [pc, #972]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #16
	ldr	r1, [pc, #960]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	ldr	r0, [pc, #948]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #16
	ldr	r1, [pc, #936]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	cmp	r4, #63	@ 0x3f
	bne _a013240
	ldr	r0, [pc, #916]	@ 0x13588
	ldrb	r0, [r0]
	and	r0, r0, #32
	cmp	r0, #0
	beq _a013218
	ldr	r0, [pc, #896]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #32
	ldr	r1, [pc, #884]	@ 0x13588
	str	r0, [r1]
	b _a01322C
	ldr	r0, [pc, #872]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #32
	ldr	r1, [pc, #860]	@ 0x13588
	str	r0, [r1]
	mov	r1, #8192	@ 0x2000
	ldr	r0, [pc, #-552]	@ 0x13010
	ldr	r0, [r0]
	bl _a04FF80
	b _a01357C
	cmp	r4, #64	@ 0x40
	bne _a01329C
	ldr	r0, [pc, #824]	@ 0x13588
	ldrb	r0, [r0]
	and	r0, r0, #64	@ 0x40
	cmp	r0, #0
	beq _a013274
	ldr	r0, [pc, #804]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #64	@ 0x40
	ldr	r1, [pc, #792]	@ 0x13588
	str	r0, [r1]
	b _a013288
	ldr	r0, [pc, #780]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #64	@ 0x40
	ldr	r1, [pc, #768]	@ 0x13588
	str	r0, [r1]
	mov	r1, #16384	@ 0x4000
	ldr	r0, [pc, #-644]	@ 0x13010
	ldr	r0, [r0]
	bl _a04FF80
	b _a01357C
	cmp	r4, #65	@ 0x41
	bne _a0132F8
	ldr	r0, [pc, #732]	@ 0x13588
	ldrb	r0, [r0]
	and	r0, r0, #128	@ 0x80
	cmp	r0, #0
	beq _a0132D0
	ldr	r0, [pc, #712]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #128	@ 0x80
	ldr	r1, [pc, #700]	@ 0x13588
	str	r0, [r1]
	b _a0132E4
	ldr	r0, [pc, #688]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #128	@ 0x80
	ldr	r1, [pc, #676]	@ 0x13588
	str	r0, [r1]
	mov	r1, #32768	@ 0x8000
	ldr	r0, [pc, #-736]	@ 0x13010
	ldr	r0, [r0]
	bl _a04FF80
	b _a01357C
	cmp	r4, #66	@ 0x42
	bne _a013344
	ldr	r0, [pc, #640]	@ 0x13588
	ldrh	r0, [r0]
	and	r0, r0, #256	@ 0x100
	cmp	r0, #0
	beq _a01332C
	ldr	r0, [pc, #620]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #256	@ 0x100
	ldr	r1, [pc, #608]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	ldr	r0, [pc, #596]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #256	@ 0x100
	ldr	r1, [pc, #584]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	cmp	r4, #67	@ 0x43
	bne _a013390
	ldr	r0, [pc, #564]	@ 0x13588
	ldrh	r0, [r0]
	and	r0, r0, #512	@ 0x200
	cmp	r0, #0
	beq _a013378
	ldr	r0, [pc, #544]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #512	@ 0x200
	ldr	r1, [pc, #532]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	ldr	r0, [pc, #520]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #512	@ 0x200
	ldr	r1, [pc, #508]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	cmp	r4, #68	@ 0x44
	bne _a0133DC
	ldr	r0, [pc, #488]	@ 0x13588
	ldrh	r0, [r0]
	and	r0, r0, #1024	@ 0x400
	cmp	r0, #0
	beq _a0133C4
	ldr	r0, [pc, #468]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #1024	@ 0x400
	ldr	r1, [pc, #456]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	ldr	r0, [pc, #444]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #1024	@ 0x400
	ldr	r1, [pc, #432]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	cmp	r4, #69	@ 0x45
	bne _a013428
	ldr	r0, [pc, #412]	@ 0x13588
	ldrh	r0, [r0]
	and	r0, r0, #2048	@ 0x800
	cmp	r0, #0
	beq _a013410
	ldr	r0, [pc, #392]	@ 0x13588
	ldr	r0, [r0]
	bic	r0, r0, #2048	@ 0x800
	ldr	r1, [pc, #380]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	ldr	r0, [pc, #368]	@ 0x13588
	ldr	r0, [r0]
	orr	r0, r0, #2048	@ 0x800
	ldr	r1, [pc, #356]	@ 0x13588
	str	r0, [r1]
	b _a01357C
	cmp	r5, #0
	beq _a01346C
	mov	r2, #4
	mov	r1, r5
	add	r0, pc, #332	@ 0x14c
	bl _a04D4E8
	cmp	r0, #0
	bne _a01346C
	mov	r2, #32
	mov	r1, r5
	ldr	r0, [pc, #-1092]	@ 0x13014
	bl _a05405C
	mov	r1, #2
	ldr	r0, [pc, #-1108]	@ 0x13010
	ldr	r0, [r0]
	bl _a04FF80
	b _a01357C
	cmp	r5, #0
	beq _a0134B0
	mov	r2, #4
	mov	r1, r5
	add	r0, pc, #272	@ 0x110
	bl _a04D4E8
	cmp	r0, #0
	bne _a0134B0
	mov	r2, #32
	mov	r1, r5
	ldr	r0, [pc, #-1160]	@ 0x13014
	bl _a05405C
	mov	r1, #4
	ldr	r0, [pc, #-1176]	@ 0x13010
	ldr	r0, [r0]
	bl _a04FF80
	b _a01357C
	cmp	r5, #0
	beq _a0134F4
	mov	r2, #4
	mov	r1, r5
	add	r0, pc, #212	@ 0xd4
	bl _a04D4E8
	cmp	r0, #0
	bne _a0134F4
	mov	r2, #32
	mov	r1, r5
	ldr	r0, [pc, #-1228]	@ 0x13014
	bl _a05405C
	mov	r1, #8
	ldr	r0, [pc, #-1244]	@ 0x13010
	ldr	r0, [r0]
	bl _a04FF80
	b _a01357C
	cmp	r5, #0
	beq _a013518
	mov	r1, r5
	add	r0, pc, #156	@ 0x9c
	bl _a054268
	cmp	r0, #0
	bne _a013518
	bl _a014FB8
	b _a01357C
	cmp	r5, #0
	beq _a01353C
	mov	r1, r5
	add	r0, pc, #128	@ 0x80
	bl _a054268
	cmp	r0, #0
	bne _a01353C
	bl _a000268
	b _a01357C
	cmp	r5, #0
	beq _a01357C
	mov	r2, #4
	mov	r1, r5
	add	r0, pc, #92	@ 0x5c
	bl _a04D4E8
	cmp	r0, #0
	bne _a01357C
	bl _a03467C
	mov	r9, r0
	cmp	r9, #2
	bne _a013574
	bl _a03465C
	b _a013578
	bl _a03466C
	nop	{0}
	nop	{0}
	b _a013050
	addscs	r4, r4, r0, lsl #24
	addcs	r5, r3, r8, ror #1
	ldrbvs	r6, [r4, #-356]!	@ 0xfffffe9c
	andeq	r0, r0, r0
	strbvs	r6, [sp, #-2420]!	@ 0xfffff68c
	andeq	r0, r0, r0
	rsbscs	r7, r0, r4, ror #6
	andeq	r0, r0, r0
	ldrbvs	r6, [r3, #-1394]!	@ 0xfffffa8e
	andeq	r0, r0, r4, ror r0
	rsbseq	r6, r2, r7, ror r4
	/* 135B0: cmnvs	r4, #1840	@ 0x730 */
	.word 0x63646E73
	andeq	r0, r0, r0

/* ---- f_0135B8 @ 0x0135B8 (132 B) ---- */
	.section .t0135B8,"ax",%progbits
	.global _f0135B8
_f0135B8:
	push	{r4, r5, r6, lr}
	ldr	r1, [pc, #108]	@ 0x13630
	mov	r0, #0
	bl _a04E07C
	ldr	r1, [pc, #-1472]	@ 0x13010
	str	r0, [r1]
	add	r0, r1, #0
	ldr	r0, [r0]
	cmp	r0, #0
	bgt _a0135E8
	mov	r0, #0
	pop	{r4, r5, r6, pc}
	ldr	r1, [pc, #68]	@ 0x13634
	mov	r0, #0
	bl _a04F174
	mov	r4, r0
	cmp	r4, #0
	bgt _a013608
	mov	r0, #0
	b _a0135E4
	mov	r1, #0
	mov	r0, r4
	bl _a050700
	mov	r5, r0
	cmp	r5, #0
	beq _a013628
	mov	r0, #0
	b _a0135E4
	ldr	r0, [pc, #8]	@ 0x13638
	b _a0135E4
	andscs	r4, r6, r0, lsl #4
	andscs	r4, r6, r4, ror #3
	andscs	r3, r1, ip, lsr #32

/* ---- f_01363C @ 0x01363C (16 B) ---- */
	.section .t01363C,"ax",%progbits
	.global _f01363C
_f01363C:
	mov	r2, #146	@ 0x92
	mov	r1, r0
	ldr	r0, [pc, #880]	@ 0x139bc
	b _a05405C

/* ---- f_01364C @ 0x01364C (28 B) ---- */
	.section .t01364C,"ax",%progbits
	.global _f01364C
_f01364C:
	push	{r4, lr}
	bl _a0213CC
	pop	{r4, lr}
	mov	r1, r0
	ldr	r0, [pc, #860]	@ 0x139c0
	mov	r2, #600	@ 0x258
	b _a05405C

/* ---- f_013668 @ 0x013668 (28 B) ---- */
	.section .t013668,"ax",%progbits
	.global _f013668
_f013668:
	push	{r4, lr}
	bl _a03395C
	pop	{r4, lr}
	mov	r1, r0
	ldr	r0, [pc, #836]	@ 0x139c4
	movw	r2, #850	@ 0x352
	b _a05405C

/* ---- f_013684 @ 0x013684 (8 B) ---- */
	.section .t013684,"ax",%progbits
	.global _f013684
_f013684:
	ldr	r0, [pc, #824]	@ 0x139c4
	bx	lr

/* ---- f_01368C @ 0x01368C (36 B) ---- */
	.section .t01368C,"ax",%progbits
	.global _f01368C
_f01368C:
	mov	r2, r0
	ldr	r0, [pc, #812]	@ 0x139c4
	mov	r1, #0
	add	r3, r2, r1
	strb	r3, [r0, r1]
	add	r1, r1, #1
	cmp	r1, #4096	@ 0x1000
	bcc _a013698
	bx	lr

/* ---- f_0136B0 @ 0x0136B0 (56 B) ---- */
	.section .t0136B0,"ax",%progbits
	.global _f0136B0
_f0136B0:
	ldrb	r2, [r0]
	mov	r1, #1
	ldrb	r3, [r0, r1]
	add	r2, r2, #1
	and	r2, r2, #255	@ 0xff
	cmp	r3, r2
	beq _a0136D4
	mov	r0, #0
	bx	lr
	add	r1, r1, #1
	cmp	r1, #4096	@ 0x1000
	bcc _a0136B8
	mov	r0, #1
	bx	lr

/* ---- f_0136E8 @ 0x0136E8 (44 B) ---- */
	.section .t0136E8,"ax",%progbits
	.global _f0136E8
_f0136E8:
	push	{r4, lr}
	bl _a03708C
	mov	r0, #0
	bl _a01FEFC
	mov	r0, #0
	bl _a01F7B0
	ldr	r0, [pc, #704]	@ 0x139c8
	ldrh	r1, [r0, #4]
	add	r1, r1, #1
	strh	r1, [r0, #4]
	pop	{r4, pc}

/* ---- f_013714 @ 0x013714 (144 B) ---- */
	.section .t013714,"ax",%progbits
	.global _f013714
_f013714:
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #672]	@ 0x139cc
	bl _a05405C
	ldr	r4, [pc, #660]	@ 0x139c8
	ldrh	r0, [r4, #2]
	add	r0, r0, #1
	strh	r0, [r4, #2]
	ldrh	r0, [r4, #4]
	strh	r0, [sp]
	mov	r0, #0
	bl _a01FDB8
	ldr	r1, [pc, #636]	@ 0x139d0
	ldr	r0, [pc, #628]	@ 0x139cc
	str	r0, [r1]
	add	r1, r1, #4
	ldr	r0, [pc, #624]	@ 0x139d4
	str	r0, [r1]
	add	r0, r1, #4
	str	r5, [r0]
	bl _a037078
	mov	r0, #0
	bl _a01F73C
	ldrh	r0, [sp]
	ldrh	r1, [r4, #4]
	cmp	r0, r1
	bne _a0137A0
	mov	r0, #1
	bl _a04F7C0
	ldrh	r0, [sp]
	ldrh	r1, [r4, #4]
	cmp	r0, r1
	beq _a013788
	pop	{r3, r4, r5, pc}

/* ---- f_0137A4 @ 0x0137A4 (64 B) ---- */
	.section .t0137A4,"ax",%progbits
	.global _f0137A4
_f0137A4:
	push	{r4, lr}
	ldr	r4, [pc, #536]	@ 0x139c8
	ldrh	r0, [r4, #6]
	add	r0, r0, #1
	strh	r0, [r4, #6]
	bl _a0370C0
	ldr	r0, [pc, #532]	@ 0x139d8
	bl _a0136B0
	cmp	r0, #0
	ldrhne	r0, [r4, #8]
	ldrheq	r0, [r4, #10]
	add	r0, r0, #1
	strhne	r0, [r4, #8]
	strheq	r0, [r4, #10]
	pop	{r4, lr}
	b _a0370AC

/* ---- f_0137E4 @ 0x0137E4 (20 B) ---- */
	.section .t0137E4,"ax",%progbits
	.global _f0137E4
_f0137E4:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #468]	@ 0x139c8
	ldr	r0, [r0, #24]
	b _a056800

/* ---- f_0137F8 @ 0x0137F8 (36 B) ---- */
	.section .t0137F8,"ax",%progbits
	.global _f0137F8
_f0137F8:
	push	{r4, lr}
	mov	r4, #12
	ldr	ip, [pc, #468]	@ 0x139dc
	sub	sp, sp, #8
	str	r4, [sp]
	str	ip, [sp, #4]
	bl _a0352A4
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_01381C @ 0x01381C (1392 B) ---- */
	.section .t01381C,"ax",%progbits
	.global _f01381C
_f01381C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r5, [pc, #412]	@ 0x139c8
	sub	sp, sp, #136	@ 0x88
	ldr	r0, [r5, #24]
	ldrb	r0, [r0, #72]	@ 0x48
	cmp	r0, #0
	beq _a0139B4
	mov	r0, #200	@ 0xc8
	ldrb	r4, [r5]
	mov	r1, #1024	@ 0x400
	mov	ip, #210	@ 0xd2
	str	r0, [sp]
	mov	r2, #220	@ 0xdc
	mov	r3, #500	@ 0x1f4
	mov	r0, r7
	str	ip, [sp, #4]
	cmp	r4, #0
	moveq	r1, #51200	@ 0xc800
	bl _a034B28
	cmp	r4, #0
	mov	r8, #520	@ 0x208
	mov	r6, #240	@ 0xf0
	addne	r2, pc, #352	@ 0x160
	addeq	r2, pc, #352	@ 0x160
	add	r1, pc, #352	@ 0x160
	add	r0, sp, #8
	/* 13888: blx	0x538e4 */
	.word 0xFA010015
	mov	r3, r8
	mov	r2, r6
	add	r1, sp, #8
	mov	r0, r7
	bl _a0137F8
	ldrh	r2, [r5, #12]
	movw	r4, #270	@ 0x10e
	add	r1, pc, #324	@ 0x144
	add	r0, sp, #8
	/* 138B0: blx	0x538e4 */
	.word 0xFA01000B
	mov	r3, r8
	mov	r2, r4
	add	r1, sp, #8
	mov	r0, r7
	bl _a0137F8
	ldrh	r2, [r5, #8]
	movw	r4, #290	@ 0x122
	add	r1, pc, #296	@ 0x128
	add	r0, sp, #8
	/* 138D8: blx	0x538e4 */
	.word 0xFA010001
	mov	r3, r8
	mov	r2, r4
	add	r1, sp, #8
	mov	r0, r7
	bl _a0137F8
	ldrh	r2, [r5, #14]
	movw	r4, #310	@ 0x136
	add	r1, pc, #268	@ 0x10c
	add	r0, sp, #8
	/* 13900: blx	0x538e4 */
	.word 0xFA00FFF7
	mov	r3, r8
	mov	r2, r4
	add	r1, sp, #8
	mov	r0, r7
	bl _a0137F8
	ldrh	r2, [r5, #10]
	movw	r4, #330	@ 0x14a
	add	r1, pc, #240	@ 0xf0
	add	r0, sp, #8
	/* 13928: blx	0x538e4 */
	.word 0xFA00FFED
	mov	r3, r8
	mov	r2, r4
	add	r1, sp, #8
	mov	r0, r7
	bl _a0137F8
	ldr	r0, [r5, #24]
	movw	r4, #350	@ 0x15e
	add	r1, pc, #212	@ 0xd4
	ldrh	r2, [r0, #82]	@ 0x52
	add	r0, sp, #8
	/* 13954: blx	0x538e4 */
	.word 0xFA00FFE2
	mov	r3, r8
	mov	r2, r4
	add	r1, sp, #8
	mov	r0, r7
	bl _a0137F8
	mov	r4, #380	@ 0x17c
	add	r1, pc, #184	@ 0xb8
	add	r0, sp, #8
	/* 13978: blx	0x538e4 */
	.word 0xFA00FFD9
	mov	r3, r8
	mov	r2, r4
	add	r1, sp, #8
	mov	r0, r7
	bl _a0137F8
	mov	r4, #400	@ 0x190
	add	r1, pc, #160	@ 0xa0
	add	r0, sp, #8
	/* 1399C: blx	0x538e4 */
	.word 0xFA00FFD0
	mov	r3, r8
	mov	r2, r4
	add	r1, sp, #8
	mov	r0, r7
	bl _a0137F8
	add	sp, sp, #136	@ 0x88
	pop	{r4, r5, r6, r7, r8, pc}
	subcs	sp, r5, r4, lsl #31
	subcs	sp, r5, r4, asr #21
	subcs	sp, r5, r0, lsr #8
	subcs	r0, r5, r4
	subsvs	r0, r0, r0
	stmda	r0!, {r6, sl}
	stmda	r0, {r2, fp, lr, pc}
	subsvs	r1, r0, r0
	addcs	r3, r0, r8, lsl #19
	andeq	r4, r0, pc, asr #22
	andeq	r4, r0, lr, asr #14
	ldrbtvc	r6, [r3], #-1396	@ 0xfffffa8c
	strbvs	r6, [r4, #-3949]!	@ 0xfffff093
	rsbseq	r2, r3, sl, lsr r5
	movtpl	r4, #64800	@ 0xfd20
	/* 139F8: blmi	0x13eb724 */
	.word 0x4B4F5F49
	rsbseq	r2, r5, sp, lsr r5
	movtpl	r4, #40224	@ 0x9d20
	/* 13A04: blmi	0x13eb748 */
	.word 0x4B4F5F4F
	rsbseq	r2, r5, sp, lsr r5
	movtpl	r4, #64800	@ 0xfd20
	strbmi	r5, [lr, -r9, asr #30]
	rsbseq	r2, r5, sp, lsr r5
	movtpl	r4, #40224	@ 0x9d20
	/* 13A1C: strbmi	r5, [lr, -pc, asr #30] */
	.word 0x474E5F4F
	rsbseq	r2, r5, sp, lsr r5
	strbpl	r5, [pc, #-1056]	@ 0x1360c
	/* 13A28: smlsldmi	r5, lr, r4, pc	@ <UNPREDICTABLE> */
	.word 0x474E5F54
	rsbseq	r2, r5, sp, lsr r5
	/* 13A30: mrcvs	5, 3, r7, cr2, cr4, {3} */
	.word 0x6E727574
	/* 13A34: strbpl	r4, [pc], #-3616	@ 0x13a3c */
	.word 0x544F4E20
	andeq	r4, r0, r3, asr #16
	svcvs	0x00742020
	strbvs	r6, [ip, #-800]!	@ 0xfffffce0
	andeq	r7, r0, r1, ror #4
	ldr	sl, [pc, #-136]	@ 0x139c8
	sub	sp, sp, #16
	ldrb	r0, [sl, #20]
	tst	r0, #1
	bne _a013A7C
	add	r0, sl, #20
	/* 13A60: blx	0x624ee */
	.word 0xFB013AA1
	cmp	r0, #0
	beq _a013A7C
	add	r0, sl, #28
	bl _a057884
	add	r0, sl, #20
	/* 13A78: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldrb	r0, [sl, #16]
	tst	r0, #1
	bne _a013AA8
	ldr	r0, [pc, #544]	@ 0x13cb0
	/* 13A8C: blx	0x624ee */
	.word 0xFB013A96
	cmp	r0, #0
	beq _a013AA8
	ldr	r0, [pc, #532]	@ 0x13cb4
	bl _a057884
	ldr	r0, [pc, #520]	@ 0x13cb0
	/* 13AA4: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	mov	r0, #0
	str	r0, [sp]
	mov	r1, #6
	add	r0, pc, #508	@ 0x1fc
	bl _a01505C
	mov	r0, #100	@ 0x64
	bl _a04F7C0
	ldr	r1, [sp]
	ldr	r0, [sl, #24]
	bl _a0560DC
	str	r0, [sp]
	ldr	r0, [sl, #24]
	ldrb	r0, [r0, #72]	@ 0x48
	cmp	r0, #0
	beq _a013AB0
	mov	r0, #4096	@ 0x1000
	mov	r4, #0
	str	r0, [sp, #12]
	mov	r7, r4
	strh	r4, [sl, #6]
	bl _a036DCC
	bl _a0370C0
	ldr	r2, [pc, #-304]	@ 0x139d8
	mov	r0, #1
	ldr	r3, [sp, #12]
	ldr	r1, [pc, #-320]	@ 0x139d4
	bl _a036DD8
	ldr	r0, [pc, #420]	@ 0x13cc0
	bl _a0370D4
	bl _a0370AC
	ldr	fp, [pc, #412]	@ 0x13cc4
	mov	r8, #0
	str	r7, [sp, #8]
	add	r9, fp, #8
	ldr	r0, [pc, #400]	@ 0x13cc8
	ldrsb	r1, [sl, #1]
	mov	r6, #0
	ldrsb	r0, [r0, #4]
	cmp	r1, r0
	beq _a013B6C
	strb	r0, [sl, #1]
	ldr	r0, [sl, #24]
	strh	r7, [r0, #76]	@ 0x4c
	strh	r7, [r0, #82]	@ 0x52
	strh	r7, [sl, #12]
	strh	r7, [sl, #8]
	strh	r7, [sl, #14]
	strh	r7, [sl, #10]
	mov	r6, #1
	ldr	r0, [sl, #24]
	mov	r1, r8
	bl _a0560A4
	movs	r8, r0
	beq _a013BA8
	mov	r2, r4
	add	r1, pc, #320	@ 0x140
	add	r0, sp, #8
	/* 13B8C: blx	0x538e4 */
	.word 0xFA00FF54
	mov	r0, r4
	add	r1, r4, #1
	and	r4, r1, #255	@ 0xff
	bl _a01368C
	ldr	r1, [sp, #12]
	bl _a013714
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	mov	r1, #6
	add	r0, pc, #252	@ 0xfc
	bl _a01505C
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	ldr	r1, [sp]
	ldr	r0, [sl, #24]
	bl _a0560DC
	str	r0, [sp]
	str	r7, [sp, #4]
	ldr	r0, [sl, #24]
	ldrb	r1, [r0, #78]	@ 0x4e
	ldrh	r5, [r0, #76]	@ 0x4c
	strb	r1, [sp, #4]
	ldrb	r0, [r0, #79]	@ 0x4f
	strb	r0, [sp, #5]
	ldrh	r0, [sl, #12]
	cmp	r0, r5
	beq _a013C14
	mov	r2, #2
	add	r1, sp, #8
	add	r0, sp, #4
	/* 13C08: blx	0x53f58 */
	.word 0xFA0100D2
	cmp	r0, #0
	beq _a013C20
	ldrh	r0, [sl, #14]
	add	r0, r0, #1
	strh	r0, [sl, #14]
	strh	r5, [sl, #12]
	ldrh	r0, [sl, #14]
	mov	r5, fp
	strh	r0, [fp]
	ldrh	r0, [sl, #8]
	strh	r0, [fp, #2]
	ldrh	r0, [sl, #10]
	ldr	r1, [pc, #128]	@ 0x13cc4
	strh	r0, [fp, #4]
	ldr	r0, [sl, #24]
	ldrh	r0, [r0, #82]	@ 0x52
	strh	r0, [fp, #6]
	add	r0, r1, #8
	bl _a0578E8
	bics	r0, r0, r6
	beq _a013CA0
	ldrh	r0, [r5]
	ldrh	r1, [r9]
	cmp	r0, r1
	bne _a013C90
	ldrh	r0, [r5, #4]
	ldrh	r1, [r9, #4]
	cmp	r0, r1
	bne _a013C90
	ldrh	r0, [r5, #6]
	ldrh	r1, [r9, #6]
	cmp	r0, r1
	beq _a013C98
	strb	r7, [sl]
	b _a013CA0
	mov	r0, #1
	strb	r0, [sl]
	mov	r1, r5
	mov	r0, r9
	bl _a0623F8
	b _a013B30
	subcs	r0, r5, r4, lsl r0
	subcs	r0, r5, r8, lsr #32
	strbtvc	r6, [r9], -r1, ror #24
	andeq	r0, r0, r5, rrx
	andscs	r3, r1, r4, lsr #15
	subcs	r0, r5, r0, lsr #32
	addscs	r4, r4, r4, lsr #24
	ldmdavc	r2!, {r0, r2, r5, ip, sp}
	andeq	r0, r0, r0
	bl _a01F5CC
	bl _a036BA0
	mov	r6, #4096	@ 0x1000
	bl _a03708C
	ldr	r2, [pc, #-792]	@ 0x139d4
	mov	r3, r6
	ldr	r1, [pc, #-808]	@ 0x139cc
	mov	r0, #1
	bl _a036BAC
	ldr	r0, [pc, #244]	@ 0x13df4
	bl _a0370A0
	ldr	r0, [pc, #240]	@ 0x13df8
	mov	r3, #0
	ldrb	r2, [r0, #33]	@ 0x21
	ldrb	r1, [r0, #32]
	mov	r0, r3
	bl _a01F328
	ldr	r4, [pc, #-856]	@ 0x139c8
	mov	r0, #0
	strh	r0, [r4, #4]
	bl _a01FDB8
	ldr	r0, [r4, #24]
	mov	r5, #0
	ldrb	r0, [r0, #72]	@ 0x48
	cmp	r0, #0
	bne _a013D80
	ldr	r0, [r4, #24]
	mov	r1, r5
	bl _a0560A4
	movs	r5, r0
	beq _a013D68
	bl _a01364C
	bl _a013668
	bl _a013684
	mov	r1, r6
	bl _a013714
	b _a013D70
	mov	r0, #50	@ 0x32
	bl _a04F7C0
	ldr	r0, [r4, #24]
	ldrb	r0, [r0, #72]	@ 0x48
	cmp	r0, #0
	beq _a013D3C
	mvn	r0, #0
	bl _a0514D4
	b _a013D80

/* ---- f_013D8C @ 0x013D8C (8 B) ---- */
	.section .t013D8C,"ax",%progbits
	.global _f013D8C
_f013D8C:
	ldr	r1, [pc, #104]	@ 0x13dfc
	mov	r0, #84	@ 0x54

/* ---- f_013D94 @ 0x013D94 (184 B) ---- */
	.section .t013D94,"ax",%progbits
	.global _f013D94
_f013D94:
	push	{r4, lr}
	mov	r0, r1
	bl _a0561AC
	ldr	r1, [pc, #-992]	@ 0x139c8
	str	r0, [r1, #24]
	bl _a015100
	ldr	r1, [pc, #76]	@ 0x13e00
	mov	r0, #0
	bl _a04F174
	cmp	r0, #0
	ble _a013DF0
	mov	r1, #0
	bl _a050700
	cmp	r0, #0
	bne _a013DF0
	mov	r0, #0
	ldr	r1, [pc, #40]	@ 0x13e04
	bl _a04F174
	cmp	r0, #0
	ble _a013DF0
	mov	r1, #0
	pop	{r4, lr}
	b _a050700
	pop	{r4, pc}
	andscs	r3, r1, r8, ror #13
	andscs	r4, r6, ip, lsl #4
	subcs	lr, r5, r0, lsr #8
	andscs	r4, r6, ip, lsr r2
	andscs	r4, r6, r8, asr r2
	ldr	r4, [pc, #332]	@ 0x13f5c
	sub	sp, sp, #8
	mvn	r5, #0
	add	r3, sp, #4
	str	r5, [sp]
	mov	r2, #5
	mov	r1, #1
	ldr	r0, [r4]
	bl _a051864
	cmp	r0, #0
	bne _a013E14
	ldr	r0, [sp, #4]
	cmp	r0, #1
	bne _a013E14
	ldr	r0, [pc, #280]	@ 0x13f60
	bl _a0153AC
	b _a013E14

/* ---- f_013E4C @ 0x013E4C (48 B) ---- */
	.section .t013E4C,"ax",%progbits
	.global _f013E4C
_f013E4C:
	push	{r4, r5, r6, lr}
	mov	r4, #0
	ldr	r5, [pc, #264]	@ 0x13f64
	add	r0, r4, r4, lsl #2
	ldr	r0, [r5, r0, lsl #2]
	bl _a016354
	add	r4, r4, #1
	cmp	r4, #4
	blt _a013E58
	pop	{r4, r5, r6, pc}
	ldr	r1, [pc, #232]	@ 0x13f64
	add	r0, r0, r0, lsl #2

/* ---- f_013E7C @ 0x013E7C (60 B) ---- */
	.section .t013E7C,"ax",%progbits
	.global _f013E7C
_f013E7C:
	push	{r4, lr}
	add	r4, r1, r0, lsl #2
	ldrd	r0, [r4, #4]
	bl _a001ED8
	cmp	r0, #0
	ldr	r0, [r4, #16]
	ldrb	r1, [r0]
	addne	r1, r1, #1
	subeq	r1, r1, #1
	strb	r1, [r0]
	mov	r1, #1
	ldr	r0, [pc, #172]	@ 0x13f5c
	ldr	r0, [r0]
	pop	{r4, lr}
	b _a04FF80

/* ---- f_013EB8 @ 0x013EB8 (184 B) ---- */
	.section .t013EB8,"ax",%progbits
	.global _f013EB8
_f013EB8:
	push	{r4, r5, r6, lr}
	mov	r0, #0
	ldr	r1, [pc, #160]	@ 0x13f68
	sub	sp, sp, #24
	bl _a04E07C
	ldr	r1, [pc, #136]	@ 0x13f5c
	cmp	r0, #0
	str	r0, [r1]
	ble _a013F54
	ldr	r1, [pc, #136]	@ 0x13f6c
	mov	r0, #0
	bl _a04F174
	cmp	r0, #0
	ble _a013F54
	mov	r1, #0
	bl _a050700
	cmp	r0, #0
	bne _a013F54
	mov	r4, #0
	ldr	r6, [pc, #88]	@ 0x13f64
	ldr	r5, [pc, #92]	@ 0x13f6c
	add	r0, r4, r4, lsl #2
	ldr	r1, [r5, #40]	@ 0x28
	ldrd	r2, [r5, #48]	@ 0x30
	str	r1, [sp]
	strd	r2, [sp, #8]
	ldr	r1, [r5, #56]	@ 0x38
	str	r4, [sp, #4]
	str	r1, [sp, #16]
	mov	r1, sp
	ldr	r0, [r6, r0, lsl #2]
	str	r0, [sp, #8]
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a013F54
	add	r4, r4, #1
	cmp	r4, #4
	blt _a013F0C
	add	sp, sp, #24
	pop	{r4, r5, r6, pc}
	addcs	r0, r0, r4, asr #4
	addscs	r4, r4, r4, lsr #24
	addcs	r0, r0, r8, asr #4
	/* 13F68: mulscs	r6, r0, r2 */
	.word 0x20164290
	andscs	r4, r6, r4, ror r2

/* ---- f_013F70 @ 0x013F70 (184 B) ---- */
	.section .t013F70,"ax",%progbits
	.global _f013F70
_f013F70:
	sub	r0, r1, #30
	cmp	r0, #8
	addls	r0, r1, #19
	bxls	lr
	cmp	r1, #39	@ 0x27
	beq _a013FE0
	sub	r0, r1, #4
	cmp	r0, #25
	addls	r0, r1, #93	@ 0x5d
	bxls	lr
	sub	r0, r1, #89	@ 0x59
	cmp	r0, #8
	subls	r0, r1, #48	@ 0x30
	bxls	lr
	cmp	r1, #98	@ 0x62
	beq _a013FE0
	cmp	r1, #135	@ 0x87
	beq _a013FE8
	cmp	r1, #45	@ 0x2d
	beq _a013FF8
	cmp	r1, #55	@ 0x37
	beq _a014008
	cmp	r1, #56	@ 0x38
	beq _a014018
	cmp	r1, #44	@ 0x2c
	moveq	r0, #32
	mvnne	r0, #0
	bx	lr
	mov	r0, #48	@ 0x30
	bx	lr
	tst	r2, #34	@ 0x22
	movne	r0, #95	@ 0x5f
	moveq	r0, #92	@ 0x5c
	bx	lr
	tst	r2, #34	@ 0x22
	movne	r0, #61	@ 0x3d
	moveq	r0, #45	@ 0x2d
	bx	lr
	tst	r2, #34	@ 0x22
	movne	r0, #62	@ 0x3e
	moveq	r0, #46	@ 0x2e
	bx	lr
	tst	r2, #34	@ 0x22
	movne	r0, #63	@ 0x3f
	moveq	r0, #47	@ 0x2f
	bx	lr

/* ---- f_014028 @ 0x014028 (224 B) ---- */
	.section .t014028,"ax",%progbits
	.global _f014028
_f014028:
	push	{r4, r5, lr}
	mov	r1, #0
	ldr	r4, [r2, #8]
	mov	r3, r0
	mov	r0, r1
	cmp	r4, r0
	ble _a01405C
	add	r5, r2, r0
	ldrb	r5, [r5, #12]
	cmp	r5, #0
	addne	r0, r0, #1
	addne	r1, r1, #1
	bne _a01403C
	cmp	r1, #1
	bgt _a0140C4
	ldrb	r1, [r2, #12]
	ldrb	r2, [r2, #5]
	orrs	r0, r1, r2
	popeq	{r4, r5, pc}
	cmp	r1, #40	@ 0x28
	cmpne	r1, #88	@ 0x58
	mov	r0, #0
	beq _a0140CC
	cmp	r1, #41	@ 0x29
	beq _a0140E4
	cmp	r1, #42	@ 0x2a
	beq _a0140EC
	mov	r0, r3
	bl _a013F70
	cmp	r0, #0
	blt _a0140C4
	ldr	r1, [r3]
	cmp	r1, #31
	bcs _a0140C4
	add	r2, r1, r3
	add	r1, r1, #1
	str	r1, [r3]
	strb	r0, [r2, #4]
	ldr	r0, [r3]
	mov	r0, #0
	pop	{r4, r5, pc}
	ldr	r1, [r3]
	add	r1, r1, r3
	strb	r0, [r1, #4]
	str	r0, [r3]
	add	r0, r3, #4
	pop	{r4, r5, pc}
	str	r0, [r3]
	b _a0140C4
	ldr	r0, [r3]
	cmp	r0, #0
	subgt	r0, r0, #1
	ble _a0140C4
	b _a0140E4
	add	r0, r0, #4
	bx	lr

/* ---- f_014108 @ 0x014108 (8 B) ---- */
	.section .t014108,"ax",%progbits
	.global _f014108
_f014108:
	ldr	r1, [pc, #376]	@ 0x14288
	mov	r0, #1440	@ 0x5a0

/* ---- f_014110 @ 0x014110 (76 B) ---- */
	.section .t014110,"ax",%progbits
	.global _f014110
_f014110:
	push	{r4, lr}
	mov	r0, r1
	mov	r4, r0
	mov	r1, #1440	@ 0x5a0
	/* 14120: blx	0x5419c */
	.word 0xFA01001D
	mov	r0, r4
	bl _a05DD94
	ldr	r4, [pc, #344]	@ 0x1428c
	ldr	r1, [pc, #344]	@ 0x14290
	str	r0, [r4, #4]
	mov	r0, #0
	bl _a04F174
	cmp	r0, #0
	ble _a014154
	ldr	r1, [r4, #4]
	pop	{r4, lr}
	b _a050700
	pop	{r4, pc}
	bx	lr

/* ---- f_01415C @ 0x01415C (84 B) ---- */
	.section .t01415C,"ax",%progbits
	.global _f01415C
_f01415C:
	push	{r4, lr}
	ldr	r4, [pc, #292]	@ 0x1428c
	ldr	r0, [r4, #4]
	add	r0, r0, #4
	bl _a05E794
	mov	r1, #1
	mov	r2, #0
	strb	r1, [r0, #4]
	mov	r1, r0
	str	r2, [r0, #8]
	str	r2, [r0, #12]
	str	r2, [r0, #16]
	str	r2, [r0, #20]
	str	r2, [r0, #24]
	str	r2, [r0, #28]
	str	r2, [r0, #32]
	str	r2, [r0, #36]	@ 0x24
	ldr	r0, [r4, #4]
	pop	{r4, lr}
	add	r0, r0, #4
	b _a05EAA4

/* ---- f_0141B0 @ 0x0141B0 (80 B) ---- */
	.section .t0141B0,"ax",%progbits
	.global _f0141B0
_f0141B0:
	push	{r4, lr}
	ldr	r4, [pc, #208]	@ 0x1428c
	ldr	r0, [r4, #4]
	add	r0, r0, #4
	bl _a05E794
	mov	r2, #0
	mov	r1, r0
	strb	r2, [r0, #4]
	str	r2, [r0, #8]
	str	r2, [r0, #12]
	str	r2, [r0, #16]
	str	r2, [r0, #20]
	str	r2, [r0, #24]
	str	r2, [r0, #28]
	str	r2, [r0, #32]
	str	r2, [r0, #36]	@ 0x24
	ldr	r0, [r4, #4]
	pop	{r4, lr}
	add	r0, r0, #4
	b _a05EAA4

/* ---- f_014200 @ 0x014200 (72 B) ---- */
	.section .t014200,"ax",%progbits
	.global _f014200
_f014200:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, [pc, #124]	@ 0x1428c
	ldr	r0, [r5, #4]
	add	r0, r0, #4
	bl _a05E794
	mov	r1, #2
	strb	r1, [r0, #4]
	add	r0, r0, #8
	ldm	r4!, {r1, r2, r3, ip}
	stmia	r0!, {r1, r2, r3, ip}
	ldm	r4, {r1, r2, r3, ip}
	stm	r0, {r1, r2, r3, ip}
	sub	r1, r0, #24
	ldr	r0, [r5, #4]
	pop	{r4, r5, r6, lr}
	add	r0, r0, #4
	b _a05EAA4

/* ---- f_014248 @ 0x014248 (24 B) ---- */
	.section .t014248,"ax",%progbits
	.global _f014248
_f014248:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #52]	@ 0x1428c
	ldr	r0, [r0, #4]
	add	r0, r0, #4
	b _a05E7A8

/* ---- f_014260 @ 0x014260 (16 B) ---- */
	.section .t014260,"ax",%progbits
	.global _f014260
_f014260:
	ldr	r0, [pc, #36]	@ 0x1428c
	ldr	r0, [r0, #4]
	add	r0, r0, #4
	b _a05E7A0

/* ---- f_014270 @ 0x014270 (36 B) ---- */
	.section .t014270,"ax",%progbits
	.global _f014270
_f014270:
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #12]	@ 0x1428c
	ldr	r0, [r0, #4]
	add	r0, r0, #4
	b _a05E7DC
	addscs	r4, r4, r0, asr #24
	umullcs	r0, r0, r8, r2	@ <UNPREDICTABLE>
	andscs	r4, r6, r0, asr #5

/* ---- f_014294 @ 0x014294 (12 B) ---- */
	.section .t014294,"ax",%progbits
	.global _f014294
_f014294:
	ldr	r1, [pc, #104]	@ 0x14304
	str	r0, [r1, #4]
	bx	lr

/* ---- f_0142A0 @ 0x0142A0 (12 B) ---- */
	.section .t0142A0,"ax",%progbits
	.global _f0142A0
_f0142A0:
	ldr	r0, [pc, #92]	@ 0x14304
	ldr	r0, [r0, #4]
	bx	lr

/* ---- f_0142AC @ 0x0142AC (12 B) ---- */
	.section .t0142AC,"ax",%progbits
	.global _f0142AC
_f0142AC:
	str	r1, [r0]
	str	r2, [r0, #4]
	bx	lr

/* ---- f_0142B8 @ 0x0142B8 (80 B) ---- */
	.section .t0142B8,"ax",%progbits
	.global _f0142B8
_f0142B8:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	ldr	r1, [r0, #4]
	mov	r6, r3
	ldr	r4, [r0]
	sub	r0, r1, r4
	/* 142D0: blx	0x63aae */
	.word 0xFB013DF5
	mov	r2, r5
	mov	r3, r6
	/* 142DC: blx	0x63b04 */
	.word 0xFA013E08
	mov	r5, r0
	mov	r6, r1
	mov	r0, r4
	/* 142EC: blx	0x63aae */
	.word 0xFB013DEE
	mov	r2, r5
	mov	r3, r6
	/* 142F8: blx	0x635ec */
	.word 0xFA013CBB
	pop	{r4, r5, r6, lr}
	b _a0639EC
	addcs	r0, r0, r0, lsr #5

/* ---- f_014308 @ 0x014308 (36 B) ---- */
	.section .t014308,"ax",%progbits
	.global _f014308
_f014308:
	sub	sp, sp, #4
	mov	r0, #20
	str	r0, [sp]
	subs	r1, r0, #1
	movcs	r0, r1
	str	r1, [sp]
	bcs _a014314
	add	sp, sp, #4
	bx	lr

/* ---- f_01432C @ 0x01432C (88 B) ---- */
	.section .t01432C,"ax",%progbits
	.global _f01432C
_f01432C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r7, #131072	@ 0x20000
	ldr	r6, [pc, #1720]	@ 0x149f4
	mov	r5, r0
	ldr	r8, [pc, #1708]	@ 0x149f0
	mov	r4, #0
	mov	r9, #65536	@ 0x10000
	sub	sl, r7, r6, asr #25
	str	r7, [r6, #260]	@ 0x104
	tst	r5, #1
	strne	r8, [r6, #260]	@ 0x104
	streq	r9, [r6, #260]	@ 0x104
	mov	r0, #1
	bl _a014308
	str	sl, [r6, #260]	@ 0x104
	lsr	r5, r5, #1
	mov	r0, #1
	bl _a014308
	add	r4, r4, #1
	cmp	r4, #8
	blt _a01434C
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_014384 @ 0x014384 (36 B) ---- */
	.section .t014384,"ax",%progbits
	.global _f014384
_f014384:
	push	{r4, r5, r6, lr}
	subs	r5, r1, #1
	mov	r4, r0
	bcc _a0143A4
	ldrb	r0, [r4], #1
	bl _a01432C
	subs	r5, r5, #1
	bcs _a014394
	pop	{r4, r5, r6, pc}

/* ---- f_0143A8 @ 0x0143A8 (96 B) ---- */
	.section .t0143A8,"ax",%progbits
	.global _f0143A8
_f0143A8:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r4, #0
	bl _a001F28
	ldr	r9, [pc, #1596]	@ 0x149f8
	mov	r6, #131072	@ 0x20000
	mov	r5, #0
	orr	r7, r6, r6, asr #16
	bic	r8, r9, r6, asr #8
	lsr	r4, r4, #1
	str	r6, [r8, #260]	@ 0x104
	mov	r0, #1
	bl _a014308
	ldrh	r0, [r9, #4]
	str	r7, [r8, #260]	@ 0x104
	tst	r0, #1
	orrne	r4, r4, #128	@ 0x80
	mov	r0, #1
	bl _a014308
	add	r5, r5, #1
	cmp	r5, #8
	blt _a0143C8
	bl _a001F1C
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_014408 @ 0x014408 (36 B) ---- */
	.section .t014408,"ax",%progbits
	.global _f014408
_f014408:
	push	{r4, r5, r6, lr}
	subs	r5, r1, #1
	mov	r4, r0
	bcc _a014428
	bl _a0143A8
	strb	r0, [r4], #1
	subs	r5, r5, #1
	bcs _a014418
	pop	{r4, r5, r6, pc}

/* ---- f_01442C @ 0x01442C (100 B) ---- */
	.section .t01442C,"ax",%progbits
	.global _f01442C
_f01442C:
	push	{r4, r5, r6, lr}
	orr	r5, r0, #134	@ 0x86
	ldr	r4, [pc, #1472]	@ 0x149fc
	mvn	r1, #0
	ldr	r0, [r4]
	bl _a050B18
	ldr	r6, [pc, #1448]	@ 0x149f4
	ldr	r1, [pc, #1456]	@ 0x14a00
	str	r1, [r6, #260]	@ 0x104
	mov	r0, #1
	bl _a014308
	mov	r0, r5
	bl _a01432C
	bl _a0143A8
	mov	r5, r0
	mov	r0, #1
	bl _a014308
	mov	r1, #262144	@ 0x40000
	str	r1, [r6, #260]	@ 0x104
	ldr	r0, [r4]
	bl _a051CD0
	mov	r0, #1
	bl _a014308
	mov	r0, r5
	pop	{r4, r5, r6, pc}

/* ---- f_014490 @ 0x014490 (92 B) ---- */
	.section .t014490,"ax",%progbits
	.global _f014490
_f014490:
	push	{r3, r4, r5, lr}
	orr	r0, r0, #6
	ldr	r4, [pc, #1372]	@ 0x149fc
	strb	r0, [sp]
	strb	r1, [sp, #1]
	mvn	r1, #0
	ldr	r0, [r4]
	bl _a050B18
	ldr	r5, [pc, #1340]	@ 0x149f4
	ldr	r0, [pc, #1348]	@ 0x14a00
	str	r0, [r5, #260]	@ 0x104
	mov	r0, #1
	bl _a014308
	mov	r1, #2
	mov	r0, sp
	bl _a014384
	mov	r0, #1
	bl _a014308
	mov	r0, #262144	@ 0x40000
	str	r0, [r5, #260]	@ 0x104
	ldr	r0, [r4]
	bl _a051CD0
	pop	{r3, r4, r5, pc}

/* ---- f_0144EC @ 0x0144EC (24 B) ---- */
	.section .t0144EC,"ax",%progbits
	.global _f0144EC
_f0144EC:
	ldr	r0, [pc, #1280]	@ 0x149f4
	ldr	r1, [pc, #1292]	@ 0x14a04
	str	r1, [r0, #260]	@ 0x104
	mov	r1, #262144	@ 0x40000
	str	r1, [r0, #260]	@ 0x104
	bx	lr

/* ---- f_014504 @ 0x014504 (96 B) ---- */
	.section .t014504,"ax",%progbits
	.global _f014504
_f014504:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r4, [pc, #1256]	@ 0x149fc
	mov	r5, #38	@ 0x26
	mvn	r1, #0
	ldr	r0, [r4]
	bl _a050B18
	ldr	r6, [pc, #1228]	@ 0x149f4
	ldr	r1, [pc, #1236]	@ 0x14a00
	str	r1, [r6, #260]	@ 0x104
	mov	r0, #1
	bl _a014308
	mov	r0, r5
	bl _a01432C
	mov	r1, #7
	mov	r0, r7
	bl _a014384
	mov	r0, #1
	bl _a014308
	mov	r0, #262144	@ 0x40000
	str	r0, [r6, #260]	@ 0x104
	ldr	r0, [r4]
	pop	{r4, r5, r6, r7, r8, lr}
	b _a051CD0

/* ---- f_014564 @ 0x014564 (96 B) ---- */
	.section .t014564,"ax",%progbits
	.global _f014564
_f014564:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r4, [pc, #1160]	@ 0x149fc
	mov	r6, #102	@ 0x66
	mvn	r1, #0
	ldr	r0, [r4]
	bl _a050B18
	ldr	r7, [pc, #1132]	@ 0x149f4
	ldr	r0, [pc, #1140]	@ 0x14a00
	str	r0, [r7, #260]	@ 0x104
	mov	r0, #1
	bl _a014308
	mov	r0, r6
	bl _a01432C
	mov	r1, #3
	add	r0, r5, #4
	bl _a014384
	mov	r0, #1
	bl _a014308
	mov	r0, #262144	@ 0x40000
	str	r0, [r7, #260]	@ 0x104
	ldr	r0, [r4]
	pop	{r4, r5, r6, r7, r8, lr}
	b _a051CD0

/* ---- f_0145C4 @ 0x0145C4 (108 B) ---- */
	.section .t0145C4,"ax",%progbits
	.global _f0145C4
_f0145C4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r5, [pc, #1064]	@ 0x149fc
	mov	r6, #166	@ 0xa6
	mvn	r1, #0
	ldr	r0, [r5]
	bl _a050B18
	ldr	r7, [pc, #1036]	@ 0x149f4
	ldr	r0, [pc, #1044]	@ 0x14a00
	str	r0, [r7, #260]	@ 0x104
	mov	r0, #1
	bl _a014308
	mov	r0, r6
	bl _a01432C
	mov	r1, #7
	mov	r0, r4
	bl _a014408
	mov	r0, #1
	bl _a014308
	mov	r0, #262144	@ 0x40000
	str	r0, [r7, #260]	@ 0x104
	ldr	r0, [r5]
	bl _a051CD0
	ldrb	r0, [r4, #4]
	bic	r0, r0, #64	@ 0x40
	strb	r0, [r4, #4]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_014630 @ 0x014630 (108 B) ---- */
	.section .t014630,"ax",%progbits
	.global _f014630
_f014630:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r5, [pc, #956]	@ 0x149fc
	mov	r6, #230	@ 0xe6
	mvn	r1, #0
	ldr	r0, [r5]
	bl _a050B18
	ldr	r7, [pc, #928]	@ 0x149f4
	ldr	r0, [pc, #936]	@ 0x14a00
	str	r0, [r7, #260]	@ 0x104
	mov	r0, #1
	bl _a014308
	mov	r0, r6
	bl _a01432C
	mov	r1, #2
	add	r0, r4, #4
	bl _a014408
	mov	r0, #1
	bl _a014308
	mov	r0, #262144	@ 0x40000
	str	r0, [r7, #260]	@ 0x104
	ldr	r0, [r5]
	bl _a051CD0
	ldrb	r0, [r4, #4]
	bic	r0, r0, #64	@ 0x40
	strb	r0, [r4, #4]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_01469C @ 0x01469C (80 B) ---- */
	.section .t01469C,"ax",%progbits
	.global _f01469C
_f01469C:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #8
	mov	r0, sp
	bl _a014630
	ldrb	r1, [sp, #4]
	lsr	r2, r1, #4
	and	r1, r1, #15
	add	r0, r2, r2, lsl #2
	add	r2, r1, r0, lsl #1
	ldrb	r1, [sp, #5]
	lsr	r3, r1, #4
	and	r1, r1, #15
	add	r0, r3, r3, lsl #2
	add	r0, r1, r0, lsl #1
	rsb	r1, r2, r2, lsl #4
	add	r0, r0, r1, lsl #2
	strh	r0, [r4]
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_0146EC @ 0x0146EC (60 B) ---- */
	.section .t0146EC,"ax",%progbits
	.global _f0146EC
_f0146EC:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	sub	sp, sp, #8
	mov	r6, r2
	mov	r5, r1
	mov	r0, sp
	bl _a0145C4
	ldrb	r3, [sp]
	strb	r3, [r4]
	ldrb	r0, [sp, #1]
	strb	r0, [r5]
	ldrb	r0, [sp, #2]
	strb	r0, [r6]
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}

/* ---- f_014728 @ 0x014728 (56 B) ---- */
	.section .t014728,"ax",%progbits
	.global _f014728
_f014728:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	sub	sp, sp, #8
	mov	r6, r2
	mov	r5, r1
	mov	r0, sp
	bl _a014630
	strb	r4, [sp]
	mov	r0, sp
	strb	r5, [sp, #1]
	strb	r6, [sp, #2]
	bl _a014504
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}

/* ---- f_014760 @ 0x014760 (60 B) ---- */
	.section .t014760,"ax",%progbits
	.global _f014760
_f014760:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	sub	sp, sp, #8
	mov	r6, r2
	mov	r5, r1
	mov	r0, sp
	bl _a0145C4
	ldrb	r3, [sp, #4]
	strb	r3, [r4]
	ldrb	r0, [sp, #5]
	strb	r0, [r5]
	ldrb	r0, [sp, #6]
	strb	r0, [r6]
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}

/* ---- f_01479C @ 0x01479C (48 B) ---- */
	.section .t01479C,"ax",%progbits
	.global _f01479C
_f01479C:
	push	{lr}		@ (str lr, [sp, #-4]!)
	mov	r3, #0
	sub	sp, sp, #12
	str	r3, [sp, #4]
	strb	r0, [sp, #4]
	mov	r0, sp
	strb	r1, [sp, #5]
	strb	r2, [sp, #6]
	str	r3, [sp]
	bl _a014564
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)

/* ---- f_0147CC @ 0x0147CC (80 B) ---- */
	.section .t0147CC,"ax",%progbits
	.global _f0147CC
_f0147CC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #8
	mov	r8, r3
	mov	r6, r2
	mov	r7, r1
	ldr	r4, [sp, #32]
	mov	r0, sp
	bl _a014630
	strb	r8, [sp, #4]
	mov	r0, #0
	strb	r5, [sp]
	strb	r4, [sp, #5]
	strb	r7, [sp, #1]
	strb	r0, [sp, #6]
	mov	r0, sp
	strb	r6, [sp, #2]
	bl _a014504
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_01481C @ 0x01481C (92 B) ---- */
	.section .t01481C,"ax",%progbits
	.global _f01481C
_f01481C:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	sub	sp, sp, #12
	mov	r9, r3
	mov	r8, r2
	mov	r7, r1
	ldrd	r4, [sp, #40]	@ 0x28
	mov	r0, sp
	bl _a0145C4
	ldrb	ip, [sp]
	strb	ip, [r6]
	ldrb	r0, [sp, #1]
	strb	r0, [r7]
	ldrb	r0, [sp, #2]
	strb	r0, [r8]
	ldrb	r0, [sp, #4]
	strb	r0, [r9]
	ldrb	r0, [sp, #5]
	strb	r0, [r4]
	ldrb	r0, [sp, #6]
	strb	r0, [r5]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}

/* ---- f_014878 @ 0x014878 (196 B) ---- */
	.section .t014878,"ax",%progbits
	.global _f014878
_f014878:
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #8
	mov	r0, sp
	bl _a0145C4
	ldrb	r0, [sp, #6]
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r0, r1, r0, lsl #1
	str	r0, [r4]
	ldrb	r0, [sp, #5]
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r0, r1, r0, lsl #1
	str	r0, [r4, #4]
	ldrb	r0, [sp, #4]
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r0, r1, r0, lsl #1
	str	r0, [r4, #8]
	ldrb	r0, [sp, #2]
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r0, r1, r0, lsl #1
	str	r0, [r4, #12]
	ldrb	r0, [sp, #1]
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r0, r1, r0, lsl #1
	sub	r0, r0, #1
	str	r0, [r4, #16]
	ldrb	r0, [sp]
	and	r1, r0, #15
	lsr	r0, r0, #4
	add	r0, r0, r0, lsl #2
	add	r0, r1, r0, lsl #1
	add	r0, r0, #100	@ 0x64
	str	r0, [r4, #20]
	mov	r0, #0
	str	r0, [r4, #24]
	str	r0, [r4, #28]
	str	r0, [r4, #32]
	add	sp, sp, #8
	pop	{r4, pc}

/* ---- f_01493C @ 0x01493C (60 B) ---- */
	.section .t01493C,"ax",%progbits
	.global _f01493C
_f01493C:
	push	{r4, lr}
	mov	r4, r0
	mov	r0, #0
	bl _a01442C
	strb	r0, [r4]
	mov	r0, #64	@ 0x40
	bl _a01442C
	strb	r0, [r4, #1]
	mov	r0, #16
	bl _a01442C
	strb	r0, [r4, #2]
	mov	r0, #80	@ 0x50
	bl _a01442C
	strb	r0, [r4, #3]
	pop	{r4, pc}

/* ---- f_014978 @ 0x014978 (32 B) ---- */
	.section .t014978,"ax",%progbits
	.global _f014978
_f014978:
	push	{r4, lr}
	mov	r1, #1
	mov	r0, #64	@ 0x40
	bl _a014490
	pop	{r4, lr}
	mov	r1, #1
	mov	r0, #16
	b _a014490

/* ---- f_014998 @ 0x014998 (124 B) ---- */
	.section .t014998,"ax",%progbits
	.global _f014998
_f014998:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #12
	bl _a0144EC
	mov	r1, #2
	mov	r0, #0
	bl _a014490
	mov	r1, #0
	mov	r0, #64	@ 0x40
	bl _a014490
	ldr	r2, [pc, #68]	@ 0x14a08
	ldr	r0, [r2]
	ldr	r1, [r2, #4]
	ldr	r2, [r2, #8]
	strd	r0, [sp]
	mov	r1, sp
	mov	r0, #0
	str	r2, [sp, #8]
	bl _a04EDA4
	ldr	r1, [pc, #20]	@ 0x149fc
	str	r0, [r1]
	add	sp, sp, #12
	pop	{pc}		@ (ldr pc, [sp], #4)
	andeq	r0, r1, r1
	/* 149F4: ldc2l	0, cr3, [lr] */
	.word 0xFCFE3000
	/* 149F8: ldc2l	2, cr3, [lr] */
	.word 0xFCFE3200
	addcs	r0, r0, r8, lsr #5
	andeq	r0, r4, r4
	andeq	r0, r2, r2
	/* 14A08: @ <UNDEFINED> instruction: 0x201642f8 */
	.word 0x201642F8
	/* 14A0C: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_014A14 @ 0x014A14 (100 B) ---- */
	.section .t014A14,"ax",%progbits
	.global _f014A14
_f014A14:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	/* 14A1C: mrc	15, 0, r0, cr9, cr13, {0} */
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
	b _a014A14
	ldr	r0, [pc, #204]	@ 0x14b1c
	b _a0619BC
	ldr	r0, [pc, #196]	@ 0x14b1c
	b _a061AE4
	ldr	r0, [pc, #192]	@ 0x14b20
	b _a0619BC
	ldr	r0, [pc, #184]	@ 0x14b20
	b _a061AE4
	ldr	r0, [pc, #180]	@ 0x14b24
	b _a0619BC
	ldr	r0, [pc, #172]	@ 0x14b24
	b _a061AE4

/* ---- f_014A78 @ 0x014A78 (36 B) ---- */
	.section .t014A78,"ax",%progbits
	.global _f014A78
_f014A78:
	push	{r3, lr}
	ldr	r3, [pc, #164]	@ 0x14b28
	str	r0, [sp]
	ldr	r1, [pc, #160]	@ 0x14b2c
	ldr	r0, [pc, #148]	@ 0x14b24
	add	r2, r3, #20
	bl _a061BFC
	ldr	r0, [pc, #136]	@ 0x14b24
	pop	{r3, pc}

/* ---- f_014A9C @ 0x014A9C (36 B) ---- */
	.section .t014A9C,"ax",%progbits
	.global _f014A9C
_f014A9C:
	push	{r3, lr}
	ldr	r3, [pc, #136]	@ 0x14b30
	str	r0, [sp]
	ldr	r1, [pc, #132]	@ 0x14b34
	ldr	r0, [pc, #108]	@ 0x14b20
	add	r2, r3, #20
	bl _a061BFC
	ldr	r0, [pc, #96]	@ 0x14b20
	pop	{r3, pc}

/* ---- f_014AC0 @ 0x014AC0 (36 B) ---- */
	.section .t014AC0,"ax",%progbits
	.global _f014AC0
_f014AC0:
	push	{r3, lr}
	ldr	r3, [pc, #108]	@ 0x14b38
	str	r0, [sp]
	ldr	r1, [pc, #104]	@ 0x14b3c
	ldr	r0, [pc, #68]	@ 0x14b1c
	add	r2, r3, #20
	bl _a061BFC
	ldr	r0, [pc, #56]	@ 0x14b1c
	pop	{r3, pc}

/* ---- f_014AE4 @ 0x014AE4 (12 B) ---- */
	.section .t014AE4,"ax",%progbits
	.global _f014AE4
_f014AE4:
	ldr	r0, [pc, #56]	@ 0x14b24
	ldr	r0, [r0, #2076]	@ 0x81c
	bx	lr

/* ---- f_014AF0 @ 0x014AF0 (16 B) ---- */
	.section .t014AF0,"ax",%progbits
	.global _f014AF0
_f014AF0:
	ldr	r0, [pc, #40]	@ 0x14b20
	ldr	r0, [r0, #2076]	@ 0x81c
	bx	lr
	ldr	r0, [pc, #24]	@ 0x14b1c

/* ---- f_014B00 @ 0x014B00 (64 B) ---- */
	.section .t014B00,"ax",%progbits
	.global _f014B00
_f014B00:
	push	{r4, lr}
	bl _a062084
	ldr	r0, [pc, #16]	@ 0x14b20
	bl _a062084
	pop	{r4, lr}
	ldr	r0, [pc, #8]	@ 0x14b24
	b _a062084
	addscs	r5, r4, r0, ror #3
	addscs	r5, r4, r0, lsr sl
	addscs	r6, r4, r0, lsl #5
	andscs	r4, r6, r4, asr r3
	stmda	r0, {fp, ip, pc}
	andscs	r4, r6, ip, lsr #6
	stmda	r0, {ip, pc}
	andscs	r4, r6, r4, lsl #6
	stmda	r0, {fp, pc}

/* ---- f_014B40 @ 0x014B40 (100 B) ---- */
	.section .t014B40,"ax",%progbits
	.global _f014B40
_f014B40:
	push	{r4, r5, r6}
	cmp	r2, #0
	ldr	ip, [pc, #328]	@ 0x14c98
	mov	r3, #0
	ldrgt	r4, [pc, #324]	@ 0x14c9c
	ble _a014B8C
	umull	r6, r5, ip, r0
	mvn	r6, #42	@ 0x2a
	lsr	r5, r5, #3
	mla	r0, r5, r6, r0
	ldrb	r5, [r1, r3]
	ldrb	r6, [r4, r0]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	sub	r5, r5, r6
	strb	r5, [r1, r3]
	add	r3, r3, #1
	cmp	r2, r3
	bgt _a014B58
	umull	r2, r1, ip, r0
	mvn	r2, #42	@ 0x2a
	pop	{r4, r5, r6}
	lsr	r1, r1, #3
	mla	r0, r1, r2, r0
	bx	lr

/* ---- f_014BA4 @ 0x014BA4 (100 B) ---- */
	.section .t014BA4,"ax",%progbits
	.global _f014BA4
_f014BA4:
	push	{r4, r5, r6}
	cmp	r2, #0
	ldr	ip, [pc, #228]	@ 0x14c98
	mov	r3, #0
	ldrgt	r4, [pc, #224]	@ 0x14c9c
	ble _a014BF0
	umull	r6, r5, ip, r0
	mvn	r6, #42	@ 0x2a
	lsr	r5, r5, #3
	mla	r0, r5, r6, r0
	ldrb	r5, [r1, r3]
	ldrb	r6, [r4, r0]
	add	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	add	r5, r5, r6
	strb	r5, [r1, r3]
	add	r3, r3, #1
	cmp	r2, r3
	bgt _a014BBC
	umull	r2, r1, ip, r0
	mvn	r2, #42	@ 0x2a
	pop	{r4, r5, r6}
	lsr	r1, r1, #3
	mla	r0, r1, r2, r0
	bx	lr

/* ---- f_014C08 @ 0x014C08 (32 B) ---- */
	.section .t014C08,"ax",%progbits
	.global _f014C08
_f014C08:
	str	r1, [r0]
	mov	r1, #0
	str	r1, [r0, #8]
	str	r3, [r0, #12]
	str	r1, [r0, #16]
	str	r2, [r0, #4]
	strb	r1, [r0, #20]
	bx	lr

/* ---- f_014C28 @ 0x014C28 (124 B) ---- */
	.section .t014C28,"ax",%progbits
	.global _f014C28
_f014C28:
	push	{r4, r5, lr}
	mov	r5, r0
	add	r0, pc, #104	@ 0x68
	sub	sp, sp, #260	@ 0x104
	mvn	r4, #0
	ldr	r0, [r0]
	str	r0, [sp, #256]	@ 0x100
	bl _a000A34
	mov	r3, r5
	mov	r2, #256	@ 0x100
	mov	r1, #1
	mov	r0, sp
	bl _a041C9C
	cmp	r0, #0
	beq _a014C7C
	mov	r1, r0
	mov	r2, sp
	mov	r0, r4
	bl _a000A7C
	mov	r4, r0
	b _a014C48
	add	r2, sp, #256	@ 0x100
	mov	r1, #4
	mov	r0, r4
	bl _a000A7C
	mvn	r0, r0
	add	sp, sp, #260	@ 0x104
	pop	{r4, r5, pc}
	svccs	0x00a0be83
	subcs	sp, r2, r0, lsr #8
	orrsne	lr, lr, #42496	@ 0xa600

/* ---- f_014CA4 @ 0x014CA4 (16 B) ---- */
	.section .t014CA4,"ax",%progbits
	.global _f014CA4
_f014CA4:
	ldr	r1, [r0, #16]
	cmp	r1, #1
	mvnlt	r0, #0
	bxlt	lr

/* ---- f_014CB4 @ 0x014CB4 (76 B) ---- */
	.section .t014CB4,"ax",%progbits
	.global _f014CB4
_f014CB4:
	push	{r3, r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	cmp	r1, r0
	mvnle	r0, #0
	ble _a014CFC
	ldr	r1, [r4, #4]
	mov	r2, #1
	ldrb	r0, [r1, r0]
	mov	r1, sp
	strb	r0, [sp]
	ldrb	r0, [r4, #20]
	bl _a014B40
	strb	r0, [r4, #20]
	ldr	r0, [r4, #8]
	add	r0, r0, #1
	str	r0, [r4, #8]
	ldrb	r0, [sp]
	pop	{r3, r4, pc}

/* ---- f_014D00 @ 0x014D00 (192 B) ---- */
	.section .t014D00,"ax",%progbits
	.global _f014D00
_f014D00:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r7, r0
	ldr	r0, [r2, #12]
	mov	r4, r2
	mov	r6, r1
	cmp	r0, #0
	beq _a014D70
	cmp	r6, #1
	blt _a014DB0
	mov	r5, #0
	sub	r8, r6, #1
	mov	r9, r5
	cmp	r8, #0
	ble _a014D60
	mov	r0, r4
	bl _a014CA4
	cmn	r0, #1
	beq _a014D80
	cmp	r0, #10
	strb	r0, [r7, r5]
	add	r5, r5, #1
	beq _a014D60
	cmp	r5, r8
	blt _a014D38
	cmp	r5, #0
	strb	r9, [r7, r5]
	bne _a014DB8
	b _a014DA8
	ldr	r2, [r2]
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a0415D4
	ldr	r0, [r4, #4]
	mov	r1, #1
	ldr	r2, [r4, #12]
	ldr	r3, [r4]
	bl _a041C9C
	cmp	r0, #0
	beq _a014D60
	str	r0, [r4, #16]
	str	r9, [r4, #8]
	b _a014D58
	cmp	r6, #1
	ble _a014DB8
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_014DC0 @ 0x014DC0 (72 B) ---- */
	.section .t014DC0,"ax",%progbits
	.global _f014DC0
_f014DC0:
	push	{r4, r5, r6, lr}
	mov	r4, r3
	ldr	r3, [r3]
	mov	r5, r0
	bl _a041C9C
	movs	r6, r0
	beq _a014E04
	ldr	r0, [r4, #12]
	cmp	r0, #0
	moveq	r0, r6
	beq _a014E04
	ldrb	r0, [r4, #20]
	mov	r2, r6
	mov	r1, r5
	bl _a014B40
	strb	r0, [r4, #20]
	mov	r0, r6
	pop	{r4, r5, r6, pc}

/* ---- f_014E08 @ 0x014E08 (92 B) ---- */
	.section .t014E08,"ax",%progbits
	.global _f014E08
_f014E08:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r0, [r3, #12]
	mov	r4, r3
	mov	r5, r2
	mov	r6, r1
	cmp	r0, #0
	beq _a014E54
	mov	r1, r7
	mul	r2, r6, r5
	ldrb	r0, [r4, #20]
	bl _a014BA4
	strb	r0, [r4, #20]
	mov	r2, r5
	ldr	r3, [r4]
	mov	r1, r6
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, lr}
	b _a0428C0
	ldr	r3, [r3]
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, lr}
	b _a0428C0

/* ---- f_014E64 @ 0x014E64 (340 B) ---- */
	.section .t014E64,"ax",%progbits
	.global _f014E64
_f014E64:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	sub	sp, sp, #264	@ 0x108
	mov	r6, r0
	mov	r4, #0
	str	sp, [sp, #256]	@ 0x100
	mov	r3, r6
	mov	r2, #64	@ 0x40
	mov	r1, #1
	mov	r0, sp
	bl _a041C9C
	cmp	r0, #0
	beq _a014FA8
	cmp	r5, #0
	beq _a014EB8
	cmp	r4, #3
	bne _a014EB8
	mov	r2, #64	@ 0x40
	mov	r1, sp
	mov	r0, r5
	bl _a05405C
	add	r4, r4, #1
	cmp	r4, #9
	blt _a014E7C
	mov	r0, #0
	strb	r0, [sp, #64]	@ 0x40
	mov	r0, sp
	/* 14ED0: blx	0x53ffe */
	.word 0xFB00FC49
	cmp	r0, #64	@ 0x40
	bne _a014FA8
	mov	r0, r6
	bl _a014C28
	mov	r5, r0
	mov	r2, #0
	mov	r1, r2
	mov	r0, r6
	bl _a042994
	mov	r4, #0
	mov	r3, r6
	mov	r2, #64	@ 0x40
	mov	r1, #1
	mov	r0, sp
	bl _a041C9C
	cmp	r0, #0
	beq _a014FA8
	add	r4, r4, #1
	cmp	r4, #8
	blt _a014EFC
	mov	r2, r6
	mov	r1, #256	@ 0x100
	mov	r0, sp
	bl _a0415D4
	cmp	r0, #0
	beq _a014FA8
	ldr	r0, [sp, #256]	@ 0x100
	add	r2, sp, #256	@ 0x100
	add	r1, pc, #104	@ 0x68
	bl _a04D564
	cmp	r0, #0
	beq _a014FA8
	ldr	r0, [sp, #256]	@ 0x100
	add	r2, sp, #256	@ 0x100
	add	r1, pc, #80	@ 0x50
	bl _a04D564
	cmp	r0, #0
	beq _a014FA8
	ldr	r0, [sp, #256]	@ 0x100
	add	r2, sp, #256	@ 0x100
	add	r1, pc, #56	@ 0x38
	bl _a04D564
	movs	r4, r0
	beq _a014FA8
	add	r2, sp, #260	@ 0x104
	mov	r1, #8
	bl _a012830
	ldr	r1, [sp, #260]	@ 0x104
	cmp	r1, r4
	beq _a014FA8
	cmp	r0, r5
	moveq	r0, #0
	beq _a014FAC
	mov	r0, #1
	add	sp, sp, #264	@ 0x108
	pop	{r4, r5, r6, pc}
	andeq	r0, r0, r0, lsr #32

/* ---- f_014FB8 @ 0x014FB8 (164 B) ---- */
	.section .t014FB8,"ax",%progbits
	.global _f014FB8
_f014FB8:
	push	{r4, lr}
	mov	r1, #1
	mov	r0, #0
	bl _a04DAC8
	bl _a001CB8
	mov	r0, #0
	bl _a001BB8
	mov	r0, #0
	bl _a001DC4
	mov	r0, #1
	bl _a001CD0
	mov	r0, #1
	bl _a001CE8
	mov	r0, #5
	bl _a04F7C0
	mov	r0, #0
	bl _a001CD0
	mov	r0, #150	@ 0x96
	bl _a04F7C0
	mov	r0, #0
	bl _a001CE8
	mov	r0, #1
	bl _a0004D0
	mov	r0, #4
	bl _a04F7C0
	mov	r0, #0
	bl _a001C18
	mov	r0, #1
	bl _a001C00
	mov	r0, #1
	bl _a04F7C0
	mov	r0, #1
	bl _a001C30
	mov	r0, #0
	bl _a001C00
	mov	r0, #14
	bl _a04F7C0
	mov	r0, #1
	bl _a001C60
	pop	{r4, lr}
	b _a000268

/* ---- f_01505C @ 0x01505C (80 B) ---- */
	.section .t01505C,"ax",%progbits
	.global _f01505C
_f01505C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r6, [pc, #200]	@ 0x15134
	mov	r5, r1
	ldr	r0, [r6]
	add	r0, r0, #32
	bl _a057C6C
	mov	r4, r0
	mov	r0, #170	@ 0xaa
	mov	r2, r5
	mov	r1, r7
	strh	r0, [r4, #4]
	add	r0, r4, #8
	strh	r5, [r4, #6]
	bl _a05405C
	ldr	r0, [r6]
	mov	r1, r4
	pop	{r4, r5, r6, r7, r8, lr}
	add	r0, r0, #32
	b _a057D44

/* ---- f_0150AC @ 0x0150AC (84 B) ---- */
	.section .t0150AC,"ax",%progbits
	.global _f0150AC
_f0150AC:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r6, [pc, #120]	@ 0x15134
	cmp	r1, #0
	mov	r4, #1
	movne	r4, #129	@ 0x81
	ldr	r0, [r6]
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	r2, [r1, #8]
	blx	r2
	str	r4, [sp]
	mov	r3, #0
	ldr	r0, [r6]
	mov	r2, #8
	ldr	r0, [r0]
	ldr	r1, [r0]
	ldr	ip, [r1, #4]
	mov	r1, r5
	blx	ip
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_015100 @ 0x015100 (8 B) ---- */
	.section .t015100,"ax",%progbits
	.global _f015100
_f015100:
	ldr	r1, [pc, #48]	@ 0x15138
	movw	r0, #1180	@ 0x49c

/* ---- f_015108 @ 0x015108 (52 B) ---- */
	.section .t015108,"ax",%progbits
	.global _f015108
_f015108:
	push	{r4, lr}
	mov	r0, r1
	mov	r4, r0
	movw	r1, #1180	@ 0x49c
	/* 15118: blx	0x5419c */
	.word 0xFA00FC1F
	mov	r0, r4
	bl _a056288
	ldr	r1, [pc, #8]	@ 0x15134
	str	r0, [r1]
	pop	{r4, lr}
	b _a0561C4
	subcs	r0, r5, r0, lsr r0
	subcs	lr, r5, r0, lsl #9

/* ---- f_01513C @ 0x01513C (84 B) ---- */
	.section .t01513C,"ax",%progbits
	.global _f01513C
_f01513C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	ldr	r6, [pc, #340]	@ 0x152a0
	movw	r7, #2360	@ 0x938
	mov	r5, r1
	ldr	r0, [r6, #4]
	add	r0, r0, r7
	bl _a057E4C
	mov	r4, r0
	mov	r0, #170	@ 0xaa
	mov	r2, r5
	mov	r1, r8
	strh	r0, [r4, #4]
	add	r0, r4, #8
	strh	r5, [r4, #6]
	bl _a05405C
	ldr	r0, [r6, #4]
	mov	r1, r4
	add	r0, r0, r7
	pop	{r4, r5, r6, r7, r8, lr}
	b _a057F34

/* ---- f_015190 @ 0x015190 (112 B) ---- */
	.section .t015190,"ax",%progbits
	.global _f015190
_f015190:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r5, [pc, #256]	@ 0x152a0
	mov	r0, #100	@ 0x64
	mul	r4, r7, r0
	ldrb	r0, [r5]
	cmp	r0, #0
	ldreq	r6, [pc, #240]	@ 0x152a4
	bne _a0151F8
	cmp	r7, #0
	beq _a0151C4
	subs	r4, r4, #1
	beq _a0151DC
	mov	r0, #1
	bl _a04F7C0
	ldrb	r0, [r6]
	tst	r0, #1
	bne _a0151F8
	b _a0151EC
	mov	r0, #1
	strb	r0, [r5, #1]
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	ldrb	r0, [r5]
	cmp	r0, #0
	beq _a0151B4
	mov	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_015200 @ 0x015200 (120 B) ---- */
	.section .t015200,"ax",%progbits
	.global _f015200
_f015200:
	push	{r4, r5, r6, lr}
	movw	r0, #6880	@ 0x1ae0
	ldr	r1, [pc, #152]	@ 0x152a8
	mov	r0, r1
	mov	r4, r0
	movw	r1, #6880	@ 0x1ae0
	/* 15218: blx	0x5419c */
	.word 0xFA00FBDF
	mov	r0, r4
	bl _a05831C
	ldr	r4, [pc, #116]	@ 0x152a0
	ldr	r1, [pc, #124]	@ 0x152ac
	str	r0, [r4, #4]
	mov	r0, #0
	bl _a04F174
	subs	r5, r0, #0
	ble _a015274
	mov	r0, #0
	ldr	r1, [pc, #100]	@ 0x152b0
	bl _a04E07C
	cmp	r0, #0
	ble _a015274
	ldr	r1, [r4, #4]
	str	r0, [r1, #20]
	bl _a014A9C
	ldr	r1, [r4, #4]
	str	r0, [r1, #16]
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a050700
	pop	{r4, r5, r6, pc}

/* ---- f_015278 @ 0x015278 (60 B) ---- */
	.section .t015278,"ax",%progbits
	.global _f015278
_f015278:
	ldr	r1, [pc, #32]	@ 0x152a0
	ldr	r2, [r1, #4]
	cmp	r2, #0
	beq _a01529C
	cmp	r0, #0
	ldr	r0, [r2, #20]
	moveq	r1, #16384	@ 0x4000
	movne	r1, #32768	@ 0x8000
	b _a04FF80
	bx	lr
	subcs	r0, r5, r4, lsr r0
	addcs	r5, r3, r8, ror #1
	subcs	lr, r5, r0, lsr #18
	andscs	r4, r6, r0, asr #7
	/* 152B0: @ <UNDEFINED> instruction: 0x201643dc */
	.word 0x201643DC

/* ---- f_0152B4 @ 0x0152B4 (12 B) ---- */
	.section .t0152B4,"ax",%progbits
	.global _f0152B4
_f0152B4:
	ldr	r1, [pc, #544]	@ 0x154dc
	movw	r2, #571	@ 0x23b
	b _a05405C

/* ---- f_0152C0 @ 0x0152C0 (12 B) ---- */
	.section .t0152C0,"ax",%progbits
	.global _f0152C0
_f0152C0:
	ldr	r1, [pc, #536]	@ 0x154e0
	movw	r2, #571	@ 0x23b
	b _a05405C

/* ---- f_0152CC @ 0x0152CC (12 B) ---- */
	.section .t0152CC,"ax",%progbits
	.global _f0152CC
_f0152CC:
	ldr	r0, [pc, #528]	@ 0x154e4
	ldr	r0, [r0, #4]
	bx	lr

/* ---- f_0152D8 @ 0x0152D8 (8 B) ---- */
	.section .t0152D8,"ax",%progbits
	.global _f0152D8
_f0152D8:
	mov	r1, r0
	ldr	r0, [pc, #504]	@ 0x154dc

/* ---- f_0152E0 @ 0x0152E0 (24 B) ---- */
	.section .t0152E0,"ax",%progbits
	.global _f0152E0
_f0152E0:
	push	{r4, lr}
	movw	r2, #571	@ 0x23b
	/* 152E8: blx	0x53f58 */
	.word 0xFA00FB1A
	cmp	r0, #0
	movne	r0, #1
	pop	{r4, pc}

/* ---- f_0152F8 @ 0x0152F8 (16 B) ---- */
	.section .t0152F8,"ax",%progbits
	.global _f0152F8
_f0152F8:
	mov	r1, r0
	ldr	r0, [pc, #472]	@ 0x154dc
	movw	r2, #571	@ 0x23b
	b _a05405C

/* ---- f_015308 @ 0x015308 (164 B) ---- */
	.section .t015308,"ax",%progbits
	.global _f015308
_f015308:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	ldr	r5, [pc, #460]	@ 0x154e4
	movw	r6, #33304	@ 0x8218
	mov	r7, r1
	ldr	r0, [r5, #8]
	add	r0, r0, r6
	bl _a0578F8
	mov	r4, r0
	mov	r0, #170	@ 0xaa
	mov	r2, r7
	mov	r1, r8
	strh	r0, [r4, #4]
	add	r0, r7, #1
	strh	r0, [r4, #6]
	add	r0, r4, #8
	bl _a05405C
	ldr	r0, [pc, #404]	@ 0x154e8
	mov	r2, r7
	mov	r1, r8
	bl _a05405C
	ldrh	r3, [r4, #6]
	mov	r1, #0
	mov	r0, r1
	sub	r2, r3, #1
	cmp	r2, #0
	ble _a015390
	add	ip, r4, r0
	add	r0, r0, #1
	ldrb	ip, [ip, #8]
	cmp	r2, r0
	add	r1, r1, ip
	and	r1, r1, #255	@ 0xff
	bgt _a015374
	add	r0, r4, #7
	strb	r1, [r3, r0]
	mov	r1, r4
	ldr	r0, [r5, #8]
	add	r0, r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b _a057A0C

/* ---- f_0153AC @ 0x0153AC (152 B) ---- */
	.section .t0153AC,"ax",%progbits
	.global _f0153AC
_f0153AC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r5, [pc, #296]	@ 0x154e4
	movw	r6, #33304	@ 0x8218
	ldr	r0, [r5, #8]
	add	r0, r0, r6
	bl _a0578F8
	mov	r4, r0
	mov	r0, #170	@ 0xaa
	mov	r2, #10
	mov	r1, r7
	strh	r0, [r4, #4]
	mov	r0, #12
	strh	r0, [r4, #6]
	mov	r0, #225	@ 0xe1
	strb	r0, [r4, #8]
	add	r0, r4, #9
	bl _a05405C
	ldrh	r3, [r4, #6]
	mov	r1, #0
	mov	r0, r1
	sub	r2, r3, #1
	cmp	r2, #0
	ble _a015428
	add	ip, r4, r0
	add	r0, r0, #1
	ldrb	ip, [ip, #8]
	cmp	r2, r0
	add	r1, r1, ip
	and	r1, r1, #255	@ 0xff
	bgt _a01540C
	add	r0, r4, #7
	strb	r1, [r3, r0]
	mov	r1, r4
	ldr	r0, [r5, #8]
	add	r0, r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b _a057A0C

/* ---- f_015444 @ 0x015444 (4 B) ---- */
	.section .t015444,"ax",%progbits
	.global _f015444
_f015444:
	add	r0, pc, #160	@ 0xa0

/* ---- f_015448 @ 0x015448 (200 B) ---- */
	.section .t015448,"ax",%progbits
	.global _f015448
_f015448:
	push	{lr}		@ (str lr, [sp, #-4]!)
	sub	sp, sp, #20
	ldm	r0, {r1, r2, r3, ip}
	stm	sp, {r1, r2, r3, ip}
	ldr	r0, [r0, #16]
	str	r0, [sp, #16]
	ldr	r0, [pc, #152]	@ 0x15500
	ldrb	r1, [r0]
	strb	r1, [sp, #1]
	ldrb	r0, [r0, #1]
	strb	r0, [sp, #2]
	ldr	r0, [pc, #136]	@ 0x15504
	ldrb	r1, [r0]
	strb	r1, [sp, #3]
	ldrb	r0, [r0, #1]
	strb	r0, [sp, #4]
	ldr	r0, [pc, #120]	@ 0x15508
	ldrb	r1, [r0]
	strb	r1, [sp, #5]
	ldrb	r1, [r0, #1]
	strb	r1, [sp, #6]
	ldrb	r1, [r0, #2]
	strb	r1, [sp, #7]
	ldrb	r1, [r0, #3]
	strb	r1, [sp, #8]
	ldr	r1, [pc, #88]	@ 0x1550c
	ldrb	r2, [r1, #1]
	strb	r2, [sp, #9]
	ldrb	r1, [r1]
	strb	r1, [sp, #10]
	mov	r1, #17
	ldrb	r0, [r0, #4]
	strb	r0, [sp, #11]
	mov	r0, sp
	bl _a015308
	add	sp, sp, #20
	pop	{pc}		@ (ldr pc, [sp], #4)
	subcs	r0, r6, r0, asr #20
	subcs	r0, r6, fp, ror ip
	subcs	r0, r5, ip, lsr r0
	subcs	r0, r6, fp, lsr r6
	strdeq	r0, [r0], -r0	@ <UNPREDICTABLE>
	/* 154F0: (zero/跳过区域) */
	.word 0x00000000
	/* 154F4: (zero/跳过区域) */
	.word 0x00000000
	andeq	r0, r0, r6, rrx
	andeq	r0, r0, r0
	/* 15500: @ <UNDEFINED> instruction: 0x201645b0 */
	.word 0x201645B0
	/* 15504: @ <UNDEFINED> instruction: 0x201645b7 */
	.word 0x201645B7
	/* 15508: @ <UNDEFINED> instruction: 0x201645b2 */
	.word 0x201645B2
	subcs	r0, r5, r6, lsr r0

/* ---- f_015510 @ 0x015510 (20 B) ---- */
	.section .t015510,"ax",%progbits
	.global _f015510
_f015510:
	ldr	r0, [pc, #-52]	@ 0x154e4
	ldr	r0, [r0, #8]
	cmp	r0, #0
	ldrne	r0, [r0, #56]	@ 0x38
	bx	lr

/* ---- f_015524 @ 0x015524 (20 B) ---- */
	.section .t015524,"ax",%progbits
	.global _f015524
_f015524:
	ldr	r0, [pc, #-72]	@ 0x154e4
	ldr	r0, [r0, #8]
	cmp	r0, #0
	ldrne	r0, [r0, #72]	@ 0x48
	bx	lr

/* ---- f_015538 @ 0x015538 (124 B) ---- */
	.section .t015538,"ax",%progbits
	.global _f015538
_f015538:
	push	{r4, r5, r6, lr}
	ldr	r4, [pc, #336]	@ 0x15694
	ldr	r1, [pc, #328]	@ 0x15690
	mov	r0, r4
	mov	r0, r1
	mov	r5, r0
	mov	r1, r4
	/* 15554: blx	0x5419c */
	.word 0xFA00FB10
	mov	r0, r5
	bl _a0580A0
	ldr	r4, [pc, #-132]	@ 0x154e4
	ldr	r1, [pc, #300]	@ 0x15698
	str	r0, [r4, #8]
	mov	r0, #0
	bl _a04F174
	subs	r5, r0, #0
	ble _a0155B0
	mov	r0, #0
	ldr	r1, [pc, #276]	@ 0x1569c
	bl _a04E07C
	cmp	r0, #0
	ble _a0155B0
	ldr	r1, [r4, #8]
	str	r0, [r1, #20]
	bl _a014A78
	ldr	r1, [r4, #8]
	str	r0, [r1, #16]
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b _a050700
	pop	{r4, r5, r6, pc}

/* ---- f_0155B4 @ 0x0155B4 (72 B) ---- */
	.section .t0155B4,"ax",%progbits
	.global _f0155B4
_f0155B4:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, [pc, #-224]	@ 0x154e4
	ldr	r2, [r5, #8]
	cmp	r2, #0
	beq _a0155F8
	ldr	r0, [r2, #20]
	cmp	r4, #0
	moveq	r1, #16384	@ 0x4000
	movne	r1, #32768	@ 0x8000
	bl _a04FF80
	cmp	r4, #0
	bne _a0155F8
	ldr	r0, [r5, #8]
	ldr	r0, [r0, #20]
	pop	{r4, r5, r6, lr}
	b _a014A78
	pop	{r4, r5, r6, pc}

/* ---- f_0155FC @ 0x0155FC (164 B) ---- */
	.section .t0155FC,"ax",%progbits
	.global _f0155FC
_f0155FC:
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldr	r5, [pc, #-296]	@ 0x154e4
	ldr	r0, [r5, #8]
	add	r0, r0, #88	@ 0x58
	bl _a05EB7C
	ldrb	r1, [r6]
	mov	r2, #0
	mov	r4, r0
	mov	r0, r2
	add	r3, r5, #12
	add	ip, r0, r0, lsl #1
	ldrb	ip, [r3, ip, lsl #2]
	cmp	r1, ip
	bne _a01564C
	add	r0, r0, r0, lsl #1
	add	r0, r3, r0, lsl #2
	ldrh	r0, [r0, #2]
	add	r2, r0, #2
	b _a015658
	add	r0, r0, #1
	cmp	r0, #36	@ 0x24
	bcc _a015628
	cmp	r2, #0
	beq _a01568C
	mov	r0, #170	@ 0xaa
	strh	r0, [r4, #4]
	mov	r1, r6
	add	r0, r4, #8
	strh	r2, [r4, #6]
	bl _a05405C
	ldr	r0, [r5, #8]
	mov	r1, r4
	pop	{r4, r5, r6, lr}
	add	r0, r0, #88	@ 0x58
	b _a05ED3C
	pop	{r4, r5, r6, pc}
	subcs	r0, r6, r0, asr #29
	andeq	r0, r1, r0, asr #7
	andscs	r4, r6, r4, asr #8
	andscs	r4, r6, r0, ror #8

/* ---- f_0156A0 @ 0x0156A0 (92 B) ---- */
	.section .t0156A0,"ax",%progbits
	.global _f0156A0
_f0156A0:
	push	{r4, r5, r6, lr}
	cmp	r1, #6
	ldr	r6, [pc, #132]	@ 0x15734
	mov	r4, r1
	mov	r5, r0
	beq _a0156E0
	cmp	r4, #2
	beq _a0156E8
	cmp	r4, #0
	bge _a0156F4
	ldr	r1, [r6, r5, lsl #2]
	cmp	r1, #6
	beq _a0156F0
	cmp	r1, #2
	/* 156D8: bleq	0x141b0 */
	.word 0x0BFFFAB4
	b _a0156F4
	bl _a007140
	b _a0156F4
	bl _a01415C
	b _a0156F4
	bl _a0071E8
	str	r4, [r6, r5, lsl #2]
	pop	{r4, r5, r6, pc}

/* ---- f_0156FC @ 0x0156FC (64 B) ---- */
	.section .t0156FC,"ax",%progbits
	.global _f0156FC
_f0156FC:
	push	{r4, r5, r6, lr}
	mov	r5, #1
	ldr	r2, [r1]
	ldr	r4, [pc, #40]	@ 0x15738
	cmp	r2, #6
	beq _a01572C
	cmp	r2, #2
	bne _a015728
	mov	r0, r1
	bl _a014200
	strb	r5, [r4]
	pop	{r4, r5, r6, pc}
	bl _a0072F4
	b _a015724
	addcs	r0, r0, ip, lsr #5
	addcs	r0, r0, r3, lsl r4

/* ---- f_01573C @ 0x01573C (32 B) ---- */
	.section .t01573C,"ax",%progbits
	.global _f01573C
_f01573C:
	ldr	r1, [pc, #116]	@ 0x157b8
	str	r0, [r1]
	bx	lr
	mov	r0, #135	@ 0x87
	b _a016398
	ldr	r0, [pc, #96]	@ 0x157b8
	ldr	r0, [r0]
	b _a051E88

/* ---- f_01575C @ 0x01575C (8 B) ---- */
	.section .t01575C,"ax",%progbits
	.global _f01575C
_f01575C:
	ldr	r1, [pc, #92]	@ 0x157c0
	ldr	r0, [pc, #84]	@ 0x157bc

/* ---- f_015764 @ 0x015764 (104 B) ---- */
	.section .t015764,"ax",%progbits
	.global _f015764
_f015764:
	push	{r4, lr}
	str	r0, [r1]
	orr	r0, r1, r0, asr #15
	ldrb	r1, [r0]
	bic	r1, r1, #2
	strb	r1, [r0]
	mov	r1, #1
	strb	r1, [r0]
	mov	r0, #0
	ldr	r1, [pc, #52]	@ 0x157c4
	bl _a04E228
	cmp	r0, #0
	pople	{r4, pc}
	mov	r0, #135	@ 0x87
	bl _a016354
	ldr	r0, [pc, #32]	@ 0x157c8
	ldrb	r1, [r0]
	orr	r1, r1, #1
	strb	r1, [r0]
	mov	r0, #0
	pop	{r4, pc}
	/* 157B8: @ <UNDEFINED> instruction: 0x20946ad0 */
	.word 0x20946AD0
	andseq	r4, r0, r9, lsr #13
	/* 157C0: ldc2l	4, cr12, [lr] */
	.word 0xFCFEC400
	andscs	r4, r6, r8, asr #9
	ldc2l	4, cr12, [lr], #80	@ 0x50

/* ---- f_0157CC @ 0x0157CC (392 B) ---- */
	.section .t0157CC,"ax",%progbits
	.global _f0157CC
_f0157CC:
	push	{r1, r2, r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, #0
	/* 157D8: blx	0x53ffe */
	.word 0xFB00FA07
	cmp	r0, #2
	ldrbcs	r0, [r4]
	cmpcs	r0, #98	@ 0x62
	bne _a0157FC
	ldrb	r0, [r4, #1]
	cmp	r0, #32
	moveq	r5, #1
	beq _a015824
	mov	r0, r4
	/* 15800: blx	0x53ffe */
	.word 0xFB00F9FD
	cmp	r0, #2
	ldrbcs	r0, [r4]
	cmpcs	r0, #104	@ 0x68
	bne _a015828
	ldrb	r0, [r4, #1]
	cmp	r0, #32
	moveq	r5, #2
	bne _a015828
	add	r4, r4, #2
	add	r2, sp, #8
	mov	r1, #8
	mov	r0, r4
	bl _a012830
	cmp	r0, #0
	str	r0, [sp]
	ldrne	r0, [sp, #8]
	cmpne	r0, #0
	beq _a0158AC
	ldrb	r1, [r0]
	ldr	r6, [pc, #696]	@ 0x15b10
	cmp	r1, #32
	beq _a0158B0
	cmp	r1, #0
	bne _a0158AC
	ldr	r0, [sp]
	cmp	r5, #1
	str	r0, [r6]
	ldreq	r4, [sp]
	beq _a01592C
	ldr	r4, [sp]
	cmp	r5, #2
	beq _a015904
	mov	r1, #7
	mov	r0, r1
	bl _a0127A0
	mov	r0, #10
	bl _a04F7C0
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	ldr	r0, [r4]
	str	r0, [r6, #8]
	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
	add	r0, r0, #1
	add	r2, sp, #8
	mov	r1, #8
	str	r0, [sp, #8]
	bl _a012830
	str	r0, [sp, #4]
	cmp	r5, #1
	ldr	r0, [sp]
	str	r0, [r6]
	ldr	r0, [sp, #4]
	str	r0, [r6, #4]
	ldreq	r4, [sp]
	ldreq	r0, [sp, #4]
	strbeq	r0, [r4]
	beq _a01592C
	ldr	r4, [sp]
	cmp	r5, #2
	ldr	r0, [sp, #4]
	strheq	r0, [r4]
	strne	r0, [r4]
	bne _a015884
	mov	r1, #7
	mov	r0, #2
	bl _a0127A0
	mov	r0, #10
	bl _a04F7C0
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	ldrh	r0, [r4]
	b _a0158A8
	mov	r1, #7
	mov	r0, #2
	bl _a0127A0
	mov	r0, #10
	bl _a04F7C0
	mov	r1, #7
	mov	r0, #0
	bl _a0127A0
	ldrb	r0, [r4]
	b _a0158A8

/* ---- f_015954 @ 0x015954 (224 B) ---- */
	.section .t015954,"ax",%progbits
	.global _f015954
_f015954:
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #384	@ 0x180
	/* 15960: blx	0x53ffe */
	.word 0xFB00F9A5
	cmp	r0, #4
	mov	r4, r0
	bcc _a015A18
	mov	r2, #64	@ 0x40
	mov	r1, r5
	add	r0, sp, #256	@ 0x100
	bl _a05405C
	add	r0, sp, #256	@ 0x100
	add	r1, pc, #392	@ 0x188
	add	r0, r0, r4
	sub	r0, r0, #4
	bl _a04D44C
	cmp	r0, #0
	bne _a015A18
	mov	r2, #64	@ 0x40
	ldr	r1, [pc, #372]	@ 0x15b1c
	add	r0, sp, #320	@ 0x140
	bl _a0541EC
	add	r1, sp, #256	@ 0x100
	add	r0, sp, #320	@ 0x140
	bl _a054038
	add	r1, pc, #352	@ 0x160
	add	r0, sp, #320	@ 0x140
	bl _a040D00
	movs	r5, r0
	movne	r6, #0
	movne	r4, sp
	beq _a015A18
	mov	r2, r5
	mov	r1, #256	@ 0x100
	mov	r0, sp
	bl _a0415D4
	cmp	r0, #0
	movne	r0, #0
	beq _a015A24
	ldrb	r1, [r4, r0]
	cmp	r1, #13
	cmpne	r1, #10
	addne	r0, r0, #1
	strbeq	r6, [r4, r0]
	cmpne	r0, #256	@ 0x100
	bcc _a0159F0
	mov	r0, sp
	bl _a0157CC
	b _a0159D4
	mov	r0, #0
	add	sp, sp, #384	@ 0x180
	pop	{r4, r5, r6, pc}
	mov	r0, r5
	bl _a041234
	mov	r0, #1
	b _a015A1C

/* ---- f_015A34 @ 0x015A34 (92 B) ---- */
	.section .t015A34,"ax",%progbits
	.global _f015A34
_f015A34:
	push	{r2, r3, r4, r5, r6, lr}
	mvn	r5, #0
	ldr	r4, [pc, #204]	@ 0x15b10
	add	r3, sp, #4
	str	r5, [sp]
	mov	r2, #5
	mov	r1, #1
	ldr	r0, [r4, #12]
	bl _a051864
	cmp	r0, #0
	bne _a015A80
	ldr	r0, [pc, #188]	@ 0x15b24
	add	r0, r0, #4
	mov	r6, r0
	bl _a015954
	cmp	r0, #0
	moveq	r0, r6
	/* 15A78: bleq	0x157cc */
	.word 0x0BFFFF53
	b _a015A40
	pop	{r2, r3, r4, r5, r6, pc}
	mov	r2, r1
	mov	r1, r0
	ldr	r0, [pc, #144]	@ 0x15b24

/* ---- f_015A90 @ 0x015A90 (36 B) ---- */
	.section .t015A90,"ax",%progbits
	.global _f015A90
_f015A90:
	push	{r4, lr}
	bl _a014028
	cmp	r0, #0
	popeq	{r4, pc}
	mov	r1, #1
	ldr	r0, [pc, #100]	@ 0x15b10
	ldr	r0, [r0, #12]
	pop	{r4, lr}
	b _a04FF80

/* ---- f_015AB4 @ 0x015AB4 (4 B) ---- */
	.section .t015AB4,"ax",%progbits
	.global _f015AB4
_f015AB4:
	ldr	r0, [pc, #108]	@ 0x15b28

/* ---- f_015AB8 @ 0x015AB8 (280 B) ---- */
	.section .t015AB8,"ax",%progbits
	.global _f015AB8
_f015AB8:
	push	{r1, r2, r3, lr}
	ldm	r0, {r0, r1, r2}
	stm	sp, {r0, r1, r2}
	mov	r1, sp
	mov	r0, #0
	bl _a04E07C
	cmp	r0, #0
	ble _a015B08
	ldr	r1, [pc, #48]	@ 0x15b10
	str	r0, [r1, #12]
	mov	r0, #0
	ldr	r1, [pc, #64]	@ 0x15b2c
	bl _a04F174
	cmp	r0, #0
	ble _a015B08
	mov	r1, #0
	bl _a050700
	cmp	r0, #0
	ldreq	r0, [pc, #40]	@ 0x15b30
	beq _a015B0C
	mov	r0, #0
	pop	{r1, r2, r3, pc}
	/* 15B10: @ <UNDEFINED> instruction: 0x208002b4 */
	.word 0x208002B4
	ldrbtvc	r7, [r8], #-1070	@ 0xfffffbd2
	andeq	r0, r0, r0
	/* 15B1C: @ <UNDEFINED> instruction: 0x201644f8 */
	.word 0x201644F8
	andeq	r0, r0, r2, ror r0
	addscs	r6, r4, r0, ror #21
	andscs	r4, r6, r8, lsr r5
	/* 15B2C: @ <UNDEFINED> instruction: 0x201644dc */
	.word 0x201644DC
	andscs	r5, r1, r4, lsl #21
	ldr	r1, [pc, #248]	@ 0x15c34
	mov	r0, #402653184	@ 0x18000000
	ldr	r1, [r1]
	cmp	r1, #1
	moveq	r0, #406847488	@ 0x18400000
	beq _a015B60
	cmp	r1, #2
	ldreq	r0, [pc, #224]	@ 0x15c38
	movwne	r2, #48059	@ 0xbbbb
	cmpne	r1, r2
	bxne	lr
	ldr	r2, [pc, #212]	@ 0x15c3c
	ldr	r1, [pc, #212]	@ 0x15c40
	ldr	r3, [pc, #212]	@ 0x15c44
	sub	r1, r2, r1
	add	r1, r1, r0
	ldr	r0, [pc, #192]	@ 0x15c3c
	sub	r2, r3, r2
	b _a05405C
	ldr	r3, [pc, #172]	@ 0x15c34
	mov	r2, r1
	push	{r4, r5}
	mov	r1, #402653184	@ 0x18000000
	ldr	r3, [r3]
	cmp	r3, #1
	moveq	r1, #406847488	@ 0x18400000
	beq _a015BB4
	cmp	r3, #2
	ldreq	r1, [pc, #140]	@ 0x15c38
	movwne	r4, #48059	@ 0xbbbb
	cmpne	r3, r4
	bne _a015BC8
	ldr	r3, [pc, #132]	@ 0x15c40
	pop	{r4, r5}
	sub	r3, r0, r3
	add	r1, r1, r3
	b _a05405C
	pop	{r4, r5}
	bx	lr

/* ---- f_015BD0 @ 0x015BD0 (4 B) ---- */
	.section .t015BD0,"ax",%progbits
	.global _f015BD0
_f015BD0:
	ldr	r0, [pc, #112]	@ 0x15c48

/* ---- f_015BD4 @ 0x015BD4 (124 B) ---- */
	.section .t015BD4,"ax",%progbits
	.global _f015BD4
_f015BD4:
	push	{r4, lr}
	ldr	r1, [r0, #24]
	ldr	r4, [pc, #80]	@ 0x15c34
	cmp	r1, #0
	beq _a015C08
	ldr	r1, [r0, #24]
	mov	r2, #96	@ 0x60
	add	r0, r4, #0
	bl _a05405C
	ldr	r1, [pc, #76]	@ 0x15c4c
	ldr	r0, [r4]
	str	r0, [r1]
	pop	{r4, pc}
	mov	r0, #0
	str	r0, [r4]
	mov	r0, #4063232	@ 0x3e0000
	str	r0, [r4, #32]
	mov	r0, #4194304	@ 0x400000
	str	r0, [r4, #36]	@ 0x24
	mov	r0, #4128768	@ 0x3f0000
	str	r0, [r4, #64]	@ 0x40
	mov	r0, #10485760	@ 0xa00000
	str	r0, [r4, #68]	@ 0x44
	b _a015BF8
	addscs	r6, r4, r4, lsl #22
	/* 15C38: stmiane	r0!, {}	@ <UNPREDICTABLE> */
	.word 0x18A00000
	subcs	sp, r2, r0, lsr #8
	andscs	r0, r0, r0
	subcs	sp, r2, r0, lsr #8
	svccc	0x00efb000
	addcs	r0, r0, r4, asr #5

/* ---- f_015C50 @ 0x015C50 (168 B) ---- */
	.section .t015C50,"ax",%progbits
	.global _f015C50
_f015C50:
	/* 15C50: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r0, [pc, #144]	@ 0x15cec
	mov	r1, #1
	str	r1, [r0]
	mov	r2, #53	@ 0x35
	ldr	r0, [pc, #132]	@ 0x15cf0
	strh	r2, [r0, #16]
	strh	r1, [r0, #20]
	mov	r1, #15
	ldr	r2, [pc, #120]	@ 0x15cf4
	strb	r1, [r2]
	mov	r1, #106	@ 0x6a
	strb	r1, [r0, #36]	@ 0x24
	add	r1, r2, #24
	mov	r0, #0
	strb	r0, [r1]
	add	r1, r1, #4
	strb	r0, [r1]
	add	r1, r1, #4
	strb	r0, [r1]
	add	r1, r1, #4
	strb	r0, [r1]
	add	r2, r2, #40	@ 0x28
	mov	r1, #36	@ 0x24
	strb	r1, [r2]
	mov	r1, #5
	orr	r2, r2, r1, lsl #2
	strb	r1, [r2]
	add	r1, r2, #4
	strb	r0, [r1]
	add	r1, r1, #4
	strb	r0, [r1]
	mov	r0, #192	@ 0xc0
	add	r1, r2, r0, asr #4
	strb	r0, [r1]
	add	r1, r1, #4
	mov	r0, #240	@ 0xf0
	strb	r0, [r1]
	b _a000474
	svccc	0x00ffff80
	/* 15CF0: ldc2l	0, cr0, [lr] */
	.word 0xFCFE0000
	ldc2l	4, cr0, [lr], #32

/* ---- f_015CF8 @ 0x015CF8 (28 B) ---- */
	.section .t015CF8,"ax",%progbits
	.global _f015CF8
_f015CF8:
	mov	r0, #-2147483648	@ 0x80000000
	/* 15CFC: mcr	15, 0, r0, cr9, cr12, {1} */
	.word 0xEE090F3C
	/* 15D00: mrc	15, 0, r0, cr9, cr12, {0} */
	.word 0xEE190F1C
	orr	r0, r0, #13
	/* 15D08: mcr	15, 0, r0, cr9, cr12, {0} */
	.word 0xEE090F1C
	/* 15D0C: mrc	15, 0, r0, cr9, cr13, {0} */
	.word 0xEE190F1D
	bx	lr

/* ---- f_015D14 @ 0x015D14 (60 B) ---- */
	.section .t015D14,"ax",%progbits
	.global _f015D14
_f015D14:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r7, r0
	bl _a012794
	ldr	r5, [pc, #412]	@ 0x15ec8
	mov	r4, #0
	ldr	r2, [r5, r4, lsl #2]
	cmp	r2, #0
	movne	r1, r6
	movne	r0, r7
	blxne	r2
	add	r4, r4, #1
	cmp	r4, #9
	blt _a015D2C
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_015D50 @ 0x015D50 (68 B) ---- */
	.section .t015D50,"ax",%progbits
	.global _f015D50
_f015D50:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r7, r0
	bl _a012794
	ldr	r5, [pc, #356]	@ 0x15ecc
	mov	r4, #0
	ldr	r2, [r5, r4, lsl #2]
	cmp	r2, #0
	movne	r1, r6
	movne	r0, r7
	blxne	r2
	add	r4, r4, #1
	cmp	r4, #9
	blt _a015D68
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r1, [pc, #320]	@ 0x15ed4
	ldr	r0, [pc, #312]	@ 0x15ed0

/* ---- f_015D94 @ 0x015D94 (244 B) ---- */
	.section .t015D94,"ax",%progbits
	.global _f015D94
_f015D94:
	push	{r4, lr}
	str	r0, [r1]
	ldr	r1, [pc, #312]	@ 0x15edc
	ldr	r0, [pc, #304]	@ 0x15ed8
	str	r0, [r1]
	bl _a015BD0
	bl _a03262C
	bl _a002310
	bl _a014998
	bl _a003EA4
	bl _a012114
	ldr	r4, [pc, #256]	@ 0x15ec8
	str	r0, [r4]
	bl _a011FBC
	bl _a008078
	bl _a014108
	bl _a0377FC
	bl _a03ABC0
	bl _a03A714
	bl _a0126D8
	bl _a00F31C
	str	r0, [r4, #4]
	bl _a015AB4
	str	r0, [r4, #12]
	bl _a003D5C
	bl _a003CF0
	bl _a002EE0
	bl _a0135B8
	str	r0, [r4, #20]
	bl _a00AAD4
	str	r0, [r4, #32]
	bl _a015200
	mov	r0, #10
	bl _a04F7C0
	bl _a015538
	bl _a013EB8
	mov	r0, #10
	bl _a04F7C0
	bl _a013E4C
	bl _a032970
	bl _a00D164
	sub	r1, r4, #36	@ 0x24
	str	r0, [r1, #24]
	bl _a012614
	cmp	r0, #0
	/* 15E48: blne	0xcf20 */
	.word 0x1BFFDC34
	bl _a011DFC
	str	r0, [r4, #28]
	bl _a013D8C
	bl _a00D9D0
	bl _a010960
	bl _a04D954
	bl _a01573C
	bl _a01575C
	cmp	r0, #0
	popne	{r4, pc}
	bl _a002B98
	bl _a006150
	bl _a0342D0
	pop	{r4, lr}
	b _a03237C

/* ---- f_015E88 @ 0x015E88 (112 B) ---- */
	.section .t015E88,"ax",%progbits
	.global _f015E88
_f015E88:
	push	{r4, lr}
	bl _a015CF8
	bl _a0011F0
	mov	r0, #1
	bl _a0004D0
	mov	r0, #1
	bl _a001BD0
	bl _a05519C
	ldr	r1, [pc, #48]	@ 0x15ee0
	mov	r0, #0
	bl _a04F174
	cmp	r0, #0
	pople	{r4, pc}
	bl _a0163DC
	pop	{r4, lr}
	b _a05318C
	addscs	r7, r4, ip, ror r1
	addscs	r7, r4, r8, asr r1
	andscs	r5, r1, r0, asr sp
	addcs	r0, r0, ip, ror #2
	andscs	r5, r1, r4, lsl sp
	addcs	r0, r0, r0, ror r1
	/* 15EE0: @ <UNDEFINED> instruction: 0x201645bc */
	.word 0x201645BC
	ldr	r0, [pc, #1592]	@ 0x16524
	ldr	r2, [pc, #1592]	@ 0x16528
	add	r0, r0, r2
	mov	r2, r3
	bx	lr

/* ---- f_015EF8 @ 0x015EF8 (652 B) ---- */
	.section .t015EF8,"ax",%progbits
	.global _f015EF8
_f015EF8:
	ldr	r2, [pc, #1580]	@ 0x1652c
	bic	r3, r0, #3
	push	{r4}		@ (str r4, [sp, #-4]!)
	add	r2, r2, r3
	ldr	r3, [r2, #1024]	@ 0x400
	and	r0, r0, #3
	mov	r4, #255	@ 0xff
	lsl	ip, r0, #3
	bic	r3, r3, r4, lsl ip
	mov	ip, #3
	add	r0, ip, r0, lsl #3
	orr	r0, r3, r1, lsl r0
	str	r0, [r2, #1024]	@ 0x400
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	ldr	r3, [pc, #1524]	@ 0x16530
	mov	r1, #0
	push	{r4, r5, r6, r7}
	str	r1, [r3]
	mov	r0, r1
	sub	r2, r3, #4096	@ 0x1000
	add	ip, r2, r0, lsl #2
	str	r1, [ip, #128]	@ 0x80
	add	r0, r0, #1
	cmp	r0, #18
	ble _a015F4C
	ldr	ip, [pc, #1488]	@ 0x16538
	ldr	r0, [pc, #1480]	@ 0x16534
	str	r0, [ip]
	add	ip, ip, #4
	mov	r0, #85	@ 0x55
	str	r0, [ip]
	add	ip, ip, #4
	ldr	r0, [pc, #1464]	@ 0x1653c
	str	r0, [ip]
	add	ip, ip, #4
	mvn	r0, r0, lsl #21
	str	r0, [ip]
	add	ip, ip, #4
	ldr	r0, [pc, #1444]	@ 0x16540
	str	r0, [ip]
	add	ip, ip, #4
	str	r0, [ip]
	add	ip, ip, #4
	str	r0, [ip]
	add	ip, ip, #4
	str	r0, [ip]
	add	ip, r0, #40960	@ 0xa000
	ldr	r4, [pc, #1412]	@ 0x16544
	str	ip, [r4]
	add	r4, r4, #4
	str	r0, [r4]
	add	r4, r4, #4
	str	r0, [r4]
	add	r4, r4, #4
	mvn	r5, r0, asr #3
	str	r5, [r4]
	orr	r4, ip, r0, lsl #29
	ldr	r5, [pc, #1376]	@ 0x16548
	str	r4, [r5]
	add	r4, r5, #4
	str	ip, [r4]
	add	ip, r4, #4
	str	r0, [ip]
	add	ip, r4, #8
	str	r0, [ip]
	add	ip, r4, #12
	str	r0, [ip]
	add	r4, r4, #16
	mvn	ip, r0, asr #5
	str	ip, [r4]
	add	r4, r4, #4
	mvn	ip, r0, lsl #3
	str	ip, [r4]
	add	r4, r4, #4
	str	r0, [r4]
	add	r4, r4, #4
	str	r0, [r4]
	add	r4, r4, #4
	add	r0, r0, #167772160	@ 0xa000000
	str	r0, [r4]
	add	r4, r4, #4
	ldr	r0, [pc, #1284]	@ 0x1654c
	str	r0, [r4]
	add	r0, r4, #4
	str	ip, [r0]
	mov	r0, #24
	mvn	r4, #0
	add	ip, r2, r0, lsl #2
	str	r4, [ip, #3072]	@ 0xc00
	add	r0, r0, #1
	cmp	r0, #36	@ 0x24
	ble _a016058
	ldr	r5, [pc, #1248]	@ 0x16554
	ldr	r0, [pc, #1240]	@ 0x16550
	str	r0, [r5]
	ldr	r0, [pc, #1240]	@ 0x16558
	orr	ip, r5, r0, asr #20
	str	r0, [ip]
	ldr	r0, [pc, #1232]	@ 0x1655c
	orr	ip, r5, r0, asr #26
	str	r0, [ip]
	ldr	r0, [pc, #1224]	@ 0x16560
	orr	ip, ip, r0, asr #17
	str	r0, [ip]
	mov	r0, #32
	ldr	r6, [pc, #1212]	@ 0x16564
	movw	ip, #582	@ 0x246
	asr	r7, r0, #31
	add	r7, r0, r7, lsr #30
	bic	r7, r7, #3
	str	r6, [r7, r5]
	add	r0, r0, #4
	cmp	r0, ip
	ble _a0160A8
	mov	r0, #0
	ldr	r6, [pc, #1176]	@ 0x16568
	movw	r5, #554	@ 0x22a
	asr	r7, r0, #31
	add	r7, r0, r7, lsr #27
	asr	r7, r7, #5
	str	r4, [r6, r7, lsl #2]
	add	r0, r0, #32
	cmp	r0, r5
	ble _a0160D0
	mov	r0, #32
	ldr	r4, [pc, #1140]	@ 0x1656c
	ldr	r5, [pc, #1140]	@ 0x16570
	asr	r6, r0, #31
	add	r6, r0, r6, lsr #30
	bic	r6, r6, #3
	str	r4, [r6, r5]
	add	r0, r0, #4
	cmp	r0, ip
	ble _a0160F8
	mov	r0, #0
	ldr	r4, [pc, #1108]	@ 0x16574
	movw	ip, #586	@ 0x24a
	ldr	r5, [pc, #1104]	@ 0x16578
	str	r4, [r5, r0, lsl #2]
	add	r0, r0, #1
	cmp	r0, ip
	ble _a016124
	mov	r0, #0
	ldr	ip, [pc, #1084]	@ 0x1657c
	add	r4, ip, #128	@ 0x80
	str	r1, [ip, r0, lsl #2]
	str	r1, [r4, r0, lsl #2]
	add	r0, r0, #1
	cmp	r0, #32
	blt _a016140
	mov	ip, #248	@ 0xf8
	ldr	r0, [pc, #1056]	@ 0x16580
	strb	r1, [r0]
	str	ip, [r3, #4]
	mov	ip, #3
	str	ip, [r3]
	mov	r3, #1
	str	r3, [r2]
	str	r1, [r0, #4]
	mov	r0, #0
	pop	{r4, r5, r6, r7}
	bx	lr

/* ---- f_016184 @ 0x016184 (40 B) ---- */
	.section .t016184,"ax",%progbits
	.global _f016184
_f016184:
	ldr	r1, [pc, #1016]	@ 0x16584
	cmp	r0, r1
	bcc _a0161A4
	ldr	r2, [pc, #1008]	@ 0x16588
	add	r1, r1, r2
	cmp	r0, r1
	movls	r0, #1
	bls _a0161A8
	mov	r0, #0
	bx	lr

/* ---- f_0161AC @ 0x0161AC (40 B) ---- */
	.section .t0161AC,"ax",%progbits
	.global _f0161AC
_f0161AC:
	ldr	r1, [r0, #8]
	movw	r2, #586	@ 0x24a
	cmp	r2, r1
	bcc _a0161CC
	ldr	r0, [r0, #16]
	cmp	r0, #32
	movcc	r0, #0
	bcc _a0161D0
	mvn	r0, #16
	bx	lr

/* ---- f_0161D4 @ 0x0161D4 (64 B) ---- */
	.section .t0161D4,"ax",%progbits
	.global _f0161D4
_f0161D4:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	ldr	r6, [pc, #936]	@ 0x1658c
	mov	r5, r0
	ldrb	r1, [r6]
	bl _a000FE4
	ldrb	r1, [r6]
	mov	r0, r5
	bl _a001090
	ldr	r0, [r4, #8]
	ldr	r1, [r4, #16]
	bl _a015EF8
	ldr	r1, [pc, #876]	@ 0x16578
	ldr	r0, [r4, #8]
	str	r5, [r1, r0, lsl #2]
	pop	{r4, r5, r6, pc}

/* ---- f_016214 @ 0x016214 (16 B) ---- */
	.section .t016214,"ax",%progbits
	.global _f016214
_f016214:
	ldr	r0, [r0, #8]
	ldr	r1, [pc, #856]	@ 0x16578
	ldr	r0, [r1, r0, lsl #2]
	bx	lr

/* ---- f_016224 @ 0x016224 (304 B) ---- */
	.section .t016224,"ax",%progbits
	.global _f016224
_f016224:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	movw	r0, #586	@ 0x24a
	mov	r4, r1
	cmp	r5, r0
	bhi _a016254
	cmp	r4, #0
	ldr	r6, [pc, #816]	@ 0x16578
	beq _a01625C
	ldr	r0, [r4, #8]
	cmp	r0, #32
	bcc _a016280
	mvn	r0, #16
	pop	{r4, r5, r6, r7, r8, pc}
	bl _a055754
	mov	r4, r0
	ldr	r0, [pc, #776]	@ 0x16574
	mov	r1, #31
	str	r0, [r6, r5, lsl #2]
	mov	r0, r5
	bl _a015EF8
	mov	r0, r4
	b _a0162A0
	bl _a055754
	mov	r7, r0
	ldr	r0, [r4, #4]
	str	r0, [r6, r5, lsl #2]
	mov	r0, r5
	ldr	r1, [r4, #8]
	bl _a015EF8
	mov	r0, r7
	bl _a055774
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	ip, [pc, #716]	@ 0x16580
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldrb	r2, [ip]
	cmp	r2, #32
	bcs _a016314
	ldr	r3, [pc, #616]	@ 0x16530
	ldr	r1, [r3, #12]
	movw	r0, #586	@ 0x24a
	bfc	r1, #10, #22
	cmp	r0, r1
	bcc _a016314
	ldr	r0, [pc, #664]	@ 0x16578
	ldr	r4, [pc, #684]	@ 0x16590
	ldr	r0, [r0, r1, lsl #2]
	str	r1, [r4, r2, lsl #2]
	ldr	r1, [r3, #4]
	sub	r4, r4, #128	@ 0x80
	and	r1, r1, #255	@ 0xff
	str	r1, [r4, r2, lsl #2]
	add	r1, r2, #1
	strb	r1, [ip]
	ldr	r1, [r3, #20]
	and	r1, r1, #255	@ 0xff
	str	r1, [r3, #4]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	pop	{r4}		@ (ldr r4, [sp], #4)
	mov	r0, #0
	bx	lr
	ldr	r1, [pc, #600]	@ 0x16580
	ldrb	r0, [r1]
	sub	r0, r0, #1
	and	r0, r0, #255	@ 0xff
	strb	r0, [r1]
	ldr	r1, [pc, #596]	@ 0x16590
	ldr	r2, [r1, r0, lsl #2]
	ldr	r1, [pc, #492]	@ 0x16530
	str	r2, [r1, #16]
	ldr	r2, [pc, #560]	@ 0x1657c
	ldr	r0, [r2, r0, lsl #2]
	str	r0, [r1, #4]
	bx	lr

/* ---- f_016354 @ 0x016354 (68 B) ---- */
	.section .t016354,"ax",%progbits
	.global _f016354
_f016354:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movw	r0, #586	@ 0x24a
	cmp	r4, r0
	mvnhi	r0, #16
	bhi _a016394
	and	r0, r4, #31
	mov	r1, #1
	lsl	r5, r1, r0
	bl _a055754
	ldr	r2, [pc, #424]	@ 0x1652c
	lsr	r1, r4, #5
	add	r1, r2, r1, lsl #2
	str	r5, [r1, #256]	@ 0x100
	bl _a055774
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_016398 @ 0x016398 (68 B) ---- */
	.section .t016398,"ax",%progbits
	.global _f016398
_f016398:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movw	r0, #586	@ 0x24a
	cmp	r4, r0
	mvnhi	r0, #16
	bhi _a0163D8
	and	r0, r4, #31
	mov	r1, #1
	lsl	r5, r1, r0
	bl _a055754
	ldr	r2, [pc, #356]	@ 0x1652c
	lsr	r1, r4, #5
	add	r1, r2, r1, lsl #2
	str	r5, [r1, #384]	@ 0x180
	bl _a055774
	mov	r0, #0
	pop	{r4, r5, r6, pc}

/* ---- f_0163DC @ 0x0163DC (84 B) ---- */
	.section .t0163DC,"ax",%progbits
	.global _f0163DC
_f0163DC:
	push	{r4, lr}
	ldr	r4, [pc, #432]	@ 0x16598
	ldr	r0, [pc, #424]	@ 0x16594
	str	r0, [r4]
	ldrb	r0, [r4, #32]
	bic	r0, r0, #2
	strb	r0, [r4, #32]
	mov	r0, #1
	strb	r0, [r4, #32]
	mov	r0, #0
	ldr	r1, [pc, #400]	@ 0x1659c
	bl _a04E228
	cmp	r0, #0
	ble _a01642C
	mov	r0, #134	@ 0x86
	bl _a016354
	ldrb	r0, [r4, #20]
	orr	r0, r0, #1
	strb	r0, [r4, #20]
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_016430 @ 0x016430 (40 B) ---- */
	.section .t016430,"ax",%progbits
	.global _f016430
_f016430:
	push	{r4, lr}
	bl _a055754
	ldr	r1, [pc, #320]	@ 0x16580
	ldr	r2, [r1, #4]
	movw	r3, #10000	@ 0x2710
	add	r2, r2, r3
	str	r2, [r1, #4]
	bl _a055774
	pop	{r4, lr}
	b _a05328C

/* ---- f_016458 @ 0x016458 (148 B) ---- */
	.section .t016458,"ax",%progbits
	.global _f016458
_f016458:
	push	{r4, r5, r6}
	ldr	r4, [pc, #320]	@ 0x165a4
	ldr	r1, [pc, #312]	@ 0x165a0
	ldr	ip, [pc, #316]	@ 0x165a8
	ldr	r3, [pc, #296]	@ 0x16598
	lsl	r5, r4, #1
	ldr	r2, [r1]
	ldr	r0, [r3, #4]
	ldrb	r6, [r3, #16]
	sub	r0, r4, r0
	tst	r6, #1
	beq _a0164CC
	ldr	r6, [ip]
	tst	r6, #64	@ 0x40
	beq _a01649C
	ldr	r0, [r3, #4]
	sub	r0, r5, r0
	ldr	r6, [r1]
	cmp	r6, r2
	bne _a016470
	mov	r1, #1000	@ 0x3e8
	pop	{r4, r5, r6}
	mul	r0, r0, r1
	ldr	r1, [pc, #240]	@ 0x165ac
	umull	r1, r0, r1, r0
	lsr	r0, r0, #18
	add	r0, r0, r0, lsl #2
	add	r0, r2, r0, lsl #1
	bx	lr
	ldr	r2, [r1]
	ldr	r0, [pc, #216]	@ 0x165b0
	umull	r3, r0, r0, r2
	add	r2, r2, #1
	str	r2, [r1]
	lsr	r0, r0, #1
	pop	{r4, r5, r6}
	bx	lr

/* ---- f_0164EC @ 0x0164EC (204 B) ---- */
	.section .t0164EC,"ax",%progbits
	.global _f0164EC
_f0164EC:
	push	{r4, r5, lr}
	movs	r5, r0
	bpl _a016508
	mov	r0, #0
	ldr	r1, [pc, #124]	@ 0x16580
	str	r0, [r1, #4]
	pop	{r4, r5, pc}
	bl _a016458
	mov	r4, r0
	bl _a016458
	sub	r0, r0, r4
	cmp	r0, r5
	bcc _a016510
	pop	{r4, r5, pc}
	addscs	r0, r8, r0
	andeq	r0, r8, r0
	stmda	r0!, {ip}
	stmda	r0!, {sp}
	/* 16534: bge	0xfeac0fe4 */
	.word 0xAAAAAAAA
	stmda	r0!, {sl, fp, ip}
	/* 1653C: @ <UNDEFINED> instruction: 0xfffd5555 */
	.word 0xFFFD5555
	ldrbpl	r5, [r5, #-1365]	@ 0xfffffaab
	stmda	r0!, {r5, sl, fp, ip}
	stmda	r0!, {r4, r5, sl, fp, ip}
	ldc2l	5, cr5, [r5, #-380]	@ 0xfffffe84
	rsbvs	r7, r8, r8, ror r0
	stmda	r0!, {sl, ip}
	submi	r5, r8, r8, asr r0
	eorcs	r3, r8, r8, lsr r0
	andeq	r1, r8, r8, lsl r0
	/* 16564: @ <UNDEFINED> instruction: 0xf8f8f8f8 */
	.word 0xF8F8F8F8
	stmda	r0!, {r7, r8, ip}
	/* 1656C: tsteq	r1, r1, lsl #2 */
	.word 0x01010101
	stmda	r0!, {fp, ip}
	andscs	r5, r5, r8, asr #15
	addscs	r7, r4, r0, lsr #3
	addscs	r7, r4, ip, asr #21
	addcs	r0, r0, r8, lsr #6
	andscs	r0, r0, r0, lsr #24
	eorseq	ip, r2, r0, lsl #16
	andscs	r5, r5, r1, lsr #16
	addscs	r7, r4, ip, asr #22
	/* 16594: strdeq	lr, [r4], -pc	@ <UNPREDICTABLE> */
	.word 0x0004E1FF
	/* 16598: ldc2l	0, cr12, [lr] */
	.word 0xFCFEC000
	/* 1659C: @ <UNDEFINED> instruction: 0x201645d8 */
	.word 0x201645D8
	addcs	r0, r0, ip, lsr #6
	andeq	lr, r4, r0, lsl #4
	stmda	r0!, {r7, r8, sl, ip, lr}
	/* 165AC: @ <UNDEFINED> instruction: 0xd1b71759 */
	.word 0xD1B71759
	/* 165B0: bge	0xfeac1064 */
	.word 0xAAAAAAAB
	bx	lr

/* ---- f_0165B8 @ 0x0165B8 (168 B) ---- */
	.section .t0165B8,"ax",%progbits
	.global _f0165B8
_f0165B8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r3
	mov	r4, r2
	mov	r5, r1
	mov	r7, r0
	mov	r6, #0
	bl _a01BC78
	mov	r1, #4
	mov	r0, r7
	bl _a01C428
	cmp	r0, #0
	beq _a0165F8
	ldr	r0, [r5, #4]
	cmp	r0, #0
	movne	r6, #13
	bne _a016658
	mov	r1, r5
	mov	r0, r7
	bl _a01BD94
	cmp	r4, #0
	beq _a016614
	mov	r0, r8
	blx	r4
	/* 16614: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	mov	r1, r5
	mov	r0, r7
	bl _a017FE4
	mov	r0, r7
	bl _a016F5C
	mov	r2, #1
	mov	r1, #0
	mov	r0, r7
	bl _a01C3D0
	ldr	r0, [r5, #4]
	cmp	r0, #0
	beq _a016658
	mov	r2, #1
	mov	r1, #4
	mov	r0, r7
	bl _a01C3D0
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016660 @ 0x016660 (108 B) ---- */
	.section .t016660,"ax",%progbits
	.global _f016660
_f016660:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r2
	mov	r4, r1
	mov	r7, r0
	mov	r5, #0
	bl _a01BDD8
	mov	r0, r7
	bl _a016F5C
	mov	r0, r7
	bl _a0181E0
	mov	r2, #0
	mov	r0, r7
	mov	r1, r2
	bl _a01C3D0
	bl _a01C1A0
	cmp	r0, #0
	bne _a0166B4
	mov	r2, #0
	mov	r1, #4
	mov	r0, r7
	bl _a01C3D0
	cmp	r4, #0
	beq _a0166C4
	mov	r0, r6
	blx	r4
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_0166CC @ 0x0166CC (56 B) ---- */
	.section .t0166CC,"ax",%progbits
	.global _f0166CC
_f0166CC:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	mov	r4, #0
	bl _a01BDEC
	mov	r1, r5
	mov	r0, r6
	bl _a0183B8
	mov	r2, #1
	mov	r0, r6
	mov	r1, r2
	bl _a01C3D0
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_016704 @ 0x016704 (156 B) ---- */
	.section .t016704,"ax",%progbits
	.global _f016704
_f016704:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, #0
	mov	r6, r0
	mov	r1, r4
	bl _a01C428
	cmp	r0, #1
	movne	r4, #9
	bne _a016798
	ldrb	r0, [r5]
	cmp	r0, #0
	bne _a016770
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	beq _a016764
	cmp	r6, #0
	moveq	r0, #1
	movne	r0, #0
	mov	r1, #1
	bl _a01C428
	cmp	r0, #1
	movne	r4, #11
	bne _a016798
	b _a016770
	mov	r1, #1
	mov	r0, r6
	b _a016750
	mov	r1, r5
	mov	r0, r6
	bl _a01BE40
	mov	r1, r5
	mov	r0, r6
	bl _a018588
	mov	r2, #1
	mov	r1, #2
	mov	r0, r6
	bl _a01C3D0
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_0167A0 @ 0x0167A0 (108 B) ---- */
	.section .t0167A0,"ax",%progbits
	.global _f0167A0
_f0167A0:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, #0
	mov	r6, r0
	mov	r1, r4
	bl _a01C428
	cmp	r0, #1
	movne	r4, #9
	bne _a016804
	mov	r1, #2
	mov	r0, r6
	bl _a01C428
	cmp	r0, #1
	movne	r4, #10
	bne _a016804
	mov	r1, r5
	mov	r0, r6
	bl _a01BEAC
	mov	r1, r5
	mov	r0, r6
	bl _a018A58
	mov	r2, #1
	mov	r1, #3
	mov	r0, r6
	bl _a01C3D0
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_01680C @ 0x01680C (80 B) ---- */
	.section .t01680C,"ax",%progbits
	.global _f01680C
_f01680C:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, #0
	mov	r6, r0
	mov	r1, r4
	bl _a01C428
	cmp	r0, #1
	movne	r4, #9
	bne _a016854
	mov	r1, #2
	mov	r0, r6
	bl _a01C428
	cmp	r0, #1
	movne	r4, #10
	bne _a016854
	mov	r1, r5
	mov	r0, r6
	bl _a016FA8
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_01685C @ 0x01685C (24 B) ---- */
	.section .t01685C,"ax",%progbits
	.global _f01685C
_f01685C:
	cmp	r0, #0
	cmpne	r0, #1
	beq _a016870
	cmp	r0, #2
	movne	r0, #3
	bx	lr

/* ---- f_016874 @ 0x016874 (176 B) ---- */
	.section .t016874,"ax",%progbits
	.global _f016874
_f016874:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r7, r2
	mov	r5, r1
	mov	r0, r1
	bl _a01685C
	mov	r8, r0
	mov	r4, #0
	mov	r1, r5
	mov	r0, r6
	bl _a01C444
	cmp	r0, #0
	movne	r4, #14
	bne _a01691C
	cmp	r5, #0
	beq _a0168C0
	cmp	r5, #1
	beq _a0168CC
	b _a0168EC
	mov	r1, #1
	mov	r0, r6
	b _a0168DC
	cmp	r6, #0
	mov	r1, #1
	movne	r0, #0
	moveq	r0, #1
	bl _a01C428
	cmp	r0, #1
	movne	r4, #11
	bne _a01691C
	mov	r2, r7
	mov	r1, r8
	mov	r0, r6
	bl _a01BF6C
	mov	r2, r7
	mov	r1, r8
	mov	r0, r6
	bl _a018F8C
	mov	r2, #1
	mov	r1, r5
	mov	r0, r6
	bl _a01C3E8
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016924 @ 0x016924 (96 B) ---- */
	.section .t016924,"ax",%progbits
	.global _f016924
_f016924:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r2
	mov	r8, r1
	mov	r0, r1
	bl _a01685C
	mov	r7, r0
	mov	r4, #0
	mov	r1, r8
	mov	r0, r6
	bl _a01C518
	cmp	r0, #0
	moveq	r4, #14
	beq _a01697C
	mov	r2, r5
	mov	r1, r7
	mov	r0, r6
	bl _a01BFE8
	mov	r2, r5
	mov	r1, r7
	mov	r0, r6
	bl _a0192C0
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016984 @ 0x016984 (96 B) ---- */
	.section .t016984,"ax",%progbits
	.global _f016984
_f016984:
	sub	r0, r0, #3
	cmp	r0, #6
	ldrcc	pc, [pc, r0, lsl #2]
	b _a0169DC
	andscs	r6, r1, ip, lsr #19
	/* 16998: @ <UNDEFINED> instruction: 0x201169b4 */
	.word 0x201169B4
	/* 1699C: @ <UNDEFINED> instruction: 0x201169bc */
	.word 0x201169BC
	andscs	r6, r1, r4, asr #19
	andscs	r6, r1, ip, asr #19
	/* 169A8: @ <UNDEFINED> instruction: 0x201169d4 */
	.word 0x201169D4
	mov	r0, #0
	bx	lr
	mov	r0, #1
	bx	lr
	mov	r0, #2
	bx	lr
	mov	r0, #3
	bx	lr
	mov	r0, #4
	bx	lr
	mov	r0, #5
	bx	lr
	mov	r0, #6
	bx	lr

/* ---- f_0169E4 @ 0x0169E4 (112 B) ---- */
	.section .t0169E4,"ax",%progbits
	.global _f0169E4
_f0169E4:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r6, r2
	mov	r5, r1
	mov	r0, r1
	bl _a016984
	mov	r8, r0
	mov	r4, #0
	mov	r1, r5
	mov	r0, r7
	bl _a01C444
	cmp	r0, #0
	movne	r4, #14
	bne _a016A4C
	mov	r2, r6
	mov	r1, r8
	mov	r0, r7
	bl _a01C030
	mov	r2, r6
	mov	r1, r8
	mov	r0, r7
	bl _a019B2C
	mov	r2, #1
	mov	r1, r5
	mov	r0, r7
	bl _a01C3E8
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016A54 @ 0x016A54 (96 B) ---- */
	.section .t016A54,"ax",%progbits
	.global _f016A54
_f016A54:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r2
	mov	r8, r1
	mov	r0, r1
	bl _a016984
	mov	r7, r0
	mov	r4, #0
	mov	r1, r8
	mov	r0, r6
	bl _a01C518
	cmp	r0, #0
	moveq	r4, #14
	beq _a016AAC
	mov	r2, r5
	mov	r1, r7
	mov	r0, r6
	bl _a01C10C
	mov	r2, r5
	mov	r1, r7
	mov	r0, r6
	bl _a01A090
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016AB4 @ 0x016AB4 (68 B) ---- */
	.section .t016AB4,"ax",%progbits
	.global _f016AB4
_f016AB4:
	push	{r4, r5, r6, r7, r8, lr}
	cmn	r1, #1
	mov	r6, r2
	mov	r5, r1
	mov	r7, r0
	mov	r4, #0
	beq _a016AE0
	bl _a01C4E0
	cmp	r0, #0
	moveq	r4, #14
	beq _a016AF0
	mov	r2, r6
	mov	r1, r5
	mov	r0, r7
	bl _a01A4B0
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016AF8 @ 0x016AF8 (60 B) ---- */
	.section .t016AF8,"ax",%progbits
	.global _f016AF8
_f016AF8:
	push	{r4, r5, r6, lr}
	cmn	r1, #1
	mov	r5, r1
	mov	r6, r0
	mov	r4, #0
	beq _a016B20
	bl _a01C518
	cmp	r0, #0
	moveq	r4, #14
	beq _a016B2C
	mov	r1, r5
	mov	r0, r6
	bl _a01A580
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_016B34 @ 0x016B34 (76 B) ---- */
	.section .t016B34,"ax",%progbits
	.global _f016B34
_f016B34:
	push	{r4, r5, r6, lr}
	cmn	r1, #1
	mov	r5, r1
	mov	r6, r0
	mov	r4, #0
	beq _a016B5C
	bl _a01C4E0
	cmp	r0, #0
	moveq	r4, #14
	beq _a016B78
	mov	r1, r5
	mov	r0, r6
	bl _a01A640
	mov	r2, #0
	mov	r1, r5
	mov	r0, r6
	bl _a01C3E8
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_016B80 @ 0x016B80 (64 B) ---- */
	.section .t016B80,"ax",%progbits
	.global _f016B80
_f016B80:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r7, r0
	mov	r4, #0
	mov	r1, #1
	bl _a01C428
	cmp	r0, #1
	movne	r4, #11
	bne _a016BB8
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl _a01A77C
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016BC0 @ 0x016BC0 (140 B) ---- */
	.section .t016BC0,"ax",%progbits
	.global _f016BC0
_f016BC0:
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldrb	r0, [r1]
	mov	r5, r1
	mov	r4, #0
	cmp	r0, #0
	beq _a016C00
	cmp	r0, #1
	beq _a016C3C
	mov	r1, #4
	mov	r0, r6
	bl _a01C444
	cmp	r0, #0
	moveq	r4, #14
	beq _a016C20
	b _a016C14
	mov	r1, #0
	mov	r0, r6
	bl _a01C444
	cmp	r0, #0
	beq _a016C28
	mov	r1, r5
	mov	r0, r6
	bl _a01A884
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	cmp	r6, #0
	mov	r1, #1
	movne	r0, #0
	moveq	r0, #1
	b _a016C44
	mov	r1, #3
	mov	r0, r6
	bl _a01C444
	b _a016BF0

/* ---- f_016C4C @ 0x016C4C (140 B) ---- */
	.section .t016C4C,"ax",%progbits
	.global _f016C4C
_f016C4C:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	movs	r5, r1
	sub	sp, sp, #12
	mov	r9, r3
	mov	sl, r2
	mov	fp, r0
	ldr	r6, [sp, #56]	@ 0x38
	mov	r4, #0
	ldr	r7, [sp, #52]	@ 0x34
	moveq	r1, #3
	ldr	r8, [sp, #48]	@ 0x30
	movne	r1, #4
	bl _a01C444
	cmp	r0, #0
	moveq	r4, #14
	beq _a016CCC
	cmp	r5, #0
	mov	r0, fp
	movne	r1, #1
	moveq	r1, #0
	bl _a01C2F4
	cmp	r0, #0
	moveq	r4, #8
	beq _a016CCC
	mov	r3, r9
	mov	r2, sl
	mov	r1, r5
	mov	r0, fp
	str	r6, [sp, #8]
	str	r7, [sp, #4]
	str	r8, [sp]
	bl _a01AAF8
	add	sp, sp, #12
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_016CD8 @ 0x016CD8 (108 B) ---- */
	.section .t016CD8,"ax",%progbits
	.global _f016CD8
_f016CD8:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r5, r1
	mov	r6, r3
	mov	r7, r2
	mov	r8, r0
	mov	r4, #0
	moveq	r1, #3
	movne	r1, #4
	bl _a01C444
	cmp	r0, #0
	moveq	r4, #14
	beq _a016D3C
	cmp	r5, #0
	mov	r0, r8
	movne	r1, #1
	moveq	r1, #0
	bl _a01C2F4
	cmp	r0, #0
	moveq	r4, #8
	beq _a016D3C
	mov	r3, r6
	mov	r2, r7
	mov	r1, r5
	mov	r0, r8
	bl _a01ABBC
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016D44 @ 0x016D44 (80 B) ---- */
	.section .t016D44,"ax",%progbits
	.global _f016D44
_f016D44:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r2
	mov	r8, r1
	mov	r0, r1
	bl _a016984
	mov	r7, r0
	mov	r4, #0
	mov	r1, r8
	mov	r0, r6
	bl _a01C444
	cmp	r0, #0
	moveq	r4, #14
	beq _a016D8C
	mov	r2, r5
	mov	r1, r7
	mov	r0, r6
	bl _a01AC60
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016D94 @ 0x016D94 (120 B) ---- */
	.section .t016D94,"ax",%progbits
	.global _f016D94
_f016D94:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r8, r0
	mov	r6, r3
	mov	r7, r2
	mov	r5, r1
	mov	r0, r1
	bl _a016984
	cmp	r5, #7
	mov	r9, r0
	mov	r4, #0
	beq _a016DF0
	mov	r1, r5
	mov	r0, r8
	bl _a01C444
	cmp	r0, #0
	moveq	r4, #14
	beq _a016E04
	mov	r1, r9
	mov	r0, r8
	bl _a01C2F4
	cmp	r0, #1
	moveq	r4, #8
	beq _a016E04
	mov	r3, r6
	mov	r2, r7
	mov	r1, r9
	mov	r0, r8
	bl _a01AE24
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_016E0C @ 0x016E0C (112 B) ---- */
	.section .t016E0C,"ax",%progbits
	.global _f016E0C
_f016E0C:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r7, r0
	mov	r5, r3
	mov	r6, r2
	mov	r9, r1
	mov	r0, r1
	bl _a016984
	mov	r8, r0
	mov	r4, #0
	mov	r1, r9
	mov	r0, r7
	bl _a01C444
	cmp	r0, #0
	moveq	r4, #14
	beq _a016E74
	mov	r1, r8
	mov	r0, r7
	bl _a01C2F4
	cmp	r0, #1
	moveq	r4, #8
	beq _a016E74
	mov	r3, r5
	mov	r2, r6
	mov	r1, r8
	mov	r0, r7
	bl _a01B0CC
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_016E7C @ 0x016E7C (80 B) ---- */
	.section .t016E7C,"ax",%progbits
	.global _f016E7C
_f016E7C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r2
	mov	r8, r1
	mov	r0, r1
	bl _a016984
	mov	r7, r0
	mov	r4, #0
	mov	r1, r8
	mov	r0, r6
	bl _a01C444
	cmp	r0, #0
	moveq	r4, #14
	beq _a016EC4
	mov	r2, r5
	mov	r1, r7
	mov	r0, r6
	bl _a01B1DC
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_016ECC @ 0x016ECC (56 B) ---- */
	.section .t016ECC,"ax",%progbits
	.global _f016ECC
_f016ECC:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	mov	r4, #0
	mov	r1, #3
	bl _a01C428
	cmp	r0, #1
	movne	r4, #12
	bne _a016EFC
	mov	r1, r5
	mov	r0, r6
	bl _a01B2E4
	mov	r0, r4
	pop	{r4, r5, r6, pc}

/* ---- f_016F04 @ 0x016F04 (88 B) ---- */
	.section .t016F04,"ax",%progbits
	.global _f016F04
_f016F04:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r7, r0
	mov	r4, #0
	mov	r1, #3
	bl _a01C428
	cmp	r0, #1
	movne	r4, #12
	bne _a016F3C
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl _a01B548
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	rsb	r2, r0, r0, lsl #3
	add	r0, r2, r0, lsl #4
	ldr	r2, [pc, #2012]	@ 0x17730
	add	r0, r2, r0, lsl #2
	ldr	r0, [r0, r1, lsl #2]
	bx	lr

/* ---- f_016F5C @ 0x016F5C (76 B) ---- */
	.section .t016F5C,"ax",%progbits
	.global _f016F5C
_f016F5C:
	ldr	r1, [pc, #2000]	@ 0x17734
	rsb	ip, r0, r0, lsl #3
	add	r2, r1, r0, lsl #5
	add	r0, ip, r0, lsl #4
	ldr	ip, [pc, #1988]	@ 0x17738
	mov	r1, #0
	mov	r3, r1
	add	r0, ip, r0, lsl #2
	str	r3, [r0, r1, lsl #2]
	add	r1, r1, #1
	cmp	r1, #23
	blt _a016F7C
	ldr	r0, [r2, #12]
	str	r3, [r0]
	ldr	r0, [r2, #16]
	str	r3, [r0]
	ldr	r0, [r2, #20]
	str	r3, [r0]
	bx	lr

/* ---- f_016FA8 @ 0x016FA8 (412 B) ---- */
	.section .t016FA8,"ax",%progbits
	.global _f016FA8
_f016FA8:
	push	{r4, r5, r6, r7}
	ldrb	ip, [r1]
	ldr	r3, [pc, #1916]	@ 0x17734
	cmp	ip, #8
	add	r2, r3, r0, lsl #5
	bcs _a01708C
	ldr	r3, [r3, r0, lsl #5]
	ldr	r2, [r2, #12]
	rsb	r6, r0, r0, lsl #3
	ldr	r4, [pc, #1896]	@ 0x1773c
	add	r6, r6, r0, lsl #4
	ldr	r7, [pc, #1884]	@ 0x17738
	ldr	r5, [r1, #4]
	add	r6, r7, r6, lsl #2
	ldr	r4, [r4, ip, lsl #2]
	str	r5, [r6, ip, lsl #2]
	ldr	ip, [r1, #4]
	cmp	ip, #0
	beq _a017124
	ldr	ip, [r2]
	tst	ip, r4
	bne _a017014
	ldr	ip, [r2]
	orr	ip, ip, r4
	str	ip, [r2]
	ldr	r2, [r2]
	str	r2, [r3]
	add	ip, r0, r0, lsl #5
	ldrb	r3, [r1]
	ldr	r2, [pc, #1820]	@ 0x17740
	cmp	r3, #3
	add	r2, r2, ip, lsl #4
	beq _a0170A4
	add	ip, r0, r0, lsl #2
	ldr	r4, [pc, #1804]	@ 0x17744
	add	ip, ip, r0, lsl #6
	cmp	r3, #9
	add	r0, r4, ip, lsl #3
	beq _a0170DC
	cmp	r3, #16
	beq _a017100
	cmp	r3, #19
	bne _a017084
	ldr	r0, [r2, #520]	@ 0x208
	ldr	r2, [r2, #440]	@ 0x1b8
	ldr	r3, [r0]
	bfc	r3, #0, #11
	str	r3, [r0]
	ldr	r3, [r0]
	ldrh	r1, [r1, #8]
	orr	r1, r1, r3
	str	r1, [r0]
	ldr	r0, [r2]
	orr	r0, r0, #16
	str	r0, [r2]
	pop	{r4, r5, r6, r7}
	bx	lr
	cmp	ip, #16
	ldrcc	r3, [r2, #4]
	ldrcc	r2, [r2, #16]
	ldrcs	r3, [r2, #8]
	ldrcs	r2, [r2, #20]
	b _a016FC8
	ldr	r0, [r2, #344]	@ 0x158
	ldr	r2, [r2, #264]	@ 0x108
	ldr	r3, [r0]
	bfc	r3, #0, #11
	str	r3, [r0]
	ldr	r3, [r0]
	ldrh	r1, [r1, #8]
	orr	r1, r1, r3
	str	r1, [r0]
	ldr	r0, [r2]
	orr	r0, r0, #16
	str	r0, [r2]
	pop	{r4, r5, r6, r7}
	bx	lr
	ldrh	r1, [r1, #8]
	ldr	r2, [r0, #40]	@ 0x28
	ldr	r0, [r4, ip, lsl #3]
	strh	r1, [r2]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	pop	{r4, r5, r6, r7}
	bx	lr
	ldrh	r1, [r1, #8]
	ldr	r2, [r0, #224]	@ 0xe0
	ldr	r0, [r0, #184]	@ 0xb8
	strh	r1, [r2]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	pop	{r4, r5, r6, r7}
	bx	lr
	ldr	r0, [r2]
	bic	r0, r0, r4
	str	r0, [r2]
	ldr	r0, [r2]
	str	r0, [r3]
	pop	{r4, r5, r6, r7}
	bx	lr
	ldr	r0, [pc, #1516]	@ 0x17734

/* ---- f_017144 @ 0x017144 (80 B) ---- */
	.section .t017144,"ax",%progbits
	.global _f017144
_f017144:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	ldr	r0, [r0, #12]
	ldr	r5, [r0]
	tst	r5, #1
	beq _a01718C
	ldr	r0, [r4]
	tst	r0, #1
	beq _a01718C
	bic	r0, r5, #1
	str	r0, [r4]
	ldr	r0, [pc, #1472]	@ 0x17738
	ldr	r1, [r0]
	cmp	r1, #0
	beq _a017188
	mov	r0, #0
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #1436]	@ 0x17734

/* ---- f_017194 @ 0x017194 (80 B) ---- */
	.section .t017194,"ax",%progbits
	.global _f017194
_f017194:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	ldr	r0, [r0, #12]
	ldr	r5, [r0]
	tst	r5, #16
	beq _a0171DC
	ldr	r0, [r4]
	tst	r0, #16
	beq _a0171DC
	bic	r0, r5, #16
	str	r0, [r4]
	ldr	r0, [pc, #1392]	@ 0x17738
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq _a0171D8
	mov	r0, #1
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #1356]	@ 0x17734

/* ---- f_0171E4 @ 0x0171E4 (80 B) ---- */
	.section .t0171E4,"ax",%progbits
	.global _f0171E4
_f0171E4:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	ldr	r0, [r0, #12]
	ldr	r5, [r0]
	tst	r5, #256	@ 0x100
	beq _a01722C
	ldr	r0, [r4]
	tst	r0, #256	@ 0x100
	beq _a01722C
	bic	r0, r5, #256	@ 0x100
	str	r0, [r4]
	ldr	r0, [pc, #1312]	@ 0x17738
	ldr	r1, [r0, #8]
	cmp	r1, #0
	beq _a017228
	mov	r0, #2
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #1276]	@ 0x17734

/* ---- f_017234 @ 0x017234 (80 B) ---- */
	.section .t017234,"ax",%progbits
	.global _f017234
_f017234:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	ldr	r0, [r0, #12]
	ldr	r5, [r0]
	tst	r5, #4096	@ 0x1000
	beq _a01727C
	ldr	r0, [r4]
	tst	r0, #4096	@ 0x1000
	beq _a01727C
	bic	r0, r5, #4096	@ 0x1000
	str	r0, [r4]
	ldr	r0, [pc, #1232]	@ 0x17738
	ldr	r1, [r0, #12]
	cmp	r1, #0
	beq _a017278
	mov	r0, #3
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #1196]	@ 0x17734

/* ---- f_017284 @ 0x017284 (80 B) ---- */
	.section .t017284,"ax",%progbits
	.global _f017284
_f017284:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	ldr	r0, [r0, #12]
	ldr	r5, [r0]
	tst	r5, #65536	@ 0x10000
	beq _a0172CC
	ldr	r0, [r4]
	tst	r0, #65536	@ 0x10000
	beq _a0172CC
	bic	r0, r5, #65536	@ 0x10000
	str	r0, [r4]
	ldr	r0, [pc, #1152]	@ 0x17738
	ldr	r1, [r0, #16]
	cmp	r1, #0
	beq _a0172C8
	mov	r0, #4
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #1116]	@ 0x17734

/* ---- f_0172D4 @ 0x0172D4 (80 B) ---- */
	.section .t0172D4,"ax",%progbits
	.global _f0172D4
_f0172D4:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	ldr	r0, [r0, #12]
	ldr	r5, [r0]
	tst	r5, #1048576	@ 0x100000
	beq _a01731C
	ldr	r0, [r4]
	tst	r0, #1048576	@ 0x100000
	beq _a01731C
	bic	r0, r5, #1048576	@ 0x100000
	str	r0, [r4]
	ldr	r0, [pc, #1072]	@ 0x17738
	ldr	r1, [r0, #20]
	cmp	r1, #0
	beq _a017318
	mov	r0, #5
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #1036]	@ 0x17734

/* ---- f_017324 @ 0x017324 (80 B) ---- */
	.section .t017324,"ax",%progbits
	.global _f017324
_f017324:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	ldr	r0, [r0, #12]
	ldr	r5, [r0]
	tst	r5, #16777216	@ 0x1000000
	beq _a01736C
	ldr	r0, [r4]
	tst	r0, #16777216	@ 0x1000000
	beq _a01736C
	bic	r0, r5, #16777216	@ 0x1000000
	str	r0, [r4]
	ldr	r0, [pc, #992]	@ 0x17738
	ldr	r1, [r0, #24]
	cmp	r1, #0
	beq _a017368
	mov	r0, #6
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #956]	@ 0x17734

/* ---- f_017374 @ 0x017374 (80 B) ---- */
	.section .t017374,"ax",%progbits
	.global _f017374
_f017374:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	ldr	r0, [r0, #12]
	ldr	r5, [r0]
	tst	r5, #268435456	@ 0x10000000
	beq _a0173BC
	ldr	r0, [r4]
	tst	r0, #268435456	@ 0x10000000
	beq _a0173BC
	bic	r0, r5, #268435456	@ 0x10000000
	str	r0, [r4]
	ldr	r0, [pc, #912]	@ 0x17738
	ldr	r1, [r0, #28]
	cmp	r1, #0
	beq _a0173B8
	mov	r0, #7
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #876]	@ 0x17734

/* ---- f_0173C4 @ 0x0173C4 (80 B) ---- */
	.section .t0173C4,"ax",%progbits
	.global _f0173C4
_f0173C4:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #4]
	ldr	r0, [r0, #16]
	ldr	r5, [r0]
	tst	r5, #1
	beq _a01740C
	ldr	r0, [r4]
	tst	r0, #1
	beq _a01740C
	bic	r0, r5, #1
	str	r0, [r4]
	ldr	r0, [pc, #832]	@ 0x17738
	ldr	r1, [r0, #32]
	cmp	r1, #0
	beq _a017408
	mov	r0, #8
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #796]	@ 0x17734

/* ---- f_017414 @ 0x017414 (80 B) ---- */
	.section .t017414,"ax",%progbits
	.global _f017414
_f017414:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #4]
	ldr	r0, [r0, #16]
	ldr	r5, [r0]
	tst	r5, #16
	beq _a01745C
	ldr	r0, [r4]
	tst	r0, #16
	beq _a01745C
	bic	r0, r5, #16
	str	r0, [r4]
	ldr	r0, [pc, #752]	@ 0x17738
	ldr	r1, [r0, #36]	@ 0x24
	cmp	r1, #0
	beq _a017458
	mov	r0, #9
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #716]	@ 0x17734

/* ---- f_017464 @ 0x017464 (80 B) ---- */
	.section .t017464,"ax",%progbits
	.global _f017464
_f017464:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #4]
	ldr	r0, [r0, #16]
	ldr	r5, [r0]
	tst	r5, #256	@ 0x100
	beq _a0174AC
	ldr	r0, [r4]
	tst	r0, #256	@ 0x100
	beq _a0174AC
	bic	r0, r5, #256	@ 0x100
	str	r0, [r4]
	ldr	r0, [pc, #672]	@ 0x17738
	ldr	r1, [r0, #40]	@ 0x28
	cmp	r1, #0
	beq _a0174A8
	mov	r0, #10
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #636]	@ 0x17734

/* ---- f_0174B4 @ 0x0174B4 (80 B) ---- */
	.section .t0174B4,"ax",%progbits
	.global _f0174B4
_f0174B4:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #4]
	ldr	r0, [r0, #16]
	ldr	r5, [r0]
	tst	r5, #4096	@ 0x1000
	beq _a0174FC
	ldr	r0, [r4]
	tst	r0, #4096	@ 0x1000
	beq _a0174FC
	bic	r0, r5, #4096	@ 0x1000
	str	r0, [r4]
	ldr	r0, [pc, #592]	@ 0x17738
	ldr	r1, [r0, #44]	@ 0x2c
	cmp	r1, #0
	beq _a0174F8
	mov	r0, #11
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #556]	@ 0x17734

/* ---- f_017504 @ 0x017504 (80 B) ---- */
	.section .t017504,"ax",%progbits
	.global _f017504
_f017504:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #4]
	ldr	r0, [r0, #16]
	ldr	r5, [r0]
	tst	r5, #65536	@ 0x10000
	beq _a01754C
	ldr	r0, [r4]
	tst	r0, #65536	@ 0x10000
	beq _a01754C
	bic	r0, r5, #65536	@ 0x10000
	str	r0, [r4]
	ldr	r0, [pc, #512]	@ 0x17738
	ldr	r1, [r0, #48]	@ 0x30
	cmp	r1, #0
	beq _a017548
	mov	r0, #12
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #476]	@ 0x17734

/* ---- f_017554 @ 0x017554 (80 B) ---- */
	.section .t017554,"ax",%progbits
	.global _f017554
_f017554:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #4]
	ldr	r0, [r0, #16]
	ldr	r5, [r0]
	tst	r5, #1048576	@ 0x100000
	beq _a01759C
	ldr	r0, [r4]
	tst	r0, #1048576	@ 0x100000
	beq _a01759C
	bic	r0, r5, #1048576	@ 0x100000
	str	r0, [r4]
	ldr	r0, [pc, #432]	@ 0x17738
	ldr	r1, [r0, #52]	@ 0x34
	cmp	r1, #0
	beq _a017598
	mov	r0, #13
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #396]	@ 0x17734

/* ---- f_0175A4 @ 0x0175A4 (80 B) ---- */
	.section .t0175A4,"ax",%progbits
	.global _f0175A4
_f0175A4:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #4]
	ldr	r0, [r0, #16]
	ldr	r5, [r0]
	tst	r5, #16777216	@ 0x1000000
	beq _a0175EC
	ldr	r0, [r4]
	tst	r0, #16777216	@ 0x1000000
	beq _a0175EC
	bic	r0, r5, #16777216	@ 0x1000000
	str	r0, [r4]
	ldr	r0, [pc, #352]	@ 0x17738
	ldr	r1, [r0, #56]	@ 0x38
	cmp	r1, #0
	beq _a0175E8
	mov	r0, #14
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #316]	@ 0x17734

/* ---- f_0175F4 @ 0x0175F4 (80 B) ---- */
	.section .t0175F4,"ax",%progbits
	.global _f0175F4
_f0175F4:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #4]
	ldr	r0, [r0, #16]
	ldr	r5, [r0]
	tst	r5, #268435456	@ 0x10000000
	beq _a01763C
	ldr	r0, [r4]
	tst	r0, #268435456	@ 0x10000000
	beq _a01763C
	bic	r0, r5, #268435456	@ 0x10000000
	str	r0, [r4]
	ldr	r0, [pc, #272]	@ 0x17738
	ldr	r1, [r0, #60]	@ 0x3c
	cmp	r1, #0
	beq _a017638
	mov	r0, #15
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #236]	@ 0x17734

/* ---- f_017644 @ 0x017644 (80 B) ---- */
	.section .t017644,"ax",%progbits
	.global _f017644
_f017644:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #8]
	ldr	r0, [r0, #20]
	ldr	r5, [r0]
	tst	r5, #1
	beq _a01768C
	ldr	r0, [r4]
	tst	r0, #1
	beq _a01768C
	bic	r0, r5, #1
	str	r0, [r4]
	ldr	r0, [pc, #192]	@ 0x17738
	ldr	r1, [r0, #64]	@ 0x40
	cmp	r1, #0
	beq _a017688
	mov	r0, #16
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #156]	@ 0x17734

/* ---- f_017694 @ 0x017694 (80 B) ---- */
	.section .t017694,"ax",%progbits
	.global _f017694
_f017694:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #8]
	ldr	r0, [r0, #20]
	ldr	r5, [r0]
	tst	r5, #16
	beq _a0176DC
	ldr	r0, [r4]
	tst	r0, #16
	beq _a0176DC
	bic	r0, r5, #16
	str	r0, [r4]
	ldr	r0, [pc, #112]	@ 0x17738
	ldr	r1, [r0, #68]	@ 0x44
	cmp	r1, #0
	beq _a0176D8
	mov	r0, #17
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #76]	@ 0x17734

/* ---- f_0176E4 @ 0x0176E4 (104 B) ---- */
	.section .t0176E4,"ax",%progbits
	.global _f0176E4
_f0176E4:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #8]
	ldr	r0, [r0, #20]
	ldr	r5, [r0]
	tst	r5, #256	@ 0x100
	beq _a01772C
	ldr	r0, [r4]
	tst	r0, #256	@ 0x100
	beq _a01772C
	bic	r0, r5, #256	@ 0x100
	str	r0, [r4]
	ldr	r0, [pc, #32]	@ 0x17738
	ldr	r1, [r0, #72]	@ 0x48
	cmp	r1, #0
	beq _a017728
	mov	r0, #18
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	andscs	r4, r6, ip, ror #11
	andscs	r5, r6, r8, lsr #11
	addscs	r7, r4, ip, asr #23
	andscs	r4, r6, r4, lsr #13
	andscs	r4, r6, r8, lsr lr
	andscs	r4, r6, r8, asr r8
	ldr	r0, [pc, #-28]	@ 0x17734

/* ---- f_01774C @ 0x01774C (80 B) ---- */
	.section .t01774C,"ax",%progbits
	.global _f01774C
_f01774C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #8]
	ldr	r0, [r0, #20]
	ldr	r5, [r0]
	tst	r5, #4096	@ 0x1000
	beq _a017794
	ldr	r0, [r4]
	tst	r0, #4096	@ 0x1000
	beq _a017794
	bic	r0, r5, #4096	@ 0x1000
	str	r0, [r4]
	ldr	r0, [pc, #-72]	@ 0x17738
	ldr	r1, [r0, #76]	@ 0x4c
	cmp	r1, #0
	beq _a017790
	mov	r0, #19
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-108]	@ 0x17734

/* ---- f_01779C @ 0x01779C (80 B) ---- */
	.section .t01779C,"ax",%progbits
	.global _f01779C
_f01779C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #8]
	ldr	r0, [r0, #20]
	ldr	r5, [r0]
	tst	r5, #65536	@ 0x10000
	beq _a0177E4
	ldr	r0, [r4]
	tst	r0, #65536	@ 0x10000
	beq _a0177E4
	bic	r0, r5, #65536	@ 0x10000
	str	r0, [r4]
	ldr	r0, [pc, #-152]	@ 0x17738
	ldr	r1, [r0, #80]	@ 0x50
	cmp	r1, #0
	beq _a0177E0
	mov	r0, #20
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-188]	@ 0x17734

/* ---- f_0177EC @ 0x0177EC (80 B) ---- */
	.section .t0177EC,"ax",%progbits
	.global _f0177EC
_f0177EC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #8]
	ldr	r0, [r0, #20]
	ldr	r5, [r0]
	tst	r5, #1048576	@ 0x100000
	beq _a017834
	ldr	r0, [r4]
	tst	r0, #1048576	@ 0x100000
	beq _a017834
	bic	r0, r5, #1048576	@ 0x100000
	str	r0, [r4]
	ldr	r0, [pc, #-232]	@ 0x17738
	ldr	r1, [r0, #84]	@ 0x54
	cmp	r1, #0
	beq _a017830
	mov	r0, #21
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-268]	@ 0x17734

/* ---- f_01783C @ 0x01783C (80 B) ---- */
	.section .t01783C,"ax",%progbits
	.global _f01783C
_f01783C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #8]
	ldr	r0, [r0, #20]
	ldr	r5, [r0]
	tst	r5, #16777216	@ 0x1000000
	beq _a017884
	ldr	r0, [r4]
	tst	r0, #16777216	@ 0x1000000
	beq _a017884
	bic	r0, r5, #16777216	@ 0x1000000
	str	r0, [r4]
	ldr	r0, [pc, #-312]	@ 0x17738
	ldr	r1, [r0, #88]	@ 0x58
	cmp	r1, #0
	beq _a017880
	mov	r0, #22
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-348]	@ 0x17734

/* ---- f_01788C @ 0x01788C (80 B) ---- */
	.section .t01788C,"ax",%progbits
	.global _f01788C
_f01788C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #32]
	ldr	r0, [r0, #44]	@ 0x2c
	ldr	r5, [r0]
	tst	r5, #1
	beq _a0178D4
	ldr	r0, [r4]
	tst	r0, #1
	beq _a0178D4
	bic	r0, r5, #1
	str	r0, [r4]
	ldr	r0, [pc, #-392]	@ 0x17738
	ldr	r1, [r0, #92]	@ 0x5c
	cmp	r1, #0
	beq _a0178D0
	mov	r0, #0
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-428]	@ 0x17734

/* ---- f_0178DC @ 0x0178DC (80 B) ---- */
	.section .t0178DC,"ax",%progbits
	.global _f0178DC
_f0178DC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #32]
	ldr	r0, [r0, #44]	@ 0x2c
	ldr	r5, [r0]
	tst	r5, #16
	beq _a017924
	ldr	r0, [r4]
	tst	r0, #16
	beq _a017924
	bic	r0, r5, #16
	str	r0, [r4]
	ldr	r0, [pc, #-472]	@ 0x17738
	ldr	r1, [r0, #96]	@ 0x60
	cmp	r1, #0
	beq _a017920
	mov	r0, #1
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-508]	@ 0x17734

/* ---- f_01792C @ 0x01792C (80 B) ---- */
	.section .t01792C,"ax",%progbits
	.global _f01792C
_f01792C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #32]
	ldr	r0, [r0, #44]	@ 0x2c
	ldr	r5, [r0]
	tst	r5, #256	@ 0x100
	beq _a017974
	ldr	r0, [r4]
	tst	r0, #256	@ 0x100
	beq _a017974
	bic	r0, r5, #256	@ 0x100
	str	r0, [r4]
	ldr	r0, [pc, #-552]	@ 0x17738
	ldr	r1, [r0, #100]	@ 0x64
	cmp	r1, #0
	beq _a017970
	mov	r0, #2
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-588]	@ 0x17734

/* ---- f_01797C @ 0x01797C (80 B) ---- */
	.section .t01797C,"ax",%progbits
	.global _f01797C
_f01797C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #32]
	ldr	r0, [r0, #44]	@ 0x2c
	ldr	r5, [r0]
	tst	r5, #4096	@ 0x1000
	beq _a0179C4
	ldr	r0, [r4]
	tst	r0, #4096	@ 0x1000
	beq _a0179C4
	bic	r0, r5, #4096	@ 0x1000
	str	r0, [r4]
	ldr	r0, [pc, #-632]	@ 0x17738
	ldr	r1, [r0, #104]	@ 0x68
	cmp	r1, #0
	beq _a0179C0
	mov	r0, #3
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-668]	@ 0x17734

/* ---- f_0179CC @ 0x0179CC (80 B) ---- */
	.section .t0179CC,"ax",%progbits
	.global _f0179CC
_f0179CC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #32]
	ldr	r0, [r0, #44]	@ 0x2c
	ldr	r5, [r0]
	tst	r5, #65536	@ 0x10000
	beq _a017A14
	ldr	r0, [r4]
	tst	r0, #65536	@ 0x10000
	beq _a017A14
	bic	r0, r5, #65536	@ 0x10000
	str	r0, [r4]
	ldr	r0, [pc, #-712]	@ 0x17738
	ldr	r1, [r0, #108]	@ 0x6c
	cmp	r1, #0
	beq _a017A10
	mov	r0, #4
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-748]	@ 0x17734

/* ---- f_017A1C @ 0x017A1C (80 B) ---- */
	.section .t017A1C,"ax",%progbits
	.global _f017A1C
_f017A1C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #32]
	ldr	r0, [r0, #44]	@ 0x2c
	ldr	r5, [r0]
	tst	r5, #1048576	@ 0x100000
	beq _a017A64
	ldr	r0, [r4]
	tst	r0, #1048576	@ 0x100000
	beq _a017A64
	bic	r0, r5, #1048576	@ 0x100000
	str	r0, [r4]
	ldr	r0, [pc, #-792]	@ 0x17738
	ldr	r1, [r0, #112]	@ 0x70
	cmp	r1, #0
	beq _a017A60
	mov	r0, #5
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-828]	@ 0x17734

/* ---- f_017A6C @ 0x017A6C (80 B) ---- */
	.section .t017A6C,"ax",%progbits
	.global _f017A6C
_f017A6C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #32]
	ldr	r0, [r0, #44]	@ 0x2c
	ldr	r5, [r0]
	tst	r5, #16777216	@ 0x1000000
	beq _a017AB4
	ldr	r0, [r4]
	tst	r0, #16777216	@ 0x1000000
	beq _a017AB4
	bic	r0, r5, #16777216	@ 0x1000000
	str	r0, [r4]
	ldr	r0, [pc, #-872]	@ 0x17738
	ldr	r1, [r0, #116]	@ 0x74
	cmp	r1, #0
	beq _a017AB0
	mov	r0, #6
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-908]	@ 0x17734

/* ---- f_017ABC @ 0x017ABC (80 B) ---- */
	.section .t017ABC,"ax",%progbits
	.global _f017ABC
_f017ABC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #32]
	ldr	r0, [r0, #44]	@ 0x2c
	ldr	r5, [r0]
	tst	r5, #268435456	@ 0x10000000
	beq _a017B04
	ldr	r0, [r4]
	tst	r0, #268435456	@ 0x10000000
	beq _a017B04
	bic	r0, r5, #268435456	@ 0x10000000
	str	r0, [r4]
	ldr	r0, [pc, #-952]	@ 0x17738
	ldr	r1, [r0, #120]	@ 0x78
	cmp	r1, #0
	beq _a017B00
	mov	r0, #7
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-988]	@ 0x17734

/* ---- f_017B0C @ 0x017B0C (80 B) ---- */
	.section .t017B0C,"ax",%progbits
	.global _f017B0C
_f017B0C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #36]	@ 0x24
	ldr	r0, [r0, #48]	@ 0x30
	ldr	r5, [r0]
	tst	r5, #1
	beq _a017B54
	ldr	r0, [r4]
	tst	r0, #1
	beq _a017B54
	bic	r0, r5, #1
	str	r0, [r4]
	ldr	r0, [pc, #-1032]	@ 0x17738
	ldr	r1, [r0, #124]	@ 0x7c
	cmp	r1, #0
	beq _a017B50
	mov	r0, #8
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1068]	@ 0x17734

/* ---- f_017B5C @ 0x017B5C (80 B) ---- */
	.section .t017B5C,"ax",%progbits
	.global _f017B5C
_f017B5C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #36]	@ 0x24
	ldr	r0, [r0, #48]	@ 0x30
	ldr	r5, [r0]
	tst	r5, #16
	beq _a017BA4
	ldr	r0, [r4]
	tst	r0, #16
	beq _a017BA4
	bic	r0, r5, #16
	str	r0, [r4]
	ldr	r0, [pc, #-1112]	@ 0x17738
	ldr	r1, [r0, #128]	@ 0x80
	cmp	r1, #0
	beq _a017BA0
	mov	r0, #9
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1148]	@ 0x17734

/* ---- f_017BAC @ 0x017BAC (80 B) ---- */
	.section .t017BAC,"ax",%progbits
	.global _f017BAC
_f017BAC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #36]	@ 0x24
	ldr	r0, [r0, #48]	@ 0x30
	ldr	r5, [r0]
	tst	r5, #256	@ 0x100
	beq _a017BF4
	ldr	r0, [r4]
	tst	r0, #256	@ 0x100
	beq _a017BF4
	bic	r0, r5, #256	@ 0x100
	str	r0, [r4]
	ldr	r0, [pc, #-1192]	@ 0x17738
	ldr	r1, [r0, #132]	@ 0x84
	cmp	r1, #0
	beq _a017BF0
	mov	r0, #10
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1228]	@ 0x17734

/* ---- f_017BFC @ 0x017BFC (80 B) ---- */
	.section .t017BFC,"ax",%progbits
	.global _f017BFC
_f017BFC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #36]	@ 0x24
	ldr	r0, [r0, #48]	@ 0x30
	ldr	r5, [r0]
	tst	r5, #4096	@ 0x1000
	beq _a017C44
	ldr	r0, [r4]
	tst	r0, #4096	@ 0x1000
	beq _a017C44
	bic	r0, r5, #4096	@ 0x1000
	str	r0, [r4]
	ldr	r0, [pc, #-1272]	@ 0x17738
	ldr	r1, [r0, #136]	@ 0x88
	cmp	r1, #0
	beq _a017C40
	mov	r0, #11
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1308]	@ 0x17734

/* ---- f_017C4C @ 0x017C4C (80 B) ---- */
	.section .t017C4C,"ax",%progbits
	.global _f017C4C
_f017C4C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #36]	@ 0x24
	ldr	r0, [r0, #48]	@ 0x30
	ldr	r5, [r0]
	tst	r5, #65536	@ 0x10000
	beq _a017C94
	ldr	r0, [r4]
	tst	r0, #65536	@ 0x10000
	beq _a017C94
	bic	r0, r5, #65536	@ 0x10000
	str	r0, [r4]
	ldr	r0, [pc, #-1352]	@ 0x17738
	ldr	r1, [r0, #140]	@ 0x8c
	cmp	r1, #0
	beq _a017C90
	mov	r0, #12
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1388]	@ 0x17734

/* ---- f_017C9C @ 0x017C9C (80 B) ---- */
	.section .t017C9C,"ax",%progbits
	.global _f017C9C
_f017C9C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #36]	@ 0x24
	ldr	r0, [r0, #48]	@ 0x30
	ldr	r5, [r0]
	tst	r5, #1048576	@ 0x100000
	beq _a017CE4
	ldr	r0, [r4]
	tst	r0, #1048576	@ 0x100000
	beq _a017CE4
	bic	r0, r5, #1048576	@ 0x100000
	str	r0, [r4]
	ldr	r0, [pc, #-1432]	@ 0x17738
	ldr	r1, [r0, #144]	@ 0x90
	cmp	r1, #0
	beq _a017CE0
	mov	r0, #13
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1468]	@ 0x17734

/* ---- f_017CEC @ 0x017CEC (80 B) ---- */
	.section .t017CEC,"ax",%progbits
	.global _f017CEC
_f017CEC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #36]	@ 0x24
	ldr	r0, [r0, #48]	@ 0x30
	ldr	r5, [r0]
	tst	r5, #16777216	@ 0x1000000
	beq _a017D34
	ldr	r0, [r4]
	tst	r0, #16777216	@ 0x1000000
	beq _a017D34
	bic	r0, r5, #16777216	@ 0x1000000
	str	r0, [r4]
	ldr	r0, [pc, #-1512]	@ 0x17738
	ldr	r1, [r0, #148]	@ 0x94
	cmp	r1, #0
	beq _a017D30
	mov	r0, #14
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1548]	@ 0x17734

/* ---- f_017D3C @ 0x017D3C (80 B) ---- */
	.section .t017D3C,"ax",%progbits
	.global _f017D3C
_f017D3C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #36]	@ 0x24
	ldr	r0, [r0, #48]	@ 0x30
	ldr	r5, [r0]
	tst	r5, #268435456	@ 0x10000000
	beq _a017D84
	ldr	r0, [r4]
	tst	r0, #268435456	@ 0x10000000
	beq _a017D84
	bic	r0, r5, #268435456	@ 0x10000000
	str	r0, [r4]
	ldr	r0, [pc, #-1592]	@ 0x17738
	ldr	r1, [r0, #152]	@ 0x98
	cmp	r1, #0
	beq _a017D80
	mov	r0, #15
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1628]	@ 0x17734

/* ---- f_017D8C @ 0x017D8C (80 B) ---- */
	.section .t017D8C,"ax",%progbits
	.global _f017D8C
_f017D8C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #40]	@ 0x28
	ldr	r0, [r0, #52]	@ 0x34
	ldr	r5, [r0]
	tst	r5, #1
	beq _a017DD4
	ldr	r0, [r4]
	tst	r0, #1
	beq _a017DD4
	bic	r0, r5, #1
	str	r0, [r4]
	ldr	r0, [pc, #-1672]	@ 0x17738
	ldr	r1, [r0, #156]	@ 0x9c
	cmp	r1, #0
	beq _a017DD0
	mov	r0, #16
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1708]	@ 0x17734

/* ---- f_017DDC @ 0x017DDC (80 B) ---- */
	.section .t017DDC,"ax",%progbits
	.global _f017DDC
_f017DDC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #40]	@ 0x28
	ldr	r0, [r0, #52]	@ 0x34
	ldr	r5, [r0]
	tst	r5, #16
	beq _a017E24
	ldr	r0, [r4]
	tst	r0, #16
	beq _a017E24
	bic	r0, r5, #16
	str	r0, [r4]
	ldr	r0, [pc, #-1752]	@ 0x17738
	ldr	r1, [r0, #160]	@ 0xa0
	cmp	r1, #0
	beq _a017E20
	mov	r0, #17
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1788]	@ 0x17734

/* ---- f_017E2C @ 0x017E2C (80 B) ---- */
	.section .t017E2C,"ax",%progbits
	.global _f017E2C
_f017E2C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #40]	@ 0x28
	ldr	r0, [r0, #52]	@ 0x34
	ldr	r5, [r0]
	tst	r5, #256	@ 0x100
	beq _a017E74
	ldr	r0, [r4]
	tst	r0, #256	@ 0x100
	beq _a017E74
	bic	r0, r5, #256	@ 0x100
	str	r0, [r4]
	ldr	r0, [pc, #-1832]	@ 0x17738
	ldr	r1, [r0, #164]	@ 0xa4
	cmp	r1, #0
	beq _a017E70
	mov	r0, #18
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1868]	@ 0x17734

/* ---- f_017E7C @ 0x017E7C (80 B) ---- */
	.section .t017E7C,"ax",%progbits
	.global _f017E7C
_f017E7C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #40]	@ 0x28
	ldr	r0, [r0, #52]	@ 0x34
	ldr	r5, [r0]
	tst	r5, #4096	@ 0x1000
	beq _a017EC4
	ldr	r0, [r4]
	tst	r0, #4096	@ 0x1000
	beq _a017EC4
	bic	r0, r5, #4096	@ 0x1000
	str	r0, [r4]
	ldr	r0, [pc, #-1912]	@ 0x17738
	ldr	r1, [r0, #168]	@ 0xa8
	cmp	r1, #0
	beq _a017EC0
	mov	r0, #19
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-1948]	@ 0x17734

/* ---- f_017ECC @ 0x017ECC (80 B) ---- */
	.section .t017ECC,"ax",%progbits
	.global _f017ECC
_f017ECC:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #40]	@ 0x28
	ldr	r0, [r0, #52]	@ 0x34
	ldr	r5, [r0]
	tst	r5, #65536	@ 0x10000
	beq _a017F14
	ldr	r0, [r4]
	tst	r0, #65536	@ 0x10000
	beq _a017F14
	bic	r0, r5, #65536	@ 0x10000
	str	r0, [r4]
	ldr	r0, [pc, #-1992]	@ 0x17738
	ldr	r1, [r0, #172]	@ 0xac
	cmp	r1, #0
	beq _a017F10
	mov	r0, #20
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-2028]	@ 0x17734

/* ---- f_017F1C @ 0x017F1C (80 B) ---- */
	.section .t017F1C,"ax",%progbits
	.global _f017F1C
_f017F1C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #40]	@ 0x28
	ldr	r0, [r0, #52]	@ 0x34
	ldr	r5, [r0]
	tst	r5, #1048576	@ 0x100000
	beq _a017F64
	ldr	r0, [r4]
	tst	r0, #1048576	@ 0x100000
	beq _a017F64
	bic	r0, r5, #1048576	@ 0x100000
	str	r0, [r4]
	ldr	r0, [pc, #-2072]	@ 0x17738
	ldr	r1, [r0, #176]	@ 0xb0
	cmp	r1, #0
	beq _a017F60
	mov	r0, #21
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}
	ldr	r0, [pc, #-2108]	@ 0x17734

/* ---- f_017F6C @ 0x017F6C (76 B) ---- */
	.section .t017F6C,"ax",%progbits
	.global _f017F6C
_f017F6C:
	push	{r4, r5, r6, lr}
	ldr	r4, [r0, #40]	@ 0x28
	ldr	r0, [r0, #52]	@ 0x34
	ldr	r5, [r0]
	tst	r5, #16777216	@ 0x1000000
	beq _a017FB4
	ldr	r0, [r4]
	tst	r0, #16777216	@ 0x1000000
	beq _a017FB4
	bic	r0, r5, #16777216	@ 0x1000000
	str	r0, [r4]
	ldr	r0, [pc, #-2152]	@ 0x17738
	ldr	r1, [r0, #180]	@ 0xb4
	cmp	r1, #0
	beq _a017FB0
	mov	r0, #22
	blx	r1
	str	r5, [r4]
	pop	{r4, r5, r6, pc}

/* ---- f_017FB8 @ 0x017FB8 (44 B) ---- */
	.section .t017FB8,"ax",%progbits
	.global _f017FB8
_f017FB8:
	sub	sp, sp, #4
	mov	r0, #0
	str	r0, [sp]
	movw	r0, #13400	@ 0x3458
	ldr	r1, [sp]
	add	r1, r1, #1
	cmp	r1, r0
	str	r1, [sp]
	bcc _a017FC8
	add	sp, sp, #4
	bx	lr

/* ---- f_017FE4 @ 0x017FE4 (508 B) ---- */
	.section .t017FE4,"ax",%progbits
	.global _f017FE4
_f017FE4:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	ldr	r0, [pc, #2212]	@ 0x18898
	mov	r6, r1
	add	r0, r0, r7, lsl #5
	ldr	r5, [r0, #24]
	ldrh	r0, [r5]
	bic	r0, r0, #256	@ 0x100
	strh	r0, [r5]
	ldr	r2, [r1, #4]
	cmp	r2, #0
	beq _a018188
	ldr	r4, [pc, #2176]	@ 0x1889c
	ldr	r0, [r4, #8]
	ldr	r0, [r0]
	ldr	r1, [r4, #8]
	bic	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #12]
	ldr	r0, [r0]
	ldr	r1, [r4, #12]
	orr	r0, r0, #1
	str	r0, [r1]
	mov	r3, #0
	str	r3, [sp]
	ldr	r1, [sp]
	add	r1, r1, #1
	cmp	r1, #38	@ 0x26
	str	r1, [sp]
	bcc _a018048
	ldr	r0, [r4, #16]
	ldr	r1, [r0]
	bic	r1, r1, #3
	str	r1, [r0]
	ldr	r0, [r4, #16]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	ldr	ip, [pc, #2068]	@ 0x188a0
	and	r1, r1, ip
	str	r1, [r0]
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	ldrb	ip, [r2]
	orr	r1, r1, ip, lsl #24
	str	r1, [r0]
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	ldrb	ip, [r2, #1]
	orr	r1, r1, ip, lsl #16
	str	r1, [r0]
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	ldrh	ip, [r2, #2]
	orr	r1, r1, ip, lsl #10
	str	r1, [r0]
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	ldrb	ip, [r2, #4]
	orr	r1, r1, ip, lsl #8
	str	r1, [r0]
	ldrb	r0, [r2, #5]
	cmp	r0, #0
	beq _a0180FC
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	orr	r1, r1, #2
	str	r1, [r0]
	ldr	r0, [r4, #12]
	ldr	r1, [r0]
	ldr	ip, [pc, #1944]	@ 0x188a4
	and	r1, r1, ip
	str	r1, [r0]
	ldr	r0, [r4, #12]
	ldr	r1, [r0]
	ldrh	ip, [r2, #6]
	orr	r1, r1, ip, lsl #16
	str	r1, [r0]
	ldr	r0, [r4, #12]
	ldr	r1, [r0]
	ldrh	ip, [r2, #8]
	orr	r1, r1, ip, lsl #8
	str	r1, [r0]
	ldr	r0, [r4, #12]
	ldr	r1, [r0]
	ldrb	r2, [r2, #10]
	orr	r1, r1, r2, lsl #4
	str	r1, [r0]
	str	r3, [sp]
	ldr	r0, [sp]
	add	r0, r0, #1
	cmp	r0, #38	@ 0x26
	str	r0, [sp]
	bcc _a018150
	ldr	r0, [r4, #12]
	ldr	r1, [r0]
	bic	r1, r1, #1
	str	r1, [r0]
	bl _a017FB8
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	ldr	r0, [pc, #1816]	@ 0x188a8
	ldrb	r1, [r6]
	add	r0, r0, r7, lsl #5
	ldr	r0, [r0, #4]
	cmp	r1, #1
	ldr	r1, [r0]
	orreq	r1, r1, #1048576	@ 0x100000
	bicne	r1, r1, #1048576	@ 0x100000
	str	r1, [r0]
	ldrb	r0, [r6, #1]
	ldr	r1, [pc, #1780]	@ 0x188ac
	ldr	r2, [pc, #1780]	@ 0x188b0
	add	r0, r1, r0, lsl #1
	ldrb	r1, [r6]
	ldrh	r0, [r0]
	add	r1, r2, r1, lsl #1
	ldrh	r1, [r1]
	orr	r0, r0, r1
	strh	r0, [r5]
	orr	r0, r0, #256	@ 0x100
	strh	r0, [r5]
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_0181E0 @ 0x0181E0 (4 B) ---- */
	.section .t0181E0,"ax",%progbits
	.global _f0181E0
_f0181E0:
	ldr	r1, [pc, #1712]	@ 0x18898

/* ---- f_0181E4 @ 0x0181E4 (124 B) ---- */
	.section .t0181E4,"ax",%progbits
	.global _f0181E4
_f0181E4:
	push	{r3, lr}
	add	r1, r1, r0, lsl #5
	ldr	r1, [r1, #24]
	ldrh	r2, [r1]
	bic	r2, r2, #256	@ 0x100
	strh	r2, [r1]
	mov	r1, #4
	bl _a01C428
	cmp	r0, #0
	beq _a01825C
	bl _a01C1A0
	cmp	r0, #0
	bne _a01825C
	ldr	r0, [pc, #1660]	@ 0x1889c
	ldr	r1, [r0, #8]
	ldr	r1, [r1]
	ldr	r2, [r0, #8]
	bic	r1, r1, #16
	str	r1, [r2]
	ldr	r1, [r0, #12]
	ldr	r1, [r1]
	ldr	r0, [r0, #12]
	orr	r1, r1, #1
	str	r1, [r0]
	mov	r0, #0
	str	r0, [sp]
	add	r0, r0, #1
	cmp	r0, #38	@ 0x26
	str	r0, [sp]
	bcc _a01824C
	pop	{r3, pc}

/* ---- f_018260 @ 0x018260 (344 B) ---- */
	.section .t018260,"ax",%progbits
	.global _f018260
_f018260:
	ldr	r2, [r1, #4]
	ldr	r3, [r2]
	movw	ip, #28945	@ 0x7111
	bic	r3, r3, ip
	str	r3, [r2]
	ldrb	r3, [r0]
	ldr	r2, [r1, #4]
	cmp	r3, #6
	ldreq	r3, [r2]
	ldrne	ip, [r2]
	orrne	r3, ip, r3, lsl #12
	str	r3, [r2]
	ldrb	r2, [r0, #1]
	cmp	r2, #0
	beq _a0182AC
	ldr	r2, [r1, #4]
	ldr	r3, [r2]
	orr	r3, r3, #256	@ 0x100
	str	r3, [r2]
	ldrb	r2, [r0, #2]
	cmp	r2, #0
	beq _a0182C8
	ldr	r2, [r1, #4]
	ldr	r3, [r2]
	orr	r3, r3, #16
	str	r3, [r2]
	ldrb	r2, [r0, #3]
	cmp	r2, #0
	beq _a0182E4
	ldr	r2, [r1, #4]
	ldr	r3, [r2]
	orr	r3, r3, #1
	str	r3, [r2]
	ldr	r2, [r1, #8]
	ldr	r3, [r2]
	ldr	ip, [pc, #1472]	@ 0x188b4
	and	r3, r3, ip
	str	r3, [r2]
	ldrb	r2, [r0, #4]
	cmp	r2, #0
	beq _a018314
	ldr	r2, [r1, #8]
	ldr	r3, [r2]
	orr	r3, r3, #268435456	@ 0x10000000
	str	r3, [r2]
	ldrb	r2, [r0, #5]
	cmp	r2, #0
	beq _a018330
	ldr	r2, [r1, #8]
	ldr	r3, [r2]
	orr	r3, r3, #16777216	@ 0x1000000
	str	r3, [r2]
	ldrb	r2, [r0, #6]
	cmp	r2, #0
	beq _a01834C
	ldr	r2, [r1, #8]
	ldr	r3, [r2]
	orr	r3, r3, #1048576	@ 0x100000
	str	r3, [r2]
	ldrb	r2, [r0, #7]
	cmp	r2, #0
	beq _a018368
	ldr	r2, [r1, #8]
	ldr	r3, [r2]
	orr	r3, r3, #65536	@ 0x10000
	str	r3, [r2]
	ldrb	r2, [r0, #8]
	cmp	r2, #0
	beq _a018384
	ldr	r2, [r1, #8]
	ldr	r3, [r2]
	orr	r3, r3, #256	@ 0x100
	str	r3, [r2]
	ldrb	r2, [r0, #9]
	cmp	r2, #0
	beq _a0183A0
	ldr	r2, [r1, #8]
	ldr	r3, [r2]
	orr	r3, r3, #16
	str	r3, [r2]
	ldr	r1, [r1, #8]
	ldr	r2, [r1]
	ldrb	r0, [r0, #10]
	orr	r0, r0, r2
	str	r0, [r1]
	bx	lr

/* ---- f_0183B8 @ 0x0183B8 (4 B) ---- */
	.section .t0183B8,"ax",%progbits
	.global _f0183B8
_f0183B8:
	ldr	r2, [pc, #1256]	@ 0x188a8

/* ---- f_0183BC @ 0x0183BC (280 B) ---- */
	.section .t0183BC,"ax",%progbits
	.global _f0183BC
_f0183BC:
	push	{r4, r5, r6, lr}
	add	r4, r2, r0, lsl #5
	ldr	r3, [pc, #1244]	@ 0x188a8
	ldrb	r2, [r1]
	add	r0, r3, r0, lsl #5
	ldr	r0, [r0, #4]
	cmp	r2, #0
	ldr	r2, [r0]
	biceq	r2, r2, #1048576	@ 0x100000
	orrne	r2, r2, #1048576	@ 0x100000
	str	r2, [r0]
	ldrh	r0, [r1, #2]
	ldr	r2, [r4, #12]
	lsl	r0, r0, #16
	str	r0, [r2]
	ldr	r0, [r4, #12]
	ldr	r2, [r0]
	ldrh	r3, [r1, #4]
	orr	r2, r2, r3
	str	r2, [r0]
	ldr	r0, [r1, #8]
	cmp	r0, #0
	beq _a018464
	ldr	r3, [r4, #16]
	ldrb	r2, [r0]
	lsl	r2, r2, #24
	str	r2, [r3]
	ldr	r2, [r4, #16]
	ldr	r3, [r2]
	ldrh	ip, [r0, #2]
	orr	r3, r3, ip, lsl #16
	str	r3, [r2]
	ldr	r2, [r4, #16]
	ldr	r3, [r2]
	ldrh	ip, [r0, #4]
	orr	r3, r3, ip, lsl #8
	str	r3, [r2]
	ldr	r2, [r4, #16]
	ldr	r3, [r2]
	ldrh	r0, [r0, #6]
	orr	r0, r0, r3
	str	r0, [r2]
	ldr	r0, [r4, #24]
	ldr	r2, [r0]
	orr	r2, r2, #1048576	@ 0x100000
	str	r2, [r0]
	ldr	r5, [r1, #12]
	cmp	r5, #0
	beq _a0184B0
	mov	r1, r4
	mov	r0, r5
	bl _a018260
	ldrb	r0, [r5]
	cmp	r0, #0
	cmpne	r0, #1
	cmpne	r0, #2
	bne _a0184B0
	ldr	r0, [r4, #24]
	ldr	r1, [r0]
	bic	r1, r1, #1048576	@ 0x100000
	str	r1, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #17
	str	r1, [r0]
	ldr	r0, [r4, #20]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	pop	{r4, r5, r6, pc}

/* ---- f_0184D4 @ 0x0184D4 (8 B) ---- */
	.section .t0184D4,"ax",%progbits
	.global _f0184D4
_f0184D4:
	ldr	r1, [pc, #988]	@ 0x188b8
	add	r2, r0, r0, lsl #5

/* ---- f_0184DC @ 0x0184DC (172 B) ---- */
	.section .t0184DC,"ax",%progbits
	.global _f0184DC
_f0184DC:
	push	{r4, lr}
	add	r4, r1, r2, lsl #4
	ldr	r2, [r4, #120]	@ 0x78
	ldr	r3, [r2]
	orr	r3, r3, #268435456	@ 0x10000000
	str	r3, [r2]
	ldr	r1, [r4, #88]	@ 0x58
	ldr	r2, [r1]
	orr	r2, r2, #256	@ 0x100
	str	r2, [r1]
	mov	r1, #1
	bl _a01C174
	ldr	r1, [r4, #384]	@ 0x180
	add	r0, r4, #352	@ 0x160
	ldr	r2, [r1]
	bic	r2, r2, #4096	@ 0x1000
	str	r2, [r1]
	ldr	r1, [r4, #384]	@ 0x180
	ldr	r2, [r1]
	orr	r2, r2, #4
	str	r2, [r1]
	ldr	r1, [r4, #384]	@ 0x180
	ldr	r2, [r1]
	bic	r2, r2, #3
	str	r2, [r1]
	ldr	r1, [r4, #384]	@ 0x180
	ldr	r2, [r1]
	orr	r2, r2, #1
	str	r2, [r1]
	ldr	r1, [r0, #52]	@ 0x34
	ldr	r2, [r1]
	ldr	r3, [pc, #860]	@ 0x188bc
	and	r2, r2, r3
	str	r2, [r1]
	ldr	r1, [r0, #56]	@ 0x38
	ldr	r2, [r1]
	orr	r2, r2, #16711680	@ 0xff0000
	str	r2, [r1]
	ldr	r0, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #272	@ 0x110
	str	r1, [r0]
	pop	{r4, pc}

/* ---- f_018588 @ 0x018588 (832 B) ---- */
	.section .t018588,"ax",%progbits
	.global _f018588
_f018588:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	add	r0, r0, r4, lsl #2
	add	r2, r0, r4, lsl #6
	ldr	r0, [pc, #800]	@ 0x188c0
	add	r3, r0, r2, lsl #3
	ldr	r0, [r1, #16]
	add	r2, r3, #184	@ 0xb8
	add	ip, r3, #368	@ 0x170
	ldr	lr, [r3, #4]
	cmp	r0, #0
	beq _a018640
	ldrh	r0, [r0]
	lsl	r0, r0, #16
	str	r0, [lr]
	ldr	r0, [r1, #16]
	ldr	lr, [r2, #4]
	ldrh	r0, [r0]
	lsl	r0, r0, #16
	str	r0, [lr]
	ldr	r0, [r1, #16]
	ldr	lr, [r3, #8]
	ldrh	r0, [r0, #2]
	lsl	r0, r0, #16
	str	r0, [lr]
	ldr	r0, [r1, #16]
	ldr	lr, [r2, #8]
	ldrh	r0, [r0, #2]
	lsl	r0, r0, #16
	str	r0, [lr]
	ldr	r0, [r3, #4]
	ldr	lr, [r0]
	orr	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [r2, #4]
	ldr	lr, [r0]
	orr	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [r3, #8]
	ldr	lr, [r0]
	orr	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [r2, #8]
	ldr	lr, [r0]
	orr	lr, lr, #1
	b _a01869C
	ldr	r0, [lr]
	bic	r0, r0, #1
	str	r0, [lr]
	ldr	r0, [r2, #4]
	ldr	lr, [r0]
	bic	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [r3, #8]
	ldr	lr, [r0]
	bic	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [r3, #8]
	ldr	r5, [r0]
	ldr	lr, [pc, #584]	@ 0x188c4
	orr	r5, r5, lr
	str	r5, [r0]
	ldr	r0, [r2, #8]
	ldr	r5, [r0]
	bic	r5, r5, #1
	str	r5, [r0]
	ldr	r0, [r2, #8]
	ldr	r5, [r0]
	orr	lr, lr, r5
	str	lr, [r0]
	ldr	r0, [ip, #4]
	ldr	lr, [r0]
	bic	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [ip, #8]
	ldr	lr, [r0]
	bic	lr, lr, #1
	str	lr, [r0]
	ldrh	r0, [r1, #4]
	ldr	lr, [r3, #16]
	str	r0, [lr]
	ldrh	r0, [r1, #4]
	ldr	lr, [r2, #16]
	str	r0, [lr]
	ldrh	r0, [r1, #4]
	ldr	lr, [ip, #16]
	str	r0, [lr]
	ldrb	r0, [r1]
	cmp	r0, #0
	ldr	r0, [r3, #12]
	ldr	lr, [r0]
	beq _a018880
	orr	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [r2, #12]
	ldr	lr, [r0]
	orr	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [r3, #16]
	ldr	lr, [r0]
	bfc	lr, #16, #11
	str	lr, [r0]
	ldr	r0, [r3, #16]
	ldr	lr, [r0]
	ldrh	r5, [r1, #2]
	orr	lr, lr, r5, lsl #16
	str	lr, [r0]
	ldr	r0, [r2, #16]
	ldr	lr, [r0]
	bfc	lr, #16, #11
	str	lr, [r0]
	ldr	r0, [r2, #16]
	ldr	lr, [r0]
	ldrh	r5, [r1, #2]
	orr	lr, lr, r5, lsl #16
	str	lr, [r0]
	ldr	r0, [ip, #12]
	ldr	lr, [r0]
	bic	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [r3, #12]
	ldr	lr, [r0]
	bic	lr, lr, #256	@ 0x100
	str	lr, [r0]
	ldr	r0, [r2, #12]
	ldr	lr, [r0]
	orr	lr, lr, #256	@ 0x100
	str	lr, [r0]
	ldr	r0, [r3, #20]
	ldr	lr, [r0]
	bic	lr, lr, #255	@ 0xff
	str	lr, [r0]
	ldr	r0, [r3, #20]
	ldr	lr, [r0]
	ldrh	r5, [r1, #6]
	orr	lr, lr, r5
	str	lr, [r0]
	ldr	r0, [r2, #20]
	ldr	lr, [r0]
	bic	lr, lr, #255	@ 0xff
	str	lr, [r0]
	ldr	r0, [r2, #20]
	ldr	lr, [r0]
	ldrh	r5, [r1, #6]
	orr	lr, lr, r5
	str	lr, [r0]
	ldr	r0, [ip, #20]
	ldr	lr, [r0]
	bic	lr, lr, #255	@ 0xff
	str	lr, [r0]
	ldr	r0, [ip, #20]
	ldr	lr, [r0]
	orr	lr, lr, #1
	str	lr, [r0]
	ldrh	r0, [r1, #8]
	ldrh	lr, [r1, #10]
	orr	lr, lr, r0, lsl #16
	ldr	r0, [r3, #24]
	str	lr, [r0]
	ldr	r0, [r2, #24]
	str	lr, [r0]
	ldr	r0, [ip, #24]
	str	lr, [r0]
	ldrh	r0, [r1, #12]
	ldrh	r1, [r1, #14]
	orr	r0, r1, r0, lsl #16
	ldr	r1, [r3, #28]
	str	r0, [r1]
	ldr	r1, [r2, #28]
	str	r0, [r1]
	ldr	r1, [ip, #28]
	str	r0, [r1]
	ldr	r0, [r3]
	ldr	r1, [r0]
	orr	r1, r1, #272	@ 0x110
	str	r1, [r0]
	ldr	r0, [r2]
	ldr	r1, [r0]
	orr	r1, r1, #272	@ 0x110
	str	r1, [r0]
	ldr	r0, [ip]
	ldr	r1, [r0]
	orr	r1, r1, #272	@ 0x110
	str	r1, [r0]
	mov	r0, r4
	bl _a0184D4
	mov	r0, r4
	mov	r1, #0
	pop	{r4, r5, r6, lr}
	b _a01C184
	bic	lr, lr, #1
	str	lr, [r0]
	ldr	r0, [r2, #12]
	ldr	lr, [r0]
	bic	lr, lr, #1
	b _a018754
	andscs	r5, r6, r8, lsr #11
	andscs	r5, r6, r8, ror #11
	/* 188A0: @ <UNDEFINED> instruction: 0xf8fc00fd */
	.word 0xF8FC00FD
	/* 188A4: @ <UNDEFINED> instruction: 0xf800e0cf */
	.word 0xF800E0CF
	andscs	r4, r6, r8, lsl r8
	andscs	r4, r6, r4, ror r7
	andscs	r4, r6, lr, lsl #15
	/* 188B4: cdp	14, 14, cr15, cr14, cr12, {7} */
	.word 0xEEEEFEEC
	andscs	r4, r6, r8, lsr lr
	/* 188BC: cdp2	15, 0, cr15, cr0, cr0, {0} */
	.word 0xFE00FF00
	andscs	r4, r6, r8, asr r8
	/* 188C4: @ <UNDEFINED> instruction: 0xffff0000 */
	.word 0xFFFF0000

/* ---- f_0188C8 @ 0x0188C8 (232 B) ---- */
	.section .t0188C8,"ax",%progbits
	.global _f0188C8
_f0188C8:
	ldr	r3, [pc, #-24]	@ 0x188b8
	add	r0, r0, r0, lsl #5
	cmn	r1, #1
	push	{r4, r5}
	add	ip, r3, r0, lsl #4
	moveq	r0, #0
	beq _a018950
	sub	r0, r1, #3
	cmp	r0, #5
	bhi _a018940
	ldrsb	r0, [r2]
	cmn	r0, #1
	beq _a018940
	sub	r0, r1, #3
	add	r1, r0, r0, lsl #1
	add	r0, r1, r0, lsl #3
	add	r0, ip, r0, lsl #3
	ldr	r1, [r0, #32]
	ldr	r3, [r1]
	bic	r3, r3, #3
	str	r3, [r1]
	ldr	r1, [r0, #32]
	ldr	r3, [r1]
	ldrsb	r2, [r2]
	orr	r2, r2, r3
	str	r2, [r1]
	ldr	r0, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	pop	{r4, r5}
	bx	lr
	cmp	r0, #4
	beq _a01899C
	ldrsb	r1, [r2, r0]
	cmn	r1, #1
	beq _a01899C
	add	r1, r0, r0, lsl #1
	add	r1, r1, r0, lsl #3
	add	r1, ip, r1, lsl #3
	ldr	r3, [r1, #32]
	ldr	r4, [r3]
	bic	r4, r4, #3
	str	r4, [r3]
	ldr	r3, [r1, #32]
	ldr	r4, [r3]
	ldrsb	r5, [r2, r0]
	orr	r4, r4, r5
	str	r4, [r3]
	ldr	r1, [r1]
	ldr	r3, [r1]
	orr	r3, r3, #16
	str	r3, [r1]
	add	r0, r0, #1
	cmp	r0, #6
	bcc _a018948
	pop	{r4, r5}
	bx	lr

/* ---- f_0189B0 @ 0x0189B0 (28 B) ---- */
	.section .t0189B0,"ax",%progbits
	.global _f0189B0
_f0189B0:
	ldr	r2, [pc, #820]	@ 0x18cec
	and	r1, r2, r0, lsl #8
	and	r2, r0, #-16777216	@ 0xff000000
	ubfx	r0, r0, #16, #8
	orr	r1, r1, r2
	orr	r0, r0, r1
	bx	lr

/* ---- f_0189CC @ 0x0189CC (140 B) ---- */
	.section .t0189CC,"ax",%progbits
	.global _f0189CC
_f0189CC:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r1, #0
	bl _a01C214
	mov	r5, r0
	bl _a0189B0
	bic	ip, r0, #-16777216	@ 0xff000000
	ldr	r0, [pc, #-312]	@ 0x188b8
	add	r2, r4, r4, lsl #5
	mov	r1, #2
	add	r3, r0, r2, lsl #4
	add	r0, r1, r1, lsl #1
	add	r2, r0, r1, lsl #3
	add	r0, r3, r2, lsl #3
	ldr	r0, [r0, #76]	@ 0x4c
	str	ip, [r0]
	ldr	r2, [r3, r2, lsl #3]
	ldr	r0, [r2]
	orr	r0, r0, #16
	str	r0, [r2]
	add	r0, r1, #1
	and	r1, r0, #255	@ 0xff
	cmp	r1, #6
	bcc _a0189F8
	add	r0, r4, r4, lsl #2
	add	r1, r0, r4, lsl #6
	ldr	r0, [pc, #-380]	@ 0x188c0
	add	r0, r0, r1, lsl #3
	ldr	r1, [r0, #472]	@ 0x1d8
	str	r5, [r1]
	ldr	r0, [r0, #368]	@ 0x170
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	pop	{r4, r5, r6, pc}

/* ---- f_018A58 @ 0x018A58 (940 B) ---- */
	.section .t018A58,"ax",%progbits
	.global _f018A58
_f018A58:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	fp, r0
	ldr	r0, [pc, #648]	@ 0x18cf0
	mov	r5, r1
	sub	sp, sp, #84	@ 0x54
	add	r4, sp, #28
	add	r1, r0, #188	@ 0xbc
	ldm	r1, {r1, r2, r3, ip}
	stm	r4, {r1, r2, r3, ip}
	add	r4, sp, #56	@ 0x38
	ldr	r1, [r0, #204]	@ 0xcc
	ldrd	r2, [r0, #208]	@ 0xd0
	add	r0, r0, #216	@ 0xd8
	str	r1, [sp, #44]	@ 0x2c
	add	r1, pc, #604	@ 0x25c
	strd	r2, [sp, #48]	@ 0x30
	ldr	r2, [r1, #4]
	ldr	r1, [r1]
	str	r2, [sp, #76]	@ 0x4c
	str	r1, [sp, #72]	@ 0x48
	ldm	r0, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
	add	r0, fp, fp, lsl #1
	ldr	r1, [pc, #576]	@ 0x18cfc
	add	r4, r1, r0, lsl #5
	ldrh	r0, [r5]
	ldr	r1, [r4, #4]
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #4]
	ldr	r1, [r0]
	ldrh	r2, [r5, #2]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #12]
	str	r0, [sp]
	ldr	r0, [r4, #20]
	str	r0, [sp, #4]
	ldr	r0, [r4, #28]
	str	r0, [sp, #8]
	ldr	r0, [r4, #36]	@ 0x24
	str	r0, [sp, #12]
	ldr	r0, [r4, #44]	@ 0x2c
	str	r0, [sp, #16]
	ldr	r0, [r4, #52]	@ 0x34
	str	r0, [sp, #20]
	ldr	r0, [r4, #60]	@ 0x3c
	str	r0, [sp, #24]
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r1, [r0]
	bic	r1, r1, #127	@ 0x7f
	str	r1, [r0]
	add	r6, r5, #4
	ldr	r9, [pc, #460]	@ 0x18d00
	mov	r7, #0
	mov	r8, sp
	add	sl, sp, #28
	ldr	r0, [r6]
	cmp	r0, #0
	beq _a018BA4
	ldr	r2, [r9, r7, lsl #2]
	mov	r1, r4
	blx	r2
	ldr	r0, [r6]
	ldrsb	r1, [r0, #7]
	cmn	r1, #1
	beq _a018BA4
	ldr	r0, [r8, r1, lsl #2]
	ldr	r2, [r0]
	bic	r2, r2, #7
	str	r2, [r0]
	ldr	r2, [r0]
	orr	r2, r2, r7
	str	r2, [r0]
	ldr	r0, [r6]
	ldrb	r0, [r0, #8]
	cmp	r0, #0
	beq _a018BA4
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r2, [r0]
	ldr	r1, [sl, r1, lsl #2]
	orr	r1, r1, r2
	str	r1, [r0]
	add	r7, r7, #1
	cmp	r7, #8
	add	r6, r6, #4
	bcc _a018B3C
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	ldr	r2, [pc, #320]	@ 0x18d04
	and	r1, r1, r2
	str	r1, [r0]
	ldrb	r0, [r5, #37]	@ 0x25
	cmp	r0, #0
	beq _a018BE4
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	orr	r1, r1, #268435456	@ 0x10000000
	str	r1, [r0]
	ldrb	r0, [r5, #38]	@ 0x26
	cmp	r0, #0
	beq _a018C00
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	orr	r1, r1, #16777216	@ 0x1000000
	str	r1, [r0]
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	ldrb	r2, [r5, #39]	@ 0x27
	orr	r1, r1, r2, lsl #12
	str	r1, [r0]
	ldr	r0, [r4, #88]	@ 0x58
	ldr	r1, [r0]
	bic	r1, r1, #196608	@ 0x30000
	str	r1, [r0]
	ldr	r0, [r4, #88]	@ 0x58
	ldr	r1, [r0]
	add	r3, sp, #56	@ 0x38
	ldrb	r2, [r5, #39]	@ 0x27
	ldr	r2, [r3, r2, lsl #2]
	orr	r1, r1, r2
	str	r1, [r0]
	ldrb	r0, [r5, #39]	@ 0x27
	cmp	r0, #3
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	bne _a018C8C
	ldrb	r2, [r5, #40]	@ 0x28
	orr	r1, r1, r2, lsl #8
	str	r1, [r0]
	ldrb	r0, [r5, #41]	@ 0x29
	cmp	r0, #0
	beq _a018C7C
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	ldrb	r2, [r5, #42]	@ 0x2a
	orr	r1, r1, r2
	str	r1, [r0]
	ldrb	r0, [r5, #36]	@ 0x24
	cmp	r0, #0
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r1, [r0]
	biceq	r1, r1, #256	@ 0x100
	orrne	r1, r1, #256	@ 0x100
	str	r1, [r0]
	mov	r0, fp
	bl _a0189CC
	add	r2, sp, #72	@ 0x48
	mvn	r1, #0
	mov	r0, fp
	bl _a0188C8
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	ldr	r0, [r4, #68]	@ 0x44
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	add	sp, sp, #84	@ 0x54
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	rscseq	pc, pc, r0, lsl #30
	andscs	r4, r6, r0, lsl #14
	/* 18CF4: mrseq	r0, (UNDEF: 17) */
	.word 0x01010100
	/* 18CF8: strdeq	r0, [r0], -pc	@ <UNPREDICTABLE> */
	.word 0x000000FF
	andscs	r5, r6, r8, lsl #5
	/* 18D00: mulscs	r6, ip, r7 */
	.word 0x2016479C
	/* 18D04: cdp	12, 15, cr12, cr15, cr12, {7} */
	.word 0xEEFFCCEC
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldr	ip, [r3, #4]
	str	r0, [ip]
	ldrh	r0, [r1]
	ldr	ip, [r3, #8]
	lsl	r0, r0, #16
	str	r0, [ip]
	ldr	r0, [r3, #8]
	ldr	ip, [r0]
	ldrh	r4, [r2]
	orr	ip, ip, r4
	str	ip, [r0]
	ldrh	r0, [r2, #2]
	ldr	ip, [r3, #12]
	lsl	r0, r0, #16
	str	r0, [ip]
	ldr	r0, [r3, #12]
	ldr	ip, [r0]
	ldrh	r4, [r2, #4]
	orr	ip, ip, r4
	str	ip, [r0]
	ldrh	r0, [r1, #2]
	ldr	ip, [r3, #16]
	lsl	r0, r0, #16
	str	r0, [ip]
	ldr	r0, [r3, #16]
	ldr	ip, [r0]
	ldrh	r4, [r2, #6]
	orr	ip, ip, r4
	str	ip, [r0]
	ldrh	r0, [r2, #8]
	ldr	ip, [r3, #20]
	lsl	r0, r0, #16
	str	r0, [ip]
	ldr	r0, [r3, #20]
	ldr	ip, [r0]
	ldrh	r4, [r2, #10]
	orr	ip, ip, r4
	str	ip, [r0]
	ldrh	r0, [r1, #4]
	ldr	r1, [r3, #24]
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r3, #24]
	ldr	r1, [r0]
	ldrh	ip, [r2, #12]
	orr	r1, r1, ip
	str	r1, [r0]
	ldrh	r0, [r2, #14]
	ldr	r1, [r3, #28]
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r3, #28]
	ldr	r1, [r0]
	ldrh	r2, [r2, #16]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r3]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_018E04 @ 0x018E04 (132 B) ---- */
	.section .t018E04,"ax",%progbits
	.global _f018E04
_f018E04:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r7, r1
	mov	r5, r0
	moveq	r4, r0
	beq _a018E24
	cmp	r5, #0
	moveq	r4, #1
	movne	r4, #0
	mov	r0, r4
	bl _a01C1C4
	mov	r6, r0
	mov	r1, r7
	mov	r0, r5
	bl _a01C260
	cmp	r6, #0
	beq _a018E74
	cmp	r0, #0
	moveq	r0, #2
	movne	r0, #3
	ldr	r1, [pc, #-360]	@ 0x18cf0
	add	r2, r0, r0, lsl #3
	ldr	ip, [pc, #2148]	@ 0x196c4
	add	r3, r1, #6
	add	r2, r3, r2, lsl #1
	add	r3, r4, r4, lsl #1
	pop	{r4, r5, r6, r7, r8, lr}
	add	r3, ip, r3, lsl #5
	b _a018D08
	cmp	r0, #0
	movne	r0, #1
	b _a018E50
	mov	r0, #4096	@ 0x1000
	bx	lr

/* ---- f_018E88 @ 0x018E88 (260 B) ---- */
	.section .t018E88,"ax",%progbits
	.global _f018E88
_f018E88:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r2
	ldr	r2, [r2, #44]	@ 0x2c
	mov	r5, r1
	ldrh	ip, [r0, #2]
	ldrh	r7, [r0, #6]
	ldrh	r1, [r0, #10]
	ldrh	r6, [r0, #12]
	ldr	r3, [r2]
	orr	r3, r3, #16
	str	r3, [r2]
	ldr	r2, [r4, #72]	@ 0x48
	ldr	r3, [r2]
	bic	r3, r3, #16
	str	r3, [r2]
	cmp	ip, r1
	bls _a018EE8
	mov	r3, #0
	ldrb	r2, [r0, #14]
	mov	r0, ip
	mov	r0, #4096	@ 0x1000
	ldr	r1, [r4, #64]	@ 0x40
	str	r0, [r1]
	b _a018EF4
	ldr	r1, [r4, #64]	@ 0x40
	mov	r0, #4096	@ 0x1000
	str	r0, [r1]
	cmp	r7, r6
	ldr	r0, [r4, #44]	@ 0x2c
	ldr	r1, [r0]
	bls _a018F44
	orr	r1, r1, #1
	str	r1, [r0]
	mov	r3, #1
	mov	r2, r3
	mov	r1, r6
	mov	r0, r7
	mov	r0, #4096	@ 0x1000
	ldr	r2, [r4, #56]	@ 0x38
	ldr	r1, [r2]
	bfc	r1, #0, #16
	str	r1, [r2]
	ldr	r2, [r4, #56]	@ 0x38
	ldr	r1, [r2]
	orr	r0, r0, r1
	str	r0, [r2]
	b _a018F4C
	bic	r1, r1, #1
	str	r1, [r0]
	ldr	r0, [r4, #60]	@ 0x3c
	ldr	r2, [r0]
	ldr	r1, [pc, #1900]	@ 0x196c8
	and	r2, r2, r1
	str	r2, [r0]
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r2, [r0]
	and	r1, r1, r2
	str	r1, [r0]
	cmp	r5, #0
	beq _a018F88
	ldr	r0, [r4, #60]	@ 0x3c
	ldr	r1, [r0]
	orr	r1, r1, #134217728	@ 0x8000000
	str	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_018F8C @ 0x018F8C (820 B) ---- */
	.section .t018F8C,"ax",%progbits
	.global _f018F8C
_f018F8C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r7, r1
	ldr	r1, [pc, #-1760]	@ 0x188c0
	add	r0, r0, r6, lsl #2
	mov	r5, r2
	add	r0, r0, r6, lsl #6
	add	r0, r1, r0, lsl #3
	rsb	r1, r7, r7, lsl #3
	add	r1, r1, r7, lsl #4
	add	r4, r0, r1, lsl #3
	ldrh	r0, [r2]
	ldr	r1, [r4, #48]	@ 0x30
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #48]	@ 0x30
	ldr	r1, [r0]
	ldrh	r2, [r2, #2]
	orr	r1, r1, r2
	str	r1, [r0]
	ldrh	r0, [r5, #4]
	ldr	r1, [r4, #52]	@ 0x34
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #52]	@ 0x34
	ldr	r1, [r0]
	ldrh	r2, [r5, #6]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #112]	@ 0x70
	ldr	r1, [r0]
	ldr	r2, [pc, #1724]	@ 0x196cc
	and	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #112]	@ 0x70
	ldr	r1, [r0]
	ldrb	r2, [r5, #16]
	orr	r1, r1, r2, lsl #16
	str	r1, [r0]
	ldr	r0, [r4, #112]	@ 0x70
	ldr	r1, [r0]
	ldrb	r2, [r5, #17]
	orr	r1, r1, r2, lsl #2
	str	r1, [r0]
	ldrb	r0, [r5, #18]
	cmp	r0, #0
	beq _a019058
	ldr	r0, [r4, #112]	@ 0x70
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	ldr	r1, [r4, #116]	@ 0x74
	ldr	r0, [r5, #24]
	str	r0, [r1]
	ldrh	r0, [r5, #28]
	ldr	r1, [r4, #120]	@ 0x78
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #120]	@ 0x78
	ldr	r2, [r0]
	ldr	r1, [r5, #32]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r5, #32]
	cmp	r0, #0
	beq _a0190A0
	ldr	r1, [r4, #124]	@ 0x7c
	ldr	r0, [r5, #36]	@ 0x24
	str	r0, [r1]
	ldr	r0, [r4, #128]	@ 0x80
	ldr	r1, [r0]
	bic	r1, r1, #768	@ 0x300
	str	r1, [r0]
	ldr	r0, [r4, #128]	@ 0x80
	ldr	r2, [r0]
	ldrb	r1, [r5, #20]
	orr	r1, r2, r1, lsl #8
	str	r1, [r0]
	ldrb	r0, [r5, #22]
	cmp	r0, #0
	ldr	r0, [r4, #132]	@ 0x84
	ldr	r1, [r0]
	biceq	r1, r1, #16
	orrne	r1, r1, #16
	str	r1, [r0]
	ldrb	r0, [r5, #17]
	cmp	r0, #1
	ldr	r0, [r4, #132]	@ 0x84
	ldr	r1, [r0]
	orreq	r1, r1, #1
	bicne	r1, r1, #1
	str	r1, [r0]
	cmp	r7, #2
	beq _a019238
	ldr	r0, [r5, #32]
	cmp	r0, #0
	ldr	r0, [r4, #20]
	ldr	r1, [r0]
	biceq	r1, r1, #256	@ 0x100
	orrne	r1, r1, #256	@ 0x100
	str	r1, [r0]
	ldrb	r0, [r5, #8]
	cmp	r0, #0
	ldr	r0, [r4, #56]	@ 0x38
	ldr	r1, [r0]
	biceq	r1, r1, #536870912	@ 0x20000000
	orrne	r1, r1, #536870912	@ 0x20000000
	str	r1, [r0]
	ldrh	r0, [r5, #10]
	ldr	r1, [r4, #68]	@ 0x44
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #68]	@ 0x44
	ldr	r2, [r0]
	ldrh	r1, [r5, #12]
	orr	r1, r1, r2
	str	r1, [r0]
	mov	r0, r5
	ldrb	r1, [r5, #19]
	mov	r2, r4
	bl _a018E88
	ldr	r0, [r4, #112]	@ 0x70
	ldr	r1, [r0]
	bic	r1, r1, #112	@ 0x70
	str	r1, [r0]
	ldr	r0, [r4, #112]	@ 0x70
	ldr	r2, [r0]
	ldrb	r1, [r5, #15]
	orr	r1, r2, r1, lsl #4
	str	r1, [r0]
	ldrb	r0, [r5, #19]
	cmp	r0, #0
	ldr	r0, [r4, #128]	@ 0x80
	ldr	r1, [r0]
	biceq	r1, r1, #4096	@ 0x1000
	orrne	r1, r1, #4096	@ 0x1000
	str	r1, [r0]
	ldrb	r0, [r5, #21]
	cmp	r0, #0
	ldr	r0, [r4, #128]	@ 0x80
	ldr	r1, [r0]
	biceq	r1, r1, #16
	orrne	r1, r1, #16
	str	r1, [r0]
	ldr	r0, [r5, #40]	@ 0x28
	cmp	r0, #0
	ldr	r0, [r4, #112]	@ 0x70
	ldr	r1, [r0]
	biceq	r1, r1, #128	@ 0x80
	beq _a019278
	orr	r1, r1, #128	@ 0x80
	str	r1, [r0]
	ldr	r1, [r4, #140]	@ 0x8c
	ldr	r0, [r5, #40]	@ 0x28
	str	r0, [r1]
	ldrh	r0, [r5, #28]
	ldr	r1, [r4, #144]	@ 0x90
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #144]	@ 0x90
	ldr	r1, [r0]
	ldr	r2, [r5, #32]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r5, #32]
	cmp	r0, #0
	beq _a01927C
	ldr	r1, [r4, #148]	@ 0x94
	ldr	r0, [r5, #36]	@ 0x24
	str	r0, [r1]
	b _a01927C
	ldrh	r0, [r5, #2]
	ldr	r1, [r4, #68]	@ 0x44
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #68]	@ 0x44
	ldr	r1, [r0]
	ldrh	r2, [r5, #6]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #44]	@ 0x2c
	ldr	r1, [r0]
	bic	r1, r1, #17
	str	r1, [r0]
	ldr	r0, [r4, #128]	@ 0x80
	ldr	r1, [r0]
	bic	r1, r1, #4096	@ 0x1000
	str	r1, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	movw	r2, #4113	@ 0x1011
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r0]
	add	r2, r2, #61440	@ 0xf000
	orr	r1, r1, r2
	str	r1, [r0]
	cmp	r7, #2
	beq _a0192BC
	mov	r1, r7
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b _a018E04
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_0192C0 @ 0x0192C0 (312 B) ---- */
	.section .t0192C0,"ax",%progbits
	.global _f0192C0
_f0192C0:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	ldr	r3, [pc, #-2576]	@ 0x188c0
	add	r2, r0, r0, lsl #2
	add	r2, r2, r0, lsl #6
	add	r2, r3, r2, lsl #3
	rsb	r3, r1, r1, lsl #3
	add	r3, r3, r1, lsl #4
	add	r4, r2, r3, lsl #3
	ldrh	r2, [r5]
	lsl	r3, r2, #16
	ldr	r2, [r4, #48]	@ 0x30
	str	r3, [r2]
	ldr	r2, [r4, #48]	@ 0x30
	ldr	r3, [r2]
	ldrh	ip, [r5, #2]
	orr	r3, r3, ip
	str	r3, [r2]
	ldrh	r2, [r5, #4]
	lsl	r3, r2, #16
	ldr	r2, [r4, #52]	@ 0x34
	str	r3, [r2]
	ldr	r2, [r4, #52]	@ 0x34
	ldr	r3, [r2]
	ldrh	ip, [r5, #6]
	orr	r3, r3, ip
	str	r3, [r2]
	cmp	r1, #2
	beq _a0193D4
	ldrb	r2, [r5, #8]
	cmp	r2, #0
	ldr	r2, [r4, #56]	@ 0x38
	ldr	r3, [r2]
	biceq	r3, r3, #536870912	@ 0x20000000
	orrne	r3, r3, #536870912	@ 0x20000000
	str	r3, [r2]
	ldrh	r2, [r5, #10]
	ldr	r3, [r4, #68]	@ 0x44
	lsl	r2, r2, #16
	str	r2, [r3]
	ldr	r2, [r4, #68]	@ 0x44
	ldr	r3, [r2]
	ldrh	ip, [r5, #12]
	orr	r3, r3, ip
	str	r3, [r2]
	bl _a01C244
	mov	r1, r0
	mov	r2, r4
	mov	r0, r5
	bl _a018E88
	ldr	r0, [r4, #112]	@ 0x70
	ldr	r1, [r0]
	bic	r1, r1, #112	@ 0x70
	str	r1, [r0]
	ldr	r0, [r4, #112]	@ 0x70
	ldr	r1, [r0]
	ldrb	r2, [r5, #15]
	orr	r1, r1, r2, lsl #4
	str	r1, [r0]
	ldr	r0, [r4, #108]	@ 0x6c
	ldr	r1, [r0]
	orr	r1, r1, #17
	str	r1, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	movw	r2, #4113	@ 0x1011
	orr	r1, r1, r2
	str	r1, [r0]
	pop	{r4, r5, r6, pc}
	ldrh	r0, [r5, #2]
	ldr	r1, [r4, #68]	@ 0x44
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #68]	@ 0x44
	ldr	r1, [r0]
	ldrh	r2, [r5, #6]
	orr	r1, r1, r2
	b _a0193B8

/* ---- f_0193F8 @ 0x0193F8 (72 B) ---- */
	.section .t0193F8,"ax",%progbits
	.global _f0193F8
_f0193F8:
	cmp	r2, #0
	mov	ip, r0
	moveq	r0, #0
	movne	r0, #2
	cmp	r1, #0
	ldr	r1, [pc, #-1828]	@ 0x18cf0
	push	{r4, r5}
	add	r4, r0, r0, lsl #3
	add	r2, r1, #6
	add	ip, ip, ip, lsl #1
	add	r2, r2, r4, lsl #1
	ldr	r4, [pc, #664]	@ 0x196c4
	moveq	r3, #1
	movne	r3, #2
	add	ip, r4, ip, lsl #5
	pop	{r4, r5}
	add	r3, ip, r3, lsl #5
	b _a018D08

/* ---- f_019440 @ 0x019440 (132 B) ---- */
	.section .t019440,"ax",%progbits
	.global _f019440
_f019440:
	push	{r4, r5, r6, r7, r8, lr}
	movs	r6, r1
	ldr	r7, [pc, #-2960]	@ 0x188c0
	add	ip, r0, r0, lsl #2
	ldr	r1, [pc, #-2976]	@ 0x188b8
	add	r5, r0, r0, lsl #5
	add	r4, ip, r0, lsl #6
	add	r3, r1, r5, lsl #4
	add	ip, r7, r4, lsl #3
	beq _a0194B0
	ldr	r4, [ip, #184]!	@ 0xb8
	ldr	r5, [r3, #88]!	@ 0x58
	ldr	r6, [ip, #104]	@ 0x68
	ldr	r7, [r3, #76]	@ 0x4c
	mov	r1, r2
	bl _a01C214
	mov	r8, r0
	bl _a0189B0
	bic	r1, r0, #-16777216	@ 0xff000000
	str	r8, [r6]
	ldr	r0, [r4]
	orr	r0, r0, #16
	str	r0, [r4]
	str	r1, [r7]
	ldr	r0, [r5]
	orr	r0, r0, #16
	str	r0, [r5]
	pop	{r4, r5, r6, r7, r8, pc}
	ldr	r4, [r7, r4, lsl #3]
	ldr	r5, [r1, r5, lsl #4]
	ldr	r6, [ip, #104]	@ 0x68
	ldr	r7, [r3, #76]	@ 0x4c
	b _a019478

/* ---- f_0194C4 @ 0x0194C4 (276 B) ---- */
	.section .t0194C4,"ax",%progbits
	.global _f0194C4
_f0194C4:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r8, r3
	mov	r9, r2
	mov	r4, r1
	mov	r7, r0
	bl _a01C1F4
	cmp	r4, #1
	mov	sl, r0
	bne _a0195D0
	add	r0, r7, r7, lsl #5
	ldr	r1, [pc, #-3132]	@ 0x188b8
	cmp	r9, #1
	cmpeq	r8, #0
	add	r0, r1, r0, lsl #4
	add	r5, r0, #88	@ 0x58
	add	r0, r7, r7, lsl #2
	add	r1, r0, r7, lsl #6
	ldr	r0, [pc, #-3152]	@ 0x188c0
	add	r4, r0, r1, lsl #3
	ldr	r0, [r5, #32]
	add	r6, r4, #184	@ 0xb8
	ldr	r1, [r0]
	beq _a019578
	bic	r1, r1, #268435456	@ 0x10000000
	str	r1, [r0]
	mov	sl, #0
	mov	r0, r7
	bl _a01C1E4
	cmp	r0, #0
	ldr	r0, [r4, #12]
	ldr	r1, [r0]
	beq _a019560
	orr	r1, r1, #256	@ 0x100
	str	r1, [r0]
	ldr	r0, [r6, #12]
	ldr	r1, [r0]
	bic	r1, r1, #256	@ 0x100
	str	r1, [r0]
	b _a019594
	bic	r1, r1, #256	@ 0x100
	str	r1, [r0]
	ldr	r0, [r6, #12]
	ldr	r1, [r0]
	orr	r1, r1, #256	@ 0x100
	b _a019558
	orr	r1, r1, #268435456	@ 0x10000000
	str	r1, [r0]
	mov	sl, #1
	ldr	r0, [r4, #12]
	ldr	r1, [r0]
	bic	r1, r1, #256	@ 0x100
	str	r1, [r0]
	mov	r1, sl
	mov	r0, r7
	bl _a01C174
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #256	@ 0x100
	str	r1, [r0]
	ldr	r0, [r6]
	ldr	r1, [r0]
	orr	r1, r1, #256	@ 0x100
	str	r1, [r0]
	ldr	r0, [r5]
	ldr	r1, [r0]
	orr	r1, r1, #256	@ 0x100
	str	r1, [r0]
	mov	r0, sl
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_0195D8 @ 0x0195D8 (248 B) ---- */
	.section .t0195D8,"ax",%progbits
	.global _f0195D8
_f0195D8:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r0
	bl _a0194C4
	mov	r5, r0
	mov	r1, #3
	mov	r0, r6
	bl _a01C444
	cmp	r5, #0
	bne _a0196B0
	cmp	r0, #0
	bne _a019610
	cmp	r4, #0
	bne _a0196B0
	add	r1, r6, r6, lsl #5
	ldr	r0, [pc, #-3428]	@ 0x188b8
	add	r5, r0, r1, lsl #4
	mov	r0, r6
	add	r4, r5, #352	@ 0x160
	bl _a01C204
	cmp	r0, #0
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	beq _a0196B4
	orr	r1, r1, #4
	str	r1, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	bic	r1, r1, #3
	str	r1, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	orr	r1, r1, #3
	str	r1, [r0]
	ldr	r0, [r5, #36]	@ 0x24
	ldr	r0, [r0]
	ldr	r1, [r4, #36]	@ 0x24
	str	r0, [r1]
	ldr	r0, [r5, #40]	@ 0x28
	ldr	r0, [r0]
	ldr	r1, [r4, #40]	@ 0x28
	str	r0, [r1]
	ldr	r0, [r4, #36]	@ 0x24
	ldr	r0, [r0]
	ldr	r1, [r4, #44]	@ 0x2c
	str	r0, [r1]
	ldr	r0, [r4, #40]	@ 0x28
	ldr	r0, [r0]
	ldr	r1, [r4, #48]	@ 0x30
	str	r0, [r1]
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #272	@ 0x110
	str	r1, [r0]
	pop	{r4, r5, r6, pc}
	bic	r1, r1, #4
	str	r1, [r0]
	add	r5, r5, #88	@ 0x58
	b _a019640
	andscs	r4, r6, r8, ror sp
	/* 196C8: @ <UNDEFINED> instruction: 0xf000f000 */
	.word 0xF000F000
	/* 196CC: @ <UNDEFINED> instruction: 0xfff8fff2 */
	.word 0xFFF8FFF2

/* ---- f_0196D0 @ 0x0196D0 (8 B) ---- */
	.section .t0196D0,"ax",%progbits
	.global _f0196D0
_f0196D0:
	ldr	r2, [pc, #2160]	@ 0x19f48
	lsl	r0, r0, #29

/* ---- f_0196D8 @ 0x0196D8 (24 B) ---- */
	.section .t0196D8,"ax",%progbits
	.global _f0196D8
_f0196D8:
	push	{r4, lr}
	lsr	r0, r0, #26
	ldr	r1, [r2, r1, lsl #2]
	bl _a055148
	and	r0, r0, #63	@ 0x3f
	pop	{r4, pc}

/* ---- f_0196F0 @ 0x0196F0 (480 B) ---- */
	.section .t0196F0,"ax",%progbits
	.global _f0196F0
_f0196F0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r8, r1
	ldrh	ip, [r0]
	mov	sl, r3
	ldrh	r1, [r1, #2]
	mov	fp, r2
	ldr	r4, [sp, #48]	@ 0x30
	mov	r9, r0
	ldr	r5, [sp, #40]	@ 0x28
	mov	r6, #0
	ldr	r7, [sp, #44]	@ 0x2c
	cmp	ip, r1
	bcs _a019764
	ldr	r0, [r4, #44]	@ 0x2c
	ldr	r2, [r0]
	bic	r2, r2, #16
	str	r2, [r0]
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r2, [r0]
	orr	r2, r2, #16
	str	r2, [r0]
	mov	r3, #0
	mov	r2, fp
	mov	r0, ip
	mov	r0, #4096	@ 0x1000
	ldr	r1, [r4, #64]	@ 0x40
	str	r0, [r1]
	mov	r6, #1
	b _a019774
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	bic	r1, r1, #16
	str	r1, [r0]
	ldrh	r0, [r9, #2]
	ldrh	r1, [r8, #6]
	cmp	r0, r1
	bcs _a0197C4
	ldr	r2, [r4, #72]	@ 0x48
	ldr	r3, [r2]
	orr	r3, r3, #1
	str	r3, [r2]
	mov	r3, #0
	mov	r2, fp
	mov	r0, #4096	@ 0x1000
	ldr	r1, [r4, #88]	@ 0x58
	ldr	r2, [r1]
	bfc	r2, #0, #16
	str	r2, [r1]
	ldr	r1, [r4, #88]	@ 0x58
	ldr	r2, [r1]
	orr	r0, r0, r2
	str	r0, [r1]
	b _a0197D4
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	bic	r1, r1, #1
	str	r1, [r0]
	cmp	sl, #0
	ldr	r1, [pc, #-280]	@ 0x196c8
	beq _a019838
	cmp	r6, #0
	beq _a019888
	cmp	r5, #2
	beq _a019858
	cmp	r5, #3
	beq _a01988C
	cmp	r5, #4
	beq _a0198A0
	cmp	r7, #1
	bne _a019888
	ldr	r0, [r4, #60]	@ 0x3c
	ldr	r2, [r0]
	and	r2, r2, r1
	str	r2, [r0]
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r2, [r0]
	and	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #60]	@ 0x3c
	ldr	r1, [r0]
	orr	r1, r1, #2048	@ 0x800
	b _a019898
	ldr	r0, [r4, #60]	@ 0x3c
	ldr	r2, [r0]
	and	r2, r2, r1
	str	r2, [r0]
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r2, [r0]
	and	r1, r1, r2
	b _a019898
	ldr	r0, [r4, #60]	@ 0x3c
	ldr	r2, [r0]
	and	r2, r2, r1
	str	r2, [r0]
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r2, [r0]
	and	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r1, [r0]
	orr	r1, r1, #2048	@ 0x800
	str	r1, [r0]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	cmp	r7, #0
	bne _a019888
	b _a019808
	str	r1, [r0]
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [r4, #60]	@ 0x3c
	ldr	r2, [r0]
	and	r2, r2, r1
	str	r2, [r0]
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r2, [r0]
	and	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #92]	@ 0x5c
	ldr	r1, [r0]
	orr	r1, r1, #134217728	@ 0x8000000
	b _a019898

/* ---- f_0198D0 @ 0x0198D0 (500 B) ---- */
	.section .t0198D0,"ax",%progbits
	.global _f0198D0
_f0198D0:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, r0
	sub	sp, sp, #20
	movs	r7, r1
	mov	r6, r3
	mov	sl, r2
	ldr	r0, [sp, #60]	@ 0x3c
	moveq	r8, #0
	ldr	r5, [sp, #56]	@ 0x38
	beq _a019904
	cmp	r7, #1
	moveq	r8, #1
	movne	r8, #2
	ldr	r2, [pc, #1600]	@ 0x19f4c
	add	r1, r9, r9, lsl #2
	add	r1, r1, r9, lsl #6
	cmp	r5, #1
	cmpeq	r0, #0
	add	r1, r2, r1, lsl #3
	rsb	r2, r8, r8, lsl #3
	add	r2, r2, r8, lsl #4
	add	r4, r1, r2, lsl #3
	beq _a0199E4
	cmp	r7, #5
	beq _a019A08
	ldr	r0, [r4, #100]	@ 0x64
	ldr	r1, [r0]
	bic	r1, r1, #16
	str	r1, [r0]
	ldrh	r0, [r6]
	ldr	r1, [r4, #76]	@ 0x4c
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #76]	@ 0x4c
	ldr	r1, [r0]
	ldrh	r2, [r6, #2]
	orr	r1, r1, r2
	str	r1, [r0]
	ldrh	r0, [r6, #4]
	ldr	r1, [r4, #80]	@ 0x50
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #80]	@ 0x50
	ldr	r1, [r0]
	ldrh	r2, [r6, #6]
	orr	r1, r1, r2
	str	r1, [r0]
	ldrh	r0, [sl]
	ldr	r1, [r4, #84]	@ 0x54
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #84]	@ 0x54
	ldr	r1, [r0]
	ldrh	r2, [sl, #2]
	orr	r1, r1, r2
	str	r1, [r0]
	mov	r1, r8
	mov	r0, r9
	bl _a01C22C
	str	r0, [sp]
	mov	r1, r7
	mov	r0, r9
	bl _a01C314
	cmp	r5, #0
	mov	fp, #0
	cmpne	r5, #3
	str	r0, [sp, #12]
	beq _a019A2C
	b _a019A40
	ldr	r0, [r4, #100]	@ 0x64
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	movw	r2, #8208	@ 0x2010
	orr	r1, r1, r2
	b _a019AB8
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	bic	r1, r1, #17
	str	r1, [r0]
	ldr	r0, [r4, #100]	@ 0x64
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	b _a019A68
	mov	r1, r8
	mov	r0, r9
	bl _a01C244
	cmp	r0, #0
	movne	fp, #1
	mov	r1, r7
	mov	r0, r9
	bl _a01C298
	ldr	r2, [sp, #12]
	mov	r3, fp
	str	r0, [sp, #4]
	mov	r1, r6
	mov	r0, sl
	str	r4, [sp, #8]
	bl _a0196F0
	ldr	r0, [r4]
	ldr	r1, [r0]
	movw	r2, #8465	@ 0x2111
	orr	r1, r1, r2
	str	r1, [r0]
	cmp	r5, #1
	beq _a019ABC
	add	r0, r9, r9, lsl #5
	ldr	r1, [pc, #1216]	@ 0x19f50
	add	r0, r1, r0, lsl #4
	add	r1, r7, r7, lsl #1
	add	r1, r1, r7, lsl #3
	add	r0, r0, r1, lsl #3
	ldr	r1, [r4, #124]	@ 0x7c
	ldr	r1, [r1]
	ldr	r2, [r0, #20]
	str	r1, [r2]
	ldr	r0, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_019AC4 @ 0x019AC4 (104 B) ---- */
	.section .t019AC4,"ax",%progbits
	.global _f019AC4
_f019AC4:
	cmp	r1, #1
	mov	ip, r0
	mov	r0, #0
	beq _a019AF8
	ldrh	r1, [r2]
	ldrh	ip, [r3, #2]
	cmp	r1, ip
	bcc _a019B24
	ldrh	r1, [r2, #2]
	ldrh	r2, [r3, #6]
	cmp	r2, r1
	bls _a019B28
	b _a019B24
	cmp	ip, #0
	cmpne	ip, #1
	bne _a019B28
	ldrh	r1, [r2]
	ldrh	ip, [r3, #2]
	cmp	r1, ip
	bcc _a019B24
	ldrh	r1, [r2, #2]
	ldrh	r2, [r3, #6]
	cmp	r2, r1
	bls _a019B28
	mov	r0, #1
	bx	lr

/* ---- f_019B2C @ 0x019B2C (1088 B) ---- */
	.section .t019B2C,"ax",%progbits
	.global _f019B2C
_f019B2C:
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r2
	sub	sp, sp, #12
	mov	r6, r1
	mov	r7, r0
	bl _a01C354
	ldrb	r1, [r5, #1]
	mov	r8, r0
	mov	r2, r0
	add	r3, r5, #20
	mov	r0, r6
	bl _a019AC4
	cmp	r6, #0
	mov	r9, r0
	cmpne	r6, #1
	cmpne	r6, #5
	bne _a019B90
	add	r3, r5, #20
	ldrb	r0, [r5, #1]
	mov	r2, r8
	mov	r1, r6
	str	r9, [sp, #4]
	str	r0, [sp]
	mov	r0, r7
	bl _a0198D0
	ldr	r1, [pc, #952]	@ 0x19f50
	add	r0, r7, r7, lsl #5
	add	r0, r1, r0, lsl #4
	add	r1, r6, r6, lsl #1
	add	r1, r1, r6, lsl #3
	add	r4, r0, r1, lsl #3
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	ldr	r2, [pc, #924]	@ 0x19f54
	and	r1, r1, r2
	str	r1, [r0]
	ldrb	r0, [r5]
	cmp	r0, #0
	beq _a019BD8
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	orr	r1, r1, #65536	@ 0x10000
	str	r1, [r0]
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	ldrb	r2, [r5, #1]
	orr	r1, r1, r2, lsl #8
	str	r1, [r0]
	ldrb	r0, [r5, #3]
	cmp	r0, #0
	beq _a019C08
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	ldrb	r0, [r5, #1]
	cmp	r0, #2
	beq _a019CDC
	ldr	r0, [r5, #4]
	ldr	r1, [r4, #12]
	bic	r0, r0, #7
	str	r0, [r1]
	ldr	r0, [r4, #16]
	ldr	r1, [r0]
	ldr	r2, [pc, #804]	@ 0x19f58
	and	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #16]
	ldr	r1, [r0]
	ldrh	r2, [r5, #8]
	orr	r1, r1, r2, lsl #16
	str	r1, [r0]
	movw	r0, #2047	@ 0x7ff
	ldr	r1, [r4, #24]
	str	r0, [r1]
	ldr	r0, [r4, #24]
	ldr	r2, [r0]
	ldrh	r3, [r8]
	ldr	r1, [pc, #752]	@ 0x19f5c
	add	r3, r1, r3, lsl #16
	orr	r2, r2, r3
	str	r2, [r0]
	ldr	r0, [r4, #28]
	ldr	r2, [r0]
	ldr	r3, [pc, #732]	@ 0x19f60
	and	r2, r2, r3
	str	r2, [r0]
	ldr	r0, [r4, #28]
	ldr	r2, [r0]
	ldrb	r3, [r5, #17]
	orr	r2, r2, r3, lsl #28
	str	r2, [r0]
	ldr	r0, [r4, #28]
	ldr	r2, [r0]
	ldrh	r3, [r8, #2]
	add	r1, r1, r3, lsl #16
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #28]
	ldr	r1, [r0]
	ldrb	r2, [r5, #19]
	orr	r1, r1, r2, lsl #10
	str	r1, [r0]
	ldrb	r0, [r5, #1]
	cmp	r0, #0
	cmpne	r0, #1
	bne _a019D1C
	b _a019CFC
	ldrb	r0, [r5, #2]
	cmp	r0, #0
	ldr	r0, [r4, #8]
	ldr	r1, [r0]
	orrne	r1, r1, #16
	biceq	r1, r1, #16
	str	r1, [r0]
	b _a019C14
	ldrb	r1, [r5, #17]
	ldr	r0, [r5, #4]
	bl _a0196D0
	mov	r1, r0
	ldr	r0, [r4, #28]
	ldr	r2, [r0]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	bic	r1, r1, #3
	str	r1, [r0]
	cmp	r6, #0
	ldr	r0, [r4, #32]
	cmpne	r6, #5
	ldr	r1, [r0]
	orrne	r1, r1, #1
	str	r1, [r0]
	ldrh	r0, [r5, #20]
	ldr	r1, [r4, #36]	@ 0x24
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #36]	@ 0x24
	ldr	r1, [r0]
	ldrh	r2, [r5, #22]
	orr	r1, r1, r2
	str	r1, [r0]
	ldrh	r0, [r5, #24]
	ldr	r1, [r4, #40]	@ 0x28
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #40]	@ 0x28
	ldr	r1, [r0]
	ldrh	r2, [r5, #26]
	orr	r1, r1, r2
	str	r1, [r0]
	cmp	r6, #1
	cmpne	r6, #2
	cmpne	r6, #3
	bne _a019DF0
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	bic	r1, r1, #53248	@ 0xd000
	str	r1, [r0]
	ldr	r0, [r4, #36]	@ 0x24
	ldr	r0, [r0]
	ldr	r1, [r4, #44]	@ 0x2c
	str	r0, [r1]
	ldr	r0, [r4, #40]	@ 0x28
	ldr	r0, [r0]
	ldr	r1, [r4, #48]	@ 0x30
	str	r0, [r1]
	ldr	r0, [r4, #52]	@ 0x34
	ldr	r1, [r0]
	ldr	r2, [pc, #392]	@ 0x19f64
	and	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4, #56]	@ 0x38
	ldr	r1, [r0]
	orr	r1, r1, #16711680	@ 0xff0000
	str	r1, [r0]
	ldr	r0, [r4, #56]	@ 0x38
	ldr	r1, [r0]
	bic	r1, r1, #1
	str	r1, [r0]
	cmp	r6, #0
	cmpne	r6, #5
	bne _a019E34
	ldr	r0, [r4, #68]	@ 0x44
	ldr	r1, [r0]
	orr	r1, r1, #-16777216	@ 0xff000000
	str	r1, [r0]
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	orr	r1, r1, #-16777216	@ 0xff000000
	str	r1, [r0]
	cmp	r6, #0
	beq _a019E54
	cmp	r6, #1
	beq _a019E54
	mov	r1, #4
	mov	r0, r7
	bl _a01C444
	orrs	r0, r0, r6
	bne _a019F2C
	b _a019F1C
	ldr	r0, [r4, #28]
	ldr	r1, [r0]
	bic	r1, r1, #57344	@ 0xe000
	str	r1, [r0]
	ldrb	r0, [r5, #17]
	cmp	r0, #8
	ldr	r0, [r4, #28]
	ldr	r1, [r0]
	bne _a019E90
	ldrb	r2, [r5, #18]
	orr	r1, r1, r2, lsl #13
	str	r1, [r0]
	ldr	r0, [r4, #28]
	ldr	r1, [r0]
	orr	r1, r1, #256	@ 0x100
	str	r1, [r0]
	mov	r3, r9
	ldrb	r2, [r5, #1]
	mov	r1, r6
	mov	r0, r7
	bl _a0195D8
	mov	r1, r6
	mov	r0, r7
	bl _a01C2F4
	mov	r5, r0
	mov	r2, r0
	mov	r1, r6
	mov	r0, r7
	bl _a019440
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl _a0193F8
	ldr	r1, [pc, #136]	@ 0x19f68
	add	r0, r7, r7, lsl #2
	add	r0, r0, r7, lsl #3
	cmp	r6, #0
	add	r0, r1, r0, lsl #3
	addne	r0, r0, #52	@ 0x34
	cmp	r5, #0
	ldr	r1, [r0, #8]
	ldr	r2, [r1]
	biceq	r2, r2, #16
	orrne	r2, r2, #16
	str	r2, [r1]
	ldr	r0, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	b _a019E3C
	mov	r2, #0
	mov	r1, #1
	mov	r0, r7
	bl _a0193F8
	ldr	r0, [r4]
	ldr	r1, [r0]
	movw	r2, #273	@ 0x111
	orr	r1, r1, r2
	str	r1, [r0]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, pc}
	andscs	r4, r6, r8, ror #15
	andscs	r4, r6, r8, asr r8
	andscs	r4, r6, r8, lsr lr
	/* 19F54: @ <UNDEFINED> instruction: 0xfffefcfe */
	.word 0xFFFEFCFE
	andhi	pc, r0, r0, lsl #24
	/* 19F5C: @ <UNDEFINED> instruction: 0xffff0000 */
	.word 0xFFFF0000
	stmdaeq	r0, {r6, r7, r8, r9, sp, lr, pc}
	/* 19F64: cdp2	15, 0, cr15, cr0, cr0, {0} */
	.word 0xFE00FF00
	andscs	r4, r6, r8, lsr #25

/* ---- f_019F6C @ 0x019F6C (292 B) ---- */
	.section .t019F6C,"ax",%progbits
	.global _f019F6C
_f019F6C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r3
	mov	r5, r2
	mov	r8, r1
	mov	r6, r0
	bl _a01C1F4
	mov	r7, r0
	mov	r3, r4
	mov	r2, r5
	mov	r1, r8
	mov	r0, r6
	bl _a0194C4
	mov	r8, r0
	mov	r1, #3
	mov	r0, r6
	bl _a01C444
	cmp	r0, #0
	beq _a01A08C
	add	r1, r6, r6, lsl #5
	ldr	r0, [pc, #-112]	@ 0x19f50
	cmp	r8, #0
	add	r5, r0, r1, lsl #4
	add	r4, r5, #352	@ 0x160
	beq _a019FD8
	cmp	r7, #0
	beq _a01A04C
	b _a01A07C
	mov	r0, r6
	bl _a01C204
	cmp	r0, #0
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	beq _a01A03C
	orr	r1, r1, #4
	str	r1, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	bic	r1, r1, #3
	str	r1, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	orr	r1, r1, #3
	str	r1, [r0]
	ldr	r0, [r5, #36]	@ 0x24
	ldr	r0, [r0]
	ldr	r1, [r4, #36]	@ 0x24
	str	r0, [r1]
	ldr	r0, [r5, #40]	@ 0x28
	ldr	r0, [r0]
	ldr	r1, [r4, #40]	@ 0x28
	str	r0, [r1]
	b _a01A07C
	bic	r1, r1, #4
	str	r1, [r0]
	add	r5, r5, #88	@ 0x58
	b _a019FF8
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	orr	r1, r1, #4
	str	r1, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	bic	r1, r1, #3
	str	r1, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #272	@ 0x110
	str	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_01A090 @ 0x01A090 (576 B) ---- */
	.section .t01A090,"ax",%progbits
	.global _f01A090
_f01A090:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r2
	sub	sp, sp, #8
	mov	r6, r1
	mov	r8, r0
	bl _a01C2B4
	mov	r7, r0
	mov	r1, r6
	mov	r0, r8
	bl _a01C334
	mov	r4, r0
	mov	r1, r6
	mov	r0, r8
	bl _a01C354
	mov	sl, r0
	mov	r2, r0
	mov	r3, r4
	mov	r1, r7
	mov	r0, r6
	bl _a019AC4
	cmp	r6, #0
	mov	r9, r0
	cmpne	r6, #1
	cmpne	r6, #5
	bne _a01A110
	mov	r3, r4
	mov	r2, sl
	mov	r1, r6
	mov	r0, r8
	str	r7, [sp]
	str	r9, [sp, #4]
	bl _a0198D0
	ldr	r1, [pc, #-456]	@ 0x19f50
	add	r0, r8, r8, lsl #5
	add	r0, r1, r0, lsl #4
	add	r1, r6, r6, lsl #1
	add	r1, r1, r6, lsl #3
	add	r4, r0, r1, lsl #3
	ldr	r0, [r5]
	cmp	r0, #0
	beq _a01A188
	ldr	r1, [r4, #12]
	bic	r0, r0, #7
	str	r0, [r1]
	cmp	r7, #0
	cmpne	r7, #1
	bne _a01A188
	mov	r1, r6
	mov	r0, r8
	bl _a01C2D4
	mov	r1, r0
	ldr	r0, [r4, #28]
	ldr	r2, [r0]
	bic	r2, r2, #63	@ 0x3f
	str	r2, [r0]
	ldr	r0, [r5]
	bl _a0196D0
	mov	r1, r0
	ldr	r0, [r4, #28]
	ldr	r2, [r0]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r5, #4]
	cmp	r0, #0
	beq _a01A1F0
	ldr	r0, [r4, #24]
	ldr	r1, [r0]
	bfc	r1, #16, #11
	str	r1, [r0]
	ldr	r0, [r4, #24]
	ldr	r2, [r0]
	ldr	r1, [r5, #4]
	ldrh	r3, [r1]
	ldr	r1, [pc, #-608]	@ 0x19f5c
	add	r3, r1, r3, lsl #16
	orr	r2, r2, r3
	str	r2, [r0]
	ldr	r0, [r4, #28]
	ldr	r2, [r0]
	bfc	r2, #16, #11
	str	r2, [r0]
	ldr	r0, [r4, #28]
	ldr	r2, [r0]
	ldr	r3, [r5, #4]
	ldrh	r3, [r3, #2]
	add	r1, r1, r3, lsl #16
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r5, #12]
	cmp	r0, #0
	beq _a01A230
	ldrsb	r0, [r0]
	cmn	r0, #1
	beq _a01A230
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	bic	r1, r1, #3
	str	r1, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	ldr	r2, [r5, #12]
	ldrsb	r2, [r2]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r5, #8]
	cmp	r0, #0
	beq _a01A290
	ldr	r1, [r4, #36]	@ 0x24
	ldrh	r0, [r0]
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #36]	@ 0x24
	ldr	r1, [r0]
	ldr	r2, [r5, #8]
	ldrh	r2, [r2, #2]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r5, #8]
	ldr	r1, [r4, #40]	@ 0x28
	ldrh	r0, [r0, #4]
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #40]	@ 0x28
	ldr	r1, [r0]
	ldr	r2, [r5, #8]
	ldrh	r2, [r2, #6]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #17
	str	r1, [r0]
	cmp	r6, #0
	cmpne	r6, #1
	bne _a01A2C8
	add	sp, sp, #8
	mov	r3, r9
	mov	r2, r7
	mov	r1, r6
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
	b _a019F6C
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_01A2D0 @ 0x01A2D0 (480 B) ---- */
	.section .t01A2D0,"ax",%progbits
	.global _f01A2D0
_f01A2D0:
	add	r1, r1, #1
	cmp	r1, #10
	ldrcc	pc, [pc, r1, lsl #2]
	bx	lr
	andscs	sl, r1, r0, lsl r4
	andscs	sl, r1, r8, lsl #6
	andscs	sl, r1, ip, lsr #6
	andscs	sl, r1, r0, asr r3
	andscs	sl, r1, r4, ror r3
	/* 1A2F4: mulscs	r1, r0, r3 */
	.word 0x2011A390
	/* 1A2F8: @ <UNDEFINED> instruction: 0x2011a3b0 */
	.word 0x2011A3B0
	/* 1A2FC: @ <UNDEFINED> instruction: 0x2011a3d0 */
	.word 0x2011A3D0
	/* 1A300: @ <UNDEFINED> instruction: 0x2011a2dc */
	.word 0x2011A2DC
	/* 1A304: @ <UNDEFINED> instruction: 0x2011a3f0 */
	.word 0x2011A3F0
	add	r1, r0, r0, lsl #2
	add	r0, r1, r0, lsl #6
	ldr	r1, [pc, #-972]	@ 0x19f4c
	add	r0, r1, r0, lsl #3
	ldr	r0, [r0, #108]	@ 0x6c
	ldr	r1, [r0]
	ldr	r2, [pc, #2180]	@ 0x1abac
	orr	r1, r1, r2
	b _a01A408
	add	r1, r0, r0, lsl #2
	add	r0, r1, r0, lsl #6
	ldr	r1, [pc, #-1008]	@ 0x19f4c
	add	r0, r1, r0, lsl #3
	ldr	r0, [r0, #292]	@ 0x124
	ldr	r1, [r0]
	ldr	r2, [pc, #2144]	@ 0x1abac
	orr	r1, r1, r2
	b _a01A408
	add	r1, r0, r0, lsl #2
	add	r0, r1, r0, lsl #6
	ldr	r1, [pc, #-1044]	@ 0x19f4c
	add	r0, r1, r0, lsl #3
	ldr	r0, [r0, #476]	@ 0x1dc
	ldr	r1, [r0]
	orr	r1, r1, #17
	str	r1, [r0]
	bx	lr
	ldr	r1, [pc, #-1068]	@ 0x19f50
	add	r0, r0, r0, lsl #5
	ldr	r0, [r1, r0, lsl #4]
	ldr	r1, [r0]
	orr	r1, r1, #17
	str	r1, [r0]
	bx	lr
	ldr	r1, [pc, #-1096]	@ 0x19f50
	add	r0, r0, r0, lsl #5
	add	r0, r1, r0, lsl #4
	ldr	r0, [r0, #88]	@ 0x58
	ldr	r1, [r0]
	orr	r1, r1, #17
	str	r1, [r0]
	bx	lr
	ldr	r1, [pc, #-1128]	@ 0x19f50
	add	r0, r0, r0, lsl #5
	add	r0, r1, r0, lsl #4
	ldr	r0, [r0, #176]	@ 0xb0
	ldr	r1, [r0]
	orr	r1, r1, #17
	str	r1, [r0]
	bx	lr
	ldr	r1, [pc, #-1160]	@ 0x19f50
	add	r0, r0, r0, lsl #5
	add	r0, r1, r0, lsl #4
	ldr	r0, [r0, #264]	@ 0x108
	ldr	r1, [r0]
	orr	r1, r1, #17
	str	r1, [r0]
	bx	lr
	ldr	r1, [pc, #-1192]	@ 0x19f50
	add	r0, r0, r0, lsl #5
	add	r0, r1, r0, lsl #4
	ldr	r0, [r0, #440]	@ 0x1b8
	ldr	r1, [r0]
	orr	r1, r1, #17
	str	r1, [r0]
	bx	lr
	add	r1, r0, r0, lsl #2
	add	r2, r1, r0, lsl #6
	ldr	r1, [pc, #-1236]	@ 0x19f4c
	add	r1, r1, r2, lsl #3
	ldr	r2, [r1, #108]	@ 0x6c
	ldr	ip, [r2]
	ldr	r3, [pc, #1916]	@ 0x1abac
	orr	ip, ip, r3
	str	ip, [r2]
	ldr	r2, [r1, #292]	@ 0x124
	ldr	ip, [r2]
	orr	r3, r3, ip
	str	r3, [r2]
	ldr	r1, [r1, #476]	@ 0x1dc
	ldr	r2, [r1]
	orr	r2, r2, #17
	str	r2, [r1]
	add	r1, r0, r0, lsl #5
	ldr	r2, [pc, #-1296]	@ 0x19f50
	ldr	r0, [r2, r1, lsl #4]
	ldr	r3, [r0]
	orr	r3, r3, #17
	str	r3, [r0]
	add	r0, r2, r1, lsl #4
	ldr	r1, [r0, #88]	@ 0x58
	ldr	r2, [r1]
	orr	r2, r2, #17
	str	r2, [r1]
	ldr	r1, [r0, #176]	@ 0xb0
	ldr	r2, [r1]
	orr	r2, r2, #17
	str	r2, [r1]
	ldr	r1, [r0, #264]	@ 0x108
	ldr	r2, [r1]
	orr	r2, r2, #17
	str	r2, [r1]
	ldr	r0, [r0, #440]	@ 0x1b8
	ldr	r1, [r0]
	orr	r1, r1, #17
	b _a01A408

/* ---- f_01A4B0 @ 0x01A4B0 (208 B) ---- */
	.section .t01A4B0,"ax",%progbits
	.global _f01A4B0
_f01A4B0:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	ldr	r2, [r2]
	mov	r7, r0
	cmp	r2, #0
	/* 1A4C4: blne	0x188c8 */
	.word 0x1BFFF8FF
	mov	r0, r7
	bl _a01C550
	ldr	r6, [pc, #1752]	@ 0x1abb0
	cmn	r5, #1
	mov	r8, r0
	moveq	r4, #0
	beq _a01A4F8
	mov	r1, #1
	mov	r0, r7
	ldr	r2, [r6, r5, lsl #2]
	blx	r2
	b _a01A528
	sxtb	r1, r4
	mov	r0, r7
	bl _a01C4E0
	cmp	r0, #0
	beq _a01A51C
	ldr	r2, [r6, r4, lsl #2]
	mov	r1, #1
	mov	r0, r7
	blx	r2
	add	r4, r4, #1
	cmp	r4, #9
	bcc _a01A4F8
	mov	r1, r5
	mov	r0, r7
	bl _a01A2D0
	mov	r0, r7
	bl _a01C550
	cmp	r8, #0
	bne _a01A57C
	cmp	r0, #0
	beq _a01A57C
	add	r0, r7, r7, lsl #2
	ldr	r1, [pc, #-1548]	@ 0x19f4c
	add	r0, r0, r7, lsl #6
	add	r0, r1, r0, lsl #3
	ldr	r1, [r0, #380]	@ 0x17c
	ldr	r2, [r1]
	orr	r2, r2, #65536	@ 0x10000
	str	r2, [r1]
	ldr	r0, [r0, #368]	@ 0x170
	ldr	r1, [r0]
	orr	r1, r1, #256	@ 0x100
	str	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_01A580 @ 0x01A580 (192 B) ---- */
	.section .t01A580,"ax",%progbits
	.global _f01A580
_f01A580:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r7, r0
	bl _a01C550
	ldr	r6, [pc, #1560]	@ 0x1abb0
	cmn	r5, #1
	mov	r8, r0
	moveq	r4, #0
	beq _a01A5B8
	mov	r1, #0
	mov	r0, r7
	ldr	r2, [r6, r5, lsl #2]
	blx	r2
	b _a01A5E8
	sxtb	r1, r4
	mov	r0, r7
	bl _a01C518
	cmp	r0, #0
	beq _a01A5DC
	ldr	r2, [r6, r4, lsl #2]
	mov	r1, #0
	mov	r0, r7
	blx	r2
	add	r4, r4, #1
	cmp	r4, #9
	bcc _a01A5B8
	mov	r1, r5
	mov	r0, r7
	bl _a01A2D0
	mov	r0, r7
	bl _a01C550
	cmp	r8, #0
	beq _a01A63C
	cmp	r0, #0
	bne _a01A63C
	add	r0, r7, r7, lsl #2
	ldr	r1, [pc, #-1740]	@ 0x19f4c
	add	r0, r0, r7, lsl #6
	add	r0, r1, r0, lsl #3
	ldr	r1, [r0, #380]	@ 0x17c
	ldr	r2, [r1]
	bic	r2, r2, #65536	@ 0x10000
	str	r2, [r1]
	ldr	r0, [r0, #368]	@ 0x170
	ldr	r1, [r0]
	orr	r1, r1, #256	@ 0x100
	str	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_01A640 @ 0x01A640 (316 B) ---- */
	.section .t01A640,"ax",%progbits
	.global _f01A640
_f01A640:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	mov	r1, #4
	bl _a01C4E0
	cmp	r4, #4
	beq _a01A66C
	cmn	r4, #1
	bne _a01A6D4
	cmp	r0, #0
	beq _a01A6D4
	mov	r0, r5
	bl _a0184D4
	add	r0, r5, r5, lsl #2
	add	r1, r0, r5, lsl #6
	ldr	r0, [pc, #-1848]	@ 0x19f4c
	add	r1, r0, r1, lsl #3
	ldr	r2, [r1, #12]
	ldr	r0, [r2]
	bic	r0, r0, #256	@ 0x100
	str	r0, [r2]
	ldr	r2, [r1]
	ldr	r0, [r2]
	orr	r0, r0, #256	@ 0x100
	str	r0, [r2]
	ldr	r2, [r1, #196]	@ 0xc4
	ldr	r0, [r2]
	orr	r0, r0, #256	@ 0x100
	str	r0, [r2]
	ldr	r0, [r1, #184]	@ 0xb8
	ldr	r1, [r0]
	orr	r1, r1, #256	@ 0x100
	str	r1, [r0]
	mov	r2, #0
	mov	r1, #1
	mov	r0, r5
	bl _a0193F8
	mov	r1, #3
	mov	r0, r5
	bl _a01C4E0
	cmp	r4, #3
	beq _a01A6F8
	cmn	r4, #1
	bne _a01A778
	cmp	r0, #0
	beq _a01A778
	add	r0, r5, r5, lsl #5
	ldr	r1, [pc, #-1972]	@ 0x19f50
	add	r0, r1, r0, lsl #4
	ldr	r1, [r0, #384]	@ 0x180
	ldr	r2, [r1]
	bic	r2, r2, #4096	@ 0x1000
	str	r2, [r1]
	ldr	r1, [r0, #384]	@ 0x180
	ldr	r2, [r1]
	orr	r2, r2, #4
	str	r2, [r1]
	ldr	r1, [r0, #384]	@ 0x180
	ldr	r2, [r1]
	bic	r2, r2, #3
	str	r2, [r1]
	ldr	r1, [r0, #384]	@ 0x180
	ldr	r2, [r1]
	orr	r2, r2, #1
	str	r2, [r1]
	ldr	r1, [r0, #404]	@ 0x194
	ldr	r2, [r1]
	ldr	r3, [pc, #-2032]	@ 0x19f64
	and	r2, r2, r3
	str	r2, [r1]
	ldr	r1, [r0, #408]	@ 0x198
	ldr	r2, [r1]
	orr	r2, r2, #16711680	@ 0xff0000
	str	r2, [r1]
	ldr	r0, [r0, #352]	@ 0x160
	ldr	r1, [r0]
	orr	r1, r1, #272	@ 0x110
	str	r1, [r0]
	pop	{r4, r5, r6, pc}

/* ---- f_01A77C @ 0x01A77C (264 B) ---- */
	.section .t01A77C,"ax",%progbits
	.global _f01A77C
_f01A77C:
	ldr	r3, [pc, #1072]	@ 0x1abb4
	cmp	r2, #0
	push	{r4, r5}
	add	r0, r3, r0, lsl #5
	beq _a01A854
	ldr	r3, [r0, #24]
	ldr	ip, [r3]
	movw	r4, #32563	@ 0x7f33
	bic	ip, ip, r4
	str	ip, [r3]
	ldr	r3, [r0, #24]
	ldr	ip, [r3]
	ldr	r4, [r2, #4]
	orr	ip, ip, r4, lsl #8
	str	ip, [r3]
	ldr	r3, [r0, #24]
	ldr	ip, [r3]
	ldrb	r4, [r2]
	orr	ip, ip, r4, lsl #4
	str	ip, [r3]
	ldr	r3, [r0, #24]
	ldr	ip, [r3]
	ldrb	r4, [r2, #8]
	orr	ip, ip, r4
	str	ip, [r3]
	ldrb	ip, [r2, #16]
	ldr	r4, [r0, #28]
	lsl	ip, ip, #24
	str	ip, [r4]
	ldr	ip, [r0, #28]
	ldr	r4, [ip]
	ldrb	r5, [r2, #12]
	orr	r4, r4, r5, lsl #20
	str	r4, [ip]
	ldr	ip, [r0, #28]
	ldr	r4, [ip]
	ldrb	r3, [r2, #20]
	orr	r3, r4, r3, lsl #16
	str	r3, [ip]
	ldr	r3, [r0, #28]
	ldr	ip, [r3]
	ldr	r4, [r2, #28]
	orr	ip, ip, r4, lsl #8
	str	ip, [r3]
	ldr	r3, [r0, #28]
	ldr	ip, [r3]
	ldrb	r4, [r2, #24]
	orr	ip, ip, r4, lsl #4
	str	ip, [r3]
	ldr	r3, [r0, #28]
	ldr	ip, [r3]
	ldrb	r2, [r2, #32]
	orr	r2, r2, ip
	str	r2, [r3]
	cmp	r1, #0
	ldr	r1, [r0, #24]
	ldr	r2, [r1]
	biceq	r2, r2, #65536	@ 0x10000
	orrne	r2, r2, #65536	@ 0x10000
	str	r2, [r1]
	ldr	r0, [r0, #20]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	pop	{r4, r5}
	bx	lr

/* ---- f_01A884 @ 0x01A884 (36 B) ---- */
	.section .t01A884,"ax",%progbits
	.global _f01A884
_f01A884:
	ldr	r2, [pc, #812]	@ 0x1abb8
	add	r0, r0, r0, lsl #1
	add	r0, r2, r0, lsl #5
	ldrb	r2, [r1]
	add	r3, r0, r2, lsl #5
	add	r2, r1, #8
	ldrb	r0, [r1, #1]
	add	r1, r1, #2
	b _a018D08

/* ---- f_01A8A8 @ 0x01A8A8 (220 B) ---- */
	.section .t01A8A8,"ax",%progbits
	.global _f01A8A8
_f01A8A8:
	push	{r4, r5, r6, r7}
	cmp	r1, #0
	beq _a01A964
	ldr	ip, [r2, #44]	@ 0x2c
	ldrb	r6, [r1]
	mov	r4, #0
	add	r3, r1, #2
	mov	r5, #16777216	@ 0x1000000
	cmp	r6, #0
	streq	r4, [ip]
	strne	r5, [ip]
	ldr	ip, [r2, #44]	@ 0x2c
	ldr	r6, [ip]
	ldrb	r7, [r3]
	orr	r6, r6, r7, lsl #16
	str	r6, [ip]
	ldr	ip, [r2, #44]	@ 0x2c
	ldr	r6, [ip]
	ldrb	r7, [r3, #1]
	orr	r6, r6, r7, lsl #8
	str	r6, [ip]
	ldr	ip, [r2, #44]	@ 0x2c
	ldr	r6, [ip]
	ldrb	r3, [r3, #2]
	orr	r3, r3, r6
	str	r3, [ip]
	add	r3, r1, #5
	ldrb	r1, [r1, #1]
	cmp	r1, #0
	ldr	r1, [r2, #48]	@ 0x30
	streq	r4, [r1]
	strne	r5, [r1]
	ldr	r1, [r2, #48]	@ 0x30
	ldr	ip, [r1]
	ldrb	r4, [r3]
	orr	ip, ip, r4, lsl #16
	str	ip, [r1]
	ldr	r1, [r2, #48]	@ 0x30
	ldr	ip, [r1]
	ldrb	r4, [r3, #1]
	orr	ip, ip, r4, lsl #8
	str	ip, [r1]
	ldr	r1, [r2, #48]	@ 0x30
	ldr	ip, [r1]
	ldrb	r3, [r3, #2]
	orr	r3, r3, ip
	str	r3, [r1]
	cmp	r0, #0
	ldr	r0, [r2, #44]	@ 0x2c
	ldr	r1, [r0]
	biceq	r1, r1, #-2147483648	@ 0x80000000
	orrne	r1, r1, #-2147483648	@ 0x80000000
	str	r1, [r0]
	pop	{r4, r5, r6, r7}
	bx	lr

/* ---- f_01A984 @ 0x01A984 (372 B) ---- */
	.section .t01A984,"ax",%progbits
	.global _f01A984
_f01A984:
	push	{r4, r5}
	cmp	r1, #0
	beq _a01AAD8
	ldr	ip, [r2, #20]
	add	r3, r1, #1
	ldr	r4, [ip]
	bic	r4, r4, #63	@ 0x3f
	str	r4, [ip]
	ldr	ip, [r2, #20]
	ldr	r4, [ip]
	ldrb	r5, [r1, #5]
	orr	r4, r4, r5
	str	r4, [ip]
	ldrb	ip, [r1, #1]
	ldr	r4, [r2, #24]
	lsl	ip, ip, #24
	str	ip, [r4]
	ldr	ip, [r2, #24]
	ldr	r4, [ip]
	ldrb	r5, [r1, #2]
	orr	r4, r4, r5, lsl #16
	str	r4, [ip]
	ldr	ip, [r2, #24]
	ldr	r4, [ip]
	ldrb	r5, [r3, #2]
	orr	r4, r4, r5, lsl #8
	str	r4, [ip]
	ldr	ip, [r2, #24]
	ldr	r4, [ip]
	ldrb	r3, [r3, #3]
	orr	r3, r3, r4
	str	r3, [ip]
	add	r3, r1, #6
	ldrb	ip, [r1]
	ldr	r4, [r2, #28]
	cmp	ip, #0
	moveq	ip, #0
	movne	ip, #65536	@ 0x10000
	str	ip, [r4]
	ldr	ip, [r2, #28]
	ldr	r4, [ip]
	ldrb	r5, [r3, #4]
	orr	r4, r4, r5
	str	r4, [ip]
	ldrb	ip, [r3]
	ldr	r4, [r2, #32]
	lsl	ip, ip, #24
	str	ip, [r4]
	ldr	ip, [r2, #32]
	ldr	r4, [ip]
	ldrb	r5, [r3, #1]
	orr	r4, r4, r5, lsl #16
	str	r4, [ip]
	ldr	ip, [r2, #32]
	ldr	r4, [ip]
	ldrb	r5, [r3, #2]
	orr	r4, r4, r5, lsl #8
	str	r4, [ip]
	ldr	ip, [r2, #32]
	ldr	r4, [ip]
	ldrb	r3, [r3, #3]
	orr	r3, r3, r4
	str	r3, [ip]
	ldrb	r3, [r1, #15]
	ldr	ip, [r2, #36]	@ 0x24
	str	r3, [ip]
	ldrb	r3, [r1, #11]
	ldr	ip, [r2, #40]	@ 0x28
	lsl	r3, r3, #24
	str	r3, [ip]
	ldr	r3, [r2, #40]	@ 0x28
	ldr	ip, [r3]
	ldrb	r4, [r1, #12]
	orr	ip, ip, r4, lsl #16
	str	ip, [r3]
	ldr	r3, [r2, #40]	@ 0x28
	ldr	ip, [r3]
	ldrb	r4, [r1, #13]
	orr	ip, ip, r4, lsl #8
	str	ip, [r3]
	ldr	r3, [r2, #40]	@ 0x28
	ldr	ip, [r3]
	ldrb	r1, [r1, #14]
	orr	r1, r1, ip
	str	r1, [r3]
	cmp	r0, #0
	ldr	r0, [r2, #20]
	ldr	r1, [r0]
	biceq	r1, r1, #65536	@ 0x10000
	orrne	r1, r1, #65536	@ 0x10000
	str	r1, [r0]
	pop	{r4, r5}
	bx	lr

/* ---- f_01AAF8 @ 0x01AAF8 (196 B) ---- */
	.section .t01AAF8,"ax",%progbits
	.global _f01AAF8
_f01AAF8:
	push	{r4, r5, r6, r7, r8, lr}
	mov	ip, r2
	add	r2, r0, r0, lsl #2
	add	r0, r2, r0, lsl #3
	ldr	r2, [pc, #-2984]	@ 0x19f68
	ldr	r5, [sp, #32]
	ldr	r6, [sp, #28]
	add	r0, r2, r0, lsl #3
	add	r2, r1, r1, lsl #2
	add	r1, r2, r1, lsl #3
	ldr	r7, [sp, #24]
	add	r4, r0, r1, lsl #2
	mov	r1, r3
	mov	r2, r4
	mov	r0, ip
	bl _a01A984
	mov	r2, r4
	mov	r1, r6
	mov	r0, r7
	bl _a01A8A8
	cmp	r5, #0
	beq _a01AB98
	ldr	r1, [r4, #12]
	ldrh	r0, [r5]
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #12]
	ldr	r1, [r0]
	ldrh	r2, [r5, #2]
	orr	r1, r1, r2
	str	r1, [r0]
	ldrh	r0, [r5, #4]
	ldr	r1, [r4, #16]
	lsl	r0, r0, #16
	str	r0, [r1]
	ldr	r0, [r4, #16]
	ldr	r1, [r0]
	ldrh	r2, [r5, #6]
	orr	r1, r1, r2
	str	r1, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}
	andseq	r0, r0, r1, lsl r0
	andscs	r4, r6, r0, asr r7
	andscs	r4, r6, r8, lsl r8
	andscs	r4, r6, r8, ror sp

/* ---- f_01ABBC @ 0x01ABBC (164 B) ---- */
	.section .t01ABBC,"ax",%progbits
	.global _f01ABBC
_f01ABBC:
	add	ip, r0, r0, lsl #2
	cmp	r3, #0
	add	r0, ip, r0, lsl #3
	ldr	ip, [pc, #-3176]	@ 0x19f68
	push	{r4}		@ (str r4, [sp, #-4]!)
	add	r0, ip, r0, lsl #3
	add	ip, r1, r1, lsl #2
	add	r1, ip, r1, lsl #3
	add	r0, r0, r1, lsl #2
	beq _a01AC30
	ldrh	r1, [r3]
	ldr	ip, [r0, #4]
	lsl	r1, r1, #20
	str	r1, [ip]
	ldr	r1, [r0, #4]
	ldr	ip, [r1]
	ldrh	r4, [r3, #2]
	orr	ip, ip, r4, lsl #16
	str	ip, [r1]
	ldr	r1, [r0, #4]
	ldr	ip, [r1]
	ldrh	r4, [r3, #4]
	orr	ip, ip, r4, lsl #8
	str	ip, [r1]
	ldr	r1, [r0, #4]
	ldr	ip, [r1]
	ldrh	r3, [r3, #6]
	orr	r3, r3, ip
	str	r3, [r1]
	cmp	r2, #0
	ldr	r1, [r0, #4]
	ldr	r2, [r1]
	biceq	r2, r2, #16777216	@ 0x1000000
	orrne	r2, r2, #16777216	@ 0x1000000
	str	r2, [r1]
	ldr	r0, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_01AC60 @ 0x01AC60 (176 B) ---- */
	.section .t01AC60,"ax",%progbits
	.global _f01AC60
_f01AC60:
	ldr	r3, [pc, #-3352]	@ 0x19f50
	add	r0, r0, r0, lsl #5
	add	r0, r3, r0, lsl #4
	add	r3, r1, r1, lsl #1
	add	r1, r3, r1, lsl #3
	add	r0, r0, r1, lsl #3
	ldr	r1, [r2]
	cmp	r1, #0
	beq _a01ACD4
	ldr	r1, [r0, #68]	@ 0x44
	ldr	r3, [r1]
	bic	r3, r3, #-16777216	@ 0xff000000
	str	r3, [r1]
	ldr	r1, [r0, #68]	@ 0x44
	ldr	r3, [r1]
	ldr	ip, [r2]
	ldrb	ip, [ip]
	orr	r3, r3, ip, lsl #24
	str	r3, [r1]
	ldr	r1, [r0, #72]	@ 0x48
	ldr	r3, [r1]
	bic	r3, r3, #-16777216	@ 0xff000000
	str	r3, [r1]
	ldr	r1, [r0, #72]	@ 0x48
	ldr	r3, [r1]
	ldr	ip, [r2]
	ldrb	ip, [ip, #1]
	orr	r3, r3, ip, lsl #24
	str	r3, [r1]
	ldr	r1, [r2, #4]
	cmp	r1, #0
	beq _a01ACFC
	ldrb	r1, [r1]
	cmp	r1, #0
	ldr	r1, [r0, #32]
	ldr	r2, [r1]
	biceq	r2, r2, #16384	@ 0x4000
	orrne	r2, r2, #16384	@ 0x4000
	str	r2, [r1]
	ldr	r0, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	bx	lr

/* ---- f_01AD10 @ 0x01AD10 (92 B) ---- */
	.section .t01AD10,"ax",%progbits
	.global _f01AD10
_f01AD10:
	cmp	r0, #0
	beq _a01AD68
	ldr	r2, [r1, #36]	@ 0x24
	ldr	r2, [r2]
	ldr	r3, [r1, #40]	@ 0x28
	ldr	r3, [r3]
	ldrh	ip, [r0]
	add	r2, ip, r2, lsr #16
	ldrh	ip, [r0, #4]
	add	r3, ip, r3, lsr #16
	lsrs	ip, r2, #11
	movwne	r2, #2047	@ 0x7ff
	lsrs	ip, r3, #11
	ldrh	ip, [r0, #2]
	movwne	r3, #2047	@ 0x7ff
	orr	r2, ip, r2, lsl #16
	ldr	ip, [r1, #44]	@ 0x2c
	str	r2, [ip]
	ldrh	r0, [r0, #6]
	ldr	r1, [r1, #48]	@ 0x30
	orr	r0, r0, r3, lsl #16
	str	r0, [r1]
	bx	lr

/* ---- f_01AD6C @ 0x01AD6C (184 B) ---- */
	.section .t01AD6C,"ax",%progbits
	.global _f01AD6C
_f01AD6C:
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	bl _a01C204
	cmp	r5, r0
	beq _a01AE10
	mov	r1, r5
	mov	r0, r4
	bl _a01C184
	mov	r0, r4
	bl _a01C1F4
	mov	r6, r0
	mov	r1, #3
	mov	r0, r4
	bl _a01C444
	cmp	r6, #0
	bne _a01AE10
	cmp	r0, #0
	beq _a01AE10
	add	r1, r4, r4, lsl #5
	ldr	r0, [pc, #-3700]	@ 0x19f50
	cmp	r5, #0
	add	r2, r0, r1, lsl #4
	add	r0, r2, #352	@ 0x160
	ldr	r1, [r2, #384]	@ 0x180
	ldr	r3, [r1]
	beq _a01AE14
	orr	r3, r3, #4
	str	r3, [r1]
	ldr	r1, [r2, #36]	@ 0x24
	ldr	r1, [r1]
	ldr	r3, [r0, #36]	@ 0x24
	str	r1, [r3]
	ldr	r1, [r2, #40]	@ 0x28
	ldr	r1, [r1]
	ldr	r2, [r0, #40]	@ 0x28
	str	r1, [r2]
	ldr	r0, [r0]
	ldr	r1, [r0]
	orr	r1, r1, #272	@ 0x110
	str	r1, [r0]
	pop	{r4, r5, r6, pc}
	bic	r3, r3, #4
	str	r3, [r1]
	add	r2, r2, #88	@ 0x58
	b _a01ADE0

/* ---- f_01AE24 @ 0x01AE24 (308 B) ---- */
	.section .t01AE24,"ax",%progbits
	.global _f01AE24
_f01AE24:
	push	{r4, r5, r6, lr}
	mov	r5, r3
	ldr	r3, [pc, #-3812]	@ 0x19f50
	mov	r6, r1
	add	r1, r0, r0, lsl #5
	cmp	r2, #0
	add	r1, r3, r1, lsl #4
	add	r3, r6, r6, lsl #1
	add	r3, r3, r6, lsl #3
	add	r4, r1, r3, lsl #3
	ldr	r3, [pc, #-3844]	@ 0x19f50
	add	r1, r0, r0, lsl #5
	add	r1, r3, r1, lsl #4
	add	r3, r6, r6, lsl #1
	add	r3, r3, r6, lsl #3
	add	r1, r1, r3, lsl #3
	ldr	r1, [r1, #32]
	ldr	r2, [r1]
	biceq	r2, r2, #4096	@ 0x1000
	orrne	r2, r2, #4096	@ 0x1000
	str	r2, [r1]
	cmp	r5, #0
	beq _a01AF44
	ldr	r1, [r5, #8]
	cmp	r1, #0
	beq _a01AE94
	ldrb	r1, [r1]
	bl _a01AD6C
	ldr	r0, [r5]
	mov	r1, r4
	bl _a01AD10
	ldr	r0, [r5, #4]
	cmp	r0, #0
	beq _a01AF44
	cmp	r6, #4
	beq _a01AED0
	ldrb	r1, [r0, #4]
	cmp	r1, #0
	ldr	r1, [r4, #32]
	ldr	r2, [r1]
	biceq	r2, r2, #32768	@ 0x8000
	orrne	r2, r2, #32768	@ 0x8000
	str	r2, [r1]
	ldrsh	r1, [r0]
	cmp	r1, #0
	bge _a01AEF0
	ldr	r3, [r4, #52]	@ 0x34
	mov	r2, #16777216	@ 0x1000000
	rsb	r1, r1, #0
	str	r2, [r3]
	b _a01AEFC
	ldr	r3, [r4, #52]	@ 0x34
	mov	r2, #0
	str	r2, [r3]
	ldr	r2, [r4, #52]	@ 0x34
	ldr	r3, [r2]
	orr	r1, r3, r1, lsl #16
	str	r1, [r2]
	ldr	r1, [r4, #52]	@ 0x34
	ldr	r2, [r1]
	ldrb	r3, [r0, #2]
	orr	r2, r2, r3
	str	r2, [r1]
	ldr	r1, [r4, #56]	@ 0x38
	ldr	r2, [r1]
	bic	r2, r2, #16711680	@ 0xff0000
	str	r2, [r1]
	ldr	r1, [r4, #56]	@ 0x38
	ldr	r2, [r1]
	ldrb	r0, [r0, #3]
	orr	r0, r2, r0, lsl #16
	str	r0, [r1]
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	pop	{r4, r5, r6, pc}

/* ---- f_01AF58 @ 0x01AF58 (28 B) ---- */
	.section .t01AF58,"ax",%progbits
	.global _f01AF58
_f01AF58:
	and	r0, r0, #31
	movw	r1, #526	@ 0x20e
	smulbb	r0, r0, r1
	lsr	r0, r0, #5
	add	r0, r0, #1
	lsr	r0, r0, #1
	bx	lr

/* ---- f_01AF74 @ 0x01AF74 (12 B) ---- */
	.section .t01AF74,"ax",%progbits
	.global _f01AF74
_f01AF74:
	and	r0, r0, #15
	add	r0, r0, r0, lsl #4
	bx	lr

/* ---- f_01AF80 @ 0x01AF80 (28 B) ---- */
	.section .t01AF80,"ax",%progbits
	.global _f01AF80
_f01AF80:
	and	r0, r0, #63	@ 0x3f
	movw	r1, #518	@ 0x206
	smulbb	r0, r0, r1
	lsr	r0, r0, #6
	add	r0, r0, #1
	lsr	r0, r0, #1
	bx	lr

/* ---- f_01AF9C @ 0x01AF9C (304 B) ---- */
	.section .t01AF9C,"ax",%progbits
	.global _f01AF9C
_f01AF9C:
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #12
	ldrcc	pc, [pc, r1, lsl #2]
	pop	{r4, r5, r6, pc}
	andscs	sl, r1, r8, ror #31
	andscs	fp, r1, r8, lsl r0
	andscs	fp, r1, r4, lsr #32
	andscs	fp, r1, r4, asr r0
	andscs	fp, r1, r4, lsl #1
	/* 1AFCC: @ <UNDEFINED> instruction: 0x2011afb4 */
	.word 0x2011AFB4
	/* 1AFD0: @ <UNDEFINED> instruction: 0x2011afb4 */
	.word 0x2011AFB4
	/* 1AFD4: @ <UNDEFINED> instruction: 0x2011afb4 */
	.word 0x2011AFB4
	/* 1AFD8: @ <UNDEFINED> instruction: 0x2011afb4 */
	.word 0x2011AFB4
	/* 1AFDC: @ <UNDEFINED> instruction: 0x2011afb4 */
	.word 0x2011AFB4
	/* 1AFE0: mulscs	r1, r0, r0 */
	.word 0x2011B090
	andscs	fp, r1, r0, asr #1
	ubfx	r0, r4, #11, #5
	bl _a01AF58
	mov	r5, r0
	ubfx	r0, r4, #5, #6
	bl _a01AF80
	mov	r6, r0
	and	r0, r4, #31
	bl _a01AF58
	lsl	r1, r6, #16
	orr	r0, r1, r0, lsl #8
	orr	r0, r0, r5
	pop	{r4, r5, r6, pc}
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a0189B0
	ubfx	r0, r4, #10, #5
	bl _a01AF58
	mov	r5, r0
	ubfx	r0, r4, #5, #5
	bl _a01AF58
	mov	r6, r0
	and	r0, r4, #31
	bl _a01AF58
	lsl	r1, r6, #16
	orr	r0, r1, r0, lsl #8
	orr	r0, r0, r5
	pop	{r4, r5, r6, pc}
	ubfx	r0, r4, #8, #4
	bl _a01AF74
	mov	r5, r0
	ubfx	r0, r4, #4, #4
	bl _a01AF74
	mov	r6, r0
	and	r0, r4, #15
	bl _a01AF74
	lsl	r1, r6, #16
	orr	r0, r1, r0, lsl #8
	orr	r0, r0, r5
	pop	{r4, r5, r6, pc}
	bic	r0, r4, #-16777216	@ 0xff000000
	pop	{r4, r5, r6, lr}
	b _a0189B0
	ubfx	r0, r4, #11, #5
	bl _a01AF58
	mov	r5, r0
	ubfx	r0, r4, #6, #5
	bl _a01AF58
	mov	r6, r0
	ubfx	r0, r4, #1, #5
	bl _a01AF58
	lsl	r1, r6, #16
	orr	r0, r1, r0, lsl #8
	orr	r0, r0, r5
	pop	{r4, r5, r6, pc}
	lsr	r0, r4, #8
	pop	{r4, r5, r6, lr}
	b _a0189B0

/* ---- f_01B0CC @ 0x01B0CC (224 B) ---- */
	.section .t01B0CC,"ax",%progbits
	.global _f01B0CC
_f01B0CC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r2
	ldr	r2, [pc, #2052]	@ 0x1b8e0
	mov	r6, r1
	add	r1, r0, r0, lsl #5
	movs	r5, r3
	add	r1, r2, r1, lsl #4
	add	r2, r6, r6, lsl #1
	add	r2, r2, r6, lsl #3
	add	r4, r1, r2, lsl #3
	beq _a01B158
	mov	r1, r6
	bl _a01C2D4
	cmp	r0, #7
	mov	r7, r0
	cmpne	r7, #6
	cmpne	r7, #5
	beq _a01B184
	ldr	r1, [r5]
	bl _a01AF9C
	ldr	r1, [r4, #60]	@ 0x3c
	str	r0, [r1]
	mov	r0, r7
	ldr	r1, [r5, #4]
	bl _a01AF9C
	ldr	r1, [r4, #64]	@ 0x40
	str	r0, [r1]
	cmp	r6, #0
	ldr	r0, [r4, #64]	@ 0x40
	cmpne	r6, #5
	ldr	r1, [r0]
	ldrbne	r2, [r5, #8]
	orreq	r1, r1, #-16777216	@ 0xff000000
	orrne	r1, r1, r2, lsl #24
	str	r1, [r0]
	cmp	r8, #0
	ldr	r0, [r4, #56]	@ 0x38
	ldr	r1, [r0]
	biceq	r1, r1, #1
	orrne	r1, r1, #1
	str	r1, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}
	ldrb	r0, [r5]
	ldr	r1, [r4, #60]	@ 0x3c
	lsl	r0, r0, #24
	str	r0, [r1]
	ldr	r0, [r5, #4]
	bic	r0, r0, #-16777216	@ 0xff000000
	bl _a0189B0
	ldr	r1, [r4, #64]	@ 0x40
	str	r0, [r1]
	b _a01B138

/* ---- f_01B1AC @ 0x01B1AC (48 B) ---- */
	.section .t01B1AC,"ax",%progbits
	.global _f01B1AC
_f01B1AC:
	ldr	ip, [r0]
	mov	r3, #0
	ldr	r2, [r0, #4]
	cmp	ip, #0
	bls _a01B1D8
	ldr	ip, [r2], #4
	str	ip, [r1], #4
	add	r3, r3, #1
	ldr	ip, [r0]
	cmp	ip, r3
	bhi _a01B1C0
	bx	lr

/* ---- f_01B1DC @ 0x01B1DC (264 B) ---- */
	.section .t01B1DC,"ax",%progbits
	.global _f01B1DC
_f01B1DC:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r5, r1
	ldr	r1, [pc, #1776]	@ 0x1b8e0
	add	r0, r0, r7, lsl #5
	mov	r6, r2
	add	r0, r1, r0, lsl #4
	add	r1, r5, r5, lsl #1
	add	r1, r1, r5, lsl #3
	add	r4, r0, r1, lsl #3
	mov	r1, r5
	mov	r0, r7
	bl _a01C2D4
	cmp	r0, #7
	beq _a01B240
	add	r0, r7, r7, lsl #1
	ldr	r1, [pc, #1728]	@ 0x1b8e4
	add	r0, r1, r0, lsl #3
	ldr	r1, [r0, r5, lsl #2]
	mov	r0, r6
	bl _a01B1AC
	ldr	r0, [r4, #80]	@ 0x50
	ldr	r1, [r0]
	eor	r1, r1, #65536	@ 0x10000
	b _a01B2CC
	ldr	r0, [r6]
	cmp	r0, #1
	ldr	r0, [r6, #4]
	ldr	r0, [r0]
	beq _a01B284
	bl _a0189B0
	ldr	r1, [r4, #68]	@ 0x44
	str	r0, [r1]
	ldr	r0, [r6, #4]
	ldr	r0, [r0, #4]
	bl _a0189B0
	ldr	r1, [r4, #72]	@ 0x48
	str	r0, [r1]
	cmp	r5, #0
	cmpne	r5, #5
	beq _a01B2B0
	b _a01B2D0
	bl _a0189B0
	ldr	r1, [r4, #68]	@ 0x44
	str	r0, [r1]
	cmp	r5, #0
	cmpne	r5, #5
	bne _a01B2D0
	ldr	r0, [r4, #68]	@ 0x44
	ldr	r1, [r0]
	orr	r1, r1, #-16777216	@ 0xff000000
	str	r1, [r0]
	b _a01B2D0
	ldr	r0, [r4, #68]	@ 0x44
	ldr	r1, [r0]
	orr	r1, r1, #-16777216	@ 0xff000000
	str	r1, [r0]
	ldr	r0, [r4, #72]	@ 0x48
	ldr	r1, [r0]
	orr	r1, r1, #-16777216	@ 0xff000000
	str	r1, [r0]
	ldr	r0, [r4]
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_01B2E4 @ 0x01B2E4 (368 B) ---- */
	.section .t01B2E4,"ax",%progbits
	.global _f01B2E4
_f01B2E4:
	add	r2, r0, r0, lsl #1
	ldr	r3, [pc, #1528]	@ 0x1b8e8
	ldr	ip, [pc, #1524]	@ 0x1b8e8
	add	r0, r0, r0, lsl #1
	push	{r4}		@ (str r4, [sp, #-4]!)
	add	r2, r3, r2, lsl #5
	add	r0, ip, r0, lsl #5
	ldrb	r3, [r1]
	ldr	r0, [r0, #92]	@ 0x5c
	cmp	r3, #0
	ldr	r3, [r0]
	biceq	r3, r3, #4096	@ 0x1000
	orrne	r3, r3, #4096	@ 0x1000
	str	r3, [r0]
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq _a01B358
	ldr	ip, [r2, #76]	@ 0x4c
	ldrh	r3, [r0]
	str	r3, [ip]
	ldrh	r3, [r0, #2]
	ldr	ip, [r2, #80]	@ 0x50
	lsl	r3, r3, #16
	str	r3, [ip]
	ldr	r3, [r2, #80]	@ 0x50
	ldr	ip, [r3]
	ldrh	r0, [r0, #4]
	orr	r0, r0, ip
	str	r0, [r3]
	ldr	r0, [r1, #8]
	cmp	r0, #0
	beq _a01B39C
	ldr	ip, [r2, #84]	@ 0x54
	ldrb	r3, [r0]
	lsl	r3, r3, #16
	str	r3, [ip]
	ldr	r3, [r2, #84]	@ 0x54
	ldr	ip, [r3]
	ldrb	r4, [r0, #1]
	orr	ip, ip, r4, lsl #8
	str	ip, [r3]
	ldr	r3, [r2, #84]	@ 0x54
	ldr	ip, [r3]
	ldrb	r0, [r0, #2]
	orr	r0, r0, ip
	str	r0, [r3]
	ldr	r0, [r1, #12]
	cmp	r0, #0
	beq _a01B43C
	ldr	r1, [r2, #88]	@ 0x58
	ldr	r3, [r1]
	bic	r3, r3, #3145728	@ 0x300000
	str	r3, [r1]
	ldr	r1, [r2, #88]	@ 0x58
	ldr	r3, [r1]
	ldrb	ip, [r0]
	orr	r3, r3, ip, lsl #20
	str	r3, [r1]
	ldrb	r1, [r0]
	cmp	r1, #2
	bne _a01B43C
	ldr	r1, [r2, #88]	@ 0x58
	ldr	r3, [r1]
	movw	ip, #13107	@ 0x3333
	bic	r3, r3, ip
	str	r3, [r1]
	ldr	r1, [r2, #88]	@ 0x58
	ldr	r3, [r1]
	ldrb	ip, [r0, #1]
	orr	r3, r3, ip, lsl #12
	str	r3, [r1]
	ldr	r1, [r2, #88]	@ 0x58
	ldr	r3, [r1]
	ldrb	ip, [r0, #2]
	orr	r3, r3, ip, lsl #8
	str	r3, [r1]
	ldr	r1, [r2, #88]	@ 0x58
	ldr	r3, [r1]
	ldrb	ip, [r0, #3]
	orr	r3, r3, ip, lsl #4
	str	r3, [r1]
	ldr	r1, [r2, #88]	@ 0x58
	ldr	r3, [r1]
	ldrb	r0, [r0, #4]
	orr	r0, r0, r3
	str	r0, [r1]
	ldr	r0, [r2, #68]	@ 0x44
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_01B454 @ 0x01B454 (72 B) ---- */
	.section .t01B454,"ax",%progbits
	.global _f01B454
_f01B454:
	cmp	r0, #0
	movne	r2, #0
	bxeq	lr
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldrh	r3, [r0], #2
	ldr	ip, [r1, r2, lsl #2]
	lsl	r3, r3, #16
	str	r3, [ip]
	ldr	r3, [r1, r2, lsl #2]
	ldr	ip, [r3]
	ldrh	r4, [r0], #2
	orr	ip, ip, r4
	str	ip, [r3]
	add	r2, r2, #1
	cmp	r2, #16
	bcc _a01B464
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_01B49C @ 0x01B49C (172 B) ---- */
	.section .t01B49C,"ax",%progbits
	.global _f01B49C
_f01B49C:
	cmp	r0, #0
	bxeq	lr
	push	{r4}		@ (str r4, [sp, #-4]!)
	ldrb	r2, [r0], #1
	ldr	r3, [r1]
	lsl	r2, r2, #16
	str	r2, [r3]
	ldr	r2, [r1]
	ldr	r3, [r2]
	ldrb	ip, [r0], #1
	orr	r3, r3, ip, lsl #8
	str	r3, [r2]
	ldr	r2, [r1]
	ldr	r3, [r2]
	ldrb	ip, [r0]
	orr	r3, r3, ip
	str	r3, [r2]
	add	r2, r0, #1
	mov	r0, #1
	ldrb	r3, [r2], #1
	ldr	ip, [r1, r0, lsl #2]
	lsl	r3, r3, #24
	str	r3, [ip]
	ldr	r3, [r1, r0, lsl #2]
	ldr	ip, [r3]
	ldrb	r4, [r2], #1
	orr	ip, ip, r4, lsl #16
	str	ip, [r3]
	ldr	r3, [r1, r0, lsl #2]
	ldr	ip, [r3]
	ldrb	r4, [r2], #1
	orr	ip, ip, r4, lsl #8
	str	ip, [r3]
	ldr	r3, [r1, r0, lsl #2]
	ldr	ip, [r3]
	ldrb	r4, [r2], #1
	orr	ip, ip, r4
	str	ip, [r3]
	add	r0, r0, #1
	cmp	r0, #8
	bcc _a01B4E8
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_01B548 @ 0x01B548 (1840 B) ---- */
	.section .t01B548,"ax",%progbits
	.global _f01B548
_f01B548:
	push	{r4, r5, r6, lr}
	mov	r5, r2
	add	r2, r0, r0, lsl #1
	cmp	r1, #0
	add	r0, r2, r0, lsl #4
	ldr	r2, [pc, #904]	@ 0x1b8ec
	add	r4, r2, r0, lsl #4
	movne	r0, #1
	moveq	r0, #0
	ldr	r1, [r4]
	str	r0, [r1]
	cmp	r5, #0
	beq _a01B5F4
	ldr	r0, [r5, #4]
	add	r1, r4, #72	@ 0x48
	bl _a01B49C
	ldr	r0, [r5]
	add	r1, r4, #8
	bl _a01B454
	ldr	r0, [r4, #4]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	add	r1, r4, #172	@ 0xac
	ldr	r0, [r5, #12]
	bl _a01B49C
	ldr	r0, [r5, #8]
	add	r1, r4, #108	@ 0x6c
	bl _a01B454
	ldr	r0, [r4, #104]	@ 0x68
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	add	r1, r4, #272	@ 0x110
	ldr	r0, [r5, #20]
	bl _a01B49C
	ldr	r0, [r5, #16]
	add	r1, r4, #208	@ 0xd0
	bl _a01B454
	ldr	r0, [r4, #204]	@ 0xcc
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	pop	{r4, r5, r6, pc}
	ldrh	r2, [r0]
	ldr	r3, [r1, #8]
	lsl	r2, r2, #16
	str	r2, [r3]
	ldr	r2, [r1, #8]
	ldr	r3, [r2]
	ldrh	ip, [r0, #2]
	orr	r3, r3, ip
	str	r3, [r2]
	ldrb	r0, [r0, #6]
	cmp	r0, #0
	ldr	r0, [r1, #12]
	ldr	r1, [r0]
	biceq	r1, r1, #16
	orrne	r1, r1, #16
	str	r1, [r0]
	bx	lr
	ldrh	r2, [r0]
	ldr	r3, [r1, #16]
	lsl	r2, r2, #16
	str	r2, [r3]
	ldr	r2, [r1, #16]
	ldr	r3, [r2]
	ldrh	ip, [r0, #2]
	orr	r3, r3, ip
	str	r3, [r2]
	ldrb	r0, [r0, #6]
	cmp	r0, #0
	ldr	r0, [r1, #20]
	ldr	r1, [r0]
	biceq	r1, r1, #16
	orrne	r1, r1, #16
	str	r1, [r0]
	bx	lr
	ldrh	r2, [r0]
	ldr	r3, [r1, #24]
	lsl	r2, r2, #16
	str	r2, [r3]
	ldr	r2, [r1, #24]
	ldr	r3, [r2]
	ldrh	ip, [r0, #2]
	orr	r3, r3, ip
	str	r3, [r2]
	ldr	r2, [r1, #28]
	ldr	r3, [r2]
	bic	r3, r3, #272	@ 0x110
	str	r3, [r2]
	ldrb	r2, [r0, #5]
	cmp	r2, #0
	beq _a01B6D0
	ldr	r2, [r1, #28]
	ldr	r3, [r2]
	orr	r3, r3, #256	@ 0x100
	str	r3, [r2]
	ldrb	r0, [r0, #6]
	cmp	r0, #0
	beq _a01B6EC
	ldr	r0, [r1, #28]
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	bx	lr
	ldrh	r2, [r0]
	ldr	r3, [r1, #32]
	lsl	r2, r2, #16
	str	r2, [r3]
	ldr	r2, [r1, #32]
	ldr	r3, [r2]
	ldrh	ip, [r0, #2]
	orr	r3, r3, ip
	str	r3, [r2]
	ldr	r2, [r1, #36]	@ 0x24
	ldr	r3, [r2]
	bic	r3, r3, #272	@ 0x110
	str	r3, [r2]
	ldrb	r2, [r0, #5]
	cmp	r2, #0
	beq _a01B740
	ldr	r2, [r1, #36]	@ 0x24
	ldr	r3, [r2]
	orr	r3, r3, #256	@ 0x100
	str	r3, [r2]
	ldrb	r0, [r0, #6]
	cmp	r0, #0
	beq _a01B75C
	ldr	r0, [r1, #36]	@ 0x24
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	bx	lr
	ldrh	r2, [r0]
	ldr	r3, [r1, #40]	@ 0x28
	lsl	r2, r2, #16
	str	r2, [r3]
	ldr	r2, [r1, #40]	@ 0x28
	ldr	r3, [r2]
	ldrh	ip, [r0, #2]
	orr	r3, r3, ip
	str	r3, [r2]
	ldr	r2, [r1, #44]	@ 0x2c
	ldr	r3, [r2]
	bic	r3, r3, #272	@ 0x110
	str	r3, [r2]
	ldrb	r2, [r0, #5]
	cmp	r2, #0
	beq _a01B7B0
	ldr	r2, [r1, #44]	@ 0x2c
	ldr	r3, [r2]
	orr	r3, r3, #256	@ 0x100
	str	r3, [r2]
	ldrb	r0, [r0, #6]
	cmp	r0, #0
	beq _a01B7CC
	ldr	r0, [r1, #44]	@ 0x2c
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	bx	lr
	ldrh	r2, [r0]
	ldr	r3, [r1, #48]	@ 0x30
	lsl	r2, r2, #16
	str	r2, [r3]
	ldr	r2, [r1, #48]	@ 0x30
	ldr	r3, [r2]
	ldrh	ip, [r0, #2]
	orr	r3, r3, ip
	str	r3, [r2]
	ldr	r2, [r1, #52]	@ 0x34
	ldr	r3, [r2]
	movw	ip, #12560	@ 0x3110
	bic	r3, r3, ip
	str	r3, [r2]
	ldr	r2, [r1, #52]	@ 0x34
	ldr	r3, [r2]
	ldrb	ip, [r0, #4]
	orr	r3, r3, ip, lsl #12
	str	r3, [r2]
	ldrb	r2, [r0, #5]
	cmp	r2, #0
	beq _a01B838
	ldr	r2, [r1, #52]	@ 0x34
	ldr	r3, [r2]
	orr	r3, r3, #256	@ 0x100
	str	r3, [r2]
	ldrb	r0, [r0, #6]
	cmp	r0, #0
	beq _a01B854
	ldr	r0, [r1, #52]	@ 0x34
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	bx	lr
	ldrh	r2, [r0]
	ldr	r3, [r1, #56]	@ 0x38
	lsl	r2, r2, #16
	str	r2, [r3]
	ldr	r2, [r1, #56]	@ 0x38
	ldr	r3, [r2]
	ldrh	ip, [r0, #2]
	orr	r3, r3, ip
	str	r3, [r2]
	ldr	r2, [r1, #60]	@ 0x3c
	ldr	r3, [r2]
	movw	ip, #12560	@ 0x3110
	bic	r3, r3, ip
	str	r3, [r2]
	ldr	r2, [r1, #60]	@ 0x3c
	ldr	r3, [r2]
	ldrb	ip, [r0, #4]
	orr	r3, r3, ip, lsl #12
	str	r3, [r2]
	ldrb	r2, [r0, #5]
	cmp	r2, #0
	beq _a01B8C0
	ldr	r2, [r1, #60]	@ 0x3c
	ldr	r3, [r2]
	orr	r3, r3, #256	@ 0x100
	str	r3, [r2]
	ldrb	r0, [r0, #6]
	cmp	r0, #0
	beq _a01B8DC
	ldr	r0, [r1, #60]	@ 0x3c
	ldr	r1, [r0]
	orr	r1, r1, #16
	str	r1, [r0]
	bx	lr
	andscs	r4, r6, r8, lsr lr
	andscs	r5, r6, r8, asr r2
	andscs	r5, r6, r8, lsl #5
	andscs	r5, r6, r8, asr #6
	ldrb	r0, [r0, #6]
	ldr	r1, [r1, #64]	@ 0x40
	cmp	r0, #0
	movne	r0, #1
	str	r0, [r1]
	bx	lr
	ldr	r3, [pc, #868]	@ 0x1bc74
	add	r2, r0, r0, lsl #2
	add	r2, r2, r0, lsl #6
	ldr	ip, [pc, #856]	@ 0x1bc74
	cmp	r1, #0
	sub	sp, sp, #8
	add	r3, r3, r2, lsl #3
	add	r2, r0, r0, lsl #2
	add	r2, r2, r0, lsl #6
	add	r2, ip, r2, lsl #3
	ldr	r2, [r2, #128]	@ 0x80
	ldr	r1, [r2]
	beq _a01B980
	orr	r1, r1, #1
	str	r1, [r2]
	ldr	r1, [r3, #180]	@ 0xb4
	ldr	r2, [r1]
	orr	r2, r2, #65536	@ 0x10000
	str	r2, [r1]
	ldr	r1, [r3, #180]	@ 0xb4
	ldr	r2, [r1]
	ldr	r2, [r1]
	bic	r2, r2, #65536	@ 0x10000
	str	r2, [r1]
	ldr	r1, [r3, #180]	@ 0xb4
	ldr	r1, [r1]
	str	r1, [sp]
	mov	r1, #0
	add	sp, sp, #8
	b _a01C458
	bic	r1, r1, #1
	str	r1, [r2]
	mov	r1, #0
	add	sp, sp, #8
	b _a01C4AC
	ldr	r3, [pc, #728]	@ 0x1bc74
	add	r2, r0, r0, lsl #2
	add	r2, r2, r0, lsl #6
	ldr	ip, [pc, #716]	@ 0x1bc74
	cmp	r1, #0
	sub	sp, sp, #8
	add	r2, r3, r2, lsl #3
	add	r3, r2, #184	@ 0xb8
	add	r2, r0, r0, lsl #2
	add	r2, r2, r0, lsl #6
	add	r2, ip, r2, lsl #3
	ldr	r2, [r2, #312]	@ 0x138
	ldr	r1, [r2]
	beq _a01BA10
	orr	r1, r1, #1
	str	r1, [r2]
	ldr	r1, [r3, #180]	@ 0xb4
	ldr	r2, [r1]
	orr	r2, r2, #65536	@ 0x10000
	str	r2, [r1]
	ldr	r1, [r3, #180]	@ 0xb4
	ldr	r2, [r1]
	ldr	r2, [r1]
	bic	r2, r2, #65536	@ 0x10000
	str	r2, [r1]
	ldr	r1, [r3, #180]	@ 0xb4
	ldr	r1, [r1]
	str	r1, [sp]
	mov	r1, #1
	add	sp, sp, #8
	b _a01C458
	bic	r1, r1, #1
	str	r1, [r2]
	mov	r1, #1
	add	sp, sp, #8
	b _a01C4AC
	ldr	r3, [pc, #584]	@ 0x1bc74
	add	r2, r0, r0, lsl #2
	add	r2, r2, r0, lsl #6
	cmp	r1, #0
	add	r2, r3, r2, lsl #3
	ldr	r2, [r2, #496]	@ 0x1f0
	ldr	r1, [r2]
	beq _a01BA54
	orr	r1, r1, #1
	str	r1, [r2]
	mov	r1, #2
	b _a01C458
	bic	r1, r1, #1
	str	r1, [r2]
	mov	r1, #2
	b _a01C4AC
	ldr	r3, [pc, #-396]	@ 0x1b8e0
	add	r2, r0, r0, lsl #5
	ldr	ip, [pc, #-404]	@ 0x1b8e0
	cmp	r1, #0
	add	r3, r3, r2, lsl #4
	add	r2, r0, r0, lsl #5
	add	r2, ip, r2, lsl #4
	ldr	r2, [r2, #4]
	ldr	r1, [r2]
	beq _a01BA9C
	orr	r1, r1, #1
	str	r1, [r2]
	mov	r1, #3
	b _a01C458
	bic	r1, r1, #1
	str	r1, [r2]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	bic	r2, r2, #3
	str	r2, [r1]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	str	r2, [r1]
	mov	r1, #3
	b _a01C4AC
	ldr	r3, [pc, #-496]	@ 0x1b8e0
	add	r2, r0, r0, lsl #5
	ldr	ip, [pc, #-504]	@ 0x1b8e0
	cmp	r1, #0
	add	r2, r3, r2, lsl #4
	add	r3, r2, #88	@ 0x58
	add	r2, r0, r0, lsl #5
	add	r2, ip, r2, lsl #4
	ldr	r2, [r2, #92]	@ 0x5c
	ldr	r1, [r2]
	beq _a01BB04
	orr	r1, r1, #1
	str	r1, [r2]
	mov	r1, #4
	b _a01C458
	bic	r1, r1, #1
	str	r1, [r2]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	bic	r2, r2, #3
	str	r2, [r1]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	orr	r2, r2, #1
	str	r2, [r1]
	mov	r1, #4
	b _a01C4AC
	ldr	r3, [pc, #-604]	@ 0x1b8e0
	add	r2, r0, r0, lsl #5
	ldr	ip, [pc, #-612]	@ 0x1b8e0
	cmp	r1, #0
	add	r2, r3, r2, lsl #4
	add	r3, r2, #176	@ 0xb0
	add	r2, r0, r0, lsl #5
	add	r2, ip, r2, lsl #4
	ldr	r2, [r2, #180]	@ 0xb4
	ldr	r1, [r2]
	beq _a01BB70
	orr	r1, r1, #1
	str	r1, [r2]
	mov	r1, #5
	b _a01C458
	bic	r1, r1, #1
	str	r1, [r2]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	bic	r2, r2, #3
	str	r2, [r1]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	orr	r2, r2, #1
	str	r2, [r1]
	mov	r1, #5
	b _a01C4AC
	ldr	r3, [pc, #-712]	@ 0x1b8e0
	add	r2, r0, r0, lsl #5
	ldr	ip, [pc, #-720]	@ 0x1b8e0
	cmp	r1, #0
	add	r2, r3, r2, lsl #4
	add	r3, r2, #264	@ 0x108
	add	r2, r0, r0, lsl #5
	add	r2, ip, r2, lsl #4
	ldr	r2, [r2, #268]	@ 0x10c
	ldr	r1, [r2]
	beq _a01BBDC
	orr	r1, r1, #1
	str	r1, [r2]
	mov	r1, #6
	b _a01C458
	bic	r1, r1, #1
	str	r1, [r2]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	bic	r2, r2, #3
	str	r2, [r1]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	orr	r2, r2, #1
	str	r2, [r1]
	mov	r1, #6
	b _a01C4AC
	ldr	r3, [pc, #-820]	@ 0x1b8e0
	add	r2, r0, r0, lsl #5
	ldr	ip, [pc, #-828]	@ 0x1b8e0
	cmp	r1, #0
	add	r2, r3, r2, lsl #4
	add	r3, r2, #440	@ 0x1b8
	add	r2, r0, r0, lsl #5
	add	r2, ip, r2, lsl #4
	ldr	r2, [r2, #444]	@ 0x1bc
	ldr	r1, [r2]
	beq _a01BC48
	orr	r1, r1, #1
	str	r1, [r2]
	mov	r1, #8
	b _a01C458
	bic	r1, r1, #1
	str	r1, [r2]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	bic	r2, r2, #3
	str	r2, [r1]
	ldr	r1, [r3, #32]
	ldr	r2, [r1]
	str	r2, [r1]
	mov	r1, #8
	b _a01C4AC
	andscs	r4, r6, r8, asr r8

/* ---- f_01BC78 @ 0x01BC78 (284 B) ---- */
	.section .t01BC78,"ax",%progbits
	.global _f01BC78
_f01BC78:
	ldr	r2, [pc, #2060]	@ 0x1c48c
	mov	r1, #0
	ldr	r3, [pc, #2056]	@ 0x1c490
	push	{r4}		@ (str r4, [sp, #-4]!)
	add	r4, r0, r0, lsl #3
	add	r2, r2, r4
	add	ip, r4, r3
	mov	r3, r1
	strb	r3, [r2, r1]
	strb	r3, [ip, r1]
	add	r1, r1, #1
	cmp	r1, #9
	blt _a01BC98
	mov	r2, #4
	ldr	r1, [pc, #2012]	@ 0x1c494
	mov	ip, #1
	strb	r2, [r1, r0, lsl #4]!
	strb	r3, [r1, #1]
	strb	r3, [r1, #4]
	strb	ip, [r1, #5]
	ldr	r2, [pc, #1992]	@ 0x1c498
	strb	r3, [r1, #6]
	str	r3, [r1, #8]
	str	r3, [r1, #12]
	ldrb	r2, [r2, r0]
	cmp	r2, #0
	bne _a01BCEC
	strb	r3, [r1, #2]
	strb	r3, [r1, #3]
	mov	r2, #0
	ldr	r1, [pc, #1956]	@ 0x1c49c
	add	r4, r1, r4, lsl #2
	add	r1, r2, r2, lsl #1
	add	r1, r4, r1, lsl #2
	strb	r3, [r1]
	strb	r3, [r1, #1]
	strb	r3, [r1, #2]
	str	r3, [r1, #4]
	strh	r3, [r1, #8]
	strh	r3, [r1, #10]
	add	r1, r2, #1
	and	r2, r1, #255	@ 0xff
	cmp	r2, #3
	bcc _a01BCF8
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #1900]	@ 0x1c4a0
	mov	r1, #0
	add	r0, r0, r0, lsl #1
	add	r2, r2, r0, lsl #2
	add	r0, r1, r1, lsl #3
	add	r0, r2, r0, lsl #1
	strb	r3, [r0]
	strb	ip, [r0, #1]
	strb	r3, [r0, #2]
	strb	r3, [r0, #3]
	strb	r3, [r0, #4]
	strh	r3, [r0, #6]
	strh	r3, [r0, #8]
	strh	r3, [r0, #10]
	strh	r3, [r0, #12]
	strh	r3, [r0, #14]
	strh	r3, [r0, #16]
	add	r0, r1, #1
	and	r1, r0, #255	@ 0xff
	cmp	r1, #6
	bcc _a01BD3C
	mov	r0, #2
	ldr	r1, [pc, #1816]	@ 0x1c4a4
	strb	r0, [r1, #1]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr

/* ---- f_01BD94 @ 0x01BD94 (68 B) ---- */
	.section .t01BD94,"ax",%progbits
	.global _f01BD94
_f01BD94:
	ldr	r2, [pc, #1784]	@ 0x1c494
	add	r0, r2, r0, lsl #4
	ldrb	r2, [r1]
	strb	r2, [r0]
	ldrb	r2, [r1]
	cmp	r2, #5
	cmpne	r2, #6
	bne _a01BDBC
	mov	r2, #1
	strb	r2, [r0, #1]
	ldr	r0, [r1, #4]
	cmp	r0, #0
	beq _a01BDD4
	ldrb	r0, [r0, #5]
	ldr	r1, [pc, #1744]	@ 0x1c4a4
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_01BDD8 @ 0x01BDD8 (20 B) ---- */
	.section .t01BDD8,"ax",%progbits
	.global _f01BDD8
_f01BDD8:
	ldr	r1, [pc, #1716]	@ 0x1c494
	add	r0, r1, r0, lsl #4
	mov	r1, #0
	strb	r1, [r0, #1]
	bx	lr

/* ---- f_01BDEC @ 0x01BDEC (84 B) ---- */
	.section .t01BDEC,"ax",%progbits
	.global _f01BDEC
_f01BDEC:
	ldr	r2, [pc, #1700]	@ 0x1c498
	mov	r3, #1
	strb	r3, [r2, r0]
	ldr	r2, [pc, #1684]	@ 0x1c494
	add	r0, r2, r0, lsl #4
	ldrb	r2, [r1]
	cmp	r2, #0
	beq _a01BE24
	ldr	r2, [r1, #12]
	ldrb	r2, [r2]
	cmp	r2, #0
	cmpne	r2, #1
	cmpne	r2, #2
	beq _a01BE34
	strb	r3, [r0, #2]
	ldrb	r1, [r1]
	strb	r1, [r0, #3]
	bx	lr
	mov	r2, #0
	strb	r2, [r0, #2]
	b _a01BE28

/* ---- f_01BE40 @ 0x01BE40 (20 B) ---- */
	.section .t01BE40,"ax",%progbits
	.global _f01BE40
_f01BE40:
	ldr	r2, [pc, #1612]	@ 0x1c494
	ldrb	r1, [r1, #1]
	add	r0, r2, r0, lsl #4
	strb	r1, [r0, #4]
	bx	lr

/* ---- f_01BE54 @ 0x01BE54 (88 B) ---- */
	.section .t01BE54,"ax",%progbits
	.global _f01BE54
_f01BE54:
	push	{r4, r5}
	cmp	r3, #1024	@ 0x400
	subge	r3, r3, #2048	@ 0x800
	ldr	r4, [sp, #8]
	mul	r0, r0, r3
	cmp	r4, #1024	@ 0x400
	ldr	ip, [sp, #12]
	subge	r4, r4, #2048	@ 0x800
	ldr	r5, [sp, #16]
	mla	r0, r1, r4, r0
	cmp	ip, #1024	@ 0x400
	subge	ip, ip, #2048	@ 0x800
	mla	r0, r2, ip, r0
	asr	r1, r0, #31
	add	r0, r0, r1, lsr #24
	adds	r0, r5, r0, asr #8
	movmi	r0, #0
	bmi _a01BEA4
	cmp	r0, #255	@ 0xff
	movgt	r0, #255	@ 0xff
	pop	{r4, r5}
	bx	lr

/* ---- f_01BEAC @ 0x01BEAC (192 B) ---- */
	.section .t01BEAC,"ax",%progbits
	.global _f01BEAC
_f01BEAC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r3, #77	@ 0x4d
	ldr	r2, [pc, #1496]	@ 0x1c494
	sub	sp, sp, #16
	add	r4, r2, r0, lsl #4
	ldr	r0, [r1, #44]	@ 0x2c
	mov	r2, #0
	str	r0, [r4, #8]
	ldr	r0, [r1, #44]	@ 0x2c
	mov	r1, #29
	str	r2, [sp, #8]
	ubfx	r9, r0, #16, #8
	ubfx	r8, r0, #8, #8
	and	sl, r0, #255	@ 0xff
	mov	r0, #150	@ 0x96
	strd	r0, [sp]
	mov	r2, sl
	mov	r1, r8
	mov	r0, r9
	bl _a01BE54
	mov	r6, r0
	mov	r7, #128	@ 0x80
	movw	r0, #1963	@ 0x7ab
	movw	r3, #2005	@ 0x7d5
	str	r0, [sp]
	mov	r2, sl
	mov	r1, r8
	mov	r0, r9
	str	r7, [sp, #4]
	str	r7, [sp, #8]
	bl _a01BE54
	mov	r5, r0
	movw	r0, #2027	@ 0x7eb
	movw	r1, #1941	@ 0x795
	str	r0, [sp, #4]
	str	r1, [sp]
	mov	r3, #128	@ 0x80
	mov	r2, sl
	mov	r1, r8
	mov	r0, r9
	str	r7, [sp, #8]
	bl _a01BE54
	lsl	r0, r0, #16
	orr	r0, r0, r6, lsl #8
	orr	r0, r0, r5
	str	r0, [r4, #12]
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_01BF6C @ 0x01BF6C (124 B) ---- */
	.section .t01BF6C,"ax",%progbits
	.global _f01BF6C
_f01BF6C:
	ldr	r3, [pc, #1320]	@ 0x1c49c
	add	r0, r0, r0, lsl #3
	cmp	r1, #2
	mov	ip, #0
	add	r0, r3, r0, lsl #2
	add	r3, r1, r1, lsl #1
	add	r0, r0, r3, lsl #2
	beq _a01BFDC
	ldrb	r3, [r2, #15]
	strb	r3, [r0]
	ldrb	r3, [r2, #19]
	strb	r3, [r0, #1]
	ldrb	r3, [r2, #17]
	cmp	r3, #0
	cmpne	r3, #3
	moveq	r3, #1
	strbeq	r3, [r0, #2]
	strbne	ip, [r0, #2]
	cmp	r1, #2
	ldr	r3, [r2, #40]	@ 0x28
	str	r3, [r0, #4]
	ldrheq	r1, [r2, #2]
	ldrhne	r1, [r2, #10]
	strh	r1, [r0, #8]
	ldrheq	r1, [r2, #6]
	ldrhne	r1, [r2, #12]
	strh	r1, [r0, #10]
	bx	lr
	strb	ip, [r0]
	strb	ip, [r0, #1]
	b _a01BF9C

/* ---- f_01BFE8 @ 0x01BFE8 (72 B) ---- */
	.section .t01BFE8,"ax",%progbits
	.global _f01BFE8
_f01BFE8:
	ldr	r3, [pc, #1196]	@ 0x1c49c
	add	r0, r0, r0, lsl #3
	cmp	r1, #2
	add	r0, r3, r0, lsl #2
	add	r3, r1, r1, lsl #1
	add	r0, r0, r3, lsl #2
	beq _a01C01C
	ldrb	r1, [r2, #15]
	strb	r1, [r0]
	ldrh	r1, [r2, #10]
	strh	r1, [r0, #8]
	ldrh	r1, [r2, #12]
	b _a01C028
	ldrh	r1, [r2, #2]
	strh	r1, [r0, #8]
	ldrh	r1, [r2, #6]
	strh	r1, [r0, #10]
	bx	lr

/* ---- f_01C030 @ 0x01C030 (220 B) ---- */
	.section .t01C030,"ax",%progbits
	.global _f01C030
_f01C030:
	add	r3, r0, r0, lsl #3
	ldr	ip, [pc, #1124]	@ 0x1c4a0
	add	r3, r3, r3, lsl #1
	add	r3, ip, r3, lsl #2
	add	ip, r1, r1, lsl #3
	add	r3, r3, ip, lsl #1
	ldrb	ip, [r2]
	strb	ip, [r3]
	ldrb	ip, [r2, #1]
	strb	ip, [r3, #1]
	ldrb	ip, [r2, #17]
	strb	ip, [r3, #2]
	ldrb	ip, [r2, #17]
	cmp	ip, #8
	cmpne	ip, #9
	moveq	ip, #1
	movne	ip, #0
	strb	ip, [r3, #3]
	ldrb	ip, [r2, #16]
	strb	ip, [r3, #4]
	ldrh	ip, [r2, #20]
	strh	ip, [r3, #6]
	ldrh	ip, [r2, #22]
	strh	ip, [r3, #8]
	ldrh	ip, [r2, #24]
	strh	ip, [r3, #10]
	ldrh	ip, [r2, #26]
	strh	ip, [r3, #12]
	ldr	ip, [r2, #12]
	cmp	ip, #0
	beq _a01C0C0
	ldrh	r0, [ip]
	strh	r0, [r3, #14]
	ldr	r0, [r2, #12]
	ldrh	r0, [r0, #2]
	b _a01C0F4
	ldrb	ip, [r2, #1]
	cmp	ip, #1
	cmpne	r1, #5
	beq _a01C0FC
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #960]	@ 0x1c49c
	cmp	r1, #0
	add	r0, r2, r0, lsl #2
	ldrheq	r1, [r0, #8]
	ldrhne	r1, [r0, #20]
	strh	r1, [r3, #14]
	ldrheq	r0, [r0, #10]
	ldrhne	r0, [r0, #22]
	strh	r0, [r3, #16]
	bx	lr
	ldrh	r0, [r2, #22]
	strh	r0, [r3, #14]
	ldrh	r0, [r2, #26]
	b _a01C0F4

/* ---- f_01C10C @ 0x01C10C (104 B) ---- */
	.section .t01C10C,"ax",%progbits
	.global _f01C10C
_f01C10C:
	add	r0, r0, r0, lsl #3
	ldr	r3, [pc, #904]	@ 0x1c4a0
	add	r1, r1, r1, lsl #3
	add	r0, r0, r0, lsl #1
	add	r0, r3, r0, lsl #2
	add	r0, r0, r1, lsl #1
	ldr	r1, [r2, #8]
	cmp	r1, #0
	beq _a01C150
	ldrh	r3, [r1]
	strh	r3, [r0, #6]
	ldrh	r3, [r1, #2]
	strh	r3, [r0, #8]
	ldrh	r3, [r1, #4]
	strh	r3, [r0, #10]
	ldrh	r3, [r1, #6]
	strh	r3, [r0, #12]
	ldr	r1, [r2, #4]
	cmp	r1, #0
	beq _a01C170
	ldrh	r1, [r1]
	strh	r1, [r0, #14]
	ldr	r1, [r2, #4]
	ldrh	r1, [r1, #2]
	strh	r1, [r0, #16]
	bx	lr

/* ---- f_01C174 @ 0x01C174 (16 B) ---- */
	.section .t01C174,"ax",%progbits
	.global _f01C174
_f01C174:
	ldr	r2, [pc, #792]	@ 0x1c494
	add	r0, r2, r0, lsl #4
	strb	r1, [r0, #5]
	bx	lr

/* ---- f_01C184 @ 0x01C184 (28 B) ---- */
	.section .t01C184,"ax",%progbits
	.global _f01C184
_f01C184:
	ldr	r2, [pc, #776]	@ 0x1c494
	add	r0, r2, r0, lsl #4
	strb	r1, [r0, #6]
	bx	lr
	ldr	r1, [pc, #760]	@ 0x1c494
	ldrb	r0, [r1, r0, lsl #4]
	bx	lr

/* ---- f_01C1A0 @ 0x01C1A0 (36 B) ---- */
	.section .t01C1A0,"ax",%progbits
	.global _f01C1A0
_f01C1A0:
	ldr	r0, [pc, #748]	@ 0x1c494
	ldrb	r1, [r0, #1]
	cmp	r1, #0
	bne _a01C1BC
	ldrb	r0, [r0, #17]
	cmp	r0, #0
	beq _a01C1C0
	mov	r0, #1
	bx	lr

/* ---- f_01C1C4 @ 0x01C1C4 (32 B) ---- */
	.section .t01C1C4,"ax",%progbits
	.global _f01C1C4
_f01C1C4:
	ldr	r1, [pc, #712]	@ 0x1c494
	add	r0, r1, r0, lsl #4
	ldrb	r0, [r0, #2]
	bx	lr
	ldr	r1, [pc, #696]	@ 0x1c494
	add	r0, r1, r0, lsl #4
	ldrb	r0, [r0, #3]
	bx	lr

/* ---- f_01C1E4 @ 0x01C1E4 (16 B) ---- */
	.section .t01C1E4,"ax",%progbits
	.global _f01C1E4
_f01C1E4:
	ldr	r1, [pc, #680]	@ 0x1c494
	add	r0, r1, r0, lsl #4
	ldrb	r0, [r0, #4]
	bx	lr

/* ---- f_01C1F4 @ 0x01C1F4 (16 B) ---- */
	.section .t01C1F4,"ax",%progbits
	.global _f01C1F4
_f01C1F4:
	ldr	r1, [pc, #664]	@ 0x1c494
	add	r0, r1, r0, lsl #4
	ldrb	r0, [r0, #5]
	bx	lr

/* ---- f_01C204 @ 0x01C204 (16 B) ---- */
	.section .t01C204,"ax",%progbits
	.global _f01C204
_f01C204:
	ldr	r1, [pc, #648]	@ 0x1c494
	add	r0, r1, r0, lsl #4
	ldrb	r0, [r0, #6]
	bx	lr

/* ---- f_01C214 @ 0x01C214 (24 B) ---- */
	.section .t01C214,"ax",%progbits
	.global _f01C214
_f01C214:
	ldr	r2, [pc, #632]	@ 0x1c494
	cmp	r1, #0
	add	r0, r2, r0, lsl #4
	ldreq	r0, [r0, #8]
	ldrne	r0, [r0, #12]
	bx	lr

/* ---- f_01C22C @ 0x01C22C (24 B) ---- */
	.section .t01C22C,"ax",%progbits
	.global _f01C22C
_f01C22C:
	ldr	r2, [pc, #616]	@ 0x1c49c
	add	r0, r0, r0, lsl #3
	add	r1, r1, r1, lsl #1
	add	r0, r2, r0, lsl #2
	ldrb	r0, [r0, r1, lsl #2]
	bx	lr

/* ---- f_01C244 @ 0x01C244 (28 B) ---- */
	.section .t01C244,"ax",%progbits
	.global _f01C244
_f01C244:
	ldr	r2, [pc, #592]	@ 0x1c49c
	add	r0, r0, r0, lsl #3
	add	r1, r1, r1, lsl #1
	add	r0, r2, r0, lsl #2
	add	r0, r0, r1, lsl #2
	ldrb	r0, [r0, #1]
	bx	lr

/* ---- f_01C260 @ 0x01C260 (56 B) ---- */
	.section .t01C260,"ax",%progbits
	.global _f01C260
_f01C260:
	ldr	r2, [pc, #564]	@ 0x1c49c
	add	r0, r0, r0, lsl #3
	add	r1, r1, r1, lsl #1
	add	r0, r2, r0, lsl #2
	add	r0, r0, r1, lsl #2
	ldrb	r0, [r0, #2]
	bx	lr
	ldr	r2, [pc, #536]	@ 0x1c49c
	add	r0, r0, r0, lsl #3
	add	r1, r1, r1, lsl #1
	add	r0, r2, r0, lsl #2
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0, #4]
	bx	lr

/* ---- f_01C298 @ 0x01C298 (28 B) ---- */
	.section .t01C298,"ax",%progbits
	.global _f01C298
_f01C298:
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #508]	@ 0x1c4a0
	add	r1, r1, r1, lsl #3
	add	r0, r0, r0, lsl #1
	add	r0, r2, r0, lsl #2
	ldrb	r0, [r0, r1, lsl #1]
	bx	lr

/* ---- f_01C2B4 @ 0x01C2B4 (32 B) ---- */
	.section .t01C2B4,"ax",%progbits
	.global _f01C2B4
_f01C2B4:
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #480]	@ 0x1c4a0
	add	r1, r1, r1, lsl #3
	add	r0, r0, r0, lsl #1
	add	r0, r2, r0, lsl #2
	add	r0, r0, r1, lsl #1
	ldrb	r0, [r0, #1]
	bx	lr

/* ---- f_01C2D4 @ 0x01C2D4 (32 B) ---- */
	.section .t01C2D4,"ax",%progbits
	.global _f01C2D4
_f01C2D4:
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #448]	@ 0x1c4a0
	add	r1, r1, r1, lsl #3
	add	r0, r0, r0, lsl #1
	add	r0, r2, r0, lsl #2
	add	r0, r0, r1, lsl #1
	ldrb	r0, [r0, #2]
	bx	lr

/* ---- f_01C2F4 @ 0x01C2F4 (32 B) ---- */
	.section .t01C2F4,"ax",%progbits
	.global _f01C2F4
_f01C2F4:
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #416]	@ 0x1c4a0
	add	r1, r1, r1, lsl #3
	add	r0, r0, r0, lsl #1
	add	r0, r2, r0, lsl #2
	add	r0, r0, r1, lsl #1
	ldrb	r0, [r0, #3]
	bx	lr

/* ---- f_01C314 @ 0x01C314 (32 B) ---- */
	.section .t01C314,"ax",%progbits
	.global _f01C314
_f01C314:
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #384]	@ 0x1c4a0
	add	r1, r1, r1, lsl #3
	add	r0, r0, r0, lsl #1
	add	r0, r2, r0, lsl #2
	add	r0, r0, r1, lsl #1
	ldrb	r0, [r0, #4]
	bx	lr

/* ---- f_01C334 @ 0x01C334 (32 B) ---- */
	.section .t01C334,"ax",%progbits
	.global _f01C334
_f01C334:
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #352]	@ 0x1c4a0
	add	r1, r1, r1, lsl #3
	add	r0, r0, r0, lsl #1
	add	r0, r2, r0, lsl #2
	add	r0, r0, r1, lsl #1
	add	r0, r0, #6
	bx	lr

/* ---- f_01C354 @ 0x01C354 (44 B) ---- */
	.section .t01C354,"ax",%progbits
	.global _f01C354
_f01C354:
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #320]	@ 0x1c4a0
	add	r1, r1, r1, lsl #3
	add	r0, r0, r0, lsl #1
	add	r0, r2, r0, lsl #2
	add	r0, r0, r1, lsl #1
	add	r0, r0, #14
	bx	lr
	ldr	r0, [pc, #296]	@ 0x1c4a4
	ldrb	r0, [r0, #1]
	bx	lr

/* ---- f_01C380 @ 0x01C380 (80 B) ---- */
	.section .t01C380,"ax",%progbits
	.global _f01C380
_f01C380:
	ldr	r2, [pc, #288]	@ 0x1c4a8
	cmp	r1, #5
	add	r0, r2, r0, lsl #2
	ldrcc	pc, [pc, r1, lsl #2]
	b _a01C3C8
	andscs	ip, r1, ip, lsr #7
	andscs	ip, r1, r8, lsr #7
	/* 1C39C: @ <UNDEFINED> instruction: 0x2011c3b0 */
	.word 0x2011C3B0
	/* 1C3A0: @ <UNDEFINED> instruction: 0x2011c3b8 */
	.word 0x2011C3B8
	andscs	ip, r1, r0, asr #7
	add	r0, r0, #1
	bx	lr
	add	r0, r0, #2
	bx	lr
	add	r0, r0, #3
	bx	lr
	ldr	r0, [pc, #220]	@ 0x1c4a4
	bx	lr
	mov	r0, #0
	bx	lr

/* ---- f_01C3D0 @ 0x01C3D0 (24 B) ---- */
	.section .t01C3D0,"ax",%progbits
	.global _f01C3D0
_f01C3D0:
	push	{r4, lr}
	mov	r4, r2
	bl _a01C380
	cmp	r0, #0
	strbne	r4, [r0]
	pop	{r4, pc}

/* ---- f_01C3E8 @ 0x01C3E8 (64 B) ---- */
	.section .t01C3E8,"ax",%progbits
	.global _f01C3E8
_f01C3E8:
	add	ip, r0, r0, lsl #3
	ldr	r0, [pc, #152]	@ 0x1c48c
	cmn	r1, #1
	add	r3, ip, r0
	strbne	r2, [r3, r1]
	bne _a01C424
	ldr	r1, [pc, #136]	@ 0x1c490
	mov	r0, #0
	add	r1, r1, ip
	ldrb	ip, [r1, r0]
	cmp	ip, #0
	strbeq	r2, [r3, r0]
	add	r0, r0, #1
	cmp	r0, #9
	bcc _a01C40C
	bx	lr

/* ---- f_01C428 @ 0x01C428 (28 B) ---- */
	.section .t01C428,"ax",%progbits
	.global _f01C428
_f01C428:
	push	{r4, lr}
	mov	r4, #0
	bl _a01C380
	cmp	r0, #0
	ldrbne	r4, [r0]
	mov	r0, r4
	pop	{r4, pc}

/* ---- f_01C444 @ 0x01C444 (156 B) ---- */
	.section .t01C444,"ax",%progbits
	.global _f01C444
_f01C444:
	ldr	r2, [pc, #64]	@ 0x1c48c
	add	r0, r0, r0, lsl #3
	add	r0, r0, r2
	ldrb	r0, [r0, r1]
	bx	lr
	cmn	r1, #1
	beq _a01C488
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #32]	@ 0x1c48c
	add	r2, r2, r0
	ldrb	r2, [r2, r1]
	cmp	r2, #0
	beq _a01C488
	mov	r2, #1
	ldr	r3, [pc, #12]	@ 0x1c490
	add	r0, r0, r3
	strb	r2, [r0, r1]
	bx	lr
	addscs	r7, r4, r4, asr #27
	/* 1C490: @ <UNDEFINED> instruction: 0x20947dd6 */
	.word 0x20947DD6
	addscs	r7, r4, r4, lsl #25
	addcs	r0, r0, r2, lsr r3
	addscs	r7, r4, r4, lsr #25
	addscs	r7, r4, ip, ror #25
	addcs	r0, r0, r0, lsr r3
	addcs	r0, r0, r4, lsr r3
	cmn	r1, #1
	beq _a01C4DC
	add	r0, r0, r0, lsl #3
	ldr	r2, [pc, #-52]	@ 0x1c48c
	add	r2, r2, r0
	ldrb	r2, [r2, r1]
	cmp	r2, #0
	beq _a01C4DC
	mov	r2, #0
	ldr	r3, [pc, #-72]	@ 0x1c490
	add	r0, r0, r3
	strb	r2, [r0, r1]
	bx	lr

/* ---- f_01C4E0 @ 0x01C4E0 (56 B) ---- */
	.section .t01C4E0,"ax",%progbits
	.global _f01C4E0
_f01C4E0:
	ldr	r2, [pc, #-92]	@ 0x1c48c
	add	r0, r0, r0, lsl #3
	add	r2, r2, r0
	ldrb	r2, [r2, r1]
	cmp	r2, #0
	beq _a01C510
	ldr	r2, [pc, #-112]	@ 0x1c490
	add	r0, r0, r2
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	moveq	r0, #1
	beq _a01C514
	mov	r0, #0
	bx	lr

/* ---- f_01C518 @ 0x01C518 (56 B) ---- */
	.section .t01C518,"ax",%progbits
	.global _f01C518
_f01C518:
	ldr	r2, [pc, #-148]	@ 0x1c48c
	add	r0, r0, r0, lsl #3
	add	r2, r2, r0
	ldrb	r2, [r2, r1]
	cmp	r2, #0
	beq _a01C548
	ldr	r2, [pc, #-168]	@ 0x1c490
	add	r0, r0, r2
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	movne	r0, #1
	bne _a01C54C
	mov	r0, #0
	bx	lr

/* ---- f_01C550 @ 0x01C550 (80 B) ---- */
	.section .t01C550,"ax",%progbits
	.global _f01C550
_f01C550:
	ldr	r2, [pc, #-204]	@ 0x1c48c
	mov	r1, r0
	ldr	r3, [pc, #-208]	@ 0x1c490
	mov	r0, #0
	add	r1, r1, r1, lsl #3
	add	r2, r2, r1
	add	r1, r1, r3
	ldrb	ip, [r2, #2]
	cmp	ip, #0
	beq _a01C584
	ldrb	r3, [r1, #2]
	cmp	r3, #0
	movne	r0, #1
	ldrb	r2, [r2, #8]
	cmp	r2, #0
	beq _a01C59C
	ldrb	r1, [r1, #8]
	cmp	r1, #0
	movne	r0, #1
	bx	lr

/* ---- f_01C5A0 @ 0x01C5A0 (56 B) ---- */
	.section .t01C5A0,"ax",%progbits
	.global _f01C5A0
_f01C5A0:
	push	{r4, lr}
	bl _a04FCBC
	ldr	r1, [pc, #2104]	@ 0x1cde8
	mov	r0, #0
	mvn	r2, #0
	add	r3, r1, r0, lsl #3
	str	r2, [r1, r0, lsl #3]
	add	r0, r0, #1
	cmp	r0, #6
	str	r2, [r3, #4]
	bcc _a01C5B4
	bl _a01D1A4
	pop	{r4, lr}
	b _a051C04

/* ---- f_01C5D8 @ 0x01C5D8 (304 B) ---- */
	.section .t01C5D8,"ax",%progbits
	.global _f01C5D8
_f01C5D8:
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #20
	bl _a04FCBC
	cmp	r4, #6
	mvncs	r5, #0
	bcs _a01C69C
	ldr	r0, [pc, #2032]	@ 0x1cdec
	mov	r2, #0
	ldr	r6, [pc, #2028]	@ 0x1cdf0
	add	r1, r0, r4, lsl #1
	mov	r0, r6
	bl _a01D12C
	ldrb	r0, [r6]
	mov	r2, #1
	ldr	r0, [pc, #2008]	@ 0x1cdf4
	ldr	r7, [pc, #2008]	@ 0x1cdf8
	add	r1, r0, r4, lsl #1
	mov	r6, r1
	mov	r0, r7
	bl _a01D12C
	ldrb	r0, [r7]
	mov	r1, r6
	mov	r2, #0
	mov	r0, r7
	bl _a01D12C
	ldrb	r0, [r7]
	ldr	r0, [pc, #1968]	@ 0x1cdfc
	ldr	r0, [r0, r4, lsl #2]
	blx	r0
	ldr	r0, [pc, #1960]	@ 0x1ce00
	ldr	r2, [pc, #1960]	@ 0x1ce04
	ldr	r3, [r0, r4, lsl #2]
	rsb	r0, r4, r4, lsl #3
	add	r1, r2, r0, lsl #2
	ldr	ip, [r1, #24]
	str	r3, [ip]
	add	r3, r2, #180	@ 0xb4
	ldr	r0, [r2, r0, lsl #2]
	ldr	r3, [r3, r4, lsl #2]
	str	r3, [r0]
	add	r0, r2, #204	@ 0xcc
	ldr	r1, [r1, #4]
	ldr	r0, [r0, r4, lsl #2]
	str	r0, [r1]
	ldr	r6, [pc, #1908]	@ 0x1ce08
	ldr	r0, [r6, r4, lsl #2]
	cmp	r0, #0
	beq _a01C6AC
	bl _a051C04
	add	sp, sp, #20
	mov	r0, r5
	pop	{r4, r5, r6, r7, pc}
	ldr	r0, [pc, #1880]	@ 0x1ce0c
	add	r5, r0, r4, lsl #1
	ldrh	r0, [r5]
	bl _a016398
	mov	r7, #0
	mov	r1, sp
	str	r7, [sp]
	str	r7, [sp, #4]
	ldrh	r0, [r5]
	str	r0, [sp, #8]
	ldr	r0, [pc, #1844]	@ 0x1ce10
	ldr	r0, [r0, r4, lsl #2]
	str	r0, [sp, #12]
	mov	r0, #4
	str	r0, [sp, #16]
	mov	r0, r7
	bl _a04E228
	cmp	r0, #0
	str	r0, [r6, r4, lsl #2]
	movgt	r5, #0
	mvnle	r5, #0
	strle	r7, [r6, r4, lsl #2]
	b _a01C69C

/* ---- f_01C708 @ 0x01C708 (244 B) ---- */
	.section .t01C708,"ax",%progbits
	.global _f01C708
_f01C708:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r3
	sub	sp, sp, #24
	mov	r7, r2
	mov	r5, r1
	mov	r6, r0
	bl _a04FCBC
	cmp	r6, #6
	mvncs	r4, #0
	bcs _a01C7D8
	mov	r0, r5
	bl _a01D584
	movs	r4, r0
	bne _a01C7D8
	mov	r1, #1
	cmp	r7, #2
	mov	r0, #0
	strne	r1, [sp]
	streq	r0, [sp]
	str	r0, [sp, #4]
	mov	r0, r5
	str	r1, [sp, #12]
	mov	r1, sp
	str	r6, [sp, #8]
	str	r8, [sp, #16]
	bl _a01D204
	movs	r4, r0
	bne _a01C7D8
	cmp	r7, #2
	mov	r1, #2
	mov	r0, r5
	beq _a01C798
	bl _a01DBA4
	movs	r4, r0
	beq _a01C7A0
	b _a01C7D8
	bl _a01DA5C
	b _a01C78C
	ldr	r1, [pc, #1600]	@ 0x1cde8
	mov	r0, #0
	ldr	r2, [r1, r0, lsl #3]
	cmp	r2, r5
	add	r2, r1, r0, lsl #3
	mvneq	r4, #0
	add	r0, r0, #1
	ldr	r2, [r2, #4]
	cmp	r2, r5
	mvneq	r4, #0
	cmp	r0, #6
	bcc _a01C7A8
	cmp	r4, #0
	beq _a01C7E8
	bl _a051C04
	add	sp, sp, #24
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	cmp	r7, #2
	addne	r0, r1, r6, lsl #3
	strne	r5, [r0, #4]
	streq	r5, [r1, r6, lsl #3]
	b _a01C7D8

/* ---- f_01C7FC @ 0x01C7FC (268 B) ---- */
	.section .t01C7FC,"ax",%progbits
	.global _f01C7FC
_f01C7FC:
	push	{r4, r5, r6, r7, r8, r9, sl, lr}
	mov	r5, r1
	mov	r6, r0
	bl _a04FCBC
	mvn	r8, #0
	cmp	r6, #6
	mov	r7, r8
	mov	r4, #0
	bcs _a01C86C
	tst	r5, #2
	ldr	r9, [pc, #1468]	@ 0x1cde8
	beq _a01C874
	ldr	r8, [r9, r6, lsl #3]
	cmn	r8, #1
	beq _a01C86C
	mov	r1, #0
	mov	r0, r8
	bl _a01D678
	cmn	r0, #1
	mov	r1, #1
	mvneq	r4, #0
	mov	r0, r8
	bl _a01D678
	cmn	r0, #1
	beq _a01C86C
	cmp	r4, #0
	beq _a01C874
	b _a01C8FC
	mvn	r4, #0
	b _a01C8FC
	tst	r5, #1
	beq _a01C8B4
	add	r0, r9, r6, lsl #3
	ldr	r7, [r0, #4]
	cmn	r7, #1
	beq _a01C86C
	mov	r1, #0
	mov	r0, r7
	bl _a01D3E8
	cmp	r0, #0
	bne _a01C86C
	mov	r1, #1
	mov	r0, r7
	bl _a01D3E8
	movs	r4, r0
	bne _a01C8FC
	cmp	r5, #2
	beq _a01C8E0
	cmp	r5, #1
	beq _a01C8F0
	cmp	r5, #3
	bne _a01C86C
	mov	r0, r8
	bl _a01D364
	movs	r4, r0
	bne _a01C8FC
	b _a01C8F0
	mov	r0, r8
	bl _a01D364
	mov	r4, r0
	b _a01C8FC
	mov	r0, r7
	bl _a01D364
	mov	r4, r0
	bl _a051C04
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

/* ---- f_01C908 @ 0x01C908 (320 B) ---- */
	.section .t01C908,"ax",%progbits
	.global _f01C908
_f01C908:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	mov	r5, r1
	mov	r4, r0
	bl _a04FCBC
	cmp	r4, #6
	mov	r7, #0
	bcs _a01CA00
	bics	r0, r5, #3
	bne _a01CA00
	rsb	r6, r4, r4, lsl #3
	ldr	fp, [pc, #1244]	@ 0x1ce14
	tst	r5, #2
	sub	r1, fp, #96	@ 0x60
	sub	r9, fp, #264	@ 0x108
	add	r8, r1, r4, lsl #1
	add	r4, r9, r6, lsl #2
	beq _a01C994
	mov	r2, #0
	ldr	r0, [r4, #4]
	add	r1, fp, #16
	bl _a01D0DC
	ldr	r0, [r4, #8]
	mov	r2, #0
	add	r1, fp, #32
	bl _a01D0DC
	ldr	r0, [r9, r6, lsl #2]
	mov	r2, #1
	add	r1, fp, #56	@ 0x38
	bl _a01D0DC
	ldr	r0, [r4, #4]
	mov	r2, #1
	add	r1, fp, #0
	bl _a01D0DC
	ldrh	r0, [r8]
	bl _a016354
	ldr	sl, [pc, #1148]	@ 0x1ce18
	tst	r5, #1
	beq _a01C9E8
	ldr	r0, [r4, #4]
	mov	r2, #0
	add	r1, fp, #24
	bl _a01D0DC
	ldr	r0, [r4, #8]
	mov	r2, #0
	sub	r1, sl, #16
	bl _a01D0DC
	ldr	r0, [r9, r6, lsl #2]
	mov	r2, #1
	add	r1, sl, #8
	bl _a01D0DC
	ldr	r0, [r4, #4]
	mov	r2, #1
	add	r1, fp, #8
	bl _a01D0DC
	ldrh	r0, [r8]
	bl _a016354
	cmp	r5, #2
	beq _a01CA10
	cmp	r5, #1
	beq _a01CA24
	cmp	r5, #3
	beq _a01CA34
	mvn	r7, #0
	bl _a051C04
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	ldr	r0, [r9, r6, lsl #2]
	mov	r2, #1
	add	r1, sl, #16
	bl _a01D0DC
	b _a01CA04
	ldr	r0, [r9, r6, lsl #2]
	mov	r2, #1
	add	r1, sl, #24
	b _a01CA40
	ldr	r0, [r9, r6, lsl #2]
	mov	r2, #3
	add	r1, sl, #32
	bl _a01D0DC
	b _a01CA04

/* ---- f_01CA48 @ 0x01CA48 (388 B) ---- */
	.section .t01CA48,"ax",%progbits
	.global _f01CA48
_f01CA48:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	cmp	r0, #6
	mov	r5, r0
	mvncs	r8, #0
	bcs _a01CBC4
	ldr	r0, [pc, #936]	@ 0x1ce0c
	add	r0, r0, r5, lsl #1
	ldrh	r0, [r0]
	bl _a016398
	ldr	r9, [pc, #912]	@ 0x1ce04
	rsb	r4, r5, r5, lsl #3
	mov	r8, #0
	ldr	r0, [r9, r4, lsl #2]
	ldr	r0, [r0]
	mov	r1, #2
	and	r0, r0, r1
	mov	fp, r0
	ldr	r0, [r9, r4, lsl #2]
	ldr	r0, [r0]
	mov	r1, #1
	and	r0, r0, r1
	mov	sl, r0
	add	r0, r9, #0
	cmp	sl, #1
	add	r7, r9, #320	@ 0x140
	add	r6, r0, r4, lsl #2
	beq _a01CAC0
	cmp	fp, #2
	beq _a01CAE0
	b _a01CB38
	ldr	r0, [r9, r4, lsl #2]
	cmp	fp, #2
	mov	r2, #0
	addeq	r1, r7, #32
	beq _a01CAEC
	add	r1, r7, #24
	bl _a01D0DC
	b _a01CB18
	ldr	r0, [r9, r4, lsl #2]
	mov	r2, #0
	add	r1, r7, #16
	bl _a01D0DC
	ldr	r0, [r9, r4, lsl #2]
	mov	r2, #0
	ldr	r1, [pc, #792]	@ 0x1ce18
	bl _a01D0DC
	ldr	r1, [pc, #780]	@ 0x1ce14
	mov	r2, #0
	ldr	r0, [r6, #4]
	bl _a01D0DC
	cmp	sl, #1
	bne _a01CB38
	ldr	r0, [r9, r4, lsl #2]
	mov	r2, #0
	add	r1, r7, #8
	bl _a01D0DC
	ldr	r1, [pc, #748]	@ 0x1ce1c
	mov	r2, #0
	ldr	r0, [r6, #4]
	bl _a01D0DC
	mov	r7, #0
	ldr	r0, [r6, #8]
	ldr	r0, [r0]
	mov	r1, #33554432	@ 0x2000000
	and	r0, r0, r1
	cmp	r0, #33554432	@ 0x2000000
	beq _a01CB60
	add	r7, r7, #1
	cmp	r7, #45	@ 0x2d
	bcc _a01CB3C
	mov	r2, #1
	ldr	r0, [pc, #648]	@ 0x1cdf4
	ldr	sl, [pc, #648]	@ 0x1cdf8
	add	r1, r0, r5, lsl #1
	mov	r7, r1
	mov	r0, sl
	bl _a01D12C
	ldrb	r0, [sl]
	mov	r1, r7
	mov	r2, #0
	mov	r0, sl
	bl _a01D12C
	ldrb	r0, [sl]
	ldr	r0, [pc, #612]	@ 0x1ce00
	ldr	r1, [r6, #24]
	ldr	r0, [r0, r5, lsl #2]
	str	r0, [r1]
	ldr	r0, [pc, #628]	@ 0x1ce20
	ldr	r1, [r9, r4, lsl #2]
	ldr	r0, [r0, r5, lsl #2]
	str	r0, [r1]
	ldr	r0, [pc, #616]	@ 0x1ce24
	ldr	r1, [r6, #4]
	ldr	r0, [r0, r5, lsl #2]
	str	r0, [r1]
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}

/* ---- f_01CBCC @ 0x01CBCC (368 B) ---- */
	.section .t01CBCC,"ax",%progbits
	.global _f01CBCC
_f01CBCC:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	bl _a04FCBC
	cmp	r4, #6
	bcs _a01CD2C
	ldr	r0, [pc, #512]	@ 0x1cde8
	ldr	r6, [r0, r4, lsl #3]
	add	r0, r0, r4, lsl #3
	ldr	r5, [r0, #4]
	cmn	r6, #1
	beq _a01CCF4
	cmn	r5, #1
	beq _a01CC78
	mov	r0, r4
	bl _a01CA48
	movs	r4, r0
	bne _a01CD30
	mov	r0, r6
	bl _a01D584
	movs	r4, r0
	bne _a01CD30
	mov	r0, r5
	bl _a01D584
	movs	r4, r0
	bne _a01CD30
	mov	r1, #2
	mov	r0, r6
	bl _a01DA5C
	movs	r4, r0
	bne _a01CD30
	mov	r1, #2
	mov	r0, r5
	bl _a01DBA4
	movs	r4, r0
	bne _a01CD30
	mov	r0, r6
	bl _a01D154
	movs	r4, r0
	bne _a01CD30
	mov	r0, r5
	bl _a01D154
	mov	r4, r0
	b _a01CD30
	mov	r1, sp
	mov	r0, r6
	bl _a01DD0C
	movs	r4, r0
	bne _a01CD30
	ldr	r0, [sp]
	cmp	r0, #1
	beq _a01CD30
	mov	r0, r6
	bl _a01D584
	movs	r4, r0
	bne _a01CCC8
	mov	r0, r6
	bl _a01D154
	movs	r4, r0
	bne _a01CCC8
	mov	r1, #0
	mov	r0, r6
	bl _a01D678
	mov	r4, r0
	cmn	r4, #1
	beq _a01CD30
	mov	r1, #1
	mov	r0, r6
	bl _a01D678
	cmn	r0, #1
	mov	r4, r0
	beq _a01CD30
	mov	r0, r6
	bl _a01D364
	b _a01CD24
	cmn	r5, #1
	beq _a01CD2C
	mov	r0, r4
	bl _a01CA48
	movs	r4, r0
	bne _a01CD30
	mov	r0, r5
	bl _a01D584
	movs	r4, r0
	bne _a01CD30
	mov	r0, r5
	bl _a01D154
	mov	r4, r0
	b _a01CD30
	mvn	r4, #0
	bl _a051C04
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}

/* ---- f_01CD3C @ 0x01CD3C (236 B) ---- */
	.section .t01CD3C,"ax",%progbits
	.global _f01CD3C
_f01CD3C:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r3
	mov	r7, r2
	mov	r8, r1
	mov	r4, r0
	bl _a04FCBC
	cmp	r4, #6
	mvncs	r4, #0
	bcs _a01CDDC
	ldr	r1, [pc, #128]	@ 0x1cde8
	cmp	r8, #2
	ldr	r2, [pc, #148]	@ 0x1ce04
	mov	r5, #1
	rsb	r0, r4, r4, lsl #3
	beq _a01CD9C
	add	r1, r1, r4, lsl #3
	ldr	r0, [r2, r0, lsl #2]
	ldr	r4, [r1, #4]
	ldr	r0, [r0]
	mov	r1, #1
	and	r0, r0, r1
	cmp	r0, #1
	beq _a01CDB8
	b _a01CDBC
	ldr	r0, [r2, r0, lsl #2]
	ldr	r4, [r1, r4, lsl #3]
	ldr	r0, [r0]
	mov	r1, #2
	and	r0, r0, r1
	cmp	r0, #2
	bne _a01CDBC
	mov	r5, #0
	cmn	r4, #1
	beq _a01CDDC
	mov	r3, r5
	mov	r2, r6
	mov	r1, r7
	mov	r0, r4
	bl _a01D7FC
	mov	r4, r0
	bl _a051C04
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	addscs	r7, r4, r0, lsl #28
	andscs	r5, r6, r4, ror #21
	ldc2l	4, cr0, [lr], #256	@ 0x100
	andscs	r5, r6, r8, ror sl
	ldc2l	4, cr0, [lr], #384	@ 0x180
	addcs	r0, r0, r4, asr r3
	andscs	r5, r6, r0, ror #20
	andscs	r5, r6, ip, ror r9
	addscs	r7, r4, r8, ror #27
	andscs	r5, r6, r4, lsr #20
	addcs	r0, r0, ip, lsr r3
	andscs	r5, r6, r4, lsl #21
	/* 1CE18: @ <UNDEFINED> instruction: 0x20165abc */
	.word 0x20165ABC
	andscs	r5, r6, ip, lsl #21
	andscs	r5, r6, r0, lsr sl
	andscs	r5, r6, r8, asr #20

/* ---- f_01CE28 @ 0x01CE28 (692 B) ---- */
	.section .t01CE28,"ax",%progbits
	.global _f01CE28
_f01CE28:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r5, r0
	ldr	sl, [pc, #-52]	@ 0x1ce04
	mov	r4, #0
	rsb	r6, r0, r5, lsl #3
	ldr	r0, [sl, r6, lsl #2]
	ldr	r0, [r0]
	mov	r1, #2
	and	r0, r0, r1
	mov	r7, r0
	ldr	r0, [sl, r6, lsl #2]
	ldr	r0, [r0]
	mov	r1, #1
	and	r0, r0, r1
	str	r0, [sp]
	mov	r2, #0
	ldr	r0, [sl, r6, lsl #2]
	add	r1, sl, #352	@ 0x160
	bl _a01D0DC
	ldr	r0, [pc, #-148]	@ 0x1cde8
	ldr	r9, [r0, r5, lsl #3]
	add	r0, r0, r5, lsl #3
	ldr	r8, [r0, #4]
	cmn	r9, #1
	beq _a01CEE0
	mov	r0, r9
	bl _a01D584
	movs	r4, r0
	bne _a01CEC0
	mov	r1, #2
	mov	r0, r9
	bl _a01DA5C
	movs	r4, r0
	bne _a01CEC0
	mov	r1, #0
	mov	r0, r9
	bl _a01D678
	mov	r4, r0
	cmn	r4, #1
	beq _a01CF34
	mov	r1, #1
	mov	r0, r9
	bl _a01D678
	cmn	r0, #1
	mov	r4, r0
	beq _a01CF34
	cmn	r8, #1
	beq _a01CF34
	mov	r0, r8
	bl _a01D584
	movs	r4, r0
	bne _a01CF1C
	mov	r1, #2
	mov	r0, r8
	bl _a01DBA4
	movs	r4, r0
	bne _a01CF1C
	mov	r1, #0
	mov	r0, r8
	bl _a01D3E8
	mov	r4, r0
	cmn	r4, #1
	beq _a01CF34
	mov	r1, #1
	mov	r0, r8
	bl _a01D3E8
	mov	r4, r0
	ldr	r0, [pc, #-328]	@ 0x1cdf4
	mov	r2, #1
	add	r1, r0, r5, lsl #1
	ldr	r0, [pc, #-336]	@ 0x1cdf8
	mov	fp, r1
	bl _a01D12C
	ldr	r0, [pc, #-348]	@ 0x1cdf8
	ldrb	r0, [r0]
	mov	r1, fp
	ldr	r0, [pc, #-360]	@ 0x1cdf8
	mov	r2, #0
	bl _a01D12C
	ldr	r0, [pc, #-372]	@ 0x1cdf8
	ldrb	r0, [r0]
	ldr	r0, [pc, #-340]	@ 0x1ce20
	ldr	r1, [sl, r6, lsl #2]
	ldr	r0, [r0, r5, lsl #2]
	str	r0, [r1]
	ldr	r0, [pc, #-352]	@ 0x1ce24
	ldr	r1, [r0, r5, lsl #2]
	add	r0, sl, r6, lsl #2
	ldr	r2, [r0, #4]
	str	r1, [r2]
	mov	r1, #0
	ldr	r2, [r0, #8]
	str	r1, [r2]
	ldr	r0, [r0, #8]
	ldr	r0, [r0]
	cmn	r4, #1
	beq _a01D048
	ldr	r0, [sp]
	cmp	r0, #1
	beq _a01CFC4
	cmp	r7, #2
	beq _a01D028
	b _a01D048
	cmp	r7, #2
	beq _a01CFE0
	mov	r0, r8
	bl _a01D364
	movs	r4, r0
	beq _a01D014
	b _a01D048
	mov	r0, r9
	bl _a01D364
	movs	r4, r0
	bne _a01D048
	mov	r0, r8
	bl _a01D364
	movs	r4, r0
	bne _a01D048
	mov	r1, #3
	mov	r0, r5
	bl _a01C908
	mov	r4, r0
	b _a01D048
	mov	r1, #1
	mov	r0, r5
	bl _a01C908
	mov	r4, r0
	b _a01D048
	mov	r0, r9
	bl _a01D364
	movs	r4, r0
	bne _a01D048
	mov	r1, #2
	mov	r0, r5
	bl _a01C908
	mov	r4, r0
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	r0, #0
	b _a01CE28
	mov	r0, #1
	b _a01CE28
	mov	r0, #2
	b _a01CE28
	mov	r0, #3
	b _a01CE28
	mov	r0, #4
	b _a01CE28
	mov	r0, #5
	b _a01CE28
	bx	lr
	bx	lr
	bx	lr
	bx	lr
	bx	lr
	bx	lr
	and	r0, r0, r1
	bx	lr
	cmp	r0, #0
	beq _a01D0B4
	ldrb	r2, [r0]
	orr	r1, r1, r2
	strb	r1, [r0]
	bx	lr
	and	r0, r0, r1
	bx	lr
	cmp	r1, #0
	beq _a01D0D8
	ldr	r2, [r1]
	ldrb	r1, [r1, #4]
	and	r0, r0, r2
	lsr	r0, r0, r1
	bx	lr

/* ---- f_01D0DC @ 0x01D0DC (80 B) ---- */
	.section .t01D0DC,"ax",%progbits
	.global _f01D0DC
_f01D0DC:
	cmp	r0, #0
	cmpne	r1, #0
	beq _a01D100
	ldr	r3, [r0]
	ldr	ip, [r1]
	ldrb	r1, [r1, #4]
	bic	r3, r3, ip
	orr	r1, r3, r2, lsl r1
	str	r1, [r0]
	bx	lr
	cmp	r0, #0
	cmpne	r1, #0
	beq _a01D128
	ldrh	r3, [r0]
	ldrh	ip, [r1]
	ldrb	r1, [r1, #2]
	bic	r3, r3, ip
	orr	r1, r3, r2, lsl r1
	strh	r1, [r0]
	bx	lr

/* ---- f_01D12C @ 0x01D12C (40 B) ---- */
	.section .t01D12C,"ax",%progbits
	.global _f01D12C
_f01D12C:
	cmp	r0, #0
	cmpne	r1, #0
	beq _a01D150
	ldrb	r3, [r0]
	ldrb	ip, [r1]
	ldrb	r1, [r1, #1]
	bic	r3, r3, ip
	orr	r1, r3, r2, lsl r1
	strb	r1, [r0]
	bx	lr

/* ---- f_01D154 @ 0x01D154 (80 B) ---- */
	.section .t01D154,"ax",%progbits
	.global _f01D154
_f01D154:
	cmp	r0, #16
	mov	r3, #0
	mvncs	r3, #0
	bcs _a01D19C
	rsb	r0, r0, r0, lsl #4
	ldr	ip, [pc, #2248]	@ 0x1da38
	mov	r1, #0
	add	r2, r0, r0, lsl #1
	add	r0, ip, r2, lsl #2
	str	r1, [r0, #12]
	str	r1, [ip, r2, lsl #2]
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	str	r1, [r0, #16]
	str	r1, [r0, #20]
	str	r1, [r0, #168]	@ 0xa8
	str	r1, [r0, #172]	@ 0xac
	str	r1, [r0, #176]	@ 0xb0
	mov	r0, r3
	bx	lr

/* ---- f_01D1A4 @ 0x01D1A4 (96 B) ---- */
	.section .t01D1A4,"ax",%progbits
	.global _f01D1A4
_f01D1A4:
	push	{r4, r5, r6, lr}
	mov	r4, #0
	ldr	r6, [pc, #2184]	@ 0x1da3c
	mov	r5, #2
	add	r0, r4, r4, lsl #2
	add	r0, r6, r0, lsl #2
	str	r5, [r0, #4]
	mov	r0, r4
	bl _a01D154
	cmn	r0, #1
	beq _a01D200
	add	r4, r4, #1
	cmp	r4, #16
	bcc _a01D1B4
	cmp	r0, #0
	bne _a01D200
	mov	r0, #0
	ldr	r2, [pc, #2128]	@ 0x1da40
	mov	r1, r0
	str	r1, [r2, r0, lsl #2]
	add	r0, r0, #1
	cmp	r0, #220	@ 0xdc
	bcc _a01D1F0
	pop	{r4, r5, r6, pc}

/* ---- f_01D204 @ 0x01D204 (244 B) ---- */
	.section .t01D204,"ax",%progbits
	.global _f01D204
_f01D204:
	push	{r4, r5, r6, r7, r8, lr}
	cmp	r0, #16
	sub	sp, sp, #24
	mov	r4, r0
	mov	r5, #0
	bcs _a01D254
	ldr	r0, [pc, #2072]	@ 0x1da3c
	add	r2, r4, r4, lsl #2
	add	r0, r0, r2, lsl #2
	ldr	r2, [r0, #4]
	cmp	r2, #2
	mvnne	r5, #0
	cmp	r1, #0
	beq _a01D254
	ldr	r3, [r1, #4]
	ldr	r2, [pc, #2044]	@ 0x1da44
	ldr	ip, [r2, r3, lsl #2]
	ldr	r2, [r1, #8]
	cmp	ip, r2
	bhi _a01D25C
	mvn	r5, #0
	b _a01D2EC
	cmp	r5, #0
	bne _a01D2EC
	ldr	r6, [r1, #12]
	ldr	ip, [r1]
	str	r2, [r0, #8]
	str	r6, [r0, #12]
	str	r3, [r0, #4]
	str	ip, [r0]
	ldr	r1, [r1, #16]
	ldr	r7, [pc, #1984]	@ 0x1da48
	str	r1, [r0, #16]
	ldr	r0, [r7, r4, lsl #2]
	cmp	r0, #0
	bne _a01D2EC
	ldr	r0, [pc, #1968]	@ 0x1da4c
	add	r6, r0, r4, lsl #1
	ldrh	r0, [r6]
	bl _a016398
	mov	r8, #0
	mov	r1, sp
	str	r8, [sp]
	str	r8, [sp, #4]
	ldrh	r0, [r6]
	str	r0, [sp, #8]
	ldr	r0, [pc, #1932]	@ 0x1da50
	ldr	r0, [r0, r4, lsl #2]
	str	r0, [sp, #12]
	mov	r0, #5
	str	r0, [sp, #16]
	mov	r0, r8
	bl _a04E228
	cmp	r0, #0
	str	r0, [r7, r4, lsl #2]
	bgt _a01D2EC
	mvn	r5, #0
	str	r8, [r7, r4, lsl #2]
	add	sp, sp, #24
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}

/* ---- f_01D2F8 @ 0x01D2F8 (108 B) ---- */
	.section .t01D2F8,"ax",%progbits
	.global _f01D2F8
_f01D2F8:
	rsb	r0, r0, r0, lsl #4
	mov	r3, #0
	add	ip, r0, r0, lsl #1
	ldr	r0, [pc, #1836]	@ 0x1da38
	add	r0, r0, ip, lsl #2
	ldr	ip, [r0, #12]
	cmp	ip, #18
	mvncs	r3, #10
	bcs _a01D35C
	ldr	ip, [r0, #20]
	add	ip, r0, ip, lsl #2
	str	r1, [ip, #24]
	ldr	r1, [r0, #20]
	add	r1, r0, r1, lsl #2
	str	r2, [r1, #96]	@ 0x60
	ldr	r1, [r0, #20]
	add	r1, r1, #1
	cmp	r1, #18
	str	r1, [r0, #20]
	bcc _a01D350
	mov	r1, #0
	str	r1, [r0, #20]
	ldr	r1, [r0, #12]
	add	r1, r1, #1
	str	r1, [r0, #12]
	mov	r0, r3
	bx	lr

/* ---- f_01D364 @ 0x01D364 (132 B) ---- */
	.section .t01D364,"ax",%progbits
	.global _f01D364
_f01D364:
	push	{r4, r5, r6, lr}
	cmp	r0, #16
	mov	r4, #0
	bcs _a01D3E0
	ldr	r2, [pc, #1728]	@ 0x1da3c
	add	r1, r0, r0, lsl #2
	add	r1, r2, r1, lsl #2
	ldr	r1, [r1, #4]
	cmp	r1, #2
	beq _a01D3E0
	rsb	r2, r0, r0, lsl #3
	ldr	r1, [pc, #1724]	@ 0x1da54
	add	r5, r1, r2, lsl #3
	ldr	r1, [r5, #28]
	ldr	r2, [r1]
	orr	r2, r2, #8
	str	r2, [r1]
	ldr	r1, [pc, #1692]	@ 0x1da4c
	add	r0, r1, r0, lsl #1
	ldrh	r0, [r0]
	bl _a016354
	ldr	r0, [r5, #32]
	ldr	r1, [r0]
	bic	r1, r1, #16777216	@ 0x1000000
	str	r1, [r0]
	ldr	r0, [r5, #28]
	ldr	r1, [r0]
	orr	r1, r1, #1
	str	r1, [r0]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	mvn	r4, #0
	b _a01D3D8

/* ---- f_01D3E8 @ 0x01D3E8 (412 B) ---- */
	.section .t01D3E8,"ax",%progbits
	.global _f01D3E8
_f01D3E8:
	push	{r4, r5, r6}
	mov	r2, r0
	cmp	r2, #16
	mov	r0, #0
	bcs _a01D4B8
	add	r3, r2, r2, lsl #2
	ldr	ip, [pc, #1588]	@ 0x1da3c
	add	r3, ip, r3, lsl #2
	ldr	r3, [r3, #4]
	cmp	r3, #2
	beq _a01D4B8
	rsb	r6, r2, r2, lsl #3
	rsb	r2, r2, r2, lsl #4
	ldr	r3, [pc, #1584]	@ 0x1da54
	ldr	r5, [pc, #1552]	@ 0x1da38
	cmp	r1, #0
	add	r2, r2, r2, lsl #1
	mov	ip, #0
	mov	r4, #1
	add	r3, r3, r6, lsl #3
	add	r2, r5, r2, lsl #2
	beq _a01D4C4
	cmp	r1, #1
	bne _a01D4B0
	ldr	r1, [r2, #12]
	cmp	r1, #0
	beq _a01D560
	ldr	r1, [r2, #16]
	add	r1, r2, r1, lsl #2
	ldr	r5, [r1, #24]
	str	r5, [r2, #168]	@ 0xa8
	ldr	r5, [r1, #96]	@ 0x60
	str	r5, [r2, #172]	@ 0xac
	ldr	r5, [r3, #16]
	ldr	r1, [r1, #24]
	str	r1, [r5]
	ldr	r1, [r2, #16]
	ldr	r3, [r3, #20]
	add	r1, r2, r1, lsl #2
	ldr	r1, [r1, #96]	@ 0x60
	str	r1, [r3]
	ldr	r1, [r2, #16]
	add	r1, r1, #1
	cmp	r1, #18
	str	r1, [r2, #16]
	strcs	ip, [r2, #16]
	ldr	r1, [r2, #12]
	str	r4, [r2, #8]!
	sub	r1, r1, #1
	str	r1, [r2, #4]
	pop	{r4, r5, r6}
	bx	lr
	pop	{r4, r5, r6}
	mvn	r0, #0
	bx	lr
	ldr	r1, [r2, #12]
	cmp	r1, #0
	beq _a01D534
	ldr	r1, [r2, #16]
	add	r1, r2, r1, lsl #2
	ldr	r5, [r1, #24]
	str	r5, [r2, #168]	@ 0xa8
	ldr	r5, [r1, #96]	@ 0x60
	str	r5, [r2, #172]	@ 0xac
	ldr	r5, [r3, #4]
	ldr	r1, [r1, #24]
	str	r1, [r5]
	ldr	r1, [r2, #16]
	ldr	r3, [r3, #8]
	add	r1, r2, r1, lsl #2
	ldr	r1, [r1, #96]	@ 0x60
	str	r1, [r3]
	ldr	r1, [r2, #16]
	add	r1, r1, #1
	cmp	r1, #18
	str	r1, [r2, #16]
	strcs	ip, [r2, #16]
	ldr	r1, [r2, #12]
	str	r4, [r2, #4]!
	sub	r1, r1, #1
	str	r1, [r2, #8]
	pop	{r4, r5, r6}
	bx	lr
	ldr	r0, [r2, #168]	@ 0xa8
	cmp	r0, #0
	beq _a01D554
	ldr	r1, [r3, #4]
	str	r0, [r1]
	ldr	r0, [r2, #172]	@ 0xac
	ldr	r1, [r3, #8]
	b _a01D57C
	pop	{r4, r5, r6}
	mvn	r0, #9
	bx	lr
	ldr	r0, [r2, #168]	@ 0xa8
	cmp	r0, #0
	beq _a01D554
	ldr	r1, [r3, #16]
	str	r0, [r1]
	ldr	r0, [r2, #172]	@ 0xac
	ldr	r1, [r3, #20]
	str	r0, [r1]
	b _a01D554

/* ---- f_01D584 @ 0x01D584 (4 B) ---- */
	.section .t01D584,"ax",%progbits
	.global _f01D584
_f01D584:
	cmp	r0, #16

/* ---- f_01D588 @ 0x01D588 (240 B) ---- */
	.section .t01D588,"ax",%progbits
	.global _f01D588
_f01D588:
	push	{r4, lr}
	mov	r4, r0
	mvncs	ip, #0
	bcs _a01D670
	ldr	r0, [pc, #1196]	@ 0x1da4c
	add	r0, r0, r4, lsl #1
	ldrh	r0, [r0]
	bl _a016398
	ldr	r0, [pc, #1188]	@ 0x1da54
	rsb	r1, r4, r4, lsl #3
	mov	ip, #0
	add	r1, r0, r1, lsl #3
	ldr	r0, [r1, #28]
	ldr	r2, [r0]
	orr	r2, r2, #256	@ 0x100
	str	r2, [r0]
	mov	r2, ip
	ldr	r0, [pc, #1156]	@ 0x1da58
	ldr	r3, [r1, #44]	@ 0x2c
	ldr	r0, [r0, r4, lsl #2]
	b _a01D5F8
	ldr	lr, [r1, #24]
	ldr	lr, [lr]
	tst	lr, #8
	bne _a01D604
	add	r2, r2, #1
	cmp	r2, #200	@ 0xc8
	bcs _a01D604
	ldr	lr, [r3]
	tst	lr, r0
	bne _a01D5DC
	ldr	r2, [r3]
	tst	r2, r0
	beq _a01D640
	ldr	r0, [r1, #28]
	ldr	r2, [r0]
	orr	r2, r2, #2
	str	r2, [r0]
	mov	r2, #0
	ldr	r0, [r1, #24]
	ldr	r3, [r0]
	tst	r3, #4
	beq _a01D640
	add	r2, r2, #1
	cmp	r2, #200	@ 0xc8
	bcc _a01D628
	ldr	r0, [r1, #28]
	ldr	r1, [r0]
	orr	r1, r1, #8
	str	r1, [r0]
	rsb	r0, r4, r4, lsl #4
	ldr	r2, [pc, #988]	@ 0x1da38
	mov	r1, #0
	add	r0, r0, r0, lsl #1
	str	r1, [r2, r0, lsl #2]
	add	r0, r2, r0, lsl #2
	str	r1, [r0, #4]
	str	r1, [r0, #8]
	mov	r0, ip
	pop	{r4, pc}

/* ---- f_01D678 @ 0x01D678 (388 B) ---- */
	.section .t01D678,"ax",%progbits
	.global _f01D678
_f01D678:
	push	{r4, r5, r6, r7, r8, r9}
	mov	r2, r0
	cmp	r2, #16
	mov	r0, #0
	bcs _a01D714
	add	r3, r2, r2, lsl #2
	ldr	ip, [pc, #932]	@ 0x1da3c
	add	r3, ip, r3, lsl #2
	ldr	r3, [r3, #4]
	cmp	r3, #2
	beq _a01D714
	add	r7, ip, #3200	@ 0xc80
	add	r9, ip, #320	@ 0x140
	rsb	ip, r2, r2, lsl #3
	rsb	r2, r2, r2, lsl #4
	ldr	r4, [pc, #920]	@ 0x1da54
	cmp	r1, #0
	mov	r5, #0
	add	r2, r2, r2, lsl #1
	mov	r6, #1
	mov	r8, #880	@ 0x370
	add	r3, r4, ip, lsl #3
	add	r2, r9, r2, lsl #2
	beq _a01D720
	cmp	r1, #1
	bne _a01D70C
	ldr	r1, [r2, #12]
	cmp	r1, #0
	beq _a01D6F8
	ldr	r1, [r2, #176]	@ 0xb0
	cmp	r1, #0
	beq _a01D7A8
	ldr	r0, [r3, #12]
	str	r7, [r0]
	ldr	r0, [r3, #20]
	str	r8, [r0]
	mvn	r0, #9
	pop	{r4, r5, r6, r7, r8, r9}
	bx	lr
	pop	{r4, r5, r6, r7, r8, r9}
	mvn	r0, #0
	bx	lr
	ldr	r1, [r2, #12]
	cmp	r1, #0
	beq _a01D738
	ldr	r1, [r2, #176]	@ 0xb0
	cmp	r1, #0
	beq _a01D754
	ldr	r0, [r4, ip, lsl #3]
	str	r7, [r0]
	ldr	r0, [r3, #8]
	str	r8, [r0]
	mvn	r0, #9
	pop	{r4, r5, r6, r7, r8, r9}
	bx	lr
	ldr	r1, [r2, #16]
	ldr	ip, [r4, ip, lsl #3]
	add	r1, r2, r1, lsl #2
	ldr	r1, [r1, #24]
	str	r1, [ip]
	ldr	r1, [r2, #16]
	ldr	r3, [r3, #8]
	add	r1, r2, r1, lsl #2
	ldr	r1, [r1, #96]	@ 0x60
	str	r1, [r3]
	ldr	r1, [r2, #16]
	add	r1, r1, #1
	cmp	r1, #18
	str	r1, [r2, #16]
	strcs	r5, [r2, #16]
	ldr	r1, [r2, #12]
	str	r6, [r2, #4]!
	sub	r1, r1, #1
	str	r1, [r2, #8]
	pop	{r4, r5, r6, r7, r8, r9}
	bx	lr
	ldr	r1, [r2, #16]
	ldr	ip, [r3, #12]
	add	r1, r2, r1, lsl #2
	ldr	r1, [r1, #24]
	str	r1, [ip]
	ldr	r1, [r2, #16]
	ldr	r3, [r3, #20]
	add	r1, r2, r1, lsl #2
	ldr	r1, [r1, #96]	@ 0x60
	str	r1, [r3]
	ldr	r1, [r2, #16]
	add	r1, r1, #1
	cmp	r1, #18
	str	r1, [r2, #16]
	strcs	r5, [r2, #16]
	ldr	r1, [r2, #12]
	str	r6, [r2, #8]!
	sub	r1, r1, #1
	str	r1, [r2, #4]
	pop	{r4, r5, r6, r7, r8, r9}
	bx	lr

/* ---- f_01D7FC @ 0x01D7FC (608 B) ---- */
	.section .t01D7FC,"ax",%progbits
	.global _f01D7FC
_f01D7FC:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cmp	r4, #16
	mov	r5, r2
	mov	r6, r1
	mov	r0, #0
	mvncs	r0, #0
	bcs _a01D940
	ldr	r1, [pc, #536]	@ 0x1da3c
	add	r2, r4, r4, lsl #2
	add	ip, r1, r2, lsl #2
	ldr	r1, [ip, #4]
	cmp	r1, #2
	mvneq	r0, #0
	cmp	r0, #0
	bne _a01D940
	rsb	r0, r4, r4, lsl #4
	ldr	r1, [pc, #496]	@ 0x1da38
	ldr	r2, [ip]
	add	r0, r0, r0, lsl #1
	add	r0, r1, r0, lsl #2
	cmp	r2, #0
	beq _a01D864
	cmp	r3, #0
	beq _a01D944
	b _a01DA24
	cmp	r3, #0
	bne _a01DA24
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #8]
	cmp	r1, #1
	beq _a01D898
	cmp	r0, #1
	beq _a01D8C8
	mov	r0, r4
	bl _a01D584
	cmp	r0, #0
	beq _a01D8F0
	b _a01D938
	cmp	r0, #1
	beq _a01DA24
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a01D2F8
	cmp	r0, #0
	bne _a01D940
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	mov	r1, #1
	b _a01D678
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a01D2F8
	cmp	r0, #0
	bne _a01D940
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	b _a01D678
	mov	r0, r4
	bl _a01D154
	cmp	r0, #0
	bne _a01D938
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a01D2F8
	cmp	r0, #0
	bne _a01D938
	mov	r1, #0
	mov	r0, r4
	bl _a01D678
	cmp	r0, #0
	bne _a01D938
	mov	r1, #1
	mov	r0, r4
	bl _a01D678
	cmn	r0, #1
	bne _a01DA18
	pop	{r4, r5, r6, pc}
	ldr	r1, [r0, #4]
	ldr	r0, [r0, #8]
	cmp	r1, #1
	beq _a01D970
	cmp	r0, #1
	beq _a01D9A0
	mov	r0, r4
	bl _a01D584
	cmp	r0, #0
	beq _a01D9C8
	b _a01DA10
	cmp	r0, #1
	beq _a01DA24
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a01D2F8
	cmp	r0, #0
	bne _a01D940
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	mov	r1, #1
	b _a01D3E8
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a01D2F8
	cmp	r0, #0
	bne _a01D940
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	mov	r1, #0
	b _a01D3E8
	mov	r0, r4
	bl _a01D154
	cmp	r0, #0
	bne _a01DA10
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl _a01D2F8
	cmp	r0, #0
	bne _a01DA10
	mov	r1, #0
	mov	r0, r4
	bl _a01D3E8
	cmp	r0, #0
	bne _a01DA10
	mov	r1, #1
	mov	r0, r4
	bl _a01D3E8
	cmn	r0, #1
	beq _a01D940
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a01D364
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b _a01D2F8
	/* 1DA38: @ <UNDEFINED> instruction: 0x20947fb0 */
	.word 0x20947FB0
	addscs	r7, r4, r0, ror lr
	/* 1DA40: @ <UNDEFINED> instruction: 0x20948af0 */
	.word 0x20948AF0
	/* 1DA44: @ <UNDEFINED> instruction: 0x20165af0 */
	.word 0x20165AF0
	addscs	r7, r4, r0, lsr lr
	andscs	r5, r6, r0, ror fp
	addcs	r0, r0, ip, ror #6
	/* 1DA54: @ <UNDEFINED> instruction: 0x201655fc */
	.word 0x201655FC
	/* 1DA58: mulscs	r6, r0, fp */
	.word 0x20165B90

/* ---- f_01DA5C @ 0x01DA5C (328 B) ---- */
	.section .t01DA5C,"ax",%progbits
	.global _f01DA5C
_f01DA5C:
	push	{r4, r5, r6, r7, r8, r9}
	add	r3, r0, r0, lsl #2
	ldr	r2, [pc, #-48]	@ 0x1da3c
	cmp	r0, #16
	mov	r5, #0
	add	r3, r2, r3, lsl #2
	bcs _a01DB78
	ldr	r2, [r3, #4]
	cmp	r2, #2
	beq _a01DB78
	cmp	r2, #0
	ldr	r2, [r3, #8]
	beq _a01DB80
	ldr	ip, [pc, #1268]	@ 0x1df8c
	ldr	r4, [r3]
	ldr	r6, [pc, #1264]	@ 0x1df90
	add	ip, ip, r2, lsl #2
	add	ip, ip, r4, lsl #1
	add	r2, r6, r2, lsl #3
	ldrh	ip, [ip]
	ldr	r4, [r2, r4, lsl #2]
	rsb	r6, r0, r0, lsl #3
	ldr	r7, [pc, #-104]	@ 0x1da54
	mov	r8, #1
	add	r2, r7, r6, lsl #3
	ldr	r9, [r2, #48]	@ 0x30
	str	r8, [r9]
	ldr	r6, [r7, r6, lsl #3]
	ldr	r8, [pc, #-148]	@ 0x1da40
	str	r8, [r6]
	ldr	r6, [r2, #4]
	str	r4, [r6]
	mov	r6, #880	@ 0x370
	ldr	r7, [r2, #8]
	str	r6, [r7]
	ldr	r7, [r2, #12]
	str	r8, [r7]
	ldr	r7, [r2, #16]
	str	r4, [r7]
	ldr	r4, [r2, #20]
	str	r6, [r4]
	ldr	r4, [pc, #1164]	@ 0x1df94
	ldr	r3, [r3, #12]
	orr	r4, r4, r1, lsl #16
	bic	r4, r4, #61440	@ 0xf000
	cmp	r3, #1
	ldr	r3, [r2, #32]
	orr	r1, r4, r1, lsl #12
	and	r4, r0, #7
	orr	r1, r1, r4
	orreq	r1, r1, #1073741824	@ 0x40000000
	bicne	r1, r1, #1073741824	@ 0x40000000
	str	r1, [r3]
	tst	r0, #1
	ldr	r0, [r2, #52]	@ 0x34
	ldr	r1, [r0]
	orreq	r1, r1, ip
	orrne	r1, r1, ip, lsl #16
	str	r1, [r0]
	mov	r0, #0
	ldr	r1, [r2, #36]	@ 0x24
	str	r0, [r1]
	ldr	r1, [r2, #40]	@ 0x28
	str	r0, [r1]
	ldr	r0, [r2, #28]
	ldr	r1, [r0]
	orr	r1, r1, #8
	str	r1, [r0]
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9}
	bx	lr
	mvn	r5, #0
	b _a01DB6C
	ldr	ip, [pc, #1040]	@ 0x1df98
	ldr	r4, [r3]
	ldr	r6, [pc, #1036]	@ 0x1df9c
	add	ip, ip, r2, lsl #2
	add	ip, ip, r4, lsl #1
	add	r2, r6, r2, lsl #3
	ldrh	ip, [ip]
	ldr	r4, [r2, r4, lsl #2]
	b _a01DAB0

/* ---- f_01DBA4 @ 0x01DBA4 (360 B) ---- */
	.section .t01DBA4,"ax",%progbits
	.global _f01DBA4
_f01DBA4:
	push	{r4, r5, r6, r7, r8, r9}
	add	r3, r0, r0, lsl #2
	ldr	r2, [pc, #-376]	@ 0x1da3c
	cmp	r0, #16
	mov	r5, #0
	add	r3, r2, r3, lsl #2
	bcs _a01DC98
	ldr	r2, [r3, #4]
	cmp	r2, #2
	beq _a01DC98
	cmp	r2, #0
	ldr	r2, [r3, #8]
	beq _a01DCA0
	ldr	ip, [pc, #940]	@ 0x1df8c
	ldr	r4, [r3]
	ldr	r6, [pc, #936]	@ 0x1df90
	add	ip, ip, r2, lsl #2
	add	ip, ip, r4, lsl #1
	add	r2, r6, r2, lsl #3
	ldrh	ip, [ip]
	ldr	r4, [r2, r4, lsl #2]
	rsb	r6, r0, r0, lsl #3
	ldr	r7, [pc, #-432]	@ 0x1da54
	mov	r8, #1
	add	r2, r7, r6, lsl #3
	ldr	r9, [r2, #48]	@ 0x30
	str	r8, [r9]
	ldr	r6, [r7, r6, lsl #3]
	str	r4, [r6]
	ldr	r6, [r2, #12]
	str	r4, [r6]
	ldr	r4, [pc, #888]	@ 0x1dfa0
	ldr	r3, [r3, #12]
	orr	r4, r4, r1, lsl #16
	bic	r4, r4, #61440	@ 0xf000
	cmp	r3, #1
	ldr	r3, [r2, #32]
	orr	r1, r4, r1, lsl #12
	and	r4, r0, #7
	orr	r1, r1, r4
	orreq	r1, r1, #1073741824	@ 0x40000000
	bicne	r1, r1, #1073741824	@ 0x40000000
	str	r1, [r3]
	tst	r0, #1
	ldr	r0, [r2, #52]	@ 0x34
	ldr	r1, [r0]
	orreq	r1, r1, ip
	orrne	r1, r1, ip, lsl #16
	str	r1, [r0]
	mov	r0, #0
	ldr	r1, [r2, #36]	@ 0x24
	str	r0, [r1]
	ldr	r1, [r2, #40]	@ 0x28
	str	r0, [r1]
	ldr	r0, [r2, #28]
	ldr	r1, [r0]
	orr	r1, r1, #8
	str	r1, [r0]
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9}
	bx	lr
	mvn	r5, #0
	b _a01DC8C
	ldr	ip, [pc, #752]	@ 0x1df98
	ldr	r4, [r3]
	ldr	r6, [pc, #748]	@ 0x1df9c
	add	ip, ip, r2, lsl #2
	add	ip, ip, r4, lsl #1
	add	r2, r6, r2, lsl #3
	ldrh	ip, [ip]
	ldr	r4, [r2, r4, lsl #2]
	b _a01DBF8
	cmp	r0, #16
	mov	r2, #0
	bcs _a01DD04
	add	r3, r0, r0, lsl #2
	ldr	ip, [pc, #-672]	@ 0x1da3c
	add	r3, ip, r3, lsl #2
	ldr	r3, [r3, #4]
	cmp	r3, #2
	beq _a01DD04
	rsb	r0, r0, r0, lsl #4
	add	r3, ip, #320	@ 0x140
	add	r0, r0, r0, lsl #1
	add	r0, r3, r0, lsl #2
	str	r1, [r0, #176]	@ 0xb0
	mov	r0, r2
	bx	lr
	mvn	r2, #0
	b _a01DCFC

/* ---- f_01DD0C @ 0x01DD0C (140 B) ---- */
	.section .t01DD0C,"ax",%progbits
	.global _f01DD0C
_f01DD0C:
	mov	r2, r0
	mov	r0, #0
	cmp	r2, #16
	push	{r4}		@ (str r4, [sp, #-4]!)
	bcs _a01DD8C
	add	r3, r2, r2, lsl #2
	ldr	ip, [pc, #-752]	@ 0x1da3c
	add	r3, ip, r3, lsl #2
	ldr	r3, [r3, #4]
	cmp	r3, #2
	mvneq	r0, #0
	cmp	r1, #0
	beq _a01DD8C
	cmp	r0, #0
	bne _a01DD84
	rsb	r2, r2, r2, lsl #3
	ldr	r3, [pc, #-768]	@ 0x1da54
	ldr	ip, [r3, r2, lsl #3]
	ldr	r4, [ip]
	ldr	ip, [pc, #-800]	@ 0x1da40
	cmp	r4, ip
	bne _a01DD7C
	add	r2, r3, r2, lsl #3
	ldr	r2, [r2, #12]
	ldr	r2, [r2]
	cmp	r2, ip
	moveq	r2, #1
	beq _a01DD80
	mov	r2, #0
	str	r2, [r1]
	pop	{r4}		@ (ldr r4, [sp], #4)
	bx	lr
	pop	{r4}		@ (ldr r4, [sp], #4)
	mvn	r0, #0
	bx	lr

/* ---- f_01DD98 @ 0x01DD98 (524 B) ---- */
	.section .t01DD98,"ax",%progbits
	.global _f01DD98
_f01DD98:
	push	{r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
	add	r1, r0, r0, lsl #2
	ldr	r2, [pc, #-876]	@ 0x1da3c
	mov	r6, #0
	ldr	r3, [pc, #-860]	@ 0x1da54
	mov	fp, r6
	mov	r8, r6
	mov	r9, #1
	add	r7, r2, r1, lsl #2
	rsb	r1, r0, r0, lsl #4
	add	sl, r2, #320	@ 0x140
	rsb	r2, r0, r0, lsl #3
	ldr	ip, [r7]
	add	r5, r1, r1, lsl #1
	add	r4, r3, r2, lsl #3
	add	r1, sl, r5, lsl #2
	cmp	ip, #0
	beq _a01DDEC
	cmp	ip, #1
	beq _a01DE4C
	b _a01DE74
	ldr	fp, [sl, r5, lsl #2]
	ldr	ip, [pc, #-952]	@ 0x1da40
	cmp	fp, #0
	beq _a01DE24
	ldr	r2, [r4, #12]
	ldr	r3, [r2]
	cmp	r3, ip
	ldrne	r6, [r2]
	str	r8, [r1, #8]
	mov	r1, #1
	bl _a01D678
	mov	fp, r0
	str	r8, [sl, r5, lsl #2]
	b _a01DE74
	ldr	r2, [r3, r2, lsl #3]
	ldr	r3, [r2]
	cmp	r3, ip
	ldrne	r6, [r2]
	str	r8, [r1, #4]
	mov	r1, #0
	bl _a01D678
	mov	fp, r0
	str	r9, [sl, r5, lsl #2]
	b _a01DE74
	ldr	r2, [sl, r5, lsl #2]
	cmp	r2, #0
	beq _a01DE9C
	str	r8, [r1, #8]
	ldr	r1, [r4, #16]
	ldr	r6, [r1]
	mov	r1, #1
	bl _a01D3E8
	mov	fp, r0
	str	r8, [sl, r5, lsl #2]
	ldr	r1, [r7, #16]
	cmp	r1, #0
	cmpne	r6, #0
	beq _a01DE8C
	mov	r0, r6
	blx	r1
	ldr	r0, [r7, #12]
	cmp	r0, #1
	bne _a01DECC
	b _a01DEBC
	str	r8, [r1, #4]
	ldr	r1, [r4, #4]
	ldr	r6, [r1]
	mov	r1, #0
	bl _a01D3E8
	mov	fp, r0
	str	r9, [sl, r5, lsl #2]
	b _a01DE74
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	orr	r1, r1, #1073741824	@ 0x40000000
	str	r1, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	orr	r1, r1, #536870912	@ 0x20000000
	str	r1, [r0]
	ldr	r0, [r4, #28]
	ldr	r1, [r0]
	orr	r1, r1, #96	@ 0x60
	str	r1, [r0]
	ldr	r0, [r4, #24]
	ldr	r0, [r0]
	ldr	r0, [r4, #32]
	ldr	r1, [r0]
	bic	r1, r1, #16777216	@ 0x1000000
	str	r1, [r0]
	mov	r0, fp
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
	mov	r0, #0
	b _a01DD98
	mov	r0, #1
	b _a01DD98
	mov	r0, #2
	b _a01DD98
	mov	r0, #3
	b _a01DD98
	mov	r0, #4
	b _a01DD98
	mov	r0, #5
	b _a01DD98
	mov	r0, #6
	b _a01DD98
	mov	r0, #7
	b _a01DD98
	mov	r0, #8
	b _a01DD98
	mov	r0, #9
	b _a01DD98
	mov	r0, #10
	b _a01DD98
	mov	r0, #11
	b _a01DD98
	mov	r0, #12
	b _a01DD98
	mov	r0, #13
	b _a01DD98
	mov	r0, #14
	b _a01DD98
	mov	r0, #15
	b _a01DD98
	andscs	r5, r6, r0, lsl fp
	andscs	r5, r6, r0, asr fp
	/* 1DF94: @ <UNDEFINED> instruction: 0x61202268 */
	.word 0x61202268
	/* 1DF98: @ <UNDEFINED> instruction: 0x20165af8 */
	.word 0x20165AF8
	andscs	r5, r6, r0, lsr #22
	/* 1DFA0: tstvs	r0, r0, ror #4 */
	.word 0x61102260

/* ---- f_01DFA4 @ 0x01DFA4 (1256 B) ---- */
	.section .t01DFA4,"ax",%progbits
	.global _f01DFA4
_f01DFA4:
	push	{r4, r5, r6, lr}
	cmp	r0, #5
	mov	r5, #0
	movhi	r0, #255	@ 0xff
	bhi _a01DFE0
	cmp	r1, #0
	add	r2, r0, r0, lsl #1
	add	r0, r2, r0, lsl #3
	ldr	r2, [pc, #2008]	@ 0x1e7a4
	add	r4, r2, r0, lsl #2
	beq _a01DFE4
	cmp	r1, #1
	movne	r5, #255	@ 0xff
	beq _a01E254
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	ldr	r0, [r4]
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r3, #32
	mov	r2, #5
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #8]
	mov	r3, #255	@ 0xff
	mov	r2, #0
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #12]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #12]
	mov	r3, #96	@ 0x60
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #16]
	mov	r2, #0
	mov	r3, #7
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #20]
	mov	r2, #0
	mov	r3, #7
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #24]
	mov	r2, #0
	mov	r3, #7
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #28]
	mov	r2, #0
	mov	r3, #3
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #32]
	mov	r3, #32768	@ 0x8000
	mov	r2, #15
	mov	r1, #1
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #16384	@ 0x4000
	mov	r2, #14
	mov	r1, #1
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #8192	@ 0x2000
	mov	r2, #13
	mov	r1, #1
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #4096	@ 0x1000
	mov	r2, #12
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #3840	@ 0xf00
	mov	r2, #8
	mov	r1, #7
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #12
	mov	r2, #2
	mov	r1, #3
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	bl _a05604C
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #48	@ 0x30
	mov	r2, #4
	mov	r1, #2
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #7
	mov	r2, #0
	mov	r1, #5
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #40]	@ 0x28
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #8
	mov	r2, #3
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #4
	mov	r2, #2
	mov	r1, #0
	bl _a056038
	b _a01DFDC
	ldr	r0, [r4]
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r3, #32
	mov	r2, #5
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #40]	@ 0x28
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #12]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #12]
	mov	r3, #96	@ 0x60
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #32]
	mov	r3, #32768	@ 0x8000
	mov	r2, #15
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #16384	@ 0x4000
	mov	r2, #14
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #8192	@ 0x2000
	mov	r2, #13
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #4096	@ 0x1000
	mov	r2, #12
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #3840	@ 0xf00
	mov	r2, #8
	mov	r1, #7
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #12
	mov	r2, #2
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	bl _a05604C
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #48	@ 0x30
	mov	r2, #4
	mov	r1, #3
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r2, #0
	mov	r3, #7
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #8
	mov	r2, #3
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #4
	mov	r2, #2
	mov	r1, #0
	bl _a056038
	b _a01DFDC
	bx	lr

/* ---- f_01E48C @ 0x01E48C (124 B) ---- */
	.section .t01E48C,"ax",%progbits
	.global _f01E48C
_f01E48C:
	push	{r3, r4, r5, lr}
	mov	r3, #128	@ 0x80
	ldr	r4, [pc, #780]	@ 0x1e7a8
	mov	r2, #7
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldrb	r0, [r4]
	strb	r0, [sp]
	mov	r0, #0
	/* 1E4B4: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r1, [pc, #748]	@ 0x1e7ac
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a01E4E0
	mov	r0, #0
	ldr	r1, [pc, #728]	@ 0x1e7b0
	bl _a04E228
	cmp	r0, #0
	bgt _a01E4E8
	mov	r0, #255	@ 0xff
	pop	{r3, r4, r5, pc}
	mov	r0, #272	@ 0x110
	bl _a016354
	movw	r0, #271	@ 0x10f
	bl _a016354
	pop	{r3, r4, r5, lr}
	mov	r1, #1
	mov	r0, #0
	b _a01DFA4

/* ---- f_01E508 @ 0x01E508 (124 B) ---- */
	.section .t01E508,"ax",%progbits
	.global _f01E508
_f01E508:
	push	{r3, r4, r5, lr}
	mov	r3, #64	@ 0x40
	ldr	r4, [pc, #656]	@ 0x1e7a8
	mov	r2, #6
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldrb	r0, [r4]
	strb	r0, [sp]
	mov	r0, #1
	/* 1E530: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r1, [pc, #632]	@ 0x1e7b4
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a01E55C
	mov	r0, #0
	ldr	r1, [pc, #612]	@ 0x1e7b8
	bl _a04E228
	cmp	r0, #0
	bgt _a01E564
	mov	r0, #255	@ 0xff
	pop	{r3, r4, r5, pc}
	movw	r0, #275	@ 0x113
	bl _a016354
	movw	r0, #274	@ 0x112
	bl _a016354
	pop	{r3, r4, r5, lr}
	mov	r1, #0
	mov	r0, #1
	b _a01DFA4

/* ---- f_01E584 @ 0x01E584 (124 B) ---- */
	.section .t01E584,"ax",%progbits
	.global _f01E584
_f01E584:
	push	{r3, r4, r5, lr}
	mov	r3, #32
	ldr	r4, [pc, #532]	@ 0x1e7a8
	mov	r2, #5
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldrb	r0, [r4]
	strb	r0, [sp]
	mov	r0, #2
	/* 1E5AC: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r1, [pc, #516]	@ 0x1e7bc
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a01E5D8
	mov	r0, #0
	ldr	r1, [pc, #496]	@ 0x1e7c0
	bl _a04E228
	cmp	r0, #0
	bgt _a01E5E0
	mov	r0, #255	@ 0xff
	pop	{r3, r4, r5, pc}
	movw	r0, #278	@ 0x116
	bl _a016354
	movw	r0, #277	@ 0x115
	bl _a016354
	pop	{r3, r4, r5, lr}
	mov	r1, #0
	mov	r0, #2
	b _a01DFA4

/* ---- f_01E600 @ 0x01E600 (152 B) ---- */
	.section .t01E600,"ax",%progbits
	.global _f01E600
_f01E600:
	push	{r3, r4, r5, lr}
	mov	r3, #16
	ldr	r4, [pc, #408]	@ 0x1e7a8
	mov	r2, #4
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldrb	r0, [r4]
	strb	r0, [sp]
	mov	r0, #3
	/* 1E628: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r1, [pc, #400]	@ 0x1e7c4
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a01E668
	mov	r0, #0
	ldr	r1, [pc, #380]	@ 0x1e7c8
	bl _a04E228
	cmp	r0, #0
	ble _a01E668
	mov	r0, #0
	ldr	r1, [pc, #364]	@ 0x1e7cc
	bl _a04E228
	cmp	r0, #0
	bgt _a01E670
	mov	r0, #255	@ 0xff
	pop	{r3, r4, r5, pc}
	movw	r0, #281	@ 0x119
	bl _a016354
	mov	r0, #280	@ 0x118
	bl _a016354
	movw	r0, #279	@ 0x117
	bl _a016354
	pop	{r3, r4, r5, lr}
	mov	r1, #1
	mov	r0, #3
	b _a01DFA4

/* ---- f_01E698 @ 0x01E698 (124 B) ---- */
	.section .t01E698,"ax",%progbits
	.global _f01E698
_f01E698:
	push	{r3, r4, r5, lr}
	mov	r3, #8
	ldr	r4, [pc, #256]	@ 0x1e7a8
	mov	r2, #3
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldrb	r0, [r4]
	strb	r0, [sp]
	mov	r0, #4
	/* 1E6C0: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r1, [pc, #260]	@ 0x1e7d0
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a01E6EC
	mov	r0, #0
	ldr	r1, [pc, #240]	@ 0x1e7d4
	bl _a04E228
	cmp	r0, #0
	bgt _a01E6F4
	mov	r0, #255	@ 0xff
	pop	{r3, r4, r5, pc}
	mov	r0, #284	@ 0x11c
	bl _a016354
	movw	r0, #283	@ 0x11b
	bl _a016354
	pop	{r3, r4, r5, lr}
	mov	r1, #1
	mov	r0, #4
	b _a01DFA4

/* ---- f_01E714 @ 0x01E714 (16 B) ---- */
	.section .t01E714,"ax",%progbits
	.global _f01E714
_f01E714:
	ldr	r1, [pc, #188]	@ 0x1e7d8
	mov	r0, #0
	strb	r0, [r1]
	bx	lr

/* ---- f_01E724 @ 0x01E724 (16 B) ---- */
	.section .t01E724,"ax",%progbits
	.global _f01E724
_f01E724:
	ldr	r1, [pc, #172]	@ 0x1e7d8
	mov	r0, #0
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_01E734 @ 0x01E734 (16 B) ---- */
	.section .t01E734,"ax",%progbits
	.global _f01E734
_f01E734:
	ldr	r1, [pc, #156]	@ 0x1e7d8
	mov	r0, #0
	strb	r0, [r1, #2]
	bx	lr

/* ---- f_01E744 @ 0x01E744 (16 B) ---- */
	.section .t01E744,"ax",%progbits
	.global _f01E744
_f01E744:
	ldr	r1, [pc, #140]	@ 0x1e7d8
	mov	r0, #0
	strb	r0, [r1, #3]
	bx	lr

/* ---- f_01E754 @ 0x01E754 (16 B) ---- */
	.section .t01E754,"ax",%progbits
	.global _f01E754
_f01E754:
	ldr	r1, [pc, #124]	@ 0x1e7d8
	mov	r0, #0
	strb	r0, [r1, #4]
	bx	lr

/* ---- f_01E764 @ 0x01E764 (16 B) ---- */
	.section .t01E764,"ax",%progbits
	.global _f01E764
_f01E764:
	ldr	r1, [pc, #112]	@ 0x1e7dc
	mov	r0, #0
	strb	r0, [r1]
	bx	lr

/* ---- f_01E774 @ 0x01E774 (16 B) ---- */
	.section .t01E774,"ax",%progbits
	.global _f01E774
_f01E774:
	ldr	r1, [pc, #96]	@ 0x1e7dc
	mov	r0, #0
	strb	r0, [r1, #1]
	bx	lr

/* ---- f_01E784 @ 0x01E784 (16 B) ---- */
	.section .t01E784,"ax",%progbits
	.global _f01E784
_f01E784:
	ldr	r1, [pc, #80]	@ 0x1e7dc
	mov	r0, #0
	strb	r0, [r1, #2]
	bx	lr

/* ---- f_01E794 @ 0x01E794 (76 B) ---- */
	.section .t01E794,"ax",%progbits
	.global _f01E794
_f01E794:
	ldr	r1, [pc, #64]	@ 0x1e7dc
	mov	r0, #0
	strb	r0, [r1, #3]
	bx	lr
	andscs	r5, r6, ip, lsr #25
	ldc2l	4, cr0, [lr], #240	@ 0xf0
	/* 1E7AC: @ <UNDEFINED> instruction: 0x20165bd0 */
	.word 0x20165BD0
	andscs	r5, r6, r4, ror #23
	/* 1E7B4: @ <UNDEFINED> instruction: 0x20165bf8 */
	.word 0x20165BF8
	andscs	r5, r6, ip, lsl #24
	andscs	r5, r6, r0, lsr #24
	andscs	r5, r6, r4, lsr ip
	andscs	r5, r6, r8, asr #24
	andscs	r5, r6, ip, asr ip
	andscs	r5, r6, r0, ror ip
	andscs	r5, r6, r4, lsl #25
	/* 1E7D4: mulscs	r6, r8, ip */
	.word 0x20165C98
	addcs	r0, r0, ip, lsr #7
	/* 1E7DC: @ <UNDEFINED> instruction: 0x208003b1 */
	.word 0x208003B1

/* ---- f_01E7E0 @ 0x01E7E0 (16 B) ---- */
	.section .t01E7E0,"ax",%progbits
	.global _f01E7E0
_f01E7E0:
	ldr	r1, [pc, #-12]	@ 0x1e7dc
	mov	r0, #0
	strb	r0, [r1, #4]
	bx	lr

/* ---- f_01E7F0 @ 0x01E7F0 (80 B) ---- */
	.section .t01E7F0,"ax",%progbits
	.global _f01E7F0
_f01E7F0:
	push	{r4, lr}
	mov	r3, #64	@ 0x40
	ldr	r4, [pc, #2308]	@ 0x1f104
	mov	r2, #6
	mov	r1, #1
	mov	r0, r4
	bl _a056038
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldr	r0, [pc, #2272]	@ 0x1f108
	ldr	r1, [r0]
	add	r1, r1, #1
	str	r1, [r0]
	mov	r0, #1
	ldr	r1, [pc, #-100]	@ 0x1e7d8
	strb	r0, [r1]
	pop	{r4, pc}

/* ---- f_01E840 @ 0x01E840 (80 B) ---- */
	.section .t01E840,"ax",%progbits
	.global _f01E840
_f01E840:
	push	{r4, lr}
	mov	r3, #64	@ 0x40
	ldr	r4, [pc, #2236]	@ 0x1f10c
	mov	r2, #6
	mov	r1, #1
	mov	r0, r4
	bl _a056038
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	mov	r0, r4
	bl _a056038
	ldr	r0, [pc, #2192]	@ 0x1f108
	ldr	r1, [r0, #4]
	add	r1, r1, #1
	str	r1, [r0, #4]
	mov	r0, #1
	ldr	r1, [pc, #-180]	@ 0x1e7d8
	strb	r0, [r1, #1]
	pop	{r4, pc}

/* ---- f_01E890 @ 0x01E890 (8 B) ---- */
	.section .t01E890,"ax",%progbits
	.global _f01E890
_f01E890:
	ldr	r0, [pc, #2168]	@ 0x1f110
	mov	r3, #128	@ 0x80

/* ---- f_01E898 @ 0x01E898 (32 B) ---- */
	.section .t01E898,"ax",%progbits
	.global _f01E898
_f01E898:
	push	{r4, lr}
	mov	r2, #7
	mov	r1, #0
	bl _a056038
	ldr	r1, [pc, #-216]	@ 0x1e7d8
	mov	r0, #1
	strb	r0, [r1, #2]
	pop	{r4, pc}

/* ---- f_01E8B8 @ 0x01E8B8 (8 B) ---- */
	.section .t01E8B8,"ax",%progbits
	.global _f01E8B8
_f01E8B8:
	ldr	r0, [pc, #2132]	@ 0x1f114
	mov	r3, #128	@ 0x80

/* ---- f_01E8C0 @ 0x01E8C0 (32 B) ---- */
	.section .t01E8C0,"ax",%progbits
	.global _f01E8C0
_f01E8C0:
	push	{r4, lr}
	mov	r2, #7
	mov	r1, #0
	bl _a056038
	ldr	r1, [pc, #-256]	@ 0x1e7d8
	mov	r0, #1
	strb	r0, [r1, #3]
	pop	{r4, pc}

/* ---- f_01E8E0 @ 0x01E8E0 (8 B) ---- */
	.section .t01E8E0,"ax",%progbits
	.global _f01E8E0
_f01E8E0:
	ldr	r0, [pc, #2096]	@ 0x1f118
	mov	r3, #128	@ 0x80

/* ---- f_01E8E8 @ 0x01E8E8 (32 B) ---- */
	.section .t01E8E8,"ax",%progbits
	.global _f01E8E8
_f01E8E8:
	push	{r4, lr}
	mov	r2, #7
	mov	r1, #0
	bl _a056038
	ldr	r1, [pc, #-296]	@ 0x1e7d8
	mov	r0, #1
	strb	r0, [r1, #4]
	pop	{r4, pc}

/* ---- f_01E908 @ 0x01E908 (8 B) ---- */
	.section .t01E908,"ax",%progbits
	.global _f01E908
_f01E908:
	ldr	r0, [pc, #2060]	@ 0x1f11c
	mov	r3, #32

/* ---- f_01E910 @ 0x01E910 (32 B) ---- */
	.section .t01E910,"ax",%progbits
	.global _f01E910
_f01E910:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #0
	bl _a056038
	ldr	r1, [pc, #-332]	@ 0x1e7dc
	mov	r0, #1
	strb	r0, [r1]
	pop	{r4, pc}

/* ---- f_01E930 @ 0x01E930 (8 B) ---- */
	.section .t01E930,"ax",%progbits
	.global _f01E930
_f01E930:
	ldr	r0, [pc, #2024]	@ 0x1f120
	mov	r3, #32

/* ---- f_01E938 @ 0x01E938 (32 B) ---- */
	.section .t01E938,"ax",%progbits
	.global _f01E938
_f01E938:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #0
	bl _a056038
	ldr	r1, [pc, #-372]	@ 0x1e7dc
	mov	r0, #1
	strb	r0, [r1, #1]
	pop	{r4, pc}

/* ---- f_01E958 @ 0x01E958 (8 B) ---- */
	.section .t01E958,"ax",%progbits
	.global _f01E958
_f01E958:
	ldr	r0, [pc, #1968]	@ 0x1f110
	mov	r3, #32

/* ---- f_01E960 @ 0x01E960 (32 B) ---- */
	.section .t01E960,"ax",%progbits
	.global _f01E960
_f01E960:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #0
	bl _a056038
	ldr	r1, [pc, #-412]	@ 0x1e7dc
	mov	r0, #1
	strb	r0, [r1, #2]
	pop	{r4, pc}

/* ---- f_01E980 @ 0x01E980 (8 B) ---- */
	.section .t01E980,"ax",%progbits
	.global _f01E980
_f01E980:
	ldr	r0, [pc, #1932]	@ 0x1f114
	mov	r3, #32

/* ---- f_01E988 @ 0x01E988 (32 B) ---- */
	.section .t01E988,"ax",%progbits
	.global _f01E988
_f01E988:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #0
	bl _a056038
	ldr	r1, [pc, #-452]	@ 0x1e7dc
	mov	r0, #1
	strb	r0, [r1, #3]
	pop	{r4, pc}

/* ---- f_01E9A8 @ 0x01E9A8 (8 B) ---- */
	.section .t01E9A8,"ax",%progbits
	.global _f01E9A8
_f01E9A8:
	ldr	r0, [pc, #1896]	@ 0x1f118
	mov	r3, #32

/* ---- f_01E9B0 @ 0x01E9B0 (32 B) ---- */
	.section .t01E9B0,"ax",%progbits
	.global _f01E9B0
_f01E9B0:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #0
	bl _a056038
	ldr	r1, [pc, #-492]	@ 0x1e7dc
	mov	r0, #1
	strb	r0, [r1, #4]
	pop	{r4, pc}

/* ---- f_01E9D0 @ 0x01E9D0 (8 B) ---- */
	.section .t01E9D0,"ax",%progbits
	.global _f01E9D0
_f01E9D0:
	ldr	r0, [pc, #1860]	@ 0x1f11c
	mov	r3, #32

/* ---- f_01E9D8 @ 0x01E9D8 (36 B) ---- */
	.section .t01E9D8,"ax",%progbits
	.global _f01E9D8
_f01E9D8:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [pc, #-532]	@ 0x1e7dc
	ldrb	r1, [r0]
	cmp	r1, #0
	beq _a01E9EC
	pop	{r4, pc}

/* ---- f_01E9FC @ 0x01E9FC (328 B) ---- */
	.section .t01E9FC,"ax",%progbits
	.global _f01E9FC
_f01E9FC:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	mov	r4, r0
	ldr	r0, [pc, #1780]	@ 0x1f104
	sub	sp, sp, #4
	mov	r2, #48	@ 0x30
	mov	r1, #4
	bl _a056074
	str	r0, [sp]
	mov	r2, #96	@ 0x60
	ldr	r0, [pc, #1784]	@ 0x1f124
	mov	r1, #5
	bl _a056074
	cmp	r0, #3
	mov	r5, r0
	beq _a01EAF0
	cmp	r5, #2
	mov	r3, #48	@ 0x30
	mov	r2, #4
	beq _a01EB08
	mov	r1, #0
	ldr	r0, [pc, #1708]	@ 0x1f104
	bl _a056038
	ldr	r9, [pc, #1724]	@ 0x1f11c
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	mov	r0, r9
	bl _a056038
	cmp	r4, #0
	beq _a01EAB4
	mvn	r6, #0
	movw	sl, #65535	@ 0xffff
	mov	fp, #255	@ 0xff
	sub	r8, r9, r6, lsl #2
	bl _a01E9D0
	bl _a01E764
	cmp	r5, #3
	beq _a01EB18
	cmp	r5, #2
	strheq	sl, [r9, #4]
	subeq	r4, r4, #2
	strbne	fp, [r8]
	subne	r4, r4, #1
	cmp	r4, #0
	bne _a01EA88
	ldr	r0, [sp, #8]
	cmp	r0, #1
	ldreq	r4, [pc, #1636]	@ 0x1f128
	ldrne	r0, [pc, #-752]	@ 0x1e7d8
	beq _a01EB24
	ldrb	r1, [r0]
	cmp	r1, #0
	beq _a01EAC8
	ldr	r1, [sp]
	add	sp, sp, #12
	ldr	r0, [pc, #1568]	@ 0x1f104
	mov	r3, #48	@ 0x30
	mov	r2, #4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a056038
	ldr	r0, [pc, #1548]	@ 0x1f104
	mov	r3, #48	@ 0x30
	mov	r2, #4
	mov	r1, #2
	bl _a056038
	b _a01EA58
	ldr	r0, [pc, #1524]	@ 0x1f104
	mov	r1, #1
	bl _a056038
	b _a01EA58
	str	r6, [r8]
	sub	r4, r4, #4
	b _a01EAAC
	mov	r2, #63	@ 0x3f
	mov	r1, #0
	mov	r0, r4
	bl _a056084
	cmp	r0, r7
	bcc _a01EB24
	bl _a01E7F0
	b _a01EAD4

/* ---- f_01EB44 @ 0x01EB44 (8 B) ---- */
	.section .t01EB44,"ax",%progbits
	.global _f01EB44
_f01EB44:
	ldr	r0, [pc, #1492]	@ 0x1f120
	mov	r3, #32

/* ---- f_01EB4C @ 0x01EB4C (36 B) ---- */
	.section .t01EB4C,"ax",%progbits
	.global _f01EB4C
_f01EB4C:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [pc, #-904]	@ 0x1e7dc
	ldrb	r1, [r0, #1]
	cmp	r1, #0
	beq _a01EB60
	pop	{r4, pc}

/* ---- f_01EB70 @ 0x01EB70 (320 B) ---- */
	.section .t01EB70,"ax",%progbits
	.global _f01EB70
_f01EB70:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	mov	r4, r0
	ldr	r0, [pc, #1416]	@ 0x1f10c
	mov	fp, r1
	mov	r2, #48	@ 0x30
	mov	r1, #4
	bl _a056074
	str	r0, [sp]
	mov	r2, #96	@ 0x60
	ldr	r0, [pc, #1420]	@ 0x1f12c
	mov	r1, #5
	bl _a056074
	cmp	r0, #3
	mov	r5, r0
	beq _a01EC5C
	cmp	r5, #2
	mov	r3, #48	@ 0x30
	mov	r2, #4
	beq _a01EC74
	mov	r1, #0
	ldr	r0, [pc, #1344]	@ 0x1f10c
	bl _a056038
	ldr	r8, [pc, #1356]	@ 0x1f120
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	mov	r0, r8
	bl _a056038
	cmp	r4, #0
	beq _a01EC24
	mvn	r6, #0
	movw	r9, #65535	@ 0xffff
	mov	sl, #255	@ 0xff
	bl _a01EB44
	bl _a01E774
	cmp	r5, #3
	beq _a01EC84
	cmp	r5, #2
	strheq	r9, [r8, #4]
	subeq	r4, r4, #2
	strbne	sl, [r8, #4]
	subne	r4, r4, #1
	cmp	r4, #0
	bne _a01EBF8
	cmp	fp, #1
	ldreq	r4, [pc, #1280]	@ 0x1f130
	ldrne	r0, [pc, #-1116]	@ 0x1e7d8
	beq _a01EC90
	ldrb	r1, [r0, #1]
	cmp	r1, #0
	beq _a01EC34
	ldr	r1, [sp]
	add	sp, sp, #4
	ldr	r0, [pc, #1212]	@ 0x1f10c
	mov	r3, #48	@ 0x30
	mov	r2, #4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a056038
	ldr	r0, [pc, #1192]	@ 0x1f10c
	mov	r3, #48	@ 0x30
	mov	r2, #4
	mov	r1, #2
	bl _a056038
	b _a01EBCC
	ldr	r0, [pc, #1168]	@ 0x1f10c
	mov	r1, #1
	bl _a056038
	b _a01EBCC
	str	r6, [r8, #4]
	sub	r4, r4, #4
	b _a01EC1C
	mov	r2, #63	@ 0x3f
	mov	r1, #0
	mov	r0, r4
	bl _a056084
	cmp	r0, r7
	bcc _a01EC90
	bl _a01E840
	b _a01EC40

/* ---- f_01ECB0 @ 0x01ECB0 (8 B) ---- */
	.section .t01ECB0,"ax",%progbits
	.global _f01ECB0
_f01ECB0:
	ldr	r0, [pc, #1112]	@ 0x1f110
	mov	r3, #32

/* ---- f_01ECB8 @ 0x01ECB8 (36 B) ---- */
	.section .t01ECB8,"ax",%progbits
	.global _f01ECB8
_f01ECB8:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [pc, #-1268]	@ 0x1e7dc
	ldrb	r1, [r0, #2]
	cmp	r1, #0
	beq _a01ECCC
	pop	{r4, pc}

/* ---- f_01ECDC @ 0x01ECDC (328 B) ---- */
	.section .t01ECDC,"ax",%progbits
	.global _f01ECDC
_f01ECDC:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	mov	r4, r0
	ldr	r0, [pc, #1092]	@ 0x1f134
	sub	sp, sp, #4
	mov	r2, #48	@ 0x30
	mov	r1, #4
	bl _a056074
	str	r0, [sp]
	mov	r2, #96	@ 0x60
	ldr	r0, [pc, #1068]	@ 0x1f138
	mov	r1, #5
	bl _a056074
	cmp	r0, #3
	mov	r5, r0
	beq _a01EDD0
	cmp	r5, #2
	mov	r3, #48	@ 0x30
	mov	r2, #4
	beq _a01EDE8
	mov	r1, #0
	ldr	r0, [pc, #1020]	@ 0x1f134
	bl _a056038
	ldr	r9, [pc, #976]	@ 0x1f110
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	mov	r0, r9
	bl _a056038
	cmp	r4, #0
	beq _a01ED94
	mvn	r6, #0
	movw	sl, #65535	@ 0xffff
	mov	fp, #255	@ 0xff
	sub	r8, r9, r6, lsl #2
	bl _a01ECB0
	bl _a01E784
	cmp	r5, #3
	beq _a01EDF8
	cmp	r5, #2
	strheq	sl, [r9, #4]
	subeq	r4, r4, #2
	strbne	fp, [r8]
	subne	r4, r4, #1
	cmp	r4, #0
	bne _a01ED68
	ldr	r0, [sp, #8]
	cmp	r0, #1
	ldreq	r4, [pc, #920]	@ 0x1f13c
	ldrne	r0, [pc, #-1488]	@ 0x1e7d8
	beq _a01EE04
	ldrb	r1, [r0, #2]
	cmp	r1, #0
	beq _a01EDA8
	ldr	r1, [sp]
	add	sp, sp, #12
	ldr	r0, [pc, #880]	@ 0x1f134
	mov	r3, #48	@ 0x30
	mov	r2, #4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a056038
	ldr	r0, [pc, #860]	@ 0x1f134
	mov	r3, #48	@ 0x30
	mov	r2, #4
	mov	r1, #2
	bl _a056038
	b _a01ED38
	ldr	r0, [pc, #836]	@ 0x1f134
	mov	r1, #1
	bl _a056038
	b _a01ED38
	str	r6, [r8]
	sub	r4, r4, #4
	b _a01ED8C
	mov	r2, #63	@ 0x3f
	mov	r1, #0
	mov	r0, r4
	bl _a056084
	cmp	r0, r7
	bcc _a01EE04
	bl _a01E890
	b _a01EDB4

/* ---- f_01EE24 @ 0x01EE24 (8 B) ---- */
	.section .t01EE24,"ax",%progbits
	.global _f01EE24
_f01EE24:
	ldr	r0, [pc, #744]	@ 0x1f114
	mov	r3, #32

/* ---- f_01EE2C @ 0x01EE2C (36 B) ---- */
	.section .t01EE2C,"ax",%progbits
	.global _f01EE2C
_f01EE2C:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [pc, #-1640]	@ 0x1e7dc
	ldrb	r1, [r0, #3]
	cmp	r1, #0
	beq _a01EE40
	pop	{r4, pc}

/* ---- f_01EE50 @ 0x01EE50 (320 B) ---- */
	.section .t01EE50,"ax",%progbits
	.global _f01EE50
_f01EE50:
	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	mov	r4, r0
	ldr	r0, [pc, #732]	@ 0x1f140
	mov	fp, r1
	mov	r2, #48	@ 0x30
	mov	r1, #4
	bl _a056074
	str	r0, [sp]
	mov	r2, #96	@ 0x60
	ldr	r0, [pc, #708]	@ 0x1f144
	mov	r1, #5
	bl _a056074
	cmp	r0, #3
	mov	r5, r0
	beq _a01EF3C
	cmp	r5, #2
	mov	r3, #48	@ 0x30
	mov	r2, #4
	beq _a01EF54
	mov	r1, #0
	ldr	r0, [pc, #660]	@ 0x1f140
	bl _a056038
	ldr	r8, [pc, #608]	@ 0x1f114
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	mov	r0, r8
	bl _a056038
	cmp	r4, #0
	beq _a01EF04
	mvn	r6, #0
	movw	r9, #65535	@ 0xffff
	mov	sl, #255	@ 0xff
	bl _a01EE24
	bl _a01E794
	cmp	r5, #3
	beq _a01EF64
	cmp	r5, #2
	strheq	r9, [r8, #4]
	subeq	r4, r4, #2
	strbne	sl, [r8, #4]
	subne	r4, r4, #1
	cmp	r4, #0
	bne _a01EED8
	cmp	fp, #1
	ldreq	r4, [pc, #568]	@ 0x1f148
	ldrne	r0, [pc, #-1852]	@ 0x1e7d8
	beq _a01EF70
	ldrb	r1, [r0, #3]
	cmp	r1, #0
	beq _a01EF14
	ldr	r1, [sp]
	add	sp, sp, #4
	ldr	r0, [pc, #528]	@ 0x1f140
	mov	r3, #48	@ 0x30
	mov	r2, #4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a056038
	ldr	r0, [pc, #508]	@ 0x1f140
	mov	r3, #48	@ 0x30
	mov	r2, #4
	mov	r1, #2
	bl _a056038
	b _a01EEAC
	ldr	r0, [pc, #484]	@ 0x1f140
	mov	r1, #1
	bl _a056038
	b _a01EEAC
	str	r6, [r8, #4]
	sub	r4, r4, #4
	b _a01EEFC
	mov	r2, #63	@ 0x3f
	mov	r1, #0
	mov	r0, r4
	bl _a056084
	cmp	r0, r7
	bcc _a01EF70
	bl _a01E8B8
	b _a01EF20

/* ---- f_01EF90 @ 0x01EF90 (8 B) ---- */
	.section .t01EF90,"ax",%progbits
	.global _f01EF90
_f01EF90:
	ldr	r0, [pc, #384]	@ 0x1f118
	mov	r3, #32

/* ---- f_01EF98 @ 0x01EF98 (36 B) ---- */
	.section .t01EF98,"ax",%progbits
	.global _f01EF98
_f01EF98:
	push	{r4, lr}
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [pc, #-2004]	@ 0x1e7dc
	ldrb	r1, [r0, #4]
	cmp	r1, #0
	beq _a01EFAC
	pop	{r4, pc}

/* ---- f_01EFBC @ 0x01EFBC (412 B) ---- */
	.section .t01EFBC,"ax",%progbits
	.global _f01EFBC
_f01EFBC:
	push	{r0, r1, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r7, r0
	mov	r4, r0
	ldr	r0, [pc, #380]	@ 0x1f14c
	sub	sp, sp, #4
	mov	r2, #48	@ 0x30
	mov	r1, #4
	bl _a056074
	str	r0, [sp]
	mov	r2, #96	@ 0x60
	ldr	r0, [pc, #356]	@ 0x1f150
	mov	r1, #5
	bl _a056074
	cmp	r0, #3
	mov	r5, r0
	beq _a01F0B0
	cmp	r5, #2
	mov	r3, #48	@ 0x30
	mov	r2, #4
	beq _a01F0C8
	mov	r1, #0
	ldr	r0, [pc, #308]	@ 0x1f14c
	bl _a056038
	ldr	r9, [pc, #248]	@ 0x1f118
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	mov	r0, r9
	bl _a056038
	cmp	r4, #0
	beq _a01F074
	mvn	r6, #0
	movw	sl, #65535	@ 0xffff
	mov	fp, #255	@ 0xff
	sub	r8, r9, r6, lsl #2
	bl _a01EF90
	bl _a01E7E0
	cmp	r5, #3
	beq _a01F0D8
	cmp	r5, #2
	strheq	sl, [r9, #4]
	subeq	r4, r4, #2
	strbne	fp, [r8]
	subne	r4, r4, #1
	cmp	r4, #0
	bne _a01F048
	ldr	r0, [sp, #8]
	cmp	r0, #1
	ldreq	r4, [pc, #208]	@ 0x1f154
	ldrne	r0, [pc, #-2224]	@ 0x1e7d8
	beq _a01F0E4
	ldrb	r1, [r0, #4]
	cmp	r1, #0
	beq _a01F088
	ldr	r1, [sp]
	add	sp, sp, #12
	ldr	r0, [pc, #168]	@ 0x1f14c
	mov	r3, #48	@ 0x30
	mov	r2, #4
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
	b _a056038
	ldr	r0, [pc, #148]	@ 0x1f14c
	mov	r3, #48	@ 0x30
	mov	r2, #4
	mov	r1, #2
	bl _a056038
	b _a01F018
	ldr	r0, [pc, #124]	@ 0x1f14c
	mov	r1, #1
	bl _a056038
	b _a01F018
	str	r6, [r8]
	sub	r4, r4, #4
	b _a01F06C
	mov	r2, #63	@ 0x3f
	mov	r1, #0
	mov	r0, r4
	bl _a056084
	cmp	r0, r7
	bcc _a01F0E4
	bl _a01E8E0
	b _a01F094
	stmda	r0, {r5, fp, lr, pc}
	addscs	r8, r4, r0, ror #28
	stmda	r0, {r5, ip, lr, pc}
	stmda	r0, {fp, ip, lr, pc}
	stmda	r0, {sp, lr, pc}
	stmda	r0, {fp, sp, lr, pc}
	stmda	r0, {fp, lr, pc}
	stmda	r0, {ip, lr, pc}
	stmda	r0, {r0, r1, r3, fp, lr, pc}
	stmda	r0, {r1, r5, fp, lr, pc}
	stmda	r0, {r0, r1, r3, ip, lr, pc}
	stmda	r0, {r1, r5, ip, lr, pc}
	stmda	r0, {r5, fp, ip, lr, pc}
	stmda	r0, {r0, r1, r3, fp, ip, lr, pc}
	stmda	r0, {r1, r5, fp, ip, lr, pc}
	stmda	r0, {r5, sp, lr, pc}
	stmda	r0, {r0, r1, r3, sp, lr, pc}
	stmda	r0, {r1, r5, sp, lr, pc}
	stmda	r0, {r5, fp, sp, lr, pc}
	stmda	r0, {r0, r1, r3, fp, sp, lr, pc}
	stmda	r0, {r1, r5, fp, sp, lr, pc}

/* ---- f_01F158 @ 0x01F158 (36 B) ---- */
	.section .t01F158,"ax",%progbits
	.global _f01F158
_f01F158:
	push	{r4, lr}
	ldr	r4, [pc, #1368]	@ 0x1f6bc
	mov	r2, #64	@ 0x40
	mov	r1, #6
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a01F160
	pop	{r4, pc}

/* ---- f_01F17C @ 0x01F17C (36 B) ---- */
	.section .t01F17C,"ax",%progbits
	.global _f01F17C
_f01F17C:
	push	{r4, lr}
	ldr	r4, [pc, #1336]	@ 0x1f6c0
	mov	r2, #64	@ 0x40
	mov	r1, #6
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a01F184
	pop	{r4, pc}

/* ---- f_01F1A0 @ 0x01F1A0 (36 B) ---- */
	.section .t01F1A0,"ax",%progbits
	.global _f01F1A0
_f01F1A0:
	push	{r4, lr}
	ldr	r4, [pc, #1304]	@ 0x1f6c4
	mov	r2, #64	@ 0x40
	mov	r1, #6
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a01F1A8
	pop	{r4, pc}

/* ---- f_01F1C4 @ 0x01F1C4 (36 B) ---- */
	.section .t01F1C4,"ax",%progbits
	.global _f01F1C4
_f01F1C4:
	push	{r4, lr}
	ldr	r4, [pc, #1272]	@ 0x1f6c8
	mov	r2, #64	@ 0x40
	mov	r1, #6
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a01F1CC
	pop	{r4, pc}

/* ---- f_01F1E8 @ 0x01F1E8 (36 B) ---- */
	.section .t01F1E8,"ax",%progbits
	.global _f01F1E8
_f01F1E8:
	push	{r4, lr}
	ldr	r4, [pc, #1240]	@ 0x1f6cc
	mov	r2, #64	@ 0x40
	mov	r1, #6
	mov	r0, r4
	bl _a056074
	cmp	r0, #0
	beq _a01F1F0
	pop	{r4, pc}

/* ---- f_01F20C @ 0x01F20C (40 B) ---- */
	.section .t01F20C,"ax",%progbits
	.global _f01F20C
_f01F20C:
	sub	sp, sp, #4
	mov	r0, #10
	str	r0, [sp]
	cmp	r0, #0
	sub	r1, r0, #1
	movgt	r0, r1
	str	r1, [sp]
	bgt _a01F218
	add	sp, sp, #4
	bx	lr

/* ---- f_01F234 @ 0x01F234 (40 B) ---- */
	.section .t01F234,"ax",%progbits
	.global _f01F234
_f01F234:
	sub	sp, sp, #4
	mov	r0, #10
	str	r0, [sp]
	cmp	r0, #0
	sub	r1, r0, #1
	movgt	r0, r1
	str	r1, [sp]
	bgt _a01F240
	add	sp, sp, #4
	bx	lr

/* ---- f_01F25C @ 0x01F25C (40 B) ---- */
	.section .t01F25C,"ax",%progbits
	.global _f01F25C
_f01F25C:
	sub	sp, sp, #4
	mov	r0, #10
	str	r0, [sp]
	cmp	r0, #0
	sub	r1, r0, #1
	movgt	r0, r1
	str	r1, [sp]
	bgt _a01F268
	add	sp, sp, #4
	bx	lr

/* ---- f_01F284 @ 0x01F284 (40 B) ---- */
	.section .t01F284,"ax",%progbits
	.global _f01F284
_f01F284:
	sub	sp, sp, #4
	mov	r0, #10
	str	r0, [sp]
	cmp	r0, #0
	sub	r1, r0, #1
	movgt	r0, r1
	str	r1, [sp]
	bgt _a01F290
	add	sp, sp, #4
	bx	lr

/* ---- f_01F2AC @ 0x01F2AC (124 B) ---- */
	.section .t01F2AC,"ax",%progbits
	.global _f01F2AC
_f01F2AC:
	sub	sp, sp, #4
	mov	r0, #10
	str	r0, [sp]
	cmp	r0, #0
	sub	r1, r0, #1
	movgt	r0, r1
	str	r1, [sp]
	bgt _a01F2B8
	add	sp, sp, #4
	bx	lr
	mov	r0, #0
	b _a01FEA0
	mov	r0, #0
	b _a01FE44
	mov	r0, #1
	b _a01FEA0
	mov	r0, #1
	b _a01FE44
	mov	r0, #2
	b _a01FEA0
	mov	r0, #2
	b _a01FE44
	mov	r0, #3
	b _a01FEA0
	mov	r0, #3
	b _a01FE44
	b _a0327E8
	mov	r0, #4
	b _a01FEA0
	mov	r0, #4
	b _a01FE44

/* ---- f_01F328 @ 0x01F328 (676 B) ---- */
	.section .t01F328,"ax",%progbits
	.global _f01F328
_f01F328:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	add	r1, r0, r0, lsl #1
	mov	r5, r3
	add	r0, r1, r0, lsl #3
	ldr	r1, [pc, #-2976]	@ 0x1e7a4
	mov	r6, r2
	mov	r3, #64	@ 0x40
	mov	r2, #6
	add	r4, r1, r0, lsl #2
	mov	r1, #0
	ldr	r0, [r4]
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r3, #32
	mov	r2, #5
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r3, #16
	mov	r2, #4
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r3, #1
	mov	r2, #0
	mov	r1, r5
	bl _a056038
	ldr	r0, [r4, #8]
	mov	r3, #255	@ 0xff
	mov	r2, #0
	mov	r1, r7
	bl _a056038
	ldr	r0, [r4, #12]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #12]
	mov	r3, #96	@ 0x60
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #16]
	mov	r3, #7
	mov	r2, #0
	mov	r1, r3
	bl _a056038
	ldr	r0, [r4, #20]
	mov	r2, #0
	mov	r3, #7
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #24]
	mov	r2, #0
	mov	r3, #7
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #28]
	mov	r2, #0
	mov	r3, #3
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #32]
	mov	r3, #32768	@ 0x8000
	mov	r2, #15
	mov	r1, #1
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #16384	@ 0x4000
	mov	r2, #14
	mov	r1, #1
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #8192	@ 0x2000
	mov	r2, #13
	mov	r1, #1
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #4096	@ 0x1000
	mov	r2, #12
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #3840	@ 0xf00
	mov	r2, #8
	mov	r1, #7
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #12
	mov	r2, #2
	mov	r1, r6
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #2
	mov	r2, #1
	mov	r1, #0
	bl _a05604C
	ldr	r0, [r4, #32]
	mov	r3, #1
	mov	r2, #0
	mov	r1, r3
	bl _a05604C
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #48	@ 0x30
	mov	r2, #4
	mov	r1, #3
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r2, #0
	mov	r3, #7
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #36]	@ 0x24
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4, #40]	@ 0x28
	mov	r2, #0
	mov	r3, #1
	mov	r1, r2
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #8
	mov	r2, #3
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #4
	pop	{r4, r5, r6, r7, r8, lr}
	mov	r2, #2
	mov	r1, #0
	b _a056038

/* ---- f_01F5CC @ 0x01F5CC (120 B) ---- */
	.section .t01F5CC,"ax",%progbits
	.global _f01F5CC
_f01F5CC:
	push	{r3, r4, r5, lr}
	mov	r4, #0
	ldr	r5, [pc, #-3636]	@ 0x1e7a8
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, r4
	mov	r0, r5
	bl _a056038
	ldrb	r0, [r5]
	strb	r0, [sp]
	mov	r0, #0
	/* 1F5F8: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r1, [pc, #-3672]	@ 0x1e7ac
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a01F624
	mov	r0, #0
	ldr	r1, [pc, #-3692]	@ 0x1e7b0
	bl _a04E228
	cmp	r0, #0
	bgt _a01F62C
	mov	r0, #255	@ 0xff
	pop	{r3, r4, r5, pc}
	mov	r0, #272	@ 0x110
	bl _a016354
	movw	r0, #271	@ 0x10f
	bl _a016354
	mov	r0, r4
	pop	{r3, r4, r5, pc}

/* ---- f_01F644 @ 0x01F644 (140 B) ---- */
	.section .t01F644,"ax",%progbits
	.global _f01F644
_f01F644:
	push	{r3, r4, r5, lr}
	mov	r4, #0
	ldr	r5, [pc, #-3756]	@ 0x1e7a8
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, r4
	mov	r0, r5
	bl _a056038
	ldrb	r0, [r5]
	strb	r0, [sp]
	mov	r0, #1
	/* 1F670: nop			@ (mov r0, r0) */
	.word 0xE1A00000
	ldr	r1, [pc, #-3784]	@ 0x1e7b4
	mov	r0, #0
	bl _a04E228
	cmp	r0, #0
	ble _a01F69C
	mov	r0, #0
	ldr	r1, [pc, #-3804]	@ 0x1e7b8
	bl _a04E228
	cmp	r0, #0
	bgt _a01F6A4
	mov	r0, #255	@ 0xff
	pop	{r3, r4, r5, pc}
	movw	r0, #275	@ 0x113
	bl _a016354
	movw	r0, #274	@ 0x112
	bl _a016354
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	stmda	r0, {r0, r1, fp, lr, pc}
	stmda	r0, {r0, r1, ip, lr, pc}
	stmda	r0, {r0, r1, fp, ip, lr, pc}
	stmda	r0, {r0, r1, sp, lr, pc}
	stmda	r0, {r0, r1, fp, sp, lr, pc}

/* ---- f_01F6D0 @ 0x01F6D0 (12 B) ---- */
	.section .t01F6D0,"ax",%progbits
	.global _f01F6D0
_f01F6D0:
	cmp	r0, #5
	mvncs	r0, #0
	bxcs	lr

/* ---- f_01F6DC @ 0x01F6DC (80 B) ---- */
	.section .t01F6DC,"ax",%progbits
	.global _f01F6DC
_f01F6DC:
	push	{r4, lr}
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01F724
	andscs	pc, r1, r0, lsl #14
	andscs	pc, r1, r8, lsl #14
	andscs	pc, r1, r0, lsl r7	@ <UNPREDICTABLE>
	andscs	pc, r1, r8, lsl r7	@ <UNPREDICTABLE>
	andscs	pc, r1, r0, lsr #14
	bl _a01E48C
	b _a01F724
	bl _a01E508
	b _a01F724
	bl _a01E584
	b _a01F724
	bl _a01E600
	b _a01F724
	bl _a01E698
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_01F72C @ 0x01F72C (16 B) ---- */
	.section .t01F72C,"ax",%progbits
	.global _f01F72C
_f01F72C:
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	b _a056038

/* ---- f_01F73C @ 0x01F73C (12 B) ---- */
	.section .t01F73C,"ax",%progbits
	.global _f01F73C
_f01F73C:
	cmp	r0, #5
	mvncs	r0, #0
	bxcs	lr

/* ---- f_01F748 @ 0x01F748 (88 B) ---- */
	.section .t01F748,"ax",%progbits
	.global _f01F748
_f01F748:
	push	{r4, lr}
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01F798
	andscs	pc, r1, ip, ror #14
	andscs	pc, r1, r4, ror r7	@ <UNPREDICTABLE>
	andscs	pc, r1, ip, ror r7	@ <UNPREDICTABLE>
	andscs	pc, r1, r4, lsl #15
	/* 1F768: mulscs	r1, r0, r7 */
	.word 0x2011F790
	ldr	r0, [pc, #2020]	@ 0x1ff58
	b _a01F788
	ldr	r0, [pc, #2016]	@ 0x1ff5c
	b _a01F788
	ldr	r0, [pc, #2012]	@ 0x1ff60
	b _a01F788
	ldr	r0, [pc, #2008]	@ 0x1ff64
	bl _a01F72C
	b _a01F798
	ldr	r0, [pc, #2000]	@ 0x1ff68
	bl _a01F72C
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_01F7A0 @ 0x01F7A0 (16 B) ---- */
	.section .t01F7A0,"ax",%progbits
	.global _f01F7A0
_f01F7A0:
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	b _a056038

/* ---- f_01F7B0 @ 0x01F7B0 (12 B) ---- */
	.section .t01F7B0,"ax",%progbits
	.global _f01F7B0
_f01F7B0:
	cmp	r0, #5
	mvncs	r0, #0
	bxcs	lr

/* ---- f_01F7BC @ 0x01F7BC (120 B) ---- */
	.section .t01F7BC,"ax",%progbits
	.global _f01F7BC
_f01F7BC:
	push	{r4, lr}
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01F82C
	andscs	pc, r1, r0, ror #15
	/* 1F7D0: @ <UNDEFINED> instruction: 0x2011f7f0 */
	.word 0x2011F7F0
	andscs	pc, r1, r0, lsl #16
	andscs	pc, r1, r0, lsl r8	@ <UNPREDICTABLE>
	andscs	pc, r1, r0, lsr #16
	ldr	r0, [pc, #1904]	@ 0x1ff58
	bl _a01F7A0
	bl _a01F20C
	b _a01F82C
	ldr	r0, [pc, #1892]	@ 0x1ff5c
	bl _a01F7A0
	bl _a01F234
	b _a01F82C
	ldr	r0, [pc, #1880]	@ 0x1ff60
	bl _a01F7A0
	bl _a01F25C
	b _a01F82C
	ldr	r0, [pc, #1868]	@ 0x1ff64
	bl _a01F7A0
	bl _a01F284
	b _a01F82C
	ldr	r0, [pc, #1856]	@ 0x1ff68
	bl _a01F7A0
	bl _a01F2AC
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_01F834 @ 0x01F834 (72 B) ---- */
	.section .t01F834,"ax",%progbits
	.global _f01F834
_f01F834:
	mov	r1, r0
	ldr	r0, [pc, #1816]	@ 0x1ff58
	cmp	r1, #5
	ldrcc	pc, [pc, r1, lsl #2]
	bx	lr
	andscs	pc, r1, r4, asr #16
	andscs	pc, r1, ip, asr r8	@ <UNPREDICTABLE>
	andscs	pc, r1, r4, ror #16
	andscs	pc, r1, ip, ror #16
	andscs	pc, r1, r4, ror r8	@ <UNPREDICTABLE>
	ldr	r0, [pc, #1784]	@ 0x1ff5c
	bx	lr
	ldr	r0, [pc, #1780]	@ 0x1ff60
	bx	lr
	ldr	r0, [pc, #1776]	@ 0x1ff64
	bx	lr
	ldr	r0, [pc, #1772]	@ 0x1ff68
	bx	lr

/* ---- f_01F87C @ 0x01F87C (604 B) ---- */
	.section .t01F87C,"ax",%progbits
	.global _f01F87C
_f01F87C:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	r9, #0
	sub	sp, sp, #12
	mov	sl, r2
	mov	r4, r1
	mov	r8, r9
	ldr	r0, [sp, #12]
	mov	r7, r9
	str	r9, [sp, #8]
	bl _a01F834
	mov	r5, r0
	ldr	r0, [sp, #24]
	cmp	r0, #255	@ 0xff
	beq _a01F8DC
	mov	r2, #7
	mov	r1, #0
	add	r0, r5, #32
	bl _a056074
	ldr	r1, [sp, #24]
	mov	r3, #7
	str	r0, [sp, #8]
	mov	r2, #0
	add	r0, r5, #32
	bl _a056038
	mov	r2, #96	@ 0x60
	mov	r1, #5
	add	r0, r5, #11
	bl _a056074
	cmp	r0, #3
	mov	fp, r0
	beq _a01F94C
	cmp	fp, #2
	moveq	r8, r4
	moveq	r6, #2
	movne	r7, r4
	movne	r6, #1
	mov	r2, #7
	mov	r1, #0
	add	r0, r5, #32
	bl _a056074
	ldr	r1, [pc, #1608]	@ 0x1ff6c
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, r6
	str	r0, [sp]
	bcc _a01F940
	mov	r1, r6
	bl _a055148
	cmp	r1, #0
	beq _a01F958
	mvn	r0, #0
	str	r0, [sp, #4]
	b _a01FA6C
	mov	r9, r4
	mov	r6, #4
	b _a01F90C
	mov	r0, #0
	cmp	sl, #0
	str	r0, [sp, #4]
	beq _a01FA6C
	mul	r4, sl, r6
	ldr	r0, [sp]
	cmp	r4, r0
	movcs	r4, r0
	ldr	r0, [sp, #12]
	movcc	r1, #1
	movcs	r1, #0
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01F9DC
	andscs	pc, r1, r4, lsr #19
	/* 1F994: @ <UNDEFINED> instruction: 0x2011f9b0 */
	.word 0x2011F9B0
	/* 1F998: @ <UNDEFINED> instruction: 0x2011f9bc */
	.word 0x2011F9BC
	andscs	pc, r1, r8, asr #19
	/* 1F9A0: @ <UNDEFINED> instruction: 0x2011f9d4 */
	.word 0x2011F9D4
	mov	r0, r4
	bl _a01E9FC
	b _a01F9DC
	mov	r0, r4
	bl _a01EB70
	b _a01F9DC
	mov	r0, r4
	bl _a01ECDC
	b _a01F9DC
	mov	r0, r4
	bl _a01EE50
	b _a01F9DC
	mov	r0, r4
	bl _a01EFBC
	cmp	r4, r6
	bcc _a01FA10
	cmp	fp, #3
	beq _a01FA34
	cmp	fp, #2
	ldrheq	r0, [r5, #4]
	strheq	r0, [r8], #2
	ldrbne	r0, [r5, #4]
	strbne	r0, [r7], #1
	sub	r4, r4, r6
	cmp	r4, r6
	sub	sl, sl, #1
	bcs _a01F9E4
	ldr	r0, [sp, #12]
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01FA64
	andscs	pc, r1, r0, asr #20
	andscs	pc, r1, r8, asr #20
	andscs	pc, r1, r0, asr sl	@ <UNPREDICTABLE>
	andscs	pc, r1, r8, asr sl	@ <UNPREDICTABLE>
	andscs	pc, r1, r0, ror #20
	ldr	r0, [r5, #4]
	str	r0, [r9], #4
	b _a01FA00
	bl _a01E714
	b _a01FA64
	bl _a01E724
	b _a01FA64
	bl _a01E734
	b _a01FA64
	bl _a01E744
	b _a01FA64
	bl _a01E754
	cmp	sl, #0
	bne _a01F968
	ldr	r0, [sp, #24]
	cmp	r0, #255	@ 0xff
	beq _a01FA8C
	ldr	r1, [sp, #8]
	mov	r3, #7
	mov	r2, #0
	add	r0, r5, #32
	bl _a056038
	ldr	r0, [sp, #4]
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
	mov	ip, r0
	mov	r0, #0
	push	{r4, r5}
	cmp	ip, #5
	bcs _a01FAB8
	sub	r4, r3, #8
	cmp	r4, #247	@ 0xf7
	bcs _a01FAC4
	mvn	r0, #0
	pop	{r4, r5}
	bx	lr
	cmp	r2, #0
	beq _a01FABC
	mov	r0, ip
	pop	{r4, r5}
	b _a01F87C

/* ---- f_01FAD8 @ 0x01FAD8 (580 B) ---- */
	.section .t01FAD8,"ax",%progbits
	.global _f01FAD8
_f01FAD8:
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
	mov	sl, #0
	sub	sp, sp, #20
	mov	fp, r2
	mov	r5, r1
	mov	r9, sl
	ldr	r0, [sp, #20]
	mov	r8, sl
	str	sl, [sp, #8]
	bl _a01F834
	mov	r4, r0
	ldr	r0, [sp, #32]
	cmp	r0, #255	@ 0xff
	beq _a01FB38
	mov	r2, #48	@ 0x30
	mov	r1, #4
	add	r0, r4, #32
	bl _a056074
	ldr	r1, [sp, #32]
	mov	r3, #48	@ 0x30
	str	r0, [sp, #8]
	mov	r2, #4
	add	r0, r4, #32
	bl _a056038
	mov	r2, #96	@ 0x60
	mov	r1, #5
	add	r0, r4, #11
	bl _a056074
	cmp	r0, #3
	mov	r6, r0
	beq _a01FBA8
	cmp	r6, #2
	moveq	r9, r5
	moveq	r7, #2
	movne	r8, r5
	movne	r7, #1
	mov	r2, #48	@ 0x30
	mov	r1, #4
	add	r0, r4, #32
	bl _a056074
	ldr	r1, [pc, #1008]	@ 0x1ff70
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, r7
	str	r0, [sp, #4]
	bcc _a01FB9C
	mov	r1, r7
	bl _a055148
	cmp	r1, #0
	beq _a01FBB4
	mvn	r0, #0
	str	r0, [sp]
	b _a01FCF0
	mov	sl, r5
	mov	r7, #4
	b _a01FB68
	mov	r0, #0
	cmp	fp, #0
	str	r0, [sp]
	beq _a01FCF0
	ldr	r0, [sp, #20]
	ldr	r5, [sp, #4]
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01FC10
	andscs	pc, r1, ip, ror #23
	/* 1FBDC: @ <UNDEFINED> instruction: 0x2011fbf4 */
	.word 0x2011FBF4
	/* 1FBE0: @ <UNDEFINED> instruction: 0x2011fbfc */
	.word 0x2011FBFC
	andscs	pc, r1, r4, lsl #24
	andscs	pc, r1, ip, lsl #24
	bl _a01E9D0
	b _a01FC10
	bl _a01EB44
	b _a01FC10
	bl _a01ECB0
	b _a01FC10
	bl _a01EE24
	b _a01FC10
	bl _a01EF90
	mul	r0, fp, r7
	cmp	r0, r5
	movcc	r5, r0
	cmp	r5, r7
	bcc _a01FC94
	cmp	r6, #3
	beq _a01FC5C
	cmp	r6, #2
	ldrheq	r0, [r9], #2
	strheq	r0, [r4, #4]
	ldrbne	r0, [r8], #1
	strbne	r0, [r4, #4]
	mov	r2, #128	@ 0x80
	mov	r1, #7
	add	r0, r4, #3
	bl _a056074
	cmp	r0, #1
	beq _a01FC68
	b _a01FC84
	ldr	r0, [sl], #4
	str	r0, [r4, #4]
	b _a01FC40
	cmp	r6, #3
	beq _a01FCB8
	cmp	r6, #2
	ldrheq	r0, [r4, #4]
	strheq	r0, [sp, #12]
	ldrbne	r0, [r4, #4]
	strbne	r0, [sp, #12]
	sub	r5, r5, r7
	cmp	r5, r7
	sub	fp, fp, #1
	bcs _a01FC24
	ldr	r0, [sp, #20]
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01FCE8
	andscs	pc, r1, r4, asr #25
	andscs	pc, r1, ip, asr #25
	/* 1FCAC: @ <UNDEFINED> instruction: 0x2011fcd4 */
	.word 0x2011FCD4
	/* 1FCB0: @ <UNDEFINED> instruction: 0x2011fcdc */
	.word 0x2011FCDC
	andscs	pc, r1, r4, ror #25
	ldr	r0, [r4, #4]
	str	r0, [sp, #12]
	b _a01FC84
	bl _a01E764
	b _a01FCE8
	bl _a01E774
	b _a01FCE8
	bl _a01E784
	b _a01FCE8
	bl _a01E794
	b _a01FCE8
	bl _a01E7E0
	cmp	fp, #0
	bne _a01FBC4
	ldr	r0, [sp, #32]
	cmp	r0, #255	@ 0xff
	beq _a01FD10
	ldr	r1, [sp, #8]
	mov	r3, #48	@ 0x30
	mov	r2, #4
	add	r0, r4, #32
	bl _a056038
	ldr	r0, [sp]
	add	sp, sp, #36	@ 0x24
	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* ---- f_01FD1C @ 0x01FD1C (64 B) ---- */
	.section .t01FD1C,"ax",%progbits
	.global _f01FD1C
_f01FD1C:
	mov	ip, r0
	mov	r0, #0
	push	{r4, r5}
	cmp	ip, #5
	bcs _a01FD3C
	sub	r4, r3, #4
	cmp	r4, #251	@ 0xfb
	bcs _a01FD48
	mvn	r0, #0
	pop	{r4, r5}
	bx	lr
	cmp	r2, #0
	beq _a01FD40
	mov	r0, ip
	pop	{r4, r5}
	b _a01FAD8

/* ---- f_01FD5C @ 0x01FD5C (92 B) ---- */
	.section .t01FD5C,"ax",%progbits
	.global _f01FD5C
_f01FD5C:
	push	{r4, lr}
	mov	r4, r0
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	add	r0, r0, #32
	bl _a056038
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	add	r0, r4, #32
	bl _a056038
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #0
	add	r0, r4, #32
	bl _a056038
	add	r0, r4, #32
	mov	r3, #128	@ 0x80
	pop	{r4, lr}
	mov	r2, #7
	mov	r1, #0
	b _a056038

/* ---- f_01FDB8 @ 0x01FDB8 (12 B) ---- */
	.section .t01FDB8,"ax",%progbits
	.global _f01FDB8
_f01FDB8:
	cmp	r0, #5
	mvncs	r0, #0
	bxcs	lr

/* ---- f_01FDC4 @ 0x01FDC4 (140 B) ---- */
	.section .t01FDC4,"ax",%progbits
	.global _f01FDC4
_f01FDC4:
	push	{r4, lr}
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01FE3C
	andscs	pc, r1, r8, ror #27
	/* 1FDD8: @ <UNDEFINED> instruction: 0x2011fdf8 */
	.word 0x2011FDF8
	andscs	pc, r1, r8, lsl #28
	andscs	pc, r1, r8, lsl lr	@ <UNPREDICTABLE>
	andscs	pc, r1, ip, lsr #28
	bl _a01E714
	bl _a01E764
	ldr	r0, [pc, #352]	@ 0x1ff58
	b _a01FE24
	bl _a01E724
	bl _a01E774
	ldr	r0, [pc, #340]	@ 0x1ff5c
	b _a01FE24
	bl _a01E734
	bl _a01E784
	ldr	r0, [pc, #328]	@ 0x1ff60
	b _a01FE24
	bl _a01E744
	bl _a01E794
	ldr	r0, [pc, #316]	@ 0x1ff64
	bl _a01FD5C
	b _a01FE3C
	bl _a01E754
	bl _a01E7E0
	ldr	r0, [pc, #300]	@ 0x1ff68
	bl _a01FD5C
	mov	r0, #0
	pop	{r4, pc}
	cmp	r0, #5
	mvncs	r0, #0
	bxcs	lr

/* ---- f_01FE50 @ 0x01FE50 (92 B) ---- */
	.section .t01FE50,"ax",%progbits
	.global _f01FE50
_f01FE50:
	push	{r4, lr}
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01FE98
	andscs	pc, r1, r4, ror lr	@ <UNPREDICTABLE>
	andscs	pc, r1, ip, ror lr	@ <UNPREDICTABLE>
	andscs	pc, r1, r4, lsl #29
	andscs	pc, r1, ip, lsl #29
	/* 1FE70: mulscs	r1, r4, lr */
	.word 0x2011FE94
	bl _a01E7F0
	b _a01FE98
	bl _a01E840
	b _a01FE98
	bl _a01E890
	b _a01FE98
	bl _a01E8B8
	b _a01FE98
	bl _a01E8E0
	mov	r0, #0
	pop	{r4, pc}
	cmp	r0, #5
	mvncs	r0, #0
	bxcs	lr

/* ---- f_01FEAC @ 0x01FEAC (80 B) ---- */
	.section .t01FEAC,"ax",%progbits
	.global _f01FEAC
_f01FEAC:
	push	{r4, lr}
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01FEF4
	/* 1FEBC: @ <UNDEFINED> instruction: 0x2011fed0 */
	.word 0x2011FED0
	/* 1FEC0: @ <UNDEFINED> instruction: 0x2011fed8 */
	.word 0x2011FED8
	andscs	pc, r1, r0, ror #29
	andscs	pc, r1, r8, ror #29
	/* 1FECC: @ <UNDEFINED> instruction: 0x2011fef0 */
	.word 0x2011FEF0
	bl _a01E908
	b _a01FEF4
	bl _a01E930
	b _a01FEF4
	bl _a01E958
	b _a01FEF4
	bl _a01E980
	b _a01FEF4
	bl _a01E9A8
	mov	r0, #0
	pop	{r4, pc}

/* ---- f_01FEFC @ 0x01FEFC (12 B) ---- */
	.section .t01FEFC,"ax",%progbits
	.global _f01FEFC
_f01FEFC:
	cmp	r0, #5
	mvncs	r0, #0
	bxcs	lr

/* ---- f_01FF08 @ 0x01FF08 (108 B) ---- */
	.section .t01FF08,"ax",%progbits
	.global _f01FF08
_f01FF08:
	push	{r4, lr}
	cmp	r0, #5
	ldrcc	pc, [pc, r0, lsl #2]
	b _a01FF50
	andscs	pc, r1, ip, lsr #30
	andscs	pc, r1, r4, lsr pc	@ <UNPREDICTABLE>
	andscs	pc, r1, ip, lsr pc	@ <UNPREDICTABLE>
	andscs	pc, r1, r4, asr #30
	andscs	pc, r1, ip, asr #30
	bl _a01F158
	b _a01FF50
	bl _a01F17C
	b _a01FF50
	bl _a01F1A0
	b _a01FF50
	bl _a01F1C4
	b _a01FF50
	bl _a01F1E8
	mov	r0, #0
	pop	{r4, pc}
	stmda	r0, {fp, lr, pc}
	stmda	r0, {ip, lr, pc}
	stmda	r0, {fp, ip, lr, pc}
	stmda	r0, {sp, lr, pc}
	stmda	r0, {fp, sp, lr, pc}
	addcs	r0, r0, r8, asr #7
	/* 1FF70: @ <UNDEFINED> instruction: 0x208003b8 */
	.word 0x208003B8

/* ---- f_01FF74 @ 0x01FF74 (12 B) ---- */
	.section .t01FF74,"ax",%progbits
	.global _f01FF74
_f01FF74:
	cmp	r0, #4
	bxcs	lr
	add	r0, r0, r0, lsl #3

/* ---- f_01FF80 @ 0x01FF80 (276 B) ---- */
	.section .t01FF80,"ax",%progbits
	.global _f01FF80
_f01FF80:
	push	{r4, lr}
	mov	r3, #128	@ 0x80
	ldr	r1, [pc, #2028]	@ 0x2077c
	mov	r2, #7
	add	r4, r1, r0, lsl #2
	mov	r1, #0
	ldr	r0, [r4]
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #4]
	mov	r3, #112	@ 0x70
	mov	r2, #4
	mov	r1, #3
	bl _a056038
	ldr	r0, [r4, #8]
	mov	r3, #31
	mov	r2, #0
	mov	r1, #14
	bl _a056038
	ldr	r0, [r4, #12]
	mov	r3, #31
	mov	r2, #0
	mov	r1, #16
	bl _a056038
	ldr	r0, [r4, #16]
	mov	r3, #3
	mov	r2, #0
	mov	r1, r3
	bl _a056038
	ldr	r0, [r4, #20]
	mov	r3, #16
	mov	r2, #4
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #20]
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #24]
	mov	r3, #32
	mov	r2, #5
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #24]
	mov	r3, #128	@ 0x80
	mov	r2, #7
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4, #24]
	mov	r3, #64	@ 0x40
	mov	r2, #6
	mov	r1, #1
	bl _a056038
	ldr	r0, [r4]
	mov	r3, #64	@ 0x40
	pop	{r4, lr}
	mov	r2, #6
	mov	r1, #0
	b _a056038

