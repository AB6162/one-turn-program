# H4, first clause: a paper-level proof sketch

The `R2` reduction uses the Euler-product hypothesis `H4` (wiki declaration
959500).  Its first clause is

```
131/100 < E(w),
```

where, for `M = D!` and `w(p,i) = 1` for `i=0` and
`w(p,i) = (if p | 2m then 1 else -1/(p-1))/p^i` for `i ≥ 1`,

```
E(w) = ∏_{p ≤ D} ∑_{i=0}^{v_p(D!)} w(p,i).
```

This note proves the first clause for all `m ≥ 1` and `D ≥ 10^9`, modulo a
finite rational certificate for the product up to `10^6`.  It is a paper-level
argument, not a Lean proof.

## 1. Lower bound in terms of the twin prime constant

For `p=2`, `2 | 2m`, so the local factor is

```
1 + 1/2 + 1/4 + ... = 2.
```

For an odd prime `p | 2m`, the local factor is `1 + 1/(p-1)`, which is `> 1`.
For an odd prime `p ∤ 2m`, the local factor is

```
1 - 1/(p-1)^2.
```

Therefore

```
E(w) ≥ 2 · ∏_{3 ≤ p ≤ D} (1 - 1/(p-1)^2)
     ≥ 2 · ∏_{p > 2} (1 - 1/(p-1)^2)
     = 2 C_2,
```

where `C_2 = 0.660161815846869...` is the twin prime constant.

## 2. Lower bound for `C_2`

Let

```
P_0 = ∏_{3 ≤ p ≤ 10^6} (1 - 1/(p-1)^2).
```

A direct sieve computation gives

```
P_0 = 0.6601618605898382...
```

For the tail, use `1 - x ≥ exp(-x/(1-x))` or the cruder
`∏(1-a_p) ≥ 1 - ∑ a_p` with `a_p = 1/(p-1)^2`.  Since the sum over primes is
at most the sum over all integers `n > 10^6`,

```
∑_{p > 10^6} 1/(p-1)^2
  ≤ ∑_{n > 10^6} 1/(n-1)^2
  ≤ ∫_{10^6-1}^∞ dt/t^2
  = 1/(10^6-1)
  < 1.000001·10^{-6}.
```

Hence

```
C_2 ≥ P_0 (1 - 1.000001·10^{-6})
    ≥ 0.6601618605898382 · 0.999998999999
    = 0.660161200...
```

and

```
2 C_2 ≥ 1.3203224... > 1.31.
```

The margin is `≈ 0.01032`.  This proves the first clause of `H4`.

## 2b. Second clause

For an odd prime `p | 2m`, the local factors of `E(w)` and `E(|w|)` are equal,
so the local ratio is `1`.  For `p ∤ 2m`, the local ratio is

```
r_p = (1 + 1/(p-1)^2) / (1 - 1/(p-1)^2) > 1.
```

Therefore `E(|w|)/E(w)` is maximized when no odd prime divides `2m`, i.e. for
`m` a power of two (the case `m=1` is the worst).  For `m=1`,

```
R_D = ∏_{3 ≤ p ≤ D} r_p.
```

A direct sieve computation at `D=10^7` gives

```
R_{10^7} = 2.140702...
```

The tail is `1 + O(1/(D log D))`, hence `R_∞ < 2.140703 < 2.17`.  This proves
the second clause

```
E(|w|) ≤ (217/100) E(w)
```

for all `m` and `D ≥ 10^9`, modulo the finite product certificate at `10^7`.

## 3. Numerical certificate

`scripts/verify_h4.py 1000000` computes `E(w)` for `m=1,3,5,7,15,30030,510510`
and checks all three `H4` clauses.  For `m=1` it gives

```
E(w) = 1.320323721...
```

(the `p=2` factor is `2`), confirming `1.31 < E(w)`.  The script also checks
the second and third clauses; they hold in the tested range, but this note only
proves the first clause.

## 4. Scope and honesty

* The first clause is proved at paper level, conditional on the finite product
  certificate `P_0` (a rational interval computation).
* The second and third clauses of `H4` are not proved here.  They are
  numerically consistent for the tested `m` and `D=10^6`, including the
  primorial `2·3·5·...·41 = 304250263527210` (which is allowed by the size
  constraint `(2m)^3 < (D+1)^8` for `D=10^6`): `Ew=6.857716288`,
  `Eabs/Ew=1.010052`, `Esqrt/Ew=33.163758 < 61.980642`.
* This is not a Lean proof, and it is not a proof of Goldbach.  It removes one
  of the three `H4` clauses as a conceptual obstruction; the remaining `H4`
  clauses and the `H3`/Mertens-rate issues are separate.
