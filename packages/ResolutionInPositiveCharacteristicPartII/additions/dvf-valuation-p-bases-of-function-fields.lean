/-- **Valuation p-bases of function fields** (README §8.5(b)). For a function field `F` over a
perfect field `k` of characteristic `p` and a valuation subring `W` of `F` containing `k`, `F/k` is
without transcendence defect exactly when `F` is inseparably defectless. -/
theorem TauCetiRoadmap.DefectOfValuedFields.isWithoutTranscendenceDefect_iff_isInseparablyDefectlessField
    (p : ℕ) [Fact p.Prime] {k F : Type*} [Field k] [Field F] [Algebra k F] [CharP F p]
    [PerfectField k] (hfg : (⊤ : IntermediateField k F).FG) (W : ValuationSubring F)
    (hW : ∀ c : k, algebraMap k F c ∈ W) :
    TauCetiRoadmap.DefectOfValuedFields.IsWithoutTranscendenceDefect k W ↔
      TauCetiRoadmap.DefectOfValuedFields.IsInseparablyDefectlessField W := by
  sorry
