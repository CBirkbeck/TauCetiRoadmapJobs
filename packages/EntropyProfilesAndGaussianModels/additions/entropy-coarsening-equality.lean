import Mathlib

/-- 1.4 The equality case of relabelling: for a measurable label `X` into a finite type and any
map `g` into a finite type, `H(g ∘ X) ≤ H(X)`, with equality if and only if `g` is injective on
the values that `X` takes with positive probability. The entropy is `labelEntropy`, the
finite-label entropy of 1.1. -/
theorem TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy_comp_le_and_eq_iff {Ω : Type*}
    [MeasurableSpace Ω] {A C : Type*} [Fintype A] [Fintype C] [MeasurableSpace A]
    [MeasurableSingletonClass A] (μ : MeasureTheory.Measure Ω)
    [MeasureTheory.IsProbabilityMeasure μ] {X : Ω → A} (hX : Measurable X) (g : A → C) :
    labelEntropy μ (g ∘ X) ≤ labelEntropy μ X ∧
      (labelEntropy μ (g ∘ X) = labelEntropy μ X ↔
        Set.InjOn g {a | 0 < μ.real (X ⁻¹' {a})}) := by
  sorry
