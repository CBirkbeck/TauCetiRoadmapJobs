/-- **Gauss valuations on monoid algebras** (README §5.7(b)). For a valuation `v` of a commutative
ring `A`, a commutative monoid `M` with unique sums and a homomorphism `γ` from `M` to the units of
the value group, `Σ_m a_m χ^m ↦ max_m v(a_m)·γ(m)` is a valuation of the monoid algebra `A[M]`, and it
is the largest valuation `w` of `A[M]` with `w ≤ v` on `A` and `w(χ^m) ≤ γ(m)` for every `m`. Values
are multiplicative, as in Mathlib, so the README's minima of additive values are maxima here. -/
theorem TauCetiRoadmap.LocalFieldsRamificationPartII.exists_gaussValuation_addMonoidAlgebra
    {A M Γ₀ : Type*} [CommRing A] [AddCommMonoid M] [UniqueSums M]
    [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation A Γ₀) (γ : Multiplicative M →* Γ₀ˣ) :
    ∃ w : Valuation (AddMonoidAlgebra A M) Γ₀,
      (∀ f : AddMonoidAlgebra A M,
        w f = f.coeff.support.sup fun m ↦ v (f.coeff m) * (γ (Multiplicative.ofAdd m) : Γ₀)) ∧
      ∀ w' : Valuation (AddMonoidAlgebra A M) Γ₀,
        (∀ a : A, w' (AddMonoidAlgebra.single 0 a) ≤ v a) →
        (∀ m : M, w' (AddMonoidAlgebra.single m 1) ≤ (γ (Multiplicative.ofAdd m) : Γ₀)) →
        ∀ f, w' f ≤ w f := by
  sorry
