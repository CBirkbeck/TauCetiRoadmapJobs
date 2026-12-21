### 0.5 Centres of local subrings on integral schemes

Let `X` be an integral scheme with function field `K` (Mathlib's `AlgebraicGeometry.Scheme.functionField`);
germs at the generic point embed `Γ(X, U)`, for `U` nonempty open, and every `𝒪_{X,x}` into `K`. For a
local subring `T` of `K`, a *centre* of `T` on `X` is a point `x` such that `T` dominates `𝒪_{X,x}` (the
order `𝒪_{X,x} ≤ T` of Mathlib's `LocalSubring`, the domination of §0.1). For `T` the valuation ring of
a valuation `V` of `K`, these points are the centre points of the centres of `V` of the Conventions, each
the centre point of exactly one centre: a centre factors through `Spec 𝒪_{X,x}` at its centre point `x`,
and a point `x` with `𝒪_{X,x} ≤ T` gives the centre `Spec T → Spec 𝒪_{X,x} → X`. So (b) extends the
uniqueness of centres on a separated `X` from valuation rings to local subrings. Prove:

- (a) if `U` is a nonempty affine open with `Γ(X, U) ⊆ T`, the point of `U` given by the prime
  `m_T ∩ Γ(X, U)` is a centre of `T`;
- (b) if `X` is separated, `T` has at most one centre;
- (c) for `U` nonempty affine and `x ∈ U`, `𝒪_{X,x}` is the localization of `Γ(X, U)` at the prime of
  `x`, and `x ↦ 𝒪_{X,x}` is a bijection from `U` onto the localizations of `Γ(X, U)` at its primes; if
  `X` is separated and `Γ(X, U) ⊆ 𝒪_{X,x}`, then `x ∈ U`.

Route: (a) `U ≅ Spec Γ(X, U)`, and the local ring at the point given by `m_T ∩ Γ(X, U)` is the
localization there, which `T` dominates. (b) Two centres `x` and `y` give two morphisms `Spec T → X`,
through `Spec 𝒪_{X,x}` and `Spec 𝒪_{X,y}`; both restrict on `Spec K` to the generic point of `X`,
`Spec K` is dense in the integral `Spec T`, and `X` is separated, so they agree (Mathlib's
`AlgebraicGeometry.ext_of_isDominant_of_isSeparated`) and `x = y`. (c) The first statements are the
local rings of an affine scheme. If `Γ(X, U) ⊆ 𝒪_{X,x}`, then `𝒪_{X,x}` has a centre in `U` by (a), and
`x` is also a centre of `𝒪_{X,x}`, so `x ∈ U` by (b).

*Needs:* §0.1; Mathlib `AlgebraicGeometry.Scheme.functionField`, `LocalSubring`,
`AlgebraicGeometry.ext_of_isDominant_of_isSeparated`.

**Checks.**
- On `ℙ¹_k`, with charts `k[x]` and `k[x⁻¹]` in `k(x)`, the local ring `k[x]_{(x)}` has the centre
  `x = 0`.
- On the line with a doubled origin, the two charts both give `k[x]`; the local ring `k[x]_{(x)}` has two
  centres, the two origins, and the local ring of the second origin contains the sections of the first
  chart although that origin is not in it. So separatedness is needed in (b) and (c).
