#!/bin/sh
cd /usr/lib
as softfp.s -o sf_d.o && as softfp_f.s -o sf_f.o && as muldi3.s -o muldi3.o || exit 1
for f in mulsi3 divsi3 modsi3 udivsi3 umodsi3; do as lb_$f.s -o lb_$f.o || exit 1; done
ld -r sf_d.o sf_f.o muldi3.o lb_mulsi3.o lb_divsi3.o lb_modsi3.o lb_udivsi3.o lb_umodsi3.o -o libgcc.a && echo "libgcc.a BUILT" && ls -l libgcc.a
