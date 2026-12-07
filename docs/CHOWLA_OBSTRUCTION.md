# The Chowla obstruction to the one-turn conjecture

This note records a structural consequence of the Sheth--Voo one-turn conjecture
(arXiv:2611.12152, Conjecture 1.5).  It is a paper-level argument; it uses the
Riemann Hypothesis (a theorem after Alpoge 2026) and the standard Hadamard
factorization of the completed Dirichlet L-function.

## Statement

Let `chi` be a primitive quadratic Dirichlet character and let
`Lambda(s) = (q/pi)^{(s+a)/2} Gamma((s+a)/2) L(s,chi)` be its completed
L-function (`a=0` for even `chi`, `a=1` for odd `chi`).  Put

```
M_m = Lambda^{(2m)}(1/2),    m = 0,1,2,...
```

the central even derivatives.  The one-turn conjecture asserts that the sequence
`(M_m)` is eventually strictly increasing and has at most one turning point
(`HasOneTurn` in the Left to Solve statement).

**Theorem.**  Assume RH.  If `Lambda(1/2)=0`, then `(M_m)` has infinitely many
turns; in particular `HasOneTurn` fails.

**Consequence.**  Under RH, the one-turn conjecture for primitive quadratic
characters implies Chowla's conjecture `L(1/2,chi) != 0` for quadratic Dirichlet
characters.  Conversely, for conductor `q>97`, the harmonic-cushion theorem plus
the explicit Bennett--Martin--O'Bryant--Rechnitzer zero bound proves one-turn
from `Lambda(1/2)>0` (see `docs/PROGRAM.md` §18).  Hence, in the range `q>97`,

```
one-turn  <=>  Lambda(1/2) > 0,
```

and the remaining open input is exactly the nonvanishing (and positivity) of the
central value.

## Proof

Assume `Lambda(1/2)=0`.  Since `Lambda(1/2+it)` is real and even in `t` (the root
number of a primitive quadratic character is `1`), the zero at `t=0` has even
order `2r`, `r>=1`.  Under RH the Hadamard product can be written as

```
Lambda(1/2+it) = C t^{2r} prod_{gamma>0} (1 - t^2/gamma^2),    C != 0,
```

where `gamma` runs over the positive zero ordinates.  Write
`P(t) = prod_{gamma>0}(1 - t^2/gamma^2) = sum_s (-1)^s e_s t^{2s}`, where
`e_s>0` are the elementary symmetric functions of `1/gamma^2`.  Differentiating
`2m` times at `t=0` gives `M_m=0` for `m<r`, and for `m=r+k`,

```
M_{r+k} = C (2r+2k)! (-1)^k e_k.
```

Thus the signs of `M_{r+k}` alternate with `k`, while their absolute values are
positive.  The sequence therefore contains arbitrarily long patterns
"increase followed later by decrease": for every `k` with `(-1)^k C > 0`, the
step from `M_{r+k}` to `M_{r+k+1}` is a strict increase, and the next step is a
strict decrease.  This contradicts the second clause of `HasOneTurn`.  QED.

## Scope and honesty

* The argument uses RH.  Without RH, zeros off the critical line do not produce
  the real factors `(1-t^2/gamma^2)`, and the alternation conclusion is not
  immediate.  In the present program RH is a theorem (Alpoge 2026).
* The positivity `Lambda(1/2)>0` is necessary for `HasOneTurn` for the same
  reason: if `Lambda(1/2)<0`, then `M_m = Lambda(1/2)(2m)! e_m` is negative and
  eventually decreasing, so there is no eventual strict increase.  Under GRH
  (Alpoge 2026) one has `Lambda(1/2)>=0` for primitive quadratic characters
  (Waldspurger in the even case; the odd case follows from GRH), so positivity is
  equivalent to nonvanishing.  In the computed range the central value is positive.
* The equivalence for `q>97` is the content of `docs/PROGRAM.md` §18: the
  harmonic-cushion theorem (Lean-verified in `OneTurn/HarmonicCushion.lean`)
  transfers the `(star)` inequality from the harmonic model to the actual zeros,
  and the explicit zero bound `gamma_k <= pi k` is proved from the BMOB theorem
  plus a finite check for `97<q<1323`.

Consequently, an unconditional proof of the Sheth--Voo one-turn conjecture would
give a proof of Chowla's conjecture for quadratic Dirichlet characters (at least
for conductor `>97`), which is a well-known open problem.  This is the precise
sense in which the one-turn conjecture is currently beyond the available
technology: the missing input is not a zero-density estimate but a central
nonvanishing theorem.

## Recent context (verified)

Durkan--Pearce-Crump (*Central non-vanishing of Dirichlet L-functions*, arXiv:2609.06167v3,
2026) prove that for every sufficiently large modulus `q != 2 mod 4`, at least `3/8 - o(1)`
of the primitive characters modulo `q` have `L(1/2,chi) != 0`.  This is a positive-proportion
result, not Chowla's conjecture for all characters.  The equivalence above therefore places
the one-turn conjecture strictly beyond the current positive-proportion technology: it needs
the remaining cases of central nonvanishing.
