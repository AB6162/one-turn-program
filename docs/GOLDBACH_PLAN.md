# Goldbach plan: Li–Liu, the spectral hypothesis S, and the parity barrier

Status: working document, 2026-12-08.  This file records what is verified, what is
conditional, and what mathematics is actually missing.  It is not a proof of Goldbach.

## 1. Verified input

The Riemann Hypothesis and the Generalized Riemann Hypothesis for Dirichlet
L-functions are formally verified in Lean (Alpöge, November 2026; certified by the
Lean FRO and the Mathlib Initiative).  The five checked statements are in
`Main.lean` of the Alpöge archive; in particular:

```
theorem LFunction_ne_zero_of_half_lt_re :
  ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N) (s : ℂ),
    1 / 2 < s.re → (χ ≠ 1 ∨ s ≠ 1) → DirichletCharacter.LFunction χ s ≠ 0

theorem LFunction_eq_zero_re :
  ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N) (s : ℂ),
    0 < s.re → s.re < 1 → DirichletCharacter.LFunction χ s = 0 → s.re = 1 / 2
```

Official record:

* <https://leanprover-community.github.io/blog> (joint statement, 2026-11-21)
* <https://math.mit.edu/~drew/grh/> (independent verification of the five theorems)
* <https://alpo.ge/remark.pdf> (Alpöge's note)

Scope: this is GRH for **Dirichlet L-functions**, not for Dedekind zeta functions of
arbitrary number fields, Hecke L-functions, or automorphic L-functions in general.

The 7 December 2026 archive <https://alpo.ge/statements_only.tar.gz> contains 41 Lean
files with statements only (41 `sorry`s, 7,424 lines).  It contains no proofs and no
definition of the proposed "absolute shtuka".  It is not usable as a mathematical
input.  The same applies to the abc/Vojta/Mordell/Roth/Zilber–Pink/Artin/Dedekind
statements in that archive.

## 2. The Li–Liu reduction

Li–Liu, *A conditional proof of the Goldbach conjecture* (Shandong MRC, 2026-11-13),
prove:

> GRH for Dirichlet L-functions + Hypothesis S (or Hypothesis R)
> ⇒ every sufficiently large even integer is a sum of two primes.

Official page:
<https://mrc.sdu.edu.cn/english/info/1018/1514.htm>

Since GRH is now a theorem, the remaining hypothesis is **S** (or the stronger R).
The paper defines, for each even N:

* odd Dirichlet characters modulo N and the exact projection
  `G(N) = D(N) - P(N)` of the weighted Goldbach correlation;
* the analytic kernel `P_N(s,z)` built from `L'/L(1/2+s,χ) L'/L(1/2+z,χ̄)`;
* the diagonal `D_N` and the Beta model `K_N`, with residual
  `E_N = P_N - D_N - K_N`;
* a compact self-adjoint Hilbert–Schmidt operator `T_N` with kernel
  `E_N(s,z̄) / ((1+s)(1+z̄))` on a Hardy strip;
* a spectral function `X_N(q)` whose zeros encode the eigenvalues of `T_N`;
* the norm bound `|G(N) - cS(N)| ≤ ||T_N||`.

Hypothesis S is a zero-free region for `X_N`, equivalently a bound on `||T_N||`
much stronger than the bound `||T_N|| ≪ (log N)^2` that GRH alone gives.

## 2.1 Formal status of the reduction

The Li--Liu conditional theorem has already been formalized in Lean:

* `subfish-zhou/conditional-goldbach-lean`: 102 reviewed declarations, 38 named results,
  275 Lean files, comparator-checked.  The main theorems are
  `theorem_1_1` (GRH + S ⇒ weighted Goldbach asymptotic) and `theorem_1_2`
  (GRH + R ⇒ sharper error), both with the spectral hypothesis as an explicit
  hypothesis.  The formalization does **not** prove S or R.

So the formal chain is not the bottleneck.  The bottleneck is the analytic
Hypothesis S.

## 3. What is actually missing

The gap is **not** GRH, and it is **not** the abc/Vojta/Mordell circle.  The gap is a
binary prime-pair correlation estimate: the operator `T_N` is built from sums over
pairs `n,m` with `n ≡ ±m (mod N)`, and its norm controls the Goldbach error.  The
off-diagonal `n + m = kN` terms are prime-pair sums.  Thus Hypothesis S is at least
as hard as a shifted Hardy–Littlewood asymptotic for prime pairs; the parity barrier
is still present.  (This is the content of the AI-generated but detailed note
<https://hexagonmath.org/2611.00966v1>; the note is not peer-reviewed and none of it
has been human-checked, so it is a lead, not a source.)

Consequences:

* The verified GRH removes one hypothesis from Li–Liu but does not break the parity
  barrier.  It leaves a stronger statement (S) than Goldbach itself.
* The 7 December abc/Vojta/Mordell statements, even if proved, are about Diophantine
  geometry and do not imply S or binary Goldbach by any known route.
* The one-turn/Sheth–Voo route is, for conductor > 97, equivalent to Chowla's central
  nonvanishing conjecture (see `docs/CHOWLA_OBSTRUCTION.md`); it is also blocked by a
  binary/central nonvanishing problem, not by a zero-density estimate.

## 3.1 Exact decomposition of the odd-character moment

For `N = 2^k`, put

```
A_N(s) = (2/N) sum_{chi odd} |(L'/L)(1/2+s, chi)|^2.
```

Expanding the square and using the odd-character orthogonality (the Lean-verified
`oddCharSum_projection`) gives the exact identity

```
A_N(s) = (phi(N)/N) * ( D_N(2s)
          + sum_{n = m mod N, n != m} Lambda(n)Lambda(m)/(n m)^(1/2+s)
          - sum_{n = -m mod N} Lambda(n)Lambda(m)/(n m)^(1/2+s) ).
```

The diagonal and the difference family are controlled by the Euler product and the
Beta model.  The **sum family** `n + m = k N` is a shifted prime-pair correlation.
For `s = c/log N` it is exactly the kind of binary prime-pair sum that the circle
method and sieve methods cannot reach because of the parity barrier.

This is the precise reason S is not a technical zero-density estimate: the moment
`A_N` contains the prime-pair sum as a literal summand.  Any proof of S must
control that summand, i.e. must break the parity barrier.

## 4. Work plan

### A. Formalize the exact projection identity

The finite character-orthogonality identity at the start of Li–Liu is

```
(2 / φ(N)) ∑_{χ odd} χ(n) conj(χ(m))
  = 1_{(n m, N)=1} (1_{n ≡ m (N)} - 1_{n ≡ -m (N)}).
```

This is a finite algebraic statement, provable in Lean from Mathlib's
`DirichletCharacter.sum_char_inv_mul_char_eq`.  It is the first link of the chain and
is independent of GRH.  **Done in Lean**: `OneTurn/LiuLiuProjection.lean`, theorem
`OneTurn.oddCharSum_projection`, verified with axioms
`[propext, Classical.choice, Quot.sound]`.

### B. Isolate the moment asymptotic

The spectral function `X_N` is controlled by the odd-character second moment

```
A_N(s) = (2/N) ∑_{χ odd} |(L'/L)(1/2+s, χ)|².
```

A necessary condition for S is a two-term asymptotic for `A_N(c/log N)` matching the
Conrey–Farmer–Zirnbauer ratios recipe.  Recent partial work toward S includes Yangbo Ye,
*Zero density in short strips and short-interval bounds toward Hypothesis S*
(arXiv:2610.15989, October 2026); it gives zero-density and short-interval estimates, not S.
Work items:

1. Compute `A_N(c/L)` numerically for small dyadic N and compare with
   `D_N(2c/L) + K_N(c/L,c/L)`.  This tests the model, not S.
2. Prove the diagonal and Beta-model expansions unconditionally from the Euler
   product and the functional equation.
3. Identify precisely which off-diagonal prime-pair estimate is needed; this is the
   parity-barrier step.

### C. Try the new theta-lift/Stepanov mechanism on a bilinear sum

The verified RH proof introduces iterated theta lifts and a path quadric
`x₁x₂ + ⋯ + x_{k-1}x_k` to mimic multiplicity in Stepanov's argument.  A possible new
route to Goldbach is a **bilinear** version of this mechanism for
`∑_{n+m=N} Λ(n)Λ(m)`.  Subproblems:

1. Write the RH proof's theta-lift chain in a two-variable form.
2. Determine whether the middle-cohomology positivity that gives the definite sign in
   the RH proof survives the bilinear specialization.
3. Test the mechanism on the function-field analogue of binary Goldbach, where the
   Weil conjectures are available.

This is a research program, not a finished argument.  It is recorded because it is
the only currently visible route that might break the parity barrier rather than
reformulate it.

### D. Verify, do not trust

Any claimed proof of S, abc, Vojta, etc. must pass the same tests as the RH proof:

* zero `sorry`, zero new axioms;
* independent compilation;
* statement comparison against a reference statement;
* a readable paper or outline.

Until then, statements-only archives are contracts, not theorems.

## 5. Wiki update (2026-12-09): the `R2` parity certificate

The Left to Solve wiki contains a genuine, kernel-checked Goldbach reduction that
is more concrete than the Li--Liu route.  The `R2` chain

```
R2.main              : H1 → H2 → H3 → Goldbach
R2.H2.R1.main        : H1 → H2 → R2.H2
R2.H2.R1.H1.R1.main  : H1 → H2 → R2.H2.R1.H1
R2.H2.R1.H1.R1.H2.R3.main : H1 → H2 → H3 → H4 → R2.H2.R1.H1.R1.H2
```

reduces Goldbach to four statements.  `H1` and `H2` are Ramaré's explicit
Mertens estimates; `H4` is a finite Euler-product bound.  The only genuinely new
parity statement is `H3`, an integer-only certificate which implies (via
`finite_box`) the clean inequality

```
1 + ∑_{d ≤ D, (d,2m)=1, Ω(d) even} log d/φ(d)
  < ∑_{d ≤ D, (d,2m)=1, Ω(d) odd} log d/φ(d),        (P)
D = D(m) = sqrt((2m)/sqrt(sqrt(2m))).
```

Equivalently, `-∑ μ(d) log d/φ(d) > 1`.  The infinite version is the Euler
product `F_m(s) = ∏_{p∤2m}(1 - 1/((p-1)p^s)) ~ c(m)s`; numerically
`c(m) ≥ c(2) ≈ 1.32`, and the finite sum is minimized at small `D`.

The wiki file checks the numerical worst point `m = 92537 = 37·41·61`,
`D = 96`, where the margin is `≈ 0.103`, and it checks all `m ≤ 40000` by
blocks.  The analytic transfer `transfer_large` covers `D ≥ 10^9`.  The gap is
a proof that no intermediate `m` gives a smaller margin.  This is a concrete
computer-assisted target: a certified global minimization over the excluded
prime sets, or an RH-strength tail bound that lowers the analytic threshold
below `10^9`.

The full review, including the `R1` status artifact and the Liouville--Goldbach
non-transfer argument, is in `docs/WIKI_REVIEW.md`.  The numerical audit is
`scripts/parity_minimizer.py`.

This does not prove Goldbach.  It identifies the `R2` parity certificate as the
most direct remaining target, and it explains why the wiki frontier's
`R1.H2.R1.H2` leaf is not a genuine reduction.

### 5.1 The parity-constant decomposition (the actual route to `H3`)

The same inequality `S(n,D(n)) < -1` is the subject of the companion repository
`AB6162/parity-constant`.  Its note
`paper/parity_constant.md` proves, at paper level and using the prime number
theorem, the exact limit

```
lim_{D→∞} S(n,D)
  = - (n/φ(n)) · ∏_{p∤n} (1 - 1/(p-1)^2),
```

so for even `n` the limit is at most `-2C_2 = -1.3203236...`.  It also proves the
exact decomposition `S(n,D) = B(D) + R(n,D)`, defines the correction maximum
`R_max(D)`, and reduces `H3` to:

1. the correction-domination inequality `R(n,D(n)) ≤ R_max(D(n))`;
2. the one-variable envelope `B(D) + R_max(D) < -1`;
3. the uniform odd-sum bound `B(x) ≤ -1.254`, which is the analytic input
   behind the middle-prime lemma.

The numerical scan covers `n ≤ 3·10^8` with the same worst case
`n = 185074 = 2·92537`.  The unified, audited plan is
`docs/GOLDBACH_ATTACK_PLAN.md` (v2).  Its primary analytic target is
`B(x) ≤ -1.254`, not a generic Perron bound: the parity-constant decomposition
already supplies the exact main term and the combinatorial reduction.

The Lean assets in `OneTurn/` belong to the separate one-turn/Chowla track
(`docs/CHOWLA_OBSTRUCTION.md`); they are verified, but they are not used by the
`R2` parity-constant route.  The Li--Liu projection identity is the bridge for
the parallel Bombieri--Vinogradov track in `docs/WIKI_REVIEW.md` §3.

**Critical correction (2026-12-09):** the `R2` reduction is vacuous because
`H4` is false.  For `m=1`, `E(w)=∏_{p≤D,p odd}(1-1/(p-1)^2)→C_2=0.66016...`,
while `H4` requires `131/100 < E(w)`.  The missing factor is `2`: the parity
sum is `2C_2=1.3203...`, while the `R2` `h` sums to `C_2`.  Therefore
`R2.main : H1 → H2 → H3 → H4 → Goldbach` is vacuous and does not prove
Goldbach.  Proving `H3` alone is not enough without a valid reduction.  The
priority is to repair the factor `2` in `R2` (or find another reduction of
`H3` to Goldbach); meanwhile the primary analytic track is Bombieri–Vinogradov
→ Li–Liu `S` (`docs/WIKI_REVIEW.md` §3).  The parity-constant work remains a
valid study of `H3`, but it is a subproject, not the current route.
