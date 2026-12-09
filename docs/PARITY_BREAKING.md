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

## 3.1 What the rank-one toy says

Banks' expository account of the GRH proof (arXiv:2612.09198, Section 2.3) isolates the
mechanism with one derivative.  For an elliptic curve with CM by `K`, let
`alpha_j = u^{(j)}(0)`, where `u` is the inverse formal logarithm.  Then:

* size: `2 log |alpha_j| <= 2 log j! + O(j)`;
* divisibility: at an inert prime `p`, `alpha_j` is divisible by
  `p^{j(p^{-1}+p^{-3}+...)-O(log j/log p)}`.

The product formula gives

```
j * sum_{n <= j} Lambda(n)(1 - chi_d(n))/n  <=  2 log j! + O(j),
```

which is an upper bound for a one-variable prime sum.  The factor two is too large;
the full proof replaces the single derivative by a chain of `m` theta lifts, with
`m ~ sqrt(x)`, and the factor `1/m` produces the exponent `1/2`.

## 3.2 The chain-length budget is compatible with BSH

The chain length in the GRH proof is constrained by

```
m^2 <= x * (log x)^O(1),
```

because the local loss at one lift grows like `m`, and the total loss over `m` lifts
grows like `m^2`, while the budget is of size `x`.  This is exactly the constraint
that produces `m ~ sqrt(x)` and the error `x^{1/2+eps}`.

For a bilinear Goldbach sum of size `N`, the same budget reads `m^2 <= N`, so a chain
of length `m ~ sqrt(N)` is compatible with an error `N^{1/2+eps}`.  The exponent in
BSH is therefore not the obstruction.

## 3.3 The tensor-product collapse

The naive two-row construction, taking the tensor product of two one-variable theta
lifts of orders `j_1` and `j_2`, does **not** give a pair correlation.  The product
`alpha_{j_1} alpha_{j_2}` has:

* size `j_1! j_2!`;
* divisibility at an inert prime `(j_1+j_2)(p^{-1}+p^{-3}+...)`.

The product formula then gives the one-variable bound with total order `j_1+j_2`, not
a sum over pairs `n+m=N`.  The tensor product collapses to a linear estimate.

The correct object must therefore be a **Rankin--Selberg / theta lift with a
conjugate-character interaction**: the local factor must be `|L_p|^2` (or a product
of two distinct characters), not the square of a single one-variable lift.  This is
precisely the structure of the Li--Liu kernel
`L'/L(1/2+s, chi) * L'/L(1/2+z, chi^{-1})`.  The open problem is to build the
two-variable theta lift whose archimedean/height comparison has the same main-term
cancellation as the GRH proof.

## 3.4 The Rankin--Selberg theta lift

The local factor of the Li--Liu kernel is

```
(L'/L)(s, chi) * (L'/L)(z, chi^{-1}),
```

whose local factor at an unramified prime is `|1 - chi(p) p^{-s}|^{-2}`.  This is the
Rankin--Selberg local factor of `chi x chi^{-1}`, not the square of a single
one-variable lift.  The correct two-variable construction should therefore be a
theta lift for the Rankin--Selberg product, with the diagonal cycle in
`U(1) x U(1)` (or a higher-rank unitary group) as the arithmetic input.

The open comparison is:

1. construct the two-variable theta lift whose Fourier coefficients are
   `Lambda(n) Lambda(m)` with the constraint `n + m = N`;
2. compute its archimedean size (the analogue of `j!` in the rank-one toy);
3. compute its divisibility at inert primes (the analogue of
   `j(p^{-1}+p^{-3}+...)`, now with the interaction of the two characters);
4. show that the main terms cancel and the remainder is `O(N^{1/2+eps})`.

The tensor-product collapse shows that step 1 cannot be a product of two independent
one-variable lifts.  The interaction must be built into the theta correspondence, and
the Rankin--Selberg local factor is the natural candidate.

## 3.5 The diagonal cycle and the additive obstruction

The global constraint `n + m = N` should be imposed by a **diagonal cycle**, not by a
product of two independent lifts.  In the formal-group picture, let

```
Delta_N = { (z_1, z_2) : z_1 + z_2 = N }.
```

The two-variable theta lift is the period integral of
`vartheta_{j_1}(z_1) vartheta_{j_2}(z_2)` over `Delta_N`.  The local factors at the
primes are the Rankin--Selberg factors `|1 - chi(p)p^{-s}|^{-2}`; the diagonal cycle
is what turns the product of two one-variable sums into a convolution with the
constraint `n+m=N`.

In the **additive formal group** `G_a`, where `u(z)=z`, this construction reduces to
the classical circle method: the diagonal integral is the Fourier transform of the
prime measure, and the binary convolution is exactly the minor-arc problem.  The
minor arcs are where the parity barrier lives; the additive toy cannot prove BSH.

The CM case is different because the formal group is a Lubin--Tate group of height
two, and the derivatives have the divisibility at inert primes described in 3.1.
The open hope is that this divisibility controls the analogue of the minor arcs, and
that the diagonal theta lift produces the singular series with an `N^{1/2+eps}`
remainder.  This is not proved.

## 3.6 A negative check: the diagonal integral of `u` is not a pair sum

In the rank-one toy, `u(z)` has a simple pole at `0` with residue one.  The diagonal
integral of the product of two derivatives is a convolution of derivatives of `u`.
For the simplest case,

```
int u(z) u(N-z) dz = 2 u(N)
```

(up to the period normalization), which is a **one-variable** quantity.  More
generally, the convolution of `u^{(j_1)}` and `u^{(j_2)}` is a derivative of `u(N)`,
not a sum over pairs of primes.

This is the same collapse as in 3.3, seen at the level of the diagonal integral.  The
reason is that `u` is a formal logarithm, not the logarithmic derivative of the theta
function.  In the actual proof, the primes enter through the **logarithmic derivative**
of the theta lift, whose Fourier coefficients are `Lambda(n)`.  The correct toy must
therefore use the log-derivative of the theta function, and the diagonal integral of
the product of two log-derivatives is the convolution of the two prime measures.  This
is the Rankin--Selberg object of 3.4.

## 3.7 Host-group averaging: the most concrete adaptation

The GRH proof uses a host field

```
E = K(zeta_{q_1}),    Gal(E/K) = (Z/q_1 Z)^x,
```

with `q_1 = q_0 T`, where `T` is a power of 3 times a power of 2.  If `N | q_1`, the
reduction map `(Z/q_1 Z)^x -> (Z/N Z)^x` is surjective, so every Dirichlet character
modulo `N` inflates to a character of the host group.  This is verified in Lean:
`OneTurn.inflateDirichlet_injective` (`OneTurn/HostGroup.lean`).

The host group has order `f = T phi(q_0)`, which in the GRH proof is
`~ x^{2+8 eps}`.  For `x = N = 2^k` this is much larger than `N`, so the **full
odd-character family modulo N fits inside the host group**.  The chain length
`m ~ sqrt(N)` satisfies the same local-loss budget `m^2 <= N` that produces the
`x^{1/2}` error in the GRH proof.

This suggests the following adaptation:

1. choose the host field with `N | q_1`;
2. run the theta-lift/covolume comparison for the **full family** of odd characters
   modulo `N`, not just the powers of one fixed character;
3. the character average then produces the Li--Liu moment `A_N`, not a single
   character sum;
4. the main-term cancellation and the `1/m` factor give the `N^{1/2+eps}` bound.

The open points are:

* Theorems A, B, C of the GRH proof are stated for a fixed cyclic family (the powers
  of one character).  Extending the spanning/second-moment argument (Theorem B) to
  the full odd-character group is the main technical obstacle.
* The local data (ramified source forms, good forms, twists) depend on the character;
  one needs them to vary uniformly over the family.
* The main term of the covolume comparison must match the Li--Liu singular series,
  not the one-variable prime sum.

This is the most concrete route we have found because it reuses the verified GRH
machinery instead of inventing a new theta lift from scratch.

## 3.8 Two-stage adaptation: source average and target spanning

The host-group idea separates into two independent stages.

**Source stage (arithmetic).**  The host Galois group
`Gal(E/K) = (Z/q_1 Z)^x` acts on the source forms.  If `N | q_1`, the odd
characters modulo `N` are characters of this group (Lean: `inflateDirichlet_injective`).
Averaging the source forms over the full odd-character family produces the Li--Liu
moment

```
A_N(s) = (2/N) sum_{chi odd} |(L'/L)(1/2+s, chi)|^2.
```

The finite algebraic content of this average is already verified in Lean:
`oddCharPlancherel` is exactly the projection `G(N) = D(N) - P(N)` for the odd-character
family.

**Target stage (geometry).**  The target forms live on a unitary group and carry a
separate finite group `Gbar = prod_w GL_r(F_w)`.  Theorem B of the GRH proof is a
second-moment/spanning statement for the translates of the Poincaré series by `Gbar`.
It does not involve the Dirichlet characters directly; it is a geometric statement
about the target.

If both stages can be run with uniform local data, the covolume comparison of the GRH
proof bounds the source-side arithmetic sum, i.e. `A_N`.  The `1/m` factor with
`m ~ sqrt(N)` then gives the `N^{1/2+eps}` bound.

The two open points are now cleanly separated:

1. **Source uniformity.**  The ramified source forms, the good forms and the twists
   must vary uniformly over the full odd-character family.  The local data in the GRH
   proof depend on a fixed character; extending them to a family is the arithmetic
   work.
2. **Target spanning.**  Theorem B must hold uniformly for the family.  Its proof is
   a second moment of Poincaré series over `Gbar`; the character family does not enter
   this second moment, so this may be the easier of the two stages.

This separation is useful: it says the parity-barrier term is localized in the
**source** average, while the target geometry is character-independent.

## 3.9 Why the source stage may be feasible

In the GRH proof the source forms and the twist are built from the host field and the
integer `pi` with `pi * conjugate(pi) = N`.  They do **not** depend on the particular
Dirichlet character whose prime sum is being extracted.  The Dirichlet character enters
only at the final character average, through the choice of the retained family `K`
inside the host group.

In the released argument the retained family is a cyclic level: the primitive powers
of one fixed character, with weights `1` and `c = 1/(3o+1)`.  For the Goldbach problem
we want the retained family to be the **full odd-character group modulo N**.  The
orthogonality identity for the full group is exactly the Plancherel identity verified
in Lean (`oddCharPlancherel`); the weights become uniform, and the final average is the
Li--Liu moment `A_N`.

This suggests that the source stage is a finite character-count problem, not a new
theta-lift construction:

1. keep the source forms, the twist and the theta-lift chain of the GRH proof;
2. replace the cyclic retained family by the full odd-character group modulo `N`;
3. redo the orthogonality/weights (finite algebra, Plancherel);
4. the resulting prime sum is `A_N`.

The analytic input (divisibility, heights, covolume comparison) is unchanged.  The
remaining question is whether the main term of the covolume comparison, after the
full-family average, is the Li--Liu singular series and whether the error is still
`N^{1/2+eps}`.

This is the most optimistic reading of the host-group adaptation, and it is the next
calculation to attempt.

## 3.10 Quantitative obstruction: individual bounds are not enough

The host-group adaptation cannot work by applying the GRH prime-sum bound to each
character separately.  The sizes are decisive.

For `s = c/log N`, the Li--Liu moment is

```
A_N(s) = (2/N) sum_{chi odd} |S_chi|^2,
S_chi = sum_n Lambda(n) chi(n) n^{-1/2-s}.
```

The main term is `D_N(2s) = O((log N)^2)`.  On the other hand, the trivial bound is

```
|S_chi| <= sum_{n <= N} Lambda(n) n^{-1/2} = O(N^{1/2}),
```

so the sum of squares over `phi(N)/2 ~ N/2` characters is `O(N^2)`, and after the
`2/N` normalization one gets `O(N)`.  This is larger than the main term
`O((log N)^2)` by a factor `N/(log N)^2`.

The Alpöge--Claude bound is `|S_chi| = O(N^{1/2+eps})`, which is the same as the
trivial bound up to `N^eps`.  It is **not enough** to control `A_N`.  One needs the
average square `|S_chi|^2` to be `O((log N)^2)`, i.e.

```
|S_chi| = O(log N)
```

on average over the odd-character family.  This is a square-root cancellation of
order `N^{1/2}` in the character sum, which is exactly the prime-pair/parity input.

Consequently:

* the host-group adaptation is not a consequence of the verified GRH prime-sum bound;
* it requires a genuine second-moment estimate for `S_chi` over the odd-character
  family;
* that second moment is the Li--Liu moment, i.e. the parity-barrier object itself.

This is the precise quantitative reason why individual GRH-strength estimates cannot
break the parity barrier.

## 3.11 Toric adaptation: an abelian target group

The quantitative obstruction of 3.10 says that the target second moment must be a
second moment over the **Dirichlet characters**, not over a nonabelian `GL_r` group.
One way to force this is to replace the high-rank target unitary group by a product
of rank-one unitary groups (a torus):

```
U(Y_0)  ->  U(1) x ... x U(1)   (r factors).
```

Then the finite group is

```
Gbar = prod_w GL_1(F_w) = prod_w F_w^x,
```

which is **abelian**.  Its characters are products of Dirichlet characters of the
residue fields.  If the residue fields are chosen so that one factor is `Z/N`, the
characters include the full odd-character family modulo `N`.  The second moment over
`Gbar` is then a character second moment, exactly the object needed in 3.10.

The theta-lift chain can be applied factor by factor: each rank-one factor carries a
single theta lift, and the chain length `m` is distributed across the `r` factors.
The local divisibility at inert primes is additive across the factors, and the product
formula sees the total order.  The main term is the product of the local densities,
i.e. the Goldbach singular series.

The potential obstruction is the same one that makes the rank-one toy fail (Banks
2.3): a single rank-one theta lift loses a factor two in the divisibility, and the
spanning/nonvanishing theorem may require a genuinely higher-rank unitary group.  The
toric product might not have enough theta correspondence to make Theorem B true.  This
is the next thing to check: whether the spanning argument survives on
`U(1) x ... x U(1)`.

## 3.12 Parameter mismatch: the target rank is not small

Table 1 of the GRH proof (as reproduced in Banks, arXiv:2612.09198) fixes the scales

```
r ~ x^5,    k = r + 1 - m,    t = 5r,
```

where `x` is the length of the prime sum and `m ~ sqrt(x)` is the number of theta
lifts.  The target is a **single high-rank unitary group** of rank `r ~ x^5`, not a
product of rank-one factors.  The finite group is `Gbar = prod_w GL_r(F_w)`, which is
highly nonabelian.

The toric adaptation `U(1)^r` changes the representation theory completely:

* the theta correspondence on `U(1)` is one-dimensional and loses the factor two in
  divisibility (the rank-one toy);
* the spanning Theorem B uses the representation theory of `GL_r` with `r ~ x^5`, not
  of a product of `GL_1` factors;
* the rank increase per lift is `t = 5r`, so the chain is designed for a high-rank
  group.

A maximal torus of `U(r)` is abelian, but the theta lift restricted to the torus is not
the same as the theta lift on `U(r)`.  The toric adaptation would require a new proof
of Theorems A, B and C for the torus, not a substitution of groups.

This is a concrete parameter mismatch.  It does not prove that the adaptation is
impossible, but it shows that the high rank is essential to the GRH proof and cannot be
removed by simply taking a product of `U(1)` factors.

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

## 7. Wiki update (2026-12-09): a concrete parity certificate

The wiki review (`docs/WIKI_REVIEW.md`) found a second, more concrete route that
does not require the high-rank theta lift.  The `R2` Goldbach reduction reduces
Goldbach to Ramaré's two explicit Mertens estimates, a finite Euler-product
bound, and a parity certificate `H3`.  The certificate implies the weighted
Möbius inequality

```
- ∑_{d ≤ D, (d,2m)=1} μ(d) log d/φ(d) > 1,
D = D(m) = sqrt((2m)/sqrt(sqrt(2m))).
```

The infinite sum is an Euler product with constant `c(m) ≥ c(2) ≈ 1.32`; the
finite sum is minimized at small `D`.  The wiki checks the numerical worst point
`m = 92537 = 37·41·61`, `D = 96` (margin `≈ 0.103`) and all `m ≤ 40000`, and
has an analytic transfer for `D ≥ 10^9`.  The remaining gap is a certified
global minimization for the intermediate range, or an RH-strength tail bound
that lowers the analytic threshold.  This is a different parity-breaking
mechanism from BSH: it lives on the multiplicative `μ` side, not on the prime
pair side.

The wiki also contains a kernel-checked reduction of Bombieri--Vinogradov to a
pointwise GRH-strength bound (available from the verified GRH) and a
large-sieve second-moment `H2`.  That second moment is not the Li--Liu `S`, but
it is the right kind of character-average input and is recorded as a parallel
lead.

The `R1.H2.R1` wiki frontier is not a genuine reduction: its `H1` is the hard
implication from a squarefree-pair statement to Goldbach, and the frontier's
`solved def` label is a status artifact.  Do not treat its `H2` as the remaining
Goldbach target.  The Liouville--Goldbach theorem is a real parity-breaking
theorem for `λ`, but its rigidity proof uses complete multiplicativity and
`λ(2n) = -λ(n)`, so it does not transfer to the prime indicator; see
`docs/WIKI_REVIEW.md` §2.

### 7.1 The audited route: parity-constant decomposition

The `R2` parity certificate is the same inequality as the one studied in the
companion repository `AB6162/parity-constant`.  That repository proves at paper
level (using the PNT) the exact limit

```
lim_{D→∞} S(n,D)
  = - (n/φ(n)) · ∏_{p∤n} (1 - 1/(p-1)^2) ≤ -2C_2 = -1.3203236...
```

for even `n`, and the exact decomposition `S(n,D) = B(D) + R(n,D)`.  It reduces
`H3` to the correction-domination inequality `R(n,D(n)) ≤ R_max(D(n))`, the
one-variable envelope `B(D)+R_max(D)<-1`, and the uniform odd-sum bound
`B(x) ≤ -1.254`.  The numerical scan covers `n ≤ 3·10^8` with worst case
`n = 185074 = 2·92537`, `D = 96`.

The audited, prioritized plan is `docs/GOLDBACH_ATTACK_PLAN.md` (v2).  Its
primary analytic target is `B(x) ≤ -1.254`; the older PTT/Perron idea is kept
only as a fallback.  The Lean assets in `OneTurn/` are verified but belong to
the separate one-turn/Chowla track; the Li--Liu projection identity is the
bridge for the Bombieri--Vinogradov track.  The BSH theta-lift program remains
an exploratory fallback, not the main route.

**Correction of a false alarm (2026-12-09):** an earlier note claimed that the
`R2` main is vacuous because `H4` is false.  That computation omitted the prime
`p=2`: for `m=1`, `2 ∣ 2m`, so the local factor is `2`, and
`E(w)=2C_2=1.3203236...>1.31`.  Therefore `H4` is **not** false; it is an open
analytic hypothesis, and `R2.main` is conditional on it, not vacuous.  The
factor-2 repair is unnecessary.  The valid correction that remains is the
Mertens-rate issue (`docs/GOLDBACH_ATTACK_PLAN.md` §4.1).  The primary route
stays `R2`/`parity-constant`; the Bombieri–Vinogradov track is parallel.
