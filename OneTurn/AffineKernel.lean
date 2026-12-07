import Mathlib

/-!
# Moment convexity for nonnegative kernels (the affine kernel theorem, analytic core)

For a nonnegative weight `phi` on `[-pi, pi]`, the moments

    M_m = int_{-pi}^{pi} u^{2m} phi(u) du

satisfy the discrete convexity inequality

    M_{m+2} - 2 M_{m+1} + M_m = int_{-pi}^{pi} (u^2 - 1)^2 u^{2m} phi(u) du >= 0,

because the integrand is a product of nonnegative factors.

The affine kernel theorem (`docs/PROGRAM.md` §15) identifies the affine zero model
with the weight `phi(u) = (1 + cos u)^k` (up to a positive normalisation and a
change of scale), through Cauchy's beta integral.  This file verifies the last
analytic step: the moments of `(1 + cos u)^k` are convex, for every `k, m : Nat`.
-/

namespace OneTurn

open MeasureTheory
open scoped Interval

/-- The second difference of the moments of a nonnegative weight is nonnegative. -/
theorem moment_second_difference_nonneg {φ : ℝ → ℝ} (hφ : ∀ u, 0 ≤ φ u) (m : ℕ) :
    0 ≤ ∫ u in (-(Real.pi))..Real.pi, (u ^ 2 - 1) ^ 2 * u ^ (2 * m) * φ u := by
  refine intervalIntegral.integral_nonneg_of_forall ?_ ?_
  · linarith [Real.pi_pos]
  · intro u
    have hu : 0 ≤ u ^ (2 * m) := by
      rw [pow_mul]
      exact pow_nonneg (sq_nonneg u) m
    exact mul_nonneg (mul_nonneg (sq_nonneg _) hu) (hφ u)

/-- The affine kernel `(1 + cos u)^k` is nonnegative, hence its moment sequence is
discretely convex: `(star)` holds in moment form. -/
theorem star_affine_kernel (k m : ℕ) :
    0 ≤ ∫ u in (-(Real.pi))..Real.pi,
      (u ^ 2 - 1) ^ 2 * u ^ (2 * m) * (1 + Real.cos u) ^ k := by
  refine moment_second_difference_nonneg ?_ m
  intro u
  exact pow_nonneg (by linarith [Real.neg_one_le_cos u]) k

end OneTurn
