#!/usr/bin/env python3
"""Exact check of a step-function upper bound for the Erdos minimum overlap constant C_1b.

    python3 verify.py construction.json [EXPECTED_NUMERATOR/EXPECTED_DENOMINATOR]

construction.json holds {"N": cells, "D": denominator, "H": [N integers]}.
The function is f = H[i] / D on the i-th of N equal cells of [-1, 1], g = 1 - f on [-1, 1], both zero outside.

Checks: 0 <= H[i] <= D for every i, and 2 * sum(H) == N * D (the integral of f is exactly 1).
Value:  2 * max_k T(k) / (N * D^2), with T(k) = sum of H[i] * (D - H[i - k]) over i with 0 <= i - k < N,
        over every signed shift k with |k| < N. Between two neighbouring grid shifts the overlap is a straight
        line and beyond |k| = N it is zero, so this maximum is the supremum over all real shifts.

Python standard library only. Integers and fractions.Fraction only: no floating point anywhere.
Two computations are compared: all shifts at once through one big-integer product (Kronecker substitution),
and every shift again by a direct term-by-term sum when --slow is given (the deciding shift always is).
"""
import hashlib
import json
import sys
from fractions import Fraction


def all_shifts(q, d):
    """T(k) for k = 0 .. N-1 and T(-k) for k = 0 .. N-1, through one big-integer product."""
    n = len(q)
    width = (2 * max(max(q), 1).bit_length() + n.bit_length() + 8) // 8 + 1
    fwd = int.from_bytes(b"".join(x.to_bytes(width, "little") for x in q), "little")
    bwd = int.from_bytes(b"".join(x.to_bytes(width, "little") for x in reversed(q)), "little")
    prod = (fwd * bwd).to_bytes(2 * n * width, "little")
    corr = [int.from_bytes(prod[(n - 1 - k) * width:(n - k) * width], "little") for k in range(n)]   # sum_i q[i] q[i-k]
    prefix = [0]
    for x in q:
        prefix.append(prefix[-1] + x)
    up = [d * (prefix[n] - prefix[k]) - corr[k] for k in range(n)]
    down = [d * prefix[n - k] - corr[k] for k in range(n)]
    return up, down


def direct(q, d, k):
    n = len(q)
    return sum(q[i] * (d - q[i - k]) for i in range(max(0, k), min(n, n + k)))


def main():
    args = [a for a in sys.argv[1:] if a != "--slow"]
    raw = open(args[0], "rb").read()
    data = json.loads(raw)
    n, d, q = int(data["N"]), int(data["D"]), [int(x) for x in data["H"]]
    assert len(q) == n and n >= 1 and d >= 1, "bad format"
    assert all(0 <= x <= d for x in q), "a height is outside [0, D]"
    assert 2 * sum(q) == n * d, "the integral is not exactly 1"
    up, down = all_shifts(q, d)
    best, shift = max((t, k) for k, t in enumerate(up))
    b2, k2 = max((t, -k) for k, t in enumerate(down))
    if b2 > best:
        best, shift = b2, k2
    assert direct(q, d, shift) == best, "the two computations disagree at the deciding shift"
    if "--slow" in sys.argv:
        for k in range(n):
            assert direct(q, d, k) == up[k] and direct(q, d, -k) == down[k], f"mismatch at shift {k}"
        print("every shift re-summed directly: agrees")
    ties = sum(t == best for t in up) + sum(t == best for t in down[1:])
    value = Fraction(2 * best, n * d * d)
    ceil18 = -((-value.numerator * 10 ** 18) // value.denominator)
    print("sha256      ", hashlib.sha256(raw).hexdigest())
    print("N, D        ", n, d)
    print("feasible     yes (0 <= H <= D, 2 * sum(H) == N * D)")
    print("max overlap  T =", best, "at signed shift k =", shift, f"({ties} shift(s) attain it)")
    print("exact bound ", f"{value.numerator}/{value.denominator}")
    print("decimal      0." + str(value.numerator * 10 ** 30 // value.denominator).zfill(30) + "...")
    print("18-decimal ceiling 0." + str(ceil18).zfill(18))
    if len(args) > 1:
        ok = value == Fraction(args[1])
        print("matches the expected fraction:", "yes" if ok else "NO")
        sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
