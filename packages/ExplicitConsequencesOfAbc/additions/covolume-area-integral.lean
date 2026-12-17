import Mathlib

/-- **1.7** The covolume as an area integral: for an elliptic Weierstrass equation `W` over `ℂ`,
the function `z ↦ |4z³ + b₂z² + 2b₄z + b₆|⁻¹`, the inverse modulus of the cubic whose square root
is `2y + a₁x + a₃` on the curve, is Lebesgue integrable on `ℂ`, and the covolume of the period
lattice is twice its integral (`README.md`, Layer 1, 1.7). The factor `2` is the degree of
`z ↦ ℘(z) − b₂/12` on `ℂ / periodLattice W`. -/
theorem TauCetiRoadmap.EllipticCurvePeriodsAndModularParametrizations.covolume_periodLattice_eq_two_mul_integral
    (W : WeierstrassCurve ℂ) [W.IsElliptic] :
    MeasureTheory.Integrable
        (fun z : ℂ ↦ ‖4 * z ^ 3 + W.b₂ * z ^ 2 + 2 * W.b₄ * z + W.b₆‖⁻¹) ∧
      ZLattice.covolume
          (TauCetiRoadmap.EllipticCurvePeriodsAndModularParametrizations.periodLattice W) =
        2 * ∫ z : ℂ, ‖4 * z ^ 3 + W.b₂ * z ^ 2 + 2 * W.b₄ * z + W.b₆‖⁻¹ := by
  sorry
