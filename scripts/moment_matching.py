#!/usr/bin/env python3
"""Moment matching by finite unions of arithmetic progressions (exploratory).

Motivation.  Under RH the completed L-function is

    G(z) = Lambda(1/2+z)/Lambda(1/2) = prod_k (1 + z^2 / gamma_k^2).

For a finite union of arithmetic progressions `gamma_n = c_i (A_i + n)`
(i = 1..N, n >= 0), the generating function is a product of affine factors

    G_model(z) = prod_i Gamma(A_i)^2 / (Gamma(A_i + i z / c_i) Gamma(A_i - i z / c_i)),

whose kernel is the convolution of the positive affine kernels (see
docs/PROGRAM.md §15); hence its moments satisfy the `(star)` convexity
inequality for every m.

The power sums p_j = sum_k 1/gamma_k^{2j} determine the elementary symmetric
functions e_m for m <= J via Newton's identities.  Therefore, if a model has
the same p_1..p_J as the true zero sequence, it has the same e_m, e_{m+1},
e_{m+2} for m <= J-2, hence the same `(star)_m`, and `(star)` transfers to the
true zeros.

This script computes the true power sums of the theta moments (correctly
normalised: M_m / M_0 = (2m)! e_m) and fits them with N progressions.  It is
numerical evidence for a possible transfer strategy, NOT a proof: the
existence of the matching for every J and every character is open, and it
cannot hold for arbitrary zero sequences (the power-law profile p=2.2 fails
`(star)`, so it cannot be matched).

Important: the affine kernel proof requires A_i > 1/2.  With that constraint
the matching is impossible for D = 293 already at J = 2: for A >= 1/2 one has
r(A) = (psi'''(A)/6)/(psi'(A))^2 <= 2/3, so for a union of progressions
p_2/p_1^2 <= 2/3, while the true zeros of D = 293 give 0.791.  The fits below
therefore use A_i < 1/2 (see docs/PROGRAM.md section 16, correction); the
affine `(star)` is numerically positive there but not proved.  Handle this
script as an exploratory tool, not as evidence for the proven affine range.

Usage: python3 scripts/moment_matching.py [D]
"""

import math
import sys

import numpy as np
from scipy.integrate import quad
from scipy.optimize import least_squares
from scipy.special import polygamma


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


def moments(D, kmax):
    N = abs(D)
    table = np.array([chi(D, m) for m in range(int(math.sqrt(N * 140)) + 5)], dtype=float)

    def theta(t):
        M = int(math.sqrt(N * 90 / (math.pi * t))) + 3
        m = np.arange(1, M + 1, dtype=float)
        w = table[1:M + 1].copy()
        if D < 0:
            w *= m
        return float(np.sum(w * np.exp(-math.pi * t * m * m / N)))

    def f(u):
        return theta(math.exp(2 * u)) * math.exp((1.5 if D < 0 else 0.5) * u)

    U = 0.5 * math.log(300 * N) + 1
    return np.array([4 * quad(lambda u: f(u) * u ** (2 * k), 0, U,
                              limit=500, epsabs=1e-13, epsrel=1e-11)[0]
                     for k in range(kmax + 1)])


def power_sums(M, J):
    """True p_j = sum 1/gamma_k^{2j}, with e_m = M_m / ((2m)! M_0)."""
    M0 = M[0]
    e = [M[m] / (math.factorial(2 * m) * M0) for m in range(J + 1)]
    p = [0.0] * (J + 1)
    for k in range(1, J + 1):
        s = k * e[k]
        for i in range(1, k):
            s -= (-1) ** (i - 1) * e[k - i] * p[i]
        p[k] = ((-1) ** (k - 1)) * s
    return e, p


def model_p(x, J):
    N = len(x) // 2
    out = np.zeros(J)
    for j in range(1, J + 1):
        s = 0.0
        for i in range(N):
            c, A = x[2 * i], x[2 * i + 1]
            s += c ** (-2 * j) * polygamma(2 * j - 1, A) / math.factorial(2 * j - 1)
        out[j - 1] = s
    return out


def fit(p, J, N, trials=80, seed=1):
    target = np.array(p[1:J + 1])
    rng = np.random.default_rng(seed)
    best = None
    for _ in range(trials):
        x0 = np.concatenate([[10 ** rng.uniform(-2, 0.8), 10 ** rng.uniform(-1.2, 1.2)]
                             for _ in range(N)])
        try:
            res = least_squares(lambda x: (model_p(x, J) - target) / np.abs(target),
                                x0, bounds=(1e-5, 200), max_nfev=1500)
        except Exception:
            continue
        r = np.linalg.norm(model_p(res.x, J) - target) / np.linalg.norm(target)
        if best is None or r < best[0]:
            best = (r, res.x)
    return best


if __name__ == "__main__":
    D = int(sys.argv[1]) if len(sys.argv) > 1 else 293
    M = moments(D, 10)
    e, p = power_sums(M, 8)
    print(f"D = {D}: M_0 = {M[0]:.6f}")
    print("e_1..e_4 =", [round(float(x), 6) for x in e[1:5]])
    print("p_1..p_6 =", [round(float(x), 6) for x in p[1:7]])
    print("sanity p_2 <= p_1^2:", p[2] <= p[1] ** 2)
    for N, J in [(2, 4), (3, 6)]:
        r, x = fit(p, J, N)
        print(f"N={N} progressions, J={J}: relative residual {r:.3e}")
        print("   params (c_i, A_i):", np.round(x, 5))
