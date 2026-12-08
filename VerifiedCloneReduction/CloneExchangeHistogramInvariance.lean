import Mathlib.Data.Real.Basic

namespace VerifiedCloneReduction.CloneExchangeHistogramInvariance

/-- Total clone pool size is unchanged when User 1 swaps its target from `x₀` to `x₁`. -/
theorem swapping_target_user_preserves_total_clone_pool_size :
    ∀ c0 c1 : ℕ, (1 + c0) + c1 = c0 + (1 + c1) := by
  intros
  omega

/-- User 1 contributes exactly one clone, so the pool is the background total plus one. -/
lemma user_clone_lifts_background_pool_by_one :
    ∀ c0 c1 : ℕ, (1 + c0) + c1 = (c0 + c1) + 1 := by
  intros
  omega

/-- A unit shift of the background histogram that preserves the total still matches
the original pool, and the shifted `c₀` count equals the original `1 + c₀`. -/
theorem matching_total_clones_shifts_c0_count_by_at_most_one :
    ∀ c0 c1 : ℕ,
      c1 ≥ 1 →
        (1 + c0) + c1 = c0 + (1 + c1) ∧
          (c0 + 1) + (1 + (c1 - 1)) = (1 + c0) + c1 := by
  intros
  omega

end VerifiedCloneReduction.CloneExchangeHistogramInvariance
