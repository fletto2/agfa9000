 .text
 .globl ___umodsi3
___umodsi3:
 movel %sp@(8), %d1
 movel %sp@(4), %d0
 movel %d1, %sp@-
 movel %d0, %sp@-
	lea ___udivsi3,%a1
	jsr (%a1)
 addql #8, %sp
 movel %sp@(8), %d1
 movel %d1, %sp@-
 movel %d0, %sp@-
	lea ___mulsi3,%a1
	jsr (%a1)
 addql #8, %sp
 movel %sp@(4), %d1
 subl %d0, %d1
 movel %d1, %d0
 rts
| gcc expects the routines __eqdf2, __nedf2, __gtdf2, __gedf2,
| __ledf2, __ltdf2 to all return the same value as a direct call to
| __cmpdf2 would. In this implementation, each of these routines
| simply calls __cmpdf2. It would be more efficient to give the
| __cmpdf2 routine several names, but separating them out will make it
| easier to write efficient versions of these routines someday.
| If the operands recompare unordered unordered __gtdf2 and __gedf2 return -1.
| The other routines return 1.
| The comments above about __eqdf2, et. al., also apply to __eqsf2,
| et. al., except that the latter call __cmpsf2 rather than __cmpdf2.
