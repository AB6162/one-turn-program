import Mathlib

/-!
# Theorem H (verified): convexity for the harmonic elementary symmetric sequence

Let `y > 0` and `E_m = y^m/(2m+1)!`.  We prove, for every `m : ℕ`,

  (2m+4)(2m+3)(2m+2)(2m+1) E_{m+2} - 2(2m+2)(2m+1) E_{m+1} + E_m > 0.

This is the algebraic heart of Theorem H: for `y = (pi/c)^2`, `E_m` are the elementary symmetric
functions of the harmonic zero sequence `x_k = 1/(c k)^2`, because
`prod_{k>=1}(1 + t^2/(c^2 k^2)) = sinh(pi t/c)/(pi t/c) = sum_m (pi t/c)^{2m}/(2m+1)!`
(Weierstrass product for `sinh`).
-/

namespace OneTurn

/-- `y^m/(2m+1)!`, the elementary symmetric functions of `1/(c k)^2` for `y = (pi/c)^2`. -/
noncomputable def E (y : ℝ) (m : ℕ) : ℝ :=
  y ^ m / (Nat.factorial (2 * m + 1) : ℝ)

/-- `(2m+3)! = (2m+1)! * (2m+2) * (2m+3)`. -/
lemma factorial_shift_two (m : ℕ) :
    (Nat.factorial (2 * m + 3) : ℝ) =
      (Nat.factorial (2 * m + 1) : ℝ) * ((2 * m + 2) * (2 * m + 3)) := by
  have h1 : (2 * m + 3) = (2 * m + 1 + 1) + 1 := by ring
  rw [h1, Nat.factorial_succ, Nat.factorial_succ]
  push_cast
  ring

/-- `(2m+5)! = (2m+1)! * (2m+2)(2m+3)(2m+4)(2m+5)`. -/
lemma factorial_shift_four (m : ℕ) :
    (Nat.factorial (2 * m + 5) : ℝ) =
      (Nat.factorial (2 * m + 1) : ℝ) *
        ((2 * m + 2) * (2 * m + 3) * (2 * m + 4) * (2 * m + 5)) := by
  have h1 : (2 * m + 5) = (2 * m + 1 + 3) + 1 := by ring
  rw [h1, Nat.factorial_succ]
  have h2 : (2 * m + 1 + 3) = (2 * m + 1 + 2) + 1 := by ring
  rw [h2, Nat.factorial_succ]
  have h3 : (2 * m + 1 + 2) = (2 * m + 1 + 1) + 1 := by ring
  rw [h3, Nat.factorial_succ, Nat.factorial_succ]
  push_cast
  ring

/-- The quadratic `(2m+1)(2m+3)y^2 - 2(2m+1)(2m+5)y + (2m+5)(2m+3)` is positive:
`4aN = (2(2m+1)((2m+3)y-(2m+5)))^2 + 16(2m+1)(2m+5)`. -/
lemma quadratic_core (m : ℕ) (y : ℝ) :
    0 < (2 * (m : ℝ) + 1) * (2 * m + 3) * y ^ 2
        - 2 * (2 * (m : ℝ) + 1) * (2 * m + 5) * y
        + (2 * m + 5) * (2 * m + 3) := by
  have h1 : (0 : ℝ) < 2 * (m : ℝ) + 1 := by positivity
  have h3 : (0 : ℝ) < 2 * (m : ℝ) + 3 := by positivity
  have h5 : (0 : ℝ) < 2 * (m : ℝ) + 5 := by positivity
  have hkey :
      4 * ((2 * (m : ℝ) + 1) * (2 * m + 3)) *
        ((2 * (m : ℝ) + 1) * (2 * m + 3) * y ^ 2
          - 2 * (2 * (m : ℝ) + 1) * (2 * m + 5) * y
          + (2 * m + 5) * (2 * m + 3))
      = (2 * (2 * (m : ℝ) + 1) * ((2 * m + 3) * y - (2 * m + 5))) ^ 2
        + 16 * (2 * (m : ℝ) + 1) * (2 * m + 5) := by
    ring
  have hsq : 0 ≤ (2 * (2 * (m : ℝ) + 1) * ((2 * m + 3) * y - (2 * m + 5))) ^ 2 :=
    sq_nonneg _
  have hpos : (0 : ℝ) < 16 * (2 * (m : ℝ) + 1) * (2 * m + 5) := by positivity
  have : 0 < 4 * ((2 * (m : ℝ) + 1) * (2 * m + 3)) *
      ((2 * (m : ℝ) + 1) * (2 * m + 3) * y ^ 2
        - 2 * (2 * (m : ℝ) + 1) * (2 * m + 5) * y
        + (2 * m + 5) * (2 * m + 3)) := by
    rw [hkey]
    positivity
  by_contra hle
  have hle' : (2 * (m : ℝ) + 1) * (2 * m + 3) * y ^ 2
      - 2 * (2 * (m : ℝ) + 1) * (2 * m + 5) * y
      + (2 * m + 5) * (2 * m + 3) ≤ 0 := le_of_not_gt hle
  have hnonpos : 4 * ((2 * (m : ℝ) + 1) * (2 * m + 3)) *
      ((2 * (m : ℝ) + 1) * (2 * m + 3) * y ^ 2
        - 2 * (2 * (m : ℝ) + 1) * (2 * m + 5) * y
        + (2 * m + 5) * (2 * m + 3)) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (by positivity) hle'
  linarith

/-- The bracket `(2m+1)(y^2/(2m+5) - 2y/(2m+3)) + 1` is positive. -/
lemma bracket_pos (m : ℕ) (y : ℝ) :
    0 < (2 * (m : ℝ) + 1) * (y ^ 2 / (2 * m + 5) - 2 * y / (2 * m + 3)) + 1 := by
  have h3 : (0 : ℝ) < 2 * (m : ℝ) + 3 := by positivity
  have h5 : (0 : ℝ) < 2 * (m : ℝ) + 5 := by positivity
  have hcore := quadratic_core m y
  rw [show (2 * (m : ℝ) + 1) * (y ^ 2 / (2 * m + 5) - 2 * y / (2 * m + 3)) + 1
      = ((2 * (m : ℝ) + 1) * (2 * m + 3) * y ^ 2
          - 2 * (2 * (m : ℝ) + 1) * (2 * m + 5) * y
          + (2 * m + 5) * (2 * m + 3)) / ((2 * m + 5) * (2 * m + 3)) by
        field_simp
        try ring]
  exact div_pos hcore (mul_pos h5 h3)

/-- Theorem H (algebraic core): convexity for the harmonic elementary symmetric sequence. -/
theorem star_harmonic (y : ℝ) (hy : 0 < y) (m : ℕ) :
    0 < (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)
          * E y (m + 2)
      - 2 * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1) * E y (m + 1)
      + E y m := by
  have hfm : (0 : ℝ) < (Nat.factorial (2 * m + 1) : ℝ) := by positivity
  have h2 : (0 : ℝ) < 2 * (m : ℝ) + 2 := by positivity
  have h3 : (0 : ℝ) < 2 * (m : ℝ) + 3 := by positivity
  have h4 : (0 : ℝ) < 2 * (m : ℝ) + 4 := by positivity
  have h5 : (0 : ℝ) < 2 * (m : ℝ) + 5 := by positivity
  have hcore := bracket_pos m y
  rw [E, E, E]
  rw [show (Nat.factorial (2 * (m + 1) + 1) : ℝ) = (Nat.factorial (2 * m + 3) : ℝ) by
        norm_num [show 2 * (m + 1) + 1 = 2 * m + 3 from by ring],
      show (Nat.factorial (2 * (m + 2) + 1) : ℝ) = (Nat.factorial (2 * m + 5) : ℝ) by
        norm_num [show 2 * (m + 2) + 1 = 2 * m + 5 from by ring],
      factorial_shift_two m, factorial_shift_four m]
  rw [show y ^ (m + 2) = y ^ m * y ^ 2 by ring,
      show y ^ (m + 1) = y ^ m * y by ring]
  rw [show (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)
        * (y ^ m * y ^ 2 / ((Nat.factorial (2 * m + 1) : ℝ) * ((2 * m + 2) * (2 * m + 3) * (2 * m + 4) * (2 * m + 5))))
      - 2 * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)
        * (y ^ m * y / ((Nat.factorial (2 * m + 1) : ℝ) * ((2 * m + 2) * (2 * m + 3))))
      + y ^ m / (Nat.factorial (2 * m + 1) : ℝ)
    = y ^ m / (Nat.factorial (2 * m + 1) : ℝ) *
        ((2 * (m : ℝ) + 1) * (y ^ 2 / (2 * m + 5) - 2 * y / (2 * m + 3)) + 1) by
      field_simp
      try ring]
  exact mul_pos (div_pos (pow_pos hy m) hfm) hcore

end OneTurn
