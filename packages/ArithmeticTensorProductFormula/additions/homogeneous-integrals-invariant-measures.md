### 3.4 Integrals of positively homogeneous functions against invariant measures

Prove `integral_eq_integral_norm_mul_integral_uniformSphereMeasure`: let `μ` be a Borel measure
on `E` that is invariant under every linear isometry of `E` (`μ.map f = μ` for every
`f : E ≃ₗᵢ[ℝ] E`) and has `∫ ‖x‖ dμ < ∞`, and let `f : E → ℝ` be measurable, positively
homogeneous of degree one (`f (t • x) = t f x` for `t > 0`) and bounded on the unit sphere. Then
`∫ f dμ = (∫ ‖x‖ dμ) ∫ f dσ`. For `d = 0` both sides are `0`, since `f 0 = 0` and `σ = 0`; for
`d = 1` the linear isometries are `x ↦ ±x`.

(Proved here.) *Route.* Let `ν` be the image under `x ↦ x / ‖x‖` of the measure `‖x‖ μ`
restricted to `x ≠ 0`: a finite measure on the unit sphere, of total mass `∫ ‖x‖ dμ`. It is
invariant under the linear isometries of `E`, since `μ` and `‖·‖` are and the normalisation
commutes with them, so Tau Ceti's `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure`
gives `ν = (∫ ‖x‖ dμ) σ`. Homogeneity gives `f 0 = 0` and `f x = ‖x‖ f (x / ‖x‖)` for `x ≠ 0`,
so `|f x| ≤ M ‖x‖` with `M` the bound on the sphere, `f` is `μ`-integrable, and
`∫ f dμ = ∫ f dν = (∫ ‖x‖ dμ) ∫ f dσ`. The route builds no Haar measure on the orthogonal group.

**Checks.**
- Gaussian calibration in dimension three: for the standard Gaussian `μ` and `f = ⟪e, x⟫⁺` with
  `‖e‖ = 1`, `∫ f dμ = 1/√(2π) ≈ 0.398942`, `∫ ‖x‖ dμ = 2√(2/π) ≈ 1.595769` and
  `∫ f dσ = 1/4` (`⟪e, u⟫` is uniform on `[−1, 1]`, 3.2), and `1.595769/4 ≈ 0.398942`.
- Agreement with 3.2: for `f = |⟪v, x⟫|` the right side is `(∫ ‖x‖ dμ) m_d ‖v‖`; for the standard
  Gaussian in dimension three this is `2√(2/π) · ‖v‖/2 = √(2/π) ‖v‖`, the mean of `|⟪v, x⟫|`,
  a centred normal variable of variance `‖v‖²`.
- Invariance is needed: for the point mass at a unit vector `e` in dimension three,
  `∫ ⟪e, x⟫⁺ = 1`, while the right side is `1 · 1/4`.
- Dimension one: for `μ = δ₁ + δ₋₁` and `f(x) = x⁺`, `∫ f dμ = 1 = 2 · 1/2`. The variant with
  the total mass `μ(E)` in place of `∫ ‖x‖ dμ` agrees there, and fails for `μ = δ₂ + δ₋₂`:
  `∫ f dμ = 2 = 4 · 1/2`, against `2 · 1/2 = 1`.

*Needs:* Tau Ceti `TauCeti.Probability.uniformSphereMeasure`,
`TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure`; Mathlib
`MeasureTheory.Measure.map`, `MeasureTheory.Measure.withDensity`.
