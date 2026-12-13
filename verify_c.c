/* Second exact checker for an Erdős 36 witness, in C with 128-bit integers (no shared code with verify.py).
   Reads the witness JSON {"N": n, "D": d, "H": [...]} and prints the exact maximum overlap 2 T / (N D^2),
   T(k) = sum of H[i] (D - H[i-k]) over 0 <= i, i-k < N, k from -(N-1) to N-1, as two decimal integers.
   Limits: needs N <= 2^14 with D <= 2^56, or N <= 2^16 with D <= 2^55, so that 2 N D^2 < 2^128 (checked).
   Build: cc -O2 -o verify_c verify_c.c     Run: ./verify_c witness.json */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
typedef unsigned __int128 u128;
static char *slurp(const char *p) { FILE *f = fopen(p, "rb"); if (!f) { perror(p); exit(1); } fseek(f, 0, SEEK_END); long n = ftell(f); rewind(f);
  char *b = malloc(n + 1); if (fread(b, 1, n, f) != (size_t)n) exit(1); b[n] = 0; fclose(f); return b; }
static u128 num(char **s) { while (**s && !isdigit((unsigned char)**s)) { if (**s == '-') { fprintf(stderr, "negative number\n"); exit(1); } (*s)++; }
  u128 x = 0; int d = 0; while (isdigit((unsigned char)**s)) { x = x * 10 + (**s - '0'); (*s)++; if (++d > 30) { fprintf(stderr, "number too long\n"); exit(1); } } return x; }
static void pr(u128 x) { char b[64]; int i = 63; b[i] = 0; if (!x) b[--i] = '0'; while (x) { b[--i] = '0' + (int)(x % 10); x /= 10; } fputs(b + i, stdout); }
int main(int argc, char **argv) {
  char *t = slurp(argv[1]);
  char *pn = strstr(t, "\"N\""), *pd = strstr(t, "\"D\""), *ph = strstr(t, "\"H\"");
  if (!pn || !pd || !ph) { fprintf(stderr, "missing N, D or H\n"); return 1; }
  pn += 3; pd += 3; ph = strchr(ph, '[');
  long n = (long)num(&pn); u128 d = num(&pd);
  if (n < 1 || n > 65536 || d > ((u128)1 << 56) || (n > 16384 && d > ((u128)1 << 55))) { fprintf(stderr, "out of range\n"); return 1; }
  unsigned long long *h = malloc(sizeof *h * n); u128 sum = 0;
  for (long i = 0; i < n; i++) { u128 x = num(&ph); if (x > d) { fprintf(stderr, "height above D\n"); return 1; } h[i] = (unsigned long long)x; sum += x; }
  if (2 * sum != (u128)n * d) { fprintf(stderr, "integral is not exactly 1\n"); return 1; }
  u128 best = 0; long arg = 0;
  for (long k = -(n - 1); k <= n - 1; k++) {
    u128 s = 0; long lo = k > 0 ? k : 0, hi = k < 0 ? n + k : n;
    for (long i = lo; i < hi; i++) s += (u128)h[i] * (u128)(d - h[i - k]);
    if (s > best) { best = s; arg = k; }
  }
  u128 a = 2 * best, b = (u128)n * d * d, x = a, y = b;      /* reduce the fraction: gcd by Euclid */
  while (y) { u128 r = x % y; x = y; y = r; }
  if (x) { a /= x; b /= x; }
  printf("numerator "); pr(a); printf("\ndenominator "); pr(b); printf("\nshift %ld\n", arg);
  return 0;
}
