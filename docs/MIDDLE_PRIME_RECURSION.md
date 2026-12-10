# A recursion for the middle-prime correction

The referee noted that the parity-constant note's middle-prime lemma only
covers `p > sqrt D`; the range `11 <= p <= sqrt D` is missing.  This note gives
an exact recursion that removes the `p`-coprimality condition and reduces the
missing range to smaller arguments.  It is a paper-level identity; it is not
yet formalized in Lean.

## 1. Definitions

For `x >= 1`, `m >= 1`, put

```
A(x;m) = sum_{f <= x, (f,m)=1, f odd} mu(f)/phi(f),
C(x;m) = sum_{f <= x, (f,m)=1, f odd} mu(f) log(f)/phi(f).
```

For the correction decomposition, the term attached to a set `E` with
`e = prod E` is

```
(1/phi(e)) * (log(e) * A(D/e;e) + C(D/e;e)).
```

The single middle prime `p` gives

```
R_p(D) = (1/(p-1)) * (log(p) * A(D/p;pn) + C(D/p;pn)).
```

## 2. The recursion

Let `p` be an odd prime with `p ∤ n`, and let `x >= 1`.  Splitting the sum over
`f` according to whether `p | f` gives the exact identities

```
A(x;pn) = A(x;n) + (1/(p-1)) * A(x/p;pn),        (R_A)

C(x;pn) = C(x;n)
        + (1/(p-1)) * (log(p) * A(x/p;pn) + C(x/p;pn)).   (R_C)
```

Proof of (R_A): the condition `(f,pn)=1` is `(f,n)=1` and `p ∤ f`.  Write
`f = p g` for the excluded terms.  Since `p ∤ n` and `(g,p)=1`,
`mu(p g) = -mu(g)` and `phi(p g) = (p-1) phi(g)`.  Therefore the excluded sum is

```
sum_{g <= x/p, (g,pn)=1} -mu(g)/((p-1) phi(g))
  = -(1/(p-1)) A(x/p;pn),
```

and (R_A) follows.  For (R_C), the same substitution gives
`log(p g) = log p + log g`, hence the excluded sum is
`-(1/(p-1)) (log p A(x/p;pn) + C(x/p;pn))`.

## 3. Iterated form

Iterating (R_A) while `x/p^j >= 1` gives

```
A(x;pn) = sum_{j >= 0} (1/(p-1)^j) * A(x/p^j;n),     (I_A)
```

with the convention that the sum stops when `x/p^j < 1`.  Similarly, (R_C)
gives a finite geometric expansion of `C(x;pn)` in terms of
`A(x/p^j;n)` and `C(x/p^j;n)`.

The point is that the right-hand sides no longer carry the condition `p ∤ f`;
the `p`-dependence is isolated in the geometric factor `1/(p-1)^j` and in the
shrunk arguments `x/p^j`.

## 4. Numerical checks

Using an exact sieve:

* `n=2`, `p=3`, `x=10`:
  `A(10;6)=0.5833333...`, while
  `A(10;2)=0.0833333...` and `(1/2)A(3;6)=0.5`; sum `0.5833333...`.
  `C(10;6)=-0.7266778...`, while
  `C(10;2)=-1.2759839...` and
  `(1/2)(log 3 * A(3;6) + C(3;6))=0.5493061...`; sum `-0.7266778...`.
* `n=2`, `p=5`, `x=100`:
  the same identity holds numerically to `1e-12`.

These checks confirm the algebra.

## 5. How this can close the `p <= sqrt D` gap

For `p <= sqrt D`, the problematic term is `A(D/p;pn)`.  Apply (I_A) with
`x = D/p`:

```
A(D/p;pn) = sum_{j >= 0} (1/(p-1)^j) * A(D/p^{j+1};n).
```

The arguments `D/p^{j+1}` decrease.  The first term `A(D/p;n)` is the
`p`-free sum; the remaining terms are geometrically smaller by `1/(p-1)`.
If the `p`-free sums satisfy a uniform bound such as `A(y;n) <= 1/12` (or the
paper's `a_k` bound in the relevant range), then the middle-prime term can be
bounded exactly as in the `p > sqrt D` case, with an extra geometric series.

The remaining tasks are:

1. Prove a uniform bound for `A(y;n)` on the `p`-free arguments (the
   `A(x;2) <= 1/12` lemma is the `n=2` case; numerically it holds up to
   `10^9`).
2. Control the `C`-expansion analogously.
3. Incorporate the small--middle cross terms such as `{3,11}`; the recursion
   for a set `E` can be applied prime by prime.

This is a concrete route to the missing `p <= sqrt D` range, not a reformulation
of the problem.  The identity itself is elementary and should be formalizable in
Lean; the analytic bound on the `p`-free sums is the remaining hard input.
