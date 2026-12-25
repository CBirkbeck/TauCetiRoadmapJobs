/-- 2.5 The convolution with linear-map coefficients: for linear maps `f i : X → Z` with delays
`δ i`, the linear map `(Fin T → X) → (Fin N → Z)` whose coordinate `n` is the sum of the
`f i (x r)` over the pairs `(r, i)` with `r + δ i = n`; it is the multiplication by
`A = ∑_i f i s ^ (δ i)` on the polynomials `∑_r x r s ^ r` of degree below `T`. -/
def TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.opConv {K X Z ι : Type*} [Field K]
    [AddCommGroup X] [Module K X] [AddCommGroup Z] [Module K Z] [Fintype ι]
    (f : ι → X →ₗ[K] Z) (δ : ι → ℕ) (T N : ℕ) : (Fin T → X) →ₗ[K] (Fin N → Z) :=
  LinearMap.pi fun n : Fin N =>
    ∑ r : Fin T, ∑ i : ι, if (r : ℕ) + δ i = n then (f i).comp (LinearMap.proj r) else 0

/-- 2.5(i) The bound at a point: if `T ≥ 1` and `N ≥ T + δ i` for every `i`, then for every
subspace `U` of `X` and every `λ ∈ K`, `T · dim A(λ)(U) ≤ dim C(U^T)`, where
`A(λ) = ∑_i λ ^ (δ i) f i` and `C` is the convolution `opConv f δ T N`. -/
theorem TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.mul_finrank_map_le_finrank_map_opConv
    {K X Z ι : Type*} [Field K] [AddCommGroup X] [Module K X] [FiniteDimensional K X]
    [AddCommGroup Z] [Module K Z] [FiniteDimensional K Z] [Fintype ι]
    (f : ι → X →ₗ[K] Z) (δ : ι → ℕ) {T N : ℕ} (hT : 1 ≤ T) (hTN : T ≤ N)
    (hδ : ∀ i, T + δ i ≤ N) (U : Submodule K X) (c : K) :
    T * Module.finrank K (U.map (∑ i, c ^ δ i • f i)) ≤
      Module.finrank K ((Submodule.pi Set.univ fun _ : Fin T => U).map
        (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.opConv f δ T N)) := by
  sorry

/-- 2.5(ii) The bound by the transform: if `N` is invertible in `K`, `v` is an endomorphism of `Z`
with `Φ_N(v) = 0`, `u` an endomorphism of `X` with `f i ∘ u = v ∘ f i` for every `i`, and `U` a
`u`-stable subspace, then `dim C(U^T) ≤ ∑_{z < N} dim R(z)(U)` with
`R(z) = ∑_i v ^ (z δ i) ∘ f i`. -/
theorem TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.finrank_map_opConv_le_sum
    {K X Z ι : Type*} [Field K] [AddCommGroup X] [Module K X] [FiniteDimensional K X]
    [AddCommGroup Z] [Module K Z] [FiniteDimensional K Z] [Fintype ι]
    (f : ι → X →ₗ[K] Z) (δ : ι → ℕ) {T N : ℕ} (hT : 1 ≤ T) (hTN : T ≤ N)
    (hδ : ∀ i, T + δ i ≤ N) (hN : (N : K) ≠ 0) (v : Module.End K Z)
    (hv : Polynomial.aeval v (Polynomial.cyclotomic N K) = 0) (u : Module.End K X)
    (hfu : ∀ i, (f i).comp u = v.comp (f i)) (U : Submodule K X) (hU : U.map u ≤ U) :
    Module.finrank K ((Submodule.pi Set.univ fun _ : Fin T => U).map
        (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.opConv f δ T N)) ≤
      ∑ z : Fin N, Module.finrank K (U.map (∑ i, (v ^ ((z : ℕ) * δ i)).comp (f i))) := by
  sorry
