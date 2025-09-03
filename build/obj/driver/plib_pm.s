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
	.file	"plib_pm.c"
@ GNU C99 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mthumb -mcpu=cortex-m23 -mfloat-abi=soft -march=armv8-m.base -g -std=c99 -ffunction-sections -fdata-sections
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "driver/plib_pm.c"
	.section	.text.PM_Initialize,"ax",%progbits
	.align	1
	.global	PM_Initialize
	.syntax unified
	.code	16
	.thumb_func
	.type	PM_Initialize, %function
PM_Initialize:
.LFB80:
	.loc 1 59 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_pm.c:61:     PM_REGS->PM_STDBYCFG = (uint16_t)(PM_STDBYCFG_VREGSMOD(0UL));
	.loc 1 61 34
	movw	r3, #1024	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_pm.c:61:     PM_REGS->PM_STDBYCFG = (uint16_t)(PM_STDBYCFG_VREGSMOD(0UL));
	.loc 1 61 48
	movs	r2, #0	@ tmp128,
	strh	r2, [r3, #8]	@ tmp129, _1->PM_STDBYCFG
@ driver/plib_pm.c:64:     PM_REGS->PM_INTFLAG |= (uint8_t)PM_INTENCLR_PLRDY_Msk;
	.loc 1 64 34
	movw	r3, #1024	@ _2,
	movt	r3, 16384	@ _2,
	ldrb	r3, [r3, #6]	@ tmp131,
	uxtb	r2, r3	@ _3, tmp131
	movw	r3, #1024	@ _4,
	movt	r3, 16384	@ _4,
@ driver/plib_pm.c:64:     PM_REGS->PM_INTFLAG |= (uint8_t)PM_INTENCLR_PLRDY_Msk;
	.loc 1 64 47
	movs	r1, #1	@ tmp133,
	orrs	r2, r1	@ tmp132, tmp133
	uxtb	r2, r2	@ _5, tmp132
	strb	r2, [r3, #6]	@ tmp134, _4->PM_INTFLAG
@ driver/plib_pm.c:66:     if ((PM_REGS->PM_PLCFG & PM_PLCFG_PLSEL_Msk) != PM_PLCFG_PLSEL_PL2)
	.loc 1 66 39
	movw	r3, #1024	@ _6,
	movt	r3, 16384	@ _6,
	ldrb	r3, [r3, #2]	@ tmp136,
	uxtb	r3, r3	@ _7, tmp136
@ driver/plib_pm.c:66:     if ((PM_REGS->PM_PLCFG & PM_PLCFG_PLSEL_Msk) != PM_PLCFG_PLSEL_PL2)
	.loc 1 66 50
	movs	r2, r3	@ _8, _7
	movs	r3, #3	@ tmp137,
	ands	r3, r2	@ _9, _8
@ driver/plib_pm.c:66:     if ((PM_REGS->PM_PLCFG & PM_PLCFG_PLSEL_Msk) != PM_PLCFG_PLSEL_PL2)
	.loc 1 66 8
	cmp	r3, #2	@ _9,
	beq	.L4		@,
@ driver/plib_pm.c:69:         PM_REGS->PM_PLCFG = (uint8_t)PM_PLCFG_PLSEL_PL2;
	.loc 1 69 38
	movw	r3, #1024	@ _10,
	movt	r3, 16384	@ _10,
@ driver/plib_pm.c:69:         PM_REGS->PM_PLCFG = (uint8_t)PM_PLCFG_PLSEL_PL2;
	.loc 1 69 49
	movs	r2, #2	@ tmp138,
	strb	r2, [r3, #2]	@ tmp139, _10->PM_PLCFG
@ driver/plib_pm.c:71:         while((PM_REGS->PM_INTFLAG & PM_INTFLAG_PLRDY_Msk) == 0U)
	.loc 1 71 14
	nop	
.L3:
@ driver/plib_pm.c:71:         while((PM_REGS->PM_INTFLAG & PM_INTFLAG_PLRDY_Msk) == 0U)
	.loc 1 71 45 discriminator 1
	movw	r3, #1024	@ _11,
	movt	r3, 16384	@ _11,
	ldrb	r3, [r3, #6]	@ tmp141,
	uxtb	r3, r3	@ _12, tmp141
@ driver/plib_pm.c:71:         while((PM_REGS->PM_INTFLAG & PM_INTFLAG_PLRDY_Msk) == 0U)
	.loc 1 71 58 discriminator 1
	movs	r2, r3	@ _13, _12
	movs	r3, #1	@ tmp142,
	ands	r3, r2	@ _14, _13
@ driver/plib_pm.c:71:         while((PM_REGS->PM_INTFLAG & PM_INTFLAG_PLRDY_Msk) == 0U)
	.loc 1 71 98 discriminator 1
	cmp	r3, #0	@ _14
	beq	.L3		@,
.L4:
@ driver/plib_pm.c:76: }
	.loc 1 76 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE80:
	.size	PM_Initialize, .-PM_Initialize
	.section	.text.PM_IdleModeEnter,"ax",%progbits
	.align	1
	.global	PM_IdleModeEnter
	.syntax unified
	.code	16
	.thumb_func
	.type	PM_IdleModeEnter, %function
PM_IdleModeEnter:
.LFB81:
	.loc 1 79 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_pm.c:81:     PM_REGS->PM_SLEEPCFG = (uint8_t)PM_SLEEPCFG_SLEEPMODE_IDLE_Val;
	.loc 1 81 34
	movw	r3, #1024	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_pm.c:81:     PM_REGS->PM_SLEEPCFG = (uint8_t)PM_SLEEPCFG_SLEEPMODE_IDLE_Val;
	.loc 1 81 48
	movs	r2, #2	@ tmp119,
	strb	r2, [r3, #1]	@ tmp120, _1->PM_SLEEPCFG
@ driver/plib_pm.c:83:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_IDLE_Val) == 0U)
	.loc 1 83 11
	nop	
.L6:
@ driver/plib_pm.c:83:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_IDLE_Val) == 0U)
	.loc 1 83 42 discriminator 1
	movw	r3, #1024	@ _2,
	movt	r3, 16384	@ _2,
	ldrb	r3, [r3, #1]	@ tmp122,
	uxtb	r3, r3	@ _3, tmp122
@ driver/plib_pm.c:83:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_IDLE_Val) == 0U)
	.loc 1 83 56 discriminator 1
	movs	r2, r3	@ _4, _3
	movs	r3, #2	@ tmp123,
	ands	r3, r2	@ _5, _4
@ driver/plib_pm.c:83:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_IDLE_Val) == 0U)
	.loc 1 83 76 discriminator 1
	cmp	r3, #0	@ _5
	beq	.L6		@,
@ driver/plib_pm.c:88:     __WFI();
	.loc 1 88 5
	.syntax divided
@ 88 "driver/plib_pm.c" 1
	wfi	
@ 0 "" 2
@ driver/plib_pm.c:89: }
	.loc 1 89 1
	.thumb
	.syntax unified
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE81:
	.size	PM_IdleModeEnter, .-PM_IdleModeEnter
	.section	.text.PM_StandbyModeEnter,"ax",%progbits
	.align	1
	.global	PM_StandbyModeEnter
	.syntax unified
	.code	16
	.thumb_func
	.type	PM_StandbyModeEnter, %function
PM_StandbyModeEnter:
.LFB82:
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
@ driver/plib_pm.c:94:     PM_REGS->PM_SLEEPCFG = (uint8_t)PM_SLEEPCFG_SLEEPMODE_STANDBY_Val;
	.loc 1 94 34
	movw	r3, #1024	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_pm.c:94:     PM_REGS->PM_SLEEPCFG = (uint8_t)PM_SLEEPCFG_SLEEPMODE_STANDBY_Val;
	.loc 1 94 48
	movs	r2, #4	@ tmp119,
	strb	r2, [r3, #1]	@ tmp120, _1->PM_SLEEPCFG
@ driver/plib_pm.c:96:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_STANDBY_Val) == 0U)
	.loc 1 96 11
	nop	
.L8:
@ driver/plib_pm.c:96:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_STANDBY_Val) == 0U)
	.loc 1 96 42 discriminator 1
	movw	r3, #1024	@ _2,
	movt	r3, 16384	@ _2,
	ldrb	r3, [r3, #1]	@ tmp122,
	uxtb	r3, r3	@ _3, tmp122
@ driver/plib_pm.c:96:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_STANDBY_Val) == 0U)
	.loc 1 96 56 discriminator 1
	movs	r2, r3	@ _4, _3
	movs	r3, #4	@ tmp123,
	ands	r3, r2	@ _5, _4
@ driver/plib_pm.c:96:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_STANDBY_Val) == 0U)
	.loc 1 96 76 discriminator 1
	cmp	r3, #0	@ _5
	beq	.L8		@,
@ driver/plib_pm.c:102:     __WFI();
	.loc 1 102 5
	.syntax divided
@ 102 "driver/plib_pm.c" 1
	wfi	
@ 0 "" 2
@ driver/plib_pm.c:103: }
	.loc 1 103 1
	.thumb
	.syntax unified
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE82:
	.size	PM_StandbyModeEnter, .-PM_StandbyModeEnter
	.section	.text.PM_OffModeEnter,"ax",%progbits
	.align	1
	.global	PM_OffModeEnter
	.syntax unified
	.code	16
	.thumb_func
	.type	PM_OffModeEnter, %function
PM_OffModeEnter:
.LFB83:
	.loc 1 107 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_pm.c:109:     PM_REGS->PM_SLEEPCFG = (uint8_t)PM_SLEEPCFG_SLEEPMODE_OFF_Val;
	.loc 1 109 34
	movw	r3, #1024	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_pm.c:109:     PM_REGS->PM_SLEEPCFG = (uint8_t)PM_SLEEPCFG_SLEEPMODE_OFF_Val;
	.loc 1 109 48
	movs	r2, #6	@ tmp119,
	strb	r2, [r3, #1]	@ tmp120, _1->PM_SLEEPCFG
@ driver/plib_pm.c:111:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_OFF_Val) == 0U)
	.loc 1 111 11
	nop	
.L10:
@ driver/plib_pm.c:111:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_OFF_Val) == 0U)
	.loc 1 111 42 discriminator 1
	movw	r3, #1024	@ _2,
	movt	r3, 16384	@ _2,
	ldrb	r3, [r3, #1]	@ tmp122,
	uxtb	r3, r3	@ _3, tmp122
@ driver/plib_pm.c:111:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_OFF_Val) == 0U)
	.loc 1 111 56 discriminator 1
	movs	r2, r3	@ _4, _3
	movs	r3, #6	@ tmp123,
	ands	r3, r2	@ _5, _4
@ driver/plib_pm.c:111:     while ((PM_REGS->PM_SLEEPCFG & PM_SLEEPCFG_SLEEPMODE_OFF_Val) == 0U)
	.loc 1 111 76 discriminator 1
	cmp	r3, #0	@ _5
	beq	.L10		@,
@ driver/plib_pm.c:117:     __WFI();
	.loc 1 117 5
	.syntax divided
@ 117 "driver/plib_pm.c" 1
	wfi	
@ 0 "" 2
@ driver/plib_pm.c:118: }
	.loc 1 118 1
	.thumb
	.syntax unified
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE83:
	.size	PM_OffModeEnter, .-PM_OffModeEnter
	.section	.text.PM_ConfigurePerformanceLevel,"ax",%progbits
	.align	1
	.global	PM_ConfigurePerformanceLevel
	.syntax unified
	.code	16
	.thumb_func
	.type	PM_ConfigurePerformanceLevel, %function
PM_ConfigurePerformanceLevel:
.LFB84:
	.loc 1 121 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #16	@,,
	.cfi_def_cfa_offset 24
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
	movs	r2, r0	@ tmp133, plsel
	adds	r3, r7, #7	@ tmp134,,
	strb	r2, [r3]	@ tmp135, plsel
@ driver/plib_pm.c:122:     bool status = false;
	.loc 1 122 9
	movs	r3, #15	@ tmp164,
	adds	r3, r7, r3	@ tmp136,, tmp164
	movs	r2, #0	@ tmp137,
	strb	r2, [r3]	@ tmp138, status
@ driver/plib_pm.c:125:     if ((PM_REGS->PM_PLCFG & PM_PLCFG_PLDIS_Msk) == 0U)
	.loc 1 125 39
	movw	r3, #1024	@ _1,
	movt	r3, 16384	@ _1,
	ldrb	r3, [r3, #2]	@ tmp140,
	uxtb	r3, r3	@ _2, tmp140
@ driver/plib_pm.c:125:     if ((PM_REGS->PM_PLCFG & PM_PLCFG_PLDIS_Msk) == 0U)
	.loc 1 125 90
	sxtb	r3, r3	@ _3, _2
@ driver/plib_pm.c:125:     if ((PM_REGS->PM_PLCFG & PM_PLCFG_PLDIS_Msk) == 0U)
	.loc 1 125 8
	cmp	r3, #0	@ _3,
	blt	.L12		@,
@ driver/plib_pm.c:127:         if((PM_REGS->PM_PLCFG & PM_PLCFG_PLSEL_Msk) != (uint8_t)plsel)
	.loc 1 127 42
	movw	r3, #1024	@ _4,
	movt	r3, 16384	@ _4,
	ldrb	r3, [r3, #2]	@ tmp145,
	uxtb	r3, r3	@ _5, tmp145
@ driver/plib_pm.c:127:         if((PM_REGS->PM_PLCFG & PM_PLCFG_PLSEL_Msk) != (uint8_t)plsel)
	.loc 1 127 53
	movs	r2, r3	@ _6, _5
	movs	r3, #3	@ tmp146,
	ands	r2, r3	@ _7, tmp146
@ driver/plib_pm.c:127:         if((PM_REGS->PM_PLCFG & PM_PLCFG_PLSEL_Msk) != (uint8_t)plsel)
	.loc 1 127 96
	adds	r3, r7, #7	@ tmp147,,
	ldrb	r3, [r3]	@ _8, plsel
@ driver/plib_pm.c:127:         if((PM_REGS->PM_PLCFG & PM_PLCFG_PLSEL_Msk) != (uint8_t)plsel)
	.loc 1 127 11
	cmp	r2, r3	@ _7, _8
	beq	.L12		@,
@ driver/plib_pm.c:130:             PM_REGS->PM_INTFLAG |= (uint8_t)PM_INTENCLR_PLRDY_Msk;
	.loc 1 130 42
	movw	r3, #1024	@ _9,
	movt	r3, 16384	@ _9,
	ldrb	r3, [r3, #6]	@ tmp149,
	uxtb	r2, r3	@ _10, tmp149
	movw	r3, #1024	@ _11,
	movt	r3, 16384	@ _11,
@ driver/plib_pm.c:130:             PM_REGS->PM_INTFLAG |= (uint8_t)PM_INTENCLR_PLRDY_Msk;
	.loc 1 130 55
	movs	r1, #1	@ tmp151,
	orrs	r2, r1	@ tmp150, tmp151
	uxtb	r2, r2	@ _12, tmp150
	strb	r2, [r3, #6]	@ tmp152, _11->PM_INTFLAG
@ driver/plib_pm.c:133:             PM_REGS->PM_PLCFG  = (uint8_t)plsel;
	.loc 1 133 42
	movw	r3, #1024	@ _13,
	movt	r3, 16384	@ _13,
@ driver/plib_pm.c:133:             PM_REGS->PM_PLCFG  = (uint8_t)plsel;
	.loc 1 133 53
	adds	r2, r7, #7	@ tmp153,,
	ldrb	r2, [r2]	@ tmp154, plsel
	strb	r2, [r3, #2]	@ tmp154, _13->PM_PLCFG
@ driver/plib_pm.c:135:             while((PM_REGS->PM_INTFLAG & PM_INTFLAG_PLRDY_Msk) == 0U)
	.loc 1 135 18
	nop	
.L13:
@ driver/plib_pm.c:135:             while((PM_REGS->PM_INTFLAG & PM_INTFLAG_PLRDY_Msk) == 0U)
	.loc 1 135 49 discriminator 1
	movw	r3, #1024	@ _14,
	movt	r3, 16384	@ _14,
	ldrb	r3, [r3, #6]	@ tmp156,
	uxtb	r3, r3	@ _15, tmp156
@ driver/plib_pm.c:135:             while((PM_REGS->PM_INTFLAG & PM_INTFLAG_PLRDY_Msk) == 0U)
	.loc 1 135 62 discriminator 1
	movs	r2, r3	@ _16, _15
	movs	r3, #1	@ tmp157,
	ands	r3, r2	@ _17, _16
@ driver/plib_pm.c:135:             while((PM_REGS->PM_INTFLAG & PM_INTFLAG_PLRDY_Msk) == 0U)
	.loc 1 135 102 discriminator 1
	cmp	r3, #0	@ _17
	beq	.L13		@,
@ driver/plib_pm.c:140:             status = true;
	.loc 1 140 20
	movs	r3, #15	@ tmp165,
	adds	r3, r7, r3	@ tmp158,, tmp165
	movs	r2, #1	@ tmp159,
	strb	r2, [r3]	@ tmp160, status
.L12:
@ driver/plib_pm.c:144:     return status;
	.loc 1 144 12
	movs	r3, #15	@ tmp166,
	adds	r3, r7, r3	@ tmp161,, tmp166
	ldrb	r3, [r3]	@ _26, status
@ driver/plib_pm.c:145: }
	.loc 1 145 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #16	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE84:
	.size	PM_ConfigurePerformanceLevel, .-PM_ConfigurePerformanceLevel
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "driver/component/pm.h"
	.file 4 "driver/plib_pm.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x1df
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x8
	.4byte	.LASF30
	.byte	0xc
	.4byte	.LASF31
	.4byte	.LASF32
	.4byte	.LLRL0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x1
	.byte	0x1
	.byte	0x6
	.4byte	.LASF0
	.uleb128 0x1
	.byte	0x2
	.byte	0x5
	.4byte	.LASF1
	.uleb128 0x1
	.byte	0x4
	.byte	0x5
	.4byte	.LASF2
	.uleb128 0x1
	.byte	0x8
	.byte	0x5
	.4byte	.LASF3
	.uleb128 0x3
	.4byte	.LASF5
	.byte	0x2
	.byte	0x2e
	.byte	0x17
	.4byte	0x58
	.uleb128 0x4
	.4byte	0x42
	.uleb128 0x6
	.4byte	0x4e
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.4byte	.LASF4
	.uleb128 0x3
	.4byte	.LASF6
	.byte	0x2
	.byte	0x31
	.byte	0x1c
	.4byte	0x70
	.uleb128 0x4
	.4byte	0x5f
	.uleb128 0x1
	.byte	0x2
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x1
	.byte	0x8
	.byte	0x7
	.4byte	.LASF9
	.uleb128 0x9
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0xa
	.4byte	0x53
	.4byte	0xa3
	.uleb128 0xb
	.4byte	0x8c
	.byte	0
	.byte	0
	.uleb128 0x6
	.4byte	0x93
	.uleb128 0x4
	.4byte	0xa3
	.uleb128 0x4
	.4byte	0xa3
	.uleb128 0xc
	.byte	0xa
	.byte	0x3
	.byte	0x95
	.byte	0x9
	.4byte	0x128
	.uleb128 0x2
	.4byte	.LASF11
	.byte	0x97
	.byte	0x1a
	.4byte	0xa8
	.byte	0
	.uleb128 0x2
	.4byte	.LASF12
	.byte	0x98
	.byte	0x14
	.4byte	0x4e
	.byte	0x1
	.uleb128 0x2
	.4byte	.LASF13
	.byte	0x99
	.byte	0x14
	.4byte	0x4e
	.byte	0x2
	.uleb128 0x2
	.4byte	.LASF14
	.byte	0x9a
	.byte	0x14
	.4byte	0x4e
	.byte	0x3
	.uleb128 0x2
	.4byte	.LASF15
	.byte	0x9b
	.byte	0x14
	.4byte	0x4e
	.byte	0x4
	.uleb128 0x2
	.4byte	.LASF16
	.byte	0x9c
	.byte	0x14
	.4byte	0x4e
	.byte	0x5
	.uleb128 0x2
	.4byte	.LASF17
	.byte	0x9d
	.byte	0x14
	.4byte	0x4e
	.byte	0x6
	.uleb128 0x2
	.4byte	.LASF18
	.byte	0x9e
	.byte	0x1a
	.4byte	0xad
	.byte	0x7
	.uleb128 0x2
	.4byte	.LASF19
	.byte	0x9f
	.byte	0x15
	.4byte	0x6b
	.byte	0x8
	.byte	0
	.uleb128 0x3
	.4byte	.LASF20
	.byte	0x3
	.byte	0xa0
	.byte	0x3
	.4byte	0xb2
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.4byte	.LASF21
	.uleb128 0xd
	.byte	0x7
	.byte	0x1
	.4byte	0x58
	.byte	0x4
	.byte	0x53
	.byte	0x1
	.4byte	0x156
	.uleb128 0x7
	.4byte	.LASF22
	.byte	0
	.uleb128 0x7
	.4byte	.LASF23
	.byte	0x2
	.byte	0
	.uleb128 0x3
	.4byte	.LASF24
	.byte	0x4
	.byte	0x56
	.byte	0x2
	.4byte	0x13b
	.uleb128 0xe
	.4byte	.LASF33
	.byte	0x1
	.byte	0x78
	.byte	0x5
	.4byte	0x19b
	.4byte	.LFB84
	.4byte	.LFE84-.LFB84
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x19b
	.uleb128 0xf
	.4byte	.LASF34
	.byte	0x1
	.byte	0x78
	.byte	0x2e
	.4byte	0x156
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.uleb128 0x10
	.4byte	.LASF35
	.byte	0x1
	.byte	0x7a
	.byte	0x9
	.4byte	0x19b
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.byte	0
	.uleb128 0x1
	.byte	0x1
	.byte	0x2
	.4byte	.LASF25
	.uleb128 0x5
	.4byte	.LASF26
	.byte	0x6a
	.4byte	.LFB83
	.4byte	.LFE83-.LFB83
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x5
	.4byte	.LASF27
	.byte	0x5b
	.4byte	.LFB82
	.4byte	.LFE82-.LFB82
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x5
	.4byte	.LASF28
	.byte	0x4e
	.4byte	.LFB81
	.4byte	.LFE81-.LFB81
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x5
	.4byte	.LASF29
	.byte	0x3a
	.4byte	.LFB80
	.4byte	.LFE80-.LFB80
	.uleb128 0x1
	.byte	0x9c
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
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
	.uleb128 0x2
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
	.uleb128 0x3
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
	.uleb128 0x4
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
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
	.uleb128 0x6
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x8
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
	.uleb128 0x9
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
	.uleb128 0xa
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xc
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
	.uleb128 0xd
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
	.uleb128 0xe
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
	.uleb128 0xf
	.uleb128 0x5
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
	.uleb128 0x10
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
.LASF33:
	.ascii	"PM_ConfigurePerformanceLevel\000"
.LASF34:
	.ascii	"plsel\000"
.LASF26:
	.ascii	"PM_OffModeEnter\000"
.LASF35:
	.ascii	"status\000"
.LASF18:
	.ascii	"Reserved2\000"
.LASF9:
	.ascii	"long long unsigned int\000"
.LASF4:
	.ascii	"unsigned char\000"
.LASF27:
	.ascii	"PM_StandbyModeEnter\000"
.LASF8:
	.ascii	"long unsigned int\000"
.LASF7:
	.ascii	"short unsigned int\000"
.LASF14:
	.ascii	"PM_PWCFG\000"
.LASF12:
	.ascii	"PM_SLEEPCFG\000"
.LASF30:
	.ascii	"GNU C99 13.2.1 20231009 -mthumb -mcpu=cortex-m23 -m"
	.ascii	"float-abi=soft -march=armv8-m.base -g -std=c99 -ffu"
	.ascii	"nction-sections -fdata-sections\000"
.LASF20:
	.ascii	"pm_registers_t\000"
.LASF24:
	.ascii	"PLCFG_PLSEL\000"
.LASF10:
	.ascii	"unsigned int\000"
.LASF13:
	.ascii	"PM_PLCFG\000"
.LASF21:
	.ascii	"char\000"
.LASF5:
	.ascii	"uint8_t\000"
.LASF16:
	.ascii	"PM_INTENSET\000"
.LASF19:
	.ascii	"PM_STDBYCFG\000"
.LASF3:
	.ascii	"long long int\000"
.LASF29:
	.ascii	"PM_Initialize\000"
.LASF15:
	.ascii	"PM_INTENCLR\000"
.LASF28:
	.ascii	"PM_IdleModeEnter\000"
.LASF1:
	.ascii	"short int\000"
.LASF11:
	.ascii	"Reserved1\000"
.LASF6:
	.ascii	"uint16_t\000"
.LASF2:
	.ascii	"long int\000"
.LASF22:
	.ascii	"PLCFG_PLSEL0\000"
.LASF32:
	.ascii	"/home/sebastian/projects/ASM-60\000"
.LASF23:
	.ascii	"PLCFG_PLSEL2\000"
.LASF0:
	.ascii	"signed char\000"
.LASF31:
	.ascii	"driver/plib_pm.c\000"
.LASF17:
	.ascii	"PM_INTFLAG\000"
.LASF25:
	.ascii	"_Bool\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
