/-- 1.3 The discrete Fourier transform of functions `ZMod N → A` attached to an additive
endomorphism `ζ` of an abelian group `A`: `dftEnd ζ x z = ∑_t ζ ^ (z t) (x t)`, the exponent `z t`
computed in `ZMod N` and read as a natural number below `N`. -/
def TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd {N : ℕ} [NeZero N] {A : Type*}
    [AddCommGroup A] (ζ : AddMonoid.End A) (x : ZMod N → A) (z : ZMod N) : A :=
  ∑ t : ZMod N, (ζ ^ (z * t).val) (x t)

/-- 1.3 Orthogonality and inversion for the transform with values in an abelian group: if `ζ` is an
additive endomorphism of `A` with `Φ_N(ζ) = 0`, then `ζ ^ N = 1`; `∑_z ζ ^ (z a) = 0` for every
nonzero `a` in `ZMod N`; the transforms of `ζ` and of `ζ⁻¹ = ζ ^ (N - 1)` compose, in either order,
to multiplication by `N`; the transform of `ζ` is injective exactly when `N • a = 0` forces `a = 0`
in `A`, and bijective exactly when multiplication by `N` is bijective on `A`. -/
theorem TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd_dftEnd {N : ℕ} [NeZero N]
    {A : Type*} [AddCommGroup A] (ζ : AddMonoid.End A)
    (hζ : Polynomial.aeval ζ (Polynomial.cyclotomic N ℤ) = 0) :
    ζ ^ N = 1 ∧
      (∀ a : ZMod N, a ≠ 0 → ∑ z : ZMod N, ζ ^ (z * a).val = 0) ∧
      (∀ x : ZMod N → A,
        TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd (ζ ^ (N - 1))
            (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd ζ x) = N • x ∧
          TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd ζ
            (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd (ζ ^ (N - 1)) x) = N • x) ∧
      (Function.Injective (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd (N := N) ζ) ↔
        ∀ a : A, N • a = 0 → a = 0) ∧
      (Function.Bijective (TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis.dftEnd (N := N) ζ) ↔
        Function.Bijective fun a : A => N • a) := by
  sorry
