/-- A finite family `x` of a field `K` of characteristic `p` is a *valuation p-basis* for a valuation
subring `V` (README 8.5): its p-monomials `∏ i, x i ^ e i`, `0 ≤ e i < p`, form a basis of `K` over the
subfield `K^p` of `p`-th powers, and a valuation basis: the valuation of every term `c_e^p · x^e` is at
most that of the sum `Σ_e c_e^p · x^e`. -/
def TauCetiRoadmap.DefectOfValuedFields.IsValuationPBasis (p : ℕ) [Fact p.Prime] {K : Type*}
    [Field K] [CharP K p] (V : ValuationSubring K) {N : ℕ} (x : Fin N → K) : Prop :=
  LinearIndependent (frobenius K p).fieldRange (fun e : Fin N → Fin p ↦ ∏ i, x i ^ (e i : ℕ)) ∧
    Submodule.span (frobenius K p).fieldRange
        (Set.range fun e : Fin N → Fin p ↦ ∏ i, x i ^ (e i : ℕ)) = ⊤ ∧
    ∀ (c : (Fin N → Fin p) → K) (e : Fin N → Fin p),
      V.valuation (c e ^ p * ∏ i, x i ^ (e i : ℕ)) ≤
        V.valuation (∑ e', c e' ^ p * ∏ i, x i ^ (e' i : ℕ))

/-- **Valuation p-bases and transcendence defect** (README 8.5(b)). Let `k` be a perfect field of
characteristic `p`, `K/k` finitely generated and `V ⊇ k` a valuation subring of `K`. Then `K` has a
valuation p-basis for `V` exactly when `(K, V)/(k, trivial)` is without transcendence defect, and every
valuation p-basis has `trdeg(K/k)` members. -/
theorem TauCetiRoadmap.DefectOfValuedFields.exists_isValuationPBasis_iff (p : ℕ) [Fact p.Prime]
    (k : Type*) {K : Type*} [Field k] [PerfectField k] [Field K] [CharP K p] [Algebra k K]
    [Algebra.EssFiniteType k K] (V : ValuationSubring K) (hV : ∀ a : k, algebraMap k K a ∈ V) :
    ((∃ (N : ℕ) (x : Fin N → K), TauCetiRoadmap.DefectOfValuedFields.IsValuationPBasis p V x) ↔
        TauCetiRoadmap.DefectOfValuedFields.IsWithoutTranscendenceDefect k V) ∧
      ∀ (N : ℕ) (x : Fin N → K), TauCetiRoadmap.DefectOfValuedFields.IsValuationPBasis p V x →
        (N : Cardinal) = Algebra.trdeg k K := by
  sorry
