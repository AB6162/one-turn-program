/-
# The log-product domination used in Lemma 3.2

The referee noted that `1 + log d` is not multiplicative.  The correct
domination is

`1 + log d ≤ ∏_{p^a || d} (1 + a log p)`.

This file proves the general finite inequality

`1 + ∑ i∈s, f i ≤ ∏ i∈s, (1 + f i)`

for nonnegative `f i`, and then applies it to the prime factorization of `d`.
No `sorry`, no new axioms.
-/
import Mathlib

namespace OneTurn.LogProduct

open Finset

/-- For nonnegative `f i`, the product `∏ (1 + f i)` dominates `1 + ∑ f i`. -/
lemma one_add_sum_le_prod {ι : Type*} (s : Finset ι) (f : ι → ℝ)
    (hf : ∀ i ∈ s, 0 ≤ f i) :
    1 + ∑ i ∈ s, f i ≤ ∏ i ∈ s, (1 + f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [sum_insert hi, prod_insert hi]
    have hfi : 0 ≤ f i := hf i (mem_insert_self i s)
    have hs : ∀ j ∈ s, 0 ≤ f j := fun j hj => hf j (mem_insert_of_mem hj)
    have hih := ih hs
    have hS : 0 ≤ ∑ j ∈ s, f j := sum_nonneg hs
    have hmul : 0 ≤ f i * (1 + ∑ j ∈ s, f j) := mul_nonneg hfi (by linarith)
    nlinarith [hih, hfi, hS, hmul]

/-- The prime-factorization form: `1 + log d ≤ ∏ (1 + v_p(d) log p)`. -/
lemma one_add_log_le_prod_primeFactors (d : ℕ) (hd : d ≠ 0) :
    1 + Real.log d ≤
      ∏ p ∈ d.primeFactors, (1 + (d.factorization p : ℝ) * Real.log p) := by
  have hprod : d = ∏ p ∈ d.primeFactors, p ^ d.factorization p :=
    Nat.prod_primeFactors_pow_factorization hd
  have hlog : Real.log d =
      ∑ p ∈ d.primeFactors, Real.log ((p : ℝ) ^ d.factorization p) := by
    conv_lhs => rw [hprod]
    push_cast
    rw [Real.log_prod]
    intro p hp
    exact pow_ne_zero _ (by exact_mod_cast (Nat.Prime.ne_zero (Nat.prime_of_mem_primeFactors hp)))
  have hsum : ∑ p ∈ d.primeFactors, (d.factorization p : ℝ) * Real.log p = Real.log d := by
    rw [hlog]
    apply sum_congr rfl
    intro p hp
    rw [Real.log_pow]
  rw [← hsum]
  exact one_add_sum_le_prod d.primeFactors
    (fun p => (d.factorization p : ℝ) * Real.log p)
    (fun p hp => mul_nonneg (by positivity) (Real.log_nonneg (by exact_mod_cast (Nat.Prime.one_le (Nat.prime_of_mem_primeFactors hp)))))

end OneTurn.LogProduct
