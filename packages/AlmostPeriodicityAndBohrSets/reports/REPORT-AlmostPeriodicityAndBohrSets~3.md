Triage (claude) of REPORT-AlmostPeriodicityAndBohrSets~3 at 56b665d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`, Layer 4, §4.1
*Operator-valued Fourier coefficients*, bullet "Inversion for coefficients of the regular
representation": for `u, v ∈ L²(G)`, the function `c x = ⟪u, L_x v⟫` is the absolutely and uniformly
convergent sum over `i : 𝓘` of `i.model.dim * tr (…)`, "with the operator in the trace being the
product of the two coefficients and `i.model.rep x`, in the order fixed by the convolution
identity". The conventions that fix its meaning are all in the same README:

- Conventions, *Normalised indicators and translates*: `L_x f = fun y ↦ f (x⁻¹ * y)`;
- Conventions, *Convolution*: `(f ⋆ₘ[μ] g) x = ∫ y, f y * g (y⁻¹ * x) ∂μ`;
- Conventions, *Fourier coefficients*, and §4.1: `m.fourierCoeff f = ∫ y, f y • m.rep y⁻¹ ∂μ`, with
  inversion `f = Σ_m m.dim • tr (m.fourierCoeff f ∘L m.rep ·)`;
- §4.1 *Convolution*: `m.fourierCoeff (f ⋆ₘ[μ] g) = m.fourierCoeff g ∘L m.fourierCoeff f`;
- §4.1 *Reflection*: `f̃ y = conj (f y⁻¹)` has coefficient the adjoint of `m.fourierCoeff f`;
- the inner product is Mathlib's, conjugate-linear in the first argument (the README says so in
  Layer 10, "Mathlib's inner product is linear in its second argument").

The bullet is the same text at the commit the reporter read and on main (the README has a single
commit). `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/Suggested.lean` pins no statement for it, so
only the README is affected. The bullet leaves the adjoints and the order to "the convolution
identity", but it names the third factor explicitly as `i.model.rep x`; that is the part that is
wrong.

**Checked myself.**

- Derivation from the README's own conventions. `c x = ∫ conj (u y) * v (x⁻¹ y) dμ y`. Substituting
  `y = x w` (left invariance) gives `c x = ∫ v w * conj (u (x w)) dμ w`. On the other hand
  `(v ⋆ ũ) z = ∫ v w * ũ (w⁻¹ z) dμ w = ∫ v w * conj (u (z⁻¹ w)) dμ w`. Hence
  `c x = (v ⋆ ũ) x⁻¹`. By the Convolution and Reflection bullets the coefficient of `v ⋆ ũ` at `m`
  is `(m.fourierCoeff u)† ∘L m.fourierCoeff v`, so the README's inversion formula gives
  `c x = Σ_i dim i * tr ((fourierCoeff u)† ∘L fourierCoeff v ∘L rep x⁻¹)`: the representation is
  evaluated at `x⁻¹`, not at `x`.
- No rearrangement rescues `rep x`. Writing `c` itself as a convolution gives
  `c = (conj ∘ u) ⋆ (v ∘ Inv.inv)`, whose factors have coefficients `(∫ u y • m.rep y)†` and
  `∫ v y • m.rep y`; these are not `m.fourierCoeff u`, `m.fourierCoeff v` or their adjoints (they
  are the coefficients at the contragredient model, transposed), so they are not "the two
  coefficients" of the bullet.
- Counterexample, worked by hand. `G = ℤ/3` with the Haar probability measure, `u = i · 1_{1}`,
  `v = 1_{0}`, characters `χ_k y = ω^{k y}` with `ω = e^{2πi/3}`, all of dimension 1. Then
  `L_1 v = 1_{1}` and `c 1 = ⟪u, 1_{1}⟫ = conj (i) / 3 = −i/3`. The coefficients are
  `û k = (i/3) ω^{−k}` and `v̂ k = 1/3` (real, so its adjoint is itself). With `rep x` at `x = 1`:
  `Σ_k conj (û k) · v̂ k · ω^k = (−i/9) Σ_k ω^{2k} = 0`, and
  `Σ_k û k · v̂ k · ω^k = (i/9) Σ_k 1 = i/3`. Neither is `−i/3`, and since the group is abelian and
  `v̂` is real these two values exhaust every choice of adjoints and of order. With `rep x⁻¹`:
  `Σ_k conj (û k) · v̂ k · ω^{−k} = (−i/9) Σ_k 1 = −i/3 = c 1`. So the bullet as written is false,
  and the `x⁻¹` form is right on this example.
- The merged declarations, read as data in commit `6666f3c` of `TauCetiProject/TauCeti`, file
  `TauCeti/RepresentationTheory/Compact/OperatorFourier/Inversion.lean`.
  `TauCeti.hasSum_dim_smul_traceCoeff_adjoint_fourierCoeff_comp` states, for an irreducible
  skeleton `models` and `u v : Lp 𝕜 2 (haarProb G)`, that
  `fun i ↦ (dim i : 𝕜) • traceCoeff (models i).rep _ (adjoint (fourierCoeff u) ∘L fourierCoeff v)`
  has sum the continuous function `x ↦ ⟪u, leftRegularLp 𝕜 G x v⟫` in `C(G, 𝕜)`;
  `TauCeti.summable_norm_dim_smul_traceCoeff_adjoint_fourierCoeff_comp` gives the absolute
  convergence in the supremum norm. `IrrepModel.fourierCoeff` there is
  `∫ y, f y • m.rep y⁻¹ ∂haarProb G`, the README's definition. In the pinned Tau Ceti,
  `TauCeti/RepresentationTheory/Continuous/TraceCoefficient.lean`,
  `ContRepresentation.traceCoeff_apply` reads `traceCoeff π hπ T x = traceCLM 𝕜 V (T ∘L π x⁻¹)`,
  so the proved statement is exactly the `x⁻¹` form derived above. The same file proves
  `TauCeti.hasSum_dim_mul_traceCLM_fourierCoeff_comp_rep`:
  `(f ⋆ₘ[haarProb G] g) x = Σ_i dim i * tr (fourierCoeff g ∘L fourierCoeff f ∘L rep x)` for
  `f, g ∈ L²`, which is where `rep x` is correct.
- Consumers inside the roadmap. §4.2, proof steps 1–3, uses only the continuity of
  `g z = ⟪1_A, L_z 1_A⟫` and that the coefficients of `h = g ⋆ g` are `(M* M)²`. Since
  `g z⁻¹ = μ (A ∩ z⁻¹ A) = μ (z A ∩ A) = g z`, the corrected identity gives `g = 1_A ⋆ 1̃_A` with
  coefficient `M* M`, so §4.2 stands unchanged.

**Taken from the reporter.** Nothing beyond the pointer to the merged commit; the counterexample and
the corrected form are theirs and both were recomputed above.

## Correction

`TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`, Layer 4, §4.1, bullet "Inversion for
coefficients of the regular representation". Restate it so that the operator and the argument are
explicit:

- for `u, v ∈ L²(G)`, the function `c x = ⟪u, L_x v⟫` is continuous, and it is the absolutely and
  uniformly convergent sum over `i : 𝓘` of
  `i.model.dim * tr ((i.model.fourierCoeff u)† ∘L i.model.fourierCoeff v ∘L i.model.rep x⁻¹)`.
  Equivalently `c x = (v ⋆ₘ[μ] ũ) x⁻¹` with `ũ` as in the Reflection bullet; the adjoint and the
  order come from the Reflection and Convolution identities, and the inverse from this relation.
- Optionally record beside it the convolution form, which is the one with `rep x`: for
  `f, g ∈ L²(G)` and every `x`,
  `(f ⋆ₘ[μ] g) x = Σ_i i.model.dim * tr (i.model.fourierCoeff g ∘L i.model.fourierCoeff f ∘L i.model.rep x)`.

Nothing else changes: the Conventions entry on inversion (`f = Σ_m m.dim • tr (m.fourierCoeff f ∘L
m.rep ·)`) is consistent with both forms, §4.2 uses only consequences that remain true, and
`TauCetiRoadmap/AlmostPeriodicityAndBohrSets/Suggested.lean` has no statement of this item.
