### 12H Orders of vanishing through formal arcs and zero schemes of sections

*Prerequisites:* §9.2, §12A and Mathlib's orders of vanishing. Let `k` be a field, `X` a scheme over
`k` and `x` a closed point of `X` with residue field `k` at which the local ring `𝒪_(X,x)` is a
discrete valuation ring, with normalized valuation `ord_x`, and let `f ∈ 𝒪_(X,x)`. *Outputs:*
(i) `ord_x(f) = dim_k 𝒪_(X,x)/(f)` for `f ≠ 0`.
(ii) `ord_x(f)` is the least order in `k[[t]]` of `γ^*f` over the `k`-morphisms
`γ : Spec k[[t]] → X` sending the closed point to `x`, the order of `0` being `∞`; it is attained
by every `γ` inducing an isomorphism of the completed local ring of `X` at `x` with `k[[t]]`, and
such `γ` exist.
(iii) If `k` is algebraically closed, `X` is of finite type over `k` with discrete valuation rings
as local rings at all its closed points, `L` is a line bundle on `X` and `s` a global section of `L`
whose zero scheme `Z(s)` is finite over `k`, then `dim_k Γ(Z(s), 𝒪) = Σ_x ord_x(s)`, the sum over
the closed points of `Z(s)`, with `ord_x(s)` the order of `s` in a trivialization of `L` near `x`.
In particular (i)–(iii) hold at every closed point of a smooth curve over an algebraically closed
field. Route: (i) Mathlib `Ring.ord` is the length of `𝒪_(X,x)/(f)`, and `Ring.ord_eq_addVal`
identifies it with the valuation on a discrete valuation ring; `IsLocalRing.length_restrictScalars`
and `Module.length_eq_finrank` turn the length into the `k`-dimension, the residue field being `k`.
(ii) `k` maps isomorphically onto the residue field, so the completed local ring is `k[[u]]` for a
uniformizer `u`, every element having a unique `u`-adic expansion with coefficients in `k` (§9.2
states this at the rational places of a function field, and §12A matches them with the closed
points of a curve), and `f = (unit)·u^n` with `n = ord_x(f)`. A `γ` is a local `k`-homomorphism
`𝒪_(X,x) → k[[t]]`; it extends to `k[[u]] → k[[t]]`, with `u` going to a series of order `m ≥ 1` or
to `0`, and the order of `γ^*f` is then `n·m` or `∞`, at least `n`, with equality exactly when
`m = 1`, that is when the extension is an isomorphism (Tau Ceti
`TauCeti.IsDiscreteValuationRing.mem_maximalIdeal_pow_iff_le_addVal`); `u ↦ t` gives one. (iii)
`Z(s)` is finite over `k`, hence affine and Artinian, so `Γ(Z(s), 𝒪)` is the product of the local
rings `𝒪_(X,x)/(s_x)` at its points, which are closed with residue field `k`, and (i) gives their
dimensions.

*Needs:* §9.2, §12A; Mathlib `Ring.ord`, `Ring.ord_eq_addVal`, `IsLocalRing.length_restrictScalars`,
`Module.length_eq_finrank`, `PowerSeries`, `PowerSeries.order`; Tau Ceti
`TauCeti.IsDiscreteValuationRing.mem_maximalIdeal_pow_iff_le_addVal`.

**Checks.**

- On `𝔸¹` at `x = 0` with `f = x²`: the arc `t ↦ t` gives order `2`, the arc `t ↦ t²` gives `4`
  and the constant arc gives `∞`; the least is `2 = dim_k k[x]_(x)/(x²)`.
- On `ℙ¹` over an algebraically closed `k`, the coordinate section `x₀` of `𝒪(1)` has zero scheme
  one reduced point, of `k`-dimension `1 = ord_[0:1](x₀)`.
- Over `k = ℝ`, the closed point `(x² + 1)` of `𝔸¹` has residue field `ℂ`, and `f = x² + 1` gives
  `dim_ℝ ℝ[x]/(x² + 1) = 2` while `ord_x(f) = 1`: a closed point with residue degree `r` contributes
  `r·ord_x`, so (i) needs the residue field `k` and (iii) the algebraically closed `k`.
