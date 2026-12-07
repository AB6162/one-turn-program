#!/usr/bin/env python3
"""High-order moment audit of the one-turn conjecture.

For a primitive quadratic character (fundamental discriminant D), compute the
theta moments

    M_k = 4 * int_0^inf theta(e^{2u}) e^{(1/2 or 3/2)u} u^{2k} du,

which are the central derivatives Lambda^{(2k)}(1/2, chi) up to a positive
constant, and check

  * the sign pattern of the first differences M_{k+1} - M_k (a `+ -> -` pattern
    would be a counterexample to HasOneTurn);
  * the discrete convexity M_{k+2} - 2 M_{k+1} + M_k >= 0.

The paper (Sheth--Voo) reports the check for the first ten derivatives and
conductors up to 10^4.  This script reaches k = 20 for a few discriminants with
60-digit mpmath arithmetic.  It is numerical evidence, not a proof.

Usage: python3 scripts/high_m_moments.py [KMAX]
"""

import math
import sys

import mpmath as mp

mp.mp.dps = 60


def factor(n):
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


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def chi_prime(D, p):
    if p == 2:
        if D % 2 == 0:
            return 0
        return 1 if D % 8 in (1, 7) else -1
    if D % p == 0:
        return 0
    return legendre(D, p)


def chi(D, m):
    if m == 0:
        return 0
    res = 1
    for p, e in factor(m).items():
        v = chi_prime(D, p)
        if v == 0:
            return 0
        res *= v ** e
    return res


def moments(D, odd, K):
    N = abs(D)

    def theta(t):
        M = int(mp.sqrt(N * 60 / (mp.pi * t))) + 3
        s = mp.mpf(0)
        for m in range(1, M + 1):
            v = chi(D, m)
            if v == 0:
                continue
            if odd:
                v *= m
            s += v * mp.e ** (-mp.pi * t * m * m / N)
        return s

    def f(u):
        return theta(mp.e ** (2 * u)) * mp.e ** ((1.5 if odd else 0.5) * u)

    U = mp.mpf(0.5) * mp.log(200 * N) + mp.mpf(1)
    pts = [mp.mpf(0), mp.mpf(0.5), mp.mpf(1), mp.mpf(1.5), mp.mpf(2),
           mp.mpf(2.5), mp.mpf(3), mp.mpf(3.5), mp.mpf(4), mp.mpf(4.5), U]
    pts = [p for p in pts if p < U]
    return [4 * mp.quad(lambda u: f(u) * u ** (2 * k), pts, maxdegree=10)
            for k in range(K + 1)]


if __name__ == "__main__":
    K = int(sys.argv[1]) if len(sys.argv) > 1 else 20
    for D in [5, 53, 77, 293, -4, -19, -163]:
        odd = D < 0
        M = moments(D, odd, K)
        d = [M[k + 1] - M[k] for k in range(K)]
        s = [M[k + 2] - 2 * M[k + 1] + M[k] for k in range(K - 1)]
        sd = "".join("+" if x > 0 else ("-" if x < 0 else "0") for x in d)
        ss = "".join("+" if x > 0 else ("-" if x < 0 else "0") for x in s)
        print(f"D={D:6d}  differences k=0..{K-1}: {sd}")
        print(f"          (star) k=0..{K-2}:     {ss}")
