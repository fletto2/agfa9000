/* Mandelbrot set, ASCII, on the Mac Plus 68000 (POSiniX native cc) */
main()
{
  double a, b, p, q, t;
  int x, y, n;
  for (y = 0; y < 24; y++) {
    for (x = 0; x < 72; x++) {
      a = x / 72.0 * 3.0 - 2.1;
      b = y / 24.0 * 2.4 - 1.2;
      p = 0.0; q = 0.0; n = 0;
      while (n < 32) {
        t = p * p - q * q + a;
        q = 2.0 * p * q + b;
        p = t;
        if (p * p + q * q > 4.0) break;
        n++;
      }
      putchar(n >= 32 ? '#' : n > 12 ? '+' : n > 5 ? '.' : ' ');
    }
    putchar('\n');
  }
}
