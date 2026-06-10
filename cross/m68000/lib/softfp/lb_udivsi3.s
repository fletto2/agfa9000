 .text
 .type ___udivsi3,function
 .globl ___udivsi3
___udivsi3:
 movel %d2, %sp@-
 movel %sp@(12), %d1
 movel %sp@(8), %d0
 cmpl #0x10000, %d1
 jcc L3
 movel %d0, %d2
 clrw %d2
 swap %d2
 divu %d1, %d2
 movew %d2, %d0
 swap %d0
 movew %sp@(10), %d2
 divu %d1, %d2
 movew %d2, %d0
 jra L6
L3: movel %d1, %d2
L4: lsrl #1, %d1
 lsrl #1, %d0
 cmpl #0x10000, %d1
 jcc L4
 divu %d1, %d0
 andl #0xffff, %d0
 movel %d2, %d1
 mulu %d0, %d1
 swap %d2
 mulu %d0, %d2
 swap %d2
 tstw %d2
 jne L5
 addl %d2, %d1
 jcs L5
 cmpl %sp@(8), %d1
 jls L6
L5: subql #1, %d0
L6: movel %sp@+, %d2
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
