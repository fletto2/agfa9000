#NO_APP
	.file	"fp295_noinc.c"
	.text
	.align	2
	.type	__fpadd_parts, @function
__fpadd_parts:
	movem.l #15416,-(%sp)
	move.l 32(%sp),%a0
	move.l 36(%sp),%a2
	move.l 40(%sp),%a1
	move.l (%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L24
	move.l (%a2),%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L25
	moveq #4,%d5
	cmp.l %d0,%d5
	jeq .L34
	moveq #4,%d2
	cmp.l %d1,%d2
	jeq .L25
	moveq #2,%d5
	cmp.l %d1,%d5
	jeq .L35
	subq.l #2,%d0
	jeq .L25
	move.l 8(%a0),%d1
	move.l 8(%a2),%d0
	move.l 12(%a0),%d2
	move.l 12(%a2),%d3
	move.l %d1,%d4
	sub.l %d0,%d4
	jmi .L36
.L6:
	moveq #31,%d5
	cmp.l %d4,%d5
	jlt .L7
	cmp.l %d1,%d0
	jge .L8
.L9:
	addq.l #1,%d0
	moveq #1,%d4
	and.l %d3,%d4
	lsr.l #1,%d3
	or.l %d4,%d3
	cmp.l %d1,%d0
	jne .L9
.L10:
	move.l 4(%a0),%d0
	cmp.l 4(%a2),%d0
	jeq .L12
	tst.l %d0
	jeq .L13
	move.l %d3,%d0
	sub.l %d2,%d0
.L14:
	tst.l %d0
	jlt .L15
	sub.l %a0,%a0
	move.l %a0,4(%a1)
	move.l %d1,8(%a1)
	move.l %d0,12(%a1)
	subq.l #1,%d1
	move.l %d0,%a0
	subq.l #1,%a0
	cmp.l #1073741822,%a0
	jhi .L37
.L18:
	add.l %d0,%d0
	move.l %d1,%d2
	subq.l #1,%d1
	move.l %d0,%a0
	subq.l #1,%a0
	cmp.l #1073741822,%a0
	jls .L18
	move.l %d0,12(%a1)
	move.l %d2,8(%a1)
	moveq #3,%d1
	move.l %d1,(%a1)
.L5:
	move.l %a1,%d0
.L1:
	movem.l (%sp)+,#7228
	rts
.L35:
	cmp.l %d0,%d5
	jeq .L38
.L24:
	move.l %a0,%d0
	movem.l (%sp)+,#7228
	rts
.L25:
	move.l %a2,%d0
	movem.l (%sp)+,#7228
	rts
.L34:
	cmp.l %d1,%d5
	jne .L24
	move.l 4(%a0),%d0
	cmp.l 4(%a2),%d0
	jeq .L24
	move.l #_thenan.0,%d0
	movem.l (%sp)+,#7228
	rts
.L36:
	move.l %d0,%d4
	sub.l %d1,%d4
	jra .L6
.L8:
	cmp.l %d1,%d0
	jle .L10
.L11:
	addq.l #1,%d1
	moveq #1,%d4
	and.l %d2,%d4
	lsr.l #1,%d2
	or.l %d4,%d2
	cmp.l %d0,%d1
	jeq .L10
	addq.l #1,%d1
	moveq #1,%d4
	and.l %d2,%d4
	lsr.l #1,%d2
	or.l %d4,%d2
	cmp.l %d0,%d1
	jne .L11
	jra .L10
.L7:
	cmp.l %d1,%d0
	jge .L39
	moveq #0,%d3
	jra .L10
.L12:
	move.l %d0,4(%a1)
	move.l %d1,8(%a1)
	add.l %d3,%d2
	move.l %d2,12(%a1)
	moveq #3,%d5
	move.l %d5,(%a1)
	tst.l %d2
	jge .L5
	moveq #1,%d0
	and.l %d2,%d0
	lsr.l #1,%d2
	or.l %d2,%d0
	move.l %d0,12(%a1)
	addq.l #1,8(%a1)
	move.l %a1,%d0
	jra .L1
.L13:
	move.l %d2,%d0
	sub.l %d3,%d0
	jra .L14
.L39:
	move.l %d0,%d1
	moveq #0,%d2
	jra .L10
.L38:
	move.l %a1,%a3
	move.l %d5,(%a3)+
	lea (4,%a0),%a4
	move.l (%a4)+,(%a3)+
	move.l (%a4)+,(%a3)+
	move.l (%a4),(%a3)
	move.l 4(%a0),%d0
	and.l 4(%a2),%d0
	move.l %d0,4(%a1)
	move.l %a1,%d0
	jra .L1
.L37:
	moveq #3,%d0
	move.l %d0,(%a1)
	move.l %a1,%d0
	jra .L1
.L15:
	neg.l %d0
	move.w #1,%a0
	move.l %a0,4(%a1)
	move.l %d1,8(%a1)
	move.l %d0,12(%a1)
	subq.l #1,%d1
	move.l %d0,%a0
	subq.l #1,%a0
	cmp.l #1073741822,%a0
	jls .L18
	jra .L37
	.size	__fpadd_parts, .-__fpadd_parts
	.align	2
	.globl	___pack_f
	.type	___pack_f, @function
___pack_f:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%a0
	move.l 12(%a0),%d1
	move.l 4(%a0),%d0
	move.l (%a0),%a1
	moveq #1,%d2
	cmp.l %a1,%d2
	jcc .L59
	moveq #4,%d3
	cmp.l %a1,%d3
	jeq .L53
	moveq #2,%d2
	cmp.l %a1,%d2
	jeq .L50
	tst.l %d1
	jeq .L51
	move.l 8(%a0),%a0
	moveq #-126,%d3
	cmp.l %a0,%d3
	jle .L43
	moveq #-126,%d2
	sub.l %a0,%d2
	moveq #25,%d3
	cmp.l %d2,%d3
	jge .L60
	moveq #0,%d1
.L51:
	moveq #0,%d2
.L42:
	moveq #31,%d3
	lsl.l %d3,%d0
	or.l %d2,%d1
	or.l %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L43:
	cmp.w #128,%a0
	jlt .L61
.L53:
	move.l #2139095040,%d2
	moveq #0,%d1
	moveq #31,%d3
	lsl.l %d3,%d0
	or.l %d2,%d1
	or.l %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L59:
	and.l #8388607,%d1
	bset #20,%d1
	move.l #2139095040,%d2
	moveq #31,%d3
	lsl.l %d3,%d0
	or.l %d2,%d1
	or.l %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L50:
	moveq #0,%d2
	moveq #0,%d1
	moveq #31,%d3
	lsl.l %d3,%d0
	or.l %d2,%d1
	or.l %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L61:
	moveq #127,%d2
	and.l %d1,%d2
	moveq #64,%d3
	cmp.l %d2,%d3
	jeq .L62
	moveq #63,%d2
	add.l %d2,%d1
.L46:
	tst.l %d1
	jlt .L47
	moveq #127,%d2
	add.l %a0,%d2
	lsr.l #7,%d1
	and.l #8388607,%d1
	lsl.w #7,%d2
	swap %d2
	clr.w %d2
.L63:
	moveq #31,%d3
	lsl.l %d3,%d0
	or.l %d2,%d1
	or.l %d1,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L60:
	lsr.l %d2,%d1
	lsr.l #7,%d1
	and.l #8388607,%d1
	moveq #0,%d2
	jra .L42
.L47:
	lsr.l #1,%d1
	move.l %a0,%d2
	add.l #128,%d2
	lsr.l #7,%d1
	and.l #8388607,%d1
	lsl.w #7,%d2
	swap %d2
	clr.w %d2
	jra .L63
.L62:
	tst.b %d1
	jpl .L46
	add.l %d3,%d1
	jra .L46
	.size	___pack_f, .-___pack_f
	.align	2
	.globl	___unpack_f
	.type	___unpack_f, @function
___unpack_f:
	movem.l #14336,-(%sp)
	move.l 20(%sp),%a0
	move.l 16(%sp),%a1
	move.l (%a1),%d1
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d2
	clr.w %d2
	swap %d2
	lsr.w #7,%d2
	moveq #0,%d4
	not.b %d4
	and.l %d2,%d4
	move.l %d1,%d3
	add.l %d3,%d3
	subx.l %d3,%d3
	neg.l %d3
	move.l %d3,4(%a0)
	tst.b %d2
	jne .L65
	tst.l %d0
	jne .L66
	moveq #2,%d0
	move.l %d0,(%a0)
	movem.l (%sp)+,#28
	rts
.L65:
	cmp.l #255,%d4
	jeq .L74
	moveq #-127,%d1
	add.l %d4,%d1
	move.l %d1,8(%a0)
	moveq #3,%d2
	move.l %d2,(%a0)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,12(%a0)
	movem.l (%sp)+,#28
	rts
.L66:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,(%a0)
	moveq #-127,%d1
.L68:
	add.l %d0,%d0
	move.l %d1,%a1
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L68
	move.l %a1,8(%a0)
	move.l %d0,12(%a0)
	movem.l (%sp)+,#28
	rts
.L74:
	tst.l %d0
	jne .L70
	moveq #4,%d2
	move.l %d2,(%a0)
	movem.l (%sp)+,#28
	rts
.L70:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d2
	and.l %d1,%d2
	move.l %d2,(%a0)
	move.l %d0,12(%a0)
	movem.l (%sp)+,#28
	rts
	.size	___unpack_f, .-___unpack_f
	.align	2
	.globl	___addsf3
	.type	___addsf3, @function
___addsf3:
	link.w %fp,#-48
	movem.l #15360,-(%sp)
	move.l 8(%fp),%d1
	move.l 12(%fp),%d2
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,-44(%fp)
	tst.b %d3
	jne .L76
	tst.l %d0
	jne .L77
	moveq #2,%d0
	move.l %d0,-48(%fp)
.L78:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	move.l %d2,%d3
	add.l %d3,%d3
	subx.l %d3,%d3
	neg.l %d3
	move.l %d3,-28(%fp)
	tst.b %d1
	jne .L82
.L93:
	tst.l %d0
	jne .L83
	moveq #2,%d0
	move.l %d0,-32(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
.L76:
	cmp.l #255,%d5
	jeq .L92
	moveq #-127,%d1
	add.l %d5,%d1
	move.l %d1,-40(%fp)
	moveq #3,%d3
	move.l %d3,-48(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-36(%fp)
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	move.l %d2,%d3
	add.l %d3,%d3
	subx.l %d3,%d3
	neg.l %d3
	move.l %d3,-28(%fp)
	tst.b %d1
	jeq .L93
.L82:
	cmp.l #255,%d4
	jeq .L94
	moveq #-127,%d3
	add.l %d4,%d3
	move.l %d3,-24(%fp)
	moveq #3,%d1
	move.l %d1,-32(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-20(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
.L77:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-48(%fp)
	moveq #-126,%d1
.L79:
	add.l %d0,%d0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L79
	move.l %d1,-40(%fp)
	move.l %d0,-36(%fp)
	jra .L78
.L83:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-32(%fp)
	moveq #-127,%d1
.L85:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L85
	move.l %a0,-24(%fp)
	move.l %d0,-20(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
.L92:
	tst.l %d0
	jne .L81
	moveq #4,%d3
	move.l %d3,-48(%fp)
	jra .L78
.L94:
	tst.l %d0
	jne .L87
	moveq #4,%d3
	move.l %d3,-32(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
.L81:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d3
	and.l %d1,%d3
	move.l %d3,-48(%fp)
	move.l %d0,-36(%fp)
	jra .L78
.L87:
	clr.w %d2
	swap %d2
	lsr.w #4,%d2
	moveq #1,%d1
	and.l %d2,%d1
	move.l %d1,-32(%fp)
	move.l %d0,-20(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
	.size	___addsf3, .-___addsf3
	.align	2
	.globl	___subsf3
	.type	___subsf3, @function
___subsf3:
	link.w %fp,#-48
	movem.l #15360,-(%sp)
	move.l 8(%fp),%d1
	move.l 12(%fp),%d2
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,-44(%fp)
	tst.b %d3
	jne .L96
	tst.l %d0
	jne .L97
	moveq #2,%d0
	move.l %d0,-48(%fp)
.L98:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	move.l %d2,%d3
	add.l %d3,%d3
	subx.l %d3,%d3
	neg.l %d3
	tst.b %d1
	jne .L102
.L113:
	tst.l %d0
	jne .L103
	moveq #2,%d0
	move.l %d0,-32(%fp)
	eor.w #1,%d3
	move.l %d3,-28(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
.L96:
	cmp.l #255,%d5
	jeq .L112
	moveq #-127,%d1
	add.l %d5,%d1
	move.l %d1,-40(%fp)
	moveq #3,%d3
	move.l %d3,-48(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-36(%fp)
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	move.l %d2,%d3
	add.l %d3,%d3
	subx.l %d3,%d3
	neg.l %d3
	tst.b %d1
	jeq .L113
.L102:
	cmp.l #255,%d4
	jeq .L114
	moveq #-127,%d1
	add.l %d4,%d1
	move.l %d1,-24(%fp)
	moveq #3,%d1
	move.l %d1,-32(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-20(%fp)
	eor.w #1,%d3
	move.l %d3,-28(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
.L97:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-48(%fp)
	moveq #-126,%d1
.L99:
	add.l %d0,%d0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L99
	move.l %d1,-40(%fp)
	move.l %d0,-36(%fp)
	jra .L98
.L103:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-32(%fp)
	moveq #-127,%d1
.L105:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L105
	move.l %a0,-24(%fp)
	move.l %d0,-20(%fp)
	eor.w #1,%d3
	move.l %d3,-28(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
.L112:
	tst.l %d0
	jne .L101
	moveq #4,%d3
	move.l %d3,-48(%fp)
	jra .L98
.L114:
	tst.l %d0
	jne .L107
	moveq #4,%d0
	move.l %d0,-32(%fp)
	eor.w #1,%d3
	move.l %d3,-28(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
.L101:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d3
	and.l %d1,%d3
	move.l %d3,-48(%fp)
	move.l %d0,-36(%fp)
	jra .L98
.L107:
	clr.w %d2
	swap %d2
	lsr.w #4,%d2
	moveq #1,%d1
	and.l %d2,%d1
	move.l %d1,-32(%fp)
	move.l %d0,-20(%fp)
	eor.w #1,%d3
	move.l %d3,-28(%fp)
	pea -16(%fp)
	pea -32(%fp)
	pea -48(%fp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_f
	lea (16,%sp),%sp
	movem.l -64(%fp),#60
	unlk %fp
	rts
	.size	___subsf3, .-___subsf3
	.globl	___muldi3
	.align	2
	.globl	___mulsf3
	.type	___mulsf3, @function
___mulsf3:
	lea (-48,%sp),%sp
	movem.l #16176,-(%sp)
	move.l 84(%sp),%d4
	move.l 88(%sp),%d7
	move.l %d4,%d0
	and.l #8388607,%d0
	move.l %d4,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d6
	not.b %d6
	and.l %d1,%d6
	move.l %d4,%d5
	add.l %d5,%d5
	subx.l %d5,%d5
	neg.l %d5
	move.l %d5,36(%sp)
	tst.b %d1
	jne .L116
	tst.l %d0
	jne .L117
	moveq #2,%d0
	move.l %d0,32(%sp)
	moveq #2,%d6
.L118:
	move.l %d7,%d0
	and.l #8388607,%d0
	move.l %d7,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d7,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,52(%sp)
	tst.b %d1
	jne .L123
.L174:
	tst.l %d0
	jne .L124
	moveq #2,%d2
	move.l %d2,48(%sp)
.L125:
	moveq #1,%d0
	cmp.l %d6,%d0
	jcc .L163
.L162:
	move.l 48(%sp),%d0
	moveq #4,%d3
	cmp.l %d6,%d3
	jeq .L168
	moveq #4,%d3
	cmp.l %d0,%d3
	jeq .L169
	eor.l %d5,%d4
	moveq #2,%d1
	cmp.l %d6,%d1
	jeq .L131
	cmp.l %d0,%d1
	jeq .L132
	move.l 44(%sp),%a1
	sub.l %a0,%a0
	move.l 60(%sp),%a3
	sub.l %a2,%a2
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a1,-(%sp)
	move.l %a0,-(%sp)
	jsr ___muldi3
	lea (16,%sp),%sp
	move.l 40(%sp),%d2
	add.l 56(%sp),%d2
	move.l %d4,68(%sp)
	move.l %d2,%a0
	addq.l #1,%a0
	cmp.l #1073741823,%d0
	jhi .L170
	add.l %d0,%d0
	tst.l %d1
	jlt .L171
.L137:
	add.l %d1,%d1
	lea (-1,%a0),%a1
	cmp.l #1073741823,%d0
	jhi .L172
.L146:
	move.l %a1,%a0
	add.l %d0,%d0
	tst.l %d1
	jge .L137
	jra .L171
.L116:
	cmp.l #255,%d6
	jeq .L173
	moveq #-127,%d3
	add.l %d6,%d3
	move.l %d3,40(%sp)
	moveq #3,%d1
	move.l %d1,32(%sp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,44(%sp)
	moveq #3,%d6
.L176:
	move.l %d7,%d0
	and.l #8388607,%d0
	move.l %d7,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d2
	not.b %d2
	and.l %d1,%d2
	move.l %d7,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,52(%sp)
	tst.b %d1
	jeq .L174
.L123:
	cmp.l #255,%d2
	jeq .L175
	moveq #-127,%d3
	add.l %d2,%d3
	move.l %d3,56(%sp)
	moveq #3,%d1
	move.l %d1,48(%sp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,60(%sp)
	moveq #1,%d0
	cmp.l %d6,%d0
	jcs .L162
.L163:
	eor.l %d5,%d4
.L131:
	move.l %d4,36(%sp)
	lea (32,%sp),%a0
	move.l %a0,-(%sp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l (%sp)+,#3324
	lea (48,%sp),%sp
	rts
.L117:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,32(%sp)
	moveq #-127,%d1
.L119:
	add.l %d0,%d0
	move.l %d1,%d4
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L119
	move.l %d4,40(%sp)
	move.l %d0,44(%sp)
	moveq #3,%d6
	jra .L176
.L124:
	lsl.l #7,%d0
	moveq #3,%d3
	move.l %d3,48(%sp)
	moveq #-126,%d1
.L126:
	add.l %d0,%d0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L126
	move.l %d1,56(%sp)
	move.l %d0,60(%sp)
	jra .L125
.L171:
	moveq #1,%d2
	or.l %d2,%d0
	add.l %d1,%d1
	lea (-1,%a0),%a1
	cmp.l #1073741823,%d0
	jls .L146
.L172:
	move.l %a0,72(%sp)
	moveq #127,%d2
	and.l %d0,%d2
	moveq #64,%d3
	cmp.l %d2,%d3
	jeq .L177
.L139:
	move.l %d0,76(%sp)
	moveq #3,%d2
	move.l %d2,64(%sp)
	lea (64,%sp),%a0
.L179:
	move.l %a0,-(%sp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l (%sp)+,#3324
	lea (48,%sp),%sp
	rts
.L173:
	tst.l %d0
	jne .L121
	moveq #4,%d2
	move.l %d2,32(%sp)
	moveq #4,%d6
	jra .L118
.L168:
	subq.l #2,%d0
	jne .L163
.L145:
	lea (_thenan.0),%a0
	move.l %a0,-(%sp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l (%sp)+,#3324
	lea (48,%sp),%sp
	rts
.L175:
	tst.l %d0
	jne .L128
	moveq #4,%d0
	move.l %d0,48(%sp)
	jra .L125
.L177:
	tst.b %d0
	jmi .L178
	tst.l %d1
	jeq .L139
	moveq #64,%d1
	add.l %d1,%d0
	move.l %d0,76(%sp)
	moveq #3,%d2
	move.l %d2,64(%sp)
	lea (64,%sp),%a0
	jra .L179
.L169:
	subq.l #2,%d6
	jeq .L145
	eor.l %d5,%d4
.L132:
	move.l %d4,52(%sp)
	lea (48,%sp),%a0
	move.l %a0,-(%sp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l (%sp)+,#3324
	lea (48,%sp),%sp
	rts
.L121:
	clr.w %d4
	swap %d4
	lsr.w #4,%d4
	moveq #1,%d6
	and.l %d4,%d6
	move.l %d6,32(%sp)
	move.l %d0,44(%sp)
	jra .L118
.L128:
	clr.w %d7
	swap %d7
	lsr.w #4,%d7
	moveq #1,%d1
	and.l %d7,%d1
	move.l %d1,48(%sp)
	move.l %d0,60(%sp)
	moveq #1,%d2
	cmp.l %d6,%d2
	jcc .L163
	eor.l %d5,%d4
	jra .L132
.L178:
	add.l %d3,%d0
	move.l %d0,76(%sp)
	moveq #3,%d2
	move.l %d2,64(%sp)
	lea (64,%sp),%a0
	jra .L179
.L170:
	addq.l #2,%d2
	move.l %d2,72(%sp)
	moveq #127,%d2
	and.l %d0,%d2
	moveq #64,%d3
	cmp.l %d2,%d3
	jne .L139
	jra .L177
	.size	___mulsf3, .-___mulsf3
	.align	2
	.globl	___divsf3
	.type	___divsf3, @function
___divsf3:
	link.w %fp,#-32
	movem.l #12336,-(%sp)
	pea -32(%fp)
	pea 8(%fp)
	lea ___unpack_f,%a2
	jsr (%a2)
	lea (-16,%fp),%a3
	move.l %a3,-(%sp)
	pea 12(%fp)
	jsr (%a2)
	move.l -32(%fp),%d0
	lea (16,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L187
	move.l -16(%fp),%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L194
	move.l -12(%fp),%d2
	eor.l %d2,-28(%fp)
	moveq #4,%d2
	cmp.l %d0,%d2
	jeq .L183
	moveq #2,%d2
	cmp.l %d0,%d2
	jeq .L183
	moveq #4,%d0
	cmp.l %d1,%d0
	jeq .L205
	subq.l #2,%d1
	jeq .L206
	move.l -24(%fp),%d1
	sub.l -8(%fp),%d1
	move.l %d1,-24(%fp)
	move.l -20(%fp),%d0
	move.l -4(%fp),%a0
	cmp.l %d0,%a0
	jls .L189
	add.l %d0,%d0
	subq.l #1,%d1
	move.l %d1,-24(%fp)
.L189:
	moveq #31,%d1
	moveq #0,%d3
	move.l #1073741824,%d2
.L191:
	cmp.l %a0,%d0
	jcs .L190
	or.l %d2,%d3
	sub.l %a0,%d0
.L190:
	lsr.l #1,%d2
	add.l %d0,%d0
	subq.l #1,%d1
	jne .L191
	moveq #127,%d1
	and.l %d3,%d1
	moveq #64,%d2
	cmp.l %d1,%d2
	jeq .L207
.L192:
	move.l %d3,-20(%fp)
.L187:
	moveq #-32,%d0
	add.l %fp,%d0
.L182:
	move.l %d0,-(%sp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l -48(%fp),#3084
	unlk %fp
	rts
.L183:
	cmp.l %d0,%d1
	jne .L187
	move.l #_thenan.0,%d0
	move.l %d0,-(%sp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l -48(%fp),#3084
	unlk %fp
	rts
.L207:
	tst.b %d3
	jmi .L208
	tst.l %d0
	jeq .L192
	moveq #64,%d0
	add.l %d0,%d3
	move.l %d3,-20(%fp)
	jra .L187
.L194:
	move.l %a3,%d0
	move.l %d0,-(%sp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l -48(%fp),#3084
	unlk %fp
	rts
.L205:
	clr.l -20(%fp)
	clr.l -24(%fp)
	moveq #-32,%d0
	add.l %fp,%d0
	jra .L182
.L208:
	add.l %d2,%d3
	move.l %d3,-20(%fp)
	jra .L187
.L206:
	moveq #4,%d0
	move.l %d0,-32(%fp)
	moveq #-32,%d0
	add.l %fp,%d0
	jra .L182
	.size	___divsf3, .-___divsf3
	.align	2
	.globl	___fpcmp_parts_f
	.type	___fpcmp_parts_f, @function
___fpcmp_parts_f:
	move.l %d2,-(%sp)
	move.l 8(%sp),%a0
	move.l 12(%sp),%a1
	move.l (%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L230
	move.l (%a1),%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L230
	moveq #4,%d2
	cmp.l %d0,%d2
	jeq .L241
	moveq #4,%d2
	cmp.l %d1,%d2
	jeq .L215
	moveq #2,%d2
	cmp.l %d0,%d2
	jeq .L242
	move.l 4(%a0),%d0
	subq.l #2,%d1
	jeq .L236
	cmp.l 4(%a1),%d0
	jne .L236
	move.l 8(%a0),%d2
	move.l 8(%a1),%d1
	cmp.l %d2,%d1
	jlt .L236
	jgt .L234
	move.l 12(%a0),%a0
	move.l 12(%a1),%d1
	cmp.l %a0,%d1
	jcs .L236
	jhi .L234
.L231:
	moveq #0,%d0
	move.l (%sp)+,%d2
	rts
.L236:
	tst.l %d0
	jne .L232
.L230:
	moveq #1,%d0
.L244:
	move.l (%sp)+,%d2
	rts
.L241:
	move.l 4(%a0),%a0
	cmp.l %d1,%d2
	jeq .L243
	cmp.w #0,%a0
	jeq .L230
.L232:
	moveq #-1,%d0
	move.l (%sp)+,%d2
	rts
.L242:
	cmp.l %d1,%d2
	jeq .L231
.L215:
	tst.l 4(%a1)
	jeq .L232
	moveq #1,%d0
	jra .L244
.L234:
	tst.l %d0
	jeq .L232
	moveq #1,%d0
	jra .L244
.L243:
	move.l 4(%a1),%d0
	sub.l %a0,%d0
	move.l (%sp)+,%d2
	rts
	.size	___fpcmp_parts_f, .-___fpcmp_parts_f
	.align	2
	.globl	___cmpsf2
	.type	___cmpsf2, @function
___cmpsf2:
	link.w %fp,#-32
	movem.l #15360,-(%sp)
	move.l 8(%fp),%d1
	move.l 12(%fp),%d2
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,-28(%fp)
	tst.b %d3
	jne .L246
	tst.l %d0
	jne .L247
	moveq #2,%d0
	move.l %d0,-32(%fp)
.L248:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	move.l %d2,%d3
	add.l %d3,%d3
	subx.l %d3,%d3
	neg.l %d3
	move.l %d3,-12(%fp)
	tst.b %d1
	jne .L252
.L263:
	tst.l %d0
	jne .L253
	moveq #2,%d0
	move.l %d0,-16(%fp)
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L246:
	cmp.l #255,%d5
	jeq .L262
	moveq #-127,%d1
	add.l %d5,%d1
	move.l %d1,-24(%fp)
	moveq #3,%d3
	move.l %d3,-32(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-20(%fp)
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	move.l %d2,%d3
	add.l %d3,%d3
	subx.l %d3,%d3
	neg.l %d3
	move.l %d3,-12(%fp)
	tst.b %d1
	jeq .L263
.L252:
	cmp.l #255,%d4
	jeq .L264
	moveq #-127,%d3
	add.l %d4,%d3
	move.l %d3,-8(%fp)
	moveq #3,%d1
	move.l %d1,-16(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-4(%fp)
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L247:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-32(%fp)
	moveq #-126,%d1
.L249:
	add.l %d0,%d0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L249
	move.l %d1,-24(%fp)
	move.l %d0,-20(%fp)
	jra .L248
.L253:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-16(%fp)
	moveq #-127,%d1
.L255:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L255
	move.l %a0,-8(%fp)
	move.l %d0,-4(%fp)
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L262:
	tst.l %d0
	jne .L251
	moveq #4,%d3
	move.l %d3,-32(%fp)
	jra .L248
.L264:
	tst.l %d0
	jne .L257
	moveq #4,%d3
	move.l %d3,-16(%fp)
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L251:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d3
	and.l %d1,%d3
	move.l %d3,-32(%fp)
	move.l %d0,-20(%fp)
	jra .L248
.L257:
	clr.w %d2
	swap %d2
	lsr.w #4,%d2
	moveq #1,%d1
	and.l %d2,%d1
	move.l %d1,-16(%fp)
	move.l %d0,-4(%fp)
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
	.size	___cmpsf2, .-___cmpsf2
	.align	2
	.globl	___eqsf2
	.type	___eqsf2, @function
___eqsf2:
	link.w %fp,#-32
	movem.l #15360,-(%sp)
	move.l 8(%fp),%d1
	move.l 12(%fp),%d2
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,-28(%fp)
	tst.b %d3
	jne .L266
	tst.l %d0
	jne .L267
	moveq #2,%d0
	move.l %d0,-32(%fp)
	moveq #2,%d3
.L268:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jne .L273
.L287:
	tst.l %d0
	jne .L274
	moveq #2,%d0
	move.l %d0,-16(%fp)
.L275:
	moveq #1,%d0
	cmp.l %d3,%d0
	jcc .L278
.L283:
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L266:
	cmp.l #255,%d5
	jeq .L286
	moveq #-127,%d1
	add.l %d5,%d1
	move.l %d1,-24(%fp)
	moveq #3,%d1
	move.l %d1,-32(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-20(%fp)
	moveq #3,%d3
.L289:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jeq .L287
.L273:
	cmp.l #255,%d4
	jeq .L288
	moveq #-127,%d1
	add.l %d4,%d1
	move.l %d1,-8(%fp)
	moveq #3,%d1
	move.l %d1,-16(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-4(%fp)
	moveq #1,%d0
	cmp.l %d3,%d0
	jcs .L283
.L278:
	moveq #1,%d0
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L267:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-32(%fp)
	moveq #-127,%d1
.L269:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L269
	move.l %a0,-24(%fp)
	move.l %d0,-20(%fp)
	moveq #3,%d3
	jra .L289
.L274:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-16(%fp)
	moveq #-127,%d1
.L276:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L276
	move.l %a0,-8(%fp)
	move.l %d0,-4(%fp)
	jra .L275
.L286:
	tst.l %d0
	jne .L271
	moveq #4,%d0
	move.l %d0,-32(%fp)
	moveq #4,%d3
	jra .L268
.L288:
	tst.l %d0
	jne .L278
	moveq #4,%d0
	move.l %d0,-16(%fp)
	jra .L275
.L271:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d3
	and.l %d1,%d3
	move.l %d3,-32(%fp)
	move.l %d0,-20(%fp)
	jra .L268
	.size	___eqsf2, .-___eqsf2
	.align	2
	.globl	___nesf2
	.type	___nesf2, @function
___nesf2:
	link.w %fp,#-32
	movem.l #15360,-(%sp)
	move.l 8(%fp),%d1
	move.l 12(%fp),%d2
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,-28(%fp)
	tst.b %d3
	jne .L291
	tst.l %d0
	jne .L292
	moveq #2,%d0
	move.l %d0,-32(%fp)
	moveq #2,%d3
.L293:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jne .L298
.L312:
	tst.l %d0
	jne .L299
	moveq #2,%d0
	move.l %d0,-16(%fp)
.L300:
	moveq #1,%d0
	cmp.l %d3,%d0
	jcc .L303
.L308:
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L291:
	cmp.l #255,%d5
	jeq .L311
	moveq #-127,%d1
	add.l %d5,%d1
	move.l %d1,-24(%fp)
	moveq #3,%d1
	move.l %d1,-32(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-20(%fp)
	moveq #3,%d3
.L314:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jeq .L312
.L298:
	cmp.l #255,%d4
	jeq .L313
	moveq #-127,%d1
	add.l %d4,%d1
	move.l %d1,-8(%fp)
	moveq #3,%d1
	move.l %d1,-16(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-4(%fp)
	moveq #1,%d0
	cmp.l %d3,%d0
	jcs .L308
.L303:
	moveq #1,%d0
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L292:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-32(%fp)
	moveq #-127,%d1
.L294:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L294
	move.l %a0,-24(%fp)
	move.l %d0,-20(%fp)
	moveq #3,%d3
	jra .L314
.L299:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-16(%fp)
	moveq #-127,%d1
.L301:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L301
	move.l %a0,-8(%fp)
	move.l %d0,-4(%fp)
	jra .L300
.L311:
	tst.l %d0
	jne .L296
	moveq #4,%d0
	move.l %d0,-32(%fp)
	moveq #4,%d3
	jra .L293
.L313:
	tst.l %d0
	jne .L303
	moveq #4,%d0
	move.l %d0,-16(%fp)
	jra .L300
.L296:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d3
	and.l %d1,%d3
	move.l %d3,-32(%fp)
	move.l %d0,-20(%fp)
	jra .L293
	.size	___nesf2, .-___nesf2
	.align	2
	.globl	___gtsf2
	.type	___gtsf2, @function
___gtsf2:
	link.w %fp,#-32
	movem.l #15360,-(%sp)
	move.l 8(%fp),%d1
	move.l 12(%fp),%d2
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,-28(%fp)
	tst.b %d3
	jne .L316
	tst.l %d0
	jne .L317
	moveq #2,%d0
	move.l %d0,-32(%fp)
	moveq #2,%d3
.L318:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jne .L323
.L337:
	tst.l %d0
	jne .L324
	moveq #2,%d0
	move.l %d0,-16(%fp)
.L325:
	moveq #1,%d0
	cmp.l %d3,%d0
	jcc .L328
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L316:
	cmp.l #255,%d5
	jeq .L336
	moveq #-127,%d1
	add.l %d5,%d1
	move.l %d1,-24(%fp)
	moveq #3,%d1
	move.l %d1,-32(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-20(%fp)
	moveq #3,%d3
.L339:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jeq .L337
.L323:
	cmp.l #255,%d4
	jeq .L338
	moveq #-127,%d1
	add.l %d4,%d1
	move.l %d1,-8(%fp)
	moveq #3,%d1
	move.l %d1,-16(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-4(%fp)
	jra .L325
.L317:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-32(%fp)
	moveq #-127,%d1
.L319:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L319
	move.l %a0,-24(%fp)
	move.l %d0,-20(%fp)
	moveq #3,%d3
	jra .L339
.L324:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-16(%fp)
	moveq #-127,%d1
.L326:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L326
	move.l %a0,-8(%fp)
	move.l %d0,-4(%fp)
	jra .L325
.L336:
	tst.l %d0
	jne .L321
	moveq #4,%d0
	move.l %d0,-32(%fp)
	moveq #4,%d3
	jra .L318
.L338:
	tst.l %d0
	jne .L328
	moveq #4,%d0
	move.l %d0,-16(%fp)
	jra .L325
.L321:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d3
	and.l %d1,%d3
	move.l %d3,-32(%fp)
	move.l %d0,-20(%fp)
	jra .L318
.L328:
	moveq #-1,%d0
	movem.l -48(%fp),#60
	unlk %fp
	rts
	.size	___gtsf2, .-___gtsf2
	.align	2
	.globl	___gesf2
	.type	___gesf2, @function
___gesf2:
	link.w %fp,#-32
	movem.l #15360,-(%sp)
	move.l 8(%fp),%d1
	move.l 12(%fp),%d2
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,-28(%fp)
	tst.b %d3
	jne .L341
	tst.l %d0
	jne .L342
	moveq #2,%d0
	move.l %d0,-32(%fp)
	moveq #2,%d3
.L343:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jne .L348
.L362:
	tst.l %d0
	jne .L349
	moveq #2,%d0
	move.l %d0,-16(%fp)
.L350:
	moveq #1,%d0
	cmp.l %d3,%d0
	jcc .L353
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L341:
	cmp.l #255,%d5
	jeq .L361
	moveq #-127,%d1
	add.l %d5,%d1
	move.l %d1,-24(%fp)
	moveq #3,%d1
	move.l %d1,-32(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-20(%fp)
	moveq #3,%d3
.L364:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jeq .L362
.L348:
	cmp.l #255,%d4
	jeq .L363
	moveq #-127,%d1
	add.l %d4,%d1
	move.l %d1,-8(%fp)
	moveq #3,%d1
	move.l %d1,-16(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-4(%fp)
	jra .L350
.L342:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-32(%fp)
	moveq #-127,%d1
.L344:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L344
	move.l %a0,-24(%fp)
	move.l %d0,-20(%fp)
	moveq #3,%d3
	jra .L364
.L349:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-16(%fp)
	moveq #-127,%d1
.L351:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L351
	move.l %a0,-8(%fp)
	move.l %d0,-4(%fp)
	jra .L350
.L361:
	tst.l %d0
	jne .L346
	moveq #4,%d0
	move.l %d0,-32(%fp)
	moveq #4,%d3
	jra .L343
.L363:
	tst.l %d0
	jne .L353
	moveq #4,%d0
	move.l %d0,-16(%fp)
	jra .L350
.L346:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d3
	and.l %d1,%d3
	move.l %d3,-32(%fp)
	move.l %d0,-20(%fp)
	jra .L343
.L353:
	moveq #-1,%d0
	movem.l -48(%fp),#60
	unlk %fp
	rts
	.size	___gesf2, .-___gesf2
	.align	2
	.globl	___ltsf2
	.type	___ltsf2, @function
___ltsf2:
	link.w %fp,#-32
	movem.l #15360,-(%sp)
	move.l 8(%fp),%d1
	move.l 12(%fp),%d2
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,-28(%fp)
	tst.b %d3
	jne .L366
	tst.l %d0
	jne .L367
	moveq #2,%d0
	move.l %d0,-32(%fp)
	moveq #2,%d3
.L368:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jne .L373
.L387:
	tst.l %d0
	jne .L374
	moveq #2,%d0
	move.l %d0,-16(%fp)
.L375:
	moveq #1,%d0
	cmp.l %d3,%d0
	jcc .L378
.L383:
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L366:
	cmp.l #255,%d5
	jeq .L386
	moveq #-127,%d1
	add.l %d5,%d1
	move.l %d1,-24(%fp)
	moveq #3,%d1
	move.l %d1,-32(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-20(%fp)
	moveq #3,%d3
.L389:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jeq .L387
.L373:
	cmp.l #255,%d4
	jeq .L388
	moveq #-127,%d1
	add.l %d4,%d1
	move.l %d1,-8(%fp)
	moveq #3,%d1
	move.l %d1,-16(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-4(%fp)
	moveq #1,%d0
	cmp.l %d3,%d0
	jcs .L383
.L378:
	moveq #1,%d0
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L367:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-32(%fp)
	moveq #-127,%d1
.L369:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L369
	move.l %a0,-24(%fp)
	move.l %d0,-20(%fp)
	moveq #3,%d3
	jra .L389
.L374:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-16(%fp)
	moveq #-127,%d1
.L376:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L376
	move.l %a0,-8(%fp)
	move.l %d0,-4(%fp)
	jra .L375
.L386:
	tst.l %d0
	jne .L371
	moveq #4,%d0
	move.l %d0,-32(%fp)
	moveq #4,%d3
	jra .L368
.L388:
	tst.l %d0
	jne .L378
	moveq #4,%d0
	move.l %d0,-16(%fp)
	jra .L375
.L371:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d3
	and.l %d1,%d3
	move.l %d3,-32(%fp)
	move.l %d0,-20(%fp)
	jra .L368
	.size	___ltsf2, .-___ltsf2
	.align	2
	.globl	___lesf2
	.type	___lesf2, @function
___lesf2:
	link.w %fp,#-32
	movem.l #15360,-(%sp)
	move.l 8(%fp),%d1
	move.l 12(%fp),%d2
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d5
	not.b %d5
	and.l %d3,%d5
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,-28(%fp)
	tst.b %d3
	jne .L391
	tst.l %d0
	jne .L392
	moveq #2,%d0
	move.l %d0,-32(%fp)
	moveq #2,%d3
.L393:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jne .L398
.L412:
	tst.l %d0
	jne .L399
	moveq #2,%d0
	move.l %d0,-16(%fp)
.L400:
	moveq #1,%d0
	cmp.l %d3,%d0
	jcc .L403
.L408:
	pea -16(%fp)
	pea -32(%fp)
	jsr ___fpcmp_parts_f
	addq.l #8,%sp
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L391:
	cmp.l #255,%d5
	jeq .L411
	moveq #-127,%d1
	add.l %d5,%d1
	move.l %d1,-24(%fp)
	moveq #3,%d1
	move.l %d1,-32(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-20(%fp)
	moveq #3,%d3
.L414:
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d1
	clr.w %d1
	swap %d1
	lsr.w #7,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d1,%d4
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	move.l %d2,-12(%fp)
	tst.b %d1
	jeq .L412
.L398:
	cmp.l #255,%d4
	jeq .L413
	moveq #-127,%d1
	add.l %d4,%d1
	move.l %d1,-8(%fp)
	moveq #3,%d1
	move.l %d1,-16(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-4(%fp)
	moveq #1,%d0
	cmp.l %d3,%d0
	jcs .L408
.L403:
	moveq #1,%d0
	movem.l -48(%fp),#60
	unlk %fp
	rts
.L392:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-32(%fp)
	moveq #-127,%d1
.L394:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L394
	move.l %a0,-24(%fp)
	move.l %d0,-20(%fp)
	moveq #3,%d3
	jra .L414
.L399:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-16(%fp)
	moveq #-127,%d1
.L401:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L401
	move.l %a0,-8(%fp)
	move.l %d0,-4(%fp)
	jra .L400
.L411:
	tst.l %d0
	jne .L396
	moveq #4,%d0
	move.l %d0,-32(%fp)
	moveq #4,%d3
	jra .L393
.L413:
	tst.l %d0
	jne .L403
	moveq #4,%d0
	move.l %d0,-16(%fp)
	jra .L400
.L396:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d3
	and.l %d1,%d3
	move.l %d3,-32(%fp)
	move.l %d0,-20(%fp)
	jra .L393
	.size	___lesf2, .-___lesf2
	.align	2
	.globl	___floatsisf
	.type	___floatsisf, @function
___floatsisf:
	link.w %fp,#-16
	move.l 8(%fp),%d0
	moveq #3,%d1
	move.l %d1,-16(%fp)
	move.l %d0,%d1
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.l %d1,-12(%fp)
	tst.l %d0
	jne .L416
	moveq #2,%d0
	move.l %d0,-16(%fp)
	pea -16(%fp)
	jsr ___pack_f
	addq.l #4,%sp
.L415:
	unlk %fp
	rts
.L416:
	moveq #30,%d1
	move.l %d1,-8(%fp)
	tst.l %d0
	jge .L420
	cmp.l #-2147483648,%d0
	jeq .L422
	neg.l %d0
.L420:
	moveq #29,%d1
	cmp.l #1073741823,%d0
	jhi .L428
.L421:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L421
	move.l %d0,-4(%fp)
	move.l %a0,-8(%fp)
	pea -16(%fp)
	jsr ___pack_f
	addq.l #4,%sp
	jra .L415
.L422:
	move.l #0xcf000000,%d0
	unlk %fp
	rts
.L428:
	move.l %d0,-4(%fp)
	pea -16(%fp)
	jsr ___pack_f
	addq.l #4,%sp
	jra .L415
	.size	___floatsisf, .-___floatsisf
	.align	2
	.globl	___fixsfsi
	.type	___fixsfsi, @function
___fixsfsi:
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%d2
	move.l %d2,%d0
	and.l #8388607,%d0
	move.l %d2,%d3
	clr.w %d3
	swap %d3
	lsr.w #7,%d3
	moveq #0,%d1
	not.b %d1
	and.l %d3,%d1
	add.l %d2,%d2
	subx.l %d2,%d2
	neg.l %d2
	tst.b %d3
	jne .L430
	tst.l %d0
	jne .L453
.L439:
	moveq #0,%d0
.L429:
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L430:
	cmp.l #255,%d1
	jeq .L454
	move.w #-127,%a0
	add.l %d1,%a0
	lsl.l #7,%d0
	bset #30,%d0
.L433:
	cmp.w #0,%a0
	jlt .L439
	moveq #30,%d1
	cmp.l %a0,%d1
	jlt .L449
	moveq #30,%d1
	sub.l %a0,%d1
	lsr.l %d1,%d0
	tst.l %d2
	jeq .L429
	neg.l %d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
.L453:
	lsl.l #7,%d0
	moveq #-127,%d1
.L432:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jhi .L433
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L432
	jra .L433
.L454:
	tst.l %d0
	jne .L439
.L449:
	move.l #2147483647,%d0
	tst.l %d2
	jeq .L429
	move.l #-2147483648,%d0
	move.l (%sp)+,%d2
	move.l (%sp)+,%d3
	rts
	.size	___fixsfsi, .-___fixsfsi
	.align	2
	.globl	___negsf2
	.type	___negsf2, @function
___negsf2:
	link.w %fp,#-16
	movem.l #14336,-(%sp)
	move.l 8(%fp),%d1
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d2
	clr.w %d2
	swap %d2
	lsr.w #7,%d2
	moveq #0,%d4
	not.b %d4
	and.l %d2,%d4
	move.l %d1,%d3
	add.l %d3,%d3
	subx.l %d3,%d3
	neg.l %d3
	tst.b %d2
	jne .L456
	tst.l %d0
	jne .L457
	moveq #2,%d0
	move.l %d0,-16(%fp)
	eor.w #1,%d3
	move.l %d3,-12(%fp)
	pea -16(%fp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l -28(%fp),#28
	unlk %fp
	rts
.L456:
	cmp.l #255,%d4
	jeq .L465
	moveq #-127,%d1
	add.l %d4,%d1
	move.l %d1,-8(%fp)
	moveq #3,%d2
	move.l %d2,-16(%fp)
	lsl.l #7,%d0
	bset #30,%d0
	move.l %d0,-4(%fp)
	eor.w #1,%d3
	move.l %d3,-12(%fp)
	pea -16(%fp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l -28(%fp),#28
	unlk %fp
	rts
.L457:
	lsl.l #7,%d0
	moveq #3,%d1
	move.l %d1,-16(%fp)
	moveq #-127,%d1
.L459:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L459
	move.l %a0,-8(%fp)
	move.l %d0,-4(%fp)
	eor.w #1,%d3
	move.l %d3,-12(%fp)
	pea -16(%fp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l -28(%fp),#28
	unlk %fp
	rts
.L465:
	tst.l %d0
	jne .L461
	moveq #4,%d2
	move.l %d2,-16(%fp)
	eor.w #1,%d3
	move.l %d3,-12(%fp)
	pea -16(%fp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l -28(%fp),#28
	unlk %fp
	rts
.L461:
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d2
	and.l %d1,%d2
	move.l %d2,-16(%fp)
	move.l %d0,-4(%fp)
	eor.w #1,%d3
	move.l %d3,-12(%fp)
	pea -16(%fp)
	jsr ___pack_f
	addq.l #4,%sp
	movem.l -28(%fp),#28
	unlk %fp
	rts
	.size	___negsf2, .-___negsf2
	.align	2
	.globl	___make_fp
	.type	___make_fp, @function
___make_fp:
	link.w %fp,#-16
	move.l 8(%fp),-16(%fp)
	move.l 12(%fp),-12(%fp)
	move.l 16(%fp),-8(%fp)
	move.l 20(%fp),-4(%fp)
	pea -16(%fp)
	jsr ___pack_f
	addq.l #4,%sp
	unlk %fp
	rts
	.size	___make_fp, .-___make_fp
	.align	2
	.globl	___extendsfdf2
	.type	___extendsfdf2, @function
___extendsfdf2:
	movem.l #15360,-(%sp)
	move.l 20(%sp),%d1
	move.l %d1,%d0
	and.l #8388607,%d0
	move.l %d1,%d2
	clr.w %d2
	swap %d2
	lsr.w #7,%d2
	moveq #0,%d3
	not.b %d3
	and.l %d2,%d3
	move.l %d1,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	tst.b %d2
	jne .L469
	tst.l %d0
	jne .L480
	moveq #2,%d1
	move.l %d0,%d2
	lsr.l #2,%d2
	move.l %d0,%d3
	moveq #30,%d5
	lsl.l %d5,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-(%sp)
	move.l %d4,-(%sp)
	move.l %d1,-(%sp)
	jsr ___make_dp
	lea (20,%sp),%sp
	movem.l (%sp)+,#60
	rts
.L469:
	cmp.l #255,%d3
	jeq .L481
	move.w #-127,%a0
	add.l %d3,%a0
	lsl.l #7,%d0
	bset #30,%d0
.L476:
	moveq #3,%d1
	move.l %d0,%d2
	lsr.l #2,%d2
	move.l %d0,%d3
	moveq #30,%d5
	lsl.l %d5,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-(%sp)
	move.l %d4,-(%sp)
	move.l %d1,-(%sp)
	jsr ___make_dp
	lea (20,%sp),%sp
	movem.l (%sp)+,#60
	rts
.L480:
	lsl.l #7,%d0
	moveq #-127,%d1
.L471:
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jhi .L476
	add.l %d0,%d0
	move.l %d1,%a0
	subq.l #1,%d1
	cmp.l #1073741823,%d0
	jls .L471
	jra .L476
.L481:
	tst.l %d0
	jeq .L474
	clr.w %d1
	swap %d1
	lsr.w #4,%d1
	moveq #1,%d2
	and.l %d2,%d1
	move.l %d0,%d2
	lsr.l #2,%d2
	move.l %d0,%d3
	moveq #30,%d5
	lsl.l %d5,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-(%sp)
	move.l %d4,-(%sp)
	move.l %d1,-(%sp)
	jsr ___make_dp
	lea (20,%sp),%sp
	movem.l (%sp)+,#60
	rts
.L474:
	moveq #4,%d1
	move.l %d0,%d2
	lsr.l #2,%d2
	move.l %d0,%d3
	moveq #30,%d5
	lsl.l %d5,%d3
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a0,-(%sp)
	move.l %d4,-(%sp)
	move.l %d1,-(%sp)
	jsr ___make_dp
	lea (20,%sp),%sp
	movem.l (%sp)+,#60
	rts
	.size	___extendsfdf2, .-___extendsfdf2
	.lcomm _thenan.0,16
	.ident	"GCC: (GNU) 12.2.0"
