### 0.27 p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases

Let `K` be a field of characteristic `p` and `x = (x_1, …, x_N)` a finite p-basis of `K` (§0.23). Let
`∂_1, …, ∂_N` be the derivations of `K` dual to it, `∂_i(x_j) = δ_ij`: a derivation kills `K^p` and may
be prescribed freely on a p-basis (Tau Ceti `TauCeti.IsPBasis.derivationEquiv`), so they exist and
are unique, and every derivation of `K` into itself is `Σ_k D(x_k)·∂_k`. Prove:

- (a) *Jacobian criterion* (`DerivedDeRham.isPBasis_iff_det_ne_zero`): an `N`-tuple `y` of `K` is a
  p-basis exactly when `J_x(y) = det(∂_j y_i) ≠ 0`; and for p-bases `x`, `y`, `z` of length `N`,
  `J_x(z) = J_x(y)·J_y(z)`.
- (b) *Lifts* (`DerivedDeRham.existsUnique_lift_of_isPBasis`): let `k ⊆ K` be a perfect subfield and
  `B` a `k`-algebra of characteristic `p` that is complete and separated for an ideal `I`. Every
  `k`-algebra map `φ : K → B/I`, together with lifts `b_i ∈ B` of the `φ(x_i)`, has a unique `k`-algebra
  lift `K → B` sending each `x_i` to `b_i`. In particular, for each `i` there is a unique `k`-algebra
  map `τ : K → K⟦T⟧` with constant term the identity, `τ(x_i) = x_i + T` and `τ(x_l) = x_l` for
  `l ≠ i`.
- (c) *Transcendence bases* (`DerivedDeRham.isPBasis_iff_isTranscendenceBasis`): let `k ⊆ K` be a
  perfect subfield with `K/k` finitely generated. A finite family of `K` is a p-basis exactly when it
  is a separating transcendence basis of `K/k`, and every p-basis of `K` has `trdeg(K/k)` elements.

Route: (a) `dy_i = Σ_j ∂_j(y_i)·dx_j`, and `y` is a p-basis exactly when the `dy_i` form a basis of
the differentials (§0.23; Tau Ceti `TauCeti.isPBasis_iff_linearIndependent_and_span_D`); the chain rule
is the composition of the change-of-basis matrices. (b) First let `I² = 0`. The `p`-th power of a
lift of an element of `B/I` does not depend on the lift, so `r ↦ Σ_e ĉ_e(r)^p·b^e` is well defined,
where `c_e(r)` are the coordinates of `r = Σ_e c_e(r)^p·x^e` and `ĉ_e(r)` is any lift of `φ(c_e(r))`; it
is a ring map, and the only lift with these values on `x`; it is `k`-linear because `k = k^p`. Induct
on `m` for `B/I^m`, and pass to the limit. (c) For a separating transcendence basis `s`, the
differentials of `K` over `k` have the basis `ds`, because `K/k(s)` is separable algebraic, hence
formally étale (Mathlib `Algebra.FormallyEtale.iff_isSeparable`); since `k ⊆ K^p` these are the
differentials of §0.23, and `s` is a p-basis. Conversely, let the `dx_i` form a basis and take a
polynomial relation `P(x) = 0` over `k` of least degree: its partial derivatives vanish at `x` and
have smaller degree, so they vanish, and `P` is a `p`-th power over the perfect `k`, which contradicts
minimality; so `x` is algebraically independent. The dimension of the differentials is `trdeg(K/k)`
(Mathlib `exists_isTranscendenceBasis_and_isSeparable_of_perfectField`), which gives the count, and
the vanishing of the differentials of `K` over `k(x)` gives separability.

*Needs:* §0.23; Mathlib `Matrix.det`, `Derivation`, `KaehlerDifferential`, `IsAdicComplete`,
`PowerSeries`, `IsTranscendenceBasis`, `Algebra.IsSeparable`, `Algebra.FormallyEtale.iff_isSeparable`,
`exists_isTranscendenceBasis_and_isSeparable_of_perfectField`; Tau Ceti
`TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `TauCeti.IsPBasis.derivationEquiv`.

**Checks.**

- On `k(t)`, for `k` perfect: `(t + t^p)` is a p-basis, with `J = 1`, while `(t^p)` is not one, with
  `J = 0`.
- On `k(t)`, the lift of (b) along `(t)` is the Taylor shift `f(t) ↦ f(t + T)`. In characteristic `p` it
  sends `t^p` to `t^p + T^p`, as `τ(a^p) = τ(a)^p` requires.
- Perfectness is needed in (c): over `k = 𝔽_p(s)`, `K = 𝔽_p(s^{1/p})` has the p-basis `{s^{1/p}}` and
  transcendence degree `0` over `k`.
