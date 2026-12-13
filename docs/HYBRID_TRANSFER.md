# The hybrid transfer lemma for `H3`

This note records the current main route to `H3`: replace the `H1/H2` bounds at
small `y` by exact values of

```
A(y) = sum_{d<=y} mu(d)/d,
V(y) = sum_{d<=y} mu(d) log(y/d)/d,
```

and use the Ramaré bounds only for `y > Y0`.  This lowers the transfer
threshold from `10^9` to about `5000`.

It is a paper-level strategy with numerical evidence; it is not yet a proof.

## 1. The transfer inequality

For `m >= 1`, let `h_m` be the multiplicative function with local factors

```
h_m(p^a) = 1/p^a                 if p | 2m,
h_m(p^a) = -1/((p-1) p^a)        otherwise.
```

Put

```
H_m(D) = sum_{r<=D} h_m(r),
Err_m(D) = sum_{r<=D} |h_m(r)| ( |V(D/r)-1| + log(D) |A(D/r)| ).
```

The `R2` transfer argument proves `S(2m,D) < -1` whenever

```
1 + Err_m(D) < H_m(D).                                      (T)
```

The original `R2` proof bounds `|A|,|V-1|` by Ramaré's `H1/H2` for all `y`,
which gives a sufficient threshold `D >= 10^9`.

## 2. Hybrid exact/bound error

Fix `Y0` (candidate: `5000`).  Define

```
A~(y) = |A(y)|          for y <= Y0,   = H1bound(y)   for y > Y0,
V~(y) = |V(y)-1|        for y <= Y0,   = H2bound(y)   for y > Y0,
E~(y) = V~(y) + log(D) A~(y).
```

The hybrid error is

```
Err~_m(D) = sum_{r<=D} |h_m(r)| E~(D/r).
```

**Hybrid Transfer Lemma (HTL).**  For every `m >= 1` and every `D >= Y0`,

```
1 + Err~_m(D) < H_m(D).                                     (HTL)
```

If HTL holds, then `S(2m,D) < -1` for every `D >= Y0`.

## 3. Numerical evidence

For `m=1` and `Y0=5000`, exact `A,V` up to `5000` and the Ramaré bounds above:

| `D` | `Err~/(H-1)` | `1+Err~ < H` |
|---:|---:|:---:|
| 5000 | 0.0759 | yes |
| 5500 | 0.2463 | yes |
| 5616 | 0.3902 | yes |
| 6000 | 0.2349 | yes |
| 8000 | 0.2441 | yes |
| 10000 | 0.1760 | yes |
| 15000 | 0.2296 | yes |
| 30000 | 0.2357 | yes |
| 50000 | 0.1953 | yes |
| 100000 | 0.1583 | yes |
| 1000000 | 0.1120 | yes |

The full scan `scripts/hybrid_scan.py 1000000` gives the maximum over
`5000 <= D <= 10^6` as

```
max ratio 0.39021528... at D = 5616.
```

The earlier preliminary table (`0.5124, 0.6999, ...`) came from a direct code
with a normalization inconsistency; the convolution scan is authoritative.
The margin is now about `0.61`, not `0.30`.  This is numerical evidence, not a
proof.

## 4. Proof strategy

### 4.1 Split at `r0 = D/Y0`

For `D >= Y0`, split the sum:

```
Err~_m(D)
  = sum_{r <= D/Y0} |h_m(r)| E~(D/r)          (head, y > Y0)
  + sum_{r > D/Y0} |h_m(r)| E~(D/r).          (tail, y <= Y0)
```

* Tail: `D/r <= Y0`, so `E~` is the exact table; bound
  `sum_{r > D/Y0} |h_m(r)| E~(D/r)` by the maximum exact error times the
  absolute mass of the tail.  The absolute mass is controlled by the Euler
  product (or by `H4`'s absolute-mass clause).
* Head: `y = D/r > Y0`; `E~(y)` is bounded by the `H1/H2` step functions.
  For `Y0=5000` and `D` in the dangerous range just above `5000`, the head has
  only `r=1`; for larger `D`, the number of head terms grows but the `h_m(r)`
  weights decay.  Bound the head by a sum over `r <= D/Y0` of
  `|h_m(r)|` times the maximum `H1/H2` bound.

### 4.2 Monotonicity in `D`

The `H1/H2` bounds are step functions with breakpoints at
`687, 3155, 3470, 24270, 96955`.  Between breakpoints, `log D` increases
slowly and the `h_m` weights are fixed; a finite check at the breakpoints plus
an interval bound should cover the range.  The numerical evidence says the
worst is near `D=5500`; the proof should confirm this.

### 4.3 Monotonicity in `m`

If an odd prime `p` divides `2m`, the local factor of `h_m` changes from
`-1/((p-1)p^a)` to `1/p^a`.  Both `H_m` and the absolute mass increase; the
numerical evidence says `Err/(H-1)` decreases.  A termwise comparison of the
local factors should prove that the worst case is `m=1` (only `p=2` divides
`2m`).  This is the key monotonicity lemma.

## 5. Remaining inputs

1. **Exact table** of `A(y),V(y)` for `y <= 5000` (finite rational/interval
   certificate; can be computed and later formalized).
2. **Monotonicity in `D`** between the `H1/H2` breakpoints.
3. **Monotonicity in `m`** (worst case `m=1`).
4. **Absolute mass bound** for `h_m`; the `H4` first two clauses suffice, or a
   direct Euler-product bound.

If these are proved, HTL gives `H3` for all `D >= 5000`.  The remaining finite
range `D < 5000` is a separate computation; the paper's scan covers
`n <= 3*10^8` (`D <= 1513`), so the gap is `1513 < D < 5000`.

## 6. Why this matters

HTL bypasses the correction-domination conjecture and the referee's
middle-prime/cross-term gaps for the tail `D >= 5000`.  It does not need the
strong Mertens rate.  The price is the finite range `D < 5000`, which is a
large but finite computation.  This is currently the shortest visible path to
`H3`.

## 7. Exact monotonicity in `m`: the convolution identity

The numerical monotonicity in `m` is not an accident; it is an exact
convolution identity.

Let `h_1` be the case `m=1`, and define a multiplicative function `g_m` by

```
g_m(1) = 1,
g_m(p^a) = 1/(p-1)^a     if p is odd and p | m,
g_m(p^a) = 0             otherwise (p=2 or p ∤ m, a >= 1).
```

All values of `g_m` are nonnegative.  Then

```
h_m = h_1 * g_m.                                           (C)
```

Proof at prime powers.  For `p | m` odd, the local generating functions are

```
H_1,p(t) = 1 - t/((p-1)(p-t)),
H_m,p(t) = 1 + t/(p-t) = p/(p-t),
G_m,p(t) = 1/(1 - t/(p-1)).
```

Their product is `H_m,p(t)`, so the local convolution matches at every
`p^a`.  For `p=2` or `p ∤ m`, `g_m(p^a)=0` for `a>=1`, so the convolution is
just `h_1(p^a)=h_m(p^a)`.  By `IsMultiplicative.eq_iff_eq_on_prime_powers`,
(C) holds.  A numerical check for `m=3,15,30030` and `D=200` gives
`H_m(D) - (h_1*g_m)(D) < 2e-15`.

Consequences:

```
H_m(D) = sum_{d<=D} g_m(d) H_1(D/d),
|h_m(r)| <= sum_{d|r} g_m(d) |h_1(r/d)|,
Err_m(D;T) <= sum_{d<=D} g_m(d) Err_1(D/d;T),
```

where `T = log D`.  The correct target is the **weighted master inequality**

```
sum_{d<=D} g_m(d) Err_1(D/d;T)
  <= c sum_{d<=D} g_m(d)(H_1(D/d)-1)                         (M_w)
```

for every `m` and some `c < 1`.  If (M_w) holds, then

```
Err_m(D;T) <= c sum_{d<=D} g_m(d)(H_1(D/d)-1)
           = c (H_m(D) - G_m(D))
           <= c (H_m(D)-1),
```

because `G_m(D) = sum_{d<=D} g_m(d) >= 1`.  Hence HTL for **all** `m` follows
from (M_w).

For `m=1`, `g_1(1)=1` and `g_1(d)=0` for `d>1`, so (M_w) is exactly the
`m=1` HTL at `X=D`.  For `m>1`, the weights `g_m(d)` decay geometrically and
the numerical HTL ratios are small (`0.048` for `m=3`, `0.042` for `m=15`,
`0.051` for `m=30030` at `D=10^6`).

The **unweighted** inequality `Err_1(X;T)<=c(H_1(X)-1)` for all `X<=D` would
be too strong: for fixed `X` and `D→∞`, the factor `T/log X` grows.  The
weighted form (M_w) is the right target; the decay of `g_m(d)` absorbs that
growth.  This is the remaining analytic input.

## 8. Tail strategy for `D > 10^6`

The convolution scan verifies the `m=1` HTL for `5000 <= D <= 10^6` with
maximum ratio `0.3902` at `D=5616`.  For `D > 10^6` one can split the error at
`r = D/5000`:

* `D/r <= 5000`: use the exact `A,V` table;
* `D/r > 5000`: use the Ramaré `H1/H2` bounds.

Let `a(r)=|h_1(r)|` and `M(R)=sum_{r>R} a(r)`.  Numerically,

| `R` | `M(R)` |
|---:|---:|
| 200 | 0.0744 |
| 2000 | 0.0137 |
| 20000 | 0.00219 |
| 200000 | 0.00027 |

The tail decays roughly like `c/log R`.  This is important: for `D` large, the
factor `T=log D` in the `H1` bound is canceled by the `1/log(D/5000)` tail
mass, so the `y>5000` part stays bounded.  A rigorous bound
`M(R) <= C/log R` (a positive multiplicative Mertens-type estimate, much
easier than the Möbius rate) would give a dyadic bound for all `D>10^6`.

A crude dyadic bound with `C=0.1` gives `0.293` at `D=10^6`, `0.211` at
`10^8`, `0.165` at `10^12`, below the `0.32` margin; but the interval masses
need to be bounded more sharply than by the tail at the interval endpoint.
The remaining analytic task is exactly this interval-mass estimate.  The
finite scan already covers the dangerous small `D`; the tail only needs a
coarse positive-mass bound.

### 8.1 Sharper interval mass and the dyadic bound

The crude tail bound is too lossy because it overcounts the same mass in every
dyadic interval.  The right object is the **interval mass**

```
I(R) = A(2R) - A(R),    A(R) = sum_{r<=R} |h_1(r)|.
```

Numerically:

| `R` | `I(R)` | `I(R) log^2 R` |
|---:|---:|---:|
| 200 | 0.02960 | 0.831 |
| 1000 | 0.00924 | 0.441 |
| 10000 | 0.001665 | 0.141 |
| 100000 | 0.0002767 | 0.0367 |
| 10^6 | 4.40e-5 | 0.0084 |

The quantity `I(R) log^2 R` decreases; numerically

```
I(R) <= 1/log^2 R        for R >= 200.                    (I)
```

Assume (I).  Split the `m=1` error into dyadic intervals
`y = D/r in [2^j, 2^{j+1})`, i.e. `r in (D/2^{j+1}, D/2^j]`.  On the
`j`-th interval use:

* the exact `A,V` table if `2^{j+1} <= 5000`;
* the Ramaré `H1/H2` bounds otherwise;
* the interval mass bound `I(D/2^{j+1}) <= 1/log^2(D/2^{j+1})`.

A direct evaluation of this dyadic sum gives

| `D` | dyadic bound with `C=1` |
|---:|---:|
| `10^6` | 0.296 |
| `10^8` | 0.285 |
| `10^12` | 0.168 |
| `10^20` | 0.256 |

All are below the margin `H_1(D)-1 = 0.3203...`.  The finite convolution scan
already covers `5000 <= D <= 10^6` with maximum `0.3902`; the dyadic bound
covers `D > 10^6`.

Therefore the `m=1` HTL follows from the single positive interval estimate
(I).  This is much weaker and more concrete than the original Mertens-rate
problem: `a(r)=|h_1(r)|` is nonnegative and multiplicative, with
`a(p)=1/(p-1)`.

The remaining task is to prove (I) for all `R >= 200`.  This is a
Selberg--Delange / Dirichlet-hyperbola estimate for a positive multiplicative
function; the numerical margin is comfortable (`I log^2 R <= 0.83`).

### 8.2 A safer split: scan to `10^8` and a weaker interval bound

A stronger computational certificate is obtained by extending the convolution
scan to `N = 10^8`.  The C# implementation `hybrid_scan.cs` (same Dirichlet
convolution) completed in `46` seconds and gives

```
N=100000000  max ratio 0.39021529192185384  at D=5616.
```

This is **identical** to the `N=10^6` maximum: no later spike up to `10^8`.
The finite range `5000 <= D <= 10^8` is therefore covered by the scan, and only
`D > 10^8` remains for the analytic tail.

For `D > 10^8`, `R = D/5000 > 20000`.  At `R=20000` the numerical value is
`I(R) log^2 R = 0.094`, and it decreases.  Therefore the much weaker interval
bound

```
I(R) <= 0.2 / log^2 R        for R >= 20000                 (I')
```

has a factor-two numerical margin.  With `C=0.2` the dyadic bound for the
`m=1` error is about `0.06` at `D=10^8`, far below the `0.3203` margin.

So the practical proof architecture is:

1. scan `5000 <= D <= 10^8` (finite, C# convolution);
2. prove the positive interval estimate (I') for `R >= 20000`;
3. combine with the exact `A,V` table and the `H1/H2` bounds.

This avoids the sharp `C=1` constant and makes the remaining analytic lemma
(Selberg--Delange for the positive multiplicative function `a`) more
tractable.
