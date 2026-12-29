/-- Rigidity along the Jacobson radical (README A1.10(1)): over a Noetherian ring `R` with an
ideal `I` contained in its Jacobson radical, two homomorphisms of abelian schemes over `Spec R`
that agree after base change to `Spec (R ⧸ I)` are equal. -/
theorem TauCetiRoadmap.AbelianSchemesAndArithmeticModuli.AbelianScheme.eq_of_restrict_jacobson.{u}
    {R : Type u} [CommRing R] [IsNoetherianRing R] (I : Ideal R) (hI : I ≤ Ring.jacobson R)
    {A B : AbelianScheme (Spec (CommRingCat.of R))} (f g : A.toOver ⟶ B.toOver)
    [IsMonHom f] [IsMonHom g]
    (h : (Over.pullback (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk I)))).map f =
      (Over.pullback (Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk I)))).map g) :
    f = g := by
  sorry
