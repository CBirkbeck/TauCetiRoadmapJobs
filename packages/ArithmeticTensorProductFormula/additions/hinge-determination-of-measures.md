### 3.8 Determination of a measure by its hinge integrals

- **Hinge determination** (`measure_eq_of_integral_hinge_eq`): let `E` be a separable real
  Hilbert space and `μ`, `μ'` s-finite Borel measures on `E` with `μ {0} = μ' {0} = 0`. Suppose
  that for every `x ∈ E` and `a > 0` the hinge `k ↦ (⟪x, k⟫ - a)⁺` is integrable for `μ` and for
  `μ'`, with a common integral `f(x, a)`, and that `a ↦ f(x, a)` is integrable on `(0, ∞)`. Then
  `μ = μ'`. On `E = ℝ` the hypotheses hold for every measure `ν` with `ν {0} = 0` and
  `∫ k² dν(k) < ∞`, such as the Lévy measure of a law with a finite second moment (§3.4), since
  `(x k - a)⁺ ≤ x² k² / a` for `a > 0`.

*Proof route.* (1) Fix `x`. By the layer-cake formula (Mathlib's
`MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`), `f(x, a) = ∫_a^∞ μ {⟪x, k⟫ > t} dt`
for `a > 0`, so `μ {⟪x, k⟫ > t}` is the right derivative of `-f(x, ·)` at every `t > 0`, and is
finite. With `-x` in place of `x`, `f` determines the image of `μ` under `⟪x, ·⟫` on `ℝ ∖ {0}`.
(2) `∫_0^∞ f(x, a) da = ∫ (⟪x, k⟫⁺)² / 2 dμ(k)`, so `∫ ⟪x, k⟫² dμ(k) < ∞` for every `x`.
(3) Put `ψ(y) = ∫ (e^{i⟪y, k⟫} - 1 - i⟪y, k⟫) dμ(k)`. The integrand is bounded by `⟪y, k⟫²` and
vanishes where `⟪y, k⟫ = 0`, so `ψ(y)` depends only on the image of `μ` under `⟪y, ·⟫` off `0`,
and `μ`, `μ'` have the same `ψ` by (1). (4) The second difference
`ψ(y) - (ψ(y + z) + ψ(y - z)) / 2 = ∫ e^{i⟪y, k⟫} (1 - cos ⟪z, k⟫) dμ(k)` is the characteristic
function of the finite measure `(1 - cos ⟪z, ·⟫) μ`, as in the uniqueness of §3.2, so these
measures agree for `μ` and `μ'` for every `z` (Mathlib's `MeasureTheory.Measure.ext_of_charFun`).
(5) Take `z` among the rational multiples of a countable dense subset of `E`. For every `k ≠ 0`
some such `z` has `⟪z, k⟫ ∈ (0, 2π)`, so the open sets `{1 - cos ⟪z, ·⟫ > 0}` cover `E ∖ {0}`;
on each of them `μ = μ'`, by dividing by the density, and both measures vanish at `0`.

*Needs:* nothing from this roadmap; Mathlib's `MeasureTheory.Measure.ext_of_charFun` and
`MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`.

**Checks.**

- No mass at `0` is needed: `μ` and `μ + δ₀` have the same hinge integrals for every `a > 0`.
- The Lévy measure `ν (dx) = e^{-x} x⁻¹ dx` on `(0, ∞)` of the exponential law of mean `1`
  (§3.7, Checks) satisfies the hypotheses on `ℝ`: `f(-1, a) = 0`,
  `f(1, 1) = ∫_1^∞ (k - 1) e^{-k} k⁻¹ dk = e^{-1} - E₁(1) ≈ 0.148496` with
  `E₁(t) = ∫_t^∞ e^{-s} s⁻¹ ds = ν((t, ∞))` and `E₁(1) ≈ 0.219384`, which is also
  `∫_1^∞ ν((t, ∞)) dt` as in step (1); and `∫_0^∞ f(1, a) da = ∫ x² / 2 dν = 1/2`, half the
  variance of the law.
