### 1.7 The covolume as an area integral

For `W : WeierstrassCurve ℂ` with `[W.IsElliptic]` put `F_W(z) = 4z³ + b₂z² + 2b₄z + b₆`, the
cubic whose value at `x` is the square of `2y + a₁x + a₃` on the curve. Its three roots are
distinct, since its discriminant is `16Δ ≠ 0`. The theorem
`covolume_periodLattice_eq_two_mul_integral` states that `z ↦ |F_W(z)|⁻¹` is Lebesgue integrable
on `ℂ` and that

    covol (periodLattice W) = 2 ∫_ℂ |F_W(z)|⁻¹ dλ(z).

Proof. Let `L` be a period pair with `L.lattice = periodLattice W`, `L.g₂ = c₄/12` and
`L.g₃ = c₆/216` (1.1), and put `X(z) = ℘_L(z) − b₂/12`. The substitution `x = t − b₂/12` turns
`F_W(x)` into `4t³ − (c₄/12)t − c₆/216`, so `F_W(X(z)) = ℘′_L(z)²` off the lattice (Mathlib
`PeriodPair.derivWeierstrassP_sq`). On a fundamental parallelogram `P` of the lattice, with the
lattice point and the three half-periods removed, `X` is holomorphic with real Jacobian
`|℘′_L(z)|²` and takes every value of `ℂ` outside the three roots of `F_W` exactly twice, at `z`
and at the representative of `−z`: its values are all of `ℂ` (Tau Ceti
`PeriodPair.weierstrassPoint_surjective`), and for `z`, `w` off the lattice `℘_L(z) = ℘_L(w)` exactly
when `z − w` or `z + w` is a period (Tau Ceti `PeriodPair.weierstrassP_eq_weierstrassP_iff`). Split `P` into
two measurable halves exchanged by `z ↦ −z`, on each of which `X` is injective, and apply the
change of variables (Mathlib `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`) on
each half to `|F_W|⁻¹`. The integrand on `P` becomes `|℘′_L|² · |℘′_L|⁻² = 1`, so the left side is
the area of `P`, which is `covol (periodLattice W)` (Mathlib
`ZLattice.covolume_eq_measure_fundamentalDomain`), and the right side is `2 ∫_ℂ |F_W|⁻¹ dλ`.
Integrability: near each simple root of `F_W` the integrand is `O(1/distance)`, and as `|z| → ∞`
it is `O(|z|⁻³)`.

*Needs:* 1.1, 1.3; Mathlib `PeriodPair.derivWeierstrassP_sq`, `ZLattice.covolume`,
`ZLattice.covolume_eq_measure_fundamentalDomain`,
`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`; Tau Ceti
`PeriodPair.weierstrassPoint_surjective`, `PeriodPair.weierstrassP_eq_weierstrassP_iff`.

**Checks.**

- For `y² = x³ − x`, `F_W(z) = 4z³ − 4z`, and `2 ∫_ℂ |4z³ − 4z|⁻¹ dλ ≈ 6.8752`, the covolume `ϖ²`
  of the square lattice of side `ϖ ≈ 2.62206`. One sheet alone would give half of it.
- For `11a1`, `F_W(z) = 4z³ − 4z² − 40z − 79`, and twice its integral is `≈ 1.8515`, the
  covolume of the Worked examples.
- Writing the cubic without the factor `4`, as `x³ − x` for `y² = x³ − x`, multiplies the
  right side by `4`: that is the covolume of the lattice of `dx/y`, not of `ω_W`.
- Under a change of variables with scaling `u`, `F_W(u²z + r) = u⁶ F_{C • W}(z)`, so the right side
  is multiplied by `|u|⁶ · |u|⁻⁴ = |u|²`, as the covolume is by 1.3.
