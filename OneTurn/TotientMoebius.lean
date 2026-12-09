/-
# The Möbius--totient divisor identity

This file proves the identity

`∑_{e ∣ d} μ(e)^2 / φ(e) = d / φ(d)`

for `d > 0`, over `ℚ`.  It is the small missing lemma identified in the
Mathlib audit of the parity-constant plan.  The proof uses multiplicativity and
checks the identity on prime powers.

No `sorry`, no new axioms.
-/
import Mathlib

namespace OneTurn.TotientMoebius

open Finset ArithmeticFunction
open scoped ArithmeticFunction.Moebius ArithmeticFunction.zeta

/-- The arithmetic function `e ↦ μ(e)^2 / φ(e)`. -/
noncomputable def g : ArithmeticFunction ℚ :=
  ⟨fun e => (μ e : ℚ) ^ 2 / (e.totient : ℚ), by simp⟩

/-- The arithmetic function `d ↦ d / φ(d)`, with value `0` at `d = 0`. -/
noncomputable def h : ArithmeticFunction ℚ :=
  ⟨fun d => if d = 0 then 0 else (d : ℚ) / (d.totient : ℚ), by simp⟩

lemma g_apply (e : ℕ) : g e = (μ e : ℚ) ^ 2 / (e.totient : ℚ) := rfl

lemma h_apply {d : ℕ} (hd : d ≠ 0) : h d = (d : ℚ) / (d.totient : ℚ) := by
  simp [h, hd]

lemma g_multiplicative : g.IsMultiplicative := by
  refine ⟨?_, ?_⟩
  · simp [g_apply]
  · intro a b hab
    by_cases ha : a = 0
    · subst ha
      have hb : b = 1 := by
        simpa using hab
      subst hb
      simp [g_apply]
    · by_cases hb : b = 0
      · subst hb
        have ha1 : a = 1 := by
          simpa using hab
        subst ha1
        simp [g_apply]
      · rw [g_apply, g_apply, g_apply,
          isMultiplicative_moebius.map_mul_of_coprime hab,
          Nat.totient_mul hab]
        have ha' : (a.totient : ℚ) ≠ 0 := by
          exact_mod_cast (Nat.totient_pos.mpr (Nat.pos_of_ne_zero ha)).ne'
        have hb' : (b.totient : ℚ) ≠ 0 := by
          exact_mod_cast (Nat.totient_pos.mpr (Nat.pos_of_ne_zero hb)).ne'
        push_cast
        field_simp [ha', hb']

lemma h_multiplicative : h.IsMultiplicative := by
  refine ⟨?_, ?_⟩
  · simp [h]
  · intro a b hab
    by_cases ha : a = 0
    · subst ha
      have hb : b = 1 := by simpa using hab
      subst hb
      simp [h]
    · by_cases hb : b = 0
      · subst hb
        have ha1 : a = 1 := by simpa using hab
        subst ha1
        simp [h]
      · rw [h_apply (mul_ne_zero ha hb), h_apply ha, h_apply hb,
          Nat.totient_mul hab]
        have ha' : (a.totient : ℚ) ≠ 0 := by
          exact_mod_cast (Nat.totient_pos.mpr (Nat.pos_of_ne_zero ha)).ne'
        have hb' : (b.totient : ℚ) ≠ 0 := by
          exact_mod_cast (Nat.totient_pos.mpr (Nat.pos_of_ne_zero hb)).ne'
        push_cast
        field_simp [ha', hb']

lemma g_zeta_eq_h : g * (ζ : ArithmeticFunction ℚ) = h := by
  apply (IsMultiplicative.eq_iff_eq_on_prime_powers
    (g * (ζ : ArithmeticFunction ℚ)) (g_multiplicative.mul isMultiplicative_zeta.natCast)
    h h_multiplicative).2
  intro p k hp
  rw [coe_mul_zeta_apply, Nat.sum_divisors_prime_pow hp]
  cases k with
  | zero => simp [g_apply, h]
  | succ k =>
    have hzero (j : ℕ) (hj : 2 ≤ j) : g (p ^ j) = 0 := by
      rw [g_apply, moebius_apply_prime_pow hp (by omega)]
      simp [show j ≠ 1 by omega]
    have hsum : ∑ j ∈ range (k + 2), g (p ^ j) = 1 + g p := by
      induction k with
      | zero => simp [sum_range_succ, g_apply]
      | succ k ih =>
        rw [sum_range_succ, hzero (k + 2) (by omega), add_zero, ih]
    have hp1 : (1 : ℚ) < (p : ℚ) := by exact_mod_cast hp.one_lt
    have hpne : (p : ℚ) - 1 ≠ 0 := by linarith
    have hleft : 1 + g p = (p : ℚ) / ((p : ℚ) - 1) := by
      rw [g_apply, moebius_apply_prime hp, Nat.totient_prime hp,
        Nat.cast_sub hp.one_lt.le, Nat.cast_one]
      norm_num
      field_simp [hpne]
      ring
    have hright : h (p ^ (k + 1)) = (p : ℚ) / ((p : ℚ) - 1) := by
      rw [h_apply (pow_ne_zero (k + 1) hp.ne_zero),
        Nat.totient_prime_pow hp (by omega)]
      have hpk : (p : ℚ) ^ k ≠ 0 := by positivity
      rw [Nat.cast_mul, Nat.cast_pow, Nat.cast_sub hp.one_lt.le, Nat.cast_one]
      field_simp [hpk, hpne]
      rw [show k + 1 - 1 = k by omega, pow_succ]
      norm_num
    rw [hsum, hleft, hright]

/-- The Möbius--totient divisor identity. -/
theorem sum_moebius_sq_div_totient (d : ℕ) (hd : 0 < d) :
    ∑ e ∈ d.divisors, (μ e : ℚ) ^ 2 / (e.totient : ℚ) =
      (d : ℚ) / (d.totient : ℚ) := by
  have h := congrArg (fun f : ArithmeticFunction ℚ => f d) g_zeta_eq_h
  rw [coe_mul_zeta_apply, h_apply hd.ne'] at h
  exact h

end OneTurn.TotientMoebius
