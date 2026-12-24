### 8.6 The energy–momentum relation and the effective mass

Let `P = (P_1, …, P_d)` be `d ≥ 1` strongly commuting self-adjoint operators and `H` a self-adjoint operator bounded below that commutes strongly with each `P_j`. Define the *joint spectrum* `σ(P, H) ⊆ ℝ^(d+1)` as the support of the joint projection-valued measure of `(P_1, …, P_d, H)` of UnboundedOperators §2.5, and the *energy–momentum relation* `E(p) = inf{E : (p, E) ∈ σ(P, H)} ∈ [inf σ(H), ∞]`, with `E(p) = ∞` when no point of `σ(P, H)` lies above `p`. For a real-valued function `E` on a neighbourhood of `0` in `ℝ^d`, such as the energy–momentum relation where it is finite, define the *effective mass*

`M_eff = lim_(p→0) ‖p‖²/(2(E(p) − E(0))) ∈ [0, ∞]`,

when `E(p) > E(0)` for small `p ≠ 0` and the limit exists. Prove the inverse-curvature formula: if `E` is radial, `E(p) = E_r(‖p‖)`, and twice differentiable at `0` as a function of `p ∈ ℝ^d`, and `E_r″(0)` is the second derivative at `0` of the even function `t ↦ E(te₁)`, then the gradient of `E` at `0` vanishes and its Hessian there is `E_r″(0)` times the identity; so if `E_r″(0) > 0`, then `E(p) > E(0)` for small `p ≠ 0` and `M_eff = 1/E_r″(0)`. Route: `E` is even, so `∇E(0) = 0`; `D²E(0)[u, u] = E_r″(0)` for every unit `u` because `E(tu) = E(te₁)`, and polarisation gives the Hessian; Taylor's formula at a point of twice differentiability gives `E(p) − E(0) = ½E_r″(0)‖p‖² + o(‖p‖²)`.

- The joint spectrum of strongly commuting momenta and energy, and the energy–momentum relation `E(p)`.
- The effective mass of a function on a neighbourhood of `0`, with values in `[0, ∞]`.
- For radial `E` twice differentiable at `0`: `M_eff = 1/E_r″(0)` when `E_r″(0) > 0`.

*Needs:* §8.2; UnboundedOperators §2.5.

**Checks.**

- `E(p) = c + ‖p‖²/(2m)` gives `M_eff = m`; the free particle `−Δ/(2m)` of §8.2 with `P = −i∇` has `σ(P, H) = {(p, ‖p‖²/(2m))}`, so `E(p) = ‖p‖²/(2m)` and `M_eff = m`.
- `E(p) = ‖p‖` gives `M_eff = 0`, and `E(p) = ‖p‖⁴` gives `M_eff = ∞`.
- `E(p) = ‖p‖ + ‖p‖²` has the radial profile `r ↦ r + r²`, smooth on `[0, ∞)` with second derivative `2` at `0`, but it is not differentiable at `0` as a function of `p` (the slopes of `t ↦ |t| + t²` at `0` are `±1`); its quotient `‖p‖/(2(1 + ‖p‖))` tends to `0`, so `M_eff = 0`, not `1/2`: the differentiability is a hypothesis on `E`, not on its profile.
- `E(p) = ‖p‖²(2 + sin(1/‖p‖))` has quotient oscillating between `1/6` and `1/2`, so no effective mass is defined.
- `P = 0` gives `σ(P, H) = {0} × σ(H)`, so `E(0) = inf σ(H)` and `E(p) = ∞` for `p ≠ 0`, where no effective mass is defined.
