### 9.7 Maxwellians of every mass

For a mass `ρ ≥ 0`, an inverse temperature `β > 0` and a mean velocity `u ∈ E`, define the Maxwellian of mass
ρ as `ρ M_{β,u}`, with `M_{β,u}` the probability density of §9.1. A local Maxwellian is
`(t, x, v) ↦ ρ(t, x) M_{β(t,x), u(t,x)}(v)` for measurable fields `ρ ≥ 0`, `β > 0` and `u` on `ℝ × X`; it is
measurable on `ℝ × X × E` and is a Maxwellian of mass `ρ(t, x)` at each `(t, x)`.

API:

- Moments: `∫ ρM_{β,u}(v) dv = ρ`, `∫ v ρM_{β,u}(v) dv = ρu` and `∫ |v|² ρM_{β,u}(v) dv = ρ(|u|² + d/β)`, from
  the mean `u` and the covariance `β⁻¹ • 1` of the Gaussian law of §9.1.
- Galilean shift: `ρM_{β,u}(v) = ρM_{β,0}(v − u)`.
- Collision invariance: `ρM(v') ρM(w') = ρM(v) ρM(w)` for `(v', w') = σ_ω(v, w)` and every unit vector ω,
  both sides being `ρ²` times the two sides of the collision invariance of §9.1; for `ρ > 0` the logarithm
  of `ρM_{β,u}` lies in `span{1, v_1, …, v_d, |v|²}`.

**Checks.**

- d = 1, ρ = 2, β = 1, u = 0: the value at 0 is `2/√(2π) ≈ 0.797885`, twice that of §9.1, and the mass is 2.
- `ρ = 0` gives the zero function, which is a local Maxwellian with every β and u.
- A sum of Maxwellians is not collision invariant: in d = 2, `f = M_{1,0} + M_{2,0}` at `v = (1, 0)`, `w = 0`
  and `ω = (1, 1)/√2` has `σ_ω(v, w) = ((1/2, −1/2), (1/2, 1/2))`, and
  `f(v) f(w) ≈ 0.213632 × 0.477465 ≈ 0.102002` before the collision against
  `f(v') f(w') ≈ 0.317015² ≈ 0.100498` after it.
- Second moment, d = 3, ρ = 2, β = 2, `u = (1, 0, 0)`: `ρ(|u|² + d/β) = 2(1 + 3/2) = 5`; the formula with
  `d β` in place of `d/β` would give 14.

*Needs:* §2.1, §9.1.
