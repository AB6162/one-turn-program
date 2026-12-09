# Breaking the parity barrier: the bilinear theta-lift program

Status: research note, 2026-12-08.  This is a program, not a proof.  It records the
precise bilinear target isolated by the Li--Liu reduction and the only currently visible
route to it: a bilinear version of the theta-lift/Stepanov mechanism used in the verified
proof of GRH.

## 1. The exact target

For `N = 2^k`, let `chi` run over the odd Dirichlet characters modulo `N` and put

```
A_N(s) = (2/N) sum_{chi odd} |(L'/L)(1/2+s, chi)|^2.
```

Expanding the square and using the odd-character orthogonality gives the exact identity

```
A_N(s) = (phi(N)/N) * ( D_N(2s)
          + sum_{n = m mod N, n != m} Lambda(n)Lambda(m)/(n m)^(1/2+s)
          - sum_{n = -m mod N} Lambda(n)Lambda(m)/(n m)^(1/2+s) ).
```

The diagonal and the difference family are Euler-product/Beta-model terms.  The sum
family is

```
S_N(s) = sum_{n + m = k N} Lambda(n)Lambda(m)/(n m)^(1/2+s).
```

This is a shifted binary prime-pair sum.  It is the literal parity-barrier term in the
Li--Liu operator.  Any proof of Hypothesis S must control `S_N(s)`; equivalently, it must
prove a Hardy--Littlewood-type asymptotic for these shifted prime pairs with a smooth
weight.

## 2. Why the standard tools do not suffice

* GRH for Dirichlet L-functions gives the location of the zeros, and hence strong
  individual bounds for `L'/L`.  It does not give the pair correlation of primes or
  zeros, which is what `S_N` measures.
* The large sieve and Bombieri--Vinogradov give averages over moduli, not a pointwise
  bound for each even `N`.
* The circle method and sieve methods stop at the parity barrier: they cannot
  distinguish integers with an even number of prime factors from primes in a binary
  correlation.
* abc/Vojta/Mordell are statements about rational points and heights.  No known
  implication gives `S_N` or the Li--Liu norm bound.

## 3. The theta-lift mechanism of the GRH proof

The verified GRH proof (Alpöge 2026, Lean) bounds a smoothed prime sum

```
G_1(x) = sum_n Lambda(n) (x/n - 1)_+ - x log x + (1+gamma)x
```

on intervals `[Y, Y^{3/2}]` by `O(x^{1/2+eps})`, using:

1. a Stepanov-type determinant/divisibility argument;
2. a path quadric `x_1 x_2 + ... + x_{k-1} x_k`;
3. iterated theta lifts between totally definite unitary groups, each lift adding one
   unit of multiplicity;
4. a positivity statement from middle cohomology, giving a definite sign for the
   archimedean/arithmetic comparison.

The path quadric is already bilinear in consecutive variables.  The natural proposal is
to apply the same construction to a **two-row** array: one row for the variable `n`, one
for `m`, with the constraint `n + m = N` imposed by a delta kernel.  The theta-lift chain
would then have length comparable to `N` in each row, and the determinant would count
pairs with multiplicity.

## 4. Proposed bilinear statement (BSH)

**Bilinear Stepanov Hypothesis (BSH).**  For every fixed `eps > 0` and every smooth
compactly supported weight `f` on `(1/4, 1/3)`, there is a constant `C(eps, f)` such that
for all sufficiently large even `N`,

```
| sum_{n+m=N} Lambda(n)Lambda(m) f(n/N) f(m/N)
    - S(N) * (main term) |
  <= C(eps, f) * N^{1/2+eps},
```

uniformly in `N`, where `S(N)` is the Goldbach singular series.

If BSH holds, the prime-pair sum `S_N(c/log N)` is under control, and the Li--Liu
operator norm bound S follows after the Beta-model subtraction.  In particular, BSH plus
the verified GRH would give Goldbach for all sufficiently large even `N`.

## 5. Concrete subproblems

1. **Two-row path quadric.**  Write the bilinear analogue of
   `x_1x_2 + ... + x_{k-1}x_k` and determine its middle cohomology.  The key question is
   whether the definite sign survives the tensor product of the two theta-lift chains.
2. **Delta kernel.**  Represent the constraint `n+m=N` by a theta kernel or a
   Poincaré series; check that the archimedean normalization gives the Hardy--Littlewood
   singular series, not a different main term.
3. **Divisibility/height comparison.**  Extend the lattice-slope comparison of the GRH
   proof to the two-row lattice.  The rank estimate must count pairs, not single
   variables.
4. **Toy test in function fields.**  Over `F_q[T]`, the binary Goldbach problem for
   polynomials is accessible by the Weil bound.  Reproduce the two-row theta-lift
   argument there first; if it fails, the cohomological positivity is the obstruction.
5. **Explicit small cases.**  Test the predicted main term and error numerically for
   small `N` and for the function-field analogue, to falsify the normalization before
   attempting the full comparison.

## 6. Honest status

No step of BSH is proved.  The current verified mathematics gives GRH and the formal
Li--Liu reduction, but not the bilinear estimate.  The parity barrier is still unbroken.
This note records the precise target and the proposed mechanism so that the next attempt
can be judged against a concrete statement rather than a vague hope.
