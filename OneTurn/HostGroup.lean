import Mathlib.NumberTheory.DirichletCharacter.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.ZMod.UnitsCyclic

/-!
# Inflation of Dirichlet characters and the Alpöge host group

The Alpöge--Claude proof of GRH uses a host field `E = K(zeta_{q_1})` whose Galois
group is `(ZMod q_1)ˣ`.  If `N ∣ q_1`, every Dirichlet character modulo `N` inflates
to a character of the host group.  This file records the inflation map and proves that
it is injective, using Mathlib's `ZMod.unitsMap_surjective`.

This is the group-theoretic part of the host-group averaging proposal for the
parity-barrier term: the full odd-character family modulo `N` can be embedded in the
host group of the GRH proof.
-/

namespace OneTurn

variable {m N : ℕ} [NeZero m] [NeZero N]

/-- Inflation of a Dirichlet character modulo `N` to a character modulo `m`, when
`N ∣ m`. -/
noncomputable def inflateDirichlet (h : N ∣ m) (χ : DirichletCharacter ℂ N) :
    DirichletCharacter ℂ m :=
  MulChar.ofUnitHom (R := ZMod m) (R' := ℂ)
    (χ.toUnitHom.comp (ZMod.unitsMap h))

/-- Value of the inflated character on a unit. -/
lemma inflateDirichlet_apply_unit (h : N ∣ m) (χ : DirichletCharacter ℂ N)
    (u : (ZMod m)ˣ) :
    inflateDirichlet (m := m) (N := N) h χ u = χ (ZMod.unitsMap h u) := by
  rw [inflateDirichlet, MulChar.ofUnitHom_coe]
  rfl

/-- Inflation is injective: distinct characters modulo `N` remain distinct modulo `m`. -/
lemma inflateDirichlet_injective (h : N ∣ m) :
    Function.Injective (inflateDirichlet (m := m) (N := N) h) := by
  intro χ ψ hχψ
  apply MulChar.ext
  intro u
  obtain ⟨v, rfl⟩ := ZMod.unitsMap_surjective h u
  have h := congrArg (fun φ : DirichletCharacter ℂ m => φ v) hχψ
  simpa [inflateDirichlet_apply_unit] using h

end OneTurn
