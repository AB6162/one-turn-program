#!/usr/bin/env python3
"""Explicit zero bound gamma_k <= pi*k for primitive quadratic characters.

This script documents the two inputs of the harmonic-cushion proof of the
Sheth--Voo one-turn conjecture for conductor > 97:

1. The explicit Bennett--Martin--O'Bryant--Rechnitzer (BMOB) zero-counting
   bound.  For T = pi*j and q >= 97 it gives

       N(pi*j, chi) >= (j/1)*log(97*j/(2e)) - 1/4
                        - (0.22737*ell + 2*log(1+ell) - 0.5),

   with ell = log(97*(pi*j+2)/(2*pi)).  For j >= 2 this is > 2*j-2, hence
   N(pi*j) >= 2*j (N is even for a real character), so gamma_j <= pi*j.
   For j = 1 the same lower bound is positive only for q >= 1323.

2. A direct numerical check gamma_1 < pi for all fundamental discriminants
   97 < |D| < 1323 (both parities), using the theta-kernel representation of
   the completed L-function on the critical line.

The script is a numerical audit; the BMOB inequality is a finite elementary
check, while the zero computation is floating-point (not interval arithmetic).

Usage:
    python3 scripts/zero_bound.py [--max 1323] [--quick]
"""

import argparse
import math

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.optimize import brentq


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
    r = 1
    for p, e in factor(m).items():
        v = chi_prime(D, p)
        if v == 0:
            return 0
        r *= v ** e
    return r


def is_fundamental(D):
    if D == 0 or D % 4 not in (0, 1):
        return False
    n = abs(D)
    d = 2
    while d * d <= n:
        if n % (d * d) == 0:
            return False
        d += 1
    return True


def bmob_lower(q, j):
    """Lower bound for N(pi*j, chi) from BMOB Theorem 1.1 (even character)."""
    T = math.pi * j
    ell = math.log(q * (T + 2) / (2 * math.pi))
    if ell <= 1.567:
        return -1e9
    main = (T / math.pi) * math.log(q * T / (2 * math.pi * math.e)) - 0.25
    err = 0.22737 * ell + 2 * math.log(1 + ell) - 0.5
    return main - err


def setup_phi(D, nquad, U):
    q = abs(D)
    x, w = leggauss(nquad)
    u = 0.5 * U * (x + 1)
    wu = 0.5 * U * w
    nmax = int(math.sqrt(40 * q)) + 10
    ch = np.array([chi(D, m) for m in range(nmax + 1)], dtype=float)
    phis = np.empty(nquad)
    for i, ui in enumerate(u):
        t = math.exp(2 * ui)
        if D > 0:
            if t >= 1.0:
                tt, fac = t, 1.0
            else:
                tt, fac = 1.0 / t, 1.0 / math.sqrt(t)
            mm = int(math.sqrt(40 * q / (math.pi * tt))) + 4
            m = np.arange(1, mm + 1, dtype=float)
            phis[i] = 2 * math.exp(ui / 2) * fac * float(
                np.sum(ch[m.astype(int)] * np.exp(-math.pi * m * m * tt / q)))
        else:
            if t >= 1.0:
                tt, fac = t, 1.0
            else:
                tt, fac = 1.0 / t, t ** (-1.5)
            mm = int(math.sqrt(40 * q / (math.pi * tt))) + 4
            m = np.arange(1, mm + 1, dtype=float)
            phis[i] = 2 * math.exp(1.5 * ui) * fac * float(
                np.sum(m * ch[m.astype(int)] * np.exp(-math.pi * m * m * tt / q)))
    return u, wu, phis


def first_zero(D, nquad=200, U=28.0, grid=420, Tmax=22.0):
    u, wu, phis = setup_phi(D, nquad, U)
    ts = np.linspace(0.005, Tmax, grid)
    vals = 2 * (np.cos(np.outer(ts, u)) @ (wu * phis))
    for i in range(len(ts) - 1):
        if vals[i] * vals[i + 1] < 0:
            def f(x):
                return float(2 * (np.cos(np.array([x])[:, None] * u[None, :]) @ (wu * phis))[0])
            return brentq(f, ts[i], ts[i + 1], xtol=1e-10)
    return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--max", type=int, default=1323)
    ap.add_argument("--quick", action="store_true")
    args = ap.parse_args()

    print("BMOB check: lower bound for N(pi*j, chi) - (2j-2), worst q = 97")
    worst = None
    for j in range(2, 61):
        v = bmob_lower(97, j) - (2 * j - 2)
        if worst is None or v < worst[0]:
            worst = (v, j)
        if j <= 12 or j % 10 == 0:
            print(f"  j={j:3d}: {v:10.5f}")
    print(f"  minimum over 2 <= j <= 60: {worst[0]:.5f} at j={worst[1]}")

    print("\nDirect check gamma_1 < pi for fundamental discriminants")
    nquad = 160 if args.quick else 220
    grid = 300 if args.quick else 480
    Ds = [D for D in range(-args.max + 1, args.max)
          if is_fundamental(D) and 97 < abs(D) < args.max]
    bad = []
    max_gamma = (0.0, None)
    for D in Ds:
        g = first_zero(D, nquad=nquad, grid=grid)
        if g is None or g >= math.pi:
            bad.append((D, g))
        elif g > max_gamma[0]:
            max_gamma = (g, D)
    print(f"  checked {len(Ds)} discriminants, {len(bad)} failures")
    print(f"  max gamma_1 = {max_gamma[0]:.6f} at D = {max_gamma[1]}")
    if bad:
        print("  failures:", bad[:20])


if __name__ == "__main__":
    main()
