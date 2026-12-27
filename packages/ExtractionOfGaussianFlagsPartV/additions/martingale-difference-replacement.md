### 2.7 Replacement for martingale differences against Gaussians

Let `(Ω, P)` be a probability space with σ-algebras `F₀ ⊆ F₁ ⊆ ⋯ ⊆ Fₙ`, and let `ξ₁, …, ξₙ` be a
row of a martingale difference array for them in the sense of MartingaleCentralLimitTheorem §1.1:
`ξⱼ` is `Fⱼ`-measurable and integrable with `E[ξⱼ | Fⱼ₋₁] = 0` almost surely. Assume moreover
that every `ξⱼ` is square-integrable, and write `vⱼ = E[ξⱼ² | Fⱼ₋₁]` for its conditional variance.
Let `σ₁, …, σₙ ≥ 0` be constants, put `S = ξ₁ + ⋯ + ξₙ` and `s² = σ₁² + ⋯ + σₙ²`, and let `Z`
be a standard Gaussian. Prove that for every twice differentiable `φ : ℝ → ℝ` with `|φ''| ≤ α`
and `φ''` Lipschitz with constant `κ`,
`|E φ(S) − E φ(sZ)| ≤ (α/2) ∑ⱼ E|vⱼ − σⱼ²| + ∑ⱼ E min(α ξⱼ², κ|ξⱼ|³/6) + ∑ⱼ E min(α σⱼ² Z², κ σⱼ³ |Z|³/6)`.
In particular, when the conditional variances are constant, `E[ξⱼ² | Fⱼ₋₁] = σⱼ²` almost surely,
the first sum vanishes:
`|E φ(S) − E φ(sZ)| ≤ ∑ⱼ E min(α ξⱼ², κ|ξⱼ|³/6) + ∑ⱼ E min(α σⱼ² Z², κ σⱼ³ |Z|³/6)`,
and hence, when every `ξⱼ` has a finite third absolute moment,
`|E φ(S) − E φ(sZ)| ≤ (κ/6) ∑ⱼ (E|ξⱼ|³ + σⱼ³ E|Z|³)`. This is the replacement of §2.5 for one
row whose coordinates are martingale differences rather than independent, compared with
Gaussians, for a test of the row sum. Route: adjoin standard Gaussians `Z₁, …, Zₙ`, independent
of each other and of `Fₙ` (§0.1); put `τⱼ² = σⱼ₊₁² + ⋯ + σₙ²` and `hⱼ(x) = E φ(x + τⱼ Z)`, so
that `|hⱼ''| ≤ α`, `hⱼ''` is `κ`-Lipschitz, `hₙ = φ`, `h₀(0) = E φ(sZ)` and
`hⱼ₋₁(x) = E hⱼ(x + σⱼ Zⱼ)` (the convolution of centred Gaussians). With `Sₖ = ξ₁ + ⋯ + ξₖ`,
telescoping gives `E φ(S) − E φ(sZ) = ∑ⱼ E[hⱼ(Sⱼ₋₁ + ξⱼ) − hⱼ(Sⱼ₋₁ + σⱼ Zⱼ)]`. Expand both terms
by Taylor's formula at `Sⱼ₋₁` with remainder at most `min(α y², κ|y|³/6)` in absolute value; the
first-order terms vanish, by the conditional mean `0` of `ξⱼ` given `Fⱼ₋₁` and the centred `Zⱼ`
independent of `Fₙ`; and the second-order terms differ by
`½ E[hⱼ''(Sⱼ₋₁) ξⱼ²] − ½ E[hⱼ''(Sⱼ₋₁) σⱼ² Zⱼ²] = ½ E[hⱼ''(Sⱼ₋₁)(vⱼ − σⱼ²)]`, at most
`(α/2) E|vⱼ − σⱼ²|` in absolute value, and `0` when `vⱼ = σⱼ²`. *Needs:* §§0.1 and 2.5;
MartingaleCentralLimitTheorem §1.1; Mathlib `gaussianReal`, `gaussianReal_conv_gaussianReal`,
conditional expectation.

**Checks.**

- `n = 1` and `ξ₁ = σ₁ Z'` with `Z'` a standard Gaussian: `S` and `sZ` have the same law, and the
  left side is `0`.
- `φ(x) = x²` (`α = 2`, `κ = 0`) with constant conditional variances: the right side is `0`, and
  indeed `E S² = ∑ⱼ E ξⱼ² = s² = E(sZ)²`, the cross terms `E[ξᵢ ξⱼ]`, `i < j`, vanishing by the
  martingale difference property.
- The first sum is needed: for `n = 1`, `ξ₁` a Rademacher sign, `σ₁ = 0` and `φ(x) = x²`, the left
  side is `|1 − 0| = 1`, and the right side is `(2/2)·E|1 − 0| + 0 + 0 = 1`; without the first sum
  it would read `1 ≤ 0`.
- `n = 1`, `ξ₁` a Rademacher sign (`σ₁ = 1`) and `φ = cos` (`α = κ = 1`): the left side is
  `|cos 1 − e^(-1/2)| ≈ 0.0662`, and the right side is at most `1/6 + E|Z|³/6 ≈ 0.433`.
