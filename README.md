# Verified Hiding-Among-the-Clones Optimal Shuffle Privacy Amplification in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-clonereduction/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-clonereduction/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Hiding Among the Clones: A Simple and Nearly Optimal Analysis of Privacy Amplification by Shuffling* by Vitaly Feldman, Audra McMillan, and Kunal Talwar (62nd IEEE Annual Symposium on Foundations of Computer Science — FOCS 2021, pp. 954–964), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Clone-Reduction** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `3`-Component Clone Mixture Validity & Normalization (`ThreeWayCloneMixtureIdentity.lean`)**: Proves `Q_y = (R_y - (p/2)(R0_y + R1_y)) / (1 - p) ≥ 0` and `∑_y Q_y = 1` over `ℚ`/`ℝ`.
- **Total Clone Pool Conservation Under `x_0 ↔ x_1` Neighbor Swap (`CloneExchangeHistogramInvariance.lean`)**: Proves `(1 + c0) + c1 = c0 + (1 + c1)` and exact `±1` Binomial shift.
- **`e^{ε_0/2}` vs `e^{3 ε_0}` High-`ε_0` Tightness Gain (`OptimalExponentialAmplificationScaling.lean`)**: Quantifies `5`-exponent reduction in `e^{ε_0}`.
- **Over-Claimed Clone Weight `p > e^{-ε_0}` Negative-Measure & `p = 0` Collapse Counterexamples (`CloneReductionSoundnessExtractor.lean`)**: Machine-checks negative residual probability when `p` exceeds `e^{-ε_0}`.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Feldman-McMillan-Talwar's FOCS'21 core convexity decomposition: for any `p = e^{-ε_0} ∈ (0, 1]`, decomposing any distribution `R(x)` satisfying `R(x) ≥ (p/2)(R(x_0) + R(x_1))` into `R(x) = (p/2) R(x_0) + (p/2) R(x_1) + (1 - p) Q(x)` where `Q(x)` is a valid non-negative probability distribution summing to `1`! | `clone_residual_numerator_nonneg`, `clone_residual_density_nonneg_and_reconstructs`, `clone_residual_sums_to_one` | [`ThreeWayCloneMixtureIdentity.lean`](VerifiedCloneReduction/ThreeWayCloneMixtureIdentity.lean) |
| Why `C` Binomial clones hide `x_0 ↔ x_1`: if `c_0` background users draw `R(x_0)` and `c_1` draw `R(x_1)`, swapping User 1 from `x_0` to `x_1` converts `(1 + c_0, c_1)` into `(c_0, 1 + c_1)` — matching the **exact same total clone pool `C = c_0 + c_1`** shifted by `±1`! | `swapping_target_user_preserves_total_clone_pool_size`, `user_clone_lifts_background_pool_by_one`, `matching_total_clones_shifts_c0_count_by_at_most_one` | [`CloneExchangeHistogramInvariance.lean`](VerifiedCloneReduction/CloneExchangeHistogramInvariance.lean) |
| Comparing FOCS'21's optimal `e^{ε_0 / 2} / √n` dependence against earlier `e^{3 ε_0} / √n` blanket bounds (`saving `e^{2.5 ε_0} ≈ 1.6 × 10^5×` at `ε_0 = 5`!`)! | `exp_eps0_at_six_ln_two_is_sixty_four`, `clone_bound_at_six_ln_two_is_eight`, `clone_bound_saves_five_halves_exponent_factor_over_blanket_bound` | [`OptimalExponentialAmplificationScaling.lean`](VerifiedCloneReduction/OptimalExponentialAmplificationScaling.lean) |
| TWO FOCS'21 counterexamples: (1) **Violating `p ≤ e^{-ε_0}` Produces Negative Residual Density `Q(x)(y) < 0` (`Invalid Mixture!`)**, and (2) **Zero-Noise Local Mechanism (`p = e^{-∞} = 0`) Yields `0` Clones (`c_0 = c_1 = 0`) and Zero Amplification!** | `overclaimed_clone_weight_produces_strictly_negative_residual_measure`, `overclaimed_clone_weight_residual_equals_negative_eighth`, `deterministic_local_mechanism_p_zero_has_zero_clones` | [`CloneReductionSoundnessExtractor.lean`](VerifiedCloneReduction/CloneReductionSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why `R(x)` Can Cloak as BOTH `R(x_0)` AND `R(x_1)` Simultaneously With Total Weight `e^{-ε_0}`! ([`ThreeWayCloneMixtureIdentity.lean`](VerifiedCloneReduction/ThreeWayCloneMixtureIdentity.lean))**:
   - **Open Problem During Verification**: Earlier Privacy-Blanket bounds extracted a uniform blanket of weight `e^{-ε_0}` relative to ALL inputs, losing `e^{2.5 ε_0}` for large alphabets. How did FOCS'21 remove alphabet size `|Y|` completely?
   - **Our Solution**: Every `ε_0`-LDP output satisfies `R(x)(y) ≥ e^{-ε_0} R(x_0)(y)` AND `R(x)(y) ≥ e^{-ε_0} R(x_1)(y)` — averaging the two gives `R(x)(y) ≥ (e^{-ε_0}/2)(R(x_0)(y) + R(x_1)(y))` for **any** alphabet size `|Y|`!
2. **Why `p > e^{-ε_0}` Fails Mixture Positivity ([`CloneReductionSoundnessExtractor.lean`](VerifiedCloneReduction/CloneReductionSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: At `R(x_0)(0) = e^{ε_0}/(e^{ε_0}+1)` and `R(x)(0) = 1/(e^{ε_0}+1)`, setting `p > e^{-ε_0}` forces `Q(x)(0) < 0`!

## Scope

This repository mechanizes FOCS'21 Hiding-Among-the-Clones `3`-way mixture positivity and normalization, clone-pool conservation, `e^{ε_0/2}` tightness gain over blanket bounds, and `p > e^{-ε_0}` negative-measure counterexamples.

## Axiom Audit

[`VerifiedCloneReduction/Audit/Axioms.lean`](VerifiedCloneReduction/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedCloneReduction/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_clonereduction,
  author       = {Xu, Hao},
  title        = {{Verified Hiding Among the Clones}: A {Lean~4} Formalization of `ε_0`-LDP Clone Decomposition (`R(x) = (e^{-ε_0}/2) R(x_0) + (e^{-ε_0}/2) R(x_1) + (1 - e^{-ε_0}) Q(x)` Expressing Every `ε_0`-LDP Randomizer as Producing Clones of Both Differing Target Inputs With Probability `e^{-ε_0}`!), Exact Binomial Clone Count Balancing, `O((1 - e^{-ε_0}) √(e^{ε_0} log(1/δ) / n))` Tight Amplification Scaling, and `ε_0 → ∞` Zero-Clone Probability Collapse Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-clonereduction}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Hiding Among the Clones: A Simple and Nearly Optimal Analysis of Privacy Amplification by Shuffling* by Vitaly Feldman, Audra McMillan, and Kunal Talwar (62nd IEEE Annual Symposium on Foundations of Computer Science — FOCS 2021, pp. 954–964). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
