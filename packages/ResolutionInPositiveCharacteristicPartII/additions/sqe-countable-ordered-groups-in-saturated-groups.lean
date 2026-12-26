/-- **3.5(i)** In a nontrivial divisible ordered abelian group that is `ℵ₁`-saturated as an
`orderedGroup`-structure, countable sets `L < U` have an element strictly between them. -/
theorem TauCetiRoadmap.SaturationAndQuantifierElimination.exists_between_of_isSaturated
    {D : Type*} [CommGroup D] [LinearOrder D] [IsOrderedMonoid D] [Nontrivial D]
    [RootableBy D ℕ]
    (hD : @TauCetiRoadmap.SaturationAndQuantifierElimination.IsSaturated
      TauCetiRoadmap.SaturationAndQuantifierElimination.orderedGroup (Cardinal.aleph 1) D
      (TauCetiRoadmap.SaturationAndQuantifierElimination.orderedGroupStructure D) inferInstance)
    (L U : Set D) (hL : L.Countable) (hU : U.Countable) (hLU : ∀ a ∈ L, ∀ b ∈ U, a < b) :
    ∃ c : D, (∀ a ∈ L, a < c) ∧ ∀ b ∈ U, c < b := by
  sorry

/-- **3.5(ii)** In a nontrivial divisible ordered abelian group that is `ℵ₁`-saturated as an
`orderedGroup`-structure, every injective order-preserving homomorphism from a subgroup of a
countable ordered abelian group `G` extends to one from `G`; for the trivial subgroup, `G` embeds. -/
theorem TauCetiRoadmap.SaturationAndQuantifierElimination.exists_strictMono_extension_of_isSaturated
    {D : Type*} [CommGroup D] [LinearOrder D] [IsOrderedMonoid D] [Nontrivial D]
    [RootableBy D ℕ]
    (hD : @TauCetiRoadmap.SaturationAndQuantifierElimination.IsSaturated
      TauCetiRoadmap.SaturationAndQuantifierElimination.orderedGroup (Cardinal.aleph 1) D
      (TauCetiRoadmap.SaturationAndQuantifierElimination.orderedGroupStructure D) inferInstance)
    {G : Type*} [CommGroup G] [LinearOrder G] [IsOrderedMonoid G] [Countable G]
    (H : Subgroup G) (f : H →* D) (hf : StrictMono f) :
    ∃ F : G →* D, StrictMono F ∧ ∀ h : H, F h = f h := by
  sorry

/-- **3.5(iii)** If the additive group of an ordered field `F` is `ℵ₁`-saturated as an
`orderedGroup`-structure (written multiplicatively), every countable ordered abelian group has an
injective order-preserving homomorphism into `F` all of whose values are infinitesimal. -/
theorem TauCetiRoadmap.SaturationAndQuantifierElimination.exists_strictMono_infinitesimal_of_isSaturated
    {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (hF : @TauCetiRoadmap.SaturationAndQuantifierElimination.IsSaturated
      TauCetiRoadmap.SaturationAndQuantifierElimination.orderedGroup (Cardinal.aleph 1)
      (Multiplicative F)
      (TauCetiRoadmap.SaturationAndQuantifierElimination.orderedGroupStructure (Multiplicative F))
      inferInstance)
    {G : Type*} [AddCommGroup G] [LinearOrder G] [IsOrderedAddMonoid G] [Countable G] :
    ∃ e : G →+ F, StrictMono e ∧ ∀ (g : G) (n : ℕ), (n : F) * |e g| < 1 := by
  sorry
