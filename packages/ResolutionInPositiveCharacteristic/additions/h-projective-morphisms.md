### 2.9 H-projective and H-quasi-projective morphisms

For a scheme `S` and `n ≥ 0`, `ℙⁿ_S` is the fibre product of `S` with `ℙⁿ_ℤ = Proj ℤ[x₀, …, xₙ]` over
`Spec ℤ`. Define ([Stacks Tag 01W8](https://stacks.math.columbia.edu/tag/01W8) (2) and
[Stacks Tag 01VW](https://stacks.math.columbia.edu/tag/01VW) (2)): `f : X → S` is *H-projective* when there
are `n ≥ 0` and a closed immersion `X → ℙⁿ_S` over `S`, and *H-quasi-projective* when there are `n ≥ 0`
and a quasi-compact immersion `X → ℙⁿ_S` over `S`. Prove: (a) an H-projective morphism is projective in
Tau Ceti's sense (`TauCeti.AlgebraicGeometry.IsProjective`), hence proper; (b) compositions and base
changes of H-projective morphisms are H-projective, and closed immersions are H-projective; (c) for a
ring `R`, `X → Spec R` is H-projective exactly when `X` is projective over `R` (Tau Ceti's
`AlgebraicGeometry.Scheme.IsProjectiveOver`); (d) if `Y → S` is H-projective and `X → S` is separated,
every morphism `Y → X` over `S` is H-projective; (e) `f : X → S` is H-projective exactly when, for some
finite set `I` and some `g : X → Proj ℤ[x_i : i ∈ I]`, the morphism `(f, g) : X → S × Proj ℤ[x_i : i ∈ I]`
is a closed immersion. Route: (a) the projective bundle of `𝒪_S^{n+1}` is the relative `Proj` of its
symmetric algebra, pulled back from `Spec ℤ` (§2.5;
`TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom`), so it is
`ℙⁿ_S`, and a closed immersion into it over `S` is the datum of `TauCeti.AlgebraicGeometry.IsProjective`
([Stacks Tag 01W9](https://stacks.math.columbia.edu/tag/01W9)); projective morphisms are proper
(`TauCeti.AlgebraicGeometry.IsProjective.isProper`;
[Stacks Tag 01WC](https://stacks.math.columbia.edu/tag/01WC)). (b) `ℙⁿ_S` base-changes to `ℙⁿ_{S′}`
([Stacks Tag 01WF](https://stacks.math.columbia.edu/tag/01WF)); `X ⊆ ℙⁿ_Y` and `Y ⊆ ℙ^m_Z` give
`X ⊆ ℙⁿ_Z ×_Z ℙ^m_Z ⊆ ℙ^{nm+n+m}_Z` by the base change of the Segre embedding
(`AlgebraicGeometry.Proj.isClosedImmersion_segre`; [Stacks Tag 01WE](https://stacks.math.columbia.edu/tag/01WE));
a closed immersion lies in `ℙ⁰_S = S`. (c) `ℙⁿ_{Spec R} = Proj R[x₀, …, xₙ]`
(`AlgebraicGeometry.Proj.isPullback_baseChange`) is projective over `R`
(`AlgebraicGeometry.Scheme.isProjectiveOver_proj`), and so are its closed subschemes
(`AlgebraicGeometry.Scheme.IsProjectiveOver.of_isClosedImmersion`); conversely
`AlgebraicGeometry.Scheme.IsProjectiveOver.exists_isClosedImmersion_pi` embeds a scheme projective over
`R` in some `Proj R[x₀, …, xₙ]`. (d) For a morphism `φ : Y → X` over `S` and the closed immersion
`h : Y → ℙⁿ_S`, the morphism `(φ, h) : Y → X ×_S ℙⁿ_S = ℙⁿ_X` composes with the separated projection
`ℙⁿ_X → ℙⁿ_S` to give `h`, so it is a closed immersion (Mathlib's
`AlgebraicGeometry.IsClosedImmersion.of_comp`). (e) `S × Proj ℤ[x_i : i ∈ I]` is `ℙ^{#I−1}_S` for `I`
nonempty and empty for `I` empty, and a morphism into it over `S` is `(f, g)`.
*Needs:* §2.5; Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective`,
`TauCeti.AlgebraicGeometry.IsProjective.isProper`,
`TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom`,
`AlgebraicGeometry.Proj.isClosedImmersion_segre`, `AlgebraicGeometry.Proj.isPullback_baseChange`,
`AlgebraicGeometry.Scheme.IsProjectiveOver`, `AlgebraicGeometry.Scheme.isProjectiveOver_proj`,
`AlgebraicGeometry.Scheme.IsProjectiveOver.of_isClosedImmersion`,
`AlgebraicGeometry.Scheme.IsProjectiveOver.exists_isClosedImmersion_pi`; Mathlib
`AlgebraicGeometry.IsClosedImmersion.of_comp`, `AlgebraicGeometry.Proj`.

**Checks.**
- For `S` the disjoint union of points `s_n = Spec k`, `n ≥ 0`, and `X` the disjoint union of the `ℙⁿ_k`
  over `s_n`, `X → S` is projective in Tau Ceti's sense but not H-projective, since an embedding of `ℙⁿ_k`
  into `ℙ^N_k` needs `n ≤ N`.
- `𝔸¹_k → Spec k` is H-quasi-projective and not H-projective, not being proper.
- For `I = ∅` in (e), `X` must be empty, and the empty scheme is H-projective through `∅ → ℙ⁰_S`.
