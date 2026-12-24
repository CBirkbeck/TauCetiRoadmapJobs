import TauCeti.Algebra.Order.Group.ConvexSubgroup

/-- **Overrings and convex subgroups** (README §5.7). For a valuation subring `V` of a field `K`,
the valuation subrings of `K` containing `V`, ordered by inclusion, are order isomorphic to the
convex subgroups of the group of units `Γ_V` of the value group of `V`, ordered by inclusion: the
convex subgroup `Δ` corresponds to the ring of the `x` with `|x| ≤ δ` for some `δ ∈ Δ`, and a ring
`S ⊇ V` to the values of its units. The convex subgroup `1` gives `V` and the whole group gives
`K` (Aschenbrenner, van den Dries and van der Hoeven 2017, Lemmas 3.1.4 and 3.1.5). -/
theorem TauCetiRoadmap.LocalFieldsRamificationPartII.exists_orderIso_convexSubgroup_overring
    {K : Type*} [Field K] (V : ValuationSubring K) :
    ∃ e : TauCeti.ConvexSubgroup V.ValueGroupˣ ≃o Set.Ici V,
      ∀ (Δ : TauCeti.ConvexSubgroup V.ValueGroupˣ) (x : K),
        x ∈ (e Δ : ValuationSubring K) ↔ ∃ δ ∈ Δ, V.valuation x ≤ (δ : V.ValueGroup) := by
  sorry
