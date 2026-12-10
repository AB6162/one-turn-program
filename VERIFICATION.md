# Verification record

Toolchain: `leanprover/lean4:v4.33.1`
Mathlib commit: `0df444a360eaa60ab8c11dca51a86af692955474`

## Commands

The two files were checked against the pinned Mathlib with

```
lake env lean -j 1 -o OneTurn/Harmonic.olean OneTurn/Harmonic.lean
lake env lean -j 1 -o OneTurn/AffineCore.olean OneTurn/AffineCore.lean
lake env lean -j 1 -o OneTurn/Convexity.olean OneTurn/Convexity.lean
lake env lean -j 1 -o OneTurn/DenseLimit.olean OneTurn/DenseLimit.lean
lake env lean -j 1 -o OneTurn/AffineKernel.olean OneTurn/AffineKernel.lean
lake env lean -j 1 -o OneTurn/HarmonicCushion.olean OneTurn/HarmonicCushion.lean
lake env lean -j 1 -o OneTurn/LiuLiuProjection.olean OneTurn/LiuLiuProjection.lean
lake env lean -j 1 -o OneTurn/HostGroup.olean OneTurn/HostGroup.lean
```

Both exit with code `0`. The axiom audit was run with

```
#print axioms OneTurn.star_harmonic
#print axioms OneTurn.affine_m0_core
#print axioms OneTurn.hasOneTurn_of_convex
#print axioms OneTurn.hasOneTurn_of_second_difference_nonneg
#print axioms OneTurn.star_of_ratio
#print axioms OneTurn.star_of_moment_doubling
#print axioms OneTurn.star_continuum
#print axioms OneTurn.moment_second_difference_nonneg
#print axioms OneTurn.star_affine_kernel
#print axioms OneTurn.hF_nonneg
#print axioms OneTurn.middle_quad_nonneg
#print axioms OneTurn.oddCharSum_projection
#print axioms OneTurn.oddCharSum_weighted
#print axioms OneTurn.oddCharPlancherel
#print axioms OneTurn.inflateDirichlet_injective
```

## Output (verbatim)

```
'OneTurn.star_harmonic' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.affine_m0_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.hasOneTurn_of_convex' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.hasOneTurn_of_second_difference_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.star_of_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.star_of_moment_doubling' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.star_continuum' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.moment_second_difference_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.star_affine_kernel' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.hF_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.middle_quad_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.oddCharSum_projection' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.oddCharSum_weighted' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.oddCharPlancherel' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.inflateDirichlet_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Statements (verbatim from Lean)

```
OneTurn.star_harmonic : forall (y : Real), 0 < y -> forall (m : Nat),
  0 < (2*m+4)*(2*m+3)*(2*m+2)*(2*m+1) * OneTurn.E y (m+2)
    - 2*(2*m+2)*(2*m+1) * OneTurn.E y (m+1) + OneTurn.E y m

OneTurn.affine_m0_core : forall (p1 p3 u : Real),
  0 < p1 -> 0 <= p3 -> p3 <= 4*p1^2 -> 0 <= 12*(p1^2 - p3/6)*u^2 - 4*p1*u + 1

OneTurn.hasOneTurn_of_convex : forall {a : Nat -> Real},
  (forall m, a (m+1) - a m <= a (m+2) - a (m+1)) ->
  (exists N, forall m, N <= m -> a m < a (m+1)) ->
  OneTurn.HasOneTurn a

OneTurn.star_of_moment_doubling : forall (M : Nat -> Real),
  (forall m, 0 <= M m) ->
  (forall m, 2 * M (m+1) <= M (m+2)) ->
  forall m, 0 <= OneTurn.starA m * (M (m+2) / (2*(m+2))!)
    - OneTurn.starB m * (M (m+1) / (2*(m+1))!) + M m / (2*m)!

OneTurn.star_continuum : forall (S : Real), 0 < S -> forall (m : Nat),
  0 < (2*m+4)*(2*m+3)*(2*m+2)*(2*m+1) * OneTurn.Econt S (m+2)
    - 2*(2*m+2)*(2*m+1) * OneTurn.Econt S (m+1) + OneTurn.Econt S m

OneTurn.quadratic_core_cont : forall (m : Nat) (S : Real),
  0 < 4*(2*m+3)*(2*m+1)*S^2 - 4*(2*m+1)*S + 1

OneTurn.star_affine_kernel : forall (k m : Nat),
  0 <= ∫ (u : Real) in -Real.pi..Real.pi,
    (u^2 - 1)^2 * u^(2*m) * (1 + Real.cos u)^k

OneTurn.hF_nonneg : forall (y : Real), 1 <= y -> forall (m s : Nat), s <= m + 1 ->
  0 <= OneTurn.hF y m s
```

where `OneTurn.hF y m s = starA m * E y (s+1) - starB m * E y s + E y (s-1)`
(with the `s=0` term interpreted as `0`).

```
OneTurn.oddCharSum_projection : forall (N : Nat) [NeZero N] (n m : ZMod N),
  IsUnit m ->
  2 * OneTurn.oddCharSum N n m =
    (if n = m then (N.totient : Complex) else 0) -
      (if n = -m then (N.totient : Complex) else 0)
```

## Scope

These Lean theorems verify the algebraic cores only. The identification of `E y m` with the
elementary symmetric functions of the harmonic zero sequence uses the Weierstrass product for
`sinh` (classical, not formalized here). The identification of `p1, p3` with `psi'(A), psi'''(A)`
uses the polygamma series (classical, not formalized here). The numerical evidence is not a proof.

The harmonic-cushion application additionally uses, at paper level:

* the multi-affine identity `F_{s,m}(a,y) = F_{s,m}(y) + a F_{s-1,m}(y)` and its limiting
  extension from finite truncations to summable sequences;
* the explicit zero bound `gamma_k <= pi*k` (BMOB Theorem 1.1 plus the finite check in
  `scripts/zero_bound.py`);
* the Hadamard product under RH and the central nonvanishing/positivity discussed in
  `docs/CHOWLA_OBSTRUCTION.md`.

None of these paper-level steps is claimed as Lean-verified.

## Audit 2026-12-09 (this session)

Recompiled every file sequentially with the pinned toolchain:

```
lake env lean -j 1 -o OneTurn/Harmonic.olean OneTurn/Harmonic.lean
lake env lean -j 1 -o OneTurn/AffineCore.olean OneTurn/AffineCore.lean
lake env lean -j 1 -o OneTurn/Convexity.olean OneTurn/Convexity.lean
lake env lean -j 1 -o OneTurn/DenseLimit.olean OneTurn/DenseLimit.lean
lake env lean -j 1 -o OneTurn/AffineKernel.olean OneTurn/AffineKernel.lean
lake env lean -j 1 -o OneTurn/HarmonicCushion.olean OneTurn/HarmonicCushion.lean
lake env lean -j 1 -o OneTurn/LiuLiuProjection.olean OneTurn/LiuLiuProjection.lean
lake env lean -j 1 -o OneTurn/HostGroup.olean OneTurn/HostGroup.lean
lake env lean -j 1 -o OneTurn/ParityConstant.olean OneTurn/ParityConstant.lean
lake env lean -j 1 -o OneTurn/TotientMoebius.olean OneTurn/TotientMoebius.lean
lake env lean -j 1 -o OneTurn/LogProduct.olean OneTurn/LogProduct.lean
lake env lean -j 1 -o OneTurn/SingularSeries.olean OneTurn/SingularSeries.lean
```

All twelve exit with code `0` (only style warnings in `LiuLiuProjection.lean`
and `HostGroup.lean`).  The `#print axioms` audit over the fifteen theorems
listed above plus the eight new theorems again gives

```
[propext, Classical.choice, Quot.sound]
```

for every theorem.  The new file `OneTurn/ParityConstant.lean` contains

```
OneTurn.ParityConstant.local_factor
OneTurn.ParityConstant.special_multiplicative
OneTurn.ParityConstant.special_powers
```

and formalizes the local-factor/Euler-product core of the parity-constant
decomposition (Lemma 3.1 of `parity-constant/paper/parity_constant.md`).

The new file `OneTurn/TotientMoebius.lean` contains

```
OneTurn.TotientMoebius.sum_moebius_sq_div_totient
OneTurn.TotientMoebius.g_zeta_eq_h
```

and proves the Möbius--totient divisor identity
`∑_{e ∣ d} μ(e)^2 / φ(e) = d / φ(d)` for `d > 0`, over `ℚ`.  This was the
small missing lemma identified in the Mathlib audit.

The new file `OneTurn/LogProduct.lean` contains

```
OneTurn.LogProduct.one_add_sum_le_prod
OneTurn.LogProduct.one_add_log_le_prod_primeFactors
```

and proves the domination `1 + log d ≤ ∏_{p^a || d}(1 + a log p)` used to
repair the referee's gap in Lemma 3.2 of the parity-constant note.

The new file `OneTurn/SingularSeries.lean` contains

```
OneTurn.SingularSeries.singular_series_ge
```

and independently verifies the content of the LTS step
`GoldbachConjecture.goldbach.R3.H1.R2.H2`: `1.32 ≤ S n` for positive even `n`,
where `S n = 1.3203236316 * ∏_{p|n,p>2}(p-1)/(p-2)`.  The `.olean` files were
placed in `.lake/build/lib/lean/OneTurn/` for the audit and are not committed.

The numerical scripts of the companion repository `parity-constant` were also
re-run:

```
python3 numerics/verify_limit.py 1000000
python3 numerics/verify_general.py 1000000
python3 numerics/scan_parity.py 1000000
```

Outputs matched the committed README: `B(D)` approaches
`-2C_2 = -1.320323631693739`; the general formula matches for
`n=6,74,202,185074`; and `scan_parity.py` gives
`max S = -1.103046716136` at `n=185074`, `D=96`, with
`max correction S-B(D) = 0.357291979861` at `n=52762`, `D=59`.

The `H4` Euler-product clauses were also audited numerically with
`scripts/verify_h4.py 1000000`.  For `m=1,3,5,7,15,30030,510510` all three
clauses are `True/True/True`.  For `m=1`, `E(w)=1.320323721...=2C_2`, so the
first clause `1.31 < E(w)` holds with margin `0.0103`; this confirms that the
`p=2` local factor is `2` and retracts the earlier false alarm that omitted it.

This audit verifies the Lean algebraic cores and the reproducibility of the
numerical parity data.  It does **not** verify the paper-level parity-constant
formula in Lean, nor the correction-domination conjecture, nor `H3`, nor
Goldbach.
