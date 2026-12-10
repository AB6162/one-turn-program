/-
# The R3 singular-series lower bound

This file independently verifies the content of the LTS step

`GoldbachConjecture.goldbach.R3.H1.R2.H2`

(PR #200841, 2026-12-09): for every positive even `n`,

`1.32 ≤ S n`,

where

`S n = 1.3203236316 * ∏_{p | n, p > 2} (p-1)/(p-2)`.

The proof is the same elementary argument: every factor is `> 1`, so the
product is `≥ 1`, and `1.3203236316 > 1.32`.

No `sorry`, no new axioms.
-/
import Mathlib

namespace OneTurn.SingularSeries

open Finset

/-- The Goldbach singular series truncated at the twin-prime constant. -/
noncomputable def S (n : ℕ) : ℝ :=
  (1.3203236316 : ℝ) *
    ∏ p ∈ (Finset.range (n + 1)).filter
      (fun p => Nat.Prime p ∧ 2 < p ∧ p ∣ n),
      ((p : ℝ) - 1) / ((p : ℝ) - 2)

/-- The singular series is at least `1.32` for every positive even `n`. -/
theorem singular_series_ge (n : ℕ) (_hn : 0 < n) (_he : Even n) :
    (1.32 : ℝ) ≤ S n := by
  unfold S
  have hP : (1 : ℝ) ≤
      ∏ p ∈ (Finset.range (n + 1)).filter
        (fun p => Nat.Prime p ∧ 2 < p ∧ p ∣ n),
        ((p : ℝ) - 1) / ((p : ℝ) - 2) := by
    calc (1 : ℝ) =
        ∏ p ∈ (Finset.range (n + 1)).filter
          (fun p => Nat.Prime p ∧ 2 < p ∧ p ∣ n), (1 : ℝ) := by simp
      _ ≤ _ := by
        apply Finset.prod_le_prod
        · intro i _
          norm_num
        · intro p hp
          simp only [Finset.mem_filter] at hp
          have h2 : (2 : ℝ) < p := by exact_mod_cast hp.2.2.1
          rw [le_div_iff₀ (by linarith)]
          linarith
  nlinarith

end OneTurn.SingularSeries
