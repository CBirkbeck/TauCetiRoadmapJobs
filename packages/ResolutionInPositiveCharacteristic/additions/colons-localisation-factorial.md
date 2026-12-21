### 10.4 Colons by finitely generated fractional modules

Let `A` be a domain with fraction field `K`, and for an `A`-submodule `M` of `K` put
`(A : M) = {x ∈ K : x·M ⊆ A}`. This is `1 / M` for Mathlib's division of submodules in `Submodule A K`
(`Submodule.mem_div_iff_forall_mul_mem`), `1` being the image of `A`. Prove:

- (a) for a multiplicative set `S ⊆ A` and `M` finitely generated, `S⁻¹(A : M) = (S⁻¹A : S⁻¹M)`;
- (b) if `A` is factorial and `M ≠ 0` is finitely generated, then `(A : M) = d·A` for some `d ≠ 0` and
  `(A : (A : M)) = d⁻¹·A`, so `(A : M)·(A : (A : M)) = A`.

Route. (a): for an ideal `M` this is Tau Ceti's `IsLocalization.map_colon`. In general `⊆` is clear; if
`M = A·m₁ + ⋯ + A·m_r` and `x·mᵢ ∈ S⁻¹A` for every `i`, a common `s ∈ S` has `s·x·mᵢ ∈ A` for every `i`,
so `s·x ∈ (A : M)`. (b): write `mᵢ = aᵢ/b` with a common denominator `b ≠ 0` and let `g` be a greatest
common divisor of the nonzero `aᵢ` (Mathlib's `UniqueFactorizationMonoid`). An element `y = p/q` of `K` in
lowest terms has `y·aᵢ ∈ A` for every `i` exactly when `q` divides `g`, so the elements `y` with
`y·aᵢ ∈ A` for every `i` form `g⁻¹·A`, and `(A : M) = b·g⁻¹·A`; then `(A : d·A) = d⁻¹·A` for
`d = b/g`. *Needs:* Tau Ceti `IsLocalization.map_colon`; Mathlib `Submodule.mem_div_iff_forall_mul_mem`,
`IsLocalization`, `IsFractionRing`, `UniqueFactorizationMonoid`.

**Checks.**

- In `A = k[x, y]` with `M = A + A·(x/y) = y⁻¹·(y, x)`, `(A : M) = y·A` and `(A : y·A) = y⁻¹·A`, with
  product `A`.
- Factoriality is needed in (b): in `A = k[x, y, z]/(xz − y²)` with `M = A + A·(x/y)` and `𝔭 = (y, z)`,
  `x/y = y/z` gives `(A : M) ⊇ 𝔭`. At the height-one prime `𝔭` the valuation has `v(y) = 1`, `v(z) = 2`
  and `v(x) = 0`, so `v(x/y) = −1`, and no `u ∉ 𝔭` multiplies `x/y` into `A`. So `(A : M) = 𝔭`, which is
  not principal.
