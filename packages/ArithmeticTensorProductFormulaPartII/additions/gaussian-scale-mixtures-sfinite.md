### 11.6 Gaussian scale mixtures with an s-finite mixing measure

Let `E` be a finite-dimensional real inner product space with its Borel σ-algebra and standard
Gaussian measure `γ_E` (`ProbabilityTheory.stdGaussian`), and let `ρ` be an s-finite Borel measure
on `ℝ` with `ρ((−∞, 0]) = 0`. The Gaussian scale mixture `M_E(ρ)` is the image of `γ_E ⊗ ρ` under
`(g, r) ↦ r • g`, restricted to `E ∖ {0}`. The mixing measure may have infinite mass: the image of
Lebesgue measure on `(0, ∞)` under `r ↦ √(2π)/r` has the tails `ρ((x, ∞)) = √(2π)/x`. The scale
mixtures of §11.1 have a probability law as mixing law. Prove:

- (a) **Additivity.** `M_E(ρ + ρ′) = M_E(ρ) + M_E(ρ′)`, `M_E(∑ₙ ρₙ) = ∑ₙ M_E(ρₙ)` for countable
  families of such measures, and `M_E(c • ρ) = c • M_E(ρ)` for real `c ≥ 0`.
- (b) **Dilations.** For real `a ≠ 0`, the image of `M_E(ρ)` under `x ↦ a • x` is `M_E` of the
  image of `ρ` under `r ↦ |a| r`.
- (c) **Absolute continuity.** `M_E(ρ)` is absolutely continuous with respect to Lebesgue measure
  on `E`.
- (d) **Tails of homogeneous functions.** For a Borel function `f ≥ 0` on `E` with
  `f(r • g) = r f(g)` for `r > 0`, and for `a > 0`,
  `M_E(ρ)({f > a}) = ∫_({f > 0}) ρ((a/f(g), ∞)) dγ_E(g)`.

Route: (a) image and restriction are additive and countably additive in the measure, and so is
`γ_E ⊗ ·` on s-finite measures (`MeasureTheory.Measure.prod_sum_right`). (b) `(g, r) ↦ a r • g`
agrees with `(g, r) ↦ |a| r • (sign(a) • g)`, and `g ↦ −g` preserves `γ_E`
(`ProbabilityTheory.stdGaussian_map` with the isometry `−id`). (c) For a Lebesgue-null Borel set
`N ⊆ E ∖ {0}`, Tonelli gives `M_E(ρ)(N) = ∫ γ_E((1/r) • N) dρ(r) = 0`, since `γ_E` is absolutely
continuous and `(1/r) • N` is null (`MeasureTheory.Measure.addHaar_smul`). (d) `f(0) = 0` and
`f(r • g) = r f(g)` for `r > 0`, so the set is `{(g, r) : f(g) > 0, r > a/f(g)}`, and Tonelli
gives the formula.

*Needs:* Mathlib `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map`,
`MeasureTheory.Measure.prod`, `MeasureTheory.Measure.map`, `MeasureTheory.Measure.restrict`,
`MeasureTheory.Measure.prod_sum_right`, `MeasureTheory.Measure.addHaar_smul`.

**Checks.**

- For `E = ℝ` and `ρ` the point mass at `c > 0`, `M_E(ρ)` is the centred normal law of variance
  `c²`, off `0`; (d) with `f = |·|` gives `γ({|g| > a/c}) = 2(1 − Φ(a/c)) = P(c |Z| > a)`.
- For `ρ` the image of Lebesgue measure on `(0, ∞)` under `r ↦ √(2π)/r`, (d) with `f = ⟪x, ·⟫⁺`
  for a unit vector `x` gives `∫ √(2π) ⟪x, g⟫⁺/a dγ_E(g) = 1/a`, since `∫ ⟪x, g⟫⁺ dγ_E = 1/√(2π)`;
  at `a = 1` the mass is `1`. Lebesgue measure on `(0, ∞)` itself has infinite tails, and (d) then
  gives `∞`.
- (b) needs `|a|`: for `a = −1` and `ρ` the point mass at `1`, the image of the centred normal law
  under `x ↦ −x` is itself, while the image of `ρ` under `r ↦ a r` would be the point mass at `−1`,
  where `ρ` must vanish.
