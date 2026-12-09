#!/usr/bin/env python3
"""Numerical audit of the H4 Euler-product clauses of the R2 reduction.

For a modulus 2m and a cutoff D, compute

    Ew     = prod_{p <= D} local_w(p),
    Eabs   = prod_{p <= D} local_abs(p),
    Esqrt  = prod_{p <= D} local_sqrt(p),

where the local factors are those of H4 (declaration 959500).  The three H4
clauses are

    131/100 < Ew,
    Eabs <= (217/100) * Ew,
    Esqrt <= (98/5 * exp(log D / 12)) * Ew.

This is numerical evidence only; it is not a proof of H4.

Run:  python3 scripts/verify_h4.py 1000000
"""

from __future__ import annotations

import math
import sys


def primes_upto(n: int) -> list[int]:
    sieve = bytearray(b"\x01") * (n + 1)
    sieve[0:2] = b"\x00\x00"
    for p in range(2, int(n**0.5) + 1):
        if sieve[p]:
            sieve[p * p : n + 1 : p] = b"\x00" * (((n - p * p) // p) + 1)
    return [i for i in range(2, n + 1) if sieve[i]]


def audit(m: int, D: int, primes: list[int]) -> tuple[float, float, float]:
    Ew = 1.0
    Eabs = 1.0
    Esqrt = 1.0
    for p in primes:
        if p > D:
            break
        if (2 * m) % p == 0:
            Ew *= 1.0 + 1.0 / (p - 1)
            Eabs *= 1.0 + 1.0 / (p - 1)
            Esqrt *= 1.0 + 1.0 / (math.sqrt(p) - 1.0)
        else:
            Ew *= 1.0 - 1.0 / (p - 1) ** 2
            Eabs *= 1.0 + 1.0 / (p - 1) ** 2
            Esqrt *= 1.0 + 1.0 / ((p - 1) * (math.sqrt(p) - 1.0))
    return Ew, Eabs, Esqrt


def main() -> None:
    D = int(sys.argv[1]) if len(sys.argv) > 1 else 1_000_000
    primes = primes_upto(D)
    third_const = (98.0 / 5.0) * math.exp(math.log(D) / 12.0)
    print(f"D={D} primes={len(primes)} third_const={third_const:.6f}")
    print("m                     Ew           Eabs/Ew     Esqrt/Ew    H4")
    for m in [1, 3, 5, 7, 15, 30030, 510510, 304250263527210]:
        Ew, Eabs, Esqrt = audit(m, D, primes)
        ok1 = 1.31 < Ew
        ok2 = Eabs <= 2.17 * Ew
        ok3 = Esqrt <= third_const * Ew
        print(
            f"{m:<21} {Ew:<12.9f} {Eabs/Ew:<11.6f} {Esqrt/Ew:<11.6f} "
            f"{ok1}/{ok2}/{ok3}"
        )
    print("\nNote: for m=1 the p=2 factor is 2, so Ew -> 2*C2 = 1.3203236...")
    print("Caveat: numerical evidence only; not a proof of H4.")


if __name__ == "__main__":
    main()
