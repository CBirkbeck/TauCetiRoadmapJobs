/-- **Jacobian criterion for p-bases** (README 0.27(a)). Let `x` be a finite p-basis of a field `K`
of characteristic `p`, and `D j` derivations of `K` dual to it, `D j (x i) = δ_ij`. An `N`-tuple `y`
of `K` is a p-basis exactly when `det (D j (y i)) ≠ 0`. -/
theorem TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.isPBasis_iff_det_ne_zero (p : ℕ)
    [Fact p.Prime] (K : Type*) [Field K] [CharP K p] {N : ℕ} {x : Fin N → K}
    (hx : TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPBasis p K x)
    (D : Fin N → Derivation ℤ K K) (hD : ∀ i j, D j (x i) = if i = j then 1 else 0)
    (y : Fin N → K) :
    TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPBasis p K y ↔
      (Matrix.of fun i j ↦ D j (y i)).det ≠ 0 := by
  sorry

/-- **Lifts along a p-basis** (README 0.27(b)). Let `k ⊆ K` be a perfect subfield, `x` a finite
p-basis of `K`, and `B` a `k`-algebra of characteristic `p`, complete and separated for an ideal `I`.
A `k`-algebra map `φ : K → B/I`, with lifts `b i` of the `φ (x i)`, has a unique `k`-algebra lift
`ψ : K → B` with `ψ (x i) = b i`. -/
theorem TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.existsUnique_lift_of_isPBasis (p : ℕ)
    [Fact p.Prime] (k K B : Type*) [Field k] [PerfectField k] [Field K] [CharP K p] [Algebra k K]
    [CommRing B] [Algebra k B] [CharP B p] (I : Ideal B) [IsAdicComplete I B] {N : ℕ}
    {x : Fin N → K} (hx : TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPBasis p K x)
    (φ : K →ₐ[k] B ⧸ I) (b : Fin N → B) (hb : ∀ i, Ideal.Quotient.mk I (b i) = φ (x i)) :
    ∃! ψ : K →ₐ[k] B, (∀ f, Ideal.Quotient.mk I (ψ f) = φ f) ∧ ∀ i, ψ (x i) = b i := by
  sorry

/-- **p-bases are separating transcendence bases** (README 0.27(c)). Let `k ⊆ K` be a perfect subfield
with `K/k` finitely generated. A finite family `x` of `K` is a p-basis exactly when it is a
transcendence basis of `K/k` over which `K` is separable, and then it has `trdeg(K/k)` members. -/
theorem TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.isPBasis_iff_isTranscendenceBasis
    (p : ℕ) [Fact p.Prime] (k K : Type*) [Field k] [PerfectField k] [Field K] [CharP K p]
    [Algebra k K] [Algebra.EssFiniteType k K] {N : ℕ} (x : Fin N → K) :
    (TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPBasis p K x ↔
        IsTranscendenceBasis k x ∧
          Algebra.IsSeparable (IntermediateField.adjoin k (Set.range x)) K) ∧
      (TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.IsPBasis p K x →
        (N : Cardinal) = Algebra.trdeg k K) := by
  sorry
