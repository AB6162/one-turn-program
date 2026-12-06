import Mathlib

/-!
# Theorem A0 (algebraic core, verified): the `m = 0` convexity inequality for affine zeros

If `p1 > 0`, `p3 >= 0` and `p3 <= 4 * p1^2`, then for every real `u`

  0 <= 12 * (p1^2 - p3/6) * u^2 - 4 * p1 * u + 1.

In the application, `p1 = psi'(A)`, `p3 = psi'''(A)`, `u = 1/c^2`, where the polygamma
inequality `psi'''(A) <= 4 psi'(A)^2` (A >= 1) supplies the hypothesis `p3 <= 4*p1^2`.
-/

namespace OneTurn

/-- The quadratic is nonnegative; its discriminant is `-8*(4*p1^2 - p3) <= 0`. -/
theorem affine_m0_core (p1 p3 u : ℝ) (hp1 : 0 < p1) (_hp3 : 0 ≤ p3)
    (h : p3 ≤ 4 * p1 ^ 2) :
    0 ≤ 12 * (p1 ^ 2 - p3 / 6) * u ^ 2 - 4 * p1 * u + 1 := by
  have ha : 0 < 12 * (p1 ^ 2 - p3 / 6) := by nlinarith
  have hc : 0 ≤ 4 * (12 * (p1 ^ 2 - p3 / 6)) - 16 * p1 ^ 2 := by nlinarith
  have hkey : 4 * (12 * (p1 ^ 2 - p3 / 6)) *
        (12 * (p1 ^ 2 - p3 / 6) * u ^ 2 - 4 * p1 * u + 1)
      = (2 * (12 * (p1 ^ 2 - p3 / 6)) * u - 4 * p1) ^ 2
        + (4 * (12 * (p1 ^ 2 - p3 / 6)) - 16 * p1 ^ 2) := by ring
  have hsq : 0 ≤ (2 * (12 * (p1 ^ 2 - p3 / 6)) * u - 4 * p1) ^ 2 := sq_nonneg _
  have hmain : 0 ≤ 4 * (12 * (p1 ^ 2 - p3 / 6)) *
      (12 * (p1 ^ 2 - p3 / 6) * u ^ 2 - 4 * p1 * u + 1) := by
    rw [hkey]
    linarith
  by_contra hneg
  rw [not_le] at hneg
  have := mul_neg_of_pos_of_neg (by positivity : 0 < 4 * (12 * (p1 ^ 2 - p3 / 6))) hneg
  linarith

end OneTurn
