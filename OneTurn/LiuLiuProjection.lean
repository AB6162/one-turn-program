import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.FieldTheory.IsSepClosed
import Mathlib.Analysis.Complex.Polynomial.Basic

set_option maxHeartbeats 4000000

/-!
# The Li--Liu odd-character projection identity

Li and Liu, *A conditional proof of the Goldbach conjecture* (2026), start from the
finite orthogonality relation

```
(2 / φ(N)) ∑_{χ odd} χ(n) χ(m)⁻¹
  = 1_{(nm,N)=1} (1_{n=m} - 1_{n=-m})
```

for odd Dirichlet characters modulo `N`.  This file formalizes the unit case of that
identity.  It is the first finite link of the Li--Liu reduction and is independent of
GRH.

The characters are `ℂ`-valued; `χ(m)⁻¹` is the conjugate of `χ(m)` because `χ` is
unitary on units.
-/

namespace OneTurn

open scoped BigOperators

variable {N : ℕ} [NeZero N]

/-- Sum over the odd Dirichlet characters modulo `N`. -/
noncomputable def oddCharSum (N : ℕ) [NeZero N] (n m : ZMod N) : ℂ :=
  ∑ χ : DirichletCharacter ℂ N, if χ (-1) = -1 then χ n * χ m⁻¹ else 0

/-- A Dirichlet character takes the value `±1` at `-1`. -/
lemma dirichlet_char_neg_one_eq_one_or_neg_one (χ : DirichletCharacter ℂ N) :
    χ (-1) = 1 ∨ χ (-1) = -1 := by
  have h : χ (-1) * χ (-1) = 1 := by
    rw [← map_mul]
    norm_num
  exact sq_eq_one_iff.mp (by simpa [sq] using h)

/-- The indicator of odd characters is `(1 - χ(-1))/2`. -/
lemma odd_indicator_eq (χ : DirichletCharacter ℂ N) :
    (if χ (-1) = -1 then (1 : ℂ) else 0) = (1 - χ (-1)) / 2 := by
  rcases dirichlet_char_neg_one_eq_one_or_neg_one χ with h | h
  · simp [h]
    norm_num
  · simp [h]

/-- `χ(-n) = χ(-1) χ(n)`. -/
lemma char_neg_apply (χ : DirichletCharacter ℂ N) (n : ZMod N) :
    χ (-n) = χ (-1) * χ n := by
  rw [show -n = (-1 : ZMod N) * n by ring, map_mul]

/-- The Li--Liu odd-character projection identity, in the unit case. -/
theorem oddCharSum_projection (n m : ZMod N) (hm : IsUnit m) :
    2 * oddCharSum N n m =
      (if n = m then (N.totient : ℂ) else 0) -
        (if n = -m then (N.totient : ℂ) else 0) := by
  haveI : HasEnoughRootsOfUnity ℂ (Monoid.exponent (ZMod N)ˣ) := inferInstance
  -- Rewrite the odd indicator and split into two full character sums.
  have hpoint : ∀ χ : DirichletCharacter ℂ N,
      (if χ (-1) = -1 then χ n * χ m⁻¹ else 0)
        = (1 / 2) * (χ n * χ m⁻¹ - χ (-n) * χ m⁻¹) := by
    intro χ
    rcases dirichlet_char_neg_one_eq_one_or_neg_one χ with h | h
    · have hn' : χ (-n) = χ n := by
        rw [char_neg_apply, h, one_mul]
      rw [if_neg (by norm_num [h]), hn']
      ring
    · have hn' : χ (-n) = -χ n := by
        rw [char_neg_apply, h]
        ring
      rw [if_pos h, hn']
      ring
  have hsum : oddCharSum N n m =
      (1 / 2) * ((∑ χ : DirichletCharacter ℂ N, χ n * χ m⁻¹)
        - (∑ χ : DirichletCharacter ℂ N, χ (-n) * χ m⁻¹)) := by
    rw [oddCharSum]
    simp_rw [hpoint]
    rw [← Finset.mul_sum, Finset.sum_sub_distrib]
  rw [hsum]
  have h1 := DirichletCharacter.sum_char_inv_mul_char_eq (R := ℂ) (n := N) (a := m) hm n
  have h2 := DirichletCharacter.sum_char_inv_mul_char_eq (R := ℂ) (n := N) (a := m) hm (-n)
  have hcomm : (∑ χ : DirichletCharacter ℂ N, χ n * χ m⁻¹)
      = ∑ χ : DirichletCharacter ℂ N, χ m⁻¹ * χ n := by
    apply Finset.sum_congr rfl
    intro χ _
    ring
  have hcomm2 : (∑ χ : DirichletCharacter ℂ N, χ (-n) * χ m⁻¹)
      = ∑ χ : DirichletCharacter ℂ N, χ m⁻¹ * χ (-n) := by
    apply Finset.sum_congr rfl
    intro χ _
    ring
  have h1' : (∑ χ : DirichletCharacter ℂ N, χ m⁻¹ * χ n)
      = if n = m then (N.totient : ℂ) else 0 := by
    rw [h1]
    exact if_congr eq_comm rfl rfl
  have hneg_iff : (m = -n) ↔ (n = -m) := by
    constructor
    · intro h
      have := congrArg Neg.neg h
      simpa using this.symm
    · intro h
      have := congrArg Neg.neg h
      simpa using this.symm
  have h2' : (∑ χ : DirichletCharacter ℂ N, χ m⁻¹ * χ (-n))
      = if n = -m then (N.totient : ℂ) else 0 := by
    rw [h2]
    exact if_congr hneg_iff rfl rfl
  rw [hcomm, hcomm2, h1', h2']
  by_cases hnm : n = m <;> by_cases hneg : n = -m <;>
    simp [hnm, hneg]

/-- Weighted Plancherel identity for the odd-character family (the finite content of
Li--Liu (2.1)--(2.2)).  The indicator `IsUnit m` is the extension by zero at nonunits. -/
theorem oddCharSum_weighted (a b : ZMod N → ℂ) :
    2 * (∑ m : ZMod N,
          if IsUnit m then b m * ∑ n, a n * oddCharSum N n m else 0)
      = (N.totient : ℂ) *
          ((∑ m : ZMod N, if IsUnit m then a m * b m else 0)
            - (∑ m : ZMod N, if IsUnit m then a (-m) * b m else 0)) := by
  classical
  have hsum1 : ∀ m : ZMod N,
      (∑ n : ZMod N, a n * (if n = m then (1 : ℂ) else 0)) = a m := by
    intro m
    simp_rw [mul_ite, mul_one, mul_zero]
    simpa using Finset.sum_ite_eq' Finset.univ m a
  have hsum2 : ∀ m : ZMod N,
      (∑ n : ZMod N, a n * (if n = -m then (1 : ℂ) else 0)) = a (-m) := by
    intro m
    simp_rw [mul_ite, mul_one, mul_zero]
    simpa using Finset.sum_ite_eq' Finset.univ (-m) a
  have hterm : ∀ m : ZMod N,
      2 * (if IsUnit m then b m * ∑ n, a n * oddCharSum N n m else 0)
        = (N.totient : ℂ) *
            ((if IsUnit m then a m * b m else 0)
              - (if IsUnit m then a (-m) * b m else 0)) := by
    intro m
    by_cases hm : IsUnit m
    · simp only [hm, if_true]
      have hpoint : ∀ n : ZMod N,
          2 * (a n * b m * oddCharSum N n m)
            = (N.totient : ℂ) *
                (a n * b m * ((if n = m then (1 : ℂ) else 0)
                  - (if n = -m then (1 : ℂ) else 0))) := by
        intro n
        rw [show 2 * (a n * b m * oddCharSum N n m)
            = a n * b m * (2 * oddCharSum N n m) by ring]
        rw [oddCharSum_projection n m hm]
        have hif1 : (if n = m then (N.totient : ℂ) else 0)
            = (N.totient : ℂ) * (if n = m then (1 : ℂ) else 0) := by
          by_cases h : n = m <;> simp [h]
        have hif2 : (if n = -m then (N.totient : ℂ) else 0)
            = (N.totient : ℂ) * (if n = -m then (1 : ℂ) else 0) := by
          by_cases h : n = -m <;> simp [h]
        rw [hif1, hif2]
        ring
      calc
        2 * (b m * ∑ n, a n * oddCharSum N n m)
          = ∑ n, 2 * (a n * b m * oddCharSum N n m) := by
              rw [Finset.mul_sum, Finset.mul_sum]
              apply Finset.sum_congr rfl
              intro n _
              ring
        _ = ∑ n, (N.totient : ℂ) *
              (a n * b m * ((if n = m then (1 : ℂ) else 0)
                - (if n = -m then (1 : ℂ) else 0))) := by
              apply Finset.sum_congr rfl
              intro n _
              exact hpoint n
        _ = (N.totient : ℂ) * (b m *
              ((∑ n, a n * (if n = m then (1 : ℂ) else 0))
                - (∑ n, a n * (if n = -m then (1 : ℂ) else 0)))) := by
              rw [← Finset.mul_sum]
              congr 1
              rw [show (∑ n, a n * b m * ((if n = m then (1 : ℂ) else 0)
                    - (if n = -m then (1 : ℂ) else 0)))
                  = ∑ n, b m * (a n * ((if n = m then (1 : ℂ) else 0)
                    - (if n = -m then (1 : ℂ) else 0))) by
                    apply Finset.sum_congr rfl
                    intro n _
                    ring]
              rw [← Finset.mul_sum]
              congr 1
              simp_rw [mul_sub]
              rw [Finset.sum_sub_distrib]
        _ = (N.totient : ℂ) * (a m * b m - a (-m) * b m) := by
              rw [hsum1, hsum2]
              ring
    · simp [hm]
  calc
    2 * (∑ m : ZMod N,
          if IsUnit m then b m * ∑ n, a n * oddCharSum N n m else 0)
      = ∑ m : ZMod N,
          2 * (if IsUnit m then b m * ∑ n, a n * oddCharSum N n m else 0) := by
          rw [Finset.mul_sum]
    _ = ∑ m : ZMod N, (N.totient : ℂ) *
          ((if IsUnit m then a m * b m else 0)
            - (if IsUnit m then a (-m) * b m else 0)) := by
          apply Finset.sum_congr rfl
          intro m _
          exact hterm m
    _ = (N.totient : ℂ) *
          ((∑ m : ZMod N, if IsUnit m then a m * b m else 0)
            - (∑ m : ZMod N, if IsUnit m then a (-m) * b m else 0)) := by
          rw [← Finset.mul_sum, Finset.sum_sub_distrib]

/-- The Plancherel form of the Li--Liu projection: the odd-character moment of a finite
function is the diagonal minus the reflection correlation.  This is the finite algebraic
content of the identity `G(N) = D(N) - P(N)` in Li--Liu (2.1)--(2.2). -/
theorem oddCharPlancherel (a : ZMod N → ℂ) :
    2 * (∑ m : ZMod N,
          if IsUnit m then (starRingEnd ℂ) (a m) * ∑ n, a n * oddCharSum N n m else 0)
      = (N.totient : ℂ) *
          ((∑ m : ZMod N,
              if IsUnit m then a m * (starRingEnd ℂ) (a m) else 0)
            - (∑ m : ZMod N,
              if IsUnit m then a (-m) * (starRingEnd ℂ) (a m) else 0)) := by
  simpa using oddCharSum_weighted a (fun m => (starRingEnd ℂ) (a m))

end OneTurn
