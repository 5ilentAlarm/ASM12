	.cpu cortex-m23
	.arch armv8-m.base
	.fpu softvfp
	.eabi_attribute 20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute 21, 1	@ Tag_ABI_FP_exceptions
	.eabi_attribute 23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute 24, 1	@ Tag_ABI_align8_needed
	.eabi_attribute 25, 1	@ Tag_ABI_align8_preserved
	.eabi_attribute 26, 1	@ Tag_ABI_enum_size
	.eabi_attribute 30, 6	@ Tag_ABI_optimization_goals
	.eabi_attribute 34, 0	@ Tag_CPU_unaligned_access
	.eabi_attribute 18, 4	@ Tag_ABI_PCS_wchar_t
	.file	"main.c"
@ GNU C99 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mthumb -mcpu=cortex-m23 -mfloat-abi=soft -march=armv8-m.base -g -std=c99 -ffunction-sections -fdata-sections
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "main.c"
	.section	.text.init_48M_clock,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	init_48M_clock, %function
init_48M_clock:
.LFB88:
	.loc 1 8 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #8	@,,
	.cfi_def_cfa_offset 16
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ main.c:9:     SUPC_REGS->SUPC_VREGPLL = SUPC_VREGPLL_ENABLE_Msk;
	.loc 1 9 36
	movw	r3, #6144	@ _1,
	movt	r3, 16384	@ _1,
@ main.c:9:     SUPC_REGS->SUPC_VREGPLL = SUPC_VREGPLL_ENABLE_Msk;
	.loc 1 9 51
	movs	r2, #2	@ tmp145,
	str	r2, [r3, #32]	@ tmp145, _1->SUPC_VREGPLL
@ main.c:10:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 10 11
	nop	
.L2:
@ main.c:10:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 10 47 discriminator 1
	movw	r3, #4096	@ _2,
	movt	r3, 16384	@ _2,
	ldr	r2, [r3, #16]	@ _3, _2->OSCCTRL_STATUS
@ main.c:10:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 10 64 discriminator 1
	movs	r3, #128	@ tmp169,
	lsls	r3, r3, #17	@ tmp146, tmp169,
	ands	r3, r2	@ _4, _3
@ main.c:10:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 10 107 discriminator 1
	cmp	r3, #0	@ _4
	beq	.L2		@,
@ main.c:13:     OSCCTRL_REGS->OSCCTRL_DFLLCTRL &= ~OSCCTRL_DFLLCTRL_ONDEMAND_Msk;
	.loc 1 13 39
	movw	r3, #4096	@ _5,
	movt	r3, 16384	@ _5,
	ldrh	r3, [r3, #48]	@ tmp148,
	uxth	r2, r3	@ _6, tmp148
	movw	r3, #4096	@ _7,
	movt	r3, 16384	@ _7,
@ main.c:13:     OSCCTRL_REGS->OSCCTRL_DFLLCTRL &= ~OSCCTRL_DFLLCTRL_ONDEMAND_Msk;
	.loc 1 13 58
	movs	r1, #128	@ tmp150,
	bics	r2, r1	@ tmp149, tmp150
	uxth	r2, r2	@ _8, tmp149
	strh	r2, [r3, #48]	@ tmp151, _7->OSCCTRL_DFLLCTRL
@ main.c:16:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 16 11
	nop	
.L3:
@ main.c:16:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 16 47 discriminator 1
	movw	r3, #4096	@ _9,
	movt	r3, 16384	@ _9,
	ldr	r2, [r3, #16]	@ _10, _9->OSCCTRL_STATUS
@ main.c:16:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 16 64 discriminator 1
	movs	r3, #128	@ tmp168,
	lsls	r3, r3, #17	@ tmp152, tmp168,
	ands	r3, r2	@ _11, _10
@ main.c:16:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 16 107 discriminator 1
	cmp	r3, #0	@ _11
	beq	.L3		@,
@ main.c:18:     uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);
	.loc 1 18 39
	movw	r3, #24608	@ _12,
	movt	r3, 128	@ _12,
	ldr	r3, [r3]	@ _13, *_12
@ main.c:18:     uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);
	.loc 1 18 64
	lsrs	r3, r3, #25	@ _14, _13,
@ main.c:18:     uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);
	.loc 1 18 27
	uxtb	r2, r3	@ _15, _14
@ main.c:18:     uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);
	.loc 1 18 13
	adds	r3, r7, #7	@ tmp153,,
	movs	r1, #63	@ tmp155,
	ands	r2, r1	@ tmp154, tmp155
	strb	r2, [r3]	@ tmp156, calibCoarse
@ main.c:20:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 20 105
	adds	r3, r7, #7	@ tmp157,,
	ldrb	r3, [r3]	@ _16, calibCoarse
@ main.c:20:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 20 140
	lsls	r3, r3, #10	@ _17, _16,
@ main.c:20:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 20 101
	lsls	r3, r3, #16	@ tmp158, _17,
	lsrs	r2, r3, #16	@ _18, tmp158,
@ main.c:20:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 20 39
	movw	r3, #4096	@ _19,
	movt	r3, 16384	@ _19,
@ main.c:20:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 20 162
	movw	r1, #512	@ tmp159,
	orrs	r2, r1	@ _20, tmp159
@ main.c:20:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 20 57
	str	r2, [r3, #52]	@ _20, _19->OSCCTRL_DFLLVAL
@ main.c:21:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 21 11
	nop	
.L4:
@ main.c:21:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 21 47 discriminator 1
	movw	r3, #4096	@ _21,
	movt	r3, 16384	@ _21,
	ldr	r2, [r3, #16]	@ _22, _21->OSCCTRL_STATUS
@ main.c:21:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 21 64 discriminator 1
	movs	r3, #128	@ tmp167,
	lsls	r3, r3, #17	@ tmp160, tmp167,
	ands	r3, r2	@ _23, _22
@ main.c:21:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 21 107 discriminator 1
	cmp	r3, #0	@ _23
	beq	.L4		@,
@ main.c:25:     OSCCTRL_REGS->OSCCTRL_DFLLCTRL = 
	.loc 1 25 39
	movw	r3, #4096	@ _24,
	movt	r3, 16384	@ _24,
@ main.c:25:     OSCCTRL_REGS->OSCCTRL_DFLLCTRL = 
	.loc 1 25 58
	movs	r2, #2	@ tmp161,
	strh	r2, [r3, #48]	@ tmp162, _24->OSCCTRL_DFLLCTRL
@ main.c:29:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 29 11
	nop	
.L5:
@ main.c:29:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 29 47 discriminator 1
	movw	r3, #4096	@ _25,
	movt	r3, 16384	@ _25,
	ldr	r2, [r3, #16]	@ _26, _25->OSCCTRL_STATUS
@ main.c:29:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 29 64 discriminator 1
	movs	r3, #128	@ tmp166,
	lsls	r3, r3, #17	@ tmp163, tmp166,
	ands	r3, r2	@ _27, _26
@ main.c:29:     while ((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) == 0);
	.loc 1 29 107 discriminator 1
	cmp	r3, #0	@ _27
	beq	.L5		@,
@ main.c:32:     GCLK_REGS->GCLK_GENCTRL[0] = 
	.loc 1 32 36
	movw	r3, #7168	@ _28,
	movt	r3, 16384	@ _28,
@ main.c:32:     GCLK_REGS->GCLK_GENCTRL[0] = 
	.loc 1 32 54
	movw	r2, #263	@ tmp164,
	movt	r2, 1	@ tmp164,
	str	r2, [r3, #32]	@ tmp164, _28->GCLK_GENCTRL[0]
@ main.c:37:     while ((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk));
	.loc 1 37 11
	nop	
.L6:
@ main.c:37:     while ((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk));
	.loc 1 37 44 discriminator 1
	movw	r3, #7168	@ _29,
	movt	r3, 16384	@ _29,
	ldr	r3, [r3, #4]	@ _30, _29->GCLK_SYNCBUSY
@ main.c:37:     while ((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk));
	.loc 1 37 60 discriminator 1
	movs	r2, #4	@ tmp165,
	ands	r3, r2	@ _31, tmp165
@ main.c:37:     while ((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk));
	.loc 1 37 12 discriminator 1
	cmp	r3, #0	@ _31
	bne	.L6		@,
@ main.c:41: }
	.loc 1 41 1
	nop	
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE88:
	.size	init_48M_clock, .-init_48M_clock
	.section	.text.initialize_led,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	initialize_led, %function
initialize_led:
.LFB89:
	.loc 1 44 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ main.c:45:     PM_ConfigurePerformanceLevel(PLCFG_PLSEL2);
	.loc 1 45 5
	movs	r0, #2	@,
	bl	PM_ConfigurePerformanceLevel		@
@ main.c:48:     OSCCTRL_REGS->OSCCTRL_OSC16MCTRL |= (3 << 2);
	.loc 1 48 39
	movw	r3, #4096	@ _1,
	movt	r3, 16384	@ _1,
	ldrb	r3, [r3, #24]	@ tmp140,
	uxtb	r2, r3	@ _2, tmp140
	movw	r3, #4096	@ _3,
	movt	r3, 16384	@ _3,
@ main.c:48:     OSCCTRL_REGS->OSCCTRL_OSC16MCTRL |= (3 << 2);
	.loc 1 48 60
	movs	r1, #12	@ tmp142,
	orrs	r2, r1	@ tmp141, tmp142
	uxtb	r2, r2	@ _4, tmp141
	strb	r2, [r3, #24]	@ tmp143, _3->OSCCTRL_OSC16MCTRL
@ main.c:50:     PORT_REGS->GROUP[0].PORT_DIR = 0x3U; /* Set PA0 and PA1 to output */
	.loc 1 50 36
	movw	r3, #12288	@ _5,
	movt	r3, 16384	@ _5,
@ main.c:50:     PORT_REGS->GROUP[0].PORT_DIR = 0x3U; /* Set PA0 and PA1 to output */
	.loc 1 50 56
	movs	r2, #3	@ tmp144,
	str	r2, [r3]	@ tmp144, _5->GROUP[0].PORT_DIR
@ main.c:51:     PORT_REGS->GROUP[0].PORT_PINCFG[0] |= (1 << 6); /* Set drive strength */
	.loc 1 51 36
	movw	r3, #12288	@ _6,
	movt	r3, 16384	@ _6,
@ main.c:51:     PORT_REGS->GROUP[0].PORT_PINCFG[0] |= (1 << 6); /* Set drive strength */
	.loc 1 51 58
	movs	r2, #64	@ tmp145,
	ldrb	r3, [r3, r2]	@ tmp147,
	uxtb	r2, r3	@ _7, tmp147
@ main.c:51:     PORT_REGS->GROUP[0].PORT_PINCFG[0] |= (1 << 6); /* Set drive strength */
	.loc 1 51 36
	movw	r3, #12288	@ _8,
	movt	r3, 16384	@ _8,
@ main.c:51:     PORT_REGS->GROUP[0].PORT_PINCFG[0] |= (1 << 6); /* Set drive strength */
	.loc 1 51 62
	movs	r1, #64	@ tmp149,
	orrs	r2, r1	@ tmp148, tmp149
	uxtb	r1, r2	@ _9, tmp148
	movs	r2, #64	@ tmp150,
	strb	r1, [r3, r2]	@ tmp151, _8->GROUP[0].PORT_PINCFG[0]
@ main.c:52:     PORT_REGS->GROUP[0].PORT_PINCFG[1] |= (1 << 6); /* Set drive strength */
	.loc 1 52 36
	movw	r3, #12288	@ _10,
	movt	r3, 16384	@ _10,
@ main.c:52:     PORT_REGS->GROUP[0].PORT_PINCFG[1] |= (1 << 6); /* Set drive strength */
	.loc 1 52 58
	movs	r2, #65	@ tmp152,
	ldrb	r3, [r3, r2]	@ tmp154,
	uxtb	r2, r3	@ _11, tmp154
@ main.c:52:     PORT_REGS->GROUP[0].PORT_PINCFG[1] |= (1 << 6); /* Set drive strength */
	.loc 1 52 36
	movw	r3, #12288	@ _12,
	movt	r3, 16384	@ _12,
@ main.c:52:     PORT_REGS->GROUP[0].PORT_PINCFG[1] |= (1 << 6); /* Set drive strength */
	.loc 1 52 62
	movs	r1, #64	@ tmp156,
	orrs	r2, r1	@ tmp155, tmp156
	uxtb	r1, r2	@ _13, tmp155
	movs	r2, #65	@ tmp157,
	strb	r1, [r3, r2]	@ tmp158, _12->GROUP[0].PORT_PINCFG[1]
@ main.c:53:     PORT_REGS->GROUP[0].PORT_PMUX[0] = 0x0U;
	.loc 1 53 36
	movw	r3, #12288	@ _14,
	movt	r3, 16384	@ _14,
@ main.c:53:     PORT_REGS->GROUP[0].PORT_PMUX[0] = 0x0U;
	.loc 1 53 60
	movs	r2, #48	@ tmp159,
	movs	r1, #0	@ tmp160,
	strb	r1, [r3, r2]	@ tmp161, _14->GROUP[0].PORT_PMUX[0]
@ main.c:54:     PORT_REGS->GROUP[0].PORT_PMUX[1] = 0x0U;
	.loc 1 54 36
	movw	r3, #12288	@ _15,
	movt	r3, 16384	@ _15,
@ main.c:54:     PORT_REGS->GROUP[0].PORT_PMUX[1] = 0x0U;
	.loc 1 54 60
	movs	r2, #49	@ tmp162,
	movs	r1, #0	@ tmp163,
	strb	r1, [r3, r2]	@ tmp164, _15->GROUP[0].PORT_PMUX[1]
@ main.c:55:     PORT_REGS->GROUP[0].PORT_OUT = 0x03;
	.loc 1 55 36
	movw	r3, #12288	@ _16,
	movt	r3, 16384	@ _16,
@ main.c:55:     PORT_REGS->GROUP[0].PORT_OUT = 0x03;
	.loc 1 55 56
	movs	r2, #3	@ tmp165,
	str	r2, [r3, #16]	@ tmp165, _16->GROUP[0].PORT_OUT
@ main.c:57:     PORT_REGS->GROUP[0].PORT_DIR |= (1 << 16);
	.loc 1 57 36
	movw	r3, #12288	@ _17,
	movt	r3, 16384	@ _17,
@ main.c:57:     PORT_REGS->GROUP[0].PORT_DIR |= (1 << 16);
	.loc 1 57 46
	ldr	r2, [r3]	@ _18, _17->GROUP[0].PORT_DIR
@ main.c:57:     PORT_REGS->GROUP[0].PORT_DIR |= (1 << 16);
	.loc 1 57 36
	movw	r3, #12288	@ _19,
	movt	r3, 16384	@ _19,
@ main.c:57:     PORT_REGS->GROUP[0].PORT_DIR |= (1 << 16);
	.loc 1 57 56
	movs	r1, #128	@ tmp171,
	lsls	r1, r1, #9	@ tmp166, tmp171,
	orrs	r2, r1	@ _20, tmp166
	str	r2, [r3]	@ _20, _19->GROUP[0].PORT_DIR
@ main.c:58:     PORT_REGS->GROUP[0].PORT_OUT |= (1 << 16);
	.loc 1 58 36
	movw	r3, #12288	@ _21,
	movt	r3, 16384	@ _21,
@ main.c:58:     PORT_REGS->GROUP[0].PORT_OUT |= (1 << 16);
	.loc 1 58 46
	ldr	r2, [r3, #16]	@ _22, _21->GROUP[0].PORT_OUT
@ main.c:58:     PORT_REGS->GROUP[0].PORT_OUT |= (1 << 16);
	.loc 1 58 36
	movw	r3, #12288	@ _23,
	movt	r3, 16384	@ _23,
@ main.c:58:     PORT_REGS->GROUP[0].PORT_OUT |= (1 << 16);
	.loc 1 58 56
	movs	r1, #128	@ tmp172,
	lsls	r1, r1, #9	@ tmp167, tmp172,
	orrs	r2, r1	@ _24, tmp167
	str	r2, [r3, #16]	@ _24, _23->GROUP[0].PORT_OUT
@ main.c:59:     PORT_REGS->GROUP[0].PORT_PMUX[16] = 0x0U;
	.loc 1 59 36
	movw	r3, #12288	@ _25,
	movt	r3, 16384	@ _25,
@ main.c:59:     PORT_REGS->GROUP[0].PORT_PMUX[16] = 0x0U;
	.loc 1 59 61
	movs	r2, #64	@ tmp168,
	movs	r1, #0	@ tmp169,
	strb	r1, [r3, r2]	@ tmp170, _25->GROUP[0].PORT_PMUX[16]
@ main.c:61: }
	.loc 1 61 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE89:
	.size	initialize_led, .-initialize_led
	.section	.text.main,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.code	16
	.thumb_func
	.type	main, %function
main:
.LFB90:
	.loc 1 64 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ main.c:65:     NVMCTRL_REGS->NVMCTRL_CTRLB = (3 << 1);
	.loc 1 65 39
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
@ main.c:65:     NVMCTRL_REGS->NVMCTRL_CTRLB = (3 << 1);
	.loc 1 65 55
	movs	r2, #6	@ tmp116,
	str	r2, [r3, #4]	@ tmp116, _1->NVMCTRL_CTRLB
@ main.c:66:     init_48M_clock();
	.loc 1 66 5
	bl	init_48M_clock		@
@ main.c:68:     SYSTICK_TimerInitialize();
	.loc 1 68 5
	bl	SYSTICK_TimerInitialize		@
@ main.c:69:     SYSTICK_TimerStart();
	.loc 1 69 5
	bl	SYSTICK_TimerStart		@
@ main.c:74:     initialize_led();
	.loc 1 74 5
	bl	initialize_led		@
.L9:
@ main.c:79:         SYSTICK_DelayMs(1000);
	.loc 1 79 9
	movw	r0, #1000	@,
	bl	SYSTICK_DelayMs		@
@ main.c:81:         SYSTICK_DelayMs(1000);
	.loc 1 81 9 discriminator 1
	movw	r0, #1000	@,
	bl	SYSTICK_DelayMs		@
@ main.c:79:         SYSTICK_DelayMs(1000);
	.loc 1 79 9
	nop	
	b	.L9		@
	.cfi_endproc
.LFE90:
	.size	main, .-main
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "driver/component/gclk.h"
	.file 4 "driver/component/nvmctrl.h"
	.file 5 "driver/component/oscctrl.h"
	.file 6 "driver/component/port.h"
	.file 7 "driver/component/supc.h"
	.file 8 "driver/plib_pm.h"
	.file 9 "driver/plib_systick.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x857
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0xe
	.4byte	.LASF101
	.byte	0xc
	.4byte	.LASF102
	.4byte	.LASF103
	.4byte	.LLRL0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x6
	.byte	0x1
	.byte	0x6
	.4byte	.LASF0
	.uleb128 0x6
	.byte	0x2
	.byte	0x5
	.4byte	.LASF1
	.uleb128 0x6
	.byte	0x4
	.byte	0x5
	.4byte	.LASF2
	.uleb128 0x6
	.byte	0x8
	.byte	0x5
	.4byte	.LASF3
	.uleb128 0x8
	.4byte	.LASF5
	.byte	0x2
	.byte	0x2e
	.byte	0x17
	.4byte	0x58
	.uleb128 0x2
	.4byte	0x42
	.uleb128 0x5
	.4byte	0x4e
	.uleb128 0x6
	.byte	0x1
	.byte	0x8
	.4byte	.LASF4
	.uleb128 0x8
	.4byte	.LASF6
	.byte	0x2
	.byte	0x31
	.byte	0x1c
	.4byte	0x75
	.uleb128 0x2
	.4byte	0x5f
	.uleb128 0x5
	.4byte	0x6b
	.uleb128 0x6
	.byte	0x2
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x8
	.4byte	.LASF8
	.byte	0x2
	.byte	0x34
	.byte	0x1b
	.4byte	0x92
	.uleb128 0x2
	.4byte	0x7c
	.uleb128 0x5
	.4byte	0x88
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.4byte	.LASF9
	.uleb128 0x6
	.byte	0x8
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0xf
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.4byte	.LASF11
	.uleb128 0x3
	.4byte	0x53
	.4byte	0xbe
	.uleb128 0x4
	.4byte	0xa7
	.byte	0
	.byte	0
	.uleb128 0x5
	.4byte	0xae
	.uleb128 0x2
	.4byte	0xbe
	.uleb128 0x2
	.4byte	0xbe
	.uleb128 0x2
	.4byte	0xbe
	.uleb128 0x3
	.4byte	0x53
	.4byte	0xe2
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x1
	.byte	0
	.uleb128 0x5
	.4byte	0xd2
	.uleb128 0x2
	.4byte	0xe2
	.uleb128 0x2
	.4byte	0xe2
	.uleb128 0x2
	.4byte	0xe2
	.uleb128 0x3
	.4byte	0x53
	.4byte	0x106
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x2
	.byte	0
	.uleb128 0x5
	.4byte	0xf6
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x2
	.4byte	0x106
	.uleb128 0x3
	.4byte	0x53
	.4byte	0x14d
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x7
	.byte	0
	.uleb128 0x5
	.4byte	0x13d
	.uleb128 0x2
	.4byte	0x14d
	.uleb128 0x3
	.4byte	0x53
	.4byte	0x167
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x3
	.byte	0
	.uleb128 0x5
	.4byte	0x157
	.uleb128 0x2
	.4byte	0x167
	.uleb128 0x2
	.4byte	0x167
	.uleb128 0x3
	.4byte	0x53
	.4byte	0x186
	.uleb128 0x4
	.4byte	0xa7
	.byte	0xb
	.byte	0
	.uleb128 0x5
	.4byte	0x176
	.uleb128 0x2
	.4byte	0x186
	.uleb128 0x10
	.2byte	0x10c
	.byte	0x3
	.byte	0xcf
	.byte	0x9
	.4byte	0x1ef
	.uleb128 0x7
	.4byte	.LASF12
	.byte	0xd1
	.byte	0x14
	.4byte	0x4e
	.byte	0
	.uleb128 0x7
	.4byte	.LASF13
	.byte	0xd2
	.byte	0x1a
	.4byte	0x10b
	.byte	0x1
	.uleb128 0x7
	.4byte	.LASF14
	.byte	0xd3
	.byte	0x1b
	.4byte	0x8d
	.byte	0x4
	.uleb128 0x7
	.4byte	.LASF15
	.byte	0xd4
	.byte	0x1a
	.4byte	0x204
	.byte	0x8
	.uleb128 0x7
	.4byte	.LASF16
	.byte	0xd5
	.byte	0x15
	.4byte	0x219
	.byte	0x20
	.uleb128 0x7
	.4byte	.LASF17
	.byte	0xd6
	.byte	0x1a
	.4byte	0x233
	.byte	0x40
	.uleb128 0x7
	.4byte	.LASF18
	.byte	0xd7
	.byte	0x15
	.4byte	0x248
	.byte	0x80
	.byte	0
	.uleb128 0x3
	.4byte	0x53
	.4byte	0x1ff
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x17
	.byte	0
	.uleb128 0x5
	.4byte	0x1ef
	.uleb128 0x2
	.4byte	0x1ff
	.uleb128 0x3
	.4byte	0x88
	.4byte	0x219
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x7
	.byte	0
	.uleb128 0x2
	.4byte	0x209
	.uleb128 0x3
	.4byte	0x53
	.4byte	0x22e
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x3f
	.byte	0
	.uleb128 0x5
	.4byte	0x21e
	.uleb128 0x2
	.4byte	0x22e
	.uleb128 0x3
	.4byte	0x88
	.4byte	0x248
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x22
	.byte	0
	.uleb128 0x2
	.4byte	0x238
	.uleb128 0x8
	.4byte	.LASF19
	.byte	0x3
	.byte	0xd8
	.byte	0x3
	.4byte	0x190
	.uleb128 0xa
	.byte	0x40
	.byte	0x4
	.2byte	0x14b
	.4byte	0x3a5
	.uleb128 0x1
	.4byte	.LASF20
	.byte	0x4
	.2byte	0x14d
	.byte	0x15
	.4byte	0x6b
	.byte	0
	.uleb128 0x1
	.4byte	.LASF13
	.byte	0x4
	.2byte	0x14e
	.byte	0x1a
	.4byte	0xe7
	.byte	0x2
	.uleb128 0x1
	.4byte	.LASF21
	.byte	0x4
	.2byte	0x14f
	.byte	0x15
	.4byte	0x88
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF22
	.byte	0x4
	.2byte	0x150
	.byte	0x14
	.4byte	0x4e
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF15
	.byte	0x4
	.2byte	0x151
	.byte	0x1a
	.4byte	0xc3
	.byte	0x9
	.uleb128 0x1
	.4byte	.LASF23
	.byte	0x4
	.2byte	0x152
	.byte	0x14
	.4byte	0x4e
	.byte	0xa
	.uleb128 0x1
	.4byte	.LASF17
	.byte	0x4
	.2byte	0x153
	.byte	0x1a
	.4byte	0xc8
	.byte	0xb
	.uleb128 0x1
	.4byte	.LASF24
	.byte	0x4
	.2byte	0x154
	.byte	0x14
	.4byte	0x4e
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF25
	.byte	0x4
	.2byte	0x155
	.byte	0x1a
	.4byte	0x110
	.byte	0xd
	.uleb128 0x1
	.4byte	.LASF26
	.byte	0x4
	.2byte	0x156
	.byte	0x14
	.4byte	0x4e
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF27
	.byte	0x4
	.2byte	0x157
	.byte	0x1a
	.4byte	0x115
	.byte	0x11
	.uleb128 0x1
	.4byte	.LASF28
	.byte	0x4
	.2byte	0x158
	.byte	0x14
	.4byte	0x4e
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF29
	.byte	0x4
	.2byte	0x159
	.byte	0x1a
	.4byte	0x11a
	.byte	0x15
	.uleb128 0x1
	.4byte	.LASF30
	.byte	0x4
	.2byte	0x15a
	.byte	0x1b
	.4byte	0x70
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF31
	.byte	0x4
	.2byte	0x15b
	.byte	0x1a
	.4byte	0xec
	.byte	0x1a
	.uleb128 0x1
	.4byte	.LASF32
	.byte	0x4
	.2byte	0x15c
	.byte	0x15
	.4byte	0x88
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF33
	.byte	0x4
	.2byte	0x15d
	.byte	0x15
	.4byte	0x6b
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF34
	.byte	0x4
	.2byte	0x15e
	.byte	0x15
	.4byte	0x6b
	.byte	0x22
	.uleb128 0x1
	.4byte	.LASF35
	.byte	0x4
	.2byte	0x15f
	.byte	0x15
	.4byte	0x88
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF36
	.byte	0x4
	.2byte	0x160
	.byte	0x1a
	.4byte	0x18b
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF37
	.byte	0x4
	.2byte	0x161
	.byte	0x15
	.4byte	0x88
	.byte	0x34
	.uleb128 0x1
	.4byte	.LASF38
	.byte	0x4
	.2byte	0x162
	.byte	0x15
	.4byte	0x88
	.byte	0x38
	.uleb128 0x1
	.4byte	.LASF39
	.byte	0x4
	.2byte	0x163
	.byte	0x15
	.4byte	0x88
	.byte	0x3c
	.byte	0
	.uleb128 0x9
	.4byte	.LASF40
	.byte	0x4
	.2byte	0x164
	.4byte	0x259
	.uleb128 0xa
	.byte	0x58
	.byte	0x5
	.2byte	0x2c8
	.4byte	0x589
	.uleb128 0x1
	.4byte	.LASF41
	.byte	0x5
	.2byte	0x2ca
	.byte	0x14
	.4byte	0x4e
	.byte	0
	.uleb128 0x1
	.4byte	.LASF13
	.byte	0x5
	.2byte	0x2cb
	.byte	0x1a
	.4byte	0x11f
	.byte	0x1
	.uleb128 0x1
	.4byte	.LASF42
	.byte	0x5
	.2byte	0x2cc
	.byte	0x15
	.4byte	0x88
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF43
	.byte	0x5
	.2byte	0x2cd
	.byte	0x15
	.4byte	0x88
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF44
	.byte	0x5
	.2byte	0x2ce
	.byte	0x15
	.4byte	0x88
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF45
	.byte	0x5
	.2byte	0x2cf
	.byte	0x1b
	.4byte	0x8d
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF46
	.byte	0x5
	.2byte	0x2d0
	.byte	0x15
	.4byte	0x6b
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF47
	.byte	0x5
	.2byte	0x2d1
	.byte	0x14
	.4byte	0x4e
	.byte	0x16
	.uleb128 0x1
	.4byte	.LASF15
	.byte	0x5
	.2byte	0x2d2
	.byte	0x1a
	.4byte	0xcd
	.byte	0x17
	.uleb128 0x1
	.4byte	.LASF48
	.byte	0x5
	.2byte	0x2d3
	.byte	0x14
	.4byte	0x4e
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF17
	.byte	0x5
	.2byte	0x2d4
	.byte	0x1a
	.4byte	0x124
	.byte	0x19
	.uleb128 0x1
	.4byte	.LASF49
	.byte	0x5
	.2byte	0x2d5
	.byte	0x15
	.4byte	0x6b
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF50
	.byte	0x5
	.2byte	0x2d6
	.byte	0x14
	.4byte	0x4e
	.byte	0x1e
	.uleb128 0x1
	.4byte	.LASF51
	.byte	0x5
	.2byte	0x2d7
	.byte	0x14
	.4byte	0x4e
	.byte	0x1f
	.uleb128 0x1
	.4byte	.LASF52
	.byte	0x5
	.2byte	0x2d8
	.byte	0x15
	.4byte	0x88
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF53
	.byte	0x5
	.2byte	0x2d9
	.byte	0x15
	.4byte	0x88
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF54
	.byte	0x5
	.2byte	0x2da
	.byte	0x1b
	.4byte	0x8d
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF25
	.byte	0x5
	.2byte	0x2db
	.byte	0x1a
	.4byte	0x16c
	.byte	0x2c
	.uleb128 0x1
	.4byte	.LASF55
	.byte	0x5
	.2byte	0x2dc
	.byte	0x15
	.4byte	0x6b
	.byte	0x30
	.uleb128 0x1
	.4byte	.LASF27
	.byte	0x5
	.2byte	0x2dd
	.byte	0x1a
	.4byte	0xf1
	.byte	0x32
	.uleb128 0x1
	.4byte	.LASF56
	.byte	0x5
	.2byte	0x2de
	.byte	0x15
	.4byte	0x88
	.byte	0x34
	.uleb128 0x1
	.4byte	.LASF57
	.byte	0x5
	.2byte	0x2df
	.byte	0x15
	.4byte	0x88
	.byte	0x38
	.uleb128 0x1
	.4byte	.LASF58
	.byte	0x5
	.2byte	0x2e0
	.byte	0x14
	.4byte	0x4e
	.byte	0x3c
	.uleb128 0x1
	.4byte	.LASF29
	.byte	0x5
	.2byte	0x2e1
	.byte	0x1a
	.4byte	0x129
	.byte	0x3d
	.uleb128 0x1
	.4byte	.LASF59
	.byte	0x5
	.2byte	0x2e2
	.byte	0x14
	.4byte	0x4e
	.byte	0x40
	.uleb128 0x1
	.4byte	.LASF31
	.byte	0x5
	.2byte	0x2e3
	.byte	0x1a
	.4byte	0x138
	.byte	0x41
	.uleb128 0x1
	.4byte	.LASF60
	.byte	0x5
	.2byte	0x2e4
	.byte	0x15
	.4byte	0x88
	.byte	0x44
	.uleb128 0x1
	.4byte	.LASF61
	.byte	0x5
	.2byte	0x2e5
	.byte	0x15
	.4byte	0x88
	.byte	0x48
	.uleb128 0x1
	.4byte	.LASF62
	.byte	0x5
	.2byte	0x2e6
	.byte	0x14
	.4byte	0x4e
	.byte	0x4c
	.uleb128 0x1
	.4byte	.LASF36
	.byte	0x5
	.2byte	0x2e7
	.byte	0x1a
	.4byte	0x133
	.byte	0x4d
	.uleb128 0x1
	.4byte	.LASF63
	.byte	0x5
	.2byte	0x2e8
	.byte	0x1a
	.4byte	0x53
	.byte	0x50
	.uleb128 0x1
	.4byte	.LASF64
	.byte	0x5
	.2byte	0x2e9
	.byte	0x1a
	.4byte	0x12e
	.byte	0x51
	.uleb128 0x1
	.4byte	.LASF65
	.byte	0x5
	.2byte	0x2ea
	.byte	0x1a
	.4byte	0x53
	.byte	0x54
	.byte	0
	.uleb128 0x9
	.4byte	.LASF66
	.byte	0x5
	.2byte	0x2eb
	.4byte	0x3b1
	.uleb128 0xa
	.byte	0x80
	.byte	0x6
	.2byte	0x151
	.4byte	0x671
	.uleb128 0x1
	.4byte	.LASF67
	.byte	0x6
	.2byte	0x153
	.byte	0x15
	.4byte	0x88
	.byte	0
	.uleb128 0x1
	.4byte	.LASF68
	.byte	0x6
	.2byte	0x154
	.byte	0x15
	.4byte	0x88
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF69
	.byte	0x6
	.2byte	0x155
	.byte	0x15
	.4byte	0x88
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF70
	.byte	0x6
	.2byte	0x156
	.byte	0x15
	.4byte	0x88
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF71
	.byte	0x6
	.2byte	0x157
	.byte	0x15
	.4byte	0x88
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF72
	.byte	0x6
	.2byte	0x158
	.byte	0x15
	.4byte	0x88
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF73
	.byte	0x6
	.2byte	0x159
	.byte	0x15
	.4byte	0x88
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF74
	.byte	0x6
	.2byte	0x15a
	.byte	0x15
	.4byte	0x88
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF75
	.byte	0x6
	.2byte	0x15b
	.byte	0x1b
	.4byte	0x8d
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF76
	.byte	0x6
	.2byte	0x15c
	.byte	0x15
	.4byte	0x88
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF77
	.byte	0x6
	.2byte	0x15d
	.byte	0x15
	.4byte	0x88
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF78
	.byte	0x6
	.2byte	0x15e
	.byte	0x15
	.4byte	0x88
	.byte	0x2c
	.uleb128 0x1
	.4byte	.LASF79
	.byte	0x6
	.2byte	0x15f
	.byte	0x14
	.4byte	0x681
	.byte	0x30
	.uleb128 0x1
	.4byte	.LASF80
	.byte	0x6
	.2byte	0x160
	.byte	0x14
	.4byte	0x696
	.byte	0x40
	.uleb128 0x1
	.4byte	.LASF13
	.byte	0x6
	.2byte	0x161
	.byte	0x1a
	.4byte	0x6b0
	.byte	0x60
	.byte	0
	.uleb128 0x3
	.4byte	0x4e
	.4byte	0x681
	.uleb128 0x4
	.4byte	0xa7
	.byte	0xf
	.byte	0
	.uleb128 0x2
	.4byte	0x671
	.uleb128 0x3
	.4byte	0x4e
	.4byte	0x696
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x1f
	.byte	0
	.uleb128 0x2
	.4byte	0x686
	.uleb128 0x3
	.4byte	0x53
	.4byte	0x6ab
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x1f
	.byte	0
	.uleb128 0x5
	.4byte	0x69b
	.uleb128 0x2
	.4byte	0x6ab
	.uleb128 0x9
	.4byte	.LASF81
	.byte	0x6
	.2byte	0x162
	.4byte	0x595
	.uleb128 0x11
	.2byte	0x180
	.byte	0x6
	.2byte	0x167
	.byte	0x9
	.4byte	0x6db
	.uleb128 0x1
	.4byte	.LASF82
	.byte	0x6
	.2byte	0x169
	.byte	0x20
	.4byte	0x6db
	.byte	0
	.byte	0
	.uleb128 0x3
	.4byte	0x6b5
	.4byte	0x6eb
	.uleb128 0x4
	.4byte	0xa7
	.byte	0x2
	.byte	0
	.uleb128 0x9
	.4byte	.LASF83
	.byte	0x6
	.2byte	0x16a
	.4byte	0x6c1
	.uleb128 0xa
	.byte	0x30
	.byte	0x7
	.2byte	0x137
	.4byte	0x79b
	.uleb128 0x1
	.4byte	.LASF84
	.byte	0x7
	.2byte	0x139
	.byte	0x15
	.4byte	0x88
	.byte	0
	.uleb128 0x1
	.4byte	.LASF85
	.byte	0x7
	.2byte	0x13a
	.byte	0x15
	.4byte	0x88
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF86
	.byte	0x7
	.2byte	0x13b
	.byte	0x15
	.4byte	0x88
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF87
	.byte	0x7
	.2byte	0x13c
	.byte	0x1b
	.4byte	0x8d
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF88
	.byte	0x7
	.2byte	0x13d
	.byte	0x15
	.4byte	0x88
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF13
	.byte	0x7
	.2byte	0x13e
	.byte	0x1a
	.4byte	0x171
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF89
	.byte	0x7
	.2byte	0x13f
	.byte	0x15
	.4byte	0x88
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF90
	.byte	0x7
	.2byte	0x140
	.byte	0x15
	.4byte	0x88
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF91
	.byte	0x7
	.2byte	0x141
	.byte	0x15
	.4byte	0x88
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF15
	.byte	0x7
	.2byte	0x142
	.byte	0x1a
	.4byte	0x152
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF92
	.byte	0x7
	.2byte	0x143
	.byte	0x15
	.4byte	0x88
	.byte	0x2c
	.byte	0
	.uleb128 0x9
	.4byte	.LASF93
	.byte	0x7
	.2byte	0x144
	.4byte	0x6f7
	.uleb128 0x6
	.byte	0x1
	.byte	0x8
	.4byte	.LASF94
	.uleb128 0x12
	.byte	0x7
	.byte	0x1
	.4byte	0x58
	.byte	0x8
	.byte	0x53
	.byte	0x1
	.4byte	0x7c9
	.uleb128 0xb
	.4byte	.LASF95
	.byte	0
	.uleb128 0xb
	.4byte	.LASF96
	.byte	0x2
	.byte	0
	.uleb128 0x8
	.4byte	.LASF97
	.byte	0x8
	.byte	0x56
	.byte	0x2
	.4byte	0x7ae
	.uleb128 0x13
	.4byte	.LASF104
	.byte	0x9
	.byte	0x56
	.byte	0x6
	.4byte	0x7e7
	.uleb128 0xc
	.4byte	0x7c
	.byte	0
	.uleb128 0xd
	.4byte	.LASF98
	.byte	0x50
	.uleb128 0xd
	.4byte	.LASF99
	.byte	0x4e
	.uleb128 0x14
	.4byte	.LASF105
	.byte	0x8
	.byte	0x58
	.byte	0x5
	.4byte	0x809
	.4byte	0x809
	.uleb128 0xc
	.4byte	0x7c9
	.byte	0
	.uleb128 0x6
	.byte	0x1
	.byte	0x2
	.4byte	.LASF100
	.uleb128 0x15
	.4byte	.LASF106
	.byte	0x1
	.byte	0x3f
	.byte	0x5
	.4byte	0xa0
	.4byte	.LFB90
	.4byte	.LFE90-.LFB90
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x16
	.4byte	.LASF107
	.byte	0x1
	.byte	0x2b
	.byte	0xd
	.4byte	.LFB89
	.4byte	.LFE89-.LFB89
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x17
	.4byte	.LASF108
	.byte	0x1
	.byte	0x7
	.byte	0xd
	.4byte	.LFB88
	.4byte	.LFE88-.LFB88
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x18
	.4byte	.LASF109
	.byte	0x1
	.byte	0x12
	.byte	0xd
	.4byte	0x42
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 3
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 3
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1b
	.uleb128 0xe
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0x5
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0x5
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",%progbits
	.4byte	0x2c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB88
	.4byte	.LFE88-.LFB88
	.4byte	.LFB89
	.4byte	.LFE89-.LFB89
	.4byte	.LFB90
	.4byte	.LFE90-.LFB90
	.4byte	0
	.4byte	0
	.section	.debug_rnglists,"",%progbits
.Ldebug_ranges0:
	.4byte	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	0
.LLRL0:
	.byte	0x7
	.4byte	.LFB88
	.uleb128 .LFE88-.LFB88
	.byte	0x7
	.4byte	.LFB89
	.uleb128 .LFE89-.LFB89
	.byte	0x7
	.4byte	.LFB90
	.uleb128 .LFE90-.LFB90
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF42:
	.ascii	"OSCCTRL_INTENCLR\000"
.LASF8:
	.ascii	"uint32_t\000"
.LASF66:
	.ascii	"oscctrl_registers_t\000"
.LASF87:
	.ascii	"SUPC_STATUS\000"
.LASF90:
	.ascii	"SUPC_VREF\000"
.LASF57:
	.ascii	"OSCCTRL_DFLLMUL\000"
.LASF74:
	.ascii	"PORT_OUTTGL\000"
.LASF37:
	.ascii	"NVMCTRL_SECCTRL\000"
.LASF108:
	.ascii	"init_48M_clock\000"
.LASF19:
	.ascii	"gclk_registers_t\000"
.LASF99:
	.ascii	"SYSTICK_TimerInitialize\000"
.LASF91:
	.ascii	"SUPC_VREGPLL\000"
.LASF97:
	.ascii	"PLCFG_PLSEL\000"
.LASF106:
	.ascii	"main\000"
.LASF95:
	.ascii	"PLCFG_PLSEL0\000"
.LASF39:
	.ascii	"NVMCTRL_SCFGAD\000"
.LASF96:
	.ascii	"PLCFG_PLSEL2\000"
.LASF47:
	.ascii	"OSCCTRL_CFDPRESC\000"
.LASF33:
	.ascii	"NVMCTRL_SULCK\000"
.LASF1:
	.ascii	"short int\000"
.LASF101:
	.ascii	"GNU C99 13.2.1 20231009 -mthumb -mcpu=cortex-m23 -m"
	.ascii	"float-abi=soft -march=armv8-m.base -g -std=c99 -ffu"
	.ascii	"nction-sections -fdata-sections\000"
.LASF55:
	.ascii	"OSCCTRL_DFLLCTRL\000"
.LASF40:
	.ascii	"nvmctrl_registers_t\000"
.LASF24:
	.ascii	"NVMCTRL_INTENCLR\000"
.LASF13:
	.ascii	"Reserved1\000"
.LASF15:
	.ascii	"Reserved2\000"
.LASF5:
	.ascii	"uint8_t\000"
.LASF25:
	.ascii	"Reserved4\000"
.LASF44:
	.ascii	"OSCCTRL_INTFLAG\000"
.LASF68:
	.ascii	"PORT_DIRCLR\000"
.LASF31:
	.ascii	"Reserved7\000"
.LASF49:
	.ascii	"OSCCTRL_DFLLULPCTRL\000"
.LASF64:
	.ascii	"Reserved9\000"
.LASF109:
	.ascii	"calibCoarse\000"
.LASF80:
	.ascii	"PORT_PINCFG\000"
.LASF65:
	.ascii	"OSCCTRL_DPLLSTATUS\000"
.LASF54:
	.ascii	"OSCCTRL_DFLLULPSYNCBUSY\000"
.LASF12:
	.ascii	"GCLK_CTRLA\000"
.LASF43:
	.ascii	"OSCCTRL_INTENSET\000"
.LASF28:
	.ascii	"NVMCTRL_INTFLAG\000"
.LASF63:
	.ascii	"OSCCTRL_DPLLSYNCBUSY\000"
.LASF3:
	.ascii	"long long int\000"
.LASF107:
	.ascii	"initialize_led\000"
.LASF30:
	.ascii	"NVMCTRL_STATUS\000"
.LASF2:
	.ascii	"long int\000"
.LASF103:
	.ascii	"/home/sebastian/projects/ASM-60\000"
.LASF88:
	.ascii	"SUPC_BOD33\000"
.LASF89:
	.ascii	"SUPC_VREG\000"
.LASF22:
	.ascii	"NVMCTRL_CTRLC\000"
.LASF72:
	.ascii	"PORT_OUTCLR\000"
.LASF59:
	.ascii	"OSCCTRL_DPLLCTRLA\000"
.LASF61:
	.ascii	"OSCCTRL_DPLLCTRLB\000"
.LASF82:
	.ascii	"GROUP\000"
.LASF71:
	.ascii	"PORT_OUT\000"
.LASF41:
	.ascii	"OSCCTRL_EVCTRL\000"
.LASF52:
	.ascii	"OSCCTRL_DFLLULPDLY\000"
.LASF77:
	.ascii	"PORT_WRCONFIG\000"
.LASF23:
	.ascii	"NVMCTRL_EVCTRL\000"
.LASF20:
	.ascii	"NVMCTRL_CTRLA\000"
.LASF4:
	.ascii	"unsigned char\000"
.LASF48:
	.ascii	"OSCCTRL_OSC16MCTRL\000"
.LASF85:
	.ascii	"SUPC_INTENSET\000"
.LASF83:
	.ascii	"port_registers_t\000"
.LASF38:
	.ascii	"NVMCTRL_SCFGB\000"
.LASF26:
	.ascii	"NVMCTRL_INTENSET\000"
.LASF0:
	.ascii	"signed char\000"
.LASF10:
	.ascii	"long long unsigned int\000"
.LASF78:
	.ascii	"PORT_EVCTRL\000"
.LASF69:
	.ascii	"PORT_DIRSET\000"
.LASF11:
	.ascii	"unsigned int\000"
.LASF6:
	.ascii	"uint16_t\000"
.LASF93:
	.ascii	"supc_registers_t\000"
.LASF67:
	.ascii	"PORT_DIR\000"
.LASF32:
	.ascii	"NVMCTRL_ADDR\000"
.LASF7:
	.ascii	"short unsigned int\000"
.LASF86:
	.ascii	"SUPC_INTFLAG\000"
.LASF94:
	.ascii	"char\000"
.LASF100:
	.ascii	"_Bool\000"
.LASF14:
	.ascii	"GCLK_SYNCBUSY\000"
.LASF18:
	.ascii	"GCLK_PCHCTRL\000"
.LASF58:
	.ascii	"OSCCTRL_DFLLSYNC\000"
.LASF34:
	.ascii	"NVMCTRL_NSULCK\000"
.LASF73:
	.ascii	"PORT_OUTSET\000"
.LASF56:
	.ascii	"OSCCTRL_DFLLVAL\000"
.LASF76:
	.ascii	"PORT_CTRL\000"
.LASF75:
	.ascii	"PORT_IN\000"
.LASF79:
	.ascii	"PORT_PMUX\000"
.LASF92:
	.ascii	"SUPC_EVCTRL\000"
.LASF35:
	.ascii	"NVMCTRL_PARAM\000"
.LASF102:
	.ascii	"main.c\000"
.LASF9:
	.ascii	"long unsigned int\000"
.LASF17:
	.ascii	"Reserved3\000"
.LASF46:
	.ascii	"OSCCTRL_XOSCCTRL\000"
.LASF27:
	.ascii	"Reserved5\000"
.LASF29:
	.ascii	"Reserved6\000"
.LASF36:
	.ascii	"Reserved8\000"
.LASF53:
	.ascii	"OSCCTRL_DFLLULPRATIO\000"
.LASF62:
	.ascii	"OSCCTRL_DPLLPRESC\000"
.LASF50:
	.ascii	"OSCCTRL_DFLLULPDITHER\000"
.LASF16:
	.ascii	"GCLK_GENCTRL\000"
.LASF81:
	.ascii	"port_group_registers_t\000"
.LASF84:
	.ascii	"SUPC_INTENCLR\000"
.LASF51:
	.ascii	"OSCCTRL_DFLLULPRREQ\000"
.LASF70:
	.ascii	"PORT_DIRTGL\000"
.LASF98:
	.ascii	"SYSTICK_TimerStart\000"
.LASF21:
	.ascii	"NVMCTRL_CTRLB\000"
.LASF104:
	.ascii	"SYSTICK_DelayMs\000"
.LASF45:
	.ascii	"OSCCTRL_STATUS\000"
.LASF105:
	.ascii	"PM_ConfigurePerformanceLevel\000"
.LASF60:
	.ascii	"OSCCTRL_DPLLRATIO\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
