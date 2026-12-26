/-- 4.5: **the chord law with `ζ`-slope.** For `z, w ∉ Λ` with `z + w ∉ Λ` and
`m = 2 (ζ(z + w) - ζ(z) - ζ(w))`: `℘'(z) - ℘'(w) = m (℘(z) - ℘(w))`,
`℘(z + w) = m² / 4 - ℘(z) - ℘(w)`, `℘'(z + w) = m (℘(z) - ℘(z + w)) - ℘'(z)` and
`℘''(z) = 2 (℘(z) - ℘(z + w)) (℘(z) - ℘(w)) + m ℘'(z)`, the tangent case `z - w ∈ Λ`
included. -/
theorem TauCetiRoadmap.EllipticFunctionsLiouvilleTheory.weierstrassZeta_chord_law (L : PeriodPair)
    {z w m : ℂ} (hz : z ∉ L.lattice) (hw : w ∉ L.lattice) (hzw : z + w ∉ L.lattice)
    (hm : m = 2 * (L.weierstrassZeta (z + w) - L.weierstrassZeta z - L.weierstrassZeta w)) :
    L.derivWeierstrassP z - L.derivWeierstrassP w = m * (L.weierstrassP z - L.weierstrassP w) ∧
      L.weierstrassP (z + w) = m ^ 2 / 4 - L.weierstrassP z - L.weierstrassP w ∧
      L.derivWeierstrassP (z + w) =
        m * (L.weierstrassP z - L.weierstrassP (z + w)) - L.derivWeierstrassP z ∧
      deriv L.derivWeierstrassP z =
        2 * (L.weierstrassP z - L.weierstrassP (z + w)) * (L.weierstrassP z - L.weierstrassP w) +
          m * L.derivWeierstrassP z := by
  sorry
