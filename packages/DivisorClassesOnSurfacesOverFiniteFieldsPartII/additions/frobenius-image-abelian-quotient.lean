public import TauCeti.AlgebraicGeometry.Morphisms.Projective

/-- **4.10 (ii).** In characteristic `p > 0`, a proper geometrically connected group scheme over a
field maps onto an abelian variety by a finite, flat, surjective and universally injective
homomorphism, the corestriction of a high relative Frobenius, and is projective (Brion, *Some
structure theorems for algebraic groups*, Theorem 5.2.2 and its proof). -/
theorem TauCetiRoadmap.GroupSchemesOverABase.exists_abelianQuotient_of_isProper (k : Type u)
    [Field k] (p : ℕ) [Fact p.Prime] [CharP k p]
    (G : CategoryTheory.Grp (CategoryTheory.Over (AlgebraicGeometry.Spec (CommRingCat.of k))))
    [AlgebraicGeometry.IsProper G.X.hom] [AlgebraicGeometry.GeometricallyConnected G.X.hom] :
    TauCeti.AlgebraicGeometry.IsProjective G.X.hom ∧
      ∃ (A : TauCeti.AlgebraicGeometry.AbelianVariety k)
        (q : G ⟶ CategoryTheory.Grp.mk A.toOver),
        AlgebraicGeometry.IsFinite ((CategoryTheory.Grp.forget _).map q).left ∧
          AlgebraicGeometry.Flat ((CategoryTheory.Grp.forget _).map q).left ∧
            AlgebraicGeometry.Surjective ((CategoryTheory.Grp.forget _).map q).left ∧
              AlgebraicGeometry.UniversallyInjective ((CategoryTheory.Grp.forget _).map q).left := by
  sorry
