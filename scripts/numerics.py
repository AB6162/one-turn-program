#!/usr/bin/env python3
"""Reproduce the numerical checks quoted in the README.

Quick mode (default): harmonic and affine (star) plus the monotone ratio R(A).
Heavy mode (--heavy): high-precision moments for D = 5003.
Requires: mpmath, sympy.
"""
import sys
import mpmath as mp

mp.mp.dps = 25


def harmonic_star(c, m):
    y = (mp.pi / c) ** 2
    E = lambda k: y ** k / mp.factorial(2 * k + 1)
    return (2*m+4)*(2*m+3)*(2*m+2)*(2*m+1)*E(m+2) - 2*(2*m+2)*(2*m+1)*E(m+1) + E(m)


def affine_ratio(A):
    p1 = mp.polygamma(1, A)
    p2 = mp.polygamma(3, A) / 6
    p3 = mp.polygamma(5, A) / 120
    e1 = p1
    e2 = (p1 * p1 - p2) / 2
    e3 = (p1 ** 3 - 3 * p1 * p2 + 2 * p3) / 6
    return e2 * e2 / (e1 * e3)


def quick():
    print("harmonic (star), c in {0.5,1,2,4}, m<=12:")
    for c in [0.5, 1, 2, 4]:
        vals = [harmonic_star(c, m) for m in range(13)]
        print(f"  c={c}: min={float(min(vals)):.6g} (>0)")
    print("affine ratio R(A)=e2^2/(e1 e3):")
    vals = [affine_ratio(1 + i * 0.05) for i in range(600)]
    print(f"  R(1)={float(affine_ratio(1)):.6f}  min={float(min(vals)):.6f}  max={float(max(vals)):.6f}")
    print(f"  decreasing: {all(vals[i+1] <= vals[i] + mp.mpf('1e-18') for i in range(len(vals)-1))}")


def heavy():
    from sympy import kronecker_symbol
    D = 5003

    def W(t, terms=2000):
        return mp.fsum(int(kronecker_symbol(D, n)) * mp.e ** (-mp.pi * t * n * n / D)
                       for n in range(1, terms + 1) if kronecker_symbol(D, n) != 0)

    Ms = []
    for k in range(5):
        f = lambda t: W(t) * (mp.log(t) / 2) ** (2 * k) * t ** (-mp.mpf(3) / 4)
        Ms.append(mp.quad(f, [1, 1.5, 2, 3, 5, 8, 13, 21, 34, 55, 90, 150, 250, 400, 700, 1200, 2000, mp.inf],
                          maxdegree=12))
    print("D=5003 moments:", [mp.nstr(v, 10) for v in Ms])
    print("differences:", [mp.nstr(Ms[i+1] - Ms[i], 8) for i in range(4)])


if __name__ == "__main__":
    if "--heavy" in sys.argv:
        heavy()
    else:
        quick()
