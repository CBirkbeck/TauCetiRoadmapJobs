### 4.5 Reynolds numbers

For a flow of viscosity `ν > 0` with a velocity scale `U > 0` and a length scale `L > 0`, define the
Reynolds number `Re = UL/ν`. For a flow carrying a vortex of circulation `Γ`, the line integral
`∮_γ u·dx` of the velocity round a closed curve `γ` encircling its core, define the circulation
Reynolds number `Re_Γ = Γ/ν`. The scales are data chosen with the flow (a typical speed and size, the
radius of a vortex core, the width of a diffusing layer), and the two numbers are the ratios of the
inertial term `(u·∇)u` to the viscous term `νΔu` that those scales measure.

- Both numbers are invariant under the changes of units of length and time. For `a, b > 0`, `(u, p)` is a
  classical solution of the Navier–Stokes equations with viscosity `ν` and force `f` exactly when
  `u'(x,t) = (a/b) u(x/a, t/b)`, `p'(x,t) = (a/b)² p(x/a, t/b)` is one with viscosity `ν' = (a²/b)ν` and
  force `f'(x,t) = (a/b²) f(x/a, t/b)`: each of `∂ₜu`, `(u·∇)u`, `∇p`, `νΔu` and `f` gains the factor
  `a/b²`. The scales become `U' = (a/b)U`, `L' = aL` and `Γ' = (a²/b)Γ`, so `U'L'/ν' = UL/ν` and
  `Γ'/ν' = Γ/ν`.
- The scaling of the Conventions, `u_λ(x,t) = λu(λx, λ²t)`, is the case `a = λ⁻¹`, `b = λ⁻²`, the one
  change of units that keeps `ν`.

**Checks.**

- The Lamb–Oseen vortex of §4.3, `u(x,t) = (Γ/2π)(x^⊥/‖x‖²)(1 − e^{−‖x‖²/(4νt)})`, has circulation
  `Γ(1 − e^{−r²/(4νt)})` round the circle of radius `r` about 0, which tends to `Γ` as `r → ∞`. With the
  core width `L = √(νt)` and `U` the speed at distance `L`, `U = (Γ/(2πL))(1 − e^{−1/4})`, so
  `UL/ν = (Γ/ν)(1 − e^{−1/4})/(2π) ≈ 0.035205 Γ/ν` at every time: a fixed multiple of the circulation
  Reynolds number, as the invariance under `u_λ` requires of a self-similar flow.
- A change of units that rescaled lengths only (`b = 1`) would have to rescale `ν` by `a²`: with `ν`
  kept fixed, `u'(x,t) = a u(x/a, t)` with `p'(x,t) = a² p(x/a, t)` is in general not a solution, its time
  derivative, convective and pressure terms gaining `a` and its viscous term `a⁻¹`.

*Needs:* the Conventions (classical solutions, scaling), §4.3.
