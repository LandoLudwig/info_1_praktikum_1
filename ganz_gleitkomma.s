	.build_version macos, 27, 0	sdk_version 27, 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_ganz_gleitkomma                ; -- Begin function ganz_gleitkomma
	.p2align	2
_ganz_gleitkomma:                       ; @ganz_gleitkomma
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w8, #7                          ; =0x7
	stur	w8, [x29, #-4]
	mov	w8, #2                          ; =0x2
	stur	w8, [x29, #-8]
	fmov	d0, #7.00000000
	str	d0, [sp, #16]
	fmov	d0, #2.00000000
	str	d0, [sp, #8]
	ldur	w8, [x29, #-4]
	ldur	w9, [x29, #-8]
	sdiv	w10, w8, w9
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldr	d0, [sp, #16]
	ldr	d1, [sp, #8]
	fdiv	d0, d0, d1
	mov	x8, sp
	str	d0, [x8]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	ldur	w8, [x29, #-4]
	ldur	w10, [x29, #-8]
	sdiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w10, w8, w9
	mov	x9, sp
                                        ; implicit-def: $x8
	mov	x8, x10
	str	x8, [x9]
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"a/b = %d\n"

l_.str.1:                               ; @.str.1
	.asciz	"x/y = %lf\n"

l_.str.2:                               ; @.str.2
	.asciz	"a%%b = %d\n"

.subsections_via_symbols
