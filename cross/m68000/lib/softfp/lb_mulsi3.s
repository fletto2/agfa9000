 .text
 .type ___mulsi3,function
 .globl ___mulsi3
___mulsi3:
 movew %sp@(4), %d0
 muluw %sp@(10), %d0
 movew %sp@(6), %d1
 muluw %sp@(8), %d1
 addw %d1, %d0
 swap %d0
 clrw %d0
 movew %sp@(6), %d1
 muluw %sp@(10), %d1
 addl %d1, %d0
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
