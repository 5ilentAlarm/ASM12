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
	.file	"plib_nvic.c"
@ GNU C99 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mthumb -mcpu=cortex-m23 -mfloat-abi=soft -march=armv8-m.base -g -std=c99 -ffunction-sections -fdata-sections
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "driver/plib_nvic.c"
	.section	.text.__NVIC_EnableIRQ,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	__NVIC_EnableIRQ, %function
__NVIC_EnableIRQ:
.LFB50:
	.file 2 "CMSIS/core_cm23.h"
	.loc 2 1525 1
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
	movs	r2, r0	@ tmp121, IRQn
	adds	r3, r7, #7	@ tmp122,,
	strb	r2, [r3]	@ tmp123, IRQn
@ CMSIS/core_cm23.h:1526:   if ((int32_t)(IRQn) >= 0)
	.loc 2 1526 6
	adds	r3, r7, #7	@ tmp124,,
	ldrb	r3, [r3]	@ tmp127, IRQn
	cmp	r3, #127	@ tmp127,
	bhi	.L3		@,
@ CMSIS/core_cm23.h:1528:     __COMPILER_BARRIER();
	.loc 2 1528 5
@ CMSIS/core_cm23.h:1529:     NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1529 121
	adds	r3, r7, #7	@ tmp128,,
	ldrb	r3, [r3]	@ IRQn.2_1, IRQn
	movs	r2, r3	@ _2, IRQn.2_1
	movs	r3, #31	@ tmp129,
	ands	r2, r3	@ _2, tmp129
	movs	r1, r2	@ _3, _2
@ CMSIS/core_cm23.h:1529:     NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1529 49
	movw	r3, #57600	@ _4,
	movt	r3, 57344	@ _4,
@ CMSIS/core_cm23.h:1529:     NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1529 58
	adds	r2, r7, #7	@ tmp130,,
	ldrb	r2, [r2]	@ _5, IRQn
	sxtb	r2, r2	@ _5, _5
@ CMSIS/core_cm23.h:1529:     NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1529 74
	lsrs	r2, r2, #5	@ _6, _5,
@ CMSIS/core_cm23.h:1529:     NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1529 85
	movs	r0, #1	@ tmp131,
	lsls	r0, r0, r1	@ tmp131, tmp131, _3
	movs	r1, r0	@ _7, tmp131
@ CMSIS/core_cm23.h:1529:     NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1529 83
	lsls	r2, r2, #2	@ tmp132, _6,
	str	r1, [r2, r3]	@ _7, _4->ISER[_6]
@ CMSIS/core_cm23.h:1530:     __COMPILER_BARRIER();
	.loc 2 1530 5
.L3:
@ CMSIS/core_cm23.h:1532: }
	.loc 2 1532 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE50:
	.size	__NVIC_EnableIRQ, .-__NVIC_EnableIRQ
	.section	.text.__NVIC_GetEnableIRQ,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	__NVIC_GetEnableIRQ, %function
__NVIC_GetEnableIRQ:
.LFB51:
	.loc 2 1544 1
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
	movs	r2, r0	@ tmp124, IRQn
	adds	r3, r7, #7	@ tmp125,,
	strb	r2, [r3]	@ tmp126, IRQn
@ CMSIS/core_cm23.h:1545:   if ((int32_t)(IRQn) >= 0)
	.loc 2 1545 6
	adds	r3, r7, #7	@ tmp127,,
	ldrb	r3, [r3]	@ tmp130, IRQn
	cmp	r3, #127	@ tmp130,
	bhi	.L5		@,
@ CMSIS/core_cm23.h:1547:     return((uint32_t)(((NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
	.loc 2 1547 69
	movw	r3, #57600	@ _1,
	movt	r3, 57344	@ _1,
@ CMSIS/core_cm23.h:1547:     return((uint32_t)(((NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
	.loc 2 1547 78
	adds	r2, r7, #7	@ tmp131,,
	ldrb	r2, [r2]	@ _2, IRQn
	sxtb	r2, r2	@ _2, _2
@ CMSIS/core_cm23.h:1547:     return((uint32_t)(((NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
	.loc 2 1547 94
	lsrs	r2, r2, #5	@ _3, _2,
@ CMSIS/core_cm23.h:1547:     return((uint32_t)(((NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
	.loc 2 1547 75
	lsls	r2, r2, #2	@ tmp132, _3,
	ldr	r2, [r2, r3]	@ _4, _1->ISER[_3]
@ CMSIS/core_cm23.h:1547:     return((uint32_t)(((NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
	.loc 2 1547 131
	adds	r3, r7, #7	@ tmp133,,
	ldrb	r3, [r3]	@ IRQn.0_5, IRQn
	movs	r1, r3	@ _6, IRQn.0_5
	movs	r3, #31	@ tmp134,
	ands	r3, r1	@ _7, _6
@ CMSIS/core_cm23.h:1547:     return((uint32_t)(((NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
	.loc 2 1547 143
	lsrs	r2, r2, r3	@ _4, _4, _7
	movs	r3, r2	@ _8, _4
@ CMSIS/core_cm23.h:1547:     return((uint32_t)(((NVIC->ISER[(((uint32_t)IRQn) >> 5UL)] & (1UL << (((uint32_t)IRQn) & 0x1FUL))) != 0UL) ? 1UL : 0UL));
	.loc 2 1547 12
	movs	r2, #1	@ tmp135,
	ands	r3, r2	@ _9, tmp135
	b	.L6		@
.L5:
@ CMSIS/core_cm23.h:1551:     return(0U);
	.loc 2 1551 11
	movs	r3, #0	@ _9,
.L6:
@ CMSIS/core_cm23.h:1553: }
	.loc 2 1553 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE51:
	.size	__NVIC_GetEnableIRQ, .-__NVIC_GetEnableIRQ
	.section	.text.__NVIC_DisableIRQ,"ax",%progbits
	.align	1
	.syntax unified
	.code	16
	.thumb_func
	.type	__NVIC_DisableIRQ, %function
__NVIC_DisableIRQ:
.LFB52:
	.loc 2 1563 1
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
	movs	r2, r0	@ tmp121, IRQn
	adds	r3, r7, #7	@ tmp122,,
	strb	r2, [r3]	@ tmp123, IRQn
@ CMSIS/core_cm23.h:1564:   if ((int32_t)(IRQn) >= 0)
	.loc 2 1564 6
	adds	r3, r7, #7	@ tmp124,,
	ldrb	r3, [r3]	@ tmp127, IRQn
	cmp	r3, #127	@ tmp127,
	bhi	.L9		@,
@ CMSIS/core_cm23.h:1566:     NVIC->ICER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1566 121
	adds	r3, r7, #7	@ tmp128,,
	ldrb	r3, [r3]	@ IRQn.1_1, IRQn
	movs	r2, r3	@ _2, IRQn.1_1
	movs	r3, #31	@ tmp129,
	ands	r2, r3	@ _2, tmp129
	movs	r1, r2	@ _3, _2
@ CMSIS/core_cm23.h:1566:     NVIC->ICER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1566 49
	movw	r3, #57600	@ _4,
	movt	r3, 57344	@ _4,
@ CMSIS/core_cm23.h:1566:     NVIC->ICER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1566 58
	adds	r2, r7, #7	@ tmp130,,
	ldrb	r2, [r2]	@ _5, IRQn
	sxtb	r2, r2	@ _5, _5
@ CMSIS/core_cm23.h:1566:     NVIC->ICER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1566 74
	lsrs	r2, r2, #5	@ _6, _5,
@ CMSIS/core_cm23.h:1566:     NVIC->ICER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1566 85
	movs	r0, #1	@ tmp131,
	lsls	r0, r0, r1	@ tmp131, tmp131, _3
	movs	r1, r0	@ _7, tmp131
@ CMSIS/core_cm23.h:1566:     NVIC->ICER[(((uint32_t)IRQn) >> 5UL)] = (uint32_t)(1UL << (((uint32_t)IRQn) & 0x1FUL));
	.loc 2 1566 83
	adds	r2, r2, #32	@ tmp132,
	lsls	r2, r2, #2	@ tmp133, tmp132,
	str	r1, [r2, r3]	@ _7, _4->ICER[_6]
.LBB28:
.LBB29:
@ CMSIS/cmsis_gcc.h:271:   __ASM volatile ("dsb 0xF":::"memory");
	.file 3 "CMSIS/cmsis_gcc.h"
	.loc 3 271 3
	.syntax divided
@ 271 "CMSIS/cmsis_gcc.h" 1
	dsb 0xF	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:272: }
	.loc 3 272 1
	.thumb
	.syntax unified
	nop	
.LBE29:
.LBE28:
.LBB30:
.LBB31:
@ CMSIS/cmsis_gcc.h:260:   __ASM volatile ("isb 0xF":::"memory");
	.loc 3 260 3
	.syntax divided
@ 260 "CMSIS/cmsis_gcc.h" 1
	isb 0xF	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:261: }
	.loc 3 261 1
	.thumb
	.syntax unified
	nop	
.L9:
.LBE31:
.LBE30:
@ CMSIS/core_cm23.h:1570: }
	.loc 2 1570 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE52:
	.size	__NVIC_DisableIRQ, .-__NVIC_DisableIRQ
	.section	.text.NVIC_Initialize,"ax",%progbits
	.align	1
	.global	NVIC_Initialize
	.syntax unified
	.code	16
	.thumb_func
	.type	NVIC_Initialize, %function
NVIC_Initialize:
.LFB80:
	.loc 1 52 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
.LBB32:
.LBB33:
@ CMSIS/cmsis_gcc.h:282:   __ASM volatile ("dmb 0xF":::"memory");
	.loc 3 282 3
	.syntax divided
@ 282 "CMSIS/cmsis_gcc.h" 1
	dmb 0xF	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:283: }
	.loc 3 283 1
	.thumb
	.syntax unified
	nop	
.LBE33:
.LBE32:
.LBB34:
.LBB35:
@ CMSIS/cmsis_gcc.h:951:   __ASM volatile ("cpsie i" : : : "memory");
	.loc 3 951 3
	.syntax divided
@ 951 "CMSIS/cmsis_gcc.h" 1
	cpsie i	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:952: }
	.loc 3 952 1
	.thumb
	.syntax unified
	nop	
.LBE35:
.LBE34:
@ driver/plib_nvic.c:64: }
	.loc 1 64 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE80:
	.size	NVIC_Initialize, .-NVIC_Initialize
	.section	.text.NVIC_INT_Enable,"ax",%progbits
	.align	1
	.global	NVIC_INT_Enable
	.syntax unified
	.code	16
	.thumb_func
	.type	NVIC_INT_Enable, %function
NVIC_INT_Enable:
.LFB81:
	.loc 1 67 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
.LBB36:
.LBB37:
@ CMSIS/cmsis_gcc.h:282:   __ASM volatile ("dmb 0xF":::"memory");
	.loc 3 282 3
	.syntax divided
@ 282 "CMSIS/cmsis_gcc.h" 1
	dmb 0xF	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:283: }
	.loc 3 283 1
	.thumb
	.syntax unified
	nop	
.LBE37:
.LBE36:
.LBB38:
.LBB39:
@ CMSIS/cmsis_gcc.h:951:   __ASM volatile ("cpsie i" : : : "memory");
	.loc 3 951 3
	.syntax divided
@ 951 "CMSIS/cmsis_gcc.h" 1
	cpsie i	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:952: }
	.loc 3 952 1
	.thumb
	.syntax unified
	nop	
.LBE39:
.LBE38:
@ driver/plib_nvic.c:70: }
	.loc 1 70 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE81:
	.size	NVIC_INT_Enable, .-NVIC_INT_Enable
	.section	.text.NVIC_INT_Disable,"ax",%progbits
	.align	1
	.global	NVIC_INT_Disable
	.syntax unified
	.code	16
	.thumb_func
	.type	NVIC_INT_Disable, %function
NVIC_INT_Disable:
.LFB82:
	.loc 1 73 1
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
.LBB40:
.LBB41:
@ CMSIS/cmsis_gcc.h:1208:   __ASM volatile ("MRS %0, primask" : "=r" (result) );
	.loc 3 1208 3
	.syntax divided
@ 1208 "CMSIS/cmsis_gcc.h" 1
	MRS r3, primask	@ result
@ 0 "" 2
	.thumb
	.syntax unified
	str	r3, [r7]	@ result, result
@ CMSIS/cmsis_gcc.h:1209:   return(result);
	.loc 3 1209 9
	ldr	r2, [r7]	@ D.6077, result
.LBE41:
.LBE40:
@ driver/plib_nvic.c:74:     bool processorStatus = (__get_PRIMASK() == 0U);
	.loc 1 74 9 discriminator 1
	adds	r3, r7, #7	@ tmp118,,
	rsbs	r1, r2, #0	@ tmp120, D.6077
	adcs	r2, r2, r1	@ tmp119, D.6077, tmp120
	strb	r2, [r3]	@ tmp121, processorStatus
.LBB42:
.LBB43:
@ CMSIS/cmsis_gcc.h:962:   __ASM volatile ("cpsid i" : : : "memory");
	.loc 3 962 3
	.syntax divided
@ 962 "CMSIS/cmsis_gcc.h" 1
	cpsid i	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:963: }
	.loc 3 963 1
	.thumb
	.syntax unified
	nop	
.LBE43:
.LBE42:
.LBB44:
.LBB45:
@ CMSIS/cmsis_gcc.h:282:   __ASM volatile ("dmb 0xF":::"memory");
	.loc 3 282 3
	.syntax divided
@ 282 "CMSIS/cmsis_gcc.h" 1
	dmb 0xF	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:283: }
	.loc 3 283 1
	.thumb
	.syntax unified
	nop	
.LBE45:
.LBE44:
@ driver/plib_nvic.c:79:     return processorStatus;
	.loc 1 79 12
	adds	r3, r7, #7	@ tmp122,,
	ldrb	r3, [r3]	@ _4, processorStatus
@ driver/plib_nvic.c:80: }
	.loc 1 80 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE82:
	.size	NVIC_INT_Disable, .-NVIC_INT_Disable
	.section	.text.NVIC_INT_Restore,"ax",%progbits
	.align	1
	.global	NVIC_INT_Restore
	.syntax unified
	.code	16
	.thumb_func
	.type	NVIC_INT_Restore, %function
NVIC_INT_Restore:
.LFB83:
	.loc 1 83 1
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
	movs	r2, r0	@ tmp114, state
	adds	r3, r7, #7	@ tmp115,,
	strb	r2, [r3]	@ tmp116, state
@ driver/plib_nvic.c:84:     if( state == true )
	.loc 1 84 7
	adds	r3, r7, #7	@ tmp117,,
	ldrb	r3, [r3]	@ tmp118, state
	cbz	r3, .L16	@ tmp118,
.LBB46:
.LBB47:
@ CMSIS/cmsis_gcc.h:282:   __ASM volatile ("dmb 0xF":::"memory");
	.loc 3 282 3
	.syntax divided
@ 282 "CMSIS/cmsis_gcc.h" 1
	dmb 0xF	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:283: }
	.loc 3 283 1
	.thumb
	.syntax unified
	nop	
.LBE47:
.LBE46:
.LBB48:
.LBB49:
@ CMSIS/cmsis_gcc.h:951:   __ASM volatile ("cpsie i" : : : "memory");
	.loc 3 951 3
	.syntax divided
@ 951 "CMSIS/cmsis_gcc.h" 1
	cpsie i	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:952: }
	.loc 3 952 1
	.thumb
	.syntax unified
	b	.L17		@
.L16:
.LBE49:
.LBE48:
.LBB50:
.LBB51:
@ CMSIS/cmsis_gcc.h:962:   __ASM volatile ("cpsid i" : : : "memory");
	.loc 3 962 3
	.syntax divided
@ 962 "CMSIS/cmsis_gcc.h" 1
	cpsid i	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:963: }
	.loc 3 963 1
	.thumb
	.syntax unified
	nop	
.LBE51:
.LBE50:
.LBB52:
.LBB53:
@ CMSIS/cmsis_gcc.h:282:   __ASM volatile ("dmb 0xF":::"memory");
	.loc 3 282 3
	.syntax divided
@ 282 "CMSIS/cmsis_gcc.h" 1
	dmb 0xF	
@ 0 "" 2
@ CMSIS/cmsis_gcc.h:283: }
	.loc 3 283 1
	.thumb
	.syntax unified
	nop	
.L17:
.LBE53:
.LBE52:
@ driver/plib_nvic.c:94: }
	.loc 1 94 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE83:
	.size	NVIC_INT_Restore, .-NVIC_INT_Restore
	.section	.text.NVIC_INT_SourceDisable,"ax",%progbits
	.align	1
	.global	NVIC_INT_SourceDisable
	.syntax unified
	.code	16
	.thumb_func
	.type	NVIC_INT_SourceDisable, %function
NVIC_INT_SourceDisable:
.LFB84:
	.loc 1 97 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r7, lr}	@
	.cfi_def_cfa_offset 16
	.cfi_offset 4, -16
	.cfi_offset 5, -12
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #16	@,,
	.cfi_def_cfa_offset 32
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
	movs	r2, r0	@ tmp117, source
	adds	r3, r7, #7	@ tmp118,,
	strb	r2, [r3]	@ tmp119, source
@ driver/plib_nvic.c:101:     processorStatus = NVIC_INT_Disable();
	.loc 1 101 23
	movs	r5, #15	@ tmp137,
	adds	r4, r7, r5	@ tmp120,, tmp137
	bl	NVIC_INT_Disable		@
	movs	r3, r0	@ tmp121,
	strb	r3, [r4]	@ tmp123, processorStatus
@ driver/plib_nvic.c:102:     intSrcStatus = (NVIC_GetEnableIRQ(source) != 0U);
	.loc 1 102 21
	adds	r3, r7, #7	@ tmp124,,
	ldrb	r3, [r3]	@ tmp125, source
	sxtb	r3, r3	@ tmp125, tmp125
	movs	r0, r3	@, tmp125
	bl	__NVIC_GetEnableIRQ		@
	movs	r2, r0	@ _1,
@ driver/plib_nvic.c:102:     intSrcStatus = (NVIC_GetEnableIRQ(source) != 0U);
	.loc 1 102 18 discriminator 1
	movs	r4, #14	@ tmp138,
	adds	r3, r7, r4	@ tmp126,, tmp138
	subs	r1, r2, #1	@ tmp128, _1
	sbcs	r2, r2, r1	@ tmp127, _1, tmp128
	strb	r2, [r3]	@ tmp129, intSrcStatus
@ driver/plib_nvic.c:103:     NVIC_DisableIRQ( source );
	.loc 1 103 5
	adds	r3, r7, #7	@ tmp130,,
	ldrb	r3, [r3]	@ tmp131, source
	sxtb	r3, r3	@ tmp131, tmp131
	movs	r0, r3	@, tmp131
	bl	__NVIC_DisableIRQ		@
@ driver/plib_nvic.c:104:     NVIC_INT_Restore( processorStatus );
	.loc 1 104 5
	adds	r3, r7, r5	@ tmp132,, tmp139
	ldrb	r3, [r3]	@ tmp133, processorStatus
	movs	r0, r3	@, tmp133
	bl	NVIC_INT_Restore		@
@ driver/plib_nvic.c:107:     return intSrcStatus;
	.loc 1 107 12
	adds	r3, r7, r4	@ tmp134,, tmp140
	ldrb	r3, [r3]	@ _10, intSrcStatus
@ driver/plib_nvic.c:108: }
	.loc 1 108 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #16	@,,
	@ sp needed	@
	pop	{r4, r5, r7, pc}
	.cfi_endproc
.LFE84:
	.size	NVIC_INT_SourceDisable, .-NVIC_INT_SourceDisable
	.section	.text.NVIC_INT_SourceRestore,"ax",%progbits
	.align	1
	.global	NVIC_INT_SourceRestore
	.syntax unified
	.code	16
	.thumb_func
	.type	NVIC_INT_SourceRestore, %function
NVIC_INT_SourceRestore:
.LFB85:
	.loc 1 111 1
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
	movs	r2, r0	@ tmp114, source
	adds	r3, r7, #7	@ tmp115,,
	strb	r2, [r3]	@ tmp116, source
	adds	r3, r7, #6	@ tmp118,,
	adds	r2, r1, #0	@ tmp119, tmp117
	strb	r2, [r3]	@ tmp119, status
@ driver/plib_nvic.c:112:     if( status ) {
	.loc 1 112 7
	adds	r3, r7, #6	@ tmp120,,
	ldrb	r3, [r3]	@ tmp121, status
	cbz	r3, .L23	@ tmp121,
@ driver/plib_nvic.c:113:        NVIC_EnableIRQ( source );
	.loc 1 113 8
	adds	r3, r7, #7	@ tmp122,,
	ldrb	r3, [r3]	@ tmp123, source
	sxtb	r3, r3	@ tmp123, tmp123
	movs	r0, r3	@, tmp123
	bl	__NVIC_EnableIRQ		@
@ driver/plib_nvic.c:116:     return;
	.loc 1 116 5
	nop	
.L23:
	nop	
@ driver/plib_nvic.c:117: }
	.loc 1 117 1
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE85:
	.size	NVIC_INT_SourceRestore, .-NVIC_INT_SourceRestore
	.text
.Letext0:
	.file 4 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 5 "driver/pic32cm2532le00048.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x60d
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x12
	.4byte	.LASF126
	.byte	0xc
	.4byte	.LASF127
	.4byte	.LASF128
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
	.uleb128 0x9
	.4byte	.LASF6
	.byte	0x4
	.byte	0x28
	.byte	0x12
	.4byte	0x40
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
	.uleb128 0x9
	.4byte	.LASF7
	.byte	0x4
	.byte	0x34
	.byte	0x1b
	.4byte	0x6d
	.uleb128 0xa
	.4byte	0x5c
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x2
	.byte	0x8
	.byte	0x7
	.4byte	.LASF9
	.uleb128 0x13
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0x14
	.4byte	.LASF118
	.byte	0x5
	.byte	0x1
	.4byte	0x26
	.byte	0x5
	.byte	0x47
	.byte	0xe
	.4byte	0x27c
	.uleb128 0x5
	.4byte	.LASF11
	.sleb128 -15
	.uleb128 0x5
	.4byte	.LASF12
	.sleb128 -14
	.uleb128 0x5
	.4byte	.LASF13
	.sleb128 -13
	.uleb128 0x5
	.4byte	.LASF14
	.sleb128 -5
	.uleb128 0x5
	.4byte	.LASF15
	.sleb128 -2
	.uleb128 0x5
	.4byte	.LASF16
	.sleb128 -1
	.uleb128 0x1
	.4byte	.LASF17
	.byte	0
	.uleb128 0x1
	.4byte	.LASF18
	.byte	0
	.uleb128 0x1
	.4byte	.LASF19
	.byte	0
	.uleb128 0x1
	.4byte	.LASF20
	.byte	0
	.uleb128 0x1
	.4byte	.LASF21
	.byte	0
	.uleb128 0x1
	.4byte	.LASF22
	.byte	0x1
	.uleb128 0x1
	.4byte	.LASF23
	.byte	0x2
	.uleb128 0x1
	.4byte	.LASF24
	.byte	0x3
	.uleb128 0x1
	.4byte	.LASF25
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF26
	.byte	0x5
	.uleb128 0x1
	.4byte	.LASF27
	.byte	0x6
	.uleb128 0x1
	.4byte	.LASF28
	.byte	0x7
	.uleb128 0x1
	.4byte	.LASF29
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF30
	.byte	0x9
	.uleb128 0x1
	.4byte	.LASF31
	.byte	0xa
	.uleb128 0x1
	.4byte	.LASF32
	.byte	0xb
	.uleb128 0x1
	.4byte	.LASF33
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF34
	.byte	0xd
	.uleb128 0x1
	.4byte	.LASF35
	.byte	0xf
	.uleb128 0x1
	.4byte	.LASF36
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF37
	.byte	0x11
	.uleb128 0x1
	.4byte	.LASF38
	.byte	0x12
	.uleb128 0x1
	.4byte	.LASF39
	.byte	0x13
	.uleb128 0x1
	.4byte	.LASF40
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF41
	.byte	0x15
	.uleb128 0x1
	.4byte	.LASF42
	.byte	0x16
	.uleb128 0x1
	.4byte	.LASF43
	.byte	0x17
	.uleb128 0x1
	.4byte	.LASF44
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF45
	.byte	0x19
	.uleb128 0x1
	.4byte	.LASF46
	.byte	0x1a
	.uleb128 0x1
	.4byte	.LASF47
	.byte	0x1b
	.uleb128 0x1
	.4byte	.LASF48
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF49
	.byte	0x1e
	.uleb128 0x1
	.4byte	.LASF50
	.byte	0x1f
	.uleb128 0x1
	.4byte	.LASF51
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF52
	.byte	0x21
	.uleb128 0x1
	.4byte	.LASF53
	.byte	0x22
	.uleb128 0x1
	.4byte	.LASF54
	.byte	0x23
	.uleb128 0x1
	.4byte	.LASF55
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF56
	.byte	0x25
	.uleb128 0x1
	.4byte	.LASF57
	.byte	0x26
	.uleb128 0x1
	.4byte	.LASF58
	.byte	0x27
	.uleb128 0x1
	.4byte	.LASF59
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF60
	.byte	0x29
	.uleb128 0x1
	.4byte	.LASF61
	.byte	0x2a
	.uleb128 0x1
	.4byte	.LASF62
	.byte	0x2b
	.uleb128 0x1
	.4byte	.LASF63
	.byte	0x2c
	.uleb128 0x1
	.4byte	.LASF64
	.byte	0x2d
	.uleb128 0x1
	.4byte	.LASF65
	.byte	0x2e
	.uleb128 0x1
	.4byte	.LASF66
	.byte	0x2f
	.uleb128 0x1
	.4byte	.LASF67
	.byte	0x30
	.uleb128 0x1
	.4byte	.LASF68
	.byte	0x31
	.uleb128 0x1
	.4byte	.LASF69
	.byte	0x32
	.uleb128 0x1
	.4byte	.LASF70
	.byte	0x33
	.uleb128 0x1
	.4byte	.LASF71
	.byte	0x34
	.uleb128 0x1
	.4byte	.LASF72
	.byte	0x35
	.uleb128 0x1
	.4byte	.LASF73
	.byte	0x36
	.uleb128 0x1
	.4byte	.LASF74
	.byte	0x37
	.uleb128 0x1
	.4byte	.LASF75
	.byte	0x38
	.uleb128 0x1
	.4byte	.LASF76
	.byte	0x39
	.uleb128 0x1
	.4byte	.LASF77
	.byte	0x3a
	.uleb128 0x1
	.4byte	.LASF78
	.byte	0x3b
	.uleb128 0x1
	.4byte	.LASF79
	.byte	0x3c
	.uleb128 0x1
	.4byte	.LASF80
	.byte	0x3d
	.uleb128 0x1
	.4byte	.LASF81
	.byte	0x3e
	.uleb128 0x1
	.4byte	.LASF82
	.byte	0x3f
	.uleb128 0x1
	.4byte	.LASF83
	.byte	0x40
	.uleb128 0x1
	.4byte	.LASF84
	.byte	0x41
	.uleb128 0x1
	.4byte	.LASF85
	.byte	0x42
	.uleb128 0x1
	.4byte	.LASF86
	.byte	0x43
	.uleb128 0x1
	.4byte	.LASF87
	.byte	0x44
	.uleb128 0x1
	.4byte	.LASF88
	.byte	0x45
	.uleb128 0x1
	.4byte	.LASF89
	.byte	0x46
	.uleb128 0x1
	.4byte	.LASF90
	.byte	0x46
	.byte	0
	.uleb128 0x9
	.4byte	.LASF91
	.byte	0x5
	.byte	0x9d
	.byte	0x3
	.4byte	0x89
	.uleb128 0x15
	.2byte	0x4f0
	.byte	0x2
	.2byte	0x161
	.byte	0x9
	.4byte	0x347
	.uleb128 0x7
	.4byte	.LASF92
	.2byte	0x163
	.byte	0x15
	.4byte	0x357
	.byte	0
	.uleb128 0x7
	.4byte	.LASF93
	.2byte	0x164
	.byte	0x12
	.4byte	0x35c
	.byte	0x40
	.uleb128 0x7
	.4byte	.LASF94
	.2byte	0x165
	.byte	0x15
	.4byte	0x357
	.byte	0x80
	.uleb128 0x7
	.4byte	.LASF95
	.2byte	0x166
	.byte	0x12
	.4byte	0x35c
	.byte	0xc0
	.uleb128 0x4
	.4byte	.LASF96
	.2byte	0x167
	.byte	0x15
	.4byte	0x357
	.2byte	0x100
	.uleb128 0x4
	.4byte	.LASF97
	.2byte	0x168
	.byte	0x12
	.4byte	0x35c
	.2byte	0x140
	.uleb128 0x4
	.4byte	.LASF98
	.2byte	0x169
	.byte	0x15
	.4byte	0x357
	.2byte	0x180
	.uleb128 0x4
	.4byte	.LASF99
	.2byte	0x16a
	.byte	0x12
	.4byte	0x35c
	.2byte	0x1c0
	.uleb128 0x4
	.4byte	.LASF100
	.2byte	0x16b
	.byte	0x15
	.4byte	0x357
	.2byte	0x200
	.uleb128 0x4
	.4byte	.LASF101
	.2byte	0x16c
	.byte	0x12
	.4byte	0x35c
	.2byte	0x240
	.uleb128 0x4
	.4byte	.LASF102
	.2byte	0x16d
	.byte	0x15
	.4byte	0x357
	.2byte	0x280
	.uleb128 0x4
	.4byte	.LASF103
	.2byte	0x16e
	.byte	0x12
	.4byte	0x35c
	.2byte	0x2c0
	.uleb128 0x16
	.ascii	"IPR\000"
	.byte	0x2
	.2byte	0x16f
	.byte	0x15
	.4byte	0x37c
	.2byte	0x300
	.byte	0
	.uleb128 0xb
	.4byte	0x68
	.4byte	0x357
	.uleb128 0xc
	.4byte	0x82
	.byte	0xf
	.byte	0
	.uleb128 0xa
	.4byte	0x347
	.uleb128 0xb
	.4byte	0x5c
	.4byte	0x36c
	.uleb128 0xc
	.4byte	0x82
	.byte	0xf
	.byte	0
	.uleb128 0xb
	.4byte	0x68
	.4byte	0x37c
	.uleb128 0xc
	.4byte	0x82
	.byte	0x7b
	.byte	0
	.uleb128 0xa
	.4byte	0x36c
	.uleb128 0x17
	.4byte	.LASF104
	.byte	0x2
	.2byte	0x170
	.byte	0x3
	.4byte	0x288
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF105
	.uleb128 0x18
	.4byte	.LASF111
	.byte	0x1
	.byte	0x6e
	.byte	0x6
	.4byte	.LFB85
	.4byte	.LFE85-.LFB85
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x3c8
	.uleb128 0x8
	.4byte	.LASF106
	.byte	0x6e
	.byte	0x28
	.4byte	0x27c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.uleb128 0x8
	.4byte	.LASF107
	.byte	0x6e
	.byte	0x34
	.4byte	0x3c8
	.uleb128 0x2
	.byte	0x91
	.sleb128 -10
	.byte	0
	.uleb128 0x2
	.byte	0x1
	.byte	0x2
	.4byte	.LASF108
	.uleb128 0x19
	.4byte	.LASF114
	.byte	0x1
	.byte	0x60
	.byte	0x5
	.4byte	0x3c8
	.4byte	.LFB84
	.4byte	.LFE84-.LFB84
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x412
	.uleb128 0x8
	.4byte	.LASF106
	.byte	0x60
	.byte	0x27
	.4byte	0x27c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -25
	.uleb128 0xd
	.4byte	.LASF109
	.byte	0x62
	.4byte	0x3c8
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.uleb128 0xd
	.4byte	.LASF110
	.byte	0x63
	.4byte	0x3c8
	.uleb128 0x2
	.byte	0x91
	.sleb128 -18
	.byte	0
	.uleb128 0xe
	.4byte	.LASF112
	.byte	0x52
	.4byte	.LFB83
	.4byte	.LFE83-.LFB83
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x471
	.uleb128 0x8
	.4byte	.LASF113
	.byte	0x52
	.byte	0x1c
	.4byte	0x3c8
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.uleb128 0x3
	.4byte	0x5fb
	.4byte	.LBB46
	.4byte	.LBE46-.LBB46
	.byte	0x56
	.byte	0x9
	.uleb128 0x3
	.4byte	0x5f4
	.4byte	.LBB48
	.4byte	.LBE48-.LBB48
	.byte	0x57
	.byte	0x9
	.uleb128 0x3
	.4byte	0x5ed
	.4byte	.LBB50
	.4byte	.LBE50-.LBB50
	.byte	0x5b
	.byte	0x9
	.uleb128 0x3
	.4byte	0x5fb
	.4byte	.LBB52
	.4byte	.LBE52-.LBB52
	.byte	0x5c
	.byte	0x9
	.byte	0
	.uleb128 0x1a
	.4byte	.LASF115
	.byte	0x1
	.byte	0x48
	.byte	0x5
	.4byte	0x3c8
	.4byte	.LFB82
	.4byte	.LFE82-.LFB82
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x4d4
	.uleb128 0xd
	.4byte	.LASF109
	.byte	0x4a
	.4byte	0x3c8
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.uleb128 0x1b
	.4byte	0x5cd
	.4byte	.LBB40
	.4byte	.LBE40-.LBB40
	.byte	0x1
	.byte	0x4a
	.byte	0x1c
	.4byte	0x4b5
	.uleb128 0x1c
	.4byte	0x5df
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x3
	.4byte	0x5ed
	.4byte	.LBB42
	.4byte	.LBE42-.LBB42
	.byte	0x4c
	.byte	0x5
	.uleb128 0x3
	.4byte	0x5fb
	.4byte	.LBB44
	.4byte	.LBE44-.LBB44
	.byte	0x4d
	.byte	0x5
	.byte	0
	.uleb128 0xe
	.4byte	.LASF116
	.byte	0x42
	.4byte	.LFB81
	.4byte	.LFE81-.LFB81
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x507
	.uleb128 0x3
	.4byte	0x5fb
	.4byte	.LBB36
	.4byte	.LBE36-.LBB36
	.byte	0x44
	.byte	0x5
	.uleb128 0x3
	.4byte	0x5f4
	.4byte	.LBB38
	.4byte	.LBE38-.LBB38
	.byte	0x45
	.byte	0x5
	.byte	0
	.uleb128 0xe
	.4byte	.LASF117
	.byte	0x33
	.4byte	.LFB80
	.4byte	.LFE80-.LFB80
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x53a
	.uleb128 0x3
	.4byte	0x5fb
	.4byte	.LBB32
	.4byte	.LBE32-.LBB32
	.byte	0x37
	.byte	0x5
	.uleb128 0x3
	.4byte	0x5f4
	.4byte	.LBB34
	.4byte	.LBE34-.LBB34
	.byte	0x38
	.byte	0x5
	.byte	0
	.uleb128 0x10
	.4byte	.LASF119
	.2byte	0x61a
	.4byte	.LFB52
	.4byte	.LFE52-.LFB52
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x57d
	.uleb128 0xf
	.4byte	.LASF118
	.2byte	0x61a
	.byte	0x30
	.4byte	0x27c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.uleb128 0x11
	.4byte	0x602
	.4byte	.LBB28
	.4byte	.LBE28-.LBB28
	.2byte	0x61f
	.uleb128 0x11
	.4byte	0x609
	.4byte	.LBB30
	.4byte	.LBE30-.LBB30
	.2byte	0x620
	.byte	0
	.uleb128 0x1d
	.4byte	.LASF129
	.byte	0x2
	.2byte	0x607
	.byte	0x18
	.4byte	0x5c
	.4byte	.LFB51
	.4byte	.LFE51-.LFB51
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x5a8
	.uleb128 0xf
	.4byte	.LASF118
	.2byte	0x607
	.byte	0x36
	.4byte	0x27c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.byte	0
	.uleb128 0x10
	.4byte	.LASF120
	.2byte	0x5f4
	.4byte	.LFB50
	.4byte	.LFE50-.LFB50
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x5cd
	.uleb128 0xf
	.4byte	.LASF118
	.2byte	0x5f4
	.byte	0x2f
	.4byte	0x27c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.byte	0
	.uleb128 0x1e
	.4byte	.LASF130
	.byte	0x3
	.2byte	0x4b4
	.byte	0x37
	.4byte	0x5c
	.byte	0x3
	.4byte	0x5ed
	.uleb128 0x1f
	.4byte	.LASF131
	.byte	0x3
	.2byte	0x4b6
	.byte	0xc
	.4byte	0x5c
	.byte	0
	.uleb128 0x6
	.4byte	.LASF121
	.2byte	0x3c0
	.uleb128 0x6
	.4byte	.LASF122
	.2byte	0x3b5
	.uleb128 0x6
	.4byte	.LASF123
	.2byte	0x118
	.uleb128 0x6
	.4byte	.LASF124
	.2byte	0x10d
	.uleb128 0x6
	.4byte	.LASF125
	.2byte	0x102
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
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
	.uleb128 0x1d
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xd
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 3
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 51
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x20
	.uleb128 0x21
	.sleb128 3
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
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
	.uleb128 0x8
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
	.uleb128 0x9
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
	.uleb128 0xa
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xd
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
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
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
	.uleb128 0xf
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 20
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
	.uleb128 0x11
	.uleb128 0x1d
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x59
	.uleb128 0x5
	.uleb128 0x57
	.uleb128 0x21
	.sleb128 5
	.byte	0
	.byte	0
	.uleb128 0x12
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
	.uleb128 0x13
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
	.uleb128 0x14
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0x15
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
	.uleb128 0x16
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
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x17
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
	.uleb128 0x18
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
	.uleb128 0x19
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
	.uleb128 0x1a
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
	.uleb128 0x1b
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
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
	.uleb128 0x1e
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0x34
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
	.byte	0
	.section	.debug_aranges,"",%progbits
	.4byte	0x5c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB50
	.4byte	.LFE50-.LFB50
	.4byte	.LFB51
	.4byte	.LFE51-.LFB51
	.4byte	.LFB52
	.4byte	.LFE52-.LFB52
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
	.4byte	.LFB50
	.uleb128 .LFE50-.LFB50
	.byte	0x7
	.4byte	.LFB51
	.uleb128 .LFE51-.LFB51
	.byte	0x7
	.4byte	.LFB52
	.uleb128 .LFE52-.LFB52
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
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF98:
	.ascii	"ICPR\000"
.LASF51:
	.ascii	"SERCOM0_1_IRQn\000"
.LASF19:
	.ascii	"OSCCTRL_IRQn\000"
.LASF34:
	.ascii	"NVMCTRL_IRQn\000"
.LASF116:
	.ascii	"NVIC_INT_Enable\000"
.LASF69:
	.ascii	"SERCOM4_OTHER_IRQn\000"
.LASF43:
	.ascii	"EVSYS_2_IRQn\000"
.LASF121:
	.ascii	"__disable_irq\000"
.LASF9:
	.ascii	"long long unsigned int\000"
.LASF27:
	.ascii	"EIC_EXTINT_3_IRQn\000"
.LASF96:
	.ascii	"ISPR\000"
.LASF63:
	.ascii	"SERCOM3_1_IRQn\000"
.LASF11:
	.ascii	"Reset_IRQn\000"
.LASF109:
	.ascii	"processorStatus\000"
.LASF3:
	.ascii	"long long int\000"
.LASF0:
	.ascii	"signed char\000"
.LASF52:
	.ascii	"SERCOM0_2_IRQn\000"
.LASF81:
	.ascii	"ADC_OTHER_IRQn\000"
.LASF113:
	.ascii	"state\000"
.LASF2:
	.ascii	"long int\000"
.LASF54:
	.ascii	"SERCOM1_0_IRQn\000"
.LASF44:
	.ascii	"EVSYS_3_IRQn\000"
.LASF59:
	.ascii	"SERCOM2_1_IRQn\000"
.LASF28:
	.ascii	"EIC_EXTINT_4_IRQn\000"
.LASF68:
	.ascii	"SERCOM4_2_IRQn\000"
.LASF35:
	.ascii	"DMAC_0_IRQn\000"
.LASF126:
	.ascii	"GNU C99 13.2.1 20231009 -mthumb -mcpu=cortex-m23 -m"
	.ascii	"float-abi=soft -march=armv8-m.base -g -std=c99 -ffu"
	.ascii	"nction-sections -fdata-sections\000"
.LASF57:
	.ascii	"SERCOM1_OTHER_IRQn\000"
.LASF13:
	.ascii	"HardFault_IRQn\000"
.LASF119:
	.ascii	"__NVIC_DisableIRQ\000"
.LASF17:
	.ascii	"MCLK_IRQn\000"
.LASF130:
	.ascii	"__get_PRIMASK\000"
.LASF48:
	.ascii	"EVSYS_7_IRQn\000"
.LASF58:
	.ascii	"SERCOM2_0_IRQn\000"
.LASF73:
	.ascii	"SERCOM5_OTHER_IRQn\000"
.LASF61:
	.ascii	"SERCOM2_OTHER_IRQn\000"
.LASF10:
	.ascii	"unsigned int\000"
.LASF87:
	.ascii	"TRNG_IRQn\000"
.LASF8:
	.ascii	"long unsigned int\000"
.LASF29:
	.ascii	"EIC_EXTINT_5_IRQn\000"
.LASF80:
	.ascii	"TCC3_IRQn\000"
.LASF36:
	.ascii	"DMAC_1_IRQn\000"
.LASF14:
	.ascii	"SVCall_IRQn\000"
.LASF5:
	.ascii	"short unsigned int\000"
.LASF70:
	.ascii	"SERCOM5_0_IRQn\000"
.LASF117:
	.ascii	"NVIC_Initialize\000"
.LASF111:
	.ascii	"NVIC_INT_SourceRestore\000"
.LASF40:
	.ascii	"USB_IRQn\000"
.LASF60:
	.ascii	"SERCOM2_2_IRQn\000"
.LASF24:
	.ascii	"EIC_EXTINT_0_IRQn\000"
.LASF127:
	.ascii	"driver/plib_nvic.c\000"
.LASF124:
	.ascii	"__DSB\000"
.LASF112:
	.ascii	"NVIC_INT_Restore\000"
.LASF16:
	.ascii	"SysTick_IRQn\000"
.LASF30:
	.ascii	"EIC_EXTINT_6_IRQn\000"
.LASF74:
	.ascii	"TC0_IRQn\000"
.LASF118:
	.ascii	"IRQn\000"
.LASF37:
	.ascii	"DMAC_2_IRQn\000"
.LASF49:
	.ascii	"PAC_IRQn\000"
.LASF106:
	.ascii	"source\000"
.LASF71:
	.ascii	"SERCOM5_1_IRQn\000"
.LASF100:
	.ascii	"IABR\000"
.LASF41:
	.ascii	"EVSYS_0_IRQn\000"
.LASF64:
	.ascii	"SERCOM3_2_IRQn\000"
.LASF125:
	.ascii	"__ISB\000"
.LASF94:
	.ascii	"ICER\000"
.LASF25:
	.ascii	"EIC_EXTINT_1_IRQn\000"
.LASF86:
	.ascii	"PTC_IRQn\000"
.LASF122:
	.ascii	"__enable_irq\000"
.LASF39:
	.ascii	"DMAC_OTHER_IRQn\000"
.LASF33:
	.ascii	"FREQM_IRQn\000"
.LASF75:
	.ascii	"TC1_IRQn\000"
.LASF38:
	.ascii	"DMAC_3_IRQn\000"
.LASF93:
	.ascii	"RESERVED0\000"
.LASF97:
	.ascii	"RESERVED2\000"
.LASF99:
	.ascii	"RESERVED3\000"
.LASF101:
	.ascii	"RESERVED4\000"
.LASF103:
	.ascii	"RESERVED5\000"
.LASF45:
	.ascii	"EVSYS_4_IRQn\000"
.LASF108:
	.ascii	"_Bool\000"
.LASF6:
	.ascii	"int32_t\000"
.LASF4:
	.ascii	"unsigned char\000"
.LASF123:
	.ascii	"__DMB\000"
.LASF1:
	.ascii	"short int\000"
.LASF92:
	.ascii	"ISER\000"
.LASF104:
	.ascii	"NVIC_Type\000"
.LASF102:
	.ascii	"ITNS\000"
.LASF89:
	.ascii	"TRAM_IRQn\000"
.LASF26:
	.ascii	"EIC_EXTINT_2_IRQn\000"
.LASF77:
	.ascii	"TCC0_IRQn\000"
.LASF65:
	.ascii	"SERCOM3_OTHER_IRQn\000"
.LASF66:
	.ascii	"SERCOM4_0_IRQn\000"
.LASF110:
	.ascii	"intSrcStatus\000"
.LASF83:
	.ascii	"AC_IRQn\000"
.LASF120:
	.ascii	"__NVIC_EnableIRQ\000"
.LASF115:
	.ascii	"NVIC_INT_Disable\000"
.LASF76:
	.ascii	"TC2_IRQn\000"
.LASF91:
	.ascii	"IRQn_Type\000"
.LASF7:
	.ascii	"uint32_t\000"
.LASF15:
	.ascii	"PendSV_IRQn\000"
.LASF88:
	.ascii	"I2S_IRQn\000"
.LASF46:
	.ascii	"EVSYS_5_IRQn\000"
.LASF18:
	.ascii	"OSC32KCTRL_IRQn\000"
.LASF105:
	.ascii	"char\000"
.LASF129:
	.ascii	"__NVIC_GetEnableIRQ\000"
.LASF12:
	.ascii	"NonMaskableInt_IRQn\000"
.LASF22:
	.ascii	"WDT_IRQn\000"
.LASF78:
	.ascii	"TCC1_IRQn\000"
.LASF32:
	.ascii	"EIC_OTHER_IRQn\000"
.LASF67:
	.ascii	"SERCOM4_1_IRQn\000"
.LASF21:
	.ascii	"SUPC_IRQn\000"
.LASF56:
	.ascii	"SERCOM1_2_IRQn\000"
.LASF20:
	.ascii	"PM_IRQn\000"
.LASF47:
	.ascii	"EVSYS_6_IRQn\000"
.LASF114:
	.ascii	"NVIC_INT_SourceDisable\000"
.LASF107:
	.ascii	"status\000"
.LASF53:
	.ascii	"SERCOM0_OTHER_IRQn\000"
.LASF31:
	.ascii	"EIC_EXTINT_7_IRQn\000"
.LASF50:
	.ascii	"SERCOM0_0_IRQn\000"
.LASF95:
	.ascii	"RSERVED1\000"
.LASF128:
	.ascii	"/home/sebastian/projects/ASM-60\000"
.LASF79:
	.ascii	"TCC2_IRQn\000"
.LASF72:
	.ascii	"SERCOM5_2_IRQn\000"
.LASF90:
	.ascii	"PERIPH_MAX_IRQn\000"
.LASF84:
	.ascii	"DAC_UNDERRUN_IRQn\000"
.LASF42:
	.ascii	"EVSYS_1_IRQn\000"
.LASF85:
	.ascii	"DAC_EMPTY_IRQn\000"
.LASF23:
	.ascii	"RTC_IRQn\000"
.LASF55:
	.ascii	"SERCOM1_1_IRQn\000"
.LASF131:
	.ascii	"result\000"
.LASF82:
	.ascii	"ADC_RESRDY_IRQn\000"
.LASF62:
	.ascii	"SERCOM3_0_IRQn\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
