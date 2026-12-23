### 3.6 The width increment along a polyhedral cone

- **Width increments along a cone** (`tendsto_gaussianWidth_union_smul_sub`): let `N` be a finite
  set of nonzero vectors of `ℝⁿ`, `C = {q : ⟪a, q⟫ ≤ 0 for every a ∈ N}` the closed polyhedral
  cone it cuts out, and `U ⊆ U′` finite sets with `U` nonempty; write
  `h_X(q) = max_{x ∈ X} ⟪x, q⟫`. Then `w(t·N ∪ U′) − w(t·N ∪ U) → ∫_C (h_{U′} − h_U) dγ` as
  `t → ∞`, `w` the Gaussian width of 3.1 and `γ` the standard Gaussian measure of `ℝⁿ`. Route: for
  `N` empty both sides are `w(U′) − w(U)`. Otherwise, for `t ≥ 0`, the support function of
  `t·N ∪ X` is `max(t·h_N, h_X)`; the difference `max(t·h_N, h_{U′}) − max(t·h_N, h_U)` lies in
  `[0, h_{U′} − h_U]`, which is integrable since `|h_X(q)| ≤ ‖q‖·Σ_{x ∈ X} ‖x‖`; it tends to
  `h_{U′} − h_U` where `h_N < 0` and to `0` where `h_N > 0`; and `{h_N = 0}`, which contains
  `C ∖ {h_N < 0}`, lies in the hyperplanes `⟪a, ·⟫ = 0`, `a ∈ N`, which are `γ`-null. Dominated
  convergence gives the limit.
- **Other inner product spaces.** A linear isometry `ι` of a finite-dimensional real inner product
  space `V` onto `ℝⁿ` preserves inner products and carries the standard Gaussian measure of `V` to
  that of `ℝⁿ` (Mathlib `ProbabilityTheory.stdGaussian_map`). So the width `w(ι(X))` of a finite
  `X ⊆ V` does not depend on `ι`, it is `∫ max_{x ∈ X} ⟪x, q⟫ dγ_V(q)`, and the limit above holds
  on `V` with `γ_V` in place of `γ`.

*Needs:* 3.1; Mathlib `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map`,
`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.

**Checks.**

- `N = {e}` with `e` a unit vector, `U = {0}` and `U′ = S ∪ {0}` with `S` orthogonal to `e`:
  `w({t·e, 0}) = t/√(2π)`, and `C` is the half-space `⟪e, q⟫ ≤ 0`, of measure `1/2` and independent
  of the component of `q` orthogonal to `e`, so the limit reads
  `w({t·e} ∪ S ∪ {0}) − t/√(2π) → w(S ∪ {0})/2`.
- Negative control for `0 ∉ N`: in `ℝ`, `N = {0}`, `U = {−1}` and `U′ = {−1, 1}` give the constant
  difference `w({0, −1, 1}) − w({0, −1}) = E|g| − E[g⁻] = 1/√(2π) = 0.398942`, while the formula
  would give `∫ (|q| + q) dγ = 2/√(2π) = 0.797885`.
