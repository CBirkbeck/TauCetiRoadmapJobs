public import TauCeti.CategoryTheory.Monoidal.Cartesian.CommGrp

/-- **4.10.** Multiplication by an integer `n` invertible in `k` on a connected commutative group
scheme `G` locally of finite type over a field `k` is surjective. Multiplication by `n` is the
integer `n` of the endomorphism ring of `G` in the preadditive category of commutative group
objects of `Over (Spec k)`. -/
theorem TauCetiRoadmap.GroupSchemesOverABase.surjective_zsmul_id (k : Type u) [Field k]
    (G : CategoryTheory.CommGrp
      (CategoryTheory.Over (AlgebraicGeometry.Spec (CommRingCat.of k))))
    [AlgebraicGeometry.LocallyOfFiniteType G.X.hom] [ConnectedSpace G.X.left]
    (n : ℤ) (hn : (n : k) ≠ 0) :
    AlgebraicGeometry.Surjective (n • CategoryTheory.CategoryStruct.id G).hom.hom.hom.left := by
  sorry

/-- **4.10.** Multiplication by an integer `n` invertible in `k` on a smooth commutative group
scheme over a field `k`, connected or not, is étale. -/
theorem TauCetiRoadmap.GroupSchemesOverABase.etale_zsmul_id (k : Type u) [Field k]
    (G : CategoryTheory.CommGrp
      (CategoryTheory.Over (AlgebraicGeometry.Spec (CommRingCat.of k))))
    [AlgebraicGeometry.Smooth G.X.hom] (n : ℤ) (hn : (n : k) ≠ 0) :
    AlgebraicGeometry.Etale (n • CategoryTheory.CategoryStruct.id G).hom.hom.hom.left := by
  sorry
