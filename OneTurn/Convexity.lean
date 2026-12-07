import Mathlib

/-!
# Convexity implies at most one turn

This file records the elementary bridge used by the one-turn program for the
Sheth--Voo conjecture (arXiv:2611.12152, Conjecture 1.5).

For a real sequence `a : ℕ → ℝ` define `HasOneTurn a` exactly as in the Left to
Solve statement:

* `a` is eventually strictly increasing, and
* a strict increase is never followed by a strict decrease
  (`a i < a (i+1)` and `i < j` imply `a j ≤ a (j+1)`).

We prove that these two properties are implied by discrete convexity of `a`
(the first differences being monotone) together with eventual strict increase.
In particular, if the second differences of `a` are nonnegative then `a` has at
most one turn.

We also record the algebraic criterion used in the program: a lower bound
`2 * e (m+1) ≤ (2m+4)(2m+3) * e (m+2)` on the elementary symmetric sequence
(equivalently `M (m+2) ≥ 2 * M (m+1)` for the central derivatives
`M m = (2m)! e m`) implies the `(star)` convexity inequality
`A_m e_{m+2} - B_m e_{m+1} + e_m ≥ 0`.
-/

namespace OneTurn

/-- The `HasOneTurn` property of the Left to Solve statement
`arxiv-2611.12152`: eventual strict increase plus absence of a strict increase
followed later by a strict decrease. -/
def HasOneTurn (a : ℕ → ℝ) : Prop :=
  (∃ N : ℕ, ∀ m ≥ N, a m < a (m + 1)) ∧
    ∀ i j : ℕ, i < j → a i < a (i + 1) → a j ≤ a (j + 1)

/-- Discrete convexity (monotonicity of the first differences) together with
eventual strict increase implies `HasOneTurn`. -/
theorem hasOneTurn_of_convex {a : ℕ → ℝ}
    (hconv : ∀ m : ℕ, a (m + 1) - a m ≤ a (m + 2) - a (m + 1))
    (hev : ∃ N : ℕ, ∀ m ≥ N, a m < a (m + 1)) : HasOneTurn a := by
  refine ⟨hev, ?_⟩
  have hmono : Monotone (fun m : ℕ => a (m + 1) - a m) :=
    monotone_nat_of_le_succ hconv
  intro i j hij hinc
  have hpos : 0 < a (i + 1) - a i := sub_pos.mpr hinc
  have hle : a (i + 1) - a i ≤ a (j + 1) - a j := hmono hij.le
  linarith

/-- If the second differences are nonnegative then the first differences are
monotone, hence (with eventual strict increase) the sequence has at most one
turn. -/
theorem hasOneTurn_of_second_difference_nonneg {a : ℕ → ℝ}
    (hconv : ∀ m : ℕ, 0 ≤ a (m + 2) - 2 * a (m + 1) + a m)
    (hev : ∃ N : ℕ, ∀ m ≥ N, a m < a (m + 1)) : HasOneTurn a := by
  refine hasOneTurn_of_convex ?_ hev
  intro m
  have h := hconv m
  linarith

/-- `A_m = (2m+4)(2m+3)(2m+2)(2m+1)`. -/
noncomputable def starA (m : ℕ) : ℝ :=
  (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)

/-- `B_m = 2(2m+2)(2m+1)`. -/
noncomputable def starB (m : ℕ) : ℝ :=
  2 * (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)

/-- Ratio criterion: if `2 e_{m+1} ≤ (2m+4)(2m+3) e_{m+2}` for every `m`, then
`(star)_m = A_m e_{m+2} - B_m e_{m+1} + e_m ≥ 0`. -/
theorem star_of_ratio (e : ℕ → ℝ) (he : ∀ m : ℕ, 0 ≤ e m)
    (hr : ∀ m : ℕ,
      2 * e (m + 1) ≤ (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * e (m + 2)) :
    ∀ m : ℕ, 0 ≤ starA m * e (m + 2) - starB m * e (m + 1) + e m := by
  intro m
  have hcoef : (0 : ℝ) ≤ (2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1) := by positivity
  have hB : starB m * e (m + 1) ≤ starA m * e (m + 2) := by
    calc starB m * e (m + 1)
        = ((2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)) * (2 * e (m + 1)) := by
          simp only [starB]; ring
      _ ≤ ((2 * (m : ℝ) + 2) * (2 * (m : ℝ) + 1)) *
            ((2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * e (m + 2)) :=
          mul_le_mul_of_nonneg_left (hr m) hcoef
      _ = starA m * e (m + 2) := by
          simp only [starA]; ring
  have hm := he m
  linarith

/-- Moment form of the ratio criterion.  If the central derivatives
`M m = (2m)! e_m` satisfy `M (m+2) ≥ 2 * M (m+1)`, then the elementary
symmetric sequence `e m = M m / (2m)!` satisfies the `star` inequality. -/
theorem star_of_moment_doubling (M : ℕ → ℝ) (hM : ∀ m : ℕ, 0 ≤ M m)
    (hd : ∀ m : ℕ, 2 * M (m + 1) ≤ M (m + 2)) :
    ∀ m : ℕ,
      0 ≤ starA m * (M (m + 2) / (Nat.factorial (2 * (m + 2)) : ℝ))
        - starB m * (M (m + 1) / (Nat.factorial (2 * (m + 1)) : ℝ))
        + M m / (Nat.factorial (2 * m) : ℝ) := by
  set e : ℕ → ℝ := fun m => M m / (Nat.factorial (2 * m) : ℝ) with he
  have hfact_pos : ∀ m : ℕ, (0 : ℝ) < (Nat.factorial (2 * m) : ℝ) := by
    intro m; exact_mod_cast Nat.factorial_pos (2 * m)
  have hratio : ∀ m : ℕ,
      2 * e (m + 1) ≤ (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * e (m + 2) := by
    intro m
    have hF : (0 : ℝ) < (Nat.factorial (2 * (m + 1)) : ℝ) := hfact_pos (m + 1)
    have hC : (0 : ℝ) < (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) := by positivity
    have hshift : (Nat.factorial (2 * (m + 2)) : ℝ)
        = (Nat.factorial (2 * (m + 1)) : ℝ) * ((2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3)) := by
      have h1 : 2 * (m + 2) = (2 * (m + 1) + 1) + 1 := by ring
      rw [h1, Nat.factorial_succ, Nat.factorial_succ]
      push_cast
      ring
    have hleft : 2 * e (m + 1) = 2 * M (m + 1) / (Nat.factorial (2 * (m + 1)) : ℝ) := by
      simp only [he]
      ring
    have hright : (2 * (m : ℝ) + 4) * (2 * (m : ℝ) + 3) * e (m + 2)
        = M (m + 2) / (Nat.factorial (2 * (m + 1)) : ℝ) := by
      simp only [he]
      rw [hshift]
      field_simp
    rw [hleft, hright]
    exact (div_le_div_iff_of_pos_right hF).mpr (hd m)
  exact star_of_ratio e (fun m => div_nonneg (hM m) (hfact_pos m).le) hratio

end OneTurn
