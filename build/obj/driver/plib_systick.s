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
	.file	"plib_systick.c"
@ GNU C99 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mthumb -mcpu=cortex-m23 -mfloat-abi=soft -march=armv8-m.base -g -std=c99 -ffunction-sections -fdata-sections
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "driver/plib_systick.c"
	.section	.bss.systick,"aw",%nobits
	.align	2
	.type	systick, %object
	.size	systick, 12
systick:
	.space	12
	.section	.text.SYSTICK_TimerInitialize,"ax",%progbits
	.align	1
	.global	SYSTICK_TimerInitialize
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_TimerInitialize, %function
SYSTICK_TimerInitialize:
.LFB80:
	.loc 1 48 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_systick.c:49:     SysTick->CTRL = 0U;
	.loc 1 49 52
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
@ driver/plib_systick.c:49:     SysTick->CTRL = 0U;
	.loc 1 49 59
	movs	r2, #0	@ tmp118,
	str	r2, [r3]	@ tmp118, _1->CTRL
@ driver/plib_systick.c:50:     SysTick->VAL = 0U;
	.loc 1 50 52
	movw	r3, #57360	@ _2,
	movt	r3, 57344	@ _2,
@ driver/plib_systick.c:50:     SysTick->VAL = 0U;
	.loc 1 50 58
	movs	r2, #0	@ tmp119,
	str	r2, [r3, #8]	@ tmp119, _2->VAL
@ driver/plib_systick.c:51:     SysTick->LOAD = 0xbb80U - 1U;
	.loc 1 51 52
	movw	r3, #57360	@ _3,
	movt	r3, 57344	@ _3,
@ driver/plib_systick.c:51:     SysTick->LOAD = 0xbb80U - 1U;
	.loc 1 51 59
	movw	r2, #47999	@ tmp120,
	str	r2, [r3, #4]	@ tmp120, _3->LOAD
@ driver/plib_systick.c:52:     SysTick->CTRL = SysTick_CTRL_TICKINT_Msk | SysTick_CTRL_CLKSOURCE_Msk;
	.loc 1 52 52
	movw	r3, #57360	@ _4,
	movt	r3, 57344	@ _4,
@ driver/plib_systick.c:52:     SysTick->CTRL = SysTick_CTRL_TICKINT_Msk | SysTick_CTRL_CLKSOURCE_Msk;
	.loc 1 52 59
	movs	r2, #6	@ tmp121,
	str	r2, [r3]	@ tmp121, _4->CTRL
@ driver/plib_systick.c:54:     systick.tickCounter = 0U;
	.loc 1 54 25
	movw	r3, #:lower16:systick	@ tmp122,
	movt	r3, #:upper16:systick	@ tmp122,
	movs	r2, #0	@ tmp123,
	str	r2, [r3, #8]	@ tmp123, systick.tickCounter
@ driver/plib_systick.c:55:     systick.callback = NULL;
	.loc 1 55 22
	movw	r3, #:lower16:systick	@ tmp124,
	movt	r3, #:upper16:systick	@ tmp124,
	movs	r2, #0	@ tmp125,
	str	r2, [r3]	@ tmp125, systick.callback
@ driver/plib_systick.c:56: }
	.loc 1 56 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE80:
	.size	SYSTICK_TimerInitialize, .-SYSTICK_TimerInitialize
	.section	.text.SYSTICK_TimerRestart,"ax",%progbits
	.align	1
	.global	SYSTICK_TimerRestart
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_TimerRestart, %function
SYSTICK_TimerRestart:
.LFB81:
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
@ driver/plib_systick.c:60:     SysTick->CTRL &= ~(SysTick_CTRL_ENABLE_Msk);
	.loc 1 60 52
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
	ldr	r2, [r3]	@ _2, _1->CTRL
	movw	r3, #57360	@ _3,
	movt	r3, 57344	@ _3,
@ driver/plib_systick.c:60:     SysTick->CTRL &= ~(SysTick_CTRL_ENABLE_Msk);
	.loc 1 60 59
	movs	r1, #1	@ tmp123,
	bics	r2, r1	@ _4, tmp123
	str	r2, [r3]	@ _4, _3->CTRL
@ driver/plib_systick.c:61:     SysTick->VAL = 0U;
	.loc 1 61 52
	movw	r3, #57360	@ _5,
	movt	r3, 57344	@ _5,
@ driver/plib_systick.c:61:     SysTick->VAL = 0U;
	.loc 1 61 58
	movs	r2, #0	@ tmp124,
	str	r2, [r3, #8]	@ tmp124, _5->VAL
@ driver/plib_systick.c:62:     SysTick->CTRL |= SysTick_CTRL_ENABLE_Msk;
	.loc 1 62 52
	movw	r3, #57360	@ _6,
	movt	r3, 57344	@ _6,
	ldr	r2, [r3]	@ _7, _6->CTRL
	movw	r3, #57360	@ _8,
	movt	r3, 57344	@ _8,
@ driver/plib_systick.c:62:     SysTick->CTRL |= SysTick_CTRL_ENABLE_Msk;
	.loc 1 62 59
	movs	r1, #1	@ tmp125,
	orrs	r2, r1	@ _9, tmp125
	str	r2, [r3]	@ _9, _8->CTRL
@ driver/plib_systick.c:63: }
	.loc 1 63 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE81:
	.size	SYSTICK_TimerRestart, .-SYSTICK_TimerRestart
	.section	.text.SYSTICK_TimerStart,"ax",%progbits
	.align	1
	.global	SYSTICK_TimerStart
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_TimerStart, %function
SYSTICK_TimerStart:
.LFB82:
	.loc 1 66 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_systick.c:67:     SysTick->VAL = 0U;
	.loc 1 67 52
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
@ driver/plib_systick.c:67:     SysTick->VAL = 0U;
	.loc 1 67 58
	movs	r2, #0	@ tmp119,
	str	r2, [r3, #8]	@ tmp119, _1->VAL
@ driver/plib_systick.c:68:     SysTick->CTRL |= SysTick_CTRL_ENABLE_Msk;
	.loc 1 68 52
	movw	r3, #57360	@ _2,
	movt	r3, 57344	@ _2,
	ldr	r2, [r3]	@ _3, _2->CTRL
	movw	r3, #57360	@ _4,
	movt	r3, 57344	@ _4,
@ driver/plib_systick.c:68:     SysTick->CTRL |= SysTick_CTRL_ENABLE_Msk;
	.loc 1 68 59
	movs	r1, #1	@ tmp120,
	orrs	r2, r1	@ _5, tmp120
	str	r2, [r3]	@ _5, _4->CTRL
@ driver/plib_systick.c:69: }
	.loc 1 69 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE82:
	.size	SYSTICK_TimerStart, .-SYSTICK_TimerStart
	.section	.text.SYSTICK_TimerStop,"ax",%progbits
	.align	1
	.global	SYSTICK_TimerStop
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_TimerStop, %function
SYSTICK_TimerStop:
.LFB83:
	.loc 1 72 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_systick.c:73:     SysTick->CTRL &= ~(SysTick_CTRL_ENABLE_Msk);
	.loc 1 73 52
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
	ldr	r2, [r3]	@ _2, _1->CTRL
	movw	r3, #57360	@ _3,
	movt	r3, 57344	@ _3,
@ driver/plib_systick.c:73:     SysTick->CTRL &= ~(SysTick_CTRL_ENABLE_Msk);
	.loc 1 73 59
	movs	r1, #1	@ tmp118,
	bics	r2, r1	@ _4, tmp118
	str	r2, [r3]	@ _4, _3->CTRL
@ driver/plib_systick.c:74: }
	.loc 1 74 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE83:
	.size	SYSTICK_TimerStop, .-SYSTICK_TimerStop
	.section	.text.SYSTICK_TimerPeriodSet,"ax",%progbits
	.align	1
	.global	SYSTICK_TimerPeriodSet
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_TimerPeriodSet, %function
SYSTICK_TimerPeriodSet:
.LFB84:
	.loc 1 77 1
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
	str	r0, [r7, #4]	@ period, period
@ driver/plib_systick.c:78:     SysTick->LOAD = period - 1U;
	.loc 1 78 52
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
@ driver/plib_systick.c:78:     SysTick->LOAD = period - 1U;
	.loc 1 78 68
	ldr	r2, [r7, #4]	@ tmp116, period
	subs	r2, r2, #1	@ _2,
@ driver/plib_systick.c:78:     SysTick->LOAD = period - 1U;
	.loc 1 78 59
	str	r2, [r3, #4]	@ _2, _1->LOAD
@ driver/plib_systick.c:79: }
	.loc 1 79 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE84:
	.size	SYSTICK_TimerPeriodSet, .-SYSTICK_TimerPeriodSet
	.section	.text.SYSTICK_TimerPeriodGet,"ax",%progbits
	.align	1
	.global	SYSTICK_TimerPeriodGet
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_TimerPeriodGet, %function
SYSTICK_TimerPeriodGet:
.LFB85:
	.loc 1 82 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_systick.c:83:         return(SysTick->LOAD);
	.loc 1 83 63
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
	ldr	r3, [r3, #4]	@ _3, _1->LOAD
@ driver/plib_systick.c:84: }
	.loc 1 84 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE85:
	.size	SYSTICK_TimerPeriodGet, .-SYSTICK_TimerPeriodGet
	.section	.text.SYSTICK_TimerCounterGet,"ax",%progbits
	.align	1
	.global	SYSTICK_TimerCounterGet
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_TimerCounterGet, %function
SYSTICK_TimerCounterGet:
.LFB86:
	.loc 1 87 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_systick.c:88:     return (SysTick->VAL);
	.loc 1 88 60
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
	ldr	r3, [r3, #8]	@ _3, _1->VAL
@ driver/plib_systick.c:89: }
	.loc 1 89 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE86:
	.size	SYSTICK_TimerCounterGet, .-SYSTICK_TimerCounterGet
	.section	.text.SYSTICK_TimerFrequencyGet,"ax",%progbits
	.align	1
	.global	SYSTICK_TimerFrequencyGet
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_TimerFrequencyGet, %function
SYSTICK_TimerFrequencyGet:
.LFB87:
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
@ driver/plib_systick.c:93:     return (SYSTICK_FREQ);
	.loc 1 93 12
	movw	r3, #9216	@ _1,
	movt	r3, 244	@ _1,
@ driver/plib_systick.c:94: }
	.loc 1 94 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE87:
	.size	SYSTICK_TimerFrequencyGet, .-SYSTICK_TimerFrequencyGet
	.section	.text.SYSTICK_DelayMs,"ax",%progbits
	.align	1
	.global	SYSTICK_DelayMs
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_DelayMs, %function
SYSTICK_DelayMs:
.LFB88:
	.loc 1 97 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #32	@,,
	.cfi_def_cfa_offset 40
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
	str	r0, [r7, #4]	@ delay_ms, delay_ms
@ driver/plib_systick.c:98:    uint32_t elapsedCount=0U, delayCount;
	.loc 1 98 13
	movs	r3, #0	@ tmp122,
	str	r3, [r7, #28]	@ tmp122, elapsedCount
@ driver/plib_systick.c:101:    period = SysTick->LOAD + 1U;
	.loc 1 101 60
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
	ldr	r3, [r3, #4]	@ _2, _1->LOAD
@ driver/plib_systick.c:101:    period = SysTick->LOAD + 1U;
	.loc 1 101 11
	adds	r3, r3, #1	@ tmp123,
	str	r3, [r7, #16]	@ tmp123, period
@ driver/plib_systick.c:104:    delayCount=(SYSTICK_FREQ/1000U)*delay_ms;
	.loc 1 104 14
	ldr	r2, [r7, #4]	@ tmp124, delay_ms
	movs	r3, r2	@ tmp125, tmp124
	lsls	r3, r3, #5	@ tmp125, tmp125,
	subs	r3, r3, r2	@ tmp125, tmp125, tmp124
	lsls	r3, r3, #2	@ tmp125, tmp125,
	adds	r3, r3, r2	@ tmp125, tmp125, tmp124
	lsls	r3, r3, #7	@ tmp126, tmp125,
	str	r3, [r7, #12]	@ tmp125, delayCount
@ driver/plib_systick.c:106:    if((SysTick->CTRL & SysTick_CTRL_ENABLE_Msk) == SysTick_CTRL_ENABLE_Msk)
	.loc 1 106 55
	movw	r3, #57360	@ _3,
	movt	r3, 57344	@ _3,
	ldr	r3, [r3]	@ _4, _3->CTRL
@ driver/plib_systick.c:106:    if((SysTick->CTRL & SysTick_CTRL_ENABLE_Msk) == SysTick_CTRL_ENABLE_Msk)
	.loc 1 106 62
	movs	r2, #1	@ tmp127,
	ands	r3, r2	@ _5, tmp127
@ driver/plib_systick.c:106:    if((SysTick->CTRL & SysTick_CTRL_ENABLE_Msk) == SysTick_CTRL_ENABLE_Msk)
	.loc 1 106 6
	cmp	r3, #1	@ _5,
	bne	.L17		@,
@ driver/plib_systick.c:108:        oldCount = SysTick->VAL;
	.loc 1 108 66
	movw	r3, #57360	@ _6,
	movt	r3, 57344	@ _6,
@ driver/plib_systick.c:108:        oldCount = SysTick->VAL;
	.loc 1 108 17
	ldr	r3, [r3, #8]	@ tmp128, _6->VAL
	str	r3, [r7, #20]	@ tmp128, oldCount
@ driver/plib_systick.c:110:        while (elapsedCount < delayCount)
	.loc 1 110 14
	b	.L14		@
.L16:
@ driver/plib_systick.c:112:            newCount = SysTick->VAL;
	.loc 1 112 70
	movw	r3, #57360	@ _7,
	movt	r3, 57344	@ _7,
@ driver/plib_systick.c:112:            newCount = SysTick->VAL;
	.loc 1 112 21
	ldr	r3, [r3, #8]	@ tmp129, _7->VAL
	str	r3, [r7, #8]	@ tmp129, newCount
@ driver/plib_systick.c:113:            deltaCount = oldCount - newCount;
	.loc 1 113 23
	ldr	r2, [r7, #20]	@ tmp131, oldCount
	ldr	r3, [r7, #8]	@ tmp132, newCount
	subs	r3, r2, r3	@ tmp130, tmp131, tmp132
	str	r3, [r7, #24]	@ tmp130, deltaCount
@ driver/plib_systick.c:115:            if(newCount > oldCount)
	.loc 1 115 14
	ldr	r2, [r7, #8]	@ tmp133, newCount
	ldr	r3, [r7, #20]	@ tmp134, oldCount
	cmp	r2, r3	@ tmp133, tmp134
	bls	.L15		@,
@ driver/plib_systick.c:117:                deltaCount = period - newCount + oldCount;
	.loc 1 117 36
	ldr	r2, [r7, #16]	@ tmp135, period
	ldr	r3, [r7, #8]	@ tmp136, newCount
	subs	r3, r2, r3	@ _8, tmp135, tmp136
@ driver/plib_systick.c:117:                deltaCount = period - newCount + oldCount;
	.loc 1 117 27
	ldr	r2, [r7, #20]	@ tmp138, oldCount
	adds	r3, r2, r3	@ tmp137, tmp138, _8
	str	r3, [r7, #24]	@ tmp137, deltaCount
.L15:
@ driver/plib_systick.c:120:            oldCount = newCount;
	.loc 1 120 21
	ldr	r3, [r7, #8]	@ tmp139, newCount
	str	r3, [r7, #20]	@ tmp139, oldCount
@ driver/plib_systick.c:121:            elapsedCount = elapsedCount + deltaCount;
	.loc 1 121 25
	ldr	r2, [r7, #28]	@ tmp141, elapsedCount
	ldr	r3, [r7, #24]	@ tmp142, deltaCount
	adds	r3, r2, r3	@ tmp140, tmp141, tmp142
	str	r3, [r7, #28]	@ tmp140, elapsedCount
.L14:
@ driver/plib_systick.c:110:        while (elapsedCount < delayCount)
	.loc 1 110 28
	ldr	r2, [r7, #28]	@ tmp143, elapsedCount
	ldr	r3, [r7, #12]	@ tmp144, delayCount
	cmp	r2, r3	@ tmp143, tmp144
	bcc	.L16		@,
.L17:
@ driver/plib_systick.c:124: }
	.loc 1 124 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #32	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE88:
	.size	SYSTICK_DelayMs, .-SYSTICK_DelayMs
	.section	.text.SYSTICK_DelayUs,"ax",%progbits
	.align	1
	.global	SYSTICK_DelayUs
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_DelayUs, %function
SYSTICK_DelayUs:
.LFB89:
	.loc 1 127 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #32	@,,
	.cfi_def_cfa_offset 40
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
	str	r0, [r7, #4]	@ delay_us, delay_us
@ driver/plib_systick.c:128:    uint32_t elapsedCount=0U, delayCount;
	.loc 1 128 13
	movs	r3, #0	@ tmp122,
	str	r3, [r7, #28]	@ tmp122, elapsedCount
@ driver/plib_systick.c:131:    period = SysTick->LOAD + 1U;
	.loc 1 131 60
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
	ldr	r3, [r3, #4]	@ _2, _1->LOAD
@ driver/plib_systick.c:131:    period = SysTick->LOAD + 1U;
	.loc 1 131 11
	adds	r3, r3, #1	@ tmp123,
	str	r3, [r7, #16]	@ tmp123, period
@ driver/plib_systick.c:134:    delayCount=(SYSTICK_FREQ/1000000U)*delay_us;
	.loc 1 134 14
	ldr	r3, [r7, #4]	@ tmp125, delay_us
	lsls	r3, r3, #4	@ tmp124, tmp125,
	str	r3, [r7, #12]	@ tmp124, delayCount
@ driver/plib_systick.c:136:    if((SysTick->CTRL & SysTick_CTRL_ENABLE_Msk) == SysTick_CTRL_ENABLE_Msk)
	.loc 1 136 55
	movw	r3, #57360	@ _3,
	movt	r3, 57344	@ _3,
	ldr	r3, [r3]	@ _4, _3->CTRL
@ driver/plib_systick.c:136:    if((SysTick->CTRL & SysTick_CTRL_ENABLE_Msk) == SysTick_CTRL_ENABLE_Msk)
	.loc 1 136 62
	movs	r2, #1	@ tmp126,
	ands	r3, r2	@ _5, tmp126
@ driver/plib_systick.c:136:    if((SysTick->CTRL & SysTick_CTRL_ENABLE_Msk) == SysTick_CTRL_ENABLE_Msk)
	.loc 1 136 6
	cmp	r3, #1	@ _5,
	bne	.L23		@,
@ driver/plib_systick.c:138:        oldCount = SysTick->VAL;
	.loc 1 138 66
	movw	r3, #57360	@ _6,
	movt	r3, 57344	@ _6,
@ driver/plib_systick.c:138:        oldCount = SysTick->VAL;
	.loc 1 138 17
	ldr	r3, [r3, #8]	@ tmp127, _6->VAL
	str	r3, [r7, #20]	@ tmp127, oldCount
@ driver/plib_systick.c:140:        while (elapsedCount < delayCount)
	.loc 1 140 14
	b	.L20		@
.L22:
@ driver/plib_systick.c:142:            newCount = SysTick->VAL;
	.loc 1 142 70
	movw	r3, #57360	@ _7,
	movt	r3, 57344	@ _7,
@ driver/plib_systick.c:142:            newCount = SysTick->VAL;
	.loc 1 142 21
	ldr	r3, [r3, #8]	@ tmp128, _7->VAL
	str	r3, [r7, #8]	@ tmp128, newCount
@ driver/plib_systick.c:143:            deltaCount = oldCount - newCount;
	.loc 1 143 23
	ldr	r2, [r7, #20]	@ tmp130, oldCount
	ldr	r3, [r7, #8]	@ tmp131, newCount
	subs	r3, r2, r3	@ tmp129, tmp130, tmp131
	str	r3, [r7, #24]	@ tmp129, deltaCount
@ driver/plib_systick.c:145:            if(newCount > oldCount)
	.loc 1 145 14
	ldr	r2, [r7, #8]	@ tmp132, newCount
	ldr	r3, [r7, #20]	@ tmp133, oldCount
	cmp	r2, r3	@ tmp132, tmp133
	bls	.L21		@,
@ driver/plib_systick.c:147:                deltaCount = period - newCount + oldCount;
	.loc 1 147 36
	ldr	r2, [r7, #16]	@ tmp134, period
	ldr	r3, [r7, #8]	@ tmp135, newCount
	subs	r3, r2, r3	@ _8, tmp134, tmp135
@ driver/plib_systick.c:147:                deltaCount = period - newCount + oldCount;
	.loc 1 147 27
	ldr	r2, [r7, #20]	@ tmp137, oldCount
	adds	r3, r2, r3	@ tmp136, tmp137, _8
	str	r3, [r7, #24]	@ tmp136, deltaCount
.L21:
@ driver/plib_systick.c:150:            oldCount = newCount;
	.loc 1 150 21
	ldr	r3, [r7, #8]	@ tmp138, newCount
	str	r3, [r7, #20]	@ tmp138, oldCount
@ driver/plib_systick.c:151:            elapsedCount = elapsedCount + deltaCount;
	.loc 1 151 25
	ldr	r2, [r7, #28]	@ tmp140, elapsedCount
	ldr	r3, [r7, #24]	@ tmp141, deltaCount
	adds	r3, r2, r3	@ tmp139, tmp140, tmp141
	str	r3, [r7, #28]	@ tmp139, elapsedCount
.L20:
@ driver/plib_systick.c:140:        while (elapsedCount < delayCount)
	.loc 1 140 28
	ldr	r2, [r7, #28]	@ tmp142, elapsedCount
	ldr	r3, [r7, #12]	@ tmp143, delayCount
	cmp	r2, r3	@ tmp142, tmp143
	bcc	.L22		@,
.L23:
@ driver/plib_systick.c:154: }
	.loc 1 154 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #32	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE89:
	.size	SYSTICK_DelayUs, .-SYSTICK_DelayUs
	.section	.text.SYSTICK_GetTickCounter,"ax",%progbits
	.align	1
	.global	SYSTICK_GetTickCounter
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_GetTickCounter, %function
SYSTICK_GetTickCounter:
.LFB90:
	.loc 1 159 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_systick.c:160:     return systick.tickCounter;
	.loc 1 160 19
	movw	r3, #:lower16:systick	@ tmp116,
	movt	r3, #:upper16:systick	@ tmp116,
	ldr	r3, [r3, #8]	@ _2, systick.tickCounter
@ driver/plib_systick.c:161: }
	.loc 1 161 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE90:
	.size	SYSTICK_GetTickCounter, .-SYSTICK_GetTickCounter
	.section	.text.SYSTICK_StartTimeOut,"ax",%progbits
	.align	1
	.global	SYSTICK_StartTimeOut
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_StartTimeOut, %function
SYSTICK_StartTimeOut:
.LFB91:
	.loc 1 164 1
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
	str	r0, [r7, #4]	@ timeout, timeout
	str	r1, [r7]	@ delay_ms, delay_ms
@ driver/plib_systick.c:165:     timeout->start = SYSTICK_GetTickCounter();
	.loc 1 165 22
	bl	SYSTICK_GetTickCounter		@
	movs	r2, r0	@ _1,
@ driver/plib_systick.c:165:     timeout->start = SYSTICK_GetTickCounter();
	.loc 1 165 20 discriminator 1
	ldr	r3, [r7, #4]	@ tmp117, timeout
	str	r2, [r3]	@ _1, timeout_6(D)->start
@ driver/plib_systick.c:166:     timeout->count = (delay_ms*1000U)/SYSTICK_INTERRUPT_PERIOD_IN_US;
	.loc 1 166 31
	ldr	r2, [r7]	@ tmp118, delay_ms
	movs	r3, r2	@ tmp119, tmp118
	lsls	r3, r3, #5	@ tmp119, tmp119,
	subs	r3, r3, r2	@ tmp119, tmp119, tmp118
	lsls	r3, r3, #2	@ tmp119, tmp119,
	adds	r3, r3, r2	@ tmp119, tmp119, tmp118
	lsls	r3, r3, #3	@ tmp120, tmp119,
	movs	r2, r3	@ _2, tmp119
@ driver/plib_systick.c:166:     timeout->count = (delay_ms*1000U)/SYSTICK_INTERRUPT_PERIOD_IN_US;
	.loc 1 166 38
	movw	r3, #1000	@ tmp121,
	udiv	r2, r2, r3	@ _3, _2, tmp121
@ driver/plib_systick.c:166:     timeout->count = (delay_ms*1000U)/SYSTICK_INTERRUPT_PERIOD_IN_US;
	.loc 1 166 20
	ldr	r3, [r7, #4]	@ tmp122, timeout
	str	r2, [r3, #4]	@ _3, timeout_6(D)->count
@ driver/plib_systick.c:167: }
	.loc 1 167 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE91:
	.size	SYSTICK_StartTimeOut, .-SYSTICK_StartTimeOut
	.section	.text.SYSTICK_ResetTimeOut,"ax",%progbits
	.align	1
	.global	SYSTICK_ResetTimeOut
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_ResetTimeOut, %function
SYSTICK_ResetTimeOut:
.LFB92:
	.loc 1 170 1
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
	str	r0, [r7, #4]	@ timeout, timeout
@ driver/plib_systick.c:171:     timeout->start = SYSTICK_GetTickCounter();
	.loc 1 171 22
	bl	SYSTICK_GetTickCounter		@
	movs	r2, r0	@ _1,
@ driver/plib_systick.c:171:     timeout->start = SYSTICK_GetTickCounter();
	.loc 1 171 20 discriminator 1
	ldr	r3, [r7, #4]	@ tmp115, timeout
	str	r2, [r3]	@ _1, timeout_4(D)->start
@ driver/plib_systick.c:172: }
	.loc 1 172 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE92:
	.size	SYSTICK_ResetTimeOut, .-SYSTICK_ResetTimeOut
	.section	.text.SYSTICK_IsTimeoutReached,"ax",%progbits
	.align	1
	.global	SYSTICK_IsTimeoutReached
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_IsTimeoutReached, %function
SYSTICK_IsTimeoutReached:
.LFB93:
	.loc 1 175 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r7, lr}	@
	.cfi_def_cfa_offset 12
	.cfi_offset 4, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #20	@,,
	.cfi_def_cfa_offset 32
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
	str	r0, [r7, #4]	@ timeout, timeout
@ driver/plib_systick.c:176:     bool valTimeout  = true;
	.loc 1 176 9
	movs	r4, #15	@ tmp131,
	adds	r3, r7, r4	@ tmp120,, tmp131
	movs	r2, #1	@ tmp121,
	strb	r2, [r3]	@ tmp122, valTimeout
@ driver/plib_systick.c:177:     if ((SYSTICK_GetTickCounter() - timeout->start) < timeout->count)
	.loc 1 177 10
	bl	SYSTICK_GetTickCounter		@
	movs	r2, r0	@ _1,
@ driver/plib_systick.c:177:     if ((SYSTICK_GetTickCounter() - timeout->start) < timeout->count)
	.loc 1 177 44 discriminator 1
	ldr	r3, [r7, #4]	@ tmp123, timeout
	ldr	r3, [r3]	@ _2, timeout_9(D)->start
@ driver/plib_systick.c:177:     if ((SYSTICK_GetTickCounter() - timeout->start) < timeout->count)
	.loc 1 177 35 discriminator 1
	subs	r2, r2, r3	@ _3, _1, _2
@ driver/plib_systick.c:177:     if ((SYSTICK_GetTickCounter() - timeout->start) < timeout->count)
	.loc 1 177 62 discriminator 1
	ldr	r3, [r7, #4]	@ tmp124, timeout
	ldr	r3, [r3, #4]	@ _4, timeout_9(D)->count
@ driver/plib_systick.c:177:     if ((SYSTICK_GetTickCounter() - timeout->start) < timeout->count)
	.loc 1 177 8 discriminator 1
	cmp	r2, r3	@ _3, _4
	bcs	.L29		@,
@ driver/plib_systick.c:179:         valTimeout = false;
	.loc 1 179 20
	adds	r3, r7, r4	@ tmp125,, tmp132
	movs	r2, #0	@ tmp126,
	strb	r2, [r3]	@ tmp127, valTimeout
.L29:
@ driver/plib_systick.c:182:     return valTimeout;
	.loc 1 182 12
	movs	r3, #15	@ tmp133,
	adds	r3, r7, r3	@ tmp128,, tmp133
	ldrb	r3, [r3]	@ _11, valTimeout
@ driver/plib_systick.c:184: }
	.loc 1 184 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #20	@,,
	@ sp needed	@
	pop	{r4, r7, pc}
	.cfi_endproc
.LFE93:
	.size	SYSTICK_IsTimeoutReached, .-SYSTICK_IsTimeoutReached
	.section	.text.SYSTICK_TimerCallbackSet,"ax",%progbits
	.align	1
	.global	SYSTICK_TimerCallbackSet
	.syntax unified
	.code	16
	.thumb_func
	.type	SYSTICK_TimerCallbackSet, %function
SYSTICK_TimerCallbackSet:
.LFB94:
	.loc 1 186 1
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
	str	r0, [r7, #4]	@ callback, callback
	str	r1, [r7]	@ context, context
@ driver/plib_systick.c:187:    systick.callback = callback;
	.loc 1 187 21
	movw	r3, #:lower16:systick	@ tmp114,
	movt	r3, #:upper16:systick	@ tmp114,
	ldr	r2, [r7, #4]	@ tmp115, callback
	str	r2, [r3]	@ tmp115, systick.callback
@ driver/plib_systick.c:188:    systick.context = context;
	.loc 1 188 20
	movw	r3, #:lower16:systick	@ tmp116,
	movt	r3, #:upper16:systick	@ tmp116,
	ldr	r2, [r7]	@ tmp117, context
	str	r2, [r3, #4]	@ tmp117, systick.context
@ driver/plib_systick.c:189: }
	.loc 1 189 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE94:
	.size	SYSTICK_TimerCallbackSet, .-SYSTICK_TimerCallbackSet
	.section	.text.SysTick_Handler,"ax",%progbits
	.align	1
	.global	SysTick_Handler
	.syntax unified
	.code	16
	.thumb_func
	.type	SysTick_Handler, %function
SysTick_Handler:
.LFB95:
	.loc 1 192 1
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
@ driver/plib_systick.c:194:    uintptr_t context = systick.context;
	.loc 1 194 14
	movw	r3, #:lower16:systick	@ tmp120,
	movt	r3, #:upper16:systick	@ tmp120,
	ldr	r3, [r3, #4]	@ tmp121, systick.context
	str	r3, [r7, #4]	@ tmp121, context
@ driver/plib_systick.c:197:    (void)SysTick->CTRL;
	.loc 1 197 57
	movw	r3, #57360	@ _1,
	movt	r3, 57344	@ _1,
@ driver/plib_systick.c:197:    (void)SysTick->CTRL;
	.loc 1 197 4
	ldr	r3, [r3]	@ vol.0_9, _1->CTRL
@ driver/plib_systick.c:199:    systick.tickCounter++;
	.loc 1 199 11
	movw	r3, #:lower16:systick	@ tmp122,
	movt	r3, #:upper16:systick	@ tmp122,
	ldr	r3, [r3, #8]	@ _2, systick.tickCounter
@ driver/plib_systick.c:199:    systick.tickCounter++;
	.loc 1 199 23
	adds	r2, r3, #1	@ _3, _2,
	movw	r3, #:lower16:systick	@ tmp123,
	movt	r3, #:upper16:systick	@ tmp123,
	str	r2, [r3, #8]	@ _3, systick.tickCounter
@ driver/plib_systick.c:200:    if(systick.callback != NULL)
	.loc 1 200 14
	movw	r3, #:lower16:systick	@ tmp124,
	movt	r3, #:upper16:systick	@ tmp124,
	ldr	r3, [r3]	@ _4, systick.callback
@ driver/plib_systick.c:200:    if(systick.callback != NULL)
	.loc 1 200 6
	cbz	r3, .L34	@ _4,
@ driver/plib_systick.c:202:        systick.callback(context);
	.loc 1 202 15
	movw	r3, #:lower16:systick	@ tmp125,
	movt	r3, #:upper16:systick	@ tmp125,
	ldr	r3, [r3]	@ _5, systick.callback
@ driver/plib_systick.c:202:        systick.callback(context);
	.loc 1 202 8
	ldr	r2, [r7, #4]	@ tmp126, context
	movs	r0, r2	@, tmp126
	blx	r3		@ _5
.LVL0:
.L34:
@ driver/plib_systick.c:204: }
	.loc 1 204 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE95:
	.size	SysTick_Handler, .-SysTick_Handler
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "CMSIS/core_cm23.h"
	.file 4 "driver/plib_systick.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x404
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0xe
	.4byte	.LASF51
	.byte	0xc
	.4byte	.LASF52
	.4byte	.LASF53
	.4byte	.LLRL0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.4byte	.LASF0
	.uleb128 0x2
	.byte	0x2
	.byte	0x5
	.4byte	.LASF1
	.uleb128 0x2
	.byte	0x4
	.byte	0x5
	.4byte	.LASF2
	.uleb128 0x2
	.byte	0x8
	.byte	0x5
	.4byte	.LASF3
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF4
	.uleb128 0x2
	.byte	0x2
	.byte	0x7
	.4byte	.LASF5
	.uleb128 0x4
	.4byte	.LASF9
	.byte	0x2
	.byte	0x34
	.byte	0x1b
	.4byte	0x66
	.uleb128 0xb
	.4byte	0x50
	.uleb128 0xf
	.4byte	0x5c
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF6
	.uleb128 0x2
	.byte	0x8
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x10
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x4
	.4byte	.LASF10
	.byte	0x2
	.byte	0x56
	.byte	0x16
	.4byte	0x7b
	.uleb128 0x11
	.byte	0x10
	.byte	0x3
	.2byte	0x230
	.byte	0x9
	.4byte	0xce
	.uleb128 0x9
	.4byte	.LASF11
	.2byte	0x232
	.byte	0x15
	.4byte	0x5c
	.byte	0
	.uleb128 0x9
	.4byte	.LASF12
	.2byte	0x233
	.byte	0x15
	.4byte	0x5c
	.byte	0x4
	.uleb128 0x12
	.ascii	"VAL\000"
	.byte	0x3
	.2byte	0x234
	.byte	0x15
	.4byte	0x5c
	.byte	0x8
	.uleb128 0x9
	.4byte	.LASF13
	.2byte	0x235
	.byte	0x1b
	.4byte	0x61
	.byte	0xc
	.byte	0
	.uleb128 0x13
	.4byte	.LASF14
	.byte	0x3
	.2byte	0x236
	.byte	0x3
	.4byte	0x8e
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF15
	.uleb128 0x4
	.4byte	.LASF16
	.byte	0x4
	.byte	0x3e
	.byte	0x10
	.4byte	0xee
	.uleb128 0xc
	.4byte	0xf3
	.uleb128 0x14
	.4byte	0xfe
	.uleb128 0x15
	.4byte	0x82
	.byte	0
	.uleb128 0xd
	.byte	0x8
	.byte	0x41
	.4byte	0x11e
	.uleb128 0x5
	.4byte	.LASF17
	.byte	0x43
	.byte	0xe
	.4byte	0x50
	.byte	0
	.uleb128 0x5
	.4byte	.LASF18
	.byte	0x44
	.byte	0xe
	.4byte	0x50
	.byte	0x4
	.byte	0
	.uleb128 0x4
	.4byte	.LASF19
	.byte	0x4
	.byte	0x45
	.byte	0x2
	.4byte	0xfe
	.uleb128 0xd
	.byte	0xc
	.byte	0x47
	.4byte	0x156
	.uleb128 0x5
	.4byte	.LASF20
	.byte	0x49
	.byte	0x15
	.4byte	0xe2
	.byte	0
	.uleb128 0x5
	.4byte	.LASF21
	.byte	0x4a
	.byte	0xe
	.4byte	0x82
	.byte	0x4
	.uleb128 0x5
	.4byte	.LASF22
	.byte	0x4b
	.byte	0x16
	.4byte	0x5c
	.byte	0x8
	.byte	0
	.uleb128 0x4
	.4byte	.LASF23
	.byte	0x4
	.byte	0x4c
	.byte	0x3
	.4byte	0x12a
	.uleb128 0xb
	.4byte	0x156
	.uleb128 0x1
	.4byte	.LASF24
	.byte	0x2d
	.byte	0x20
	.4byte	0x162
	.uleb128 0x5
	.byte	0x3
	.4byte	systick
	.uleb128 0xa
	.4byte	.LASF25
	.byte	0xbf
	.byte	0x1c
	.4byte	.LFB95
	.4byte	.LFE95-.LFB95
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x19c
	.uleb128 0x1
	.4byte	.LASF21
	.byte	0xc2
	.byte	0xe
	.4byte	0x82
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0x6
	.4byte	.LASF26
	.byte	0xb9
	.4byte	.LFB94
	.4byte	.LFE94-.LFB94
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1cd
	.uleb128 0x3
	.4byte	.LASF20
	.byte	0xb9
	.byte	0x32
	.4byte	0xe2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x3
	.4byte	.LASF21
	.byte	0xb9
	.byte	0x46
	.4byte	0x82
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x16
	.4byte	.LASF54
	.byte	0x1
	.byte	0xae
	.byte	0x5
	.4byte	0x204
	.4byte	.LFB93
	.4byte	.LFE93-.LFB93
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x204
	.uleb128 0x3
	.4byte	.LASF27
	.byte	0xae
	.byte	0x30
	.4byte	0x20b
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x1
	.4byte	.LASF28
	.byte	0xb0
	.byte	0x9
	.4byte	0x204
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.byte	0
	.uleb128 0x2
	.byte	0x1
	.byte	0x2
	.4byte	.LASF29
	.uleb128 0xc
	.4byte	0x11e
	.uleb128 0xa
	.4byte	.LASF30
	.byte	0xa9
	.byte	0x6
	.4byte	.LFB92
	.4byte	.LFE92-.LFB92
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x234
	.uleb128 0x3
	.4byte	.LASF27
	.byte	0xa9
	.byte	0x2d
	.4byte	0x20b
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0xa
	.4byte	.LASF31
	.byte	0xa3
	.byte	0x6
	.4byte	.LFB91
	.4byte	.LFE91-.LFB91
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x266
	.uleb128 0x3
	.4byte	.LASF27
	.byte	0xa3
	.byte	0x2d
	.4byte	0x20b
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x3
	.4byte	.LASF32
	.byte	0xa3
	.byte	0x3f
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x7
	.4byte	.LASF42
	.byte	0x9e
	.4byte	0x50
	.4byte	.LFB90
	.4byte	.LFE90-.LFB90
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x6
	.4byte	.LASF33
	.byte	0x7e
	.4byte	.LFB89
	.4byte	.LFE89-.LFB89
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x2f1
	.uleb128 0x3
	.4byte	.LASF34
	.byte	0x7e
	.byte	0x21
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.uleb128 0x1
	.4byte	.LASF35
	.byte	0x80
	.byte	0xd
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x1
	.4byte	.LASF36
	.byte	0x80
	.byte	0x1e
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x1
	.4byte	.LASF37
	.byte	0x81
	.byte	0xd
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.uleb128 0x1
	.4byte	.LASF38
	.byte	0x81
	.byte	0x19
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x1
	.4byte	.LASF39
	.byte	0x81
	.byte	0x23
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x1
	.4byte	.LASF40
	.byte	0x81
	.byte	0x2d
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.byte	0
	.uleb128 0x6
	.4byte	.LASF41
	.byte	0x60
	.4byte	.LFB88
	.4byte	.LFE88-.LFB88
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x368
	.uleb128 0x3
	.4byte	.LASF32
	.byte	0x60
	.byte	0x21
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.uleb128 0x1
	.4byte	.LASF35
	.byte	0x62
	.byte	0xd
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x1
	.4byte	.LASF36
	.byte	0x62
	.byte	0x1e
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x1
	.4byte	.LASF37
	.byte	0x63
	.byte	0xd
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.uleb128 0x1
	.4byte	.LASF38
	.byte	0x63
	.byte	0x19
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x1
	.4byte	.LASF39
	.byte	0x63
	.byte	0x23
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x1
	.4byte	.LASF40
	.byte	0x63
	.byte	0x2d
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.byte	0
	.uleb128 0x7
	.4byte	.LASF43
	.byte	0x5b
	.4byte	0x50
	.4byte	.LFB87
	.4byte	.LFE87-.LFB87
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x7
	.4byte	.LASF44
	.byte	0x56
	.4byte	0x50
	.4byte	.LFB86
	.4byte	.LFE86-.LFB86
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x7
	.4byte	.LASF45
	.byte	0x51
	.4byte	0x50
	.4byte	.LFB85
	.4byte	.LFE85-.LFB85
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x6
	.4byte	.LASF46
	.byte	0x4c
	.4byte	.LFB84
	.4byte	.LFE84-.LFB84
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x3c7
	.uleb128 0x3
	.4byte	.LASF40
	.byte	0x4c
	.byte	0x28
	.4byte	0x50
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0x8
	.4byte	.LASF47
	.byte	0x47
	.4byte	.LFB83
	.4byte	.LFE83-.LFB83
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x8
	.4byte	.LASF48
	.byte	0x41
	.4byte	.LFB82
	.4byte	.LFE82-.LFB82
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x8
	.4byte	.LASF49
	.byte	0x3a
	.4byte	.LFB81
	.4byte	.LFE81-.LFB81
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x8
	.4byte	.LASF50
	.byte	0x2f
	.4byte	.LFB80
	.4byte	.LFE80-.LFB80
	.uleb128 0x1
	.byte	0x9c
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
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
	.uleb128 0x2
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
	.uleb128 0x3
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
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
	.uleb128 0x4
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
	.uleb128 0x5
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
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
	.uleb128 0x6
	.uleb128 0x2e
	.byte	0x1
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
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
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
	.sleb128 10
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
	.byte	0
	.byte	0
	.uleb128 0x8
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
	.uleb128 0x9
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 3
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
	.uleb128 0xa
	.uleb128 0x2e
	.byte	0x1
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
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x1
	.uleb128 0x13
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
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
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
	.uleb128 0x11
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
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
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0x13
	.uleb128 0x16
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
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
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
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",%progbits
	.4byte	0x94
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
	.4byte	.LFB85
	.4byte	.LFE85-.LFB85
	.4byte	.LFB86
	.4byte	.LFE86-.LFB86
	.4byte	.LFB87
	.4byte	.LFE87-.LFB87
	.4byte	.LFB88
	.4byte	.LFE88-.LFB88
	.4byte	.LFB89
	.4byte	.LFE89-.LFB89
	.4byte	.LFB90
	.4byte	.LFE90-.LFB90
	.4byte	.LFB91
	.4byte	.LFE91-.LFB91
	.4byte	.LFB92
	.4byte	.LFE92-.LFB92
	.4byte	.LFB93
	.4byte	.LFE93-.LFB93
	.4byte	.LFB94
	.4byte	.LFE94-.LFB94
	.4byte	.LFB95
	.4byte	.LFE95-.LFB95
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
	.byte	0x7
	.4byte	.LFB85
	.uleb128 .LFE85-.LFB85
	.byte	0x7
	.4byte	.LFB86
	.uleb128 .LFE86-.LFB86
	.byte	0x7
	.4byte	.LFB87
	.uleb128 .LFE87-.LFB87
	.byte	0x7
	.4byte	.LFB88
	.uleb128 .LFE88-.LFB88
	.byte	0x7
	.4byte	.LFB89
	.uleb128 .LFE89-.LFB89
	.byte	0x7
	.4byte	.LFB90
	.uleb128 .LFE90-.LFB90
	.byte	0x7
	.4byte	.LFB91
	.uleb128 .LFE91-.LFB91
	.byte	0x7
	.4byte	.LFB92
	.uleb128 .LFE92-.LFB92
	.byte	0x7
	.4byte	.LFB93
	.uleb128 .LFE93-.LFB93
	.byte	0x7
	.4byte	.LFB94
	.uleb128 .LFE94-.LFB94
	.byte	0x7
	.4byte	.LFB95
	.uleb128 .LFE95-.LFB95
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF28:
	.ascii	"valTimeout\000"
.LASF16:
	.ascii	"SYSTICK_CALLBACK\000"
.LASF46:
	.ascii	"SYSTICK_TimerPeriodSet\000"
.LASF38:
	.ascii	"oldCount\000"
.LASF54:
	.ascii	"SYSTICK_IsTimeoutReached\000"
.LASF27:
	.ascii	"timeout\000"
.LASF10:
	.ascii	"uintptr_t\000"
.LASF26:
	.ascii	"SYSTICK_TimerCallbackSet\000"
.LASF25:
	.ascii	"SysTick_Handler\000"
.LASF17:
	.ascii	"start\000"
.LASF8:
	.ascii	"unsigned int\000"
.LASF40:
	.ascii	"period\000"
.LASF21:
	.ascii	"context\000"
.LASF19:
	.ascii	"SYSTICK_TIMEOUT\000"
.LASF7:
	.ascii	"long long unsigned int\000"
.LASF4:
	.ascii	"unsigned char\000"
.LASF32:
	.ascii	"delay_ms\000"
.LASF6:
	.ascii	"long unsigned int\000"
.LASF5:
	.ascii	"short unsigned int\000"
.LASF20:
	.ascii	"callback\000"
.LASF13:
	.ascii	"CALIB\000"
.LASF22:
	.ascii	"tickCounter\000"
.LASF31:
	.ascii	"SYSTICK_StartTimeOut\000"
.LASF51:
	.ascii	"GNU C99 13.2.1 20231009 -mthumb -mcpu=cortex-m23 -m"
	.ascii	"float-abi=soft -march=armv8-m.base -g -std=c99 -ffu"
	.ascii	"nction-sections -fdata-sections\000"
.LASF18:
	.ascii	"count\000"
.LASF50:
	.ascii	"SYSTICK_TimerInitialize\000"
.LASF23:
	.ascii	"SYSTICK_OBJECT\000"
.LASF48:
	.ascii	"SYSTICK_TimerStart\000"
.LASF1:
	.ascii	"short int\000"
.LASF42:
	.ascii	"SYSTICK_GetTickCounter\000"
.LASF34:
	.ascii	"delay_us\000"
.LASF36:
	.ascii	"delayCount\000"
.LASF44:
	.ascii	"SYSTICK_TimerCounterGet\000"
.LASF30:
	.ascii	"SYSTICK_ResetTimeOut\000"
.LASF47:
	.ascii	"SYSTICK_TimerStop\000"
.LASF37:
	.ascii	"deltaCount\000"
.LASF14:
	.ascii	"SysTick_Type\000"
.LASF12:
	.ascii	"LOAD\000"
.LASF39:
	.ascii	"newCount\000"
.LASF24:
	.ascii	"systick\000"
.LASF52:
	.ascii	"driver/plib_systick.c\000"
.LASF3:
	.ascii	"long long int\000"
.LASF41:
	.ascii	"SYSTICK_DelayMs\000"
.LASF15:
	.ascii	"char\000"
.LASF49:
	.ascii	"SYSTICK_TimerRestart\000"
.LASF35:
	.ascii	"elapsedCount\000"
.LASF43:
	.ascii	"SYSTICK_TimerFrequencyGet\000"
.LASF9:
	.ascii	"uint32_t\000"
.LASF2:
	.ascii	"long int\000"
.LASF11:
	.ascii	"CTRL\000"
.LASF53:
	.ascii	"/home/sebastian/projects/ASM-60\000"
.LASF45:
	.ascii	"SYSTICK_TimerPeriodGet\000"
.LASF0:
	.ascii	"signed char\000"
.LASF33:
	.ascii	"SYSTICK_DelayUs\000"
.LASF29:
	.ascii	"_Bool\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
