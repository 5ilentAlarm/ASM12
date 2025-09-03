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
	.file	"startup_pic32cm2532le00048.c"
@ GNU C99 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mthumb -mcpu=cortex-m23 -mfloat-abi=soft -march=armv8-m.base -g -std=c99 -ffunction-sections -fdata-sections
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "startup_pic32cm2532le00048.c"
	.global	exception_table
	.section	.vectors,"a"
	.align	2
	.type	exception_table, %object
	.size	exception_table, 348
exception_table:
@ pvStack:
	.word	_estack
@ pfnReset_Handler:
	.word	Reset_Handler
@ pfnNonMaskableInt_Handler:
	.word	NonMaskableInt_Handler
@ pfnHardFault_Handler:
	.word	HardFault_Handler
@ pvReservedC12:
	.word	0
@ pvReservedC11:
	.word	0
@ pvReservedC10:
	.word	0
@ pvReservedC9:
	.word	0
@ pvReservedC8:
	.word	0
@ pvReservedC7:
	.word	0
@ pvReservedC6:
	.word	0
@ pfnSVCall_Handler:
	.word	SVCall_Handler
@ pvReservedC4:
	.word	0
@ pvReservedC3:
	.word	0
@ pfnPendSV_Handler:
	.word	PendSV_Handler
@ pfnSysTick_Handler:
	.word	SysTick_Handler
@ pfnSYSTEM_Handler:
	.word	SYSTEM_Handler
@ pfnWDT_Handler:
	.word	WDT_Handler
@ pfnRTC_Handler:
	.word	RTC_Handler
@ pfnEIC_EXTINT_0_Handler:
	.word	EIC_EXTINT_0_Handler
@ pfnEIC_EXTINT_1_Handler:
	.word	EIC_EXTINT_1_Handler
@ pfnEIC_EXTINT_2_Handler:
	.word	EIC_EXTINT_2_Handler
@ pfnEIC_EXTINT_3_Handler:
	.word	EIC_EXTINT_3_Handler
@ pfnEIC_EXTINT_4_Handler:
	.word	EIC_EXTINT_4_Handler
@ pfnEIC_EXTINT_5_Handler:
	.word	EIC_EXTINT_5_Handler
@ pfnEIC_EXTINT_6_Handler:
	.word	EIC_EXTINT_6_Handler
@ pfnEIC_EXTINT_7_Handler:
	.word	EIC_EXTINT_7_Handler
@ pfnEIC_OTHER_Handler:
	.word	EIC_OTHER_Handler
@ pfnFREQM_Handler:
	.word	FREQM_Handler
@ pfnNVMCTRL_Handler:
	.word	NVMCTRL_Handler
@ pvReserved14:
	.word	0
@ pfnDMAC_0_Handler:
	.word	DMAC_0_Handler
@ pfnDMAC_1_Handler:
	.word	DMAC_1_Handler
@ pfnDMAC_2_Handler:
	.word	DMAC_2_Handler
@ pfnDMAC_3_Handler:
	.word	DMAC_3_Handler
@ pfnDMAC_OTHER_Handler:
	.word	DMAC_OTHER_Handler
@ pfnUSB_Handler:
	.word	USB_Handler
@ pfnEVSYS_0_Handler:
	.word	EVSYS_0_Handler
@ pfnEVSYS_1_Handler:
	.word	EVSYS_1_Handler
@ pfnEVSYS_2_Handler:
	.word	EVSYS_2_Handler
@ pfnEVSYS_3_Handler:
	.word	EVSYS_3_Handler
@ pfnEVSYS_4_Handler:
	.word	EVSYS_4_Handler
@ pfnEVSYS_5_Handler:
	.word	EVSYS_5_Handler
@ pfnEVSYS_6_Handler:
	.word	EVSYS_6_Handler
@ pfnEVSYS_7_Handler:
	.word	EVSYS_7_Handler
@ pvReserved29:
	.word	0
@ pfnPAC_Handler:
	.word	PAC_Handler
@ pfnSERCOM0_0_Handler:
	.word	SERCOM0_0_Handler
@ pfnSERCOM0_1_Handler:
	.word	SERCOM0_1_Handler
@ pfnSERCOM0_2_Handler:
	.word	SERCOM0_2_Handler
@ pfnSERCOM0_OTHER_Handler:
	.word	SERCOM0_OTHER_Handler
@ pfnSERCOM1_0_Handler:
	.word	SERCOM1_0_Handler
@ pfnSERCOM1_1_Handler:
	.word	SERCOM1_1_Handler
@ pfnSERCOM1_2_Handler:
	.word	SERCOM1_2_Handler
@ pfnSERCOM1_OTHER_Handler:
	.word	SERCOM1_OTHER_Handler
@ pfnSERCOM2_0_Handler:
	.word	SERCOM2_0_Handler
@ pfnSERCOM2_1_Handler:
	.word	SERCOM2_1_Handler
@ pfnSERCOM2_2_Handler:
	.word	SERCOM2_2_Handler
@ pfnSERCOM2_OTHER_Handler:
	.word	SERCOM2_OTHER_Handler
@ pfnSERCOM3_0_Handler:
	.word	SERCOM3_0_Handler
@ pfnSERCOM3_1_Handler:
	.word	SERCOM3_1_Handler
@ pfnSERCOM3_2_Handler:
	.word	SERCOM3_2_Handler
@ pfnSERCOM3_OTHER_Handler:
	.word	SERCOM3_OTHER_Handler
@ pfnSERCOM4_0_Handler:
	.word	SERCOM4_0_Handler
@ pfnSERCOM4_1_Handler:
	.word	SERCOM4_1_Handler
@ pfnSERCOM4_2_Handler:
	.word	SERCOM4_2_Handler
@ pfnSERCOM4_OTHER_Handler:
	.word	SERCOM4_OTHER_Handler
@ pfnSERCOM5_0_Handler:
	.word	SERCOM5_0_Handler
@ pfnSERCOM5_1_Handler:
	.word	SERCOM5_1_Handler
@ pfnSERCOM5_2_Handler:
	.word	SERCOM5_2_Handler
@ pfnSERCOM5_OTHER_Handler:
	.word	SERCOM5_OTHER_Handler
@ pfnTC0_Handler:
	.word	TC0_Handler
@ pfnTC1_Handler:
	.word	TC1_Handler
@ pfnTC2_Handler:
	.word	TC2_Handler
@ pfnTCC0_Handler:
	.word	TCC0_Handler
@ pfnTCC1_Handler:
	.word	TCC1_Handler
@ pfnTCC2_Handler:
	.word	TCC2_Handler
@ pfnTCC3_Handler:
	.word	TCC3_Handler
@ pfnADC_OTHER_Handler:
	.word	ADC_OTHER_Handler
@ pfnADC_RESRDY_Handler:
	.word	ADC_RESRDY_Handler
@ pfnAC_Handler:
	.word	AC_Handler
@ pfnDAC_UNDERRUN_Handler:
	.word	DAC_UNDERRUN_Handler
@ pfnDAC_EMPTY_Handler:
	.word	DAC_EMPTY_Handler
@ pfnPTC_Handler:
	.word	PTC_Handler
@ pfnTRNG_Handler:
	.word	TRNG_Handler
@ pfnI2S_Handler:
	.word	I2S_Handler
@ pfnTRAM_Handler:
	.word	TRAM_Handler
	.section	.text.Reset_Handler,"ax",%progbits
	.align	1
	.global	Reset_Handler
	.syntax unified
	.code	16
	.thumb_func
	.type	Reset_Handler, %function
Reset_Handler:
.LFB80:
	.loc 1 230 1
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
@ startup_pic32cm2532le00048.c:234:         pSrc = &_etext;
	.loc 1 234 14
	movw	r3, #:lower16:_etext	@ tmp121,
	movt	r3, #:upper16:_etext	@ tmp121,
	str	r3, [r7, #4]	@ tmp121, pSrc
@ startup_pic32cm2532le00048.c:235:         pDest = &_srelocate;
	.loc 1 235 15
	movw	r3, #:lower16:_srelocate	@ tmp122,
	movt	r3, #:upper16:_srelocate	@ tmp122,
	str	r3, [r7]	@ tmp122, pDest
@ startup_pic32cm2532le00048.c:237:         if (pSrc != pDest) {
	.loc 1 237 12
	ldr	r2, [r7, #4]	@ tmp123, pSrc
	ldr	r3, [r7]	@ tmp124, pDest
	cmp	r2, r3	@ tmp123, tmp124
	beq	.L2		@,
@ startup_pic32cm2532le00048.c:238:                 for (; pDest < &_erelocate;) {
	.loc 1 238 17
	b	.L3		@
.L4:
@ startup_pic32cm2532le00048.c:239:                         *pDest++ = *pSrc++;
	.loc 1 239 41
	ldr	r2, [r7, #4]	@ pSrc.0_1, pSrc
	adds	r3, r2, #4	@ tmp125, pSrc.0_1,
	str	r3, [r7, #4]	@ tmp125, pSrc
@ startup_pic32cm2532le00048.c:239:                         *pDest++ = *pSrc++;
	.loc 1 239 31
	ldr	r3, [r7]	@ pDest.1_2, pDest
	adds	r1, r3, #4	@ tmp126, pDest.1_2,
	str	r1, [r7]	@ tmp126, pDest
@ startup_pic32cm2532le00048.c:239:                         *pDest++ = *pSrc++;
	.loc 1 239 36
	ldr	r2, [r2]	@ _3, *pSrc.0_1
@ startup_pic32cm2532le00048.c:239:                         *pDest++ = *pSrc++;
	.loc 1 239 34
	str	r2, [r3]	@ _3, *pDest.1_2
.L3:
@ startup_pic32cm2532le00048.c:238:                 for (; pDest < &_erelocate;) {
	.loc 1 238 30
	ldr	r2, [r7]	@ tmp127, pDest
	movw	r3, #:lower16:_erelocate	@ tmp128,
	movt	r3, #:upper16:_erelocate	@ tmp128,
	cmp	r2, r3	@ tmp127, tmp128
	bcc	.L4		@,
.L2:
@ startup_pic32cm2532le00048.c:244:         for (pDest = &_szero; pDest < &_ezero;) {
	.loc 1 244 20
	movw	r3, #:lower16:_szero	@ tmp129,
	movt	r3, #:upper16:_szero	@ tmp129,
	str	r3, [r7]	@ tmp129, pDest
@ startup_pic32cm2532le00048.c:244:         for (pDest = &_szero; pDest < &_ezero;) {
	.loc 1 244 9
	b	.L5		@
.L6:
@ startup_pic32cm2532le00048.c:245:                 *pDest++ = 0;
	.loc 1 245 23
	ldr	r3, [r7]	@ pDest.2_4, pDest
	adds	r2, r3, #4	@ tmp130, pDest.2_4,
	str	r2, [r7]	@ tmp130, pDest
@ startup_pic32cm2532le00048.c:245:                 *pDest++ = 0;
	.loc 1 245 26
	movs	r2, #0	@ tmp131,
	str	r2, [r3]	@ tmp131, *pDest.2_4
.L5:
@ startup_pic32cm2532le00048.c:244:         for (pDest = &_szero; pDest < &_ezero;) {
	.loc 1 244 37 discriminator 1
	ldr	r2, [r7]	@ tmp132, pDest
	movw	r3, #:lower16:_ezero	@ tmp133,
	movt	r3, #:upper16:_ezero	@ tmp133,
	cmp	r2, r3	@ tmp132, tmp133
	bcc	.L6		@,
@ startup_pic32cm2532le00048.c:249:         pSrc = (uint32_t *) & _sfixed;
	.loc 1 249 14
	movw	r3, #:lower16:_sfixed	@ tmp134,
	movt	r3, #:upper16:_sfixed	@ tmp134,
	str	r3, [r7, #4]	@ tmp134, pSrc
@ startup_pic32cm2532le00048.c:250:         SCB->VTOR = ((uint32_t) pSrc & SCB_VTOR_TBLOFF_Msk);
	.loc 1 250 62
	ldr	r2, [r7, #4]	@ pSrc.3_5, pSrc
@ startup_pic32cm2532le00048.c:250:         SCB->VTOR = ((uint32_t) pSrc & SCB_VTOR_TBLOFF_Msk);
	.loc 1 250 52
	movw	r3, #60672	@ _6,
	movt	r3, 57344	@ _6,
@ startup_pic32cm2532le00048.c:250:         SCB->VTOR = ((uint32_t) pSrc & SCB_VTOR_TBLOFF_Msk);
	.loc 1 250 78
	movs	r1, #127	@ tmp135,
	bics	r2, r1	@ _7, tmp135
@ startup_pic32cm2532le00048.c:250:         SCB->VTOR = ((uint32_t) pSrc & SCB_VTOR_TBLOFF_Msk);
	.loc 1 250 59
	str	r2, [r3, #8]	@ _7, _6->VTOR
@ startup_pic32cm2532le00048.c:253:         if (_on_reset) {
	.loc 1 253 12
	movw	r3, #:lower16:_on_reset	@ tmp136,
	movt	r3, #:upper16:_on_reset	@ tmp136,
	cbz	r3, .L7	@ tmp136,
@ startup_pic32cm2532le00048.c:254:                 _on_reset();
	.loc 1 254 17
	movw	r3, #:lower16:_on_reset	@ tmp137,
	movt	r3, #:upper16:_on_reset	@ tmp137,
	blx	r3		@ tmp137
.LVL0:
.L7:
@ startup_pic32cm2532le00048.c:258:         __libc_init_array();
	.loc 1 258 9
	bl	__libc_init_array		@
@ startup_pic32cm2532le00048.c:261:         if (_on_bootstrap) {
	.loc 1 261 12
	movw	r3, #:lower16:_on_bootstrap	@ tmp138,
	movt	r3, #:upper16:_on_bootstrap	@ tmp138,
	cbz	r3, .L8	@ tmp138,
@ startup_pic32cm2532le00048.c:262:                 _on_bootstrap();
	.loc 1 262 17
	movw	r3, #:lower16:_on_bootstrap	@ tmp139,
	movt	r3, #:upper16:_on_bootstrap	@ tmp139,
	blx	r3		@ tmp139
.LVL1:
.L8:
@ startup_pic32cm2532le00048.c:266:         main();
	.loc 1 266 9
	bl	main		@
@ startup_pic32cm2532le00048.c:269:         if (_on_exit) {
	.loc 1 269 12
	movw	r3, #:lower16:_on_exit	@ tmp140,
	movt	r3, #:upper16:_on_exit	@ tmp140,
	cbz	r3, .L9	@ tmp140,
@ startup_pic32cm2532le00048.c:270:                _on_exit();
	.loc 1 270 16
	movw	r3, #:lower16:_on_exit	@ tmp141,
	movt	r3, #:upper16:_on_exit	@ tmp141,
	blx	r3		@ tmp141
.LVL2:
@ startup_pic32cm2532le00048.c:275: }
	.loc 1 275 1
	b	.L12		@
.L13:
.L9:
@ startup_pic32cm2532le00048.c:273:                 while (1);
	.loc 1 273 23
	b	.L13		@
.L12:
@ startup_pic32cm2532le00048.c:275: }
	.loc 1 275 1
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE80:
	.size	Reset_Handler, .-Reset_Handler
	.section	.text.Dummy_Handler,"ax",%progbits
	.align	1
	.global	Dummy_Handler
	.syntax unified
	.code	16
	.thumb_func
	.type	Dummy_Handler, %function
Dummy_Handler:
.LFB81:
	.loc 1 281 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
.L15:
@ startup_pic32cm2532le00048.c:282:         while (1) {
	.loc 1 282 15
	nop	
	b	.L15		@
	.cfi_endproc
.LFE81:
	.size	Dummy_Handler, .-Dummy_Handler
	.weak	TRAM_Handler
	.thumb_set TRAM_Handler,Dummy_Handler
	.weak	I2S_Handler
	.thumb_set I2S_Handler,Dummy_Handler
	.weak	TRNG_Handler
	.thumb_set TRNG_Handler,Dummy_Handler
	.weak	PTC_Handler
	.thumb_set PTC_Handler,Dummy_Handler
	.weak	DAC_EMPTY_Handler
	.thumb_set DAC_EMPTY_Handler,Dummy_Handler
	.weak	DAC_UNDERRUN_Handler
	.thumb_set DAC_UNDERRUN_Handler,Dummy_Handler
	.weak	AC_Handler
	.thumb_set AC_Handler,Dummy_Handler
	.weak	ADC_RESRDY_Handler
	.thumb_set ADC_RESRDY_Handler,Dummy_Handler
	.weak	ADC_OTHER_Handler
	.thumb_set ADC_OTHER_Handler,Dummy_Handler
	.weak	TCC3_Handler
	.thumb_set TCC3_Handler,Dummy_Handler
	.weak	TCC2_Handler
	.thumb_set TCC2_Handler,Dummy_Handler
	.weak	TCC1_Handler
	.thumb_set TCC1_Handler,Dummy_Handler
	.weak	TCC0_Handler
	.thumb_set TCC0_Handler,Dummy_Handler
	.weak	TC2_Handler
	.thumb_set TC2_Handler,Dummy_Handler
	.weak	TC1_Handler
	.thumb_set TC1_Handler,Dummy_Handler
	.weak	TC0_Handler
	.thumb_set TC0_Handler,Dummy_Handler
	.weak	SERCOM5_OTHER_Handler
	.thumb_set SERCOM5_OTHER_Handler,Dummy_Handler
	.weak	SERCOM5_2_Handler
	.thumb_set SERCOM5_2_Handler,Dummy_Handler
	.weak	SERCOM5_1_Handler
	.thumb_set SERCOM5_1_Handler,Dummy_Handler
	.weak	SERCOM5_0_Handler
	.thumb_set SERCOM5_0_Handler,Dummy_Handler
	.weak	SERCOM4_OTHER_Handler
	.thumb_set SERCOM4_OTHER_Handler,Dummy_Handler
	.weak	SERCOM4_2_Handler
	.thumb_set SERCOM4_2_Handler,Dummy_Handler
	.weak	SERCOM4_1_Handler
	.thumb_set SERCOM4_1_Handler,Dummy_Handler
	.weak	SERCOM4_0_Handler
	.thumb_set SERCOM4_0_Handler,Dummy_Handler
	.weak	SERCOM3_OTHER_Handler
	.thumb_set SERCOM3_OTHER_Handler,Dummy_Handler
	.weak	SERCOM3_2_Handler
	.thumb_set SERCOM3_2_Handler,Dummy_Handler
	.weak	SERCOM3_1_Handler
	.thumb_set SERCOM3_1_Handler,Dummy_Handler
	.weak	SERCOM3_0_Handler
	.thumb_set SERCOM3_0_Handler,Dummy_Handler
	.weak	SERCOM2_OTHER_Handler
	.thumb_set SERCOM2_OTHER_Handler,Dummy_Handler
	.weak	SERCOM2_2_Handler
	.thumb_set SERCOM2_2_Handler,Dummy_Handler
	.weak	SERCOM2_1_Handler
	.thumb_set SERCOM2_1_Handler,Dummy_Handler
	.weak	SERCOM2_0_Handler
	.thumb_set SERCOM2_0_Handler,Dummy_Handler
	.weak	SERCOM1_OTHER_Handler
	.thumb_set SERCOM1_OTHER_Handler,Dummy_Handler
	.weak	SERCOM1_2_Handler
	.thumb_set SERCOM1_2_Handler,Dummy_Handler
	.weak	SERCOM1_1_Handler
	.thumb_set SERCOM1_1_Handler,Dummy_Handler
	.weak	SERCOM1_0_Handler
	.thumb_set SERCOM1_0_Handler,Dummy_Handler
	.weak	SERCOM0_OTHER_Handler
	.thumb_set SERCOM0_OTHER_Handler,Dummy_Handler
	.weak	SERCOM0_2_Handler
	.thumb_set SERCOM0_2_Handler,Dummy_Handler
	.weak	SERCOM0_1_Handler
	.thumb_set SERCOM0_1_Handler,Dummy_Handler
	.weak	SERCOM0_0_Handler
	.thumb_set SERCOM0_0_Handler,Dummy_Handler
	.weak	PAC_Handler
	.thumb_set PAC_Handler,Dummy_Handler
	.weak	EVSYS_7_Handler
	.thumb_set EVSYS_7_Handler,Dummy_Handler
	.weak	EVSYS_6_Handler
	.thumb_set EVSYS_6_Handler,Dummy_Handler
	.weak	EVSYS_5_Handler
	.thumb_set EVSYS_5_Handler,Dummy_Handler
	.weak	EVSYS_4_Handler
	.thumb_set EVSYS_4_Handler,Dummy_Handler
	.weak	EVSYS_3_Handler
	.thumb_set EVSYS_3_Handler,Dummy_Handler
	.weak	EVSYS_2_Handler
	.thumb_set EVSYS_2_Handler,Dummy_Handler
	.weak	EVSYS_1_Handler
	.thumb_set EVSYS_1_Handler,Dummy_Handler
	.weak	EVSYS_0_Handler
	.thumb_set EVSYS_0_Handler,Dummy_Handler
	.weak	USB_Handler
	.thumb_set USB_Handler,Dummy_Handler
	.weak	DMAC_OTHER_Handler
	.thumb_set DMAC_OTHER_Handler,Dummy_Handler
	.weak	DMAC_3_Handler
	.thumb_set DMAC_3_Handler,Dummy_Handler
	.weak	DMAC_2_Handler
	.thumb_set DMAC_2_Handler,Dummy_Handler
	.weak	DMAC_1_Handler
	.thumb_set DMAC_1_Handler,Dummy_Handler
	.weak	DMAC_0_Handler
	.thumb_set DMAC_0_Handler,Dummy_Handler
	.weak	NVMCTRL_Handler
	.thumb_set NVMCTRL_Handler,Dummy_Handler
	.weak	FREQM_Handler
	.thumb_set FREQM_Handler,Dummy_Handler
	.weak	EIC_OTHER_Handler
	.thumb_set EIC_OTHER_Handler,Dummy_Handler
	.weak	EIC_EXTINT_7_Handler
	.thumb_set EIC_EXTINT_7_Handler,Dummy_Handler
	.weak	EIC_EXTINT_6_Handler
	.thumb_set EIC_EXTINT_6_Handler,Dummy_Handler
	.weak	EIC_EXTINT_5_Handler
	.thumb_set EIC_EXTINT_5_Handler,Dummy_Handler
	.weak	EIC_EXTINT_4_Handler
	.thumb_set EIC_EXTINT_4_Handler,Dummy_Handler
	.weak	EIC_EXTINT_3_Handler
	.thumb_set EIC_EXTINT_3_Handler,Dummy_Handler
	.weak	EIC_EXTINT_2_Handler
	.thumb_set EIC_EXTINT_2_Handler,Dummy_Handler
	.weak	EIC_EXTINT_1_Handler
	.thumb_set EIC_EXTINT_1_Handler,Dummy_Handler
	.weak	EIC_EXTINT_0_Handler
	.thumb_set EIC_EXTINT_0_Handler,Dummy_Handler
	.weak	RTC_Handler
	.thumb_set RTC_Handler,Dummy_Handler
	.weak	WDT_Handler
	.thumb_set WDT_Handler,Dummy_Handler
	.weak	SYSTEM_Handler
	.thumb_set SYSTEM_Handler,Dummy_Handler
	.weak	SysTick_Handler
	.thumb_set SysTick_Handler,Dummy_Handler
	.weak	PendSV_Handler
	.thumb_set PendSV_Handler,Dummy_Handler
	.weak	SVCall_Handler
	.thumb_set SVCall_Handler,Dummy_Handler
	.weak	HardFault_Handler
	.thumb_set HardFault_Handler,Dummy_Handler
	.weak	NonMaskableInt_Handler
	.thumb_set NonMaskableInt_Handler,Dummy_Handler
	.weak	_on_exit
	.weak	_on_bootstrap
	.weak	_on_reset
	.text
.Letext0:
	.file 2 "driver/pic32cm2532le00048.h"
	.file 3 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 4 "CMSIS/core_cm23.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x5fc
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0xd
	.4byte	.LASF120
	.byte	0xc
	.4byte	.LASF121
	.4byte	.LASF122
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
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF4
	.uleb128 0x3
	.byte	0x2
	.byte	0x7
	.4byte	.LASF5
	.uleb128 0x8
	.4byte	.LASF96
	.byte	0x3
	.byte	0x34
	.byte	0x1b
	.4byte	0x66
	.uleb128 0x9
	.4byte	0x50
	.uleb128 0xa
	.4byte	0x5c
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF6
	.uleb128 0x3
	.byte	0x8
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0xe
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0xf
	.4byte	.LASF123
	.2byte	0x15c
	.byte	0x2
	.byte	0xa1
	.byte	0x10
	.4byte	0x465
	.uleb128 0x1
	.4byte	.LASF9
	.byte	0xa4
	.4byte	0x465
	.byte	0
	.uleb128 0x1
	.4byte	.LASF10
	.byte	0xa6
	.4byte	0x465
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF11
	.byte	0xa7
	.4byte	0x465
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF12
	.byte	0xa8
	.4byte	0x465
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF13
	.byte	0xa9
	.4byte	0x465
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF14
	.byte	0xaa
	.4byte	0x465
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF15
	.byte	0xab
	.4byte	0x465
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF16
	.byte	0xac
	.4byte	0x465
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF17
	.byte	0xad
	.4byte	0x465
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF18
	.byte	0xae
	.4byte	0x465
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF19
	.byte	0xaf
	.4byte	0x465
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF20
	.byte	0xb0
	.4byte	0x465
	.byte	0x2c
	.uleb128 0x1
	.4byte	.LASF21
	.byte	0xb1
	.4byte	0x465
	.byte	0x30
	.uleb128 0x1
	.4byte	.LASF22
	.byte	0xb2
	.4byte	0x465
	.byte	0x34
	.uleb128 0x1
	.4byte	.LASF23
	.byte	0xb3
	.4byte	0x465
	.byte	0x38
	.uleb128 0x1
	.4byte	.LASF24
	.byte	0xb4
	.4byte	0x465
	.byte	0x3c
	.uleb128 0x1
	.4byte	.LASF25
	.byte	0xb7
	.4byte	0x465
	.byte	0x40
	.uleb128 0x1
	.4byte	.LASF26
	.byte	0xb8
	.4byte	0x465
	.byte	0x44
	.uleb128 0x1
	.4byte	.LASF27
	.byte	0xb9
	.4byte	0x465
	.byte	0x48
	.uleb128 0x1
	.4byte	.LASF28
	.byte	0xba
	.4byte	0x465
	.byte	0x4c
	.uleb128 0x1
	.4byte	.LASF29
	.byte	0xbb
	.4byte	0x465
	.byte	0x50
	.uleb128 0x1
	.4byte	.LASF30
	.byte	0xbc
	.4byte	0x465
	.byte	0x54
	.uleb128 0x1
	.4byte	.LASF31
	.byte	0xbd
	.4byte	0x465
	.byte	0x58
	.uleb128 0x1
	.4byte	.LASF32
	.byte	0xbe
	.4byte	0x465
	.byte	0x5c
	.uleb128 0x1
	.4byte	.LASF33
	.byte	0xbf
	.4byte	0x465
	.byte	0x60
	.uleb128 0x1
	.4byte	.LASF34
	.byte	0xc0
	.4byte	0x465
	.byte	0x64
	.uleb128 0x1
	.4byte	.LASF35
	.byte	0xc1
	.4byte	0x465
	.byte	0x68
	.uleb128 0x1
	.4byte	.LASF36
	.byte	0xc2
	.4byte	0x465
	.byte	0x6c
	.uleb128 0x1
	.4byte	.LASF37
	.byte	0xc3
	.4byte	0x465
	.byte	0x70
	.uleb128 0x1
	.4byte	.LASF38
	.byte	0xc4
	.4byte	0x465
	.byte	0x74
	.uleb128 0x1
	.4byte	.LASF39
	.byte	0xc5
	.4byte	0x465
	.byte	0x78
	.uleb128 0x1
	.4byte	.LASF40
	.byte	0xc6
	.4byte	0x465
	.byte	0x7c
	.uleb128 0x1
	.4byte	.LASF41
	.byte	0xc7
	.4byte	0x465
	.byte	0x80
	.uleb128 0x1
	.4byte	.LASF42
	.byte	0xc8
	.4byte	0x465
	.byte	0x84
	.uleb128 0x1
	.4byte	.LASF43
	.byte	0xc9
	.4byte	0x465
	.byte	0x88
	.uleb128 0x1
	.4byte	.LASF44
	.byte	0xca
	.4byte	0x465
	.byte	0x8c
	.uleb128 0x1
	.4byte	.LASF45
	.byte	0xcb
	.4byte	0x465
	.byte	0x90
	.uleb128 0x1
	.4byte	.LASF46
	.byte	0xcc
	.4byte	0x465
	.byte	0x94
	.uleb128 0x1
	.4byte	.LASF47
	.byte	0xcd
	.4byte	0x465
	.byte	0x98
	.uleb128 0x1
	.4byte	.LASF48
	.byte	0xce
	.4byte	0x465
	.byte	0x9c
	.uleb128 0x1
	.4byte	.LASF49
	.byte	0xcf
	.4byte	0x465
	.byte	0xa0
	.uleb128 0x1
	.4byte	.LASF50
	.byte	0xd0
	.4byte	0x465
	.byte	0xa4
	.uleb128 0x1
	.4byte	.LASF51
	.byte	0xd1
	.4byte	0x465
	.byte	0xa8
	.uleb128 0x1
	.4byte	.LASF52
	.byte	0xd2
	.4byte	0x465
	.byte	0xac
	.uleb128 0x1
	.4byte	.LASF53
	.byte	0xd3
	.4byte	0x465
	.byte	0xb0
	.uleb128 0x1
	.4byte	.LASF54
	.byte	0xd4
	.4byte	0x465
	.byte	0xb4
	.uleb128 0x1
	.4byte	.LASF55
	.byte	0xd5
	.4byte	0x465
	.byte	0xb8
	.uleb128 0x1
	.4byte	.LASF56
	.byte	0xd6
	.4byte	0x465
	.byte	0xbc
	.uleb128 0x1
	.4byte	.LASF57
	.byte	0xd7
	.4byte	0x465
	.byte	0xc0
	.uleb128 0x1
	.4byte	.LASF58
	.byte	0xd8
	.4byte	0x465
	.byte	0xc4
	.uleb128 0x1
	.4byte	.LASF59
	.byte	0xd9
	.4byte	0x465
	.byte	0xc8
	.uleb128 0x1
	.4byte	.LASF60
	.byte	0xda
	.4byte	0x465
	.byte	0xcc
	.uleb128 0x1
	.4byte	.LASF61
	.byte	0xdb
	.4byte	0x465
	.byte	0xd0
	.uleb128 0x1
	.4byte	.LASF62
	.byte	0xdc
	.4byte	0x465
	.byte	0xd4
	.uleb128 0x1
	.4byte	.LASF63
	.byte	0xdd
	.4byte	0x465
	.byte	0xd8
	.uleb128 0x1
	.4byte	.LASF64
	.byte	0xde
	.4byte	0x465
	.byte	0xdc
	.uleb128 0x1
	.4byte	.LASF65
	.byte	0xdf
	.4byte	0x465
	.byte	0xe0
	.uleb128 0x1
	.4byte	.LASF66
	.byte	0xe0
	.4byte	0x465
	.byte	0xe4
	.uleb128 0x1
	.4byte	.LASF67
	.byte	0xe1
	.4byte	0x465
	.byte	0xe8
	.uleb128 0x1
	.4byte	.LASF68
	.byte	0xe2
	.4byte	0x465
	.byte	0xec
	.uleb128 0x1
	.4byte	.LASF69
	.byte	0xe3
	.4byte	0x465
	.byte	0xf0
	.uleb128 0x1
	.4byte	.LASF70
	.byte	0xe4
	.4byte	0x465
	.byte	0xf4
	.uleb128 0x1
	.4byte	.LASF71
	.byte	0xe5
	.4byte	0x465
	.byte	0xf8
	.uleb128 0x1
	.4byte	.LASF72
	.byte	0xe6
	.4byte	0x465
	.byte	0xfc
	.uleb128 0x2
	.4byte	.LASF73
	.byte	0xe7
	.4byte	0x465
	.2byte	0x100
	.uleb128 0x2
	.4byte	.LASF74
	.byte	0xe8
	.4byte	0x465
	.2byte	0x104
	.uleb128 0x2
	.4byte	.LASF75
	.byte	0xe9
	.4byte	0x465
	.2byte	0x108
	.uleb128 0x2
	.4byte	.LASF76
	.byte	0xea
	.4byte	0x465
	.2byte	0x10c
	.uleb128 0x2
	.4byte	.LASF77
	.byte	0xeb
	.4byte	0x465
	.2byte	0x110
	.uleb128 0x2
	.4byte	.LASF78
	.byte	0xec
	.4byte	0x465
	.2byte	0x114
	.uleb128 0x2
	.4byte	.LASF79
	.byte	0xed
	.4byte	0x465
	.2byte	0x118
	.uleb128 0x2
	.4byte	.LASF80
	.byte	0xee
	.4byte	0x465
	.2byte	0x11c
	.uleb128 0x2
	.4byte	.LASF81
	.byte	0xef
	.4byte	0x465
	.2byte	0x120
	.uleb128 0x2
	.4byte	.LASF82
	.byte	0xf0
	.4byte	0x465
	.2byte	0x124
	.uleb128 0x2
	.4byte	.LASF83
	.byte	0xf1
	.4byte	0x465
	.2byte	0x128
	.uleb128 0x2
	.4byte	.LASF84
	.byte	0xf2
	.4byte	0x465
	.2byte	0x12c
	.uleb128 0x2
	.4byte	.LASF85
	.byte	0xf3
	.4byte	0x465
	.2byte	0x130
	.uleb128 0x2
	.4byte	.LASF86
	.byte	0xf4
	.4byte	0x465
	.2byte	0x134
	.uleb128 0x2
	.4byte	.LASF87
	.byte	0xf5
	.4byte	0x465
	.2byte	0x138
	.uleb128 0x2
	.4byte	.LASF88
	.byte	0xf6
	.4byte	0x465
	.2byte	0x13c
	.uleb128 0x2
	.4byte	.LASF89
	.byte	0xf7
	.4byte	0x465
	.2byte	0x140
	.uleb128 0x2
	.4byte	.LASF90
	.byte	0xf8
	.4byte	0x465
	.2byte	0x144
	.uleb128 0x2
	.4byte	.LASF91
	.byte	0xf9
	.4byte	0x465
	.2byte	0x148
	.uleb128 0x2
	.4byte	.LASF92
	.byte	0xfa
	.4byte	0x465
	.2byte	0x14c
	.uleb128 0x2
	.4byte	.LASF93
	.byte	0xfb
	.4byte	0x465
	.2byte	0x150
	.uleb128 0x2
	.4byte	.LASF94
	.byte	0xfc
	.4byte	0x465
	.2byte	0x154
	.uleb128 0x2
	.4byte	.LASF95
	.byte	0xfd
	.4byte	0x465
	.2byte	0x158
	.byte	0
	.uleb128 0x10
	.byte	0x4
	.uleb128 0x8
	.4byte	.LASF97
	.byte	0x2
	.byte	0xfe
	.byte	0x3
	.4byte	0x82
	.uleb128 0xa
	.4byte	0x467
	.uleb128 0x11
	.byte	0x28
	.byte	0x4
	.2byte	0x17f
	.byte	0x9
	.4byte	0x4f6
	.uleb128 0x4
	.4byte	.LASF98
	.2byte	0x181
	.byte	0x1b
	.4byte	0x61
	.byte	0
	.uleb128 0x4
	.4byte	.LASF99
	.2byte	0x182
	.byte	0x15
	.4byte	0x5c
	.byte	0x4
	.uleb128 0x4
	.4byte	.LASF100
	.2byte	0x184
	.byte	0x15
	.4byte	0x5c
	.byte	0x8
	.uleb128 0x4
	.4byte	.LASF101
	.2byte	0x188
	.byte	0x15
	.4byte	0x5c
	.byte	0xc
	.uleb128 0xb
	.ascii	"SCR\000"
	.2byte	0x189
	.4byte	0x5c
	.byte	0x10
	.uleb128 0xb
	.ascii	"CCR\000"
	.2byte	0x18a
	.4byte	0x5c
	.byte	0x14
	.uleb128 0x4
	.4byte	.LASF102
	.2byte	0x18b
	.byte	0x12
	.4byte	0x50
	.byte	0x18
	.uleb128 0x4
	.4byte	.LASF103
	.2byte	0x18c
	.byte	0x15
	.4byte	0x506
	.byte	0x1c
	.uleb128 0x4
	.4byte	.LASF104
	.2byte	0x18d
	.byte	0x15
	.4byte	0x5c
	.byte	0x24
	.byte	0
	.uleb128 0x12
	.4byte	0x5c
	.4byte	0x506
	.uleb128 0x13
	.4byte	0x7b
	.byte	0x1
	.byte	0
	.uleb128 0x9
	.4byte	0x4f6
	.uleb128 0x14
	.4byte	.LASF105
	.byte	0x4
	.2byte	0x18e
	.byte	0x3
	.4byte	0x478
	.uleb128 0x5
	.4byte	.LASF106
	.byte	0x17
	.4byte	0x50
	.uleb128 0x5
	.4byte	.LASF107
	.byte	0x19
	.4byte	0x50
	.uleb128 0x5
	.4byte	.LASF108
	.byte	0x1a
	.4byte	0x50
	.uleb128 0x5
	.4byte	.LASF109
	.byte	0x1b
	.4byte	0x50
	.uleb128 0x5
	.4byte	.LASF110
	.byte	0x1c
	.4byte	0x50
	.uleb128 0x5
	.4byte	.LASF111
	.byte	0x1d
	.4byte	0x50
	.uleb128 0x5
	.4byte	.LASF112
	.byte	0x1f
	.4byte	0x50
	.uleb128 0x15
	.4byte	.LASF113
	.byte	0x1
	.byte	0x82
	.byte	0x15
	.4byte	0x473
	.uleb128 0x5
	.byte	0x3
	.4byte	exception_table
	.uleb128 0x6
	.4byte	.LASF114
	.byte	0x24
	.byte	0x2d
	.uleb128 0x16
	.4byte	.LASF124
	.byte	0x1
	.byte	0x27
	.byte	0x5
	.4byte	0x74
	.uleb128 0x6
	.4byte	.LASF115
	.byte	0x23
	.byte	0x2d
	.uleb128 0x6
	.4byte	.LASF116
	.byte	0x2a
	.byte	0x6
	.uleb128 0x6
	.4byte	.LASF117
	.byte	0x22
	.byte	0x2d
	.uleb128 0x17
	.4byte	.LASF125
	.byte	0x1
	.2byte	0x118
	.byte	0x6
	.4byte	.LFB81
	.4byte	.LFE81-.LFB81
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x18
	.4byte	.LASF126
	.byte	0x1
	.byte	0xe5
	.byte	0x6
	.4byte	.LFB80
	.4byte	.LFE80-.LFB80
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x5f9
	.uleb128 0xc
	.4byte	.LASF118
	.byte	0xe7
	.byte	0x13
	.4byte	0x5f9
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0xc
	.4byte	.LASF119
	.byte	0xe7
	.byte	0x1a
	.4byte	0x5f9
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.uleb128 0x7
	.4byte	.LVL0
	.4byte	0x591
	.uleb128 0x7
	.4byte	.LVL1
	.4byte	0x583
	.uleb128 0x7
	.4byte	.LVL2
	.4byte	0x570
	.byte	0
	.uleb128 0x19
	.byte	0x4
	.4byte	0x50
	.byte	0
	.section	.debug_abbrev,"",%progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0x5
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
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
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
	.uleb128 0x5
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
	.sleb128 17
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x6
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
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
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
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 21
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xc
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
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0x10
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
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
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x14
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
	.uleb128 0x15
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
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x16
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
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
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
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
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
	.4byte	.LFB80
	.4byte	.LFE80-.LFB80
	.4byte	.LFB81
	.4byte	.LFE81-.LFB81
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
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF55:
	.ascii	"pfnPAC_Handler\000"
.LASF42:
	.ascii	"pfnDMAC_2_Handler\000"
.LASF70:
	.ascii	"pfnSERCOM3_2_Handler\000"
.LASF49:
	.ascii	"pfnEVSYS_3_Handler\000"
.LASF29:
	.ascii	"pfnEIC_EXTINT_1_Handler\000"
.LASF117:
	.ascii	"_on_reset\000"
.LASF56:
	.ascii	"pfnSERCOM0_0_Handler\000"
.LASF75:
	.ascii	"pfnSERCOM4_OTHER_Handler\000"
.LASF7:
	.ascii	"long long unsigned int\000"
.LASF23:
	.ascii	"pfnPendSV_Handler\000"
.LASF24:
	.ascii	"pfnSysTick_Handler\000"
.LASF98:
	.ascii	"CPUID\000"
.LASF65:
	.ascii	"pfnSERCOM2_1_Handler\000"
.LASF25:
	.ascii	"pfnSYSTEM_Handler\000"
.LASF3:
	.ascii	"long long int\000"
.LASF0:
	.ascii	"signed char\000"
.LASF22:
	.ascii	"pvReservedC3\000"
.LASF21:
	.ascii	"pvReservedC4\000"
.LASF19:
	.ascii	"pvReservedC6\000"
.LASF18:
	.ascii	"pvReservedC7\000"
.LASF17:
	.ascii	"pvReservedC8\000"
.LASF16:
	.ascii	"pvReservedC9\000"
.LASF43:
	.ascii	"pfnDMAC_3_Handler\000"
.LASF45:
	.ascii	"pfnUSB_Handler\000"
.LASF72:
	.ascii	"pfnSERCOM4_0_Handler\000"
.LASF50:
	.ascii	"pfnEVSYS_4_Handler\000"
.LASF67:
	.ascii	"pfnSERCOM2_OTHER_Handler\000"
.LASF113:
	.ascii	"exception_table\000"
.LASF90:
	.ascii	"pfnDAC_UNDERRUN_Handler\000"
.LASF2:
	.ascii	"long int\000"
.LASF30:
	.ascii	"pfnEIC_EXTINT_2_Handler\000"
.LASF107:
	.ascii	"_etext\000"
.LASF115:
	.ascii	"_on_bootstrap\000"
.LASF38:
	.ascii	"pfnNVMCTRL_Handler\000"
.LASF57:
	.ascii	"pfnSERCOM0_1_Handler\000"
.LASF9:
	.ascii	"pvStack\000"
.LASF120:
	.ascii	"GNU C99 13.2.1 20231009 -mthumb -mcpu=cortex-m23 -m"
	.ascii	"float-abi=soft -march=armv8-m.base -g -std=c99 -ffu"
	.ascii	"nction-sections -fdata-sections\000"
.LASF20:
	.ascii	"pfnSVCall_Handler\000"
.LASF80:
	.ascii	"pfnTC0_Handler\000"
.LASF87:
	.ascii	"pfnADC_OTHER_Handler\000"
.LASF31:
	.ascii	"pfnEIC_EXTINT_3_Handler\000"
.LASF105:
	.ascii	"SCB_Type\000"
.LASF109:
	.ascii	"_erelocate\000"
.LASF37:
	.ascii	"pfnFREQM_Handler\000"
.LASF15:
	.ascii	"pvReservedC10\000"
.LASF14:
	.ascii	"pvReservedC11\000"
.LASF13:
	.ascii	"pvReservedC12\000"
.LASF51:
	.ascii	"pfnEVSYS_5_Handler\000"
.LASF118:
	.ascii	"pSrc\000"
.LASF6:
	.ascii	"long unsigned int\000"
.LASF126:
	.ascii	"Reset_Handler\000"
.LASF54:
	.ascii	"pvReserved29\000"
.LASF10:
	.ascii	"pfnReset_Handler\000"
.LASF100:
	.ascii	"VTOR\000"
.LASF58:
	.ascii	"pfnSERCOM0_2_Handler\000"
.LASF108:
	.ascii	"_srelocate\000"
.LASF83:
	.ascii	"pfnTCC0_Handler\000"
.LASF5:
	.ascii	"short unsigned int\000"
.LASF99:
	.ascii	"ICSR\000"
.LASF101:
	.ascii	"AIRCR\000"
.LASF81:
	.ascii	"pfnTC1_Handler\000"
.LASF123:
	.ascii	"_DeviceVectors\000"
.LASF119:
	.ascii	"pDest\000"
.LASF62:
	.ascii	"pfnSERCOM1_2_Handler\000"
.LASF74:
	.ascii	"pfnSERCOM4_2_Handler\000"
.LASF92:
	.ascii	"pfnPTC_Handler\000"
.LASF97:
	.ascii	"DeviceVectors\000"
.LASF89:
	.ascii	"pfnAC_Handler\000"
.LASF125:
	.ascii	"Dummy_Handler\000"
.LASF32:
	.ascii	"pfnEIC_EXTINT_4_Handler\000"
.LASF91:
	.ascii	"pfnDAC_EMPTY_Handler\000"
.LASF60:
	.ascii	"pfnSERCOM1_0_Handler\000"
.LASF114:
	.ascii	"_on_exit\000"
.LASF84:
	.ascii	"pfnTCC1_Handler\000"
.LASF12:
	.ascii	"pfnHardFault_Handler\000"
.LASF110:
	.ascii	"_szero\000"
.LASF82:
	.ascii	"pfnTC2_Handler\000"
.LASF46:
	.ascii	"pfnEVSYS_0_Handler\000"
.LASF44:
	.ascii	"pfnDMAC_OTHER_Handler\000"
.LASF111:
	.ascii	"_ezero\000"
.LASF102:
	.ascii	"RESERVED1\000"
.LASF76:
	.ascii	"pfnSERCOM5_0_Handler\000"
.LASF53:
	.ascii	"pfnEVSYS_7_Handler\000"
.LASF4:
	.ascii	"unsigned char\000"
.LASF104:
	.ascii	"SHCSR\000"
.LASF106:
	.ascii	"_sfixed\000"
.LASF33:
	.ascii	"pfnEIC_EXTINT_5_Handler\000"
.LASF121:
	.ascii	"startup_pic32cm2532le00048.c\000"
.LASF1:
	.ascii	"short int\000"
.LASF61:
	.ascii	"pfnSERCOM1_1_Handler\000"
.LASF85:
	.ascii	"pfnTCC2_Handler\000"
.LASF63:
	.ascii	"pfnSERCOM1_OTHER_Handler\000"
.LASF40:
	.ascii	"pfnDMAC_0_Handler\000"
.LASF112:
	.ascii	"_estack\000"
.LASF68:
	.ascii	"pfnSERCOM3_0_Handler\000"
.LASF47:
	.ascii	"pfnEVSYS_1_Handler\000"
.LASF96:
	.ascii	"uint32_t\000"
.LASF88:
	.ascii	"pfnADC_RESRDY_Handler\000"
.LASF8:
	.ascii	"unsigned int\000"
.LASF77:
	.ascii	"pfnSERCOM5_1_Handler\000"
.LASF39:
	.ascii	"pvReserved14\000"
.LASF93:
	.ascii	"pfnTRNG_Handler\000"
.LASF34:
	.ascii	"pfnEIC_EXTINT_6_Handler\000"
.LASF36:
	.ascii	"pfnEIC_OTHER_Handler\000"
.LASF103:
	.ascii	"SHPR\000"
.LASF27:
	.ascii	"pfnRTC_Handler\000"
.LASF86:
	.ascii	"pfnTCC3_Handler\000"
.LASF11:
	.ascii	"pfnNonMaskableInt_Handler\000"
.LASF52:
	.ascii	"pfnEVSYS_6_Handler\000"
.LASF41:
	.ascii	"pfnDMAC_1_Handler\000"
.LASF69:
	.ascii	"pfnSERCOM3_1_Handler\000"
.LASF73:
	.ascii	"pfnSERCOM4_1_Handler\000"
.LASF48:
	.ascii	"pfnEVSYS_2_Handler\000"
.LASF59:
	.ascii	"pfnSERCOM0_OTHER_Handler\000"
.LASF94:
	.ascii	"pfnI2S_Handler\000"
.LASF116:
	.ascii	"__libc_init_array\000"
.LASF28:
	.ascii	"pfnEIC_EXTINT_0_Handler\000"
.LASF78:
	.ascii	"pfnSERCOM5_2_Handler\000"
.LASF122:
	.ascii	"/home/sebastian/projects/ASM-60\000"
.LASF95:
	.ascii	"pfnTRAM_Handler\000"
.LASF66:
	.ascii	"pfnSERCOM2_2_Handler\000"
.LASF35:
	.ascii	"pfnEIC_EXTINT_7_Handler\000"
.LASF79:
	.ascii	"pfnSERCOM5_OTHER_Handler\000"
.LASF124:
	.ascii	"main\000"
.LASF64:
	.ascii	"pfnSERCOM2_0_Handler\000"
.LASF71:
	.ascii	"pfnSERCOM3_OTHER_Handler\000"
.LASF26:
	.ascii	"pfnWDT_Handler\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
