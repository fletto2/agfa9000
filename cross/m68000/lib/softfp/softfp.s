#NO_APP
	.file	"fp295_noinc.c"
	.text
	.align	2
	.type	__fpadd_parts, @function
__fpadd_parts:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
	move.l 44(%sp),%a0
	move.l 48(%sp),%a1
	move.l (%a2),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L25
	move.l (%a0),%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L26
	moveq #4,%d6
	cmp.l %d0,%d6
	jeq .L36
	moveq #4,%d2
	cmp.l %d1,%d2
	jeq .L26
	moveq #2,%d6
	cmp.l %d1,%d6
	jeq .L37
	subq.l #2,%d0
	jeq .L26
	move.l 8(%a2),%d1
	move.l 8(%a0),%d0
	move.l 12(%a2),%d4
	move.l 16(%a2),%d5
	move.l 12(%a0),%d2
	move.l 16(%a0),%d3
	move.l %d1,%d6
	sub.l %d0,%d6
	jmi .L38
.L6:
	moveq #63,%d7
	cmp.l %d6,%d7
	jlt .L7
	cmp.l %d1,%d0
	jge .L8
.L9:
	addq.l #1,%d0
	moveq #1,%d6
	and.l %d3,%d6
	move.l %d6,%a3
	move.l %d2,%d6
	move.l %d3,%d7
	lsr.l #1,%d6
	roxr.l #1,%d7
	move.l %d6,%d2
	move.l %a3,%d3
	or.l %d7,%d3
	cmp.l %d1,%d0
	jne .L9
.L10:
	move.l 4(%a2),%d0
	cmp.l 4(%a0),%d0
	jeq .L12
	tst.l %d0
	jeq .L13
	move.l %d2,%d6
	move.l %d3,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
.L14:
	move.l %d6,%d2
	move.l %d7,%d3
	tst.l %d6
	jlt .L15
	moveq #0,%d0
	move.l %d0,4(%a1)
	move.l %d1,8(%a1)
	subq.l #1,%d1
	moveq #-1,%d4
	moveq #-1,%d5
	add.l %d3,%d5
	addx.l %d2,%d4
	move.l #268435455,%d6
	moveq #-2,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcs .L32
.L19:
	add.l %d3,%d3
	addx.l %d2,%d2
	move.l %d1,%d0
	subq.l #1,%d1
	moveq #-1,%d4
	moveq #-1,%d5
	add.l %d3,%d5
	addx.l %d2,%d4
	move.l #268435455,%d6
	moveq #-2,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcc .L19
	move.l %d2,12(%a1)
	move.l %d3,16(%a1)
	move.l %d0,8(%a1)
	moveq #3,%d7
	move.l %d7,(%a1)
.L5:
	move.l %a1,%d0
.L1:
	movem.l (%sp)+,#7420
	rts
.L37:
	cmp.l %d0,%d6
	jeq .L39
.L25:
	move.l %a2,%d0
	movem.l (%sp)+,#7420
	rts
.L26:
	move.l %a0,%d0
	movem.l (%sp)+,#7420
	rts
.L36:
	cmp.l %d1,%d6
	jne .L25
	move.l 4(%a2),%d7
	cmp.l 4(%a0),%d7
	jeq .L25
	move.l #_thenan.0,%d0
	movem.l (%sp)+,#7420
	rts
.L38:
	move.l %d0,%d6
	sub.l %d1,%d6
	jra .L6
.L8:
	cmp.l %d1,%d0
	jle .L10
.L11:
	addq.l #1,%d1
	moveq #1,%d7
	and.l %d5,%d7
	move.l %d7,%a3
	move.l %d4,%d6
	move.l %d5,%d7
	lsr.l #1,%d6
	roxr.l #1,%d7
	move.l %d6,%d4
	move.l %a3,%d5
	or.l %d7,%d5
	cmp.l %d0,%d1
	jeq .L10
	addq.l #1,%d1
	moveq #1,%d7
	and.l %d5,%d7
	move.l %d7,%a3
	move.l %d4,%d6
	move.l %d5,%d7
	lsr.l #1,%d6
	roxr.l #1,%d7
	move.l %d6,%d4
	move.l %a3,%d5
	or.l %d7,%d5
	cmp.l %d0,%d1
	jne .L11
	jra .L10
.L7:
	cmp.l %d1,%d0
	jge .L40
	clr.l %d2
	clr.l %d3
	jra .L10
.L12:
	move.l %d0,4(%a1)
	move.l %d1,8(%a1)
	add.l %d5,%d3
	addx.l %d4,%d2
.L32:
	move.l %d2,12(%a1)
	move.l %d3,16(%a1)
	moveq #3,%d0
	move.l %d0,(%a1)
	move.l #536870911,%d6
	moveq #-1,%d7
	sub.l %d3,%d7
	subx.l %d2,%d6
	jcc .L5
	moveq #1,%d0
	and.l %d3,%d0
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l %d2,12(%a1)
	or.l %d3,%d0
	move.l %d0,16(%a1)
	addq.l #1,8(%a1)
	move.l %a1,%d0
	jra .L1
.L13:
	move.l %d4,%d6
	move.l %d5,%d7
	sub.l %d3,%d7
	subx.l %d2,%d6
	jra .L14
.L40:
	move.l %d0,%d1
	clr.l %d4
	clr.l %d5
	jra .L10
.L39:
	move.l %a1,%a3
	move.l %d6,(%a3)+
	lea (4,%a2),%a4
	move.l (%a4)+,(%a3)+
	move.l (%a4)+,(%a3)+
	move.l (%a4)+,(%a3)+
	move.l (%a4),(%a3)
	move.l 4(%a2),%d7
	and.l 4(%a0),%d7
	move.l %d7,4(%a1)
	move.l %a1,%d0
	jra .L1
.L15:
	neg.l %d3
	negx.l %d2
	moveq #1,%d0
	move.l %d0,4(%a1)
	move.l %d1,8(%a1)
	subq.l #1,%d1
	moveq #-1,%d4
	moveq #-1,%d5
	add.l %d3,%d5
	addx.l %d2,%d4
	move.l #268435455,%d6
	moveq #-2,%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jcc .L19
	jra .L32
	.size	__fpadd_parts, .-__fpadd_parts
	.align	2
	.globl	___pack_d
	.type	___pack_d, @function
___pack_d:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a0
	move.l 12(%a0),%d0
	move.l 16(%a0),%d1
	move.l 4(%a0),%d3
	move.l (%a0),%a1
	moveq #1,%d2
	cmp.l %a1,%d2
	jcc .L62
	moveq #4,%d4
	cmp.l %a1,%d4
	jeq .L56
	moveq #2,%d5
	cmp.l %a1,%d5
	jeq .L53
	move.l %d0,%d6
	or.l %d1,%d6
	jeq .L54
	move.l 8(%a0),%d2
	cmp.l #-1022,%d2
	jge .L44
	move.w #-1022,%a0
	sub.l %d2,%a0
	moveq #56,%d7
	cmp.l %a0,%d7
	jlt .L55
	lea (-32,%a0),%a1
	cmp.w #0,%a1
	jlt .L46
	move.l %d0,%d5
	move.l %a1,%d2
	lsr.l %d2,%d5
	moveq #0,%d4
	move.b %d4,%d5
	lsr.l #8,%d4
	ror.l #8,%d5
	move.l %d4,%d0
	and.l #1048575,%d0
	move.l %d5,%d1
.L54:
	moveq #0,%d2
.L43:
	moveq #31,%d7
	lsl.l %d7,%d3
	or.l %d2,%d0
	move.l %d3,%d2
	or.l %d0,%d2
	move.l %d2,%d0
	movem.l (%sp)+,#252
	rts
.L44:
	cmp.l #1023,%d2
	jle .L63
.L56:
	move.l #2146435072,%d2
	clr.l %d0
	clr.l %d1
	moveq #31,%d7
	lsl.l %d7,%d3
	or.l %d2,%d0
	move.l %d3,%d2
	or.l %d0,%d2
	move.l %d2,%d0
	movem.l (%sp)+,#252
	rts
.L62:
	move.l %d0,%d2
	and.l #1048575,%d2
	move.l %d2,%d0
	bset #19,%d0
	move.l #2146435072,%d2
	moveq #31,%d7
	lsl.l %d7,%d3
	or.l %d2,%d0
	move.l %d3,%d2
	or.l %d0,%d2
	move.l %d2,%d0
	movem.l (%sp)+,#252
	rts
.L53:
	moveq #0,%d2
	clr.l %d0
	clr.l %d1
	moveq #31,%d7
	lsl.l %d7,%d3
	or.l %d2,%d0
	move.l %d3,%d2
	or.l %d0,%d2
	move.l %d2,%d0
	movem.l (%sp)+,#252
	rts
.L63:
	clr.l %d4
	clr.l %d5
	moveq #0,%d5
	not.b %d5
	and.l %d1,%d5
	clr.l %d6
	moveq #127,%d7
	not.b %d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jeq .L64
	clr.l %d5
	add.l #127,%d1
	addx.l %d5,%d0
.L49:
	move.l #536870911,%d6
	moveq #-1,%d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	jcs .L50
	add.l #1023,%d2
	move.l %d0,%d4
	move.l %d1,%d5
	move.b %d0,%d5
	lsr.l #8,%d4
	ror.l #8,%d5
	move.l %d4,%d0
	and.l #1048575,%d0
	move.l %d5,%d1
	lsl.w #4,%d2
	swap %d2
	clr.w %d2
.L65:
	moveq #31,%d7
	lsl.l %d7,%d3
	or.l %d2,%d0
	move.l %d3,%d2
	or.l %d0,%d2
	move.l %d2,%d0
	movem.l (%sp)+,#252
	rts
.L55:
	clr.l %d0
	clr.l %d1
	moveq #0,%d2
	jra .L43
.L50:
	lsr.l #1,%d0
	roxr.l #1,%d1
	add.l #1024,%d2
	move.l %d0,%d4
	move.l %d1,%d5
	move.b %d0,%d5
	lsr.l #8,%d4
	ror.l #8,%d5
	move.l %d4,%d0
	and.l #1048575,%d0
	move.l %d5,%d1
	lsl.w #4,%d2
	swap %d2
	clr.w %d2
	jra .L65
.L46:
	moveq #31,%d4
	sub.l %a0,%d4
	move.l %d0,%d2
	add.l %d2,%d2
	lsl.l %d4,%d2
	move.l %d1,%d5
	move.l %a0,%d6
	lsr.l %d6,%d5
	or.l %d2,%d5
	move.l %d0,%d4
	lsr.l %d6,%d4
	move.b %d4,%d5
	lsr.l #8,%d4
	ror.l #8,%d5
	move.l %d4,%d0
	and.l #1048575,%d0
	move.l %d5,%d1
	jra .L54
.L64:
	clr.l %d4
	clr.l %d5
	move.l %d1,%d5
	and.l #256,%d5
	move.l %d4,%d7
	or.l %d5,%d7
	jeq .L49
	clr.l %d4
	add.l #128,%d1
	addx.l %d4,%d0
	jra .L49
	.size	___pack_d, .-___pack_d
	.align	2
	.globl	___unpack_d
	.type	___unpack_d, @function
___unpack_d:
	movem.l #14336,-(%sp)
	move.l 16(%sp),%a0
	move.l 20(%sp),%a1
	move.l (%a0),%d3
	move.l %d3,%d0
	and.l #1048575,%d0
	move.l 4(%a0),%d1
	move.l %d3,%d2
	clr.w %d2
	swap %d2
	lsr.w #4,%d2
	and.l #2047,%d2
	move.l %d3,%d4
	add.l %d4,%d4
	subx.l %d4,%d4
	neg.l %d4
	move.l %d4,4(%a1)
	tst.l %d2
	jne .L67
	move.l %d0,%d2
	or.l %d1,%d2
	jne .L68
	moveq #2,%d3
	move.l %d3,(%a1)
	movem.l (%sp)+,#28
	rts
.L67:
	cmp.l #2047,%d2
	jeq .L76
	add.l #-1023,%d2
	move.l %d2,8(%a1)
	moveq #3,%d3
	move.l %d3,(%a1)
	rol.l #8,%d0
	rol.l #8,%d1
	move.b %d1,%d0
	clr.b %d1
	move.l %d0,%d4
	bset #28,%d4
	move.l %d4,12(%a1)
	move.l %d1,16(%a1)
	movem.l (%sp)+,#28
	rts
.L68:
	rol.l #8,%d0
	rol.l #8,%d1
	move.b %d1,%d0
	clr.b %d1
	moveq #3,%d4
	move.l %d4,(%a1)
	move.w #-1023,%a0
.L70:
	add.l %d1,%d1
	addx.l %d0,%d0
	move.l %a0,%d2
	subq.l #1,%a0
	move.l #268435455,%d3
	moveq #-1,%d4
	sub.l %d1,%d4
	subx.l %d0,%d3
	jcc .L70
	move.l %d2,8(%a1)
	move.l %d0,12(%a1)
	move.l %d1,16(%a1)
	movem.l (%sp)+,#28
	rts
.L76:
	move.l %d0,%d4
	or.l %d1,%d4
	jne .L72
	moveq #4,%d0
	move.l %d0,(%a1)
	movem.l (%sp)+,#28
	rts
.L72:
	clr.w %d3
	swap %d3
	lsr.w #3,%d3
	moveq #1,%d2
	and.l %d3,%d2
	move.l %d2,(%a1)
	move.l %d0,12(%a1)
	move.l %d1,16(%a1)
	movem.l (%sp)+,#28
	rts
	.size	___unpack_d, .-___unpack_d
	.align	2
	.globl	___adddf3
	.type	___adddf3, @function
___adddf3:
	link.w %fp,#-60
	movem.l #56,-(%sp)
	lea (-60,%fp),%a2
	move.l %a2,-(%sp)
	pea 8(%fp)
	lea ___unpack_d,%a4
	jsr (%a4)
	lea (-40,%fp),%a3
	move.l %a3,-(%sp)
	pea 16(%fp)
	jsr (%a4)
	pea -20(%fp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_d
	lea (32,%sp),%sp
	movem.l -72(%fp),#7168
	unlk %fp
	rts
	.size	___adddf3, .-___adddf3
	.align	2
	.globl	___subdf3
	.type	___subdf3, @function
___subdf3:
	link.w %fp,#-60
	movem.l #56,-(%sp)
	lea (-60,%fp),%a2
	move.l %a2,-(%sp)
	pea 8(%fp)
	lea ___unpack_d,%a4
	jsr (%a4)
	lea (-40,%fp),%a3
	move.l %a3,-(%sp)
	pea 16(%fp)
	jsr (%a4)
	moveq #1,%d0
	eor.l %d0,-36(%fp)
	pea -20(%fp)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	jsr __fpadd_parts
	move.l %d0,-(%sp)
	jsr ___pack_d
	lea (32,%sp),%sp
	movem.l -72(%fp),#7168
	unlk %fp
	rts
	.size	___subdf3, .-___subdf3
	.globl	___muldi3
	.align	2
	.globl	___muldf3
	.type	___muldf3, @function
___muldf3:
	link.w %fp,#-84
	movem.l #16188,-(%sp)
	pea -60(%fp)
	pea 8(%fp)
	lea ___unpack_d,%a2
	jsr (%a2)
	lea (-40,%fp),%a3
	move.l %a3,-(%sp)
	pea 16(%fp)
	jsr (%a2)
	move.l -60(%fp),%d0
	lea (16,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L87
	move.l -40(%fp),%d1
	moveq #1,%d7
	cmp.l %d1,%d7
	jcc .L89
	moveq #4,%d2
	cmp.l %d0,%d2
	jeq .L116
	moveq #4,%d7
	cmp.l %d1,%d7
	jeq .L117
	move.l -56(%fp),%d6
	cmp.l -36(%fp),%d6
	sne %d2
	ext.w %d2
	move.w %d2,%a2
	move.l %a2,%d7
	neg.l %d7
	move.l %d7,%a2
	moveq #2,%d2
	cmp.l %d0,%d2
	jeq .L90
	cmp.l %d1,%d2
	jeq .L85
	clr.l %d4
	clr.l %d5
	move.l -44(%fp),%d5
	move.l -48(%fp),%a5
	sub.l %a4,%a4
	sub.l %a0,%a0
	sub.l %a1,%a1
	move.l -24(%fp),%a1
	move.l -28(%fp),%d3
	moveq #0,%d2
	lea ___muldi3,%a3
	move.l %a1,-(%sp)
	move.l %a0,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	move.l %a0,-72(%fp)
	move.l %a1,-76(%fp)
	jsr (%a3)
	lea (16,%sp),%sp
	move.l %d0,-68(%fp)
	move.l %d1,-64(%fp)
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %d5,-(%sp)
	move.l %d4,-(%sp)
	jsr (%a3)
	lea (16,%sp),%sp
	move.l %d0,%d4
	move.l %d1,%d5
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l %a5,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (16,%sp),%sp
	move.l %d0,%d2
	move.l %d1,%d3
	move.l -72(%fp),%a0
	move.l -76(%fp),%a1
	move.l %a1,-(%sp)
	move.l %a0,-(%sp)
	move.l %a5,-(%sp)
	move.l %a4,-(%sp)
	jsr (%a3)
	lea (16,%sp),%sp
	move.l %d0,%d6
	move.l %d1,%d7
	add.l %d5,%d7
	addx.l %d4,%d6
	move.l %d6,%a0
	move.l %d7,%a1
	cmp.l %d6,%d4
	jne .L122
	cmp.l %d7,%d5
.L122:
	shi %d0
	move.b %d0,%d1
	ext.w %d1
	ext.l %d1
	move.l %d1,%d0
	smi %d0
	neg.l %d1
	negx.l %d0
	move.l %d1,%d0
	moveq #0,%d1
	move.l -68(%fp),%d4
	move.l -64(%fp),%d5
	add.l %d7,%d4
	move.l -68(%fp),%d6
	move.l -64(%fp),%d7
	sub.l %d5,%d7
	subx.l %d4,%d6
	jls .L92
	clr.l %d7
	addq.l #1,%d1
	addx.l %d7,%d0
.L92:
	add.l %a0,%d3
	negx.l %d2
	neg.l %d2
	add.l %d1,%d3
	addx.l %d0,%d2
	move.l -52(%fp),%d0
	add.l -32(%fp),%d0
	move.l %a2,-16(%fp)
	addq.l #4,%d0
	move.l %d0,-12(%fp)
	move.l #536870911,%d6
	moveq #-1,%d7
	sub.l %d3,%d7
	subx.l %d2,%d6
	jcc .L93
	move.l %d0,%a2
.L95:
	addq.l #1,%a2
	moveq #0,%d6
	moveq #1,%d7
	and.l %d3,%d7
	move.l %d6,%d0
	or.l %d7,%d0
	jeq .L94
	move.l %d4,%d0
	move.l %d5,%d1
	lsr.l #1,%d0
	roxr.l #1,%d1
	move.l %d0,%a0
	move.l %d1,%a1
	move.l %d0,%d4
	bset #31,%d4
	move.l %a1,%d5
.L94:
	lsr.l #1,%d2
	roxr.l #1,%d3
	move.l #536870911,%d0
	moveq #-1,%d1
	sub.l %d3,%d1
	subx.l %d2,%d0
	jcs .L95
	move.l %a2,-12(%fp)
.L96:
	clr.l %d0
	clr.l %d1
	moveq #0,%d1
	not.b %d1
	and.l %d3,%d1
	clr.l %d6
	moveq #127,%d7
	not.b %d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	jeq .L118
.L99:
	move.l %d2,-8(%fp)
	move.l %d3,-4(%fp)
	moveq #3,%d7
	move.l %d7,-20(%fp)
	lea (-20,%fp),%a3
.L83:
	move.l %a3,-(%sp)
	jsr ___pack_d
	addq.l #4,%sp
	movem.l -124(%fp),#15612
	unlk %fp
	rts
.L116:
	subq.l #2,%d1
	jeq .L102
.L87:
	move.l -56(%fp),%d2
	cmp.l -36(%fp),%d2
	sne %d0
	ext.w %d0
	move.w %d0,%a2
	move.l %a2,%d6
	neg.l %d6
	move.l %d6,%a2
.L90:
	move.l %a2,-56(%fp)
	lea (-60,%fp),%a3
	move.l %a3,-(%sp)
	jsr ___pack_d
	addq.l #4,%sp
	movem.l -124(%fp),#15612
	unlk %fp
	rts
.L117:
	subq.l #2,%d0
	jeq .L102
.L89:
	move.l -56(%fp),%a0
	cmp.l -36(%fp),%a0
	sne %d0
	ext.w %d0
	move.w %d0,%a2
	move.l %a2,%d0
	neg.l %d0
	move.l %d0,%a2
.L85:
	move.l %a2,-36(%fp)
	move.l %a3,-(%sp)
	jsr ___pack_d
	addq.l #4,%sp
	movem.l -124(%fp),#15612
	unlk %fp
	rts
.L102:
	lea (_thenan.0),%a3
	move.l %a3,-(%sp)
	jsr ___pack_d
	addq.l #4,%sp
	movem.l -124(%fp),#15612
	unlk %fp
	rts
.L118:
	clr.l %d0
	clr.l %d1
	move.l %d3,%d1
	and.l #256,%d1
	move.l %d0,%d7
	or.l %d1,%d7
	jne .L119
	move.l %d4,%d1
	or.l %d5,%d1
	jeq .L99
	clr.l %d6
	add.l #128,%d3
	addx.l %d6,%d2
	move.l %d2,-8(%fp)
	move.l %d3,-4(%fp)
	moveq #3,%d7
	move.l %d7,-20(%fp)
	lea (-20,%fp),%a3
	jra .L83
.L93:
	move.l #268435455,%d6
	moveq #-1,%d7
	sub.l %d3,%d7
	subx.l %d2,%d6
	jcs .L96
	move.l -12(%fp),%d0
	subq.l #1,%d0
	add.l %d3,%d3
	addx.l %d2,%d2
	tst.l %d4
	jlt .L120
.L97:
	add.l %d5,%d5
	addx.l %d4,%d4
	move.l %d0,%d1
	subq.l #1,%d1
	move.l #268435455,%d6
	moveq #-1,%d7
	sub.l %d3,%d7
	subx.l %d2,%d6
	jcs .L121
.L103:
	move.l %d1,%d0
	add.l %d3,%d3
	addx.l %d2,%d2
	tst.l %d4
	jge .L97
.L120:
	move.l %d2,%a0
	moveq #1,%d1
	or.l %d3,%d1
	move.l %a0,%d2
	move.l %d1,%d3
	add.l %d5,%d5
	addx.l %d4,%d4
	move.l %d0,%d1
	subq.l #1,%d1
	move.l #268435455,%d6
	moveq #-1,%d7
	sub.l %d3,%d7
	subx.l %d2,%d6
	jcc .L103
.L121:
	move.l %d0,-12(%fp)
	clr.l %d0
	clr.l %d1
	moveq #0,%d1
	not.b %d1
	and.l %d3,%d1
	clr.l %d6
	moveq #127,%d7
	not.b %d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	jne .L99
	jra .L118
.L119:
	clr.l %d0
	add.l #128,%d3
	addx.l %d0,%d2
	move.l %d2,-8(%fp)
	move.l %d3,-4(%fp)
	moveq #3,%d7
	move.l %d7,-20(%fp)
	lea (-20,%fp),%a3
	jra .L83
	.size	___muldf3, .-___muldf3
	.align	2
	.globl	___divdf3
	.type	___divdf3, @function
___divdf3:
	link.w %fp,#-40
	movem.l #16188,-(%sp)
	pea -40(%fp)
	pea 8(%fp)
	lea ___unpack_d,%a2
	jsr (%a2)
	lea (-20,%fp),%a3
	move.l %a3,-(%sp)
	pea 16(%fp)
	jsr (%a2)
	move.l -40(%fp),%d0
	lea (16,%sp),%sp
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L130
	move.l -20(%fp),%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L137
	move.l -16(%fp),%d3
	eor.l %d3,-36(%fp)
	moveq #4,%d4
	cmp.l %d0,%d4
	jeq .L126
	moveq #2,%d6
	cmp.l %d0,%d6
	jeq .L126
	moveq #4,%d7
	cmp.l %d1,%d7
	jeq .L148
	subq.l #2,%d1
	jeq .L149
	move.l -32(%fp),%d2
	sub.l -12(%fp),%d2
	move.l %d2,-32(%fp)
	move.l -28(%fp),%d0
	move.l -24(%fp),%d1
	move.l -8(%fp),%a4
	move.l -4(%fp),%a5
	move.l %a4,%d3
	move.l %a5,%d4
	sub.l %d1,%d4
	subx.l %d0,%d3
	jls .L132
	add.l %d1,%d1
	addx.l %d0,%d0
	subq.l #1,%d2
	move.l %d2,-32(%fp)
.L132:
	move.w #61,%a0
	clr.l %d4
	clr.l %d5
	move.l #268435456,%d2
	clr.l %d3
.L134:
	move.l %a4,%d6
	move.l %a5,%d7
	sub.l %d1,%d7
	subx.l %d0,%d6
	jhi .L133
	move.l %d4,%d7
	or.l %d2,%d7
	move.l %d5,%d6
	or.l %d3,%d6
	move.l %d7,%d4
	move.l %d6,%d5
	move.l %a4,%d7
	sub.l %a5,%d1
	subx.l %d7,%d0
.L133:
	lsr.l #1,%d2
	roxr.l #1,%d3
	add.l %d1,%d1
	addx.l %d0,%d0
	subq.l #1,%a0
	cmp.w #0,%a0
	jne .L134
	clr.l %d2
	clr.l %d3
	moveq #0,%d3
	not.b %d3
	and.l %d5,%d3
	clr.l %d6
	moveq #127,%d7
	not.b %d7
	sub.l %d3,%d7
	subx.l %d2,%d6
	jeq .L150
.L135:
	move.l %d4,-28(%fp)
	move.l %d5,-24(%fp)
.L130:
	moveq #-40,%d0
	add.l %fp,%d0
.L125:
	move.l %d0,-(%sp)
	jsr ___pack_d
	addq.l #4,%sp
	movem.l -80(%fp),#15612
	unlk %fp
	rts
.L126:
	cmp.l %d0,%d1
	jne .L130
	move.l #_thenan.0,%d0
	move.l %d0,-(%sp)
	jsr ___pack_d
	addq.l #4,%sp
	movem.l -80(%fp),#15612
	unlk %fp
	rts
.L150:
	clr.l %d2
	clr.l %d3
	move.l %d5,%d3
	and.l #256,%d3
	move.l %d2,%d7
	or.l %d3,%d7
	jne .L151
	move.l %d0,%d2
	or.l %d1,%d2
	jeq .L135
	clr.l %d3
	add.l #128,%d5
	addx.l %d3,%d4
	move.l %d4,-28(%fp)
	move.l %d5,-24(%fp)
	jra .L130
.L137:
	move.l %a3,%d0
	move.l %d0,-(%sp)
	jsr ___pack_d
	addq.l #4,%sp
	movem.l -80(%fp),#15612
	unlk %fp
	rts
.L148:
	clr.l -28(%fp)
	clr.l -24(%fp)
	clr.l -32(%fp)
	moveq #-40,%d0
	add.l %fp,%d0
	jra .L125
.L151:
	clr.l %d0
	add.l #128,%d5
	addx.l %d0,%d4
	move.l %d4,-28(%fp)
	move.l %d5,-24(%fp)
	jra .L130
.L149:
	moveq #4,%d1
	move.l %d1,-40(%fp)
	moveq #-40,%d0
	add.l %fp,%d0
	jra .L125
	.size	___divdf3, .-___divdf3
	.align	2
	.globl	___fpcmp_parts_d
	.type	___fpcmp_parts_d, @function
___fpcmp_parts_d:
	movem.l #16128,-(%sp)
	move.l 28(%sp),%a0
	move.l 32(%sp),%a1
	move.l (%a0),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcc .L173
	move.l (%a1),%d1
	moveq #1,%d2
	cmp.l %d1,%d2
	jcc .L173
	moveq #4,%d6
	cmp.l %d0,%d6
	jeq .L184
	moveq #4,%d7
	cmp.l %d1,%d7
	jeq .L158
	moveq #2,%d2
	cmp.l %d0,%d2
	jeq .L185
	move.l 4(%a0),%d0
	subq.l #2,%d1
	jeq .L179
	cmp.l 4(%a1),%d0
	jne .L179
	move.l 8(%a0),%d2
	move.l 8(%a1),%d1
	cmp.l %d2,%d1
	jlt .L179
	jgt .L177
	move.l 12(%a0),%d4
	move.l 16(%a0),%d5
	move.l 12(%a1),%d2
	move.l 16(%a1),%d3
	move.l %d4,%d6
	move.l %d5,%d7
	sub.l %d3,%d7
	subx.l %d2,%d6
	jhi .L179
	move.l %d4,%d6
	move.l %d5,%d7
	sub.l %d3,%d7
	subx.l %d2,%d6
	jcs .L177
.L174:
	moveq #0,%d0
	movem.l (%sp)+,#252
	rts
.L179:
	tst.l %d0
	jne .L175
.L173:
	moveq #1,%d0
.L187:
	movem.l (%sp)+,#252
	rts
.L184:
	move.l 4(%a0),%a0
	cmp.l %d1,%d6
	jeq .L186
	cmp.w #0,%a0
	jeq .L173
.L175:
	moveq #-1,%d0
	movem.l (%sp)+,#252
	rts
.L185:
	cmp.l %d1,%d2
	jeq .L174
.L158:
	tst.l 4(%a1)
	jeq .L175
	moveq #1,%d0
	jra .L187
.L177:
	tst.l %d0
	jeq .L175
	moveq #1,%d0
	jra .L187
.L186:
	move.l 4(%a1),%d0
	sub.l %a0,%d0
	movem.l (%sp)+,#252
	rts
	.size	___fpcmp_parts_d, .-___fpcmp_parts_d
	.align	2
	.globl	___cmpdf2
	.type	___cmpdf2, @function
___cmpdf2:
	link.w %fp,#-40
	movem.l #56,-(%sp)
	lea (-40,%fp),%a2
	move.l %a2,-(%sp)
	pea 8(%fp)
	lea ___unpack_d,%a4
	jsr (%a4)
	lea (-20,%fp),%a3
	move.l %a3,-(%sp)
	pea 16(%fp)
	jsr (%a4)
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	jsr ___fpcmp_parts_d
	lea (24,%sp),%sp
	movem.l -52(%fp),#7168
	unlk %fp
	rts
	.size	___cmpdf2, .-___cmpdf2
	.align	2
	.globl	___eqdf2
	.type	___eqdf2, @function
___eqdf2:
	link.w %fp,#-40
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -40(%fp)
	pea 8(%fp)
	lea ___unpack_d,%a2
	jsr (%a2)
	lea (-20,%fp),%a3
	move.l %a3,-(%sp)
	pea 16(%fp)
	jsr (%a2)
	lea (16,%sp),%sp
	moveq #1,%d0
	cmp.l -40(%fp),%d0
	jcc .L193
	cmp.l -20(%fp),%d0
	jcc .L193
	move.l %a3,-(%sp)
	pea -40(%fp)
	jsr ___fpcmp_parts_d
	addq.l #8,%sp
	move.l -48(%fp),%a2
	move.l -44(%fp),%a3
	unlk %fp
	rts
.L193:
	moveq #1,%d0
	move.l -48(%fp),%a2
	move.l -44(%fp),%a3
	unlk %fp
	rts
	.size	___eqdf2, .-___eqdf2
	.align	2
	.globl	___nedf2
	.type	___nedf2, @function
___nedf2:
	link.w %fp,#-56
	movem.l #56,-(%sp)
	move.l 8(%fp),-56(%fp)
	move.l 12(%fp),-52(%fp)
	move.l 16(%fp),-48(%fp)
	move.l 20(%fp),-44(%fp)
	lea (-40,%fp),%a3
	move.l %a3,-(%sp)
	pea -56(%fp)
	lea ___unpack_d,%a2
	jsr (%a2)
	lea (-20,%fp),%a4
	move.l %a4,-(%sp)
	pea -48(%fp)
	jsr (%a2)
	lea (16,%sp),%sp
	moveq #1,%d0
	cmp.l -40(%fp),%d0
	jcc .L199
	cmp.l -20(%fp),%d0
	jcc .L199
	move.l %a4,-(%sp)
	move.l %a3,-(%sp)
	jsr ___fpcmp_parts_d
	addq.l #8,%sp
	movem.l -68(%fp),#7168
	unlk %fp
	rts
.L199:
	moveq #1,%d0
	movem.l -68(%fp),#7168
	unlk %fp
	rts
	.size	___nedf2, .-___nedf2
	.align	2
	.globl	___gtdf2
	.type	___gtdf2, @function
___gtdf2:
	link.w %fp,#-40
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	pea -40(%fp)
	pea 8(%fp)
	lea ___unpack_d,%a2
	jsr (%a2)
	lea (-20,%fp),%a3
	move.l %a3,-(%sp)
	pea 16(%fp)
	jsr (%a2)
	lea (16,%sp),%sp
	moveq #1,%d0
	cmp.l -40(%fp),%d0
	jcc .L205
	cmp.l -20(%fp),%d0
	jcc .L205
	move.l %a3,-(%sp)
	pea -40(%fp)
	jsr ___fpcmp_parts_d
	addq.l #8,%sp
	move.l -48(%fp),%a2
	move.l -44(%fp),%a3
	unlk %fp
	rts
.L205:
	moveq #-1,%d0
	move.l -48(%fp),%a2
	move.l -44(%fp),%a3
	unlk %fp
	rts
	.size	___gtdf2, .-___gtdf2
	.align	2
	.globl	___gedf2
	.type	___gedf2, @function
___gedf2:
	link.w %fp,#-56
	movem.l #56,-(%sp)
	move.l 8(%fp),-56(%fp)
	move.l 12(%fp),-52(%fp)
	move.l 16(%fp),-48(%fp)
	move.l 20(%fp),-44(%fp)
	lea (-40,%fp),%a3
	move.l %a3,-(%sp)
	pea -56(%fp)
	lea ___unpack_d,%a2
	jsr (%a2)
	lea (-20,%fp),%a4
	move.l %a4,-(%sp)
	pea -48(%fp)
	jsr (%a2)
	lea (16,%sp),%sp
	moveq #1,%d0
	cmp.l -40(%fp),%d0
	jcc .L211
	cmp.l -20(%fp),%d0
	jcc .L211
	move.l %a4,-(%sp)
	move.l %a3,-(%sp)
	jsr ___fpcmp_parts_d
	addq.l #8,%sp
	movem.l -68(%fp),#7168
	unlk %fp
	rts
.L211:
	moveq #-1,%d0
	movem.l -68(%fp),#7168
	unlk %fp
	rts
	.size	___gedf2, .-___gedf2
	.align	2
	.globl	___ltdf2
	.type	___ltdf2, @function
___ltdf2:
	link.w %fp,#-56
	movem.l #56,-(%sp)
	move.l 8(%fp),-56(%fp)
	move.l 12(%fp),-52(%fp)
	move.l 16(%fp),-48(%fp)
	move.l 20(%fp),-44(%fp)
	lea (-40,%fp),%a3
	move.l %a3,-(%sp)
	pea -56(%fp)
	lea ___unpack_d,%a2
	jsr (%a2)
	lea (-20,%fp),%a4
	move.l %a4,-(%sp)
	pea -48(%fp)
	jsr (%a2)
	lea (16,%sp),%sp
	moveq #1,%d0
	cmp.l -40(%fp),%d0
	jcc .L217
	cmp.l -20(%fp),%d0
	jcc .L217
	move.l %a4,-(%sp)
	move.l %a3,-(%sp)
	jsr ___fpcmp_parts_d
	addq.l #8,%sp
	movem.l -68(%fp),#7168
	unlk %fp
	rts
.L217:
	moveq #1,%d0
	movem.l -68(%fp),#7168
	unlk %fp
	rts
	.size	___ltdf2, .-___ltdf2
	.align	2
	.globl	___ledf2
	.type	___ledf2, @function
___ledf2:
	link.w %fp,#-56
	movem.l #56,-(%sp)
	move.l 8(%fp),-56(%fp)
	move.l 12(%fp),-52(%fp)
	move.l 16(%fp),-48(%fp)
	move.l 20(%fp),-44(%fp)
	lea (-40,%fp),%a3
	move.l %a3,-(%sp)
	pea -56(%fp)
	lea ___unpack_d,%a2
	jsr (%a2)
	lea (-20,%fp),%a4
	move.l %a4,-(%sp)
	pea -48(%fp)
	jsr (%a2)
	lea (16,%sp),%sp
	moveq #1,%d0
	cmp.l -40(%fp),%d0
	jcc .L223
	cmp.l -20(%fp),%d0
	jcc .L223
	move.l %a4,-(%sp)
	move.l %a3,-(%sp)
	jsr ___fpcmp_parts_d
	addq.l #8,%sp
	movem.l -68(%fp),#7168
	unlk %fp
	rts
.L223:
	moveq #1,%d0
	movem.l -68(%fp),#7168
	unlk %fp
	rts
	.size	___ledf2, .-___ledf2
	.align	2
	.globl	___floatsidf
	.type	___floatsidf, @function
___floatsidf:
	link.w %fp,#-20
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	move.l 8(%fp),%d0
	moveq #3,%d1
	move.l %d1,-20(%fp)
	move.l %d0,%d1
	add.l %d1,%d1
	subx.l %d1,%d1
	neg.l %d1
	move.l %d1,-16(%fp)
	tst.l %d0
	jne .L227
	moveq #2,%d2
	move.l %d2,-20(%fp)
	pea -20(%fp)
	jsr ___pack_d
	addq.l #4,%sp
	move.l %d0,%a1
	move.l %d1,%a0
.L226:
	move.l %a1,%d0
	move.l %a0,%d1
	move.l -28(%fp),%d2
	move.l -24(%fp),%d3
	unlk %fp
	rts
.L227:
	tst.l %d0
	jge .L229
	cmp.l #-2147483648,%d0
	jeq .L233
	neg.l %d0
	move.l %d0,%d1
	smi %d0
	ext.w %d0
	ext.l %d0
	move.w #59,%a0
.L232:
	add.l %d1,%d1
	addx.l %d0,%d0
	move.l %a0,%a1
	subq.l #1,%a0
	move.l #268435455,%d2
	moveq #-1,%d3
	sub.l %d1,%d3
	subx.l %d0,%d2
	jcc .L232
	move.l %d0,-8(%fp)
	move.l %d1,-4(%fp)
	move.l %a1,-12(%fp)
	pea -20(%fp)
	jsr ___pack_d
	addq.l #4,%sp
	move.l %d0,%a1
	move.l %d1,%a0
	jra .L226
.L229:
	move.l %d0,%d1
	smi %d0
	ext.w %d0
	ext.l %d0
	move.w #59,%a0
	jra .L232
.L233:
	move.l #-1042284544,%a1
	sub.l %a0,%a0
	move.l %a1,%d0
	move.l %a0,%d1
	move.l -28(%fp),%d2
	move.l -24(%fp),%d3
	unlk %fp
	rts
	.size	___floatsidf, .-___floatsidf
	.align	2
	.globl	___fixdfsi
	.type	___fixdfsi, @function
___fixdfsi:
	link.w %fp,#-20
	movem.l #14336,-(%sp)
	pea -20(%fp)
	pea 8(%fp)
	jsr ___unpack_d
	move.l -20(%fp),%d0
	addq.l #8,%sp
	moveq #2,%d1
	cmp.l %d0,%d1
	jcc .L245
	subq.l #4,%d0
	jeq .L254
	move.l -12(%fp),%d0
	jmi .L245
	move.l -16(%fp),%d1
	moveq #30,%d2
	cmp.l %d0,%d2
	jlt .L255
	moveq #60,%d3
	sub.l %d0,%d3
	moveq #28,%d2
	sub.l %d0,%d2
	move.l -8(%fp),%d0
	tst.l %d2
	jlt .L241
	lsr.l %d2,%d0
.L242:
	tst.l %d1
	jeq .L237
	neg.l %d0
.L237:
	movem.l -32(%fp),#28
	unlk %fp
	rts
.L245:
	moveq #0,%d0
	movem.l -32(%fp),#28
	unlk %fp
	rts
.L254:
	move.l #2147483647,%d0
	tst.l -16(%fp)
	jeq .L237
	move.l #-2147483648,%d0
.L256:
	movem.l -32(%fp),#28
	unlk %fp
	rts
.L241:
	add.l %d0,%d0
	moveq #31,%d4
	sub.l %d3,%d4
	move.l %d0,%d2
	lsl.l %d4,%d2
	move.l -4(%fp),%d0
	lsr.l %d3,%d0
	or.l %d2,%d0
	jra .L242
.L255:
	move.l #2147483647,%d0
	tst.l %d1
	jeq .L237
	move.l #-2147483648,%d0
	jra .L256
	.size	___fixdfsi, .-___fixdfsi
	.align	2
	.globl	___negdf2
	.type	___negdf2, @function
___negdf2:
	link.w %fp,#-20
	pea -20(%fp)
	pea 8(%fp)
	jsr ___unpack_d
	addq.l #8,%sp
	tst.l -16(%fp)
	seq %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
	move.l %d0,-16(%fp)
	pea -20(%fp)
	jsr ___pack_d
	addq.l #4,%sp
	unlk %fp
	rts
	.size	___negdf2, .-___negdf2
	.align	2
	.globl	___make_dp
	.type	___make_dp, @function
___make_dp:
	link.w %fp,#-20
	move.l 8(%fp),-20(%fp)
	move.l 12(%fp),-16(%fp)
	move.l 16(%fp),-12(%fp)
	move.l 20(%fp),-8(%fp)
	move.l 24(%fp),-4(%fp)
	pea -20(%fp)
	jsr ___pack_d
	addq.l #4,%sp
	unlk %fp
	rts
	.size	___make_dp, .-___make_dp
	.align	2
	.globl	___truncdfsf2
	.type	___truncdfsf2, @function
___truncdfsf2:
	link.w %fp,#-20
	move.l %d3,-(%sp)
	move.l %d2,-(%sp)
	pea -20(%fp)
	pea 8(%fp)
	jsr ___unpack_d
	move.l -4(%fp),%d1
	move.l -8(%fp),%d0
	lsl.l #2,%d0
	move.l %d1,%d2
	moveq #30,%d3
	lsr.l %d3,%d2
	or.l %d2,%d0
	clr.l %d2
	clr.l %d3
	move.l %d1,%d3
	and.l #1073741823,%d3
	addq.l #8,%sp
	move.l %d2,%d1
	or.l %d3,%d1
	jeq .L262
	moveq #1,%d3
	or.l %d3,%d0
.L262:
	move.l %d0,-(%sp)
	move.l -12(%fp),-(%sp)
	move.l -16(%fp),-(%sp)
	move.l -20(%fp),-(%sp)
	jsr ___make_fp
	lea (16,%sp),%sp
	move.l -28(%fp),%d2
	move.l -24(%fp),%d3
	unlk %fp
	rts
	.size	___truncdfsf2, .-___truncdfsf2
	.lcomm _thenan.0,20
	.ident	"GCC: (GNU) 12.2.0"
