import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

namespace VerifiedCloneReduction.CloneReductionSoundnessExtractor

/-- Binary randomized response with `e^{ε₀} = 3` has maximum valid clone rate `1/3`.
Claiming clone weight `p = 3/4` makes the residual numerator strictly negative. -/
theorem overclaimed_clone_weight_produces_strictly_negative_residual_measure :
    (1 / 4 : ℚ) - ((3 / 4) / 2) * (3 / 4 + 1 / 4) < 0 := by
  norm_num

/-- The same over-claimed residual evaluates exactly to `-1/8`. -/
theorem overclaimed_clone_weight_residual_equals_negative_eighth :
    (1 / 4 : ℚ) - ((3 / 4) / 2) * (3 / 4 + 1 / 4) = -1 / 8 := by
  norm_num

/-- A deterministic local mechanism (`p = 0`) contributes zero clone mass. -/
theorem deterministic_local_mechanism_p_zero_has_zero_clones :
    (0 : ℚ) / 2 = 0 := by
  norm_num

end VerifiedCloneReduction.CloneReductionSoundnessExtractor
