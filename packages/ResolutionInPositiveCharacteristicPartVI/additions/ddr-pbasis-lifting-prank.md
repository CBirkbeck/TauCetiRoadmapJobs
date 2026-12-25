### 0.27 Lifting along a p-basis and the p-rank in algebraic extensions

Let `K` be a field of characteristic `p` and `x = (x_i)_(i∈I)` a p-basis of `K` (§0.23; `I` may be
infinite). Prove:

- (a) *Lifting.* Let `σ : S → T` be a surjective map of commutative rings with `p = 0` in `S`, whose
  kernel `J` is killed by Frobenius (`j^p = 0` for every `j ∈ J`), or nilpotent, or such that `S` is
  `J`-adically complete and separated. For every ring map `f : K → T` and all `y_i ∈ S` with
  `σ(y_i) = f(x_i)` there is exactly one ring map `g : K → S` with `σ∘g = f` and `g(x_i) = y_i` for
  every `i`. In particular, for a ring map `f : K → A` with `p = 0` in `A` and power series
  `y_i ∈ A[[T_1, …, T_s]]` with constant terms `f(x_i)`, exactly one ring map `K → A[[T_1, …, T_s]]`
  has constant term `f` and sends every `x_i` to `y_i`.
- (b) *Finite extensions.* For a finite extension `L/K`, `[L : L^p] = [K : K^p]`, the two being finite
  or infinite together.
- (c) *Algebraic extensions.* Let `L/K` be algebraic and `[K : K^p] = p^r` finite. Every p-independent
  family of `L` has at most `r` members, and a finite p-basis of `K` that is p-independent in `L` is
  a p-basis of `L`.

Route: (a) When `J` is killed by Frobenius, the `p`-th power of a lift to `S` of an element of `T`
does not depend on the lift. Put `g(Σ_e c_e^p x^e) = Σ_e ĉ_e^p·y^e`, with `ĉ_e` a lift of `f(c_e)`:
it is additive, as the coefficients `c_e` are, and multiplicative, since a product of p-monomials is
rewritten with the `x_i^p`, and `y_i^p` is the `p`-th power of a lift of `f(x_i)`; `σ∘g = f`, and a
second such map agrees with `g` on the `p`-th powers, the `p`-th powers of two lifts being equal, and
on `x`. A nilpotent `J` is handled along the tower `S/J^(p^(k+1)) → S/J^(p^k)`, whose kernels are
killed by Frobenius, and a complete `J` by the limit of that tower; power series are the case
`J = (T_1, …, T_s)`. (b) Frobenius is an isomorphism `L → L^p` carrying `K` onto `K^p`, so
`[L^p : K^p] = [L : K]`, and the tower law for `K^p ⊆ L^p ⊆ L` and `K^p ⊆ K ⊆ L` gives
`[L : L^p]·[L : K] = [L : K]·[K : K^p]`. (c) A p-independent `y_1, …, y_m` of `L` stays
p-independent in `L′ = K(y)`, as `L′^p ⊆ L^p`; its `p^m` p-monomials are independent over `L′^p`, and
`m ≤ r` by (b). For `u ∈ L` and `L′ = K(u)`, the `p^r` p-monomials of the p-basis are independent
over `L′^p` and `[L′ : L′^p] = p^r` by (b), so they span `L′`, and `u ∈ L^p(x)`.

*Needs:* §0.23; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.finrank_fieldRange_frobenius`;
Mathlib `frobenius`, `Module.finrank_mul_finrank`, `rank_mul_rank`, `IsAdicComplete`,
`MvPowerSeries`.

**Checks.**

- A value. For `K = F_p(t)`, `x = (t)`, `S = K[ε]/(ε²)`, `σ` the reduction modulo `ε` and
  `y = t + ε`, the lift of the identity is `c ↦ c + (dc/dt)·ε`: a ring map, `d/dt` being a
  derivation, which fixes `K^p`, where `d/dt` vanishes, and sends `t` to `t + ε`.
- The hypothesis on the kernel is needed in (a). For `S = K × K`, `T = K`, `σ` the first projection
  (kernel `J = 0 × K` with `J² = J ≠ 0`: not nilpotent, not killed by Frobenius, and `S` not
  `J`-adically separated), `f` the identity and the lift `(t, 0)` of `t`, no `g` exists: its second
  component would be a ring map of the field `K` into `K` killing `t ≠ 0`.
- p-independence in `L` is needed in (c). For `K = F_p(t)` and `L = K(t^(1/p))`,
  `[L : L^p] = p = [K : K^p]`, as (b) says, but `t = (t^(1/p))^p` lies in `L^p`, so `(t)` is not
  p-independent in `L` and not a p-basis of `L`; `(t^(1/p))` is one.
