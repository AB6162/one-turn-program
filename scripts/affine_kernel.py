#!/usr/bin/env python3
"""The affine kernel theorem of the one-turn program.

For A > 1/2 and c > 0 let

    G_{A,c}(z) = Gamma(A)^2 / (Gamma(A + i z / c) Gamma(A - i z / c))
               = prod_{n >= 0} (1 + z^2 / (c^2 (A+n)^2))

be the generating function of the affine zero sequence gamma_n = c (A+n),
n >= 0.  The Cauchy beta integral gives the exact representation

    G_{A,c}(z) = (1/I_A) * int_{-pi}^{pi} exp(z u / c) (1 + cos u)^{A-1} du,

with I_A = int_{-pi}^{pi} (1 + cos u)^{A-1} du.  Consequently the elementary
symmetric functions e_m of x_n = 1/(c^2 (A+n)^2) are the moments of the
nonnegative kernel (1 + cos(u/c))^{A-1}:

    (2m)! e_m = (1/I_A) * int_{-pi}^{pi} (u/c)^{2m} (1 + cos u)^{A-1} du,

and therefore

    A_m e_{m+2} - B_m e_{m+1} + e_m
      = (1/I_A) * int_{-pi}^{pi} ((u/c)^2 - 1)^2 (u/c)^{2m} (1+cos u)^{A-1} du
      >= 0.

This proves the `(star)` convexity inequality for every affine zero sequence
with A > 1/2 and every c > 0.  This script checks the two identities to high
precision.  It is a numerical verification of exact identities, not a proof.
"""

import sys

import mpmath as mp

mp.mp.dps = 40


def I_A(A):
    return mp.quad(lambda u: (1 + mp.cos(u)) ** (A - 1), [-mp.pi, mp.pi])


def generating_identity(A, zs):
    I = I_A(A)
    out = []
    for z in zs:
        lhs = mp.quad(lambda u: mp.e ** (z * u) * (1 + mp.cos(u)) ** (A - 1),
                      [-mp.pi, mp.pi]) / I
        rhs = mp.gamma(A) ** 2 / (mp.gamma(A + 1j * z) * mp.gamma(A - 1j * z))
        out.append((z, lhs, rhs, abs(lhs - rhs) / abs(rhs)))
    return out


def moment_identity(A, M):
    I = I_A(A)
    # elementary symmetric functions from the polygamma expansion of log G
    K = M + 3
    L = [mp.mpf(0)] * (2 * K + 1)
    for i in range(1, K + 1):
        L[2 * i] = (-2 * (-1) ** i * mp.polygamma(2 * i - 1, A)
                    / mp.factorial(2 * i))
    E = [mp.mpf(0)] * (2 * K + 1)
    E[0] = mp.mpf(1)
    for n in range(1, 2 * K + 1):
        s = mp.mpf(0)
        for k in range(1, n + 1):
            s += k * L[k] * E[n - k]
        E[n] = s / n
    rows = []
    for m in range(M + 1):
        mom = mp.quad(lambda u: u ** (2 * m) * (1 + mp.cos(u)) ** (A - 1),
                      [-mp.pi, mp.pi]) / I
        model = mp.factorial(2 * m) * E[2 * m]
        rows.append((m, mom, model, (mom - model) / model))
    return rows


if __name__ == "__main__":
    M = int(sys.argv[1]) if len(sys.argv) > 1 else 6
    for A in [mp.mpf(1), mp.mpf(1.5), mp.mpf(2), mp.mpf(2.5), mp.mpf(3),
              mp.mpf(3.7), mp.mpf(5)]:
        print(f"A = {mp.nstr(A, 4)}")
        for z, l, r, err in generating_identity(A, [mp.mpf('0.3'), mp.mpf(1), mp.mpf(2)]):
            print(f"   z={mp.nstr(z, 3):>3}: generating identity rel. err {mp.nstr(err, 3)}")
        worst = max(abs(row[3]) for row in moment_identity(A, M))
        print(f"   moment identity k<= {M}: worst rel. err {mp.nstr(worst, 3)}")
