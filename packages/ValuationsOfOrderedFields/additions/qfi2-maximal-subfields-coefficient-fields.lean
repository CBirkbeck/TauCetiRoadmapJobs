/-- **Maximal subfields of henselian valuation rings** (README §6.6). Let `O` be a henselian
valuation ring of a field `K` whose residue field has characteristic zero, and `C` a subfield of
`K` contained in `O`. Then the residue map restricted to `C` is a bijection onto the residue field,
that is, `C` is a coefficient field of `O`, if and only if `C` is maximal among the subfields of `K`
contained in `O` (Aschenbrenner, van den Dries and van der Hoeven 2017, Proposition 3.3.8 with
Lemma 3.3.9). Henselianity and residue characteristic zero are both needed for the direction from
maximal subfields. -/
theorem TauCetiRoadmap.QuadraticFormInvariantsPartII.bijective_residue_iff_maximal {K : Type*}
    [Field K] (O : ValuationSubring K) [HenselianLocalRing O]
    [CharZero (IsLocalRing.ResidueField O)] (C : Subfield K) (hC : (C : Set K) ⊆ O) :
    Function.Bijective (fun c : C => IsLocalRing.residue O ⟨c, hC c.2⟩) ↔
      Maximal (fun F : Subfield K => (F : Set K) ⊆ O) C := by
  sorry
