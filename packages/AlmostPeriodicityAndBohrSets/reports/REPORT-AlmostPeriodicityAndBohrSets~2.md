Triage (claude) of REPORT-AlmostPeriodicityAndBohrSets~2 at fcc22ac
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`, Layer 0, §0.1
*Convolution*, under "Prove agreement with:", first bullet: "Mathlib's `mlconvolution` on nonnegative
real functions". The item carries no hypothesis beyond the measured-group setting of Conventions
(`[SigmaFinite μ]` and the three invariance instances), and no integrability or finiteness condition
is stated in Conventions or earlier in §0.1 that would apply to it. The definition it refers to is
the Bochner integral `mconvolution f g μ x = ∫ y, f y * g (y⁻¹ * x) ∂μ` (Conventions, *Convolution*,
and `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/Suggested.lean`, `mconvolution`). The item is
unchanged between the commit the reporter read and main. `Suggested.lean` pins no statement for it,
so only the README is affected.

**Checked myself.**

- Pinned Mathlib, `Mathlib/Analysis/LConvolution.lean`: `MeasureTheory.mlconvolution f g μ` is
  `fun x ↦ ∫⁻ y, f y * g (y⁻¹ * x) ∂μ` for `f g : G → ℝ≥0∞`, with values in `ℝ≥0∞`. An agreement
  statement therefore has to pass between `ℝ` and `ℝ≥0∞`, and the natural reading is
  `ENNReal.ofReal ((f ⋆ₘ[μ] g) x) = ((ENNReal.ofReal ∘ f) ⋆ₘₗ[μ] (ENNReal.ofReal ∘ g)) x`.
- Counterexample to that reading, worked by hand. `G = ℤ` (as `Multiplicative ℤ`) with the counting
  measure is a measured group in the sense of Conventions: countable, so σ-finite, and the counting
  measure is left, right and inversion invariant. Take `f = g = 1`. The integrand `y ↦ 1 * 1` is
  not integrable for the counting measure on an infinite set, so the Bochner integral is `0` and
  the left side is `ENNReal.ofReal 0 = 0`. The lower integral of the constant `1` is
  `count univ = ∞`, so the right side is `∞`. The two sides differ at every `x`. This is the
  reporter's counterexample and it is correct.
- The other reading, `(f ⋆ₘ[μ] g) x = ((ENNReal.ofReal ∘ f) ⋆ₘₗ[μ] (ENNReal.ofReal ∘ g) x).toReal`,
  survives this example (`∞.toReal = 0`), but is not unconditional either: pinned Mathlib's
  `MeasureTheory.integral_eq_lintegral_of_nonneg_ae` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`)
  gives `∫ a, f a ∂μ = (∫⁻ a, ENNReal.ofReal (f a) ∂μ).toReal` for `0 ≤ᵐ[μ] f` only under
  `AEStronglyMeasurable f μ`. For a non-measurable nonnegative integrand the Bochner integral is `0`
  while the lower integral can be finite and positive. So under either reading the bare item
  "on nonnegative real functions" omits a hypothesis; under the `ofReal` reading it is false on
  measurable functions.
- The merged declaration, read as data in commit `1036468` of `TauCetiProject/TauCeti`, file
  `TauCeti/MeasureTheory/Group/Convolution/Comparison.lean`:
  `MeasureTheory.ofReal_mconvolution_apply` assumes `∀ᵐ y ∂μ, 0 ≤ f y`, `∀ᵐ y ∂μ, 0 ≤ g (y⁻¹ * x)` and
  `Integrable (fun y ↦ f y * g (y⁻¹ * x)) μ`, and concludes the `ofReal` equality at `x`. Its
  statement matches the reporter's account, and the integrability hypothesis is exactly what the
  counterexample shows to be needed.

**Taken from the reporter.** Nothing beyond the pointer to the pull request; the counterexample and
the declaration's statement were re-checked as above. The transfer-identity half of the reporter's
account concerns a different anchor and is not decided here.

## Correction

Layer 0, §0.1, in `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`, first bullet of "Prove
agreement with:". The item stays; it is restated with its hypotheses and its form:

- Mathlib's `mlconvolution`, for real functions `f, g` that are nonnegative (almost everywhere in
  the integration variable), at each point `x` where the integrand `y ↦ f y * g (y⁻¹ * x)` is
  `μ`-integrable:
  `ENNReal.ofReal ((f ⋆ₘ[μ] g) x) = ((fun y ↦ ENNReal.ofReal (f y)) ⋆ₘₗ[μ] fun y ↦ ENNReal.ofReal (g y)) x`.
  Without integrability the Bochner integral is `0` while the lower integral may be `∞`
  (`f = g = 1` on `ℤ` with the counting measure). When the integrand is only a.e. strongly
  measurable, the agreement that holds is
  `(f ⋆ₘ[μ] g) x = (((fun y ↦ ENNReal.ofReal (f y)) ⋆ₘₗ[μ] fun y ↦ ENNReal.ofReal (g y)) x).toReal`.

A suitable addition to the **Checks** of §0.1: counting measure on `ℤ`, `f = g = 1`:
`(1 ⋆ₘ[count] 1) x = 0` whereas `(1 ⋆ₘₗ[count] 1) x = ∞`, which fixes the role of the integrability
hypothesis. No other layer and no statement of `Suggested.lean` changes.
