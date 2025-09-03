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
	.file	"plib_nvmctrl.c"
@ GNU C99 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mthumb -mcpu=cortex-m23 -mfloat-abi=soft -march=armv8-m.base -g -std=c99 -ffunction-sections -fdata-sections
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "driver/plib_nvmctrl.c"
	.section	.text.NVMCTRL_Initialize,"ax",%progbits
	.align	1
	.global	NVMCTRL_Initialize
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_Initialize, %function
NVMCTRL_Initialize:
.LFB80:
	.loc 1 62 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_nvmctrl.c:63:     NVMCTRL_REGS->NVMCTRL_CTRLB = NVMCTRL_CTRLB_READMODE_NO_MISS_PENALTY | NVMCTRL_CTRLB_SLEEPPRM_WAKEONACCESS | NVMCTRL_CTRLB_RWS(3U) ;
	.loc 1 63 39
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
@ driver/plib_nvmctrl.c:63:     NVMCTRL_REGS->NVMCTRL_CTRLB = NVMCTRL_CTRLB_READMODE_NO_MISS_PENALTY | NVMCTRL_CTRLB_SLEEPPRM_WAKEONACCESS | NVMCTRL_CTRLB_RWS(3U) ;
	.loc 1 63 55
	movs	r2, #6	@ tmp116,
	str	r2, [r3, #4]	@ tmp116, _1->NVMCTRL_CTRLB
@ driver/plib_nvmctrl.c:64:     NVMCTRL_REGS->NVMCTRL_CTRLC = NVMCTRL_CTRLC_MANW_Msk;
	.loc 1 64 39
	movw	r3, #16384	@ _2,
	movt	r3, 16640	@ _2,
@ driver/plib_nvmctrl.c:64:     NVMCTRL_REGS->NVMCTRL_CTRLC = NVMCTRL_CTRLC_MANW_Msk;
	.loc 1 64 55
	movs	r2, #1	@ tmp117,
	strb	r2, [r3, #8]	@ tmp118, _2->NVMCTRL_CTRLC
@ driver/plib_nvmctrl.c:65: }
	.loc 1 65 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE80:
	.size	NVMCTRL_Initialize, .-NVMCTRL_Initialize
	.section	.text.NVMCTRL_CacheInvalidate,"ax",%progbits
	.align	1
	.global	NVMCTRL_CacheInvalidate
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_CacheInvalidate, %function
NVMCTRL_CacheInvalidate:
.LFB81:
	.loc 1 68 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_nvmctrl.c:69:     NVMCTRL_REGS->NVMCTRL_CTRLA = NVMCTRL_CTRLA_CMD_INVALL | NVMCTRL_CTRLA_CMDEX_KEY;
	.loc 1 69 39
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
@ driver/plib_nvmctrl.c:69:     NVMCTRL_REGS->NVMCTRL_CTRLA = NVMCTRL_CTRLA_CMD_INVALL | NVMCTRL_CTRLA_CMDEX_KEY;
	.loc 1 69 55
	ldr	r2, .L3	@ tmp115,
	strh	r2, [r3]	@ tmp116, _1->NVMCTRL_CTRLA
@ driver/plib_nvmctrl.c:70: }
	.loc 1 70 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
.L4:
	.align	2
.L3:
	.word	-23226
	.cfi_endproc
.LFE81:
	.size	NVMCTRL_CacheInvalidate, .-NVMCTRL_CacheInvalidate
	.section	.text.NVMCTRL_Read,"ax",%progbits
	.align	1
	.global	NVMCTRL_Read
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_Read, %function
NVMCTRL_Read:
.LFB82:
	.loc 1 73 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	sub	sp, sp, #24	@,,
	.cfi_def_cfa_offset 32
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
	str	r0, [r7, #12]	@ data, data
	str	r1, [r7, #8]	@ length, length
	str	r2, [r7, #4]	@ address, address
@ driver/plib_nvmctrl.c:74:     uint32_t *pAddress = (uint32_t *)address;
	.loc 1 74 15
	ldr	r3, [r7, #4]	@ tmp116, address
	str	r3, [r7, #20]	@ tmp116, pAddress
@ driver/plib_nvmctrl.c:75:     (void)memcpy(data, pAddress, length);
	.loc 1 75 11
	ldr	r2, [r7, #8]	@ tmp117, length
	ldr	r1, [r7, #20]	@ tmp118, pAddress
	ldr	r3, [r7, #12]	@ tmp119, data
	movs	r0, r3	@, tmp119
	bl	memcpy		@
@ driver/plib_nvmctrl.c:76:     return true;
	.loc 1 76 11
	movs	r3, #1	@ _7,
@ driver/plib_nvmctrl.c:77: }
	.loc 1 77 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #24	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE82:
	.size	NVMCTRL_Read, .-NVMCTRL_Read
	.section	.text.NVMCTRL_PageWrite,"ax",%progbits
	.align	1
	.global	NVMCTRL_PageWrite
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_PageWrite, %function
NVMCTRL_PageWrite:
.LFB83:
	.loc 1 80 1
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
	str	r0, [r7, #4]	@ data, data
	str	r1, [r7]	@ address, address
@ driver/plib_nvmctrl.c:81:     uint32_t i = 0;
	.loc 1 81 14
	movs	r3, #0	@ tmp127,
	str	r3, [r7, #12]	@ tmp127, i
@ driver/plib_nvmctrl.c:82:     uint32_t * paddress = (uint32_t *)address;
	.loc 1 82 16
	ldr	r3, [r7]	@ tmp128, address
	str	r3, [r7, #8]	@ tmp128, paddress
@ driver/plib_nvmctrl.c:84:     NVMCTRL_REGS->NVMCTRL_ADDR = 0;
	.loc 1 84 39
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
@ driver/plib_nvmctrl.c:84:     NVMCTRL_REGS->NVMCTRL_ADDR = 0;
	.loc 1 84 54
	movs	r2, #0	@ tmp129,
	str	r2, [r3, #28]	@ tmp129, _1->NVMCTRL_ADDR
@ driver/plib_nvmctrl.c:86:     if((address & DATAFLASH_ADDR) == DATAFLASH_ADDR)
	.loc 1 86 17
	ldr	r2, [r7]	@ tmp130, address
	movs	r3, #128	@ tmp147,
	lsls	r3, r3, #15	@ tmp131, tmp147,
	ands	r3, r2	@ _2, tmp130
@ driver/plib_nvmctrl.c:86:     if((address & DATAFLASH_ADDR) == DATAFLASH_ADDR)
	.loc 1 86 7
	cbz	r3, .L8	@ _2,
@ driver/plib_nvmctrl.c:88:         NVMCTRL_REGS->NVMCTRL_ADDR = NVMCTRL_ADDR_ARRAY_DATAFLASH;
	.loc 1 88 43
	movw	r3, #16384	@ _3,
	movt	r3, 16640	@ _3,
@ driver/plib_nvmctrl.c:88:         NVMCTRL_REGS->NVMCTRL_ADDR = NVMCTRL_ADDR_ARRAY_DATAFLASH;
	.loc 1 88 58
	movs	r2, #128	@ tmp146,
	lsls	r2, r2, #15	@ tmp132, tmp146,
	str	r2, [r3, #28]	@ tmp132, _3->NVMCTRL_ADDR
.L8:
@ driver/plib_nvmctrl.c:92:     for (i = 0; i < (NVMCTRL_FLASH_PAGESIZE/4U); i++)
	.loc 1 92 12
	movs	r3, #0	@ tmp133,
	str	r3, [r7, #12]	@ tmp133, i
@ driver/plib_nvmctrl.c:92:     for (i = 0; i < (NVMCTRL_FLASH_PAGESIZE/4U); i++)
	.loc 1 92 5
	b	.L9		@
.L10:
@ driver/plib_nvmctrl.c:94:         *paddress = data[i];
	.loc 1 94 25
	ldr	r3, [r7, #12]	@ tmp134, i
	lsls	r3, r3, #2	@ _4, tmp134,
	ldr	r2, [r7, #4]	@ tmp135, data
	adds	r3, r2, r3	@ _5, tmp135, _4
	ldr	r2, [r3]	@ _6, *_5
@ driver/plib_nvmctrl.c:94:         *paddress = data[i];
	.loc 1 94 19
	ldr	r3, [r7, #8]	@ tmp136, paddress
	str	r2, [r3]	@ _6, *paddress_13
@ driver/plib_nvmctrl.c:95:          paddress++;
	.loc 1 95 18
	ldr	r3, [r7, #8]	@ tmp138, paddress
	adds	r3, r3, #4	@ tmp137,
	str	r3, [r7, #8]	@ tmp137, paddress
@ driver/plib_nvmctrl.c:92:     for (i = 0; i < (NVMCTRL_FLASH_PAGESIZE/4U); i++)
	.loc 1 92 34 discriminator 3
	ldr	r3, [r7, #12]	@ tmp140, i
	adds	r3, r3, #1	@ tmp139,
	str	r3, [r7, #12]	@ tmp139, i
.L9:
@ driver/plib_nvmctrl.c:92:     for (i = 0; i < (NVMCTRL_FLASH_PAGESIZE/4U); i++)
	.loc 1 92 19 discriminator 1
	ldr	r3, [r7, #12]	@ tmp141, i
	cmp	r3, #15	@ tmp141,
	bls	.L10		@,
@ driver/plib_nvmctrl.c:99:     NVMCTRL_REGS->NVMCTRL_ADDR |= address;
	.loc 1 99 39
	movw	r3, #16384	@ _7,
	movt	r3, 16640	@ _7,
	ldr	r1, [r3, #28]	@ _8, _7->NVMCTRL_ADDR
	movw	r3, #16384	@ _9,
	movt	r3, 16640	@ _9,
@ driver/plib_nvmctrl.c:99:     NVMCTRL_REGS->NVMCTRL_ADDR |= address;
	.loc 1 99 54
	ldr	r2, [r7]	@ tmp142, address
	orrs	r2, r1	@ _10, _8
	str	r2, [r3, #28]	@ _10, _9->NVMCTRL_ADDR
@ driver/plib_nvmctrl.c:101:     NVMCTRL_REGS->NVMCTRL_CTRLA = NVMCTRL_CTRLA_CMD_WP_Val | NVMCTRL_CTRLA_CMDEX_KEY;
	.loc 1 101 39
	movw	r3, #16384	@ _11,
	movt	r3, 16640	@ _11,
@ driver/plib_nvmctrl.c:101:     NVMCTRL_REGS->NVMCTRL_CTRLA = NVMCTRL_CTRLA_CMD_WP_Val | NVMCTRL_CTRLA_CMDEX_KEY;
	.loc 1 101 55
	ldr	r2, .L12	@ tmp143,
	strh	r2, [r3]	@ tmp144, _11->NVMCTRL_CTRLA
@ driver/plib_nvmctrl.c:103:     return true;
	.loc 1 103 11
	movs	r3, #1	@ _25,
@ driver/plib_nvmctrl.c:104: }
	.loc 1 104 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #16	@,,
	@ sp needed	@
	pop	{r7, pc}
.L13:
	.align	2
.L12:
	.word	-23292
	.cfi_endproc
.LFE83:
	.size	NVMCTRL_PageWrite, .-NVMCTRL_PageWrite
	.section	.text.NVMCTRL_RowErase,"ax",%progbits
	.align	1
	.global	NVMCTRL_RowErase
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_RowErase, %function
NVMCTRL_RowErase:
.LFB84:
	.loc 1 107 1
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
	str	r0, [r7, #4]	@ address, address
@ driver/plib_nvmctrl.c:108:     NVMCTRL_REGS->NVMCTRL_ADDR = 0;
	.loc 1 108 39
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
@ driver/plib_nvmctrl.c:108:     NVMCTRL_REGS->NVMCTRL_ADDR = 0;
	.loc 1 108 54
	movs	r2, #0	@ tmp124,
	str	r2, [r3, #28]	@ tmp124, _1->NVMCTRL_ADDR
@ driver/plib_nvmctrl.c:109:     if((address & DATAFLASH_ADDR) == DATAFLASH_ADDR)
	.loc 1 109 17
	ldr	r2, [r7, #4]	@ tmp125, address
	movs	r3, #128	@ tmp133,
	lsls	r3, r3, #15	@ tmp126, tmp133,
	ands	r3, r2	@ _2, tmp125
@ driver/plib_nvmctrl.c:109:     if((address & DATAFLASH_ADDR) == DATAFLASH_ADDR)
	.loc 1 109 7
	cbz	r3, .L15	@ _2,
@ driver/plib_nvmctrl.c:111:         NVMCTRL_REGS->NVMCTRL_ADDR = NVMCTRL_ADDR_ARRAY_DATAFLASH;
	.loc 1 111 43
	movw	r3, #16384	@ _3,
	movt	r3, 16640	@ _3,
@ driver/plib_nvmctrl.c:111:         NVMCTRL_REGS->NVMCTRL_ADDR = NVMCTRL_ADDR_ARRAY_DATAFLASH;
	.loc 1 111 58
	movs	r2, #128	@ tmp132,
	lsls	r2, r2, #15	@ tmp127, tmp132,
	str	r2, [r3, #28]	@ tmp127, _3->NVMCTRL_ADDR
.L15:
@ driver/plib_nvmctrl.c:114:     NVMCTRL_REGS->NVMCTRL_ADDR |= address;
	.loc 1 114 39
	movw	r3, #16384	@ _4,
	movt	r3, 16640	@ _4,
	ldr	r1, [r3, #28]	@ _5, _4->NVMCTRL_ADDR
	movw	r3, #16384	@ _6,
	movt	r3, 16640	@ _6,
@ driver/plib_nvmctrl.c:114:     NVMCTRL_REGS->NVMCTRL_ADDR |= address;
	.loc 1 114 54
	ldr	r2, [r7, #4]	@ tmp128, address
	orrs	r2, r1	@ _7, _5
	str	r2, [r3, #28]	@ _7, _6->NVMCTRL_ADDR
@ driver/plib_nvmctrl.c:116:     NVMCTRL_REGS->NVMCTRL_CTRLA = NVMCTRL_CTRLA_CMD_ER_Val | NVMCTRL_CTRLA_CMDEX_KEY;
	.loc 1 116 39
	movw	r3, #16384	@ _8,
	movt	r3, 16640	@ _8,
@ driver/plib_nvmctrl.c:116:     NVMCTRL_REGS->NVMCTRL_CTRLA = NVMCTRL_CTRLA_CMD_ER_Val | NVMCTRL_CTRLA_CMDEX_KEY;
	.loc 1 116 55
	ldr	r2, .L17	@ tmp129,
	strh	r2, [r3]	@ tmp130, _8->NVMCTRL_CTRLA
@ driver/plib_nvmctrl.c:118:     return true;
	.loc 1 118 11
	movs	r3, #1	@ _16,
@ driver/plib_nvmctrl.c:119: }
	.loc 1 119 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
.L18:
	.align	2
.L17:
	.word	-23294
	.cfi_endproc
.LFE84:
	.size	NVMCTRL_RowErase, .-NVMCTRL_RowErase
	.section	.text.NVMCTRL_PageBufferWrite,"ax",%progbits
	.align	1
	.global	NVMCTRL_PageBufferWrite
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_PageBufferWrite, %function
NVMCTRL_PageBufferWrite:
.LFB85:
	.loc 1 122 1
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
	str	r0, [r7, #4]	@ data, data
	str	r1, [r7]	@ address, address
@ driver/plib_nvmctrl.c:123:     uint32_t i = 0;
	.loc 1 123 14
	movs	r3, #0	@ tmp126,
	str	r3, [r7, #12]	@ tmp126, i
@ driver/plib_nvmctrl.c:124:     uint32_t * paddress = (uint32_t *)address;
	.loc 1 124 16
	ldr	r3, [r7]	@ tmp127, address
	str	r3, [r7, #8]	@ tmp127, paddress
@ driver/plib_nvmctrl.c:126:     if ((NVMCTRL_REGS->NVMCTRL_STATUS & NVMCTRL_STATUS_LOAD_Msk) == 0U)
	.loc 1 126 44
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
	ldrh	r3, [r3, #24]	@ tmp129,
	uxth	r3, r3	@ _2, tmp129
@ driver/plib_nvmctrl.c:126:     if ((NVMCTRL_REGS->NVMCTRL_STATUS & NVMCTRL_STATUS_LOAD_Msk) == 0U)
	.loc 1 126 61
	movs	r2, r3	@ _3, _2
	movs	r3, #2	@ tmp130,
	ands	r3, r2	@ _4, _3
@ driver/plib_nvmctrl.c:126:     if ((NVMCTRL_REGS->NVMCTRL_STATUS & NVMCTRL_STATUS_LOAD_Msk) == 0U)
	.loc 1 126 8
	cbnz	r3, .L20	@ _4,
@ driver/plib_nvmctrl.c:128:         NVMCTRL_REGS->NVMCTRL_ADDR = 0;
	.loc 1 128 43
	movw	r3, #16384	@ _5,
	movt	r3, 16640	@ _5,
@ driver/plib_nvmctrl.c:128:         NVMCTRL_REGS->NVMCTRL_ADDR = 0;
	.loc 1 128 58
	movs	r2, #0	@ tmp131,
	str	r2, [r3, #28]	@ tmp131, _5->NVMCTRL_ADDR
@ driver/plib_nvmctrl.c:130:         if((address & DATAFLASH_ADDR) == DATAFLASH_ADDR)
	.loc 1 130 21
	ldr	r2, [r7]	@ tmp132, address
	movs	r3, #128	@ tmp146,
	lsls	r3, r3, #15	@ tmp133, tmp146,
	ands	r3, r2	@ _6, tmp132
@ driver/plib_nvmctrl.c:130:         if((address & DATAFLASH_ADDR) == DATAFLASH_ADDR)
	.loc 1 130 11
	cbz	r3, .L20	@ _6,
@ driver/plib_nvmctrl.c:132:             NVMCTRL_REGS->NVMCTRL_ADDR = NVMCTRL_ADDR_ARRAY_DATAFLASH;
	.loc 1 132 47
	movw	r3, #16384	@ _7,
	movt	r3, 16640	@ _7,
@ driver/plib_nvmctrl.c:132:             NVMCTRL_REGS->NVMCTRL_ADDR = NVMCTRL_ADDR_ARRAY_DATAFLASH;
	.loc 1 132 62
	movs	r2, #128	@ tmp145,
	lsls	r2, r2, #15	@ tmp134, tmp145,
	str	r2, [r3, #28]	@ tmp134, _7->NVMCTRL_ADDR
.L20:
@ driver/plib_nvmctrl.c:137:     for (i = 0; i < (NVMCTRL_FLASH_PAGESIZE/4U); i++)
	.loc 1 137 12
	movs	r3, #0	@ tmp135,
	str	r3, [r7, #12]	@ tmp135, i
@ driver/plib_nvmctrl.c:137:     for (i = 0; i < (NVMCTRL_FLASH_PAGESIZE/4U); i++)
	.loc 1 137 5
	b	.L21		@
.L22:
@ driver/plib_nvmctrl.c:139:         *paddress = data[i];
	.loc 1 139 25
	ldr	r3, [r7, #12]	@ tmp136, i
	lsls	r3, r3, #2	@ _8, tmp136,
	ldr	r2, [r7, #4]	@ tmp137, data
	adds	r3, r2, r3	@ _9, tmp137, _8
	ldr	r2, [r3]	@ _10, *_9
@ driver/plib_nvmctrl.c:139:         *paddress = data[i];
	.loc 1 139 19
	ldr	r3, [r7, #8]	@ tmp138, paddress
	str	r2, [r3]	@ _10, *paddress_12
@ driver/plib_nvmctrl.c:140:          paddress++;
	.loc 1 140 18
	ldr	r3, [r7, #8]	@ tmp140, paddress
	adds	r3, r3, #4	@ tmp139,
	str	r3, [r7, #8]	@ tmp139, paddress
@ driver/plib_nvmctrl.c:137:     for (i = 0; i < (NVMCTRL_FLASH_PAGESIZE/4U); i++)
	.loc 1 137 34 discriminator 3
	ldr	r3, [r7, #12]	@ tmp142, i
	adds	r3, r3, #1	@ tmp141,
	str	r3, [r7, #12]	@ tmp141, i
.L21:
@ driver/plib_nvmctrl.c:137:     for (i = 0; i < (NVMCTRL_FLASH_PAGESIZE/4U); i++)
	.loc 1 137 19 discriminator 1
	ldr	r3, [r7, #12]	@ tmp143, i
	cmp	r3, #15	@ tmp143,
	bls	.L22		@,
@ driver/plib_nvmctrl.c:143:     return true;
	.loc 1 143 11
	movs	r3, #1	@ _22,
@ driver/plib_nvmctrl.c:144: }
	.loc 1 144 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #16	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE85:
	.size	NVMCTRL_PageBufferWrite, .-NVMCTRL_PageBufferWrite
	.section	.text.NVMCTRL_PageBufferCommit,"ax",%progbits
	.align	1
	.global	NVMCTRL_PageBufferCommit
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_PageBufferCommit, %function
NVMCTRL_PageBufferCommit:
.LFB86:
	.loc 1 147 1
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
	str	r0, [r7, #4]	@ address, address
@ driver/plib_nvmctrl.c:149:     NVMCTRL_REGS->NVMCTRL_ADDR |= address;
	.loc 1 149 39
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
	ldr	r1, [r3, #28]	@ _2, _1->NVMCTRL_ADDR
	movw	r3, #16384	@ _3,
	movt	r3, 16640	@ _3,
@ driver/plib_nvmctrl.c:149:     NVMCTRL_REGS->NVMCTRL_ADDR |= address;
	.loc 1 149 54
	ldr	r2, [r7, #4]	@ tmp121, address
	orrs	r2, r1	@ _4, _2
	str	r2, [r3, #28]	@ _4, _3->NVMCTRL_ADDR
@ driver/plib_nvmctrl.c:151:     NVMCTRL_REGS->NVMCTRL_CTRLA = NVMCTRL_CTRLA_CMD_WP_Val | NVMCTRL_CTRLA_CMDEX_KEY;
	.loc 1 151 39
	movw	r3, #16384	@ _5,
	movt	r3, 16640	@ _5,
@ driver/plib_nvmctrl.c:151:     NVMCTRL_REGS->NVMCTRL_CTRLA = NVMCTRL_CTRLA_CMD_WP_Val | NVMCTRL_CTRLA_CMDEX_KEY;
	.loc 1 151 55
	ldr	r2, .L26	@ tmp122,
	strh	r2, [r3]	@ tmp123, _5->NVMCTRL_CTRLA
@ driver/plib_nvmctrl.c:154:     return true;
	.loc 1 154 11
	movs	r3, #1	@ _10,
@ driver/plib_nvmctrl.c:155: }
	.loc 1 155 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
.L27:
	.align	2
.L26:
	.word	-23292
	.cfi_endproc
.LFE86:
	.size	NVMCTRL_PageBufferCommit, .-NVMCTRL_PageBufferCommit
	.section	.text.NVMCTRL_USER_ROW_PageWrite,"ax",%progbits
	.align	1
	.global	NVMCTRL_USER_ROW_PageWrite
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_USER_ROW_PageWrite, %function
NVMCTRL_USER_ROW_PageWrite:
.LFB87:
	.loc 1 158 1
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
	str	r0, [r7, #4]	@ data, data
	str	r1, [r7]	@ address, address
@ driver/plib_nvmctrl.c:159:     bool status = false;
	.loc 1 159 9
	movs	r1, #15	@ tmp132,
	adds	r3, r7, r1	@ tmp116,, tmp132
	movs	r2, #0	@ tmp117,
	strb	r2, [r3]	@ tmp118, status
@ driver/plib_nvmctrl.c:161:     if ((address >= NVMCTRL_USERROW_START_ADDRESS) && (address <= ((NVMCTRL_USERROW_START_ADDRESS + NVMCTRL_USERROW_SIZE) - NVMCTRL_USERROW_PAGESIZE)))
	.loc 1 161 8
	ldr	r2, [r7]	@ tmp119, address
	movw	r3, #16383	@ tmp120,
	movt	r3, 128	@ tmp120,
	cmp	r2, r3	@ tmp119, tmp120
	bls	.L29		@,
@ driver/plib_nvmctrl.c:161:     if ((address >= NVMCTRL_USERROW_START_ADDRESS) && (address <= ((NVMCTRL_USERROW_START_ADDRESS + NVMCTRL_USERROW_SIZE) - NVMCTRL_USERROW_PAGESIZE)))
	.loc 1 161 36 discriminator 1
	ldr	r2, [r7]	@ tmp121, address
	movw	r3, #16576	@ tmp122,
	movt	r3, 128	@ tmp122,
	cmp	r2, r3	@ tmp121, tmp122
	bhi	.L29		@,
@ driver/plib_nvmctrl.c:163:         status = NVMCTRL_PageWrite(data, address);
	.loc 1 163 18
	adds	r4, r7, r1	@ tmp123,, tmp133
	ldr	r2, [r7]	@ tmp124, address
	ldr	r3, [r7, #4]	@ tmp125, data
	movs	r1, r2	@, tmp124
	movs	r0, r3	@, tmp125
	bl	NVMCTRL_PageWrite		@
	movs	r3, r0	@ tmp126,
	strb	r3, [r4]	@ tmp128, status
.L29:
@ driver/plib_nvmctrl.c:166:     return status;
	.loc 1 166 12
	movs	r3, #15	@ tmp134,
	adds	r3, r7, r3	@ tmp129,, tmp134
	ldrb	r3, [r3]	@ _9, status
@ driver/plib_nvmctrl.c:167: }
	.loc 1 167 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #20	@,,
	@ sp needed	@
	pop	{r4, r7, pc}
	.cfi_endproc
.LFE87:
	.size	NVMCTRL_USER_ROW_PageWrite, .-NVMCTRL_USER_ROW_PageWrite
	.section	.text.NVMCTRL_USER_ROW_RowErase,"ax",%progbits
	.align	1
	.global	NVMCTRL_USER_ROW_RowErase
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_USER_ROW_RowErase, %function
NVMCTRL_USER_ROW_RowErase:
.LFB88:
	.loc 1 170 1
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
	str	r0, [r7, #4]	@ address, address
@ driver/plib_nvmctrl.c:171:     bool status = false;
	.loc 1 171 9
	movs	r1, #15	@ tmp131,
	adds	r3, r7, r1	@ tmp116,, tmp131
	movs	r2, #0	@ tmp117,
	strb	r2, [r3]	@ tmp118, status
@ driver/plib_nvmctrl.c:173:     if ((address >= NVMCTRL_USERROW_START_ADDRESS) && (address <= (NVMCTRL_USERROW_START_ADDRESS + NVMCTRL_USERROW_SIZE)))
	.loc 1 173 8
	ldr	r2, [r7, #4]	@ tmp119, address
	movw	r3, #16383	@ tmp120,
	movt	r3, 128	@ tmp120,
	cmp	r2, r3	@ tmp119, tmp120
	bls	.L32		@,
@ driver/plib_nvmctrl.c:173:     if ((address >= NVMCTRL_USERROW_START_ADDRESS) && (address <= (NVMCTRL_USERROW_START_ADDRESS + NVMCTRL_USERROW_SIZE)))
	.loc 1 173 36 discriminator 1
	ldr	r2, [r7, #4]	@ tmp121, address
	movw	r3, #16640	@ tmp122,
	movt	r3, 128	@ tmp122,
	cmp	r2, r3	@ tmp121, tmp122
	bhi	.L32		@,
@ driver/plib_nvmctrl.c:175:         status = NVMCTRL_RowErase(address);
	.loc 1 175 18
	adds	r4, r7, r1	@ tmp123,, tmp132
	ldr	r3, [r7, #4]	@ tmp124, address
	movs	r0, r3	@, tmp124
	bl	NVMCTRL_RowErase		@
	movs	r3, r0	@ tmp125,
	strb	r3, [r4]	@ tmp127, status
.L32:
@ driver/plib_nvmctrl.c:178:     return status;
	.loc 1 178 12
	movs	r3, #15	@ tmp133,
	adds	r3, r7, r3	@ tmp128,, tmp133
	ldrb	r3, [r3]	@ _8, status
@ driver/plib_nvmctrl.c:179: }
	.loc 1 179 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #20	@,,
	@ sp needed	@
	pop	{r4, r7, pc}
	.cfi_endproc
.LFE88:
	.size	NVMCTRL_USER_ROW_RowErase, .-NVMCTRL_USER_ROW_RowErase
	.section	.text.NVMCTRL_BOCOR_ROW_PageWrite,"ax",%progbits
	.align	1
	.global	NVMCTRL_BOCOR_ROW_PageWrite
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_BOCOR_ROW_PageWrite, %function
NVMCTRL_BOCOR_ROW_PageWrite:
.LFB89:
	.loc 1 182 1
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
	str	r0, [r7, #4]	@ data, data
	str	r1, [r7]	@ address, address
@ driver/plib_nvmctrl.c:183:     bool status = false;
	.loc 1 183 9
	movs	r1, #15	@ tmp132,
	adds	r3, r7, r1	@ tmp116,, tmp132
	movs	r2, #0	@ tmp117,
	strb	r2, [r3]	@ tmp118, status
@ driver/plib_nvmctrl.c:185:     if ((address >= NVMCTRL_BOCORROW_START_ADDRESS) && (address <= ((NVMCTRL_BOCORROW_START_ADDRESS + NVMCTRL_BOCORROW_SIZE) - NVMCTRL_BOCORROW_PAGESIZE)))
	.loc 1 185 8
	ldr	r2, [r7]	@ tmp119, address
	movw	r3, #49151	@ tmp120,
	movt	r3, 128	@ tmp120,
	cmp	r2, r3	@ tmp119, tmp120
	bls	.L35		@,
@ driver/plib_nvmctrl.c:185:     if ((address >= NVMCTRL_BOCORROW_START_ADDRESS) && (address <= ((NVMCTRL_BOCORROW_START_ADDRESS + NVMCTRL_BOCORROW_SIZE) - NVMCTRL_BOCORROW_PAGESIZE)))
	.loc 1 185 36 discriminator 1
	ldr	r2, [r7]	@ tmp121, address
	movw	r3, #49344	@ tmp122,
	movt	r3, 128	@ tmp122,
	cmp	r2, r3	@ tmp121, tmp122
	bhi	.L35		@,
@ driver/plib_nvmctrl.c:187:         status = NVMCTRL_PageWrite(data, address);
	.loc 1 187 18
	adds	r4, r7, r1	@ tmp123,, tmp133
	ldr	r2, [r7]	@ tmp124, address
	ldr	r3, [r7, #4]	@ tmp125, data
	movs	r1, r2	@, tmp124
	movs	r0, r3	@, tmp125
	bl	NVMCTRL_PageWrite		@
	movs	r3, r0	@ tmp126,
	strb	r3, [r4]	@ tmp128, status
.L35:
@ driver/plib_nvmctrl.c:190:     return status;
	.loc 1 190 12
	movs	r3, #15	@ tmp134,
	adds	r3, r7, r3	@ tmp129,, tmp134
	ldrb	r3, [r3]	@ _9, status
@ driver/plib_nvmctrl.c:191: }
	.loc 1 191 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #20	@,,
	@ sp needed	@
	pop	{r4, r7, pc}
	.cfi_endproc
.LFE89:
	.size	NVMCTRL_BOCOR_ROW_PageWrite, .-NVMCTRL_BOCOR_ROW_PageWrite
	.section	.text.NVMCTRL_BOCOR_ROW_RowErase,"ax",%progbits
	.align	1
	.global	NVMCTRL_BOCOR_ROW_RowErase
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_BOCOR_ROW_RowErase, %function
NVMCTRL_BOCOR_ROW_RowErase:
.LFB90:
	.loc 1 194 1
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
	str	r0, [r7, #4]	@ address, address
@ driver/plib_nvmctrl.c:195:     bool status = false;
	.loc 1 195 9
	movs	r1, #15	@ tmp131,
	adds	r3, r7, r1	@ tmp116,, tmp131
	movs	r2, #0	@ tmp117,
	strb	r2, [r3]	@ tmp118, status
@ driver/plib_nvmctrl.c:197:     if ((address >= NVMCTRL_BOCORROW_START_ADDRESS) && (address <= (NVMCTRL_BOCORROW_START_ADDRESS + NVMCTRL_BOCORROW_SIZE)))
	.loc 1 197 8
	ldr	r2, [r7, #4]	@ tmp119, address
	movw	r3, #49151	@ tmp120,
	movt	r3, 128	@ tmp120,
	cmp	r2, r3	@ tmp119, tmp120
	bls	.L38		@,
@ driver/plib_nvmctrl.c:197:     if ((address >= NVMCTRL_BOCORROW_START_ADDRESS) && (address <= (NVMCTRL_BOCORROW_START_ADDRESS + NVMCTRL_BOCORROW_SIZE)))
	.loc 1 197 36 discriminator 1
	ldr	r2, [r7, #4]	@ tmp121, address
	movw	r3, #49408	@ tmp122,
	movt	r3, 128	@ tmp122,
	cmp	r2, r3	@ tmp121, tmp122
	bhi	.L38		@,
@ driver/plib_nvmctrl.c:199:         status = NVMCTRL_RowErase(address);
	.loc 1 199 18
	adds	r4, r7, r1	@ tmp123,, tmp132
	ldr	r3, [r7, #4]	@ tmp124, address
	movs	r0, r3	@, tmp124
	bl	NVMCTRL_RowErase		@
	movs	r3, r0	@ tmp125,
	strb	r3, [r4]	@ tmp127, status
.L38:
@ driver/plib_nvmctrl.c:202:     return status;
	.loc 1 202 12
	movs	r3, #15	@ tmp133,
	adds	r3, r7, r3	@ tmp128,, tmp133
	ldrb	r3, [r3]	@ _8, status
@ driver/plib_nvmctrl.c:203: }
	.loc 1 203 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #20	@,,
	@ sp needed	@
	pop	{r4, r7, pc}
	.cfi_endproc
.LFE90:
	.size	NVMCTRL_BOCOR_ROW_RowErase, .-NVMCTRL_BOCOR_ROW_RowErase
	.section	.text.NVMCTRL_ErrorGet,"ax",%progbits
	.align	1
	.global	NVMCTRL_ErrorGet
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_ErrorGet, %function
NVMCTRL_ErrorGet:
.LFB91:
	.loc 1 206 1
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
@ driver/plib_nvmctrl.c:207:     volatile uint32_t nvm_error = 0;
	.loc 1 207 23
	movs	r3, #0	@ tmp127,
	str	r3, [r7, #4]	@ tmp127, nvm_error
@ driver/plib_nvmctrl.c:210:     nvm_error = (uint32_t)((uint32_t)NVMCTRL_REGS->NVMCTRL_INTFLAG & (NVMCTRL_INTFLAG_PROGE_Msk | NVMCTRL_INTFLAG_LOCKE_Msk | NVMCTRL_INTFLAG_NVME_Msk | NVMCTRL_INTFLAG_KEYE_Msk));
	.loc 1 210 72
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
	ldrb	r3, [r3, #20]	@ tmp129,
	uxtb	r3, r3	@ _2, tmp129
@ driver/plib_nvmctrl.c:210:     nvm_error = (uint32_t)((uint32_t)NVMCTRL_REGS->NVMCTRL_INTFLAG & (NVMCTRL_INTFLAG_PROGE_Msk | NVMCTRL_INTFLAG_LOCKE_Msk | NVMCTRL_INTFLAG_NVME_Msk | NVMCTRL_INTFLAG_KEYE_Msk));
	.loc 1 210 17
	movs	r2, r3	@ _3, _2
	movs	r3, #30	@ tmp130,
	ands	r3, r2	@ _4, _3
@ driver/plib_nvmctrl.c:210:     nvm_error = (uint32_t)((uint32_t)NVMCTRL_REGS->NVMCTRL_INTFLAG & (NVMCTRL_INTFLAG_PROGE_Msk | NVMCTRL_INTFLAG_LOCKE_Msk | NVMCTRL_INTFLAG_NVME_Msk | NVMCTRL_INTFLAG_KEYE_Msk));
	.loc 1 210 15
	str	r3, [r7, #4]	@ _4, nvm_error
@ driver/plib_nvmctrl.c:213:     NVMCTRL_REGS->NVMCTRL_INTFLAG |= (uint8_t)nvm_error;
	.loc 1 213 60
	ldr	r3, [r7, #4]	@ nvm_error.0_5, nvm_error
	uxtb	r1, r3	@ _14, nvm_error.0_5
@ driver/plib_nvmctrl.c:213:     NVMCTRL_REGS->NVMCTRL_INTFLAG |= (uint8_t)nvm_error;
	.loc 1 213 39
	movw	r3, #16384	@ _6,
	movt	r3, 16640	@ _6,
	ldrb	r3, [r3, #20]	@ tmp132,
	uxtb	r2, r3	@ _7, tmp132
	movw	r3, #16384	@ _8,
	movt	r3, 16640	@ _8,
@ driver/plib_nvmctrl.c:213:     NVMCTRL_REGS->NVMCTRL_INTFLAG |= (uint8_t)nvm_error;
	.loc 1 213 57
	orrs	r2, r1	@ tmp133, _14
	uxtb	r2, r2	@ _9, tmp133
	strb	r2, [r3, #20]	@ tmp134, _8->NVMCTRL_INTFLAG
@ driver/plib_nvmctrl.c:215:     return ((NVMCTRL_ERROR) nvm_error);
	.loc 1 215 13
	ldr	r3, [r7, #4]	@ nvm_error.1_10, nvm_error
	uxtb	r3, r3	@ _16, nvm_error.1_10
@ driver/plib_nvmctrl.c:216: }
	.loc 1 216 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE91:
	.size	NVMCTRL_ErrorGet, .-NVMCTRL_ErrorGet
	.section	.text.NVMCTRL_IsBusy,"ax",%progbits
	.align	1
	.global	NVMCTRL_IsBusy
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_IsBusy, %function
NVMCTRL_IsBusy:
.LFB92:
	.loc 1 219 1
	.cfi_startproc
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r7, lr}	@
	.cfi_def_cfa_offset 8
	.cfi_offset 7, -8
	.cfi_offset 14, -4
	add	r7, sp, #0	@,,
	.cfi_def_cfa_register 7
@ driver/plib_nvmctrl.c:220:     return (bool)((NVMCTRL_REGS->NVMCTRL_STATUS & NVMCTRL_STATUS_READY_Msk) == 0U);
	.loc 1 220 53
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
	ldrh	r3, [r3, #24]	@ tmp121,
	uxth	r3, r3	@ _2, tmp121
@ driver/plib_nvmctrl.c:220:     return (bool)((NVMCTRL_REGS->NVMCTRL_STATUS & NVMCTRL_STATUS_READY_Msk) == 0U);
	.loc 1 220 70
	movs	r2, r3	@ _3, _2
	movs	r3, #4	@ tmp122,
	ands	r3, r2	@ _4, _3
@ driver/plib_nvmctrl.c:220:     return (bool)((NVMCTRL_REGS->NVMCTRL_STATUS & NVMCTRL_STATUS_READY_Msk) == 0U);
	.loc 1 220 12
	rsbs	r2, r3, #0	@ tmp125, _4
	adcs	r3, r3, r2	@ tmp124, _4, tmp125
	uxtb	r3, r3	@ _6, tmp123
@ driver/plib_nvmctrl.c:221: }
	.loc 1 221 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE92:
	.size	NVMCTRL_IsBusy, .-NVMCTRL_IsBusy
	.section	.text.NVMCTRL_RegionLock,"ax",%progbits
	.align	1
	.global	NVMCTRL_RegionLock
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_RegionLock, %function
NVMCTRL_RegionLock:
.LFB93:
	.loc 1 224 1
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
	movs	r2, r0	@ tmp124, region
	adds	r3, r7, #7	@ tmp125,,
	strb	r2, [r3]	@ tmp126, region
@ driver/plib_nvmctrl.c:225:     NVMCTRL_REGS->NVMCTRL_NSULCK = (NVMCTRL_REGS->NVMCTRL_NSULCK & ~((uint16_t)region)) | NVMCTRL_NSULCK_NSLKEY_KEY;
	.loc 1 225 93
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
	ldrh	r3, [r3, #34]	@ tmp128,
	uxth	r3, r3	@ _2, tmp128
	sxth	r3, r3	@ _3, _2
@ driver/plib_nvmctrl.c:225:     NVMCTRL_REGS->NVMCTRL_NSULCK = (NVMCTRL_REGS->NVMCTRL_NSULCK & ~((uint16_t)region)) | NVMCTRL_NSULCK_NSLKEY_KEY;
	.loc 1 225 110
	adds	r2, r7, #7	@ tmp129,,
	ldrb	r2, [r2]	@ tmp131, region
	uxth	r2, r2	@ _4, tmp130
	mvns	r2, r2	@ tmp132, _4
	uxth	r2, r2	@ _5, tmp132
	sxth	r2, r2	@ _6, _5
	ands	r3, r2	@ tmp133, _6
	sxth	r3, r3	@ _7, tmp133
@ driver/plib_nvmctrl.c:225:     NVMCTRL_REGS->NVMCTRL_NSULCK = (NVMCTRL_REGS->NVMCTRL_NSULCK & ~((uint16_t)region)) | NVMCTRL_NSULCK_NSLKEY_KEY;
	.loc 1 225 133
	ldr	r2, .L45	@ tmp135,
	orrs	r3, r2	@ tmp134, tmp135
	sxth	r2, r3	@ _8, tmp134
@ driver/plib_nvmctrl.c:225:     NVMCTRL_REGS->NVMCTRL_NSULCK = (NVMCTRL_REGS->NVMCTRL_NSULCK & ~((uint16_t)region)) | NVMCTRL_NSULCK_NSLKEY_KEY;
	.loc 1 225 39
	movw	r3, #16384	@ _9,
	movt	r3, 16640	@ _9,
@ driver/plib_nvmctrl.c:225:     NVMCTRL_REGS->NVMCTRL_NSULCK = (NVMCTRL_REGS->NVMCTRL_NSULCK & ~((uint16_t)region)) | NVMCTRL_NSULCK_NSLKEY_KEY;
	.loc 1 225 133
	uxth	r2, r2	@ _10, _8
@ driver/plib_nvmctrl.c:225:     NVMCTRL_REGS->NVMCTRL_NSULCK = (NVMCTRL_REGS->NVMCTRL_NSULCK & ~((uint16_t)region)) | NVMCTRL_NSULCK_NSLKEY_KEY;
	.loc 1 225 56
	strh	r2, [r3, #34]	@ tmp136, _9->NVMCTRL_NSULCK
@ driver/plib_nvmctrl.c:226: }
	.loc 1 226 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
.L46:
	.align	2
.L45:
	.word	-23296
	.cfi_endproc
.LFE93:
	.size	NVMCTRL_RegionLock, .-NVMCTRL_RegionLock
	.section	.text.NVMCTRL_RegionUnlock,"ax",%progbits
	.align	1
	.global	NVMCTRL_RegionUnlock
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_RegionUnlock, %function
NVMCTRL_RegionUnlock:
.LFB94:
	.loc 1 229 1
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
	movs	r2, r0	@ tmp120, region
	adds	r3, r7, #7	@ tmp121,,
	strb	r2, [r3]	@ tmp122, region
@ driver/plib_nvmctrl.c:230:     NVMCTRL_REGS->NVMCTRL_NSULCK |= NVMCTRL_NSULCK_NSLKEY_KEY | (uint16_t)region;
	.loc 1 230 39
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
	ldrh	r3, [r3, #34]	@ tmp124,
	uxth	r2, r3	@ _2, tmp124
@ driver/plib_nvmctrl.c:230:     NVMCTRL_REGS->NVMCTRL_NSULCK |= NVMCTRL_NSULCK_NSLKEY_KEY | (uint16_t)region;
	.loc 1 230 56
	adds	r3, r7, #7	@ tmp125,,
	ldrb	r3, [r3]	@ tmp127, region
	uxth	r3, r3	@ _3, tmp126
	orrs	r3, r2	@ tmp128, _2
	uxth	r2, r3	@ _4, tmp128
@ driver/plib_nvmctrl.c:230:     NVMCTRL_REGS->NVMCTRL_NSULCK |= NVMCTRL_NSULCK_NSLKEY_KEY | (uint16_t)region;
	.loc 1 230 39
	movw	r3, #16384	@ _5,
	movt	r3, 16640	@ _5,
@ driver/plib_nvmctrl.c:230:     NVMCTRL_REGS->NVMCTRL_NSULCK |= NVMCTRL_NSULCK_NSLKEY_KEY | (uint16_t)region;
	.loc 1 230 56
	ldr	r1, .L48	@ tmp130,
	orrs	r2, r1	@ tmp129, tmp130
	uxth	r2, r2	@ _6, tmp129
	strh	r2, [r3, #34]	@ tmp131, _5->NVMCTRL_NSULCK
@ driver/plib_nvmctrl.c:231: }
	.loc 1 231 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
.L49:
	.align	2
.L48:
	.word	-23296
	.cfi_endproc
.LFE94:
	.size	NVMCTRL_RegionUnlock, .-NVMCTRL_RegionUnlock
	.section	.text.NVMCTRL_SecureRegionLock,"ax",%progbits
	.align	1
	.global	NVMCTRL_SecureRegionLock
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_SecureRegionLock, %function
NVMCTRL_SecureRegionLock:
.LFB95:
	.loc 1 234 1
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
	movs	r2, r0	@ tmp124, region
	adds	r3, r7, #7	@ tmp125,,
	strb	r2, [r3]	@ tmp126, region
@ driver/plib_nvmctrl.c:235:     NVMCTRL_REGS->NVMCTRL_SULCK = (NVMCTRL_REGS->NVMCTRL_SULCK & ~((uint16_t)region)) | NVMCTRL_SULCK_SLKEY_KEY;
	.loc 1 235 92
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
	ldrh	r3, [r3, #32]	@ tmp128,
	uxth	r3, r3	@ _2, tmp128
	sxth	r3, r3	@ _3, _2
@ driver/plib_nvmctrl.c:235:     NVMCTRL_REGS->NVMCTRL_SULCK = (NVMCTRL_REGS->NVMCTRL_SULCK & ~((uint16_t)region)) | NVMCTRL_SULCK_SLKEY_KEY;
	.loc 1 235 108
	adds	r2, r7, #7	@ tmp129,,
	ldrb	r2, [r2]	@ tmp131, region
	uxth	r2, r2	@ _4, tmp130
	mvns	r2, r2	@ tmp132, _4
	uxth	r2, r2	@ _5, tmp132
	sxth	r2, r2	@ _6, _5
	ands	r3, r2	@ tmp133, _6
	sxth	r3, r3	@ _7, tmp133
@ driver/plib_nvmctrl.c:235:     NVMCTRL_REGS->NVMCTRL_SULCK = (NVMCTRL_REGS->NVMCTRL_SULCK & ~((uint16_t)region)) | NVMCTRL_SULCK_SLKEY_KEY;
	.loc 1 235 131
	ldr	r2, .L51	@ tmp135,
	orrs	r3, r2	@ tmp134, tmp135
	sxth	r2, r3	@ _8, tmp134
@ driver/plib_nvmctrl.c:235:     NVMCTRL_REGS->NVMCTRL_SULCK = (NVMCTRL_REGS->NVMCTRL_SULCK & ~((uint16_t)region)) | NVMCTRL_SULCK_SLKEY_KEY;
	.loc 1 235 39
	movw	r3, #16384	@ _9,
	movt	r3, 16640	@ _9,
@ driver/plib_nvmctrl.c:235:     NVMCTRL_REGS->NVMCTRL_SULCK = (NVMCTRL_REGS->NVMCTRL_SULCK & ~((uint16_t)region)) | NVMCTRL_SULCK_SLKEY_KEY;
	.loc 1 235 131
	uxth	r2, r2	@ _10, _8
@ driver/plib_nvmctrl.c:235:     NVMCTRL_REGS->NVMCTRL_SULCK = (NVMCTRL_REGS->NVMCTRL_SULCK & ~((uint16_t)region)) | NVMCTRL_SULCK_SLKEY_KEY;
	.loc 1 235 55
	strh	r2, [r3, #32]	@ tmp136, _9->NVMCTRL_SULCK
@ driver/plib_nvmctrl.c:236: }
	.loc 1 236 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
.L52:
	.align	2
.L51:
	.word	-23296
	.cfi_endproc
.LFE95:
	.size	NVMCTRL_SecureRegionLock, .-NVMCTRL_SecureRegionLock
	.section	.text.NVMCTRL_SecureRegionUnlock,"ax",%progbits
	.align	1
	.global	NVMCTRL_SecureRegionUnlock
	.syntax unified
	.code	16
	.thumb_func
	.type	NVMCTRL_SecureRegionUnlock, %function
NVMCTRL_SecureRegionUnlock:
.LFB96:
	.loc 1 239 1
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
	movs	r2, r0	@ tmp120, region
	adds	r3, r7, #7	@ tmp121,,
	strb	r2, [r3]	@ tmp122, region
@ driver/plib_nvmctrl.c:240:     NVMCTRL_REGS->NVMCTRL_SULCK |= NVMCTRL_SULCK_SLKEY_KEY | (uint16_t)region;
	.loc 1 240 39
	movw	r3, #16384	@ _1,
	movt	r3, 16640	@ _1,
	ldrh	r3, [r3, #32]	@ tmp124,
	uxth	r2, r3	@ _2, tmp124
@ driver/plib_nvmctrl.c:240:     NVMCTRL_REGS->NVMCTRL_SULCK |= NVMCTRL_SULCK_SLKEY_KEY | (uint16_t)region;
	.loc 1 240 55
	adds	r3, r7, #7	@ tmp125,,
	ldrb	r3, [r3]	@ tmp127, region
	uxth	r3, r3	@ _3, tmp126
	orrs	r3, r2	@ tmp128, _2
	uxth	r2, r3	@ _4, tmp128
@ driver/plib_nvmctrl.c:240:     NVMCTRL_REGS->NVMCTRL_SULCK |= NVMCTRL_SULCK_SLKEY_KEY | (uint16_t)region;
	.loc 1 240 39
	movw	r3, #16384	@ _5,
	movt	r3, 16640	@ _5,
@ driver/plib_nvmctrl.c:240:     NVMCTRL_REGS->NVMCTRL_SULCK |= NVMCTRL_SULCK_SLKEY_KEY | (uint16_t)region;
	.loc 1 240 55
	ldr	r1, .L54	@ tmp130,
	orrs	r2, r1	@ tmp129, tmp130
	uxth	r2, r2	@ _6, tmp129
	strh	r2, [r3, #32]	@ tmp131, _5->NVMCTRL_SULCK
@ driver/plib_nvmctrl.c:241: }
	.loc 1 241 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
.L55:
	.align	2
.L54:
	.word	-23296
	.cfi_endproc
.LFE96:
	.size	NVMCTRL_SecureRegionUnlock, .-NVMCTRL_SecureRegionUnlock
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stddef.h"
	.file 3 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 4 "driver/component/nvmctrl.h"
	.file 5 "driver/plib_nvmctrl.h"
	.file 6 "/usr/include/newlib/string.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x616
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x13
	.4byte	.LASF69
	.byte	0xc
	.4byte	.LASF70
	.4byte	.LASF71
	.4byte	.LLRL0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x14
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x6
	.4byte	.LASF10
	.byte	0x2
	.byte	0xd6
	.byte	0x16
	.4byte	0x39
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF0
	.uleb128 0x3
	.byte	0x1
	.byte	0x6
	.4byte	.LASF1
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF2
	.uleb128 0x3
	.byte	0x2
	.byte	0x5
	.4byte	.LASF3
	.uleb128 0x3
	.byte	0x2
	.byte	0x7
	.4byte	.LASF4
	.uleb128 0x3
	.byte	0x4
	.byte	0x5
	.4byte	.LASF5
	.uleb128 0x3
	.byte	0x4
	.byte	0x7
	.4byte	.LASF6
	.uleb128 0x3
	.byte	0x8
	.byte	0x5
	.4byte	.LASF7
	.uleb128 0x3
	.byte	0x8
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x15
	.byte	0x4
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.4byte	.LASF9
	.uleb128 0x6
	.4byte	.LASF11
	.byte	0x3
	.byte	0x2e
	.byte	0x17
	.4byte	0x47
	.uleb128 0x4
	.4byte	0x81
	.uleb128 0x7
	.4byte	0x8d
	.uleb128 0x6
	.4byte	.LASF12
	.byte	0x3
	.byte	0x31
	.byte	0x1c
	.4byte	0x55
	.uleb128 0x4
	.4byte	0x97
	.uleb128 0x7
	.4byte	0xa3
	.uleb128 0x6
	.4byte	.LASF13
	.byte	0x3
	.byte	0x34
	.byte	0x1b
	.4byte	0x63
	.uleb128 0x4
	.4byte	0xad
	.uleb128 0x7
	.4byte	0xad
	.uleb128 0xa
	.4byte	0x92
	.4byte	0xd3
	.uleb128 0xb
	.4byte	0x39
	.byte	0
	.byte	0
	.uleb128 0x7
	.4byte	0xc3
	.uleb128 0x4
	.4byte	0xd3
	.uleb128 0x4
	.4byte	0xd3
	.uleb128 0xa
	.4byte	0x92
	.4byte	0xf2
	.uleb128 0xb
	.4byte	0x39
	.byte	0x1
	.byte	0
	.uleb128 0x7
	.4byte	0xe2
	.uleb128 0x4
	.4byte	0xf2
	.uleb128 0x4
	.4byte	0xf2
	.uleb128 0xa
	.4byte	0x92
	.4byte	0x111
	.uleb128 0xb
	.4byte	0x39
	.byte	0x2
	.byte	0
	.uleb128 0x7
	.4byte	0x101
	.uleb128 0x4
	.4byte	0x111
	.uleb128 0x4
	.4byte	0x111
	.uleb128 0x4
	.4byte	0x111
	.uleb128 0xa
	.4byte	0x92
	.4byte	0x135
	.uleb128 0xb
	.4byte	0x39
	.byte	0xb
	.byte	0
	.uleb128 0x7
	.4byte	0x125
	.uleb128 0x4
	.4byte	0x135
	.uleb128 0x16
	.byte	0x40
	.byte	0x4
	.2byte	0x14b
	.byte	0x9
	.4byte	0x275
	.uleb128 0x1
	.4byte	.LASF14
	.2byte	0x14d
	.byte	0x15
	.4byte	0xa3
	.byte	0
	.uleb128 0x1
	.4byte	.LASF15
	.2byte	0x14e
	.byte	0x1a
	.4byte	0xf7
	.byte	0x2
	.uleb128 0x1
	.4byte	.LASF16
	.2byte	0x14f
	.byte	0x15
	.4byte	0xb9
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF17
	.2byte	0x150
	.byte	0x14
	.4byte	0x8d
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF18
	.2byte	0x151
	.byte	0x1a
	.4byte	0xd8
	.byte	0x9
	.uleb128 0x1
	.4byte	.LASF19
	.2byte	0x152
	.byte	0x14
	.4byte	0x8d
	.byte	0xa
	.uleb128 0x1
	.4byte	.LASF20
	.2byte	0x153
	.byte	0x1a
	.4byte	0xdd
	.byte	0xb
	.uleb128 0x1
	.4byte	.LASF21
	.2byte	0x154
	.byte	0x14
	.4byte	0x8d
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF22
	.2byte	0x155
	.byte	0x1a
	.4byte	0x116
	.byte	0xd
	.uleb128 0x1
	.4byte	.LASF23
	.2byte	0x156
	.byte	0x14
	.4byte	0x8d
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF24
	.2byte	0x157
	.byte	0x1a
	.4byte	0x11b
	.byte	0x11
	.uleb128 0x1
	.4byte	.LASF25
	.2byte	0x158
	.byte	0x14
	.4byte	0x8d
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF26
	.2byte	0x159
	.byte	0x1a
	.4byte	0x120
	.byte	0x15
	.uleb128 0x1
	.4byte	.LASF27
	.2byte	0x15a
	.byte	0x1b
	.4byte	0xa8
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF28
	.2byte	0x15b
	.byte	0x1a
	.4byte	0xfc
	.byte	0x1a
	.uleb128 0x1
	.4byte	.LASF29
	.2byte	0x15c
	.byte	0x15
	.4byte	0xb9
	.byte	0x1c
	.uleb128 0x1
	.4byte	.LASF30
	.2byte	0x15d
	.byte	0x15
	.4byte	0xa3
	.byte	0x20
	.uleb128 0x1
	.4byte	.LASF31
	.2byte	0x15e
	.byte	0x15
	.4byte	0xa3
	.byte	0x22
	.uleb128 0x1
	.4byte	.LASF32
	.2byte	0x15f
	.byte	0x15
	.4byte	0xb9
	.byte	0x24
	.uleb128 0x1
	.4byte	.LASF33
	.2byte	0x160
	.byte	0x1a
	.4byte	0x13a
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF34
	.2byte	0x161
	.byte	0x15
	.4byte	0xb9
	.byte	0x34
	.uleb128 0x1
	.4byte	.LASF35
	.2byte	0x162
	.byte	0x15
	.4byte	0xb9
	.byte	0x38
	.uleb128 0x1
	.4byte	.LASF36
	.2byte	0x163
	.byte	0x15
	.4byte	0xb9
	.byte	0x3c
	.byte	0
	.uleb128 0x17
	.4byte	.LASF37
	.byte	0x4
	.2byte	0x164
	.byte	0x3
	.4byte	0x13f
	.uleb128 0x6
	.4byte	.LASF38
	.byte	0x5
	.byte	0x5d
	.byte	0x11
	.4byte	0x81
	.uleb128 0xf
	.4byte	0x47
	.byte	0x60
	.4byte	0x2a5
	.uleb128 0xd
	.4byte	.LASF39
	.byte	0x2
	.uleb128 0xd
	.4byte	.LASF40
	.byte	0x4
	.byte	0
	.uleb128 0x6
	.4byte	.LASF41
	.byte	0x5
	.byte	0x63
	.byte	0x3
	.4byte	0x28e
	.uleb128 0xf
	.4byte	0x47
	.byte	0x66
	.4byte	0x2c2
	.uleb128 0xd
	.4byte	.LASF42
	.byte	0x1
	.byte	0
	.uleb128 0x6
	.4byte	.LASF43
	.byte	0x5
	.byte	0x68
	.byte	0x3
	.4byte	0x2b1
	.uleb128 0x18
	.4byte	.LASF72
	.byte	0x6
	.byte	0x1f
	.byte	0x8
	.4byte	0x78
	.4byte	0x2ee
	.uleb128 0xe
	.4byte	0x78
	.uleb128 0xe
	.4byte	0x2ee
	.uleb128 0xe
	.4byte	0x2d
	.byte	0
	.uleb128 0x10
	.4byte	0x2f3
	.uleb128 0x19
	.uleb128 0xc
	.4byte	.LASF44
	.byte	0xee
	.4byte	.LFB96
	.4byte	.LFE96-.LFB96
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x317
	.uleb128 0x2
	.4byte	.LASF46
	.byte	0xee
	.byte	0x3f
	.4byte	0x2c2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.byte	0
	.uleb128 0xc
	.4byte	.LASF45
	.byte	0xe9
	.4byte	.LFB95
	.4byte	.LFE95-.LFB95
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x33a
	.uleb128 0x2
	.4byte	.LASF46
	.byte	0xe9
	.byte	0x3d
	.4byte	0x2c2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.byte	0
	.uleb128 0xc
	.4byte	.LASF47
	.byte	0xe4
	.4byte	.LFB94
	.4byte	.LFE94-.LFB94
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x35d
	.uleb128 0x2
	.4byte	.LASF46
	.byte	0xe4
	.byte	0x31
	.4byte	0x2a5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.byte	0
	.uleb128 0xc
	.4byte	.LASF48
	.byte	0xdf
	.4byte	.LFB93
	.4byte	.LFE93-.LFB93
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x380
	.uleb128 0x2
	.4byte	.LASF46
	.byte	0xdf
	.byte	0x2f
	.4byte	0x2a5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -9
	.byte	0
	.uleb128 0x1a
	.4byte	.LASF73
	.byte	0x1
	.byte	0xda
	.byte	0x5
	.4byte	0x396
	.4byte	.LFB92
	.4byte	.LFE92-.LFB92
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x3
	.byte	0x1
	.byte	0x2
	.4byte	.LASF49
	.uleb128 0x8
	.4byte	.LASF50
	.byte	0xcd
	.byte	0xf
	.4byte	0x282
	.4byte	.LFB91
	.4byte	.LFE91-.LFB91
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x3c5
	.uleb128 0x5
	.4byte	.LASF53
	.byte	0xcf
	.byte	0x17
	.4byte	0xb9
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0x9
	.4byte	.LASF51
	.byte	0xc1
	.4byte	0x396
	.4byte	.LFB90
	.4byte	.LFE90-.LFB90
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x3fa
	.uleb128 0x2
	.4byte	.LASF52
	.byte	0xc1
	.byte	0x2a
	.4byte	0xad
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x5
	.4byte	.LASF54
	.byte	0xc3
	.byte	0x9
	.4byte	0x396
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.byte	0
	.uleb128 0x9
	.4byte	.LASF55
	.byte	0xb5
	.4byte	0x396
	.4byte	.LFB89
	.4byte	.LFE89-.LFB89
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x43d
	.uleb128 0x2
	.4byte	.LASF56
	.byte	0xb5
	.byte	0x2c
	.4byte	0x43d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x2
	.4byte	.LASF52
	.byte	0xb5
	.byte	0x41
	.4byte	0xbe
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x5
	.4byte	.LASF54
	.byte	0xb7
	.byte	0x9
	.4byte	0x396
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.byte	0
	.uleb128 0x10
	.4byte	0xad
	.uleb128 0x9
	.4byte	.LASF57
	.byte	0xa9
	.4byte	0x396
	.4byte	.LFB88
	.4byte	.LFE88-.LFB88
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x477
	.uleb128 0x2
	.4byte	.LASF52
	.byte	0xa9
	.byte	0x29
	.4byte	0xad
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x5
	.4byte	.LASF54
	.byte	0xab
	.byte	0x9
	.4byte	0x396
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.byte	0
	.uleb128 0x9
	.4byte	.LASF58
	.byte	0x9d
	.4byte	0x396
	.4byte	.LFB87
	.4byte	.LFE87-.LFB87
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x4ba
	.uleb128 0x2
	.4byte	.LASF56
	.byte	0x9d
	.byte	0x2b
	.4byte	0x43d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x2
	.4byte	.LASF52
	.byte	0x9d
	.byte	0x40
	.4byte	0xbe
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x5
	.4byte	.LASF54
	.byte	0x9f
	.byte	0x9
	.4byte	0x396
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.byte	0
	.uleb128 0x8
	.4byte	.LASF59
	.byte	0x92
	.byte	0x5
	.4byte	0x396
	.4byte	.LFB86
	.4byte	.LFE86-.LFB86
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x4e2
	.uleb128 0x2
	.4byte	.LASF52
	.byte	0x92
	.byte	0x2e
	.4byte	0xbe
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0x8
	.4byte	.LASF60
	.byte	0x79
	.byte	0x5
	.4byte	0x396
	.4byte	.LFB85
	.4byte	.LFE85-.LFB85
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x531
	.uleb128 0x2
	.4byte	.LASF56
	.byte	0x79
	.byte	0x28
	.4byte	0x43d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x2
	.4byte	.LASF52
	.byte	0x79
	.byte	0x3d
	.4byte	0xbe
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x11
	.ascii	"i\000"
	.byte	0x7b
	.4byte	0xad
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x5
	.4byte	.LASF61
	.byte	0x7c
	.byte	0x10
	.4byte	0x43d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x8
	.4byte	.LASF62
	.byte	0x6a
	.byte	0x5
	.4byte	0x396
	.4byte	.LFB84
	.4byte	.LFE84-.LFB84
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x559
	.uleb128 0x2
	.4byte	.LASF52
	.byte	0x6a
	.byte	0x20
	.4byte	0xad
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0x8
	.4byte	.LASF63
	.byte	0x4f
	.byte	0x5
	.4byte	0x396
	.4byte	.LFB83
	.4byte	.LFE83-.LFB83
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x5a8
	.uleb128 0x2
	.4byte	.LASF56
	.byte	0x4f
	.byte	0x22
	.4byte	0x43d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x2
	.4byte	.LASF52
	.byte	0x4f
	.byte	0x37
	.4byte	0xbe
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x11
	.ascii	"i\000"
	.byte	0x51
	.4byte	0xad
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x5
	.4byte	.LASF61
	.byte	0x52
	.byte	0x10
	.4byte	0x43d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x9
	.4byte	.LASF64
	.byte	0x48
	.4byte	0x396
	.4byte	.LFB82
	.4byte	.LFE82-.LFB82
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x5f9
	.uleb128 0x2
	.4byte	.LASF56
	.byte	0x48
	.byte	0x1d
	.4byte	0x43d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x2
	.4byte	.LASF65
	.byte	0x48
	.byte	0x2c
	.4byte	0xad
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x2
	.4byte	.LASF52
	.byte	0x48
	.byte	0x43
	.4byte	0xbe
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x5
	.4byte	.LASF66
	.byte	0x4a
	.byte	0xf
	.4byte	0x43d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0x12
	.4byte	.LASF67
	.byte	0x43
	.4byte	.LFB81
	.4byte	.LFE81-.LFB81
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x12
	.4byte	.LASF68
	.byte	0x3d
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
	.uleb128 0x2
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
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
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
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x6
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
	.uleb128 0x7
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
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
	.uleb128 0x9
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
	.sleb128 5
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
	.uleb128 0xd
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3e
	.uleb128 0x21
	.sleb128 7
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 14
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x12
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
	.uleb128 0x13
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
	.uleb128 0x14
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
	.uleb128 0x15
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x16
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x26
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1a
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
	.uleb128 0x7a
	.uleb128 0x19
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",%progbits
	.4byte	0x9c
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
	.4byte	.LFB96
	.4byte	.LFE96-.LFB96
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
	.byte	0x7
	.4byte	.LFB96
	.uleb128 .LFE96-.LFB96
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF64:
	.ascii	"NVMCTRL_Read\000"
.LASF67:
	.ascii	"NVMCTRL_CacheInvalidate\000"
.LASF40:
	.ascii	"NVMCTRL_MEMORY_REGION_DATA\000"
.LASF50:
	.ascii	"NVMCTRL_ErrorGet\000"
.LASF46:
	.ascii	"region\000"
.LASF34:
	.ascii	"NVMCTRL_SECCTRL\000"
.LASF10:
	.ascii	"size_t\000"
.LASF57:
	.ascii	"NVMCTRL_USER_ROW_RowErase\000"
.LASF72:
	.ascii	"memcpy\000"
.LASF36:
	.ascii	"NVMCTRL_SCFGAD\000"
.LASF61:
	.ascii	"paddress\000"
.LASF30:
	.ascii	"NVMCTRL_SULCK\000"
.LASF3:
	.ascii	"short int\000"
.LASF69:
	.ascii	"GNU C99 13.2.1 20231009 -mthumb -mcpu=cortex-m23 -m"
	.ascii	"float-abi=soft -march=armv8-m.base -g -std=c99 -ffu"
	.ascii	"nction-sections -fdata-sections\000"
.LASF25:
	.ascii	"NVMCTRL_INTFLAG\000"
.LASF37:
	.ascii	"nvmctrl_registers_t\000"
.LASF21:
	.ascii	"NVMCTRL_INTENCLR\000"
.LASF15:
	.ascii	"Reserved1\000"
.LASF18:
	.ascii	"Reserved2\000"
.LASF11:
	.ascii	"uint8_t\000"
.LASF22:
	.ascii	"Reserved4\000"
.LASF24:
	.ascii	"Reserved5\000"
.LASF26:
	.ascii	"Reserved6\000"
.LASF28:
	.ascii	"Reserved7\000"
.LASF35:
	.ascii	"NVMCTRL_SCFGB\000"
.LASF7:
	.ascii	"long long int\000"
.LASF8:
	.ascii	"long long unsigned int\000"
.LASF5:
	.ascii	"long int\000"
.LASF71:
	.ascii	"/home/sebastian/projects/ASM-60\000"
.LASF48:
	.ascii	"NVMCTRL_RegionLock\000"
.LASF65:
	.ascii	"length\000"
.LASF14:
	.ascii	"NVMCTRL_CTRLA\000"
.LASF2:
	.ascii	"unsigned char\000"
.LASF17:
	.ascii	"NVMCTRL_CTRLC\000"
.LASF23:
	.ascii	"NVMCTRL_INTENSET\000"
.LASF1:
	.ascii	"signed char\000"
.LASF52:
	.ascii	"address\000"
.LASF38:
	.ascii	"NVMCTRL_ERROR\000"
.LASF13:
	.ascii	"uint32_t\000"
.LASF0:
	.ascii	"unsigned int\000"
.LASF12:
	.ascii	"uint16_t\000"
.LASF58:
	.ascii	"NVMCTRL_USER_ROW_PageWrite\000"
.LASF29:
	.ascii	"NVMCTRL_ADDR\000"
.LASF60:
	.ascii	"NVMCTRL_PageBufferWrite\000"
.LASF4:
	.ascii	"short unsigned int\000"
.LASF54:
	.ascii	"status\000"
.LASF9:
	.ascii	"char\000"
.LASF49:
	.ascii	"_Bool\000"
.LASF55:
	.ascii	"NVMCTRL_BOCOR_ROW_PageWrite\000"
.LASF39:
	.ascii	"NVMCTRL_MEMORY_REGION_APPLICATION\000"
.LASF68:
	.ascii	"NVMCTRL_Initialize\000"
.LASF31:
	.ascii	"NVMCTRL_NSULCK\000"
.LASF45:
	.ascii	"NVMCTRL_SecureRegionLock\000"
.LASF56:
	.ascii	"data\000"
.LASF27:
	.ascii	"NVMCTRL_STATUS\000"
.LASF59:
	.ascii	"NVMCTRL_PageBufferCommit\000"
.LASF32:
	.ascii	"NVMCTRL_PARAM\000"
.LASF6:
	.ascii	"long unsigned int\000"
.LASF20:
	.ascii	"Reserved3\000"
.LASF73:
	.ascii	"NVMCTRL_IsBusy\000"
.LASF44:
	.ascii	"NVMCTRL_SecureRegionUnlock\000"
.LASF33:
	.ascii	"Reserved8\000"
.LASF47:
	.ascii	"NVMCTRL_RegionUnlock\000"
.LASF42:
	.ascii	"NVMCTRL_SECURE_MEMORY_REGION_BOOTLOADER\000"
.LASF70:
	.ascii	"driver/plib_nvmctrl.c\000"
.LASF62:
	.ascii	"NVMCTRL_RowErase\000"
.LASF66:
	.ascii	"pAddress\000"
.LASF19:
	.ascii	"NVMCTRL_EVCTRL\000"
.LASF51:
	.ascii	"NVMCTRL_BOCOR_ROW_RowErase\000"
.LASF63:
	.ascii	"NVMCTRL_PageWrite\000"
.LASF41:
	.ascii	"NVMCTRL_MEMORY_REGION\000"
.LASF43:
	.ascii	"NVMCTRL_SECURE_MEMORY_REGION\000"
.LASF16:
	.ascii	"NVMCTRL_CTRLB\000"
.LASF53:
	.ascii	"nvm_error\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
