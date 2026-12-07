import Mathlib

/-!
# The dense limit of the one-turn program

The central target of the program is the discrete convexity inequality `(star)` for
the elementary symmetric functions `e_m` of the numbers `x_k = 1 / gamma_k^2`:

  `A_m e_{m+2} - B_m e_{m+1} + e_m >= 0`,
  `A_m = (2m+4)(2m+3)(2m+2)(2m+1)`, `B_m = 2(2m+2)(2m+1)`.

Two exact models are proved here and in `OneTurn/Harmonic.lean`:

* harmonic zeros `x_k = 1/(c k)^2`, where `e_m = (pi/c)^{2m}/(2m+1)!`
  (`OneTurn/star_harmonic`);
* the *dense limit* `e_m = S^m / m!`, corresponding to infinitely many
  infinitesimal coordinates with total mass `S = sum x_k`.  This file proves
  `(star)` for every `S > 0` and every `m`.

The dense limit is the relevant comparison model for the tail of the zero set: after
removing the first few (large) coordinates, the remaining zeros have small
`x_k = 1/gamma_k^2` and a large total mass, so their elementary symmetric functions
approach `S^m/m!`.  The inequality below shows that `(star)` is stable in that limit.
-/

namespace OneTurn

/-- `S^m / m!`, the elementary symmetric functions in the dense limit. -/
noncomputable def Econt (S : ℝ) (m : ℕ) : ℝ :=
  S ^ m / (Nat.factorial m : ℝ)

lemma factorial_succ_real (m : ℕ) :
    (Nat.factorial (m + 1) : ℝ) = (Nat.factorial m : ℝ) * ((m : ℝ) + 1) := by
  rw [Nat.factorial_succ]
  push_cast
  ring

lemma factorial_succ_two_real (m : ℕ) :
    (Nat.factorial (m + 2) : ℝ) = (Nat.factorial m : ℝ) * (((m : ℝ) + 1) * ((m : ℝ) + 2)) := by
  have h1 : m + 2 = m + 1 + 1 := by ring
  rw [h1, Nat.factorial_succ, Nat.factorial_succ]
  push_cast
  ring

/-- The quadratic `4(2m+3)(2m+1) S^2 - 4(2m+1) S + 1` is positive for every real `S`.
The completing square is
`4A * (A S^2 - B S + 1) = (2 A S - B)^2 + 32 (2m+1)`, with `A = 4(2m+3)(2m+1)`,
`B = 4(2m+1)`. -/
lemma quadratic_core_cont (m : ℕ) (S : ℝ) :
    0 < 4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1) * S ^ 2
        - 4 * (2 * (m : ℝ) + 1) * S + 1 := by
  have h1 : (0 : ℝ) < 2 * (m : ℝ) + 1 := by positivity
  have h3 : (0 : ℝ) < 2 * (m : ℝ) + 3 := by positivity
  have hA : (0 : ℝ) < 4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1) := by positivity
  have hkey :
      4 * (4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1)) *
        (4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1) * S ^ 2
          - 4 * (2 * (m : ℝ) + 1) * S + 1)
      = (2 * (4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1)) * S
          - 4 * (2 * (m : ℝ) + 1)) ^ 2
        + 32 * (2 * (m : ℝ) + 1) := by
    ring
  have hsq : 0 ≤ (2 * (4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1)) * S
          - 4 * (2 * (m : ℝ) + 1)) ^ 2 := sq_nonneg _
  have hpos : (0 : ℝ) < 32 * (2 * (m : ℝ) + 1) := by positivity
  have hprod : 0 < 4 * (4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1)) *
      (4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1) * S ^ 2
        - 4 * (2 * (m : ℝ) + 1) * S + 1) := by
    rw [hkey]
    positivity
  by_contra hle
  have hle' : 4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1) * S ^ 2
      - 4 * (2 * (m : ℝ) + 1) * S + 1 ≤ 0 := le_of_not_gt hle
  have hnonpos : 4 * (4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1)) *
      (4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1) * S ^ 2
        - 4 * (2 * (m : ℝ) + 1) * S + 1) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (by positivity) hle'
  linarith

/-- `(star)` for the dense limit: for every `S > 0` and every `m`,
`A_m Econt S (m+2) - B_m Econt S (m+1) + Econt S m > 0`. -/
theorem star_continuum (S : ℝ) (hS : 0 < S) (m : ℕ) :
    0 < (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)
          * Econt S (m + 2)
      - 2 * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1) * Econt S (m + 1)
      + Econt S m := by
  have hfm : (0 : ℝ) < (Nat.factorial m : ℝ) := by positivity
  have h2 : (0 : ℝ) < 2 * (m : ℝ) + 2 := by positivity
  have h3 : (0 : ℝ) < 2 * (m : ℝ) + 3 := by positivity
  have h4 : (0 : ℝ) < 2 * (m : ℝ) + 4 := by positivity
  have hcore := quadratic_core_cont m S
  rw [Econt, Econt, Econt]
  rw [factorial_succ_two_real m, factorial_succ_real m]
  rw [show S ^ (m + 2) = S ^ m * S ^ 2 by ring,
      show S ^ (m + 1) = S ^ m * S by ring]
  rw [show (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)
        * (S ^ m * S ^ 2 / ((Nat.factorial m : ℝ) * (((m : ℝ) + 1) * ((m : ℝ) + 2))))
      - 2 * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)
        * (S ^ m * S / ((Nat.factorial m : ℝ) * ((m : ℝ) + 1)))
      + S ^ m / (Nat.factorial m : ℝ)
    = S ^ m / (Nat.factorial m : ℝ) *
        (4 * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 1) * S ^ 2
          - 4 * (2 * (m : ℝ) + 1) * S + 1) by
      field_simp
      ring]
  exact mul_pos (div_pos (pow_pos hS m) hfm) hcore

end OneTurn
