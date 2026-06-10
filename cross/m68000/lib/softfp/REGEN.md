Soft-float libgcc.a for POSiniX native gcc (m68000).  See memory posinix-gcc-float.
softfp.s   = fp295_noinc.c (gcc-2.95.3 fp-bit.c, tconfig/config includes stripped),
             m68k-elf-gcc -m68000 -O2 -fleading-underscore -fno-builtin -ffreestanding -w -S
             (NO -DDF!), then TST-fix + .local->.lcomm sed.
softfp_f.s = same but -DFLOAT.   muldi3.s = muldi3.c.   lb_*.s = lb1sf68.S -DL_<fn> (one each).
On the Mac: sh build_libgcc.sh  ->  /usr/lib/libgcc.a (as each + ld -r).
