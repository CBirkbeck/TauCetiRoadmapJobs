import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Noetherian
import TauCeti.AlgebraicGeometry.LineBundle.Functoriality

/-- §3.9: for `X` locally noetherian with factorial local rings and `j : Y ⟶ X` a flat monomorphism
from a noetherian scheme, every line-bundle class on `Y` is the pullback of one on `X`. -/
theorem TauCetiRoadmap.SchemeAndStackFoundations.Picard.lineBundleClass_pullback_surjective_of_flat_mono
    {X Y : AlgebraicGeometry.Scheme.{u}} [AlgebraicGeometry.IsLocallyNoetherian X]
    [∀ x : X, IsDomain (X.presheaf.stalk x)] [∀ x : X, UniqueFactorizationMonoid (X.presheaf.stalk x)]
    [AlgebraicGeometry.IsNoetherian Y] (j : Y ⟶ X) [AlgebraicGeometry.Flat j]
    [CategoryTheory.Mono j] :
    Function.Surjective (TauCeti.AlgebraicGeometry.LineBundleClass.pullback j) := by
  sorry
