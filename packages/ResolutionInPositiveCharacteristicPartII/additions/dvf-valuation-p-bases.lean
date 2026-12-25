import TauCeti.FieldTheory.Frobenius.PBasis

/-- **Valuation p-bases and inseparable defect** (README §2.7(c)). For a valued field `(K, V)` of
prime characteristic `p` with `[K : Kᵖ]` finite, `K` has a p-basis whose p-monomials form a
valuation basis of `K` over `Kᵖ` (the valuation of a sum of terms `c_eᵖ·xᵉ` is the largest valuation
of a term, values being multiplicative) exactly when `K` is inseparably defectless. -/
theorem TauCetiRoadmap.DefectOfValuedFields.exists_valuation_pBasis_iff_isInseparablyDefectlessField
    (p : ℕ) [Fact p.Prime] {K : Type*} [Field K] [CharP K p] (V : ValuationSubring K)
    (hK : FiniteDimensional (frobenius K p).fieldRange K) :
    (∃ (n : ℕ) (x : Fin n → K), TauCeti.IsPBasis p x ∧
        ∀ c : (Fin n → Fin p) → K,
          V.valuation (∑ e, c e ^ p * ∏ i, x i ^ (e i : ℕ)) =
            Finset.univ.sup fun e ↦ V.valuation (c e ^ p * ∏ i, x i ^ (e i : ℕ))) ↔
      TauCetiRoadmap.DefectOfValuedFields.IsInseparablyDefectlessField V := by
  sorry
