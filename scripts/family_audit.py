#!/usr/bin/env python3
"""Numerical audit of the F-family of the one-turn program.

For a positive sequence x (the numbers 1/gamma^2), let e_s be its elementary
symmetric functions and define, for 0 <= s <= m,

    F_{s,m} = A_m e_{s+1} - B_m e_s + e_{s-1},
    A_m = (2m+4)(2m+3)(2m+2)(2m+1),  B_m = 2(2m+2)(2m+1),  e_{-1} = 0.

Then F_{m,m} is exactly the `(star)` expression.  The F-family conjecture is:

    for the actual zero sequence x_k = 1/gamma_k^2, F_{s,m} >= 0 for all 0 <= s <= m.

F is multi-affine in the coordinates: its derivative with respect to a coordinate
is the same expression with s-1 and the coordinate removed.  So on a box
x_k >= 1/(c^2 (k+A-1)^2) the family propagates from the lower corner, *provided*
the boxes with holes (one coordinate removed) also satisfy it.  This last condition
fails for sparse boxes: e.g. A=10, c=2 fails at (m,s)=(3,1), and A=15, c=1.2 fails
at (m,s)=(1,0).  Hence a uniform affine-minorant proof is impossible; the actual
zero profile (which is much denser at large k, and has a large tail mass) is
essential.  The affine audit below is still useful to delimit the dense regime.

This script checks the affine base x_k = 1/(c^2 (k+A-1)^2), using the exact Taylor
coefficients of Gamma(A)^2 / (Gamma(A+iz/c) Gamma(A-iz/c)) computed from the
polygamma series (mpmath, 50 digits).

It is numerical evidence, not a proof.
"""

import sys

import mpmath as mp

mp.mp.dps = 50


def e_affine(A, c, M):
    """e_s for x_k = 1/(c^2 (k+A-1)^2), s = 0..M."""
    K = M + 3
    L = [mp.mpf(0)] * (2 * K + 1)
    for i in range(1, K + 1):
        L[2 * i] = (-2 * (-1) ** i * mp.polygamma(2 * i - 1, A)
                    / mp.factorial(2 * i) / mp.mpf(c) ** (2 * i))
    E = [mp.mpf(0)] * (2 * K + 1)
    E[0] = mp.mpf(1)
    for n in range(1, 2 * K + 1):
        s = mp.mpf(0)
        for k in range(1, n + 1):
            s += k * L[k] * E[n - k]
        E[n] = s / n
    return [E[2 * s] for s in range(M + 1)]


def F(e, s, m):
    A = (2 * m + 4) * (2 * m + 3) * (2 * m + 2) * (2 * m + 1)
    B = 2 * (2 * m + 2) * (2 * m + 1)
    return A * e[s + 1] - B * e[s] + (e[s - 1] if s >= 1 else mp.mpf(0))


def audit_affine(As, cs, M):
    worst = None
    for A in As:
        for c in cs:
            e = e_affine(A, c, M + 1)
            for m in range(1, M + 1):
                for s in range(0, m + 1):
                    v = F(e, s, m)
                    sc = abs(e[s + 1]) + mp.mpf("1e-300")
                    r = v / sc
                    if worst is None or r < worst[0]:
                        worst = (r, A, c, m, s, v)
    return worst


if __name__ == "__main__":
    M = int(sys.argv[1]) if len(sys.argv) > 1 else 25
    As = [1, 1.25, 1.5, 2, 3, 5, 8, 10]
    cs = [0.5, 0.8, 1.0, 1.2, 1.4, 1.7, 2.0]
    w = audit_affine(As, cs, M)
    print(f"affine F-family audit, A in {As}, c in {cs}, m <= {M}")
    print(f"worst relative margin: {mp.nstr(w[0], 8)}")
    print(f"  at A={w[1]}, c={w[2]}, m={w[3]}, s={w[4]}, F={mp.nstr(w[5], 8)}")
