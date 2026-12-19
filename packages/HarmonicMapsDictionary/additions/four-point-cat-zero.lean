import Mathlib
import TauCeti.Topology.MetricSpace.CATZero

/-- **Four-point spaces are CAT(0)** (§6.4): a geodesic pseudometric space in which every four
points satisfy Gromov's four-point condition `d(x, y) + d(z, w) ≤ max(d(x, z) + d(y, w),
d(x, w) + d(y, z))` is CAT(0). At a metric midpoint `m` of `x` and `y` the condition gives
`d(z, m) ≤ max(d(z, x), d(z, y)) − d(x, y)/2`, whose square is at most the right side of the CN
inequality by the triangle inequality. -/
theorem TauCetiRoadmap.CATZeroSpaces.isCATZeroSpace_of_fourPoint {X : Type*} [PseudoMetricSpace X]
    [TauCeti.IsGeodesicSpace X]
    (h : ∀ x y z w : X, dist x y + dist z w ≤ max (dist x z + dist y w) (dist x w + dist y z)) :
    TauCeti.IsCATZeroSpace X := by
  sorry
