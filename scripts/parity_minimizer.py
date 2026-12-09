#!/usr/bin/env python3
"""Numerical audit of the R2 parity certificate.

The script computes

    P(S, D) = sum_{d <= D, (d, prod S) = 1} (-1)^(Omega(d)+1) log(d) / phi(d)

for squarefree d and a set S of excluded primes.  The clean parity inequality
of the R2 Goldbach reduction is P(S, D) > 1 for the sets S = primes(2m) and
D = D(m) = isqrt((2m) / isqrt(isqrt(2m))).

It also computes the Euler-product constant

    c(S) = lim_{D -> infinity} P(S, D),

and scans m in [40001, 300000] for the smallest margin P(S(m), D(m)) - 1.

This is numerical evidence only.  It is not a proof of the parity inequality,
and it is not a proof of Goldbach.

Run:  python3 scripts/parity_minimizer.py
"""

from __future__ import annotations

import math
import sys

try:
    import numpy as np
except Exception:  # pragma: no cover
    np = None


N_SIEVE = 2_000_000
M_MAX = 300_000
MAX_D = 2_000


def isqrt(n: int) -> int:
    return math.isqrt(n)


def D_of(m: int) -> int:
    x = 2 * m
    return isqrt(x // isqrt(isqrt(x)))


def factor_small(n: int) -> dict[int, int]:
    """Trial division, used only for d <= MAX_D."""
    out: dict[int, int] = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def factor_big(n: int) -> dict[int, int]:
    """Trial division for m <= M_MAX."""
    out: dict[int, int] = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def phi_of_factorization(f: dict[int, int]) -> int:
    r = 1
    for p, e in f.items():
        r *= (p - 1) * p ** (e - 1)
    return r


def build_d_info() -> list[tuple[int, int, int]]:
    """(d, phi(d), Omega(d) mod 2) for squarefree d in [2, MAX_D]."""
    info: list[tuple[int, int, int]] = []
    for d in range(2, MAX_D + 1):
        f = factor_small(d)
        if all(e == 1 for e in f.values()):
            info.append((d, phi_of_factorization(f), sum(f.values()) % 2))
    return info


D_INFO = build_d_info()


def parity_sum_for_set(primes: list[int], D: int) -> float:
    """P(S, D) for a fixed set S of excluded primes."""
    even = 0.0
    odd = 0.0
    for d, ph, par in D_INFO:
        if d > D:
            break
        if any(d % p == 0 for p in primes):
            continue
        w = math.log(d) / ph
        if par == 0:
            even += w
        else:
            odd += w
    return odd - even


def parity_sum_for_m(m: int, D: int | None = None) -> tuple[float, int]:
    """P(S(m), D(m)) and D(m)."""
    if D is None:
        D = D_of(m)
    even = 0.0
    odd = 0.0
    for d, ph, par in D_INFO:
        if d > D:
            break
        if math.gcd(d, 2 * m) != 1:
            continue
        w = math.log(d) / ph
        if par == 0:
            even += w
        else:
            odd += w
    return odd - even, D


def sieve_mu_phi(n: int):
    """Return (mu, phi) arrays up to n.  Uses numpy when available."""
    if np is not None:
        sieve = np.ones(n + 1, dtype=bool)
        sieve[:2] = False
        for i in range(2, int(n**0.5) + 1):
            if sieve[i]:
                sieve[i * i : n + 1 : i] = False
        primes = np.nonzero(sieve)[0]
        mu = np.ones(n + 1, dtype=np.int8)
        mu[0] = 0
        phi = np.arange(n + 1, dtype=np.int64)
        phi[0] = 0
        for p in primes:
            mu[p::p] *= -1
            phi[p::p] -= phi[p::p] // p
            pp = p * p
            if pp <= n:
                mu[pp::pp] = 0
        phi[1] = 1
        return mu, phi

    # Pure-Python fallback (slower, but keeps the script usable).
    mu = [0] * (n + 1)
    phi = list(range(n + 1))
    mu[1] = 1
    primes: list[int] = []
    is_comp = bytearray(n + 1)
    for i in range(2, n + 1):
        if not is_comp[i]:
            primes.append(i)
            mu[i] = -1
            phi[i] = i - 1
        for p in primes:
            if i * p > n:
                break
            is_comp[i * p] = 1
            if i % p == 0:
                mu[i * p] = 0
                phi[i * p] = phi[i] * p
                break
            mu[i * p] = -mu[i]
            phi[i * p] = phi[i] * (p - 1)
    return mu, phi


def euler_constants(n: int) -> None:
    """Print partial sums of -mu(d) log(d)/phi(d) for several excluded sets."""
    mu, phi = sieve_mu_phi(n)
    print(f"Euler-product constants (partial sums up to {n}):")
    for primes in ([2], [2, 3], [2, 5], [2, 37, 41, 61], [2, 3, 5, 7, 11, 13]):
        total = 0.0
        for d in range(2, n + 1):
            if any(d % p == 0 for p in primes):
                continue
            m = int(mu[d])
            if m == 0:
                continue
            total -= m * math.log(d) / int(phi[d])
        print(f"  S={primes}: -sum mu(d)log(d)/phi(d) ~ {total:.6f}")


def scan_minimizer() -> None:
    print(f"\nScanning m in [40001, {M_MAX}] for the smallest margin P - 1:")
    best = float("inf")
    arg = None
    for m in range(40001, M_MAX + 1):
        p, D = parity_sum_for_m(m)
        margin = p - 1.0
        if margin < best:
            best = margin
            arg = (m, D, p)
    assert arg is not None
    m, D, p = arg
    print(f"  minimum margin {best:.9f} at m={m}, D={D}, P={p:.9f}")
    print(f"  factorization of m: {factor_big(m)}")
    p92537, D92537 = parity_sum_for_m(92537)
    print(f"  check m=92537: D={D92537}, P={p92537:.9f}, margin={p92537 - 1.0:.9f}")


def main() -> None:
    print("R2 parity certificate: numerical audit")
    print("--------------------------------------")
    p, D = parity_sum_for_m(92537)
    print(f"m=92537, D={D}, P={p:.12f}, margin={p - 1.0:.12f}")
    for primes in ([2], [2, 37, 41, 61], [2, 3, 5, 7, 11, 13]):
        print(f"S={primes}, P(S, 96) = {parity_sum_for_set(primes, 96):.12f}")
    euler_constants(N_SIEVE)
    scan_minimizer()
    print("\nCaveat: numerical evidence only; this is not a proof of H3 or Goldbach.")


if __name__ == "__main__":
    sys.setrecursionlimit(10000)
    main()
