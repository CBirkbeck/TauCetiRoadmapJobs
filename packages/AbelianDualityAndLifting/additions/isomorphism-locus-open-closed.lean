/-- The isomorphism locus of a homomorphism `f : A → B` of abelian schemes over any base, the set of
points `s` at which the residue fibre `f_s` is an isomorphism, is open and closed, and `f` is an
isomorphism over every open subset of it (README A1.10). -/
theorem TauCetiRoadmap.AbelianSchemesAndArithmeticModuli.AbelianScheme.isClopen_setOf_isIso_baseChange
    {S : Scheme} {A B : TauCeti.AlgebraicGeometry.AbelianScheme S} (f : A ⟶ B) :
    IsClopen {s : S | IsIso
        ((TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor (S.fromSpecResidueField s)).map f)} ∧
      ∀ U : S.Opens, (U : Set S) ⊆ {s : S | IsIso
          ((TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor (S.fromSpecResidueField s)).map f)} →
        IsIso ((TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor U.ι).map f) := by
  sorry
