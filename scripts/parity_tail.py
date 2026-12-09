#!/usr/bin/env python3
"""Calibrate the parity tail ratio of the R2 Goldbach reduction.

For a sample of m, compute

    c(m)   = lim_{D -> infinity} P(m,D),
    P(m,D) = -sum_{d<=D, (d,2m)=1} mu(d) log(d)/phi(d),
    rho(m,D) = max(0, (c(m)-P(m,D))/(c(m)-1)).

The attack plan (docs/GOLDBACH_ATTACK_PLAN.md) targets rho(m,D) <= 9/10 for
D >= 96.  This script is numerical evidence for calibrating the target and the
Perron constants; it is not a proof.

Run:  python3 scripts/parity_tail.py
"""

from __future__ import annotations

import math
import random
import sys

try:
    import numpy as np
except Exception:  # pragma: no cover
    np = None


N_SIEVE = 2_000_000
D_GRID = (58, 96, 128, 200, 500, 1000)
M_MIN = 40001


def isqrt(n: int) -> int:
    return math.isqrt(n)


def D_of(m: int) -> int:
    x = 2 * m
    return isqrt(x // isqrt(isqrt(x)))


def factor_big(n: int) -> dict[int, int]:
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


def sieve_mu_phi(n: int):
    if np is None:
        raise RuntimeError("numpy is required for this calibration script")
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


def build_coef(mu, phi, n: int):
    logd = np.zeros(n + 1)
    logd[2:] = np.log(np.arange(2, n + 1, dtype=np.float64))
    return mu.astype(np.float64) * logd / np.maximum(phi, 1).astype(np.float64)


def prime_divisors_of_2m(m: int) -> list[int]:
    f = factor_big(2 * m)
    return sorted(f)


def masked_cumsum(coef, m: int):
    mask = np.ones(coef.shape[0], dtype=bool)
    for p in prime_divisors_of_2m(m):
        mask[p::p] = False
    return np.cumsum(coef * mask)


def audit(m: int, coef) -> dict[int, tuple[float, float]]:
    cum = masked_cumsum(coef, m)
    c = -float(cum[N_SIEVE])
    out: dict[int, tuple[float, float]] = {}
    for D in D_GRID:
        if D > N_SIEVE:
            continue
        P = -float(cum[D])
        rho = max(0.0, (c - P) / max(c - 1.0, 1e-12))
        out[D] = (P, rho)
    return out


def sample_m() -> list[int]:
    vals = [
        40000,
        40001,
        65536,
        92537,
        131072,
        196608,
        262144,
        510510,
        524288,
        1048576,
    ]
    vals += [2**k for k in range(16, 21)]
    vals += [2 * 3 * 5 * 7 * 11 * 13]
    vals += [2 * 3 * 5 * 7 * 11 * 13 * 17]
    rng = random.Random(3)
    vals += [rng.randint(M_MIN, N_SIEVE) for _ in range(30)]
    return sorted({m for m in vals if 1 <= m <= N_SIEVE})


def main() -> None:
    print("Parity tail ratio calibration")
    print("-----------------------------")
    mu, phi = sieve_mu_phi(N_SIEVE)
    coef = build_coef(mu, phi, N_SIEVE)

    # Sanity checks.
    c2 = -float(np.cumsum(coef * (np.arange(N_SIEVE + 1) % 2 == 1))[N_SIEVE])
    print(f"sanity: c(2) ~ {c2:.9f} (expected ~1.320983)")
    audit_92537 = audit(92537, coef)
    print(f"sanity: P(92537,96) ~ {audit_92537[96][0]:.9f} (expected ~1.103047)")

    worst: dict[int, tuple[float, int]] = {D: (0.0, 0) for D in D_GRID}
    worst_in_range: dict[int, tuple[float, int]] = {D: (0.0, 0) for D in D_GRID}
    for m in sample_m():
        out = audit(m, coef)
        for D, (P, rho) in out.items():
            if rho > worst[D][0]:
                worst[D] = (rho, m)
            if m > 40000 and D_of(m) >= 96 and rho > worst_in_range[D][0]:
                worst_in_range[D] = (rho, m)
        if m == 92537:
            print(f"m=92537: D={D_of(m)}, P={out[96][0]:.9f}, rho={out[96][1]:.9f}")

    print("\nworst rho over the whole sample:")
    for D in D_GRID:
        rho, m = worst[D]
        print(f"  D={D:4d}: rho={rho:.6f} at m={m}")
    print("\nworst rho for m>40000 with D(m)>=96:")
    for D in D_GRID:
        rho, m = worst_in_range[D]
        print(f"  D={D:4d}: rho={rho:.6f} at m={m}")

    print("\nCaveat: numerical evidence only; not a proof of PTT or Goldbach.")


if __name__ == "__main__":
    sys.setrecursionlimit(10000)
    main()
