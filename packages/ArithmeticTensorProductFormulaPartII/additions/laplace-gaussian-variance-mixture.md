### 3.11 The Laplace law as a Gaussian variance mixture

Let `V` and `Z` be independent real random variables, `V` exponential of mean one
(`ProbabilityTheory.expMeasure 1`) and `Z` standard normal (`ProbabilityTheory.gaussianReal 0 1`),
and let `b` be real. Prove:

- (a) for `b ≠ 0`, `b √(2V) Z` has the Laplace law `TauCeti.Probability.laplaceMeasure 0 |b|` of
  §3.1, whose characteristic function is `ξ ↦ 1/(1 + b²ξ²)`;
- (b) for a finite-dimensional real inner product space `E`, a random vector `G` with law `γ_E`
  (`ProbabilityTheory.stdGaussian`) independent of `V`, `b ≠ 0` and `x ∈ E` with `x ≠ 0`,
  `⟪x, b √(2V) G⟫` has the Laplace law `TauCeti.Probability.laplaceMeasure 0 (|b| ‖x‖)`;
- (c) at `b = 0`, and in (b) at `x = 0`, the variable is `0` and its law is the point mass at `0`.
  It is not a Laplace law: the Laplace law of scale `0` is the zero measure
  (`TauCeti.Probability.laplaceMeasure_of_nonpos`).

Route: (a) conditioning on `V`, the characteristic function of `b √(2V) Z` at `ξ` is
`E[e^(−b²ξ²V)] = 1/(1 + b²ξ²)`. Since `|b| > 0`, this is the characteristic function of the Laplace
law of scale `|b|` (`TauCeti.Probability.charFun_laplaceMeasure`), and characteristic functions
determine finite measures (`MeasureTheory.Measure.ext_of_charFun`). (b) `⟪x, G⟫` is centred normal
with variance `‖x‖²`, so `⟪x, b √(2V) G⟫` has the law of `(b ‖x‖) √(2V) Z`, with `b ‖x‖ ≠ 0`; apply
(a).

*Needs:* Mathlib `MeasureTheory.Measure.ext_of_charFun`, `ProbabilityTheory.gaussianReal`,
`ProbabilityTheory.stdGaussian`, `ProbabilityTheory.expMeasure`; Tau Ceti
`TauCeti.Probability.laplaceMeasure`, `TauCeti.Probability.charFun_laplaceMeasure`,
`TauCeti.Probability.laplaceMeasure_of_nonpos`; §3.1.

**Checks.**

- At `b = 1` the mass above `a > 0` is `e^(−a)/2`. From the mixture it is
  `∫_0^∞ (1 − Φ(a/√(2v))) e^(−v) dv`; at `a = 1` both are `≈ 0.183940`.
- `b ≠ 0` is needed in (a) and (b): at `b = 0`, `E = ℝ` and `x = 1` the variable is `0`, of law the
  point mass at `0` and total mass `1`, while the Laplace law of scale `|b| ‖x‖ = 0` has total mass
  `0`.
