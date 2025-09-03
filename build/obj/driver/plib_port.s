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
	.file	"plib_port.c"
@ GNU C99 (15:13.2.rel1-2) version 13.2.1 20231009 (arm-none-eabi)
@	compiled by GNU C version 13.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

@ GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
@ options passed: -mthumb -mcpu=cortex-m23 -mfloat-abi=soft -march=armv8-m.base -g -std=c99 -ffunction-sections -fdata-sections
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 1 "driver/plib_port.c"
	.section	.text.PORT_Initialize,"ax",%progbits
	.align	1
	.global	PORT_Initialize
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_Initialize, %function
PORT_Initialize:
.LFB88:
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
@ driver/plib_port.c:74:    PORT_REGS->GROUP[0].PORT_DIR = 0x3U;
	.loc 1 74 35
	movw	r3, #12288	@ _1,
	movt	r3, 16384	@ _1,
@ driver/plib_port.c:74:    PORT_REGS->GROUP[0].PORT_DIR = 0x3U;
	.loc 1 74 55
	movs	r2, #3	@ tmp118,
	str	r2, [r3]	@ tmp118, _1->GROUP[0].PORT_DIR
@ driver/plib_port.c:75:    PORT_REGS->GROUP[0].PORT_PINCFG[0] = 0x0U;
	.loc 1 75 35
	movw	r3, #12288	@ _2,
	movt	r3, 16384	@ _2,
@ driver/plib_port.c:75:    PORT_REGS->GROUP[0].PORT_PINCFG[0] = 0x0U;
	.loc 1 75 61
	movs	r2, #64	@ tmp119,
	movs	r1, #0	@ tmp120,
	strb	r1, [r3, r2]	@ tmp121, _2->GROUP[0].PORT_PINCFG[0]
@ driver/plib_port.c:76:    PORT_REGS->GROUP[0].PORT_PINCFG[1] = 0x0U;
	.loc 1 76 35
	movw	r3, #12288	@ _3,
	movt	r3, 16384	@ _3,
@ driver/plib_port.c:76:    PORT_REGS->GROUP[0].PORT_PINCFG[1] = 0x0U;
	.loc 1 76 61
	movs	r2, #65	@ tmp122,
	movs	r1, #0	@ tmp123,
	strb	r1, [r3, r2]	@ tmp124, _3->GROUP[0].PORT_PINCFG[1]
@ driver/plib_port.c:78:    PORT_REGS->GROUP[0].PORT_PMUX[0] = 0x0U;
	.loc 1 78 35
	movw	r3, #12288	@ _4,
	movt	r3, 16384	@ _4,
@ driver/plib_port.c:78:    PORT_REGS->GROUP[0].PORT_PMUX[0] = 0x0U;
	.loc 1 78 59
	movs	r2, #48	@ tmp125,
	movs	r1, #0	@ tmp126,
	strb	r1, [r3, r2]	@ tmp127, _4->GROUP[0].PORT_PMUX[0]
@ driver/plib_port.c:84: }
	.loc 1 84 1
	nop	
	mov	sp, r7	@,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE88:
	.size	PORT_Initialize, .-PORT_Initialize
	.section	.text.PORT_GroupRead,"ax",%progbits
	.align	1
	.global	PORT_GroupRead
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_GroupRead, %function
PORT_GroupRead:
.LFB89:
	.loc 1 104 1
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
	str	r0, [r7, #4]	@ group, group
@ driver/plib_port.c:105:     return (((port_group_registers_t*)group)->PORT_IN);
	.loc 1 105 14
	ldr	r3, [r7, #4]	@ group.0_1, group
@ driver/plib_port.c:105:     return (((port_group_registers_t*)group)->PORT_IN);
	.loc 1 105 45
	ldr	r3, [r3, #32]	@ _4, group.0_1->PORT_IN
@ driver/plib_port.c:106: }
	.loc 1 106 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE89:
	.size	PORT_GroupRead, .-PORT_GroupRead
	.section	.text.PORT_GroupWrite,"ax",%progbits
	.align	1
	.global	PORT_GroupWrite
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_GroupWrite, %function
PORT_GroupWrite:
.LFB90:
	.loc 1 136 1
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
	str	r0, [r7, #12]	@ group, group
	str	r1, [r7, #8]	@ mask, mask
	str	r2, [r7, #4]	@ value, value
@ driver/plib_port.c:138:     ((port_group_registers_t*)group)->PORT_OUT = (((port_group_registers_t*)group)->PORT_OUT & (~mask)) | (mask & value);
	.loc 1 138 52
	ldr	r3, [r7, #12]	@ group.1_1, group
@ driver/plib_port.c:138:     ((port_group_registers_t*)group)->PORT_OUT = (((port_group_registers_t*)group)->PORT_OUT & (~mask)) | (mask & value);
	.loc 1 138 83
	ldr	r3, [r3, #16]	@ _2, group.1_1->PORT_OUT
@ driver/plib_port.c:138:     ((port_group_registers_t*)group)->PORT_OUT = (((port_group_registers_t*)group)->PORT_OUT & (~mask)) | (mask & value);
	.loc 1 138 97
	ldr	r2, [r7, #8]	@ tmp121, mask
	mvns	r2, r2	@ _3, tmp121
@ driver/plib_port.c:138:     ((port_group_registers_t*)group)->PORT_OUT = (((port_group_registers_t*)group)->PORT_OUT & (~mask)) | (mask & value);
	.loc 1 138 94
	ands	r2, r3	@ _3, _2
	movs	r1, r2	@ _4, _3
@ driver/plib_port.c:138:     ((port_group_registers_t*)group)->PORT_OUT = (((port_group_registers_t*)group)->PORT_OUT & (~mask)) | (mask & value);
	.loc 1 138 113
	ldr	r3, [r7, #8]	@ tmp122, mask
	ldr	r2, [r7, #4]	@ tmp123, value
	ands	r2, r3	@ _5, tmp122
@ driver/plib_port.c:138:     ((port_group_registers_t*)group)->PORT_OUT = (((port_group_registers_t*)group)->PORT_OUT & (~mask)) | (mask & value);
	.loc 1 138 6
	ldr	r3, [r7, #12]	@ group.2_6, group
@ driver/plib_port.c:138:     ((port_group_registers_t*)group)->PORT_OUT = (((port_group_registers_t*)group)->PORT_OUT & (~mask)) | (mask & value);
	.loc 1 138 105
	orrs	r2, r1	@ _7, _4
@ driver/plib_port.c:138:     ((port_group_registers_t*)group)->PORT_OUT = (((port_group_registers_t*)group)->PORT_OUT & (~mask)) | (mask & value);
	.loc 1 138 48
	str	r2, [r3, #16]	@ _7, group.2_6->PORT_OUT
@ driver/plib_port.c:139: }
	.loc 1 139 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #16	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE90:
	.size	PORT_GroupWrite, .-PORT_GroupWrite
	.section	.text.PORT_GroupLatchRead,"ax",%progbits
	.align	1
	.global	PORT_GroupLatchRead
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_GroupLatchRead, %function
PORT_GroupLatchRead:
.LFB91:
	.loc 1 161 1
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
	str	r0, [r7, #4]	@ group, group
@ driver/plib_port.c:162:     return (((port_group_registers_t*)group)->PORT_OUT);
	.loc 1 162 14
	ldr	r3, [r7, #4]	@ group.3_1, group
@ driver/plib_port.c:162:     return (((port_group_registers_t*)group)->PORT_OUT);
	.loc 1 162 45
	ldr	r3, [r3, #16]	@ _4, group.3_1->PORT_OUT
@ driver/plib_port.c:163: }
	.loc 1 163 1
	movs	r0, r3	@, <retval>
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE91:
	.size	PORT_GroupLatchRead, .-PORT_GroupLatchRead
	.section	.text.PORT_GroupSet,"ax",%progbits
	.align	1
	.global	PORT_GroupSet
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_GroupSet, %function
PORT_GroupSet:
.LFB92:
	.loc 1 184 1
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
	str	r0, [r7, #4]	@ group, group
	str	r1, [r7]	@ mask, mask
@ driver/plib_port.c:185:     ((port_group_registers_t*)group)->PORT_OUTSET = mask;
	.loc 1 185 6
	ldr	r3, [r7, #4]	@ group.4_1, group
@ driver/plib_port.c:185:     ((port_group_registers_t*)group)->PORT_OUTSET = mask;
	.loc 1 185 51
	ldr	r2, [r7]	@ tmp115, mask
	str	r2, [r3, #24]	@ tmp115, group.4_1->PORT_OUTSET
@ driver/plib_port.c:186: }
	.loc 1 186 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE92:
	.size	PORT_GroupSet, .-PORT_GroupSet
	.section	.text.PORT_GroupClear,"ax",%progbits
	.align	1
	.global	PORT_GroupClear
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_GroupClear, %function
PORT_GroupClear:
.LFB93:
	.loc 1 207 1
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
	str	r0, [r7, #4]	@ group, group
	str	r1, [r7]	@ mask, mask
@ driver/plib_port.c:208:     ((port_group_registers_t*)group)->PORT_OUTCLR = mask;
	.loc 1 208 6
	ldr	r3, [r7, #4]	@ group.5_1, group
@ driver/plib_port.c:208:     ((port_group_registers_t*)group)->PORT_OUTCLR = mask;
	.loc 1 208 51
	ldr	r2, [r7]	@ tmp115, mask
	str	r2, [r3, #20]	@ tmp115, group.5_1->PORT_OUTCLR
@ driver/plib_port.c:209: }
	.loc 1 209 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE93:
	.size	PORT_GroupClear, .-PORT_GroupClear
	.section	.text.PORT_GroupToggle,"ax",%progbits
	.align	1
	.global	PORT_GroupToggle
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_GroupToggle, %function
PORT_GroupToggle:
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
	str	r0, [r7, #4]	@ group, group
	str	r1, [r7]	@ mask, mask
@ driver/plib_port.c:230:     ((port_group_registers_t*)group)->PORT_OUTTGL = mask;
	.loc 1 230 6
	ldr	r3, [r7, #4]	@ group.6_1, group
@ driver/plib_port.c:230:     ((port_group_registers_t*)group)->PORT_OUTTGL = mask;
	.loc 1 230 51
	ldr	r2, [r7]	@ tmp115, mask
	str	r2, [r3, #28]	@ tmp115, group.6_1->PORT_OUTTGL
@ driver/plib_port.c:231: }
	.loc 1 231 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE94:
	.size	PORT_GroupToggle, .-PORT_GroupToggle
	.section	.text.PORT_GroupInputEnable,"ax",%progbits
	.align	1
	.global	PORT_GroupInputEnable
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_GroupInputEnable, %function
PORT_GroupInputEnable:
.LFB95:
	.loc 1 250 1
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
	str	r0, [r7, #4]	@ group, group
	str	r1, [r7]	@ mask, mask
@ driver/plib_port.c:251:     ((port_group_registers_t*)group)->PORT_DIRCLR = mask;
	.loc 1 251 6
	ldr	r3, [r7, #4]	@ group.7_1, group
@ driver/plib_port.c:251:     ((port_group_registers_t*)group)->PORT_DIRCLR = mask;
	.loc 1 251 51
	ldr	r2, [r7]	@ tmp121, mask
	str	r2, [r3, #4]	@ tmp121, group.7_1->PORT_DIRCLR
.LBB2:
@ driver/plib_port.c:253:     for(uint32_t i = 0U; i < 32U; i++)
	.loc 1 253 18
	movs	r3, #0	@ tmp122,
	str	r3, [r7, #12]	@ tmp122, i
@ driver/plib_port.c:253:     for(uint32_t i = 0U; i < 32U; i++)
	.loc 1 253 5
	b	.L11		@
.L13:
@ driver/plib_port.c:255:         if((mask & ((uint32_t)1U << i)) != 0U)
	.loc 1 255 41
	ldr	r2, [r7]	@ tmp123, mask
	ldr	r3, [r7, #12]	@ tmp124, i
	lsrs	r2, r2, r3	@ tmp123, tmp123, tmp124
	movs	r3, r2	@ _2, tmp123
	movs	r2, #1	@ tmp125,
	ands	r3, r2	@ _3, tmp125
@ driver/plib_port.c:255:         if((mask & ((uint32_t)1U << i)) != 0U)
	.loc 1 255 11
	cbz	r3, .L12	@ _3,
@ driver/plib_port.c:257:             ((port_group_registers_t*)group)->PORT_PINCFG[i] |= PORT_PINCFG_INEN_Msk;
	.loc 1 257 45
	ldr	r2, [r7, #4]	@ group.8_4, group
@ driver/plib_port.c:257:             ((port_group_registers_t*)group)->PORT_PINCFG[i] |= PORT_PINCFG_INEN_Msk;
	.loc 1 257 58
	movs	r1, #64	@ tmp126,
	ldr	r3, [r7, #12]	@ tmp128, i
	adds	r3, r2, r3	@ tmp127, group.8_4, tmp128
	adds	r3, r3, r1	@ tmp129, tmp127, tmp126
	ldrb	r3, [r3]	@ tmp130, *group.8_4
	uxtb	r3, r3	@ _5, tmp130
@ driver/plib_port.c:257:             ((port_group_registers_t*)group)->PORT_PINCFG[i] |= PORT_PINCFG_INEN_Msk;
	.loc 1 257 45
	ldr	r2, [r7, #4]	@ group.9_6, group
@ driver/plib_port.c:257:             ((port_group_registers_t*)group)->PORT_PINCFG[i] |= PORT_PINCFG_INEN_Msk;
	.loc 1 257 62
	movs	r1, #2	@ tmp132,
	orrs	r3, r1	@ tmp131, tmp132
	uxtb	r0, r3	@ _7, tmp131
	movs	r1, #64	@ tmp133,
	ldr	r3, [r7, #12]	@ tmp135, i
	adds	r3, r2, r3	@ tmp134, group.9_6, tmp135
	adds	r3, r3, r1	@ tmp136, tmp134, tmp133
	adds	r2, r0, #0	@ tmp137, _7
	strb	r2, [r3]	@ tmp137, group.9_6->PORT_PINCFG[i_8]
.L12:
@ driver/plib_port.c:253:     for(uint32_t i = 0U; i < 32U; i++)
	.loc 1 253 36 discriminator 2
	ldr	r3, [r7, #12]	@ tmp139, i
	adds	r3, r3, #1	@ tmp138,
	str	r3, [r7, #12]	@ tmp138, i
.L11:
@ driver/plib_port.c:253:     for(uint32_t i = 0U; i < 32U; i++)
	.loc 1 253 28 discriminator 1
	ldr	r3, [r7, #12]	@ tmp140, i
	cmp	r3, #31	@ tmp140,
	bls	.L13		@,
.LBE2:
@ driver/plib_port.c:260: }
	.loc 1 260 1
	nop	
	nop	
	mov	sp, r7	@,
	add	sp, sp, #16	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE95:
	.size	PORT_GroupInputEnable, .-PORT_GroupInputEnable
	.section	.text.PORT_GroupOutputEnable,"ax",%progbits
	.align	1
	.global	PORT_GroupOutputEnable
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_GroupOutputEnable, %function
PORT_GroupOutputEnable:
.LFB96:
	.loc 1 279 1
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
	str	r0, [r7, #4]	@ group, group
	str	r1, [r7]	@ mask, mask
@ driver/plib_port.c:280:    ((port_group_registers_t*)group)->PORT_DIRSET = mask;
	.loc 1 280 5
	ldr	r3, [r7, #4]	@ group.10_1, group
@ driver/plib_port.c:280:    ((port_group_registers_t*)group)->PORT_DIRSET = mask;
	.loc 1 280 50
	ldr	r2, [r7]	@ tmp115, mask
	str	r2, [r3, #8]	@ tmp115, group.10_1->PORT_DIRSET
@ driver/plib_port.c:281: }
	.loc 1 281 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #8	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE96:
	.size	PORT_GroupOutputEnable, .-PORT_GroupOutputEnable
	.section	.text.PORT_PinPeripheralFunctionConfig,"ax",%progbits
	.align	1
	.global	PORT_PinPeripheralFunctionConfig
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_PinPeripheralFunctionConfig, %function
PORT_PinPeripheralFunctionConfig:
.LFB97:
	.loc 1 297 1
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
	movs	r2, r0	@ tmp132, pin
	adds	r3, r7, #6	@ tmp133,,
	strh	r2, [r3]	@ tmp134, pin
	adds	r3, r7, #5	@ tmp136,,
	adds	r2, r1, #0	@ tmp137, tmp135
	strb	r2, [r3]	@ tmp137, function
@ driver/plib_port.c:298:     uint32_t periph_func = (uint32_t) function;
	.loc 1 298 14
	adds	r3, r7, #5	@ tmp138,,
	ldrb	r3, [r3]	@ tmp139, function
	str	r3, [r7, #16]	@ tmp139, periph_func
@ driver/plib_port.c:299:     PORT_GROUP group = GET_PORT_GROUP(pin);
	.loc 1 299 91
	adds	r3, r7, #6	@ tmp140,,
	ldrh	r3, [r3]	@ tmp141, pin
	lsrs	r3, r3, #5	@ tmp142, tmp141,
	uxth	r3, r3	@ _1, tmp142
@ driver/plib_port.c:299:     PORT_GROUP group = GET_PORT_GROUP(pin);
	.loc 1 299 25
	movw	ip, #96	@ tmp182,
	movt	ip, 128	@ tmp182,
	add	r3, r3, ip	@ _3, tmp182
@ driver/plib_port.c:299:     PORT_GROUP group = GET_PORT_GROUP(pin);
	.loc 1 299 16
	lsls	r3, r3, #7	@ tmp143, _3,
	str	r3, [r7, #12]	@ tmp143, group
@ driver/plib_port.c:300:     uint32_t pin_num = ((uint32_t)pin) & 0x1FU;
	.loc 1 300 40
	adds	r3, r7, #6	@ tmp144,,
	ldrh	r3, [r3]	@ _4, pin
@ driver/plib_port.c:300:     uint32_t pin_num = ((uint32_t)pin) & 0x1FU;
	.loc 1 300 14
	movs	r2, #31	@ tmp146,
	ands	r3, r2	@ tmp145, tmp146
	str	r3, [r7, #8]	@ tmp145, pin_num
@ driver/plib_port.c:301:     uint32_t pinmux_val = (uint32_t)((port_group_registers_t*)group)->PORT_PMUX[(pin_num >> 1)];
	.loc 1 301 38
	ldr	r2, [r7, #12]	@ group.11_5, group
@ driver/plib_port.c:301:     uint32_t pinmux_val = (uint32_t)((port_group_registers_t*)group)->PORT_PMUX[(pin_num >> 1)];
	.loc 1 301 90
	ldr	r3, [r7, #8]	@ tmp147, pin_num
	lsrs	r3, r3, #1	@ _6, tmp147,
@ driver/plib_port.c:301:     uint32_t pinmux_val = (uint32_t)((port_group_registers_t*)group)->PORT_PMUX[(pin_num >> 1)];
	.loc 1 301 80
	movs	r1, #48	@ tmp148,
	adds	r3, r2, r3	@ tmp149, group.11_5, _6
	adds	r3, r3, r1	@ tmp150, tmp149, tmp148
	ldrb	r3, [r3]	@ tmp151, *group.11_5
	uxtb	r3, r3	@ _7, tmp151
@ driver/plib_port.c:301:     uint32_t pinmux_val = (uint32_t)((port_group_registers_t*)group)->PORT_PMUX[(pin_num >> 1)];
	.loc 1 301 14
	str	r3, [r7, #20]	@ _7, pinmux_val
@ driver/plib_port.c:304:     if (0U != (pin_num & 0x01U))
	.loc 1 304 24
	ldr	r3, [r7, #8]	@ tmp152, pin_num
	movs	r2, #1	@ tmp153,
	ands	r3, r2	@ _8, tmp153
@ driver/plib_port.c:304:     if (0U != (pin_num & 0x01U))
	.loc 1 304 8
	cbz	r3, .L16	@ _8,
@ driver/plib_port.c:306:         pinmux_val = (pinmux_val & ~0xF0U) | (periph_func << 4);
	.loc 1 306 34
	ldr	r3, [r7, #20]	@ tmp154, pinmux_val
	movs	r2, #240	@ tmp155,
	bics	r3, r2	@ tmp154, tmp155
	movs	r2, r3	@ _9, tmp154
@ driver/plib_port.c:306:         pinmux_val = (pinmux_val & ~0xF0U) | (periph_func << 4);
	.loc 1 306 59
	ldr	r3, [r7, #16]	@ tmp156, periph_func
	lsls	r3, r3, #4	@ _10, tmp156,
@ driver/plib_port.c:306:         pinmux_val = (pinmux_val & ~0xF0U) | (periph_func << 4);
	.loc 1 306 20
	orrs	r3, r2	@ tmp157, _9
	str	r3, [r7, #20]	@ tmp157, pinmux_val
	b	.L17		@
.L16:
@ driver/plib_port.c:310:         pinmux_val = (pinmux_val & ~0x0FU) | periph_func;
	.loc 1 310 34
	ldr	r3, [r7, #20]	@ tmp158, pinmux_val
	movs	r2, #15	@ tmp159,
	bics	r3, r2	@ _11, tmp159
@ driver/plib_port.c:310:         pinmux_val = (pinmux_val & ~0x0FU) | periph_func;
	.loc 1 310 20
	ldr	r2, [r7, #16]	@ tmp161, periph_func
	orrs	r3, r2	@ tmp160, tmp161
	str	r3, [r7, #20]	@ tmp160, pinmux_val
.L17:
@ driver/plib_port.c:312:     ((port_group_registers_t*)group)->PORT_PMUX[(pin_num >> 1)] = (uint8_t)pinmux_val;
	.loc 1 312 6
	ldr	r2, [r7, #12]	@ group.12_12, group
@ driver/plib_port.c:312:     ((port_group_registers_t*)group)->PORT_PMUX[(pin_num >> 1)] = (uint8_t)pinmux_val;
	.loc 1 312 58
	ldr	r3, [r7, #8]	@ tmp162, pin_num
	lsrs	r3, r3, #1	@ _13, tmp162,
@ driver/plib_port.c:312:     ((port_group_registers_t*)group)->PORT_PMUX[(pin_num >> 1)] = (uint8_t)pinmux_val;
	.loc 1 312 67
	ldr	r1, [r7, #20]	@ tmp164, pinmux_val
	uxtb	r0, r1	@ _14, tmp163
@ driver/plib_port.c:312:     ((port_group_registers_t*)group)->PORT_PMUX[(pin_num >> 1)] = (uint8_t)pinmux_val;
	.loc 1 312 65
	movs	r1, #48	@ tmp165,
	adds	r3, r2, r3	@ tmp166, group.12_12, _13
	adds	r3, r3, r1	@ tmp167, tmp166, tmp165
	adds	r2, r0, #0	@ tmp168, _14
	strb	r2, [r3]	@ tmp168, group.12_12->PORT_PMUX[_13]
@ driver/plib_port.c:315:     ((port_group_registers_t*)group)->PORT_PINCFG[pin_num] |= (uint8_t)PORT_PINCFG_PMUXEN_Msk;
	.loc 1 315 37
	ldr	r2, [r7, #12]	@ group.13_15, group
@ driver/plib_port.c:315:     ((port_group_registers_t*)group)->PORT_PINCFG[pin_num] |= (uint8_t)PORT_PINCFG_PMUXEN_Msk;
	.loc 1 315 50
	movs	r1, #64	@ tmp169,
	ldr	r3, [r7, #8]	@ tmp171, pin_num
	adds	r3, r2, r3	@ tmp170, group.13_15, tmp171
	adds	r3, r3, r1	@ tmp172, tmp170, tmp169
	ldrb	r3, [r3]	@ tmp173, *group.13_15
	uxtb	r3, r3	@ _16, tmp173
@ driver/plib_port.c:315:     ((port_group_registers_t*)group)->PORT_PINCFG[pin_num] |= (uint8_t)PORT_PINCFG_PMUXEN_Msk;
	.loc 1 315 37
	ldr	r2, [r7, #12]	@ group.14_17, group
@ driver/plib_port.c:315:     ((port_group_registers_t*)group)->PORT_PINCFG[pin_num] |= (uint8_t)PORT_PINCFG_PMUXEN_Msk;
	.loc 1 315 60
	movs	r1, #1	@ tmp175,
	orrs	r3, r1	@ tmp174, tmp175
	uxtb	r0, r3	@ _18, tmp174
	movs	r1, #64	@ tmp176,
	ldr	r3, [r7, #8]	@ tmp178, pin_num
	adds	r3, r2, r3	@ tmp177, group.14_17, tmp178
	adds	r3, r3, r1	@ tmp179, tmp177, tmp176
	adds	r2, r0, #0	@ tmp180, _18
	strb	r2, [r3]	@ tmp180, group.14_17->PORT_PINCFG[pin_num_24]
@ driver/plib_port.c:316: }
	.loc 1 316 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #24	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE97:
	.size	PORT_PinPeripheralFunctionConfig, .-PORT_PinPeripheralFunctionConfig
	.section	.text.PORT_PinGPIOConfig,"ax",%progbits
	.align	1
	.global	PORT_PinGPIOConfig
	.syntax unified
	.code	16
	.thumb_func
	.type	PORT_PinGPIOConfig, %function
PORT_PinGPIOConfig:
.LFB98:
	.loc 1 332 1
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
	movs	r2, r0	@ tmp122, pin
	adds	r3, r7, #6	@ tmp123,,
	strh	r2, [r3]	@ tmp124, pin
@ driver/plib_port.c:333:     PORT_GROUP group = GET_PORT_GROUP(pin);
	.loc 1 333 91
	adds	r3, r7, #6	@ tmp125,,
	ldrh	r3, [r3]	@ tmp126, pin
	lsrs	r3, r3, #5	@ tmp127, tmp126,
	uxth	r3, r3	@ _1, tmp127
@ driver/plib_port.c:333:     PORT_GROUP group = GET_PORT_GROUP(pin);
	.loc 1 333 25
	movw	ip, #96	@ tmp145,
	movt	ip, 128	@ tmp145,
	add	r3, r3, ip	@ _3, tmp145
@ driver/plib_port.c:333:     PORT_GROUP group = GET_PORT_GROUP(pin);
	.loc 1 333 16
	lsls	r3, r3, #7	@ tmp128, _3,
	str	r3, [r7, #12]	@ tmp128, group
@ driver/plib_port.c:334:     uint32_t pin_num = ((uint32_t)pin) & 0x1FU;
	.loc 1 334 40
	adds	r3, r7, #6	@ tmp129,,
	ldrh	r3, [r3]	@ _4, pin
@ driver/plib_port.c:334:     uint32_t pin_num = ((uint32_t)pin) & 0x1FU;
	.loc 1 334 14
	movs	r2, #31	@ tmp131,
	ands	r3, r2	@ tmp130, tmp131
	str	r3, [r7, #8]	@ tmp130, pin_num
@ driver/plib_port.c:337:     ((port_group_registers_t*)group)->PORT_PINCFG[pin_num] &= ((uint8_t)(~PORT_PINCFG_PMUXEN_Msk));
	.loc 1 337 37
	ldr	r2, [r7, #12]	@ group.15_5, group
@ driver/plib_port.c:337:     ((port_group_registers_t*)group)->PORT_PINCFG[pin_num] &= ((uint8_t)(~PORT_PINCFG_PMUXEN_Msk));
	.loc 1 337 50
	movs	r1, #64	@ tmp132,
	ldr	r3, [r7, #8]	@ tmp134, pin_num
	adds	r3, r2, r3	@ tmp133, group.15_5, tmp134
	adds	r3, r3, r1	@ tmp135, tmp133, tmp132
	ldrb	r3, [r3]	@ tmp136, *group.15_5
	uxtb	r3, r3	@ _6, tmp136
@ driver/plib_port.c:337:     ((port_group_registers_t*)group)->PORT_PINCFG[pin_num] &= ((uint8_t)(~PORT_PINCFG_PMUXEN_Msk));
	.loc 1 337 37
	ldr	r2, [r7, #12]	@ group.16_7, group
@ driver/plib_port.c:337:     ((port_group_registers_t*)group)->PORT_PINCFG[pin_num] &= ((uint8_t)(~PORT_PINCFG_PMUXEN_Msk));
	.loc 1 337 60
	movs	r1, #1	@ tmp138,
	bics	r3, r1	@ tmp137, tmp138
	uxtb	r0, r3	@ _8, tmp137
	movs	r1, #64	@ tmp139,
	ldr	r3, [r7, #8]	@ tmp141, pin_num
	adds	r3, r2, r3	@ tmp140, group.16_7, tmp141
	adds	r3, r3, r1	@ tmp142, tmp140, tmp139
	adds	r2, r0, #0	@ tmp143, _8
	strb	r2, [r3]	@ tmp143, group.16_7->PORT_PINCFG[pin_num_11]
@ driver/plib_port.c:338: }
	.loc 1 338 1
	nop	
	mov	sp, r7	@,
	add	sp, sp, #16	@,,
	@ sp needed	@
	pop	{r7, pc}
	.cfi_endproc
.LFE98:
	.size	PORT_PinGPIOConfig, .-PORT_PinGPIOConfig
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/arm-none-eabi/13.2.1/include/stdint.h"
	.file 3 "driver/component/port.h"
	.file 4 "driver/plib_port.h"
	.section	.debug_info,"",%progbits
.Ldebug_info0:
	.4byte	0x59b
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x12
	.4byte	.LASF95
	.byte	0xc
	.4byte	.LASF96
	.4byte	.LASF97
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
	.4byte	.LASF6
	.byte	0x2
	.byte	0x2e
	.byte	0x17
	.4byte	0x58
	.uleb128 0x6
	.4byte	0x42
	.uleb128 0xb
	.4byte	0x4e
	.uleb128 0x4
	.byte	0x1
	.byte	0x8
	.4byte	.LASF4
	.uleb128 0x4
	.byte	0x2
	.byte	0x7
	.4byte	.LASF5
	.uleb128 0x8
	.4byte	.LASF7
	.byte	0x2
	.byte	0x34
	.byte	0x1b
	.4byte	0x7c
	.uleb128 0x6
	.4byte	0x66
	.uleb128 0xb
	.4byte	0x72
	.uleb128 0x4
	.byte	0x4
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x4
	.byte	0x8
	.byte	0x7
	.4byte	.LASF9
	.uleb128 0x13
	.byte	0x4
	.byte	0x5
	.ascii	"int\000"
	.uleb128 0x4
	.byte	0x4
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0x14
	.byte	0x80
	.byte	0x3
	.2byte	0x151
	.byte	0x9
	.4byte	0x166
	.uleb128 0x2
	.4byte	.LASF11
	.2byte	0x153
	.byte	0x15
	.4byte	0x72
	.byte	0
	.uleb128 0x2
	.4byte	.LASF12
	.2byte	0x154
	.byte	0x15
	.4byte	0x72
	.byte	0x4
	.uleb128 0x2
	.4byte	.LASF13
	.2byte	0x155
	.byte	0x15
	.4byte	0x72
	.byte	0x8
	.uleb128 0x2
	.4byte	.LASF14
	.2byte	0x156
	.byte	0x15
	.4byte	0x72
	.byte	0xc
	.uleb128 0x2
	.4byte	.LASF15
	.2byte	0x157
	.byte	0x15
	.4byte	0x72
	.byte	0x10
	.uleb128 0x2
	.4byte	.LASF16
	.2byte	0x158
	.byte	0x15
	.4byte	0x72
	.byte	0x14
	.uleb128 0x2
	.4byte	.LASF17
	.2byte	0x159
	.byte	0x15
	.4byte	0x72
	.byte	0x18
	.uleb128 0x2
	.4byte	.LASF18
	.2byte	0x15a
	.byte	0x15
	.4byte	0x72
	.byte	0x1c
	.uleb128 0x2
	.4byte	.LASF19
	.2byte	0x15b
	.byte	0x1b
	.4byte	0x77
	.byte	0x20
	.uleb128 0x2
	.4byte	.LASF20
	.2byte	0x15c
	.byte	0x15
	.4byte	0x72
	.byte	0x24
	.uleb128 0x2
	.4byte	.LASF21
	.2byte	0x15d
	.byte	0x15
	.4byte	0x72
	.byte	0x28
	.uleb128 0x2
	.4byte	.LASF22
	.2byte	0x15e
	.byte	0x15
	.4byte	0x72
	.byte	0x2c
	.uleb128 0x2
	.4byte	.LASF23
	.2byte	0x15f
	.byte	0x14
	.4byte	0x176
	.byte	0x30
	.uleb128 0x2
	.4byte	.LASF24
	.2byte	0x160
	.byte	0x14
	.4byte	0x18b
	.byte	0x40
	.uleb128 0x2
	.4byte	.LASF25
	.2byte	0x161
	.byte	0x1a
	.4byte	0x1a5
	.byte	0x60
	.byte	0
	.uleb128 0x9
	.4byte	0x4e
	.4byte	0x176
	.uleb128 0xa
	.4byte	0x91
	.byte	0xf
	.byte	0
	.uleb128 0x6
	.4byte	0x166
	.uleb128 0x9
	.4byte	0x4e
	.4byte	0x18b
	.uleb128 0xa
	.4byte	0x91
	.byte	0x1f
	.byte	0
	.uleb128 0x6
	.4byte	0x17b
	.uleb128 0x9
	.4byte	0x53
	.4byte	0x1a0
	.uleb128 0xa
	.4byte	0x91
	.byte	0x1f
	.byte	0
	.uleb128 0xb
	.4byte	0x190
	.uleb128 0x6
	.4byte	0x1a0
	.uleb128 0xc
	.4byte	.LASF26
	.byte	0x3
	.2byte	0x162
	.4byte	0x98
	.uleb128 0x15
	.2byte	0x180
	.byte	0x3
	.2byte	0x167
	.byte	0x9
	.4byte	0x1cf
	.uleb128 0x2
	.4byte	.LASF27
	.2byte	0x169
	.byte	0x20
	.4byte	0x1cf
	.byte	0
	.byte	0
	.uleb128 0x9
	.4byte	0x1aa
	.4byte	0x1df
	.uleb128 0xa
	.4byte	0x91
	.byte	0x2
	.byte	0
	.uleb128 0xc
	.4byte	.LASF28
	.byte	0x3
	.2byte	0x16a
	.4byte	0x1b6
	.uleb128 0x4
	.byte	0x1
	.byte	0x8
	.4byte	.LASF29
	.uleb128 0x8
	.4byte	.LASF30
	.byte	0x4
	.byte	0x76
	.byte	0x12
	.4byte	0x66
	.uleb128 0xf
	.byte	0x1
	.4byte	0x58
	.byte	0x7a
	.4byte	0x246
	.uleb128 0x1
	.4byte	.LASF31
	.byte	0
	.uleb128 0x1
	.4byte	.LASF32
	.byte	0x1
	.uleb128 0x1
	.4byte	.LASF33
	.byte	0x2
	.uleb128 0x1
	.4byte	.LASF34
	.byte	0x3
	.uleb128 0x1
	.4byte	.LASF35
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF36
	.byte	0x6
	.uleb128 0x1
	.4byte	.LASF37
	.byte	0x7
	.uleb128 0x1
	.4byte	.LASF38
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF39
	.byte	0x9
	.uleb128 0x1
	.4byte	.LASF40
	.byte	0xa
	.byte	0
	.uleb128 0x8
	.4byte	.LASF41
	.byte	0x4
	.byte	0x86
	.byte	0x2
	.4byte	0x1fe
	.uleb128 0xf
	.byte	0x2
	.4byte	0x5f
	.byte	0x9c
	.4byte	0x331
	.uleb128 0x1
	.4byte	.LASF42
	.byte	0
	.uleb128 0x1
	.4byte	.LASF43
	.byte	0x1
	.uleb128 0x1
	.4byte	.LASF44
	.byte	0x2
	.uleb128 0x1
	.4byte	.LASF45
	.byte	0x3
	.uleb128 0x1
	.4byte	.LASF46
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF47
	.byte	0x5
	.uleb128 0x1
	.4byte	.LASF48
	.byte	0x6
	.uleb128 0x1
	.4byte	.LASF49
	.byte	0x7
	.uleb128 0x1
	.4byte	.LASF50
	.byte	0x8
	.uleb128 0x1
	.4byte	.LASF51
	.byte	0x9
	.uleb128 0x1
	.4byte	.LASF52
	.byte	0xa
	.uleb128 0x1
	.4byte	.LASF53
	.byte	0xb
	.uleb128 0x1
	.4byte	.LASF54
	.byte	0xc
	.uleb128 0x1
	.4byte	.LASF55
	.byte	0xd
	.uleb128 0x1
	.4byte	.LASF56
	.byte	0xe
	.uleb128 0x1
	.4byte	.LASF57
	.byte	0xf
	.uleb128 0x1
	.4byte	.LASF58
	.byte	0x10
	.uleb128 0x1
	.4byte	.LASF59
	.byte	0x11
	.uleb128 0x1
	.4byte	.LASF60
	.byte	0x12
	.uleb128 0x1
	.4byte	.LASF61
	.byte	0x13
	.uleb128 0x1
	.4byte	.LASF62
	.byte	0x14
	.uleb128 0x1
	.4byte	.LASF63
	.byte	0x15
	.uleb128 0x1
	.4byte	.LASF64
	.byte	0x16
	.uleb128 0x1
	.4byte	.LASF65
	.byte	0x17
	.uleb128 0x1
	.4byte	.LASF66
	.byte	0x18
	.uleb128 0x1
	.4byte	.LASF67
	.byte	0x19
	.uleb128 0x1
	.4byte	.LASF68
	.byte	0x1e
	.uleb128 0x1
	.4byte	.LASF69
	.byte	0x1f
	.uleb128 0x1
	.4byte	.LASF70
	.byte	0x22
	.uleb128 0x1
	.4byte	.LASF71
	.byte	0x23
	.uleb128 0x1
	.4byte	.LASF72
	.byte	0x28
	.uleb128 0x1
	.4byte	.LASF73
	.byte	0x29
	.uleb128 0x1
	.4byte	.LASF74
	.byte	0x36
	.uleb128 0x1
	.4byte	.LASF75
	.byte	0x37
	.uleb128 0x16
	.4byte	.LASF76
	.2byte	0xffff
	.byte	0
	.uleb128 0xc
	.4byte	.LASF77
	.byte	0x4
	.2byte	0x108
	.4byte	0x252
	.uleb128 0xd
	.4byte	.LASF80
	.2byte	0x14b
	.4byte	.LFB98
	.4byte	.LFE98-.LFB98
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x380
	.uleb128 0x10
	.ascii	"pin\000"
	.2byte	0x14b
	.byte	0x22
	.4byte	0x331
	.uleb128 0x2
	.byte	0x91
	.sleb128 -18
	.uleb128 0x5
	.4byte	.LASF78
	.2byte	0x14d
	.byte	0x10
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x5
	.4byte	.LASF79
	.2byte	0x14e
	.byte	0xe
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0xd
	.4byte	.LASF81
	.2byte	0x128
	.4byte	.LFB97
	.4byte	.LFE97-.LFB97
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x3f0
	.uleb128 0x10
	.ascii	"pin\000"
	.2byte	0x128
	.byte	0x30
	.4byte	0x331
	.uleb128 0x2
	.byte	0x91
	.sleb128 -26
	.uleb128 0xe
	.4byte	.LASF82
	.2byte	0x128
	.byte	0x49
	.4byte	0x246
	.uleb128 0x2
	.byte	0x91
	.sleb128 -27
	.uleb128 0x5
	.4byte	.LASF83
	.2byte	0x12a
	.byte	0xe
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.uleb128 0x5
	.4byte	.LASF78
	.2byte	0x12b
	.byte	0x10
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x5
	.4byte	.LASF79
	.2byte	0x12c
	.byte	0xe
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x5
	.4byte	.LASF84
	.2byte	0x12d
	.byte	0xe
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0xd
	.4byte	.LASF85
	.2byte	0x116
	.4byte	.LFB96
	.4byte	.LFE96-.LFB96
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x424
	.uleb128 0xe
	.4byte	.LASF78
	.2byte	0x116
	.byte	0x28
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0xe
	.4byte	.LASF86
	.2byte	0x116
	.byte	0x38
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x7
	.4byte	.LASF87
	.byte	0xf9
	.4byte	.LFB95
	.4byte	.LFE95-.LFB95
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x46c
	.uleb128 0x3
	.4byte	.LASF78
	.byte	0xf9
	.byte	0x27
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x3
	.4byte	.LASF86
	.byte	0xf9
	.byte	0x37
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x17
	.4byte	.LBB2
	.4byte	.LBE2-.LBB2
	.uleb128 0x18
	.ascii	"i\000"
	.byte	0x1
	.byte	0xfd
	.byte	0x12
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.byte	0
	.uleb128 0x7
	.4byte	.LASF88
	.byte	0xe4
	.4byte	.LFB94
	.4byte	.LFE94-.LFB94
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x49d
	.uleb128 0x3
	.4byte	.LASF78
	.byte	0xe4
	.byte	0x22
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x3
	.4byte	.LASF86
	.byte	0xe4
	.byte	0x32
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x7
	.4byte	.LASF89
	.byte	0xce
	.4byte	.LFB93
	.4byte	.LFE93-.LFB93
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x4ce
	.uleb128 0x3
	.4byte	.LASF78
	.byte	0xce
	.byte	0x21
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x3
	.4byte	.LASF86
	.byte	0xce
	.byte	0x31
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x7
	.4byte	.LASF90
	.byte	0xb7
	.4byte	.LFB92
	.4byte	.LFE92-.LFB92
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x4ff
	.uleb128 0x3
	.4byte	.LASF78
	.byte	0xb7
	.byte	0x1f
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x3
	.4byte	.LASF86
	.byte	0xb7
	.byte	0x2f
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.byte	0
	.uleb128 0x11
	.4byte	.LASF93
	.byte	0xa0
	.4byte	0x66
	.4byte	.LFB91
	.4byte	.LFE91-.LFB91
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x526
	.uleb128 0x3
	.4byte	.LASF78
	.byte	0xa0
	.byte	0x29
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0x7
	.4byte	.LASF91
	.byte	0x87
	.4byte	.LFB90
	.4byte	.LFE90-.LFB90
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x565
	.uleb128 0x3
	.4byte	.LASF78
	.byte	0x87
	.byte	0x21
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.uleb128 0x3
	.4byte	.LASF86
	.byte	0x87
	.byte	0x31
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -16
	.uleb128 0x3
	.4byte	.LASF92
	.byte	0x87
	.byte	0x40
	.4byte	0x66
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.byte	0
	.uleb128 0x11
	.4byte	.LASF94
	.byte	0x67
	.4byte	0x66
	.4byte	.LFB89
	.4byte	.LFE89-.LFB89
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x58c
	.uleb128 0x3
	.4byte	.LASF78
	.byte	0x67
	.byte	0x24
	.4byte	0x1f2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -12
	.byte	0
	.uleb128 0x19
	.4byte	.LASF98
	.byte	0x1
	.byte	0x47
	.byte	0x6
	.4byte	.LFB88
	.4byte	.LFE88-.LFB88
	.uleb128 0x1
	.byte	0x9c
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
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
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
	.uleb128 0x6
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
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
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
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
	.uleb128 0xd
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
	.uleb128 0x5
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
	.uleb128 0xe
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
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
	.uleb128 0xf
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3e
	.uleb128 0x21
	.sleb128 7
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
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
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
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
	.uleb128 0x11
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
	.uleb128 0x1
	.uleb128 0x13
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
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0x19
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
	.uleb128 0x7a
	.uleb128 0x19
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",%progbits
	.4byte	0x6c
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
	.4byte	.LFB97
	.4byte	.LFE97-.LFB97
	.4byte	.LFB98
	.4byte	.LFE98-.LFB98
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
	.byte	0x7
	.4byte	.LFB97
	.uleb128 .LFE97-.LFB97
	.byte	0x7
	.4byte	.LFB98
	.uleb128 .LFE98-.LFB98
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",%progbits
.Ldebug_line0:
	.section	.debug_str,"MS",%progbits,1
.LASF84:
	.ascii	"pinmux_val\000"
.LASF80:
	.ascii	"PORT_PinGPIOConfig\000"
.LASF41:
	.ascii	"PERIPHERAL_FUNCTION\000"
.LASF62:
	.ascii	"PORT_PIN_PA20\000"
.LASF63:
	.ascii	"PORT_PIN_PA21\000"
.LASF64:
	.ascii	"PORT_PIN_PA22\000"
.LASF65:
	.ascii	"PORT_PIN_PA23\000"
.LASF66:
	.ascii	"PORT_PIN_PA24\000"
.LASF67:
	.ascii	"PORT_PIN_PA25\000"
.LASF77:
	.ascii	"PORT_PIN\000"
.LASF83:
	.ascii	"periph_func\000"
.LASF78:
	.ascii	"group\000"
.LASF18:
	.ascii	"PORT_OUTTGL\000"
.LASF9:
	.ascii	"long long unsigned int\000"
.LASF98:
	.ascii	"PORT_Initialize\000"
.LASF35:
	.ascii	"PERIPHERAL_FUNCTION_E\000"
.LASF1:
	.ascii	"short int\000"
.LASF92:
	.ascii	"value\000"
.LASF25:
	.ascii	"Reserved1\000"
.LASF6:
	.ascii	"uint8_t\000"
.LASF12:
	.ascii	"PORT_DIRCLR\000"
.LASF24:
	.ascii	"PORT_PINCFG\000"
.LASF93:
	.ascii	"PORT_GroupLatchRead\000"
.LASF90:
	.ascii	"PORT_GroupSet\000"
.LASF30:
	.ascii	"PORT_GROUP\000"
.LASF3:
	.ascii	"long long int\000"
.LASF81:
	.ascii	"PORT_PinPeripheralFunctionConfig\000"
.LASF2:
	.ascii	"long int\000"
.LASF89:
	.ascii	"PORT_GroupClear\000"
.LASF97:
	.ascii	"/home/sebastian/projects/ASM-60\000"
.LASF44:
	.ascii	"PORT_PIN_PA02\000"
.LASF16:
	.ascii	"PORT_OUTCLR\000"
.LASF45:
	.ascii	"PORT_PIN_PA03\000"
.LASF88:
	.ascii	"PORT_GroupToggle\000"
.LASF70:
	.ascii	"PORT_PIN_PB02\000"
.LASF71:
	.ascii	"PORT_PIN_PB03\000"
.LASF27:
	.ascii	"GROUP\000"
.LASF15:
	.ascii	"PORT_OUT\000"
.LASF72:
	.ascii	"PORT_PIN_PB08\000"
.LASF73:
	.ascii	"PORT_PIN_PB09\000"
.LASF21:
	.ascii	"PORT_WRCONFIG\000"
.LASF85:
	.ascii	"PORT_GroupOutputEnable\000"
.LASF76:
	.ascii	"PORT_PIN_NONE\000"
.LASF4:
	.ascii	"unsigned char\000"
.LASF11:
	.ascii	"PORT_DIR\000"
.LASF91:
	.ascii	"PORT_GroupWrite\000"
.LASF28:
	.ascii	"port_registers_t\000"
.LASF0:
	.ascii	"signed char\000"
.LASF42:
	.ascii	"PORT_PIN_PA00\000"
.LASF43:
	.ascii	"PORT_PIN_PA01\000"
.LASF22:
	.ascii	"PORT_EVCTRL\000"
.LASF13:
	.ascii	"PORT_DIRSET\000"
.LASF46:
	.ascii	"PORT_PIN_PA04\000"
.LASF47:
	.ascii	"PORT_PIN_PA05\000"
.LASF48:
	.ascii	"PORT_PIN_PA06\000"
.LASF49:
	.ascii	"PORT_PIN_PA07\000"
.LASF50:
	.ascii	"PORT_PIN_PA08\000"
.LASF51:
	.ascii	"PORT_PIN_PA09\000"
.LASF95:
	.ascii	"GNU C99 13.2.1 20231009 -mthumb -mcpu=cortex-m23 -m"
	.ascii	"float-abi=soft -march=armv8-m.base -g -std=c99 -ffu"
	.ascii	"nction-sections -fdata-sections\000"
.LASF87:
	.ascii	"PORT_GroupInputEnable\000"
.LASF5:
	.ascii	"short unsigned int\000"
.LASF29:
	.ascii	"char\000"
.LASF82:
	.ascii	"function\000"
.LASF94:
	.ascii	"PORT_GroupRead\000"
.LASF69:
	.ascii	"PORT_PIN_PA31\000"
.LASF96:
	.ascii	"driver/plib_port.c\000"
.LASF17:
	.ascii	"PORT_OUTSET\000"
.LASF20:
	.ascii	"PORT_CTRL\000"
.LASF19:
	.ascii	"PORT_IN\000"
.LASF23:
	.ascii	"PORT_PMUX\000"
.LASF7:
	.ascii	"uint32_t\000"
.LASF79:
	.ascii	"pin_num\000"
.LASF8:
	.ascii	"long unsigned int\000"
.LASF52:
	.ascii	"PORT_PIN_PA10\000"
.LASF53:
	.ascii	"PORT_PIN_PA11\000"
.LASF54:
	.ascii	"PORT_PIN_PA12\000"
.LASF55:
	.ascii	"PORT_PIN_PA13\000"
.LASF56:
	.ascii	"PORT_PIN_PA14\000"
.LASF57:
	.ascii	"PORT_PIN_PA15\000"
.LASF58:
	.ascii	"PORT_PIN_PA16\000"
.LASF59:
	.ascii	"PORT_PIN_PA17\000"
.LASF60:
	.ascii	"PORT_PIN_PA18\000"
.LASF61:
	.ascii	"PORT_PIN_PA19\000"
.LASF36:
	.ascii	"PERIPHERAL_FUNCTION_G\000"
.LASF37:
	.ascii	"PERIPHERAL_FUNCTION_H\000"
.LASF38:
	.ascii	"PERIPHERAL_FUNCTION_I\000"
.LASF39:
	.ascii	"PERIPHERAL_FUNCTION_J\000"
.LASF40:
	.ascii	"PERIPHERAL_FUNCTION_K\000"
.LASF26:
	.ascii	"port_group_registers_t\000"
.LASF14:
	.ascii	"PORT_DIRTGL\000"
.LASF10:
	.ascii	"unsigned int\000"
.LASF74:
	.ascii	"PORT_PIN_PB22\000"
.LASF75:
	.ascii	"PORT_PIN_PB23\000"
.LASF31:
	.ascii	"PERIPHERAL_FUNCTION_A\000"
.LASF32:
	.ascii	"PERIPHERAL_FUNCTION_B\000"
.LASF33:
	.ascii	"PERIPHERAL_FUNCTION_C\000"
.LASF34:
	.ascii	"PERIPHERAL_FUNCTION_D\000"
.LASF86:
	.ascii	"mask\000"
.LASF68:
	.ascii	"PORT_PIN_PA30\000"
	.ident	"GCC: (15:13.2.rel1-2) 13.2.1 20231009"
