	.build_version macos, 27, 0	sdk_version 27, 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_umrechner                      ; -- Begin function umrechner
	.p2align	2
_umrechner:                             ; @umrechner
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	sub	x8, x29, #16
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
	fmov	d0, #1.00000000
	stur	d0, [x29, #-16]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	mov	x9, sp
	str	x8, [x9]
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_scanf
	subs	w8, w0, #1
	b.ne	LBB0_5
	b	LBB0_1
LBB0_1:
	ldur	d0, [x29, #-16]
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.eq	LBB0_9
	b	LBB0_2
LBB0_2:
	ldur	d0, [x29, #-16]
	fmov	d1, #2.00000000
	fcmp	d0, d1
	b.eq	LBB0_9
	b	LBB0_3
LBB0_3:
	ldur	d0, [x29, #-16]
	fmov	d1, #3.00000000
	fcmp	d0, d1
	b.eq	LBB0_9
	b	LBB0_4
LBB0_4:
	ldur	d0, [x29, #-16]
	fmov	d1, #4.00000000
	fcmp	d0, d1
	b.eq	LBB0_9
	b	LBB0_5
LBB0_5:
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	b	LBB0_6
LBB0_6:                                 ; =>This Inner Loop Header: Depth=1
	bl	_getchar
	subs	w8, w0, #10
	b.eq	LBB0_8
	b	LBB0_7
LBB0_7:                                 ;   in Loop: Header=BB0_6 Depth=1
	b	LBB0_6
LBB0_8:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	b	LBB0_43
LBB0_9:
	bl	_getchar
	subs	w8, w0, #10
	b.eq	LBB0_14
	b	LBB0_10
LBB0_10:
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	b	LBB0_11
LBB0_11:                                ; =>This Inner Loop Header: Depth=1
	bl	_getchar
	subs	w8, w0, #10
	b.eq	LBB0_13
	b	LBB0_12
LBB0_12:                                ;   in Loop: Header=BB0_11 Depth=1
	b	LBB0_11
LBB0_13:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	b	LBB0_43
LBB0_14:
	ldur	d0, [x29, #-16]
	fcvtzs	w8, d0
	stur	w8, [x29, #-20]
	fmov	d0, #1.00000000
	str	d0, [sp, #32]
	str	d0, [sp, #24]
	ldur	w8, [x29, #-20]
	str	w8, [sp, #12]                   ; 4-byte Folded Spill
	subs	w8, w8, #1
	b.eq	LBB0_18
	b	LBB0_15
LBB0_15:
	ldr	w8, [sp, #12]                   ; 4-byte Folded Reload
	subs	w8, w8, #2
	b.eq	LBB0_19
	b	LBB0_16
LBB0_16:
	ldr	w8, [sp, #12]                   ; 4-byte Folded Reload
	subs	w8, w8, #3
	b.eq	LBB0_20
	b	LBB0_17
LBB0_17:
	ldr	w8, [sp, #12]                   ; 4-byte Folded Reload
	subs	w8, w8, #4
	b.eq	LBB0_21
	b	LBB0_22
LBB0_18:
	adrp	x0, l_.str.4@PAGE
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_printf
	b	LBB0_23
LBB0_19:
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	b	LBB0_23
LBB0_20:
	adrp	x0, l_.str.6@PAGE
	add	x0, x0, l_.str.6@PAGEOFF
	bl	_printf
	b	LBB0_23
LBB0_21:
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	b	LBB0_23
LBB0_22:
	adrp	x0, l_.str.8@PAGE
	add	x0, x0, l_.str.8@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	b	LBB0_43
LBB0_23:
	mov	x9, sp
	add	x8, sp, #32
	str	x8, [x9]
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_scanf
	subs	w8, w0, #1
	b.eq	LBB0_28
	b	LBB0_24
LBB0_24:
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	b	LBB0_25
LBB0_25:                                ; =>This Inner Loop Header: Depth=1
	bl	_getchar
	subs	w8, w0, #10
	b.eq	LBB0_27
	b	LBB0_26
LBB0_26:                                ;   in Loop: Header=BB0_25 Depth=1
	b	LBB0_25
LBB0_27:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	b	LBB0_43
LBB0_28:
	bl	_getchar
	subs	w8, w0, #10
	b.eq	LBB0_33
	b	LBB0_29
LBB0_29:
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	b	LBB0_30
LBB0_30:                                ; =>This Inner Loop Header: Depth=1
	bl	_getchar
	subs	w8, w0, #10
	b.eq	LBB0_32
	b	LBB0_31
LBB0_31:                                ;   in Loop: Header=BB0_30 Depth=1
	b	LBB0_30
LBB0_32:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	b	LBB0_43
LBB0_33:
	ldur	w8, [x29, #-20]
	str	w8, [sp, #8]                    ; 4-byte Folded Spill
	subs	w8, w8, #1
	b.eq	LBB0_37
	b	LBB0_34
LBB0_34:
	ldr	w8, [sp, #8]                    ; 4-byte Folded Reload
	subs	w8, w8, #2
	b.eq	LBB0_38
	b	LBB0_35
LBB0_35:
	ldr	w8, [sp, #8]                    ; 4-byte Folded Reload
	subs	w8, w8, #3
	b.eq	LBB0_39
	b	LBB0_36
LBB0_36:
	ldr	w8, [sp, #8]                    ; 4-byte Folded Reload
	subs	w8, w8, #4
	b.eq	LBB0_40
	b	LBB0_41
LBB0_37:
	ldr	d0, [sp, #32]
	fmov	d1, #9.00000000
	fmul	d0, d0, d1
	fmov	d1, #5.00000000
	fdiv	d0, d0, d1
	mov	x8, #52429                      ; =0xcccd
	movk	x8, #52428, lsl #16
	movk	x8, #3276, lsl #32
	movk	x8, #16448, lsl #48
	fmov	d1, x8
	fadd	d0, d0, d1
	str	d0, [sp, #24]
	ldr	d0, [sp, #32]
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	ldr	d0, [sp, #24]
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.10@PAGE
	add	x0, x0, l_.str.10@PAGEOFF
	bl	_printf
	b	LBB0_42
LBB0_38:
	ldr	d0, [sp, #32]
	mov	x8, #52429                      ; =0xcccd
	movk	x8, #52428, lsl #16
	movk	x8, #3276, lsl #32
	movk	x8, #16448, lsl #48
	fmov	d1, x8
	fsub	d0, d0, d1
	fmov	d1, #5.00000000
	fmul	d0, d0, d1
	fmov	d1, #9.00000000
	fdiv	d0, d0, d1
	str	d0, [sp, #24]
	ldr	d0, [sp, #32]
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.11@PAGE
	add	x0, x0, l_.str.11@PAGEOFF
	bl	_printf
	ldr	d0, [sp, #24]
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.12@PAGE
	add	x0, x0, l_.str.12@PAGEOFF
	bl	_printf
	b	LBB0_42
LBB0_39:
	ldr	d0, [sp, #32]
	mov	x8, #26739                      ; =0x6873
	movk	x8, #60817, lsl #16
	movk	x8, #16252, lsl #32
	movk	x8, #16394, lsl #48
	fmov	d1, x8
	fmul	d0, d0, d1
	str	d0, [sp, #24]
	ldr	d0, [sp, #32]
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.13@PAGE
	add	x0, x0, l_.str.13@PAGEOFF
	bl	_printf
	ldr	d0, [sp, #24]
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.14@PAGE
	add	x0, x0, l_.str.14@PAGEOFF
	bl	_printf
	b	LBB0_42
LBB0_40:
	ldr	d0, [sp, #32]
	mov	x8, #34813                      ; =0x87fd
	movk	x8, #56308, lsl #16
	movk	x8, #33239, lsl #32
	movk	x8, #16339, lsl #48
	fmov	d1, x8
	fmul	d0, d0, d1
	str	d0, [sp, #24]
	ldr	d0, [sp, #32]
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.15@PAGE
	add	x0, x0, l_.str.15@PAGEOFF
	bl	_printf
	ldr	d0, [sp, #24]
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.16@PAGE
	add	x0, x0, l_.str.16@PAGEOFF
	bl	_printf
	b	LBB0_42
LBB0_41:
	adrp	x0, l_.str.8@PAGE
	add	x0, x0, l_.str.8@PAGEOFF
	bl	_printf
	b	LBB0_42
LBB0_42:
	stur	wzr, [x29, #-4]
	b	LBB0_43
LBB0_43:
	ldur	w0, [x29, #-4]
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"1) Celsius -> Fahrenheit\n2) Fahrenheit -> Celsius\n3) Meter -> Fuss\n4) Fuss -> Meter\n"

l_.str.1:                               ; @.str.1
	.asciz	"Auswahl: "

l_.str.2:                               ; @.str.2
	.asciz	"%lf"

l_.str.3:                               ; @.str.3
	.asciz	"Falsche Eingabe! \n"

l_.str.4:                               ; @.str.4
	.asciz	"Celsius: "

l_.str.5:                               ; @.str.5
	.asciz	"Fahrenheit: "

l_.str.6:                               ; @.str.6
	.asciz	"Meter: "

l_.str.7:                               ; @.str.7
	.asciz	"Fuss: "

l_.str.8:                               ; @.str.8
	.asciz	"Ung\303\274ltige Auswahl\n"

l_.str.9:                               ; @.str.9
	.asciz	"%.2lf \302\260C = "

l_.str.10:                              ; @.str.10
	.asciz	"%.2lf \302\260F\n"

l_.str.11:                              ; @.str.11
	.asciz	"%.2lf \302\260F = "

l_.str.12:                              ; @.str.12
	.asciz	"%.2lf \302\260C\n"

l_.str.13:                              ; @.str.13
	.asciz	"%.2lf m = "

l_.str.14:                              ; @.str.14
	.asciz	"%.2lf ft\n"

l_.str.15:                              ; @.str.15
	.asciz	"%.2lf ft = "

l_.str.16:                              ; @.str.16
	.asciz	"%.2lf m\n"

.subsections_via_symbols
