import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace VerifiedCloneReduction.ThreeWayCloneMixtureIdentity

/-- The residual numerator stays nonnegative when `rx` dominates both clone masses. -/
lemma clone_residual_numerator_nonneg
    (p rx r0 r1 : ℝ)
    (hx0 : rx ≥ p * r0) (hx1 : rx ≥ p * r1) :
    0 ≤ rx - (p / 2) * (r0 + r1) := by
  linarith [hx0, hx1]

/-- Feldman–McMillan–Talwar 3-way clone mixture: the residual density is nonnegative
and the two clone masses plus the residual reconstruct `rx`. -/
theorem clone_residual_density_nonneg_and_reconstructs
    (p rx r0 r1 : ℝ) (hp0 : 0 ≤ p) (hp1 : p < 1)
    (hx0 : rx ≥ p * r0) (hx1 : rx ≥ p * r1) :
    let qx := (rx - (p / 2) * (r0 + r1)) / (1 - p)
    0 ≤ qx ∧ (p / 2) * r0 + (p / 2) * r1 + (1 - p) * qx = rx := by
  intro qx
  refine ⟨?_, ?_⟩
  · have hmain : 0 ≤ rx - (p / 2) * (r0 + r1) :=
      clone_residual_numerator_nonneg p rx r0 r1 hx0 hx1
    have hz : 0 ≤ (0 : ℝ) * p := mul_nonneg (le_refl (0 : ℝ)) hp0
    have hnum : 0 ≤ rx - (p / 2) * (r0 + r1) + 0 * p := add_nonneg hmain hz
    have hden : 0 < 1 - p := by linarith [hp1]
    exact div_nonneg (by simpa [mul_zero, add_zero] using hnum) (le_of_lt hden)
  · have hne : 1 - p ≠ 0 := by linarith [hp1]
    unfold qx
    field_simp [hne]
    ring

/-- Summing the residual density over a finite outcome space preserves total mass `1`. -/
theorem clone_residual_sums_to_one
    {m : ℕ} (p : ℝ) (rx r0 r1 : Fin m → ℝ)
    (hsx : Finset.univ.sum rx = 1) (hs0 : Finset.univ.sum r0 = 1)
    (hs1 : Finset.univ.sum r1 = 1) (hp : p < 1) :
    Finset.univ.sum (fun y => (rx y - (p / 2) * (r0 y + r1 y)) / (1 - p)) = 1 := by
  have hne : 1 - p ≠ 0 := by linarith [hp]
  have hdiv :
      Finset.univ.sum (fun y => (rx y - (p / 2) * (r0 y + r1 y)) / (1 - p)) =
        Finset.univ.sum (fun y => rx y - (p / 2) * (r0 y + r1 y)) / (1 - p) := by
    simp only [div_eq_mul_inv]
    exact (Finset.sum_mul Finset.univ
      (fun y => rx y - (p / 2) * (r0 y + r1 y)) ((1 - p)⁻¹)).symm
  rw [hdiv]
  have hscaled :
      Finset.univ.sum (fun y => (p / 2) * (r0 y + r1 y)) =
        (p / 2) * (Finset.univ.sum r0 + Finset.univ.sum r1) := by
    simp only [mul_add]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
  have hnum :
      Finset.univ.sum (fun y => rx y - (p / 2) * (r0 y + r1 y)) = 1 - p := by
    rw [Finset.sum_sub_distrib, hscaled, hsx, hs0, hs1]
    ring
  rw [hnum]
  exact div_self hne

end VerifiedCloneReduction.ThreeWayCloneMixtureIdentity
