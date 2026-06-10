typedef          int SItype  __attribute__ ((mode (SI)));
typedef unsigned int USItype __attribute__ ((mode (SI)));
typedef          int DItype  __attribute__ ((mode (DI)));
typedef unsigned int UDItype __attribute__ ((mode (DI)));
struct DIstruct { SItype high, low; };            /* m68k big-endian */
typedef union { struct DIstruct s; DItype ll; } DIunion;

UDItype __umulsidi3 (USItype a, USItype b)
{
  USItype a0=a&0xFFFFUL, a1=a>>16, b0=b&0xFFFFUL, b1=b>>16;
  USItype p0=a0*b0, p1=a0*b1, p2=a1*b0, p3=a1*b1;   /* each < 2^32 */
  USItype t = (p0>>16) + (p1&0xFFFFUL) + (p2&0xFFFFUL);
  DIunion w;
  w.s.low  = (p0&0xFFFFUL) | (t<<16);
  w.s.high = p3 + (p1>>16) + (p2>>16) + (t>>16);
  return w.ll;
}
DItype __muldi3 (DItype u, DItype v)
{
  DIunion w, uu, vv;
  uu.ll=u; vv.ll=v;
  w.ll = __umulsidi3 (uu.s.low, vv.s.low);
  w.s.high += (USItype)uu.s.low*(USItype)vv.s.high + (USItype)uu.s.high*(USItype)vv.s.low;
  return w.ll;
}
