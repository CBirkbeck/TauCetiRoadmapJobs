### 10.4 Maxwell's equations without global hyperbolicity

This section drops the standing hypothesis of the layer. Let `(M, g)` be a spacetime of dimension
`N = n + 1 ≥ 2`, not necessarily globally hyperbolic, with `δ` the codifferential of §1.3, so that
`(δF)_ν = −∇^μF_{μν}` on `2`-forms. A `2`-form `F` and a current `j ∈ Ω¹(M)` satisfy *Maxwell's
equations* if `dF = 0` and `δF = j`, and the *Maxwell tensor* of `F` is
`T_{μν} = F_{μα}F_ν{}^α − ¼g_{μν}F_{αβ}F^{αβ}`. On a globally hyperbolic `M` these are the
equations of §10.1 and the tensor of §10.2. Prove (Hawking and Ellis, Chapter 4):

- **Conservation.** Maxwell's equations force `δj = 0`.
- **Trace.** `T` is symmetric and `g^{μν}T_{μν} = (1 − N/4)F_{αβ}F^{αβ}`. So for `N = 4` the
  tensor of every `F` is trace-free, and for `N ≠ 4` it is trace-free exactly where
  `F_{αβ}F^{αβ} = 0`.
- **Dominant energy.** `T(X, Y) ≥ 0` for future causal `X, Y` at the same point. For `X` future
  timelike with `g(X, X) = −1`, `T(X, X) = ½(|E|² + |B|²)`, with `E = ι_XF` and `B` the
  restriction of `F` to `X^⊥`, both measured with the Riemannian metric `g + 2X^♭ ⊗ X^♭` of §5.1.
- **Divergence.** `∇^μT_{μν} = −F_{να}j^α` when `dF = 0` and `δF = j`. In particular `T` is
  divergence-free when `j = 0`.

Route: conservation is `δj = δδF = 0`. The trace is `F_{μα}F^{μα} − (N/4)F_{αβ}F^{αβ}`. Dominant
energy is the pointwise algebra of a `2`-form at a point, as in §10.2 (Hawking and Ellis,
Chapter 4). For the divergence, `∇^μF_{μα} = −j_α`, and `dF = 0` in the form
`∇_νF_{αβ} = −∇_αF_{βν} − ∇_βF_{να}` gives `F^{μα}∇_μF_{να} = ¼∇_ν(F_{αβ}F^{αβ})`, which cancels
the derivative of the trace term. Every step is pointwise or local and uses no Cauchy surface; the
section asserts no solution theory.

*Needs:* §§1.3, 5.1, 10.1–10.2; LorentzianGeometry §§1.1–1.2.

**Checks.**

- `ℝ^{1,2}` with `F = dt ∧ dx`: `F_{αβ}F^{αβ} = −2` and `g^{μν}T_{μν} = ¼ · (−2) = −½ ≠ 0`. On
  `ℝ^{1,3}` the same `F` gives `0`.
- Minkowski space `ℝ^{1,3}` minus the time axis `{(t, 0, 0, 0)}` is a spacetime that is not
  globally hyperbolic: for `0 < ε < 2` the causal diamond between `(−2, ε, 0, 0)` and
  `(2, ε, 0, 0)` contains points converging to the origin, which is not in the spacetime, so it is
  not compact. On it the Coulomb field `F = (q/r²)dt ∧ dr` satisfies `dF = 0`, and
  `⋆F = ±q sinθ dθ ∧ dφ` is closed, so `δF = 0` and `j = 0`. Its tensor has
  `T(∂ₜ, ∂ₜ) = ½|E|² = q²/(2r⁴)` and is divergence-free.
