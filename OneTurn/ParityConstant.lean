/-
# Algebraic core of the parity-constant decomposition

This file formalizes the local-factor part of the Möbius--totient identity used
in `docs/GOLDBACH_ATTACK_PLAN.md` and in the companion repository
`AB6162/parity-constant`.

For a modulus `n`, let

`F d = μ(d) * d / φ(d)` if `d` is coprime to `n`, and `0` otherwise.

The theorem `local_factor` proves the Euler-product identity

`F * ζ = ∏_{p} (if p ∣ n then 1 else -1/(p-1))`

as an identity of arithmetic functions.  The theorems `special_multiplicative`
and `special_powers` give the multiplicativity and the prime-power values of the
normalized function `h(r) = (∏_{p∣r} (...)) / r`.

The proofs are adapted from the kernel-checked LTS reduction
`R_GoldbachConjecture_goldbach_R2_H2_R1_H1_R1_H2_R3`
(declarations `local_factor`, `special_multiplicative`, `special_powers`).
The normalization by `1/r` is the one used there; the paper's unnormalized
`h_n` is recovered by multiplying by `r`.

No `sorry`, no new axioms.
-/
import Mathlib

namespace OneTurn.ParityConstant

open Finset ArithmeticFunction
open scoped ArithmeticFunction.Moebius ArithmeticFunction.zeta

/-- Euler-product local factor for `F d = μ(d) d / φ(d)` on integers coprime to
`n`.  This is the algebraic core of Lemma 3.1 of the parity-constant note. -/
theorem local_factor (n : ℕ) (F : ArithmeticFunction ℝ)
    (hF : ∀ d : ℕ, F d = if d.Coprime n then
      (μ d : ℝ) / (d.totient : ℝ) * (d : ℝ) else 0) :
    F * (ζ : ArithmeticFunction ℝ) =
      prodPrimeFactors (fun p : ℕ => if p ∣ n then (1:ℝ) else -1 / ((p:ℝ)-1)) := by
  have F1 : F 1 = 1 := by simp [hF]
  have hmul : F.IsMultiplicative := by
    apply IsMultiplicative.iff_ne_zero.mpr
    refine ⟨F1, ?_⟩
    intro a b _ _ hab
    by_cases h : a.Coprime n
    · by_cases j : b.Coprime n
      · rw [hF (a*b), if_pos (Nat.coprime_mul_iff_left.2 ⟨h,j⟩), hF a, if_pos h, hF b, if_pos j,
          Nat.totient_mul hab, Nat.cast_mul, Nat.cast_mul, isMultiplicative_moebius.map_mul_of_coprime hab,
          Int.cast_mul]
        ring
      · have h' : ¬ (a*b).Coprime n := fun z => j (Nat.coprime_mul_iff_left.1 z).2
        rw [hF (a*b), if_neg h', hF b, if_neg j, mul_zero]
    · have h' : ¬ (a*b).Coprime n := fun z => h (Nat.coprime_mul_iff_left.1 z).1
      rw [hF (a*b), if_neg h', hF a, if_neg h, zero_mul]
  apply (IsMultiplicative.eq_iff_eq_on_prime_powers _
    (hmul.mul isMultiplicative_zeta.natCast) _ (IsMultiplicative.prodPrimeFactors _)).2
  intro p k hp
  rw [coe_mul_zeta_apply, Nat.sum_divisors_prime_pow hp]
  cases k with
  | zero => simp [F1, prodPrimeFactors_apply]
  | succ k =>
    rw [prodPrimeFactors_apply (pow_ne_zero _ hp.ne_zero),
      Nat.primeFactors_prime_pow (Nat.succ_ne_zero _) hp, prod_singleton]
    have hzero (i : ℕ) : F (p ^ (i+2)) = 0 := by
      rw [hF, moebius_apply_prime_pow hp (by omega), if_neg (by omega : i+2 ≠ 1)]
      simp
    have hsum : ∑ j ∈ range (k+1+1), F (p^j) = 1 + F p := by
      induction k with
      | zero => simp [sum_range_succ, F1]
      | succ k ih => rw [sum_range_succ, hzero, add_zero, ih]
    rw [hsum, hF, moebius_apply_prime hp, Nat.totient_prime hp,
      Nat.cast_sub hp.one_lt.le, Nat.cast_one]
    simp only [hp.coprime_iff_not_dvd, Int.cast_neg, Int.cast_one]
    by_cases h : p ∣ n
    · simp [h]
    · simp only [h, not_false_eq_true, if_true, if_false]
      have hp' : (1:ℝ) < p := by exact_mod_cast hp.one_lt
      field_simp [ne_of_gt (sub_pos.mpr hp')]; ring

/-- The normalized local-factor function is multiplicative. -/
theorem special_multiplicative (n : ℕ) (h : ArithmeticFunction ℝ)
    (hh : ∀ r, h r = (∏ p ∈ r.primeFactors, (if p ∣ n then (1:ℝ) else -1/((p:ℝ)-1))) / (r:ℝ)) :
    h.IsMultiplicative := by
  apply IsMultiplicative.iff_ne_zero.mpr
  refine ⟨by simp [hh], ?_⟩
  intro a b ha hb hab
  rw [hh,hh,hh,Nat.primeFactors_mul ha hb,prod_union hab.disjoint_primeFactors,Nat.cast_mul]
  ring

/-- Prime-power values of the normalized local-factor function. -/
theorem special_powers (n : ℕ) (h : ArithmeticFunction ℝ)
    (hh : ∀ r, h r = (∏ p ∈ r.primeFactors, (if p ∣ n then (1:ℝ) else -1/((p:ℝ)-1))) / (r:ℝ))
    (p i : ℕ) (hp : p.Prime) :
    h (p^i) = if i = 0 then (1:ℝ) else (if p ∣ n then 1 else -1/((p:ℝ)-1))/(p:ℝ)^i := by
  cases i with
  | zero => simp [hh]
  | succ i =>
    rw [hh,Nat.primeFactors_prime_pow (Nat.succ_ne_zero _) hp,prod_singleton,Nat.cast_pow,if_neg (Nat.succ_ne_zero i)]

end OneTurn.ParityConstant
