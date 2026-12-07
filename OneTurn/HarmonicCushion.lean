import OneTurn.Harmonic
import OneTurn.Convexity

/-!
# The harmonic cushion for the F-family

For the harmonic model `E y s = y^s / (2s+1)!` we prove that the whole
`F`-family is nonnegative for `y >= 1`:

`F y m s = A_m E y (s+1) - B_m E y s + E y (s-1)`  (`E y (-1) = 0`),

for every `0 <= s <= m+1`.

The case `s = m+1` is exactly the `(star)` inequality, already proved in
`OneTurn/Harmonic.lean`.  The new content is `s <= m`, where the expression
reduces to a quadratic in `y` which is nonnegative for `y >= 1` because both
its value at `1` and its derivative there are nonnegative.

This is the algebraic base of the harmonic-cushion strategy: if the zero
ordinates satisfy `gamma_k <= pi*k`, then the actual elementary symmetric
sequence dominates the harmonic one (`y = 1`), and the multi-affine
monotonicity of `F` transfers the nonnegativity to the actual sequence.
-/

namespace OneTurn

/-- The `F`-family of the harmonic model.  The `if` implements `E y (-1) = 0`. -/
noncomputable def hF (y : ℝ) (m s : ℕ) : ℝ :=
  starA m * E y (s + 1) - starB m * E y s + if s = 0 then 0 else E y (s - 1)

/-- Value at `s = 0`: `A_m * y / 6 - B_m`. -/
lemma hF_zero (y : ℝ) (m : ℕ) :
    hF y m 0 = starA m * (y / 6) - starB m := by
  simp [hF, E]
  norm_num

/-- `A_m / 6 - B_m >= 0`. -/
lemma starA_div_six_sub_starB_nonneg (m : ℕ) :
    0 ≤ starA m / 6 - starB m := by
  have h : starA m / 6 - starB m
      = ((2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1) * ((m : ℝ) * (2 * (m : ℝ) + 7))) / 3 := by
    unfold starA starB
    ring
  rw [h]
  positivity

/-- The middle quadratic is nonnegative for `y >= 1`, for `s = t+1 <= m`. -/
lemma middle_quad_nonneg (m t : ℕ) (ht : t + 1 ≤ m) (y : ℝ) (hy : 1 ≤ y) :
    0 ≤ starA m * y ^ 2
      - starB m * ((2 * (t : ℝ) + 4) * (2 * (t : ℝ) + 5)) * y
      + (2 * (t : ℝ) + 2) * (2 * (t : ℝ) + 3)
          * (2 * (t : ℝ) + 4) * (2 * (t : ℝ) + 5) := by
  set u : ℝ := 2 * (t : ℝ) + 4 with hu_def
  set w : ℝ := 2 * (m : ℝ) + 2 with hw_def
  have hu4 : (4 : ℝ) ≤ u := by
    rw [hu_def]
    have ht0 : (0 : ℝ) ≤ (t : ℝ) := Nat.cast_nonneg t
    linarith
  have hw4 : (4 : ℝ) ≤ w := by
    rw [hw_def]
    have hm1 : (1 : ℝ) ≤ (m : ℝ) := by
      have : 1 ≤ m := by omega
      exact_mod_cast this
    linarith
  have huw : u ≤ w := by
    rw [hu_def, hw_def]
    have : (t : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast ht
    linarith
  have hA : starA m = (w - 1) * w * (w + 1) * (w + 2) := by
    unfold starA
    rw [hw_def]
    ring
  have hB : starB m = 2 * w * (w - 1) := by
    unfold starB
    rw [hw_def]
    ring
  have hu5 : 2 * (t : ℝ) + 5 = u + 1 := by rw [hu_def]; ring
  have hu2 : 2 * (t : ℝ) + 2 = u - 2 := by rw [hu_def]; ring
  have hu3 : 2 * (t : ℝ) + 3 = u - 1 := by rw [hu_def]; ring
  rw [hA, hB, hu5, hu2, hu3]
  have hBC : 0 ≤ 2 * ((w - 1) * w * (w + 1) * (w + 2))
      - (2 * w * (w - 1)) * (u * (u + 1)) := by
    have hkey : 2 * ((w - 1) * w * (w + 1) * (w + 2))
        - (2 * w * (w - 1)) * (u * (u + 1))
        = 2 * (w - 1) * w * (((w + 1) * (w + 2)) - u * (u + 1)) := by ring
    rw [hkey]
    have h1 : (0 : ℝ) ≤ 2 * (w - 1) * w := by nlinarith
    have h2 : (0 : ℝ) ≤ ((w + 1) * (w + 2)) - u * (u + 1) := by nlinarith
    exact mul_nonneg h1 h2
  have hQ1 : 0 ≤ (w - 1) * w * (w + 1) * (w + 2)
      - (2 * w * (w - 1)) * (u * (u + 1))
      + (u - 2) * (u - 1) * u * (u + 1) := by
    have hfac : (w - 1) * w * (w + 1) * (w + 2)
        - (2 * w * (w - 1)) * (u * (u + 1))
        + (u - 2) * (u - 1) * u * (u + 1)
        = (w - u) * (w - u + 1) * ((u + w) ^ 2 - (u - w) - 2) := by ring
    rw [hfac]
    have h1 : (0 : ℝ) ≤ w - u := by linarith
    have h2 : (0 : ℝ) ≤ w - u + 1 := by linarith
    have h3 : (0 : ℝ) ≤ (u + w) ^ 2 - (u - w) - 2 := by nlinarith
    exact mul_nonneg (mul_nonneg h1 h2) h3
  have hdecomp : (w - 1) * w * (w + 1) * (w + 2) * y ^ 2
      - (2 * w * (w - 1)) * (u * (u + 1)) * y
      + (u - 2) * (u - 1) * u * (u + 1)
      = (w - 1) * w * (w + 1) * (w + 2) * (y - 1) ^ 2
        + (2 * ((w - 1) * w * (w + 1) * (w + 2))
            - (2 * w * (w - 1)) * (u * (u + 1))) * (y - 1)
        + ((w - 1) * w * (w + 1) * (w + 2)
            - (2 * w * (w - 1)) * (u * (u + 1))
            + (u - 2) * (u - 1) * u * (u + 1)) := by ring
  rw [hdecomp]
  have hy1 : (0 : ℝ) ≤ y - 1 := by linarith
  have h1 : 0 ≤ (w - 1) * w * (w + 1) * (w + 2) * (y - 1) ^ 2 := by
    have hw1 : (0 : ℝ) ≤ w - 1 := by linarith
    have hw2 : (0 : ℝ) ≤ w := by linarith
    have hw3 : (0 : ℝ) ≤ w + 1 := by linarith
    have hw4' : (0 : ℝ) ≤ w + 2 := by linarith
    positivity
  have h2 : 0 ≤ (2 * ((w - 1) * w * (w + 1) * (w + 2))
      - (2 * w * (w - 1)) * (u * (u + 1))) * (y - 1) :=
    mul_nonneg hBC hy1
  linarith

/-- The harmonic cushion: `F y m s >= 0` for `y >= 1` and `0 <= s <= m+1`. -/
theorem hF_nonneg (y : ℝ) (hy : 1 ≤ y) (m s : ℕ) (hs : s ≤ m + 1) :
    0 ≤ hF y m s := by
  by_cases hs0 : s = 0
  · subst s
    rw [hF_zero]
    have hA : 0 ≤ starA m := by unfold starA; positivity
    have h1 : starA m * (1 / 6 : ℝ) ≤ starA m * (y / 6) := by
      gcongr
    have h2 : 0 ≤ starA m / 6 - starB m := starA_div_six_sub_starB_nonneg m
    nlinarith
  · by_cases htop : s = m + 1
    · subst s
      have h := star_harmonic y (by linarith : 0 < y) m
      have h' : 0 ≤ (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 2)
          * (2 * (m : ℝ) + 1) * E y (m + 2)
          - 2 * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1) * E y (m + 1) + E y m := le_of_lt h
      simpa [hF, starA, starB, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h'
    · obtain ⟨t, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hs0
      have ht : t + 1 ≤ m := by omega
      have hfac : (0 : ℝ) < (Nat.factorial (2 * t + 5) : ℝ) := by positivity
      have hE1 : E y (t + 1 + 1) = y ^ (t + 2) / (Nat.factorial (2 * t + 5) : ℝ) := by
        rw [E]
        congr 2
      have hE0 : E y (t + 1) = y ^ (t + 1) / (Nat.factorial (2 * t + 3) : ℝ) := by
        rw [E]
        congr 2
      have hEm : E y t = y ^ t / (Nat.factorial (2 * t + 1) : ℝ) := by
        rw [E]
      have hf2 := factorial_shift_two t
      have hf4 := factorial_shift_four t
      have hmul : (Nat.factorial (2 * t + 5) : ℝ) * hF y m (t + 1)
          = y ^ t * (starA m * y ^ 2
              - starB m * ((2 * (t : ℝ) + 4) * (2 * (t : ℝ) + 5)) * y
              + (2 * (t : ℝ) + 2) * (2 * (t : ℝ) + 3)
                  * (2 * (t : ℝ) + 4) * (2 * (t : ℝ) + 5)) := by
        rw [hF]
        simp only [if_neg (Nat.succ_ne_zero t)]
        rw [show t + 1 - 1 = t by omega]
        rw [hE1, hE0, hEm]
        rw [hf4, hf2]
        field_simp [hfac.ne']
        ring
      have hQ := middle_quad_nonneg m t ht y hy
      have hyt : 0 ≤ y ^ t := by positivity
      have hnn : 0 ≤ (Nat.factorial (2 * t + 5) : ℝ) * hF y m (t + 1) := by
        rw [hmul]
        exact mul_nonneg hyt hQ
      exact nonneg_of_mul_nonneg_left (by simpa [mul_comm] using hnn) hfac

end OneTurn
