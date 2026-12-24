import Mathlib

/-- 1.4 Ruzsa's inequality for the entropy of products of labels in groups: for a homomorphism
`φ : G →* G'` and measurable labels `X`, `Z` in `G` and `W` in `G'`, with `X` independent of the
pair `(Z, W)`, `H(X) + H(W·φ(Z)) ≤ H(X·Z) + H(W·φ(X)⁻¹)`. Each label with finitely many values is
read into a finite set `s₁`, `s₂`, `t₁` or `t₂` containing its values; its entropy is the
finite-label entropy `labelEntropy` of 1.1 and does not depend on that set. -/
theorem TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy_add_labelEntropy_mul_le_of_indepFun_pair
    {Ω : Type*} [MeasurableSpace Ω] {G G' : Type*} [Group G] [Group G'] [MeasurableSpace G]
    [MeasurableSingletonClass G] [MeasurableSpace G'] [MeasurableSingletonClass G']
    (φ : G →* G') (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ]
    {X Z : Ω → G} {W : Ω → G'} (hX : Measurable X) (hZ : Measurable Z) (hW : Measurable W)
    (hind : ProbabilityTheory.IndepFun X (fun ω => (Z ω, W ω)) μ)
    (s₁ s₂ : Finset G) (t₁ t₂ : Finset G') (h₁ : ∀ ω, X ω ∈ s₁) (h₂ : ∀ ω, X ω * Z ω ∈ s₂)
    (h₃ : ∀ ω, W ω * φ (Z ω) ∈ t₁) (h₄ : ∀ ω, W ω * (φ (X ω))⁻¹ ∈ t₂) :
    labelEntropy μ (fun ω => (⟨X ω, h₁ ω⟩ : s₁)) +
        labelEntropy μ (fun ω => (⟨W ω * φ (Z ω), h₃ ω⟩ : t₁)) ≤
      labelEntropy μ (fun ω => (⟨X ω * Z ω, h₂ ω⟩ : s₂)) +
        labelEntropy μ (fun ω => (⟨W ω * (φ (X ω))⁻¹, h₄ ω⟩ : t₂)) := by
  sorry

/-- 1.4 Submodularity of the entropy of products of independent labels: for a homomorphism
`φ : G →* G'` and independent measurable labels `B` in `G'` and `Y`, `X` in `G` (`B` independent of
the pair `(Y, X)`, and `Y` independent of `X`), `H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X)`. Each
label with finitely many values is read into a finite set containing its values. -/
theorem TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy_mul_mul_add_labelEntropy_le_of_indepFun
    {Ω : Type*} [MeasurableSpace Ω] {G G' : Type*} [Group G] [Group G'] [MeasurableSpace G]
    [MeasurableSingletonClass G] [MeasurableSpace G'] [MeasurableSingletonClass G']
    (φ : G →* G') (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ]
    {B : Ω → G'} {Y X : Ω → G} (hB : Measurable B) (hY : Measurable Y) (hX : Measurable X)
    (hBYX : ProbabilityTheory.IndepFun B (fun ω => (Y ω, X ω)) μ)
    (hYX : ProbabilityTheory.IndepFun Y X μ)
    (s₁ s₂ : Finset G) (t₁ t₂ : Finset G') (h₁ : ∀ ω, Y ω ∈ s₁) (h₂ : ∀ ω, Y ω * X ω ∈ s₂)
    (h₃ : ∀ ω, B ω * φ (Y ω) ∈ t₁) (h₄ : ∀ ω, B ω * φ (Y ω) * φ (X ω) ∈ t₂) :
    labelEntropy μ (fun ω => (⟨B ω * φ (Y ω) * φ (X ω), h₄ ω⟩ : t₂)) +
        labelEntropy μ (fun ω => (⟨Y ω, h₁ ω⟩ : s₁)) ≤
      labelEntropy μ (fun ω => (⟨B ω * φ (Y ω), h₃ ω⟩ : t₁)) +
        labelEntropy μ (fun ω => (⟨Y ω * X ω, h₂ ω⟩ : s₂)) := by
  sorry
