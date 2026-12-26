import TauCeti.FieldTheory.Frobenius.PBasis

/-- **p-bases of function fields over a perfect field** (README 0.27(f)): for a field `K` finitely
generated over a perfect field `k` of characteristic `p`, a finite family of `K` is a p-basis of `K`
exactly when it is a separating transcendence basis of `K` over `k`. -/
theorem TauCetiRoadmap.DerivedDeRhamCohomology.DerivedDeRham.isPBasis_iff_isTranscendenceBasis_and_isSeparable
    (p : ℕ) [Fact p.Prime] (k : Type*) {K : Type*} [Field k] [Field K] [Algebra k K] [CharP K p]
    [PerfectField k] (hfg : (⊤ : IntermediateField k K).FG) {ι : Type*} [Finite ι] (x : ι → K) :
    TauCeti.IsPBasis p x ↔
      IsTranscendenceBasis k x ∧
        Algebra.IsSeparable (IntermediateField.adjoin k (Set.range x)) K := by
  sorry
