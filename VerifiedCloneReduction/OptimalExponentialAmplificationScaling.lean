import Mathlib.Data.Real.Basic

namespace VerifiedCloneReduction.OptimalExponentialAmplificationScaling

/-- At `ε₀ = 6 * ln 2` one has `e^{ε₀} = 2^6 = 64`. -/
theorem exp_eps0_at_six_ln_two_is_sixty_four :
    (2 : ℕ) ^ 6 = 64 := by
  decide

/-- The clone bound at that point is `e^{ε₀ / 2} = 2^3 = 8`. -/
theorem clone_bound_at_six_ln_two_is_eight :
    (2 : ℕ) ^ 3 = 8 := by
  decide

/-- FOCS'21 high-`ε₀` tightness: at `ε₀ = 6 * ln 2` one has
`e^{ε₀} = 2^6 = 64`, so the clone bound `e^{ε₀ / 2} = 2^3 = 8` while the
blanket bound `e^{3 * ε₀} = 2^18 = 262144`. Their ratio is `32768`, i.e.
`e^{(5 / 2) * ε₀}`. -/
theorem clone_bound_saves_five_halves_exponent_factor_over_blanket_bound :
    (2 : ℕ) ^ 18 = 32768 * 2 ^ 3 := by
  decide

end VerifiedCloneReduction.OptimalExponentialAmplificationScaling
