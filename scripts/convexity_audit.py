#!/usr/bin/env python3
"""Numerical audit of the convexity core of the one-turn program.

For every fundamental discriminant D with |D| <= DMAX (positive D give even
quadratic characters, negative D give odd ones) we compute the theta moments

    M_k = 4 * int_0^inf  theta(e^{2u}) e^{(1/2 or 3/2) u} u^{2k} du,

which equal the central derivatives Lambda^{(2k)}(1/2, chi) up to a positive
constant (Sheth--Voo, equations (2.2) and (2.4)), and check

  (1) one-turn: no i < j with M_i < M_{i+1} and M_j > M_{j+1};
  (2) convexity: M_{m+2} - 2 M_{m+1} + M_m >= 0 for all m;
  (3) the stronger sufficient condition M_{m+2} >= 2 M_{m+1}.

The script is a *numerical* check, not a proof.  It needs numpy, scipy and
mpmath-free float64 arithmetic is enough for the sign checks (the margins are
reported so that the reader can judge).

Usage:  python3 scripts/convexity_audit.py [DMAX] [KMAX]
"""

import math
import sys

import numpy as np
from scipy.integrate import quad


def factor(n: int) -> dict:
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def is_squarefree(n: int) -> bool:
    return all(e == 1 for e in factor(n).values())


def fundamental_discs(lim: int):
    pos, neg = [], []
    for D in range(1, lim + 1):
        if D % 4 == 1 and is_squarefree(D):
            pos.append(D)
        elif D % 4 == 0 and (D // 4) % 4 in (2, 3) and is_squarefree(D // 4):
            pos.append(D)
    for m in range(1, lim + 1):
        if m % 4 == 3 and is_squarefree(m):
            neg.append(-m)
        elif m % 4 == 0 and (m // 4) % 4 in (1, 2) and is_squarefree(m // 4):
            neg.append(-m)
    return pos, neg


def legendre(a: int, p: int) -> int:
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def chi_prime(D: int, p: int) -> int:
    if p == 2:
        if D % 2 == 0:
            return 0
        return 1 if D % 8 in (1, 7) else -1
    if D % p == 0:
        return 0
    return legendre(D, p)


def chi(D: int, m: int) -> int:
    if m == 0:
        return 0
    res = 1
    for p, e in factor(m).items():
        v = chi_prime(D, p)
        if v == 0:
            return 0
        res *= v ** e
    return res


def moments(D: int, odd: bool, kmax: int):
    N = abs(D)
    Mmax = int(math.sqrt(N * 140)) + 5
    table = np.array([chi(D, m) for m in range(Mmax + 1)], dtype=float)

    def theta(t: float) -> float:
        M = int(math.sqrt(N * 90 / (math.pi * t))) + 3
        M = min(M, Mmax)
        m = np.arange(1, M + 1, dtype=float)
        w = table[1:M + 1].copy()
        if odd:
            w *= m
        return float(np.sum(w * np.exp(-math.pi * t * m * m / N)))

    def f(u: float) -> float:
        return theta(math.exp(2 * u)) * math.exp((1.5 if odd else 0.5) * u)

    umax = 0.5 * math.log(300 * N) + 1
    out = []
    for k in range(kmax + 1):
        val, _err = quad(lambda u: f(u) * u ** (2 * k), 0, umax,
                         limit=500, epsabs=1e-13, epsrel=1e-11)
        out.append(4 * val)
    return np.array(out)


def signs(vals, tol):
    return "".join("+" if v > tol else ("-" if v < -tol else "0") for v in vals)


def main():
    dmax = int(sys.argv[1]) if len(sys.argv) > 1 else 300
    kmax = int(sys.argv[2]) if len(sys.argv) > 2 else 8
    pos, neg = fundamental_discs(dmax)
    print(f"fundamental discriminants with |D| <= {dmax}: "
          f"{len(pos)} even, {len(neg)} odd; moments k=0..{kmax}")
    one_turn_bad, conv_bad, m2_bad = [], [], []
    worst_conv = None
    for D in pos + neg:
        odd = D < 0
        M = moments(D, odd, kmax)
        d = np.diff(M)
        e = np.diff(d)
        tol = 1e-10 * max(1.0, float(np.max(np.abs(M))))
        sd = signs(d, tol)
        seen_plus = False
        for s in sd:
            if s == "+":
                seen_plus = True
            elif s == "-" and seen_plus:
                one_turn_bad.append((D, sd))
                break
        if np.min(e) < -tol:
            conv_bad.append((D, float(np.min(e)), signs(e, tol)))
        rel = e / (np.abs(M[2:]) + 1e-300)
        if worst_conv is None or rel.min() < worst_conv[0]:
            worst_conv = (float(rel.min()), D, float(e.min()))
        F = M[2:] - 2 * M[1:-1]
        if np.min(F) < -tol:
            m2_bad.append((D, float(np.min(F))))
    print(f"one-turn violations: {len(one_turn_bad)}")
    for x in one_turn_bad[:10]:
        print("   ", x)
    print(f"convexity violations: {len(conv_bad)}")
    for x in conv_bad[:10]:
        print("   ", x)
    print(f"M_(m+2) >= 2 M_(m+1) violations: {len(m2_bad)}")
    for x in m2_bad[:12]:
        print("   ", x)
    print(f"smallest relative convexity margin: {worst_conv}")


if __name__ == "__main__":
    main()
