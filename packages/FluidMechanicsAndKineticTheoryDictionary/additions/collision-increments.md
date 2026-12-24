### 10.6 Collision increments and the collision measure

For `ψ : X × E → ℝ`, phase-space points `z_i = (x_i, v_i)` and a unit vector ω, define the collision increment
`Δψ(z_1, z_2, ω) = ψ(x_1, v_1') + ψ(x_2, v_2') − ψ(z_1) − ψ(z_2)` with `(v_1', v_2') = σ_ω(v_1, v_2)`; for a
function ψ of the velocity alone it is `Δψ(v, w, ω) = ψ(v') + ψ(w') − ψ(v) − ψ(w)` with `(v', w') = σ_ω(v, w)`.
Define the collision measure μ on `(X × E)² × S^{d−1}` as the image of `μ_X ⊗ vol ⊗ vol ⊗ ⟨v_2 − v_1, ω⟩_+ σ_S`
under `(x, v_1, v_2, ω) ↦ ((x, v_1), (x, v_2), ω)`, written
`dμ(z_1, z_2, ω) = δ_{x_1−x_2} ⟨v_2 − v_1, ω⟩_+ dσ_S(ω) dv_1 dv_2 dx_1`: two particles at the same position,
weighted by the hard-sphere kernel `⟨w − v, ω⟩_+` of §10.2. Its disintegration at `z_1` is `dμ_{z_1}(z_2, ω) = δ_{x_2−x_1} ⟨v_2 − v_1, ω⟩_+ dσ_S(ω) dv_2 dx_2`, so
that `∫ F dμ = ∫ (∫ F(z_1, z_2, ω) dμ_{z_1}(z_2, ω)) dz_1` for every nonnegative measurable F. BGSS2023 (1.2.2)
writes the disintegration in this sign, and BGSS2023 (1.3.6) writes the image of μ under `ω ↦ −ω`, with
`⟨v_1 − v_2, ω⟩_+`.

API:

- Collision invariants: `Δψ = 0` for every function ψ of the velocity in `span{1, v_1, …, v_d, |v|²}`, by the
  conservation laws of §2.1, and μ-almost everywhere for `ψ(x, v) = a(x) + b(x)·v + c(x)|v|²`, since
  `x_1 = x_2` on the support of μ.
- Symmetries: Δψ is invariant under `ω ↦ −ω` (`σ_{−ω} = σ_ω`) and under the swap `(z_1, z_2, ω) ↦ (z_2, z_1, −ω)`,
  and changes sign under the involution Θ of §2.2 applied to the velocities at fixed positions; μ is invariant
  under the swap and under Θ, by §2.2. So the measures with `⟨v_1 − v_2, ω⟩_+` and with `⟨v_2 − v_1, ω⟩_+`
  integrate Δψ, and every product of Δψ with a function even in ω, to the same value.
- The weak form of §10.2 in increments: for g and ψ as there,
  `∫ Q(g, g) ψ dv = ½ ∫∫∫ ⟨w − v, ω⟩_+ g(v) g(w) Δψ(v, w, ω) dσ_S(ω) dw dv`. Route: in the form with `¼` of §10.2
  the gain part `−¼ ∫ ⟨w − v, ω⟩_+ g(v') g(w') Δψ` becomes `+¼ ∫ ⟨w − v, ω⟩_+ g(v) g(w) Δψ` under Θ, which
  preserves the kernel and the measure and reverses Δψ.
- The loss rate: by the total cross-section formula of §2.2, for every measurable `h ≥ 0`,
  `∫ h(z_2) dμ_{z_1}(z_2, ω) = ω_{d−1} ∫ |w − v_1| h(x_1, w) dw`; for `h = g`, `g(z_1)` times it is the loss
  term of §10.2.

**Checks.**

- d = 2, `v = (1, 0)`, `w = 0`, `ω = (1, 1)/√2`: `σ_ω(v, w) = ((1/2, −1/2), (1/2, 1/2))`. For `ψ(v) = |v|²`,
  `Δψ = 1/2 + 1/2 − 1 − 0 = 0`; for `ψ(v) = v_1²`, `Δψ = 1/4 + 1/4 − 1 − 0 = −1/2`, so a single squared
  component is not a collision invariant; at the image `((1/2, −1/2), (1/2, 1/2), −ω)` under Θ the increment
  of `v_1²` is `+1/2`.
- The sign matters only for functions that are not even in ω: for `F(z_1, z_2, ω) = ⟨v_2 − v_1, ω⟩ h(z_1, z_2)`
  with h bounded, nonnegative, compactly supported and `∫ h dμ > 0`, `∫ F dμ > 0`, since F is positive where
  the density `⟨v_2 − v_1, ω⟩_+` of μ is, and the image of μ under `ω ↦ −ω` gives `−∫ F dμ`, while the two
  measures agree on `|F|`.
- Dimension 1: `σ_ω(v, w) = (w, v)` for `ω = ±1`, so `Δψ ≡ 0` for every function of the velocity, and for every
  ψ on phase space μ-almost everywhere; both sides of the weak form vanish, in agreement with `Q ≡ 0` there,
  since `g(v') g(w') = g(w) g(v)`.

*Needs:* §2.1, §2.2, §10.2, Mathlib `MeasureTheory.Measure.map`, `MeasureTheory.Measure.toSphere`.
