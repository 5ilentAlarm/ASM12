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
	.section	.text.initialize_led,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	initialize_led, %function
initialize_led:
.LFB88:
	.loc 1 8 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ main.c:9:     PM_ConfigurePerformanceLevel(PLCFG_PLSEL2);
	.loc 1 9 5
	movs	r0, #2	@,
	bl	PM_ConfigurePerformanceLevel		@
@ main.c:12:     OSCCTRL_REGS->OSCCTRL_OSC16MCTRL |= (3 << 2);
	.loc 1 12 39
	movw	r3, #4096	@ _1,
	movt	r3, 16384	@ _1,
	ldrb	r3, [r3, #24]	@ tmp131,
	uxtb	r2, r3	@ _2, tmp131
	movw	r3, #4096	@ _3,
	movt	r3, 16384	@ _3,
@ main.c:12:     OSCCTRL_REGS->OSCCTRL_OSC16MCTRL |= (3 << 2);
	.loc 1 12 60
	movs	r1, #12	@ tmp133,
	orrs	r2, r1	@ tmp132, tmp133
	uxtb	r2, r2	@ _4, tmp132
	strb	r2, [r3, #24]	@ tmp134, _3->OSCCTRL_OSC16MCTRL
@ main.c:14:     PORT_REGS->GROUP[0].PORT_DIR = 0x3U; /* Set PA0 and PA1 to output */
	.loc 1 14 36
	movw	r3, #12288	@ _5,
	movt	r3, 16384	@ _5,
@ main.c:14:     PORT_REGS->GROUP[0].PORT_DIR = 0x3U; /* Set PA0 and PA1 to output */
	.loc 1 14 56
	movs	r2, #3	@ tmp135,
	str	r2, [r3]	@ tmp135, _5->GROUP[0].PORT_DIR
@ main.c:15:     PORT_REGS->GROUP[0].PORT_PINCFG[0] |= (1 << 6); /* Set drive strength */
	.loc 1 15 36
	movw	r3, #12288	@ _6,
	movt	r3, 16384	@ _6,
@ main.c:15:     PORT_REGS->GROUP[0].PORT_PINCFG[0] |= (1 << 6); /* Set drive strength */
	.loc 1 15 58
	movs	r2, #64	@ tmp136,
	ldrb	r3, [r3, r2]	@ tmp138,
	uxtb	r2, r3	@ _7, tmp138
@ main.c:15:     PORT_REGS->GROUP[0].PORT_PINCFG[0] |= (1 << 6); /* Set drive strength */
	.loc 1 15 36
	movw	r3, #12288	@ _8,
	movt	r3, 16384	@ _8,
@ main.c:15:     PORT_REGS->GROUP[0].PORT_PINCFG[0] |= (1 << 6); /* Set drive strength */
	.loc 1 15 62
	movs	r1, #64	@ tmp140,
	orrs	r2, r1	@ tmp139, tmp140
	uxtb	r1, r2	@ _9, tmp139
	movs	r2, #64	@ tmp141,
	strb	r1, [r3, r2]	@ tmp142, _8->GROUP[0].PORT_PINCFG[0]
@ main.c:16:     PORT_REGS->GROUP[0].PORT_PINCFG[1] |= (1 << 6); /* Set drive strength */
	.loc 1 16 36
	movw	r3, #12288	@ _10,
	movt	r3, 16384	@ _10,
@ main.c:16:     PORT_REGS->GROUP[0].PORT_PINCFG[1] |= (1 << 6); /* Set drive strength */
	.loc 1 16 58
	movs	r2, #65	@ tmp143,
	ldrb	r3, [r3, r2]	@ tmp145,
	uxtb	r2, r3	@ _11, tmp145
@ main.c:16:     PORT_REGS->GROUP[0].PORT_PINCFG[1] |= (1 << 6); /* Set drive strength */
	.loc 1 16 36
	movw	r3, #12288	@ _12,
	movt	r3, 16384	@ _12,
@ main.c:16:     PORT_REGS->GROUP[0].PORT_PINCFG[1] |= (1 << 6); /* Set drive strength */
	.loc 1 16 62
	movs	r1, #64	@ tmp147,
	orrs	r2, r1	@ tmp146, tmp147
	uxtb	r1, r2	@ _13, tmp146
	movs	r2, #65	@ tmp148,
	strb	r1, [r3, r2]	@ tmp149, _12->GROUP[0].PORT_PINCFG[1]
@ main.c:17:     PORT_REGS->GROUP[0].PORT_PMUX[0] = 0x0U;
	.loc 1 17 36
	movw	r3, #12288	@ _14,
	movt	r3, 16384	@ _14,
@ main.c:17:     PORT_REGS->GROUP[0].PORT_PMUX[0] = 0x0U;
	.loc 1 17 60
	movs	r2, #48	@ tmp150,
	movs	r1, #0	@ tmp151,
	strb	r1, [r3, r2]	@ tmp152, _14->GROUP[0].PORT_PMUX[0]
@ main.c:18:     PORT_REGS->GROUP[0].PORT_PMUX[1] = 0x0U;
	.loc 1 18 36
	movw	r3, #12288	@ _15,
	movt	r3, 16384	@ _15,
@ main.c:18:     PORT_REGS->GROUP[0].PORT_PMUX[1] = 0x0U;
	.loc 1 18 60
	movs	r2, #49	@ tmp153,
	movs	r1, #0	@ tmp154,
	strb	r1, [r3, r2]	@ tmp155, _15->GROUP[0].PORT_PMUX[1]
@ main.c:19:     PORT_REGS->GROUP[0].PORT_OUT = 0x03;
	.loc 1 19 36
	movw	r3, #12288	@ _16,
	movt	r3, 16384	@ _16,
@ main.c:19:     PORT_REGS->GROUP[0].PORT_OUT = 0x03;
	.loc 1 19 56
	movs	r2, #3	@ tmp156,
	str	r2, [r3, #16]	@ tmp156, _16->GROUP[0].PORT_OUT
@ main.c:20: }
	.loc 1 20 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE88:
	.size	initialize_led, .-initialize_led
	.section	.text.main,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.code	16
	.thumb_func
	.type	main, %function
main:
.LFB89:
	.loc 1 23 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ main.c:25:     SYSTICK_TimerInitialize();
	.loc 1 25 5
	bl	SYSTICK_TimerInitialize		@
@ main.c:26:     SYSTICK_TimerStart();
	.loc 1 26 5
	bl	SYSTICK_TimerStart		@
@ main.c:31:     initialize_led();
	.loc 1 31 5
	bl	initialize_led		@
.L3:
@ main.c:35:         PORT_REGS->GROUP[0].PORT_OUT = 0x00;
	.loc 1 35 40
	movw	r3, #12288	@ _1,
	movt	r3, 16384	@ _1,
@ main.c:35:         PORT_REGS->GROUP[0].PORT_OUT = 0x00;
	.loc 1 35 60
	movs	r2, #0	@ tmp117,
	str	r2, [r3, #16]	@ tmp117, _1->GROUP[0].PORT_OUT
@ main.c:36:         SYSTICK_DelayMs(1000);
	.loc 1 36 9
	movw	r0, #1000	@,
	bl	SYSTICK_DelayMs		@
@ main.c:37:         PORT_REGS->GROUP[0].PORT_OUT = 0x03;
	.loc 1 37 40
	movw	r3, #12288	@ _2,
	movt	r3, 16384	@ _2,
@ main.c:37:         PORT_REGS->GROUP[0].PORT_OUT = 0x03;
	.loc 1 37 60
	movs	r2, #3	@ tmp118,
	str	r2, [r3, #16]	@ tmp118, _2->GROUP[0].PORT_OUT
@ main.c:38:         SYSTICK_DelayMs(1000);
	.loc 1 38 9 discriminator 1
	movw	r0, #1000	@,
	bl	SYSTICK_DelayMs		@
@ main.c:35:         PORT_REGS->GROUP[0].PORT_OUT = 0x00;
	.loc 1 35 60
	nop	
	b	.L3		@
	.cfi_endproc
.LFE89:
	.size	main, .-main
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "driver/component/oscctrl.h"
	.file 4 "driver/component/port.h"
	.file 5 "driver/plib_pm.h"
	.file 6 "driver/plib_systick.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x4fe
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0xd
	.4byte	.LASF70
	.byte	0xc
	.4byte	.LASF71
	.4byte	.LASF72
	.4byte	.LLRL0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x3
	.byte	0x1
	.byte	0x6
	.4byte	.LASF0
	.uleb128 0x3
	.byte	0x2
	.byte	0x5
	.4byte	.LASF1
	.uleb128 0x3
	.byte	0x4
	.byte	0x5
	.4byte	.LASF2
	.uleb128 0x3
	.byte	0x8
	.byte	0x5
	.4byte	.LASF3
	.uleb128 0x7
	.4byte	.LASF5
	.byte	0x2
	.byte	0x2e
	.byte	0x17
	.4byte	0x58
	.uleb128 0x2
	.4byte	0x42
	.uleb128 0x6
	.4byte	0x4e
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF4
	.uleb128 0x7
	.4byte	.LASF6
	.byte	0x2
	.byte	0x31
	.byte	0x1c
	.4byte	0x70
	.uleb128 0x2
	.4byte	0x5f
	.uleb128 0x3
	.byte	0x2
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x7
	.4byte	.LASF8
	.byte	0x2
	.byte	0x34
	.byte	0x1b
	.4byte	0x8d
	.uleb128 0x2
	.4byte	0x77
	.uleb128 0x6
	.4byte	0x83
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF9
	.uleb128 0x3
	.byte	0x8
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0xe
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF11
	.uleb128 0x4
	.4byte	0x53
	.4byte	0xb9
	.uleb128 0x5
	.4byte	0xa2
	.byte	0
	.byte	0
	.uleb128 0x6
	.4byte	0xa9
	.uleb128 0x2
	.4byte	0xb9
	.uleb128 0x4
	.4byte	0x53
	.4byte	0xd3
	.uleb128 0x5
	.4byte	0xa2
	.byte	0x1
	.byte	0
	.uleb128 0x6
	.4byte	0xc3
	.uleb128 0x2
	.4byte	0xd3
	.uleb128 0x4
	.4byte	0x53
	.4byte	0xed
	.uleb128 0x5
	.4byte	0xa2
	.byte	0x2
	.byte	0
	.uleb128 0x6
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
	.uleb128 0x4
	.4byte	0x53
	.4byte	0x120
	.uleb128 0x5
	.4byte	0xa2
	.byte	0x3
	.byte	0
	.uleb128 0x6
	.4byte	0x110
	.uleb128 0x2
	.4byte	0x120
	.uleb128 0x9
	.byte	0x58
	.byte	0x3
	.2byte	0x2c8
	.4byte	0x302
	.uleb128 0x1
	.4byte	.LASF12
	.byte	0x3
	.2byte	0x2ca
	.byte	0x14
	.4byte	0x4e
	.byte	0
	.uleb128 0x1
	.4byte	.LASF13
	.byte	0x3
	.2byte	0x2cb
	.byte	0x1a
	.4byte	0xf2
	.byte	0x1
	.uleb128 0x1
	.4byte	.LASF14
	.byte	0x3
	.2byte	0x2cc
	.byte	0x15
	.4byte	0x83
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF15
	.byte	0x3
	.2byte	0x2cd
	.byte	0x15
	.4byte	0x83
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF16
	.byte	0x3
	.2byte	0x2ce
	.byte	0x15
	.4byte	0x83
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF17
	.byte	0x3
	.2byte	0x2cf
	.byte	0x1b
	.4byte	0x88
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF18
	.byte	0x3
	.2byte	0x2d0
	.byte	0x15
	.4byte	0x6b
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF19
	.byte	0x3
	.2byte	0x2d1
	.byte	0x14
	.4byte	0x4e
	.byte	0x16
	.uleb128 0x1
	.4byte	.LASF20
	.byte	0x3
	.2byte	0x2d2
	.byte	0x1a
	.4byte	0xbe
	.byte	0x17
	.uleb128 0x1
	.4byte	.LASF21
	.byte	0x3
	.2byte	0x2d3
	.byte	0x14
	.4byte	0x4e
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF22
	.byte	0x3
	.2byte	0x2d4
	.byte	0x1a
	.4byte	0xf7
	.byte	0x19
	.uleb128 0x1
	.4byte	.LASF23
	.byte	0x3
	.2byte	0x2d5
	.byte	0x15
	.4byte	0x6b
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF24
	.byte	0x3
	.2byte	0x2d6
	.byte	0x14
	.4byte	0x4e
	.byte	0x1e
	.uleb128 0x1
	.4byte	.LASF25
	.byte	0x3
	.2byte	0x2d7
	.byte	0x14
	.4byte	0x4e
	.byte	0x1f
	.uleb128 0x1
	.4byte	.LASF26
	.byte	0x3
	.2byte	0x2d8
	.byte	0x15
	.4byte	0x83
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF27
	.byte	0x3
	.2byte	0x2d9
	.byte	0x15
	.4byte	0x83
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF28
	.byte	0x3
	.2byte	0x2da
	.byte	0x1b
	.4byte	0x88
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF29
	.byte	0x3
	.2byte	0x2db
	.byte	0x1a
	.4byte	0x125
	.byte	0x2c
	.uleb128 0x1
	.4byte	.LASF30
	.byte	0x3
	.2byte	0x2dc
	.byte	0x15
	.4byte	0x6b
	.byte	0x30
	.uleb128 0x1
	.4byte	.LASF31
	.byte	0x3
	.2byte	0x2dd
	.byte	0x1a
	.4byte	0xd8
	.byte	0x32
	.uleb128 0x1
	.4byte	.LASF32
	.byte	0x3
	.2byte	0x2de
	.byte	0x15
	.4byte	0x83
	.byte	0x34
	.uleb128 0x1
	.4byte	.LASF33
	.byte	0x3
	.2byte	0x2df
	.byte	0x15
	.4byte	0x83
	.byte	0x38
	.uleb128 0x1
	.4byte	.LASF34
	.byte	0x3
	.2byte	0x2e0
	.byte	0x14
	.4byte	0x4e
	.byte	0x3c
	.uleb128 0x1
	.4byte	.LASF35
	.byte	0x3
	.2byte	0x2e1
	.byte	0x1a
	.4byte	0xfc
	.byte	0x3d
	.uleb128 0x1
	.4byte	.LASF36
	.byte	0x3
	.2byte	0x2e2
	.byte	0x14
	.4byte	0x4e
	.byte	0x40
	.uleb128 0x1
	.4byte	.LASF37
	.byte	0x3
	.2byte	0x2e3
	.byte	0x1a
	.4byte	0x10b
	.byte	0x41
	.uleb128 0x1
	.4byte	.LASF38
	.byte	0x3
	.2byte	0x2e4
	.byte	0x15
	.4byte	0x83
	.byte	0x44
	.uleb128 0x1
	.4byte	.LASF39
	.byte	0x3
	.2byte	0x2e5
	.byte	0x15
	.4byte	0x83
	.byte	0x48
	.uleb128 0x1
	.4byte	.LASF40
	.byte	0x3
	.2byte	0x2e6
	.byte	0x14
	.4byte	0x4e
	.byte	0x4c
	.uleb128 0x1
	.4byte	.LASF41
	.byte	0x3
	.2byte	0x2e7
	.byte	0x1a
	.4byte	0x106
	.byte	0x4d
	.uleb128 0x1
	.4byte	.LASF42
	.byte	0x3
	.2byte	0x2e8
	.byte	0x1a
	.4byte	0x53
	.byte	0x50
	.uleb128 0x1
	.4byte	.LASF43
	.byte	0x3
	.2byte	0x2e9
	.byte	0x1a
	.4byte	0x101
	.byte	0x51
	.uleb128 0x1
	.4byte	.LASF44
	.byte	0x3
	.2byte	0x2ea
	.byte	0x1a
	.4byte	0x53
	.byte	0x54
	.byte	0
	.uleb128 0x8
	.4byte	.LASF45
	.byte	0x3
	.2byte	0x2eb
	.4byte	0x12a
	.uleb128 0x9
	.byte	0x80
	.byte	0x4
	.2byte	0x151
	.4byte	0x3ea
	.uleb128 0x1
	.4byte	.LASF46
	.byte	0x4
	.2byte	0x153
	.byte	0x15
	.4byte	0x83
	.byte	0
	.uleb128 0x1
	.4byte	.LASF47
	.byte	0x4
	.2byte	0x154
	.byte	0x15
	.4byte	0x83
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF48
	.byte	0x4
	.2byte	0x155
	.byte	0x15
	.4byte	0x83
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF49
	.byte	0x4
	.2byte	0x156
	.byte	0x15
	.4byte	0x83
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF50
	.byte	0x4
	.2byte	0x157
	.byte	0x15
	.4byte	0x83
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF51
	.byte	0x4
	.2byte	0x158
	.byte	0x15
	.4byte	0x83
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF52
	.byte	0x4
	.2byte	0x159
	.byte	0x15
	.4byte	0x83
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF53
	.byte	0x4
	.2byte	0x15a
	.byte	0x15
	.4byte	0x83
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF54
	.byte	0x4
	.2byte	0x15b
	.byte	0x1b
	.4byte	0x88
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF55
	.byte	0x4
	.2byte	0x15c
	.byte	0x15
	.4byte	0x83
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF56
	.byte	0x4
	.2byte	0x15d
	.byte	0x15
	.4byte	0x83
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF57
	.byte	0x4
	.2byte	0x15e
	.byte	0x15
	.4byte	0x83
	.byte	0x2c
	.uleb128 0x1
	.4byte	.LASF58
	.byte	0x4
	.2byte	0x15f
	.byte	0x14
	.4byte	0x3fa
	.byte	0x30
	.uleb128 0x1
	.4byte	.LASF59
	.byte	0x4
	.2byte	0x160
	.byte	0x14
	.4byte	0x40f
	.byte	0x40
	.uleb128 0x1
	.4byte	.LASF13
	.byte	0x4
	.2byte	0x161
	.byte	0x1a
	.4byte	0x429
	.byte	0x60
	.byte	0
	.uleb128 0x4
	.4byte	0x4e
	.4byte	0x3fa
	.uleb128 0x5
	.4byte	0xa2
	.byte	0xf
	.byte	0
	.uleb128 0x2
	.4byte	0x3ea
	.uleb128 0x4
	.4byte	0x4e
	.4byte	0x40f
	.uleb128 0x5
	.4byte	0xa2
	.byte	0x1f
	.byte	0
	.uleb128 0x2
	.4byte	0x3ff
	.uleb128 0x4
	.4byte	0x53
	.4byte	0x424
	.uleb128 0x5
	.4byte	0xa2
	.byte	0x1f
	.byte	0
	.uleb128 0x6
	.4byte	0x414
	.uleb128 0x2
	.4byte	0x424
	.uleb128 0x8
	.4byte	.LASF60
	.byte	0x4
	.2byte	0x162
	.4byte	0x30e
	.uleb128 0xf
	.2byte	0x180
	.byte	0x4
	.2byte	0x167
	.byte	0x9
	.4byte	0x454
	.uleb128 0x1
	.4byte	.LASF61
	.byte	0x4
	.2byte	0x169
	.byte	0x20
	.4byte	0x454
	.byte	0
	.byte	0
	.uleb128 0x4
	.4byte	0x42e
	.4byte	0x464
	.uleb128 0x5
	.4byte	0xa2
	.byte	0x2
	.byte	0
	.uleb128 0x8
	.4byte	.LASF62
	.byte	0x4
	.2byte	0x16a
	.4byte	0x43a
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF63
	.uleb128 0x10
	.byte	0x7
	.byte	0x1
	.4byte	0x58
	.byte	0x5
	.byte	0x53
	.byte	0x1
	.4byte	0x492
	.uleb128 0xa
	.4byte	.LASF64
	.byte	0
	.uleb128 0xa
	.4byte	.LASF65
	.byte	0x2
	.byte	0
	.uleb128 0x7
	.4byte	.LASF66
	.byte	0x5
	.byte	0x56
	.byte	0x2
	.4byte	0x477
	.uleb128 0x11
	.4byte	.LASF73
	.byte	0x6
	.byte	0x56
	.byte	0x6
	.4byte	0x4b0
	.uleb128 0xb
	.4byte	0x77
	.byte	0
	.uleb128 0xc
	.4byte	.LASF67
	.byte	0x50
	.uleb128 0xc
	.4byte	.LASF68
	.byte	0x4e
	.uleb128 0x12
	.4byte	.LASF74
	.byte	0x5
	.byte	0x58
	.byte	0x5
	.4byte	0x4d2
	.4byte	0x4d2
	.uleb128 0xb
	.4byte	0x492
	.byte	0
	.uleb128 0x3
	.byte	0x1
	.byte	0x2
	.4byte	.LASF69
	.uleb128 0x13
	.4byte	.LASF75
	.byte	0x1
	.byte	0x16
	.byte	0x5
	.4byte	0x9b
	.4byte	.LFB89
	.4byte	.LFE89-.LFB89
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x14
	.4byte	.LASF76
	.byte	0x1
	.byte	0x7
	.byte	0xd
	.4byte	.LFB88
	.4byte	.LFE88-.LFB88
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
	.uleb128 0x4
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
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
	.uleb128 0x8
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
	.uleb128 0x9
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
	.uleb128 0xa
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 6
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
	.uleb128 0xd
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
	.uleb128 0xe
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
	.uleb128 0xf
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
	.uleb128 0x10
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
	.uleb128 0x11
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
	.uleb128 0x12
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
	.uleb128 0x13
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
	.uleb128 0x14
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
	.byte	0
	.section	.debug_aranges,"",%progbits
	.4byte	0x24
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
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF14:
	.ascii	"OSCCTRL_INTENCLR\000"
.LASF8:
	.ascii	"uint32_t\000"
.LASF45:
	.ascii	"oscctrl_registers_t\000"
.LASF61:
	.ascii	"GROUP\000"
.LASF33:
	.ascii	"OSCCTRL_DFLLMUL\000"
.LASF53:
	.ascii	"PORT_OUTTGL\000"
.LASF1:
	.ascii	"short int\000"
.LASF68:
	.ascii	"SYSTICK_TimerInitialize\000"
.LASF66:
	.ascii	"PLCFG_PLSEL\000"
.LASF75:
	.ascii	"main\000"
.LASF64:
	.ascii	"PLCFG_PLSEL0\000"
.LASF65:
	.ascii	"PLCFG_PLSEL2\000"
.LASF19:
	.ascii	"OSCCTRL_CFDPRESC\000"
.LASF72:
	.ascii	"/home/sebastian/projects/ASM-60\000"
.LASF70:
	.ascii	"GNU C99 13.2.1 20231009 -mthumb -mcpu=cortex-m23 -m"
	.ascii	"float-abi=soft -march=armv8-m.base -g -std=c99 -ffu"
	.ascii	"nction-sections -fdata-sections\000"
.LASF30:
	.ascii	"OSCCTRL_DFLLCTRL\000"
.LASF13:
	.ascii	"Reserved1\000"
.LASF20:
	.ascii	"Reserved2\000"
.LASF5:
	.ascii	"uint8_t\000"
.LASF29:
	.ascii	"Reserved4\000"
.LASF16:
	.ascii	"OSCCTRL_INTFLAG\000"
.LASF47:
	.ascii	"PORT_DIRCLR\000"
.LASF37:
	.ascii	"Reserved7\000"
.LASF23:
	.ascii	"OSCCTRL_DFLLULPCTRL\000"
.LASF43:
	.ascii	"Reserved9\000"
.LASF59:
	.ascii	"PORT_PINCFG\000"
.LASF44:
	.ascii	"OSCCTRL_DPLLSTATUS\000"
.LASF28:
	.ascii	"OSCCTRL_DFLLULPSYNCBUSY\000"
.LASF15:
	.ascii	"OSCCTRL_INTENSET\000"
.LASF42:
	.ascii	"OSCCTRL_DPLLSYNCBUSY\000"
.LASF3:
	.ascii	"long long int\000"
.LASF76:
	.ascii	"initialize_led\000"
.LASF2:
	.ascii	"long int\000"
.LASF51:
	.ascii	"PORT_OUTCLR\000"
.LASF36:
	.ascii	"OSCCTRL_DPLLCTRLA\000"
.LASF39:
	.ascii	"OSCCTRL_DPLLCTRLB\000"
.LASF50:
	.ascii	"PORT_OUT\000"
.LASF12:
	.ascii	"OSCCTRL_EVCTRL\000"
.LASF26:
	.ascii	"OSCCTRL_DFLLULPDLY\000"
.LASF56:
	.ascii	"PORT_WRCONFIG\000"
.LASF4:
	.ascii	"unsigned char\000"
.LASF21:
	.ascii	"OSCCTRL_OSC16MCTRL\000"
.LASF62:
	.ascii	"port_registers_t\000"
.LASF38:
	.ascii	"OSCCTRL_DPLLRATIO\000"
.LASF0:
	.ascii	"signed char\000"
.LASF10:
	.ascii	"long long unsigned int\000"
.LASF57:
	.ascii	"PORT_EVCTRL\000"
.LASF48:
	.ascii	"PORT_DIRSET\000"
.LASF11:
	.ascii	"unsigned int\000"
.LASF6:
	.ascii	"uint16_t\000"
.LASF46:
	.ascii	"PORT_DIR\000"
.LASF7:
	.ascii	"short unsigned int\000"
.LASF63:
	.ascii	"char\000"
.LASF34:
	.ascii	"OSCCTRL_DFLLSYNC\000"
.LASF69:
	.ascii	"_Bool\000"
.LASF52:
	.ascii	"PORT_OUTSET\000"
.LASF32:
	.ascii	"OSCCTRL_DFLLVAL\000"
.LASF55:
	.ascii	"PORT_CTRL\000"
.LASF54:
	.ascii	"PORT_IN\000"
.LASF58:
	.ascii	"PORT_PMUX\000"
.LASF71:
	.ascii	"main.c\000"
.LASF9:
	.ascii	"long unsigned int\000"
.LASF22:
	.ascii	"Reserved3\000"
.LASF18:
	.ascii	"OSCCTRL_XOSCCTRL\000"
.LASF31:
	.ascii	"Reserved5\000"
.LASF35:
	.ascii	"Reserved6\000"
.LASF41:
	.ascii	"Reserved8\000"
.LASF27:
	.ascii	"OSCCTRL_DFLLULPRATIO\000"
.LASF40:
	.ascii	"OSCCTRL_DPLLPRESC\000"
.LASF24:
	.ascii	"OSCCTRL_DFLLULPDITHER\000"
.LASF60:
	.ascii	"port_group_registers_t\000"
.LASF25:
	.ascii	"OSCCTRL_DFLLULPRREQ\000"
.LASF49:
	.ascii	"PORT_DIRTGL\000"
.LASF67:
	.ascii	"SYSTICK_TimerStart\000"
.LASF73:
	.ascii	"SYSTICK_DelayMs\000"
.LASF17:
	.ascii	"OSCCTRL_STATUS\000"
.LASF74:
	.ascii	"PM_ConfigurePerformanceLevel\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
