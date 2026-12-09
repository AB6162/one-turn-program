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
