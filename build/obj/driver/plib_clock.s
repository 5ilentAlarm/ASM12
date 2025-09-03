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
	.file	"plib_clock.c"
@ GNU C99 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mthumb -mcpu=cortex-m23 -mfloat-abi=soft -march=armv8-m.base -g -std=c99 -ffunction-sections -fdata-sections
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "driver/plib_clock.c"
	.section	.text.OSCCTRL_Initialize,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	OSCCTRL_Initialize, %function
OSCCTRL_Initialize:
.LFB80:
	.loc 1 49 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_clock.c:51:     OSCCTRL_REGS->OSCCTRL_OSC16MCTRL = OSCCTRL_OSC16MCTRL_FSEL(0x0U) | OSCCTRL_OSC16MCTRL_ENABLE_Msk;
	.loc 1 51 39
	movw	r3, #4096	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_clock.c:51:     OSCCTRL_REGS->OSCCTRL_OSC16MCTRL = OSCCTRL_OSC16MCTRL_FSEL(0x0U) | OSCCTRL_OSC16MCTRL_ENABLE_Msk;
	.loc 1 51 60
	movs	r2, #2	@ tmp115,
	strb	r2, [r3, #24]	@ tmp116, _1->OSCCTRL_OSC16MCTRL
@ driver/plib_clock.c:52: }
	.loc 1 52 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE80:
	.size	OSCCTRL_Initialize, .-OSCCTRL_Initialize
	.section	.text.OSC32KCTRL_Initialize,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	OSC32KCTRL_Initialize, %function
OSC32KCTRL_Initialize:
.LFB81:
	.loc 1 55 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_clock.c:56:     OSC32KCTRL_REGS->OSC32KCTRL_RTCCTRL = OSC32KCTRL_RTCCTRL_RTCSEL(0U);
	.loc 1 56 42
	movw	r3, #5120	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_clock.c:56:     OSC32KCTRL_REGS->OSC32KCTRL_RTCCTRL = OSC32KCTRL_RTCCTRL_RTCSEL(0U);
	.loc 1 56 63
	movs	r2, #0	@ tmp115,
	strb	r2, [r3, #16]	@ tmp116, _1->OSC32KCTRL_RTCCTRL
@ driver/plib_clock.c:57: }
	.loc 1 57 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE81:
	.size	OSC32KCTRL_Initialize, .-OSC32KCTRL_Initialize
	.section	.text.DFLL48M_Initialize,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	DFLL48M_Initialize, %function
DFLL48M_Initialize:
.LFB82:
	.loc 1 60 1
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
@ driver/plib_clock.c:62:     OSCCTRL_REGS->OSCCTRL_DFLLCTRL = 0U ;
	.loc 1 62 39
	movw	r3, #4096	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_clock.c:62:     OSCCTRL_REGS->OSCCTRL_DFLLCTRL = 0U ;
	.loc 1 62 58
	movs	r2, #0	@ tmp134,
	strh	r2, [r3, #48]	@ tmp135, _1->OSCCTRL_DFLLCTRL
@ driver/plib_clock.c:64:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 64 10
	nop	
.L4:
@ driver/plib_clock.c:64:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 64 46 discriminator 1
	movw	r3, #4096	@ _2,
	movt	r3, 16384	@ _2,
	ldr	r2, [r3, #16]	@ _3, _2->OSCCTRL_STATUS
@ driver/plib_clock.c:64:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 64 63 discriminator 1
	movs	r3, #128	@ tmp155,
	lsls	r3, r3, #17	@ tmp136, tmp155,
	ands	r2, r3	@ _4, tmp136
@ driver/plib_clock.c:64:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 64 106 discriminator 1
	movs	r3, #128	@ tmp156,
	lsls	r3, r3, #17	@ tmp137, tmp156,
	cmp	r2, r3	@ _4, tmp137
	bne	.L4		@,
@ driver/plib_clock.c:70:     uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);
	.loc 1 70 39
	movw	r3, #24608	@ _5,
	movt	r3, 128	@ _5,
	ldr	r3, [r3]	@ _6, *_5
@ driver/plib_clock.c:70:     uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);
	.loc 1 70 64
	lsrs	r3, r3, #25	@ _7, _6,
@ driver/plib_clock.c:70:     uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);
	.loc 1 70 27
	uxtb	r2, r3	@ _8, _7
@ driver/plib_clock.c:70:     uint8_t calibCoarse = (uint8_t)(((*(uint32_t*)0x00806020U) >> 25U ) & 0x3fU);
	.loc 1 70 13
	adds	r3, r7, #7	@ tmp138,,
	movs	r1, #63	@ tmp140,
	ands	r2, r1	@ tmp139, tmp140
	strb	r2, [r3]	@ tmp141, calibCoarse
@ driver/plib_clock.c:72:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 72 105
	adds	r3, r7, #7	@ tmp142,,
	ldrb	r3, [r3]	@ _9, calibCoarse
@ driver/plib_clock.c:72:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 72 140
	lsls	r3, r3, #10	@ _10, _9,
@ driver/plib_clock.c:72:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 72 101
	lsls	r3, r3, #16	@ tmp143, _10,
	lsrs	r2, r3, #16	@ _11, tmp143,
@ driver/plib_clock.c:72:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 72 39
	movw	r3, #4096	@ _12,
	movt	r3, 16384	@ _12,
@ driver/plib_clock.c:72:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 72 162
	movw	r1, #512	@ tmp144,
	orrs	r2, r1	@ _13, tmp144
@ driver/plib_clock.c:72:     OSCCTRL_REGS->OSCCTRL_DFLLVAL = OSCCTRL_DFLLVAL_COARSE((uint32_t)calibCoarse) | OSCCTRL_DFLLVAL_FINE((uint32_t)512U);
	.loc 1 72 57
	str	r2, [r3, #52]	@ _13, _12->OSCCTRL_DFLLVAL
@ driver/plib_clock.c:74:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 74 10
	nop	
.L5:
@ driver/plib_clock.c:74:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 74 46 discriminator 1
	movw	r3, #4096	@ _14,
	movt	r3, 16384	@ _14,
	ldr	r2, [r3, #16]	@ _15, _14->OSCCTRL_STATUS
@ driver/plib_clock.c:74:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 74 63 discriminator 1
	movs	r3, #128	@ tmp153,
	lsls	r3, r3, #17	@ tmp145, tmp153,
	ands	r2, r3	@ _16, tmp145
@ driver/plib_clock.c:74:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 74 106 discriminator 1
	movs	r3, #128	@ tmp154,
	lsls	r3, r3, #17	@ tmp146, tmp154,
	cmp	r2, r3	@ _16, tmp146
	bne	.L5		@,
@ driver/plib_clock.c:80:     OSCCTRL_REGS->OSCCTRL_DFLLCTRL = OSCCTRL_DFLLCTRL_ENABLE_Msk ;
	.loc 1 80 39
	movw	r3, #4096	@ _17,
	movt	r3, 16384	@ _17,
@ driver/plib_clock.c:80:     OSCCTRL_REGS->OSCCTRL_DFLLCTRL = OSCCTRL_DFLLCTRL_ENABLE_Msk ;
	.loc 1 80 58
	movs	r2, #2	@ tmp147,
	strh	r2, [r3, #48]	@ tmp148, _17->OSCCTRL_DFLLCTRL
@ driver/plib_clock.c:82:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 82 10
	nop	
.L6:
@ driver/plib_clock.c:82:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 82 46 discriminator 1
	movw	r3, #4096	@ _18,
	movt	r3, 16384	@ _18,
	ldr	r2, [r3, #16]	@ _19, _18->OSCCTRL_STATUS
@ driver/plib_clock.c:82:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 82 63 discriminator 1
	movs	r3, #128	@ tmp151,
	lsls	r3, r3, #17	@ tmp149, tmp151,
	ands	r2, r3	@ _20, tmp149
@ driver/plib_clock.c:82:     while((OSCCTRL_REGS->OSCCTRL_STATUS & OSCCTRL_STATUS_DFLLRDY_Msk) != OSCCTRL_STATUS_DFLLRDY_Msk)
	.loc 1 82 106 discriminator 1
	movs	r3, #128	@ tmp152,
	lsls	r3, r3, #17	@ tmp150, tmp152,
	cmp	r2, r3	@ _20, tmp150
	bne	.L6		@,
@ driver/plib_clock.c:86: }
	.loc 1 86 1
	nop	
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE82:
	.size	DFLL48M_Initialize, .-DFLL48M_Initialize
	.section	.text.GCLK0_Initialize,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	GCLK0_Initialize, %function
GCLK0_Initialize:
.LFB83:
	.loc 1 92 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_clock.c:94:     GCLK_REGS->GCLK_GENCTRL[0] = GCLK_GENCTRL_DIV(1U) | GCLK_GENCTRL_SRC(7U) | GCLK_GENCTRL_GENEN_Msk;
	.loc 1 94 36
	movw	r3, #7168	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_clock.c:94:     GCLK_REGS->GCLK_GENCTRL[0] = GCLK_GENCTRL_DIV(1U) | GCLK_GENCTRL_SRC(7U) | GCLK_GENCTRL_GENEN_Msk;
	.loc 1 94 54
	movw	r2, #263	@ tmp118,
	movt	r2, 1	@ tmp118,
	str	r2, [r3, #32]	@ tmp118, _1->GCLK_GENCTRL[0]
@ driver/plib_clock.c:96:     while((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk) == GCLK_SYNCBUSY_GENCTRL0_Msk)
	.loc 1 96 10
	nop	
.L8:
@ driver/plib_clock.c:96:     while((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk) == GCLK_SYNCBUSY_GENCTRL0_Msk)
	.loc 1 96 43 discriminator 1
	movw	r3, #7168	@ _2,
	movt	r3, 16384	@ _2,
	ldr	r3, [r3, #4]	@ _3, _2->GCLK_SYNCBUSY
@ driver/plib_clock.c:96:     while((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk) == GCLK_SYNCBUSY_GENCTRL0_Msk)
	.loc 1 96 59 discriminator 1
	movs	r2, #4	@ tmp119,
	ands	r3, r2	@ _4, tmp119
@ driver/plib_clock.c:96:     while((GCLK_REGS->GCLK_SYNCBUSY & GCLK_SYNCBUSY_GENCTRL0_Msk) == GCLK_SYNCBUSY_GENCTRL0_Msk)
	.loc 1 96 101 discriminator 1
	cmp	r3, #4	@ _4,
	beq	.L8		@,
@ driver/plib_clock.c:100: }
	.loc 1 100 1
	nop	
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE83:
	.size	GCLK0_Initialize, .-GCLK0_Initialize
	.section	.text.CLOCK_Initialize,"ax",%progbits
	.align	1
	.global	CLOCK_Initialize
	.syntax unified
	.code	16
	.thumb_func
	.type	CLOCK_Initialize, %function
CLOCK_Initialize:
.LFB84:
	.loc 1 103 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_clock.c:105:     OSCCTRL_Initialize();
	.loc 1 105 5
	bl	OSCCTRL_Initialize		@
@ driver/plib_clock.c:110:     SUPC_REGS->SUPC_VREGPLL = SUPC_VREGPLL_ENABLE_Msk;
	.loc 1 110 36
	movw	r3, #6144	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_clock.c:110:     SUPC_REGS->SUPC_VREGPLL = SUPC_VREGPLL_ENABLE_Msk;
	.loc 1 110 51
	movs	r2, #2	@ tmp115,
	str	r2, [r3, #32]	@ tmp115, _1->SUPC_VREGPLL
@ driver/plib_clock.c:111:     DFLL48M_Initialize();
	.loc 1 111 5
	bl	DFLL48M_Initialize		@
@ driver/plib_clock.c:112:     GCLK0_Initialize();
	.loc 1 112 5
	bl	GCLK0_Initialize		@
@ driver/plib_clock.c:114: }
	.loc 1 114 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE84:
	.size	CLOCK_Initialize, .-CLOCK_Initialize
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "driver/component/gclk.h"
	.file 4 "driver/component/osc32kctrl.h"
	.file 5 "driver/component/oscctrl.h"
	.file 6 "driver/component/supc.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x5cd
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0xc
	.4byte	.LASF75
	.byte	0xc
	.4byte	.LASF76
	.4byte	.LASF77
	.4byte	.LLRL0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x4
	.byte	0x1
	.byte	0x6
	.4byte	.LASF0
	.uleb128 0x4
	.byte	0x2
	.byte	0x5
	.4byte	.LASF1
	.uleb128 0x4
	.byte	0x4
	.byte	0x5
	.4byte	.LASF2
	.uleb128 0x4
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
	.uleb128 0x4
	.byte	0x1
	.byte	0x8
	.4byte	.LASF4
	.uleb128 0x8
	.4byte	.LASF6
	.byte	0x2
	.byte	0x31
	.byte	0x1c
	.4byte	0x70
	.uleb128 0x2
	.4byte	0x5f
	.uleb128 0x4
	.byte	0x2
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x8
	.4byte	.LASF8
	.byte	0x2
	.byte	0x34
	.byte	0x1b
	.4byte	0x8d
	.uleb128 0x2
	.4byte	0x77
	.uleb128 0x5
	.4byte	0x83
	.uleb128 0x4
	.byte	0x4
	.byte	0x7
	.4byte	.LASF9
	.uleb128 0x4
	.byte	0x8
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0xd
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x4
	.byte	0x4
	.byte	0x7
	.4byte	.LASF11
	.uleb128 0x6
	.4byte	0x53
	.4byte	0xb9
	.uleb128 0x7
	.4byte	0xa2
	.byte	0
	.byte	0
	.uleb128 0x5
	.4byte	0xa9
	.uleb128 0x2
	.4byte	0xb9
	.uleb128 0x6
	.4byte	0x53
	.4byte	0xd3
	.uleb128 0x7
	.4byte	0xa2
	.byte	0x1
	.byte	0
	.uleb128 0x5
	.4byte	0xc3
	.uleb128 0x2
	.4byte	0xd3
	.uleb128 0x6
	.4byte	0x53
	.4byte	0xed
	.uleb128 0x7
	.4byte	0xa2
	.byte	0x2
	.byte	0
	.uleb128 0x5
	.4byte	0xdd
	.uleb128 0x2
	.4byte	0xed
	.uleb128 0x2
	.4byte	0xed
	.uleb128 0x2
	.4byte	0xed
	.uleb128 0x2
	.4byte	0xed
	.uleb128 0x2
	.4byte	0xed
	.uleb128 0x2
	.4byte	0xed
	.uleb128 0x2
	.4byte	0xed
	.uleb128 0x2
	.4byte	0xed
	.uleb128 0x6
	.4byte	0x53
	.4byte	0x12a
	.uleb128 0x7
	.4byte	0xa2
	.byte	0x7
	.byte	0
	.uleb128 0x5
	.4byte	0x11a
	.uleb128 0x2
	.4byte	0x12a
	.uleb128 0x6
	.4byte	0x53
	.4byte	0x144
	.uleb128 0x7
	.4byte	0xa2
	.byte	0x3
	.byte	0
	.uleb128 0x5
	.4byte	0x134
	.uleb128 0x2
	.4byte	0x144
	.uleb128 0x2
	.4byte	0x144
	.uleb128 0x2
	.4byte	0x144
	.uleb128 0xe
	.2byte	0x10c
	.byte	0x3
	.byte	0xcf
	.byte	0x9
	.4byte	0x1be
	.uleb128 0x3
	.4byte	.LASF12
	.byte	0x3
	.byte	0xd1
	.byte	0x14
	.4byte	0x4e
	.byte	0
	.uleb128 0x3
	.4byte	.LASF13
	.byte	0x3
	.byte	0xd2
	.byte	0x1a
	.4byte	0xf2
	.byte	0x1
	.uleb128 0x3
	.4byte	.LASF14
	.byte	0x3
	.byte	0xd3
	.byte	0x1b
	.4byte	0x88
	.byte	0x4
	.uleb128 0x3
	.4byte	.LASF15
	.byte	0x3
	.byte	0xd4
	.byte	0x1a
	.4byte	0x1d3
	.byte	0x8
	.uleb128 0x3
	.4byte	.LASF16
	.byte	0x3
	.byte	0xd5
	.byte	0x15
	.4byte	0x1e8
	.byte	0x20
	.uleb128 0x3
	.4byte	.LASF17
	.byte	0x3
	.byte	0xd6
	.byte	0x1a
	.4byte	0x202
	.byte	0x40
	.uleb128 0x3
	.4byte	.LASF18
	.byte	0x3
	.byte	0xd7
	.byte	0x15
	.4byte	0x217
	.byte	0x80
	.byte	0
	.uleb128 0x6
	.4byte	0x53
	.4byte	0x1ce
	.uleb128 0x7
	.4byte	0xa2
	.byte	0x17
	.byte	0
	.uleb128 0x5
	.4byte	0x1be
	.uleb128 0x2
	.4byte	0x1ce
	.uleb128 0x6
	.4byte	0x83
	.4byte	0x1e8
	.uleb128 0x7
	.4byte	0xa2
	.byte	0x7
	.byte	0
	.uleb128 0x2
	.4byte	0x1d8
	.uleb128 0x6
	.4byte	0x53
	.4byte	0x1fd
	.uleb128 0x7
	.4byte	0xa2
	.byte	0x3f
	.byte	0
	.uleb128 0x5
	.4byte	0x1ed
	.uleb128 0x2
	.4byte	0x1fd
	.uleb128 0x6
	.4byte	0x83
	.4byte	0x217
	.uleb128 0x7
	.4byte	0xa2
	.byte	0x22
	.byte	0
	.uleb128 0x2
	.4byte	0x207
	.uleb128 0x8
	.4byte	.LASF19
	.byte	0x3
	.byte	0xd8
	.byte	0x3
	.4byte	0x158
	.uleb128 0xf
	.byte	0x20
	.byte	0x4
	.byte	0xc0
	.byte	0x9
	.4byte	0x2c1
	.uleb128 0x3
	.4byte	.LASF20
	.byte	0x4
	.byte	0xc2
	.byte	0x15
	.4byte	0x83
	.byte	0
	.uleb128 0x3
	.4byte	.LASF21
	.byte	0x4
	.byte	0xc3
	.byte	0x15
	.4byte	0x83
	.byte	0x4
	.uleb128 0x3
	.4byte	.LASF22
	.byte	0x4
	.byte	0xc4
	.byte	0x15
	.4byte	0x83
	.byte	0x8
	.uleb128 0x3
	.4byte	.LASF23
	.byte	0x4
	.byte	0xc5
	.byte	0x1b
	.4byte	0x88
	.byte	0xc
	.uleb128 0x3
	.4byte	.LASF24
	.byte	0x4
	.byte	0xc6
	.byte	0x14
	.4byte	0x4e
	.byte	0x10
	.uleb128 0x3
	.4byte	.LASF13
	.byte	0x4
	.byte	0xc7
	.byte	0x1a
	.4byte	0xf7
	.byte	0x11
	.uleb128 0x3
	.4byte	.LASF25
	.byte	0x4
	.byte	0xc8
	.byte	0x15
	.4byte	0x6b
	.byte	0x14
	.uleb128 0x3
	.4byte	.LASF26
	.byte	0x4
	.byte	0xc9
	.byte	0x14
	.4byte	0x4e
	.byte	0x16
	.uleb128 0x3
	.4byte	.LASF27
	.byte	0x4
	.byte	0xca
	.byte	0x14
	.4byte	0x4e
	.byte	0x17
	.uleb128 0x3
	.4byte	.LASF15
	.byte	0x4
	.byte	0xcb
	.byte	0x1a
	.4byte	0x149
	.byte	0x18
	.uleb128 0x3
	.4byte	.LASF28
	.byte	0x4
	.byte	0xcc
	.byte	0x15
	.4byte	0x83
	.byte	0x1c
	.byte	0
	.uleb128 0x8
	.4byte	.LASF29
	.byte	0x4
	.byte	0xcd
	.byte	0x3
	.4byte	0x228
	.uleb128 0xa
	.byte	0x58
	.byte	0x5
	.2byte	0x2c8
	.4byte	0x4a5
	.uleb128 0x1
	.4byte	.LASF30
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
	.4byte	0xfc
	.byte	0x1
	.uleb128 0x1
	.4byte	.LASF31
	.byte	0x5
	.2byte	0x2cc
	.byte	0x15
	.4byte	0x83
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF32
	.byte	0x5
	.2byte	0x2cd
	.byte	0x15
	.4byte	0x83
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF33
	.byte	0x5
	.2byte	0x2ce
	.byte	0x15
	.4byte	0x83
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF34
	.byte	0x5
	.2byte	0x2cf
	.byte	0x1b
	.4byte	0x88
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF35
	.byte	0x5
	.2byte	0x2d0
	.byte	0x15
	.4byte	0x6b
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF36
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
	.4byte	0xbe
	.byte	0x17
	.uleb128 0x1
	.4byte	.LASF37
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
	.4byte	0x101
	.byte	0x19
	.uleb128 0x1
	.4byte	.LASF38
	.byte	0x5
	.2byte	0x2d5
	.byte	0x15
	.4byte	0x6b
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF39
	.byte	0x5
	.2byte	0x2d6
	.byte	0x14
	.4byte	0x4e
	.byte	0x1e
	.uleb128 0x1
	.4byte	.LASF40
	.byte	0x5
	.2byte	0x2d7
	.byte	0x14
	.4byte	0x4e
	.byte	0x1f
	.uleb128 0x1
	.4byte	.LASF41
	.byte	0x5
	.2byte	0x2d8
	.byte	0x15
	.4byte	0x83
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF42
	.byte	0x5
	.2byte	0x2d9
	.byte	0x15
	.4byte	0x83
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF43
	.byte	0x5
	.2byte	0x2da
	.byte	0x1b
	.4byte	0x88
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF44
	.byte	0x5
	.2byte	0x2db
	.byte	0x1a
	.4byte	0x14e
	.byte	0x2c
	.uleb128 0x1
	.4byte	.LASF45
	.byte	0x5
	.2byte	0x2dc
	.byte	0x15
	.4byte	0x6b
	.byte	0x30
	.uleb128 0x1
	.4byte	.LASF46
	.byte	0x5
	.2byte	0x2dd
	.byte	0x1a
	.4byte	0xd8
	.byte	0x32
	.uleb128 0x1
	.4byte	.LASF47
	.byte	0x5
	.2byte	0x2de
	.byte	0x15
	.4byte	0x83
	.byte	0x34
	.uleb128 0x1
	.4byte	.LASF48
	.byte	0x5
	.2byte	0x2df
	.byte	0x15
	.4byte	0x83
	.byte	0x38
	.uleb128 0x1
	.4byte	.LASF49
	.byte	0x5
	.2byte	0x2e0
	.byte	0x14
	.4byte	0x4e
	.byte	0x3c
	.uleb128 0x1
	.4byte	.LASF50
	.byte	0x5
	.2byte	0x2e1
	.byte	0x1a
	.4byte	0x106
	.byte	0x3d
	.uleb128 0x1
	.4byte	.LASF51
	.byte	0x5
	.2byte	0x2e2
	.byte	0x14
	.4byte	0x4e
	.byte	0x40
	.uleb128 0x1
	.4byte	.LASF52
	.byte	0x5
	.2byte	0x2e3
	.byte	0x1a
	.4byte	0x115
	.byte	0x41
	.uleb128 0x1
	.4byte	.LASF53
	.byte	0x5
	.2byte	0x2e4
	.byte	0x15
	.4byte	0x83
	.byte	0x44
	.uleb128 0x1
	.4byte	.LASF54
	.byte	0x5
	.2byte	0x2e5
	.byte	0x15
	.4byte	0x83
	.byte	0x48
	.uleb128 0x1
	.4byte	.LASF55
	.byte	0x5
	.2byte	0x2e6
	.byte	0x14
	.4byte	0x4e
	.byte	0x4c
	.uleb128 0x1
	.4byte	.LASF56
	.byte	0x5
	.2byte	0x2e7
	.byte	0x1a
	.4byte	0x110
	.byte	0x4d
	.uleb128 0x1
	.4byte	.LASF57
	.byte	0x5
	.2byte	0x2e8
	.byte	0x1a
	.4byte	0x53
	.byte	0x50
	.uleb128 0x1
	.4byte	.LASF58
	.byte	0x5
	.2byte	0x2e9
	.byte	0x1a
	.4byte	0x10b
	.byte	0x51
	.uleb128 0x1
	.4byte	.LASF59
	.byte	0x5
	.2byte	0x2ea
	.byte	0x1a
	.4byte	0x53
	.byte	0x54
	.byte	0
	.uleb128 0xb
	.4byte	.LASF60
	.byte	0x5
	.2byte	0x2eb
	.4byte	0x2cd
	.uleb128 0xa
	.byte	0x30
	.byte	0x6
	.2byte	0x137
	.4byte	0x555
	.uleb128 0x1
	.4byte	.LASF61
	.byte	0x6
	.2byte	0x139
	.byte	0x15
	.4byte	0x83
	.byte	0
	.uleb128 0x1
	.4byte	.LASF62
	.byte	0x6
	.2byte	0x13a
	.byte	0x15
	.4byte	0x83
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF63
	.byte	0x6
	.2byte	0x13b
	.byte	0x15
	.4byte	0x83
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF64
	.byte	0x6
	.2byte	0x13c
	.byte	0x1b
	.4byte	0x88
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF65
	.byte	0x6
	.2byte	0x13d
	.byte	0x15
	.4byte	0x83
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF13
	.byte	0x6
	.2byte	0x13e
	.byte	0x1a
	.4byte	0x153
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF66
	.byte	0x6
	.2byte	0x13f
	.byte	0x15
	.4byte	0x83
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF67
	.byte	0x6
	.2byte	0x140
	.byte	0x15
	.4byte	0x83
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF68
	.byte	0x6
	.2byte	0x141
	.byte	0x15
	.4byte	0x83
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF15
	.byte	0x6
	.2byte	0x142
	.byte	0x1a
	.4byte	0x12f
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF69
	.byte	0x6
	.2byte	0x143
	.byte	0x15
	.4byte	0x83
	.byte	0x2c
	.byte	0
	.uleb128 0xb
	.4byte	.LASF70
	.byte	0x6
	.2byte	0x144
	.4byte	0x4b1
	.uleb128 0x4
	.byte	0x1
	.byte	0x8
	.4byte	.LASF71
	.uleb128 0x10
	.4byte	.LASF78
	.byte	0x1
	.byte	0x66
	.byte	0x6
	.4byte	.LFB84
	.4byte	.LFE84-.LFB84
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x9
	.4byte	.LASF72
	.byte	0x5b
	.4byte	.LFB83
	.4byte	.LFE83-.LFB83
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x11
	.4byte	.LASF79
	.byte	0x1
	.byte	0x3b
	.byte	0xd
	.4byte	.LFB82
	.4byte	.LFE82-.LFB82
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x5b0
	.uleb128 0x12
	.4byte	.LASF80
	.byte	0x1
	.byte	0x46
	.byte	0xd
	.4byte	0x42
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.byte	0
	.uleb128 0x9
	.4byte	.LASF73
	.byte	0x36
	.4byte	.LFB81
	.4byte	.LFE81-.LFB81
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x9
	.4byte	.LASF74
	.byte	0x30
	.4byte	.LFB80
	.4byte	.LFE80-.LFB80
	.uleb128 0x1
	.byte	0x9c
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
	.uleb128 0xd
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
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x4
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
	.uleb128 0x5
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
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
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 13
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
	.uleb128 0xc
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
	.uleb128 0xd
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
	.uleb128 0xe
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
	.uleb128 0xf
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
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
	.uleb128 0x10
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
	.uleb128 0x11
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
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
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
	.4byte	0x3c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB80
	.4byte	.LFE80-.LFB80
	.4byte	.LFB81
	.4byte	.LFE81-.LFB81
	.4byte	.LFB82
	.4byte	.LFE82-.LFB82
	.4byte	.LFB83
	.4byte	.LFE83-.LFB83
	.4byte	.LFB84
	.4byte	.LFE84-.LFB84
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
	.4byte	.LFB80
	.uleb128 .LFE80-.LFB80
	.byte	0x7
	.4byte	.LFB81
	.uleb128 .LFE81-.LFB81
	.byte	0x7
	.4byte	.LFB82
	.uleb128 .LFE82-.LFB82
	.byte	0x7
	.4byte	.LFB83
	.uleb128 .LFE83-.LFB83
	.byte	0x7
	.4byte	.LFB84
	.uleb128 .LFE84-.LFB84
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF31:
	.ascii	"OSCCTRL_INTENCLR\000"
.LASF60:
	.ascii	"oscctrl_registers_t\000"
.LASF64:
	.ascii	"SUPC_STATUS\000"
.LASF23:
	.ascii	"OSC32KCTRL_STATUS\000"
.LASF67:
	.ascii	"SUPC_VREF\000"
.LASF48:
	.ascii	"OSCCTRL_DFLLMUL\000"
.LASF74:
	.ascii	"OSCCTRL_Initialize\000"
.LASF1:
	.ascii	"short int\000"
.LASF19:
	.ascii	"gclk_registers_t\000"
.LASF63:
	.ascii	"SUPC_INTFLAG\000"
.LASF12:
	.ascii	"GCLK_CTRLA\000"
.LASF68:
	.ascii	"SUPC_VREGPLL\000"
.LASF36:
	.ascii	"OSCCTRL_CFDPRESC\000"
.LASF77:
	.ascii	"/home/sebastian/projects/ASM-60\000"
.LASF75:
	.ascii	"GNU C99 13.2.1 20231009 -mthumb -mcpu=cortex-m23 -m"
	.ascii	"float-abi=soft -march=armv8-m.base -g -std=c99 -ffu"
	.ascii	"nction-sections -fdata-sections\000"
.LASF45:
	.ascii	"OSCCTRL_DFLLCTRL\000"
.LASF13:
	.ascii	"Reserved1\000"
.LASF15:
	.ascii	"Reserved2\000"
.LASF5:
	.ascii	"uint8_t\000"
.LASF44:
	.ascii	"Reserved4\000"
.LASF33:
	.ascii	"OSCCTRL_INTFLAG\000"
.LASF50:
	.ascii	"Reserved6\000"
.LASF52:
	.ascii	"Reserved7\000"
.LASF38:
	.ascii	"OSCCTRL_DFLLULPCTRL\000"
.LASF58:
	.ascii	"Reserved9\000"
.LASF59:
	.ascii	"OSCCTRL_DPLLSTATUS\000"
.LASF43:
	.ascii	"OSCCTRL_DFLLULPSYNCBUSY\000"
.LASF29:
	.ascii	"osc32kctrl_registers_t\000"
.LASF32:
	.ascii	"OSCCTRL_INTENSET\000"
.LASF57:
	.ascii	"OSCCTRL_DPLLSYNCBUSY\000"
.LASF3:
	.ascii	"long long int\000"
.LASF2:
	.ascii	"long int\000"
.LASF65:
	.ascii	"SUPC_BOD33\000"
.LASF66:
	.ascii	"SUPC_VREG\000"
.LASF51:
	.ascii	"OSCCTRL_DPLLCTRLA\000"
.LASF54:
	.ascii	"OSCCTRL_DPLLCTRLB\000"
.LASF79:
	.ascii	"DFLL48M_Initialize\000"
.LASF41:
	.ascii	"OSCCTRL_DFLLULPDLY\000"
.LASF22:
	.ascii	"OSC32KCTRL_INTFLAG\000"
.LASF4:
	.ascii	"unsigned char\000"
.LASF37:
	.ascii	"OSCCTRL_OSC16MCTRL\000"
.LASF62:
	.ascii	"SUPC_INTENSET\000"
.LASF53:
	.ascii	"OSCCTRL_DPLLRATIO\000"
.LASF24:
	.ascii	"OSC32KCTRL_RTCCTRL\000"
.LASF0:
	.ascii	"signed char\000"
.LASF10:
	.ascii	"long long unsigned int\000"
.LASF30:
	.ascii	"OSCCTRL_EVCTRL\000"
.LASF8:
	.ascii	"uint32_t\000"
.LASF11:
	.ascii	"unsigned int\000"
.LASF27:
	.ascii	"OSC32KCTRL_EVCTRL\000"
.LASF6:
	.ascii	"uint16_t\000"
.LASF70:
	.ascii	"supc_registers_t\000"
.LASF28:
	.ascii	"OSC32KCTRL_OSCULP32K\000"
.LASF7:
	.ascii	"short unsigned int\000"
.LASF20:
	.ascii	"OSC32KCTRL_INTENCLR\000"
.LASF61:
	.ascii	"SUPC_INTENCLR\000"
.LASF71:
	.ascii	"char\000"
.LASF14:
	.ascii	"GCLK_SYNCBUSY\000"
.LASF18:
	.ascii	"GCLK_PCHCTRL\000"
.LASF49:
	.ascii	"OSCCTRL_DFLLSYNC\000"
.LASF78:
	.ascii	"CLOCK_Initialize\000"
.LASF25:
	.ascii	"OSC32KCTRL_XOSC32K\000"
.LASF76:
	.ascii	"driver/plib_clock.c\000"
.LASF80:
	.ascii	"calibCoarse\000"
.LASF47:
	.ascii	"OSCCTRL_DFLLVAL\000"
.LASF69:
	.ascii	"SUPC_EVCTRL\000"
.LASF9:
	.ascii	"long unsigned int\000"
.LASF17:
	.ascii	"Reserved3\000"
.LASF35:
	.ascii	"OSCCTRL_XOSCCTRL\000"
.LASF46:
	.ascii	"Reserved5\000"
.LASF56:
	.ascii	"Reserved8\000"
.LASF42:
	.ascii	"OSCCTRL_DFLLULPRATIO\000"
.LASF26:
	.ascii	"OSC32KCTRL_CFDCTRL\000"
.LASF55:
	.ascii	"OSCCTRL_DPLLPRESC\000"
.LASF39:
	.ascii	"OSCCTRL_DFLLULPDITHER\000"
.LASF16:
	.ascii	"GCLK_GENCTRL\000"
.LASF72:
	.ascii	"GCLK0_Initialize\000"
.LASF21:
	.ascii	"OSC32KCTRL_INTENSET\000"
.LASF73:
	.ascii	"OSC32KCTRL_Initialize\000"
.LASF40:
	.ascii	"OSCCTRL_DFLLULPRREQ\000"
.LASF34:
	.ascii	"OSCCTRL_STATUS\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
