	.build_version macos, 27, 0	sdk_version 27, 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_umrechner_tabelle              ; -- Begin function umrechner_tabelle
	.p2align	2
_umrechner_tabelle:                     ; @umrechner_tabelle
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	fmov	s0, #-20.00000000
	stur	s0, [x29, #-12]                 ; 4-byte Folded Spill
	stur	s0, [x29, #-4]
	movi.2d	v0, #0000000000000000
	stur	s0, [x29, #-8]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldur	s0, [x29, #-12]                 ; 4-byte Folded Reload
	stur	s0, [x29, #-4]
	b	LBB0_1
LBB0_1:                                 ; =>This Inner Loop Header: Depth=1
	ldur	s0, [x29, #-4]
	mov	w8, #1120534528                 ; =0x42ca0000
	fmov	s1, w8
	fcmp	s0, s1
	b.pl	LBB0_4
	b	LBB0_2
LBB0_2:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldur	s0, [x29, #-4]
	fcvt	d0, s0
	mov	x8, #52429                      ; =0xcccd
	movk	x8, #52428, lsl #16
	movk	x8, #3276, lsl #32
	movk	x8, #16448, lsl #48
	fmov	d2, x8
	mov	x8, #-3689348814741910324       ; =0xcccccccccccccccc
	movk	x8, #52429
	movk	x8, #16380, lsl #48
	fmov	d1, x8
	fmadd	d0, d0, d1, d2
	fcvt	s0, d0
	stur	s0, [x29, #-8]
	ldur	s0, [x29, #-4]
	fcvt	d0, s0
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	ldur	s0, [x29, #-8]
	fcvt	d0, s0
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	b	LBB0_3
LBB0_3:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldur	s0, [x29, #-4]
	fmov	s1, #10.00000000
	fadd	s0, s0, s1
	stur	s0, [x29, #-4]
	b	LBB0_1
LBB0_4:
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"Celsius Fahrenheit\n"

l_.str.1:                               ; @.str.1
	.asciz	"%7.2f"

l_.str.2:                               ; @.str.2
	.asciz	"%11.2f\n"

.subsections_via_symbols
