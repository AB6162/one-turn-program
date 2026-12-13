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
| 5000 | 0.5124 | yes |
| 5500 | 0.6999 | yes |
| 6000 | 0.5986 | yes |
| 7000 | 0.6573 | yes |
| 8000 | 0.6176 | yes |
| 10000 | 0.5121 | yes |
| 15000 | 0.4746 | yes |
| 30000 | 0.4122 | yes |
| 50000 | 0.3773 | yes |

With `Y0=3470` the worst ratio was `0.8496` at `D=3500`; extending the exact
table to `5000` removes the spikes.  The worst observed in the table is
`0.6999` at `D=5500`, so the margin is about `0.30`.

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
