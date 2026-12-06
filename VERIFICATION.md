# Verification record

Toolchain: `leanprover/lean4:v4.33.1`
Mathlib commit: `0df444a360eaa60ab8c11dca51a86af692955474`

## Commands

The two files were checked against the pinned Mathlib with

```
lake env lean -j 1 -o OneTurn/Harmonic.olean OneTurn/Harmonic.lean
lake env lean -j 1 -o OneTurn/AffineCore.olean OneTurn/AffineCore.lean
```

Both exit with code `0`. The axiom audit was run with

```
#print axioms OneTurn.star_harmonic
#print axioms OneTurn.affine_m0_core
```

## Output (verbatim)

```
'OneTurn.star_harmonic' depends on axioms: [propext, Classical.choice, Quot.sound]
'OneTurn.affine_m0_core' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Statements (verbatim from Lean)

```
OneTurn.star_harmonic : forall (y : Real), 0 < y -> forall (m : Nat),
  0 < (2*m+4)*(2*m+3)*(2*m+2)*(2*m+1) * OneTurn.E y (m+2)
    - 2*(2*m+2)*(2*m+1) * OneTurn.E y (m+1) + OneTurn.E y m

OneTurn.affine_m0_core : forall (p1 p3 u : Real),
  0 < p1 -> 0 <= p3 -> p3 <= 4*p1^2 -> 0 <= 12*(p1^2 - p3/6)*u^2 - 4*p1*u + 1
```

## Scope

These Lean theorems verify the algebraic cores only. The identification of `E y m` with the
elementary symmetric functions of the harmonic zero sequence uses the Weierstrass product for
`sinh` (classical, not formalized here). The identification of `p1, p3` with `psi'(A), psi'''(A)`
uses the polygamma series (classical, not formalized here). The numerical evidence is not a proof.
